/*----------------------------------------------------------------------------
*  @file    discovery.h
*  @brief   Anchor Discovery Functions
*
*           Discovery phase functions for finding and communicating with anchors
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef DISCOVERY_H
#define DISCOVERY_H

#include <stdint.h>

/* ===== FUNCTION DECLARATIONS ===== */
int discovery_start(void);
int discovery_process_responses(void);

#endif // DISCOVERY_H

