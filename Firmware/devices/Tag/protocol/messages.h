/*----------------------------------------------------------------------------
*  @file    messages.h
*  @brief   Message Protocol Definitions
*
*           All message type definitions and structures for UWB communication
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef MESSAGES_H
#define MESSAGES_H

#include <stdint.h>
#include <stdbool.h>
#include "core/config.h"

/* ===== MESSAGE PROTOCOL ===== */
// Message types
typedef enum {
    MSG_TAG_DISCOVER = 0xD0,
    MSG_ANCHOR_ACK = 0xD1,
    MSG_SLOT_ASSIGN = 0xD2,
    MSG_RANGE_REPORT = 0xD3,
    MSG_POSITION_BROADCAST = 0xD4,  // Tag position and distances broadcast
    MSG_POLL = 0xE0,           // Keep compatible with existing
    MSG_RESP = 0xE1,           // Keep compatible with existing
    MSG_FINAL = 0xE2          // DS-TWR final message
} msg_type_t;

// Basic message header (compatible with existing frame format)
typedef struct {
    uint8_t frame_ctrl[2];     // 0x41, 0x88
    uint8_t seq_num;
    uint8_t pan_id[2];         // 0xCA, 0xDE
    uint8_t dest_addr[2];
    uint8_t src_addr[2];
    uint8_t msg_type;          // Function code
} __attribute__((packed)) msg_header_t;

// Discovery messages
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint32_t timestamp_us;     // When discovery started
} __attribute__((packed)) msg_tag_discover_t;

typedef struct {
    msg_header_t header;
    uint16_t anchor_id;
    int16_t rssi_dbm;          // Signal strength for anchor selection
    uint8_t channel_quality;   // Link quality indicator
} __attribute__((packed)) msg_anchor_ack_t;

// Slot assignment
typedef struct {
    uint16_t anchor_id;
    uint8_t slot_order;        // 1, 2, 3...
    uint32_t slot_start_us;    // Slot start time relative to epoch
    uint16_t slot_duration_ms;
} __attribute__((packed)) anchor_slot_t;

typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint32_t epoch_start_us;   // Absolute timing reference
    uint8_t num_anchors;
    anchor_slot_t slots[MAX_ANCHORS];    // Up to MAX_ANCHORS anchors
} __attribute__((packed)) msg_slot_assign_t;

// Enhanced ranging messages
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint16_t target_anchor_id;
    uint32_t seq_number;
    uint32_t t1_tag_tx_us;     // Tag transmission timestamp
} __attribute__((packed)) msg_poll_t;

typedef struct {
    msg_header_t header;
    uint16_t anchor_id;
    uint32_t seq_number;
    uint32_t t2_anchor_rx_us;  // Anchor reception timestamp
    uint32_t t3_anchor_tx_us;  // Anchor transmission timestamp
    uint32_t reply_delay_us;   // t3 - t2 for SS-TWR calculation
    int16_t rssi_dbm;
    uint16_t noise_floor;
} __attribute__((packed)) msg_resp_t;

typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint16_t target_anchor_id;
    uint32_t seq_number;
    uint32_t t1_poll_tx_us;    // Tag poll TX timestamp
    uint32_t t4_resp_rx_us;    // Tag response RX timestamp
    uint32_t t5_final_tx_us;   // Tag final TX timestamp
} __attribute__((packed)) msg_final_t;

// Position reporting
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint16_t anchor_id;
    float distance_m;
    float variance;
    uint32_t timestamp_us;
} __attribute__((packed)) msg_range_report_t;

// Position broadcast message (enhanced format with NLOS and multi-method positions)

// Distance to single anchor with NLOS status
typedef struct {
    uint16_t anchor_id;
    float distance_m;          // Distance to this anchor
    uint8_t nlos_flag;         // 0 = LOS, 1 = NLOS
} __attribute__((packed)) anchor_distance_t;

// Method-specific position (for each enabled filter)
typedef struct {
    uint8_t method_id;         // 0 = AEKF, 1 = NA_AEKF, 2 = EKF
    float pos_x;               // X position in meters
    float pos_y;               // Y position in meters
} __attribute__((packed)) method_position_t;

// Method ID definitions
#define METHOD_AEKF     0
#define METHOD_NA_AEKF  1
#define METHOD_EKF      2

typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint8_t num_positions;               // Number of position methods included
    method_position_t positions[3];      // Up to 3 methods (AEKF, NA_AEKF, EKF)
    uint8_t num_anchors;                 // Number of anchor distances included
    anchor_distance_t distances[MAX_ANCHORS];  // Distances to each anchor with NLOS
} __attribute__((packed)) msg_position_broadcast_t;

#endif // MESSAGES_H

