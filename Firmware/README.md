# UWB Embedded Firmware

This directory contains the embedded C firmware for the DWM1001 hardware (based on DecaWave's DW1000 UWB IC and Nordic Semiconductor's nRF52832 SoC).

The firmware implements a highly customized **Indoor Localization System** utilizing a Tag-as-Master TDMA (Time Division Multiple Access) architecture.

## 📡 System Architecture

The UWB network is composed of two types of devices:
1. **Tag (Master):** The moving object being tracked. It serves as the master of the network, orchestrating the discovery of anchors, assigning TDMA slots, executing DS-TWR ranging rounds, and computing its final position using 2D trilateration.
2. **Anchors (Slaves):** Fixed reference points placed around the room. They passively listen for the Tag's discovery requests, accept their assigned time slots, and respond to the precise Double-Sided Two-Way Ranging (DS-TWR) messages.

### TDMA Ranging Rounds
To ensure collision-free communication and high precision, the Tag assigns specific time slots to the discovered anchors (e.g., Slot 1: 0-12ms, Slot 2: 15-27ms, Slot 3: 30-42ms). 
During its slot, each anchor participates in a `POLL` -> `RESP` -> `FINAL` exchange, allowing the Tag to calculate Time of Flight (ToF) while cancelling out clock drift errors.

---

## 🧭 Localization Methods

The firmware runs **three positioning filters simultaneously** on every ranging round, allowing real-time comparison of their accuracy, robustness, and energy cost. All three share the same ranging data as input.

### 1. EKF — Extended Kalman Filter

The standard Extended Kalman Filter uses **fixed** process noise (Q) and measurement noise (R) matrices.

| Aspect | Detail |
|---|---|
| **State vector** | `[x, y, vx, vy]` — 2D position + velocity |
| **Noise matrices** | Q and R are **constant**, set at initialization |
| **NLOS handling** | ❌ None — treats all measurements equally |
| **Best for** | Clean LOS environments with stable dynamics |
| **Energy** | Lowest computational cost |

### 2. AEKF — Adaptive Extended Kalman Filter

An enhanced EKF that **automatically adapts** Q and R based on the innovation sequence (the difference between predicted and actual measurements).

| Aspect | Detail |
|---|---|
| **State vector** | `[x, y, vx, vy]` — 2D position + velocity |
| **Noise matrices** | Q and R are **adaptively updated** from recent innovations |
| **NLOS handling** | ❌ None — adapts noise globally, but does not distinguish LOS from NLOS |
| **Best for** | Environments with varying dynamics (walking → standing → running) |
| **Energy** | Moderate — innovation-based adaptation adds some overhead |

### 3. NA-AEKF — NLOS-Aware Adaptive Extended Kalman Filter

Extends the AEKF by incorporating the **NLOS classification** from the embedded Random Forest model. When an anchor is classified as NLOS, its measurement noise (R) is inflated by a configurable `nlos_factor` (default: ×10), effectively down-weighting that anchor's contribution to the position estimate.

| Aspect | Detail |
|---|---|
| **State vector** | `[x, y, vx, vy]` — 2D position + velocity |
| **Noise matrices** | Q and R are **adaptively updated** + R is **inflated for NLOS anchors** |
| **NLOS handling** | ✅ Uses ML classifier output — scales R by `nlos_factor` for NLOS measurements |
| **Best for** | Cluttered environments with furniture, walls, or people causing obstructions |
| **Energy** | Highest — includes adaptive estimation + ML inference per anchor |

### How to Choose Between Them

```
                         Is the environment mostly open / LOS?
                        /                                     \
                      Yes                                      No
                      /                                          \
         Are dynamics constant?                    NA-AEKF (NLOS-aware adaptation)
          /              \
        Yes               No
        /                   \
    EKF (simplest)     AEKF (adaptive)
```

| Scenario | Recommended Filter | Reason |
|---|---|---|
| Open lab or warehouse, constant speed | **EKF** | Low overhead, fixed noise is sufficient when conditions are stable. |
| Open area, variable movement (stop-and-go) | **AEKF** | Adaptive Q/R tracks changing dynamics without manual tuning. |
| Office, hospital, factory with obstacles | **NA-AEKF** | NLOS detection prevents obstructed anchors from corrupting the position estimate. |
| Unknown / general deployment | **NA-AEKF** | Safest default — adapts to both dynamics and obstructions. |
| Battery-constrained embedded device | **EKF** | Minimal computation extends battery life. |

> **Note:** All three filters run concurrently in the firmware and their results are streamed to the Desktop Client, so you can compare them in real-time before committing to one for production.

---

