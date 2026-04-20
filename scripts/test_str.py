import struct
import glob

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
        if t_code == b'STR#':
            ref_start = type_list_offset + ref_list_offset
            for r in range(num_res_minus_1 + 1):
                res_id, name_offset, attrs, dhi, dlo = struct.unpack_from('>hHBBH', res_map, ref_start + r*12)
                res_data_offset = (dhi << 16) | dlo
                f.seek(data_offset + res_data_offset)
                res_len = struct.unpack('>I', f.read(4))[0]
                data = f.read(res_len)
                
                num_strings = struct.unpack('>H', data[:2])[0]
                print(f"STR# ID {res_id}: {num_strings} strings")
                offset = 2
                for s in range(min(num_strings, 5)):
                    if offset >= len(data): break
                    slen = data[offset]
                    sdata = data[offset+1:offset+1+slen].decode('mac_roman')
                    print(f"  {s}: {sdata}")
                    offset += 1 + slen
            break
