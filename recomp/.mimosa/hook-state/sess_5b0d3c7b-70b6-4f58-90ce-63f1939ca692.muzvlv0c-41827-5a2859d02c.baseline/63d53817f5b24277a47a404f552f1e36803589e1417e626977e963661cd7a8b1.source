#!/usr/bin/env python3
"""Decode SCNE resources and correlate shot-op (cue 18) fields with scene
backgrounds, to derive the bg-resource mapping for the recomp.

SCNE layout (verified against SCENES1/2/3.RF):
  u16be w0, u16be w1, u16be w2, u16be scene_id
  u16be bg_im08_id          (e.g. 11->1511, 36->1536, 55->?? see below)
  u16be 0
  u16be 0x0100 (version)
  u16be 0
  u16be name_len, name bytes, u16be 0        (short name, e.g. "arcade")
  u16be long_len, long bytes, u16be 0        (e.g. "in the arcade")
  trailer u16be*: 0001, A, 0000, B, 0001, C  (A,B,C scene-specific)

Shot cue (op 18) fields, correlated:
  demo:  <<18 SCENE P1 P2 X Y S1 S2 S3>>
    field0 = scene id (11,12,14,20 in SCENES1; 36 in SCENES2) -> SCNE
    SCNE[8:10] (big-endian u16) = the background Im08 id (1xxx).
  bioclass: <<18 36 3 10 50 8 1 0 1 6 -102 43 2 0 10 5 326 30 1 0 7>>
    field0 = 36 -> SCNE 36 -> Im08 1536.
"""
import struct

def read_scne(rf, want):
    with open(rf, 'rb') as f:
        header = f.read(256)
        dataOff, mapOff, dl, ml = struct.unpack_from('>IIII', header, 0)
        f.seek(mapOff); res_map = f.read(ml)
        tlo = struct.unpack_from('>H', res_map, 24)[0]
        n = struct.unpack_from('>H', res_map, tlo)[0] + 1
        for i in range(n):
            code, cnt, refOff = struct.unpack_from('>4sHH', res_map, tlo + 2 + i * 8)
            if code != b'SCNE': continue
            refStart = tlo + refOff
            for r in range(cnt + 1):
                rid, = struct.unpack_from('>h', res_map, refStart + r * 12)
                if rid != want: continue
                dhi = res_map[refStart + r * 12 + 5]
                dlo = struct.unpack_from('>H', res_map, refStart + r * 12 + 6)[0]
                doff = (dhi << 16) | dlo
                f.seek(dataOff + doff)
                rl = struct.unpack('>I', f.read(4))[0]
                return f.read(rl)

def decode(d):
    w = struct.unpack_from('>4H', d, 0)
    im08 = struct.unpack_from('>H', d, 8)[0]
    z1 = struct.unpack_from('>H', d, 10)[0]
    ver = struct.unpack_from('>H', d, 12)[0]
    nlen = struct.unpack_from('>H', d, 16)[0]
    name = d[18:18+nlen-2].decode('mac_roman')  # len includes the 2-byte terminator
    off = 18 + nlen
    llen = struct.unpack_from('>H', d, off)[0]
    long = d[off+2:off+2+llen-2].decode('mac_roman')
    off = off + 2 + llen
    rest = d[off:]
    trailer = [struct.unpack_from('>H', rest, i)[0] for i in range(0, len(rest) - 1, 2)]
    return dict(w=w, im08=im08, z1=z1, ver=hex(ver), name=name, long=long, trailer=trailer)

CASES = [
    ('iso_extract/SCENES1.RF', 11, ['18','14','1','6','57','42','1','3','7']),
    ('iso_extract/SCENES1.RF', 12, ['18','11','1','2','122','37','2','3','4']),
    ('iso_extract/SCENES1.RF', 14, ['18','12','1','3','156','50','1','3','4']),
    ('iso_extract/SCENES1.RF', 20, ['18','20','1','6','116','59','1','0','2']),
    ('iso_extract/SCENES2.RF', 36, ['18','36','3','10','50','8','1','0','1']),
]

if __name__ == '__main__':
    for rf, sid, shot in CASES:
        d = read_scne(rf, sid)
        info = decode(d)
        print(f"SCNE {sid}: name={info['name']!r} long={info['long']!r} im08={info['im08']} w={info['w']} trailer={info['trailer']}")
        print(f"  shot: {shot}")
