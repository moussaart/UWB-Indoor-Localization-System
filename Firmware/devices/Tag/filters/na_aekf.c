/*----------------------------------------------------------------------------
*  @file    na_aekf.c
*  @brief   NLOS-Aware Adaptive Extended Kalman Filter (NA-AEKF) Implementation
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

#include <math.h>
#include <stddef.h>
#include <stdio.h>
#include "core/types.h"  // Include types.h first to get anchor_info_t definition
#include "filters/na_aekf.h"
#include "core/config.h"
#include "utils/time.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn na_aekf_init()
*
* @brief Initialize NLOS-Aware Adaptive Extended Kalman Filter
*
* @param na_aekf NA-AEKF state structure
* @param initial_x Initial x position (meters)
* @param initial_y Initial y position (meters)
* @param nlos_factor Scaling factor for NLOS measurements (default 10.0)
* @return 0 on success, negative on error
*/
int na_aekf_init(na_aekf_state_t *na_aekf, float initial_x, float initial_y, float nlos_factor) {
    if (na_aekf == NULL) {
        return -1;
    }
    
    // Initialize state vector: [x, y, vx, vy]
    na_aekf->state[0] = initial_x;  // x
    na_aekf->state[1] = initial_y;  // y
    na_aekf->state[2] = 0.0f;       // vx (initial velocity)
    na_aekf->state[3] = 0.0f;       // vy (initial velocity)
    
    // Initialize covariance matrix P (large uncertainty initially)
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    na_aekf->P[i][j] = 10.0f;  // Position uncertainty: 10m^2
                } else {
                    na_aekf->P[i][j] = 1.0f;   // Velocity uncertainty: 1 (m/s)^2
                }
            } else {
                na_aekf->P[i][j] = 0.0f;       // No cross-correlation initially
            }
        }
    }
    
    // Initialize process noise covariance Q
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    na_aekf->Q[i][j] = 0.1f;   // Position process noise: 0.1 m^2
                } else {
                    na_aekf->Q[i][j] = 0.1f;   // Velocity process noise: 0.1 (m/s)^2
                }
            } else {
                na_aekf->Q[i][j] = 0.0f;
            }
        }
    }
    
    // Initialize measurement noise variance R (one per anchor)
    for (int i = 0; i < MAX_ANCHORS; i++) {
        na_aekf->R[i] = 0.09f;  // Variance = (0.3m)^2 = 0.09 m^2
    }
    
    // Store NLOS factor
    na_aekf->nlos_factor = (nlos_factor > 0.0f) ? nlos_factor : 10.0f;
    
    na_aekf->is_initialized = true;
    na_aekf->last_update_us = get_system_time_us();
    na_aekf->dt = 0.0f;
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn na_aekf_predict()
*
* @brief NA-AEKF prediction step (motion model)
*
* @param na_aekf NA-AEKF state structure
* @param dt Time step in seconds
* @return 0 on success, negative on error
*/
int na_aekf_predict(na_aekf_state_t *na_aekf, float dt) {
    if (na_aekf == NULL || !na_aekf->is_initialized) {
        return -1;
    }
    
    if (dt < 0.0f || dt > 1.0f) {  // Sanity check: dt should be reasonable
        return -2;
    }
    
    // Motion model: constant velocity
    float x = na_aekf->state[0];
    float y = na_aekf->state[1];
    float vx = na_aekf->state[2];
    float vy = na_aekf->state[3];
    
    // Predict state
    na_aekf->state[0] = x + vx * dt;
    na_aekf->state[1] = y + vy * dt;
    na_aekf->state[2] = vx;  // Velocity unchanged (constant velocity model)
    na_aekf->state[3] = vy;
    
    // State transition matrix F
    float F[AEKF_STATE_DIM][AEKF_STATE_DIM];
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            if (i == j) {
                F[i][j] = 1.0f;
            } else if (i == 0 && j == 2) {
                F[i][j] = dt;  // x depends on vx
            } else if (i == 1 && j == 3) {
                F[i][j] = dt;  // y depends on vy
            } else {
                F[i][j] = 0.0f;
            }
        }
    }
    
    // Predict covariance: P = F * P * F^T + Q
    float P_new[AEKF_STATE_DIM][AEKF_STATE_DIM];
    float temp[AEKF_STATE_DIM][AEKF_STATE_DIM];
    
    // temp = F * P
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            temp[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                temp[i][j] += F[i][k] * na_aekf->P[k][j];
            }
        }
    }
    
    // P_new = temp * F^T + Q
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            P_new[i][j] = na_aekf->Q[i][j];
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                P_new[i][j] += temp[i][k] * F[j][k];  // F^T[j][k] = F[k][j]
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            na_aekf->P[i][j] = P_new[i][j];
        }
    }
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn na_aekf_update()
*
* @brief NA-AEKF update step with NLOS-aware measurement weighting
*        Increases R (measurement noise) for NLOS measurements by nlos_factor
*
* @param na_aekf NA-AEKF state structure
* @param anchors Array of anchor information
* @param ranges Array of measured ranges (meters)
* @param valid Array indicating which measurements are valid
* @param is_nlos Array indicating NLOS status (0=LOS, 1=NLOS)
* @param num_measurements Number of measurements
* @return 0 on success, negative on error
*/
int na_aekf_update(na_aekf_state_t *na_aekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, const int *is_nlos, uint8_t num_measurements) {
    // Debug: Entry point
    DEBUG_PRINT("[NA-AEKF] Update called with %d measurements\r\n", num_measurements);
    DEBUG_FLUSH();
    
    // Parameter validation
    if (na_aekf == NULL || !na_aekf->is_initialized) {
        DEBUG_PRINT("[NA-AEKF] ERROR: na_aekf is NULL or not initialized\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (anchors == NULL || ranges == NULL || valid == NULL || is_nlos == NULL) {
        DEBUG_PRINT("[NA-AEKF] ERROR: NULL pointer passed\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    
    if (num_measurements == 0 || num_measurements > AEKF_MAX_MEASUREMENTS) {
        return -2;
    }
    
    // Count valid measurements
    uint8_t valid_count = 0;
    for (uint8_t i = 0; i < num_measurements; i++) {
        if (valid[i] && ranges[i] > 0.0f && ranges[i] < 100.0f) {
            valid_count++;
        }
    }
    
    if (valid_count == 0) {
        return -3;  // No valid measurements
    }
    
    float x = na_aekf->state[0];
    float y = na_aekf->state[1];
    
    // Build measurement vector z and measurement matrix H
    static float z[AEKF_MAX_MEASUREMENTS];
    static float h[AEKF_MAX_MEASUREMENTS];  // Predicted measurements
    static float H[AEKF_MAX_MEASUREMENTS][AEKF_STATE_DIM];
    static float R_diag[AEKF_MAX_MEASUREMENTS];
    static uint8_t anchor_indices[AEKF_MAX_MEASUREMENTS];
    static int nlos_flags[AEKF_MAX_MEASUREMENTS];  // Store NLOS flags for valid measurements
    
    // Initialize arrays
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        z[i] = 0.0f;
        h[i] = 0.0f;
        R_diag[i] = 0.0f;
        anchor_indices[i] = 0;
        nlos_flags[i] = 0;
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            H[i][j] = 0.0f;
        }
    }
    
    uint8_t meas_idx = 0;
    for (uint8_t i = 0; i < num_measurements; i++) {
        if (valid[i] && ranges[i] > 0.0f && ranges[i] < 100.0f) {
            float xi = anchors[i].x;
            float yi = anchors[i].y;
            
            // Predicted range
            float dx = x - xi;
            float dy = y - yi;
            float r_pred = sqrtf(dx*dx + dy*dy);
            
            // Avoid division by zero
            if (r_pred < 0.01f) {
                r_pred = 0.01f;
            }
            
            // Predicted measurement
            h[meas_idx] = r_pred;
            
            // Measurement residual (innovation)
            z[meas_idx] = ranges[i] - r_pred;
            
            // Measurement Jacobian H
            H[meas_idx][0] = dx / r_pred;  // dh/dx
            H[meas_idx][1] = dy / r_pred;  // dh/dy
            H[meas_idx][2] = 0.0f;          // dh/dvx
            H[meas_idx][3] = 0.0f;          // dh/dvy
            
            // Measurement noise (will be adapted)
            R_diag[meas_idx] = na_aekf->R[i];
            
            // Store NLOS flag for this measurement
            nlos_flags[meas_idx] = is_nlos[i];
            
            // Store mapping from measurement index to original anchor index
            anchor_indices[meas_idx] = i;
            
            meas_idx++;
        }
    }
    
    // ===== ADAPTIVE R AND Q UPDATE (based on innovation) =====
    // Compute HP = H * P for innovation covariance calculation
    static float HP[AEKF_MAX_MEASUREMENTS][AEKF_STATE_DIM];
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                HP[i][j] += H[i][k] * na_aekf->P[k][j];
            }
        }
    }
    
    // Compute HPH^T (predicted innovation covariance)
    static float HPH[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            HPH[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            HPH[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                HPH[i][j] += HP[i][k] * H[j][k];
            }
        }
    }
    
    // Adapt R (measurement noise covariance) based on innovation
    // KEY DIFFERENCE: Apply NLOS factor to increase R for NLOS measurements
    for (int i = 0; i < valid_count; i++) {
        // Innovation covariance estimate: outer product of innovation
        float innovation_cov_ii = z[i] * z[i];
        
        // Estimate new R: R_new = innovation_cov - HPH^T
        float R_new_ii = innovation_cov_ii - HPH[i][i];
        
        // Apply NLOS factor: If NLOS, multiply R by nlos_factor to reduce measurement weight
        if (nlos_flags[i] == 1) {
            R_new_ii *= na_aekf->nlos_factor;
            DEBUG_PRINT("[NA-AEKF] Anchor %d is NLOS, R scaled by %.1f\r\n", anchor_indices[i], na_aekf->nlos_factor);
        }
        
        // Clip to reasonable bounds (0.05 to 10.0 m^2, or higher if NLOS scaled)
        float max_R = (nlos_flags[i] == 1) ? 100.0f : 10.0f;  // Higher max for NLOS
        if (R_new_ii < 0.05f) {
            R_new_ii = 0.05f;
        } else if (R_new_ii > max_R) {
            R_new_ii = max_R;
        }
        
        // Smoothing: R = 0.7 * R_old + 0.3 * R_new
        R_diag[i] = 0.7f * R_diag[i] + 0.3f * R_new_ii;
        
        // Ensure minimum value
        if (R_diag[i] < 1e-6f) {
            R_diag[i] = 1e-6f;
        }
        
        // Update na_aekf->R using the anchor index mapping
        uint8_t anchor_idx = anchor_indices[i];
        na_aekf->R[anchor_idx] = R_diag[i];
    }
    
    // Adapt Q (process noise covariance) based on innovation magnitude
    float innovation_norm_sq = 0.0f;
    for (int i = 0; i < valid_count; i++) {
        innovation_norm_sq += z[i] * z[i];
    }
    float innovation_norm = sqrtf(innovation_norm_sq);
    
    // Scaling factor based on innovation magnitude
    float scaling_factor = innovation_norm / (float)valid_count;
    if (scaling_factor < 1.0f) {
        scaling_factor = 1.0f;
    } else if (scaling_factor > 5.0f) {
        scaling_factor = 5.0f;
    }
    
    // Adapt Q: Q_new = Q * scaling_factor, then smooth
    static float Q_new[AEKF_STATE_DIM][AEKF_STATE_DIM];
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            Q_new[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            float Q_old = na_aekf->Q[i][j];
            Q_new[i][j] = Q_old * scaling_factor;
            na_aekf->Q[i][j] = 0.7f * Q_old + 0.3f * Q_new[i][j];
            
            // Clip Q values to reasonable bounds
            if (i == j) {
                if (i < 2) {
                    if (na_aekf->Q[i][j] < 0.01f) na_aekf->Q[i][j] = 0.01f;
                    if (na_aekf->Q[i][j] > 2.0f) na_aekf->Q[i][j] = 2.0f;
                } else {
                    if (na_aekf->Q[i][j] < 0.01f) na_aekf->Q[i][j] = 0.01f;
                    if (na_aekf->Q[i][j] > 1.0f) na_aekf->Q[i][j] = 1.0f;
                }
            } else {
                if (na_aekf->Q[i][j] > 0.1f) na_aekf->Q[i][j] = 0.1f;
                if (na_aekf->Q[i][j] < -0.1f) na_aekf->Q[i][j] = -0.1f;
            }
        }
    }
    
    // Kalman gain: K = P * H^T * (H * P * H^T + R)^(-1)
    // Compute S = H * P * H^T + R (innovation covariance)
    static float S[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            S[i][j] = 0.0f;
        }
    }
    
    // Compute S = HPH + R (using updated R_diag)
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S[i][j] = HPH[i][j];
            if (i == j) {
                S[i][j] += R_diag[i];
            }
        }
    }
    
    // Invert S using Gaussian elimination with partial pivoting
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            if (S[i][j] != S[i][j] || S[i][j] > 1e10f || S[i][j] < -1e10f) {
                return -5;  // Invalid matrix values
            }
        }
    }
    
    static float S_inv[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            S_inv[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = (i == j) ? 1.0f : 0.0f;
        }
    }
    
    // Create augmented matrix [S | I] for Gaussian elimination
    static float aug[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS * 2];
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS * 2; j++) {
            aug[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            aug[i][j] = S[i][j];
            aug[i][j + valid_count] = (i == j) ? 1.0f : 0.0f;
        }
    }
    
    // Forward elimination with partial pivoting
    for (int i = 0; i < valid_count; i++) {
        int pivot_row = i;
        float max_val = fabsf(aug[i][i]);
        for (int k = i + 1; k < valid_count; k++) {
            float val = fabsf(aug[k][i]);
            if (val > max_val) {
                max_val = val;
                pivot_row = k;
            }
        }
        
        if (max_val < 1e-6f) {
            return -4;  // Singular matrix
        }
        
        if (max_val != max_val || max_val > 1e10f) {
            return -5;
        }
        
        if (pivot_row != i) {
            for (int j = 0; j < valid_count * 2; j++) {
                float temp = aug[i][j];
                aug[i][j] = aug[pivot_row][j];
                aug[pivot_row][j] = temp;
            }
        }
        
        float pivot_val = aug[i][i];
        if (fabsf(pivot_val) < 1e-10f) {
            return -4;
        }
        
        for (int k = i + 1; k < valid_count; k++) {
            float factor = aug[k][i] / pivot_val;
            if (factor != factor || factor > 1e10f || factor < -1e10f) {
                return -5;
            }
            for (int j = i; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Back substitution
    for (int i = valid_count - 1; i >= 0; i--) {
        float pivot = aug[i][i];
        if (fabsf(pivot) < 1e-6f) {
            return -4;
        }
        
        if (pivot != pivot || pivot > 1e10f || pivot < -1e10f) {
            return -5;
        }
        
        for (int j = 0; j < valid_count * 2; j++) {
            aug[i][j] /= pivot;
            if (aug[i][j] != aug[i][j] || aug[i][j] > 1e10f || aug[i][j] < -1e10f) {
                return -5;
            }
        }
        
        for (int k = i - 1; k >= 0; k--) {
            float factor = aug[k][i];
            if (factor != factor || factor > 1e10f || factor < -1e10f) {
                return -5;
            }
            for (int j = 0; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Extract inverse matrix from augmented matrix
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = aug[i][j + valid_count];
        }
    }
    
    // Compute Kalman gain K = P * H^T * S_inv
    static float K[AEKF_STATE_DIM][AEKF_MAX_MEASUREMENTS];
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            K[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            K[i][j] = 0.0f;
            for (int k = 0; k < valid_count; k++) {
                float PHt = 0.0f;
                for (int l = 0; l < AEKF_STATE_DIM; l++) {
                    PHt += na_aekf->P[i][l] * H[k][l];
                }
                K[i][j] += PHt * S_inv[k][j];
            }
        }
    }
    
    // Update state: x = x + K * z
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            na_aekf->state[i] += K[i][j] * z[j];
        }
    }
    
    // Update covariance: P = (I - K * H) * P
    static float IKH[AEKF_STATE_DIM][AEKF_STATE_DIM];
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            IKH[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            IKH[i][j] = (i == j) ? 1.0f : 0.0f;
            for (int k = 0; k < valid_count; k++) {
                IKH[i][j] -= K[i][k] * H[k][j];
            }
        }
    }
    
    static float P_new[AEKF_STATE_DIM][AEKF_STATE_DIM];
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            P_new[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                P_new[i][j] += IKH[i][k] * na_aekf->P[k][j];
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            na_aekf->P[i][j] = P_new[i][j];
        }
    }
    
    DEBUG_PRINT("[NA-AEKF] Update completed successfully\r\n");
    DEBUG_FLUSH();
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn na_aekf_get_position()
*
* @brief Get current position and velocity from NA-AEKF state
*
* @param na_aekf NA-AEKF state structure
* @param x Output x position
* @param y Output y position
* @param vx Output x velocity
* @param vy Output y velocity
*/
void na_aekf_get_position(const na_aekf_state_t *na_aekf, float *x, float *y, float *vx, float *vy) {
    if (na_aekf == NULL || !na_aekf->is_initialized) {
        if (x) *x = 0.0f;
        if (y) *y = 0.0f;
        if (vx) *vx = 0.0f;
        if (vy) *vy = 0.0f;
        return;
    }
    
    if (x) *x = na_aekf->state[0];
    if (y) *y = na_aekf->state[1];
    if (vx) *vx = na_aekf->state[2];
    if (vy) *vy = na_aekf->state[3];
}

