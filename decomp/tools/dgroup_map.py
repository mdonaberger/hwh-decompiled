#!/usr/bin/env python3
"""dgroup_map.py — structure map of the two EXE DGROUP data segments
(NE segment-table row 43 = atlas gid 0x1150: HH16 0x8ED2B, UNLOCK 0x85BAB).

Host-side, read-only, no compilers/VM. The DGROUP derivation ticket's
scanner: classifies every byte region of both segments into
string-literal / index-record (off+len words) / initialized-static /
zero (BSS), enumerates zero runs, cross-references the campaign's named
DGROUP statics, and analyses the ordering + off/len-table structure.

NE table law (verified 2026-10-21): the segment-table offset word is at
ne+0x22 = 0x40 for BOTH EXEs (HH16.exe, UNLOCK.EXE). NOTE:
tools/dis_ne.py's _PINNED_TABLE_REL for UNLOCK.EXE (rel=0x20, base=5)
is a co-transposed view of rows 1-39 only — true rows 40-43 (the tail
RTL band + the 16B DATA cell + this DGROUP) are invisible under it.
Any cite to UNLOCK gid 0x1140/0x1148/0x1150 through that pin is wrong.

Usage:
  python3 decomp/tools/dgroup_map.py                 # full analysis to stdout
  python3 decomp/tools/dgroup_map.py --json OUT.json # machine dump alongside
"""
import argparse
import json
import struct
import sys

ROWS = {"HH16.exe": 43, "UNLOCK.EXE": 43}

# Campaign-named DGROUP addresses to cross-reference (label, provenance).
NAMED_STATICS = [
    (0x000A, "low anchor block cell (last-classes §1.2)"),
    (0x0010, "live-count / __RefDestructorCount dword low (ctor3 §6, NEW-5)"),
    (0x0012, "live-count dword high"),
    (0x0014, "EH chain head / exception-state word (eh-shape, TOOLCHAIN NEW-3)"),
    (0x001A, "heap-guard magic 0xFEED word (last-classes §1.2)"),
    (0x0030, "unresolved low cell (ticket probe)"),
    (0x4DEE, "getter/setter slot 1 of 6 (1140 census 0xa2d..0xacb)"),
    (0x4DF0, "getter/setter slot 3 of 6 (stub @0xa4a)"),
    (0x4DF8, "getter/setter slot 6 of 6 (stub @0xacb)"),
    (0x1312, "named DGROUP static (app-window4 [0x1312])"),
    (0x1316, "gTokenOff (crosswalk-fill / MC3A0 extern renders)"),
    (0x3F5C, "named DGROUP static (last-classes seg1 push [0x3f5c])"),
    (0x62D6, "API2 table base (M0.CPP near-abs idiom)"),
    (0x6350, "API1 base off (M0.CPP [0x6350])"),
    (0x6352, "API1 base seg (M0.CPP [0x6352])"),
    (0x8E00, "0x8e00-region LDATA base probe"),
]


def ne_segments(data, name):
    ne = struct.unpack_from("<I", data, 0x3C)[0]
    assert data[ne:ne + 2] == b"NE", "not NE"
    count = struct.unpack_from("<H", data, ne + 0x1C)[0]
    align = struct.unpack_from("<H", data, ne + 0x32)[0] or 9
    rel = struct.unpack_from("<H", data, ne + 0x22)[0]
    rows = []
    for i in range(count):
        soff, slen, flags, minal = struct.unpack_from("<HHHH", data, ne + rel + i * 8)
        rows.append((i + 1, soff << align, slen, flags))
    return rows


def seg_with_relocs(data, name, row_no):
    """Returns (seg_bytes, mask, data_start, relocs) where mask[b] != 0 marks
    a loader-fixup operand byte (NE load image supplies these; string/raw
    analysis must treat them as wildcards).

    Law (director-verified 2026-10-21 vs HH16/UNLOCK ord 43): the segment
    image starts exactly at soff<<align — NO pre-image relocation block.
    When segment flags carry RELOCINFO (0x0100) a POST-image table follows:
    WORD count + count 8-byte records of (stype byte, rflags byte,
    chain/source-offset word, target dword seg:off). stype 3 = PTR32 (mask 4 bytes — offset AND segment words; DGPRB
    probe 2026-10-21). HH16 ord 43: count 144; UNLOCK: 140."""
    rows = ne_segments(data, name)
    num, off, slen, flags = rows[row_no - 1]
    seg = data[off:off + slen]
    recs = []
    p = off + slen
    if flags & 0x0100:
        count = struct.unpack_from("<H", data, p)[0]
        p += 2
        for _ in range(count):
            stype, rflags = data[p], data[p + 1]
            soff = struct.unpack_from("<H", data, p + 2)[0]
            size = {0: 1, 1: 2, 2: 4, 3: 4, 4: 6, 5: 4}.get(stype, 2)
            recs.append((soff, size, stype | (rflags << 8)))
            p += 8
    mask = bytearray(len(seg))
    for soff, size, _f in recs:
        if soff + size <= len(mask):
            for b in range(size):
                mask[soff + b] = 1
    return seg, mask, off, recs, slen, flags


PRINT_LO, PRINT_HI = 0x20, 0x7E


def is_print(b):
    return PRINT_LO <= b <= PRINT_HI


