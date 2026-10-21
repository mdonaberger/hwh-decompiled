#!/usr/bin/env python3
"""twin_local.py — LOCAL-SHIFT alignment of the HH16/UNLOCK twin segments.

WHY THIS EXISTS: `twin_map.py` (positional) reports twin segments as
"3% identical" when they are the SAME CODE. `twin_shift.py` (single
global shift) fixes that only when the shift is constant — but in a
linked segment the shift is CUMULATIVE: it changes at every module
whose size differs between the two builds. Ord 31 (0x10f0) is the
extreme case: the shift is -1 at 0x100, -39 at 0x400, -68 from 0x600
onward, and the segment is ~99% identical once each region is aligned
to ITS OWN shift.

This tool walks the segment in windows, finds the best local shift for
each window, and reports the piecewise alignment. The result is the
honest answer to "is this segment a genuine code variant, or the same
code with differently-sized modules upstream?"

Method per window:
  - for each candidate shift d, count byte-equality of the window
    against the twin at offset+d (fixup-masked)
  - take the best d
  - report (offset, size, best shift, match %)

A segment whose windows are all >=95% at SOME shift is the same code,
re-laid-out — NOT a variant. It is authored ONCE, plus a size-matched
twin.

Usage: twin_local.py [--ord N ...] [--window 0x400]
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def window_score(a, b, ma, mb, lo, hi, d):
    same = compared = 0
    for i in range(lo, hi):
        j = i + d
        if j < 0 or j >= len(b):
            continue
        if ma[i] or mb[j]:
            continue
        compared += 1
        if a[i] == b[j]:
            same += 1
    return same, compared


def analyse(A, B, window=0x400, max_shift=600):
    ma, mb = mask_of(A), mask_of(B)
    a, b = A["data"], B["data"]
    out = []
    lo = 0
    n = len(a)
    while lo < n:
        hi = min(lo + window, n)
        best = (0, -1, 0)
        for d in range(-max_shift, max_shift + 1):
            same, compared = window_score(a, b, ma, mb, lo, hi, d)
            if compared:
                pct = same / compared
                if pct > best[1]:
                    best = (d, pct, compared)
        out.append((lo, hi - lo, best[0], best[1] * 100, best[2]))
        lo = hi
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--hh16", default=os.path.join(ROOT, "iso_extract/HH16.EXE"))
    ap.add_argument("--unlock", default=os.path.join(ROOT, "unlock.exe"))
    ap.add_argument("--ord", type=int, action="append", default=[])
    ap.add_argument("--window", type=lambda s: int(s, 0), default=0x400)
    ap.add_argument("--max-shift", type=int, default=600)
    a = ap.parse_args()

    ha, sa = ne_segments(a.hh16)
    hb, sb = ne_segments(a.unlock)
    ords = a.ord or list(range(1, len(sa) + 1))

    summary = []
    for o in ords:
        A, B = sa[o - 1], sb[o - 1]
        rows = analyse(A, B, a.window, a.max_shift)
        # overall: sum the per-window best
        same = sum(r[3] * r[4] / 100 for r in rows)
        comp = sum(r[4] for r in rows)
        overall = 100.0 * same / comp if comp else 0.0
        shifts = sorted(set(r[2] for r in rows))
        verdict = ("IDENTICAL" if overall >= 99.5 else
                   "SAME CODE, re-laid out" if overall >= 95 else
                   "near-identical" if overall >= 88 else "GENUINE VARIANT")
        summary.append((o, A["gid"], A["len"], B["len"], overall, shifts, verdict))
        print(f"ord {o:>2} 0x{A['gid']:04x} {A['len']:>6}/{B['len']:<6} "
              f"local-shift match {overall:6.2f}%  shifts={shifts}  {verdict}")
        if a.ord:
            for lo, sz, d, pct, c in rows:
                print(f"      0x{lo:04x}+0x{sz:04x}  shift {d:+5d}  "
                      f"{pct:6.2f}%  (n={c})")

    print()
    print("=== SUMMARY (local-shift aligned) ===")
    variant = [s for s in summary if s[6] == "GENUINE VARIANT"]
    relaid = [s for s in summary if s[6] == "SAME CODE, re-laid out"]
    ident = [s for s in summary if s[6] == "IDENTICAL"]
    near = [s for s in summary if s[6] == "near-identical"]
    print(f"  identical            ({len(ident):2d}): {[s[0] for s in ident]}")
    print(f"  same code, re-laid   ({len(relaid):2d}): {[s[0] for s in relaid]}")
    print(f"  near-identical       ({len(near):2d}): {[s[0] for s in near]}")
    print(f"  GENUINE VARIANT      ({len(variant):2d}): {[s[0] for s in variant]}")
    vb = sum(s[2] for s in variant)
    rb = sum(s[2] for s in relaid)
    print(f"  bytes in genuine-variant segments: {vb} of {sum(s[2] for s in summary)}"
          f"  ({100*vb/sum(s[2] for s in summary):.1f}%)")
    print(f"  bytes that are re-laid-out only:    {rb}")


if __name__ == "__main__":
    main()
