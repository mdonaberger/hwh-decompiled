#!/usr/bin/env python3
"""jjfood walk-IN oracle: do the VM walk-INS show multi-tick position interpolation?

Render side (recomp/target/user-corpus-smoke/jjfood/events.jsonl, 30 tps):
  animate 10 395 5 0 @ tick 193   walk-IN slot 10 -> (348,17)
  animate  6 395 5 0 @ tick 446   walk-IN slot  6 -> (328,16)
  animate  3 395 5 0 @ tick 631   walk-IN slot  3 -> (339,29)
Walk law (WalkScope): N = trunc(dist/speed) = trunc(395.03/8) = 49 ticks = 1.63 s
  = 3-4 frames @2 fps capture. Oracle: mid-stride frames (translation across >=2
  frames) vs single-tick snap (start frame then end frame, nothing between).

Capture: /tmp/mac9/corpus-golden/jjfood/frames (444 JPEGs @2fps), click at t+4.303s.
"""
import json
import os
import sys

import numpy as np
from PIL import Image

CAP = sys.argv[1] if len(sys.argv) > 1 else "/tmp/mac9/corpus-golden/jjfood/frames"
OUT = sys.argv[2] if len(sys.argv) > 2 else "golden/macos9/sessions/user-corpus-captures/jjfood"

DIFF_T = 0.25      # mean-abs-diff threshold for "frame changed" (full 1280x768)
PIX_T = 30         # per-pixel abs diff threshold for the mover mask
MIN_BLOB = 40      # min changed pixels to trust a centroid
WIN = (312, 60, 960, 548)  # game window bbox (x0,y0,x1,y1) incl title bar

frames = sorted(f for f in os.listdir(CAP) if f.startswith("f") and f.endswith(".jpg"))
n = len(frames)
print(f"frames: {n}")

x0, y0, x1, y1 = WIN
imgs = [np.asarray(Image.open(os.path.join(CAP, f)).convert("L").crop(WIN),
                   dtype=np.int16) for f in frames]

# ---- consecutive diffs -> cluster table ----
d1 = np.array([np.abs(imgs[i] - imgs[i - 1]).mean() for i in range(1, n)])
active = d1 > DIFF_T
clusters = []  # (start_frame_idx0, end_frame_idx0 inclusive)
i = 0
while i < len(active):
    if active[i]:
        j = i
        while j + 1 < len(active) and (active[j + 1] or
                                       (j + 2 < len(active) and active[j + 2])):
            j += 1
        clusters.append((i, j))  # frame idx0: i .. j+1
        i = j + 1
    else:
        i += 1

print(f"\ncluster table (diff>{DIFF_T}; cluster = run of changing frames)")
print("clu  frames(1-based)  len  maxd1")
for k, (a, b) in enumerate(clusters):
    print(f"{k:3d}  {a + 1:3d}-{b + 2:<3d}        {b - a + 2:3d}  {d1[a:b + 1].max():6.1f}")

# ---- per-cluster translation measurement ----
def mover_mask(a, b):
    d = np.abs(a.astype(np.int32) - b.astype(np.int32))
    return d > PIX_T


def centroid(m):
    ys, xs = np.nonzero(m)
    if len(xs) < MIN_BLOB:
        return None
    return float(xs.mean()), float(ys.mean()), len(xs)


print("\nper-cluster translation (signed-diff vs cluster pre-frame; centroid of |d|>30 px)")
print("clu  pre   frames      npx      cx       cy")
walks = []
for k, (a, b) in enumerate(clusters):
    pre = a - 1 if a > 0 else None
    if pre is None:
        continue
    rows = []
    for f in range(a, b + 2):
        c = centroid(mover_mask(imgs[f], imgs[pre]))
        rows.append((f + 1, c))
    xs = [c[0] for _, c in rows if c]
    if len(xs) >= 2:
        span = max(xs) - min(xs)
        tag = ""
        if span > 100:  # big horizontal translation: walk candidate
            tag = "  <== WALK?"
            walks.append((k, a, b, rows))
        print(f"{k:3d}  {pre + 1:3d} ", end="")
        for f, c in rows:
            if c:
                print(f"f{f}:({c[0]:6.1f},{c[1]:5.1f},{c[2]:5d})", end=" ")
        print(f"span={span:6.1f}{tag}")
    else:
        print(f"{k:3d}  {pre + 1:3d}  (npx<{MIN_BLOB})")

json.dump(
    {"clusters": [[int(a + 1), int(b + 2)] for a, b in clusters],
     "d1": [round(float(x), 2) for x in d1]},
    open(os.path.join(OUT, "cluster_table.json"), "w"))
print(f"\nwrote {OUT}/cluster_table.json")
