/*----------------------------------------------------------------------------
*  @file    main.c
*  @brief   Main Function
*
*           Main function for the Indoor Localization System
* 
* @attention
*
* Copyright 2025 (c) IRISA lab, Lannion, France.
*
* All rights reserved.
*
* @author Taha Moussa
*/

#include "sdk_config.h"
#include "FreeRTOS.h"
#include "task.h"
#include "timers.h"
#include "bsp.h"
#include "boards.h"
#include "nordic_common.h"
#include "nrf_drv_clock.h"
#include "nrf_drv_spi.h"
#include "nrf_uart.h"
#include "app_util_platform.h"
#include "nrf_gpio.h"
#include "nrf_delay.h"
#include "nrf_log.h"
#include "nrf.h"
#include "app_error.h"
#include "app_util_platform.h"
#include "app_error.h"
#include <string.h>
#include "port_platform.h"
#include "deca_types.h"
#include "deca_param_types.h"
#include "deca_regs.h"
#include "deca_device_api.h"
#include "uart.h"
#include "core/system.h"
#include "legacy/callbacks.h"
#include "nrf_drv_gpiote.h"
#include "utils/led_control.h"
	
//-----------------dw1000----------------------------

/*DW1000 config function*/
static dwt_config_t config = {
    5,                /* Channel number. */
    DWT_PRF_64M,      /* Pulse repetition frequency. */
    DWT_PLEN_128,     /* Preamble length. Used in TX only. */
    DWT_PAC8,         /* Preamble acquisition chunk size. Used in RX only. */
    10,               /* TX preamble code. Used in TX only. */
    10,               /* RX preamble code. Used in RX only. */
    0,                /* 0 to use standard SFD, 1 to use non-standard SFD. */
    DWT_BR_6M8,       /* Data rate. */
    DWT_PHRMODE_STD,  /* PHY header mode. */
    (129 + 8 - 8)     /* SFD timeout (preamble length + 1 + SFD length - PAC size). Used in RX only. */
};

/* Preamble timeout, in multiple of PAC size. See NOTE 3 below. */
#define PRE_TIMEOUT 1000

/* Delay between frames, in UWB microseconds. See NOTE 1 below. */
#define POLL_TX_TO_RESP_RX_DLY_UUS 100 

/*Should be accurately calculated during calibration*/
// TX_ANT_DLY and RX_ANT_DLY are defined in port_platform.h - don't redefine here
#define RX_ANT_DLY 16456  // Keep local RX_ANT_DLY if different from port_platform.h	

//--------------dw1000---end---------------

#ifdef USE_FREERTOS

TaskHandle_t  ss_initiator_task_handle;   /**< Reference to SS TWR Initiator FreeRTOS task. */
extern void ss_initiator_task_function (void * pvParameter);
TimerHandle_t led_heartbeat_timer_handle;  /**< Reference to LED0 heartbeat FreeRTOS timer (500ms). */
TimerHandle_t led_ranging_timer_handle;    /**< Reference to LED1 ranging FreeRTOS timer (100ms). */
#endif

#ifdef USE_FREERTOS

/**@brief The function to call when the LED0 heartbeat timer expires.
 *
 * @param[in] pvParameter   Pointer that will be used as the parameter for the timer.
 */
static void led_heartbeat_timer_callback (TimerHandle_t xTimer)
{
  UNUSED_PARAMETER(xTimer);
  led_heartbeat_toggle();
}

/**@brief The function to call when the LED1 ranging timer expires.
 *
 * @param[in] pvParameter   Pointer that will be used as the parameter for the timer.
 */
static void led_ranging_timer_callback (TimerHandle_t xTimer)
{
  UNUSED_PARAMETER(xTimer);
  led_ranging_toggle();
}
#else

  extern int ss_init_run(void);

#endif   // #ifdef USE_FREERTOS


void vInterruptInit (void);

// Function to read and print DW1000 diagnostic information
void read_dw1000_diagnostics_and_print(void)
{
    dwt_rxdiag_t rx_diagnostics;

    // Read diagnostic information
    dwt_readdiagnostics(&rx_diagnostics);

    // Print the diagnostic values to the console
    printf("DW1000 RX Diagnostics:\r\n");
    printf("  RXPACC: %u\r\n", rx_diagnostics.rxPreamCount);
    printf("  MAX_NOISE: %u\r\n", rx_diagnostics.maxNoise);
    printf("  Max Growth CIR: %u\r\n", rx_diagnostics.maxGrowthCIR);
    printf("  First Path Amp 1: %u\r\n", rx_diagnostics.firstPathAmp1);
    printf("  First Path Amp 2: %u\r\n", rx_diagnostics.firstPathAmp2);
    printf("  First Path Amp 3: %u\r\n", rx_diagnostics.firstPathAmp3);
    printf("  Standard Noise: %u\r\n", rx_diagnostics.stdNoise);
    printf("  First Path Index: %u\r\n", rx_diagnostics.firstPath);
}

#include "SEGGER_RTT.h"
#include "discovery/anchor_mgmt.h"

