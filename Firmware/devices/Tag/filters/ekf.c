/*----------------------------------------------------------------------------
*  @file    ekf.c
*  @brief   Extended Kalman Filter (EKF) Implementation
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

#include <math.h>
#include <stddef.h>
#include <stdio.h>
#include "core/types.h"  // Include types.h first to get anchor_info_t definition
#include "filters/ekf.h"
#include "core/config.h"
#include "utils/time.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ekf_init()
*
* @brief Initialize Extended Kalman Filter
*
* @param ekf EKF state structure
* @param initial_x Initial x position (meters)
* @param initial_y Initial y position (meters)
* @return 0 on success, negative on error
*/
int ekf_init(ekf_state_t *ekf, float initial_x, float initial_y) {
    if (ekf == NULL) {
        return -1;
    }
    
    // Initialize state vector: [x, y, vx, vy]
    ekf->state[0] = initial_x;  // x
    ekf->state[1] = initial_y;  // y
    ekf->state[2] = 0.0f;       // vx (initial velocity)
    ekf->state[3] = 0.0f;       // vy (initial velocity)
    
    // Initialize covariance matrix P (large uncertainty initially)
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    ekf->P[i][j] = 10.0f;  // Position uncertainty: 10m^2
                } else {
                    ekf->P[i][j] = 1.0f;   // Velocity uncertainty: 1 (m/s)^2
                }
            } else {
                ekf->P[i][j] = 0.0f;       // No cross-correlation initially
            }
        }
    }
    
    // Initialize process noise covariance Q (FIXED - not adaptive)
    // Process noise represents uncertainty in motion model
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            if (i == j) {
                if (i < 2) {
                    ekf->Q[i][j] = 0.1f;   // Position process noise: 0.1 m^2
                } else {
                    ekf->Q[i][j] = 0.1f;   // Velocity process noise: 0.1 (m/s)^2
                }
            } else {
                ekf->Q[i][j] = 0.0f;
            }
        }
    }
    
    // Initialize measurement noise variance R (FIXED - not adaptive)
    // Typical UWB range measurement noise: 0.3m standard deviation
    for (int i = 0; i < MAX_ANCHORS; i++) {
        ekf->R[i] = 0.09f;  // Variance = (0.3m)^2 = 0.09 m^2
    }
    
    ekf->is_initialized = true;
    ekf->last_update_us = get_system_time_us();
    ekf->dt = 0.0f;
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ekf_predict()
*
* @brief EKF prediction step (motion model)
*
* @param ekf EKF state structure
* @param dt Time step in seconds
* @return 0 on success, negative on error
*/
int ekf_predict(ekf_state_t *ekf, float dt) {
    if (ekf == NULL || !ekf->is_initialized) {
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
    
    float x = ekf->state[0];
    float y = ekf->state[1];
    float vx = ekf->state[2];
    float vy = ekf->state[3];
    
    // Predict state
    ekf->state[0] = x + vx * dt;
    ekf->state[1] = y + vy * dt;
    ekf->state[2] = vx;  // Velocity unchanged (constant velocity model)
    ekf->state[3] = vy;
    
    // State transition matrix F (Jacobian of motion model)
    // F = [1  0  dt  0 ]
    //     [0  1  0   dt]
    //     [0  0  1   0 ]
    //     [0  0  0   1 ]
    float F[EKF_STATE_DIM][EKF_STATE_DIM];
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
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
    float P_new[EKF_STATE_DIM][EKF_STATE_DIM];
    float temp[EKF_STATE_DIM][EKF_STATE_DIM];
    
    // temp = F * P
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            temp[i][j] = 0.0f;
            for (int k = 0; k < EKF_STATE_DIM; k++) {
                temp[i][j] += F[i][k] * ekf->P[k][j];
            }
        }
    }
    
    // P_new = temp * F^T + Q
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            P_new[i][j] = ekf->Q[i][j];
            for (int k = 0; k < EKF_STATE_DIM; k++) {
                P_new[i][j] += temp[i][k] * F[j][k];  // F^T[j][k] = F[k][j]
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            ekf->P[i][j] = P_new[i][j];
        }
    }
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ekf_update()
*
* @brief EKF update step (measurement model) with FIXED Q and R matrices
*
* @param ekf EKF state structure
* @param anchors Array of anchor information
* @param ranges Array of measured ranges (meters)
* @param valid Array indicating which measurements are valid
* @param num_measurements Number of measurements
* @return 0 on success, negative on error
*/
int ekf_update(ekf_state_t *ekf, const anchor_info_t *anchors, const float *ranges, 
               const bool *valid, uint8_t num_measurements) {
    // Debug: Entry point
    DEBUG_PRINT("[EKF] Update called with %d measurements\r\n", num_measurements);
    DEBUG_FLUSH();
    
    // Detailed parameter validation
    if (ekf == NULL) {
        DEBUG_PRINT("[EKF] ERROR: ekf is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (!ekf->is_initialized) {
        DEBUG_PRINT("[EKF] ERROR: ekf not initialized (is_initialized=%d)\r\n", ekf->is_initialized);
        DEBUG_FLUSH();
        return -1;
    }
    if (anchors == NULL) {
        DEBUG_PRINT("[EKF] ERROR: anchors is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (ranges == NULL) {
        DEBUG_PRINT("[EKF] ERROR: ranges is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    if (valid == NULL) {
        DEBUG_PRINT("[EKF] ERROR: valid is NULL\r\n");
        DEBUG_FLUSH();
        return -1;
    }
    
    if (num_measurements == 0 || num_measurements > EKF_MAX_MEASUREMENTS) {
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
    
    float x = ekf->state[0];
    float y = ekf->state[1];
    
    // Build measurement vector z and measurement matrix H
    // Use static to avoid stack overflow
    static float z[EKF_MAX_MEASUREMENTS];
    static float h[EKF_MAX_MEASUREMENTS];  // Predicted measurements
    static float H[EKF_MAX_MEASUREMENTS][EKF_STATE_DIM];
    static float R_diag[EKF_MAX_MEASUREMENTS];
    
    // Initialize arrays to zero
    for (int i = 0; i < EKF_MAX_MEASUREMENTS; i++) {
        z[i] = 0.0f;
        h[i] = 0.0f;
        R_diag[i] = 0.0f;
        for (int j = 0; j < EKF_STATE_DIM; j++) {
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
            
            // Measurement noise (FIXED - no adaptation)
            R_diag[meas_idx] = ekf->R[i];
            
            meas_idx++;
        }
    }
    
    // Kalman gain: K = P * H^T * (H * P * H^T + R)^(-1)
    // Compute HP = H * P
    static float HP[EKF_MAX_MEASUREMENTS][EKF_STATE_DIM];
    for (int i = 0; i < EKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            HP[i][j] = 0.0f;
            for (int k = 0; k < EKF_STATE_DIM; k++) {
                HP[i][j] += H[i][k] * ekf->P[k][j];
            }
        }
    }
    
    // Compute S = H * P * H^T + R (innovation covariance)
    static float S[EKF_MAX_MEASUREMENTS][EKF_MAX_MEASUREMENTS];
    for (int i = 0; i < EKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < EKF_MAX_MEASUREMENTS; j++) {
            S[i][j] = 0.0f;
        }
    }
    
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S[i][j] = 0.0f;
            for (int k = 0; k < EKF_STATE_DIM; k++) {
                S[i][j] += HP[i][k] * H[j][k];  // H^T[j][k] = H[k][j]
            }
            // Add measurement noise
            if (i == j) {
                S[i][j] += R_diag[i];
            }
        }
    }
    
    // Invert S using Gaussian elimination with partial pivoting
    static float S_inv[EKF_MAX_MEASUREMENTS][EKF_MAX_MEASUREMENTS];
    
    // Initialize S_inv to identity for valid_count portion
    for (int i = 0; i < EKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < EKF_MAX_MEASUREMENTS; j++) {
            S_inv[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = (i == j) ? 1.0f : 0.0f;
        }
    }
    
    // Create augmented matrix [S | I] for Gaussian elimination
    static float aug[EKF_MAX_MEASUREMENTS][EKF_MAX_MEASUREMENTS * 2];
    for (int i = 0; i < EKF_MAX_MEASUREMENTS; i++) {
        for (int j = 0; j < EKF_MAX_MEASUREMENTS * 2; j++) {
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
        // Find pivot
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
        for (int k = i + 1; k < valid_count; k++) {
            float factor = aug[k][i] / pivot_val;
            for (int j = i; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Back substitution
    for (int i = valid_count - 1; i >= 0; i--) {
        // Normalize row
        float pivot = aug[i][i];
        if (fabsf(pivot) < 1e-6f) {
            return -4;  // Singular matrix
        }
        
        for (int j = 0; j < valid_count * 2; j++) {
            aug[i][j] /= pivot;
        }
        
        // Eliminate column above pivot
        for (int k = i - 1; k >= 0; k--) {
            float factor = aug[k][i];
            for (int j = 0; j < valid_count * 2; j++) {
                aug[k][j] -= factor * aug[i][j];
            }
        }
    }
    
    // Extract inverse matrix
    for (int i = 0; i < valid_count; i++) {
        for (int j = 0; j < valid_count; j++) {
            S_inv[i][j] = aug[i][j + valid_count];
        }
    }
    
    // Compute Kalman gain K = P * H^T * S_inv
    static float K[EKF_STATE_DIM][EKF_MAX_MEASUREMENTS];
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_MAX_MEASUREMENTS; j++) {
            K[i][j] = 0.0f;
        }
    }
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            K[i][j] = 0.0f;
            for (int k = 0; k < valid_count; k++) {
                // P * H^T
                float PHt = 0.0f;
                for (int l = 0; l < EKF_STATE_DIM; l++) {
                    PHt += ekf->P[i][l] * H[k][l];
                }
                K[i][j] += PHt * S_inv[k][j];
            }
        }
    }
    
    // Update state: x = x + K * z
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < valid_count; j++) {
            ekf->state[i] += K[i][j] * z[j];
        }
    }
    
    // Update covariance: P = (I - K * H) * P
    static float IKH[EKF_STATE_DIM][EKF_STATE_DIM];
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            IKH[i][j] = (i == j) ? 1.0f : 0.0f;
            for (int k = 0; k < valid_count; k++) {
                IKH[i][j] -= K[i][k] * H[k][j];
            }
        }
    }
    
    static float P_new[EKF_STATE_DIM][EKF_STATE_DIM];
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            P_new[i][j] = 0.0f;
            for (int k = 0; k < EKF_STATE_DIM; k++) {
                P_new[i][j] += IKH[i][k] * ekf->P[k][j];
            }
        }
    }
    
    // Update covariance
    for (int i = 0; i < EKF_STATE_DIM; i++) {
        for (int j = 0; j < EKF_STATE_DIM; j++) {
            ekf->P[i][j] = P_new[i][j];
        }
    }
    
    DEBUG_PRINT("[EKF] Update completed successfully\r\n");
    DEBUG_FLUSH();
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn ekf_get_position()
*
* @brief Get current position and velocity from EKF state
*
* @param ekf EKF state structure
* @param x Output x position
* @param y Output y position
* @param vx Output x velocity
* @param vy Output y velocity
*/
void ekf_get_position(const ekf_state_t *ekf, float *x, float *y, float *vx, float *vy) {
    if (ekf == NULL || !ekf->is_initialized) {
        if (x) *x = 0.0f;
        if (y) *y = 0.0f;
        if (vx) *vx = 0.0f;
        if (vy) *vy = 0.0f;
        return;
    }
    
    if (x) *x = ekf->state[0];
    if (y) *y = ekf->state[1];
    if (vx) *vx = ekf->state[2];
    if (vy) *vy = ekf->state[3];
}
