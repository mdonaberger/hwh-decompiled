from PIL import Image
import struct

def decompress_packbits(data):
    out = bytearray()
    i = 0
    while i < len(data):
        flag = data[i]
        i += 1
        if flag < 128:
            length = flag + 1
            if i + length > len(data): break
            out.extend(data[i : i + length])
            i += length
        elif flag > 128:
            length = 257 - flag
            if i >= len(data): break
            out.extend([data[i]] * length)
            i += 1
    return out

rf_path = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/ACTORS1.RF"
with open(rf_path, "rb") as f:
    header = f.read(256)
    data_offset, map_offset, data_length, map_length = struct.unpack_from(">IIII", header, 0)
    f.seek(map_offset)
    res_map = f.read(map_length)
    type_list_offset, name_list_offset = struct.unpack_from(">HH", res_map, 24)
    num_types = struct.unpack_from(">H", res_map, type_list_offset)[0] + 1
    type_start = type_list_offset + 2

    for i in range(num_types):
        t_code, num_res_minus_1, ref_list_offset = struct.unpack_from(">4sHH", res_map, type_start + i * 8)
        if t_code.decode("ascii", "ignore") == "Im08":
            ref_start = type_list_offset + ref_list_offset
            for r in range(1):
                res_id, name_off, attrs, dhi, dlo = struct.unpack_from(">hHBBH", res_map, ref_start + r * 12)
                res_data_offset = (dhi << 16) | dlo
                f.seek(data_offset + res_data_offset)
                res_len = struct.unpack(">I", f.read(4))[0]
                data = f.read(res_len)
                
                v1, v2, h, w = struct.unpack(">hhhh", data[:8])
                c1_size = struct.unpack("<I", data[32:36])[0]
                c1_off = struct.unpack("<I", data[12:16])[0]
                
                raw_pixels = decompress_packbits(data[c1_off:c1_off+c1_size])
                
                rb = (w + 3) & ~3
                
                # strip padding
                clean_pixels = bytearray()
                for y in range(h):
                    start = y * rb
                    clean_pixels.extend(raw_pixels[start:start+w])
                    
                print(f"Res {res_id}: w={w}, h={h}, rb={rb}, len={len(clean_pixels)}")
