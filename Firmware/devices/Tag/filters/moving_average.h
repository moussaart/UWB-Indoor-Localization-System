/*----------------------------------------------------------------------------
*  @file    moving_average.h
*  @brief   Moving Average Filter for Distance Measurements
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

#ifndef MOVING_AVERAGE_H
#define MOVING_AVERAGE_H

#include <stdint.h>
#include <stdbool.h>
#include "core/config.h"

/* ===== MOVING AVERAGE FILTER STATE ===== */
typedef struct {
    float buffer[MAX_ANCHORS][MOVING_AVERAGE_WINDOW_SIZE];  // Circular buffer for each anchor
    uint8_t write_index[MAX_ANCHORS];                       // Current write position for each anchor
    uint8_t count[MAX_ANCHORS];                             // Number of valid samples in buffer
    bool is_initialized;                                     // Filter initialization flag
} moving_average_state_t;

/* ===== FUNCTION DECLARATIONS ===== */

/*! ------------------------------------------------------------------------------------------------------------------
* @fn moving_average_init()
*
* @brief Initialize the moving average filter
*
* @param ma_state Moving average filter state structure
* @return 0 on success, negative on error
*/
int moving_average_init(moving_average_state_t *ma_state);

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
                         const bool *valid, uint8_t num_measurements);

/*! ------------------------------------------------------------------------------------------------------------------
* @fn moving_average_reset()
*
* @brief Reset the moving average filter (clear all buffers)
*
* @param ma_state Moving average filter state structure
* @return 0 on success, negative on error
*/
int moving_average_reset(moving_average_state_t *ma_state);

#endif // MOVING_AVERAGE_H

