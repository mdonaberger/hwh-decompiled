#!/usr/bin/env python3
"""Xref scan for MAIN16.DLL (NE) via relocation tables.
Segment table @ file 0xd0, entry k (1..57), num = 0x1000+8*(k-1), off = sector<<9.
Reloc target1 is 1-BASED (verified: seg 1098 calls 1148:3502 / 1188:0e6e / 1160:02ca /
1028:15fe at consecutive fixups = decomp 15471-15474).
"""
import struct, collections

DLL = "iso_extract/MAIN16.DLL"
data = open(DLL, "rb").read()

segs = {}
entry2seg = {}
for k in range(1, 58):
    sec, ln, fl, alloc = struct.unpack_from("<4H", data, 0xD0 + (k - 1) * 8)
    num = 0x1000 + 8 * (k - 1)
    segs[num] = (sec << 9, ln, fl)
    entry2seg[k] = num

# (seg, off, label) — decomp names
targets = [
    (0x1188, 0x0e6e, "1188:0e6e applier"),
    (0x1178, 0x1d80, "1178:1d80 kind shift"),
    (0x1078, 0x08b1, "1078:08b1 talk show"),
    (0x1078, 0x08e1, "1078:08e1 talk hide"),
    (0x1078, 0x0698, "1078:0698 talk show body"),
    (0x1078, 0x0758, "1078:0758 talk hide body"),
    (0x1120, 0x1c81, "1120:1c81 show"),
    (0x1120, 0x1ccc, "1120:1ccc hide"),
    (0x1018, 0x2790, "1018:2790 text show"),
    (0x1018, 0x27c0, "1018:27c0 text hide"),
    (0x10e0, 0x0951, "10e0:0951 show"),
    (0x10e0, 0x0a51, "10e0:0a51 hide"),
    (0x1170, 0x0a60, "1170:0a60 show"),
    (0x1170, 0x0b88, "1170:0b88 hide"),
    (0x11a8, 0x0c38, "11a8:0c38 show"),
    (0x11a8, 0x0c60, "11a8:0c60 hide"),
    (0x11a8, 0x085d, "11a8:085d teardown"),
    (0x1148, 0x3502, "1148:3502 narrator erase"),
    (0x1138, 0x1f09, "1138:1f09"),
]
tmap = {t[:2]: t[2] for t in targets}

hits = collections.defaultdict(list)
all_into = collections.defaultdict(list)
for num, (off, ln, fl) in segs.items():
    if ln == 0:
        continue
    rc = struct.unpack_from("<H", data, off + ln)[0]
    for r in range(rc):
        src, tf, srcoff, t1, t2 = struct.unpack_from("<BBHHH", data, off + ln + 2 + r * 8)
        if tf & 0x04:
            continue
        tseg = entry2seg.get(t1)
        if tseg is None:
            continue
        op = data[off + srcoff - 1] if srcoff >= 1 else 0
        kind = "call" if op in (0x9A, 0xEA) else f"ptr(op={op:#04x})"
        all_into[tseg].append((num, srcoff, t2, kind, off + srcoff))
        if (tseg, t2) in tmap:
            hits[(tseg, t2)].append((num, off + srcoff, kind))

print("== targeted hits ==")
for (s, o), lab in tmap.items():
    h = hits.get((s, o), [])
    if h:
        print(f"{lab} ({s:04x}:{o:04x}):")
        for num, foff, kind in sorted(h):
            print(f"    {kind:14s} from seg {num:04x} @ file {foff:#x}")
    else:
        print(f"{lab} ({s:04x}:{o:04x}): NO refs")

print("\n== all fixups targeting decomp seg 1188 ==")
for num, srcoff, t2, kind, foff in sorted(all_into.get(0x1188, [])):
    print(f"    seg {num:04x} srcoff {srcoff:#06x} -> 1188:{t2:04x}  {kind:14s} (file {foff:#x})")
