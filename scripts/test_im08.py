import struct
import glob

def dump_im08(data):
    # Im08 header
    print(f"Total size: {len(data)}")
    flags1, left, top, right, bottom = struct.unpack('>HHHHH', data[:10])
    print(f"flags1={flags1}, rect=({left}, {top}, {right}, {bottom})")
    version, depth = struct.unpack('>BB', data[10:12])
    print(f"version={version}, depth={depth}")
    flags2, rowBytes = struct.unpack('>II', data[12:20])
    print(f"flags2={hex(flags2)}, rowBytes={hex(rowBytes)}")
    
    # Check width/height vs rowBytes and data size
    w = right - left
    h = bottom - top
    print(f"w={w}, h={h}, expected_pixels={w*h}")
    print(f"Data remaining after 20 bytes: {len(data) - 20}")
    
    if len(data) > 20:
        print(f"Hex of next 32 bytes: {data[20:52].hex()}")

rf_path = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/UNMAIN.RF'
with open(rf_path, 'rb') as f:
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
            res_id, name_offset, attrs, data_off_high, data_off_low = struct.unpack_from('>hHBBH', res_map, ref_start)
            res_data_offset = (data_off_high << 16) | data_off_low
            f.seek(data_offset + res_data_offset)
            res_len = struct.unpack('>I', f.read(4))[0]
            data = f.read(res_len)
            dump_im08(data)
            break
