import sys
import struct

def parse_ne():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        f.seek(0x3c)
        ne_offset = struct.unpack('<I', f.read(4))[0]
        
        f.seek(ne_offset + 0x32)
        align_shift = struct.unpack('<H', f.read(2))[0]
        
        f.seek(ne_offset + 0x22)
        cseg = struct.unpack('<H', f.read(2))[0]
        
        f.seek(ne_offset + 0x2c)
        seg_table_offset = ne_offset + struct.unpack('<H', f.read(2))[0]
        
        print(f"Segments: {cseg}, align: {align_shift}")
        
        for i in range(cseg):
            f.seek(seg_table_offset + i * 8)
            sector, length, flags, min_alloc = struct.unpack('<HHHH', f.read(8))
            file_offset = sector << align_shift
            print(f"Seg {i+1}: file_offset={file_offset:x}, length={length:x}")
            if file_offset <= 0x4bc5c and (file_offset + length) > 0x4bc5c:
                print(f"*** 0x4bc5c is in Seg {i+1} at offset {0x4bc5c - file_offset:x} ***")

parse_ne()
