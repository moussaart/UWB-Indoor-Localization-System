/*----------------------------------------------------------------------------
*  @file    debug.c
*  @brief   Debug and Statistics Functions Implementation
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

#include <stdio.h>
#include "utils/debug.h"
#include "core/types.h"
#include "core/config.h"
#include "protocol/messages.h"
#include "protocol/comm.h"
#include "utils/time.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn print_system_stats()
*
* @brief Print system statistics
*/
void print_system_stats(void) {
    float success_rate = (g_loc_system.successful_ranges + g_loc_system.failed_ranges > 0) ?
        (100.0f * g_loc_system.successful_ranges) / (g_loc_system.successful_ranges + g_loc_system.failed_ranges) : 0.0f;
    
    printf("Stats: Rounds=%ld, Success=%ld, Failed=%ld, Rate=%.1f%%, Positions=%ld\r\n",
           g_loc_system.total_rounds,
           g_loc_system.successful_ranges,
           g_loc_system.failed_ranges,
           success_rate,
           g_loc_system.position_updates);
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn print_position()
*
* @brief Print current position
*/
void print_position(const position_t *pos) {
    if (pos->is_valid) {
        printf("Position: (%.2f, %.2f, %.2f) using %d anchors\r\n",
               pos->x, pos->y, pos->z, pos->num_anchors_used);
    } else {
        printf("Position: INVALID\r\n");
    }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn send_range_report()
*
* @brief Send range report message
*/
void send_range_report(uint16_t anchor_id, float distance) {
    msg_range_report_t report;
    init_message_header(&report.header, MSG_RANGE_REPORT, anchor_id);
    report.tag_id = TAG_ID;
    report.anchor_id = anchor_id;
    report.distance_m = distance;
    report.variance = 0.0f; // TODO: Calculate variance
    report.timestamp_us = get_system_time_us();
    
    send_message(&report, sizeof(report));
}

