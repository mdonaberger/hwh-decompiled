#!/usr/bin/env python3
"""NE parser (Borland: header offsets relative to NE base) + capstone 16-bit disassembler."""
import sys, struct
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

def parse_ne(path):
    data = open(path, 'rb').read()
    ne = struct.unpack_from('<I', data, 0x3c)[0]
    assert data[ne:ne+2] == b'NE'
    def w(o): return struct.unpack_from('<H', data, ne+o)[0]
    cseg, segtab = w(0x1c), w(0x22)
    align = data[ne+0x32] or 9
    segs = []
    for i in range(cseg):
        o = ne + segtab + i*8
        sfo, slen, sflags, smin = struct.unpack_from('<HHBB', data, o)
        segs.append(dict(num=i+1, file_off=sfo*(1<<align), raw_len=slen, flags=sflags,
                         min_alloc=smin, sel_off=i*8))  # selector base offset from 0x1000-ish bases
    return data, ne, segs, align

def seg_for_selector(segs, segname_hex):
    """Ghidra NE segment names = 0x1000 + (segnum-1)*8 (verified: MAIN16 '11c0' -> seg57@0x8C000)."""
    v = int(segname_hex, 16)
    if v >= 0x1000:
        n = (v - 0x1000) // 8 + 1
        if 1 <= n <= len(segs):
            return segs[n-1], n
    if 1 <= v <= len(segs):
        return segs[v-1], v
    return None, None

def disasm_range(data, seg, off, length, max_insns=100000, stop_on_ret=False):
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    code = data[seg['file_off']:seg['file_off']+seg['raw_len']]
    out = []
    n = 0
    for insn in md.disasm(code[off:off+length], off):
        byts = ' '.join(f'{b:02x}' for b in insn.bytes)
        out.append(f"  {insn.address:04x}: {byts:<22} {insn.mnemonic} {insn.op_str}")
        n += 1
        if n >= max_insns: break
        if stop_on_ret and insn.mnemonic in ('retf','ret','iret'): break
    return out

def main():
    path = sys.argv[1]
    data, ne, segs, align = parse_ne(path)
    cmd = sys.argv[2]
    if cmd == 'table':
        for s in segs:
            print(f"  seg {s['num']:2d} sel^3={s['sel_off']:04x} file={s['file_off']:#09x} len={s['raw_len']:#06x} flags={s['flags']:#04x} min={s['min_alloc']:#04x}")
        return
    segname, off = sys.argv[3], int(sys.argv[4], 16)
    seg, num = seg_for_selector(segs, segname)
    print(f"# {path} seg {segname} -> segment #{num} file={seg['file_off']:#x} len={seg['raw_len']:#x}", file=sys.stderr)
    if cmd == 'dis':
        length = int(sys.argv[5], 16) if len(sys.argv) > 5 else 0x120
        stop = '-noret' not in sys.argv
        for line in disasm_range(data, seg, off, length, stop_on_ret=stop):
            print(line)

if __name__ == '__main__':
    main()
