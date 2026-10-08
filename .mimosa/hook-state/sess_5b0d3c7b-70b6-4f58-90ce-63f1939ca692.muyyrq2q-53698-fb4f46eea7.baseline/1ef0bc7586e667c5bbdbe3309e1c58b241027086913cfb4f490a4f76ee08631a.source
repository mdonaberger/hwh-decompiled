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
        if t_code == b'Im08':
            ref_start = type_list_offset + ref_list_offset
            for r in range(num_res_minus_1 + 1):
                res_id, name_offset, attrs, dhi, dlo = struct.unpack_from('>hHBBH', res_map, ref_start + r*12)
                if res_id == 128:
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack('>I', f.read(4))[0]
                    data = f.read(res_len)
                    
                    top, left, bottom, right = struct.unpack('>hhhh', data[:8])
                    h = bottom - top
                    w = right - left
                    
                    # Look at bytes 44..44 + h*2
                    line_lengths = struct.unpack(f'>{h}H', data[44:44+h*2])
                    print(f"First 10 line lengths: {line_lengths[:10]}")
                    print(f"Sum of line lengths: {sum(line_lengths)}")
                    print(f"Total remaining data after line lengths: {len(data) - 44 - h*2}")
            break
