#!/usr/bin/env python3
"""demo STAGE-TERM RE-MEASUREMENT (wave 10, L1Remeasure lane).

Wave-9 (StageTerm) decomposed the old-metric stage term into levers L1..L6
and named wave-10 order L1 -> L2 -> L4. BEFORE any landing, ChromeLaw's
wave-9 crop fix (golden crop 310,60,962,548 -> 316,84,957,539,
canvas-registered 641x455, no golden-side squeeze) re-registered the metric,
so every L1/L2/L4 number had to be re-measured under the new crop: the old
VM-metric port interior (74.6,42.9)+490x232 was an artifact of the 488->455
squeeze; the content-rect crop puts the VM stage interior (386,106)-(886,355)
at content (70,22)+500x249, ~1 px from the render port (SCENE_AT (69,21),
SCENE_CLIP (69,21,571,273)). This tool re-runs the wave-9 decomposition in
the NEW 640x455 mid space on 3 static + 2 dynamic ticks:

  0. chain replication gate on the NEW perframe rows (aborts on drift)
  1. aligned mids at 5 ticks:
       3400  Gary alone, caption OFF (VM truth f00114, dedup-held 3242..3614) [static]
       3990  both actors, caption ON  (f00136)                                 [static]
       4620  Matt alone, caption OFF  (f00174; fully-static span)              [static]
       3242  school-shot cut onset, same f00114 at its manifest tick           [dynamic]
       4605  caption-clear boundary (VM cleared, render holds ~3 ticks)        [dynamic]
  2. region split (new-crop rects) + port tile map
  3. actor-box isolation from signed A/B self-diffs + masked translation
     sweep (position vs cel vs mirror attribution)
  4. port free-fit (R rect resized onto the G port interior) + post-fit
     residual -> the L1 verdict in the new metric
  5. bare-port tone/structure, 441-overlay edge slivers, caption band
  6. render-side port edge probe
  7. artifacts: side/heat PNGs per tick, actor zooms, JSON

New-crop geometry: crop (316,84,957,539) = 641x455 -> sips 640x455 (x squeeze
640/641, y identity). VM port interior content (70,22)-(570,271) -> metric
(69.9,22)+499x249 ~= (70,22)+500x249. Render-side port per player.rs
constants (read-only): SCENE_AT (69,21), port 502x252, SCENE_CLIP
(69,21,571,273); wave-9 measured its empirical content rect (69,22)+500x249.
Scene->metric maps:
  G: sx=(x-70)*1.0016, sy=y-22   (canvas-registered, ~1:1)
  R: unchanged from wave 9 (sx=(x-69)/1.004, sy=(y-21)/0.996)
 """

import json
import math
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import demo_floor_analysis as dfa  # frozen chain helpers (sips/crop/parse/quant/mae/pairing)

ART = os.path.join(dfa.REPO, "recomp/target/demo-stage-term-w10")
os.makedirs(ART, exist_ok=True)

# Wave-9 crop law (ChromeLaw): the baseline perframe rows below were produced
# with golden crop 316,84,957,539. dfa's module default stays pinned to the
# wave-8 crop (it is the wave-8 record); this tool overrides it to the live
# baseline chain BEFORE any chain call.
dfa.CROP = (316, 84, 957, 539)

# ---- new-crop geometry (display-space 640x455 mids) ---------------------
G_PORT = (70, 22, 570, 271)      # x0,y0,x1,y1 golden-side stage port interior
R_PORT = (69, 21, 571, 273)      # render-side port per player.rs constants
CAP_BAND = (70, 271, 570, 450)   # caption well below the port
INK_ROWS = (300, 340)            # ink scan window inside the band (ink ~313..325)
TOP_CHROME = (0, 0, 640, 21)     # theater dressing above the port frame
BOTTOM_CHROME = (0, 450, 640, 455)
SIDE_CHROME = (21, 0, 271, 70), (21, 570, 271, 640)  # (rows, cols) pairs below

TICKS = [
    (3400, "frames/f00114.jpg", "gary-alone-static", False),
    (3990, "frames/f00136.jpg", "both-actors-caption", True),
    (4620, "frames/f00174.jpg", "matt-alone-static", False),
    (3242, "frames/f00114.jpg", "school-cut-onset-dyn", False),
    (4605, "frames/f00173.jpg", "caption-clear-boundary-dyn", False),
]
AB_VM = ("frames/f00114.jpg", "frames/f00174.jpg")  # VM A/B pair: cast-only diff

