/*----------------------------------------------------------------------------
*  @file    led_control.h
*  @brief   LED Control Functions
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

#ifndef LED_CONTROL_H
#define LED_CONTROL_H

#include <stdbool.h>
#include "core/types.h"

/* ===== FUNCTION DECLARATIONS ===== */

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_init()
*
* @brief Initialize LED system
*
* @return none
*/
void led_init(void);

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_update_from_state()
*
* @brief Update LEDs based on current system state
*
* @return none
*/
void led_update_from_state(void);

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_set_ranging_active()
*
* @brief Set LED_1 (Blue) active state for ranging indication
*
* @param active true to enable ranging LED, false to disable
*
* @return none
*/
void led_set_ranging_active(bool active);

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_heartbeat_toggle()
*
* @brief Toggle LED_0 (Green) for system heartbeat
*        Called by timer callback
*
* @return none
*/
void led_heartbeat_toggle(void);

/*! ------------------------------------------------------------------------------------------------------------------
* @fn led_ranging_toggle()
*
* @brief Toggle LED_1 (Blue) for ranging activity
*        Called by timer callback
*
* @return none
*/
void led_ranging_toggle(void);

#endif // LED_CONTROL_H

