"""Main entry point for RTT Viewer application."""
import sys
import argparse
import os
import ctypes
from PyQt5.QtWidgets import (
    QApplication, QDialog, QVBoxLayout, QHBoxLayout, QLabel, 
    QPushButton, QTableWidget, QTableWidgetItem, QHeaderView,
    QAbstractItemView, QMessageBox, QGroupBox, QRadioButton, QButtonGroup
)
from PyQt5.QtCore import Qt
from PyQt5.QtGui import QPixmap, QIcon
from data_parser import DataStorage, DataParser
from plot_window import RTTPlotWindow
from rtt_reader import RTTReader


class JLinkDeviceSelector(QDialog):
    """Dialog for selecting a J-Link device at application startup."""
    
    def __init__(self, parent=None):
        super().__init__(parent)
        self.selected_serial = None
        self.selected_mode = "Tag"  # Default mode
        self.emulators = []
        self._setup_ui()
        self._load_devices()
    
    def _setup_ui(self):
        """Setup the dialog UI."""
        self.setWindowTitle("SEGGER J-Link - Probe Selection")
        self.setMinimumWidth(600)
        self.setMinimumHeight(350)
        # Standard window flags
        
        # Main layout with margins
        main_layout = QHBoxLayout(self)
        main_layout.setContentsMargins(20, 20, 20, 20)
        main_layout.setSpacing(20)
        
        # Left side - J-Link panel
        left_layout = QVBoxLayout()
        left_layout.setSpacing(10)
        
        # Logo container with panel style
        logo_container = QLabel()
        logo_container.setFixedSize(140, 140)
        logo_container.setStyleSheet("""
            QLabel {
                background-color: white;
                border: 1px solid #c0c0c0;
                border-radius: 4px;
            }
        """)
        
        # Inner layout for the logo to center it
        logo_layout = QVBoxLayout(logo_container)
        logo_label = QLabel("J-Link\nOB")
        logo_label.setAlignment(Qt.AlignCenter)
        logo_label.setStyleSheet("""
            QLabel {
                font-family: 'Segoe UI', sans-serif;
                font-size: 24px;
                font-weight: bold;
                color: #008C5A;
                border: none;
                background: transparent;
            }
        """)
        logo_layout.addWidget(logo_label)
        
        left_layout.addWidget(logo_container)
        left_layout.addStretch()
        
        # Add a version label maybe?
        version_label = QLabel("v1.0")
        version_label.setAlignment(Qt.AlignCenter)
        version_label.setStyleSheet("color: #666; font-size: 10px;")
        left_layout.addWidget(version_label)
        
        main_layout.addLayout(left_layout)
        
        # Right side - device list and buttons
        right_layout = QVBoxLayout()
        right_layout.setSpacing(10)
        
        # Header for the right panel
        header_label = QLabel("Available Emulators")
        header_label.setStyleSheet("""
            font-family: 'Segoe UI', sans-serif;
            font-size: 14px;
            font-weight: bold;
            color: #333;
            margin-bottom: 5px;
        """)
        right_layout.addWidget(header_label)
        
        # Instruction label
        instruction_label = QLabel("Select the emulator to connect to:")
        instruction_label.setStyleSheet("color: #555; font-size: 11px; margin-bottom: 5px;")
        right_layout.addWidget(instruction_label)
        
        # Device table - Academic/Panel style
        self.device_table = QTableWidget()
        self.device_table.setColumnCount(4)
        self.device_table.setHorizontalHeaderLabels(["No.", "Product", "Serial Number", "Nickname"])
        
        # Configure columns
        header = self.device_table.horizontalHeader()
        header.setSectionResizeMode(0, QHeaderView.Fixed)
        header.resizeSection(0, 40)
        header.setSectionResizeMode(1, QHeaderView.Stretch)
        header.setSectionResizeMode(2, QHeaderView.ResizeToContents)
        header.setSectionResizeMode(3, QHeaderView.ResizeToContents)
        header.setDefaultAlignment(Qt.AlignLeft | Qt.AlignVCenter)
        
        self.device_table.setSelectionBehavior(QAbstractItemView.SelectRows)
        self.device_table.setSelectionMode(QAbstractItemView.SingleSelection)
        self.device_table.setEditTriggers(QAbstractItemView.NoEditTriggers)
        self.device_table.verticalHeader().setVisible(False)
        self.device_table.setShowGrid(True)
        self.device_table.setAlternatingRowColors(True)
        self.device_table.doubleClicked.connect(self.accept)
        right_layout.addWidget(self.device_table)
        
        # Mode selection group
        mode_group = QGroupBox("Device Mode")
        mode_group.setStyleSheet("""
            QGroupBox {
                font-family: 'Segoe UI', sans-serif;
                font-size: 11px;
                font-weight: bold;
                color: #333;
                border: 1px solid #c0c0c0;
                border-radius: 4px;
                margin-top: 8px;
                padding-top: 8px;
            }
            QGroupBox::title {
                subcontrol-origin: margin;
                left: 10px;
                padding: 0 5px;
            }
        """)
        mode_layout = QHBoxLayout(mode_group)
        mode_layout.setContentsMargins(15, 15, 15, 10)
        mode_layout.setSpacing(20)
        
        self.mode_button_group = QButtonGroup(self)
        
        self.tag_radio = QRadioButton("Tag")
        self.tag_radio.setChecked(True)  # Default selection
        self.tag_radio.setStyleSheet("color: #333; font-size: 11px;")
        self.mode_button_group.addButton(self.tag_radio)
        mode_layout.addWidget(self.tag_radio)
        
        self.anchor_radio = QRadioButton("Anchor")
        self.anchor_radio.setStyleSheet("color: #333; font-size: 11px;")
        self.mode_button_group.addButton(self.anchor_radio)
        mode_layout.addWidget(self.anchor_radio)
        
        mode_layout.addStretch()
        right_layout.addWidget(mode_group)
        
        # Button layout
        button_layout = QHBoxLayout()
        button_layout.setSpacing(10)
        button_layout.addStretch()
        
        self.ok_button = QPushButton("OK")
        self.ok_button.setFixedWidth(90)
        self.ok_button.clicked.connect(self.accept)
        self.ok_button.setDefault(True)
        button_layout.addWidget(self.ok_button)
        
        self.cancel_button = QPushButton("Cancel")
        self.cancel_button.setFixedWidth(90)
        self.cancel_button.clicked.connect(self.reject)
        button_layout.addWidget(self.cancel_button)
        
        right_layout.addLayout(button_layout)
        main_layout.addLayout(right_layout)
        
        # Apple styling
        self.setStyleSheet("""
            QDialog {
                background-color: #f0f0f0;
            }
            QLabel {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            QTableWidget {
                background-color: white;
                alternate-background-color: #f9f9f9;
                selection-background-color: #0078d7;
                selection-color: white;
                border: 1px solid #c0c0c0;
                gridline-color: #e0e0e0;
                font-size: 11px;
            }
            QHeaderView::section {
                background-color: #e1e1e1;
                color: #333;
                padding: 4px;
                border: 1px solid #c0c0c0;
                border-left: none; /* Avoid double borders */
                font-weight: bold;
                font-size: 11px;
            }
            QHeaderView::section:first {
                border-left: 1px solid #c0c0c0;
            }
            QPushButton {
                background-color: #e1e1e1;
                border: 1px solid #adadad;
                border-radius: 2px;
                padding: 5px 15px;
                min-width: 60px;
                color: #333;
            }
            QPushButton:hover {
                background-color: #e5f1fb;
                border-color: #0078d7;
            }
            QPushButton:pressed {
                background-color: #cce4f7;
                border-color: #005499;
            }
            QPushButton:default {
                border: 1px solid #0078d7;
                /* Optional: create a focused border look for default button */
            }
        """)
    
    def _load_devices(self):
        """Load connected J-Link devices."""
        try:
            import pylink
            jlink = pylink.JLink()
            self.emulators = jlink.connected_emulators()
            jlink.close()
            
            self.device_table.setRowCount(len(self.emulators))
            
            for i, emu in enumerate(self.emulators):
                # Index column
                index_item = QTableWidgetItem(str(i))
                index_item.setTextAlignment(Qt.AlignCenter)
                self.device_table.setItem(i, 0, index_item)
                
                # Product name
                product_name = getattr(emu, 'acProduct', b'Unknown')
                if isinstance(product_name, bytes):
                    product_name = product_name.decode('utf-8', errors='replace').rstrip('\x00')
                self.device_table.setItem(i, 1, QTableWidgetItem(product_name))
                
                # Serial number
                serial = str(emu.SerialNumber)
                self.device_table.setItem(i, 2, QTableWidgetItem(serial))
                
                # Nickname (empty by default)
                nickname = getattr(emu, 'acNickName', b'')
                if isinstance(nickname, bytes):
                    nickname = nickname.decode('utf-8', errors='replace').rstrip('\x00')
                self.device_table.setItem(i, 3, QTableWidgetItem(nickname))
            
            # Select first row by default
            if self.emulators:
                self.device_table.selectRow(0)
                
        except ImportError:
            QMessageBox.warning(
                self, 
                "PyLink Not Found", 
                "The pylink-square library is not installed.\n"
                "Please install it with: pip install pylink-square"
            )
        except Exception as e:
            QMessageBox.warning(
                self, 
                "Error Loading Devices", 
                f"Could not load J-Link devices:\n{str(e)}"
            )
    
    def accept(self):
        """Accept the dialog and store the selected serial number and mode."""
        selected_rows = self.device_table.selectionModel().selectedRows()
        if selected_rows and self.emulators:
            row = selected_rows[0].row()
            self.selected_serial = self.emulators[row].SerialNumber
        # Store selected mode
        self.selected_mode = "Tag" if self.tag_radio.isChecked() else "Anchor"
        super().accept()
    
    def get_selected_serial(self):
        """Return the selected device serial number."""
        return self.selected_serial
    
    def get_selected_mode(self):
        """Return the selected device mode (Tag or Anchor)."""
        return self.selected_mode


