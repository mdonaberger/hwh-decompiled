#!/usr/bin/env python3
"""Full-capture movement census: every frame pair, connected components >500 px.

Output: one line per frame-pair with the components (npx, cx, cy, bbox). This is
the definitive 'what moved when' table for the jjfood golden.
"""
import os

import numpy as np
from PIL import Image

CAP = "/tmp/mac9/corpus-golden/jjfood/frames"
WIN = (312, 60, 960, 548)
PIX_T = 30
MIN_NPX = 500


def L(f):
    return np.asarray(Image.open(f"{CAP}/f{f:05d}.jpg").convert("L").crop(WIN),
                      dtype=np.int32)


def comps(mask):
    h, w = mask.shape
    ys, xs = np.nonzero(mask)
    seen = set()
    out = []
    for p in zip(ys.tolist(), xs.tolist()):
        if p in seen:
            continue
        stack = [p]
        seen.add(p)
        n = 0
        sx = sy = 0
        x0 = x1 = p[1]
        y0 = y1 = p[0]
        while stack:
            y, x = stack.pop()
            n += 1
            sx += x
            sy += y
            x0 = min(x0, x); x1 = max(x1, x)
            y0 = min(y0, y); y1 = max(y1, y)
            for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                q = (y + dy, x + dx)
                if 0 <= q[0] < h and 0 <= q[1] < w and q not in seen and mask[q]:
                    seen.add(q)
                    stack.append(q)
        if n >= MIN_NPX:
            out.append((n, sx / n, sy / n, x0, x1, y0, y1))
    return sorted(out, reverse=True)


frames = sorted(f for f in os.listdir(CAP) if f.startswith("f") and f.endswith(".jpg"))
n = len(frames)
imgs = [L(i) for i in range(1, n + 1)]  # f00001.. -> index 0
print("pair  components (npx cx cy x0-x1 y0-y1)")
for i in range(1, n):
    d = np.abs(imgs[i] - imgs[i - 1]) > PIX_T
    if d.sum() < MIN_NPX:
        continue
    cs = comps(d)
    if not cs:
        continue
    s = " ".join(f"[{c[0]} {c[1]:.0f},{c[2]:.0f} {c[3]}-{c[4]},{c[5]}-{c[6]}]" for c in cs[:4])
    print(f"{i+1:3d}  {s}")
