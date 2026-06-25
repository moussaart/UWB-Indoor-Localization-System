/*! ----------------------------------------------------------------------------
 *  @file    anchor_messages.h
 *  @brief   UWB Indoor Localization - Message Definitions
 *
 *           Contains all message types and structures for the ranging protocol:
 *           - Message type enumerations
 *           - Message header structure
 *           - Discovery messages
 *           - Slot assignment messages
 *           - Ranging messages (Poll, Response, Final)
 *           - Position broadcast messages
 *
 * @attention
 *
 * Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
 * All rights reserved.
 *
 * @author Taha Moussa
 */

#ifndef ANCHOR_MESSAGES_H
#define ANCHOR_MESSAGES_H

#include <stdint.h>

/* ===== MESSAGE TYPES ===== */
typedef enum {
    MSG_TAG_DISCOVER = 0xD0,        // Discovery request from tag
    MSG_ANCHOR_ACK = 0xD1,          // Anchor acknowledgment
    MSG_SLOT_ASSIGN = 0xD2,         // TDMA slot assignment
    MSG_RANGE_REPORT = 0xD3,        // Range report
    MSG_POSITION_BROADCAST = 0xD4,  // Tag position broadcast
    MSG_POLL = 0xE0,                // Ranging poll
    MSG_RESP = 0xE1,                // Ranging response
    MSG_FINAL = 0xE2                // DS-TWR final message
} msg_type_t;

/* ===== BASIC MESSAGE HEADER ===== */
typedef struct {
    uint8_t frame_ctrl[2];     // 0x41, 0x88
    uint8_t seq_num;
    uint8_t pan_id[2];         // 0xCA, 0xDE
    uint8_t dest_addr[2];
    uint8_t src_addr[2];
    uint8_t msg_type;          // Function code
} __attribute__((packed)) msg_header_t;

/* ===== DISCOVERY MESSAGES ===== */

// Tag discovery request
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint32_t timestamp_us;
} __attribute__((packed)) msg_tag_discover_t;

// Anchor acknowledgment
typedef struct {
    msg_header_t header;
    uint16_t anchor_id;
    int16_t rssi_dbm;
    uint8_t channel_quality;
} __attribute__((packed)) msg_anchor_ack_t;

/* ===== SLOT ASSIGNMENT MESSAGES ===== */

// Individual anchor slot info
typedef struct {
    uint16_t anchor_id;
    uint8_t slot_order;
    uint32_t slot_start_us;
    uint16_t slot_duration_ms;
} __attribute__((packed)) anchor_slot_t;

// Slot assignment message
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint32_t epoch_start_us;
    uint8_t num_anchors;
    anchor_slot_t slots[3];
} __attribute__((packed)) msg_slot_assign_t;

/* ===== RANGING MESSAGES ===== */

// Poll message (tag -> anchor)
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint16_t target_anchor_id;
    uint32_t seq_number;
    uint32_t t1_tag_tx_us;
} __attribute__((packed)) msg_poll_t;

// Response message (anchor -> tag)
typedef struct {
    msg_header_t header;
    uint16_t anchor_id;
    uint32_t seq_number;
    uint32_t t2_anchor_rx_us;
    uint32_t t3_anchor_tx_us;
    uint32_t reply_delay_us;
    int16_t rssi_dbm;
    uint16_t noise_floor;
} __attribute__((packed)) msg_resp_t;

// Final message for DS-TWR (tag -> anchor)
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint16_t target_anchor_id;
    uint32_t seq_number;
    uint32_t t1_poll_tx_us;    // Tag poll TX timestamp
    uint32_t t4_resp_rx_us;    // Tag response RX timestamp
    uint32_t t5_final_tx_us;   // Tag final TX timestamp
} __attribute__((packed)) msg_final_t;

/* ===== POSITION BROADCAST MESSAGES ===== */

// Distance to single anchor with NLOS status
typedef struct {
    uint16_t anchor_id;
    float distance_m;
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

// Position broadcast (tag broadcasts multiple positions and anchor distances with NLOS)
typedef struct {
    msg_header_t header;
    uint16_t tag_id;
    uint8_t num_positions;               // Number of position methods included
    method_position_t positions[3];      // Up to 3 methods (AEKF, NA_AEKF, EKF)
    uint8_t num_anchors;                 // Number of anchor distances included
    anchor_distance_t distances[10];     // Distances to each anchor with NLOS (MAX_ANCHORS = 10)
} __attribute__((packed)) msg_position_broadcast_t;

#endif // ANCHOR_MESSAGES_H
