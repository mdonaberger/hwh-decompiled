#!/usr/bin/env python3
"""Robust NE segment table finder + Ghidra seg:off -> file offset mapper.

Ghidra names NE segments 0x1000, 0x1008, 0x1010... (selector = idx<<3):
  ghidra_seg = 0x1000 + (seg_index-1)*8   ->   seg_index = (gs-0x1000)//8 + 1
"""
import struct
import sys


def parse_ne(path):
    with open(path, 'rb') as f:
        data = f.read()
    ne = struct.unpack_from('<I', data, 0x3c)[0]
    assert data[ne:ne + 2] == b'NE'
    align = data[ne + 0x32]
    filesize = len(data)

    # candidate segment-table offsets: scan header for plausible table
    best = None
    for cand in range(ne + 0x40, min(ne + 0x100, filesize - 8), 1):
        ok = 0
        foffs = []
        for i in range(60):
            o = cand + i * 8
            if o + 8 > filesize:
                break
            soff, slen, sflags, smin = struct.unpack_from('<HHHH', data, o)
            if slen == 0 or slen > 0x8000:
                break
            if sflags & 0x0001:  # data segment
                pass
            fo = soff << align
            if fo >= filesize or (foffs and fo <= foffs[-1]):
                break
            foffs.append(fo)
            ok += 1
        if best is None or ok > best[0]:
            best = (ok, cand)
        if ok >= 40:
            break
    count, segtab = best
    segments = []
    for i in range(count):
        soff, slen, sflags, smin = struct.unpack_from('<HHHH', data, segtab + i * 8)
        segments.append((soff << align, 0x10000 if slen == 0 else slen, sflags, smin))
    return ne, align, segments


def to_file(path, gseg, off):
    ne, align, segments = parse_ne(path)
    idx = (gseg - 0x1000) // 8
    if idx < 0 or idx >= len(segments):
        raise IndexError(f'ghidra seg {gseg:04x} -> idx {idx}, file has {len(segments)} segs')
    foff, slen, flags, smin = segments[idx]
    return foff + off, slen


if __name__ == '__main__':
    for p in sys.argv[1:]:
        ne, align, segments = parse_ne(p)
        print(f'{p}: NE@{ne:#x} align={align} segments={len(segments)}')
        for i, (fo, ln, fl, mn) in enumerate(segments):
            gs = 0x1000 + i * 8
            print(f'  seg {i+1:3d} (ghidra {gs:04x}) file 0x{fo:06x} len 0x{ln:05x} flags 0x{fl:04x}')
