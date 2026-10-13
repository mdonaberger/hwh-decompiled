#!/usr/bin/env python3
"""corpus RESIDUAL DECOMPOSITION (wave 15, ResidDecomp lane): jjfood + philned.

Decomposes the frozen vm-manifest residuals (jjfood 54.71 @374, philned
35.6875 @506) into region/lever shares using the DemoFloor (wave 8) +
L2Anchor/demo_stage_term (wave 10) precedents, adapted to the corpus chain:

  frozen chain: sips -> full BMP, in-memory crop 316,84,957,539 (641x455),
  sips 455x640 mid, sips 125x250, BT.601 luma (unconditional bottom-up flip),
  u8-rounded BEFORE MAE; recomp side: PNG -> sips 125x250 -> quant8.
  pairing: goldendiff --vm-manifest, tpf = tick_rate/fps = 30/30 = 1.0,
  candidates = round(tick)+1 +/-4 names.

Steps (per play):
  0. window-rect verification (VM landmarks vs crop 316,84,957,539)
  1. CHAIN GATE: 5+ pinned perframe rows, delta < 5e-4 required
  2. span census: VM self-MAE timeline -> static/dynamic runs, caption ink
     timeline, R-side black spans (philned fades, excluded per lane order)
  3. static floor: T1 capture self-noise (within-span VM pairs) + observed
     static MAE + systematic remainder (R vs span-mean G)
  4. REGION SPLIT at 640x455 display space (static + dynamic ticks)
  5. SUB-LEVERS on the dominant region: tone/G-R offsets (RGB), actor
     masked-sweep NCC (cel question), caption ink/bbox, port free-fit
     (y-warp verification under the CURRENT crop: RegLaw said dy==0)
  6. decomposition table + floor statement (JSON + PNG artifacts)

Read-only inputs: the capture dirs and recomp/target/*-lut renders.
Scratch: recomp/target/corpus-resid/ ; PNG artifacts land in the session
analysis/ dirs. No Rust, baselines, LUTs, or docs are touched.
"""

import json
import math
import os
import struct
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import demo_floor_analysis as dfa  # frozen-chain helpers (sips/crop/parse/quant)

REPO = dfa.REPO
CAP = os.path.join(REPO, "golden/macos9/sessions/user-corpus-captures")
TMP = os.path.join(REPO, "recomp/target/corpus-resid")
os.makedirs(TMP, exist_ok=True)
dfa.TMP = TMP
dfa.CROP = (316, 84, 957, 539)  # wave-9 content-rect crop law (ChromeLaw)

MW, MH = 640, 455
NPX = MW * MH

PLAYS = {
    "jjfood": dict(
        vm=os.path.join(CAP, "jjfood"),
        recomp=os.path.join(REPO, "recomp/target/jjfood-lut/frames"),
        perframe=os.path.join(CAP, "jjfood/jjfood.perframe.txt"),
        max_name=5595,
    ),
    "philned": dict(
        vm=os.path.join(CAP, "philned"),
        recomp=os.path.join(REPO, "recomp/target/philned-lut/frames"),
        perframe=os.path.join(CAP, "philned/philned.perframe.txt"),
        max_name=9182,
    ),
}

# philned wave-12 modeled op-14 fade spans (Op14Truth, wave 15): fire pairs at
# ticks 3480/3960 and 7227/7281 -> dark spans incl. ramps; pair 3 beyond manifest.
FADE_SPANS_W12 = {"jjfood": [], "philned": [(3480, 3974), (7227, 7295)]}

# wave-10 new-crop display-space geometry (demo_stage_term.py), verified in
# step 0 against each play's own landmarks before use.
G_PORT = (70, 22, 570, 271)
R_PORT = (69, 21, 571, 273)
CAP_BAND = (70, 271, 570, 450)
INK_ROWS = (300, 340)
TOP_CHROME = (0, 0, 640, 21)
BOTTOM_CHROME = (0, 450, 640, 455)
SIDE_CHROME = ((21, 271, 0, 70), (21, 271, 570, 640))  # (row0, row1, col0, col1)

_seq = [0]


