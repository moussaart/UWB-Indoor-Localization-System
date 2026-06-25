/*----------------------------------------------------------------------------
*  @file    comm.c
*  @brief   UWB Communication Functions Implementation
*
*           Message sending, receiving, and parsing functions
* 
* @attention
*
* Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include <string.h>
#include <stddef.h>
#include <math.h>
#include "protocol/comm.h"
#include "core/types.h"
#include "core/config.h"
#include "utils/time.h"
#include "deca_device_api.h"
#include "deca_regs.h"
#include "port_platform.h"
#include "protocol/messages.h"
#include "filters/aekf.h"
#include "filters/na_aekf.h"
#include "filters/ekf.h"

/* ===== INTERRUPT FLAGS ===== */
static volatile int tx_int_flag = 0;
static volatile int rx_int_flag = 0;
static volatile int to_int_flag = 0;
static volatile int er_int_flag = 0;

/* ===== LEGACY COMPATIBILITY ===== */
static uint8_t frame_seq_nb = 0;

/* ===== INTERRUPT HANDLERS (set flags) ===== */
void comm_set_tx_flag(void) { tx_int_flag = 1; }
void comm_set_rx_flag(void) { rx_int_flag = 1; }
void comm_set_to_flag(void) { to_int_flag = 1; }
void comm_set_er_flag(void) { er_int_flag = 1; }

/* ===== INTERRUPT FLAG ACCESS ===== */
int comm_get_tx_flag(void) { return tx_int_flag; }
void comm_clear_tx_flag(void) { tx_int_flag = 0; }
uint8_t comm_get_seq_num(void) { return frame_seq_nb; }

/**
 * @brief Initialize message header with standard values
 */
void init_message_header(msg_header_t *header, uint8_t msg_type, uint16_t dest_addr) {
    header->frame_ctrl[0] = 0x41;
    header->frame_ctrl[1] = 0x88;
    header->seq_num = frame_seq_nb++;
    header->pan_id[0] = 0xCA;
    header->pan_id[1] = 0xDE;
    header->dest_addr[0] = dest_addr & 0xFF;
    header->dest_addr[1] = (dest_addr >> 8) & 0xFF;
    header->src_addr[0] = TAG_ID & 0xFF;
    header->src_addr[1] = (TAG_ID >> 8) & 0xFF;
    header->msg_type = msg_type;
}

/**
 * @brief Send a message via UWB
 */
int send_message(const void *msg, size_t len) {
    if (len > TX_BUF_LEN) {
        return -1;
    }
    
    memcpy(g_tx_buffer, msg, len);
    dwt_writetxdata(len, g_tx_buffer, 0);
    dwt_writetxfctrl(len, 0, 1);
    
    tx_int_flag = 0;
    int result = dwt_starttx(DWT_START_TX_IMMEDIATE);
    
    if (result == DWT_SUCCESS) {
        // Wait for transmission to complete
        uint32_t timeout = get_system_time_us() + 5000; // 5ms timeout
        while (!tx_int_flag && get_system_time_us() < timeout) {
            deca_sleep(1);
        }
        
        if (tx_int_flag) {
            tx_int_flag = 0;
            return 0; // Success
        } else {
            return -2;
        }
    }
    
    return -3;
}

/**
 * @brief Receive a message with timeout (standard mode - enables RX)
 */
int receive_message(void *msg, size_t max_len, uint32_t timeout_ms) {
    uint32_t start_time = get_system_time_us();
    uint32_t timeout_us = timeout_ms * 1000;
    
    // Clear interrupt flags
    rx_int_flag = 0;
    to_int_flag = 0;
    er_int_flag = 0;
    
    // Enable reception
    dwt_rxenable(DWT_START_RX_IMMEDIATE);
    
    // Wait for reception or timeout
    while (!(rx_int_flag || to_int_flag || er_int_flag)) {
        if (get_system_time_us() - start_time > timeout_us) {
            dwt_forcetrxoff(); // Stop reception
            return -1; // Timeout
        }
        deca_sleep(1);
    }
    
    if (rx_int_flag) {
        rx_int_flag = 0;
        
        // Read the received frame
        uint32_t frame_len = dwt_read32bitreg(RX_FINFO_ID) & RX_FINFO_RXFLEN_MASK;
        if (frame_len <= max_len && frame_len <= RX_BUF_LEN) {
            dwt_readrxdata(g_rx_buffer, frame_len, 0);
            memcpy(msg, g_rx_buffer, frame_len);
            return (int)frame_len;
        } else {
            return -2;
        }
    }
    
    if (to_int_flag) {
        to_int_flag = 0;
        return -1; // Timeout
    }
    
    if (er_int_flag) {
        er_int_flag = 0;
        return -3; // Error
    }
    
    return -4; // Unknown error
}

/**
 * @brief Wait for response after TX with DWT_RESPONSE_EXPECTED (RX already enabled)
 */
