/*----------------------------------------------------------------------------
*  @file    system.h
*  @brief   System Initialization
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

#ifndef SYSTEM_H
#define SYSTEM_H

#include <stdint.h>

/* ===== FUNCTION DECLARATIONS ===== */
int localization_system_init(void);
void localization_task_function(void *pvParameter);

#endif // SYSTEM_H

