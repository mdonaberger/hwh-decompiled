#!/usr/bin/env python3
"""Caption ink-law measurement across BOTH goldens (wave 11, InkLaw lane).

Question (ticket): the wave-10 demo L4 finding is render ink +20.2% at the
same extents (G 625 px vs R 751 px at tick 3990). Is that universal (text.rs
rasterization law) or demo-chain-specific? Measure VM-golden vs render ink
px at the same extents on 3+ bioclass caption pages (ticks known from run
20261011-1825: caption rows 312-324 canvas) with the exact L4 method
(mid 640x455 display luma, threshold >140, scan rows 300..340 cols 70..570).

Also decided here: the renderer threshold lever. The deployed font.bin
(recompiled by tools/font_extract/gen_times14_gadv.py) stores coverage
bytes produced as `(arr >= 128) * 255` -- binary. draw_glyph's only use of
coverage is `cov > threshold`. This script re-measures the deployed atlas
bytes and A/Bs the exact blit (draw_text pen law replicated from text.rs)
at thresholds 128/160/192/254/255 over the real page strings.

Scratch artifacts -> recomp/target/ink-law/. Baselines untouched.
"""

import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import demo_floor_analysis as dfa  # frozen chain helpers (sips/crop/parse/quant/mae)

ART = os.path.join(dfa.REPO, "recomp/target/ink-law")
os.makedirs(ART, exist_ok=True)

CROP_BIO = (16, 48, 1296, 964)    # frozen bioclass v2 --crop-golden (1308x978 capture)
CROP_DEMO = (316, 84, 957, 539)   # frozen demo wave-9 --crop-golden (1280x768 capture)
BIO_GOLDEN = os.path.join(dfa.REPO, "golden/macos9/sessions/original-bioclass/frames")
BIO_RENDER = os.path.join(dfa.REPO, "recomp/target/gd-render-bioclass/frames")
BIO_PERFRAME = os.path.join(dfa.REPO, "golden/baselines/bioclass.perframe.txt")
FONT_BIN = os.path.join(dfa.REPO, "golden/macos9/sessions/original-bioclass/font/font.bin")

INK_ROWS = (300, 340)   # L4 scan window (display rows)
INK_COLS = (70, 570)    # L4 scan window (display cols)
INK_THR = 140           # L4 threshold
HIST_ROWS = (311, 327)  # caption band for luma histograms
THRESHOLDS = (140, 170, 200)

# 16 golden caption pages, ticks + pixel-read texts from
# .omc/org/20261011-1825/readouts/001-task-face-decode.md §2.
# Page 16 (1782+) has no render coverage (baseline render clamps at tick 1688).
BIO_PAGES = [
    (1, 113, "Today was the day that Susan had been dreading all year."),
    (114, 239, "They were supposed to dissect frogs in her biology class."),
    (240, 264, "However,"),
    (265, 377, "Susan is an animal lover and believes that she should not have to"),
    (397, 556, "participate. Not only that, but she faints at the first sight of blood!"),
    (557, 702, "Unfortunately for her, this counted as 20% of their final grade,"),
    (703, 825, "and with a C minus in the class, she cannot afford to take a zero."),
    (970, 997, "So Susan,"),
    (998, 1061, "are you ready to cut up Mr. Froggie?"),
    (1124, 1170, "Very funny Gary."),
    (1171, 1307, "Not only do I think its wrong to kill these innocent animals just so I can"),
    (1308, 1369, "get a real-live look at their insides,"),
    # page 13 text is the LUT-exact string (the 20261011-1825 pixel-read had
    # a leading "but " and no trailing period; blit IoU 1.000 proves this one)
    (1370, 1515, "I'm probably going to pass out or throw up before I make the first cut."),
    (1536, 1633, "I hate to say I told you so, but...."),
    (1664, 1781, "if you had worked a little harder in this class up until now,"),
    (1782, 2084, "you could stand by your beliefs and take the F."),
]

# Demo caption-ON ticks (VM ink runs ON 3675-4590 and 4710-4800, wave-8
# record; 3990 is the wave-10 L4 anchor). Deep-static picks; per-pair bbox
# agreement is checked and mismatches reported, not silently averaged.
DEMO_TICKS = [3030, 3705, 3855, 3990, 4155, 4380, 4560, 4755]  # all vm_manifest ticks

# Wave-10 pinned demo perframe rows (crop 316,84,957,539) — chain gate.
DEMO_PINNED = {3242: 4.4641, 3990: 5.3695, 4590: 5.6171, 4620: 4.2363}
# Bioclass perframe rows pinned by golden LIST INDEX (goldendiff frame-list
# mode prints (g, render_index, mae); golden index g <-> tick g-396,
# golden file = tick+397, render file k sits at tick k-1; the +/-4 slide in
# render indices [ridx-4, ridx+4] = render files [tick-3, tick+5]).
BIO_PIN_INDICES = [453, 872, 2066]  # = mid-page ticks 57, 476, 1670


