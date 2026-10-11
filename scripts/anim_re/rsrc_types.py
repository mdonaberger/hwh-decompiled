#!/usr/bin/env python3
"""List resource types in an HF .RF file (HFS resource fork, raw)."""
import struct
import sys


def dump(path):
    with open(path, 'rb') as f:
        data = f.read()
    # HFS resource fork header: offset to resource data (16 bytes: data_off, map_off, data_len, map_len)
    data_off = struct.unpack_from('>I', data, 0)[0]
    map_off = struct.unpack_from('>I', data, 4)[0]
    data_len = struct.unpack_from('>I', data, 8)[0]
    map_len = struct.unpack_from('>I', data, 12)[0]
    rm = data[map_off:map_off + map_len]
    type_list_off = struct.unpack_from('>H', rm, 24)[0]
    num_types = struct.unpack_from('>H', rm, type_list_off)[0] + 1
    print(f'{path}: data_off={data_off:#x} map_off={map_off:#x} types={num_types}')
    for i in range(num_types):
        e = type_list_off + 2 + i * 8
        tcode = rm[e:e + 4]
        count = struct.unpack_from('>H', rm, e + 4)[0] + 1
        ref_off = struct.unpack_from('>H', rm, e + 6)[0]
        print(f'  {tcode!r} x{count}')


if __name__ == '__main__':
    for p in sys.argv[1:]:
        dump(p)
