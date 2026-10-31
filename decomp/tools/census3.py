#!/usr/bin/env python3
"""census3.py — prologue/retf walk + fixup census for MAIN16 ords 31/38/39.

The p1-roll2 method: extract (twin_map.ne_segments), find the -WD prologue
runs `b8 <DGROUP> | 55 45 | 8b ec | 1e 8e d8` (any subset order the head
uses: the observed form is `b8 xx xx 55 45 8b ec 1e 8e d8` or with the
zero-locals `33 c0` variant), terminators `cb` (retf) / `ca xx xx` (retf n).
Between terminators: EH blocks / tables / type names per the ord-24/25
data-run laws (60-B per-fn blocks, 36-B per-fn blocks, state tables,
12-B type-desc cells, jump tables). Fixups: 4-byte code/data cells.
"""
import struct, sys, hashlib
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments

ORDS = {31: "/tmp/main16_ord31.bin", 38: "/tmp/main16_ord38.bin", 39: "/tmp/main16_ord39.bin"}

def load(ordn):
    h, segs = ne_segments("iso_extract/MAIN16.DLL")
    s = segs[ordn - 1]
    return s

def prologue_scan(data, mask):
    """Find all prologue starts: b8 <w> 55 45 8b ec 1e 8e d8  (9-11B)."""
    hits = []
    i = 0
    while i < len(data) - 10:
        if (data[i] == 0xB8 and data[i+3] == 0x45 and data[i+4] == 0x55
                and data[i+5] == 0x8B and data[i+6] == 0xEC
                and data[i+7] == 0x1E and data[i+8] == 0x8E and data[i+9] == 0xD8):
            hits.append(i)
            i += 3
        else:
            i += 1
    return hits

def retf_scan(data, start, end):
    """cb terminators and ca nnnn in [start,end)."""
    out = []
    for i in range(start, end):
        if data[i] == 0xCB:
            out.append((i, "cb"))
        elif data[i] == 0xCA:
            out.append((i, "ca%02x%02x" % (data[i+2], data[i+1])))
    return out

def report(ordn):
    s = load(ordn)
    data, fx = s["data"], s["fixups"]
    mask = bytearray(len(data))
    for off, span in fx:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    pros = prologue_scan(data, mask)
    rets = retf_scan(data, 0, len(data))
    print(f"== ord {ordn} gid {s['gid']:#x} off {s['off']:#x} len {len(data)} fixups {len(fx)}")
    print(f"   prologues {len(pros)}: " + " ".join(f"{p:#06x}" for p in pros))
    print(f"   retf/retfN {len(rets)}: " + " ".join(f"{a:#x}:{t}" for a, t in rets))
    # fixup offsets clustered
    offs = sorted(o for o, sp in fx)
    print(f"   first/last fixup {offs[0]:#x}..{offs[-1]:#x}")
    return s, mask, pros, rets

if __name__ == "__main__":
    for o in (int(x) for x in sys.argv[1:] or ORDS):
        report(o)
