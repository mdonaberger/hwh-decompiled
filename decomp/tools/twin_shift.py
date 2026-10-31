#!/usr/bin/env python3
"""twin_shift.py — SHIFT-AWARE comparison of the HH16/UNLOCK twin segments.

WHY: `twin_map.py` compares the two binaries positionally, which reports
a segment as "3% identical" when it is actually the SAME CODE at a
different offset. The twin build differs in module SIZES, so once one
module is a few bytes longer, every module after it is shifted, and a
positional diff reports near-total divergence.

This tool re-aligns the two segments: for a range of candidate shifts it
measures the byte-equality of the overlapping content, and reports the
best shift and the residual under that alignment.

A segment that is 98%+ equal under some shift is NOT a code variant —
it is the same code with one differently-sized module upstream. That
changes the phase-3 work order completely: such a segment is authored
ONCE and the twin gets a size-matched variant, not a second source.

Usage: twin_shift.py [--ord N] [--target ...] [--unlock ...]
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from twin_map import ne_segments, mask_of

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def best_shift(a, b, lo, hi, max_shift=512):
    """Best (shift, same, compared) over candidate shifts."""
    ma, mb = mask_of(a), mask_of(b)
    best = (0, -1, 0, 0)
    for d in range(-max_shift, max_shift + 1):
        same = compared = 0
        for i in range(lo, hi):
            j = i + d
            if j < 0 or j >= len(b["data"]):
                continue
            if ma[i] or mb[j]:
                continue
            compared += 1
            if a["data"][i] == b["data"][j]:
                same += 1
        if compared and (same / compared) > (best[1] / best[2] if best[2] else 0):
            best = (d, same, compared, compared - same)
    return best


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--hh16", default=os.path.join(ROOT, "iso_extract/HH16.EXE"))
    ap.add_argument("--unlock", default=os.path.join(ROOT, "unlock.exe"))
    ap.add_argument("--ord", type=int, action="append", default=[],
                    help="segment ordinal(s) to analyse (repeatable)")
    ap.add_argument("--all", action="store_true",
                    help="analyse every segment")
    ap.add_argument("--max-shift", type=int, default=512)
    a = ap.parse_args()

    ha, sa = ne_segments(a.hh16)
    hb, sb = ne_segments(a.unlock)
    ords = a.ord or (list(range(1, len(sa) + 1)) if a.all else [])

    print(f"{'ord':>4} {'gid':>6} {'bytes':>12} {'pos%':>7} {'best%':>7} "
          f"{'shift':>6}  verdict")
    for o in ords:
        A, B = sa[o - 1], sb[o - 1]
        # positional
        ma, mb = mask_of(A), mask_of(B)
        n = min(len(A["data"]), len(B["data"]))
        same = compared = 0
        for i in range(n):
            if ma[i] or mb[i]:
                continue
            compared += 1
            if A["data"][i] == B["data"][i]:
                same += 1
        pos = 100.0 * same / compared if compared else 0.0
        # shift-aware
        d, s, c, _ = best_shift(A, B, 0, len(A["data"]), a.max_shift)
        best = 100.0 * s / c if c else 0.0
        if best >= 98.0:
            verdict = "SAME CODE, different size upstream" if d else "IDENTICAL"
        elif best >= 90.0:
            verdict = "near-identical under shift"
        else:
            verdict = "GENUINE VARIANT"
        print(f"{o:>4} 0x{A['gid']:04x} {A['len']:>5}/{B['len']:<6} "
              f"{pos:>6.1f}% {best:>6.1f}% {d:>+6}  {verdict}")


if __name__ == "__main__":
    main()
