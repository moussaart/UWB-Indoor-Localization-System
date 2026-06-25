/*----------------------------------------------------------------------------
*  @file    config.h
*  @brief   System Configuration Constants
*
*           All system-wide configuration constants and definitions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef CONFIG_H
#define CONFIG_H

/* ===== SYSTEM CONFIGURATION ===== */
#define MAX_ANCHORS 10              // Maximum anchors system can handle
#define MIN_ANCHORS_FOR_2D 3       // Minimum anchors needed for 2D positioning
#define MIN_ANCHORS_FOR_3D 4        // Minimum anchors needed for 3D positioning
#define TAG_ID 0x1234               // This tag's unique ID

/* ===== TIMING CONFIGURATION ===== */
#define DISCOVERY_WINDOW_MS 500     // Discovery phase duration
#define SLOT_DURATION_MS 15         // Duration of each anchor slot
#define GUARD_TIME_MS 5             // Guard time between slots
#define POLL_TIMEOUT_MS 15          // Timeout waiting for response (increased for 3100µs anchor delay)
#define MAX_RETRIES_PER_SLOT 2      // Max retries per anchor per round
// Note: Round period is calculated dynamically based on active_anchor_count
// Formula: (SLOT_DURATION_MS + GUARD_TIME_MS) * active_anchor_count
#define ROUND_PERIOD_MS ((SLOT_DURATION_MS + GUARD_TIME_MS) * MAX_ANCHORS) // Maximum round period (for reference)

/* ===== BUFFER SIZES ===== */
#define RX_BUF_LEN 128             // Increased for enhanced position broadcast (3 methods + 10 anchors)
#define TX_BUF_LEN 128

/* ===== DS-TWR CONSTANTS ===== */
#define UUS_TO_DWT_TIME 65536
#define SPEED_OF_LIGHT 299702547.0          // Speed of light in m/s
#define FREQ_OFFSET_MULTIPLIER (998.4e6/2.0/1024.0/131072.0) // For clock offset calculation
#define RESP_RX_TO_FINAL_TX_DLY_UUS 3100    // Delay from response RX to final TX (per reference code)
#define ALL_MSG_SN_IDX 2
#define ALL_MSG_COMMON_LEN 10

/* ===== ADAPTIVE EXTENDED KALMAN FILTER (AEKF) ===== */
#define AEKF_STATE_DIM 4         // [x, y, vx, vy] - position and velocity in 2D
#define AEKF_MAX_MEASUREMENTS MAX_ANCHORS  // Maximum number of range measurements per update (supports all anchors)

/* ===== EXTENDED KALMAN FILTER (EKF) ===== */
#define EKF_STATE_DIM 4         // [x, y, vx, vy] - position and velocity in 2D
#define EKF_MAX_MEASUREMENTS MAX_ANCHORS  // Maximum number of range measurements per update (supports all anchors)

/* ===== FILTER CONTROLLERS ===== */
/* Set to 1 to use the filter, 0 to disable it */
#define USE_AEKF 1              // Adaptive Extended Kalman Filter (adapts Q and R)
#define USE_NA_AEKF 1           // NLOS-Aware Adaptive Extended Kalman Filter
#define USE_EKF 1               // Standard Extended Kalman Filter (fixed Q and R)

/* ===== MOVING AVERAGE FILTER CONFIGURATION ===== */
#define MOVING_AVERAGE_ENABLED 1        // Set to 1 to enable moving average filter, 0 to disable
#define MOVING_AVERAGE_WINDOW_SIZE 5   // Number of measurements to average (must be >= 1)

/* ===== NLOS-AWARE ADAPTIVE EXTENDED KALMAN FILTER (NA-AEKF) CONFIGURATION ===== */
#define NLOS_FACTOR 100.0f

/* ===== ENERGY MEASUREMENT CONFIGURATION ===== */
#define ENERGY_MEASUREMENT_ENABLED 1    // Set to 1 to enable energy measurement, 0 to disable
#define ESTIMATED_CURRENT_MA 15.0f      // Estimated MCU current during filter computation (mA)

/* ===== DEBUG CONFIGURATION ===== */
#define DEBUG_ENABLED 0        // Set to 1 to enable debug output, 0 to disable

#if DEBUG_ENABLED
    #define DEBUG_PRINT(...) printf(__VA_ARGS__)
    #define DEBUG_FLUSH() fflush(stdout)
#else
    #define DEBUG_PRINT(...) ((void)0)
    #define DEBUG_FLUSH() ((void)0)
#endif

#endif // CONFIG_H

