"""RTT data reader thread."""
import sys
import threading
from rtt_client import SeggerRTTClient
from data_parser import DataParser


class RTTReader:
    """Thread for reading RTT data."""
    
    def __init__(self, data_parser: DataParser, user_input_sent: bool = False, jlink_sn: int = None):
        self.data_parser = data_parser
        self.user_input_sent = user_input_sent
        self.jlink_sn = jlink_sn
        self.running = False
        self.thread = None
    
    def start(self):
        """Start the RTT reader thread."""
        if self.thread is None or not self.thread.is_alive():
            self.running = True
            self.thread = threading.Thread(target=self._read_loop, daemon=True)
            self.thread.start()
    
    def stop(self):
        """Stop the RTT reader thread."""
        self.running = False
        if self.thread:
            self.thread.join(timeout=1.0)
    
    def _read_loop(self):
        """Main loop for reading RTT data."""
        try:
            with SeggerRTTClient(jlink_sn=self.jlink_sn) as client:
                # Use read_lines() to get complete lines instead of fragments
                # This ensures console output and plot data are synchronized
                for line in client.read_lines():
                    if not self.running:
                        break
                    
                    # Print complete line with newline
                    print(line)
                    
                    # Parse JSON and store data
                    if line.strip():
                        self.data_parser.parse_and_store(line.strip())
                    
                    if not self.user_input_sent:
                        # Tab on Nordic RTT CLI shows available commands
                        client.write_line(b"\t")
                        self.user_input_sent = True
        except KeyboardInterrupt:
            print("\nUser requested keyboard interrupt")
        except Exception as e:
            print(f"Error in RTT client: {e}", file=sys.stderr)

