#!/usr/bin/env python3
"""seg_test.py — the phase-3 viability probe.

THE QUESTION THIS ANSWERS: src2's phase 3 assumes that the ORIGINAL
APPLICATION code (not just the Borland CRT) can be reproduced byte-for-byte
by writing C++ and compiling it with the pinned toolchain. That has never
been tested — the campaign has only ever rebuilt the CRT band (HH16 seg-1).

Until now, the only way to find out was to author a whole segment and
build it in the VM. This tool makes the probe CHEAP:

  1. It extracts a target segment's bytes (fixup-masked) from the target
     binary.
  2. It extracts the same segment's bytes from a CANDIDATE build.
  3. It reports the byte-equality, the first divergence, and a
     zone-by-zone breakdown, so a partially-reproducing segment shows
     exactly WHICH functions matched.

Usage:
  seg_test.py --target iso_extract/MAIN16.DLL --seg 27 \
              --candidate ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/MAIN16.EXE
  seg_test.py --target ... --seg 27 --candidate ... --functions FILE
              (a text file of "name  seg:off" lines to attribute zones)
"""
import argparse
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def load_functions(path):
    """Parse 'name  seg:off' or 'name @ seg:off' lines into a sorted
    list of (offset, name) for one segment."""
    out = []
    if not path or not os.path.exists(path):
        return out
    txt = open(path, errors="replace").read()
    for m in re.finditer(r"([A-Za-z_]\w*)\s*(?:@)?\s*(?:gid\s*)?([0-9a-f]{4})\s*:\s*([0-9a-f]{4})",
                         txt):
        out.append((int(m.group(3), 16), m.group(1)))
    return sorted(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", required=True)
    ap.add_argument("--seg", type=int, required=True)
    ap.add_argument("--candidate", required=True)
    ap.add_argument("--functions", default=None,
                    help="text file of 'name seg:off' entries to attribute zones")
    ap.add_argument("--json", default=None)
    a = ap.parse_args()

    ht, st = ne_segments(a.target)
    if a.seg < 1 or a.seg > len(st):
        raise SystemExit(f"target has only {len(st)} segments — seg{a.seg} out of range")
    if not os.path.exists(a.candidate):
        raise SystemExit(f"candidate {a.candidate} does not exist")
    hc, sc = ne_segments(a.candidate)
    T = st[a.seg - 1]
    C = sc[a.seg - 1] if a.seg <= len(sc) else None

    print(f"target     {a.target} seg{a.seg}: {T['len']}B  (gid 0x{T['gid']:04x})")
    if C is None:
        print(f"candidate {a.candidate} has only {len(sc)} segments — "
              f"NO segment {a.seg}")
        print("=> the candidate does not yet contain this segment.")
        return
    print(f"candidate  {a.candidate} seg{a.seg}: {C['len']}B")

    mt, mc = mask_of(T), mask_of(C)
    n = min(len(T["data"]), len(C["data"]))
    same = diff = wild = 0
    first = None
    for i in range(n):
        if mt[i] or mc[i]:
            wild += 1
            continue
        if T["data"][i] == C["data"][i]:
            same += 1
        else:
            diff += 1
            if first is None:
                first = i
    comparable = same + diff
    pct = 100.0 * same / comparable if comparable else 0.0
    print()
    print(f"comparable non-fixup bytes: {comparable}  (target tail "
          f"{len(T['data'])-n}B, candidate tail {len(C['data'])-n}B)")
    print(f"byte-equal: {same} = {pct:.2f}%   differ: {diff}   "
          f"fixup-masked: {wild}")
    if first is None:
        print("NO DIVERGENCE — segment is byte-identical (modulo fixups)")
    else:
        print(f"first divergence at 0x{first:04x} "
              f"({first}/{len(T['data'])} = {100*first/max(len(T['data']),1):.1f}% in)")
        lo = max(0, first - 8)
        print(f"  target    [{lo:04x}:{first+16:04x}] {T['data'][lo:first+16].hex()}")
        print(f"  candidate [{lo:04x}:{first+16:04x}] {C['data'][lo:first+16].hex()}")

    # per-function attribution
    if a.functions:
        fns = load_functions(a.functions)
        if fns:
            print(f"\nper-function attribution ({len(fns)} known offsets):")
            bounds = [(off, name) for off, name in fns]
            for idx, (off, name) in enumerate(bounds):
                end = bounds[idx + 1][0] if idx + 1 < len(bounds) else n
                if end > n:
                    end = n
                if end <= off:
                    continue
                s = d = 0
                for i in range(off, end):
                    if mt[i] or mc[i]:
                        continue
                    if T["data"][i] == C["data"][i]:
                        s += 1
                    else:
                        d += 1
                tot = s + d
                p = 100.0 * s / tot if tot else 0.0
                mark = "OK " if p >= 99.0 else ("~  " if p >= 50 else "XX ")
                print(f"  {mark}0x{off:04x} {name:34s} {s}/{tot} = {p:6.2f}%")

    if a.json:
        import json
        with open(a.json, "w") as f:
            json.dump({
                "target": a.target, "candidate": a.candidate, "seg": a.seg,
                "target_len": T["len"], "candidate_len": C["len"],
                "comparable": comparable, "same": same, "diff": diff,
                "pct": round(pct, 4), "first_diff": first,
            }, f, indent=2)
        print(f"json -> {a.json}")


if __name__ == "__main__":
    main()
