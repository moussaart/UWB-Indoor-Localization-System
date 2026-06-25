/*----------------------------------------------------------------------------
*  @file    debug.h
*  @brief   Debug and Statistics Functions
*
*           Printing, statistics, and reporting functions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef DEBUG_H
#define DEBUG_H

#include <stdint.h>
#include "core/types.h"

/* ===== FUNCTION DECLARATIONS ===== */
void print_position(const position_t *pos);
void print_system_stats(void);
void send_range_report(uint16_t anchor_id, float distance);

#endif // DEBUG_H

