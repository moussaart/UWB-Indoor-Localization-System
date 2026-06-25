"""Data parsing and storage for RTT JSON data."""
import json
import re
import sys
import threading
from collections import defaultdict
from typing import Dict, List, Any, Callable


class DataStorage:
    """Thread-safe data storage for RTT data."""
    
    def __init__(self):
        self.timestamps: List[int] = []
        self.anchor_distances: Dict[str, List[float]] = defaultdict(list)
        self.anchor_nlos: Dict[str, List[int]] = defaultdict(list)
        # Store positions for each method separately
        self.positions: Dict[str, Dict[str, List[float]]] = {
            'aekf': {'x': [], 'y': [], 'z': []},
            'na_aekf': {'x': [], 'y': [], 'z': []},
            'ekf': {'x': [], 'y': [], 'z': []}
        }
        # Store energy data for each filter (time_us, energy_uJ, voltage)
        self.energy: Dict[str, Dict[str, Any]] = {
            'aekf': {'time_us': 0, 'energy_uJ': 0.0, 'voltage': 0.0},
            'na_aekf': {'time_us': 0, 'energy_uJ': 0.0, 'voltage': 0.0},
            'ekf': {'time_us': 0, 'energy_uJ': 0.0, 'voltage': 0.0}
        }
        self.time_steps: List[int] = []
        self.lock = threading.RLock()
    
    def clear(self):
        """Clear all stored data."""
        with self.lock:
            self.timestamps.clear()
            self.anchor_distances.clear()
            self.anchor_nlos.clear()
            for method in self.positions:
                self.positions[method]['x'].clear()
                self.positions[method]['y'].clear()
                self.positions[method]['z'].clear()
            for method in self.energy:
                self.energy[method] = {'time_us': 0, 'energy_uJ': 0.0, 'voltage': 0.0}
            self.time_steps.clear()


