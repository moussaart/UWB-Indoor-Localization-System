# UWB Indoor Localization - Desktop Client

The Desktop Client is a Python-based application designed to visualize real-time positioning data from the UWB system. It captures debug logs and distance measurements outputted via **SEGGER's Real Time Transfer (RTT)**, parses the information, and plots the calculated coordinates onto a 2D map.

## 🛠 Features
- **RTT Client:** Connects seamlessly to the J-Link RTT server to read real-time data streaming from the DWM1001 module.
- **Tag & Anchor Mode:** Supports connecting to either a Tag or an Anchor device, automatically adapting its data parser.
- **Data Parsing:** Interprets the system states, discovery phases, ranging rounds, and final positioning results from all three filter methods.
- **Live 2D Plotting:** Uses a graphical window to display the position of the tag relative to the fixed anchors in real-time, with separate trajectory curves for EKF, AEKF, and NA-AEKF.
- **NLOS Monitoring:** Displays a 2×2 grid of per-anchor NLOS state plots to visualize when the ML classifier detects obstructions.
- **Error & Energy Metrics:** Real-time display of positioning error (Euclidean + RMSE) and energy consumption for each filter method.
- **CSV Recording:** One-click recording of localization data (anchor distances, NLOS states, positions from all filters) for offline analysis.

---

## 📡 Tag vs. Anchor: What's the Difference?

When launching the Desktop Client, a dialog asks you to select a **Device Mode** — either **Tag** or **Anchor**. This choice determines how the application parses the incoming RTT data.

| | **Tag (Master)** | **Anchor (Slave)** |
|---|---|---|
| **Role** | The mobile device being tracked. It orchestrates the entire UWB network. | A fixed reference point placed at a known position in the room. |
| **Network function** | Broadcasts discovery requests, assigns TDMA time slots, initiates DS-TWR ranging with each anchor, and computes its own position. | Passively listens for the Tag's commands, responds to discovery, accepts its time slot, and replies to ranging messages. |
| **Data output** | Outputs **JSON** over RTT containing anchor distances, NLOS states, position estimates from all three filters, and energy stats. | Outputs a **compact text line** (`P: aekf(x,y), na_aekf(x,y), ekf(x,y) \| A1:dist:nlos, ...`) over RTT. |
| **When to select** | Select **Tag** mode when the J-Link is connected to the Tag device (the device that moves). | Select **Anchor** mode when the J-Link is connected to an Anchor device (useful for debugging a specific anchor's view of the system). |

> **Tip:** In most use cases you will connect to the **Tag**, since it is the device that calculates and streams the positions. Anchor mode is primarily useful for development and debugging.

---

## 🤖 Machine Learning Classification (LOS / NLOS)

The firmware on the Tag runs an embedded **Random Forest Classifier (RFC)** that classifies every ranging measurement as either **LOS** (Line-of-Sight) or **NLOS** (Non-Line-of-Sight) in real-time.

### What it does
When the Tag completes a DS-TWR exchange with an anchor, the DW1000 radio provides raw diagnostic registers alongside the distance. The RFC model takes **4 features** from these registers and predicts the signal propagation condition:

| Feature | Source | Description |
|---|---|---|
| `RANGE` | Computed distance | The measured distance between tag and anchor (meters). |
| `FP_AMP1` | DW1000 First-Path Amplitude 1 register | Amplitude of the first detected signal path. |
| `FP_AMP3` | DW1000 First-Path Amplitude 3 register | Amplitude of the third detected signal path. |
| `RXPACC` | DW1000 RX Preamble Accumulation Count | Number of preamble symbols accumulated — drops significantly under NLOS. |

### How it works in the pipeline

```
DS-TWR ranging → DW1000 diagnostics → [RANGE, FP_AMP1, FP_AMP3, RXPACC]
                                           ↓
                                    RFC Model (predict)
                                           ↓
                                   0 = LOS   |   1 = NLOS
                                           ↓
                            NA-AEKF inflates R for NLOS anchors
```

1. **Feature extraction:** After each ranging round, the Tag reads the DW1000 diagnostic registers.
2. **Classification:** The `rfc_predict()` function runs the trained Random Forest (compiled into C as a decision-tree lookup table) and returns `0` (LOS) or `1` (NLOS).
3. **Filter integration:** The NLOS label is passed to the **NA-AEKF** filter, which increases measurement noise (R) for NLOS-classified anchors — reducing their weight in the position estimate.

### How the Desktop Client visualizes this

- **NLOS State Grid:** A 2×2 panel of per-anchor time-series plots shows the binary NLOS state (0 or 1) over time.
- **Position Comparison:** Three trajectory curves (EKF, AEKF, NA-AEKF) let you visually compare how the NLOS-aware filter handles obstructions versus the standard filters.
- **CSV Export:** Recorded data includes the NLOS state for each anchor at every time step, enabling offline model evaluation.

---

## 📋 Requirements

Ensure you have Python installed, then install the required dependencies:

```bash
pip install -r requirements.txt
```

You will also need the **J-Link software** installed and running on your machine to bridge the UWB Tag to the Python script.

## 🚀 Usage

### 1. Start the J-Link Server
Ensure your UWB Tag is connected via USB and start the J-Link commander or RTT server. For example:
```bash
JLink.exe -Device NRF52840_xxAA -AutoConnect 1 -If SWD -Speed 50000
```
*(Adjust the device name and parameters based on your specific DWM1001-DEV configuration).*

### 2. Run the Python GUI
You can easily launch the GUI by running the batch file:
```bash
main.bat
```
Or by running the python script directly:
```bash
python main.py
```

## 🏗 Project Files
- `main.py`: The entry point of the application. Shows a J-Link probe selector dialog with Tag/Anchor mode selection.
- `plot_window.py`: Handles the graphical rendering of the 2D positioning map, distance plots, NLOS state grid, and per-filter error/energy cards.
- `rtt_client.py`: Interfaces with the Segger RTT channel via Telnet, with auto-launch of the J-Link Commander.
- `data_parser.py`: Parses the incoming data streams — JSON for Tag mode, compact text for Anchor mode — into structured location and status data.
- `rtt_reader.py` / `verify_parsing.py`: Utilities for reading and verifying data streams.
- `salle_1/`: Sample recorded localization datasets from experimental sessions.

---
*Based heavily on the Python J-Link RTT Client by Bojan Potocnik.*