int receive_message_after_tx(void *msg, size_t max_len, uint32_t timeout_ms) {
    uint32_t start_time = get_system_time_us();
    uint32_t timeout_us = timeout_ms * 1000;
    
    // Clear interrupt flags (RX is already enabled by DWT_RESPONSE_EXPECTED)
    rx_int_flag = 0;
    to_int_flag = 0;
    er_int_flag = 0;
    
    // Wait for reception or timeout (don't call dwt_rxenable - already in RX mode)
    while (!(rx_int_flag || to_int_flag || er_int_flag)) {
        if (get_system_time_us() - start_time > timeout_us) {
            dwt_forcetrxoff(); // Stop reception
            return -1; // Timeout
        }
        deca_sleep(1);
    }
    
    if (rx_int_flag) {
        rx_int_flag = 0;
        
        // Read the received frame
        uint32_t frame_len = dwt_read32bitreg(RX_FINFO_ID) & RX_FINFO_RXFLEN_MASK;
        if (frame_len <= max_len && frame_len <= RX_BUF_LEN) {
            dwt_readrxdata(g_rx_buffer, frame_len, 0);
            memcpy(msg, g_rx_buffer, frame_len);
            return (int)frame_len;
        } else {
            return -2;
        }
    }
    
    if (to_int_flag) {
        to_int_flag = 0;
        return -1; // Timeout
    }
    
    if (er_int_flag) {
        er_int_flag = 0;
        return -3; // Error
    }
    
    return -4; // Unknown error
}

/**
 * @brief Parse message header from received buffer
 */
void parse_message_header(const uint8_t *buffer, msg_header_t *header) {
    memcpy(header, buffer, sizeof(msg_header_t));
}

/**
 * @brief Send position broadcast message to all anchors
 * 
 * Broadcasts tag positions (one per enabled filter method) and distances 
 * with NLOS status to all active anchors.
 * Uses broadcast address (0xFFFF) for destination.
 * 
 * @return 0 on success, negative on error
 */