class DataParser:
    """Parser for JSON data from RTT streams."""
    
    def __init__(self, data_storage: DataStorage, device_mode: str = "Tag"):
        self.data_storage = data_storage
        self.device_mode = device_mode  # "Tag" or "Anchor"
        self.callbacks: List[Callable[[], None]] = []
        # Regex patterns for anchor mode parsing
        # Pattern for positions: aekf(x, y), na_aekf(x, y), ekf(x, y)
        self.pos_pattern = re.compile(r'(\w+)\(([\d.-]+),\s*([\d.-]+)\)')
        # Pattern for anchor data: A1:1.449:0
        self.anchor_pattern = re.compile(r'A(\d+):([\d.]+):(\d+)')
    
    def set_device_mode(self, mode: str):
        """Set the device mode (Tag or Anchor)."""
        self.device_mode = mode
    
    def add_callback(self, callback: Callable[[], None]):
        """Add a callback function to be called when new data is stored."""
        self.callbacks.append(callback)
    
    @staticmethod
    def _strip_ansi_codes(text: str) -> str:
        """
        Remove ANSI escape codes (color codes) from text.
        
        Args:
            text: String possibly containing ANSI codes
            
        Returns:
            String with ANSI codes removed
        """
        # Pattern matches ANSI escape sequences
        ansi_escape = re.compile(r'\x1B(?:[@-Z\\-_]|\[[0-?]*[ -/]*[@-~])')
        return ansi_escape.sub('', text)
    
    def parse_and_store(self, line: str) -> bool:
        """
        Parse line and store data based on device mode.
        
        Args:
            line: String to parse (JSON for Tag mode, text for Anchor mode)
            
        Returns:
            True if parsing was successful, False otherwise
        """
        # Route to appropriate parser based on mode
        if self.device_mode == "Anchor":
            return self._parse_anchor_line(line)
        else:
            return self._parse_tag_line(line)
    
    def _parse_anchor_line(self, line: str) -> bool:
        """
        Parse anchor mode text line and store data.
        
        Format: P: aekf(x, y), na_aekf(x, y), ekf(x, y) | A1:dist:nlos, A2:dist:nlos, ...
        
        Args:
            line: Text string to parse
            
        Returns:
            True if parsing was successful, False otherwise
        """
        try:
            # Strip ANSI codes
            clean_line = self._strip_ansi_codes(line)
            
            # Check if this is a position line (starts with "P:")
            if not clean_line.strip().startswith('P:'):
                return False
            
            with self.data_storage.lock:
                # Add timestamp and time_step
                timestamp = len(self.data_storage.timestamps)
                self.data_storage.timestamps.append(timestamp)
                self.data_storage.time_steps.append(timestamp)
                
                # Extract positions using regex
                # Find all method(x, y) patterns
                pos_matches = self.pos_pattern.findall(clean_line)
                methods_found = {'aekf': False, 'na_aekf': False, 'ekf': False}
                
                for method, x, y in pos_matches:
                    method_lower = method.lower()
                    if method_lower in self.data_storage.positions:
                        try:
                            self.data_storage.positions[method_lower]['x'].append(float(x))
                            self.data_storage.positions[method_lower]['y'].append(float(y))
                            self.data_storage.positions[method_lower]['z'].append(0.0)
                            methods_found[method_lower] = True
                        except ValueError:
                            pass
                
                # Append None for methods not found
                for method, found in methods_found.items():
                    if not found:
                        self.data_storage.positions[method]['x'].append(None)
                        self.data_storage.positions[method]['y'].append(None)
                        self.data_storage.positions[method]['z'].append(None)
                
                # Extract anchor data from part after "|"
                if '|' in clean_line:
                    anchor_part = clean_line.split('|', 1)[1]
                    anchor_matches = self.anchor_pattern.findall(anchor_part)
                    
                    current_anchor_ids = set()
                    for anchor_num, distance, nlos in anchor_matches:
                        # Convert A1 -> 0x1001, A2 -> 0x1002, etc.
                        anchor_id = f"0x100{anchor_num}"
                        current_anchor_ids.add(anchor_id)
                        
                        try:
                            dist_val = float(distance)
                            nlos_val = int(nlos)
                            self.data_storage.anchor_distances[anchor_id].append(dist_val)
                            self.data_storage.anchor_nlos[anchor_id].append(nlos_val)
                        except ValueError:
                            self.data_storage.anchor_distances[anchor_id].append(None)
                            self.data_storage.anchor_nlos[anchor_id].append(None)
                    
                    # Pad missing anchors with None
                    max_len = len(self.data_storage.timestamps)
                    for anchor_id in self.data_storage.anchor_distances:
                        if anchor_id not in current_anchor_ids:
                            self.data_storage.anchor_distances[anchor_id].append(None)
                            self.data_storage.anchor_nlos[anchor_id].append(None)
                        elif len(self.data_storage.anchor_distances[anchor_id]) < max_len:
                            self.data_storage.anchor_distances[anchor_id].append(None)
                            self.data_storage.anchor_nlos[anchor_id].append(None)
            
            # Notify callbacks
            for callback in self.callbacks:
                try:
                    callback()
                except Exception as e:
                    print(f"Error in callback: {e}", file=sys.stderr)
            
            return True
            
        except Exception as e:
            print(f"Error parsing anchor data: {e}", file=sys.stderr)
            return False
    
    def _parse_tag_line(self, line: str) -> bool:
        """
        Parse JSON line (Tag mode) and store data.
        
        Args:
            line: JSON string to parse
            
        Returns:
            True if parsing was successful, False otherwise
        """
        try:
            # Strip ANSI color codes before parsing JSON
            clean_line = self._strip_ansi_codes(line)
            data = json.loads(clean_line)
            
            # Extract timestamp or use time_step as index
            timestamp = data.get('timestamp', len(self.data_storage.timestamps))
            time_step = data.get('time_step', len(self.data_storage.time_steps))
            
            with self.data_storage.lock:
                self.data_storage.timestamps.append(timestamp)
                self.data_storage.time_steps.append(time_step)
                
                # Extract anchor distances
                self._extract_anchor_distances(data)
                
                # Extract position
                self._extract_position(data)
                
                # Extract energy data
                self._extract_energy(data)
            
            # Notify callbacks
            for callback in self.callbacks:
                try:
                    callback()
                except Exception as e:
                    print(f"Error in callback: {e}", file=sys.stderr)
            
            return True
                
        except json.JSONDecodeError:
            # Not JSON, ignore
            return False
        except Exception as e:
            print(f"Error parsing data: {e}", file=sys.stderr)
            return False
    
    def _extract_anchor_distances(self, data: Dict[str, Any]):
        """Extract anchor distance and NLOS data from JSON."""
        current_anchor_ids = set()
        
        if 'anchors' in data:
            for anchor in data['anchors']:
                anchor_id = anchor.get('id', 'unknown')
                current_anchor_ids.add(anchor_id)
                distance = anchor.get('distance', 0.0)
                # Get NLOS state (handle potential boolean or string values)
                raw_nlos = anchor.get('nlos', anchor.get('nlos_state', 0))
                try:
                    nlos_state = int(raw_nlos)
                except (ValueError, TypeError):
                    nlos_state = 1 if raw_nlos is True or str(raw_nlos).lower() == 'true' else 0
                
                if anchor.get('valid', False):
                    self.data_storage.anchor_distances[anchor_id].append(distance)
                    self.data_storage.anchor_nlos[anchor_id].append(nlos_state)
                    if nlos_state == 1:
                        print(f"DEBUG: NLOS detected for Anchor {anchor_id}")
                else:
                    self.data_storage.anchor_distances[anchor_id].append(None)
                    self.data_storage.anchor_nlos[anchor_id].append(None)
        
        # Ensure all known anchor lists have the same length
        # Pad with None if anchor not in current data
        max_len = len(self.data_storage.timestamps)
        for anchor_id in self.data_storage.anchor_distances:
            if anchor_id not in current_anchor_ids:
                # Anchor not in current data, pad with None
                self.data_storage.anchor_distances[anchor_id].append(None)
                self.data_storage.anchor_nlos[anchor_id].append(None)
            elif len(self.data_storage.anchor_distances[anchor_id]) < max_len:
                # Shouldn't happen, but ensure consistency
                self.data_storage.anchor_distances[anchor_id].append(None)
                self.data_storage.anchor_nlos[anchor_id].append(None)
    
    def _extract_position(self, data: Dict[str, Any]):
        """Extract position data from JSON.
        
        Handles both old format (dict) and new format (list of dicts with methods).
        Old format: {"position": {"x": 2.5, "y": 1.7, "z": 1.0, ...}}
        New format: {"position": [{"method": "aekf", "x": 2.5, "y": 1.7, "z": 1.0}, ...]}
        """
        # Initialize flags to track which methods were found
        methods_found = {'aekf': False, 'na_aekf': False}
        
        if 'position' in data and data['position'] is not None:
            pos_data = data['position']
            
            # Handle new list format
            if isinstance(pos_data, list):
                for pos in pos_data:
                    if not isinstance(pos, dict):
                        continue
                    method = pos.get('method', '')
                    if method in self.data_storage.positions:
                        self.data_storage.positions[method]['x'].append(pos.get('x', 0.0))
                        self.data_storage.positions[method]['y'].append(pos.get('y', 0.0))
                        self.data_storage.positions[method]['z'].append(pos.get('z', 0.0))
                        methods_found[method] = True
            
            # Handle old dict format (assume aekf method)
            elif isinstance(pos_data, dict):
                method = pos_data.get('method', 'aekf')
                if method in self.data_storage.positions:
                    self.data_storage.positions[method]['x'].append(pos_data.get('x', 0.0))
                    self.data_storage.positions[method]['y'].append(pos_data.get('y', 0.0))
                    self.data_storage.positions[method]['z'].append(pos_data.get('z', 0.0))
                    methods_found[method] = True
        
        # Append None for methods that were not found to keep arrays synchronized
        for method, found in methods_found.items():
            if not found:
                self.data_storage.positions[method]['x'].append(None)
                self.data_storage.positions[method]['y'].append(None)
                self.data_storage.positions[method]['z'].append(None)
    
    def _extract_energy(self, data: Dict[str, Any]):
        """Extract energy consumption data from JSON.
        
        Format: {"energy": {"aekf": {"time_us": 2000, "energy_uJ": 94.821, "voltage": 3.161}, ...}}
        """
        if 'energy' in data and data['energy'] is not None:
            energy_data = data['energy']
            
            if isinstance(energy_data, dict):
                for method, values in energy_data.items():
                    if method in self.data_storage.energy and isinstance(values, dict):
                        self.data_storage.energy[method]['time_us'] = values.get('time_us', 0)
                        self.data_storage.energy[method]['energy_uJ'] = values.get('energy_uJ', 0.0)
                        self.data_storage.energy[method]['voltage'] = values.get('voltage', 0.0)

