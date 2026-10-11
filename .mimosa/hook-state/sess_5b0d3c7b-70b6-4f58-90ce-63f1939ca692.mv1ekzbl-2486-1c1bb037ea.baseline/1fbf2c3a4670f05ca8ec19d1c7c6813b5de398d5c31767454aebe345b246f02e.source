import struct
import glob
import os

def dump_headers(rf_path, max_images=3):
    print(f"\n--- {os.path.basename(rf_path)} ---")
    with open(rf_path, "rb") as f:
        header = f.read(256)
        if len(header) < 256:
            return
        data_offset, map_offset, data_length, map_length = struct.unpack_from(">IIII", header, 0)
        if map_offset == 0:
            return
        f.seek(map_offset)
        res_map = f.read(map_length)
        if len(res_map) < 28:
            return
        type_list_offset, name_list_offset = struct.unpack_from(">HH", res_map, 24)
        num_types = struct.unpack_from(">H", res_map, type_list_offset)[0] + 1
        type_start = type_list_offset + 2

        img_count = 0
        for i in range(num_types):
            t_code, num_res_minus_1, ref_list_offset = struct.unpack_from(">4sHH", res_map, type_start + i * 8)
            t_name = t_code.decode("ascii", "ignore")
            ref_start = type_list_offset + ref_list_offset

            for r in range(num_res_minus_1 + 1):
                res_id, name_off, attrs, dhi, dlo = struct.unpack_from(">hHBBH", res_map, ref_start + r * 12)
                if t_name == "Im08":
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    try:
                        res_len = struct.unpack(">I", f.read(4))[0]
                        data = f.read(res_len)
                    except:
                        continue

                    if len(data) < 44:
                        continue
                    
                    header_hex = data[:44].hex()
                    top, left, bottom, right = struct.unpack(">hhhh", data[:8])
                    w = right - left
                    h = bottom - top
                    
                    print(f"Res {res_id} | Size {res_len:6d} | Bounds: {top, left, bottom, right} (w={w}, h={h})")
                    print(f"Header: {header_hex}")
                    print(f"Data start (next 16 bytes): {data[44:60].hex()}")
                    
                    img_count += 1
                    if img_count >= max_images:
                        return

in_dir = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/"
rf_files = sorted(glob.glob(os.path.join(in_dir, "*.RF")))
for rf in rf_files[:5]:  # Just look at first 5 files
    dump_headers(rf)