VALIDATE_TICKS = (3242, 3990, 4590, 4620)
WAVE10_PINNED = {3242: 4.4641, 3990: 5.3695, 4590: 5.6171, 4620: 4.2363}
# Pinned from golden/baselines/demo.perframe.txt under the WAVE-9 crop law
# (316,84,957,539; mean 5.4161 @181). The gate aborts on drift from these.



def rect_slice(rect):
    x0, y0, x1, y1 = rect
    return slice(y0, y1), slice(x0, x1)


def region_stats(diff, rect):
    y0, y1, x0, x1 = rect[1], rect[3], rect[0], rect[2]
    d = diff[y0:y1, x0:x1]
    n = d.size
    mad = float(np.abs(d).sum()) / (640.0 * 455.0)  # share of full-frame mean |diff|
    off = float(d.mean())
    struct = float(np.abs(d - off).mean())
    return {"rect": [x0, y0, x1, y1], "mad_share": round(mad, 3),
            "mean_absdiff": round(float(np.abs(d).mean()), 2),
            "offset_R_minus_G": round(off, 2), "structure": round(struct, 2)}


def label_clusters(mask, min_mass=150):
    """8-connected components on a bool mask; returns list of (x0,y0,x1,y1,mass)."""
    ys, xs = np.nonzero(mask)
    pts = set(zip(ys.tolist(), xs.tolist()))
    seen = set()
    boxes = []
    for p in sorted(pts):
        if p in seen:
            continue
        stack = [p]
        seen.add(p)
        comp = []
        while stack:
            y, x = stack.pop()
            comp.append((y, x))
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    q = (y + dy, x + dx)
                    if q in pts and q not in seen:
                        seen.add(q)
                        stack.append(q)
        if len(comp) < min_mass:
            continue
        cy = [c[0] for c in comp]
        cx = [c[1] for c in comp]
        boxes.append((min(cx), min(cy), max(cx) + 1, max(cy) + 1, len(comp)))
    boxes.sort(key=lambda b: -b[4])
    return boxes


def ncc(a, b):
    a = a - a.mean()
    b = b - b.mean()
    den = math.sqrt(float((a * a).sum()) * float((b * b).sum()))
    return float((a * b).sum()) / den if den > 0 else 0.0


def sweep(g, r, box, pad=26, rng=22):
    """Translate R against G around `box` (x0,y0,x1,y1 in mid space).
    Returns best shifts for straight and mirrored R with MAE/NCC."""
    x0, y0, x1, y1 = box
    wx0, wy0 = max(x0 - pad, 0), max(y0 - pad, 0)
    wx1, wy1 = min(x1 + pad, 640), min(y1 + pad, 455)
    win = (slice(wy0, wy1), slice(wx0, wx1))
    gwin = g[win]

    def scan(step, center):
        best = None
        for dy in range(center[1] - 3 * step, center[1] + 3 * step + 1, step):
            for dx in range(center[0] - 3 * step, center[0] + 3 * step + 1, step):
                ys, ye = wy0 + dy, wy1 + dy
                xs, xe = wx0 + dx, wx1 + dx
                if ys < 0 or xs < 0 or ye > 455 or xe > 640:
                    continue
                rwin = r[ys:ye, xs:xe]
                m = float(np.abs(gwin - rwin).mean())
                if best is None or m < best[0]:
                    best = (m, dx, dy)
        return best

    straight = scan(2, (0, 0))
    straight = scan(1, (straight[1], straight[2]))
    mir = scan(2, (0, 0))
    mir = scan(1, (mir[1], mir[2]))
    bdx, bdy = straight[1], straight[2]
    ys, ye, xs, xe = wy0 + bdy, wy1 + bdy, wx0 + bdx, wx1 + bdx
    out = {
        "window": [wx0, wy0, wx1, wy1],
        "straight": {"mae0": round(float(np.abs(gwin - r[win]).mean()), 2),
                     "best": [bdx, bdy], "mae_best": round(straight[0], 2),
                     "ncc0": round(ncc(gwin, r[win]), 3),
                     "ncc_best": round(ncc(gwin, r[ys:ye, xs:xe]), 3)},
        "mirrored": {"best": [mir[1], mir[2]], "mae_best": round(mir[0], 2),
                     "ncc_best": None},
    }
    mys, mye, mxs, mxe = wy0 + mir[2], wy1 + mir[2], wx0 + mir[1], wx1 + mir[1]
    out["mirrored"]["ncc_best"] = round(ncc(gwin, np.fliplr(r[mys:mye, mxs:mxe])), 3)
    return out


