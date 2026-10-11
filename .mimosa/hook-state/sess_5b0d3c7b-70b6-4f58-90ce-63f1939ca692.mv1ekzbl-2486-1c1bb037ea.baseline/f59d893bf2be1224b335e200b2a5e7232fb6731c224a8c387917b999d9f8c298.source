#!/usr/bin/env python3
"""Scan HH16.EXE/MAIN16.DLL for callers of given seg:off targets.
Near calls (e8 rel16) within the same segment; far calls (9a off seg) anywhere;
vtable/data refs (off:segnumpair). Segment numbers here are 1-based NE indices."""
import sys, struct

def parse(path):
    d = open(path,'rb').read()
    ne = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, ne+o)[0]
    cseg, segtab, align = w(0x1c), w(0x22), data_align(d, ne)
    segs = []
    for i in range(cseg):
        sfo, slen, fl, mn = struct.unpack_from('<HHBB', d, ne+segtab+i*8)
        segs.append((sfo*(1<<align), slen))
    return d, segs

def data_align(d, ne):
    a = d[ne+0x32]
    return a if a else 9

def main():
    path = sys.argv[1]
    targets = []
    for t in sys.argv[2:]:
        segname, off = t.split(':')
        segnum = (int(segname,16) - 0x1000)//8 + 1
        targets.append((segnum, int(off,16), t))
    d, segs = parse(path)
    # name -> segnum mapping
    for segnum, off, label in targets:
        pass
    for i,(fo,ln) in enumerate(segs):
        segnum = i+1
        code = d[fo:fo+ln]
        for tseg, toff, label in targets:
            if tseg != segnum: continue
            # near calls e8 rel16 landing at toff
            for p in range(len(code)-3):
                if code[p] == 0xe8:
                    rel = struct.unpack_from('<h', code, p+1)[0]
                    if (p + 3 + rel) & 0xffff == toff:
                        print(f"NEAR  call {label} from seg{segnum}(name {0x1000+(segnum-1)*8:04x}):{p:04x}")
            # far calls 9a off seg within this segment
            for p in range(len(code)-4):
                if code[p] == 0x9a and struct.unpack_from('<H', code, p+1)[0] == toff and code[p+3] == tseg:
                    print(f"FAR   call {label} from seg{segnum}:{p:04x} -> {code[p+3]}:{toff:04x}")
            # vtable entries: word toff followed by byte segnum  (off:seg reloc style)
            for p in range(len(code)-3):
                if struct.unpack_from('<H', code, p)[0] == toff and code[p+2] == tseg:
                    ctx = code[max(0,p-4):p+4]
                    print(f"DATA? {label} at seg{segnum}:{p:04x} bytes={ctx.hex()}")
    # also global far-call scan (cross-segment) for each target
    for tseg, toff, label in targets:
        for i,(fo,ln) in enumerate(segs):
            segnum = i+1
            if segnum == tseg: continue
            code = d[fo:fo+ln]
            for p in range(len(code)-4):
                if code[p] == 0x9a and struct.unpack_from('<H', code, p+1)[0] == toff and code[p+3] == tseg:
                    print(f"FARX  call {label} from seg{segnum}:{p:04x}")

if __name__ == '__main__':
    main()
