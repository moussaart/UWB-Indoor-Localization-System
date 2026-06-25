/*----------------------------------------------------------------------------
*  @file    ekf.h
*  @brief   Extended Kalman Filter (EKF)
*
*           Standard Extended Kalman Filter with fixed Q and R matrices
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef EKF_H
#define EKF_H

#include <stdint.h>
#include <stdbool.h>
#include "core/config.h"

// Forward declaration - anchor_info_t is defined in core/types.h
// We can't include types.h here because types.h includes this file
struct anchor_info_s;
typedef struct anchor_info_s anchor_info_t;

/* ===== EXTENDED KALMAN FILTER (EKF) ===== */
typedef struct {
    float state[EKF_STATE_DIM];        // State vector: [x, y, vx, vy]
    float P[EKF_STATE_DIM][EKF_STATE_DIM];  // Covariance matrix (4x4)
    float Q[EKF_STATE_DIM][EKF_STATE_DIM];  // Process noise covariance (4x4) - fixed
    float R[EKF_MAX_MEASUREMENTS];     // Measurement noise variance (one per anchor) - fixed
    bool is_initialized;                // EKF initialization flag
    uint32_t last_update_us;            // Last update timestamp
    float dt;                           // Time step since last update (seconds)
} ekf_state_t;

/* ===== FUNCTION DECLARATIONS ===== */
int ekf_init(ekf_state_t *ekf, float initial_x, float initial_y);
int ekf_predict(ekf_state_t *ekf, float dt);
int ekf_update(ekf_state_t *ekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, uint8_t num_measurements);
void ekf_get_position(const ekf_state_t *ekf, float *x, float *y, float *vx, float *vy);

#endif // EKF_H

