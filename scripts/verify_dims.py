import struct

def parse_header_dims(data):
    v1, v2, v3, v4 = struct.unpack(">hhhh", data[:8])
    return v1, v2, v3, v4

rf_files = ["ACTORS1.RF", "ACTORS2.RF", "ACTORS3.RF"]
in_dir = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/"
import os

for rf in rf_files:
    print(f"\n--- {rf} ---")
    with open(os.path.join(in_dir, rf), "rb") as f:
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
                for r in range(min(num_res_minus_1 + 1, 3)):
                    res_id, name_off, attrs, dhi, dlo = struct.unpack_from(">hHBBH", res_map, ref_start + r * 12)
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack(">I", f.read(4))[0]
                    data = f.read(res_len)
                    
                    v1, v2, v3, v4 = struct.unpack(">hhhh", data[:8])
                    print(f"Res {res_id}: v1(Y-off)={v1}, v2(X-off)={v2}, v3(H)={v3}, v4(W)={v4}")
