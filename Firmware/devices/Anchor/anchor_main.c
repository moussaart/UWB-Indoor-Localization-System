/*! ----------------------------------------------------------------------------
*  @file    anchor_main.c
*  @brief   Indoor Localization System - Complete Anchor Slave Implementation
*
*           Full anchor implementation for indoor positioning system featuring:
*           - Anchor as Slave: responds to tag discovery and slot assignments
*           - TDMA compliance: operates within assigned time slots
*           - SS-TWR responder: provides precise timestamps for distance calculation
*           - Protocol support: handles discovery, slot assignment, and ranging
*           - Error handling: robust operation with automatic recovery
*
*           System Flow:
*           1. Listen: Continuously listen for tag discovery requests
*           2. Respond: Send capability information to tags during discovery
*           3. Assignment: Receive and process TDMA slot assignments
*           4. Ranging: Respond to polls within assigned time slots
*           5. Recovery: Handle errors and maintain operation
*
* @attention
*
* Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
*
* All rights reserved.
*
* @author Taha Moussa
*/
#include "sdk_config.h" 
#include <stdio.h>
#include <string.h>
#include <math.h>
#include "FreeRTOS.h"
#include "task.h"
#include "deca_device_api.h"
#include "deca_regs.h"
#include "port_platform.h"
#include "anchor_main.h"

/* ===== GLOBAL SYSTEM VARIABLES ===== */
anchor_system_t g_anchor_system;
uint8_t g_anchor_rx_buffer[RX_BUF_LEN];
uint8_t g_anchor_tx_buffer[TX_BUF_LEN];

/* ===== LEGACY COMPATIBILITY ===== */
static uint8 frame_seq_nb = 0;
static uint32 status_reg = 0;
typedef unsigned long long uint64;
static uint64 poll_rx_ts;
static uint64 resp_tx_ts;

/* ===== CONSTANTS ===== */
#define UUS_TO_DWT_TIME 65536
#define ALL_MSG_SN_IDX 2
#define ALL_MSG_COMMON_LEN 10
#define POLL_RX_TO_RESP_TX_DLY_UUS 3100  // Increased for nRF52 processing time (was 1100)
#define RESP_TX_BACKOFF_UUS 500
#define RESP_TX_MAX_ATTEMPTS 3           // Reduced attempts since we start with longer delay
#define RNG_DELAY_MS 80

#define APP_NAME "Indoor Localization Anchor v2.0"

/* ===== UTILITY FUNCTIONS ===== */

/**
 * @brief Get current system time in microseconds
 */
uint32_t get_system_time_us(void) {
    return (uint32_t)(xTaskGetTickCount() * 1000); // Convert ticks to microseconds
}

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
    header->src_addr[0] = ANCHOR_ID & 0xFF;
    header->src_addr[1] = (ANCHOR_ID >> 8) & 0xFF;
    header->msg_type = msg_type;
}

/**
 * @brief Send a message via UWB
 */
int send_message(const void *msg, size_t len) {
    if (len > TX_BUF_LEN) {
        DEBUG_PRINTF("ERROR: Message too large (%d > %d)\r\n", (int)len, TX_BUF_LEN);
        return -1;
    }
    
    memcpy(g_anchor_tx_buffer, msg, len);
    dwt_writetxdata(len, g_anchor_tx_buffer, 0);
    dwt_writetxfctrl(len, 0, 1);
    
    int result = dwt_starttx(DWT_START_TX_IMMEDIATE);
    
    if (result == DWT_SUCCESS) {
        // Wait for transmission to complete
        while (!(dwt_read32bitreg(SYS_STATUS_ID) & SYS_STATUS_TXFRS)) {
            deca_sleep(1);
        }
        dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_TXFRS);
        return 0;
    }
    
    return -1;
}

/**
 * @brief Receive a message with timeout
 */
