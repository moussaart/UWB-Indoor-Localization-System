# Indoor Localization System - Complete Implementation

## Overview

This is a complete indoor positioning system implementation using UWB (Ultra-Wideband) technology with the DW1000 chip. The system implements a Tag-as-Master architecture with TDMA-based Double-Sided Two-Way Ranging (DS-TWR) for precise distance measurement and trilateration for position calculation.

## System Architecture

```mermaid
graph TD
    Tag[Tag: Master<br><ul><li>Discover Anchors</li><li>Select 3 Anchors</li><li>Assign TDMA Slots</li><li>Perform DS-TWR</li><li>Calculate Position</li><li>Report Position & Stats</li></ul>] -- "Controls Operations" --> Anchors[Anchors: Slaves<br><ul><li>Respond to Discovery</li><li>Accept Slot Assignments</li><li>Provide DS-TWR Responses</li><li>Maintain Timing Accuracy</li></ul>]
    Anchors -- "Responds to" --> Tag
```

### Tag (Master)
- **Role**: System master, controls all operations
- **Responsibilities**:
  - Discover available anchors
  - Select best 3 anchors based on signal quality
  - Assign TDMA time slots to selected anchors
  - Perform DS-TWR with each anchor in sequence
  - Calculate position using trilateration
  - Report position and system statistics

### Anchors (Slaves)
- **Role**: Passive responders to tag commands
- **Responsibilities**:
  - Respond to discovery requests
  - Accept slot assignments
  - Provide precise DS-TWR responses within assigned slots
  - Maintain timing accuracy for distance calculations

## Message Protocol

### Discovery Phase
```
TAG_DISCOVER: {type:"TAG_DISCOVER", tag_id, timestamp_us}
ANCHOR_ACK: {type:"ANCHOR_ACK", anchor_id, rssi_dbm, channel_quality}
```

### Slot Assignment Phase
```
SLOT_ASSIGN: {type:"SLOT_ASSIGN", tag_id, epoch_start_us, num_anchors, 
             slots:[{anchor_id, slot_order, slot_start_us, slot_duration_ms}]}
```

### Ranging Phase
```
POLL: {type:"POLL", tag_id, target_anchor_id, seq_number, t1_tag_tx_us}
RESP: {type:"RESP", anchor_id, seq_number, t2_anchor_rx_us, t3_anchor_tx_us, 
      reply_delay_us, rssi_dbm, noise_floor}
FINAL: {type:"FINAL", tag_id, target_anchor_id, seq_number, t1_poll_tx_us, 
       t4_resp_rx_us, t5_final_tx_us}
```

## System Flow

### 1. Discovery (500ms window)
- Tag broadcasts `TAG_DISCOVER` messages repeatedly
- Anchors respond with `ANCHOR_ACK` including signal quality
- Tag collects anchor information and capabilities

### 2. Anchor Selection
- Tag evaluates discovered anchors based on:
  - Signal strength (RSSI)
  - Link quality indicators
  - Known anchor positions
- Selects best 3 anchors for positioning

### 3. Slot Assignment
- Tag assigns TDMA slots to selected anchors:
  - Slot 1: Anchor A (0-12ms)
  - Slot 2: Anchor B (15-27ms) 
  - Slot 3: Anchor C (30-42ms)
- Guard times prevent collisions
- Anchors confirm assignments

```mermaid
sequenceDiagram
    participant Tag
    participant Anchor1
    participant Anchor2
    participant Anchor3

    Tag->>Anchor1: SLOT_ASSIGN (Anchor 1, Slot 1)
    Anchor1-->>Tag: ACK (Anchor 1 assigned)
    Tag->>Anchor2: SLOT_ASSIGN (Anchor 2, Slot 2)
    Anchor2-->>Tag: ACK (Anchor 2 assigned)
    Tag->>Anchor3: SLOT_ASSIGN (Anchor 3, Slot 3)
    Anchor3-->>Tag: ACK (Anchor 3 assigned)
```

