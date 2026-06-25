/*----------------------------------------------------------------------------
*  @file    callbacks.c
*  @brief   Legacy Callback Functions Implementation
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

#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include "legacy/callbacks.h"
#include "core/system.h"
#include "core/state_machine.h"
#include "protocol/comm.h"

/* ===== LEGACY COMPATIBILITY FUNCTION ===== */
int ss_init_run(void) {
    // This function maintains compatibility with the original implementation
    // while also demonstrating the new localization system
    
    static bool system_initialized = false;
    
    if (!system_initialized) {
        localization_system_init();
        system_initialized = true;
    }
    
    // Run the main localization system
    localization_system_run();
    
    return 1;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn rx_ok_cb()
*
* @brief Callback to process RX good frame events
*
* @param  cb_data  callback data
*
* @return  none
*/
void rx_ok_cb(const dwt_cb_data_t *cb_data)
{
    comm_set_rx_flag();
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn rx_to_cb()
*
* @brief Callback to process RX timeout events
*
* @param  cb_data  callback data
*
* @return  none
*/
void rx_to_cb(const dwt_cb_data_t *cb_data)
{
    comm_set_to_flag();
    printf("RX Timeout\r\n");
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn rx_err_cb()
*
* @brief Callback to process RX error events
*
* @param  cb_data  callback data
*
* @return  none
*/
void rx_err_cb(const dwt_cb_data_t *cb_data)
{
    comm_set_er_flag();
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn tx_conf_cb()
*
* @brief Callback to process TX confirmation events
*
* @param  cb_data  callback data
*
* @return  none
*/
void tx_conf_cb(const dwt_cb_data_t *cb_data)
{
    comm_set_tx_flag();
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn resp_msg_get_ts()
*
* @brief Read a given timestamp value from the response message
*
* @param  ts_field  pointer on the first byte of the timestamp field to read
*         ts  timestamp value
*
* @return none
*/
void resp_msg_get_ts(uint8_t *ts_field, uint32_t *ts)
{
  int i;
  *ts = 0;
    for (i = 0; i < 4; i++) // 4 bytes for timestamp
  {
  *ts += ts_field[i] << (i * 8);
  }
}

/**@brief SS TWR Initiator task entry function - Updated for new system
*
* @param[in] pvParameter   Pointer that will be used as the parameter for the task.
*/
void ss_initiator_task_function(void * pvParameter)
{
    // Redirect to new localization task function
    localization_task_function(pvParameter);
}

