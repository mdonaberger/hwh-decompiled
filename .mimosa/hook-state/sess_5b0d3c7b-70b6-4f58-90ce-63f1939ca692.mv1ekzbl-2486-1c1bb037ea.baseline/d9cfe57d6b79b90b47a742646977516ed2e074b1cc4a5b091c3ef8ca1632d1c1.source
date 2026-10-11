#!/usr/bin/env python3
"""Read null-terminated string(s) from an NE segment at seg:off.

Usage: seg_str.py <file> <seg> <off> [<off2> ...]
Prints the string starting at each offset (bytes until NUL).
"""
import sys

sys.path.insert(0, __file__.rsplit('/', 1)[0])
from ne_segs import parse_ne


def read_str(data, segments, gseg, off, maxlen=0x300):
    idx = (gseg - 0x1000) // 8
    foff, slen, flags, smin = segments[idx]
    start = foff + off
    end = data.find(b'\0', start, start + maxlen)
    if end < 0:
        end = start + maxlen
    return data[start:end]


def main():
    path = sys.argv[1]
    gseg = int(sys.argv[2], 16)
    with open(path, 'rb') as f:
        data = f.read()
    ne, align, segments = parse_ne(path)
    for arg in sys.argv[3:]:
        off = int(arg, 16) if arg.startswith('0x') else int(arg, 16)
        s = read_str(data, segments, gseg, off)
        print(f'{gseg:04x}:{off:04x}: {s!r}')


if __name__ == '__main__':
    main()
