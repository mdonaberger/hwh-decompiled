import struct
import glob

def parse_snd(data, res_id):
    if len(data) < 20: return
    fmt = struct.unpack('>H', data[:2])[0]
    if fmt == 1:
        num_mods = struct.unpack('>H', data[2:4])[0]
        offset = 4 + num_mods * 6
        num_cmds = struct.unpack('>H', data[offset:offset+2])[0]
        offset += 2
        for _ in range(num_cmds):
            cmd, p1, p2 = struct.unpack('>HHI', data[offset:offset+8])
            offset += 8
            if cmd & 0x8000:
                header_off = p2
                if header_off >= len(data): continue
                
                # try to parse as SoundHeader
                p, numChan, rate, ls, le, enc, bf = struct.unpack('>IIIIIBB', data[header_off:header_off+22])
                r = rate >> 16
                if enc in (254, 255): # Cmp or Ext
                    frames = struct.unpack('>I', data[header_off+22:header_off+26])[0]
                    # read sampleSize
                    sampleSize = struct.unpack('>H', data[header_off+48:header_off+50])[0]
                    if sampleSize == 0: sampleSize = 8
                    
                    data_start = header_off + 64
                    size = frames * numChan * (sampleSize // 8)
                    print(f"  ID {res_id}: Ext/Cmp {frames} frames, {numChan} chan, {r} Hz, {sampleSize} bit. Data: {size} bytes")
                else:
                    frames = struct.unpack('>I', data[header_off+4:header_off+8])[0]
                    data_start = header_off + 22
                    sampleSize = 8 # standard is 8-bit
                    size = frames * numChan
                    print(f"  ID {res_id}: Std {frames} bytes, {numChan} chan, {r} Hz, 8 bit. Data: {size} bytes")
                break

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
            if t_code == b'snd ':
                ref_start = type_list_offset + ref_list_offset
                for r in range(num_res_minus_1 + 1):
                    res_id, name_offset, attrs, dhi, dlo = struct.unpack_from('>hHBBH', res_map, ref_start + r*12)
                    res_data_offset = (dhi << 16) | dlo
                    f.seek(data_offset + res_data_offset)
                    res_len = struct.unpack('>I', f.read(4))[0]
                    data = f.read(res_len)
                    parse_snd(data, res_id)

