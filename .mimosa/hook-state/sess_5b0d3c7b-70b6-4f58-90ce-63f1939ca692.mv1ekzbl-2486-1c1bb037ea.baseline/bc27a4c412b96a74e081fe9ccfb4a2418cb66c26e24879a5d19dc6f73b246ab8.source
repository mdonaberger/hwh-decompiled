import struct
import glob

def dump_all_im08():
    for rf_path in glob.glob('/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/*.RF'):
        with open(rf_path, 'rb') as f:
            header = f.read(256)
            data_offset, map_offset, data_length, map_length = struct.unpack_from('>IIII', header, 0)
            if map_offset == 0: continue
            f.seek(map_offset)
            res_map = f.read(map_length)
            if len(res_map) < 28: continue
            type_list_offset, name_list_offset = struct.unpack_from('>HH', res_map, 24)
            num_types = struct.unpack_from('>H', res_map, type_list_offset)[0] + 1
            type_start = type_list_offset + 2
            for i in range(num_types):
                t_code, num_res_minus_1, ref_list_offset = struct.unpack_from('>4sHH', res_map, type_start + i * 8)
                if t_code == b'Im08':
                    ref_start = type_list_offset + ref_list_offset
                    for r in range(num_res_minus_1 + 1):
                        res_id, name_off, attrs, dhi, dlo = struct.unpack_from('>hHBBH', res_map, ref_start + r * 12)
                        res_data_offset = (dhi << 16) | dlo
                        f.seek(data_offset + res_data_offset)
                        res_len = struct.unpack('>I', f.read(4))[0]
                        data = f.read(min(res_len, 32))
                        print(f"{rf_path.split('/')[-1]} ID={res_id} len={res_len} hex={data.hex()}")
                    break

dump_all_im08()
