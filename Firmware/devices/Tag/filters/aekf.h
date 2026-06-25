/*----------------------------------------------------------------------------
*  @file    ekf.h
*  @brief   Adaptive Extended Kalman Filter (AEKF)
*
*           The AEKF adapts Q (process noise) and R (measurement noise) matrices automatically
*           based on innovation sequences to improve tracking performance in dynamic environments
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef AEKF_H
#define AEKF_H

#include <stdint.h>
#include <stdbool.h>
#include "core/config.h"

// Forward declaration - anchor_info_t is defined in core/types.h
// We can't include types.h here because types.h includes this file
struct anchor_info_s;
typedef struct anchor_info_s anchor_info_t;

/* ===== ADAPTIVE EXTENDED KALMAN FILTER (AEKF) ===== */
typedef struct {
    float state[AEKF_STATE_DIM];        // State vector: [x, y, vx, vy]
    float P[AEKF_STATE_DIM][AEKF_STATE_DIM];  // Covariance matrix (4x4)
    float Q[AEKF_STATE_DIM][AEKF_STATE_DIM];  // Process noise covariance (4x4) - adaptively updated
    float R[AEKF_MAX_MEASUREMENTS];     // Measurement noise variance (one per anchor) - adaptively updated
    bool is_initialized;                // EKF initialization flag
    uint32_t last_update_us;            // Last update timestamp
    float dt;                           // Time step since last update (seconds)
} aekf_state_t;

/* ===== FUNCTION DECLARATIONS ===== */
int aekf_init(aekf_state_t *aekf, float initial_x, float initial_y);
int aekf_predict(aekf_state_t *aekf, float dt);
int aekf_update(aekf_state_t *aekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, uint8_t num_measurements);
void aekf_get_position(const aekf_state_t *aekf, float *x, float *y, float *vx, float *vy);

#endif // AEKF_H