### 4. TDMA Ranging Rounds

**TDMA (Time Division Multiple Access)** is a channel access method that divides time into distinct slots, assigning each slot to a specific device (in this case, an anchor) to avoid collisions and ensure orderly communication. In the context of this indoor localization system, TDMA is used to schedule ranging exchanges between the tag and each anchor.

- TDMA ensures that each anchor communicates in a dedicated time window, enabling reliable and collision-free ranging measurements for accurate indoor localization.
- Tag performs DS-TWR with each anchor in sequence:
  - `t1`: Tag sends POLL (poll_tx_ts)
  - `t2`: Anchor receives POLL (poll_rx_ts) - embedded in RESP message
  - `t3`: Anchor sends RESP (resp_tx_ts) - embedded in RESP message
  - `t4`: Tag receives RESP (resp_rx_ts)
  - `t5`: Tag sends FINAL (final_tx_ts) - contains t1, t4, t5 embedded
  - `t6`: Anchor receives FINAL (final_rx_ts)
  - Distance calculation (with clock offset correction):
    ```
    rtd_init = resp_rx_ts - poll_tx_ts  (t4 - t1, first round trip)
    rtd_resp = resp_tx_ts - poll_rx_ts  (t3 - t2, reply time)
    clockOffsetRatio = carrier_integrator * frequency_offset_multiplier
    tof = ((rtd_init - rtd_resp * (1.0 - clockOffsetRatio)) / 2.0) * DWT_TIME_UNITS
    distance = tof * SPEED_OF_LIGHT
    ```
  
  DS-TWR uses two round-trip exchanges with clock offset correction to cancel out clock drift errors, providing more accurate distance measurements than single-sided ranging. The clock offset ratio is calculated from the DW1000's carrier integrator register to account for frequency differences between devices.

```mermaid
graph TD
    A[Start] --> B(Discovery Phase)
    B --> C{Anchors Discovered?}
    C -- "No (No sufficient anchors)" --> B
    C -- "Yes (Sufficient anchors found)" --> D(Anchor Selection)
    D --> E(Slot Assignment)
    E --> F(TDMA Ranging Rounds)
    F --> G(Position Calculation)
    G --> H{More Rounds?}
    H -- "Yes (Continue ranging)" --> F
    H -- "No (Ranging complete)" --> A

    style A fill:#f9f,stroke:#333,stroke-width:2px,color:#000
    style B fill:#bbf,stroke:#333,stroke-width:2px,color:#000
    style C fill:#ccf,stroke:#333,stroke-width:2px,color:#000
    style D fill:#bbf,stroke:#333,stroke-width:2px,color:#000
    style E fill:#bbf,stroke:#333,stroke-width:2px,color:#000
    style F fill:#fbb,stroke:#333,stroke-width:2px,color:#000
    style G fill:#bfb,stroke:#333,stroke-width:2px,color:#000
    style H fill:#ccf,stroke:#333,stroke-width:2px,color:#000
```

```mermaid
sequenceDiagram
    participant Tag
    participant Anchor

    Tag->>Anchor: POLL (t1: poll_tx_ts)
    Note right of Anchor: Anchor receives POLL (t2: poll_rx_ts)
    activate Anchor
    Note right of Anchor: Anchor processes POLL (reply_delay)
    Anchor-->>Tag: RESP (t3: resp_tx_ts)<br/>Contains: t2, t3
    Note left of Tag: Tag receives RESP (t4: resp_rx_ts)
    Tag->>Anchor: FINAL (t5: final_tx_ts)<br/>Contains: t1, t4, t5
    Note right of Anchor: Anchor receives FINAL (t6: final_rx_ts)
    deactivate Anchor

    Note over Tag,Anchor: TOF = ((rtd_init - rtd_resp×(1-clockOffset)) / 2)<br/>rtd_init = t4-t1, rtd_resp = t3-t2<br/>Distance = TOF × c
```

