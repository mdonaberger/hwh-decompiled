import sys

with open('iso_extract/MAIN16.DLL', 'rb') as f:
    f.seek(0x3ba37 - 8)
    data = f.read(32)
    print(" ".join(f"{b:02x}" for b in data))

