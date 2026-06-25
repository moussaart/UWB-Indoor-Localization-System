/*----------------------------------------------------------------------------
*  @file    ranging.h
*  @brief   DS-TWR Ranging Functions
*
*           Ranging functions for DS-TWR (Double-Sided Two-Way Ranging)
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef RANGING_H
#define RANGING_H

#include <stdint.h>

/* ===== FUNCTION DECLARATIONS ===== */
int ranging_start_round(void);
int ranging_process_slot(uint8_t slot_index);
int ranging_send_poll(uint16_t anchor_id);
int ranging_wait_response(uint8_t slot_index);

#endif // RANGING_H