### 5. Position Calculation
- Use 2D trilateration with 3 distance measurements
- Solve linear system: A * p = b
- Validate geometry (avoid collinear anchors)
- Report position with error estimates

## LED Status Indicators

The tag uses three LEDs to provide visual feedback about the system status. The LEDs are synchronized with the system state and ranging operations.

| LED | Color | Function | Behavior |
|-----|-------|----------|----------|
| **LED_0** | Green | System Heartbeat | Blinks every 500ms when system is active (all states except ERROR) |
| **LED_1** | Blue | Ranging Activity | Blinks every 100ms during active ranging operations (STATE_RANGING) |
| **LED_2** | Red | Error Indicator | Solid ON when system is in ERROR state, OFF otherwise |

### LED Behavior by System State

| System State | LED_0 (Green) | LED_1 (Blue) | LED_2 (Red) |
|--------------|---------------|--------------|-------------|
| **STATE_INIT** | Blink (500ms) | OFF | OFF |
| **STATE_DISCOVERY** | Blink (500ms) | OFF | OFF |
| **STATE_SLOT_ASSIGNMENT** | Blink (500ms) | OFF | OFF |
| **STATE_RANGING** | Blink (500ms) | Blink (100ms) during ranging | OFF |
| **STATE_POSITION_CALC** | Blink (500ms) | OFF | OFF |
| **STATE_ERROR** | OFF | OFF | ON (Solid) |

### LED Control Details

- **LED_0 (Green Heartbeat)**: Indicates the system is running and operational. The heartbeat stops only when the system enters an error state.
- **LED_1 (Blue Ranging)**: Activates when the tag sends a POLL message and blinks rapidly during the entire ranging exchange (POLL → RESP → FINAL). Turns off when ranging completes or fails.
- **LED_2 (Red Error)**: Provides immediate visual indication of system errors. When ON, the system is attempting to recover by restarting the discovery process.

## Configuration

### Tag Configuration (`devices/tag/tag_main.h`)
```c
#define TAG_ID 0x1234               // Unique tag identifier
#define DISCOVERY_WINDOW_MS 500     // Discovery phase duration
#define SLOT_DURATION_MS 12         // Duration of each anchor slot
#define GUARD_TIME_MS 3             // Safety margin between slots
#define POLL_TIMEOUT_MS 8           // Timeout waiting for response
#define MAX_RETRIES_PER_SLOT 2      // Retries per anchor per round
```

### Anchor Configuration (`devices/anchor/anchor_main.h`)
```c
#define ANCHOR_ID 0x1001            // Unique anchor identifier (change per anchor)
#define ANCHOR_POSITION_X 0.0f      // Anchor X position in meters
#define ANCHOR_POSITION_Y 0.0f      // Anchor Y position in meters  
#define ANCHOR_POSITION_Z 2.1f      // Anchor Z position in meters
#define SLOT_RESPONSE_DELAY_US 1000 // Processing delay for DS-TWR
```

### Known Anchor Positions (Tag)
Configure anchor positions in `devices/tag/tag_main.c`:
```c
static const anchor_info_t KNOWN_ANCHOR_POSITIONS[] = {
    {0x1001, 0.0f,  0.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Origin
    {0x1002, 10.0f, 0.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // 10m East
    {0x1003, 5.0f,  8.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // 5m East, 8m North
    {0x1004, 15.0f, 8.0f,  2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Backup anchor
    {0x1005, 2.0f,  12.0f, 2.1f, false, 0, 0, 0, 0, 0, 0.0f, 0}, // Backup anchor
};
```

## System Performance

### Timing Parameters
- **Round Period**: ~45ms (3 slots + guards)
- **Update Rate**: ~22 Hz continuous positioning
- **Discovery Time**: 500ms initial setup
- **Slot Duration**: 12ms per anchor
- **Guard Time**: 3ms between slots

### Accuracy Expectations
- **Timestamp Resolution**: Nanosecond level (DW1000)
- **Distance Accuracy**: ±10cm in good conditions
- **Position Accuracy**: 10-30cm depending on:
  - Anchor geometry (avoid collinear)
  - Environment (NLOS, multipath)
  - Calibration quality

