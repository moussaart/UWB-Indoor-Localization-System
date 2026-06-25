/*----------------------------------------------------------------------------
*  @file    moving_average.c
*  @brief   Moving Average Filter Implementation
*
*           Filters distance measurements using a moving average before
*           passing them to the Kalman filter
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include <string.h>
#include <math.h>
#include "filters/moving_average.h"
#include "core/config.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn moving_average_init()
*
* @brief Initialize the moving average filter
*
* @param ma_state Moving average filter state structure
* @return 0 on success, negative on error
*/
int moving_average_init(moving_average_state_t *ma_state) {
    if (ma_state == NULL) {
        return -1;
    }
    
    // Clear all buffers
    memset(ma_state->buffer, 0, sizeof(ma_state->buffer));
    memset(ma_state->write_index, 0, sizeof(ma_state->write_index));
    memset(ma_state->count, 0, sizeof(ma_state->count));
    
    ma_state->is_initialized = true;
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn moving_average_filter()
*
* @brief Apply moving average filter to distance measurements
*
* @param ma_state Moving average filter state structure
* @param distances Input distance array (will be filtered in-place if enabled)
* @param valid Array indicating which measurements are valid
* @param num_measurements Number of measurements
* @return 0 on success, negative on error
*/
int moving_average_filter(moving_average_state_t *ma_state, float *distances, 
                         const bool *valid, uint8_t num_measurements) {
    // Check if moving average is enabled
    #if !MOVING_AVERAGE_ENABLED
    // If disabled, return without filtering
    return 0;
    #endif
    
    if (ma_state == NULL || distances == NULL || valid == NULL) {
        return -1;
    }
    
    if (!ma_state->is_initialized) {
        // Auto-initialize if not already done
        moving_average_init(ma_state);
    }
    
    if (num_measurements == 0 || num_measurements > MAX_ANCHORS) {
        return -2;
    }
    
    // Process each measurement
    for (uint8_t i = 0; i < num_measurements; i++) {
        if (!valid[i] || distances[i] <= 0.0f || distances[i] > 100.0f) {
            // Skip invalid measurements, but still calculate average from buffer if available
            if (ma_state->count[i] > 0) {
                // Calculate average from existing buffer
                float sum = 0.0f;
                for (uint8_t j = 0; j < ma_state->count[i]; j++) {
                    sum += ma_state->buffer[i][j];
                }
                distances[i] = sum / (float)ma_state->count[i];
            }
            continue;
        }
        
        // Add new measurement to circular buffer
        uint8_t idx = ma_state->write_index[i];
        ma_state->buffer[i][idx] = distances[i];
        
        // Update write index (circular buffer)
        ma_state->write_index[i] = (idx + 1) % MOVING_AVERAGE_WINDOW_SIZE;
        
        // Update count (increment up to window size)
        if (ma_state->count[i] < MOVING_AVERAGE_WINDOW_SIZE) {
            ma_state->count[i]++;
        }
        
        // Calculate moving average
        float sum = 0.0f;
        for (uint8_t j = 0; j < ma_state->count[i]; j++) {
            sum += ma_state->buffer[i][j];
        }
        distances[i] = sum / (float)ma_state->count[i];
    }
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn moving_average_reset()
*
* @brief Reset the moving average filter (clear all buffers)
*
* @param ma_state Moving average filter state structure
* @return 0 on success, negative on error
*/
int moving_average_reset(moving_average_state_t *ma_state) {
    if (ma_state == NULL) {
        return -1;
    }
    
    // Clear all buffers
    memset(ma_state->buffer, 0, sizeof(ma_state->buffer));
    memset(ma_state->write_index, 0, sizeof(ma_state->write_index));
    memset(ma_state->count, 0, sizeof(ma_state->count));
    
    return 0;
}

