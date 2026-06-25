"""PyQt5 plotting window for RTT data visualization."""
from PyQt5.QtWidgets import QMainWindow, QVBoxLayout, QHBoxLayout, QWidget, QLabel, QFrame, QPushButton, QLineEdit, QProgressBar
from PyQt5.QtCore import QTimer, Qt
import pyqtgraph as pg
import math
import csv
from datetime import datetime
from data_parser import DataStorage, DataParser

# Anchor positions (x, y, z) in meters
ANCHORS = {
    0x1001: (0.0, 0.0, 2.1),   # Anchor 1 
    0x1002: (4.98, 0.0, 2.1),   # Anchor 2 
    0x1003: (4.98, 6.5, 2.1),   # Anchor 3 
    0x1004: (0.0, 6.5, 2.1),   # Anchor 4
}

# Room dimensions (rectangle from anchor positions)
ROOM_CORNERS = [
    (0.0, 0.0),    # Bottom-left 
    (6,0),    # Bottom-right 
    (6, 7),    # Top-right 
    (0.0, 7),    # Top-left
]


class RTTPlotWindow(QMainWindow):
    """Main window for displaying RTT data plots."""
    
    def __init__(self, data_storage: DataStorage, data_parser: DataParser):
        super().__init__()
        self.data_storage = data_storage
        self.data_parser = data_parser
        
        # Register callback for new data
        self.data_parser.add_callback(self._write_csv_row)
        
        self.setWindowTitle('RTT Data Visualization')
        self.setGeometry(100, 100, 1200, 800)
        
        # Professional color palette (colorblind-friendly)
        self.colors = [
            '#E41A1C',  # Red
            '#377EB8',  # Blue
            '#4DAF4A',  # Green
            '#984EA3',  # Purple
            '#FF7F00',  # Orange
            '#FFFF33',  # Yellow
            '#A65628',  # Brown
            '#F781BF'   # Pink
        ]
        
        # Styling constants
        self.PLOT_BG_COLOR = '#FAFAFA'
        self.GRID_COLOR = '#E0E0E0'
        self.GRID_ALPHA = 0.5
        self.LINE_WIDTH = 2.5
        self.MARKER_SIZE = 8
        self.ANCHOR_MARKER_SIZE = 15
        self.FONT_SIZE_TITLE = 14
        self.FONT_SIZE_LABEL = 12
        self.FONT_SIZE_LEGEND = 10
        
        # Position display labels for AEKF
        self.x_value_label = None
        self.y_value_label = None
        # Position display labels for NA-AEKF
        self.x_value_label_na = None
        self.y_value_label_na = None
        # Position display labels for EKF
        self.x_value_label_ekf = None
        self.y_value_label_ekf = None
        
        # Recording state
        self.is_recording = False
        self.csv_file = None
        self.csv_writer = None
        self.recording_start_step = 0
        self.record_button = None
        
        # Create central widget and layout
        central_widget = QWidget()
        self.setCentralWidget(central_widget)
        main_layout = QVBoxLayout()
        central_widget.setLayout(main_layout)
        
        # Create position display panel
        self._setup_position_display(main_layout)
        
        # Create horizontal layout for plots
        layout = QVBoxLayout()
        
        # Add plot layout to main layout
        main_layout.addLayout(layout)
        
        # Create plot widgets
        self._setup_distance_plot(layout)
        self._setup_anchor_status_plot(layout)  # New anchor status plot in the middle
        self._setup_position_plot(layout)
        
        # Store plot items for updating
        self.distance_curves = {}
        self.position_curve = None
        self.start_point = None
        self.end_point = None
        self.anchor_markers = {}
        self.tag_to_anchor_lines = {}
        self.room_box = None
        
        # Anchor status plot items
        self.anchor_status_markers = {}
        self.anchor_status_texts = {}
        self.status_room_box = None

        # Position time series curves for AEKF
        self.x_time_curve = None
        self.y_time_curve = None
        # Position time series curves for NA-AEKF
        self.x_time_curve_na = None
        self.y_time_curve_na = None
        # Position time series curves for EKF
        self.x_time_curve_ekf = None
        self.y_time_curve_ekf = None
        
        # Position trajectory curves
        self.position_curve = None
        self.position_curve_na = None
        self.position_curve_ekf = None
        
        # Reference lines
        self.x_ref_line = None
        self.y_ref_line = None
        

        # Setup timer for updating plots
        self.timer = QTimer()
        self.timer.timeout.connect(self.update_plots)
        self.timer.start(500)  # Update every 500ms
    
    def _setup_position_display(self, layout):
        """Setup the position display panel with compact method cards."""
        # Create frame for position display
        position_frame = QFrame()
        position_frame.setFrameShape(QFrame.StyledPanel)
        position_frame.setStyleSheet(f"""
            QFrame {{
                background-color: {self.PLOT_BG_COLOR};
                border: 2px solid #CCCCCC;
                border-radius: 5px;
                padding: 4px;
            }}
        """)
        
        # Create horizontal layout for position display
        position_layout = QHBoxLayout()
        position_layout.setSpacing(4)
        position_layout.setContentsMargins(2, 2, 2, 2)
        position_frame.setLayout(position_layout)
        
        # Helper function to create a method card
        def create_card(title, color_hex, bg_hex):
            card = QFrame()
            card.setStyleSheet(f"background-color: {bg_hex}; border: 1px solid {color_hex}; border-radius: 4px;")
            card_layout = QVBoxLayout()
            card_layout.setContentsMargins(4, 4, 4, 4)
            card_layout.setSpacing(2)
            card.setLayout(card_layout)
            
            # Header Row: Title + Position
            header = QHBoxLayout()
            header.setSpacing(6)
            title_lbl = QLabel(title)
            title_lbl.setStyleSheet(f"color: {color_hex}; font-weight: bold; font-size: 9pt;")
            header.addWidget(title_lbl)
            header.addStretch()
            card_layout.addLayout(header)
            return card, card_layout, header

        # --- AEKF Card (Blue) ---
        aekf_card, aekf_layout, aekf_header = create_card("AEKF", "#1976D2", "#E3F2FD")
        
        # Position Labels
        self.x_value_label = QLabel("X: 0.000")
        self.y_value_label = QLabel("Y: 0.000")
        for lbl in [self.x_value_label, self.y_value_label]:
            lbl.setStyleSheet("font-size: 8pt; font-weight: bold; color: #1976D2; background: transparent;")
            aekf_header.addWidget(lbl)

        # Error Row
        err_row = QHBoxLayout()
        self.aekf_error_label = QLabel("Err: N/A")
        self.aekf_mse_label = QLabel("RMSE: N/A")
        for lbl in [self.aekf_error_label, self.aekf_mse_label]:
            lbl.setStyleSheet("font-size: 8pt; color: #1976D2;")
            err_row.addWidget(lbl)
        aekf_layout.addLayout(err_row)
        
        # Error Progress
        self.aekf_error_progress = QProgressBar()
        self.aekf_error_progress.setFixedHeight(4)
        self.aekf_error_progress.setTextVisible(False)
        self.aekf_error_progress.setRange(0, 100)
        self.aekf_error_progress.setStyleSheet(f"QProgressBar {{ background: #BBDEFB; border: none; }} QProgressBar::chunk {{ background: #1976D2; }}")
        aekf_layout.addWidget(self.aekf_error_progress)
        
        # Energy Row
        eng_row = QHBoxLayout()
        eng_lbl = QLabel("Eng:")
        eng_lbl.setStyleSheet("font-size: 8pt; color: #1976D2;")
        self.aekf_energy_value = QLabel("0.0")
        self.aekf_energy_value.setStyleSheet("font-size: 8pt; font-weight: bold; color: #1976D2;")
        
        self.aekf_energy_progress = QProgressBar()
        self.aekf_energy_progress.setFixedHeight(4)
        self.aekf_energy_progress.setTextVisible(False)
        self.aekf_energy_progress.setRange(0, 100)
        self.aekf_energy_progress.setStyleSheet(f"QProgressBar {{ background: #BBDEFB; border: none; }} QProgressBar::chunk {{ background: #1976D2; }}")
        
        eng_row.addWidget(eng_lbl)
        eng_row.addWidget(self.aekf_energy_value)
        eng_row.addWidget(self.aekf_energy_progress)
        aekf_layout.addLayout(eng_row)

        # --- NA-AEKF Card (Orange) ---
        na_card, na_layout, na_header = create_card("NA-AEKF", "#FF9800", "#FFF3E0")
        
        self.x_value_label_na = QLabel("X: 0.000")
        self.y_value_label_na = QLabel("Y: 0.000")
        for lbl in [self.x_value_label_na, self.y_value_label_na]:
            lbl.setStyleSheet("font-size: 8pt; font-weight: bold; color: #FF9800; background: transparent;")
            na_header.addWidget(lbl)

        # Error Row
        na_err_row = QHBoxLayout()
        self.na_aekf_error_label = QLabel("Err: N/A")
        self.na_aekf_mse_label = QLabel("RMSE: N/A")
        for lbl in [self.na_aekf_error_label, self.na_aekf_mse_label]:
            lbl.setStyleSheet("font-size: 8pt; color: #FF9800;")
            na_err_row.addWidget(lbl)
        na_layout.addLayout(na_err_row)

        # Error Progress
        self.na_aekf_error_progress = QProgressBar()
        self.na_aekf_error_progress.setFixedHeight(4)
        self.na_aekf_error_progress.setTextVisible(False)
        self.na_aekf_error_progress.setRange(0, 100)
        self.na_aekf_error_progress.setStyleSheet(f"QProgressBar {{ background: #FFE0B2; border: none; }} QProgressBar::chunk {{ background: #FF9800; }}")
        na_layout.addWidget(self.na_aekf_error_progress)
        
        # Energy Row
        na_eng_row = QHBoxLayout()
        na_eng_lbl = QLabel("Eng:")
        na_eng_lbl.setStyleSheet("font-size: 8pt; color: #FF9800;")
        self.na_aekf_energy_value = QLabel("0.0")
        self.na_aekf_energy_value.setStyleSheet("font-size: 8pt; font-weight: bold; color: #FF9800;")
        
        self.na_aekf_energy_progress = QProgressBar()
        self.na_aekf_energy_progress.setFixedHeight(4)
        self.na_aekf_energy_progress.setTextVisible(False)
        self.na_aekf_energy_progress.setRange(0, 100)
        self.na_aekf_energy_progress.setStyleSheet(f"QProgressBar {{ background: #FFE0B2; border: none; }} QProgressBar::chunk {{ background: #FF9800; }}")
        
        na_eng_row.addWidget(na_eng_lbl)
        na_eng_row.addWidget(self.na_aekf_energy_value)
        na_eng_row.addWidget(self.na_aekf_energy_progress)
        na_layout.addLayout(na_eng_row)

        # --- EKF Card (Green) ---
        ekf_card, ekf_layout, ekf_header = create_card("EKF", "#4CAF50", "#E8F5E9")
        
        self.x_value_label_ekf = QLabel("X: 0.000")
        self.y_value_label_ekf = QLabel("Y: 0.000")
        for lbl in [self.x_value_label_ekf, self.y_value_label_ekf]:
            lbl.setStyleSheet("font-size: 8pt; font-weight: bold; color: #4CAF50; background: transparent;")
            ekf_header.addWidget(lbl)

        # Error Row
        ekf_err_row = QHBoxLayout()
        self.ekf_error_label = QLabel("Err: N/A")
        self.ekf_mse_label = QLabel("RMSE: N/A")
        for lbl in [self.ekf_error_label, self.ekf_mse_label]:
            lbl.setStyleSheet("font-size: 8pt; color: #4CAF50;")
            ekf_err_row.addWidget(lbl)
        ekf_layout.addLayout(ekf_err_row)

        # Error Progress
        self.ekf_error_progress = QProgressBar()
        self.ekf_error_progress.setFixedHeight(4)
        self.ekf_error_progress.setTextVisible(False)
        self.ekf_error_progress.setRange(0, 100)
        self.ekf_error_progress.setStyleSheet(f"QProgressBar {{ background: #C8E6C9; border: none; }} QProgressBar::chunk {{ background: #4CAF50; }}")
        ekf_layout.addWidget(self.ekf_error_progress)
        
        # Energy Row
        ekf_eng_row = QHBoxLayout()
        ekf_eng_lbl = QLabel("Eng:")
        ekf_eng_lbl.setStyleSheet("font-size: 8pt; color: #4CAF50;")
        self.ekf_energy_value = QLabel("0.0")
        self.ekf_energy_value.setStyleSheet("font-size: 8pt; font-weight: bold; color: #4CAF50;")
        
        self.ekf_energy_progress = QProgressBar()
        self.ekf_energy_progress.setFixedHeight(4)
        self.ekf_energy_progress.setTextVisible(False)
        self.ekf_energy_progress.setRange(0, 100)
        self.ekf_energy_progress.setStyleSheet(f"QProgressBar {{ background: #C8E6C9; border: none; }} QProgressBar::chunk {{ background: #4CAF50; }}")
        
        ekf_eng_row.addWidget(ekf_eng_lbl)
        ekf_eng_row.addWidget(self.ekf_energy_value)
        ekf_eng_row.addWidget(self.ekf_energy_progress)
        ekf_layout.addLayout(ekf_eng_row)

        # --- Controls Card (Gray) ---
        ctrl_card = QFrame()
        ctrl_card.setStyleSheet("background-color: #F5F5F5; border: 1px solid #BDBDBD; border-radius: 4px;")
        ctrl_layout = QVBoxLayout()
        ctrl_layout.setContentsMargins(6, 6, 6, 6)
        ctrl_layout.setSpacing(6)
        ctrl_card.setLayout(ctrl_layout)
        
        # Reference Input
        ref_row = QHBoxLayout()
        ref_row.setSpacing(8)
        ref_label = QLabel("Ref:")
        ref_label.setStyleSheet("font-size: 9pt; font-weight: bold; color: #424242;")
        
        self.x_ref_input = QLineEdit()
        self.x_ref_input.setPlaceholderText("X")
        self.x_ref_input.setFixedWidth(40)
        self.x_ref_input.setAlignment(Qt.AlignCenter)
        self.x_ref_input.setStyleSheet("font-size: 9pt; background: white; border: 1px solid #9E9E9E; border-radius: 3px; padding: 2px;")
        
        self.y_ref_input = QLineEdit()
        self.y_ref_input.setPlaceholderText("Y")
        self.y_ref_input.setFixedWidth(40)
        self.y_ref_input.setAlignment(Qt.AlignCenter)
        self.y_ref_input.setStyleSheet("font-size: 9pt; background: white; border: 1px solid #9E9E9E; border-radius: 3px; padding: 2px;")
        
        ref_row.addWidget(ref_label)
        ref_row.addWidget(self.x_ref_input)
        ref_row.addWidget(self.y_ref_input)
        ctrl_layout.addLayout(ref_row)
        
        # Record Button
        self.record_button = QPushButton("Rec")
        self.record_button.setCursor(Qt.PointingHandCursor)
        self.record_button.setFixedHeight(24)
        self.record_button.setStyleSheet("""
            QPushButton {
                font-size: 9pt; font-weight: bold; color: white;
                background-color: #607D8B; border: none; border-radius: 3px;
            }
            QPushButton:hover { background-color: #546E7A; }
            QPushButton:pressed { background-color: #455A64; }
        """)
        self.record_button.clicked.connect(self.toggle_recording)
        ctrl_layout.addWidget(self.record_button)

        # Add all cards to main layout
        position_layout.addWidget(aekf_card)
        position_layout.addWidget(na_card)
        position_layout.addWidget(ekf_card)
        position_layout.addWidget(ctrl_card)
        position_layout.addStretch()
        
        # Add frame to main layout
        layout.addWidget(position_frame)

    
    def _setup_distance_plot(self, layout):
        """Setup the distance plot widget."""
        self.distance_plot = pg.PlotWidget()
        
        # Set background color
        self.distance_plot.setBackground(self.PLOT_BG_COLOR)
        
        # Set title with custom font
        title_style = f'<span style="color: #333333; font-size: {self.FONT_SIZE_TITLE}pt; font-weight: bold;">Distance from Anchors</span>'
        self.distance_plot.setTitle(title_style)
        
        # Set axis labels with custom styling
        label_style = {'color': '#333333', 'font-size': f'{self.FONT_SIZE_LABEL}pt', 'font-weight': 'bold'}
        self.distance_plot.setLabel('left', 'Distance', units='m', **label_style)
        self.distance_plot.setLabel('bottom', 'Time (s)', **label_style)
        
        # Configure grid
        self.distance_plot.showGrid(x=True, y=True, alpha=self.GRID_ALPHA)
        self.distance_plot.getAxis('left').setGrid(self.GRID_ALPHA * 255)
        self.distance_plot.getAxis('bottom').setGrid(self.GRID_ALPHA * 255)
        
        # Set axis pen color
        axis_pen = pg.mkPen(color='#333333', width=2)
        self.distance_plot.getAxis('left').setPen(axis_pen)
        self.distance_plot.getAxis('bottom').setPen(axis_pen)
        
        # Configure legend
        legend = self.distance_plot.addLegend(offset=(10, 10))
        legend.setLabelTextSize(f'{self.FONT_SIZE_LEGEND}pt')
        
        layout.addWidget(self.distance_plot, 1)
    
    def _setup_anchor_status_plot(self, layout):
        """Setup the NLOS state time series plot with 2x2 grid for each anchor."""
        # Create a graphics layout widget for 2x2 subplots
        self.nlos_grid_widget = pg.GraphicsLayoutWidget()
        self.nlos_grid_widget.setBackground(self.PLOT_BG_COLOR)
        
        # Add main title
        self.nlos_grid_widget.addLabel(
            '<span style="color: #333333; font-size: 14pt; font-weight: bold;">NLOS State Over Time (0=LOS, 1=NLOS)</span>',
            col=0, colspan=2
        )
        self.nlos_grid_widget.nextRow()
        
        # Store individual plots for each anchor
        self.nlos_subplots = {}
        self.nlos_curves = {}
        
        # Get sorted anchor IDs (first 4)
        anchor_ids = sorted(ANCHORS.keys())[:4]
        
        # Create 2x2 grid of plots
        for idx, anchor_id in enumerate(anchor_ids):
            row = idx // 2  # 0, 0, 1, 1
            col = idx % 2   # 0, 1, 0, 1
            
            # Create plot for this anchor
            plot = self.nlos_grid_widget.addPlot(row=row + 1, col=col)
            
            # Set background and styling
            plot.setTitle(f'<span style="color: #333333; font-size: 11pt; font-weight: bold;">Anchor {hex(anchor_id)}</span>')
            
            # Set axis labels
            plot.setLabel('left', 'NLOS', color='#333333')
            plot.setLabel('bottom', 'Time (s)', color='#333333')
            
            # Configure grid
            plot.showGrid(x=True, y=True, alpha=self.GRID_ALPHA)
            
            # Set axis pen color
            axis_pen = pg.mkPen(color='#333333', width=1.5)
            plot.getAxis('left').setPen(axis_pen)
            plot.getAxis('bottom').setPen(axis_pen)
            
            # Set Y range to show 0 and 1 clearly
            plot.setYRange(-0.1, 1.1, padding=0.05)
            
            # Use same color as distance plot for consistency
            color = self.colors[idx % len(self.colors)]
            
            # Store plot reference
            self.nlos_subplots[anchor_id] = plot
            self.nlos_curves[anchor_id] = {'plot': plot, 'color': color}
        
        layout.addWidget(self.nlos_grid_widget, 2)  # Give more weight to the grid
    
    def _setup_position_plot(self, layout):
        """Setup the position plot widget with trajectory and time series."""
        # Create horizontal layout for the position section
        pos_layout = QHBoxLayout()
        
        # --- LEFT SIDE: 2D Trajectory Plot ---
        self.position_plot = pg.PlotWidget()
        self.position_plot.setBackground('#F5F5F5')  # Slightly darker for better contrast
        
        # Set title with enhanced styling
        title_style = f'<span style="color: #2C3E50; font-size: {self.FONT_SIZE_TITLE + 2}pt; font-weight: bold;">Position Trajectory (XY Plane)</span>'
        self.position_plot.setTitle(title_style)
        
        # Set labels with enhanced styling
        label_style = {'color': '#2C3E50', 'font-size': f'{self.FONT_SIZE_LABEL}pt', 'font-weight': 'bold'}
        self.position_plot.setLabel('left', 'Y Position', units='m', **label_style)
        self.position_plot.setLabel('bottom', 'X Position', units='m', **label_style)
        
        # Configure enhanced grid with both major and minor grid lines
        self.position_plot.showGrid(x=True, y=True, alpha=0.6)
        self.position_plot.getAxis('left').setGrid(200)  # Major grid
        self.position_plot.getAxis('bottom').setGrid(200)  # Major grid
        
        # Add minor grid for better precision
        self.position_plot.getViewBox().setDefaultPadding(0.05)
        
        # Set axis pen color with enhanced styling
        axis_pen = pg.mkPen(color='#2C3E50', width=2.5)
        self.position_plot.getAxis('left').setPen(axis_pen)
        self.position_plot.getAxis('bottom').setPen(axis_pen)
        
        # Style the axis ticks
        self.position_plot.getAxis('left').setStyle(tickTextOffset=8)
        self.position_plot.getAxis('bottom').setStyle(tickTextOffset=8)
        
        # Lock aspect ratio for accurate spatial representation
        self.position_plot.setAspectLocked(lock=True, ratio=1)
        
        # Add legend with better positioning
        legend = self.position_plot.addLegend(offset=(10, 10))
        legend.setLabelTextSize(f'{self.FONT_SIZE_LEGEND}pt')
        
        # Set range with proper padding
        self.position_plot.setXRange(-0.5, 3.5, padding=0.1)
        self.position_plot.setYRange(-0.5, 4.0, padding=0.1)
        
        # Add to horizontal layout
        pos_layout.addWidget(self.position_plot, stretch=2)
        
        # --- RIGHT SIDE: X and Y Time Series (2x1 Grid) ---
        time_layout = QVBoxLayout()
        
        # X vs Time Plot
        self.x_plot = pg.PlotWidget()
        self.x_plot.setBackground(self.PLOT_BG_COLOR)
        self.x_plot.setTitle(f'<span style="color: #333333; font-size: {self.FONT_SIZE_TITLE}pt; font-weight: bold;">X Position vs Time</span>')
        self.x_plot.setLabel('left', 'X Position', units='m', **label_style)
        self.x_plot.setLabel('bottom', 'Time (s)', **label_style)
        self.x_plot.showGrid(x=True, y=True, alpha=self.GRID_ALPHA)
        self.x_plot.getAxis('left').setPen(axis_pen)
        self.x_plot.getAxis('bottom').setPen(axis_pen)
        
        # Y vs Time Plot
        self.y_plot = pg.PlotWidget()
        self.y_plot.setBackground(self.PLOT_BG_COLOR)
        self.y_plot.setTitle(f'<span style="color: #333333; font-size: {self.FONT_SIZE_TITLE}pt; font-weight: bold;">Y Position vs Time</span>')
        self.y_plot.setLabel('left', 'Y Position', units='m', **label_style)
        self.y_plot.setLabel('bottom', 'Time (s)', **label_style)
        self.y_plot.showGrid(x=True, y=True, alpha=self.GRID_ALPHA)
        self.y_plot.getAxis('left').setPen(axis_pen)
        self.y_plot.getAxis('bottom').setPen(axis_pen)
        
        time_layout.addWidget(self.x_plot)
        time_layout.addWidget(self.y_plot)
        
        # Add time layout to horizontal layout
        pos_layout.addLayout(time_layout, stretch=3)
        
        # Add the whole horizontal layout to the main layout
        layout.addLayout(pos_layout, stretch=2)
    
    def update_plots(self):
        """Update both plots with latest data."""
        with self.data_storage.lock:
            if not self.data_storage.time_steps:
                return
            
            # Update position display for AEKF
            current_x_aekf = 0.0
            current_y_aekf = 0.0
            has_pos_aekf = False
            aekf_pos = self.data_storage.positions.get('aekf', {})
            if aekf_pos.get('x') and aekf_pos.get('y'):
                last_x = aekf_pos['x'][-1]
                last_y = aekf_pos['y'][-1]
                if last_x is not None and last_y is not None:
                    current_x_aekf = last_x
                    current_y_aekf = last_y
                    self.x_value_label.setText(f"X: {current_x_aekf:.3f}")
                    self.y_value_label.setText(f"Y: {current_y_aekf:.3f}")
                    has_pos_aekf = True
            
            # Update position display for NA-AEKF
            current_x_na = 0.0
            current_y_na = 0.0
            has_pos_na = False
            na_aekf_pos = self.data_storage.positions.get('na_aekf', {})
            if na_aekf_pos.get('x') and na_aekf_pos.get('y'):
                last_x = na_aekf_pos['x'][-1]
                last_y = na_aekf_pos['y'][-1]
                if last_x is not None and last_y is not None:
                    current_x_na = last_x
                    current_y_na = last_y
                    self.x_value_label_na.setText(f"X: {current_x_na:.3f}")
                    self.y_value_label_na.setText(f"Y: {current_y_na:.3f}")
                    has_pos_na = True
            
            # Update position display for EKF
            current_x_ekf = 0.0
            current_y_ekf = 0.0
            has_pos_ekf = False
            ekf_pos = self.data_storage.positions.get('ekf', {})
            if ekf_pos.get('x') and ekf_pos.get('y'):
                last_x = ekf_pos['x'][-1]
                last_y = ekf_pos['y'][-1]
                if last_x is not None and last_y is not None:
                    current_x_ekf = last_x
                    current_y_ekf = last_y
                    self.x_value_label_ekf.setText(f"X: {current_x_ekf:.3f}")
                    self.y_value_label_ekf.setText(f"Y: {current_y_ekf:.3f}")
                    has_pos_ekf = True
            
            # Calculate and display errors for all three methods
            try:
                ref_x = None
                ref_y = None
                
                if self.x_ref_input.text():
                    ref_x = float(self.x_ref_input.text())
                if self.y_ref_input.text():
                    ref_y = float(self.y_ref_input.text())
                
                # Calculate AEKF errors
                if ref_x is not None and ref_y is not None and has_pos_aekf:
                    # Current error (Euclidean distance)
                    err_aekf = math.sqrt((current_x_aekf - ref_x)**2 + (current_y_aekf - ref_y)**2)
                    self.aekf_error_label.setText(f"Err: {err_aekf:.3f}m")
                    
                    # Calculate RMSE over last 20 valid position data points
                    aekf_x_data = aekf_pos.get('x', [])
                    aekf_y_data = aekf_pos.get('y', [])
                    # Get last 20 valid pairs
                    valid_pairs = [(x, y) for x, y in zip(aekf_x_data, aekf_y_data) if x is not None and y is not None]
                    last_20_pairs = valid_pairs[-20:] if len(valid_pairs) > 20 else valid_pairs
                    squared_errors = [(x - ref_x)**2 + (y - ref_y)**2 for x, y in last_20_pairs]
                    if squared_errors:
                        mse_aekf = sum(squared_errors) / len(squared_errors)
                        rmse_aekf = math.sqrt(mse_aekf)  # Root Mean Square Error
                        self.aekf_mse_label.setText(f"RMSE: {rmse_aekf:.3f}m")
                    else:
                        self.aekf_mse_label.setText("RMSE: N/A")
                else:
                    self.aekf_error_label.setText("Err: N/A")
                    self.aekf_mse_label.setText("RMSE: N/A")
                
                # Calculate NA-AEKF errors
                if ref_x is not None and ref_y is not None and has_pos_na:
                    # Current error (Euclidean distance)
                    err_na_aekf = math.sqrt((current_x_na - ref_x)**2 + (current_y_na - ref_y)**2)
                    self.na_aekf_error_label.setText(f"Err: {err_na_aekf:.3f}m")
                    
                    # Calculate RMSE over last 20 valid position data points
                    na_aekf_x_data = na_aekf_pos.get('x', [])
                    na_aekf_y_data = na_aekf_pos.get('y', [])
                    # Get last 20 valid pairs
                    valid_pairs = [(x, y) for x, y in zip(na_aekf_x_data, na_aekf_y_data) if x is not None and y is not None]
                    last_20_pairs = valid_pairs[-20:] if len(valid_pairs) > 20 else valid_pairs
                    squared_errors = [(x - ref_x)**2 + (y - ref_y)**2 for x, y in last_20_pairs]
                    if squared_errors:
                        mse_na_aekf = sum(squared_errors) / len(squared_errors)
                        rmse_na_aekf = math.sqrt(mse_na_aekf)  # Root Mean Square Error
                        self.na_aekf_mse_label.setText(f"RMSE: {rmse_na_aekf:.3f}m")
                    else:
                        self.na_aekf_mse_label.setText("RMSE: N/A")
                else:
                    self.na_aekf_error_label.setText("Err: N/A")
                    self.na_aekf_mse_label.setText("RMSE: N/A")
                
                # Calculate EKF errors
                if ref_x is not None and ref_y is not None and has_pos_ekf:
                    # Current error (Euclidean distance)
                    err_ekf = math.sqrt((current_x_ekf - ref_x)**2 + (current_y_ekf - ref_y)**2)
                    self.ekf_error_label.setText(f"Err: {err_ekf:.3f}m")
                    
                    # Calculate RMSE over last 20 valid position data points
                    ekf_x_data = ekf_pos.get('x', [])
                    ekf_y_data = ekf_pos.get('y', [])
                    # Get last 20 valid pairs
                    valid_pairs = [(x, y) for x, y in zip(ekf_x_data, ekf_y_data) if x is not None and y is not None]
                    last_20_pairs = valid_pairs[-20:] if len(valid_pairs) > 20 else valid_pairs
                    squared_errors = [(x - ref_x)**2 + (y - ref_y)**2 for x, y in last_20_pairs]
                    if squared_errors:
                        mse_ekf = sum(squared_errors) / len(squared_errors)
                        rmse_ekf = math.sqrt(mse_ekf)  # Root Mean Square Error
                        self.ekf_mse_label.setText(f"RMSE: {rmse_ekf:.3f}m")
                        # Update EKF error progress bar (scale: 0-1m = 0-100%)
                        err_percent_ekf = min(100, int(err_ekf * 100))
                        self.ekf_error_progress.setValue(err_percent_ekf)
                    else:
                        self.ekf_mse_label.setText("RMSE: N/A")
                        self.ekf_error_progress.setValue(0)
                else:
                    self.ekf_error_label.setText("Err: N/A")
                    self.ekf_mse_label.setText("RMSE: N/A")
                    self.ekf_error_progress.setValue(0)
                
                # Update AEKF error progress bar
                if ref_x is not None and ref_y is not None and has_pos_aekf:
                    err_aekf = math.sqrt((current_x_aekf - ref_x)**2 + (current_y_aekf - ref_y)**2)
                    err_percent_aekf = min(100, int(err_aekf * 100))
                    self.aekf_error_progress.setValue(err_percent_aekf)
                else:
                    self.aekf_error_progress.setValue(0)
                
                # Update NA-AEKF error progress bar
                if ref_x is not None and ref_y is not None and has_pos_na:
                    err_na_aekf = math.sqrt((current_x_na - ref_x)**2 + (current_y_na - ref_y)**2)
                    err_percent_na = min(100, int(err_na_aekf * 100))
                    self.na_aekf_error_progress.setValue(err_percent_na)
                else:
                    self.na_aekf_error_progress.setValue(0)
                    
            except ValueError:
                self.aekf_error_label.setText("Err: Invalid")
                self.aekf_mse_label.setText("RMSE: Invalid")
                self.na_aekf_error_label.setText("Err: Invalid")
                self.na_aekf_mse_label.setText("RMSE: Invalid")
                self.ekf_error_label.setText("Err: Invalid")
                self.ekf_mse_label.setText("RMSE: Invalid")
                self.aekf_error_progress.setValue(0)
                self.na_aekf_error_progress.setValue(0)
                self.ekf_error_progress.setValue(0)
            
            # Update energy consumption display
            self._update_energy_display()
            
            self._update_distance_plot()
            self._update_anchor_status_plot()  # Update the new anchor status plot
            self._update_position_plot()

    
    def _update_energy_display(self):
        """Update energy consumption display with values and progress bars."""
        # Get energy data for all three filters
        aekf_energy = self.data_storage.energy.get('aekf', {}).get('energy_uJ', 0.0)
        na_aekf_energy = self.data_storage.energy.get('na_aekf', {}).get('energy_uJ', 0.0)
        ekf_energy = self.data_storage.energy.get('ekf', {}).get('energy_uJ', 0.0)
        
        # Update energy value labels
        self.aekf_energy_value.setText(f"{aekf_energy:.1f}")
        self.na_aekf_energy_value.setText(f"{na_aekf_energy:.1f}")
        self.ekf_energy_value.setText(f"{ekf_energy:.1f}")
        
        # Find the maximum energy for normalization
        max_energy = max(aekf_energy, na_aekf_energy, ekf_energy, 1.0)  # At least 1.0 to avoid division by zero
        
        # Update progress bars (normalized to max energy)
        self.aekf_energy_progress.setValue(int((aekf_energy / max_energy) * 100))
        self.na_aekf_energy_progress.setValue(int((na_aekf_energy / max_energy) * 100))
        self.ekf_energy_progress.setValue(int((ekf_energy / max_energy) * 100))

    def toggle_recording(self):
        """Toggle recording state and manage CSV file."""
        if not self.is_recording:
            # Start recording
            try:
                self.is_recording = True
                
                # Create folder with fixed name
                import os
                date_folder = "localizations_data"
                
                # Create the folder if it doesn't exist
                if not os.path.exists(date_folder):
                    os.makedirs(date_folder)
                
                # Create filename with date and time
                timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
                filename = f"localizations_data_{timestamp}.csv"
                filepath = os.path.join(date_folder, filename)
                filepath = os.path.abspath(filepath)
                
                self.csv_file = open(filepath, 'w', newline='')
                self.csv_writer = csv.writer(self.csv_file)
                
                # Write header
                header = ['time_s']
                # Add anchor columns with simple indices based on sorted order
                for i, anchor_id in enumerate(sorted(ANCHORS.keys()), 1):
                    header.extend([
                        f'anchor_{i}_x',
                        f'anchor_{i}_y',
                        f'anchor_{i}_distance',
                        f'anchor_{i}_nlos'
                    ])
                # Add tag position columns for all three methods
                header.extend(['aekf_x', 'aekf_y', 'na_aekf_x', 'na_aekf_y', 'ekf_x', 'ekf_y'])
                self.csv_writer.writerow(header)
                self.csv_file.flush()
                
                # Set recording start step
                with self.data_storage.lock:
                    if self.data_storage.time_steps:
                        self.recording_start_step = self.data_storage.time_steps[-1]
                    else:
                        self.recording_start_step = 0
                
                # Update button appearance
                self.record_button.setText("Stop")
                self.record_button.setStyleSheet("""
                    QPushButton {
                        font-size: 9pt; font-weight: bold; color: white;
                        background-color: #F44336; border: none; border-radius: 3px;
                        min-height: 24px;
                    }
                    QPushButton:hover { background-color: #D32F2F; }
                    QPushButton:pressed { background-color: #C62828; }
                """)
                
                print(f"Recording started: {filepath}")
                
            except Exception as e:
                print(f"Error starting recording: {e}")
                import traceback
                traceback.print_exc()
                self.is_recording = False
                if self.csv_file:
                    try:
                        self.csv_file.close()
                    except:
                        pass
                    self.csv_file = None
                self.csv_writer = None
        else:
            # Stop recording
            try:
                self.is_recording = False
                
                if self.csv_file:
                    self.csv_file.close()
                    self.csv_file = None
                    self.csv_writer = None
                
                # Update button appearance
                self.record_button.setText("Rec")
                self.record_button.setStyleSheet("""
                    QPushButton {
                        font-size: 9pt; font-weight: bold; color: white;
                        background-color: #607D8B; border: none; border-radius: 3px;
                        min-height: 24px;
                    }
                    QPushButton:hover { background-color: #546E7A; }
                    QPushButton:pressed { background-color: #455A64; }
                """)
                
                print("Recording stopped")
                
            except Exception as e:
                print(f"Error stopping recording: {e}")
                import traceback
                traceback.print_exc()
    
    def _write_csv_row(self):
        """Write current data to CSV file."""
        if not self.csv_writer or not self.data_storage.time_steps:
            return
        
        try:
            with self.data_storage.lock:
                # Get current time step (relative to recording start)
                current_step = self.data_storage.time_steps[-1]
                relative_step = current_step - self.recording_start_step
                relative_time = relative_step * 0.05
                
                row = [f"{relative_time:.3f}"]
                
                # Add anchor data
                for anchor_id in sorted(ANCHORS.keys()):
                    anchor_x, anchor_y, anchor_z = ANCHORS[anchor_id]
                    
                    # Get distance and NLOS for this anchor
                    distance = ''
                    nlos_val = ''
                    anchor_id_formats = [
                        str(anchor_id),
                        hex(anchor_id),
                        f"0x{anchor_id:04X}",
                    ]
                    
                    for anchor_id_str in anchor_id_formats:
                        # Check distance
                        if anchor_id_str in self.data_storage.anchor_distances:
                            distances = self.data_storage.anchor_distances[anchor_id_str]
                            if distances and len(distances) > 0:
                                for d in reversed(distances):
                                    if d is not None:
                                        distance = f"{d:.3f}"
                                        break
                        
                        # Check NLOS
                        if anchor_id_str in self.data_storage.anchor_nlos:
                            nlos_states = self.data_storage.anchor_nlos[anchor_id_str]
                            if nlos_states and len(nlos_states) > 0:
                                for s in reversed(nlos_states):
                                    if s is not None:
                                        nlos_val = str(s)
                                        break
                        
                        if distance or nlos_val:
                            break
                    
                    row.extend([f"{anchor_x:.3f}", f"{anchor_y:.3f}", distance, nlos_val])
                
                # Add tag position for AEKF
                aekf_x = ''
                aekf_y = ''
                aekf_pos = self.data_storage.positions.get('aekf', {})
                if aekf_pos.get('x') and aekf_pos.get('y'):
                    last_x = aekf_pos['x'][-1]
                    last_y = aekf_pos['y'][-1]
                    if last_x is not None:
                        aekf_x = f"{last_x:.3f}"
                    if last_y is not None:
                        aekf_y = f"{last_y:.3f}"
                
                # Add tag position for NA-AEKF
                na_aekf_x = ''
                na_aekf_y = ''
                na_aekf_pos = self.data_storage.positions.get('na_aekf', {})
                if na_aekf_pos.get('x') and na_aekf_pos.get('y'):
                    last_x = na_aekf_pos['x'][-1]
                    last_y = na_aekf_pos['y'][-1]
                    if last_x is not None:
                        na_aekf_x = f"{last_x:.3f}"
                    if last_y is not None:
                        na_aekf_y = f"{last_y:.3f}"
                
                # Add tag position for EKF
                ekf_x = ''
                ekf_y = ''
                ekf_pos = self.data_storage.positions.get('ekf', {})
                if ekf_pos.get('x') and ekf_pos.get('y'):
                    last_x = ekf_pos['x'][-1]
                    last_y = ekf_pos['y'][-1]
                    if last_x is not None:
                        ekf_x = f"{last_x:.3f}"
                    if last_y is not None:
                        ekf_y = f"{last_y:.3f}"
                
                row.extend([aekf_x, aekf_y, na_aekf_x, na_aekf_y, ekf_x, ekf_y])
                
                self.csv_writer.writerow(row)
                self.csv_file.flush()  # Ensure data is written immediately
                
        except Exception as e:
            print(f"Error writing CSV row: {e}")
            import traceback
            traceback.print_exc()
    
    def _update_distance_plot(self):
        """Update the distance plot with anchor distance data."""
        self.distance_plot.clear()
        self.distance_plot.addLegend()
        
        time_steps_len = len(self.data_storage.time_steps)
        if time_steps_len == 0:
            return
        
        color_idx = 0
        for anchor_id, distances in self.data_storage.anchor_distances.items():
            # Filter out None values for plotting, ensuring indices are within time_steps bounds
            valid_indices = [i for i, d in enumerate(distances) if d is not None and i < time_steps_len]
            if not valid_indices:
                continue
                
            valid_distances = [distances[i] for i in valid_indices]
            valid_times = [self.data_storage.time_steps[i] * 0.05 for i in valid_indices]
            
            color = self.colors[color_idx % len(self.colors)]
            curve = self.distance_plot.plot(
                valid_times, valid_distances, 
                pen=pg.mkPen(color, width=self.LINE_WIDTH),
                symbol='o', 
                symbolSize=self.MARKER_SIZE,
                symbolBrush=color,
                symbolPen=pg.mkPen('white', width=1),
                name=f'Anchor {anchor_id}'
            )
            self.distance_curves[anchor_id] = curve
            color_idx += 1
    
    def _update_anchor_status_plot(self):
        """Update the NLOS state time series plots (2x2 grid)."""
        time_steps_len = len(self.data_storage.time_steps)
        
        # Update each anchor's subplot
        for anchor_id, curve_info in self.nlos_curves.items():
            plot = curve_info['plot']
            color = curve_info['color']
            
            # Clear the plot
            plot.clear()
            
            # Find the matching anchor ID in data storage (case-insensitive and multiple formats)
            anchor_id_formats = [
                str(anchor_id),
                hex(anchor_id),
                hex(anchor_id).upper(),
                f"0x{anchor_id:04X}",
                f"0x{anchor_id:04x}",
            ]
            
            nlos_states = None
            for anchor_id_str in anchor_id_formats:
                if anchor_id_str in self.data_storage.anchor_nlos:
                    nlos_states = self.data_storage.anchor_nlos[anchor_id_str]
                    break
            
            if nlos_states is None or not nlos_states:
                # Add placeholder text if no data
                text = pg.TextItem("No Data", color='#999999', anchor=(0.5, 0.5))
                plot.addItem(text)
                text.setPos(0.5, 0.5)
                continue
            
            # Filter out None values for plotting, ensuring indices are within time_steps bounds
            valid_indices = [i for i, s in enumerate(nlos_states) if s is not None and i < time_steps_len]
            if not valid_indices:
                continue
                
            valid_states = [nlos_states[i] for i in valid_indices]
            valid_times = [self.data_storage.time_steps[i] * 0.05 for i in valid_indices]
            
            # Plot the NLOS state
            plot.plot(
                valid_times, valid_states, 
                pen=pg.mkPen(color, width=self.LINE_WIDTH),
                symbol='o', 
                symbolSize=6,
                symbolBrush=color,
                symbolPen=pg.mkPen('white', width=1)
            )
            
            # Set Y range to show 0 and 1 clearly
            plot.setYRange(-0.1, 1.1, padding=0.05)
    
    def _update_position_plot(self):
        """Update the position plot with trajectory data for both methods."""
        self.position_plot.clear()
        self.position_plot.addLegend()
        
        # Draw room boundary - simple and clean
        room_x = [corner[0] for corner in ROOM_CORNERS] + [ROOM_CORNERS[0][0]]
        room_y = [corner[1] for corner in ROOM_CORNERS] + [ROOM_CORNERS[0][1]]
        self.room_box = self.position_plot.plot(
            room_x, room_y,
            pen=pg.mkPen('#2C3E50', width=3, style=Qt.SolidLine),
            name='Room Boundary'
        )
        
        # Add dimension labels for room boundaries
        # Width label (bottom edge)
        width = ROOM_CORNERS[1][0] - ROOM_CORNERS[0][0]
        width_text = pg.TextItem(
            f'{width:.2f}m',
            color='#2C3E50',
            anchor=(0.5, 1.3)
        )
        width_text.setFont(pg.QtGui.QFont('Arial', 12, pg.QtGui.QFont.Bold))
        self.position_plot.addItem(width_text)
        width_text.setPos(width / 2, ROOM_CORNERS[0][1])
        
        # Height label (left edge)
        height = ROOM_CORNERS[3][1] - ROOM_CORNERS[0][1]
        height_text = pg.TextItem(
            f'{height:.2f}m',
            color='#2C3E50',
            anchor=(1.3, 0.5),
            angle=90
        )
        height_text.setFont(pg.QtGui.QFont('Arial', 12, pg.QtGui.QFont.Bold))
        self.position_plot.addItem(height_text)
        height_text.setPos(ROOM_CORNERS[0][0], height / 2)
        
        # Plot anchor positions - markers only, no labels
        anchor_color_idx = 0
        for anchor_id, (x, y, z) in ANCHORS.items():
            color = self.colors[anchor_color_idx % len(self.colors)]
            
            # Draw anchor marker only
            self.anchor_markers[anchor_id] = self.position_plot.plot(
                [x], [y],
                pen=None, symbol='s',
                symbolSize=self.ANCHOR_MARKER_SIZE, 
                symbolBrush=color,
                symbolPen=pg.mkPen('#333333', width=2),
                name=f'Anchor {hex(anchor_id)}'
            )
            
            anchor_color_idx += 1
        
        # Get position data for all three methods
        aekf_pos = self.data_storage.positions.get('aekf', {})
        na_aekf_pos = self.data_storage.positions.get('na_aekf', {})
        ekf_pos = self.data_storage.positions.get('ekf', {})
        
        x_data_aekf = aekf_pos.get('x', [])
        y_data_aekf = aekf_pos.get('y', [])
        x_data_na = na_aekf_pos.get('x', [])
        y_data_na = na_aekf_pos.get('y', [])
        x_data_ekf = ekf_pos.get('x', [])
        y_data_ekf = ekf_pos.get('y', [])
        
        # Get time_steps length for bounds checking
        time_steps_len = len(self.data_storage.time_steps)
        
        # Filter out None values for AEKF, ensuring indices are within time_steps bounds
        valid_aekf_indices = [i for i in range(len(x_data_aekf)) 
                              if x_data_aekf[i] is not None and y_data_aekf[i] is not None and i < time_steps_len]
        x_valid_aekf = [x_data_aekf[i] for i in valid_aekf_indices]
        y_valid_aekf = [y_data_aekf[i] for i in valid_aekf_indices]
        
        # Filter out None values for NA-AEKF, ensuring indices are within time_steps bounds
        valid_na_indices = [i for i in range(len(x_data_na)) 
                            if x_data_na[i] is not None and y_data_na[i] is not None and i < time_steps_len]
        x_valid_na = [x_data_na[i] for i in valid_na_indices]
        y_valid_na = [y_data_na[i] for i in valid_na_indices]
        
        # Filter out None values for EKF, ensuring indices are within time_steps bounds
        valid_ekf_indices = [i for i in range(len(x_data_ekf)) 
                             if x_data_ekf[i] is not None and y_data_ekf[i] is not None and i < time_steps_len]
        x_valid_ekf = [x_data_ekf[i] for i in valid_ekf_indices]
        y_valid_ekf = [y_data_ekf[i] for i in valid_ekf_indices]
        
        # Plot AEKF trajectory (Blue)
        if x_valid_aekf and y_valid_aekf:
            self.position_curve = self.position_plot.plot(
                x_valid_aekf, y_valid_aekf, 
                pen=None,
                symbol='o', 
                symbolSize=6,
                symbolBrush='#1976D2',
                symbolPen=pg.mkPen('white', width=1),
                name='AEKF'
            )
            
            # Mark current position for AEKF
            if len(x_valid_aekf) > 0:
                self.end_point = self.position_plot.plot(
                    [x_valid_aekf[-1]], [y_valid_aekf[-1]], 
                    pen=None, symbol='o', 
                    symbolSize=12, 
                    symbolBrush='#1976D2',
                    symbolPen=pg.mkPen('#333333', width=2),
                    name='AEKF Current'
                )
        
        # Plot NA-AEKF trajectory (Orange)
        if x_valid_na and y_valid_na:
            self.position_curve_na = self.position_plot.plot(
                x_valid_na, y_valid_na, 
                pen=None,
                symbol='s', 
                symbolSize=6,
                symbolBrush='#FF9800',
                symbolPen=pg.mkPen('white', width=1),
                name='NA-AEKF'
            )
            
            # Mark current position for NA-AEKF
            if len(x_valid_na) > 0:
                self.position_plot.plot(
                    [x_valid_na[-1]], [y_valid_na[-1]], 
                    pen=None, symbol='s', 
                    symbolSize=12, 
                    symbolBrush='#FF9800',
                    symbolPen=pg.mkPen('#333333', width=2),
                    name='NA-AEKF Current'
                )
        
        # Plot EKF trajectory (Green)
        if x_valid_ekf and y_valid_ekf:
            self.position_curve_ekf = self.position_plot.plot(
                x_valid_ekf, y_valid_ekf, 
                pen=None,
                symbol='t',  # Triangle marker
                symbolSize=6,
                symbolBrush='#4CAF50',
                symbolPen=pg.mkPen('white', width=1),
                name='EKF'
            )
            
            # Mark current position for EKF
            if len(x_valid_ekf) > 0:
                self.position_plot.plot(
                    [x_valid_ekf[-1]], [y_valid_ekf[-1]], 
                    pen=None, symbol='t',  # Triangle marker
                    symbolSize=12, 
                    symbolBrush='#4CAF50',
                    symbolPen=pg.mkPen('#333333', width=2),
                    name='EKF Current'
                )
        
        # Draw lines from current AEKF tag position to each anchor
        if x_valid_aekf and y_valid_aekf:
            current_x = x_valid_aekf[-1]
            current_y = y_valid_aekf[-1]
            
            for anchor_id, (anchor_x, anchor_y, anchor_z) in ANCHORS.items():
                # Determine line color based on NLOS state
                line_color = '#4CAF50'  # Default Green (LOS)
                line_style = Qt.SolidLine
                
                # Check for NLOS state
                nlos_state = 0
                anchor_id_formats = [
                    str(anchor_id),
                    hex(anchor_id),
                    f"0x{anchor_id:04X}",
                ]
                
                for anchor_id_str in anchor_id_formats:
                    if anchor_id_str in self.data_storage.anchor_nlos:
                        states = self.data_storage.anchor_nlos[anchor_id_str]
                        if states and len(states) > 0:
                            last_state = states[-1]
                            if last_state is not None:
                                nlos_state = last_state
                                break
                
                if nlos_state == 1:
                    line_color = '#F44336'  # Red (NLOS)
                
                # Draw line from tag to anchor
                line_x = [current_x, anchor_x]
                line_y = [current_y, anchor_y]
                self.tag_to_anchor_lines[anchor_id] = self.position_plot.plot(
                    line_x, line_y,
                    pen=pg.mkPen(line_color, width=2, style=line_style)
                )
        
        # --- Update X and Y Time Series Plots ---
        self.x_plot.clear()
        self.y_plot.clear()
        
        # Add legends
        self.x_plot.addLegend()
        self.y_plot.addLegend()
        
        # Prepare time data
        time_data = [t * 0.05 for t in self.data_storage.time_steps]
        
        # Get time data for valid indices
        time_data_aekf = [time_data[i] for i in valid_aekf_indices] if valid_aekf_indices else []
        time_data_na = [time_data[i] for i in valid_na_indices] if valid_na_indices else []
        time_data_ekf = [time_data[i] for i in valid_ekf_indices] if valid_ekf_indices else []
        
        # Plot AEKF X vs Time (Blue)
        if len(x_valid_aekf) == len(time_data_aekf) and len(x_valid_aekf) > 0:
            self.x_time_curve = self.x_plot.plot(
                time_data_aekf, x_valid_aekf,
                pen=pg.mkPen('#1976D2', width=self.LINE_WIDTH),
                symbol='o',
                symbolSize=4,
                symbolBrush='#1976D2',
                symbolPen=pg.mkPen('white', width=1),
                name='AEKF'
            )
        
        # Plot NA-AEKF X vs Time (Orange)
        if len(x_valid_na) == len(time_data_na) and len(x_valid_na) > 0:
            self.x_time_curve_na = self.x_plot.plot(
                time_data_na, x_valid_na,
                pen=pg.mkPen('#FF9800', width=self.LINE_WIDTH),
                symbol='s',
                symbolSize=4,
                symbolBrush='#FF9800',
                symbolPen=pg.mkPen('white', width=1),
                name='NA-AEKF'
            )
        
        # Plot EKF X vs Time (Green)
        if len(x_valid_ekf) == len(time_data_ekf) and len(x_valid_ekf) > 0:
            self.x_time_curve_ekf = self.x_plot.plot(
                time_data_ekf, x_valid_ekf,
                pen=pg.mkPen('#4CAF50', width=self.LINE_WIDTH),
                symbol='t',  # Triangle marker
                symbolSize=4,
                symbolBrush='#4CAF50',
                symbolPen=pg.mkPen('white', width=1),
                name='EKF'
            )
        
        # Plot X Reference Line if valid
        if time_data:
            try:
                if self.x_ref_input.text():
                    ref_x = float(self.x_ref_input.text())
                    self.x_ref_line = self.x_plot.plot(
                        [time_data[0], time_data[-1]], [ref_x, ref_x],
                        pen=pg.mkPen('k', width=1.5, style=Qt.DashLine),
                        name='Reference'
                    )
            except ValueError:
                pass
        
        # Plot AEKF Y vs Time (Blue)
        if len(y_valid_aekf) == len(time_data_aekf) and len(y_valid_aekf) > 0:
            self.y_time_curve = self.y_plot.plot(
                time_data_aekf, y_valid_aekf,
                pen=pg.mkPen('#1976D2', width=self.LINE_WIDTH),
                symbol='o',
                symbolSize=4,
                symbolBrush='#1976D2',
                symbolPen=pg.mkPen('white', width=1),
                name='AEKF'
            )
        
        # Plot NA-AEKF Y vs Time (Orange)
        if len(y_valid_na) == len(time_data_na) and len(y_valid_na) > 0:
            self.y_time_curve_na = self.y_plot.plot(
                time_data_na, y_valid_na,
                pen=pg.mkPen('#FF9800', width=self.LINE_WIDTH),
                symbol='s',
                symbolSize=4,
                symbolBrush='#FF9800',
                symbolPen=pg.mkPen('white', width=1),
                name='NA-AEKF'
            )
        
        # Plot EKF Y vs Time (Green)
        if len(y_valid_ekf) == len(time_data_ekf) and len(y_valid_ekf) > 0:
            self.y_time_curve_ekf = self.y_plot.plot(
                time_data_ekf, y_valid_ekf,
                pen=pg.mkPen('#4CAF50', width=self.LINE_WIDTH),
                symbol='t',  # Triangle marker
                symbolSize=4,
                symbolBrush='#4CAF50',
                symbolPen=pg.mkPen('white', width=1),
                name='EKF'
            )

        
        # Plot Y Reference Line if valid
        if time_data:
            try:
                if self.y_ref_input.text():
                    ref_y = float(self.y_ref_input.text())
                    self.y_ref_line = self.y_plot.plot(
                        [time_data[0], time_data[-1]], [ref_y, ref_y],
                        pen=pg.mkPen('k', width=1.5, style=Qt.DashLine),
                        name='Reference'
                    )
            except ValueError:
                pass