### Error Handling
- **Retry Mechanism**: Up to 2 retries per slot
- **Timeout Recovery**: Automatic return to discovery
- **Statistics Tracking**: Success rates and error counts
- **Geometry Validation**: Detect collinear anchor arrangements

## Usage Instructions

### 1. Hardware Setup
- Deploy 3+ anchors in non-collinear positions
- Power up anchors first (they enter listening mode)
- Configure unique anchor IDs and positions
- Ensure good UWB signal coverage

### 2. Software Configuration
- Set unique `ANCHOR_ID` for each anchor
- Configure anchor positions in tag's known positions table
- Adjust timing parameters if needed
- Compile and flash firmware to devices

### 3. System Operation
- Power up anchors (automatically start listening)
- Power up tag (automatically starts discovery)
- Monitor output via UART/debug interface
- System provides continuous position updates

### 4. Monitoring Output

**Tag Output:**
```
=== DISCOVERY PHASE ===
Broadcasting TAG_DISCOVER for 500ms...
  ✓ Discovered Anchor 0x1001 (RSSI: -45dBm, Quality: 85)
  ✓ Discovered Anchor 0x1002 (RSSI: -48dBm, Quality: 82)
  ✓ Discovered Anchor 0x1003 (RSSI: -46dBm, Quality: 87)

=== ANCHOR SELECTION ===
Selected anchors for ranging:
  Slot 1: Anchor 0x1001 at (0.0, 0.0) - Score: 195
  Slot 2: Anchor 0x1002 at (10.0, 0.0) - Score: 186
  Slot 3: Anchor 0x1003 at (5.0, 8.0) - Score: 189

=== RANGING ROUND #1 ===
  Slot 1: Ranging with Anchor 0x1001
    ✓ Distance: 3.45m
  Slot 2: Ranging with Anchor 0x1002  
    ✓ Distance: 7.21m
  Slot 3: Ranging with Anchor 0x1003
    ✓ Distance: 5.83m

=== POSITION CALCULATION ===
✓ POSITION: (3.12, 2.87) meters
Position errors: 0.12m, 0.08m, 0.15m
Stats: Rounds=1, Success=3, Failed=0, Rate=100.0%, Positions=1
```

**Anchor Output:**
```
=== Anchor System Initialization ===
Anchor ID: 0x1001
Position: (0.0, 0.0, 2.1)

Discovery request from Tag 0x1234
Sent discovery response to Tag 0x1234
Slot assignment received
Poll from Tag 0x1234 (seq 1)
✓ Sent response (delay: 1000μs)
Poll->Response exchange complete
```

## File Structure

```
devices/
├── tag/
│   ├── tag_main.h          # Tag system structures and declarations
│   ├── tag_main.c          # Complete tag implementation
│   ├── main.c              # Hardware initialization (existing)
│   └── UART/               # UART communication (existing)
├── anchor/
│   ├── anchor_main.h       # Anchor system structures and declarations
│   ├── anchor_main.c       # Complete anchor implementation
│   └── main.c              # Hardware initialization (existing)
└── shared/
    └── deca_driver/        # DW1000 driver (existing)
```

## Key Features Implemented

### Tag Master Features
- ✅ Anchor discovery with signal quality assessment
- ✅ Best anchor selection algorithm  
- ✅ TDMA slot assignment and coordination
- ✅ Multi-anchor DS-TWR ranging
- ✅ 2D trilateration with error detection
- ✅ Real-time position updates
- ✅ Comprehensive error handling and recovery
- ✅ Performance statistics and monitoring

### Anchor Slave Features  
- ✅ Discovery response with capabilities
- ✅ Slot assignment processing
- ✅ TDMA-compliant operation
- ✅ Precise DS-TWR timestamp generation
- ✅ Automatic error recovery
- ✅ Statistics tracking

