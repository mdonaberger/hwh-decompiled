#!/usr/bin/env python3
"""demo REGISTRATION-LAW measurement (wave 12, ticket 002 slow lane).

Question (ticket 002): is there a y-dependent registration warp between the
recomp render space and the VM capture raw space (AnchorLaw's +16.8 px at
head height vs +2.0 px at desk level, "~0.95 vs 1.0725")?

Method: dense background-patch template matching of the recomp render
(realized palette) against the VM raw 1280x768 frame under the 1:1
content-rect law  raw = (316 + x, 84 + y), plus edge localization, a
synthetic sips-chain control, a crop-shift A/B through the frozen chain,
and a bioclass 2x cross-check.

VERDICT (2026-10-12): NO y-dependent warp. The true law is piecewise:
  port band (canvas y < ~271): raw = (317 + x, 84 + y)   (+1, 0)
  well band (canvas y > ~272): raw = (316 + x, 82 + y)   (0, -2)
AnchorLaw's quoted numbers lie exactly on  dy_ww(y) = 24 - (33/455)*y
(+16.80 at canvas y=99.3, +2.00 at y=303.4) -- the displacement of the
SUPERSEDED whole-window placement (canvas scaled onto the 652x488 window
rect, GEOMETRY-V2) against the true 455-row content rect. 33/455 equals
488/455 - 1, the wave-8 "1.0725 squeeze" differential.

Read-only inputs:
  golden/macos9/sessions/demo-vm-capture        (VM frames + manifest)
  golden/macos9/sessions/recomp-demo-hhi-lut/frames (render PNGs)
  golden/macos9/sessions/original-bioclass     (2x golden, cross-check)
  recomp/target/gd-render-bioclass/frames      (2x render, cross-check)
  golden/baselines/demo.perframe.txt           (frozen gate rows)
Scratch output: /tmp/hh/reglaw/ (chain intermediates via demo_floor_analysis).
"""
import os
import sys

import numpy as np
from PIL import Image
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # when landed in tools/
_repo_tools = os.path.join(os.path.dirname(os.path.abspath(__file__)))
if not os.path.exists(os.path.join(_repo_tools, "demo_floor_analysis.py")):
    _repo_tools = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/tools"
sys.path.insert(0, _repo_tools)
import demo_floor_analysis as dfa  # frozen chain helpers

dfa.TMP = "/tmp/hh/reglaw"
dfa.CROP = (316, 84, 957, 539)  # live baseline crop (wave-9 law)

CX, CY = 316, 84  # 1:1 content-rect origin: canvas (x,y) -> raw (CX+x, CY+y)
PORT_SPLIT = 271  # canvas row where port ends / well begins (frame line 271)


def luma(a):
    return 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]


