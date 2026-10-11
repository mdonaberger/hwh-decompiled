#!/usr/bin/env python3
"""Extract resources by type from an HF .RF file.

Usage: rsrc_get.py <file> <type> [id ...]
With ids: dump those; without: list all ids with sizes.
"""
import struct
import sys


def load(path):
    with open(path, 'rb') as f:
        data = f.read()
    data_off = struct.unpack_from('>I', data, 0)[0]
    map_off = struct.unpack_from('>I', data, 4)[0]
    rm = data[map_off:]
    type_list_off = struct.unpack_from('>H', rm, 24)[0]
    num_types = struct.unpack_from('>H', rm, type_list_off)[0] + 1
    out = {}
    for i in range(num_types):
        e = type_list_off + 2 + i * 8
        tcode = rm[e:e + 4].decode('latin1')
        count = struct.unpack_from('>H', rm, e + 4)[0] + 1
        ref_off = type_list_off + struct.unpack_from('>H', rm, e + 6)[0]
        for j in range(count):
            r = ref_off + j * 12
            rid = struct.unpack_from('>H', rm, r)[0]
            doff = struct.unpack_from('>I', rm, r + 4)[0] & 0xffffff
            blob = data[data_off + doff:]
            if tcode not in out:
                out[tcode] = {}
            out[tcode][rid] = blob
    return out


def main():
    path = sys.argv[1]
    t = sys.argv[2]
    res = load(path)
    if t not in res:
        print(f'no type {t}; have: {sorted(res)}')
        return
    if len(sys.argv) == 3:
        for rid in sorted(res[t]):
            print(f'{t} #{rid}: {len(res[t][rid])} bytes')
        return
    for a in sys.argv[3:]:
        rid = int(a, 0)
        blob = res[t].get(rid)
        if blob is None:
            print(f'{t} #{rid}: MISSING')
            continue
        print(f'{t} #{rid}: {len(blob)} bytes')
        b = blob[:0x400]
        for off in range(0, len(b), 16):
            chunk = b[off:off + 16]
            hx = ' '.join(f'{x:02x}' for x in chunk)
            asc = ''.join(chr(x) if 32 <= x < 127 else '.' for x in chunk)
            print(f'  {off:04x}: {hx:<47} {asc}')


if __name__ == '__main__':
    main()