# ---------------------------------------------------------------- chain ---

def golden_mid(path, crop):
    dfa.CROP = crop
    return np.array(dfa.mid_luma_640x455(path)).reshape(455, 640)


def render_mid(path):
    return np.array(dfa.png_luma_640x455(path)).reshape(455, 640)


def chain_mae(path, crop, tick, render_dir, max_name):
    """Frozen metric MAE for one golden frame (dfa.golden_chain + best render)."""
    dfa.CROP = crop
    g = dfa.golden_chain(path)[0]
    base = round(tick / 1.0) + 1
    lo, hi = max(base - 4, 1), min(base + 4, max_name)
    best = (float("inf"), None)
    for n in range(lo, hi + 1):
        v = dfa.mae(g, dfa.recomp_chain(os.path.join(render_dir, "%06d.png" % n)))
        if v < best[0]:
            best = (v, n)
    return best


# ------------------------------------------------------------------ ink ---

def ink_stats(mid, thr=INK_THR):
    y0, y1 = INK_ROWS
    x0, x1 = INK_COLS
    mask = mid[y0:y1, x0:x1] > thr
    n = int(mask.sum())
    if n == 0:
        return {"n": 0, "bbox": None, "runs": []}
    ys, xs = np.nonzero(mask)
    bbox = [int(xs.min()) + x0, int(ys.min()) + y0, int(xs.max()) + x0, int(ys.max()) + y0]
    runs = []
    for row in mask:
        m = np.diff(np.concatenate(([0], row.view(np.int8), [0])))
        starts = np.nonzero(m == 1)[0]
        ends = np.nonzero(m == -1)[0]
        runs.extend((ends - starts).tolist())
    runs_a = np.array(runs) if runs else np.array([0])
    return {"n": n, "bbox": bbox,
            "run_med": float(np.median(runs_a)), "run_p90": float(np.percentile(runs_a, 90))}


def band_hist(mid):
    y0, y1 = HIST_ROWS
    x0, x1 = INK_COLS
    v = mid[y0:y1, x0:x1].ravel()
    edges = [0, 100, 140, 170, 200, 230, 256]
    h = {}
    for i in range(len(edges) - 1):
        h["%d-%d" % (edges[i], edges[i + 1] - 1)] = int(((v >= edges[i]) & (v < edges[i + 1])).sum())
    return h


def counts_at(mid):
    return {str(t): ink_stats(mid, t)["n"] for t in THRESHOLDS}


def bbox_iou(a, b):
    if not a or not b:
        return 0.0
    ix0, iy0 = max(a[0], b[0]), max(a[1], b[1])
    ix1, iy1 = min(a[2], b[2]), min(a[3], b[3])
    if ix1 <= ix0 or iy1 <= iy0:
        return 0.0
    ia = (ix1 - ix0) * (iy1 - iy0)
    aa = (a[2] - a[0]) * (a[3] - a[1])
    bb = (b[2] - b[0]) * (b[3] - b[1])
    return ia / float(aa + bb - ia)


# ------------------------------------------------- atlas blit replication ---

def load_atlas(path):
    import struct
    d = open(path, "rb").read()
    count = struct.unpack_from("<I", d, 0)[0]
    glyphs = {}
    for i in range(count):
        o = 4 + i * 16
        ch = struct.unpack_from("<I", d, o)[0]
        w, h = struct.unpack_from("<ii", d, o + 4)
        off = struct.unpack_from("<I", d, o + 12)[0]
        hdr = 4 + count * 16
        g = np.frombuffer(d[hdr + off:hdr + off + w * h], np.uint8).reshape(h, w).copy()
        glyphs[chr(ch)] = (w, h, g)
    # trailing i16 advance table in header order
    hdr = 4 + count * 16
    offs = []
    end_max = hdr
    for i in range(count):
        o = 4 + i * 16
        w, h = struct.unpack_from("<ii", d, o + 4)
        off = struct.unpack_from("<I", d, o + 12)[0]
        offs.append(off)
        end_max = max(end_max, hdr + off + w * h)
    advs = []
    if end_max + count * 2 == len(d):
        for i in range(count):
            advs.append(struct.unpack_from("<h", d, end_max + i * 2)[0])
    return glyphs, advs