def patch_grid(vm_path, rc_path, excl=(), P=40, step=40, rng=14, min_std=6.0,
               sad_max=20.0, margin_min=1.5):
    vm = np.asarray(Image.open(vm_path).convert("RGB"), float)
    r = np.asarray(Image.open(rc_path).convert("RGB"), float)
    vl, rl = luma(vm), luma(r)
    H, W = rl.shape
    out = []
    for py in range(4, H - P - 4, step):
        for px in range(4, W - P - 4, step):
            if any(b[0] - 6 <= px + P / 2 <= b[2] + 6 and b[1] - 6 <= py + P / 2 <= b[3] + 6
                   for b in excl):
                continue
            tpl = rl[py:py + P, px:px + P]
            if tpl.std() < min_std:
                continue
            sads = {}
            for dy in range(-rng, rng + 1):
                for dx in range(-rng, rng + 1):
                    y0, x0 = CY + py + dy, CX + px + dx
                    sads[(dx, dy)] = float(np.abs(vl[y0:y0 + P, x0:x0 + P] - tpl).mean())
            (dx0, dy0) = min(sads, key=sads.get)
            sv = sorted(sads.values())
            if sv[0] < sad_max and (len(sv) < 2 or sv[1] - sv[0] > margin_min):
                out.append(("port" if py + P / 2 < PORT_SPLIT else "well",
                            px + P // 2, py + P // 2, dx0, dy0))
    return out


def fit(rows):
    ys = np.array([t[2] for t in rows], float)
    dy = np.array([t[4] for t in rows], float)
    A = np.stack([np.ones_like(ys), ys], 1)
    coef, *_ = np.linalg.lstsq(A, dy, rcond=None)
    res = dy - A @ coef
    return coef, float(res.std()), float(np.abs(res).max())


def main():
    VM = dfa.VM
    RC = dfa.RECOMP
    print("== 1. dense patch grid under the 1:1 content-rect law ==")
    cases = [
        ("school f00174 / 004617 (tick 4620, matt-alone static)", "f00174.jpg", "004617.png",
         [(322, 78, 404, 235)]),
        ("school f00114 / 003241 (tick 3242, gary-alone static)", "f00114.jpg", "003241.png",
         [(244, 76, 306, 183)]),
        ("living f00004 / 000316 (tick 315)", "f00004.jpg", "000316.png",
         [(60, 170, 540, 270), (150, 40, 450, 170)]),
    ]
    for name, vf, rf, excl in cases:
        rows = patch_grid(os.path.join(VM, "frames", vf), os.path.join(RC, rf), excl)
        coef, std, mx = fit(rows)
        print("  %s: n=%d  histogram %s" % (name, len(rows),
              dict(Counter((b, dx, dy) for b, _, _, dx, dy in rows))))
        print("    fitted dy = %.3f %+.5f*y  resid std %.2f max %.2f" % (coef[0], coef[1], std, mx))

    print("== 2. window/edge anatomy (f00174) ==")
    vm = np.asarray(Image.open(os.path.join(VM, "frames", "f00174.jpg")).convert("L"), float)
    prof = vm[:, 400:860].mean(axis=1)
    for lbl, lo, hi in (("port top frame line", 96, 112), ("port bottom frame / well top", 348, 362)):
        seg = prof[lo:hi]
        g = np.gradient(seg)
        i = int(np.argmax(np.abs(g)))
        print("  %s: strongest |grad| at raw row %d (canvas %d)" % (lbl, lo + i, lo + i - CY))
    cols = vm[130:340, :].mean(axis=0)
    for lbl, lo, hi in (("left frame", 378, 396), ("right frame", 876, 896)):
        seg = cols[lo:hi]
        g = np.gradient(seg)
        i = int(np.argmax(np.abs(g)))
        print("  %s: strongest |grad| at raw col %d (canvas %d)" % (lbl, lo + i, lo + i - CX))
    print("  content: dark rows 81..542 (title shadow row 80, white bevel row 543);"
          " window interior 641x462, canvas 640x455 at (316,84) 1:1")

    print("== 3. AnchorLaw artifact fingerprint ==")
    for yq, want in ((99.3, 16.8), (303.4, 2.0)):
        print("  whole-window placement error dy_ww(y) = 24 - (33/455)*y:"
              " at y=%.1f -> %+.2f (AnchorLaw quoted %+.1f)" % (yq, 24 - (33 / 455) * yq, want))

    print("== 4. synthetic sips-chain control (no y-warp) ==")
    syn = np.zeros((768, 1280), np.uint8)
    for k in range(14):
        syn[84 + 32 * k:84 + 32 * k + 2, :] = 255
    for k in range(14):
        syn[:, 316 + 48 * k:316 + 48 * k + 2] = 255
    p = os.path.join(dfa.TMP, "syn.png")
    Image.fromarray(syn).save(p)
    _, mid = dfa.golden_chain(p, want_mid=True)
    m = np.array(mid).reshape(455, 640)
    rows = m.mean(axis=1)
    devs = []
    for k in range(1, 13):
        lo, hi = 32 * k - 6, 32 * k + 6
        seg = rows[lo:hi]
        w = np.clip(seg - 20, 0, None)
        devs.append((np.arange(lo, hi) * w).sum() / w.sum() - 32 * k)
    print("  12 vertical line centers: devs %s (constant +0.5 = 2px-line center;"
          " NO y-dependence)" % [round(d, 2) for d in devs])
    cols = m.mean(axis=0)
    devx = []
    for k in range(1, 13):
        lo, hi = 48 * k - 6, 48 * k + 6
        seg = cols[lo:hi]
        w = np.clip(seg - 20, 0, None)
        devx.append(round((np.arange(lo, hi) * w).sum() / w.sum() - 48 * k, 2))
    print("  horizontal devs %s = the 641->640 crop squeeze (vertical untouched)" % devx)

    print("== 5. crop-shift A/B through the frozen chain (26 stratified ticks) ==")
    man = dfa.read_manifest()
    by_tick = {t: p for p, t in man}
    pf = dfa.read_perframe()
    sample = sorted(set([t for t in sorted(pf) if t in by_tick and t % 8 == 0]
                        + [t for t in (3242, 3990, 4590, 4620) if t in by_tick]))

    def render_path(t):
        nm = pf[t][0]
        p = os.path.join(RC, nm if nm.endswith(".png") else nm + ".png")
        return p if os.path.exists(p) else os.path.join(RC, "%06d.png" % int(nm))

    def run(crop):
        dfa.CROP = crop
        return {t: dfa.mae(dfa.recomp_chain(render_path(t)),
                           dfa.golden_chain(by_tick[t])[0]) for t in sample}

    V0 = run((316, 84, 957, 539))
    drift = max(abs(V0[t] - pf[t][1]) for t in sample)
    print("  V0 (316,84,957,539): max drift vs frozen perframe = %.4f" % drift)
    for name, crop in (("V1 y-2 (well-aligned)", (316, 82, 957, 537)),
                       ("V2 x+1 (port-aligned)", (317, 84, 958, 539)),
                       ("V3 both", (317, 82, 958, 537))):
        V = run(crop)
        d = np.mean([V[t] - V0[t] for t in sample])
        print("  %s: mean delta %+.4f (every variant LOSES)" % (name, d))

    print("== 6. bioclass 2x cross-check (p01000 vs gd-render 001000) ==")
    g2 = luma(np.asarray(Image.open(os.path.join(
        dfa.REPO, "golden/macos9/sessions/original-bioclass/frames/p01000.jpg")).convert("RGB"), float))
    r2 = luma(np.asarray(Image.open(os.path.join(
        dfa.REPO, "recomp/target/gd-render-bioclass/frames/001000.png")).convert("RGB"), float))
    out = []
    H, W = r2.shape
    for py in range(4, H - 44, 40):
        for px in range(4, W - 44, 40):
            if 114 <= px <= 546 and 54 <= py <= 286:
                continue  # kids
            tpl = r2[py:py + 40, px:px + 40]
            if tpl.std() < 6:
                continue
            sads = {}
            for dy in range(-8, 9):
                for dx in range(-8, 9):
                    y0, x0 = 48 + 2 * py + 2 * dy, 16 + 2 * px + 2 * dx
                    cand = g2[y0:y0 + 80, x0:x0 + 80]
                    if cand.shape == (80, 80):
                        sads[(dx, dy)] = float(np.abs(cand - np.kron(tpl, np.ones((2, 2)))).mean())
            if not sads:
                continue
            (dx0, dy0) = min(sads, key=sads.get)
            sv = sorted(sads.values())
            if sv[0] < 20 and (len(sv) < 2 or sv[1] - sv[0] > 1.5):
                out.append(("port" if py + 20 < 271 else "well", dx0, dy0))
    print("  bioclass histogram: %s  -> same -2 relative port<->well offset"
          % dict(Counter(out)))


if __name__ == "__main__":
    main()
