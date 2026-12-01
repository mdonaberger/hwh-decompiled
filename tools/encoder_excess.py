#!/usr/bin/env python3
"""encoder_excess.py — the raw MAE against a golden master, calibrated by the
master's own compression.

The golden masters are JPEG at quality 85, 4:2:0 (their quantization tables
are the IJG's at 85). On a frame of this art — a quarter of its pixels within
an edge — that compression alone costs about 4.5 raw MAE: a pixel-perfect port
still scores that against them. So the raw score says little until the
encoder's share is taken off.

For the pairs tools/time_warp_score.py made (its warp.txt), this measures
  raw      the golden against the port frame, full resolution RGB MAE
  cost     the port frame against itself through q85 4:2:0 — what the
           encoder takes from this very picture
  lfl      like for like: the golden against the port frame through the same
           encoder (identical pictures would give 0)
  excess   raw - cost: the raw score with the encoder's share taken off

  python3 tools/encoder_excess.py CANDIDATE_DIR GOLDEN_DIR --vm-manifest PATH \
      [--warp CANDIDATE_DIR] [--crop-golden 316,87,956,542] [--crop-candidate 0,5,640,460]

It measures; it changes nothing.
"""
import argparse
import io
import os
import sys

import numpy as np
from PIL import Image

MATCH = 8.0          # time_warp_score.py's own "matched" line


def read_manifest(path, golden_dir):
    rows = {}
    with open(path) as fh:
        for line in fh:
            parts = line.split()
            if len(parts) < 2:
                continue
            try:
                tick = int(parts[1])
            except ValueError:
                continue
            full = os.path.join(golden_dir, parts[0])
            if not os.path.exists(full):
                alt = os.path.join(golden_dir, "frames", os.path.basename(parts[0]))
                if os.path.exists(alt):
                    full = alt
            rows[tick] = full
    return rows


def read_warp(path):
    rows = []
    with open(path) as fh:
        for line in fh:
            if line.startswith('#') or line.startswith('tick'):
                continue
            p = line.split()
            if len(p) < 4:
                continue
            rows.append((int(p[0]), int(p[1]), float(p[3])))
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("candidate")
    ap.add_argument("golden")
    ap.add_argument("--vm-manifest", required=True)
    ap.add_argument("--warp")
    ap.add_argument("--same-clock", action="store_true",
                    help="pair each master frame with the port frame of its own tick — the nearest earlier one "
                         "within 6 ticks, as goldendiff's slide — instead of the warp's pairs")
    ap.add_argument("--crop-golden", default="316,87,956,542")
    ap.add_argument("--crop-candidate", default="0,5,640,460")
    a = ap.parse_args()
    cg = tuple(int(v) for v in a.crop_golden.split(','))
    cc = tuple(int(v) for v in a.crop_candidate.split(','))
    manifest = read_manifest(a.vm_manifest, a.golden)
    if a.same_clock:
        import bisect
        import glob
        have = sorted(int(os.path.basename(f)[1:6]) for f in glob.glob(os.path.join(a.candidate, "frames", "t*.png")))
        rows = []
        for t in sorted(manifest):
            k = bisect.bisect_right(have, t) - 1
            if k >= 0 and t - have[k] <= 6:
                rows.append((t, have[k], 0.0))
    else:
        warp = a.warp or a.candidate
        rows = [r for r in read_warp(os.path.join(warp, "warp.txt")) if r[0] in manifest and r[2] < MATCH]

    def mae(x, y):
        return float(np.abs(x.astype(np.int16) - y.astype(np.int16)).mean())

    raw, cost, lfl, luma_raw, luma_lfl = [], [], [], [], []
    for tick, ctick, m in rows:
        gfile = manifest[tick]
        pfile = os.path.join(a.candidate, "frames", "t%05d.png" % ctick)
        if not os.path.exists(pfile):
            continue
        g = np.array(Image.open(gfile).convert('RGB').crop(cg))
        pc = Image.open(pfile).convert('RGB').crop(cc)
        p = np.array(pc)
        buf = io.BytesIO()
        pc.save(buf, 'JPEG', quality=85, subsampling=2)      # the golden's tables and sampling
        pj = np.array(Image.open(io.BytesIO(buf.getvalue())).convert('RGB'))
        q = Image.open(io.BytesIO(buf.getvalue())).quantization
        assert list(q[0][:8]) == [5, 3, 3, 5, 7, 12, 15, 18], q[0][:8]
        raw.append(mae(g, p)); cost.append(mae(p, pj)); lfl.append(mae(g, pj))
        luma_raw.append(mae(g.mean(axis=2), p.mean(axis=2)))
        luma_lfl.append(mae(g.mean(axis=2), pj.mean(axis=2)))

    def st(x):
        x = np.array(x)
        return (f"median {np.median(x):.2f}  p90 {np.percentile(x, 90):.2f}  "
                f"min {x.min():.2f}  max {x.max():.2f}") if len(x) else "none"

    ex = np.array(raw) - np.array(cost)
    print(f"pairs {len(raw)} of {len(rows)} matched")
    print(f"raw   golden vs port              : {st(raw)}")
    print(f"cost  the encoder on the port     : {st(cost)}")
    print(f"lfl   golden vs port through q85  : {st(lfl)}")
    print(f"excess raw - cost                 : {st(ex)}")
    print(f"luma  raw                         : {st(luma_raw)}")
    print(f"luma  like for like               : {st(luma_lfl)}")
    under = int((np.array(lfl) < 2.0).sum())
    print(f"pairs with like-for-like MAE < 2  : {under} of {len(lfl)}")
    print(f"pairs with like-for-like MAE < 3  : {int((np.array(lfl) < 3.0).sum())} of {len(lfl)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