int receive_message(void *msg, size_t max_len, uint32_t timeout_ms) {
    uint32_t start_time = get_system_time_us();
    uint32_t timeout_us = timeout_ms * 1000;
    
    // Enable reception
    dwt_rxenable(DWT_START_RX_IMMEDIATE);
    
    // Poll for reception
    while (get_system_time_us() - start_time < timeout_us) {
        status_reg = dwt_read32bitreg(SYS_STATUS_ID);
        
        if (status_reg & SYS_STATUS_RXFCG) {
            // Frame received successfully
            dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_RXFCG);
            
            uint32_t frame_len = dwt_read32bitreg(RX_FINFO_ID) & RX_FINFO_RXFL_MASK_1023;
            // Frame length includes 2-byte CRC, but we only want the data
            // Read frame_len-2 bytes to exclude CRC
            uint32_t data_len = (frame_len >= 2) ? (frame_len - 2) : 0;
            if (data_len > 0 && data_len <= max_len && data_len <= RX_BUF_LEN) {
                dwt_readrxdata(g_anchor_rx_buffer, data_len, 0);
                memcpy(msg, g_anchor_rx_buffer, data_len);
                return (int)data_len;
            } else {
                return -2; // Frame too large
            }
        }
        
        if (status_reg & (SYS_STATUS_ALL_RX_TO | SYS_STATUS_ALL_RX_ERR)) {
            // Clear error flags
            dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_RX_ERR | SYS_STATUS_ALL_RX_TO);
            return -3; // Timeout or error
        }
        
        deca_sleep(1);
    }
    
    dwt_forcetrxoff(); // Stop reception
    return -1; // Timeout
}

/**
 * @brief Parse message header from received buffer
 */
