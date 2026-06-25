/*----------------------------------------------------------------------------
*  @file    anchor_mgmt.h
*  @brief   Anchor Management Functions
*
*           Anchor selection, management, and position database
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef ANCHOR_MGMT_H
#define ANCHOR_MGMT_H

#include <stdint.h>
#include "core/types.h"

/* ===== FUNCTION DECLARATIONS ===== */
int discovery_select_anchors(void);
int anchor_mgmt_find_anchor(uint16_t anchor_id);
const anchor_info_t* anchor_mgmt_get_known_positions(void);
uint8_t anchor_mgmt_get_num_known_anchors(void);
void anchor_mgmt_init_defaults(void);
int anchor_mgmt_update_position(uint16_t id, float x, float y, float z);

#endif // ANCHOR_MGMT_H

