#!/usr/bin/env python3
"""Precise per-frame walker centroid for the three jjfood walk-INS.

For each walk: ref = last static frame before walk onset. mask = |frame-ref|>PIX_T.
Connected components (4-neigh, union-find) -> report each blob (npx, cx, cy);
the walker = largest blob (speech-title fades are separate/leftmost).
Also column-profile of the walker blob to cross-check x.
"""
import os
import sys

import numpy as np
from PIL import Image

CAP = "/tmp/mac9/corpus-golden/jjfood/frames"
WIN = (312, 60, 960, 548)
PIX_T = 30


def L(f):
    return np.asarray(Image.open(f"{CAP}/f{f:05d}.jpg").convert("L").crop(WIN),
                      dtype=np.int16)


def blobs(mask, min_npx=200):
    """4-neighbour connected components via BFS; returns list of (npx,cx,cy,x0,x1,y0,y1)."""
    h, w = mask.shape
    lab = np.zeros((h, w), dtype=np.int32)
    cur = 0
    out = []
    ys, xs = np.nonzero(mask)
    pts = set(zip(ys.tolist(), xs.tolist()))
    seen = set()
    for p in zip(ys.tolist(), xs.tolist()):
        if p in seen:
            continue
        cur += 1
        stack = [p]
        seen.add(p)
        comp = []
        while stack:
            y, x = stack.pop()
            comp.append((y, x))
            for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                q = (y + dy, x + dx)
                if 0 <= q[0] < h and 0 <= q[1] < w and q not in seen and mask[q]:
                    seen.add(q)
                    stack.append(q)
        if len(comp) >= min_npx:
            cy = sum(c[0] for c in comp) / len(comp)
            cx = sum(c[1] for c in comp) / len(comp)
            x0 = min(c[1] for c in comp); x1 = max(c[1] for c in comp)
            y0 = min(c[0] for c in comp); y1 = max(c[0] for c in comp)
            out.append((len(comp), cx, cy, x0, x1, y0, y1))
    return sorted(out, reverse=True)


def measure(walk_frames, ref_frame, tag):
    ref = L(ref_frame)
    print(f"\n=== {tag}: ref f{ref_frame}, frames {walk_frames} ===")
    print("frame | blob# npx    cx      cy     x0-x1    y0-y1")
    res = []
    for f in walk_frames:
        m = np.abs(L(f) - ref) > PIX_T
        bs = blobs(m)
        if not bs:
            print(f"f{f} | (no blob >=200px)")
            res.append((f, None))
            continue
        for i, (n, cx, cy, x0, x1, y0, y1) in enumerate(bs[:3]):
            print(f"f{f} | {i} {n:6d} {cx:7.1f} {cy:6.1f} {x0:3d}-{x1:3d}  {y0:3d}-{y1:3d}")
        res.append((f, bs[0]))
    return res


if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    if which in ("all", "1"):
        measure([17, 18, 19, 20, 21, 22, 23, 24], 16, "walk1 f16-24")
    if which in ("all", "2"):
        measure(list(range(159, 173)), 158, "walk2 f158-172")
    if which in ("all", "3"):
        measure(list(range(252, 264)), 251, "walk3 f252-263")
