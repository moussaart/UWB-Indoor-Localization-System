/*----------------------------------------------------------------------------
*  @file    types.h
*  @brief   System Type Definitions
*
*           All system data structures, enums, and type definitions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef TYPES_H
#define TYPES_H

#include <stdint.h>
#include <stdbool.h>
#include "config.h"
#include "filters/aekf.h"
#include "filters/na_aekf.h"
#include "filters/ekf.h"
#include "filters/moving_average.h"

/* ===== SYSTEM STATE ===== */
typedef enum {
    STATE_INIT,
    STATE_DISCOVERY,
    STATE_SLOT_ASSIGNMENT,
    STATE_RANGING,
    STATE_POSITION_CALC,
    STATE_ERROR
} system_state_t;

/* ===== RANGING DIAGNOSTIC DATA ===== */
typedef struct {
    double distance;
    uint16_t rxpacc;
    uint16_t max_noise;
    uint16_t max_growth_cir;
    uint16_t fp_amp1;
    uint16_t fp_amp2;
    uint16_t fp_amp3;
    uint16_t std_noise;
    uint16_t first_path_index;
    int los_nlos_flag;  // 0 = LOS, 1 = NLOS
} ranging_data_t;

/* ===== ANCHOR MANAGEMENT ===== */
typedef struct anchor_info_s {
    uint16_t anchor_id;
    float x, y, z;             // Known position in meters
    bool is_active;            // Currently selected for ranging
    uint8_t slot_order;        // Assigned slot (1,2,3,...)
    uint32_t slot_start_us;    // When this anchor's slot starts
    int16_t last_rssi_dbm;     // Last measured signal strength
    uint8_t quality_score;     // Link quality (0-100)
    uint32_t last_range_time_us; // Last successful range
    float last_distance_m;     // Last measured distance
    uint8_t consecutive_failures; // Failed range attempts
    int los_nlos_prediction;   // 0 = LOS, 1 = NLOS
    ranging_data_t diagnostics; // Diagnostic data from last ranging
} anchor_info_t;

/* ===== POSITION STRUCTURE ===== */
typedef struct {
    float x, y, z;             // Calculated position
    float variance_x, variance_y, variance_z; // Position uncertainty
    uint32_t timestamp_us;     // When position was calculated
    bool is_valid;             // Position calculation successful
    uint8_t num_anchors_used;  // How many anchors contributed
} position_t;

/* ===== MAIN SYSTEM STRUCTURE ===== */
typedef struct {
    // System state
    system_state_t state;
    uint32_t system_time_us;   // Local system time reference
    uint32_t epoch_start_us;   // TDMA epoch reference
    
    // Discovery
    uint32_t discovery_start_us;
    uint8_t discovered_count;
    anchor_info_t discovered_anchors[MAX_ANCHORS];
    
    // Active ranging
    uint8_t active_anchor_count;
    anchor_info_t active_anchors[MAX_ANCHORS];  // Currently selected anchors
    uint8_t current_slot;             // Which anchor slot we're in (0 to MAX_ANCHORS-1)
    uint32_t round_start_us;          // When current round started
    uint32_t next_slot_start_us;      // When next slot starts
    
    // Position calculation
    position_t current_position;
    float distances[MAX_ANCHORS];               // Last measured distances to active anchors
    bool distance_valid[MAX_ANCHORS];           // Which distances are valid
    uint32_t last_position_update_us;
    
    // Adaptive Extended Kalman Filter (AEKF)
    aekf_state_t aekf;
    
    // NLOS-Aware Adaptive Extended Kalman Filter (NA-AEKF)
    na_aekf_state_t na_aekf;
    
    // Extended Kalman Filter (EKF)
    ekf_state_t ekf;
    
    // Moving Average Filter
    moving_average_state_t moving_avg;
    
    // Statistics
    uint32_t total_rounds;
    uint32_t successful_ranges;
    uint32_t failed_ranges;
    uint32_t position_updates;
} localization_system_t;

/* ===== GLOBAL VARIABLES (extern) ===== */
extern localization_system_t g_loc_system;
extern uint8_t g_rx_buffer[RX_BUF_LEN];
extern uint8_t g_tx_buffer[TX_BUF_LEN];

#endif // TYPES_H

