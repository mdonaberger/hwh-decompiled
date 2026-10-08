import struct
import glob

def dump_ext_snd(data, header_off):
    (p, numChannels, r, ls, le, enc, bf, numFrames) = struct.unpack('>IIIIIBBI', data[header_off:header_off+26])
    print(f"ExtSoundHeader: chan={numChannels}, rate={hex(r)}, enc={enc}, frames={numFrames}")
    
    # 10 bytes AIFF, then 4,4,4
    # offset + 36
    # markerChunk(4), instrumentChunks(4), AESRecording(4) => 12 bytes => offset + 48
    # sampleSize(2), futureUse1(2), futureUse2(4), futureUse3(4), futureUse4(4) => 16 bytes => offset + 64
    sampleSize = struct.unpack('>H', data[header_off+48:header_off+50])[0]
    print(f" sampleSize={sampleSize}")
    print(f" Data size (remaining): {len(data) - (header_off+64)}")

rf_path = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/SCENES2.RF'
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
        if t_code == b'snd ':
            ref_start = type_list_offset + ref_list_offset
            res_id, name_offset, attrs, data_off_high, data_off_low = struct.unpack_from('>hHBBH', res_map, ref_start)
            res_data_offset = (data_off_high << 16) | data_off_low
            f.seek(data_offset + res_data_offset)
            res_len = struct.unpack('>I', f.read(4))[0]
            data = f.read(res_len)
            
            offset = 4
            num_mods = struct.unpack('>H', data[2:4])[0]
            offset += num_mods * 6
            num_cmds = struct.unpack('>H', data[offset:offset+2])[0]
            offset += 2
            for _ in range(num_cmds):
                cmd, p1, p2 = struct.unpack('>HHI', data[offset:offset+8])
                offset += 8
                if cmd & 0x8000:
                    dump_ext_snd(data, p2)
            break
