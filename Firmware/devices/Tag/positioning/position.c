/*----------------------------------------------------------------------------
*  @file    position.c
*  @brief   Position Calculation Functions Implementation
*
*           Position calculation using Extended Kalman Filter
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include <stdio.h>
#include <math.h>
#include "positioning/position.h"
#include "core/types.h"
#include "core/config.h"
#include "filters/aekf.h"
#include "filters/na_aekf.h"
#include "filters/ekf.h"
#include "filters/moving_average.h"
#include "utils/time.h"
#include "Models/RFC_model_predict.h"
#if ENERGY_MEASUREMENT_ENABLED
#include "power/energy_measure.h"
#endif

#define NUM_MODEL_FEATURES 5


/* ANSI Color Codes for terminal output */
#define ANSI_COLOR_RESET   "\x1b[0m"
#define ANSI_COLOR_RED     "\x1b[31m"
#define ANSI_COLOR_GREEN   "\x1b[32m"
#define ANSI_COLOR_YELLOW  "\x1b[33m"
#define ANSI_COLOR_BLUE    "\x1b[34m"
#define ANSI_COLOR_MAGENTA "\x1b[35m"
#define ANSI_COLOR_CYAN    "\x1b[36m"

/* Array of colors for anchors */
static const char* anchor_colors[] = {
    ANSI_COLOR_RED,
    ANSI_COLOR_GREEN,
    ANSI_COLOR_YELLOW,
    ANSI_COLOR_BLUE,
    ANSI_COLOR_MAGENTA,
    ANSI_COLOR_CYAN
};
#define NUM_ANCHOR_COLORS (sizeof(anchor_colors) / sizeof(anchor_colors[0]))

