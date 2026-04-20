import struct

headers = [
    # ACTORS1 Res 1101
    bytes.fromhex("000f004c01320082000001012c0000002c0b000000003201820043002c000000e22700000e280000220b0000"),
    # ACTORS1 Res 1103
    bytes.fromhex("000c0048013a008a000001012c0000004c08000000003a018a00f0eb2c000000e9090000150a000042080000"),
    # ACTORS2 Res 11201
    bytes.fromhex("000a000900e8006b000001012c000000640600000000e8006b00fdf82c00000027150000531500005a060000"),
    # ACTORS2 Res 11851
    bytes.fromhex("0002003400a4004c000001012c000000e00600000000a4004c00fe002c0000000412000030120000d6060000"),
    # ACTORS3 Res 16003
    bytes.fromhex("00bd00810035004a000001012c000000f8000000000035004a00fbad2c000000ba050000e6050000ee000000"),
]

for h in headers:
    top, left, bottom, right = struct.unpack(">hhhh", h[0:8])
    w = right - left
    h_len = bottom - top
    
    fields_le = struct.unpack("<" + "I"*9, h[8:44])
    fields_be = struct.unpack(">" + "I"*9, h[8:44])
    fields_shorts_be = struct.unpack(">" + "H"*18, h[8:44])
    fields_shorts_le = struct.unpack("<" + "H"*18, h[8:44])
    
    print(f"Bounds BE: {top, left, bottom, right} (w={w}, h={h_len})")
    print(f" 8-43 (LE uint32): {fields_le}")
    # print(f" 8-43 (BE uint32): {fields_be}")
    print(f" 8-43 (LE uint16): {fields_shorts_le}")
    print(f" 8-43 (BE uint16): {fields_shorts_le}")
    print()
