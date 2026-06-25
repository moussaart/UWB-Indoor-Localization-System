/*----------------------------------------------------------------------------
*  @file    comm.h
*  @brief   UWB Communication Functions
*
*           Message sending, receiving, and parsing functions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef COMM_H
#define COMM_H

#include <stdint.h>
#include <stddef.h>
#include "protocol/messages.h"
#include "core/config.h"

/* ===== FUNCTION DECLARATIONS ===== */
void init_message_header(msg_header_t *header, uint8_t msg_type, uint16_t dest_addr);
int send_message(const void *msg, size_t len);
int receive_message(void *msg, size_t max_len, uint32_t timeout_ms);
int receive_message_after_tx(void *msg, size_t max_len, uint32_t timeout_ms);
void parse_message_header(const uint8_t *buffer, msg_header_t *header);
int send_position_broadcast(void);

/* ===== INTERRUPT FLAG ACCESS ===== */
void comm_set_tx_flag(void);
void comm_set_rx_flag(void);
void comm_set_to_flag(void);
void comm_set_er_flag(void);
int comm_get_tx_flag(void);
void comm_clear_tx_flag(void);
uint8_t comm_get_seq_num(void);

#endif // COMM_H