/*! ------------------------------------------------------------------------------------------------------------------
* @fn position_calculate_2d()
*
* @brief Calculate 2D position using Adaptive Extended Kalman Filter (AEKF)
*
* @return 0 on success, negative on error
*/
int position_calculate_2d(void) {
    // Get current timestamp for this time step
    uint32_t timestamp_us = get_system_time_us();
    
    // Check if we have enough valid distances
    int valid_count = 0;
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        if (g_loc_system.distance_valid[i]) {
            valid_count++;
        }
    }
    
    // PERFORM NLOS PREDICTION FOR ALL ANCHORS (Batched to avoid timing issues in ranging)
    // We do this before printing the JSON so the "nlos" field is populated
    #if USE_NA_AEKF && ENERGY_MEASUREMENT_ENABLED
    // Start NA_AEKF energy measurement here to include RFC prediction time
    static energy_measurement_t na_aekf_energy = {0};
    static bool na_aekf_energy_initialized = false;
    if (!na_aekf_energy_initialized) {
        energy_init(ESTIMATED_CURRENT_MA);
        na_aekf_energy_initialized = true;
    }
    energy_start_measurement(&na_aekf_energy);
    #endif
    
    int i;
    for (i = 0; i < g_loc_system.active_anchor_count; i++) {
        // Only predict if we have distance data
        // But even if distance is invalid for position, we might want to know if it was NLOS
        // Let's use the distance_valid flag as a basic filter, but also check if we have data
        
        anchor_info_t *anchor = &g_loc_system.active_anchors[i];
        
        // Prepare features for RFC NLOS prediction using stored diagnostics
        // RFC Model uses: [RANGE, FP_AMP1, FP_AMP2, FP_AMP3, MAX_NOISE]
        float features[NUM_MODEL_FEATURES];
        features[0] = (float)anchor->diagnostics.distance;         // RANGE
        
        // If distance is 0, we likely don't have valid diagnostics either
        if (features[0] > 0.001f) {
            features[1] = (float)anchor->diagnostics.fp_amp1;      // FP_AMP1
            features[2] = (float)anchor->diagnostics.fp_amp2;      // FP_AMP2
            features[3] = (float)anchor->diagnostics.fp_amp3;      // FP_AMP3
            features[4] = (float)anchor->diagnostics.max_noise;    // MAX_NOISE
            
            // Predict LOS/NLOS using RFC model
            // 0 = LOS, 1 = NLOS
            anchor->los_nlos_prediction = rfc_predict(features);
            anchor->diagnostics.los_nlos_flag = anchor->los_nlos_prediction;
        } else {
            // No valid data, mark as unknown/default (maintain previous state or default to LOS)
            // Ideally we should have an 'unknown' state, but for now we keep existing
        }
    }
    
    // Build single JSON object with all data for this time step
    printf("{\"time_step\":%ld,\"timestamp\":%lu,\"round\":%ld,", 
           g_loc_system.total_rounds, timestamp_us, g_loc_system.total_rounds);
    
    // Include all anchor distances - each anchor in a different color
    printf("\"anchors\":[");
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        if (i > 0) printf(",");
        // Select color based on anchor index (cycles through available colors)
        const char* color = anchor_colors[i % NUM_ANCHOR_COLORS];
        printf("%s{\"id\":\"0x%04X\",\"distance\":%.3f,\"valid\":%s,\"nlos\":%d,\"pos\":{\"x\":%.1f,\"y\":%.1f}}%s",
               color,
               g_loc_system.active_anchors[i].anchor_id,
               g_loc_system.distances[i],
               g_loc_system.distance_valid[i] ? "true" : "false",
               g_loc_system.active_anchors[i].los_nlos_prediction,
               g_loc_system.active_anchors[i].x,
               g_loc_system.active_anchors[i].y,
               ANSI_COLOR_RESET);
    }
    printf("],");
    
    if (valid_count < MIN_ANCHORS_FOR_2D) {
        g_loc_system.current_position.is_valid = false;
        printf("\"position\":null,\"error\":\"insufficient_anchors\",\"valid_count\":%d,\"required\":%d}\r\n", 
               valid_count, MIN_ANCHORS_FOR_2D);
        return -1;
    }
    
    #if USE_AEKF
    // Initialize AEKF if not already initialized
    if (!g_loc_system.aekf.is_initialized) {
        // Use centroid of all active anchors as initial position estimate
        float sum_x = 0.0f;
        float sum_y = 0.0f;
        int anchor_count = 0;
        
        for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
            sum_x += g_loc_system.active_anchors[i].x;
            sum_y += g_loc_system.active_anchors[i].y;
            anchor_count++;
        }
        
        if (anchor_count > 0) {
            float init_x = sum_x / (float)anchor_count;
            float init_y = sum_y / (float)anchor_count;
            int init_result = aekf_init(&g_loc_system.aekf, init_x, init_y);
            DEBUG_PRINT("[DEBUG] AEKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.aekf.is_initialized);
            DEBUG_FLUSH();
        } else {
            // Fallback: use first anchor position
            int init_result = aekf_init(&g_loc_system.aekf, g_loc_system.active_anchors[0].x, 
                     g_loc_system.active_anchors[0].y);
            DEBUG_PRINT("[DEBUG] AEKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.aekf.is_initialized);
            DEBUG_FLUSH();
        }
    }
    #endif
    
    #if USE_NA_AEKF
    // Initialize NA-AEKF if not already initialized
    if (!g_loc_system.na_aekf.is_initialized) {
        float sum_x = 0.0f;
        float sum_y = 0.0f;
        int anchor_count = 0;
        
        for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
            sum_x += g_loc_system.active_anchors[i].x;
            sum_y += g_loc_system.active_anchors[i].y;
            anchor_count++;
        }
        
        if (anchor_count > 0) {
            float init_x = sum_x / (float)anchor_count;
            float init_y = sum_y / (float)anchor_count;
            // NLOS factor of 10.0 - NLOS measurements will have 10x higher noise
            int init_result = na_aekf_init(&g_loc_system.na_aekf, init_x, init_y, NLOS_FACTOR);
            DEBUG_PRINT("[DEBUG] NA-AEKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.na_aekf.is_initialized);
            DEBUG_FLUSH();
        } else {
            int init_result = na_aekf_init(&g_loc_system.na_aekf, g_loc_system.active_anchors[0].x, 
                     g_loc_system.active_anchors[0].y, NLOS_FACTOR);
            DEBUG_PRINT("[DEBUG] NA-AEKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.na_aekf.is_initialized);
            DEBUG_FLUSH();
        }
    }
    #endif
    
    #if USE_EKF
    // Initialize EKF if not already initialized
    if (!g_loc_system.ekf.is_initialized) {
        float sum_x = 0.0f;
        float sum_y = 0.0f;
        int anchor_count = 0;
        
        for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
            sum_x += g_loc_system.active_anchors[i].x;
            sum_y += g_loc_system.active_anchors[i].y;
            anchor_count++;
        }
        
        if (anchor_count > 0) {
            float init_x = sum_x / (float)anchor_count;
            float init_y = sum_y / (float)anchor_count;
            int init_result = ekf_init(&g_loc_system.ekf, init_x, init_y);
            DEBUG_PRINT("[DEBUG] EKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.ekf.is_initialized);
            DEBUG_FLUSH();
        } else {
            int init_result = ekf_init(&g_loc_system.ekf, g_loc_system.active_anchors[0].x, 
                     g_loc_system.active_anchors[0].y);
            DEBUG_PRINT("[DEBUG] EKF init result=%d, is_initialized=%d\r\n", 
                   init_result, g_loc_system.ekf.is_initialized);
            DEBUG_FLUSH();
        }
    }
    #endif
    
    // Calculate time step since last update
    float dt = 0.0f;
    uint32_t last_update_us = 0;
    
    #if USE_AEKF
    last_update_us = g_loc_system.aekf.last_update_us;
    #elif USE_NA_AEKF
    last_update_us = g_loc_system.na_aekf.last_update_us;
    #elif USE_EKF
    last_update_us = g_loc_system.ekf.last_update_us;
    #endif
    
    if (last_update_us > 0) {
        uint32_t dt_us = timestamp_us - last_update_us;
        dt = (float)dt_us / 1000000.0f;  // Convert to seconds
        if (dt < 0.0f || dt > 1.0f) {
            dt = 0.05f;  // Default to 50ms if invalid
        }
    } else {
        dt = 0.05f;  // Default time step for first update
    }
    
    #if USE_AEKF
    // AEKF Prediction step (motion model)
    if (aekf_predict(&g_loc_system.aekf, dt) != 0) {
        g_loc_system.current_position.is_valid = false;
        printf("\"position\":null,\"error\":\"aekf_predict_failed\"}\r\n");
        fflush(stdout);
        return -1;
    }
    #endif
    
    #if USE_NA_AEKF
    // NA-AEKF Prediction step (motion model)
    if (na_aekf_predict(&g_loc_system.na_aekf, dt) != 0) {
        DEBUG_PRINT("[WARNING] NA-AEKF predict failed\r\n");
        DEBUG_FLUSH();
        // Continue with other filters if NA-AEKF fails
    }
    #endif
    
    #if USE_EKF
    // EKF Prediction step (motion model)
    if (ekf_predict(&g_loc_system.ekf, dt) != 0) {
        DEBUG_PRINT("[WARNING] EKF predict failed\r\n");
        DEBUG_FLUSH();
        // Continue with other filters if EKF fails
    }
    #endif
    
    // Apply moving average filter to distances before EKF update (if enabled)
    static float filtered_distances[MAX_ANCHORS];
    float *distances_to_use;
    
    #if MOVING_AVERAGE_ENABLED
    // Create a copy of distances for filtering (to preserve original for display)
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        filtered_distances[i] = g_loc_system.distances[i];
    }
    
    // Apply moving average filter
    int ma_result = moving_average_filter(&g_loc_system.moving_avg, filtered_distances, 
                                         g_loc_system.distance_valid, 
                                         g_loc_system.active_anchor_count);
    if (ma_result != 0) {
        DEBUG_PRINT("[WARNING] Moving average filter failed: %d, using unfiltered distances\r\n", ma_result);
        DEBUG_FLUSH();
        // Continue with unfiltered distances if filter fails
        for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
            filtered_distances[i] = g_loc_system.distances[i];
        }
    }
    distances_to_use = filtered_distances;
    #else
    // Moving average disabled, use original distances
    distances_to_use = g_loc_system.distances;
    #endif
    
    // Variables to store positions from each filter
    float aekf_pos_x = 0.0f, aekf_pos_y = 0.0f, aekf_vx = 0.0f, aekf_vy = 0.0f;
    float na_aekf_pos_x = 0.0f, na_aekf_pos_y = 0.0f;
    float ekf_pos_x = 0.0f, ekf_pos_y = 0.0f, ekf_vx = 0.0f, ekf_vy = 0.0f;
    
    #if ENERGY_MEASUREMENT_ENABLED
    // Energy measurement structures for each filter
    static energy_measurement_t aekf_energy = {0};
    // Note: na_aekf_energy is declared earlier (before RFC prediction)
    static energy_measurement_t ekf_energy = {0};
    static bool energy_initialized = false;
    
    // Initialize energy module on first call
    if (!energy_initialized) {
        energy_init(ESTIMATED_CURRENT_MA);
        energy_initialized = true;
    }
    #endif
    
    #if USE_AEKF
    #if ENERGY_MEASUREMENT_ENABLED
    energy_start_measurement(&aekf_energy);
    #endif
    
    // AEKF Update step (measurement model) - use filtered distances
    int aekf_result = aekf_update(&g_loc_system.aekf, g_loc_system.active_anchors, 
                   distances_to_use, g_loc_system.distance_valid,
                   g_loc_system.active_anchor_count);
    
    #if ENERGY_MEASUREMENT_ENABLED
    energy_end_measurement(&aekf_energy);
    #endif
    
    if (aekf_result != 0) {
        // AEKF update failed
        g_loc_system.current_position.is_valid = false;
        printf("\"position\":null,\"error\":\"aekf_update_failed\",\"code\":%d}\r\n", aekf_result);
        fflush(stdout);
        return -1;
    }
    
    // Get position from AEKF
    aekf_get_position(&g_loc_system.aekf, &aekf_pos_x, &aekf_pos_y, &aekf_vx, &aekf_vy);
    #endif
    
    #if USE_NA_AEKF
    // Prepare NLOS flags array for NA-AEKF
    static int nlos_flags[MAX_ANCHORS];
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        nlos_flags[i] = g_loc_system.active_anchors[i].los_nlos_prediction;
    }
    
    // Note: energy_start_measurement for NA_AEKF was called before RFC prediction loop
    
    // NA-AEKF Update step (measurement model with NLOS weighting)
    // Note: RFC prediction is done earlier, this measures only the filter update
    int na_aekf_result = na_aekf_update(&g_loc_system.na_aekf, g_loc_system.active_anchors, 
                   distances_to_use, g_loc_system.distance_valid, nlos_flags,
                   g_loc_system.active_anchor_count);
    
    #if ENERGY_MEASUREMENT_ENABLED
    energy_end_measurement(&na_aekf_energy);
    #endif
    
    if (na_aekf_result == 0) {
        float na_aekf_vx, na_aekf_vy;
        na_aekf_get_position(&g_loc_system.na_aekf, &na_aekf_pos_x, &na_aekf_pos_y, &na_aekf_vx, &na_aekf_vy);
    } else {
        DEBUG_PRINT("[WARNING] NA-AEKF update failed with code %d\r\n", na_aekf_result);
        DEBUG_FLUSH();
    }
    #endif
    
    #if USE_EKF
    #if ENERGY_MEASUREMENT_ENABLED
    energy_start_measurement(&ekf_energy);
    #endif
    
    // EKF Update step (measurement model) - use filtered distances
    int ekf_result = ekf_update(&g_loc_system.ekf, g_loc_system.active_anchors, 
                   distances_to_use, g_loc_system.distance_valid,
                   g_loc_system.active_anchor_count);
    
    #if ENERGY_MEASUREMENT_ENABLED
    energy_end_measurement(&ekf_energy);
    #endif
    
    if (ekf_result == 0) {
        ekf_get_position(&g_loc_system.ekf, &ekf_pos_x, &ekf_pos_y, &ekf_vx, &ekf_vy);
    } else {
        DEBUG_PRINT("[WARNING] EKF update failed with code %d\r\n", ekf_result);
        DEBUG_FLUSH();
    }
    #endif
    
    // Update position structure (use first available filter as primary)
    #if USE_AEKF
    g_loc_system.current_position.x = aekf_pos_x;
    g_loc_system.current_position.y = aekf_pos_y;
    g_loc_system.current_position.variance_x = g_loc_system.aekf.P[0][0];
    g_loc_system.current_position.variance_y = g_loc_system.aekf.P[1][1];
    #elif USE_NA_AEKF
    g_loc_system.current_position.x = na_aekf_pos_x;
    g_loc_system.current_position.y = na_aekf_pos_y;
    g_loc_system.current_position.variance_x = g_loc_system.na_aekf.P[0][0];
    g_loc_system.current_position.variance_y = g_loc_system.na_aekf.P[1][1];
    #elif USE_EKF
    g_loc_system.current_position.x = ekf_pos_x;
    g_loc_system.current_position.y = ekf_pos_y;
    g_loc_system.current_position.variance_x = g_loc_system.ekf.P[0][0];
    g_loc_system.current_position.variance_y = g_loc_system.ekf.P[1][1];
    #endif
    
    g_loc_system.current_position.z = 1.0f; // Assume fixed height
    g_loc_system.current_position.timestamp_us = timestamp_us;
    g_loc_system.current_position.is_valid = true;
    g_loc_system.current_position.num_anchors_used = valid_count;
    g_loc_system.position_updates++;
    
    // Update filter timestamps
    #if USE_AEKF
    g_loc_system.aekf.last_update_us = timestamp_us;
    #endif
    #if USE_NA_AEKF
    g_loc_system.na_aekf.last_update_us = timestamp_us;
    #endif
    #if USE_EKF
    g_loc_system.ekf.last_update_us = timestamp_us;
    #endif
    
    // Print position data as array with all enabled methods
    printf("\"position\":[" );
    int first_output = 1;
    
    #if USE_AEKF
    if (!first_output) printf(",");
    printf("{\"method\":\"aekf\",\"x\":%.3f,\"y\":%.3f,\"z\":%.3f}", aekf_pos_x, aekf_pos_y, 1.0f);
    first_output = 0;
    #endif
    
    #if USE_NA_AEKF
    if (!first_output) printf(",");
    printf("{\"method\":\"na_aekf\",\"x\":%.3f,\"y\":%.3f,\"z\":%.3f}", na_aekf_pos_x, na_aekf_pos_y, 1.0f);
    first_output = 0;
    #endif
    
    #if USE_EKF
    if (!first_output) printf(",");
    printf("{\"method\":\"ekf\",\"x\":%.3f,\"y\":%.3f,\"z\":%.3f}", ekf_pos_x, ekf_pos_y, 1.0f);
    first_output = 0;
    #endif
    
    printf("],");
    
    #if ENERGY_MEASUREMENT_ENABLED
    // Print energy measurement data for each filter
    printf("\"energy\":{");
    int first_energy = 1;
    
    #if USE_AEKF
    if (!first_energy) printf(",");
    printf("\"aekf\":{\"time_us\":%lu,\"energy_uJ\":%.3f,\"voltage\":%.3f}",
           (unsigned long)aekf_energy.duration_us, aekf_energy.energy_uj, aekf_energy.voltage_v);
    first_energy = 0;
    #endif
    
    #if USE_NA_AEKF
    if (!first_energy) printf(",");
    printf("\"na_aekf\":{\"time_us\":%lu,\"energy_uJ\":%.3f,\"voltage\":%.3f}",
           (unsigned long)na_aekf_energy.duration_us, na_aekf_energy.energy_uj, na_aekf_energy.voltage_v);
    first_energy = 0;
    #endif
    
    #if USE_EKF
    if (!first_energy) printf(",");
    printf("\"ekf\":{\"time_us\":%lu,\"energy_uJ\":%.3f,\"voltage\":%.3f}",
           (unsigned long)ekf_energy.duration_us, ekf_energy.energy_uj, ekf_energy.voltage_v);
    first_energy = 0;
    #endif
    
    printf("},");
    #endif
    
    printf("\"success\":true}\r\n");
    fflush(stdout);  // Force output flush
    
    return 0;
}

int position_calculate_3d(void) {
    // TODO: Implement 3D positioning
    return -1;
}

