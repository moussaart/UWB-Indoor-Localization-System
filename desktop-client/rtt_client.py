"""SEGGER RTT Client for connecting to J-Link RTT server."""
import re
import sys
import time
import typing
import warnings
import telnetlib
import subprocess
import os

__author__ = "Bojan Potočnik"


class SeggerRTTClient:
    """Client for connecting to SEGGER J-Link RTT server via Telnet."""
    
    def __init__(self, host: str = "localhost", port: int = 19021, jlink_sn: int = None):
        self.telnet = telnetlib.Telnet(timeout=1)  # type: telnetlib.Telnet
        self.host = host
        self.port = port
        self.jlink_sn = jlink_sn
        self._opened = False
        self.jlink = None
        self.jlink_process = None
        self.JLinkException = None
        # Try to import PyLink if available
        try:
            import pylink
            self.jlink = pylink.JLink()
            self.JLinkException = pylink.JLinkException
        except ImportError:
            self.jlink = None
            self.JLinkException = None

    # noinspection SpellCheckingInspection
    def open(self, parse_jlink_info: bool = True, device: str = "NRF52840_XXAA", 
             interface: str = "SWD", speed: int = 50000, jlink_sn: int = None,
             auto_launch_jlink: bool = True):
        """Connect to the JLink host."""
        if jlink_sn is None:
            jlink_sn = self.jlink_sn
        try:
            # Try to connect via PyLink if available
            if self.jlink is not None:
                if jlink_sn is None:
                    # Auto-detect connected emulators
                    try:
                        emulators = self.jlink.connected_emulators()
                        if emulators:
                            jlink_sn = emulators[0].SerialNumber
                            print(f"Auto-selected J-Link with S/N: {jlink_sn}")
                        else:
                            print("No J-Link emulators found via PyLink.")
                    except Exception as e:
                        print(f"Error listing emulators: {e}")

                if jlink_sn is not None:
                    self.jlink.open(jlink_sn)
                    self.jlink.connect(device)
            
            # Automatically launch JLink Commander if not already running
            if auto_launch_jlink:
                self._launch_jlink_commander(device, interface, speed)
            
            # Wait a bit for JLink Commander to start
            if auto_launch_jlink:
                time.sleep(2)
            
            # Connect via telnet
            self.telnet.open(self.host, self.port)
            
            # Reset the device after connection
            try:
                self.jlink.restart(jlink_sn)
                time.sleep(0.1)  # Give the device time to process the reset command
                print("==========Device reset==========")
            except Exception as e:
                print(f"\x1B[33;1mWarning: Could not send reset command: {e}\x1B[0m", flush=True)
            
        except ConnectionRefusedError:
            raise ConnectionRefusedError(
                f"Could not connect to {self.host}:{self.port}."
                " Are you sure that the JLink is running?"
                " You can run it with 'JLink -Device <DEVICE> -If <IF> -AutoConnect 1 -Speed <kHz>'"
                ", e.g. 'JLink --Device NRF52840_xxAA -If SWD -AutoConnect 1 -Speed 50000'"
            )
        except Exception as e:
            # Check if it's a JLinkException from PyLink
            if self.JLinkException is not None and isinstance(e, self.JLinkException):
                raise self.JLinkException(
                    f"Could not connect to {self.host}:{self.port}."
                    " Verify the serial number (S/N) given as parameter."
                    " If an other connection to JLink is running (e.g. JLink Commander or JLink executable),"
                    " try to close this connection and restart"
                )
            # Check if it's any JLink-related exception
            elif "JLink" in str(type(e).__name__) or "pylink" in str(type(e).__name__).lower():
                raise type(e)(
                    f"Could not connect to {self.host}:{self.port}."
                    " Verify the serial number (S/N) given as parameter."
                    " If an other connection to JLink is running (e.g. JLink Commander or JLink executable),"
                    " try to close this connection and restart"
                )
            else:
                raise
        self._opened = True

        # Bold/Bright green
        msg = "\x1B[32;1m" + f"{type(self).__name__} connected to {self.telnet.host}:{self.telnet.port}"
        if parse_jlink_info:
            # Wait for JLink information to be printed.
            # self.telnet.expect() could be used, but it throws error
            # `TypeError: cannot use a string pattern on a bytes-like object` because it executes
            # `m = list[i].search(self.cookedq)` where `self.cookedq` is bytes, not str.
            # Manual matching is done instead.
            # 3 newline characters are required for RegEx below to match.
            data = b''.join(self.telnet.read_until(b'\n', 0.1) for _ in range(3))
            match = re.match(r"SEGGER J-Link (V[\w.]+) - Real time terminal output\r?\n"
                             r"SEGGER J-Link ([\w .]+), SN=([\d]+)\r?\n"
                             r"Process: ([\w.\-]+)\r?\n", data.decode('utf-8')) if data else None
            if match:
                data = data[match.span()[1]:]  # Leave only the unused data in the buffer.
                # Bold/Bright blue
                msg += "\x1B[34;1m" + f" ('{match[3]}' {match[1]} using {match[2]} (SN {match[3]}))"
            # Put unrecognized/unused data back in the buffer (in front of any new data received in meantime).
            self.telnet.cookedq = data + self.telnet.cookedq
        print(msg + "\x1B[0m", flush=True)

    def _launch_jlink_commander(self, device: str, interface: str, speed: int):
        """Launch JLink Commander automatically."""
        # Check if JLink Commander is already running by trying to connect
        try:
            test_telnet = telnetlib.Telnet(self.host, self.port, timeout=0.5)
            test_telnet.close()
            # Already running, no need to launch
            return
        except (ConnectionRefusedError, OSError):
            # Not running, need to launch
            pass
        
        # Determine JLink executable name based on OS
        if os.name == 'nt':
            jlink_exe = "JLink.exe"
        else:
            jlink_exe = "JLink"
        
        # Build the command
        cmd = [
            jlink_exe,
            "-Device", device,
            "-If", interface,
            "-AutoConnect", "1",
            "-Speed", str(speed)
        ]
        
        try:
            # Launch JLink Commander in background
            if os.name == 'nt':
                # On Windows, use CREATE_NO_WINDOW to hide console window
                self.jlink_process = subprocess.Popen(
                    cmd,
                    creationflags=subprocess.CREATE_NO_WINDOW,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL
                )
            else:
                # On Unix, redirect output
                self.jlink_process = subprocess.Popen(
                    cmd,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL
                )
            print(f"\x1B[33;1mLaunched JLink Commander: {' '.join(cmd)}\x1B[0m", flush=True)
        except FileNotFoundError:
            print(f"\x1B[33;1mWarning: JLink executable not found. Please run JLink Commander manually:\x1B[0m", flush=True)
            print(f"\x1B[33;1m{' '.join(cmd)}\x1B[0m", flush=True)
        except Exception as e:
            print(f"\x1B[33;1mWarning: Could not launch JLink Commander automatically: {e}\x1B[0m", flush=True)
            print(f"\x1B[33;1mPlease run JLink Commander manually: {' '.join(cmd)}\x1B[0m", flush=True)
    
    def close(self):
        """Close the connection, if opened."""
        if self._opened:
            self.telnet.close()
            self._opened = False
            # Bold/Bright magenta
            print("\x1B[35;1m"
                  f"Connection to {self.telnet.host}:{self.telnet.port} closed."
                  "\x1B[0m", flush=True)
        
        # Close PyLink connection if opened
        if self.jlink is not None:
            try:
                self.jlink.close()
            except:
                pass
        
        # Terminate JLink Commander process if we launched it
        if self.jlink_process is not None:
            try:
                self.jlink_process.terminate()
                self.jlink_process.wait(timeout=2)
            except:
                try:
                    self.jlink_process.kill()
                except:
                    pass

    def __enter__(self):
        self.open()
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.close()

    def read_blocking(self) -> str:
        """Read any available data and return it as-is."""
        while True:
            try:
                rx_data = self.telnet.read_very_eager()
            except ConnectionResetError:
                # Bold red
                print("\x1B[31;1m"
                      f"{type(self).__name__} disconnected from {self.host}:{self.port}."
                      "\x1B[0m")
                self.close()
                return "\x00"
            if rx_data:
                break
            time.sleep(0.01)
        try:
            return rx_data.decode('utf-8')
        except UnicodeDecodeError as e:
            print(f"While decoding {rx_data}: {e}", file=sys.stderr)
            return rx_data.decode('utf-8', errors='replace')

    def read_lines(self) -> typing.Iterator[str]:
        """Read line by line and strip all newline characters (\r\n) at the end."""
        while self.connected:
            # Wait for new line indefinitely, remove newline characters at the end and convert it to string.
            # Only wait for \n as some code uses \r\n as newline and other only \n.
            rx_data = ""
            while "\n" not in rx_data:
                rx_data += self.read_blocking()
            # Multiple lines can be received.
            for line in rx_data.split("\n"):
                yield line.strip("\r\n")

    def write_line(self, buffer: typing.Union[bytes, str]) -> None:
        """Write a line to the RTT server."""
        if isinstance(buffer, str):
            buffer = buffer.encode('ascii')
        self.telnet.write(buffer + b"\n")

    def __iter__(self) -> typing.Iterator[str]:
        """Read (undetermined) fragments of received data and return it as-is."""
        while self.connected:
            yield self.read_blocking()

    def __del__(self):
        self.close()

    @property
    def connected(self) -> bool:
        """Check if the client is connected."""
        return self.telnet.sock and (not self.telnet.eof) and (self.telnet.get_socket().fileno() != -1)

    def __bool__(self) -> bool:
        return self.connected


class SeggerRTTListener(SeggerRTTClient):
    """Class for backward compatibility of the @ref SeggerRTTClient."""

    def __init__(self, host: str = "localhost", port: int = 19021):
        warnings.warn(f"{type(self).__name__} is deprecated - use {SeggerRTTClient.__name__} instead.")
        super().__init__(host, port)