def heat_png(diff, path, boxes=(), port=G_PORT, band=CAP_BAND):
    v = np.clip(np.abs(diff) * 4.0, 0, 255).astype(np.uint8)
    rgb = np.zeros((455, 640, 3), np.uint8)
    rgb[..., 0] = v
    rgb[..., 1] = (v * v) >> 8
    rgb[..., 2] = (v * v * v) >> 16
    def rect(a, r, color):
        x0, y0, x1, y1 = r
        a[y0:y1, x0, :] = color
        a[y0:y1, x1 - 1, :] = color
        a[y0, x0:x1, :] = color
        a[y1 - 1, x0:x1, :] = color
    rect(rgb, port, (0, 255, 0))
    rect(rgb, band, (60, 60, 255))
    for i, b in enumerate(boxes):
        rect(rgb, b[:4], (0, 255, 255) if i == 0 else (255, 0, 255))
    Image.fromarray(rgb).save(path)


def gray_png(a, path):
    v = np.clip(a, 0, 255).astype(np.uint8)
    Image.fromarray(v, "L").save(path)


def side_png(g, r, diff, path, boxes=()):
    h = np.clip(np.abs(diff) * 4.0, 0, 255).astype(np.uint8)
    canvas = np.full((455, 640 * 3 + 16, 3), 30, np.uint8)
    for i, a in enumerate((g, r)):
        v = np.clip(a, 0, 255).astype(np.uint8)
        canvas[:, i * (640 + 8):i * (640 + 8) + 640, 0] = v
        canvas[:, i * (640 + 8):i * (640 + 8) + 640, 1] = v
        canvas[:, i * (640 + 8):i * (640 + 8) + 640, 2] = v
    o = 2 * (640 + 8)
    canvas[:, o:o + 640, 0] = h
    canvas[:, o:o + 640, 1] = (h.astype(int) * h) >> 8
    canvas[:, o:o + 640, 2] = (h.astype(int) * h * h) >> 16
    def rect(a, rr, color, xoff=0):
        x0, y0, x1, y1 = rr
        a[y0:y1, xoff + x0, :] = color
        a[y0:y1, xoff + x1 - 1, :] = color
        a[y0, xoff + x0:xoff + x1, :] = color
        a[y1 - 1, xoff + x0:xoff + x1, :] = color
    for xoff in (0, 640 + 8, 2 * (640 + 8)):
        rect(canvas, G_PORT, (0, 255, 0), xoff)
        rect(canvas, CAP_BAND, (60, 60, 255), xoff)
        for i, b in enumerate(boxes):
            rect(canvas, b[:4], (0, 255, 255) if i == 0 else (255, 0, 255), xoff)
    Image.fromarray(canvas).save(path)


def zoom_png(g, r, box, path, z=3):
    x0, y0, x1, y1 = box
    gc = g[y0:y1, x0:x1]
    rc = r[y0:y1, x0:x1]
    d = np.clip(np.abs(gc - rc) * 4.0, 0, 255).astype(np.uint8)
    h, w = gc.shape
    canvas = np.full((h, w * 3 + 16, 3), 30, np.uint8)
    for i, a in enumerate((gc, rc)):
        v = np.clip(a, 0, 255).astype(np.uint8)
        tile = np.stack([v, v, v], -1)
        canvas[:, i * (w + 8):i * (w + 8) + w, :] = tile
    o = 2 * (w + 8)
    canvas[:, o:o + w, 0] = d
    canvas[:, o:o + w, 1] = (d.astype(int) * d) >> 8
    canvas[:, o:o + w, 2] = (d.astype(int) * d * d) >> 16
    img = Image.fromarray(canvas).resize(((w * 3 + 16) * z, h * z), Image.NEAREST)
    img.save(path)


