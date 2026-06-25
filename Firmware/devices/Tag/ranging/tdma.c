/*----------------------------------------------------------------------------
*  @file    tdma.c
*  @brief   TDMA Slot Assignment Implementation
*
*           TDMA timing coordination and slot assignment functions
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include "ranging/tdma.h"
#include "core/types.h"
#include "core/config.h"
#include "protocol/messages.h"
#include "protocol/comm.h"
#include "utils/time.h"
#include "port_platform.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn slot_assignment_send()
*
* @brief Send slot assignments to selected anchors
*
* @return 0 on success, negative on error
*/
int slot_assignment_send(void) {
    g_loc_system.epoch_start_us = get_system_time_us() + 100000; // Start epoch 100ms from now
    
    // Create slot assignment message
    msg_slot_assign_t slot_msg;
    init_message_header(&slot_msg.header, MSG_SLOT_ASSIGN, 0xFFFF); // Broadcast to all
    slot_msg.tag_id = TAG_ID;
    slot_msg.epoch_start_us = g_loc_system.epoch_start_us;
    slot_msg.num_anchors = g_loc_system.active_anchor_count;
    
    // Assign slots to active anchors
    uint32_t slot_offset = 0;
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        slot_msg.slots[i].anchor_id = g_loc_system.active_anchors[i].anchor_id;
        slot_msg.slots[i].slot_order = i + 1;
        slot_msg.slots[i].slot_start_us = slot_offset;
        slot_msg.slots[i].slot_duration_ms = SLOT_DURATION_MS;
        
        // Update local anchor info
        g_loc_system.active_anchors[i].slot_start_us = slot_offset;
        
        slot_offset += (SLOT_DURATION_MS + GUARD_TIME_MS) * 1000; // Convert to microseconds
    }
    
    // Calculate actual message size (header + num_anchors slots)
    size_t msg_size = sizeof(msg_header_t) + sizeof(uint16_t) + sizeof(uint32_t) + sizeof(uint8_t) + 
                      (g_loc_system.active_anchor_count * sizeof(anchor_slot_t));
    
    DEBUG_PRINT("Sending slot assignment: %d anchors, msg_size=%d bytes\r\n", 
           g_loc_system.active_anchor_count, (int)msg_size);
    DEBUG_FLUSH();
    for (int i = 0; i < g_loc_system.active_anchor_count; i++) {
        DEBUG_PRINT("  Slot %d: anchor 0x%04X, start=%lu us\r\n", 
               i+1, slot_msg.slots[i].anchor_id, slot_msg.slots[i].slot_start_us);
        DEBUG_FLUSH();
    }
    
    // Send slot assignment multiple times for reliability
    for (int i = 0; i < 3; i++) {
        send_message(&slot_msg, msg_size);
        deca_sleep(20); // 20ms between sends
    }
    
    g_loc_system.state = STATE_SLOT_ASSIGNMENT;
    return 0;
}

