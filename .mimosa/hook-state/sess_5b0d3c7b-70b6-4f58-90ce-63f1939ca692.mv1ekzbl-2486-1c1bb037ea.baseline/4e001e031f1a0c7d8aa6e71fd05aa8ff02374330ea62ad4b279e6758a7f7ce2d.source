#!/usr/bin/env python3
"""NE segment-aware disassembler for MAIN16.DLL / HH16.EXE.

Maps Ghidra-style addresses (e.g. 1148:24cb) to file offsets and disassembles
with capstone. Ghidra names NE segments 0x1000, 0x1008, ... so
segment_index = (seg - 0x1000)//8 + 1  (1-based NE segment table index).
"""
import sys
import struct
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

sys.path.insert(0, __file__.rsplit('/', 1)[0])
from ne_segs import parse_ne


def seg_info(segments, seg):
    idx = (seg - 0x1000) // 8
    return idx, segments[idx]


def disasm(path, seg, off, length=0x200, stop_on_ret=False):
    with open(path, 'rb') as f:
        data = f.read()
    ne, align, segments = parse_ne(path)
    idx, (foff, slen, flags, smin) = seg_info(segments, seg)
    print(f'; seg table idx {idx + 1}, file 0x{foff + off:x}, len 0x{slen:x}, flags 0x{flags:04x}')
    if off >= slen:
        print(f'offset 0x{off:04x} out of range')
        return
    n = min(length, slen - off)
    code = data[foff + off:foff + off + n]
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    count = 0
    for ins in md.disasm(code, off):
        print('%04x:%04x  %-20s %s %s' % (seg, ins.address, ins.bytes.hex(),
                                          ins.mnemonic, ins.op_str))
        count += 1
        if stop_on_ret and ins.mnemonic in ('ret', 'retf', 'iret'):
            break
        if count >= 4000:
            break


if __name__ == '__main__':
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('file')
    p.add_argument('segoff', help='e.g. 1148:24cb')
    p.add_argument('-n', '--length', type=lambda x: int(x, 0), default=0x200)
    p.add_argument('-r', '--stop-ret', action='store_true')
    a = p.parse_args()
    seg, off = a.segoff.split(':')
    disasm(a.file, int(seg, 16), int(off, 16), a.length, a.stop_ret)
