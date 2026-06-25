/*----------------------------------------------------------------------------
*  @file    state_machine.c
*  @brief   System State Machine Implementation
*
*           Main state machine orchestration
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include "core/state_machine.h"
#include "core/types.h"
#include "core/config.h"
#include "discovery/discovery.h"
#include "discovery/anchor_mgmt.h"
#include "ranging/tdma.h"
#include "ranging/ranging.h"
#include "positioning/position.h"
#include "protocol/comm.h"
#include "utils/time.h"
#include "utils/led_control.h"
#include "port_platform.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn localization_system_run()
*
* @brief Main system state machine
*
* @return none
*/
void localization_system_run(void) {
    // Update LEDs based on current system state
    led_update_from_state();
    
    switch (g_loc_system.state) {
        case STATE_INIT:
            // Start discovery
            discovery_start();
            discovery_select_anchors();
            
            if (g_loc_system.state != STATE_ERROR) {
                slot_assignment_send();
            }
            break;
            
        case STATE_SLOT_ASSIGNMENT:
            // Wait for epoch to start, then begin ranging
            if (get_system_time_us() >= g_loc_system.epoch_start_us) {
                ranging_start_round();
            }
            break;
            
        case STATE_RANGING:
            // Process current slot
            if (g_loc_system.current_slot < g_loc_system.active_anchor_count) {
                DEBUG_PRINT("Processing slot %d/%d for anchor 0x%04X\r\n", 
                       g_loc_system.current_slot + 1, g_loc_system.active_anchor_count,
                       g_loc_system.active_anchors[g_loc_system.current_slot].anchor_id);
                DEBUG_FLUSH();
                ranging_process_slot(g_loc_system.current_slot);
                g_loc_system.current_slot++;
            } else {
                // Round complete, calculate position
                DEBUG_PRINT("Round complete, moving to position calculation\r\n");
                DEBUG_FLUSH();
                g_loc_system.state = STATE_POSITION_CALC;
            }
            break;
            
        case STATE_POSITION_CALC:
            position_calculate_2d();
            
            // Send position broadcast to all anchors after each localization cycle
            send_position_broadcast();
            
            // Start next round
            deca_sleep(50); // Brief pause between rounds
            ranging_start_round();
            break;
            
        case STATE_ERROR:
            deca_sleep(1000);
            discovery_start();
            discovery_select_anchors();
            if (g_loc_system.state != STATE_ERROR) {
                slot_assignment_send();
            }
            break;
            
        default:
            g_loc_system.state = STATE_ERROR;
            break;
    }
}