def setup_console_colors():
    """Enable console colors on Windows."""
    if os.name == 'nt':
        # ENABLE_PROCESSED_OUTPUT = 0x0001
        # ENABLE_WRAP_AT_EOL_OUTPUT = 0x0002
        # ENABLE_VIRTUAL_TERMINAL_PROCESSING = 0x0004
        kernel32 = ctypes.windll.kernel32
        kernel32.SetConsoleMode(kernel32.GetStdHandle(-11), 0x01 | 0x02 | 0x04)


def main():
    """Main function to start the RTT viewer application."""
    # Setup console colors for Windows
    setup_console_colors()
    
    # Create PyQt5 application
    app = QApplication(sys.argv)
    
    # Parse command line arguments
    parser = argparse.ArgumentParser(description='RTT Viewer')
    parser.add_argument('--sn', type=int, help='J-Link Serial Number')
    args = parser.parse_args()
    
    # Show device selector dialog if no serial number provided
    jlink_sn = args.sn
    device_mode = "Tag"  # Default mode
    if jlink_sn is None:
        selector = JLinkDeviceSelector()
        result = selector.exec_()
        
        if result == QDialog.Rejected:
            print("User cancelled device selection.")
            sys.exit(0)
        
        jlink_sn = selector.get_selected_serial()
        device_mode = selector.get_selected_mode()
        if jlink_sn is None:
            print("No device selected.")
            sys.exit(0)
        
        print(f"Selected J-Link with S/N: {jlink_sn}, Mode: {device_mode}")
    
    # Create data storage and parser with device mode
    data_storage = DataStorage()
    data_parser = DataParser(data_storage, device_mode=device_mode)
    
    # Create plot window
    plot_window = RTTPlotWindow(data_storage, data_parser)
    plot_window.show()

    # Create and start RTT reader
    rtt_reader = RTTReader(data_parser, jlink_sn=jlink_sn)
    rtt_reader.start()
    
    # Run Qt event loop
    try:
        sys.exit(app.exec_())
    except KeyboardInterrupt:
        print("\nUser requested keyboard interrupt")
        rtt_reader.stop()
    finally:
        rtt_reader.stop()


if __name__ == '__main__':
    main()
