/*----------------------------------------------------------------------------
*  @file    discovery.c
*  @brief   Anchor Discovery Functions Implementation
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

#include <stdio.h>
#include "discovery/discovery.h"
#include "discovery/anchor_mgmt.h"
#include "core/types.h"
#include "core/config.h"
#include "protocol/messages.h"
#include "protocol/comm.h"
#include "utils/time.h"
#include "port_platform.h"

/*! ------------------------------------------------------------------------------------------------------------------
* @fn discovery_start()
*
* @brief Start the anchor discovery process
*
* @return 0 on success, negative on error
*/
int discovery_start(void) {
    printf("=== DISCOVERY PHASE ===\r\n");
    
    g_loc_system.state = STATE_DISCOVERY;
    g_loc_system.discovery_start_us = get_system_time_us();
    g_loc_system.discovered_count = 0;
    
    // Clear discovered anchors active status
    for (int i = 0; i < MAX_ANCHORS; i++) {
        g_loc_system.discovered_anchors[i].is_active = false;
        g_loc_system.discovered_anchors[i].consecutive_failures = 0;
    }
    
    printf("Broadcasting TAG_DISCOVER for %dms...\r\n", DISCOVERY_WINDOW_MS);
    
    // Send discovery messages repeatedly
    msg_tag_discover_t discover_msg;
    init_message_header(&discover_msg.header, MSG_TAG_DISCOVER, 0xFFFF); // Broadcast
    discover_msg.tag_id = TAG_ID;
    discover_msg.timestamp_us = g_loc_system.discovery_start_us;
    
    uint32_t end_time = g_loc_system.discovery_start_us + (DISCOVERY_WINDOW_MS * 1000);
    int discovery_count = 0;
    
    while (get_system_time_us() < end_time) {
        // Send discovery message
        if (send_message(&discover_msg, sizeof(discover_msg)) == 0) {
            discovery_count++;
            printf("  Sent discovery #%d\r\n", discovery_count);
        }
        
        // Listen for responses
        discovery_process_responses();
        
        // Wait before next discovery transmission
        deca_sleep(100); // 100ms between discovery messages
    }
    
    printf("Discovery phase complete. Found %d anchors.\r\n", g_loc_system.discovered_count);
    return 0;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn discovery_process_responses()
*
* @brief Process anchor responses during discovery
*
* @return Number of new anchors discovered
*/
int discovery_process_responses(void) {
    msg_anchor_ack_t ack_msg;
    int received_len;
    int new_anchors = 0;
    
    // Check for multiple responses during this call
    for (int i = 0; i < 5; i++) { // Check up to 5 messages
        received_len = receive_message(&ack_msg, sizeof(ack_msg), 30); // 30ms timeout
        
        if (received_len == sizeof(msg_anchor_ack_t) && 
            ack_msg.header.msg_type == MSG_ANCHOR_ACK) {
            
            // Check if this anchor is in our known list
            int anchor_index = anchor_mgmt_find_anchor(ack_msg.anchor_id);
            
            if (anchor_index >= 0) {
                anchor_info_t *anchor = &g_loc_system.discovered_anchors[anchor_index];
                
                if (!anchor->is_active) {
                    // New anchor discovered
                    anchor->is_active = true;
                    anchor->last_range_time_us = get_system_time_us();
                    anchor->consecutive_failures = 0;
                    
                    g_loc_system.discovered_count++;
                    new_anchors++;
                    
                    printf("  ✓ Discovered Anchor 0x%04X at (%.1f, %.1f, %.1f)\r\n", 
                           anchor->anchor_id, anchor->x, anchor->y, anchor->z);
                } else {
                    // Update existing anchor info
                    anchor->last_range_time_us = get_system_time_us();
                }
            } else {
                printf("  ? Unknown anchor 0x%04X (not in configured list)\r\n", ack_msg.anchor_id);
            }
        }
    }
    
    return new_anchors;
}

