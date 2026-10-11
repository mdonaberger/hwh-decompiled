#!/usr/bin/env python3
"""NE segment table parser + capstone disassembler for MAIN16.DLL / HH16.EXE."""
import sys, struct
from capstone import Cs, CS_ARCH_X86, CS_MODE_16

def parse_ne(path):
    data = open(path, 'rb').read()
    ne_off = struct.unpack_from('<I', data, 0x3c)[0]
    assert data[ne_off:ne_off+2] == b'NE', data[ne_off:ne_off+2]
    seg_count = struct.unpack_from('<H', data, ne_off+0x1c)[0]
    seg_table_off = struct.unpack_from('<H', data, ne_off+0x22)[0]
    segs = []
    for i in range(seg_count):
        o = seg_table_off + i*8
        sfo, slen, sflags, smin = struct.unpack_from('<HHBB', data, o)
        # file offset is in "logical sectors" of the alignment shift
        align_shift = data[ne_off+0x32]
        if align_shift == 0:
            align_shift = 9
        align = 1 << align_shift
        file_off = sfo * align
        segs.append(dict(num=i+1, file_off=file_off, raw_len=slen,
                         virt_len=slen if sflags & 0x0001 else smin,
                         flags=sflags, sel=(i+1)<<3 | 0x1000))
    return data, ne_off, segs

def seg_by_name(segs, name):
    """name like '11c0' -> segment whose selector-based name is 11c0 (1-based index 0x11c0>>3... )"""
    n = int(name, 16) >> 3  # segment number = selector>>3 ... but names in decomp are like 11c0
    # Ghidra names appear to be the segment *number in hex* times 0x10? Let's check: name 11c0 -> int 0x11c0
    # If segment index (1-based) = 0x11c0 & 0xfff ... just try both conventions.
    return n

def find_seg(segs, hexname):
    # Ghidra segment names like 1058, 11c0 seem to be literal segment indices in hex.
    idx = int(hexname, 16)
    # convention A: 1-based segment number == idx (0x1058 too big for most DLLs?) 
    # print seg count to decide
    return idx

def disasm(data, seg, off, length, base_name='SEG', stop_ret=True, max_insns=400):
    s = seg
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = False
    code = data[s['file_off']:s['file_off']+s['raw_len']]
    start = off
    out = []
    count = 0
    for insn in md.disasm(code[start:start+length], start):
        line = f"  {insn.address:04x}: {' '.join(f'{b:02x}' for b in insn.bytes):<20} {insn.mnemonic} {insn.op_str}"
        out.append(line)
        count += 1
        if count >= max_insns:
            break
        if stop_ret and insn.mnemonic in ('retf', 'ret', 'iret'):
            break
    return out

def main():
    path = sys.argv[1]
    data, ne_off, segs = parse_ne(path)
    print(f"{path}: NE at {ne_off:#x}, {len(segs)} segments")
    if len(sys.argv) > 2 and sys.argv[2] == 'table':
        for s in segs:
            print(f"  seg {s['num']:3d} file_off={s['file_off']:#09x} raw={s['raw_len']:#06x} flags={s['flags']:#06x}")
        return
    # args: segname offset [length]
    segname, offstr = sys.argv[2], int(sys.argv[3], 16)
    # Ghidra name e.g. 11c0: the segment number is likely idx = int(name,16) & 0xffff with
    # names assigned as index*0x10? Determine by trying: idx = int(segname,16) >> 4? 
    idx = int(segname, 16)
    # Try: names look like 1000,1020,1058... plausible segment numbers 1..N*? We'll search:
    # Convention: Ghidra names NE segments by their *segment number* in hex without suffix,
    # so '1058' = 0x1058 = 4184 -- too many segments. More likely '1058' is segnum 0x1058>>? 
    # Practical approach: 11c0 <-> file 0x8C000 known. Solve which segnum that is.
    matches = [s for s in segs if s['file_off'] == 0x8C000]
    if len(sys.argv) > 2:
        if matches:
            known = matches[0]['num']
            # name 11c0 -> num known => num = int(name,16) * known // 0x11c0 ? try ratio
            print(f"# seg named 11c0 == segment #{known}")
    for s in segs:
        pass
    # print candidates mapping name->seg by heuristic name>>3? 
    # If 11c0 -> known, then num = int(name,16)>> (bitshift) ... check: 0x11c0>>k == known for some k
    k = None
    if matches:
        for shift in range(0, 16):
            if (0x11c0 >> shift) == matches[0]['num']:
                k = shift
    print(f"# shift k = {k}")
    num = int(segname, 16) >> (k or 0)
    seg = segs[num-1]
    print(f"# seg {segname} -> segment #{num}, file_off {seg['file_off']:#x}, len {seg['raw_len']:#x}")
    length = int(sys.argv[4], 16) if len(sys.argv) > 4 else 0x200
    for line in disasm(data, seg, offstr, length):
        print(line)

if __name__ == '__main__':
    main()
