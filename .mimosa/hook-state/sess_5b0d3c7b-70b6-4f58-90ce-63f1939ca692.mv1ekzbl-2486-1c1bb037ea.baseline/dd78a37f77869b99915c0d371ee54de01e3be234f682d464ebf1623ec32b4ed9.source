import struct
import glob
import os

files = glob.glob('/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/*.RF')
for rf_path in files:
    with open(rf_path, 'rb') as f:
        header = f.read(256)
        data_offset, map_offset, data_length, map_length = struct.unpack_from('>IIII', header, 0)
        if map_offset == 0 or map_length == 0: continue
        f.seek(map_offset)
        res_map = f.read(map_length)
        if len(res_map) < 28: continue
        type_list_offset, name_list_offset = struct.unpack_from('>HH', res_map, 24)
        num_types = struct.unpack_from('>H', res_map, type_list_offset)[0] + 1
        type_start = type_list_offset + 2
        for i in range(num_types):
            try:
                t_code, num_res_minus_1, ref_list_offset = struct.unpack_from('>4sHH', res_map, type_start + i * 8)
                code = t_code.decode('ascii', 'ignore')
                if code == 'snd ':
                    print(f"Found snd in {rf_path}")
                    ref_start = type_list_offset + ref_list_offset
                    res_id, name_offset, attrs, data_off_high, data_off_low = struct.unpack_from('>hHBBH', res_map, ref_start)
                    res_data_offset = (data_off_high << 16) | data_off_low
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack('>I', f.read(4))[0]
                    res_data = f.read(min(res_len, 256))
                    print(f"Res ID: {res_id}, Length: {res_len}")
                    print(f"Data hex (first 64 bytes): {res_data[:64].hex()}")
                    exit(0)
            except Exception:
                pass