int send_position_broadcast(void) {
    extern localization_system_t g_loc_system;
    
    // Only send if position is valid
    if (!g_loc_system.current_position.is_valid) {
        return -1;
    }
    
    // Count enabled position methods
    uint8_t num_positions = 0;
    #if USE_AEKF
    num_positions++;
    #endif
    #if USE_NA_AEKF
    num_positions++;
    #endif
    #if USE_EKF
    num_positions++;
    #endif
    
    if (num_positions == 0) {
        DEBUG_PRINT("[BROADCAST] ERROR: No position methods enabled\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    
    // Calculate message size
    // Base: header(10) + tag_id(2) + num_positions(1) + positions(num_positions * 9) + num_anchors(1)
    // Each anchor: anchor_id(2) + distance(4) + nlos_flag(1) = 7 bytes
    const size_t position_size = sizeof(method_position_t);  // 9 bytes each
    const size_t anchor_size = sizeof(anchor_distance_t);    // 7 bytes each
    const size_t base_size = sizeof(msg_header_t) + sizeof(uint16_t) + sizeof(uint8_t) + 
                             (position_size * num_positions) + sizeof(uint8_t);
    
    uint8_t num_anchors_to_send = g_loc_system.active_anchor_count;
    const size_t max_anchors_in_buffer = (TX_BUF_LEN - base_size) / anchor_size;
    
    if (num_anchors_to_send > max_anchors_in_buffer) {
        num_anchors_to_send = max_anchors_in_buffer;
        DEBUG_PRINT("[BROADCAST] Limiting anchors from %d to %d to fit buffer\r\n", 
                    g_loc_system.active_anchor_count, num_anchors_to_send);
        DEBUG_FLUSH();
    }
    
    size_t msg_size = base_size + (anchor_size * num_anchors_to_send);
    
    // Safety check
    if (msg_size > TX_BUF_LEN) {
        DEBUG_PRINT("[BROADCAST] ERROR: Message size %d exceeds buffer size %d\r\n", 
                    (int)msg_size, TX_BUF_LEN);
        DEBUG_FLUSH();
        return -2;
    }
    
    // Build message manually in TX buffer to avoid struct padding issues
    uint8_t *ptr = g_tx_buffer;
    
    // Build header
    init_message_header((msg_header_t*)ptr, MSG_POSITION_BROADCAST, 0xFFFF);
    ptr += sizeof(msg_header_t);
    
    // Tag ID
    uint16_t tag_id = TAG_ID;
    memcpy(ptr, &tag_id, sizeof(uint16_t));
    ptr += sizeof(uint16_t);
    
    // Number of positions
    *ptr++ = num_positions;
    
    // Write positions for each enabled method
    #if USE_AEKF
    {
        float aekf_x, aekf_y, aekf_vx, aekf_vy;
        aekf_get_position(&g_loc_system.aekf, &aekf_x, &aekf_y, &aekf_vx, &aekf_vy);
        
        uint8_t method_id = METHOD_AEKF;
        *ptr++ = method_id;
        memcpy(ptr, &aekf_x, sizeof(float));
        ptr += sizeof(float);
        memcpy(ptr, &aekf_y, sizeof(float));
        ptr += sizeof(float);
    }
    #endif
    
    #if USE_NA_AEKF
    {
        float na_aekf_x, na_aekf_y, na_aekf_vx, na_aekf_vy;
        na_aekf_get_position(&g_loc_system.na_aekf, &na_aekf_x, &na_aekf_y, &na_aekf_vx, &na_aekf_vy);
        
        uint8_t method_id = METHOD_NA_AEKF;
        *ptr++ = method_id;
        memcpy(ptr, &na_aekf_x, sizeof(float));
        ptr += sizeof(float);
        memcpy(ptr, &na_aekf_y, sizeof(float));
        ptr += sizeof(float);
    }
    #endif
    
    #if USE_EKF
    {
        float ekf_x, ekf_y, ekf_vx, ekf_vy;
        ekf_get_position(&g_loc_system.ekf, &ekf_x, &ekf_y, &ekf_vx, &ekf_vy);
        
        uint8_t method_id = METHOD_EKF;
        *ptr++ = method_id;
        memcpy(ptr, &ekf_x, sizeof(float));
        ptr += sizeof(float);
        memcpy(ptr, &ekf_y, sizeof(float));
        ptr += sizeof(float);
    }
    #endif
    
    // Number of anchors
    *ptr++ = num_anchors_to_send;
    
    // Distances to each anchor with NLOS flag
    for (int i = 0; i < num_anchors_to_send && i < MAX_ANCHORS; i++) {
        uint16_t anchor_id = g_loc_system.active_anchors[i].anchor_id;
        float distance = g_loc_system.distances[i];
        uint8_t nlos_flag = (uint8_t)g_loc_system.active_anchors[i].los_nlos_prediction;
        
        // Debug: Print what we're about to send
        DEBUG_PRINT("[BROADCAST] Anchor %d: 0x%04X, distance=%.3f, nlos=%d\r\n", 
                    i, anchor_id, distance, nlos_flag);
        DEBUG_FLUSH();
        
        // Handle invalid distances
        if (isnan(distance) || isinf(distance)) {
            DEBUG_PRINT("[BROADCAST] WARNING: Anchor %d has NaN/Inf distance, using 0.0\r\n", i);
            DEBUG_FLUSH();
            distance = 0.0f;
        }
        
        // Write anchor_id (2 bytes)
        memcpy(ptr, &anchor_id, sizeof(uint16_t));
        ptr += sizeof(uint16_t);
        
        // Write distance (4 bytes)
        memcpy(ptr, &distance, sizeof(float));
        ptr += sizeof(float);
        
        // Write NLOS flag (1 byte)
        *ptr++ = nlos_flag;
    }
    
    // Verify we wrote the correct amount
    size_t bytes_written = ptr - g_tx_buffer;
    if (bytes_written != msg_size) {
        DEBUG_PRINT("[BROADCAST] ERROR: Bytes written (%d) != msg_size (%d)\r\n",
                    (int)bytes_written, (int)msg_size);
        DEBUG_FLUSH();
        return -3;
    }
    
    DEBUG_PRINT("[BROADCAST] Sending: %d positions, %d anchors, size=%d bytes\r\n",
                num_positions, num_anchors_to_send, (int)msg_size);
    DEBUG_FLUSH();
    
    // Send the broadcast directly from buffer
    uint16_t frame_len = (uint16_t)(msg_size + 2);  // +2 for CRC
    dwt_writetxdata(frame_len, g_tx_buffer, 0);
    dwt_writetxfctrl(frame_len, 0, 1);
    
    tx_int_flag = 0;
    int result = dwt_starttx(DWT_START_TX_IMMEDIATE);
    
    if (result == DWT_SUCCESS) {
        // Wait for transmission to complete
        uint32_t timeout = get_system_time_us() + 5000; // 5ms timeout
        while (!tx_int_flag && get_system_time_us() < timeout) {
            deca_sleep(1);
        }
        
        if (tx_int_flag) {
            tx_int_flag = 0;
            DEBUG_PRINT("[BROADCAST] Sent %d positions with %d anchor distances\r\n",
                        num_positions, num_anchors_to_send);
            DEBUG_FLUSH();
            return 0; // Success
        } else {
            DEBUG_PRINT("[BROADCAST] TX timeout\r\n");
            DEBUG_FLUSH();
            return -2;
        }
    }
    
    DEBUG_PRINT("[BROADCAST] Failed to start TX: %d\r\n", result);
    DEBUG_FLUSH();
    return -3;
}