void wait_for_anchor_configuration(void) {
    char input_buffer[64];
    int buffer_pos = 0;
    
    // Initialize defaults first
    anchor_mgmt_init_defaults();
    
    // Initialize Button 0 as input with pull-up
    // This ensures it doesn't read as pressed (low) when floating
    nrf_gpio_cfg_input(BSP_BOARD_BUTTON_0, NRF_GPIO_PIN_PULLUP);
    
    printf("\r\n=== ANCHOR CONFIGURATION ===\r\n");
    printf("Press Button 1 or send 'OK' via RTT to start discovery.\r\n");
    printf("Send 'SET <id_hex> <x> <y> <z>' to configure anchors.\r\n");
    printf("Example: SET 1001 0.5 2.5 1.0\r\n");
    
    while (1) {
        // Check Button 0 (assuming active low or handled by bsp)
        // Using bsp_board_button_state_get from boards.h
        if (bsp_board_button_state_get(BSP_BOARD_BUTTON_0)) {
            printf("Button pressed. Starting with current configuration.\r\n");
            nrf_delay_ms(500); 
            break;
        }
        
        // Check RTT
        int c = SEGGER_RTT_GetKey();
        if (c >= 0) {
            if (c == '\n' || c == '\r') {
                if (buffer_pos > 0) {
                    input_buffer[buffer_pos] = 0;
                    
                    if (strcmp(input_buffer, "OK") == 0 || strcmp(input_buffer, "ok") == 0) {
                        printf("OK received. Starting.\r\n");
                        break;
                    } else if (strncmp(input_buffer, "SET", 3) == 0 || strncmp(input_buffer, "set", 3) == 0) {
                        int id_int;
                        float x, y, z;
                        // Skip "SET " (4 chars)
                        // sscanf might need standard library, ensure generic libc is linked or use basic parsing
                        if (sscanf(input_buffer + 4, "%x %f %f %f", &id_int, &x, &y, &z) == 4) {
                            anchor_mgmt_update_position((uint16_t)id_int, x, y, z);
                            printf("  Updated Anchor 0x%04X: (%.2f, %.2f, %.2f)\r\n", id_int, x, y, z);
                        } else {
                            printf("  Invalid format. Use: SET <id_hex> <x> <y> <z>\r\n");
                        }
                    } else {
                        printf("  Unknown command: '%s'\r\n", input_buffer);
                    }
                }
                buffer_pos = 0;
                printf("> "); // Prompt
            } else if (buffer_pos < sizeof(input_buffer) - 1) {
                input_buffer[buffer_pos++] = (char)c;
            }
        }
        
        nrf_delay_ms(10);
    }
    
    // Print final configuration
    printf("Final Configuration (%d anchors):\r\n", anchor_mgmt_get_num_known_anchors());
    const anchor_info_t* anchors = anchor_mgmt_get_known_positions();
    for(int i=0; i<anchor_mgmt_get_num_known_anchors(); i++) {
        printf("  0x%04X: (%.2f, %.2f, %.2f)\r\n", 
               anchors[i].anchor_id, anchors[i].x, anchors[i].y, anchors[i].z);
    }
}

