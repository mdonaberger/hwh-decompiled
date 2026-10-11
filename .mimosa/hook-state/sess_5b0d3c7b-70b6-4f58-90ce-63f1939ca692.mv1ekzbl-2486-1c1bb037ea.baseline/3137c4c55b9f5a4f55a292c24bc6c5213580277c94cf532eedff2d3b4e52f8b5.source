import struct

def count_region_pixels(c2_data):
    i = 0
    total_pixels = 0
    active_spans = [] # QuickDraw Regions are XOR-based: each row contains the *changes* from the previous row
    
    # Wait, QuickDraw Regions use XOR. Let's trace it properly.
    while i < len(c2_data):
        y = struct.unpack("<h", c2_data[i:i+2])[0]
        if y == 32767:
            break
        i += 2
        xs = []
        while True:
            x = struct.unpack("<h", c2_data[i:i+2])[0]
            i += 2
            if x == 32767:
                break
            xs.append(x)
        # In actual QD regions, the x values XOR with the previous row's active spans.
        # But wait, looking at the data:
        # Row 0: [32, 41]
        # Row 1: [31, 32, 41, 42]
        # If it's XOR:
        # Row 0 active: [32, 41)
        # Row 1 XOR [31, 32, 41, 42]:
        # [32, 41) XOR [31, 32) XOR [41, 42) = [31, 42)!
        # Let's print the actual XORed spans.
        new_active = set(active_spans)
        for x in xs:
            if x in new_active:
                new_active.remove(x)
            else:
                new_active.add(x)
        active_spans = sorted(list(new_active))
        
        # Calculate pixels
        row_pixels = 0
        for j in range(0, len(active_spans), 2):
            row_pixels += active_spans[j+1] - active_spans[j]
        total_pixels += row_pixels
        print(f"Y={y}: Spans {active_spans} -> {row_pixels} px")
    return total_pixels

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
            res_id, name_off, attrs, dhi, dlo = struct.unpack_from(">hHBBH", res_map, ref_start)
            res_data_offset = (dhi << 16) | dlo
            f.seek(data_offset + res_data_offset)
            res_len = struct.unpack(">I", f.read(4))[0]
            data = f.read(res_len)
            c2_off = struct.unpack("<I", data[36:40])[0]
            c2_size = struct.unpack("<I", data[40:44])[0]
            c1_size = struct.unpack("<I", data[32:36])[0]
            
            px = count_region_pixels(data[c2_off:c2_off+c2_size])
            print(f"Total foreground pixels: {px}")
            print(f"C1 size: {c1_size}")
            exit()
