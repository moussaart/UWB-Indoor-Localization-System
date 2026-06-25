/*----------------------------------------------------------------------------
*  @file    callbacks.h
*  @brief   Legacy Callback Functions
*
*           Legacy callback functions for compatibility
* 
* @attention
*
* Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef CALLBACKS_H
#define CALLBACKS_H

#include "deca_device_api.h"

/* ===== FUNCTION DECLARATIONS ===== */
void rx_ok_cb(const dwt_cb_data_t *cb_data);
void rx_to_cb(const dwt_cb_data_t *cb_data);
void rx_err_cb(const dwt_cb_data_t *cb_data);
void tx_conf_cb(const dwt_cb_data_t *cb_data);
int ss_init_run(void);
void ss_initiator_task_function(void *pvParameter);
void resp_msg_get_ts(uint8_t *ts_field, uint32_t *ts);

#endif // CALLBACKS_H

