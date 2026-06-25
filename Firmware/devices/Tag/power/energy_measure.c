/*----------------------------------------------------------------------------
*  @file    energy_measure.c
*  @brief   Energy Consumption Measurement Module Implementation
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

#include "power/energy_measure.h"
#include "utils/time.h"
#include "deca_device_api.h"
#include "core/config.h"
#include <string.h>

/* ===== MODULE STATE ===== */
static float g_estimated_current_ma = 15.0f;  // Default estimated current in mA
static bool g_module_initialized = false;

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_init()
*
* @brief Initialize the energy measurement module
*
* @param estimated_current_ma Estimated current draw in milliamps during computation
*/
void energy_init(float estimated_current_ma) {
    if (estimated_current_ma > 0.0f) {
        g_estimated_current_ma = estimated_current_ma;
    }
    g_module_initialized = true;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_read_voltage_raw()
*
* @brief Read voltage from DW1000 SAR ADC
*        Uses the dwt_readtempvbat() function which returns voltage in lower byte
*
* @return Raw 8-bit voltage value
*/
uint8_t energy_read_voltage_raw(void) {
    // dwt_readtempvbat returns: voltage in bits [7:0], temperature in bits [15:8]
    uint16_t temp_vbat = dwt_readtempvbat(1);  // Use fast SPI
    return (uint8_t)(temp_vbat & 0xFF);  // Lower byte is voltage
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_read_temperature_raw()
*
* @brief Read temperature from DW1000 SAR ADC
*        Uses the dwt_readtempvbat() function which returns temperature in upper byte
*
* @return Raw 8-bit temperature value
*/
uint8_t energy_read_temperature_raw(void) {
    // dwt_readtempvbat returns: voltage in bits [7:0], temperature in bits [15:8]
    uint16_t temp_vbat = dwt_readtempvbat(1);  // Use fast SPI
    return (uint8_t)((temp_vbat >> 8) & 0xFF);  // Upper byte is temperature
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_read_temp_voltage()
*
* @brief Read both temperature and voltage from DW1000 in a single call
*
* @param voltage_raw Pointer to store raw voltage (can be NULL)
* @param temp_raw Pointer to store raw temperature (can be NULL)
*/
void energy_read_temp_voltage(uint8_t *voltage_raw, uint8_t *temp_raw) {
    uint16_t temp_vbat = dwt_readtempvbat(1);  // Use fast SPI
    
    if (voltage_raw != NULL) {
        *voltage_raw = (uint8_t)(temp_vbat & 0xFF);
    }
    if (temp_raw != NULL) {
        *temp_raw = (uint8_t)((temp_vbat >> 8) & 0xFF);
    }
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_convert_voltage()
*
* @brief Convert raw voltage to actual voltage in Volts
*        Formula from DW1000 datasheet: V = (raw - 40) * 0.0057 + 2.3
*
* @param raw_value Raw 8-bit ADC value
* @return Voltage in Volts
*/
float energy_convert_voltage(uint8_t raw_value) {
    // Per DW1000 datasheet: voltage = (raw - 40) * 0.0057 + 2.3
    // This formula converts the 8-bit ADC value to actual voltage
    return ((float)raw_value - 40.0f) * 0.0057f + 2.3f;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_convert_temperature()
*
* @brief Convert raw temperature to Celsius
*        Formula from DW1000 datasheet: T = (raw - 23) * 1.14
*
* @param raw_value Raw 8-bit ADC value
* @return Temperature in Celsius
*/
float energy_convert_temperature(uint8_t raw_value) {
    // Per DW1000 datasheet: temperature = (raw - 23) * 1.14
    return ((float)raw_value - 23.0f) * 1.14f;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_start_measurement()
*
* @brief Start energy measurement (record start time and voltage)
*
* @param measurement Pointer to measurement structure
*/
void energy_start_measurement(energy_measurement_t *measurement) {
    if (measurement == NULL) {
        return;
    }
    
    // Clear measurement structure
    memset(measurement, 0, sizeof(energy_measurement_t));
    
    // Record start time
    measurement->start_time_us = get_system_time_us();
    
    // Read voltage and temperature at start
    energy_read_temp_voltage(&measurement->voltage_raw, &measurement->temperature_raw);
    
    // Convert to actual values
    measurement->voltage_v = energy_convert_voltage(measurement->voltage_raw);
    measurement->temperature_c = energy_convert_temperature(measurement->temperature_raw);
    
    measurement->is_valid = false;  // Not valid until end_measurement is called
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_end_measurement()
*
* @brief End energy measurement and calculate energy consumed
*
* @param measurement Pointer to measurement structure
* @note Energy calculation: E = P * t = V * I * t
*       Where V is voltage, I is estimated current, t is time
*/
void energy_end_measurement(energy_measurement_t *measurement) {
    if (measurement == NULL) {
        return;
    }
    
    // Record end time
    measurement->end_time_us = get_system_time_us();
    
    // Calculate duration (handle wraparound)
    if (measurement->end_time_us >= measurement->start_time_us) {
        measurement->duration_us = measurement->end_time_us - measurement->start_time_us;
    } else {
        // Handle timer wraparound (32-bit counter)
        measurement->duration_us = (0xFFFFFFFF - measurement->start_time_us) + measurement->end_time_us + 1;
    }
    
    // Calculate power: P = V * I (in milliWatts since current is in mA)
    // Power (mW) = Voltage (V) * Current (mA)
    measurement->power_mw = measurement->voltage_v * g_estimated_current_ma;
    
    // Calculate energy: E = P * t
    // Energy (uJ) = Power (mW) * Time (us) / 1000
    // Because: 1 mW * 1 us = 1 nJ, so mW * us / 1000 = uJ
    measurement->energy_uj = measurement->power_mw * (float)measurement->duration_us / 1000.0f;
    
    measurement->is_valid = true;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_accumulate()
*
* @brief Add measurement to cumulative data
*
* @param cumulative Pointer to cumulative data structure
* @param measurement Pointer to single measurement
*/
void energy_accumulate(energy_cumulative_t *cumulative, const energy_measurement_t *measurement) {
    if (cumulative == NULL || measurement == NULL || !measurement->is_valid) {
        return;
    }
    
    // Accumulate energy
    cumulative->total_energy_uj += measurement->energy_uj;
    cumulative->total_energy_j = cumulative->total_energy_uj / 1000000.0f;  // uJ to J
    
    // Update count
    cumulative->measurement_count++;
    
    // Calculate running averages
    float n = (float)cumulative->measurement_count;
    cumulative->avg_duration_us = ((cumulative->avg_duration_us * (n - 1)) + (float)measurement->duration_us) / n;
    cumulative->avg_power_mw = ((cumulative->avg_power_mw * (n - 1)) + measurement->power_mw) / n;
}

/*! ------------------------------------------------------------------------------------------------------------------
* @fn energy_reset_cumulative()
*
* @brief Reset cumulative energy data
*
* @param cumulative Pointer to cumulative data structure
*/
void energy_reset_cumulative(energy_cumulative_t *cumulative) {
    if (cumulative == NULL) {
        return;
    }
    
    memset(cumulative, 0, sizeof(energy_cumulative_t));
}
