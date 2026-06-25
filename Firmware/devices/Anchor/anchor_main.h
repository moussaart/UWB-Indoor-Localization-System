/*----------------------------------------------------------------------------
 *  @file    anchor_main.h
 *  @brief   UWB Indoor Localization - Anchor System Workflow
 *
 *           Anchor implementation for indoor positioning system:
 *           - Slave role: responds to tag commands
 *           - Discovery: responds to tag discovery requests
 *           - TDMA: operates within assigned time slots
 *           - SS-TWR/DS-TWR: provides precise timestamps for distance calculation
 *           - Protocol compatibility with tag master
 * 
 * @attention
 *
 * Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
 * All rights reserved.
 *
 * @author Taha Moussa
 */

#ifndef ANCHOR_MAIN_H
#define ANCHOR_MAIN_H

#include <stdint.h>
#include <stdbool.h>
#include "deca_device_api.h"

/* Include modular headers */
#include "anchor_messages.h"    // Message types and structures
#include "anchor_debug.h"       // Debug controller (0=off, 1=on)

/* ===== ANCHOR CONFIGURATION ===== */
#define ANCHOR_ID 0x1001            // This anchor's unique ID (configure per anchor)
#define ANCHOR_POSITION_X 0.5f      // This anchor's X position in meters
#define ANCHOR_POSITION_Y 1.3f      // This anchor's Y position in meters
#define ANCHOR_POSITION_Z 2.1f      // This anchor's Z position in meters

/* ===== TIMING CONFIGURATION ===== */
#define DISCOVERY_LISTEN_TIMEOUT_MS 100    // How long to listen for discovery
#define SLOT_RESPONSE_DELAY_US 1000        // Processing delay for SS-TWR response
#define MAX_SLOT_DURATION_MS 15            // Maximum expected slot duration
#define POLL_RESPONSE_TIMEOUT_MS 10        // Timeout waiting for poll in slot
#define POLL_TIMEOUT_US 5000000            // 5 seconds timeout - return to discovery if no polls

/* ===== POSITION BROADCAST CONFIGURATION ===== */
#define ENABLE_POSITION_BROADCAST_RX 1     // Set to 1 to enable position broadcast reception, 0 to disable

/* ===== ANCHOR STATE MANAGEMENT ===== */
typedef enum {
    ANCHOR_STATE_IDLE,           // Listening for discovery or commands
    ANCHOR_STATE_DISCOVERY,      // Responding to discovery requests
    ANCHOR_STATE_SLOT_ASSIGNED,  // Slot assigned, waiting for epoch
    ANCHOR_STATE_SLOT_ACTIVE,    // Operating in assigned slot
    ANCHOR_STATE_ERROR           // Error state
} anchor_state_t;

typedef struct {
    uint16_t anchor_id;          // This anchor's ID
    float x, y, z;               // This anchor's position
    
    // Current state
    anchor_state_t state;
    uint32_t system_time_us;     // Local time reference
    
    // Slot assignment
    bool slot_assigned;          // Whether we have an assigned slot
    uint8_t assigned_slot_order; // Our slot number (1, 2, 3)
    uint32_t epoch_start_us;     // When the TDMA epoch starts
    uint32_t slot_start_us;      // Our slot start time (relative to epoch)
    uint16_t slot_duration_ms;   // Duration of our slot
    uint16_t active_tag_id;      // Which tag assigned us the slot
    
    // Ranging statistics
    uint32_t discovery_responses; // Number of discovery responses sent
    uint32_t polls_received;      // Number of poll messages received
    uint32_t responses_sent;      // Number of responses sent
    uint32_t range_errors;        // Number of ranging errors
    uint32_t slot_timeouts;       // Number of slot timeouts
    
    // Last ranging info
    uint32_t last_poll_time_us;   // When last poll was received
    uint32_t last_resp_time_us;   // When last response was sent
    uint32_t last_reply_delay_us; // Last calculated reply delay
    int16_t last_rssi_dbm;        // Last measured RSSI
} anchor_system_t;

/* ===== BUFFER SIZES ===== */
#define RX_BUF_LEN 128             // Increased for enhanced position broadcast (3 methods + 10 anchors)
#define TX_BUF_LEN 128

/* ===== FUNCTION DECLARATIONS ===== */

// System initialization and main loop
int anchor_system_init(void);
void anchor_system_run(void);
void anchor_task_function(void *pvParameter);

// Discovery handling
int handle_discovery_request(const msg_tag_discover_t *discover_msg);
int send_discovery_response(uint16_t tag_id);

// Slot assignment handling
int handle_slot_assignment(const msg_slot_assign_t *slot_msg);
bool is_slot_for_us(const msg_slot_assign_t *slot_msg);

// TDMA slot operations
int wait_for_slot_start(void);
int listen_in_slot(void);
int handle_poll_message(const msg_poll_t *poll_msg);
int handle_poll_and_respond(const msg_poll_t *poll_msg);
int send_response_message(const msg_poll_t *poll_msg, uint32_t t2_rx_us, uint32_t t3_tx_us);

// Utility functions
uint32_t get_system_time_us(void);
int send_message(const void *msg, size_t len);
int receive_message(void *msg, size_t max_len, uint32_t timeout_ms);
void parse_message_header(const uint8_t *buffer, msg_header_t *header);
void init_message_header(msg_header_t *header, uint8_t msg_type, uint16_t dest_addr);

// Statistics and diagnostics
void print_anchor_stats(void);
void reset_anchor_stats(void);

// Position broadcast handling
int handle_position_broadcast(const uint8_t *message_buffer, int message_len);

// Legacy compatibility
int ss_resp_run(void);
static uint64_t get_rx_timestamp_u64(void);
static void resp_msg_set_ts(uint8_t *ts_field, const uint64_t ts);
void ss_responder_task_function(void *pvParameter);

/* ===== GLOBAL VARIABLES (extern) ===== */
extern anchor_system_t g_anchor_system;
extern uint8_t g_anchor_rx_buffer[RX_BUF_LEN];
extern uint8_t g_anchor_tx_buffer[TX_BUF_LEN];

#endif // ANCHOR_MAIN_H
