#!/usr/bin/env python3
"""twin_map.py — HH16.EXE vs UNLOCK.EXE per-segment byte identity.

The campaign's core structural claim (decomp/PLAN.md §1 pillar 2) is that
HH16.EXE and UNLOCK.EXE are twin builds of ONE project, differing only in
a handful of "variant zones" (unlock-variant code + strings). That claim
decides phase 3's work order: every byte-identical segment is authored
ONCE, and only the variant zones need separate sources.

This tool MEASURES it: per ordinal, the byte-equality of the two segments
(after masking NE load-time fixup operands, which are loader-supplied and
therefore not linker-deterministic), plus the first-divergence offset.

Usage:  twin_map.py [--md OUT.md] [--json OUT.json]
"""
import argparse
import json
import os
import struct
import sys

SECTOR = 512
NE_SPAN = {0: 1, 1: 2, 2: 2, 3: 4}

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def ne_segments(path):
    """Return (header, [seg dicts]) for an NE image.

    Each seg: {ord, gid, off, len, flags, minalloc, data, fixups}
    TLINK 7.1 stores 0-based sector numbers: file offset = sec << align.
    """
    d = open(path, "rb").read()
    e = struct.unpack_from("<I", d, 0x3C)[0]
    if d[e:e + 2] != b"NE":
        raise SystemExit(f"{path}: not an NE image")
    w = lambda o: struct.unpack_from("<H", d, e + o)[0]
    nseg = w(0x1C)
    modrefs = w(0x1E)
    segtab = e + w(0x22)
    align = d[e + 0x32] or 9
    shift = 1 << align
    segs = []
    for i in range(nseg):
        so, ln, fl, mn = struct.unpack_from("<HHHH", d, segtab + i * 8)
        off = so * shift
        data = d[off:off + ln]
        # NE segment fixup table sits directly AFTER the segment image
        recs = []
        if off + ln + 2 <= len(d):
            cnt = struct.unpack_from("<H", d, off + ln)[0]
            for j in range(cnt):
                r = d[off + ln + 2 + j * 8: off + ln + 2 + j * 8 + 8]
                if len(r) < 8:
                    break
                flags = r[0]
                soff = struct.unpack_from("<H", r, 2)[0]
                recs.append((soff, NE_SPAN[flags & 3]))
        segs.append({
            "ord": i + 1, "gid": 0x1000 + 8 * i, "off": off, "len": ln,
            "flags": fl, "minalloc": mn, "data": data, "fixups": recs,
        })
    hdr = {
        "file": os.path.basename(path), "filesize": len(d), "nseg": nseg,
        "modrefs": modrefs, "linker": f"{d[e+2]}.{d[e+3]}",
        "heapstack": struct.unpack_from("<I", d, e + 0x30)[0],
        "entry_cs": d[e + 0x16], "entry_ip": w(0x14),
        "auto": w(0x0A), "flags": w(0x24),
    }
    return hdr, segs


def mask_of(seg):
    m = bytearray(len(seg["data"]))
    for off, span in seg["fixups"]:
        for k in range(off, min(off + span, len(m))):
            m[k] = 1
    return m


def compare(a, b):
    """Fixup-aware byte comparison of two segments."""
    da, db = a["data"], b["data"]
    ma, mb = mask_of(a), mask_of(b)
    n = min(len(da), len(db))
    same = diff = wild = 0
    first = None
    for i in range(n):
        if ma[i] or mb[i]:
            wild += 1
            continue
        if da[i] == db[i]:
            same += 1
        else:
            diff += 1
            if first is None:
                first = i
    return {
        "a_len": len(da), "b_len": len(db), "comparable": same + diff,
        "same": same, "diff": diff, "wild": wild,
        "pct": (100.0 * same / (same + diff)) if (same + diff) else 0.0,
        "first_diff": first,
        "identical": da == db,
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--hh16", default=os.path.join(ROOT, "iso_extract/HH16.EXE"))
    ap.add_argument("--unlock", default=os.path.join(ROOT, "unlock.exe"))
    ap.add_argument("--md", default=None, help="write a markdown report here")
    ap.add_argument("--json", default=None, help="write a machine report here")
    a = ap.parse_args()

    ha, sa = ne_segments(a.hh16)
    hb, sb = ne_segments(a.unlock)
    print(f"A {ha['file']}: {ha['nseg']} segs, {ha['filesize']}B, linker {ha['linker']}")
    print(f"B {hb['file']}: {hb['nseg']} segs, {hb['filesize']}B, linker {hb['linker']}")
    if ha["nseg"] != hb["nseg"]:
        raise SystemExit("segment-count mismatch")

    rows = []
    for x, y in zip(sa, sb):
        c = compare(x, y)
        c["ord"] = x["ord"]
        c["gid"] = x["gid"]
        c["hh16_len"] = x["len"]
        c["unlock_len"] = y["len"]
        c["flags_hh16"] = x["flags"]
        c["flags_unlock"] = y["flags"]
        rows.append(c)

    print()
    print(f"{'ord':>4} {'gid':>6} {'HH16':>7} {'UNLOCK':>7} {'eq%':>6} {'diffB':>6}  first")
    for r in rows:
        fd = "-" if r["first_diff"] is None else f"0x{r['first_diff']:04x}"
        flag = "IDENT" if r["identical"] else ""
        print(f"{r['ord']:>4} 0x{r['gid']:04x} {r['hh16_len']:>7} {r['unlock_len']:>7} "
              f"{r['pct']:>6.2f} {r['diff']:>6}  {fd} {flag}")

    ident = [r["ord"] for r in rows if r["identical"]]
    low = [r for r in rows if r["pct"] < 95.0]
    print()
    print(f"byte-identical segments ({len(ident)}): {ident}")
    print(f"segments below 95% ({len(low)}): "
          f"{[(r['ord'], round(r['pct'], 2)) for r in low]}")

    if a.json:
        with open(a.json, "w") as f:
            json.dump({"a": ha, "b": hb, "rows": rows}, f, indent=2)
        print(f"json -> {a.json}")

    if a.md:
        with open(a.md, "w") as f:
            f.write("# twin_map — HH16.EXE vs UNLOCK.EXE per-segment byte identity\n\n")
            f.write(f"Measured {ha['file']} vs {hb['file']} (linker {ha['linker']} both, "
                    f"{ha['nseg']} segments each). Equality is fixup-masked "
                    "(NE load-time reloc operands are loader-supplied, not "
                    "linker-deterministic).\n\n")
            f.write("| ord | gid | HH16 B | UNLOCK B | equal% | diff B | first diff | identical |\n")
            f.write("|---|---|---|---|---|---|---|---|\n")
            for r in rows:
                fd = "-" if r["first_diff"] is None else f"0x{r['first_diff']:04x}"
                f.write(f"| {r['ord']} | 0x{r['gid']:04x} | {r['hh16_len']} | "
                        f"{r['unlock_len']} | {r['pct']:.2f} | {r['diff']} | {fd} | "
                        f"{'yes' if r['identical'] else 'no'} |\n")
            f.write(f"\nByte-identical ordinals: {ident}\n")
            f.write(f"Below 95%: {[(r['ord'], round(r['pct'], 2)) for r in low]}\n")
        print(f"md -> {a.md}")


if __name__ == "__main__":
    main()