def sips(args):
    _seq[0] += 1
    fmt = None
    for i, a in enumerate(args):
        if a == "-s" and i + 2 < len(args) and args[i + 1] == "format":
            fmt = args[i + 2].lower()
    ext = dfa._FMT_EXT.get(fmt, ".out")
    out = os.path.join(TMP, "s%05d%s" % (_seq[0], ext))
    import subprocess
    r = subprocess.run(["sips"] + args + ["--out", out], capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(out):
        raise RuntimeError("sips failed: %s\n%s%s" % (args, r.stdout, r.stderr))
    return out


dfa.sips = sips  # route dfa's helpers through this TMP


def read_manifest(play):
    rows = []
    with open(os.path.join(play["vm"], "vm_manifest.tsv")) as f:
        for line in f:  # corpus manifests are HEADERLESS (wave-16 record)
            parts = line.rstrip("\n").split("\t")
            if len(parts) == 2:
                rows.append((os.path.join(play["vm"], parts[0]), int(parts[1])))
    return rows


def read_perframe(path):
    head = {}
    rows = {}
    with open(path) as f:
        lines = f.read().splitlines()
    for ln in lines[:3]:
        p = ln.split()
        if len(p) == 2:
            head[p[0]] = p[1]
    for ln in lines[3:]:
        p = ln.split()
        if len(p) == 3:
            rows[int(p[0])] = (p[1], float(p[2]))
    return head, rows


def candidates(tick, max_name):
    base = round(tick / 1.0) + 1
    lo, hi = max(base - 4, 1), min(base + 4, max_name)
    return list(range(lo, hi + 1))


def recomp_luma(play, n, _memo={}):
    key = (play["recomp"], n)
    if key not in _memo:
        _memo[key] = dfa.recomp_chain(os.path.join(play["recomp"], "%06d.png" % n))
    return _memo[key]


def best_pair(play, g, tick):
    best = None
    for n in candidates(tick, play["max_name"]):
        v = dfa.mae(recomp_luma(play, n), g)
        if best is None or v < best[0]:
            best = (v, n)
    return best


_g250 = {}


def golden250(path):
    if path not in _g250:
        _g250[path] = dfa.golden_chain(path)[0]
    return _g250[path]


def mae_np(a, b):
    return float(np.abs(a.astype(np.int16) - b.astype(np.int16)).mean())


# ---- RGB mid decoding (tone lever) -----------------------------------------

def parse_bmp_rgb(data):
    """RGB planes of a BMP in DISPLAY orientation."""
    off, w, h, neg, _pad = dfa.bmp_info(data)
    ch = 3
    stride = (w * ch + 3) & ~3
    r = np.zeros((h, w), np.float64)
    g = np.zeros((h, w), np.float64)
    b = np.zeros((h, w), np.float64)
    for yy in range(h):
        row = data[off + yy * stride: off + yy * stride + w * ch]
        arr = np.frombuffer(row, np.uint8).reshape(w, ch)
        r[h - 1 - yy] = arr[:, 2]  # BMP is BGR: byte2=R, byte1=G, byte0=B
        g[h - 1 - yy] = arr[:, 1]
        b[h - 1 - yy] = arr[:, 0]
    return r, g, b


def mid_rgb_640x455(src):
    """640x455 mid via the frozen golden chain (crop + 455x640), display RGB."""
    conv = sips(["-s", "format", "bmp", src])
    cropped = os.path.join(TMP, "c%05d_cropped.bmp" % _seq[0])
    with open(cropped, "wb") as f:
        f.write(dfa.crop_bmp_bytes(dfa.read_bmp(conv), dfa.CROP))
    mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", cropped])
    data = dfa.read_bmp(mid)
    for p in (conv, cropped, mid):
        os.remove(p)
    r, g, b = parse_bmp_rgb(data)  # metric orientation (bottom-up parsed)
    assert r.shape == (MH, MW), r.shape
    # display orientation = undo the frozen parser flip (region analysis only)
    return np.ascontiguousarray(r[::-1]), np.ascontiguousarray(g[::-1]), np.ascontiguousarray(b[::-1])


def png_rgb_640x455(src):
    """RGB planes of a 640x455 render PNG (display orientation)."""
    import zlib
    with open(src, "rb") as f:
        data = f.read()
    assert data[:8] == b"\x89PNG\r\n\x1a\n"
    pos, idat, ihdr, plte = 8, bytearray(), None, None
    while pos < len(data):
        ln = struct.unpack_from(">I", data, pos)[0]
        typ = data[pos + 4:pos + 8]
        chunk = data[pos + 8:pos + 8 + ln]
        if typ == b"IHDR":
            ihdr = struct.unpack_from(">IIBBBBB", chunk, 0)
        elif typ == b"IDAT":
            idat += chunk
        elif typ == b"PLTE":
            plte = chunk
        pos += 12 + ln
    w, h, depth, ctype, _c, _f, interlace = ihdr
    assert (w, h) == (MW, MH) and depth == 8 and interlace == 0
    ch = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ctype]
    raw = zlib.decompress(bytes(idat))
    stride = w * ch
    planes = [np.zeros((h, w), np.float64) for _ in range(3)]
    prev = bytearray(stride)
    p = 0
    for y in range(h):
        ft = raw[p]
        p += 1
        row = bytearray(raw[p:p + stride])
        p += stride
        if ft == 1:
            for i in range(ch, stride):
                row[i] = (row[i] + row[i - ch]) & 0xFF
        elif ft == 2:
            for i in range(stride):
                row[i] = (row[i] + prev[i]) & 0xFF
        elif ft == 3:
            for i in range(stride):
                a = row[i - ch] if i >= ch else 0
                row[i] = (row[i] + ((a + prev[i]) >> 1)) & 0xFF
        elif ft == 4:
            for i in range(stride):
                a = row[i - ch] if i >= ch else 0
                b2 = prev[i]
                c = prev[i - ch] if i >= ch else 0
                pa, pb, pc = abs(b2 - c), abs(a - c), abs(a + b2 - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (b2 if pb <= pc else c)
                row[i] = (row[i] + pr) & 0xFF
        for x in range(w):
            o = x * ch
            if ctype == 3:
                pi = row[o] * 3
                rr, gg, bb = plte[pi], plte[pi + 1], plte[pi + 2]
            else:
                rr, gg, bb = row[o], row[o + 1], row[o + 2]
            planes[0][y, x] = rr
            planes[1][y, x] = gg
            planes[2][y, x] = bb
        prev = row
    return planes


def ink_stats(mid, x0=70, y0=300, x1=570, y1=340):
    band = mid[y0:y1, x0:x1]
    mask = band > 140
    n = int(mask.sum())
    if n == 0:
        return 0, None
    ys, xs = np.nonzero(mask)
    return n, [int(xs.min()) + x0, int(ys.min()) + y0, int(xs.max()) + x0, int(ys.max()) + y0]


def region_stats(diff, rect):
    y0, y1, x0, x1 = rect[1], rect[3], rect[0], rect[2]
    d = diff[y0:y1, x0:x1]
    return {
        "mad_share": round(float(np.abs(d).sum()) / NPX, 3),
        "mean_absdiff": round(float(np.abs(d).mean()), 2),
        "offset_R_minus_G": round(float(d.mean()), 2),
        "structure": round(float(np.abs(d - d.mean()).mean()), 2),
    }


def ncc(a, b):
    a = a - a.mean()
    b = b - b.mean()
    den = math.sqrt(float((a * a).sum()) * float((b * b).sum()))
    return float((a * b).sum()) / den if den > 0 else 0.0


def label_clusters(mask, min_mass=300):
    ys, xs = np.nonzero(mask)
    pts = set(zip(ys.tolist(), xs.tolist()))
    seen, boxes = set(), []
    for p in sorted(pts):
        if p in seen:
            continue
        stack, comp = [p], []
        seen.add(p)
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


def dilate(mask, it=2):
    m = mask.copy()
    for _ in range(it):
        m = m | np.roll(m, 1, 0) | np.roll(m, -1, 0) | np.roll(m, 1, 1) | np.roll(m, -1, 1)
    return m


def masked_sweep(g, r, mask, rng=60):
    ys, xs = np.nonzero(mask)
    gv = g[ys, xs]

    def score(dx, dy):
        ry = ys + dy
        rx = xs + dx
        ok = (ry >= 0) & (ry < MH) & (rx >= 0) & (rx < MW)
        return float(np.abs(gv[ok] - r[ry[ok], rx[ok]]).mean())

    def ncc_at(dx, dy):
        ry = ys + dy
        rx = xs + dx
        ok = (ry >= 0) & (ry < MH) & (rx >= 0) & (rx < MW)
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
    return {"mae0": round(score(0, 0), 2), "best": [best[1], best[2]],
            "mae_best": round(best[0], 2), "ncc0": round(ncc_at(0, 0), 3),
            "ncc_best": round(ncc_at(best[1], best[2]), 3)}


def fit_ncc(src_r, x0, y0, w, h, gp, fm):
    crop = src_r[y0:y0 + h, x0:x0 + w]
    rs = np.array(Image.fromarray(
        np.clip(crop, 0, 255).astype(np.uint8)).resize((gp.shape[1], gp.shape[0]), Image.BILINEAR), float)
    return ncc(gp[fm], rs[fm])


def heat_png(diff, path, boxes=()):
    v = np.clip(np.abs(diff) * 4.0, 0, 255).astype(np.uint8)
    rgb = np.zeros((MH, MW, 3), np.uint8)
    rgb[..., 0] = v
    rgb[..., 1] = (v * 0.6).astype(np.uint8)
    rgb[..., 2] = (v * 0.3).astype(np.uint8)
    for (x0, y0, x1, y1) in boxes:
        rgb[y0:y1, x0:x1, 2] = np.maximum(rgb[y0:y1, x0:x1, 2], 180)
    Image.fromarray(rgb).save(path)


def side_png(g, r, diff, path, boxes=()):
    h = np.clip(np.abs(diff) * 4.0, 0, 255).astype(np.uint8)
    canvas = np.zeros((MH, MW * 3 + 8, 3), np.uint8)
    g8 = np.clip(g, 0, 255).astype(np.uint8)
    r8 = np.clip(r, 0, 255).astype(np.uint8)
    canvas[:, :MW, 0] = g8
    canvas[:, :MW, 1] = g8
    canvas[:, :MW, 2] = g8
    canvas[:, MW + 4:2 * MW + 4, 0] = r8
    canvas[:, MW + 4:2 * MW + 4, 1] = r8
    canvas[:, MW + 4:2 * MW + 4, 2] = r8
    canvas[:, 2 * MW + 8:, 0] = h
    canvas[:, 2 * MW + 8:, 1] = (h * 0.5).astype(np.uint8)
    for (x0, y0, x1, y1) in boxes:
        for cx0 in (0, MW + 4):
            canvas[y0:y1, cx0 + x0:cx0 + x1, 2] = np.maximum(canvas[y0:y1, cx0 + x0:cx0 + x1, 2], 180)
    Image.fromarray(canvas).save(path)


# ---- per-play pipeline ------------------------------------------------------

def verify_window(play, tick0_path):
    """Locate title bar + port frame landmarks in a raw VM frame vs CROP."""
    conv = sips(["-s", "format", "bmp", tick0_path])
    r, g, b = parse_bmp_rgb(dfa.read_bmp(conv))
    os.remove(conv)
    luma = 0.299 * r + 0.587 * g + 0.114 * b
    H, W = luma.shape
    out = {"vm_frame_size": [W, H]}
    # title bar pinstripes: scan rows 40..120 mean luma over cols 330..940
    prof = luma[:, 330:940].mean(axis=1)
    stripe = [int(y) for y in range(40, 120) if prof[y] > 100]
    out["title_stripe_rows"] = (min(stripe), max(stripe)) if stripe else None
    # port frame: horizontal luma ~130 lines spanning cols 400..860
    dark = [int(y) for y in range(90, 380)
            if 100 < luma[y, 400:860].mean() < 165 and luma[y, 400:860].std() < 25]
    out["port_frame_row_candidates"] = dark[:6] + dark[-6:] if dark else []
    # vertical port edges: col profile of the same luma band
    band = luma[110:350, :]
    colprof = band.mean(axis=0)
    vedges = [int(x) for x in range(340, 960) if 100 < colprof[x] < 165]
    out["port_col_candidates"] = vedges[:4] + vedges[-4:] if vedges else []
    out["expected_abs"] = {"content_rect": [316, 84, 957, 539],
                           "title_rows_abs": [60, 80], "port_rows_abs": [104, 355],
                           "port_cols_abs": [385, 886]}
    ok = (out["title_stripe_rows"] is not None
          and abs(out["title_stripe_rows"][0] - 60) <= 3
          and out["port_frame_row_candidates"]
          and abs(out["port_frame_row_candidates"][0] - 104) <= 4)
    out["crop_applies"] = bool(ok)
    return out


def runs_of(rows, pred):
    runs = []
    for r in rows:
        on = pred(r)
        if runs and runs[-1][0] == on:
            runs[-1][2] = r["tick"]
            runs[-1][3].append(r)
        else:
            runs.append([on, r["tick"], r["tick"], [r]])
    return runs


def profile_affine(g, r, y0=30, y1=270, x0=75, x1=565):
    """1-D row/col profile fit of the render viewport vs golden (tone-robust):
    finds (scale, offset) mapping render rows/cols onto golden rows/cols."""
    gp = g[y0:y1, x0:x1].mean(axis=1)
    gc = g[y0:y1, x0:x1].mean(axis=0)
    rp_full = r.mean(axis=1)
    rc_full = r.mean(axis=0)

    def fit1d(gp, rp_full):
        n = len(gp)
        xs = np.arange(n)
        best = None
        for s in np.arange(0.60, 1.45, 0.02):
            for dy in range(-90, 91, 3):
                idx = s * xs + dy
                if idx[0] < 0 or idx[-1] > len(rp_full) - 1:
                    continue
                rs = np.interp(idx, np.arange(len(rp_full)), rp_full)
                a = gp - gp.mean()
                b = rs - rs.mean()
                den = math.sqrt(float((a * a).sum()) * float((b * b).sum()))
                c = float((a * b).sum()) / den if den > 0 else 0.0
                if best is None or c > best[0]:
                    best = (c, round(float(s), 3), int(dy))
        return best

    fy = fit1d(gp, rp_full)
    fx = fit1d(gc, rc_full)
    return {"row_fit": {"ncc": round(fy[0], 3), "scale": fy[1], "offset_px": fy[2]},
            "col_fit": {"ncc": round(fx[0], 3), "scale": fx[1], "offset_px": fx[2]}}


def main():
    play_name = sys.argv[1] if len(sys.argv) > 1 else "jjfood"
    play = PLAYS[play_name]
    art_dir = os.path.join(play["vm"], "analysis")
    os.makedirs(art_dir, exist_ok=True)
    report = {"play": play_name}

    print("== %s: 0. window-rect verification ==" % play_name)
    manifest = read_manifest(play)
    wv = verify_window(play, manifest[0][0])
    print("  VM frame %dx%d | title stripes %s | port row cands %s | crop_applies=%s"
          % (wv["vm_frame_size"][0], wv["vm_frame_size"][1], wv["title_stripe_rows"],
             wv["port_frame_row_candidates"][:4], wv["crop_applies"]))
    report["window"] = wv

    print("\n== %s: 1. CHAIN GATE (frozen perframe rows, delta<5e-4 required) ==" % play_name)
    head, pf = read_perframe(play["perframe"])
    print("  frozen header: %s" % head)
    usable = [(p, t) for p, t in manifest if t in pf and candidates(t, play["max_name"])]
    usable.sort(key=lambda x: x[1])
    gate_ok = True
    fade_w12 = FADE_SPANS_W12[play_name]

    def in_w12(t):
        return any(a <= t <= b for a, b in fade_w12)

    gated = [(p, t) for p, t in usable if not in_w12(t)]
    if len(gated) < len(usable):
        print("  (gate skips %d wave-12 fade rows)" % (len(usable) - len(gated)))
    picks = [gated[i] for i in sorted({0, 1, len(gated) // 4, len(gated) // 2,
                                       (3 * len(gated)) // 4, len(gated) - 1})]

    fade_probes = []
    if fade_w12:
        a, b = fade_w12[0]
        cand = [t for _p, t in usable if a <= t <= b]
        if cand:
            fade_probes = [cand[0], cand[len(cand) // 2]]

    probes = []
    for pt in fade_probes:
        path = dict((t, p) for p, t in usable)[pt]
        g = golden250(path)
        v, n = best_pair(play, g, pt)
        ref_name, ref = pf[pt]
        probes.append({"tick": pt, "mine": round(v, 4), "frame": n,
                       "frozen": ref, "delta": round(abs(v - ref), 4)})
        print("  fade probe tick %5d: mine %.4f @ %06d | frozen %.4f | delta %.4f (old-model vs current render)"
              % (pt, v, n, ref, abs(v - ref)))
    gate_rows = []
    for path, tick in picks:
        g = golden250(path)
        ref_name, ref = pf[tick]  # perframe rows are "tick name value"
        v, n = best_pair(play, g, tick)
        delta = abs(v - ref)
        ok = delta < 5e-4
        gate_ok = gate_ok and ok
        gate_rows.append({"tick": tick, "mine": round(v, 4), "frame": n,
                          "frozen": ref, "frozen_frame": ref_name,
                          "delta": round(delta, 6), "ok": ok})
        print("  tick %5d: mine %.4f @ %06d | frozen %.4f @ %s | delta %.4f %s"
              % (tick, v, n, ref, ref_name, delta, "OK" if ok else "MISMATCH"))
    print("  GATE %s" % ("PASSED" if gate_ok else "FAILED"))
    report["gate"] = {"ok": gate_ok, "rows": gate_rows, "fade_probes": probes}
    if not gate_ok:
        print("  CHAIN REPLICATION FAILED -- numbers would be void; aborting.")
        json.dump(report, open(os.path.join(TMP, "%s_resid.json" % play_name), "w"), indent=1)
        sys.exit(1)

    print("\n== %s: 2. span census (VM self-noise timeline) ==" % play_name)
    crows = []
    for path, tick in usable:
        v = np.asarray(golden250(path), dtype=np.int16)
        crows.append({"path": path, "tick": tick, "g": v,
                      "mu": float(v.mean()), "frozen": pf[tick][1],
                      "frozen_name": pf[tick][0]})
    crows.sort(key=lambda r: r["tick"])
    for i, r in enumerate(crows):
        r["self_mae"] = mae_np(r["g"], crows[i - 1]["g"]) if (
            i and r["tick"] - crows[i - 1]["tick"] <= 30) else None
    vals = [r["self_mae"] for r in crows if r["self_mae"] is not None]
    svals = sorted(vals)
    print("  VM self-MAE: n=%d quartiles %.3f/%.3f/%.3f"
          % (len(vals), svals[len(svals) // 4], svals[len(svals) // 2],
             svals[3 * len(svals) // 4]))
    lows = sorted(r["self_mae"] for r in crows if r["self_mae"] is not None)[:15]
    print("  self-MAE low tail: %s" % [round(x, 2) for x in lows])
    STAT_THR = 2.5  # capture noise floor ~5-6 (quartiles); statics sit below
    static_runs = [r for r in runs_of(crows, lambda r: r["self_mae"] is not None
                                      and r["self_mae"] <= STAT_THR)
                   if r[0] and (r[2] - r[1]) >= 30]
    print("  static runs (>=3 rows, self-MAE<=%.1f):" % STAT_THR)
    for on, a, b, rs in static_runs:
        fm = sum(r["frozen"] for r in rs) / len(rs)
        mu = sum(r["mu"] for r in rs) / len(rs)
        print("    ticks %5d..%5d  n=%2d  mean mu=%.1f  frozen MAE mean %.2f"
              % (a, b, len(rs), mu, fm))
    report["static_runs"] = [{"a": a, "b": b, "n": len(rs),
                              "frozen_mean": round(sum(r["frozen"] for r in rs) / len(rs), 2)}
                             for on, a, b, rs in static_runs]

    # caption timeline via small-space ink proxy (band rows 84..92, cols 8..242)
    for r in crows:
        v = r["g"].reshape(125, 250)
        r["ink"] = int((v[84:92, 8:242] > 140).sum())
    ink_runs = runs_of(crows, lambda r: r["ink"] > 8)
    print("  ink ON runs: %s" % ["%d..%d" % (a, b) for on, a, b, _ in ink_runs if on][:40])

    # R-side luma at frozen frames: fade/black detection (philned op-14)
    for r in crows:
        n = int(r["frozen_name"].split(".")[0])
        rr = recomp_luma(play, n)
        r["r_mu"] = float(np.mean(np.frombuffer(bytes(rr), np.uint8)))
    black = [r for r in crows if r["r_mu"] < 25.0]
    fade_spans = []
    for r in black:
        if fade_spans and r["tick"] - fade_spans[-1][1] <= 30:
            fade_spans[-1][1] = r["tick"]
        else:
            fade_spans.append([r["tick"], r["tick"]])
    print("  R-side black spans (mean luma<25): %s" % fade_spans)
    report["fade_spans"] = fade_spans
    if fade_spans != [list(s) for s in fade_w12]:
        print("  (empirical spans vs wave-12 modeled %s; exclusion uses wave-12 only)"
              % fade_w12)

    def in_fade(t):
        # Exclusion uses ONLY the wave-12 op-14 fade spans. The empirical
        # R-dark spans stay a reported diagnostic (render vintage evidence):
        # for these corpus plays the render's game area is dark on nearly the
        # whole timeline, so an empirical union would exclude everything.
        return in_w12(t)

    # span selection: static spans minus wave-12 fade ROWS (spans that
    # straddle a fade keep only their clean rows)
    static_sel = []
    for on, a, b, rs in static_runs:
        if not on or len(rs) < 3:
            continue
        keep = [r for r in rs if not in_fade(r["tick"])]
        if keep:
            static_sel.append((a, b, keep))


    print("  candidate floor spans (static, non-fade): %s"
          % ["%d..%d" % (a, b) for a, b, _ in static_sel])
    print("\n== %s: 3. static floor ==" % play_name)
    t1_all = []
    obs_all = []
    sys_terms = []
    for a, b, rs in static_sel:
        for i in range(len(rs)):
            for j in range(i + 1, len(rs)):
                t1_all.append(mae_np(rs[i]["g"], rs[j]["g"]))
        for r in rs:
            n = int(r["frozen_name"].split(".")[0])
            rr = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
            obs_all.append(mae_np(r["g"], rr))
        gmu = np.mean([rs[i]["g"] for i in range(len(rs))], axis=0).astype(np.int16)
        n = int(rs[0]["frozen_name"].split(".")[0])
        rr = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
        sys_terms.append(mae_np(rr, gmu))
    t1 = sum(t1_all) / len(t1_all) if t1_all else float("nan")
    obs = sum(obs_all) / len(obs_all) if obs_all else float("nan")
    syst = sum(sys_terms) / len(sys_terms) if sys_terms else float("nan")
    print("  T1 capture self-noise (within-span): %.4f (%d pairs)" % (t1, len(t1_all)))
    print("  observed static MAE (frozen pairing): %.4f (%d rows)" % (obs, len(obs_all)))
    print("  systematic remainder MAE(R, span-mean G): %.4f" % syst)
    dyn = [r["frozen"] for r in crows if r["self_mae"] is not None and r["self_mae"] > 1.0
           and not in_fade(r["tick"])]
    dynf = [r["frozen"] for r in crows if in_fade(r["tick"])]
    allv = [r["frozen"] for r in crows]
    print("  dynamic-span rows: n=%d mean %.4f" % (len(dyn), sum(dyn) / len(dyn) if dyn else float("nan")))
    print("  fade-span rows:    n=%d mean %.4f" % (len(dynf), sum(dynf) / len(dynf) if dynf else float("nan")))
    print("  all rows:          n=%d mean %.4f" % (len(allv), sum(allv) / len(allv)))
    report["floor"] = {"t1": round(t1, 4), "observed_static": round(obs, 4),
                       "systematic": round(syst, 4),
                       "dynamic_mean": round(sum(dyn) / len(dyn), 4) if dyn else None,
                       "fade_mean": round(sum(dynf) / len(dynf), 4) if dynf else None,
                       "all_mean": round(sum(allv) / len(allv), 4), "all_n": len(allv)}

    # ---- 3b. metric-space region split (small grid, ALL rows) ---------------
    # sips --resampleHeightWidth 125 250 yields a 250-WIDE x 125-TALL image;
    # flatten is row-major 125 rows x 250 cols. Metric orientation: parse flip
    # makes small row 0 = window BOTTOM. Display->small mapping:
    #   row s = 124 - round(d*125/455)   (rows), col c = round(x*250/641)
    # port d 22..271 -> rows 50..118 | caption d 272..450 -> rows 0..49
    # top d 0..21 -> rows 119..124  | bottom d 451..455 -> row 0
    # cols: x 70..570 -> 28..222 | sides 0..27 / 223..249
    SH, SW = 125, 250
    srects = [("top_chrome", (0, 119, SW, 125)), ("port", (28, 50, 222, 118)),
              ("caption_band", (28, 0, 222, 50)), ("bottom_chrome", (0, 0, SW, 1)),
              ("side_L", (0, 50, 28, 118)), ("side_R", (222, 50, SW, 118))]
    acc = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs = [0.0, 0]
    acc_st = {nm: [0.0, 0] for nm, _ in srects}
    tot_abs_st = [0.0, 0]
    by_tick_map = {t: p for p, t in usable}
    for r in crows:
        gvec = np.asarray(golden250(by_tick_map[r["tick"]]), dtype=np.int16)
        n = int(r["frozen_name"].split(".")[0])
        rvec = np.frombuffer(bytes(recomp_luma(play, n)), np.uint8).astype(np.int16)
        d = np.abs(rvec - gvec).reshape(SH, SW)
        is_static = r["self_mae"] is not None and r["self_mae"] <= STAT_THR
        for nm, (x0, y0, x1, y1) in srects:
            s = float(d[y0:y1, x0:x1].sum())
            acc[nm][0] += s
            acc[nm][1] += d[y0:y1, x0:x1].size
            if is_static:
                acc_st[nm][0] += s
                acc_st[nm][1] += d[y0:y1, x0:x1].size
        tot_abs[0] += float(d.sum())
        tot_abs[1] += d.size
        if is_static:
            tot_abs_st[0] += float(d.sum())
            tot_abs_st[1] += d.size
    npix_total = SH * SW
    print("\n== %s: 3b. metric-space region split (small 125x250, all %d rows) =="
          % (play_name, len(crows)))
    print("  region         |  mean|d|  share of full MAE   (static rows only)")
    ssplit = {}
    for nm, _ in srects:
        mean_r = acc[nm][0] / acc[nm][1]
        share = acc[nm][0] / tot_abs[0] * 100.0 if tot_abs[0] else float("nan")
        mean_st = acc_st[nm][0] / acc_st[nm][1] if acc_st[nm][1] else float("nan")
        share_st = acc_st[nm][0] / tot_abs_st[0] * 100.0 if tot_abs_st[0] else float("nan")
        print("  %-14s |  %7.3f  %6.1f%%          %7.3f %6.1f%%"
              % (nm, mean_r, share, mean_st, share_st))
        ssplit[nm] = {"mean_absdiff": round(mean_r, 3), "share_pct": round(share, 1),
                      "static_mean": round(mean_st, 3), "static_share_pct": round(share_st, 1)}
    full_mae = tot_abs[0] / tot_abs[1]
    print("  (full small-vector MAE over all rows: %.4f; check vs frozen %.4f)"
          % (full_mae, sum(allv) / len(allv)))
    ssplit["full_mae_recomputed"] = round(float(full_mae), 4)
    report["small_split"] = ssplit

    # ---- representative ticks for display-space work ------------------------
    def pick_span(rs):
        return rs[len(rs) // 2]["tick"]

    static_ticks = [pick_span(rs) for _a, _b, rs in static_sel[:2]]
    dyn_rows = [r for r in crows if r["self_mae"] is not None and r["self_mae"] > 4.0
                and not in_fade(r["tick"])]
    dyn_ticks = sorted({dyn_rows[i]["tick"] for i in (len(dyn_rows) // 4, len(dyn_rows) // 2)}) \
        if dyn_rows else []
    print("\n  display-space ticks: static %s dynamic %s" % (static_ticks, dyn_ticks))

    by_tick = {t: p for p, t in usable}
    data = {}
    for tick in static_ticks + dyn_ticks:
        path = by_tick[tick]
        g = golden250(path)
        v, n = best_pair(play, g, tick)
        rpng = os.path.join(play["recomp"], "%06d.png" % n)
        gr, gg, gb = mid_rgb_640x455(path)
        rr, rg, rb = png_rgb_640x455(rpng)
        gl = 0.299 * gr + 0.587 * gg + 0.114 * gb
        rl = 0.299 * rr + 0.587 * rg + 0.114 * rb
        data[tick] = {"frame": n, "g": gl, "r": rl, "diff": rl - gl,
                      "g_rgb": (gr, gg, gb), "r_rgb": (rr, rg, rb),
                      "static": tick in static_ticks}
        print("  tick %5d frame %06d mid mean|R-G| %.2f (%s)"
              % (tick, n, float(np.abs(rl - gl).mean()), "static" if tick in static_ticks else "dynamic"))

    print("\n== %s: 4. REGION SPLIT (640x455 display space) ==" % play_name)
    report["regions"] = {}
    for tick, d in sorted(data.items()):
        regs = [("top_chrome", TOP_CHROME), ("port", G_PORT),
                ("caption_band", CAP_BAND), ("bottom_chrome", BOTTOM_CHROME)]
        tot = 0.0
        parts = {}
        for nm, rect in regs:
            st = region_stats(d["diff"], rect)
            tot += st["mad_share"]
            parts[nm] = st
        side = 0.0
        for (ry0, ry1, cx0, cx1) in SIDE_CHROME:
            dd = d["diff"][ry0:ry1, cx0:cx1]
            side += float(np.abs(dd).sum()) / NPX
        parts["side_chrome"] = {"mad_share": round(side, 3)}
        tot += side
        tag = "static" if d["static"] else "dynamic"
        print("  tick %5d (%s): " % (tick, tag)
              + " ".join("%s %.3f" % (nm, parts[nm]["mad_share"]) for nm in parts)
              + "  sum %.3f (full mean|d| %.2f)" % (tot, float(np.abs(d["diff"]).mean())))
        report["regions"][str(tick)] = {"tag": tag, "parts": parts,
                                        "full_mean_absdiff": round(float(np.abs(d["diff"]).mean()), 2)}

    # ---- 5. sub-levers ------------------------------------------------------
    print("\n== %s: 5. SUB-LEVERS ==" % play_name)
    lev = {}
    st0 = data[static_ticks[0]] if static_ticks else list(data.values())[0]
    tone = {}
    for nm, rect in (("port", G_PORT), ("caption_band", CAP_BAND), ("top_chrome", TOP_CHROME)):
        y0, y1, x0, x1 = rect[1], rect[3], rect[0], rect[2]
        gr, gg, gb = (p[y0:y1, x0:x1] for p in st0["g_rgb"])
        rr, rg, rb = (p[y0:y1, x0:x1] for p in st0["r_rgb"])
        gmu = float(st0["g"][y0:y1, x0:x1].mean())
        rmu = float(st0["r"][y0:y1, x0:x1].mean())
        tone[nm] = {
            "G_side_GR": round(float((gg - gr).mean()), 2),
            "R_side_GR": round(float((rg - rr).mean()), 2),
            "luma_offset_R_minus_G": round(rmu - gmu, 2),
            "G_mean_luma": round(gmu, 2),
            "R_mean_luma": round(rmu, 2),
        }
        print("  tone %s: G-side G-R %+.2f | R-side G-R %+.2f | luma offset (R-G) %+.2f"
              % (nm, tone[nm]["G_side_GR"], tone[nm]["R_side_GR"], tone[nm]["luma_offset_R_minus_G"]))
    lev["tone"] = tone
    print("  stage-affine profile fit (render rows/cols -> golden rows/cols):")
    aff = {}
    for tick in sorted(data):
        d = data[tick]
        fa = profile_affine(d["g"], d["r"])
        aff[tick] = fa
        print("    tick %5d: rows scale %.2f offset %+3d (NCC %.3f) | cols scale %.2f offset %+3d (NCC %.3f)"
              % (tick, fa["row_fit"]["scale"], fa["row_fit"]["offset_px"], fa["row_fit"]["ncc"],
                 fa["col_fit"]["scale"], fa["col_fit"]["offset_px"], fa["col_fit"]["ncc"]))
    lev["stage_affine"] = {str(k): v for k, v in aff.items()}

    # (b2) port free-fit: direct NCC rect search with the corrected orientation
    print("  port free-fit (y-warp check; RegLaw port band says dy==0, h==249):")
    gy0, gx0 = G_PORT[1], G_PORT[0]
    gw, gh = G_PORT[2] - G_PORT[0], G_PORT[3] - G_PORT[1]
    fits = {}
    for tick in static_ticks[:1] + dyn_ticks[:1]:
        d = data[tick]
        gport = d["g"][gy0:gy0 + gh, gx0:gx0 + gw]
        best = None
        fa = aff[tick]
        sy, oy = fa["row_fit"]["scale"], fa["row_fit"]["offset_px"]
        sx, ox = fa["col_fit"]["scale"], fa["col_fit"]["offset_px"]
        px0 = sx * (gx0 - 75) + ox
        py0 = sy * (gy0 - 30) + oy
        px1 = sx * ((gx0 + gw) - 75) + ox
        py1 = sy * ((gy0 + gh) - 30) + oy
        pw, ph = px1 - px0, py1 - py0
        print("    tick %5d: profile predicts R rect (%.0f,%.0f)+%.0fx%.0f" % (tick, px0, py0, pw, ph))
        for w in range(int(pw) - 12, int(pw) + 13, 2):
            for h in range(int(ph) - 12, int(ph) + 13, 2):
                for y0 in range(int(py0) - 8, int(py0) + 9, 2):
                    for x0 in range(int(px0) - 8, int(px0) + 9, 2):
                        if x0 < 0 or y0 < 0 or x0 + w > MW or y0 + h > MH:
                            continue
                        c = fit_ncc(d["r"], x0, y0, w, h, gport, np.ones((gh, gw), bool))
                        if best is None or c > best[0]:
                            best = (c, x0, y0, w, h)
        c0, bx0, by0, bw, bh = best
        for w in range(bw - 2, bw + 3):
            for h in range(bh - 2, bh + 3):
                for y0 in range(by0 - 2, by0 + 3):
                    for x0 in range(bx0 - 2, bx0 + 3):
                        if x0 < 0 or y0 < 0 or x0 + w > MW or y0 + h > MH:
                            continue
                        c = fit_ncc(d["r"], x0, y0, w, h, gport, np.ones((gh, gw), bool))
                        if c > best[0]:
                            best = (c, x0, y0, w, h)
        c, fx0, fy0, fw, fh = best
        aligned = np.array(Image.fromarray(
            np.clip(d["r"][fy0:fy0 + fh, fx0:fx0 + fw], 0, 255).astype(np.uint8)
        ).resize((gw, gh), Image.BILINEAR), float)
        ad = aligned - gport
        pre = float(np.abs(d["diff"][gy0:gy0 + gh, gx0:gx0 + gw]).mean())
        fits[tick] = {"rect": [fx0, fy0, fw, fh], "ncc": round(c, 3),
                      "pre": round(pre, 2), "post": round(float(np.abs(ad).mean()), 2)}
        print("    tick %5d: best R rect (%d,%d)+%dx%d NCC %.3f | port mean|d| %.2f -> %.2f"
              % (tick, fx0, fy0, fw, fh, c, pre, float(np.abs(ad).mean())))
    lev["port_fit"] = fits

    # (c) actor boxes + masked NCC sweep (cel question)
    print("  actor isolation (|R-G| clusters in port) + masked shift sweep:")
    actors = {}
    for tick in static_ticks[:1] + dyn_ticks[:1]:
        d = data[tick]
        x0, y0, x1, y1 = G_PORT
        sub = np.abs(d["diff"][y0:y1, x0:x1]) > 12
        boxes = label_clusters(sub, min_mass=300)[:2]
        items = []
        for b in boxes[:1]:
            bx0, by0, bx1, by1, mass = b
            mask = np.zeros((MH, MW), bool)
            mask[max(y0 + by0 - 4, 0):min(y0 + by1 + 4, MH),
                 max(x0 + bx0 - 4, 0):min(x0 + bx1 + 4, MW)] = True
            mask[:y0] = False
            mask[y1:] = False
            mask[:, :x0] = False
            mask[:, x1:] = False
            sw = masked_sweep(d["g"], d["r"], dilate(mask), rng=48)
            box_share = float(np.abs(d["diff"][y0 + by0:y0 + by1, x0 + bx0:x0 + bx1]).sum()) / NPX
            items.append({"box_mid": [x0 + bx0, y0 + by0, x0 + bx1, y0 + by1],
                          "mass": mass, "sweep": sw, "box_share": round(box_share, 3)})
            print("    tick %5d box %s mass %d: shift best (%+d,%+d) MAE %.2f->%.2f NCC %.3f->%.3f share %.3f"
                  % (tick, items[-1]["box_mid"], mass, sw["best"][0], sw["best"][1],
                     sw["mae0"], sw["mae_best"], sw["ncc0"], sw["ncc_best"], box_share))
        actors[str(tick)] = items
    lev["actors"] = actors

    # (d) captions: ink ratio + bbox at the most inked display tick
    cap_tick = max(data, key=lambda t: ink_stats(data[t]["g"])[0])
    d = data[cap_tick]
    gn, gb_ = ink_stats(d["g"])
    rn, rb_ = ink_stats(d["r"])
    band_px = (570 - 70) * (340 - 300)
    print("  captions @ tick %d: G ink %d px (%.3f of band) bbox %s | R ink %d px (%.3f) bbox %s"
          % (cap_tick, gn, gn / band_px, gb_, rn, rn / band_px, rb_))
    lev["captions"] = {"tick": cap_tick, "g_ink": gn, "r_ink": rn,
                       "g_bbox": gb_, "r_bbox": rb_, "band_px": band_px}

    # ---- 6. artifacts --------------------------------------------------------
    for tick in static_ticks[:2] + dyn_ticks[:2]:
        if tick not in data:
            continue
        d = data[tick]
        boxes = [a["box_mid"] for a in actors.get(str(tick), [])]
        side_png(d["g"], d["r"], d["diff"],
                 os.path.join(art_dir, "corpus_resid_tick%d_side.png" % tick), boxes)
        heat_png(d["diff"], os.path.join(art_dir, "corpus_resid_tick%d_heat.png" % tick), boxes)
        print("  artifact: analysis/corpus_resid_tick%d_{side,heat}.png" % tick)

    report["levers"] = lev
    with open(os.path.join(TMP, "%s_resid.json" % play_name), "w") as f:
        json.dump(report, f, indent=1, default=float)
    print("\n  JSON: %s/%s_resid.json" % (TMP, play_name))


if __name__ == "__main__":
    main()
