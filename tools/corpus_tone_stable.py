#!/usr/bin/env python3
"""STABLE-pixel per-slot mapping (CorpusTone, wave 16).

For each static run: load up to 6 golden frames (frozen chain) and their
paired render frames; keep pixels whose value is temporally stable on BOTH
sides (std < 0.8 per channel); then per palette slot (render PNG index),
measure mean golden RGB over stable uniform-index pixels.

If slots then match realized colors (diff ~<2), the palette is correct and
the corpus residual is content registration (actor placement), not tone.
If stable pixels still show per-slot diffs, that is the true palette law.
"""

import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus_tone_table as CTT  # noqa: E402
from corpus_tone_clut import decode_clut, realize, read_res  # noqa: E402
from corpus_tone_map import port_rect, png_idx, uniform_mask_idx  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ISO = os.path.join(REPO, "iso_extract")
TMP = CTT.TMP
PORT = CTT.PORT
MINN = 150
SAMPLE = 6


def stable_map(play_name, max_runs=4):
    play = CTT._plays[play_name]
    crop = play["crop"]
    pal = realize(decode_clut(read_res(os.path.join(ISO, "MAIN.RF"), b"clut", 999)))
    raw = decode_clut(read_res(os.path.join(ISO, "MAIN.RF"), b"clut", 999))
    rows = (CTT.bioclass_rows() if play_name == "bioclass"
            else CTT.read_manifest(play["manifest"]))
    rows = [r for r in rows if os.path.exists(r[0])]
    table = json.load(open(os.path.join(TMP, "tone_table_%s.json" % play_name)))
    runs = table[play_name]["runs"]
    out = {}
    for r in runs[:max_runs]:
        rs = [x for x in rows if r["t0"] <= x[1] <= r["t1"]]
        step = max(1, len(rs) // SAMPLE)
        rs = rs[::step][:SAMPLE]
        if len(rs) < 3:
            continue
        gstack, rstack, idxs = [], [], []
        for path, tick in rs:
            g250 = CTT.golden250(path, crop)
            rp = CTT.best_pair(play, g250, tick)
            gm = CTT.mid_rgb_cached(path, crop)
            rr = CTT.png_rgb_cached(os.path.join(play["render"], "%06d.png" % rp))
            gstack.append(np.stack(port_rect(gm)))
            rstack.append(np.stack(port_rect(rr)))
            idxs.append(png_idx(os.path.join(play["render"], "%06d.png" % rp)))
        G = np.stack(gstack)   # (t,3,h,w)
        R = np.stack(rstack)
        gstd = G.std(axis=0).max(axis=0)
        rstd = R.std(axis=0).max(axis=0)
        stable = (gstd < 0.8) & (rstd < 0.8)
        si = port_rect([idxs[len(idxs) // 2]])[0]
        unif = uniform_mask_idx(si) & stable
        frac = float(unif.mean())
        slots, counts = np.unique(si[unif], return_counts=True)
        Gm = G.mean(axis=0)  # mean color at stable pixels
        ents = []
        for s, n in sorted(zip(slots, counts), key=lambda t: -t[1]):
            if n < MINN:
                break
            sel = (si == s) & unif
            gmean = [float(Gm[0][sel].mean()), float(Gm[1][sel].mean()),
                     float(Gm[2][sel].mean())]
            rc = tuple(int(x) for x in pal[int(s)])
            ents.append(dict(slot=int(s), count=int(n),
                             realized=list(rc), raw=list(raw[int(s)]),
                             golden=[round(x, 1) for x in gmean],
                             diff=[round(gmean[0] - rc[0], 1),
                                   round(gmean[1] - rc[1], 1),
                                   round(gmean[2] - rc[2], 1)]))
        big = [e for e in ents if e["count"] >= 500]
        md = float(np.median([abs(x) for e in big for x in e["diff"]])) if big else float("nan")
        out["%d..%d" % (r["t0"], r["t1"])] = dict(
            stable_frac=round(frac, 3), median_absdiff_big=round(md, 2), slots=ents)
        print("== %s run %d..%d stable=%.2f slots=%d median|diff|(big)=%.2f" %
              (play_name, r["t0"], r["t1"], frac, len(ents), md))
        for e in ents[:14]:
            print("   slot %3d n=%5d realized=%-16s raw=%-16s golden=%-18s diff=%s" %
                  (e["slot"], e["count"], e["realized"], e["raw"], e["golden"], e["diff"]))
    with open(os.path.join(TMP, "stablemap_%s.json" % play_name), "w") as f:
        json.dump(out, f, indent=1)
    print("wrote stablemap_%s.json" % play_name)


if __name__ == "__main__":
    stable_map(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 4)
