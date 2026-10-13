#!/usr/bin/env python3
"""Follow-up probe for corpus decomposition: verify R-side darkness with PIL
(third decoder), per-region G/R luma means+std, and row/col profiles."""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import demo_floor_analysis as dfa
import corpus_residual_decomp as crd

REPO = dfa.REPO
CAP = os.path.join(REPO, "golden/macos9/sessions/user-corpus-captures")
PLAY = sys.argv[1] if len(sys.argv) > 1 else "jjfood"
TICK = int(sys.argv[2]) if len(sys.argv) > 2 else 4656
FRAME = int(sys.argv[3]) if len(sys.argv) > 3 else TICK - 3

vm = os.path.join(CAP, PLAY)
gpath = None
with open(os.path.join(vm, "vm_manifest.tsv")) as f:
    for line in f:
        p, t = line.rstrip("\n").split("\t")
        if int(t) == TICK:
            gpath = os.path.join(vm, p)
            break
rpng = os.path.join(REPO, "recomp/target/%s-lut/frames/%06d.png" % (PLAY, FRAME))
print("golden:", gpath)
print("render:", rpng)

# --- PIL cross-check on the render PNG (independent decoder)
im = Image.open(rpng)
print("render PNG mode=%s size=%s" % (im.mode, im.size))
L = np.asarray(im.convert("L"), float)
print("PIL L: mean %.2f std %.2f min %.0f max %.0f" % (L.mean(), L.std(), L.min(), L.max()))
a = np.asarray(im.convert("RGB"), float)
print("PIL RGB means: R %.1f G %.1f B %.1f" % (a[..., 0].mean(), a[..., 1].mean(), a[..., 2].mean()))

gim = Image.open(gpath)
print("golden mode=%s size=%s" % (gim.mode, gim.size))
GL = np.asarray(gim.convert("L"), float)
print("PIL golden L mean %.2f std %.2f" % (GL.mean(), GL.std()))

# --- chain decode both sides at 640x455 and report per-region stats
dfa.TMP = os.path.join(REPO, "recomp/target/corpus-resid")
dfa.CROP = (316, 84, 957, 539)
mid = np.asarray(dfa.mid_luma_640x455(gpath, resample=True, display=True), float).reshape(455, 640)
print("golden mid 640x455: mean %.2f std %.2f" % (mid.mean(), mid.std()))

rr, rg, rb = crd.png_rgb_640x455(rpng)
rmid = 0.299 * rr + 0.587 * rg + 0.114 * rb
print("render mid 640x455: mean %.2f std %.2f" % (rmid.mean(), rmid.std()))

REGS = [("top_chrome", (0, 0, 640, 21)), ("port", (70, 22, 570, 271)),
        ("caption_band", (70, 271, 570, 450)), ("bottom_chrome", (0, 450, 640, 455)),
        ("side_L", (0, 21, 70, 271)), ("side_R", (570, 21, 640, 271))]
print("\nregion         |  G mean  G std |  R mean  R std | mean|d|")
for nm, (x0, y0, x1, y1) in REGS:
    g = mid[y0:y1, x0:x1]
    r = rmid[y0:y1, x0:x1]
    print("%-14s | %7.2f %6.2f | %7.2f %6.2f | %7.2f"
          % (nm, g.mean(), g.std(), r.mean(), r.std(), np.abs(g - r).mean()))

print("\nrow bands (30 rows): G/R means")
for y in range(0, 455, 30):
    print("  rows %3d-%3d: G %6.1f | R %6.1f"
          % (y, y + 29, mid[y:y + 30].mean(), rmid[y:y + 30].mean()))

print("\nport column bands (60 cols): G/R means")
for x in range(70, 570, 60):
    print("  cols %3d-%3d: G %6.1f | R %6.1f"
          % (x, x + 59, mid[22:271, x:x + 60].mean(), rmid[22:271, x:x + 60].mean()))

ys, xs = np.nonzero(rmid > 140)
if len(ys):
    print("\nrender bright (>140): %d px, bbox x %d..%d y %d..%d"
          % (len(ys), xs.min(), xs.max(), ys.min(), ys.max()))
else:
    print("\nrender bright (>140): none")

ys, xs = np.nonzero(rmid > 60)
if len(ys):
    print("render >60: %d px, bbox x %d..%d y %d..%d" % (len(ys), xs.min(), xs.max(), ys.min(), ys.max()))
