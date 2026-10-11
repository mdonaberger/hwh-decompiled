import struct
import glob

def dump_snd(data):
    if len(data) < 20: return
    fmt = struct.unpack('>H', data[:2])[0]
    print(f"Format: {fmt}")
    if fmt == 1:
        num_mods = struct.unpack('>H', data[2:4])[0]
        offset = 4
        for _ in range(num_mods):
            mod_id, mod_init = struct.unpack('>HH', data[offset:offset+4])
            print(f" Mod: id={mod_id}, init={mod_init}")
            offset += 4
        num_cmds = struct.unpack('>H', data[offset:offset+2])[0]
        print(f" Num cmds: {num_cmds}")
        offset += 2
        for _ in range(num_cmds):
            cmd, param1, param2 = struct.unpack('>HHI', data[offset:offset+8])
            print(f" Cmd: {hex(cmd)}, p1={param1}, p2={param2}")
            offset += 8
            if cmd & 0x8000:
                print(f"  -> Offset to sound header: {param2}")
                header_off = param2
                # Sound header: pointer(4), length(4), rate(4), loopStart(4), loopEnd(4), encode(1), baseFreq(1)
                # followed by sample data
                if header_off < len(data):
                    try:
                        p, l, r, ls, le, enc, bf = struct.unpack('>IIIIIBB', data[header_off:header_off+22])
                        print(f"  SoundHeader: len={l}, rate={hex(r)}, loopStart={ls}, loopEnd={le}, enc={enc}, baseFreq={bf}")
                        print(f"  Data follows at {header_off+22}, hex: {data[header_off+22:header_off+32].hex()}")
                    except:
                        print("  Could not unpack SoundHeader")
            break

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
            dump_snd(data)
            break
def dump_snd2(data):
    fmt = struct.unpack('>H', data[:2])[0]
    print(f"Format: {fmt}")
    if fmt == 1:
        num_mods = struct.unpack('>H', data[2:4])[0]
        offset = 4 + num_mods * 4
        num_cmds = struct.unpack('>H', data[offset:offset+2])[0]
        offset += 2
        for i in range(min(num_cmds, 5)):
            cmd, p1, p2 = struct.unpack('>HHI', data[offset:offset+8])
            print(f" Cmd {i}: {hex(cmd)}, p1={hex(p1)}, p2={hex(p2)}")
            offset += 8
            if cmd & 0x8000:
                print(f"  SoundHeader at {p2}")
                header_off = p2
                if header_off < len(data):
                    try:
                        p, l, r, ls, le, enc, bf = struct.unpack('>IIIIIBB', data[header_off:header_off+22])
                        print(f"  SoundHeader: len={l}, rate={hex(r)}, loopStart={ls}, loopEnd={le}, enc={enc}, baseFreq={bf}")
                    except Exception as e:
                        print("  Error", e)

dump_snd2(data)
