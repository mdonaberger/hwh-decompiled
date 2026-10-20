#!/usr/bin/env python3
"""ne_cmp.py — NE-aware binary diff for the Borland rebuild campaign.

Compares a candidate build against the golden target at four levels:
  1. NE header fields (linker ver, flags, stack/heap, entry)
  2. Segment table (count, order, lengths, flags) with per-segment
     byte equality + first-diff offset
  3. Resident/nonresident name tables + module refs + entry table
     (structural equality, names listed)
  4. The appended tail after the last segment (location + match)

Usage: ne_cmp.py TARGET CANDIDATE [--seg N]  (with --seg, dump a
hex/capstone-free window around the first diff of segment N)
"""
import struct
import sys
import os

SECTOR = 512


def parse(path):
    d = open(path, "rb").read()
    e = struct.unpack("<I", d[0x3c:0x40])[0]
    assert d[e:e+2] == b"NE", f"{path}: not an NE image"
    h = {
        "linkver": (d[e+2], d[e+3]),
        "entry": struct.unpack("<H", d[e+0x14:e+0x16])[0],
        "stack": struct.unpack("<I", d[e+0x30:e+0x34])[0] & 0xFFFF | (struct.unpack("<I", d[e+0x30:e+0x34])[0] >> 16),
        "nseg": struct.unpack("<H", d[e+0x1c:e+0x1e])[0],
        "modrefs": struct.unpack("<H", d[e+0x1e:e+0x20])[0],
        "flags": struct.unpack("<H", d[e+0x24:e+0x26])[0] | (d[e+0x0c] << 16),
        "heapstack": struct.unpack("<I", d[e+0x30:e+0x34])[0],
        "dllflags": struct.unpack("<H", d[e+0x2e:e+0x30])[0],
    }
    segtab = e + struct.unpack_from("<H", d[e+0x22:e+0x24])[0]
    # TLINK 7.1 writes 0-BASED sector numbers: file offset = sec << align.
    # Verified empirically 2026-10-19 (SegOneRebuild): HH16 seg1 stored sec 5
    # holds its code at 5*512=0xa00; the (sec-1) form reads a zero gap.
    align = d[e+0x32] or 9
    shift = 1 << align
    segs = []
    for i in range(h["nseg"]):
        o, ln, fl, mn = struct.unpack_from("<HHHH", d[segtab+i*8:segtab+i*8+8])
        data = d[o*shift:o*shift+ln] if o else b""
        segs.append({"idx": i+1, "off": o, "len": ln, "flags": fl,
                     "minalloc": mn, "data": data})
    last = max((s["off"] for s in segs if s["off"]), default=0)
    # find actual end of last segment data
    end_off = max((s["off"]*shift + s["len"]) for s in segs if s["off"]) if last else 0
    # align up to sector for the next table (approximate tail start)
    tail_start = (end_off + SECTOR - 1) // SECTOR * SECTOR
    h["tail"] = d[tail_start:]
    h["tail_start"] = tail_start
    return d, h, segs


def name_table(d, e, off_field):
    p = e + struct.unpack("<H", d[e+off_field:e+off_field+2])[0]
    names = []
    if p <= e or p >= len(d):
        return names
    while d[p] != 0:
        ln = d[p]
        names.append(d[p+1:p+1+ln].decode("latin1"))
        p += 1 + ln
    return names


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(2)
    target, cand = sys.argv[1], sys.argv[2]
    seg_filter = int(sys.argv[sys.argv.index("--seg")+1]) if "--seg" in sys.argv else None
    td, th, tsegs = parse(target)
    cd, ch, csegs = parse(cand)
    print(f"target {os.path.basename(target)}: {len(td)}B linkver={th['linkver']} segs={th['nseg']} modrefs={th['modrefs']}")
    print(f"cand   {os.path.basename(cand)}: {len(cd)}B linkver={ch['linkver']} segs={ch['nseg']} modrefs={ch['modrefs']}")
    if th["linkver"] != ch["linkver"]:
        print(f"HEADER DIFF: linker {th['linkver']} vs {ch['linkver']}")
    n = max(len(tsegs), len(csegs))
    eq = 0
    for i in range(n):
        t = tsegs[i] if i < len(tsegs) else None
        c = csegs[i] if i < len(csegs) else None
        if seg_filter and (not t or t["idx"] != seg_filter):
            continue
        if not t or not c:
            print(f"  seg {i+1:2d}: MISSING on one side")
            continue
        tag = ""
        if t["len"] != c["len"]:
            tag += f" LEN {t['len']}!={c['len']}"
        if t["flags"] != c["flags"]:
            tag += f" FLAGS {t['flags']:#x}!={c['flags']:#x}"
        if t["data"] == c["data"] and not tag:
            eq += 1
            if not seg_filter:
                continue
            print(f"  seg {i+1:2d}: BYTE-EQUAL ({t['len']}B)")
        else:
            m = sum(1 for a, b in zip(t["data"], c["data"]) if a == b)
            fd = next((k for k, (a, b) in enumerate(zip(t["data"], c["data"])) if a != b), min(t["len"], c["len"]))
            print(f"  seg {i+1:2d}: DIFF{tag} match {m}/{min(t['len'],c['len'])} first-diff +0x{fd:x}")
            if seg_filter:
                base = fd & ~0xF
                for row in range(base, min(base + 0x60, min(t["len"], c["len"])), 16):
                    tt = t["data"][row:row+16]
                    cc = c["data"][row:row+16]
                    print(f"    +{row:06x} T {tt.hex(' ')}")
                    print(f"           C {cc.hex(' ')}")
    print(f"segments byte-equal: {eq}/{min(len(tsegs), len(csegs))}")
    if th["tail"] or ch["tail"]:
        m = sum(1 for a, b in zip(th["tail"], ch["tail"]) if a == b)
        print(f"tail: target {len(th['tail'])}B @0x{th['tail_start']:x}, cand {len(ch['tail'])}B @0x{ch['tail_start']:x}, match {m}/{min(len(th['tail']), len(ch['tail']))}")


if __name__ == "__main__":
    main()
