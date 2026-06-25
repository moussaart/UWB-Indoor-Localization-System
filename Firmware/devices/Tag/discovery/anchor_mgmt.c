/*----------------------------------------------------------------------------
*  @file    anchor_mgmt.c
*  @brief   Anchor Management Functions Implementation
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

#include <stdio.h>
#include <string.h>
#include "discovery/anchor_mgmt.h"
#include "core/types.h"
#include "core/config.h"

/* ===== PREDEFINED ANCHOR POSITIONS ===== */
// These would normally be configured/calibrated for your specific setup
/* ===== ANCHOR POSITIONS DATABASE ===== */
// Default positions - used if configuration is skipped
static const anchor_info_t DEFAULT_ANCHOR_POSITIONS[] = {
    {0x1001, 0.0f,  0.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 1 
    {0x1002, 4.98f, 0.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 2 
    {0x1003, 4.98f,  6.5f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 3 
    {0x1004, 0.0f, 6.5f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 4 
    {0x1005, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 5 
    {0x1006, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 6 
    {0x1007, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 7 
    {0x1008, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 8 
    {0x1009, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 9 
    {0x1010, 0.3f,  0.3f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Anchor 10 
};

// Mutable anchor storage
static anchor_info_t known_anchors[MAX_ANCHORS];
static uint8_t num_known_anchors = 0;

void anchor_mgmt_init_defaults(void) {
    num_known_anchors = sizeof(DEFAULT_ANCHOR_POSITIONS) / sizeof(DEFAULT_ANCHOR_POSITIONS[0]);
    if (num_known_anchors > MAX_ANCHORS) {
        num_known_anchors = MAX_ANCHORS;
    }
    
    memcpy(known_anchors, DEFAULT_ANCHOR_POSITIONS, num_known_anchors * sizeof(anchor_info_t));
    printf("Initialized %d default anchors.\r\n", num_known_anchors);
}

int anchor_mgmt_update_position(uint16_t id, float x, float y, float z) {
    // Check if anchor already exists
    for (int i = 0; i < num_known_anchors; i++) {
        if (known_anchors[i].anchor_id == id) {
            known_anchors[i].x = x;
            known_anchors[i].y = y;
            known_anchors[i].z = z;
            return 0; // Updated
        }
    }
    
    // Add new anchor if space permits
    if (num_known_anchors < MAX_ANCHORS) {
        memset(&known_anchors[num_known_anchors], 0, sizeof(anchor_info_t));
        known_anchors[num_known_anchors].anchor_id = id;
        known_anchors[num_known_anchors].x = x;
        known_anchors[num_known_anchors].y = y;
        known_anchors[num_known_anchors].z = z;
        num_known_anchors++;
        return 1; // Added
    }
    
    return -1; // Full
}

const anchor_info_t* anchor_mgmt_get_known_positions(void) {
    return known_anchors;
}

uint8_t anchor_mgmt_get_num_known_anchors(void) {
    return num_known_anchors;
}

int anchor_mgmt_find_anchor(uint16_t anchor_id) {
    for (int j = 0; j < num_known_anchors; j++) {
        if (g_loc_system.discovered_anchors[j].anchor_id == anchor_id) {
            return j;
        }
    }
    return -1;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn discovery_select_anchors()
*
* @brief Select all discovered anchors for ranging (up to MAX_ANCHORS)
*
* @return 0 on success, negative on error
*/
int discovery_select_anchors(void) {
    printf("\n=== ANCHOR SELECTION ===\r\n");
    
    if (g_loc_system.discovered_count < MIN_ANCHORS_FOR_2D) {
        printf("ERROR: Only %d anchors found, need at least %d for 2D positioning\r\n", 
               g_loc_system.discovered_count, MIN_ANCHORS_FOR_2D);
        g_loc_system.state = STATE_ERROR;
        return -1;
    }
    
    // Simple selection: use all available discovered anchors (up to MAX_ANCHORS)
    int selected_count = 0;
    
    printf("Available anchors:\r\n");
    for (int i = 0; i < g_loc_system.discovered_count && selected_count < MAX_ANCHORS; i++) {
        anchor_info_t *anchor = &g_loc_system.discovered_anchors[i];
        if (anchor->is_active) {
            printf("  ✓ Anchor 0x%04X at (%.1f, %.1f)\r\n",
                   anchor->anchor_id, anchor->x, anchor->y);
            
            // Copy to active anchors list
            memcpy(&g_loc_system.active_anchors[selected_count], anchor, sizeof(anchor_info_t));
            g_loc_system.active_anchors[selected_count].slot_order = selected_count + 1;
            selected_count++;
        }
    }
    
    g_loc_system.active_anchor_count = selected_count;
    printf("Selected %d anchors for ranging.\r\n", selected_count);
    
    return 0;
}

