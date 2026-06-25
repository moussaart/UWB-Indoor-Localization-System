/*----------------------------------------------------------------------------
*  @file    ranging.c
*  @brief   DS-TWR Ranging Functions Implementation
*
*           Ranging functions for DS-TWR (Double-Sided Two-Way Ranging)
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include <stdio.h>
#include <string.h>
#include <math.h>
#include "ranging/ranging.h"
#include "core/types.h"
#include "core/config.h"
#include "protocol/messages.h"
#include "protocol/comm.h"
#include "utils/time.h"
#include "utils/led_control.h"
#include "deca_device_api.h"
#include "deca_regs.h"
#include "port_platform.h"

// Store poll TX timestamp globally for DS-TWR calculation
static uint64_t g_poll_tx_timestamp_u64 = 0;

/*! ------------------------------------------------------------------------------------------------------------------
* @fn get_tx_timestamp_u64()
*
* @brief Get the TX time-stamp in a 64-bit variable (for DS-TWR)
*/
static uint64_t get_tx_timestamp_u64(void) {
    uint8_t ts_tab[5];
    uint64_t ts = 0;
    int i;
    dwt_readtxtimestamp(ts_tab);
    for (i = 4; i >= 0; i--) {
        ts <<= 8;
        ts |= ts_tab[i];
    }
    return ts;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn get_rx_timestamp_u64()
*
* @brief Get the RX time-stamp in a 64-bit variable (for DS-TWR)
*/
static uint64_t get_rx_timestamp_u64(void) {
    uint8_t ts_tab[5];
    uint64_t ts = 0;
    int i;
    dwt_readrxtimestamp(ts_tab);
    for (i = 4; i >= 0; i--) {
        ts <<= 8;
        ts |= ts_tab[i];
    }
    return ts;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ranging_start_round()
*
* @brief Start a new ranging round
*
* @return 0 on success, negative on error
*/
int ranging_start_round(void) {
    g_loc_system.state = STATE_RANGING;
    g_loc_system.round_start_us = get_system_time_us();
    g_loc_system.current_slot = 0;
    g_loc_system.total_rounds++;
    
    // Clear distance measurements for this round
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        g_loc_system.distance_valid[i] = false;
        g_loc_system.distances[i] = 0.0f;
    }
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ranging_process_slot()
*
* @brief Process ranging for one anchor slot
*
* @param slot_index Index of the slot (0-2)
* @return 0 on success, negative on error
*/
int ranging_process_slot(uint8_t slot_index) {
    if (slot_index >= g_loc_system.active_anchor_count) {
        return -1;
    }
    
    anchor_info_t *anchor = &g_loc_system.active_anchors[slot_index];
    
    // Wait for slot start time
    uint32_t slot_start_absolute = g_loc_system.epoch_start_us + anchor->slot_start_us;
    uint32_t current_time = get_system_time_us();
    
    if (current_time < slot_start_absolute) {
        while (get_system_time_us() < slot_start_absolute) {
            deca_sleep(1);
        }
    }
    
    // Attempt ranging with retries
    bool success = false;
    for (int attempt = 0; attempt < MAX_RETRIES_PER_SLOT && !success; attempt++) {
        if (ranging_send_poll(anchor->anchor_id) == 0) {
            int result = ranging_wait_response(slot_index);
            if (result >= 0) {
                // Successful ranging
                success = true;
                g_loc_system.distance_valid[slot_index] = true;
                g_loc_system.successful_ranges++;
                anchor->consecutive_failures = 0;
                anchor->last_range_time_us = get_system_time_us();
                DEBUG_PRINT("    ✓ Ranging success for anchor 0x%04X at slot %d, distance=%.3f\r\n", 
                       anchor->anchor_id, slot_index, g_loc_system.distances[slot_index]);
                DEBUG_FLUSH();
            } else {
                DEBUG_PRINT("    ✗ Ranging failed for anchor 0x%04X at slot %d, attempt %d\r\n", 
                       anchor->anchor_id, slot_index, attempt + 1);
                DEBUG_FLUSH();
            }
        } else {
            DEBUG_PRINT("    ✗ Poll send failed for anchor 0x%04X at slot %d, attempt %d\r\n", 
                   anchor->anchor_id, slot_index, attempt + 1);
            DEBUG_FLUSH();
        }
        
        if (!success && attempt < MAX_RETRIES_PER_SLOT - 1) {
            // Clean up state before retry
            dwt_forcetrxoff();
            dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
            dwt_rxreset();
            g_poll_tx_timestamp_u64 = 0;
            deca_sleep(5); // Brief delay between retries
        }
    }
    
    if (!success) {
        g_loc_system.failed_ranges++;
        anchor->consecutive_failures++;
        // Clean up state after failed ranging
        dwt_forcetrxoff();
        dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
        dwt_rxreset();
        g_poll_tx_timestamp_u64 = 0;
        // Deactivate ranging LED after all retries failed
        led_set_ranging_active(false);
    }
    
    return success ? 0 : -1;
}

int ranging_send_poll(uint16_t anchor_id) {
    // CRITICAL for multi-anchor: Ensure clean state before each poll
    // Clear any residual status from previous anchor's ranging
    dwt_forcetrxoff();
    uint32_t status = dwt_read32bitreg(SYS_STATUS_ID);
    dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
    
    // Reset LDE for fresh ranging with this anchor
    dwt_rxreset();
    
    // Ensure poll TX timestamp is reset (critical - must be fresh for each anchor)
    g_poll_tx_timestamp_u64 = 0;
    
    // Small delay to ensure DW1000 is ready after reset (critical for multi-anchor)
    deca_sleep(1);
    
    // Activate ranging LED indicator
    led_set_ranging_active(true);
    
    msg_poll_t poll_msg;
    init_message_header(&poll_msg.header, MSG_POLL, anchor_id);
    poll_msg.tag_id = TAG_ID;
    poll_msg.target_anchor_id = anchor_id;
    poll_msg.seq_number = comm_get_seq_num();
    poll_msg.t1_tag_tx_us = 0; // Will be read from DW1000 after transmission
    
    // Write frame data to DW1000 and prepare transmission (Decawave method)
    memcpy(g_tx_buffer, &poll_msg, sizeof(poll_msg));
    dwt_writetxdata(sizeof(poll_msg), g_tx_buffer, 0);
    dwt_writetxfctrl(sizeof(poll_msg), 0, 1);
    
    // Start transmission with response expected (enables automatic RX after TX)
    comm_clear_tx_flag();
    int result = dwt_starttx(DWT_START_TX_IMMEDIATE | DWT_RESPONSE_EXPECTED);
    
    if (result == DWT_SUCCESS) {
        // Wait for transmission to complete
        uint32_t tx_timeout = get_system_time_us() + 5000; // 5ms timeout for TX
        while (!comm_get_tx_flag() && get_system_time_us() < tx_timeout) {
            deca_sleep(1);
        }
        
        if (comm_get_tx_flag()) {
            comm_clear_tx_flag();
            
            // Clear TX status register
            uint32_t status = dwt_read32bitreg(SYS_STATUS_ID);
            dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX);
            
            // Read poll TX timestamp immediately after TX completes (t1) - 64-bit for DS-TWR
            g_poll_tx_timestamp_u64 = get_tx_timestamp_u64();
            
            // DW1000 is now automatically in RX mode due to DWT_RESPONSE_EXPECTED
            return 0;
        } else {
            // Deactivate ranging LED on TX failure
            led_set_ranging_active(false);
            dwt_forcetrxoff();
            return -1;
        }
    } else {
        // Deactivate ranging LED on start failure
        led_set_ranging_active(false);
        return -1;
    }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ranging_wait_response()
*
* @brief Wait for response message and calculate distance
*
* @param slot_index Index of the current slot (for storing distance)
* @return 0 on success, negative on error
*/
int ranging_wait_response(uint8_t slot_index) {
    msg_resp_t resp_msg;
    
    // Wait for response after TX with DWT_RESPONSE_EXPECTED (RX is already enabled)
    int received_len = receive_message_after_tx(&resp_msg, sizeof(resp_msg), POLL_TIMEOUT_MS);
    
    if (received_len < 0) {
        DEBUG_PRINT("    [ERROR] receive_message_after_tx failed: %d\r\n", received_len);
        DEBUG_FLUSH();
        return -1;
    }
    
    if (received_len == 0) {
        DEBUG_PRINT("    [ERROR] No response received (timeout)\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    
    if (received_len != sizeof(msg_resp_t)) {
        DEBUG_PRINT("    [ERROR] Wrong message size: received %d, expected %d\r\n", 
               received_len, (int)sizeof(msg_resp_t));
        DEBUG_FLUSH();
        return -1;
    }
    
    if (resp_msg.header.msg_type != MSG_RESP) {
        DEBUG_PRINT("    [ERROR] Wrong message type: received 0x%02X, expected 0x%02X\r\n", 
               resp_msg.header.msg_type, MSG_RESP);
        DEBUG_FLUSH();
        return -1;
    }
    
    if (received_len == sizeof(msg_resp_t) && resp_msg.header.msg_type == MSG_RESP) {
        
        // Get timestamps for DS-TWR (64-bit from DW1000, 32-bit from message)
        uint64_t t1_poll_tx_ts_u64 = g_poll_tx_timestamp_u64;   // t1: Poll TX timestamp (64-bit from DW1000)
        uint64_t t4_resp_rx_ts_u64 = get_rx_timestamp_u64();   // t4: Response RX timestamp (64-bit from DW1000)
        
        // Get 32-bit timestamps from anchor response message
        // These are the lower 32 bits of the 64-bit timestamps (high byte discarded, OK per DS-TWR notes)
        uint32_t t2_poll_rx_ts_32 = resp_msg.t2_anchor_rx_us;   // t2: Poll RX at anchor (32-bit from message)
        uint32_t t3_resp_tx_ts_32 = resp_msg.t3_anchor_tx_us;   // t3: Response TX at anchor (32-bit from message)
        
        // Convert to 32-bit for message transmission (extract lower 32 bits)
        uint32_t t1_poll_tx_ts_32 = (uint32_t)(t1_poll_tx_ts_u64 & 0xFFFFFFFFUL);
        uint32_t t4_resp_rx_ts_32 = (uint32_t)(t4_resp_rx_ts_u64 & 0xFFFFFFFFUL);
        
        // Calculate round trip delays (per reference code)
        // RTD Init = t4 - t1 (initiator round trip) - use 64-bit timestamps for accuracy
        // RTD Resp = t3 - t2 (responder round trip) - use 32-bit from message
        // Use int32 as per reference code for proper signed arithmetic
        int32_t rtd_init = (int32_t)(t4_resp_rx_ts_u64 - t1_poll_tx_ts_u64);  // t4 - t1 (64-bit subtraction, cast to int32)
        int32_t rtd_resp = (int32_t)t3_resp_tx_ts_32 - (int32_t)t2_poll_rx_ts_32;  // t3 - t2 (32-bit subtraction)
        
        // Read clock offset from carrier integrator for DS-TWR correction
        // Per reference code: clockOffsetRatio = dwt_readcarrierintegrator() * (FREQ_OFFSET_MULTIPLIER * HERTZ_TO_PPM_MULTIPLIER_CHAN_5 / 1.0e6)
        float carrier_integrator = (float)dwt_readcarrierintegrator();
        float clock_offset_ratio = carrier_integrator * (FREQ_OFFSET_MULTIPLIER * HERTZ_TO_PPM_MULTIPLIER_CHAN_5 / 1.0e6f);
        
        // Compute final message transmission time (per reference code)
        // final_tx_time = (resp_rx_ts + (RESP_RX_TO_FINAL_TX_DLY_UUS * UUS_TO_DWT_TIME)) >> 8
        uint32_t final_tx_time = (uint32_t)((t4_resp_rx_ts_u64 + (RESP_RX_TO_FINAL_TX_DLY_UUS * UUS_TO_DWT_TIME)) >> 8);
        dwt_setdelayedtrxtime(final_tx_time);
        
        // Final TX timestamp is the transmission time we programmed plus the TX antenna delay
        // final_tx_ts = (((uint64)(final_tx_time & 0xFFFFFFFEUL)) << 8) + TX_ANT_DLY
        uint64_t final_tx_ts_u64 = (((uint64_t)(final_tx_time & 0xFFFFFFFEUL)) << 8) + TX_ANT_DLY;
        uint32_t final_tx_ts_32 = (uint32_t)(final_tx_ts_u64 & 0xFFFFFFFFUL);
        
        // Send FINAL message for DS-TWR (per reference code - delayed transmission)
        msg_final_t final_msg;
        init_message_header(&final_msg.header, MSG_FINAL, resp_msg.anchor_id);
        final_msg.tag_id = TAG_ID;
        final_msg.target_anchor_id = resp_msg.anchor_id;
        final_msg.seq_number = resp_msg.seq_number;
        final_msg.t1_poll_tx_us = t1_poll_tx_ts_32;
        final_msg.t4_resp_rx_us = t4_resp_rx_ts_32;
        final_msg.t5_final_tx_us = final_tx_ts_32;
        
        // Prepare FINAL transmission
        memcpy(g_tx_buffer, &final_msg, sizeof(final_msg));
        dwt_writetxdata(sizeof(final_msg), g_tx_buffer, 0);
        dwt_writetxfctrl(sizeof(final_msg), 0, 1);
        
        // Send FINAL message using DELAYED transmission (critical for accuracy)
        comm_clear_tx_flag();
        int tx_result = dwt_starttx(DWT_START_TX_DELAYED);
        if (tx_result == DWT_SUCCESS) {
            // Wait for final message transmission confirmation
            uint32_t tx_start = get_system_time_us();
            while (!comm_get_tx_flag() && (get_system_time_us() - tx_start < 10000)) {  // 10ms timeout
                deca_sleep(1);
            }
            if (comm_get_tx_flag()) {
                comm_clear_tx_flag();
                dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX);
                
                // Now calculate distance using DS-TWR formula (per reference code)
                // TOF = ((rtd_init - rtd_resp * (1.0 - clockOffsetRatio)) / 2.0) * DWT_TIME_UNITS
                double tof_dwt_units = ((double)rtd_init - (double)rtd_resp * (1.0 - (double)clock_offset_ratio)) / 2.0;
                double tof_seconds = tof_dwt_units * DWT_TIME_UNITS;
                double distance = tof_seconds * SPEED_OF_LIGHT;
                
                // Get anchor pointer for accessing last valid distance
                anchor_info_t *anchor = &g_loc_system.active_anchors[slot_index];
                
                // Handle negative or invalid distance - use last valid distance instead of 0
                bool using_last_valid = false;
                if (distance < 0 || distance > 100.0) {  // Sanity check: max 100m for indoor
                    // Check if we have a last valid distance from previous measurement
                    if (anchor->last_distance_m > 0.0f && anchor->last_distance_m <= 100.0f) {
                        distance = (double)anchor->last_distance_m;
                        using_last_valid = true;
                    } else {
                        distance = 0.0;
                    }
                }
                
                // Store distance result (use last valid if current measurement was invalid)
                g_loc_system.distances[slot_index] = (float)distance;
                
                // Read DW1000 diagnostics for NLOS prediction
                dwt_rxdiag_t rx_diagnostics;
                dwt_readdiagnostics(&rx_diagnostics);
                
                // Store diagnostic values in anchor structure
                anchor->diagnostics.distance = distance;
                anchor->diagnostics.rxpacc = rx_diagnostics.rxPreamCount;
                anchor->diagnostics.max_noise = rx_diagnostics.maxNoise;
                anchor->diagnostics.max_growth_cir = rx_diagnostics.maxGrowthCIR;
                anchor->diagnostics.fp_amp1 = rx_diagnostics.firstPathAmp1;
                anchor->diagnostics.fp_amp2 = rx_diagnostics.firstPathAmp2;
                anchor->diagnostics.fp_amp3 = rx_diagnostics.firstPathAmp3;
                anchor->diagnostics.std_noise = rx_diagnostics.stdNoise;
                anchor->diagnostics.std_noise = rx_diagnostics.stdNoise;
                anchor->diagnostics.first_path_index = rx_diagnostics.firstPath;
                
                // Note: NLOS prediction is now done in position.c to avoid timing issues in ranging loop
                
                // Debug: Print stored distance
                DEBUG_PRINT("    [DEBUG] Stored distance[%d] = %.3f for anchor 0x%04X\r\n", 
                       slot_index, g_loc_system.distances[slot_index], anchor->anchor_id);
                
                // Only update last_distance_m if we got a valid new measurement (not using last valid and not 0)
                if (!using_last_valid && distance > 0.0) {
                    anchor->last_distance_m = (float)distance;
                }
                
                // CRITICAL: Reset DW1000 state after each ranging exchange for multi-anchor TDMA
                // This ensures clean state for the next anchor's ranging
                dwt_forcetrxoff();  // Force TX off to ensure clean state
                uint32_t status = dwt_read32bitreg(SYS_STATUS_ID);
                dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);  // Clear all status
                
                // Reset LDE (Leading Edge Detection) for accurate next ranging
                dwt_rxreset();
                
                // Reset poll TX timestamp for next anchor (critical for multi-anchor)
                g_poll_tx_timestamp_u64 = 0;
                
                // Deactivate ranging LED after successful ranging
                led_set_ranging_active(false);
                
            } else {
                printf("    ✗ Final TX timeout\r\n");
                // Reset state even on timeout
                dwt_forcetrxoff();
                dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
                dwt_rxreset();
                g_poll_tx_timestamp_u64 = 0;
                // Deactivate ranging LED on timeout
                led_set_ranging_active(false);
                return -1;
            }
        } else {
            printf("    ✗ Final TX failed to start\r\n");
            // Reset state even on failure
            dwt_forcetrxoff();
            dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
            dwt_rxreset();
            g_poll_tx_timestamp_u64 = 0;
            // Deactivate ranging LED on failure
            led_set_ranging_active(false);
            return -1;
        }
        
        return 0;
    } else {
        // Reset state on receive failure (timeout or error)
        dwt_forcetrxoff();
        dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_TX | SYS_STATUS_ALL_RX_GOOD | SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
        dwt_rxreset();
        g_poll_tx_timestamp_u64 = 0;
        // Deactivate ranging LED on receive failure
        led_set_ranging_active(false);
        return -1;
    }
}

