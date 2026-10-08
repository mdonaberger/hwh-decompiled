import sys
with open('iso_extract/MAIN16.DLL', 'rb') as f:
    f.seek(0x4b800)
    data = f.read(0x1000)
    for i in range(len(data) - 4):
        if data[i:i+4] == b'Im08':
            print(f"Found Im08 at {hex(0x4b800 + i)}")
