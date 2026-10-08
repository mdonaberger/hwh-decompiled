import struct
import glob

def dump_cmp_snd(data, header_off):
    p, numChannels, r, ls, le, enc, bf = struct.unpack('>IIIIIBB', data[header_off:header_off+22])
    print(f"CmpSoundHeader: numChan={numChannels}, rate={hex(r)}, enc={enc}")
    
    numFrames, = struct.unpack('>I', data[header_off+22:header_off+26])
    print(f" numFrames: {numFrames}")
    
    # AIFF sample rate is 10 bytes at header_off+26
    # markerChunk at header_off+36
    # format / compressionID is around there...
    compID, packetSize, snthID, sampleSize = struct.unpack('>hhhh', data[header_off+56:header_off+64])
    print(f" compID={compID}, packetSize={packetSize}, snthID={snthID}, sampleSize={sampleSize}")
    
    # 64 bytes of header for CmpSoundHeader!
    # Data follows at header_off+64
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
            
            # sound resource structure
            offset = 4
            num_mods = struct.unpack('>H', data[2:4])[0]
            offset += num_mods * 6
            num_cmds = struct.unpack('>H', data[offset:offset+2])[0]
            offset += 2
            for _ in range(num_cmds):
                cmd, p1, p2 = struct.unpack('>HHI', data[offset:offset+8])
                offset += 8
                if cmd & 0x8000:
                    dump_cmp_snd(data, p2)
            break
