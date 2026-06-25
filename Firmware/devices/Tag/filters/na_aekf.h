/*----------------------------------------------------------------------------
*  @file    na_aekf.h
*  @brief   NLOS-Aware Adaptive Extended Kalman Filter (NA-AEKF)
*
*           The NA-AEKF adapts Q and R matrices based on innovation sequences
*           and uses NLOS information to weight measurement noise - increasing
*           R for NLOS measurements to reduce their influence
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef NA_AEKF_H
#define NA_AEKF_H

#include <stdint.h>
#include <stdbool.h>
#include "core/config.h"

// Forward declaration - anchor_info_t is defined in core/types.h
struct anchor_info_s;
typedef struct anchor_info_s anchor_info_t;

/* ===== NLOS-AWARE ADAPTIVE EXTENDED KALMAN FILTER (NA-AEKF) ===== */
typedef struct {
    float state[AEKF_STATE_DIM];                    // State vector: [x, y, vx, vy]
    float P[AEKF_STATE_DIM][AEKF_STATE_DIM];        // Covariance matrix (4x4)
    float Q[AEKF_STATE_DIM][AEKF_STATE_DIM];        // Process noise covariance (4x4) - adaptively updated
    float R[AEKF_MAX_MEASUREMENTS];                 // Measurement noise variance (one per anchor) - adaptively updated
    bool is_initialized;                            // Filter initialization flag
    uint32_t last_update_us;                        // Last update timestamp
    float dt;                                       // Time step since last update (seconds)
    float nlos_factor;                              // Scaling factor for NLOS measurements (default 10.0)
} na_aekf_state_t;

/* ===== FUNCTION DECLARATIONS ===== */
int na_aekf_init(na_aekf_state_t *na_aekf, float initial_x, float initial_y, float nlos_factor);
int na_aekf_predict(na_aekf_state_t *na_aekf, float dt);
int na_aekf_update(na_aekf_state_t *na_aekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, const int *is_nlos, uint8_t num_measurements);
void na_aekf_get_position(const na_aekf_state_t *na_aekf, float *x, float *y, float *vx, float *vy);

#endif // NA_AEKF_H

