#!/usr/bin/env python3
"""Dump NE resident names, module refs (imports), entry table (exports)."""
import sys, struct

def dump(path):
    d = open(path,'rb').read()
    ne = struct.unpack_from('<I', d, 0x3c)[0]
    w = lambda o: struct.unpack_from('<H', d, ne+o)[0]
    # All offsets relative to NE base (Borland quirk, verified)
    enttab, segtab = w(0x20), w(0x22)
    resnam, rnamtab, modref, imodref = w(0x24), w(0x26), w(0x28), w(0x2a)
    nnrestab, nrestab, cmod, cseg = w(0x2c), w(0x2e), w(0x1e), w(0x1c)
    print(f"== {path}  (NE@{ne:#x}) cmod={cmod} cseg={cseg}")
    # resident name table (exports): at rnamtab
    print("-- resident names (exports):")
    p = rnamtab
    while True:
        ln = d[ne+p]
        if ln == 0: break
        name = d[ne+p+1:ne+p+1+ln].decode('latin1')
        ordl = struct.unpack_from('<H', d, ne+p+1+ln)[0]
        print(f"   {ordl:3d}  {name}")
        p += 1 + ln + 2
    # module ref table (imports): cmod entries of 2-byte name offsets into imodref
    print("-- imported modules:")
    for i in range(cmod):
        off = struct.unpack_from('<H', d, ne+modref+i*2)[0]
        ln = d[ne+imodref+off]
        print(f"   {i+1}: {d[ne+imodref+off+1:ne+imodref+off+1+ln].decode('latin1')}")
    # entry table: bundles
    print("-- entry table:")
    p = enttab
    seg_len = [w(0x1c)]
    ord_base = 1
    while True:
        b = d[ne+p]
        if b == 0: break
        segidx = d[ne+p+1]
        if b == 0xfe:  # constant export bundle
            n = d[ne+p+2]
            p += 3
            for i in range(n):
                v = struct.unpack_from('<H', d, ne+p)[0]
                print(f"   ord {ord_base+i}: CONST {v:#06x}")
                p += 2
            ord_base += n
        else:
            n = b
            p += 2
            for i in range(n):
                fl = d[ne+p]
                sfn = d[ne+p+1] | (d[ne+p+2] << 8) if False else d[ne+p+1]
                # 3-byte entries: flags, segnum(1 byte if <256 segs; but NE uses int3h?), off
                fl = d[ne+p]
                sfn = d[ne+p+1]
                off = struct.unpack_from('<H', d, ne+p+2)[0] if False else None
                # standard 16-bit entry: byte flags, byte seg#, word offset -> 4 bytes? Actually 6 bytes for movable, 3 for fixed? 
                # Borland: movable entries are 6 bytes (flags, int3h?, seg, off), fixed are 3 (flags, seg, off)
                if fl & 1:  # movable (exported via segments)
                    # 6-byte: flags, 2 (int 3Fh), seg, off
                    seg = d[ne+p+3]
                    off = struct.unpack_from('<H', d, ne+p+4)[0]
                    p += 6
                else:
                    seg = d[ne+p+1]
                    off = struct.unpack_from('<H', d, ne+p+2)[0]
                    p += 3
                print(f"   ord {ord_base+i}: seg {seg} off {off:#06x} flags={fl:#04x}")
            ord_base += n

for path in sys.argv[1:]:
    dump(path)
