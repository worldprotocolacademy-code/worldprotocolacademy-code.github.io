"""Command-line synthetic packet generator, never public source or actual news."""
import sys
from test_wpa_daily_conductor import packet, c
sys.stdout.buffer.write(c.bytes_json(packet()))