def blit_mask(glyphs, advs, text, threshold):
    """Exact text.rs draw_text replica at x such that the page is centered
    ((640 - text_width)/2, player.rs:954), y0=311, canvas 640x455."""
    missing_adv = 4 << 4
    def adv_q4(i, ch):
        return advs[i] if advs else (glyphs[ch][0] << 4)
    order = {c: i for i, c in enumerate(sorted(glyphs.keys()))}  # header order == sorted
    pen = 0
    for ch in text:
        pen += adv_q4(order.get(ch, -1), ch) if ch in glyphs else missing_adv
    width = (pen + 8) >> 4
    x0 = (640 - width) // 2
    y0 = 311
    canvas = np.zeros((455, 640), np.uint8)
    pen = 0
    for ch in text:
        if ch in glyphs:
            w, h, g = glyphs[ch]
            gx0 = x0 + ((pen + 8) >> 4)
            canvas[y0:y0 + h, gx0:gx0 + w] |= (g > threshold).astype(np.uint8) * 255
            pen += adv_q4(order[ch], ch)
        else:
            pen += missing_adv
    return canvas


# ----------------------------------------------------------------- main ---

def main():
    report = {"bioclass": [], "demo": [], "gates": {}}
    ok = True

    print("== 0. chain replication gates ==")
    # demo: wave-10 pinned rows under crop 316,84,957,539
    manifest = dict((t, p) for p, t in dfa.read_manifest())
    for t in sorted(DEMO_PINNED):
        dfa.CROP = CROP_DEMO
        g = dfa.golden_chain(os.path.join(dfa.VM, manifest[t]))[0]
        v, n = chain_mae(os.path.join(dfa.VM, manifest[t]), CROP_DEMO, t, dfa.RECOMP, 4830)
        delta = abs(v - DEMO_PINNED[t])
        good = delta < 5e-4
        ok = ok and good
        report["gates"]["demo_tick%d" % t] = {"mine": round(v, 4), "pinned": DEMO_PINNED[t], "ok": good}
        print("  demo tick %4d: mine %.4f @ %06d | pinned %.4f | delta %.4f %s"
              % (t, v, n, DEMO_PINNED[t], delta, "OK" if good else "MISMATCH"))
    # bioclass: perframe rows under crop 16,48,1296,964
    perframe = {}
    for line in open(BIO_PERFRAME):
        parts = line.split()
        if len(parts) == 3 and parts[0].isdigit():
            perframe[int(parts[0])] = (int(parts[1]), float(parts[2]))
    for gi in BIO_PIN_INDICES:
        tick = gi - 396
        v, n = chain_mae(os.path.join(BIO_GOLDEN, "p%05d.jpg" % (gi + 1)), CROP_BIO, tick, BIO_RENDER, 1689)
        ref_ri, ref_v = perframe[gi]
        delta = abs(v - ref_v)
        good = delta < 5e-4 and n - 1 == ref_ri
        ok = ok and good
        report["gates"]["bio_index%d" % gi] = {"mine": round(v, 4), "pinned": ref_v, "render_index": n - 1, "pinned_render_index": ref_ri, "ok": good}
        print("  bio  g %4d (tick %4d): mine %.4f @ ridx %d | pinned %.4f @ ridx %d | delta %.4f %s"
              % (gi, tick, v, n - 1, ref_v, ref_ri, delta, "OK" if good else "MISMATCH"))
    if not ok:
        print("  CHAIN REPLICATION FAILED -- aborting (numbers would be void)")
        sys.exit(1)

    print("\n== 1. bioclass caption pages (L4 method, crop 16,48,1296,964) ==")
    for idx, (lo, hi, text) in enumerate(BIO_PAGES):
        tick = lo + (hi - lo) // 2
        if tick + 1 > 1689:
            print("  page %2d ticks %4d-%4d: SKIPPED (no render coverage, render ends tick 1688)" % (idx + 1, lo, hi))
            report["bioclass"].append({"page": idx + 1, "ticks": [lo, hi], "skipped": "render ends tick 1688"})
            continue
        gf = tick + 397  # golden list index = tick + 396 (goldendiff --start 396), file = index + 1
        g = golden_mid(os.path.join(BIO_GOLDEN, "p%05d.jpg" % gf), CROP_BIO)
        r = render_mid(os.path.join(BIO_RENDER, "%06d.png" % (tick + 1)))
        sg, sr = ink_stats(g), ink_stats(r)
        row = {"page": idx + 1, "tick": tick, "golden_frame": "p%05d.jpg" % gf,
               "render_frame": "%06d.png" % (tick + 1), "text": text,
               "g": sg, "r": sr, "ratio": round(sr["n"] / sg["n"], 4) if sg["n"] else None,
               "g_counts": counts_at(g), "r_counts": counts_at(r),
               "g_hist": band_hist(g), "r_hist": band_hist(r),
               "bbox_iou": round(bbox_iou(sg["bbox"], sr["bbox"]), 3)}
        report["bioclass"].append(row)
        print("  page %2d tick %4d: G %4d px %s | R %4d px %s | R/G %.3f | IoU %.2f"
              % (idx + 1, tick, sg["n"], sg["bbox"], sr["n"], sr["bbox"],
                 row["ratio"], row["bbox_iou"]))

    print("\n== 2. demo caption-on ticks (L4 method, crop 316,84,957,539) ==")
    for tick in DEMO_TICKS:
        g = golden_mid(os.path.join(dfa.VM, manifest[tick]), CROP_DEMO)
        r = render_mid(os.path.join(dfa.RECOMP, "%06d.png" % (tick + 1)))
        sg, sr = ink_stats(g), ink_stats(r)
        row = {"tick": tick, "golden_frame": manifest[tick],
               "render_frame": "%06d.png" % (tick + 1),
               "g": sg, "r": sr, "ratio": round(sr["n"] / sg["n"], 4) if sg["n"] else None,
               "g_counts": counts_at(g), "r_counts": counts_at(r),
               "g_hist": band_hist(g), "r_hist": band_hist(r),
               "bbox_iou": round(bbox_iou(sg["bbox"], sr["bbox"]), 3)}
        report["demo"].append(row)
        print("  tick %4d (%s): G %4d px %s | R %4d px %s | R/G %.3f | IoU %.2f"
              % (tick, manifest[tick], sg["n"], sg["bbox"], sr["n"], sr["bbox"],
                 row["ratio"], row["bbox_iou"]))

    print("\n== 3. atlas threshold A/B (deployed font.bin, exact text.rs blit) ==")
    glyphs, advs = load_atlas(FONT_BIN)
    cov = np.concatenate([g.ravel() for (w, h, g) in glyphs.values()])
    nonbin = int(((cov != 0) & (cov != 255)).sum())
    print("  glyphs %d, coverage px %d, non-binary bytes %d (0/255 elsewhere)" % (len(glyphs), cov.size, nonbin))
    report["atlas"] = {"glyphs": len(glyphs), "coverage_px": int(cov.size), "non_binary_bytes": nonbin,
                       "n_255": int((cov == 255).sum())}
    ab = {}
    for idx, (lo, hi, text) in enumerate(BIO_PAGES):
        masks = {t: blit_mask(glyphs, advs, text, t) for t in (128, 160, 192, 254, 255)}
        base = masks[128]
        same = all(np.array_equal(base, masks[t]) for t in (160, 192, 254))
        empty255 = int((masks[255] > 0).sum()) == 0
        ink = int((base > 0).sum())
        ab["page%d" % (idx + 1)] = {"ink128": ink, "identical_160_192_254": bool(same), "empty_at_255": empty255}
        if not same or not empty255:
            print("  page %d: A/B DIVERGES (identical=%s empty255=%s)" % (idx + 1, same, empty255))
    all_same = all(v["identical_160_192_254"] and v["empty_at_255"] for v in ab.values())
    print("  thresholds 128/160/192/254 byte-identical on all %d pages: %s; 255 renders empty: %s"
          % (len(ab), all_same, all(v["empty_at_255"] for v in ab.values())))
    report["atlas"]["ab_pages"] = ab
    report["atlas"]["ab_universal"] = bool(all_same)

    print("\n== 4. blit-vs-render cross-validation (displayed-text blits vs render ink) ==")
    xv = []
    for idx, (lo, hi, text) in enumerate(BIO_PAGES):
        tick = lo + (hi - lo) // 2
        if tick + 1 > 1689:
            continue
        r = render_mid(os.path.join(BIO_RENDER, "%06d.png" % (tick + 1)))
        rmask = (r[INK_ROWS[0]:INK_ROWS[1], INK_COLS[0]:INK_COLS[1]] > INK_THR)
        b = blit_mask(glyphs, advs, text, 128)[INK_ROWS[0]:INK_ROWS[1], INK_COLS[0]:INK_COLS[1]] > 0
        inter = int((rmask & b).sum())
        union = int((rmask | b).sum())
        iou = inter / union if union else 0.0
        xv.append({"page": idx + 1, "tick": tick, "render_ink": int(rmask.sum()),
                   "blit_ink": int(b.sum()), "iou": round(iou, 4)})
        print("  page %2d tick %4d: render %4d vs blit %4d, IoU %.3f" % (idx + 1, tick, rmask.sum(), b.sum(), iou))
    report["blit_crossval"] = xv

    with open(os.path.join(ART, "ink_law.json"), "w") as f:
        json.dump(report, f, indent=1)
    print("\n  JSON: %s/ink_law.json" % ART)


if __name__ == "__main__":
    main()
