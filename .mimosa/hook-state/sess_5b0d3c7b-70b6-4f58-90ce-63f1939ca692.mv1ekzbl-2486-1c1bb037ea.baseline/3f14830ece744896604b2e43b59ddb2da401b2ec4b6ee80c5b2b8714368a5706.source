import struct

def parse_region(c2_data, max_rows=10):
    i = 0
    rows = 0
    while i < len(c2_data) and rows < max_rows:
        y = struct.unpack("<h", c2_data[i:i+2])[0]
        if y == 32767:
            print("End of region.")
            break
        i += 2
        xs = []
        while True:
            x = struct.unpack("<h", c2_data[i:i+2])[0]
            i += 2
            if x == 32767:
                break
            xs.append(x)
        print(f"Row {y}: pairs {xs}")
        rows += 1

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
        t_name = t_code.decode("ascii", "ignore")
        ref_start = type_list_offset + ref_list_offset
        if t_name == "Im08":
            for r in range(num_res_minus_1 + 1):
                res_id, name_off, attrs, dhi, dlo = struct.unpack_from(">hHBBH", res_map, ref_start + r * 12)
                if res_id == 1101:
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack(">I", f.read(4))[0]
                    data = f.read(res_len)
                    c2_off = struct.unpack("<I", data[36:40])[0]
                    c2_size = struct.unpack("<I", data[40:44])[0]
                    parse_region(data[c2_off:c2_off+c2_size], 20)
                    exit()