int main(void)
{
    
  /* Initialize LED system */
  led_init();

  // Wait for user configuration of anchors
  wait_for_anchor_configuration();

  #ifdef USE_FREERTOS
    /* Create timer for LED0 heartbeat (500ms period) */
    led_heartbeat_timer_handle = xTimerCreate( "LED_HB", pdMS_TO_TICKS(500), pdTRUE, NULL, led_heartbeat_timer_callback);
    UNUSED_VARIABLE(xTimerStart(led_heartbeat_timer_handle, 0));

    /* Create timer for LED1 ranging activity (100ms period) */
    led_ranging_timer_handle = xTimerCreate( "LED_RNG", pdMS_TO_TICKS(100), pdTRUE, NULL, led_ranging_timer_callback);
    UNUSED_VARIABLE(xTimerStart(led_ranging_timer_handle, 0));

    /* Create task for SS TWR Initiator set to 2 */
    UNUSED_VARIABLE(xTaskCreate(ss_initiator_task_function, "SSTWR_INIT", configMINIMAL_STACK_SIZE + 200, NULL, 2, &ss_initiator_task_handle));
  #endif // #ifdef USE_FREERTOS
  
  //-------------dw1000  ini------------------------------------	

  /* Setup NRF52832 interrupt on GPIO 25 : connected to DW1000 IRQ*/
  vInterruptInit();
	
  /*Initialization UART*/
  boUART_Init ();
  printf("Singled Sided Two Way Ranging Initiator with Interrupt Example \r\n");
	
  /* Reset DW1000 */
  reset_DW1000(); 

  /* Set SPI clock to 2MHz */
  port_set_dw1000_slowrate();			
  
  /* Init the DW1000 */
  if (dwt_initialise(DWT_LOADUCODE) == DWT_ERROR)
  {
    //Init of DW1000 Failed
    while (1) {};
  }

  // Set SPI to 8MHz clock  
  port_set_dw1000_fastrate();

  /* Configure DW1000. */
  dwt_configure(&config);

  /* Initialization of the DW1000 interrupt*/
  /* Callback are defined in ss_init_main.c */
  dwt_setcallbacks(&tx_conf_cb, &rx_ok_cb, &rx_to_cb, &rx_err_cb);

  /* Enable wanted interrupts (TX confirmation, RX good frames, RX timeouts and RX errors). */
  dwt_setinterrupt(DWT_INT_TFRS | DWT_INT_RFCG | DWT_INT_RFTO | DWT_INT_RXPTO | DWT_INT_RPHE | DWT_INT_RFCE | DWT_INT_RFSL | DWT_INT_SFDT, 1);

  /* Apply default antenna delay value. See NOTE 2 below. */
  dwt_setrxantennadelay(RX_ANT_DLY);
  dwt_settxantennadelay(TX_ANT_DLY);

  /* Set preamble timeout for expected frames. See NOTE 3 below. */
  //dwt_setpreambledetecttimeout(0); // PRE_TIMEOUT
          
  /* Set expected response's delay and timeout. 
  * As this example only handles one incoming frame with always the same delay and timeout, those values can be set here once for all. */
  dwt_setrxaftertxdelay(POLL_TX_TO_RESP_RX_DLY_UUS);
  dwt_setrxtimeout(65000); // Maximum value timeout with DW1000 is 65ms  

  //-------------dw1000  ini------end---------------------------	
  // IF WE GET HERE THEN THE LEDS WILL BLINK

  #ifdef USE_FREERTOS		
    /* Start FreeRTOS scheduler. */
    vTaskStartScheduler();	
      while(1)
      {
      //read_dw1000_diagnostics_and_print(); // Delay for 1 second to avoid spamming the consol
      };
  #else
    // No RTOS task here so just call the main loop here.
    // Loop forever responding to ranging requests.
      while (1)
      {
        ss_init_run();
        //read_dw1000_diagnostics_and_print(); // Delay for 1 second to avoid spamming the console
      }
		
  #endif
		
}

/*DWM1000 interrupt initialization and handler definition*/

/*!
* Interrupt handler calls the DW1000 ISR API. Call back corresponding to each event defined in ss_init_main
*/
void vInterruptHandler(nrf_drv_gpiote_pin_t pin, nrf_gpiote_polarity_t action)
{
  dwt_isr(); // DW1000 interrupt service routine 
}

/*!
* @brief Configure an IO pin as a positive edge triggered interrupt source.
*/
void vInterruptInit (void)
{
  ret_code_t err_code;

  if (nrf_drv_gpiote_is_init())
    printf("nrf_drv_gpiote_init already installed\n");
  else
    nrf_drv_gpiote_init();

  // input pin, +ve edge interrupt, no pull-up
  nrf_drv_gpiote_in_config_t in_config = GPIOTE_CONFIG_IN_SENSE_LOTOHI(true);
  in_config.pull = NRF_GPIO_PIN_NOPULL;

  // Link this pin interrupt source to its interrupt handler
  err_code = nrf_drv_gpiote_in_init(DW1000_IRQ, &in_config, vInterruptHandler);
  APP_ERROR_CHECK(err_code);

  nrf_drv_gpiote_in_event_enable(DW1000_IRQ, true);
}


/*****************************************************************************************************************************************************
 * NOTES:
 *
 * 1. The single-sided two-way ranging scheme implemented here has to be considered carefully as the accuracy of the distance measured is highly
 *    sensitive to the clock offset error between the devices and the length of the response delay between frames. To achieve the best possible
 *    accuracy, this response delay must be kept as low as possible. In order to do so, 6.8 Mbps data rate is used in this example and the response
 *    delay between frames is defined as low as possible. The user is referred to User Manual for more details about the single-sided two-way ranging
 *    process.  NB:SEE ALSO NOTE 11.
 * 2. The sum of the values is the TX to RX antenna delay, this should be experimentally determined by a calibration process. Here we use a hard coded
 *    value (expected to be a little low so a positive error will be seen on the resultant distance estimate. For a real production application, each
 *    device should have its own antenna delay properly calibrated to get good precision when performing range measurements.
 * 3. This timeout is for complete reception of a frame, i.e. timeout duration must take into account the length of the expected frame. Here the value
 *    is arbitrary but chosen large enough to make sure that there is enough time to receive the complete response frame sent by the responder at the
 *    6.8M data rate used (around 200 µs).
 * 4. In a real application, for optimum performance within regulatory limits, it may be necessary to set TX pulse bandwidth and TX power, (using
 *    the dwt_configuretxrf API call) to per device calibrated values saved in the target system or the DW1000 OTP memory.
 * 5. The user is referred to DecaRanging ARM application (distributed with EVK1000 product) for additional practical example of usage, and to the
 *     DW1000 API Guide for more details on the DW1000 driver functions.
 *
 ****************************************************************************************************************************************************/


