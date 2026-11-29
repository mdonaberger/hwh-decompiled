#!/usr/bin/env python3
"""time_warp_score.py — score a capture against a golden master along time.

goldendiff.py pairs each golden frame with the candidate frame at the same
tick (plus a small slide). That measures the clock as much as the picture:
the port speaks with the Win95 engine and the Mac masters were timed by the
Mac's voices, so through a play the port draws each picture earlier than
the Mac did, by a lead that grows from seconds to a minute.

This tool separates the two. For every golden frame it finds the candidate
frame that shows the same picture — the best MAE on 4x-downsampled luma
within +-RANGE seconds, with a slight penalty per second of distance so
that a picture the play repeats is matched to its nearest occurrence, not
its best-looking one — forces those matches to advance monotonically in
time (pool-adjacent violators), and then scores every pair at full
resolution, refining +-3 ticks around the warped tick. It reports the
same-clock score beside the warped one, and the lead.

  python3 tools/time_warp_score.py CANDIDATE_DIR GOLDEN_DIR \
      [--vm-manifest PATH] [--range 80] [--crop-golden 316,87,956,542] \
      [--crop-candidate 0,5,640,460] [--out-dir DIR]

GOLDEN_DIR holds the frames the manifest names (frames/fNNNNN.jpg or
fNNNNN.jpg). With --out-dir it writes warp.txt (one row per golden frame)
and summary.txt. It measures; it changes nothing.
"""
import argparse
import json
import os
import sys

import numpy as np
from PIL import Image


# Per second of distance added to the small-frame MAE: breaks ties between
# repeated pictures toward the nearer one; far below the difference between
# genuinely different pictures.
NEAR = 0.004


def read_manifest(path, golden_dir):
    rows = []
    with open(path) as fh:
        for line in fh:
            parts = line.split()
            if len(parts) < 2:
                continue
            try:
                tick = int(parts[1])
            except ValueError:          # a header line
                continue
            name = parts[0]
            full = os.path.join(golden_dir, name)
            if not os.path.exists(full):
                alt = os.path.join(golden_dir, "frames", os.path.basename(name))
                if os.path.exists(alt):
                    full = alt
            rows.append((full, tick))
    return rows


