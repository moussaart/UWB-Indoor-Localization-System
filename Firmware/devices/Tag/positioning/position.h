/*----------------------------------------------------------------------------
*  @file    position.h
*  @brief   Position Calculation Functions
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

#ifndef POSITION_H
#define POSITION_H

#include <stdint.h>

/* ===== FUNCTION DECLARATIONS ===== */
int position_calculate_2d(void);
int position_calculate_3d(void);

#endif // POSITION_H

