import sys
import struct

def parse_ne():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        f.seek(0x3c)
        ne_offset = struct.unpack('<I', f.read(4))[0]
        
        f.seek(ne_offset)
        magic = f.read(2)
        if magic != b'NE':
            print("Not NE")
            return
            
        f.seek(ne_offset + 0x22)
        cseg = struct.unpack('<H', f.read(2))[0]
        
        f.seek(ne_offset + 0x2c)
        seg_table_offset = ne_offset + struct.unpack('<H', f.read(2))[0]
        
        print(f"Segments: {cseg}")
        
        for i in range(cseg):
            f.seek(seg_table_offset + i * 8)
            sector, length, flags, min_alloc = struct.unpack('<HHHH', f.read(8))
            file_offset = sector * 16 # usually shifted by align shift, let's check
            print(f"Seg {i+1}: file_offset={file_offset:x}, length={length:x}")
            
parse_ne()
