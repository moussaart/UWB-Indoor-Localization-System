/*----------------------------------------------------------------------------
*  @file    energy_measure.h
*  @brief   Energy Consumption Measurement Module
*
*           Measures energy consumption using DW1000 SAR ADC for voltage
*           and system timer for execution time
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#ifndef ENERGY_MEASURE_H
#define ENERGY_MEASURE_H

#include <stdint.h>
#include <stdbool.h>

/* ===== ENERGY MEASUREMENT STRUCTURES ===== */

/**
 * @brief Energy measurement data for a single measurement period
 */
typedef struct {
    uint32_t start_time_us;     // Start time in microseconds
    uint32_t end_time_us;       // End time in microseconds
    uint32_t duration_us;       // Duration in microseconds
    uint8_t voltage_raw;        // Raw voltage reading from ADC (8-bit)
    uint8_t temperature_raw;    // Raw temperature reading from ADC (8-bit)
    float voltage_v;            // Converted voltage in Volts
    float temperature_c;        // Converted temperature in Celsius
    float energy_uj;            // Energy consumed in microJoules
    float power_mw;             // Power in milliWatts
    bool is_valid;              // Measurement validity flag
} energy_measurement_t;

/**
 * @brief Cumulative energy data for a filter
 */
typedef struct {
    float total_energy_uj;      // Total energy consumed in microJoules
    float total_energy_j;       // Total energy consumed in Joules
    uint32_t measurement_count; // Number of measurements taken
    float avg_duration_us;      // Average execution time
    float avg_power_mw;         // Average power consumption
} energy_cumulative_t;

/* ===== FUNCTION DECLARATIONS ===== */

/**
 * @brief Initialize the energy measurement module
 * @param estimated_current_ma Estimated current draw in milliamps during computation
 */
void energy_init(float estimated_current_ma);

/**
 * @brief Read voltage from DW1000 SAR ADC
 * @return Raw 8-bit voltage value
 */
uint8_t energy_read_voltage_raw(void);

/**
 * @brief Read temperature from DW1000 SAR ADC
 * @return Raw 8-bit temperature value
 */
uint8_t energy_read_temperature_raw(void);

/**
 * @brief Convert raw voltage to actual voltage in Volts
 * @param raw_value Raw 8-bit ADC value
 * @return Voltage in Volts
 */
float energy_convert_voltage(uint8_t raw_value);

/**
 * @brief Convert raw temperature to Celsius
 * @param raw_value Raw 8-bit ADC value
 * @return Temperature in Celsius
 */
float energy_convert_temperature(uint8_t raw_value);

/**
 * @brief Start energy measurement (record start time and voltage)
 * @param measurement Pointer to measurement structure
 */
void energy_start_measurement(energy_measurement_t *measurement);

/**
 * @brief End energy measurement and calculate energy consumed
 * @param measurement Pointer to measurement structure
 * @note This function calculates duration, power, and energy
 */
void energy_end_measurement(energy_measurement_t *measurement);

/**
 * @brief Add measurement to cumulative data
 * @param cumulative Pointer to cumulative data structure
 * @param measurement Pointer to single measurement
 */
void energy_accumulate(energy_cumulative_t *cumulative, const energy_measurement_t *measurement);

/**
 * @brief Reset cumulative energy data
 * @param cumulative Pointer to cumulative data structure
 */
void energy_reset_cumulative(energy_cumulative_t *cumulative);

/**
 * @brief Read both temperature and voltage from DW1000
 * @param voltage_raw Pointer to store raw voltage (can be NULL)
 * @param temp_raw Pointer to store raw temperature (can be NULL)
 */
void energy_read_temp_voltage(uint8_t *voltage_raw, uint8_t *temp_raw);

#endif // ENERGY_MEASURE_H
