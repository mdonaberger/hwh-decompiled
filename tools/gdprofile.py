#!/usr/bin/env python3
"""gdprofile.py CANDIR [GDIR] — read a goldendiff report + the frames it scored.

Prints, for one capture of a play:
  * the scene-paint tick (stage-canvas coverage step) and the coverage profile
  * per-1000-tick MAE buckets from a goldendiff --json report
  * the content-rate law: which golden tick each sampled candidate frame
    best matches (whole-manifest search) — the play's progress vs the golden's
  * the active-content crop law check (the golden plane + 3 rows)

Usage:
  gdprofile.py CANDIR --json REPORT.json [--golden DIR] [--samples 6]
Defaults: golden = golden/macos9/sessions/bioclass-vm-capture,
crop-golden 316,87,956,542 (the measured plane + 3), crop-candidate 0,5,640,460.
"""
import argparse
import glob
import json
import os
import sys

import numpy as np
from PIL import Image

GOLDEN_DEF = "golden/macos9/sessions/bioclass-vm-capture"
CROP_GOLDEN = (316, 87, 956, 542)     # measured plane (316,84,956,539) + 3 rows
CROP_CAND = (0, 5, 640, 460)          # our 640x460 client, aligned window
STAGE = (0, 280, 0, 520)              # the stage-canvas band (rows, cols)


def load_pair(path, crop):
    return np.asarray(Image.open(path).convert("RGB").crop(crop), dtype=np.int16)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("candir")
    ap.add_argument("--json", dest="report", help="goldendiff --json report")
    ap.add_argument("--golden", default=GOLDEN_DEF)
    ap.add_argument("--samples", type=int, default=6)
    opt = ap.parse_args()

    fs = sorted(glob.glob(os.path.join(opt.candir, "frames", "t*.png")))
    if not fs:
        sys.exit(f"{a.candir}: no frames/t*.png (run work/drive.sh first)")
    ticks = [int(os.path.basename(f)[1:6]) for f in fs]
    print(f"frames={len(fs)} span={ticks[0]}..{ticks[-1]} "
          f"({(ticks[-1] - ticks[0]) / 30:.1f} s at 30 Hz)")

    # 1. coverage profile -> the scene-paint tick
    prev, paint = None, None
    for f in fs[:: max(1, len(fs) // 60)]:
        img = load_pair(f, CROP_CAND)
        cov = (img[STAGE[0]:STAGE[1], STAGE[2]:STAGE[3]].sum(axis=2) > 40).mean()
        if prev is None or abs(cov - prev) > 0.05:
            print(f"  coverage step at tick {int(os.path.basename(f)[1:6])}: {cov:.3f}")
            if prev is not None and cov > 0.5 and paint is None:
                paint = int(os.path.basename(f)[1:6])
            prev = cov

    # 2. the goldendiff report's phase buckets
    if opt.report:
        d = json.load(open(opt.report))
        print(f"goldendiff: pairs={d['pairs']} skipped={d['skipped']} "
              f"mean_mae={d['mean_mae']:.3f} max_mae={d['max_mae']:.3f}")
        fr = d["frames"]
        t = np.array([r["tick"] for r in fr])
        m = np.array([r["mae"] for r in fr])
        for lo in range(0, int(t.max()) + 1, 1000):
            sel = (t >= lo) & (t < lo + 1000)
            if sel.sum():
                print(f"  ticks {lo:5d}-{lo + 999:5d}: n={sel.sum():3d} "
                      f"mean={m[sel].mean():6.2f} min={m[sel].min():6.2f}")
        if paint is not None:
            pre, post = m[t < paint], m[t >= paint]
            if len(pre) and len(post):
                print(f"  pre-paint n={len(pre)} mean={pre.mean():.2f} | "
                      f"post-paint n={len(post)} mean={post.mean():.2f}")

    # 3. the content-rate law
    man = {}
    for line in open(os.path.join(opt.golden, "vm_manifest.tsv")):
        f, tk = line.split("\t")
        man[int(tk)] = f.strip()
    g = {tk: load_pair(os.path.join(opt.golden, f), CROP_GOLDEN)
         for tk, f in man.items()}
    step = max(1, len(fs) // opt.samples)
    for f in fs[::step][: opt.samples]:
        tk = int(os.path.basename(f)[1:6])
        c = load_pair(f, CROP_CAND)
        best = min(((np.abs(gg - c).mean(), gt) for gt, gg in g.items()))
        print(f"  cand tick {tk:5d} -> golden tick {best[1]:5d} (MAE {best[0]:.2f})"
              + (f"  rate {best[1] / tk:.2f}x" if tk else ""))


main()
