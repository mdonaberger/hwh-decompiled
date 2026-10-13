#!/usr/bin/env python3
"""Parse HH16.exe NE: segments, entry, DGROUP tables 0x4d00-0x4f00, relocations."""
import struct

P = "HH16.exe"
d = open(P, "rb").read()
ne = struct.unpack_from("<I", d, 0x3C)[0]
assert d[ne:ne+2] == b"NE"
u16 = lambda o: struct.unpack_from("<H", d, o)[0]
etab_off, etab_len = u16(ne+4), u16(ne+6)
autodata = u16(ne+0x0E)
segcnt = u16(ne+0x1C)
segtab = ne + u16(ne+0x22)
align = u16(ne+0x32)
ssz = 1 << align if align else 16
print(f"NE@{ne:#x} segcnt={segcnt} autodata={autodata} sector={ssz} "
      f"movable_entry_csoff={u16(ne+0x30):#x} etab@{ne+etab_off:#x} len={etab_len}")

segs = []
for i in range(segcnt):
    off, ln, fl, ma = struct.unpack_from("<HHHH", d, segtab + 8*i)
    segs.append(dict(idx=i+1, foff=off*ssz if off else 0, ln=ln, fl=fl, ma=ma))
for s in segs:
    print(f"  seg{s['idx']:2d} file={s['foff']:#08x} len={s['ln']:#06x} "
          f"minalloc={s['ma']:#06x} flags={s['fl']:#06x} {'DATA' if s['fl']&1 else 'CODE'}")


def seg_bytes(i):
    s = segs[i-1]
    return b"" if not s["foff"] else d[s["foff"]:s["foff"]+s["ln"]]


def relocations(i):
    s = segs[i-1]
    if not (s["foff"] and s["fl"] & 0x0800):
        return []
    cnt = u16(s["foff"] + s["ln"])
    return [struct.unpack_from("<HHHH", d, s["foff"] + s["ln"] + 2 + 8*j)
            for j in range(cnt)]


# entry table bundles
o = ne + etab_off
end = o + etab_len
ordn = 1
print("\nentry table:")
while o < end:
    cnt, segno = d[o], d[o+1]
    p = o + 2
    for k in range(cnt):
        if segno == 0:
            flg, s2, off = d[p], u16(p+1), u16(p+3)
            p += 4
            print(f"  ord {ordn}: MOVABLE seg{s2} off={off:#x} flag={flg:#x}")
        else:
            flg, off = d[p], u16(p+1)
            p += 3
            if ordn <= 4:
                print(f"  ord {ordn}: seg{segno} off={off:#x} flag={flg:#x}")
        ordn += 1
    o = p

gi = autodata
g = seg_bytes(gi)
gs = segs[gi-1]
print(f"\n== DGROUP seg{gi} file={gs['foff']:#x} filelen={len(g):#x} minalloc={gs['ma']:#x} ==")
print("relocs 0x4d00-0x4f00:")
for (soff, flg, t1, t2) in relocations(gi):
    if 0x4d00 <= soff <= 0x4f00:
        print(f"  off {soff:#06x} flags={flg:#06x} t1={t1:#06x} t2={t2:#06x}")
print("\nDGROUP 0x4e50..0x4ee0:")
for a in range(0x4e50, 0x4ee0, 16):
    row = g[a:a+16]
    print(f" {a:#06x}: " + " ".join(f"{b:02x}" for b in row) + "  " +
          "".join(chr(b) if 32 <= b < 127 else "." for b in row))
