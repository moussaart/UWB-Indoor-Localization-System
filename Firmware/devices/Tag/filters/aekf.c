/*----------------------------------------------------------------------------
*  @file    ekf.c
*  @brief   Adaptive Extended Kalman Filter (AEKF) Implementation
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

#include <math.h>
#include <stddef.h>
#include <stdio.h>
#include "core/types.h"  // Include types.h first to get anchor_info_t definition
#include "filters/aekf.h"
#include "core/config.h"
#include "utils/time.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn aekf_init()
*
* @brief Initialize Adaptive Extended Kalman Filter
*
* @param aekf AEKF state structure
* @param initial_x Initial x position (meters)
* @param initial_y Initial y position (meters)
* @return 0 on success, negative on error
*/
int aekf_init(aekf_state_t *aekf, float initial_x, float initial_y) {
    if (aekf == NULL) {
        return -1;
    }
    
    // Initialize state vector: [x, y, vx, vy]
    aekf->state[0] = initial_x;  // x
    aekf->state[1] = initial_y;  // y
    aekf->state[2] = 0.0f;       // vx (initial velocity)
    aekf->state[3] = 0.0f;       // vy (initial velocity)
    
    // Initialize covariance matrix P (large uncertainty initially)
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    aekf->P[i][j] = 10.0f;  // Position uncertainty: 10m^2
                } else {
                    aekf->P[i][j] = 1.0f;   // Velocity uncertainty: 1 (m/s)^2
                }
            } else {
                aekf->P[i][j] = 0.0f;       // No cross-correlation initially
            }
        }
    }
    
    // Initialize process noise covariance Q
    // Process noise represents uncertainty in motion model
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    aekf->Q[i][j] = 0.1f;   // Position process noise: 0.1 m^2
                } else {
                    aekf->Q[i][j] = 0.1f;   // Velocity process noise: 0.5 (m/s)^2
                }
            } else {
                aekf->Q[i][j] = 0.0f;
            }
        }
    }
    
    // Initialize measurement noise variance R (one per anchor)
    // Typical UWB range measurement noise: 0.1-0.3m standard deviation
    for (int i = 0; i < MAX_ANCHORS; i++) {
        aekf->R[i] = 0.09f;  // Variance = (0.3m)^2 = 0.09 m^2
    }
    
    aekf->is_initialized = true;
    aekf->last_update_us = get_system_time_us();
    aekf->dt = 0.0f;
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn aekf_predict()
*
* @brief AEKF prediction step (motion model)
*
* @param aekf AEKF state structure
* @param dt Time step in seconds
* @return 0 on success, negative on error
*/
int aekf_predict(aekf_state_t *aekf, float dt) {
    if (aekf == NULL || !aekf->is_initialized) {
        return -1;
    }
    
    if (dt < 0.0f || dt > 1.0f) {  // Sanity check: dt should be reasonable
        return -2;
    }
    
    // Motion model: constant velocity
    // x_new = x + vx * dt
    // y_new = y + vy * dt
    // vx_new = vx (constant)
    // vy_new = vy (constant)
    
    float x = aekf->state[0];
    float y = aekf->state[1];
    float vx = aekf->state[2];
    float vy = aekf->state[3];
    
    // Predict state
    aekf->state[0] = x + vx * dt;
    aekf->state[1] = y + vy * dt;
    aekf->state[2] = vx;  // Velocity unchanged (constant velocity model)
    aekf->state[3] = vy;
    
    // State transition matrix F (Jacobian of motion model)
    // F = [1  0  dt  0 ]
    //     [0  1  0   dt]
    //     [0  0  1   0 ]
    //     [0  0  0   1 ]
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
                temp[i][j] += F[i][k] * aekf->P[k][j];
            }
        }
    }
    
    // P_new = temp * F^T + Q
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            P_new[i][j] = aekf->Q[i][j];
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                P_new[i][j] += temp[i][k] * F[j][k];  // F^T[j][k] = F[k][j]
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            aekf->P[i][j] = P_new[i][j];
        }
    }
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn aekf_update()
*
* @brief AEKF update step (measurement model) with adaptive Q and R matrices
*        Adapts Q and R based on innovation sequences before computing Kalman gain
*
* @param aekf AEKF state structure
* @param anchors Array of anchor information
* @param ranges Array of measured ranges (meters)
* @param valid Array indicating which measurements are valid
* @param num_measurements Number of measurements
* @return 0 on success, negative on error
*/
int aekf_update(aekf_state_t *aekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, uint8_t num_measurements) {
    // Debug: Entry point
    DEBUG_PRINT("[AEKF] Update called with %d measurements\r\n", num_measurements);
    DEBUG_FLUSH();
    
    // Detailed parameter validation
    if (aekf == NULL) {
        DEBUG_PRINT("[AEKF] ERROR: aekf is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (!aekf->is_initialized) {
        DEBUG_PRINT("[AEKF] ERROR: aekf not initialized (is_initialized=%d)\r\n", aekf->is_initialized);
        DEBUG_FLUSH();
        return -1;
    }
    if (anchors == NULL) {
        DEBUG_PRINT("[AEKF] ERROR: anchors is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (ranges == NULL) {
        DEBUG_PRINT("[AEKF] ERROR: ranges is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (valid == NULL) {
        DEBUG_PRINT("[AEKF] ERROR: valid is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    
    if (num_measurements == 0 || num_measurements > AEKF_MAX_MEASUREMENTS) {
        return -2;
    }
    
    // Count valid measurements
    uint8_t valid_count = 0;
    for (uint8_t i = 0; i < num_measurements; i++) {
        if (valid[i] && ranges[i] > 0.0f && ranges[i] < 100.0f) {  // Sanity check
            valid_count++;
        }
    }
    
    if (valid_count == 0) {
        return -3;  // No valid measurements
    }
    
    // Measurement model: h(x) = sqrt((x - xi)^2 + (y - yi)^2)
    // Jacobian H[i] = [dx/dx, dx/dy, dx/dvx, dx/dvy] for measurement i
    // H[i] = [(x-xi)/r, (y-yi)/r, 0, 0] where r = sqrt((x-xi)^2 + (y-yi)^2)
    
    float x = aekf->state[0];
    float y = aekf->state[1];
    
    // Build measurement vector z and measurement matrix H
    // Use static to avoid stack overflow
    static float z[AEKF_MAX_MEASUREMENTS];
    static float h[AEKF_MAX_MEASUREMENTS];  // Predicted measurements
    static float H[AEKF_MAX_MEASUREMENTS][AEKF_STATE_DIM];
    static float R_diag[AEKF_MAX_MEASUREMENTS];
    static uint8_t anchor_indices[AEKF_MAX_MEASUREMENTS];  // Map from meas_idx to original anchor index
    
    // Initialize arrays to zero (important when valid_count changes between calls)
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        z[i] = 0.0f;
        h[i] = 0.0f;
        R_diag[i] = 0.0f;
        anchor_indices[i] = 0;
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
            R_diag[meas_idx] = aekf->R[i];
            
            // Store mapping from measurement index to original anchor index
            anchor_indices[meas_idx] = i;
            
            meas_idx++;
        }
    }
    
    // ===== ADAPTIVE R AND Q UPDATE (based on innovation) =====
    // Compute HP = H * P for innovation covariance calculation
    static float HP[AEKF_MAX_MEASUREMENTS][AEKF_STATE_DIM];
    // Initialize HP to zero
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                HP[i][j] += H[i][k] * aekf->P[k][j];
            }
        }
    }
    
    // Compute HPH^T (predicted innovation covariance)
    static float HPH[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    // Initialize HPH to zero
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            HPH[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            HPH[i][j] = 0.0f;
            for (int k = 0; k < AEKF_STATE_DIM; k++) {
                HPH[i][j] += HP[i][k] * H[j][k];  // H^T[j][k] = H[k][j]
            }
        }
    }
    
    // Adapt R (measurement noise covariance) based on innovation
    // R_new = innovation_cov - HPH^T, then clip and smooth
    for (int i = 0; i < valid_count; i++) {
        // Innovation covariance estimate: outer product of innovation
        float innovation_cov_ii = z[i] * z[i];
        
        // Estimate new R: R_new = innovation_cov - HPH^T
        float R_new_ii = innovation_cov_ii - HPH[i][i];
        
        // Clip to reasonable bounds (0.05 to 10.0 m^2)
        if (R_new_ii < 0.05f) {
            R_new_ii = 0.05f;
        } else if (R_new_ii > 10.0f) {
            R_new_ii = 10.0f;
        }
        
        // Smoothing: R = 0.7 * R_old + 0.3 * R_new (similar to Python)
        R_diag[i] = 0.7f * R_diag[i] + 0.3f * R_new_ii;
        
        // Ensure minimum value
        if (R_diag[i] < 1e-6f) {
            R_diag[i] = 1e-6f;
        }
        
        // Update aekf->R using the anchor index mapping
        uint8_t anchor_idx = anchor_indices[i];
        aekf->R[anchor_idx] = R_diag[i];
    }
    
    // Adapt Q (process noise covariance) based on innovation magnitude
    // Calculate innovation norm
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
    // Initialize Q_new to zero
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            Q_new[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            // Store old Q before modification
            float Q_old = aekf->Q[i][j];
            
            // Compute new Q
            Q_new[i][j] = Q_old * scaling_factor;
            
            // Smoothing: Q = 0.7 * Q_old + 0.3 * Q_new
            aekf->Q[i][j] = 0.7f * Q_old + 0.3f * Q_new[i][j];
            
            // Clip Q values to reasonable bounds
            if (i == j) {
                if (i < 2) {
                    // Position process noise: 0.01 to 2.0 m^2
                    if (aekf->Q[i][j] < 0.01f) aekf->Q[i][j] = 0.01f;
                    if (aekf->Q[i][j] > 2.0f) aekf->Q[i][j] = 2.0f;
                } else {
                    // Velocity process noise: 0.01 to 1.0 (m/s)^2
                    if (aekf->Q[i][j] < 0.01f) aekf->Q[i][j] = 0.01f;
                    if (aekf->Q[i][j] > 1.0f) aekf->Q[i][j] = 1.0f;
                }
            } else {
                // Off-diagonal: keep small
                if (aekf->Q[i][j] > 0.1f) aekf->Q[i][j] = 0.1f;
                if (aekf->Q[i][j] < -0.1f) aekf->Q[i][j] = -0.1f;
            }
        }
    }
    
    // Kalman gain: K = P * H^T * (H * P * H^T + R)^(-1)
    // Compute S = H * P * H^T + R (innovation covariance)
    static float S[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    
    // Initialize S to zero
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            S[i][j] = 0.0f;
        }
    }
    
    // Compute S = HP * H^T + R (using updated R_diag)
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S[i][j] = HPH[i][j];  // Already computed above
            // Add measurement noise
            if (i == j) {
                S[i][j] += R_diag[i];
            }
        }
    }
    
    // Invert S using Gaussian elimination with partial pivoting
    // Debug: Check for NaN or Inf before inversion
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            if (S[i][j] != S[i][j] || S[i][j] > 1e10f || S[i][j] < -1e10f) {
                return -5;  // Invalid matrix values
            }
        }
    }
    // This supports matrices of any size up to MAX_ANCHORS
    static float S_inv[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS];
    
    // Initialize S_inv to zero first, then set identity for valid_count
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            S_inv[i][j] = 0.0f;
        }
    }
    // Set identity matrix for valid_count portion
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = (i == j) ? 1.0f : 0.0f;
        }
    }
    
    // Create augmented matrix [S | I] for Gaussian elimination
    // Use static to avoid stack overflow for large matrices
    static float aug[AEKF_MAX_MEASUREMENTS][AEKF_MAX_MEASUREMENTS * 2];
    // Initialize aug to zero first
    for (int i = 0; i < AEKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS * 2; j++) {
            aug[i][j] = 0.0f;
        }
    }
    // Fill in S and identity matrix
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            aug[i][j] = S[i][j];
            aug[i][j + valid_count] = (i == j) ? 1.0f : 0.0f;
        }
    }
    
    // Forward elimination with partial pivoting
    DEBUG_PRINT("[AEKF] Starting forward elimination\r\n");
    DEBUG_FLUSH();
    for (int i = 0; i < valid_count; i++) {
        // Find pivot (largest element in column)
        int pivot_row = i;
        float max_val = fabsf(aug[i][i]);
        for (int k = i + 1; k < valid_count; k++) {
            float val = fabsf(aug[k][i]);
            if (val > max_val) {
                max_val = val;
                pivot_row = k;
            }
        }
        
        // Check for singular matrix
        if (max_val < 1e-6f) {
            return -4;  // Singular matrix
        }
        
        // Check for NaN or Inf
        if (max_val != max_val || max_val > 1e10f) {
            return -5;  // Invalid matrix values
        }
        
        // Swap rows if needed
        if (pivot_row != i) {
            for (int j = 0; j < valid_count * 2; j++) {
                float temp = aug[i][j];
                aug[i][j] = aug[pivot_row][j];
                aug[pivot_row][j] = temp;
            }
        }
        
        // Eliminate column below pivot
        float pivot_val = aug[i][i];
        if (fabsf(pivot_val) < 1e-10f) {
            return -4;  // Singular matrix (pivot too small)
        }
        
        for (int k = i + 1; k < valid_count; k++) {
            float factor = aug[k][i] / pivot_val;
            // Check for NaN or Inf
            if (factor != factor || factor > 1e10f || factor < -1e10f) {
                return -5;  // Invalid factor
            }
            for (int j = i; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Back substitution
    DEBUG_PRINT("[AEKF] Starting back substitution\r\n");
    DEBUG_FLUSH();
    for (int i = valid_count - 1; i >= 0; i--) {
        // Normalize row
        float pivot = aug[i][i];
        if (fabsf(pivot) < 1e-6f) {
            return -4;  // Singular matrix
        }
        
        // Check for NaN or Inf
        if (pivot != pivot || pivot > 1e10f || pivot < -1e10f) {
            return -5;  // Invalid pivot
        }
        
        for (int j = 0; j < valid_count * 2; j++) {
            aug[i][j] /= pivot;
            // Check for NaN or Inf after division
            if (aug[i][j] != aug[i][j] || aug[i][j] > 1e10f || aug[i][j] < -1e10f) {
                return -5;  // Invalid value after division
            }
        }
        
        // Eliminate column above pivot
        for (int k = i - 1; k >= 0; k--) {
            float factor = aug[k][i];
            // Check for NaN or Inf
            if (factor != factor || factor > 1e10f || factor < -1e10f) {
                return -5;  // Invalid factor
            }
            for (int j = 0; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Extract inverse matrix from augmented matrix
    DEBUG_PRINT("[AEKF] Extracting inverse matrix\r\n");
    DEBUG_FLUSH();
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = aug[i][j + valid_count];
        }
    }
    
    // Compute Kalman gain K = P * H^T * S_inv
    DEBUG_PRINT("[AEKF] Computing Kalman gain\r\n");
    DEBUG_FLUSH();
    static float K[AEKF_STATE_DIM][AEKF_MAX_MEASUREMENTS];
    // Initialize K to zero
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_MAX_MEASUREMENTS; j++) {
            K[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            K[i][j] = 0.0f;
            for (int k = 0; k < valid_count; k++) {
                // P * H^T
                float PHt = 0.0f;
                for (int l = 0; l < AEKF_STATE_DIM; l++) {
                    PHt += aekf->P[i][l] * H[k][l];
                }
                K[i][j] += PHt * S_inv[k][j];
            }
        }
    }
    
    // Update state: x = x + K * z
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            aekf->state[i] += K[i][j] * z[j];
        }
    }
    
    // Update covariance: P = (I - K * H) * P
    static float IKH[AEKF_STATE_DIM][AEKF_STATE_DIM];
    // Initialize IKH to zero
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
                P_new[i][j] += IKH[i][k] * aekf->P[k][j];
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < AEKF_STATE_DIM; i++) {
        for (int j = 0; j < AEKF_STATE_DIM; j++) {
            aekf->P[i][j] = P_new[i][j];
        }
    }
    
    DEBUG_PRINT("[AEKF] Update completed successfully\r\n");
    DEBUG_FLUSH();
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn aekf_get_position()
*
* @brief Get current position and velocity from AEKF state
*
* @param aekf AEKF state structure
* @param x Output x position
* @param y Output y position
* @param vx Output x velocity
* @param vy Output y velocity
*/
void aekf_get_position(const aekf_state_t *aekf, float *x, float *y, float *vx, float *vy) {
    if (aekf == NULL || !aekf->is_initialized) {
        if (x) *x = 0.0f;
        if (y) *y = 0.0f;
        if (vx) *vx = 0.0f;
        if (vy) *vy = 0.0f;
        return;
    }
    
    if (x) *x = aekf->state[0];
    if (y) *y = aekf->state[1];
    if (vx) *vx = aekf->state[2];
    if (vy) *vy = aekf->state[3];
}
