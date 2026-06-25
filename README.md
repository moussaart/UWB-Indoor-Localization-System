# UWB Indoor Localization System

Welcome to the **UWB Indoor Localization System** repository. This project implements a complete, highly accurate indoor positioning system using Ultra-Wideband (UWB) technology based on the Decawave DW1000 chip. It utilizes a Tag-as-Master architecture with TDMA-based Double-Sided Two-Way Ranging (DS-TWR) to achieve precise distance measurements and trilateration.

## 🌟 Key Features
- **High Precision:** Accuracy of 10-30cm in optimal conditions.
- **TDMA Protocol:** Collision-free TDMA scheduling ensures scalable and reliable ranging measurements between the tag and multiple anchors.
- **Double-Sided TWR:** Compensates for clock drift errors to produce highly accurate Time of Flight (ToF) calculations.
- **Tag-as-Master Architecture:** The moving Tag orchestrates the ranging slots, meaning anchors can remain completely passive listeners until queried.
- **ML-Based NLOS Detection:** An embedded Random Forest Classifier identifies Non-Line-of-Sight conditions in real-time using DW1000 diagnostic features.
- **Multiple Localization Methods:** Three concurrent positioning filters (EKF, AEKF, NA-AEKF) allow real-time comparison and selection of the best approach.
- **Real-Time Visualization:** A custom Python-based desktop client provides real-time visualization of the calculated positions.

## 📂 Project Structure

This repository is split into two main components:

### 1. `Firmware` (Embedded Firmware)
Contains the C source code and Keil/Segger Embedded Studio projects for the DWM1001-DEV modules. This firmware powers both the **Tag** (Master) and the **Anchors** (Slaves).
- ➡️ [Read the Firmware Documentation](./Firmware/README.md)

### 2. `desktop-client` (Desktop Client)
Contains the Python-based graphical user interface. This client communicates via J-Link RTT to the Tag, parsing the real-time distance and position data to display it on a 2D map.
- ➡️ [Read the Desktop Client Documentation](./desktop-client/README.md)

## 🚀 Quick Start

1. **Deploy Anchors:** Program at least 3 DWM1001 modules with the Anchor firmware. Place them in your environment and configure their coordinates in the Tag firmware.
2. **Deploy Tag:** Program 1 DWM1001 module with the Tag firmware.
3. **Power Up:** Turn on the anchors, then power on the tag. The tag will automatically discover anchors and begin the TDMA ranging rounds.
4. **Visualize:** Connect the Tag to your PC via USB, ensure the J-Link driver is running, and launch the Python Desktop Client (`main.bat` or `python main.py`) to see the real-time positioning map.

## 📜 License & Terms of Use

Please refer to the `terms_of_use.txt` located in the `Firmware` directory for detailed licensing information provided by Decawave / Nordic Semiconductor regarding the SDK and drivers.

## 🔬 About the Project

### Research Context
This project was developed as part of a PhD research project focused on UWB-based indoor localization, carried out within the **Granit Team** at **IRISA** (Institut de Recherche en Informatique et Systèmes Aléatoires), Rennes, France.

This project has benefited from State aid managed by the Agence Nationale de la Recherche (ANR) under the "France 2030" investment program, bearing the reference **ANR-23-CMAS-0023** (CMA RIS3 Project), and is co-funded by **Lannion-Trégor Communauté (LTC)**.

*IRISA Laboratory - 50 Years*

### Team
| Role | Name / Link |
| :--- | :--- |
| **Research Team** | [Granit Team – IRISA](https://www.irisa.fr/en/teams/granit) |
| **Lab** | [IRISA – Institut de Recherche en Informatique et Systèmes Aléatoires](https://www.irisa.fr/) |

## 🙏 Acknowledgements & Funding

This work is part of a PhD project supported by the CMA RIS3 Project, which has benefited from State aid managed by the Agence Nationale de la Recherche (ANR) under the "France 2030" program, reference **ANR-23-CMAS-0023**.

Special thanks to our funders and partners:
- **ANR / France 2030:** ANR-23-CMAS-0023
- **Lannion-Trégor Communauté (LTC):** For co-funding this research
- **IRISA / INRIA / CNRS:** For research infrastructure and institutional support
- **Granit Team at IRISA:** For all contributors and researchers involved

## 📚 References

If you use this work or references from it in your research, please cite:

```bibtex
@inproceedings{taha2025aekf,
  title={NA-AEKF: A NLOS-Aware Adaptive Extended Kalman Filter for Robust Indoor Localization},
  author={Taha, Moussa and Berder, Olivier and Courtay, Antoine and Le Gentil, Micka{"e}l},
  booktitle={2025 21th International Conference on Wireless and Mobile Computing, Networking and Communications (WiMob)},
  pages={1--6},
  year={2025},
  organization={IEEE}
}
```

- K. Bregar, A. Hrovat, and M. Mohorcic, "Nlos channel detection with multilayer perceptron in low-rate personal area networks for indoor localization accuracy improvement," in *Proceedings of the 8th Jožef Stefan International Postgraduate School Students' Conference*, Ljubljana, Slovenia, vol. 31, 2016, pp. 1–8.