def load(path, crop, small):
    im = Image.open(path).convert("RGB").crop(crop)
    if small:
        im = im.convert("L").resize((im.width // 4, im.height // 4), Image.BOX)
    return np.asarray(im, dtype=np.float32)


def monotonic(y):
    """pool-adjacent violators: the least-squares non-decreasing fit"""
    blocks = [[float(v), 1] for v in y]
    i = 0
    while i < len(blocks) - 1:
        if blocks[i][0] > blocks[i + 1][0]:
            n = blocks[i][1] + blocks[i + 1][1]
            blocks[i] = [(blocks[i][0] * blocks[i][1] + blocks[i + 1][0] * blocks[i + 1][1]) / n, n]
            del blocks[i + 1]
            i = max(i - 1, 0)
        else:
            i += 1
    return np.concatenate([np.full(b[1], b[0]) for b in blocks])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("candidate")
    ap.add_argument("golden")
    ap.add_argument("--vm-manifest")
    ap.add_argument("--range", type=int, default=80, help="search radius in seconds")
    ap.add_argument("--crop-golden", default="316,87,956,542")
    ap.add_argument("--crop-candidate", default="0,5,640,460")
    ap.add_argument("--out-dir")
    a = ap.parse_args()
    cg = tuple(int(v) for v in a.crop_golden.split(","))
    cc = tuple(int(v) for v in a.crop_candidate.split(","))
    manifest = a.vm_manifest or os.path.join(a.golden, "vm_manifest.tsv")
    rows = read_manifest(manifest, a.golden)
    if not rows:
        sys.exit("no manifest rows")

    def cand_path(t):
        return os.path.join(a.candidate, "frames", "t%05d.png" % t)

    cache = {}

    def small_cand(t):
        if t not in cache:
            p = cand_path(t)
            cache[t] = load(p, cc, True) if os.path.exists(p) else None
        return cache[t]

    radius = a.range * 30
    coarse = []
    for path, tick in rows:
        g = load(path, cg, True)
        best = (1e9, 0)
        for dt in range(-radius, radius + 1, 4):
            c = small_cand(tick + dt)
            if c is None:
                continue
            m = float(np.abs(c - g).mean()) + NEAR * abs(dt) / 30.0
            if m < best[0]:
                best = (m, dt)
        for dt in range(best[1] - 4, best[1] + 5):
            c = small_cand(tick + dt)
            if c is None:
                continue
            m = float(np.abs(c - g).mean()) + NEAR * abs(dt) / 30.0
            if m < best[0]:
                best = (m, dt)
        coarse.append((tick + best[1], best[0]))
    coarse = np.array(coarse, dtype=float)
    # Only a frame that really found its picture anchors the warp: the first
    # frame after a click shows a picture the port cuts away from, and its
    # nearest look-alike can lie far ahead; letting it order the others
    # would drag them all past that point.
    sure = coarse[:, 1] <= NEAR * a.range + 1.5
    if not sure.any():
        # nothing matched closely: the best matches stand as they are, and
        # the report says so through the full-resolution score
        sure = np.ones(len(coarse), dtype=bool)
    anchored = monotonic(coarse[sure, 0])
    warped = np.interp(np.arange(len(coarse)), np.flatnonzero(sure), anchored)

    out = []
    for (path, tick), ct in zip(rows, warped):
        g = load(path, cg, False)
        best = (1e9, None)
        for t in (int(round(ct)), int(round(ct)) + 1, int(round(ct)) - 1,
                  int(round(ct)) + 2, int(round(ct)) - 2, int(round(ct)) + 3, int(round(ct)) - 3):
            if t < 0 or not os.path.exists(cand_path(t)):
                continue
            c = load(cand_path(t), cc, False)
            m = float(np.abs(c - g).mean())
            if m < best[0]:
                best = (m, t)
        same = float(np.abs(load(cand_path(tick), cc, False) - g).mean()) if os.path.exists(cand_path(tick)) else float("nan")
        luma = float(np.abs(np.asarray(Image.fromarray(g.astype(np.uint8)).convert("L"), dtype=np.float32)
                            - np.asarray(Image.fromarray(load(cand_path(best[1]), cc, False).astype(np.uint8)).convert("L"), dtype=np.float32)).mean()) if best[1] is not None else float("nan")
        out.append((tick, best[1] if best[1] is not None else -1, (tick - best[1]) / 30.0 if best[1] is not None else float("nan"),
                    best[0], same, luma))
    out = np.array(out, dtype=float)

    def st(x):
        x = x[np.isfinite(x)]
        return "mean %.2f median %.2f p90 %.2f max %.2f" % (np.mean(x), np.median(x), np.percentile(x, 90), np.max(x))

    good = np.isfinite(out[:, 3]) & (out[:, 3] < 8.0)

    print("frames: %d (Mac ticks %d..%d)" % (len(out), out[0, 0], out[-1, 0]))
    print("small-frame best MAE: median %.2f, frames under 2: %d of %d" % (np.median(coarse[:, 1]), int((coarse[:, 1] < 2.0).sum()), len(coarse)))
    print("same clock, full resolution RGB : " + st(out[:, 4]))
    print("time-warped, full resolution RGB : " + st(out[:, 3]))
    print("time-warped, luma               : " + st(out[:, 5]))
    print("frames matched (warped MAE < 8) : %d of %d" % (int(good.sum()), len(out)))
    print("the port's lead over the Mac: %.1f s at Mac tick %d, %.1f s at Mac tick %d" % (out[0, 2], out[0, 0], out[-1, 2], out[-1, 0]))
    for s in range(0, int(out[-1, 0] // 30) + 1, 20):
        m = (out[:, 0] >= s * 30) & (out[:, 0] < (s + 20) * 30)
        if m.any():
            print("  Mac %3d-%3d s: lead median %+6.1f s   warped RGB median %5.2f   same-clock median %5.2f"
                  % (s, s + 20, np.median(out[m, 2]), np.median(out[m, 3]), np.nanmedian(out[m, 4])))
    if a.out_dir:
        os.makedirs(a.out_dir, exist_ok=True)
        with open(os.path.join(a.out_dir, "warp.txt"), "w") as fh:
            fh.write("# %s vs %s ; manifest %s ; crops golden %s candidate %s ; search +-%d s\n"
                     % (a.golden, a.candidate, manifest, a.crop_golden, a.crop_candidate, a.range))
            fh.write("# tick = Mac tick (30 Hz from the click); ctick = the port frame matched to it; lead_s = (tick-ctick)/30\n")
            fh.write("tick ctick lead_s warped_rgb_mae same_clock_rgb_mae warped_luma_mae\n")
            for r in out:
                fh.write("%6d %6d %7.2f %6.2f %6.2f %6.2f\n" % tuple(r))
        with open(os.path.join(a.out_dir, "summary.txt"), "w") as fh:
            fh.write("same clock, full resolution RGB : %s\n" % st(out[:, 4]))
            fh.write("time-warped, full resolution RGB : %s\n" % st(out[:, 3]))
            fh.write("time-warped, luma               : %s\n" % st(out[:, 5]))
            fh.write("frames matched (warped MAE < 8) : %d of %d\n" % (int(good.sum()), len(out)))
            fh.write("the port's lead over the Mac    : %.1f s at Mac tick %d, %.1f s at Mac tick %d\n" % (out[0, 2], out[0, 0], out[-1, 2], out[-1, 0]))
            fh.write("frames: %d\n" % len(out))
    return 0


if __name__ == "__main__":
    sys.exit(main())
