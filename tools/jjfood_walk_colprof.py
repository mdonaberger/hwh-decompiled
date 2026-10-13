#!/usr/bin/env python3
"""Numeric column-profile ground truth for a walk window.

For each frame f in window: signed diff vs the previous frame, per-column mean of
|d| in the actor band; print the changed column ranges (>COL_T) + the appearing
side (columns where new > old) vs vanishing side (new < old).  Also vs the walk's
static pre-frame. Output is pure numbers - no vision model.
"""
import os
import sys

import numpy as np
from PIL import Image

CAP = "/tmp/mac9/corpus-golden/jjfood/frames"
WIN = (312, 60, 960, 548)
BAND = (40, 220)   # rows of the crop where walkers live (y 63-199 observed)
COL_T = 12         # per-column mean-abs threshold


def L(f):
    return np.asarray(Image.open(f"{CAP}/f{f:05d}.jpg").convert("L").crop(WIN),
                      dtype=np.int32)


def colprof(a, b):
    d = (b - a)[BAND[0]:BAND[1], :]           # signed
    ad = np.abs(d).mean(axis=0)               # per-column magnitude
    pos = np.where(d > 0, d, 0).mean(axis=0)  # appearing (brighter in new)
    neg = np.where(d < 0, -d, 0).mean(axis=0)  # vanishing
    return ad, pos, neg


def ranges(mask, min_run=6):
    out = []
    i = 0
    while i < len(mask):
        if mask[i]:
            j = i
            while j + 1 < len(mask) and (mask[j + 1] or mask[min(j + 4, len(mask) - 1)]):
                j += 1
            out.append((i, j))
            i = j + 1
        else:
            i += 1
    return [(a, b) for a, b in out if b - a >= min_run]


def report(frames, tag, ref=None):
    print(f"\n=== {tag} (band rows {BAND}, col thr {COL_T}) ===")
    prev = L(frames[0] - 1) if ref is None else L(ref)
    label = "prev" if ref is None else f"ref f{ref}"
    for f in frames:
        im = L(f)
        ad, pos, neg = colprof(prev, im)
        act = ranges(ad > COL_T)
        ap = ranges(pos > COL_T * 0.6)
        vn = ranges(neg > COL_T * 0.6)
        fmt = lambda rs: " ".join(f"{a}-{b}" for a, b in rs) or "-"
        cxc = (np.nonzero(ad > COL_T)[0].mean() if act else -1)
        print(f"f{f} vs {label}: changed {fmt(act)} | cx={cxc:6.1f} ncol={int((ad > COL_T).sum())}")
        print(f"      appear(brighter): {fmt(ap)} | vanish(darker): {fmt(vn)}")
        prev = im
        label = "prev"


if __name__ == "__main__":
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    ref = int(sys.argv[3]) if len(sys.argv) > 3 else None
    report(list(range(lo, hi + 1)), f"walk f{lo}-{hi}", ref)