def scan_strings(seg, mask, min_len=1):
    """All maximal printable+NUL runs with no masked bytes, non-greedy left
    to right, NOT inside a longer run. Returns list of (start, end) with
    end exclusive of the NUL (text = seg[start:end])."""
    out, i, n = [], 0, len(seg)
    while i < n:
        if mask[i] or not is_print(seg[i]):
            i += 1
            continue
        j = i
        while j < n and not mask[j] and is_print(seg[j]):
            j += 1
        # i..j printable run; a string needs the run NUL-terminated
        if j < n and not mask[j] and seg[j] == 0 and (j - i) >= min_len:
            out.append((i, j))
            i = j + 1
        else:
            i = i + 1 if j == i else j
    return out


def classify(seg, mask, min_len=2):
    """Sequential greedy walk. Returns list of regions:
    (start, end, kind, payload). kind in
    str / rec / rec_rev / zrun / raw."""
    n = len(seg)
    strings = scan_strings(seg, mask, min_len)
    s_at = {a: (a, b) for a, b in strings}
    regions, i = [], 0
    while i < n:
        if seg[i] == 0 and not mask[i]:
            j = i
            while j < n and seg[j] == 0 and not mask[j]:
                j += 1
            regions.append((i, j, "zrun", j - i))
            i = j
            continue
        if i in s_at:
            a, b = s_at[i]
            regions.append((i, b + 1, "str", seg[i:b]))
            i = b + 1
            continue
        if i + 4 <= n and not any(mask[i:i + 4]):
            w0, w1 = struct.unpack_from("<HH", seg, i)
            rec = None
            # orientation 1: w0=off -> a string, w1=len
            if 1 < w0 < n and w0 in s_at:
                a, b = s_at[w0]
                slen = b - a
                if w1 in (slen, slen + 1):
                    rec = ("rec", (w0, w1, slen))
            if rec:
                regions.append((i, i + 4, rec[0], rec[1]))
                i += 4
                continue
        regions.append((i, i + 1, "raw", seg[i]))
        i += 1
    return regions


def merge_regions(regions, gap=0):
    """Aggregate contiguous same-kind regions into macro-regions."""
    out = []
    for start, end, kind, payload in regions:
        if out and out[-1][2] == kind and start - out[-1][1] <= gap:
            s, e, k, pl = out[-1]
            out[-1] = (s, end, k, pl)
        else:
            out.append((start, end, kind, payload))
    return out


def region_summary(regions):
    agg = {}
    for start, end, kind, payload in regions:
        s, e, c = agg.get(kind, (0, 0, 0))
        agg[kind] = (s + 1, e + end - start, c)
    return agg


def named_static_report(seg, mask, regions):
    def owner(addr):
        for start, end, kind, _p in regions:
            if start <= addr < end:
                return f"{kind} region [{start:#06x},{end:#06x})"
        return "?"
    rows = []
    for addr, label in NAMED_STATICS:
        if addr + 4 <= len(seg):
            w = struct.unpack_from("<HH", seg, addr)
            b = seg[addr:addr + 8].hex()
            masked = " MASKED" if any(mask[addr:addr + 4]) else ""
            rows.append((addr, label, b, w, masked, owner(addr)))
    return rows


def analyze(path, row_no, min_len):
    data = open(path, "rb").read()
    seg, mask, dstart, recs, slen, flags = seg_with_relocs(data, path, row_no)
    print(f"== {path} row {row_no}: file {dstart:#x} len {slen:#x} "
          f"({slen}B) flags {flags:#06x} relocs {len(recs)}")
    for r in recs[:12]:
        print(f"   reloc off={r[0]:#06x} size={r[1]} flag={r[2]:#06x}")
    regions = classify(seg, mask, min_len)
    counts = region_summary(regions)
    print("   region kinds:", {k: f"{c[0]} regions, {c[1]}B" for k, c in counts.items()})
    # zero runs >= 4
    zr = [(s, e - s) for s, e, k, p in regions if k == "zrun" and (e - s) >= 4]
    big = [(s, l) for s, l in zr if l >= 16]
    print(f"   zero runs >=16B: {[(hex(s), l) for s, l in big][:12]}")
    print(f"   zero runs >=4B count: {len(zr)}, zero bytes total: "
          f"{sum(l for _, l in zr)}")
    # named statics
    for addr, label, b, w, m, own in named_static_report(seg, mask, regions):
        print(f"   [{addr:#06x}] {b:<16} words={w[0]:#06x},{w[1]:#06x}{m}  {own}  {label}")
    return seg, mask, regions


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--hh16", default="HH16.exe")
    ap.add_argument("--unlock", default="unlock.exe")
    ap.add_argument("--row", type=int, default=43)
    ap.add_argument("--min-len", type=int, default=2)
    ap.add_argument("--json")
    args = ap.parse_args()
    result = {}
    for path in (args.hh16, args.unlock):
        seg, mask, regions = analyze(path, args.row, args.min_len)
        result[path] = {
            "len": len(seg),
            "regions": [[s, e, k, (p if isinstance(p, int) else
                                   (list(p) if k == "rec" else None))]
                        for s, e, k, p in regions],
            "strings": [s.hex() for s, e, k, p in regions if k == "str" for s in [p]],
        }
    if args.json:
        with open(args.json, "w") as f:
            json.dump(result, f, indent=1)
        print("json ->", args.json)


if __name__ == "__main__":
    main()
