import struct
import glob
import os

def analyze_im08(rf_path):
    print(f"\n--- {os.path.basename(rf_path)} ---")
    with open(rf_path, "rb") as f:
        header = f.read(256)
        if len(header) < 256: return
        data_offset, map_offset, data_length, map_length = struct.unpack_from(">IIII", header, 0)
        f.seek(map_offset)
        res_map = f.read(map_length)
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
                    res_len = struct.unpack(">I", f.read(4))[0]
                    data = f.read(res_len)

                    if len(data) < 44: continue
                    
                    top, left, bottom, right = struct.unpack(">hhhh", data[:8])
                    w = right - left
                    h = bottom - top
                    
                    c1_off = struct.unpack("<I", data[12:16])[0]
                    c2_off = struct.unpack("<I", data[36:40])[0]
                    c1_size = struct.unpack("<I", data[32:36])[0]
                    c2_size = struct.unpack("<I", data[40:44])[0]
                    
                    print(f"Res {res_id} | {w}x{h} ({w*h} px) | C1: {c1_off} ({c1_size}) | C2: {c2_off} ({c2_size})")
                    
                    # Print first few bytes of C1 and C2
                    c1_data = data[c1_off : c1_off + c1_size]
                    c2_data = data[c2_off : c2_off + c2_size]
                    print(f"  C1 starts: {c1_data[:16].hex()}")
                    print(f"  C2 starts: {c2_data[:16].hex()}")
                    
                    img_count += 1
                    if img_count >= 3: return

rf_files = sorted(glob.glob(os.path.join("/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/", "*.RF")))
for rf in rf_files[:2]:
    analyze_im08(rf)
