#!/usr/bin/env python3
"""warp.py SESSION CANDIDATE_DIR SHIFT [STEP] — for every golden frame, is
there a frame of the capture that shows the same picture, and where?
  own:  the best raw MAE within ±4 ticks of the golden's tick + SHIFT (the
         scorer's law);
  any:  the best raw MAE anywhere in the capture (coarse search at STEP,
         refined to the tick).
If "any" is at the noise floor for every golden frame, the port renders
every state the original did and only timing differs; the offsets then are
the timing curve."""
import os, sys
import numpy as np
from PIL import Image

S = sys.argv[1].rstrip("/") + "/"
C = sys.argv[2].rstrip("/") + "/"
SHIFT = int(sys.argv[3])
STEP = int(sys.argv[4]) if len(sys.argv) > 4 else 6


def ours(t, small=False):
    p = C + "frames/t%05d.png" % t
    if not os.path.exists(p):
        return None
    im = Image.open(p).convert("RGB").crop((0, 5, 640, 460))
    if small:
        return np.asarray(im.convert("L").resize((80, 57), Image.BOX), dtype=float)
    return np.asarray(im, dtype=float)


man = []
for line in open(S + "vm_manifest.tsv").read().strip().split("\n")[1:]:
    if not line.strip() or line.startswith("jpg"):
        continue
    p, t = line.split("\t")
    man.append((p, int(t)))
all_t = sorted(int(f[1:6]) for f in os.listdir(C + "frames") if f.startswith("t"))
coarse = {}
for t in all_t[::STEP]:
    a = ours(t, small=True)
    if a is not None:
        coarse[t] = a

print("golden  | own tick (±4)              | best anywhere in the capture")
rows = []
for p, tk in man:
    g = Image.open(S + p).convert("RGB").crop((316, 87, 956, 542))
    gs = np.asarray(g.convert("L").resize((80, 57), Image.BOX), dtype=float)
    gf = np.asarray(g, dtype=float)
    cb = min(((np.abs(a - gs).mean(), t) for t, a in coarse.items()), key=lambda x: x[0])
    nb = None
    for t in all_t:
        if abs(t - cb[1]) > STEP + 6:
            continue
        a = ours(t)
        if a is None:
            continue
        m = np.abs(a - gf).mean()
        if nb is None or m < nb[0]:
            nb = (m, t)
    ob = None
    for t in range(tk + SHIFT - 4, tk + SHIFT + 5):
        a = ours(t)
        if a is None:
            continue
        m = np.abs(a - gf).mean()
        if ob is None or m < ob[0]:
            ob = (m, t)
    if nb is None or ob is None:
        continue
    rows.append((tk, ob[0], ob[1], nb[0], nb[1]))
    print("%6d  | %.2f at t%05d             | %.2f at t%05d  (offset %+d ticks)"
          % (tk, ob[0], ob[1], nb[0], nb[1], nb[1] - ob[1]))
any_m = np.array([r[3] for r in rows])
own_m = np.array([r[1] for r in rows])
print("own-tick mean %.2f | best-anywhere mean %.2f, median %.2f, max %.2f | "
      "frames whose best anywhere is under 7.0: %d of %d"
      % (own_m.mean(), any_m.mean(), np.median(any_m), any_m.max(),
         int((any_m < 7.0).sum()), len(rows)))
