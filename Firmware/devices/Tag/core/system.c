/*----------------------------------------------------------------------------
*  @file    system.c
*  @brief   System Initialization Implementation
*
*           Main system initialization and FreeRTOS task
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
#include <string.h>
#include "core/system.h"
#include "core/types.h"
#include "core/config.h"
#include "core/state_machine.h"
#include "discovery/anchor_mgmt.h"
#include "filters/moving_average.h"
#include "utils/time.h"
#include "utils/led_control.h"
#include "FreeRTOS.h"
#include "task.h"
#include "deca_device_api.h"

#define APP_NAME "Indoor Localization System v2.0"

/* ===== GLOBAL SYSTEM VARIABLES ===== */
localization_system_t g_loc_system;
uint8_t g_rx_buffer[RX_BUF_LEN];
uint8_t g_tx_buffer[TX_BUF_LEN];

/*! ------------------------------------------------------------------------------------------------------------------
* @fn localization_system_init()
*
* @brief Initialize the localization system
*
* @param  none
*
* @return 0 on success, negative on error
*/
int localization_system_init(void) {
    // Initialize system structure
    memset(&g_loc_system, 0, sizeof(localization_system_t));
    
    // Set initial state
    g_loc_system.state = STATE_INIT;
    g_loc_system.system_time_us = get_system_time_us();
    
    // Initialize known anchor positions
    const anchor_info_t *known_positions = anchor_mgmt_get_known_positions();
    uint8_t num_known = anchor_mgmt_get_num_known_anchors();
    for (int i = 0; i < num_known && i < MAX_ANCHORS; i++) {
        memcpy(&g_loc_system.discovered_anchors[i], &known_positions[i], sizeof(anchor_info_t));
    }
    
    // AEKF will be initialized on first position calculation
    // (after we have anchor measurements for initial position estimate)
    
    // Initialize moving average filter
    #if MOVING_AVERAGE_ENABLED
    moving_average_init(&g_loc_system.moving_avg);
    #endif
    
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn localization_task_function()
*
* @brief FreeRTOS task function for localization system
*/
void localization_task_function(void *pvParameter) {
    UNUSED_PARAMETER(pvParameter);
    
    printf("\n" APP_NAME " - Starting...\r\n");
    
    // Initialize the system
    if (localization_system_init() != 0) {
        printf("FATAL: System initialization failed\r\n");
        vTaskDelete(NULL);
        return;
    }
    
    dwt_setleds(DWT_LEDS_ENABLE);
    
    // Set initial LED state
    led_update_from_state();
    
    // Main task loop
    while (true) {
        localization_system_run();
        
        // Small delay to prevent overwhelming the system and allow other tasks to run
        // When DEBUG is disabled, code runs faster, so ensure minimum delay
        vTaskDelay(pdMS_TO_TICKS(10));
        
        // Additional small delay when DEBUG is disabled to prevent timing issues
        #if !DEBUG_ENABLED
        vTaskDelay(pdMS_TO_TICKS(1));  // Extra 1ms delay when debug is off
        #endif
    }
}

