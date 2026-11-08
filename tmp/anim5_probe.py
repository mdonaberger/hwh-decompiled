#!/usr/bin/env python3
"""SRC2-ANIM-5 new-evidence probe: linear-decode the CastRec-adjacent fns
(seg21 CastInit/CastDrop/CastBind, seg12 EC1354 fns) and report EVERY
memory access whose displacement falls in the [VERIFY] head-cell ranges
(+0x10..0x17, +0x1c..0x3f, +0x40) of the 0x64 CastRec. Read-only."""
import struct, sys
sys.path.insert(0, 'tmp')
import ne_fixups_full as F
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

md = Cs(CS_ARCH_X86, CS_MODE_16)
md.detail = True

def seg_bytes(n):
    s = F.SEGS[n-1]
    return F.D[s['file_off']:s['file_off']+s['raw_len']]

def disas(n, start, end):
    b = seg_bytes(n)[start:end]
    out = []
    for ins in md.disasm(b, start):
        out.append(ins)
    return out

def mem_disps(ins):
    for op in ins.operands:
        if op.type == 3:  # MEM
            yield op.mem.disp

RANGES = [(0x10, 0x18), (0x1c, 0x40), (0x40, 0x41)]

def hit(d):
    for lo, hi in RANGES:
        if lo <= d < hi:
            return True
    return False

TARGETS = [
    (21, 0x1884, 0x18fa, 'CastInit'),
    (21, 0x18fa, 0x1962, 'CastDrop'),
    (21, 0x1962, 0x1a00, 'CastBind'),
    (12, 0x1354, 0x14f1, 'CastNew'),
    (12, 0x14f1, 0x1519, 'CastFree'),
    (12, 0x1519, 0x156d, 'CastDup'),
    (12, 0x156d, 0x1700, 'CastFieldSet'),
    (12, 0x1814, 0x18f1, 'CastTextLoad'),
    (12, 0x1ca2, 0x1de0, 'CastImport'),
]

for seg, lo, hi, name in TARGETS:
    print(f'== seg{seg} {name} [{hex(lo)},{hex(hi)})')
    for ins in disas(seg, lo, hi):
        for d in mem_disps(ins):
            if hit(d):
                print(f'  {ins.address:#06x} {ins.mnemonic} {ins.op_str}  disp={d:#x}')