def main():
    summary = {"date": "2026-10-12", "tool": "tools/demo_stage_term.py",
               "metric_space": "wave-10 crop (316,84,957,539) 640x455 mid luma (display), BT.601 f64"}

    # ---- 0. chain replication gate ----------------------------------------
    print("== 0. chain replication gate (wave-10 rows pinned in-script, crop 316,84,957,539) ==")
    manifest = dict((t, p) for p, t in dfa.read_manifest())
    ok_all = True
    for t in VALIDATE_TICKS:
        g = dfa.golden_chain(manifest[t])[0]
        v, n = dfa.best_pair(g, t)
        ref = WAVE10_PINNED[t]
        delta = abs(v - ref)
        ok = delta < 5e-4
        ok_all = ok_all and ok
        print("  tick %4d: mine %.4f @ %06d | pinned %.4f | delta %.4f %s"
              % (t, v, n, ref, delta, "OK" if ok else "MISMATCH"))
    if not ok_all:
        print("  CHAIN REPLICATION FAILED -- aborting (numbers would be void)")
        sys.exit(1)

    # ---- 1. aligned mids ---------------------------------------------------
    print("\n== 1. aligned G/R mids at 3 static + 2 dynamic ticks ==")
    data = {}
    for tick, vmf, tag, cap_on in TICKS:
        vm_path = os.path.join(dfa.VM, vmf)
        g250 = dfa.golden_chain(vm_path)[0]
        v, n = dfa.best_pair(g250, tick)
        rpng = os.path.join(dfa.RECOMP, "%06d.png" % n)
        r250 = dfa.recomp_chain(rpng)
        frozen = WAVE10_PINNED.get(tick)
        g_mid = np.array(dfa.mid_luma_640x455(vm_path)).reshape(455, 640)
        r_mid = np.array(dfa.png_luma_640x455(rpng)).reshape(455, 640)
        diff = r_mid - g_mid
        ink_g = dfa.ink_count_640(g_mid.ravel().tolist())
        ink_r = dfa.ink_count_640(r_mid.ravel().tolist())
        assert (ink_g > 100) == cap_on, "VM ink state unexpected at %d" % tick
        m250 = dfa.mae(g250, r250)
        data[tick] = dict(vmf=vmf, frame=n, tag=tag, g=g_mid, r=r_mid, diff=diff,
                          mae250=m250, frozen=frozen)
        print("  tick %4d (%s): VM %s vs render %06d.png  chain MAE %.4f  (frozen %s)"
              % (tick, tag, vmf, n, m250, "%.4f" % frozen if frozen else "n/a"))
        print("    caption ink px: VM %d render %d" % (ink_g, ink_r))
        full_mae = float(np.abs(diff).mean())
        print("    mid-space mean |R-G| = %.2f" % full_mae)

    # ---- 2. region split ----------------------------------------------------
    print("\n== 2. region split (wave-10 rects, contribution = share of full-frame mean |diff|) ==")
    for tick in data:
        d = data[tick]["diff"]
        print("  tick %d:" % tick)
        regs = [("top_chrome", TOP_CHROME), ("port", G_PORT), ("caption_band", CAP_BAND),
                ("bottom_chrome", BOTTOM_CHROME)]
        tot = 0.0
        for nm, rect in regs:
            st = region_stats(d, rect)
            tot += st["mad_share"]
            print("    %-14s share %.3f  mean|d| %.2f  offset(R-G) %+.2f  structure %.2f"
                  % (nm, st["mad_share"], st["mean_absdiff"], st["offset_R_minus_G"], st["structure"]))
        side = 0.0
        for (ry0, ry1), (cx0, cx1) in (((21, 271), (0, 70)), ((21, 271), (570, 640))):
            dd = d[ry0:ry1, cx0:cx1]
            side += float(np.abs(dd).sum()) / (640.0 * 455.0)
        tot += side
        print("    side_chrome    share %.3f" % side)
        print("    sum of shares  %.3f (full-frame mean |diff| %.2f)"
              % (tot, float(np.abs(d).mean())))

    # ---- 3. port tile map ---------------------------------------------------
    print("\n== 3. port tile map (14x7 over rows 22..271 cols 70..570; hottest 8 per tick) ==")
    tiles = {}
    for tick in data:
        d = data[tick]["diff"]
        y0, y1, x0, x1 = 22, 271, 70, 570
        th, tw = (y1 - y0) // 7, (x1 - x0) // 14
        rows = []
        for ty in range(7):
            for tx in range(14):
                dd = d[y0 + ty * th: y0 + (ty + 1) * th, x0 + tx * tw: x0 + (tx + 1) * tw]
                rows.append((float(np.abs(dd).mean()), float(dd.mean()),
                             x0 + tx * tw, y0 + ty * th, x0 + (tx + 1) * tw, y0 + (ty + 1) * th))
        rows.sort(key=lambda r: -r[0])
        tiles[tick] = rows
        print("  tick %d hottest tiles (mean|d|, offset, col range, row range):" % tick)
        for m, off, a, b, c, e in rows[:8]:
            print("    %6.2f  %+7.2f   cols %3d..%3d  rows %3d..%3d" % (m, off, a, c, b, e))
        port_mad = float(np.abs(d[22:271, 70:570]).mean())
        print("    port mean |d| %.2f | port tone offset %+.2f | port structure %.2f"
              % (port_mad, float(d[22:271, 70:570].mean()),
                 float(np.abs(d[22:271, 70:570] - d[22:271, 70:570].mean()).mean())))

    # ---- 4. actor isolation via signed A/B self-diffs + wide masked sweep ----
    print("\n== 4. actor isolation (signed self-diffs) + wide masked sweep ==")
    gA = data[3400]["g"]; gB = data[4620]["g"]
    rA = data[3400]["r"]; rB = data[4620]["r"]

    def port_of(m, rect):
        out = np.zeros_like(m)
        x0, y0, x1, y1 = rect
        out[y0:y1, x0:x1] = m[y0:y1, x0:x1]
        return out

    # A=3400 holds Gary only; B=4620 holds Matt only. Sign separates even
    # overlapping draws: A-minus-B = Gary-only content, B-minus-A = Matt-only.
    vm_gary_m = port_of((gA - gB) > 10, G_PORT)
    vm_matt_m = port_of((gB - gA) > 10, G_PORT)
    r_gary_m = port_of((rA - rB) > 10, R_PORT)
    r_matt_m = port_of((rB - rA) > 10, R_PORT)

    def first_box(mask, mass=400):
        b = label_clusters(mask, min_mass=mass)
        return b[0] if b else None

    vgb, vmb, rgb, rmb = (first_box(m) for m in (vm_gary_m, vm_matt_m, r_gary_m, r_matt_m))
    print("  VM Gary box %s | VM Matt box %s" % (vgb, vmb))
    print("  R  Gary box %s | R  Matt box %s" % (rgb, rmb))

    def to_scene_g(x, y):
        # G port interior (70,22)+500x249 is canvas-registered (~1:1; the only
        # scale is the chain's 641->640 x squeeze, 1.0016 scene px per mid px).
        return (round((x - 70) * 641.0 / 640.0, 1), round(y - 22, 1))

    def dilate(mask, it=2):
        m = mask.copy()
        for _ in range(it):
            m = m | np.roll(m, 1, 0) | np.roll(m, -1, 0) | np.roll(m, 1, 1) | np.roll(m, -1, 1)
        return m

    def masked_sweep(g, r, mask, flip_cx=None, rng=60):
        ys, xs = np.nonzero(mask)
        gv = g[ys, xs]
        if flip_cx is not None:
            xs_s = (2 * flip_cx - xs).astype(int)
        else:
            xs_s = xs

        def score(dx, dy):
            ry = ys + dy; rx = xs_s + dx
            ok = (ry >= 0) & (ry < 455) & (rx >= 0) & (rx < 640)
            return float(np.abs(gv[ok] - r[ry[ok], rx[ok]]).mean())

        def ncc_at(dx, dy):
            ry = ys + dy; rx = xs_s + dx
            ok = (ry >= 0) & (ry < 455) & (rx >= 0) & (rx < 640)
            return ncc(gv[ok], r[ry[ok], rx[ok]])

        best = None
        for dy in range(-rng, rng + 1, 4):
            for dx in range(-rng, rng + 1, 4):
                v = score(dx, dy)
                if best is None or v < best[0]:
                    best = (v, dx, dy)
        for dy in range(best[2] - 4, best[2] + 5):
            for dx in range(best[1] - 4, best[1] + 5):
                v = score(dx, dy)
                if v < best[0]:
                    best = (v, dx, dy)
        m0 = score(0, 0)
        return {"mae0": round(m0, 2), "best": [best[1], best[2]],
                "mae_best": round(best[0], 2),
                "ncc0": round(ncc_at(0, 0), 3),
                "ncc_best": round(ncc_at(best[1], best[2]), 3)}

    actor_report = {}
    for name, tick, vmask, vbox, rmask_, rbox in (
            ("gary@3400", 3400, vm_gary_m, vgb, r_gary_m, rgb),
            ("matt@4620", 4620, vm_matt_m, vmb, r_matt_m, rmb)):
        if vbox is None:
            print("  %s: NO VM BOX -- cannot attribute" % name)
            continue
        g = data[tick]["g"]; r = data[tick]["r"]; d = data[tick]["diff"]
        sw = masked_sweep(g, r, dilate(vmask))
        swf = None
        if rbox:
            cx = (rbox[0] + rbox[2]) / 2.0
            swf = masked_sweep(g, r, dilate(vmask), flip_cx=cx)
        vx0, vy0, vx1, vy1 = vbox[:4]
        union = vbox[:4]
        if rbox:
            union = (min(vx0, rbox[0]), min(vy0, rbox[1]), max(vx1, rbox[2]), max(vy1, rbox[3]))
        box_share = float(np.abs(d[union[1]:union[3], union[0]:union[2]]).sum()) / (640.0 * 455.0)
        rep = {"vm_box_mid": list(vbox[:4]),
               "vm_box_scene": [to_scene_g(vx0, vy0), to_scene_g(vx1, vy1)],
               "vm_mask_px": int(vmask.sum()),
               "r_box_mid": list(rbox[:4]) if rbox else None,
               "r_mask_px": int(rmask_.sum()),
               "union_mae_share_of_frame": round(box_share, 3),
               "union_mean_absdiff": round(float(np.abs(d[union[1]:union[3], union[0]:union[2]]).mean()), 2),
               "sweep": sw}
        if swf:
            rep["mirror"] = {"best": swf["best"], "mae_best": swf["mae_best"]}
        actor_report[name] = rep
        print("  %s: VM box %s (scene %s..%s, %d px) | R box %s (%d px)"
              % (name, vbox[:4], rep["vm_box_scene"][0], rep["vm_box_scene"][1],
                 int(vmask.sum()), rbox[:4] if rbox else None, int(rmask_.sum())))
        if rbox:
            print("    center delta R-VM: (%+.1f, %+.1f) mid px"
                  % ((rbox[0] + rbox[2] - vx0 - vx1) / 2.0, (rbox[1] + rbox[3] - vy0 - vy1) / 2.0))
        print("    masked shift: best (dx,dy)=(%+d,%+d)  MAE %.2f -> %.2f  NCC %.3f -> %.3f"
              % (sw["best"][0], sw["best"][1], sw["mae0"], sw["mae_best"], sw["ncc0"], sw["ncc_best"]))
        if swf:
            print("    mirror control (pivot R box center): best (dx,dy)=(%+d,%+d) MAE %.2f -> %s"
                  % (swf["best"][0], swf["best"][1], swf["mae_best"],
                     "WINS" if swf["mae_best"] < sw["mae_best"] * 0.9 else "no"))
        print("    union-box MAE share of frame %.3f (mean|d| %.2f)"
              % (box_share, rep["union_mean_absdiff"]))

    # ---- 4b. G->R port geometry fit + post-alignment residual -----------------
    print("\n== 4b. port geometry fit: R rect (x0,y0,w,h) resized onto G port interior (70,22)+500x249 ==")
    from PIL import Image as PILImage
    gx0, gy0 = G_PORT[0], G_PORT[1]
    gw, gh = G_PORT[2] - G_PORT[0], G_PORT[3] - G_PORT[1]

    def fit_ncc(src_r, x0, y0, w, h, gp, fm):
        crop = src_r[y0:y0 + h, x0:x0 + w]
        rs = np.array(PILImage.fromarray(
            np.clip(crop, 0, 255).astype(np.uint8)).resize((gw, gh), PILImage.BILINEAR), float)
        return ncc(gp[fm], rs[fm])

    for tick, amask, aname in ((3400, vm_gary_m, "gary"), (4620, vm_matt_m, "matt")):
        gport = data[tick]["g"][G_PORT[1]:G_PORT[3], G_PORT[0]:G_PORT[2]]
        fitmask = np.ones((gh, gw), bool)
        b = first_box(amask, mass=400)
        if b:
            ax0 = max(b[0] - G_PORT[0] - 4, 0); ay0 = max(b[1] - G_PORT[1] - 4, 0)
            ax1 = min(b[2] - G_PORT[0] + 4, gw); ay1 = min(b[3] - G_PORT[1] + 4, gh)
            fitmask[ay0:ay1, ax0:ax1] = False
        best = None
        for w in range(486, 509, 2):
            for h in range(228, 253, 2):
                for dy in range(-26, 3, 2):
                    for dx in range(-10, 9, 2):
                        x0, y0 = 69 + dx, 21 + dy
                        if x0 < 0 or y0 < 0 or x0 + w > 640 or y0 + h > 455:
                            continue
                        c = fit_ncc(data[tick]["r"], x0, y0, w, h, gport, fitmask)
                        if best is None or c > best[0]:
                            best = (c, x0, y0, w, h)
        c0, bx0, by0, bw, bh = best
        for w in range(bw - 2, bw + 3):
            for h in range(bh - 2, bh + 3):
                for y0 in range(by0 - 2, by0 + 3):
                    for x0 in range(bx0 - 2, bx0 + 3):
                        if x0 < 0 or y0 < 0 or x0 + w > 640 or y0 + h > 455:
                            continue
                        c = fit_ncc(data[tick]["r"], x0, y0, w, h, gport, fitmask)
                        if c > best[0]:
                            best = (c, x0, y0, w, h)
        c, fx0, fy0, fw, fh = best
        aligned = np.array(PILImage.fromarray(
            np.clip(data[tick]["r"][fy0:fy0 + fh, fx0:fx0 + fw], 0, 255).astype(np.uint8)
        ).resize((gw, gh), PILImage.BILINEAR), float)
        ad = aligned - gport
        pre = float(np.abs(data[tick]["diff"][G_PORT[1]:G_PORT[3], G_PORT[0]:G_PORT[2]]).mean())
        post = float(np.abs(ad).mean())
        print("  tick %d best fit: R rect (%d,%d)+%dx%d  NCC %.3f  (code rect (69,21)+502x252;"
              % (tick, fx0, fy0, fw, fh, c))
        print("    VM-metric port interior (70,22)+500x249 (canvas-registered; code rect (69,21)+502x252)")
        print("    port mean|d|: pre %.2f -> post-alignment %.2f  (tone %+.2f, structure %.2f)"
              % (pre, post, float(ad.mean()), float(np.abs(ad - ad.mean()).mean())))
        pxf = (gw * gh) / (640.0 * 455.0)
        print("    port MAE share: pre %.3f -> post %.3f  (recovered %.3f of full-frame MAE)"
              % (pre * pxf, post * pxf, (pre - post) * pxf))
        al_left = ad[18:243, 0:11]
        al_top = ad[0:8, 11:gw]
        print("    post-fit slivers: left cols 70..81 %.2f (%+.2f) | top rows 22..29 %.2f (%+.2f)"
              % (float(np.abs(al_left).mean()), float(al_left.mean()),
                 float(np.abs(al_top).mean()), float(al_top.mean())))
        if b:
            ys, xs = np.nonzero(dilate(amask))
            ok = (xs >= G_PORT[0]) & (xs < G_PORT[2]) & (ys >= G_PORT[1]) & (ys < G_PORT[3])
            gv = gport[ys[ok] - gy0, xs[ok] - gx0]
            rv = aligned[ys[ok] - gy0, xs[ok] - gx0]
            print("    post-alignment %s masked MAE %.2f  NCC %.3f"
                  % (aname, float(np.abs(gv - rv).mean()), ncc(gv, rv)))
        full_ad = np.zeros((455, 640))
        full_ad[gy0:gy0 + gh, gx0:gx0 + gw] = ad
        heat_png(full_ad, os.path.join(ART, "tick%d_heat_aligned.png" % tick),
                 boxes=[b[:4]] if b else ())
        print("    artifacts: tick%d_heat_aligned.png" % tick)
        if tick == 3400:
            summary["geometry_fit"] = {"rect": [fx0, fy0, fw, fh], "ncc": round(c, 4),
                                       "port_mean_absdiff_pre": round(pre, 2),
                                       "port_mean_absdiff_post": round(post, 2)}
        else:
            summary["geometry_fit_tick4620"] = {"rect": [fx0, fy0, fw, fh], "ncc": round(c, 4),
                                                "port_mean_absdiff_pre": round(pre, 2),
                                                "port_mean_absdiff_post": round(post, 2)}

    # ---- 5. bare port / overlay slivers / caption band ----------------------
    print("\n== 5. bare port, 441-overlay edge slivers, caption band ==")
    for tick in (3400, 4620):
        d = data[tick]["diff"]
        # bare = port minus padded actor unions of that tick
        pad = 6
        bare = d[22:271, 70:570].copy()
        for key, nm in (("gary@3400", "gary"), ("matt@4620", "matt")):
            rep = actor_report.get(key)
            if not rep:
                continue
            bx = rep["vm_box_mid"]
            if tick == 3400 and nm != "gary":
                continue
            if tick == 4620 and nm != "matt":
                continue
            x0, y0, x1, y1 = bx
            x0 = max(x0 - pad - 70, 0); y0 = max(y0 - pad - 22, 0)
            x1 = min(x1 + pad, 570) - 70; y1 = min(y1 + pad, 271) - 22
            bare[y0:y1, x0:x1] = np.nan
        val = bare[~np.isnan(bare)]
        print("  tick %d bare port: mean|d| %.2f  tone offset(R-G) %+.2f  structure %.2f  (n=%d px)"
              % (tick, float(np.abs(val).mean()), float(val.mean()),
                 float(np.abs(val - val.mean()).mean()), val.size))
        # overlay slivers: port-left cols 70..81 and port-top rows 22..29
        # (the 441 overlay's +(11,7) placement inside the 500x249 interior)
        left = d[40:265, 70:81]
        top = d[22:29, 81:570]
        inner = d[62:262, 120:520]
        print("    sliver left cols 70..81 (bare-440 if overlay sits at +(11,7)): mean|d| %.2f offset %+.2f"
              % (float(np.abs(left).mean()), float(left.mean())))
        print("    sliver top  rows 22..29: mean|d| %.2f offset %+.2f"
              % (float(np.abs(top).mean()), float(top.mean())))
        print("    port interior ref (cols 120..520 rows 62..262): mean|d| %.2f offset %+.2f"
              % (float(np.abs(inner).mean()), float(inner.mean())))

    # caption band at 3990
    d = data[3990]["diff"]
    g = data[3990]["g"]; r = data[3990]["r"]
    y0, y1 = INK_ROWS
    gink = g[y0:y1, 70:570] > 140
    rink = r[y0:y1, 70:570] > 140
    def bbox(mask):
        ys, xs = np.nonzero(mask)
        if len(xs) == 0:
            return None
        return [int(xs.min()) + 70, int(ys.min()) + y0, int(xs.max()) + 70, int(ys.max()) + y0]
    gb, rb = bbox(gink), bbox(rink)
    band_mad = float(np.abs(d[271:450, 70:570]).sum()) / (640.0 * 455.0)
    print("  tick 3990 caption: G ink bbox %s (%d px) | R ink bbox %s (%d px) | band share %.3f"
          % (gb, int(gink.sum()), rb, int(rink.sum()), band_mad))

    # ---- 6. render-side port edge probe ------------------------------------
    print("\n== 6. render-side port edge probe (code says (69,21)-(571,273)) ==")
    r = data[3400]["r"]
    flat_rows = [y for y in range(255, 290)
                 if float(r[y, 69:571].std()) < 1.0]
    print("  flat chrome rows in 255..290: %s" % flat_rows)
    col_profile = np.abs(np.diff(r[100:250, :].mean(axis=0)))
    edges = [int(x) for x in np.nonzero(col_profile > 6.0)[0]]
    print("  strong col edges rows 100..250: %s" % edges[:24])
    row_profile = np.abs(np.diff(r[:, 100:540].mean(axis=1)))
    redges = [int(y) for y in np.nonzero(row_profile > 6.0)[0]]
    print("  strong row edges cols 100..540: %s" % redges[:24])

    # ---- 7. artifacts --------------------------------------------------------
    print("\n== 7. artifacts -> %s ==" % ART)
    for tick in data:
        dd = data[tick]
        boxes = []
        if tick == 3400 and "gary@3400" in actor_report:
            boxes = [actor_report["gary@3400"]["vm_box_mid"]]
        if tick == 4620 and "matt@4620" in actor_report:
            boxes = [actor_report["matt@4620"]["vm_box_mid"]]
        side_png(dd["g"], dd["r"], dd["diff"],
                 os.path.join(ART, "tick%d_side.png" % tick), boxes)
        heat_png(dd["diff"], os.path.join(ART, "tick%d_heat.png" % tick), boxes)
        print("  tick%d: tick%d_side.png tick%d_heat.png" % (tick, tick, tick))
    for name, tick in (("gary@3400", 3400), ("matt@4620", 4620)):
        rep = actor_report.get(name)
        if rep:
            zoom_png(data[tick]["g"], data[tick]["r"], rep["vm_box_mid"],
                     os.path.join(ART, "tick%d_%s_zoom.png" % (tick, name.split("@")[0])))
            print("  tick%d_%s_zoom.png" % (tick, name.split("@")[0]))

    summary["ticks"] = {str(t): {"vm": d["vmf"], "render_frame": "%06d.png" % d["frame"],
                                 "chain_mae": round(d["mae250"], 4),
                                 "frozen_mae": d["frozen"],
                                 "mid_mean_absdiff": round(float(np.abs(d["diff"]).mean()), 2)}
                        for t, d in data.items()}
    summary["regions"] = {str(t): {nm: region_stats(d["diff"], rect)
                                   for nm, rect in (("top_chrome", TOP_CHROME),
                                                    ("port", G_PORT),
                                                    ("caption_band", CAP_BAND),
                                                    ("bottom_chrome", BOTTOM_CHROME))}
                          for t, d in data.items()}
    summary["actor_boxes"] = actor_report
    with open(os.path.join(ART, "stage_term_summary.json"), "w") as f:
        json.dump(summary, f, indent=1)
    print("\n  JSON summary: %s/stage_term_summary.json" % ART)


if __name__ == "__main__":
    main()
