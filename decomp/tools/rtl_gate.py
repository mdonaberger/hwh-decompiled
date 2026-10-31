#!/usr/bin/env python3
"""rtl_gate.py — the phase-1 RTL byte-match gate.

Compares a code segment of a candidate build against the golden target
segment by aligning long equal byte runs (the RTL links in deterministic
order; a matching (compiler, flags) tuple shows up as long common runs
covering most of the band). Reloc-patch sites produce short breaks —
that is expected; the run-coverage metric tolerates them.

Usage: rtl_gate.py TARGET CANDIDATE [--tseg N] [--cseg N] [--minrun 16]
Default segments: ordinal 1 of each file.
"""
import struct
import sys

SECTOR = 512


def seg_data(path, ordinal):
    d = open(path, "rb").read()
    e = struct.unpack("<I", d[0x3c:0x40])[0]
    n = struct.unpack("<H", d[e+0x1c:e+0x1e])[0]
    assert ordinal <= n, f"{path}: only {n} segments"
    segtab = e + struct.unpack("<H", d[e+0x22:e+0x24])[0]
    o, ln, fl, mn = struct.unpack("<HHHH", d[segtab+(ordinal-1)*8:segtab+(ordinal-1)*8+8])
    return d[(o-1)*SECTOR:(o-1)*SECTOR+ln] if o else b""


def common_runs(a, b, minrun):
    """Yield (off_a, off_b, len) for every maximal equal run >= minrun,
    computed greedily via dict of first-byte positions (good enough for
    20KB bands; O(n * avg_collisions))."""
    from collections import defaultdict
    pos = defaultdict(list)
    for j, ch in enumerate(b):
        pos[ch].append(j)
    i = 0
    n = len(a)
    while i < n:
        cands = pos.get(a[i], ())
        best = None
        for j in cands:
            # extend
            k = 1
            while i + k < n and j + k < len(b) and a[i+k] == b[j+k]:
                k += 1
            if k >= minrun and (best is None or k > best[2]):
                best = (i, j, k)
        if best:
            yield best
            i += best[2]
        else:
            i += 1


def main():
    args = sys.argv[1:]
    minrun = int(args[args.index("--minrun")+1]) if "--minrun" in args else 16
    tseg = int(args[args.index("--tseg")+1]) if "--tseg" in args else 1
    cseg = int(args[args.index("--cseg")+1]) if "--cseg" in args else 1
    target, cand = args[0], args[1]
    a = seg_data(target, tseg)
    b = seg_data(cand, cseg)
    runs = list(common_runs(a, b, minrun))
    cov = sum(r[2] for r in runs)
    print(f"target seg{tseg}: {len(a)}B   candidate seg{cseg}: {len(b)}B   minrun={minrun}")
    print(f"common runs >= {minrun}B: {len(runs)}  covering {cov}B = {100*cov/min(len(a),len(b)):.1f}% of the shorter band")
    for (oa, ob, l) in sorted(runs, key=lambda r: -r[2])[:12]:
        print(f"  run {l:5d}B  target@0x{oa:x}  cand@0x{ob:x}")
    if cov / min(len(a), len(b)) > 0.80:
        print("GATE: PASS-ish — same RTL family; proceed to per-function diff")
    else:
        print("GATE: FAIL — different RTL/flags; try next candidate")


if __name__ == "__main__":
    main()
