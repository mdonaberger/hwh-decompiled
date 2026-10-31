#!/usr/bin/env python3
"""app_probe.py — THE phase-3 viability probe.

THE QUESTION: src2's phase 3 assumes the ORIGINAL APPLICATION code (not
just the Borland CRT) can be reproduced byte-for-byte by writing C++ and
compiling it with the pinned toolchain. That has never been tested. The
campaign has only ever rebuilt HH16 seg-1 — the CRT band — which is
Borland's own code, not Theatrix's.

The answer decides whether the campaign is a year-long grind or a dead
end, and it is cheap to probe: pick ONE app segment, author its
functions, compile, and measure.

This tool does the MEASUREMENT half, and does it per-function so a
partial success is informative rather than a single opaque number.

It compares a candidate build's segment against the target's segment and
attributes the result to individual functions using the atlas's
"@ gid:off (FUN_...)" cites.

Usage:
  app_probe.py --target iso_extract/MAIN16.DLL --seg 27 \\
               --candidate ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/MAIN16.EXE \\
               --atlas src/sprite/actor_manager.cpp
"""
import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def atlas_cites(paths, gid):
    """(offset, name) for every atlas cite at this gid, sorted.

    The atlas writes the descriptive name immediately BEFORE the cite:
        // RegionOffset @ 10d0:0772 (FUN_10d0_0772) — ...
    so the name is recovered from the same line, falling back to the
    FUN_ id when the cite carries no descriptive name.
    """
    out = []
    for p in paths:
        if not os.path.exists(p):
            continue
        for line in open(p, errors="replace"):
            m = re.search(
                    r"([A-Za-z_][A-Za-z0-9_]*)?\s*@?\s*([0-9a-f]{4})\s*:\s*"
                    r"([0-9a-f]{4})\s*\(FUN_([0-9a-f]{4}_[0-9a-f]{4})\)", line)
            if not m:
                continue
            if int(m.group(2), 16) != gid:
                continue
            name = m.group(1) or m.group(4)
            out.append((int(m.group(3), 16), name))
    seen = {}
    for off, name in out:
        # prefer a descriptive name over a bare FUN_ id
        if off not in seen or (name != seen[off] and not seen[off].startswith("FUN_")):
            seen[off] = name
    return sorted(seen.items())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", required=True)
    ap.add_argument("--seg", type=int, required=True)
    ap.add_argument("--candidate", required=True)
    ap.add_argument("--atlas", action="append", default=[],
                    help="atlas .cpp files to cite (repeatable)")
    ap.add_argument("--json", default=None)
    a = ap.parse_args()

    ht, st = ne_segments(a.target)
    if a.seg < 1 or a.seg > len(st):
        print(f"target {a.target} has {len(st)} segments — seg{a.seg} is out of range")
        return 1
    T = st[a.seg - 1]
    print(f"target    {a.target} seg{a.seg}: {T['len']}B  gid 0x{T['gid']:04x}")

    if not os.path.exists(a.candidate):
        print(f"candidate {a.candidate} DOES NOT EXIST")
        return 1
    hc, sc = ne_segments(a.candidate)
    if a.seg > len(sc):
        print(f"candidate has {len(sc)} segments — no seg{a.seg} yet")
        print("(the candidate must contain the segment under test)")
        return 1
    C = sc[a.seg - 1]
    print(f"candidate {a.candidate} seg{a.seg}: {C['len']}B")

    mt, mc = mask_of(T), mask_of(C)
    n = min(len(T["data"]), len(C["data"]))
    same = diff = 0
    for i in range(n):
        if mt[i] or mc[i]:
            continue
        if T["data"][i] == C["data"][i]:
            same += 1
        else:
            diff += 1
    comp = same + diff
    pct = 100.0 * same / comp if comp else 0.0
    print(f"\nWHOLE SEGMENT: {same}/{comp} = {pct:.2f}% byte-equal")

    cites = atlas_cites(a.atlas, T["gid"])
    if not cites:
        print("no atlas cites for this gid — whole-segment number only")
        return 0

    print(f"\nPER-FUNCTION ({len(cites)} atlas cites at gid 0x{T['gid']:04x}):")
    rows = []
    for idx, (off, name) in enumerate(cites):
        end = cites[idx + 1][0] if idx + 1 < len(cites) else n
        end = min(end, n)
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
        mark = "OK" if p >= 99.0 else ("~ " if p >= 50 else "XX")
        rows.append({"off": off, "name": name, "pct": round(p, 2),
                     "same": s, "diff": d})
        print(f"  {mark} 0x{off:04x} {name:26s} {s:4d}/{tot:4d} = {p:6.2f}%")

    exact = sum(1 for r in rows if r["pct"] >= 99.0)
    print(f"\n  {exact}/{len(rows)} functions at >=99%")
    print(f"  {sum(1 for r in rows if r['pct'] < 50)}/{len(rows)} functions at <50%")

    if a.json:
        with open(a.json, "w") as f:
            json.dump({"target": a.target, "candidate": a.candidate,
                       "seg": a.seg, "gid": T["gid"],
                       "target_len": T["len"], "candidate_len": C["len"],
                       "whole_pct": round(pct, 4),
                       "functions": rows}, f, indent=2)
        print(f"json -> {a.json}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