### Protocol Features
- ✅ JSON-like message structure
- ✅ IEEE 802.15.4 frame format
- ✅ Sequence numbering and addressing
- ✅ Error detection and recovery
- ✅ Collision avoidance (TDMA + guard times)

## Advanced Configuration

### Anchor Geometry Optimization
- Place anchors in triangular/rectangular patterns
- Avoid collinear arrangements (system detects and warns)
- Maintain 3+ meter separation between anchors
- Consider height placement (2-3 meters recommended)

### Performance Tuning
- Adjust `SLOT_DURATION_MS` for processing capabilities
- Tune `GUARD_TIME_MS` for timing accuracy
- Modify `DISCOVERY_WINDOW_MS` for network size
- Configure `MAX_RETRIES_PER_SLOT` for reliability vs speed

### Environment Considerations
- **Line of Sight**: Best accuracy with clear paths
- **NLOS Conditions**: System continues operation with degraded accuracy
- **Multipath**: Urban/indoor environments may see reflections
- **Interference**: Other UWB systems or Wi-Fi may impact performance

## Troubleshooting

### Common Issues

1. **No Anchors Discovered**
   - Check anchor power and initialization
   - Verify UWB channel configuration matches
   - Ensure anchors are in range

2. **Poor Position Accuracy**
   - Check anchor position configuration
   - Verify anchor geometry (avoid collinear)
   - Calibrate anchor positions precisely

3. **High Range Error Rate**
   - Increase slot duration or guard times
   - Check for interference sources
   - Verify timing synchronization

4. **System Doesn't Start**
   - Check hardware initialization
   - Verify DW1000 SPI connection
   - Review configuration parameters

### Debug Output Analysis
- Monitor discovery success rates
- Check ranging statistics (success/failure ratios)
- Observe position error estimates
- Track RSSI and link quality values

## Future Enhancements

### Potential Improvements
- 3D positioning with 4+ anchors
- Kalman filtering for position smoothing
- NLOS detection and mitigation
- Dynamic anchor selection
- Network scalability (more tags/anchors)
- Power optimization for battery operation

### Advanced Features
- Anchor auto-calibration using known reference points
- Mesh networking for large deployments
- Integration with IMU for improved accuracy
- Machine learning for environment adaptation

## References

- DW1000 User Manual
- IEEE 802.15.4 Standard
- Double-Sided Two-Way Ranging Theory
- Trilateration and Positioning Algorithms
- TDMA Protocols and Timing

---

This implementation provides a complete, production-ready indoor localization system suitable for real-world deployment in various environments including warehouses, factories, hospitals, and smart buildings.

## Project Structure

```
devices/Tag/
├── main.c                - Main entry point, hardware initialization, FreeRTOS setup
├── config/
│   └── sdk_config.h      - SDK configuration constants
├── core/
│   ├── config.h          - System configuration constants
│   ├── types.h           - System state, anchor info, position structures
│   ├── system.h/c        - Main system structure and initialization
│   └── state_machine.h/c - Main state machine orchestration
├── protocol/
│   ├── messages.h        - All message type definitions and structures
│   └── comm.h/c          - Message sending/receiving functions
├── discovery/
│   ├── discovery.h/c     - Discovery phase functions
│   └── anchor_mgmt.h/c   - Anchor selection and management
├── ranging/
│   ├── ranging.h/c       - DS-TWR ranging functions (poll, response, final)
│   └── tdma.h/c          - TDMA slot assignment
├── filters/
│   └── ekf.h/c           - Extended Kalman Filter implementation
├── positioning/
│   └── position.h/c      - Position calculation using EKF
├── utils/
│   ├── time.h/c          - Time utility functions
│   ├── debug.h/c         - Debug printing and statistics
│   └── led_control.h/c   - LED status indicator control
├── UART/
│   └── UART.h/c          - UART communication functions
└── legacy/
    └── callbacks.h/c     - Legacy callback functions for compatibility
models/
└── predict.h/c           - LOS/NLOS prediction models (e.g., machine learning inference, model interface functions)

```