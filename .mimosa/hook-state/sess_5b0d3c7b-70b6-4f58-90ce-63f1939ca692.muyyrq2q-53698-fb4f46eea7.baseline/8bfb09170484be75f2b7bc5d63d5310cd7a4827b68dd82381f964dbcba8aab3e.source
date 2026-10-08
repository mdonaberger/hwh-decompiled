import struct

with open('/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/UNMAIN.RF', 'rb') as f:
    header = f.read(256)
    data_offset, map_offset, data_length, map_length = struct.unpack_from('>IIII', header, 0)
    f.seek(map_offset)
    res_map = f.read(map_length)
    type_list_offset, name_list_offset = struct.unpack_from('>HH', res_map, 24)
    num_types = struct.unpack_from('>H', res_map, type_list_offset)[0] + 1
    type_start = type_list_offset + 2
    for i in range(num_types):
        t_code, num_res_minus_1, ref_list_offset = struct.unpack_from('>4sHH', res_map, type_start + i * 8)
        if t_code in (b'clut', b'pltt'):
            ref_start = type_list_offset + ref_list_offset
            for r in range(num_res_minus_1 + 1):
                res_id, name_offset, attrs, dhi, dlo = struct.unpack_from('>hHBBH', res_map, ref_start + r*12)
                if res_id == 999:
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack('>I', f.read(4))[0]
                    data = f.read(res_len)
                    
                    seed, flags, count_minus_1 = struct.unpack('>IHH', data[:8])
                    print(f"Palette ID 999: type {t_code}, count: {count_minus_1 + 1}")
                    
                    palette = []
                    for c in range(count_minus_1 + 1):
                        idx, red, green, blue = struct.unpack('>HHHH', data[8 + c*8 : 16 + c*8])
                        palette.append((red>>8, green>>8, blue>>8))
                    
                    print(f"First 5 colors: {palette[:5]}")
                    print(f"Last 5 colors: {palette[-5:]}")
            break
