/*----------------------------------------------------------------------------
*  @file    led_control.c
*  @brief   LED Control Functions Implementation
*
*           State-synchronized LED control for system status indication
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include "utils/led_control.h"
#include "core/types.h"
#include "boards.h"
#include "FreeRTOS.h"
#include "timers.h"

/* ===== PRIVATE VARIABLES ===== */
static bool g_ranging_active = false;
static system_state_t g_last_state = STATE_INIT;

/* ===== PRIVATE FUNCTIONS ===== */

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_update_static()
*
* @brief Update static LED states (LED_2 for errors)
*
* @return none
*/
static void led_update_static(void) {
    if (g_loc_system.state == STATE_ERROR) {
        LEDS_ON(BSP_LED_2_MASK);
    } else {
        LEDS_OFF(BSP_LED_2_MASK);
    }
}

/* ===== PUBLIC FUNCTIONS ===== */

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_init()
*
* @brief Initialize LED system
*
* @return none
*/
void led_init(void) {
    // Configure all LEDs as outputs
    LEDS_CONFIGURE(BSP_LED_0_MASK | BSP_LED_1_MASK | BSP_LED_2_MASK);
    
    // Turn all LEDs off initially
    LEDS_OFF(BSP_LED_0_MASK | BSP_LED_1_MASK | BSP_LED_2_MASK);
    
    g_ranging_active = false;
    g_last_state = STATE_INIT;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_update_from_state()
*
* @brief Update LEDs based on current system state
*
* @return none
*/
void led_update_from_state(void) {
    // Update static LED states (error indicator)
    led_update_static();
    
    // Update ranging LED based on state and ranging activity
    if (g_loc_system.state == STATE_RANGING && g_ranging_active) {
        // LED_1 will be toggled by timer during ranging
        // No action needed here, timer handles it
    } else {
        // Turn off ranging LED when not in ranging state or not active
        LEDS_OFF(BSP_LED_1_MASK);
    }
    
    // LED_0 heartbeat is handled by timer, no action needed here
    
    g_last_state = g_loc_system.state;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_set_ranging_active()
*
* @brief Set LED_1 (Blue) active state for ranging indication
*
* @param active true to enable ranging LED, false to disable
*
* @return none
*/
void led_set_ranging_active(bool active) {
    g_ranging_active = active;
    
    if (!active) {
        // Turn off ranging LED when ranging completes
        LEDS_OFF(BSP_LED_1_MASK);
    }
    // When active, the timer will handle blinking
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_heartbeat_toggle()
*
* @brief Toggle LED_0 (Green) for system heartbeat
*        Called by timer callback
*
* @return none
*/
void led_heartbeat_toggle(void) {
    // Only blink LED_0 when system is not in error state
    if (g_loc_system.state != STATE_ERROR) {
        LEDS_INVERT(BSP_LED_0_MASK);
    } else {
        // Turn off heartbeat LED in error state
        LEDS_OFF(BSP_LED_0_MASK);
    }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_ranging_toggle()
*
* @brief Toggle LED_1 (Blue) for ranging activity
*        Called by timer callback
*
* @return none
*/
void led_ranging_toggle(void) {
    // Only blink LED_1 when in ranging state and ranging is active
    if (g_loc_system.state == STATE_RANGING && g_ranging_active) {
        LEDS_INVERT(BSP_LED_1_MASK);
    } else {
        // Turn off ranging LED when not active
        LEDS_OFF(BSP_LED_1_MASK);
    }
}