## 🤖 ML-Based NLOS Classification

The firmware includes an embedded **Random Forest Classifier** (`Models/RFC_model_predict.c`) that classifies each ranging measurement as LOS or NLOS using 4 features extracted from the DW1000 diagnostic registers:

| # | Feature | Description |
|---|---|---|
| 1 | `RANGE` | Measured distance in meters |
| 2 | `FP_AMP1` | First-path amplitude (register 1) |
| 3 | `FP_AMP3` | First-path amplitude (register 3) |
| 4 | `RXPACC` | RX preamble accumulation count |

The classifier outputs:
- `0` → **LOS** (Line-of-Sight) — clear signal path
- `1` → **NLOS** (Non-Line-of-Sight) — obstructed signal path

This classification feeds directly into the **NA-AEKF** filter.

---

## 🛠 Configuration

Before flashing the devices, you must configure the unique IDs and positions in the source code.

### Anchor Configuration (`devices/Anchor/anchor_main.h`)
Each anchor needs a unique ID and physical coordinates:
```c
#define ANCHOR_ID 0x1001            // Unique identifier
#define ANCHOR_POSITION_X 0.0f      // Anchor X position (meters)
#define ANCHOR_POSITION_Y 0.0f      // Anchor Y position (meters)
#define ANCHOR_POSITION_Z 2.1f      // Anchor Z position (meters)
```

### Tag Configuration (`devices/Tag/tag_main.c`)
The tag needs to know the exact coordinates of the anchors it might discover:
```c
static const anchor_info_t KNOWN_ANCHOR_POSITIONS[] = {
    {0x1001, 0.0f,  0.0f,  2.1f, ...},
    {0x1002, 10.0f, 0.0f,  2.1f, ...},
    {0x1003, 5.0f,  8.0f,  2.1f, ...},
};
```

## 🚀 Building & Flashing

This project is built using Nordic Semiconductor's SDK 14.2 and can be compiled using either:
- **Segger Embedded Studio (SES)**
- **Keil µVision**

### Steps
1. Open the project files located in either the `SES` or `Keil uvision` directories within the device folders.
2. Compile the Tag (Initiator) or Anchor (Responder) projects.
3. Flash the binary to the DWM1001-DEV board using the integrated J-Link via USB.

## 📁 Firmware File Structure

```
Firmware/
├── devices/
│   ├── Tag/                          # Tag (Master) firmware
│   │   ├── main.c                    # Hardware init, FreeRTOS setup
│   │   ├── Models/
│   │   │   ├── RFC_model_predict.h   # Random Forest NLOS classifier interface
│   │   │   └── RFC_model_predict.c   # Trained model (decision tree lookup)
│   │   ├── core/                     # Config, types, system, state machine
│   │   ├── protocol/                 # Message definitions, communication
│   │   ├── discovery/                # Anchor discovery and selection
│   │   ├── ranging/                  # DS-TWR ranging + TDMA slot control
│   │   ├── filters/
│   │   │   ├── ekf.c/h              # Standard EKF (fixed Q, R)
│   │   │   ├── aekf.c/h             # Adaptive EKF (adaptive Q, R)
│   │   │   ├── na_aekf.c/h          # NLOS-Aware AEKF (adaptive + NLOS weighting)
│   │   │   └── moving_average.c/h   # Moving average utilities
│   │   ├── positioning/              # 2D/3D trilateration
│   │   ├── power/                    # Energy measurement
│   │   ├── utils/                    # Time, debug, LED control
│   │   ├── UART/                     # Serial communication
│   │   └── SES/ & legacy/           # IDE projects and legacy code
│   └── Anchor/                       # Anchor (Slave) firmware
│       ├── main.c                    # Hardware init
│       ├── anchor_main.c/h          # Anchor logic (discovery response, DS-TWR)
│       ├── anchor_messages.h         # Anchor message definitions
│       ├── anchor_debug.h            # Debug utilities
│       └── SES/ & Keil uvision/     # IDE projects
├── deca_driver/                      # DW1000 hardware driver
├── boards/                           # Board support files
├── nRF5_SDK_14.2.0/                  # Nordic SDK
├── INDOOR_LOCALIZATION_SYSTEM.md     # Detailed system design document
└── terms_of_use.txt                  # Decawave/Nordic licensing
```

## 💡 LED Status Indicators (Tag)
- **Green (LED 0):** Heartbeat. Blinks every 500ms when the system is operational.
- **Blue (LED 1):** Ranging. Blinks rapidly during active DS-TWR ranging.
- **Red (LED 2):** Error. Solid ON if the system encounters an error and falls back to discovery mode.