void parse_message_header(const uint8_t *buffer, msg_header_t *header) {
    memcpy(header, buffer, sizeof(msg_header_t));
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn anchor_system_init()
*
* @brief Initialize the anchor system
*
* @return 0 on success, negative on error
*/
int anchor_system_init(void) {
    DEBUG_PRINTF("=== Anchor System Initialization ===\r\n");
    DEBUG_PRINTF("Anchor ID: 0x%04X\r\n", ANCHOR_ID);
    DEBUG_PRINTF("Position: (%.1f, %.1f, %.1f)\r\n", ANCHOR_POSITION_X, ANCHOR_POSITION_Y, ANCHOR_POSITION_Z);
    
    // Initialize system structure
    memset(&g_anchor_system, 0, sizeof(anchor_system_t));
    
    // Set anchor configuration
    g_anchor_system.anchor_id = ANCHOR_ID;
    g_anchor_system.x = ANCHOR_POSITION_X;
    g_anchor_system.y = ANCHOR_POSITION_Y;
    g_anchor_system.z = ANCHOR_POSITION_Z;
    
    // Set initial state
    g_anchor_system.state = ANCHOR_STATE_IDLE;
    g_anchor_system.system_time_us = get_system_time_us();
    g_anchor_system.slot_assigned = false;
    g_anchor_system.last_poll_time_us = get_system_time_us();
    
    DEBUG_PRINTF("Anchor initialized. Listening for discovery requests...\r\n");
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn handle_discovery_request()
*
* @brief Handle tag discovery request
*/
int handle_discovery_request(const msg_tag_discover_t *discover_msg) {
    DEBUG_DISCOVERY_PRINTF("Discovery request from Tag 0x%04X\r\n", discover_msg->tag_id);
    
    g_anchor_system.state = ANCHOR_STATE_DISCOVERY;
    
    // Send response after a brief delay to avoid collisions
    deca_sleep(10 + ((ANCHOR_ID & 0x0F) * 5)); // 10-85ms stagger based on ID
    
    msg_anchor_ack_t ack_msg;
    init_message_header(&ack_msg.header, MSG_ANCHOR_ACK, discover_msg->tag_id);
    ack_msg.anchor_id = g_anchor_system.anchor_id;
    ack_msg.rssi_dbm = -45; // Simulated good signal strength
    ack_msg.channel_quality = 85; // Simulated good quality
    
    if (send_message(&ack_msg, sizeof(ack_msg)) == 0) {
        g_anchor_system.discovery_responses++;
        g_anchor_system.last_poll_time_us = get_system_time_us();
        DEBUG_DISCOVERY_PRINTF("Sent discovery response to Tag 0x%04X\r\n", discover_msg->tag_id);
        return 0;
    }
    
    DEBUG_PRINTF("Failed to send discovery response\r\n");
    return -1;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn anchor_system_run()
*
* @brief Main anchor state machine
*/
void anchor_system_run(void) {
    uint8_t message_buffer[RX_BUF_LEN];
    msg_header_t header;
    
    switch (g_anchor_system.state) {
        case ANCHOR_STATE_IDLE:
        case ANCHOR_STATE_DISCOVERY:
            // Listen for discovery requests or slot assignments
            {
                int received_len = receive_message(message_buffer, sizeof(message_buffer), 100);
                
                if (received_len > 0) {
                    parse_message_header(message_buffer, &header);
                    
                    switch (header.msg_type) {
                        case MSG_TAG_DISCOVER:
                            handle_discovery_request((const msg_tag_discover_t*)message_buffer);
                            break;
                            
                        case MSG_POSITION_BROADCAST:
                            #if ENABLE_POSITION_BROADCAST_RX
                            {
                                handle_position_broadcast(message_buffer, received_len);
                            }
                            #endif
                            break;
                            
                        case MSG_SLOT_ASSIGN:
                            // Handle slot assignment
                            {
                                msg_slot_assign_t *slot_msg = (msg_slot_assign_t*)message_buffer;
                                DEBUG_PRINTF("Slot assignment received from Tag 0x%04X\r\n", slot_msg->tag_id);
                                
                                // Check if this slot assignment is for us
                                bool found_slot = false;
                                for (int i = 0; i < slot_msg->num_anchors; i++) {
                                    if (slot_msg->slots[i].anchor_id == g_anchor_system.anchor_id) {
                                        g_anchor_system.slot_assigned = true;
                                        g_anchor_system.assigned_slot_order = slot_msg->slots[i].slot_order;
                                        g_anchor_system.epoch_start_us = slot_msg->epoch_start_us;
                                        g_anchor_system.slot_start_us = slot_msg->slots[i].slot_start_us;
                                        g_anchor_system.slot_duration_ms = slot_msg->slots[i].slot_duration_ms;
                                        g_anchor_system.active_tag_id = slot_msg->tag_id;
                                        found_slot = true;
                                        
                                        DEBUG_PRINTF("  Slot %d assigned to us (Anchor 0x%04X)\r\n", 
                                               slot_msg->slots[i].slot_order, g_anchor_system.anchor_id);
                                        DEBUG_PRINTF("  Epoch starts at: %lu, Slot starts at: +%lu us\r\n",
                                               slot_msg->epoch_start_us, slot_msg->slots[i].slot_start_us);
                                        break;
                                    }
                                }
                                
                                if (found_slot) {
                                    g_anchor_system.state = ANCHOR_STATE_SLOT_ASSIGNED;
                                    g_anchor_system.last_poll_time_us = get_system_time_us(); // Reset timeout
                                } else {
                                    DEBUG_PRINTF("  Slot assignment not for us, staying in discovery\r\n");
                                }
                            }
                            break;
                            
                        default:
                            // Ignore other message types
                            break;
                    }
                }
            }
            break;
            
        case ANCHOR_STATE_SLOT_ASSIGNED:
            // Check for timeout - if no poll in 5 seconds, return to discovery
            {
                uint32_t current_time = get_system_time_us();
                if (g_anchor_system.slot_assigned && 
                    (current_time - g_anchor_system.last_poll_time_us) > POLL_TIMEOUT_US) {
                    DEBUG_PRINTF("Poll timeout - returning to discovery mode\r\n");
                    g_anchor_system.slot_assigned = false;
                    g_anchor_system.state = ANCHOR_STATE_IDLE;
                    break;
                }
                
                // Listen for polls OR new discovery requests (for tag restarts)
                static int idle_count = 0;
                int received_len = receive_message(message_buffer, sizeof(message_buffer), 50);
                
                if (received_len > 0) {
                    parse_message_header(message_buffer, &header);
                    
                    switch (header.msg_type) {
                        case MSG_TAG_DISCOVER:
                            // Handle new discovery (tag restart scenario)
                            DEBUG_DISCOVERY_PRINTF("New discovery while assigned - tag restarted\r\n");
                            g_anchor_system.slot_assigned = false;
                            g_anchor_system.state = ANCHOR_STATE_DISCOVERY;
                            handle_discovery_request((const msg_tag_discover_t*)message_buffer);
                            break;
                            
                        case MSG_POLL:
                            {
                                msg_poll_t *poll_msg = (msg_poll_t*)message_buffer;
                                DEBUG_RANGING_PRINTF("Poll for anchor 0x%04X (we are 0x%04X)\r\n", 
                                       poll_msg->target_anchor_id, g_anchor_system.anchor_id);
                                if (poll_msg->target_anchor_id == g_anchor_system.anchor_id) {
                                    DEBUG_RANGING_PRINTF("Handling poll from tag\r\n");
                                    handle_poll_and_respond(poll_msg);
                                }
                            }
                            break;
                            
                        case MSG_FINAL:
                            {
                                msg_final_t *final_msg = (msg_final_t*)message_buffer;
                                DEBUG_RANGING_PRINTF("Final message from Tag 0x%04X (seq=%lu)\r\n", 
                                       final_msg->tag_id, final_msg->seq_number);
                                // Anchor can optionally calculate distance here if needed
                                // For now, tag calculates it, but we acknowledge receipt
                            }
                            break;
                            
                        case MSG_POSITION_BROADCAST:
                            #if ENABLE_POSITION_BROADCAST_RX
                            {
                                handle_position_broadcast(message_buffer, received_len);
                            }
                            #endif
                            break;
                            
                        default:
                            DEBUG_PRINTF("Unexpected message type 0x%02X in SLOT_ASSIGNED state\r\n", header.msg_type);
                            break;
                    }
                    idle_count = 0;  // Reset idle counter
                } else if (received_len < 0) {
                    DEBUG_PRINTF("Anchor receive error: %d\r\n", received_len);
                    idle_count++;
                } else {
                    // No message received
                    idle_count++;
                    if (idle_count % 50 == 0) {  // Print every ~2.5 seconds
                        DEBUG_PRINTF("Anchor 0x%04X listening for polls (state: SLOT_ASSIGNED, idle: %d)\r\n", 
                               g_anchor_system.anchor_id, idle_count);
                    }
                }
            }
            break;
            
        case ANCHOR_STATE_ERROR:
            DEBUG_PRINTF("Anchor in error state, resetting...\r\n");
            g_anchor_system.state = ANCHOR_STATE_IDLE;
            deca_sleep(1000);
            break;
            
        default:
            g_anchor_system.state = ANCHOR_STATE_ERROR;
            break;
    }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn anchor_task_function()
*
* @brief FreeRTOS task function for anchor system
*/
void anchor_task_function(void *pvParameter) {
    UNUSED_PARAMETER(pvParameter);
    
    DEBUG_PRINTF("\n" APP_NAME " - Starting...\r\n");
    
    // Initialize the system
    if (anchor_system_init() != 0) {
        DEBUG_PRINTF("FATAL: Anchor initialization failed\r\n");
        vTaskDelete(NULL);
        return;
    }
    
    dwt_setleds(DWT_LEDS_ENABLE);
    
    // Main task loop
    while (true) {
        anchor_system_run();
        vTaskDelay(pdMS_TO_TICKS(5));
    }
}

/* ===== LEGACY COMPATIBILITY FUNCTIONS ===== */

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ss_resp_run()
*
* @brief Legacy compatibility function - redirects to new system
*/
int ss_resp_run(void) {
    static bool system_initialized = false;
    
    if (!system_initialized) {
        anchor_system_init();
        system_initialized = true;
    }
    
    anchor_system_run();
    return 1;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn get_rx_timestamp_u64()
*
* @brief Get the RX time-stamp in a 64-bit variable (legacy compatibility)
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
* @fn resp_msg_set_ts()
*
* @brief Fill a given timestamp field (legacy compatibility)
*/
static void resp_msg_set_ts(uint8_t *ts_field, const uint64_t ts) {
  int i;
    for (i = 0; i < 4; i++) {
    ts_field[i] = (ts >> (i * 8)) & 0xFF;
  }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ss_responder_task_function()
*
* @brief Legacy task function - redirects to new system
*/
void ss_responder_task_function(void *pvParameter) {
    anchor_task_function(pvParameter);
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn get_tx_timestamp_u64()
*
* @brief Get the TX time-stamp in a 64-bit variable (needed for anchor)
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
* @fn handle_position_broadcast()
*
* @brief Handle position broadcast message from tag
*
* @param[in] message_buffer  Pointer to the raw message buffer
* @param[in] message_len     Actual length of the received message
*
* @return 0 on success, negative on error
*/
int handle_position_broadcast(const uint8_t *message_buffer, int message_len) {
    #if ENABLE_POSITION_BROADCAST_RX
    if (message_buffer == NULL || message_len < 0) {
        return -1;
    }
    
    // Calculate absolute minimum message size (header + tag_id + num_positions + at least 1 position + num_anchors)
    // header(10) + tag_id(2) + num_positions(1) = 13 bytes minimum before positions
    const size_t header_size = sizeof(msg_header_t) + sizeof(uint16_t) + sizeof(uint8_t);
    if (message_len < (int)header_size) {
        DEBUG_POSITION_PRINTF("[ERROR] Broadcast message too short: %d bytes (min %d)\r\n", message_len, (int)header_size);
        return -2;
    }
    
    // Parse fixed fields manually to avoid struct alignment issues
    const uint8_t *ptr = message_buffer;
    ptr += sizeof(msg_header_t);  // Skip header
    
    uint16_t tag_id;
    memcpy(&tag_id, ptr, sizeof(uint16_t));
    ptr += sizeof(uint16_t);
    
    // Number of position methods
    uint8_t num_positions = *ptr++;
    
    // Safety limit on positions
    if (num_positions > 3) {
        DEBUG_POSITION_PRINTF("[WARNING] num_positions=%d exceeds max, limiting to 3\r\n", num_positions);
        num_positions = 3;
    }
    
    // Parse positions for each method
    const char* method_names[] = {"aekf", "na_aekf", "ekf"};
    float positions_x[3] = {0.0f, 0.0f, 0.0f};
    float positions_y[3] = {0.0f, 0.0f, 0.0f};
    uint8_t method_ids[3] = {0, 0, 0};
    
    for (int i = 0; i < num_positions; i++) {
        // Check if we have enough bytes for this position (1 + 4 + 4 = 9 bytes)
        size_t current_offset = ptr - message_buffer;
        size_t bytes_remaining = message_len - current_offset;
        
        if (bytes_remaining < sizeof(method_position_t)) {
            DEBUG_POSITION_PRINTF("[ERROR] Position %d: Not enough bytes (need %d, have %d)\r\n",
                   i, (int)sizeof(method_position_t), (int)bytes_remaining);
            break;
        }
        
        method_ids[i] = *ptr++;
        memcpy(&positions_x[i], ptr, sizeof(float));
        ptr += sizeof(float);
        memcpy(&positions_y[i], ptr, sizeof(float));
        ptr += sizeof(float);
    }
    
    // Parse number of anchors
    size_t current_offset = ptr - message_buffer;
    if (current_offset >= (size_t)message_len) {
        DEBUG_POSITION_PRINTF("[ERROR] No bytes left for num_anchors\r\n");
        return -3;
    }
    
    uint8_t num_anchors = *ptr++;
    
    // Safety limit
    if (num_anchors > 10) {
        num_anchors = 10;
    }
    
    // Parse all anchors with NLOS flag
    uint16_t anchor_ids[10];
    float anchor_distances[10];
    uint8_t anchor_nlos[10];
    int valid_anchor_count = 0;
    
    for (int i = 0; i < num_anchors; i++) {
        current_offset = ptr - message_buffer;
        size_t bytes_remaining = message_len - current_offset;
        
        // Need 7 bytes per anchor: anchor_id(2) + distance(4) + nlos_flag(1)
        if (bytes_remaining < sizeof(anchor_distance_t)) {
            DEBUG_POSITION_PRINTF("[ERROR] Anchor %d: Not enough bytes (need %d, have %d)\r\n",
                   i, (int)sizeof(anchor_distance_t), (int)bytes_remaining);
            break;
        }
        
        uint16_t anchor_id;
        float distance_m;
        uint8_t nlos_flag;
        
        // Read anchor_id (2 bytes)
        memcpy(&anchor_id, ptr, sizeof(uint16_t));
        ptr += sizeof(uint16_t);
        
        // Read distance (4 bytes)
        memcpy(&distance_m, ptr, sizeof(float));
        ptr += sizeof(float);
        
        // Read NLOS flag (1 byte)
        nlos_flag = *ptr++;
        
        // Store data (filter out NaN/Inf)
        if (valid_anchor_count < 10 && !isnan(distance_m) && !isinf(distance_m)) {
            anchor_ids[valid_anchor_count] = anchor_id;
            anchor_distances[valid_anchor_count] = distance_m;
            anchor_nlos[valid_anchor_count] = nlos_flag;
            valid_anchor_count++;
        }
    }
    
    // Print in new format: P: aekf(x, y), na_aekf(x, y) | A1:dist:nlos, A2:dist:nlos
    POSITION_OUTPUT_PRINTF("P: ");
    
    // Print all positions with method names
    for (int i = 0; i < num_positions; i++) {
        uint8_t method_id = method_ids[i];
        const char* method_name = (method_id < 3) ? method_names[method_id] : "unknown";
        POSITION_OUTPUT_PRINTF("%s(%.3f, %.3f)", method_name, positions_x[i], positions_y[i]);
        if (i < num_positions - 1) {
            POSITION_OUTPUT_PRINTF(", ");
        }
    }
    
    POSITION_OUTPUT_PRINTF(" | ");
    
    // Print all anchor distances with NLOS status
    for (int i = 0; i < valid_anchor_count; i++) {
        // Extract anchor index from ID (e.g., 0x1001 -> 1, 0x1002 -> 2)
        uint8_t anchor_idx = (anchor_ids[i] & 0x000F);
        POSITION_OUTPUT_PRINTF("A%d:%.3f:%d", anchor_idx, anchor_distances[i], anchor_nlos[i]);
        if (i < valid_anchor_count - 1) {
            POSITION_OUTPUT_PRINTF(", ");
        }
    }
    POSITION_OUTPUT_PRINTF("\r\n");
    
    return 0;
    #else
    // Feature disabled, silently ignore
    UNUSED_PARAMETER(message_buffer);
    UNUSED_PARAMETER(message_len);
    return 0;
    #endif
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn handle_poll_and_respond()
*
* @brief Handle poll message and send response with proper timestamps (DS-TWR)
*/
int handle_poll_and_respond(const msg_poll_t *poll_msg) {
    uint64_t poll_rx_ts_u64;
    uint32_t poll_rx_ts_32;
    uint32_t resp_delay_uus = POLL_RX_TO_RESP_TX_DLY_UUS;
    uint32_t resp_tx_time = 0;
    uint64_t resp_tx_ts_u64 = 0;
    uint32_t resp_tx_ts_32 = 0;
    int ret = DWT_ERROR;
    int attempt;

    // Clear RX status first (clear all RX good status bits)
    uint32_t status = dwt_read32bitreg(SYS_STATUS_ID);
    dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_ALL_RX_GOOD);

    // Get poll reception timestamp (64-bit) and store lower 32 bits for messaging
    poll_rx_ts_u64 = get_rx_timestamp_u64();
    poll_rx_ts_32 = (uint32_t)(poll_rx_ts_u64 & 0xFFFFFFFFUL);

    // Prepare response message (common fields)
    msg_resp_t resp_msg;
    init_message_header(&resp_msg.header, MSG_RESP, poll_msg->tag_id);
    resp_msg.anchor_id = g_anchor_system.anchor_id;
    resp_msg.seq_number = poll_msg->seq_number;
    resp_msg.t2_anchor_rx_us = poll_rx_ts_32;
    resp_msg.rssi_dbm = -45;
    resp_msg.noise_floor = 100;

    // Attempt delayed transmission with backoff to ensure accurate timestamps
    for (attempt = 0; attempt < RESP_TX_MAX_ATTEMPTS; ++attempt) {
        uint64_t delay_dtu = (uint64_t)resp_delay_uus * UUS_TO_DWT_TIME;

        resp_tx_time = (uint32_t)((poll_rx_ts_u64 + delay_dtu) >> 8);
        dwt_setdelayedtrxtime(resp_tx_time);

        resp_tx_ts_u64 = (((uint64_t)(resp_tx_time & 0xFFFFFFFEUL)) << 8) + TX_ANT_DLY;
        resp_tx_ts_32 = (uint32_t)(resp_tx_ts_u64 & 0xFFFFFFFFUL);

        resp_msg.t3_anchor_tx_us = resp_tx_ts_32;
        resp_msg.reply_delay_us = (uint32_t)delay_dtu;

        memcpy(g_anchor_tx_buffer, &resp_msg, sizeof(resp_msg));
        dwt_writetxdata(sizeof(resp_msg), g_anchor_tx_buffer, 0);
        dwt_writetxfctrl(sizeof(resp_msg), 0, 1);

        ret = dwt_starttx(DWT_START_TX_DELAYED);
        if (ret == DWT_SUCCESS) {
            break;
        }

        resp_delay_uus += RESP_TX_BACKOFF_UUS;
    }

    if (ret != DWT_SUCCESS) {
        DEBUG_RANGING_PRINTF("Delayed TX scheduling failed after %d attempts\r\n", RESP_TX_MAX_ATTEMPTS);
        dwt_forcetrxoff();
        g_anchor_system.range_errors++;
        return -1;
    }

    // Wait for transmission to complete (with timeout)
    uint32_t start_wait = get_system_time_us();
    while (!(dwt_read32bitreg(SYS_STATUS_ID) & SYS_STATUS_TXFRS)) {
        if (get_system_time_us() - start_wait > 5000) { // 5ms timeout
            DEBUG_RANGING_PRINTF("Delayed TX wait timeout\r\n");
            dwt_forcetrxoff();
            g_anchor_system.range_errors++;
            return -1;
        }
        deca_sleep(1);
    }

    status = dwt_read32bitreg(SYS_STATUS_ID);
    if (status & SYS_STATUS_TXFRS) {
        dwt_write32bitreg(SYS_STATUS_ID, SYS_STATUS_TXFRS);

        // Read actual TX timestamp to verify
        uint64_t actual_tx_ts_u64 = get_tx_timestamp_u64();
        uint32_t actual_tx_ts_32 = (uint32_t)(actual_tx_ts_u64 & 0xFFFFFFFFUL);
        
        g_anchor_system.polls_received++;
        g_anchor_system.responses_sent++;
        g_anchor_system.last_poll_time_us = get_system_time_us();
        DEBUG_RANGING_PRINTF("Response sent: t2=%lu, t3=%lu (actual=%lu), delay=%lu us, attempt=%d\r\n",
               poll_rx_ts_32, resp_tx_ts_32, actual_tx_ts_32, resp_delay_uus, attempt + 1);
        return 0;
    }

    DEBUG_RANGING_PRINTF("Delayed TX failed to confirm\r\n");
    g_anchor_system.range_errors++;
    return -1;
}

/*****************************************************************************************************************************************************
* NOTES:
*
* This implementation provides a complete anchor slave for the indoor localization system:
*
* 1. ANCHOR AS SLAVE: The anchor responds to tag commands and operates within assigned time slots
*
* 2. DISCOVERY RESPONSE: Anchor listens for TAG_DISCOVER messages and responds with capabilities
*    - Provides anchor ID, signal strength, and link quality
*    - Staggered responses to avoid collisions
*    - Automatic return to listening state
*
* 3. SLOT ASSIGNMENT: Anchor receives and processes SLOT_ASSIGN messages
*    - Extracts timing information for TDMA operation
*    - Configures local slot parameters
*    - Prepares for ranging operations
*
* 4. SS-TWR RESPONDER: Anchor responds to POLL messages within assigned slots
*    - Precise timestamp recording (t2 reception, t3 transmission)
*    - Controlled reply delay for accurate TOF calculation
*    - Response includes all necessary timing information
*
* 5. ERROR HANDLING: Robust operation with automatic recovery
*    - Timeout handling for missed communications
*    - Automatic return to discovery listening
*    - Statistics tracking for performance monitoring
*
* 6. PROTOCOL COMPLIANCE: Full compatibility with tag master protocol
*    - JSON-like message structure
*    - IEEE 802.15.4 frame format
*    - Consistent addressing and sequence numbering
*
* MESSAGE HANDLING:
* - TAG_DISCOVER: Respond with anchor capabilities
* - SLOT_ASSIGN: Configure TDMA slot parameters
* - POLL: Provide SS-TWR response with timestamps
*
* TIMING ACCURACY:
* - Fixed processing delay (configurable)
* - Precise timestamp generation
* - Consistent reply timing for accurate ranging
*
* CONFIGURATION:
* - Anchor ID: Set ANCHOR_ID for each device
* - Position: Set ANCHOR_POSITION_X/Y/Z coordinates
* - Timing: Adjust delays and timeouts as needed
*
****************************************************************************************************************************************************/
 