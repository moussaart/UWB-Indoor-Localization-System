/*----------------------------------------------------------------------------
*  @file    time.c
*  @brief   Time Utility Functions Implementation
*
*           System time management functions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include "utils/time.h"
#include "FreeRTOS.h"
#include "task.h"

/**
 * @brief Get current system time in microseconds
 * @return System time in microseconds
 */
uint32_t get_system_time_us(void) {
    // Use FreeRTOS tick count converted to microseconds
    // This is a simplified implementation - in practice you'd use a high-resolution timer
    return (uint32_t)(xTaskGetTickCount() * 1000); // Convert ticks to microseconds (assuming 1ms ticks)
}

