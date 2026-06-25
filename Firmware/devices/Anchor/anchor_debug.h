/*! ----------------------------------------------------------------------------
 *  @file    anchor_debug.h
 *  @brief   UWB Indoor Localization - Debug Controller
 *
 *           Debug print controller for anchor system:
 *           - Set DEBUG_PRINT_ENABLE to 0 for no print (silent mode)
 *           - Set DEBUG_PRINT_ENABLE to 1 for print enabled (verbose mode)
 *
 * @attention
 *
 * Copyright 2018 (c) Decawave Ltd, Dublin, Ireland.
 * All rights reserved.
 *
 * @author Taha Moussa
 */

#ifndef ANCHOR_DEBUG_H
#define ANCHOR_DEBUG_H

#include <stdio.h>

/* ===== DEBUG CONFIGURATION ===== */
/* Set to 0 to disable all debug prints, 1 to enable */
#define DEBUG_PRINT_ENABLE 1

/* ===== DEBUG MACROS ===== */
#if DEBUG_PRINT_ENABLE
    #define DEBUG_PRINTF(fmt, ...)  printf(fmt, ##__VA_ARGS__)
    #define DEBUG_PRINT(msg)        printf(msg)
#else
    #define DEBUG_PRINTF(fmt, ...)  /* No-op when disabled */
    #define DEBUG_PRINT(msg)        /* No-op when disabled */
#endif

/* ===== CONDITIONAL DEBUG LEVELS ===== */
/* Additional debug levels for fine-grained control */

/* Discovery debug (set to 0/1) */
#define DEBUG_DISCOVERY 0

/* Ranging debug (set to 0/1) */
#define DEBUG_RANGING 0

/* Position broadcast debug (set to 0/1) */
#define DEBUG_POSITION 1

/* Position OUTPUT only - prints "P: x:..., | A1:..., A2:..." (set to 0/1) */
#define DEBUG_POSITION_OUTPUT 1

/* Level-specific macros */
#if DEBUG_PRINT_ENABLE && DEBUG_DISCOVERY
    #define DEBUG_DISCOVERY_PRINTF(fmt, ...) printf(fmt, ##__VA_ARGS__)
#else
    #define DEBUG_DISCOVERY_PRINTF(fmt, ...)
#endif

#if DEBUG_PRINT_ENABLE && DEBUG_RANGING
    #define DEBUG_RANGING_PRINTF(fmt, ...) printf(fmt, ##__VA_ARGS__)
#else
    #define DEBUG_RANGING_PRINTF(fmt, ...)
#endif

#if DEBUG_PRINT_ENABLE && DEBUG_POSITION
    #define DEBUG_POSITION_PRINTF(fmt, ...) printf(fmt, ##__VA_ARGS__)
#else
    #define DEBUG_POSITION_PRINTF(fmt, ...)
#endif

/* Position output macro (separate from debug) */
#if DEBUG_POSITION_OUTPUT
    #define POSITION_OUTPUT_PRINTF(fmt, ...) printf(fmt, ##__VA_ARGS__)
#else
    #define POSITION_OUTPUT_PRINTF(fmt, ...)
#endif

#endif // ANCHOR_DEBUG_H
