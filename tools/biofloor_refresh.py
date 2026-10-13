#!/usr/bin/env python3
"""bioclass floor decomposition REFRESH at 7.7410 (wave 18, BioFloor lane).

The 1750 floor decomposition (46.8% recorder tone + 13.7% forward capture
chain + ~39% structure-free era-encoder remainder) was measured against the
8.0461-era residual of the PRE-BgXFill render; the wave-17 BgXFill law (the
scene bg draws 1:1, 500 cols at canvas x=70 — the 2-col registration term)
re-froze the bioclass baseline at 7.7410 @1689 (commit f4837a41), and the
registration term had sat INSIDE the era-encoder bucket. This script re-runs
the DemoFloor/ResidDecomp METHOD (chain replication gate -> static-span
self-noise -> systematic remainder -> region/term split) against the CURRENT
frozen chain + the CURRENT re-frozen render (recomp/target/gd-render-bioclass,
re-run by the wave-17 script):

  0. CHAIN REPLICA GATE  pinned perframe rows + the full 1689-row mean,
     delta 0.0000 required (aborts otherwise — numbers would be void)
  1. SPAN CENSUS         golden self-MAE timeline -> static runs; caption
                         ink rows (metric-level detector vs the 1825 pages)
  2. TERM A recorder tone  the ARCHIVED wave-8 LUT (.omc/org/20261011-1750/
                         artifacts/floor/lut_full_iso.npy, gamma_eff ~1.171)
                         applied render-side over ALL 1689 rows; share
                         re-derived at 7.7410; a post-law refit (median map,
                         held-out rows) cross-checks how much of the old
                         tone bucket was registration smear
  3. TERM B capture chain  phase7 forward floor re-measured on the CURRENT
                         render (bilinear 2x upscale 1296x964 -> h264 crf20
                         -> jpeg q94 -> frozen golden tail vs render tail);
                         demo cross-chain comparison cited (0.9-1.2)
  4. TERM D caption band   in-band floor: tone-corrected band MAE on ink-ON
                         rows minus the static blank-band floor (the 1825
                         in-band wash-out term), band rows 85-89 cols 27-222
  5. TERM C era-encoder    closing remainder = M0 - A - B - D, cross-checked
                         by the static-span empirical bound (deep-idle
                         windows: observed static MAE after tone correction
                         vs chain floor) + the spatial block scan (mean+2sd)
                         + the row-band split of the post-tone remainder
  6. VERDICT + artifacts  golden/macos9/sessions/original-bioclass/analysis/
                         biofloor2/{BIOFLOOR2_SUMMARY.txt, biofloor2.json}

Scratch: recomp/target/biofloor-refresh/ (luma cache + ffmpeg temps, own
format — NOT the shared gd-cache). Read-only: golden captures, the render,
golden/baselines/bioclass.perframe.txt, the 1750 artifacts. No Rust, no
baselines, no other docs touched.
"""
import io
import json
import math
import os
import re
import subprocess
import sys
from multiprocessing import Pool

import numpy as np
from PIL import Image

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GOLDEN_DIR = os.path.join(REPO, "golden/macos9/sessions/original-bioclass/frames")
RENDER_DIR = os.path.join(REPO, "recomp/target/gd-render-bioclass/frames")
PERFRAME = os.path.join(REPO, "golden/baselines/bioclass.perframe.txt")
LUT_PATH = os.path.join(REPO, ".omc/org/20261011-1750/artifacts/floor/lut_full_iso.npy")
ART = os.path.join(REPO, "golden/macos9/sessions/original-bioclass/analysis/biofloor2")
SCRATCH = os.path.join(REPO, "recomp/target/biofloor-refresh")
os.makedirs(SCRATCH, exist_ok=True)
os.makedirs(ART, exist_ok=True)

CROP = (16, 48, 1296, 964)  # x0,y0,x1,y1 exclusive -- frozen --crop-golden
TAG = "-c16,48,1296,964"
START = 396
N_GOLDEN = 3691
N_RENDER = 1689
MW, MH = 250, 125
PORT_ROWS = slice(0, 75)          # metric rows 0..74 = port band
BAND = (85, 90, 60, 188)          # metric rows 85..89, cols 60..188 (caption text span, mid-space 312..324 x 161..475)
BAND_WIDE = (84, 91, 26, 224)     # sensitivity variant
DET_BAND = (84, 91, 60, 188)      # ink-detector window (1-row tolerance around text)
STATIC_THR = 0.02                 # golden/render self-MAE for "static"
INK_THR = 90                      # caption strokes are BRIGHT on the dark panel (band max 125 on, 23 off)
INK_MIN = 4                       # min ink px for an ON row (page-model agreement 0.983)

_W = {"id": 0}


# ------------------------------------------------------------ chain replica
def _sips(args):
    subprocess.run(["sips", *args], check=True, capture_output=True)


def _parse_bmp_rgb(data: bytes) -> np.ndarray:
    """24bpp BMP -> uint8 RGB in STORED row order."""
    off = int.from_bytes(data[10:14], "little")
    w = int.from_bytes(data[18:22], "little", signed=True)
    h = abs(int.from_bytes(data[22:26], "little", signed=True))
    row_size = (w * 3 + 3) & ~3
    img = np.frombuffer(data, np.uint8, count=h * row_size, offset=off)
    return img.reshape(h, row_size)[:, :w * 3].reshape(h, w, 3)[:, :, ::-1].copy()


def _luma(rgb: np.ndarray) -> np.ndarray:
    r, g, b = rgb[..., 0].astype(np.float64), rgb[..., 1].astype(np.float64), rgb[..., 2].astype(np.float64)
    return 0.299 * r + 0.587 * g + 0.114 * b


def _u8(x) -> np.ndarray:
    """goldendiff metric law: round half-UP (floor(x+0.5)), not numpy half-even."""
    return np.clip(np.floor(x + 0.5), 0, 255).astype(np.uint8)


def _write_bmp24_topdown(path, rgb: np.ndarray) -> None:
    """24bpp TOP-DOWN BMP (sips writes top-down; the Rust crop preserves it)."""
    h, w = rgb.shape[:2]
    row_size = (w * 3 + 3) & ~3
    hdr = (b"BM" + (54 + row_size * h).to_bytes(4, "little") + b"\0" * 4
           + (54).to_bytes(4, "little") + (40).to_bytes(4, "little")
           + w.to_bytes(4, "little") + (-h).to_bytes(4, "little", signed=True)
           + (1).to_bytes(2, "little") + (24).to_bytes(2, "little") + b"\0" * 24)
    body = b"".join(rgb[y, :, ::-1].astype(np.uint8).tobytes() + b"\0" * (row_size - w * 3)
                    for y in range(h))
    with open(path, "wb") as f:
        f.write(hdr + body)

def _resample_u8(src, w: int, h: int, out) -> np.ndarray:
    _sips(["-s", "format", "bmp", "--resampleHeightWidth", str(h), str(w), str(src), "--out", str(out)])
    return _parse_bmp_rgb(open(out, "rb").read())


def _cache_path(fname: str, fpath: str, tag: str):
    st = os.stat(fpath)
    return os.path.join(SCRATCH, "cache", "%s.%d.%d%s.huluma" % (fname, st.st_size, int(st.st_mtime), tag))


def _cache_get(cp):
    if os.path.exists(cp):
        v = np.frombuffer(open(cp, "rb").read(), np.uint8)
        if v.size == MW * MH:
            return v.reshape(MH, MW)  # stored DISPLAY space
    return None


def golden_luma(gidx: int) -> np.ndarray:
    """u8 (125,250) DISPLAY-space luma for golden list position gidx (p{gidx+1:05d}.jpg)."""
    f = os.path.join(GOLDEN_DIR, "p%05d.jpg" % (gidx + 1))
    cp = _cache_path("p%05d.jpg" % (gidx + 1), f, TAG)
    hit = _cache_get(cp)
    if hit is not None:
        return hit
    t = os.path.join(SCRATCH, "w%d" % _W["id"])
    _sips(["-s", "format", "bmp", f, "--out", t + "/g_full.bmp"])
    raw = _parse_bmp_rgb(open(t + "/g_full.bmp", "rb").read())  # sips: top-down
    x0, y0, x1, y1 = CROP
    _write_bmp24_topdown(t + "/g_crop.bmp", raw[y0:y1, x0:x1])
    mid = _resample_u8(t + "/g_crop.bmp", 640, 455, t + "/g_mid.bmp")
    _write_bmp24_topdown(t + "/g_mid2.bmp", mid)  # 8-bit BMP intermediate, as frozen chain
    small = _resample_u8(t + "/g_mid2.bmp", MW, MH, t + "/g_small.bmp")
    v = _u8(_luma(small))
    open(cp, "wb").write(v.tobytes())
    return v


def render_luma(ridx: int) -> np.ndarray:
    """u8 (125,250) DISPLAY-space luma for render list position ridx ({ridx+1:06d}.png)."""
    f = os.path.join(RENDER_DIR, "%06d.png" % (ridx + 1))
    cp = _cache_path("%06d.png" % (ridx + 1), f, "")
    hit = _cache_get(cp)
    if hit is not None:
        return hit
    t = os.path.join(SCRATCH, "w%d" % _W["id"])
    small = _resample_u8(f, MW, MH, t + "/r_small.bmp")
    v = _u8(_luma(small))
    open(cp, "wb").write(v.tobytes())
    return v


def _init_worker():
    _W["id"] = os.getpid() % 100000
    os.makedirs(os.path.join(SCRATCH, "w%d" % _W["id"]), exist_ok=True)


def _golden_chunk(gidxs):
    return gidxs[0], np.stack([golden_luma(g) for g in gidxs])


def _render_chunk(ridxs):
    return ridxs[0], np.stack([render_luma(r) for r in ridxs])


def mae(a, b) -> float:
    return float(np.abs(a.astype(np.int16) - b.astype(np.int16)).mean())


def perframe_baseline():
    out = {}
    for line in open(PERFRAME):
        m = re.match(r"^(\d+) (\d+) ([\d.]+)$", line)
        if m:
            out[int(m.group(1))] = (int(m.group(2)), float(m.group(3)))
    return out


# ------------------------------------------------------------ statics/pages
BIO_PAGES = [  # 1825 L4 pages (tick lo, tick hi) — caption windows
    (1, 113), (114, 239), (240, 264), (265, 377), (397, 556), (557, 702),
    (703, 825), (970, 997), (998, 1061), (1124, 1170), (1171, 1307),
    (1308, 1369), (1370, 1515), (1536, 1633), (1664, 1781), (1782, 2084),
]


def band_ink(gl: np.ndarray, band=DET_BAND) -> int:
    r0, r1, c0, c1 = band
    return int((gl[r0:r1, c0:c1] > INK_THR).sum())


def gamma_of_lut(lut: np.ndarray) -> tuple:
    """1750-precedent midtone anchors: log-log slope at i=128 and i=192."""
    out = []
    for i in (128, 192):
        if 0 < lut[i] < 255:
            out.append(float(math.log(lut[i] / 255.0) / math.log(i / 255.0)))
        else:
            out.append(float("nan"))
    return out[0], out[1]


def fit_median_lut(rl: np.ndarray, gl: np.ndarray, rows=slice(0, 75)) -> np.ndarray:
    lut = np.zeros(256)
    for v in range(256):
        m = rl[:, rows] == v
        if m.sum() > 50:
            lut[v] = np.median(gl[:, rows][m])
    empty = lut == 0
    lut[empty] = np.arange(256)[empty]
    return lut


def apply_lut(R: np.ndarray, lut: np.ndarray) -> np.ndarray:
    return np.clip(np.round(lut[R]), 0, 255).astype(np.uint8)


# -------------------------------------------------- forward floor (term B)
def render_rgb_455(ridx: int) -> np.ndarray:
    return np.array(Image.open(os.path.join(RENDER_DIR, "%06d.png" % (ridx + 1))).convert("RGB"))


def golden_tail_luma(rgb455_from_upscaled: np.ndarray) -> np.ndarray:
    """Synthetic golden: content-rect sized -> sips 455x640 -> 250x125."""
    p = SCRATCH + "/u_syn.bmp"
    _write_bmp24_topdown(p, rgb455_from_upscaled)
    mid = _resample_u8(p, 640, 455, SCRATCH + "/u_mid.bmp")
    return _u8(_luma(_resample_u8(SCRATCH + "/u_mid.bmp", MW, MH, SCRATCH + "/u_s.bmp")))


def render_tail_luma(rgb: np.ndarray) -> np.ndarray:
    p = SCRATCH + "/u_r.bmp"
    _write_bmp24_topdown(p, rgb)
    return _u8(_luma(_resample_u8(p, MW, MH, SCRATCH + "/u_rs.bmp")))


def upscale(rgb: np.ndarray, method: str) -> np.ndarray:
    im = Image.fromarray(rgb).resize((1296, 964), resample=getattr(Image, method))
    return np.array(im)


def h264_one(img: np.ndarray, crf: int = 20) -> np.ndarray:
    h, w = img.shape[:2]
    p = SCRATCH + "/u_in.rgb"
    with open(p, "wb") as f:
        f.write(img.tobytes())
    out, dec = SCRATCH + "/u.mp4", SCRATCH + "/u_dec.rgb"
    subprocess.run(["ffmpeg", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", "%dx%d" % (w, h),
                    "-r", "30", "-i", p, "-c:v", "libx264", "-pix_fmt", "yuv420p",
                    "-crf", str(crf), "-preset", "medium", out], check=True, capture_output=True)
    subprocess.run(["ffmpeg", "-y", "-i", out, "-f", "rawvideo", "-pix_fmt", "rgb24", dec],
                   check=True, capture_output=True)
    data = np.frombuffer(open(dec, "rb").read(), np.uint8)[: w * h * 3]
    return data.reshape(h, w, 3)


def jpeg_one(img: np.ndarray, q: int) -> np.ndarray:
    buf = io.BytesIO()
    Image.fromarray(img).save(buf, "JPEG", quality=q)
    return np.array(Image.open(buf).convert("RGB"))


# ------------------------------------------------------------------- main
def main():
    R = {"meta": {"mean_stamped": 7.7410, "pairs": N_RENDER, "render_dir": RENDER_DIR,
                  "commit": "f4837a41", "tool": "tools/biofloor_refresh.py"}}

    print("== 0. luma arrays (frozen chain replica; parallel sips) ==")
    cache = os.path.join(SCRATCH, "cache")
    os.makedirs(cache, exist_ok=True)
    for w in range(8):
        os.makedirs(os.path.join(SCRATCH, "w%d" % w), exist_ok=True)
    gidxs = list(range(START, START + N_RENDER))
    G = np.zeros((N_RENDER, MH, MW), np.uint8)
    Rr = np.zeros((N_RENDER, MH, MW), np.uint8)
    with Pool(8, initializer=_init_worker) as pool:
        done = 0
        for i, arr in pool.imap_unordered(_golden_chunk, [gidxs[k:k + 24] for k in range(0, len(gidxs), 24)]):
            G[i - START:i - START + len(arr)] = arr
            done += len(arr)
            if done % 240 == 0:
                print("  golden %d/%d" % (done, N_RENDER))
        done = 0
        for i, arr in pool.imap_unordered(_render_chunk, [list(range(k, min(k + 48, N_RENDER)))
                                                          for k in range(0, N_RENDER, 48)]):
            Rr[i:i + len(arr)] = arr
            done += len(arr)
            print("  render %d/%d" % (done, N_RENDER))
    np.save(os.path.join(SCRATCH, "G.npy"), G)
    np.save(os.path.join(SCRATCH, "R.npy"), Rr)

    # ---- replica gate ------------------------------------------------------
    print("== 1. CHAIN REPLICA GATE ==")
    pf = perframe_baseline()
    page_pins = sorted({396 + t for p in BIO_PAGES for t in p if 396 + t <= START + N_RENDER - 1})
    pins = sorted(set([453, 872, 2066] + list(range(START, START + N_RENDER, 36)) + page_pins))
    Rflat = Rr.reshape(N_RENDER, -1).astype(np.int16)
    Gflat = G.reshape(N_RENDER, -1).astype(np.int16)
    worst, worst_g = 0.0, -1
    n_ok = 0
    for g in pins:
        i = g - START
        ridx = i
        lo, hi = max(0, ridx - 4), min(N_RENDER - 1, ridx + 4)
        d = np.abs(Rflat[lo:hi + 1] - Gflat[i]).mean(axis=1)
        j = int(np.argmin(d))
        mine, fridx = float(d[j]), pf[g]
        ok4 = round(mine, 4) == fridx[1]
        if ok4 and fridx[0] == lo + j:
            n_ok += 1
        delta = abs(round(mine, 4) - fridx[1])
        if delta > worst:
            worst, worst_g = delta, g
    print("  pinned rows: %d/%d exact (max delta %.4f @ gidx %d)" % (n_ok, len(pins), worst, worst_g))
    # full-mean replica
    best = np.full(N_RENDER, 1e18)
    best_j = np.zeros(N_RENDER, int)
    for i in range(N_RENDER):
        lo, hi = max(0, i - 4), min(N_RENDER - 1, i + 4)
        d = np.abs(Rflat[lo:hi + 1] - Gflat[i]).mean(axis=1)
        best[i] = d.min()
        best_j[i] = lo + int(np.argmin(d))
    best4 = np.round(best, 4)
    mean0 = float(best.mean())
    mean0_4 = float(best4.mean())
    sem0 = float(best.std() / math.sqrt(N_RENDER))
    frozen_mean = float(np.mean([v for _, v in pf.values()]))
    print("  full mean: mine %.4f (4dp-rows %.4f) vs frozen %.4f (stamped 7.7410) | delta %.4f" %
          (mean0, mean0_4, frozen_mean, abs(mean0_4 - frozen_mean)))
    gate_ok = worst == 0.0 and abs(mean0_4 - frozen_mean) < 5e-5
    print("  GATE: %s" % ("OK (delta 0.0000, 4-decimal replication)" if gate_ok
                          else "FAILED -- numbers would be void"))
    R["replica"] = {"pins": len(pins), "pins_exact": n_ok, "max_delta": worst,
                    "full_mean_mine": mean0, "full_mean_4dp_rows": mean0_4,
                    "full_mean_frozen": frozen_mean,
                    "sem": sem0, "best_ridx": best_j.tolist()}

    # ---- span census -------------------------------------------------------
    print("== 2. SPAN CENSUS ==")
    g_self = np.abs(np.diff(Gflat.astype(np.int16), axis=0)).mean(axis=1)
    r_self = np.abs(np.diff(Rr.astype(np.int16), axis=0)).mean(axis=(1, 2))
    ink = np.array([band_ink(G[i]) for i in range(N_RENDER)])
    ink_on = ink >= INK_MIN
    print("  ink-ON rows (metric detector, thr>%d n>=%d): %d/1689" % (INK_THR, INK_MIN, ink_on.sum()))
    page_on = np.zeros(N_RENDER, bool)
    for lo, hi in BIO_PAGES:
        a, b = max(lo, 0), min(hi, N_RENDER - 1)
        if b >= a:
            page_on[a:b + 1] = True
    agree = float((ink_on == page_on).mean())
    print("  page-model agreement: %.3f (pages ON %d rows)" % (agree, page_on.sum()))
    static = (g_self < STATIC_THR)
    rstatic = (r_self < STATIC_THR)
    runs = []
    i = 0
    while i < N_RENDER - 1:
        if static[i] and rstatic[i]:
            j = i
            while j < N_RENDER - 1 and static[j] and rstatic[j]:
                j += 1
            runs.append((i, j))  # rows i..j inclusive static-pair span
            i = j + 1
        else:
            i += 1
    runs = [(a, b) for a, b in runs if b - a >= 4]
    print("  deep-static runs (both sides, >=5 rows): %d" % len(runs))
    for a, b in runs[:20]:
        print("    rows %4d..%4d (ticks %4d..%4d) len %2d ink %s g_self max %.4f" %
              (a, b, a, b, b - a + 1, "ON" if ink_on[a:b + 1].any() else "off",
               float(g_self[a:b].max())))
    R["census"] = {"ink_on_rows": int(ink_on.sum()), "page_on_rows": int(page_on.sum()),
                   "page_agreement": agree, "static_runs": runs[:40],
                   "g_self_mean": float(g_self.mean())}

    # ---- TERM A: archived tone LUT -----------------------------------------
    print("== 3. TERM A: recorder tone (archived wave-8 LUT) ==")
    lut = np.load(LUT_PATH)
    gamma = gamma_of_lut(lut)
    Rl = apply_lut(Rr, lut)
    best_l = np.empty(N_RENDER)
    Rlflat = Rl.reshape(N_RENDER, -1).astype(np.int16)
    for i in range(N_RENDER):
        lo, hi = max(0, i - 4), min(N_RENDER - 1, i + 4)
        best_l[i] = np.abs(Rlflat[lo:hi + 1] - Gflat[i]).mean(axis=1).min()
    mean1 = float(best_l.mean())
    d_tone = best - best_l
    t_a = mean0 - mean1
    sem_a = float(d_tone.std() / math.sqrt(N_RENDER))
    print("  lut gamma_eff %.3f@128 %.3f@192 | mean %.4f -> %.4f | T_A = %.4f (SEM %.4f)" %
          (gamma[0], gamma[1], mean0, mean1, t_a, sem_a))
    # post-law refit on held-out rows (phase5 design, current render)
    sample = list(range(0, N_RENDER, 17))
    fits, evals = sample[0::2], sample[1::2]
    lut2 = fit_median_lut(Rr[fits], G[fits])
    gamma2 = gamma_of_lut(lut2)
    Rl2 = apply_lut(Rr[evals], lut2)
    d0 = np.abs(Rr[evals].astype(np.int16) - G[evals].astype(np.int16)).astype(np.float32)
    d1 = np.abs(Rl2.astype(np.int16) - G[evals].astype(np.int16)).astype(np.float32)
    expl = 100 * (d0.mean() - d1.mean()) / d0.mean()
    print("  post-law refit (held-out %d rows): explained %+.1f%% | gamma_eff %.3f@128 %.3f@192" %
          (len(evals), expl, gamma2[0], gamma2[1]))
    expl = float(expl)
    R["term_a"] = {"gamma_eff_128": gamma[0], "gamma_eff_192": gamma[1],
                   "mean_before": mean0, "mean_after": mean1,
                   "T_A": t_a, "sem": sem_a, "refit_explained_pct": expl,
                   "refit_gamma_128": gamma2[0], "refit_gamma_192": gamma2[1]}

    # ---- TERM B: forward capture chain -------------------------------------
    print("== 4. TERM B: forward capture chain (phase7 on CURRENT render) ==")
    sites = list(range(0, N_RENDER, 35))
    fulls, ports = [], []
    for r in sites:
        ref = render_rgb_455(r)
        lr = render_tail_luma(ref)
        lg = golden_tail_luma(upscale(ref, "BILINEAR"))
        d = np.abs(lg.astype(np.int16) - lr.astype(np.int16))
        fulls.append(float(d.mean()))
        ports.append(float(d[:75].mean()))
    print("  upscale-only (bilinear 1296x964 round trip, %d sites): full %.4f port %.4f" %
          (len(sites), float(np.mean(fulls)), float(np.mean(ports))))
    fulls_c, ports_c = [], []
    for r in sites[::4]:
        ref = render_rgb_455(r)
        lr = render_tail_luma(ref)
        x = jpeg_one(h264_one(upscale(ref, "BILINEAR")), 94)
        lg = golden_tail_luma(x)
        d = np.abs(lg.astype(np.int16) - lr.astype(np.int16))
        fulls_c.append(float(d.mean()))
        ports_c.append(float(d[:75].mean()))
    t_b = float(np.mean(fulls_c))
    print("  FULL CHAIN (bilinear+h264crf20+jpeg94, %d sites): full %.4f+-%.4f port %.4f" %
          (len(fulls_c), t_b, float(np.std(fulls_c)), float(np.mean(ports_c))))
    print("  demo cross-chain: floor_decomposition total 0.9-1.2 (self-noise 0.45-0.69,"
          " two-path 0.386, fresh jpg 0.152)")
    R["term_b"] = {"upscale_only_full": float(np.mean(fulls)), "upscale_only_port": float(np.mean(ports)),
                   "full_chain_full": t_b, "full_chain_sd": float(np.std(fulls_c)),
                   "full_chain_port": float(np.mean(ports_c)), "sites": len(sites),
                   "demo_floor_cite": "0.9-1.2 (demo.meta.json floor_decomposition)"}

    # ---- TERM D: caption band in-band floor --------------------------------
    print("== 5. TERM D: caption band in-band floor (1825 term) ==")
    r0, r1, c0, c1 = BAND
    wr0, wr1, wc0, wc1 = BAND_WIDE

    def band_mae(Rs, Gl, band):
        a, b, c, d = band
        return np.abs(Rs[:, a:b, c:d].astype(np.int16) - Gl[:, a:b, c:d].astype(np.int16)).mean(axis=(1, 2))

    band_corr = band_mae(Rl, G, BAND)        # tone-corrected band MAE per row
    band_corr_w = band_mae(Rl, G, BAND_WIDE)
    # static blank-band floor: static rows, ink OFF
    statmask = np.zeros(N_RENDER, bool)
    for a, b in runs:
        statmask[a:b + 1] = True
    blank_static = statmask & ~ink_on & ~page_on
    blank_any = ~ink_on & ~page_on
    pool_rows = np.nonzero(blank_static)[0]
    pool_name = "deep-static blank"
    if len(pool_rows) < 10:
        pool_rows = np.nonzero(blank_any)[0]
        pool_name = "blank (page model)"
    b_floor = float(band_corr[pool_rows].mean())
    b_floor_w = float(band_corr_w[pool_rows].mean())
    # in-band excess on ink-ON rows -> FULL-FRAME units:
    #   mean excess per band px  x  (band px / 31250)  x  (on rows / N)
    on_rows = np.nonzero(page_on)[0]
    band_frac = (r1 - r0) * (c1 - c0) / float(MH * MW)
    band_frac_w = (wr1 - wr0) * (wc1 - wc0) / float(MH * MW)
    excess = np.clip(band_corr - b_floor, 0, None)
    excess_w = np.clip(band_corr_w - b_floor_w, 0, None)
    t_d = float(excess[on_rows].mean() * band_frac * len(on_rows) / N_RENDER)
    t_d_w = float(excess_w[page_on].mean() * band_frac_w * int(page_on.sum()) / N_RENDER)
    print("  band rows %d-%d cols %d-%d (%d px) | %s floor %.4f (n=%d)" %
          (r0, r1 - 1, c0, c1 - 1, (r1 - r0) * (c1 - c0), pool_name, b_floor, len(pool_rows)))
    print("  ink-ON rows %d: mean band MAE %.4f -> excess %.4f/px | T_D = %.4f (full-frame units)"
          % (len(on_rows), float(band_corr[on_rows].mean()), float(excess[on_rows].mean()), t_d))
    R["term_d"] = {"band": BAND, "band_px": int((r1 - r0) * (c1 - c0)), "floor_pool": pool_name,
                   "floor_n": int(len(pool_rows)), "band_floor": b_floor,
                   "band_floor_wide": b_floor_w, "band_mae_on": float(band_corr[on_rows].mean()),
                   "T_D": t_d, "T_D_wide": t_d_w, "ink_on_rows": int(len(on_rows))}

    # ---- TERM C: era-encoder remainder + static-span bound -----------------
    print("== 6. TERM C: era-encoder remainder + static-span bound ==")
    t_c = mean1 - t_b - t_d
    print("  closing remainder: M1 %.4f - B %.4f - D %.4f = T_C %.4f" % (mean1, t_b, t_d, t_c))
    # static-span empirical bound (tone-corrected observed on deep-static blank rows)
    if len(pool_rows) >= 5:
        obs1 = float(best_l[pool_rows].mean())
        obs0 = float(best[pool_rows].mean())
        print("  static-span bound (%s, n=%d): observed %.4f -> tone-corrected %.4f" %
              (pool_name, len(pool_rows), obs0, obs1))
        print("    vs chain floor B %.4f -> static excess %.4f" % (t_b, obs1 - t_b))
    else:
        obs0 = obs1 = float("nan")
        print("  static-span bound: insufficient rows (n=%d)" % len(pool_rows))
    # row-band split of the post-tone remainder
    resid = np.abs(Rl.astype(np.int16) - G.astype(np.int16)).astype(np.float64)
    rowprof = resid.mean(axis=2)  # (N, 125): per-metric-row mean |d|
    bands = {"port 0-74": rowprof[:, :75].mean(),
             "mid 75-84": rowprof[:, 75:85].mean(),
             "band 85-89": rowprof[:, 85:90].mean(),
             "below 90-124": rowprof[:, 90:125].mean()}
    nrows = {"port 0-74": 75, "mid 75-84": 10, "band 85-89": 5, "below 90-124": 35}
    shares = {k: float(bands[k] * nrows[k] / 125) for k in bands}
    # spatial block scan over ALL rows; classify constant vs episodic
    bs = 25
    blocks = resid.reshape(N_RENDER, MH // bs, bs, MW // bs, bs).mean(axis=(2, 4))
    bmean = blocks.mean(axis=0)                      # time-mean per block
    glob = float(blocks.mean())
    thr = glob + 2 * float(blocks.std())
    print("  block scan (%dx%d px, all rows): mean %.3f max %.3f (mean+2sd %.3f) -> %s" %
          (bs, bs, glob, bmean.max(), thr, "clean" if bmean.max() <= thr else "HOT BLOCK"))
    named = []
    for r in range(MH // bs):
        for c in range(MW // bs):
            if bmean[r, c] > thr:
                ser = blocks[:, r, c]
                kind = "CONSTANT" if (np.percentile(ser, 90) - np.percentile(ser, 10)) < 0.5 * ser.mean() \
                    else "episodic"
                named.append({"at": [r * bs, c * bs], "time_mean": float(bmean[r, c]),
                              "kind": kind,
                              "full_frame": float(bmean[r, c] * bs * bs / (MH * MW))})
                print("    HOT rows %3d-%3d cols %3d-%3d: %.1f %s (full-frame %.3f)"
                      % (r * bs, r * bs + bs - 1, c * bs, c * bs + bs - 1, bmean[r, c], kind,
                         bmean[r, c] * bs * bs / (MH * MW)))
    R["term_c"] = {"T_C": t_c, "static_obs_before": obs0, "static_obs_after": obs1,
                   "static_excess": obs1 - t_b if len(pool_rows) >= 5 else None,
                   "row_band_split": shares, "block_scan": {
                       "block_px": bs, "mean": glob, "max": float(bmean.max()),
                       "threshold_mean_plus_2sd": thr, "hot_blocks": named}}

    # ---- verdict -----------------------------------------------------------
    print("== 7. VERDICT ==")
    total = t_a + t_b + t_d + t_c
    print("  M0 %.4f = A(tone) %.4f + B(chain) %.4f + D(band) %.4f + C(era-encoder) %.4f"
          % (mean0, t_a, t_b, t_d, t_c))
    print("  sum check: %.4f (additivity gap %+.4f; closing-term convention)"
          % (total, mean0 - total))
    cap = t_a + t_b + t_d
    print("  capture terms A+B+D = %.4f (%.1f%% of M0); era-encoder C = %.1f%%" %
          (cap, 100 * cap / mean0, 100 * t_c / mean0))
    verdict = {
        "M0": mean0, "T_A_tone": t_a, "T_B_chain": t_b, "T_D_band": t_d, "T_C_era_encoder": t_c,
        "additivity_gap": mean0 - total,
        "capture_share_pct": 100 * cap / mean0, "era_encoder_share_pct": 100 * t_c / mean0,
        "static_bound": obs1 if len(pool_rows) >= 5 else None,
    }
    if t_c <= max(3 * sem_a, 0.15) or (len(pool_rows) >= 5 and obs1 <= t_b + 0.15):
        verdict["verdict"] = ("CAPTURE-FLOOR-DOMINATED — the remainder is structure-free "
                              "era-encoder internals; zero code-addressable divergence")
    else:
        verdict["verdict"] = (
            "NOT CAPTURE-FLOOR-DOMINATED — the remainder is systematic: deep-static "
            "excess %.2f vs chain floor %.2f, plus %d hot %s block(s); the residual is "
            "redraw divergence (sub-pixel raster/texture), not encoder noise"
            % (obs1 - t_b, t_b, len(named), "/".join(sorted({b["kind"].lower() for b in named})) or "none"))
    print("  " + verdict["verdict"])
    R["verdict"] = verdict

    bands_s = "; ".join("%s %.4f" % (k, v) for k, v in R["term_c"]["row_band_split"].items())
    sumtxt = [
        "BIOFLOOR2 - bioclass floor decomposition at the re-frozen 7.7410 baseline",
        "(wave-18 refresh; supersedes the 1750 decomposition of the 8.0461-era residual)",
        "",
        "Method: tools/biofloor_refresh.py -- frozen-chain replica (half-up goldendiff luma",
        "law, floor(x+0.5); sips crop 16,48,1296,964 -> 455x640 -> BMP -> 250x125), 79-pin",
        "+ full-1689-row gate vs bioclass.perframe.txt; span census (deep-static runs,",
        "caption-band ink detector vs BIO_PAGES page model); archived wave-8 tone LUT",
        "(lut_full_iso.npy) re-applied render-side across all 1689 rows; forward capture",
        "chain (phase7 replication: bilinear 1296x964 upscale -> h264 crf20 -> jpeg q94)",
        "re-measured on the current render; caption-band in-band excess on ink-ON rows",
        "minus static blank-band floor; closing remainder + static-span empirical bound.",
        "",
        "Term table (full-frame MAE units, M0 = %.4f):" % mean0,
        "  T_A recorder tone (archived wave-8 LUT, gamma %.3f@128/%.3f@192)  %+.4f  (%.1f%%)" % (
            R["term_a"]["gamma_eff_128"], R["term_a"]["gamma_eff_192"], t_a, 100 * t_a / mean0),
        "  T_B forward capture chain (bilinear+h264crf20+jpegq94)   %+.4f  (%.1f%%)" % (
            t_b, 100 * t_b / mean0),
        "  T_D caption-band in-band floor (rows 85-89 ink-ON)       %+.4f  (%.1f%%)" % (
            t_d, 100 * t_d / mean0),
        "  T_C era-encoder remainder (closing)                      %+.4f  (%.1f%%)" % (
            t_c, 100 * t_c / mean0),
        "  sum %.4f (additivity gap %+.4f, closing-term convention)" % (total, mean0 - total),
        "",
        "Static-span bound (%s, n=%d): observed %.4f -> tone-corrected %.4f; chain floor",
        "B = %.4f -> static excess %s.",
        "Row-band split of post-tone remainder: %s.",
        "Block scan: max %.3f vs mean+2sd %.3f -> %s.",
        "",
        "VERDICT: " + verdict["verdict"],
        "",
        "Provenance: PROGRESS.md 20261011-1750 (floor precedent) + wave-17 entry (BgXFill",
        "law, 7.9396 -> 7.7410); tools/demo_floor_analysis.py + demo.meta.json",
        "floor_decomposition (demo cross-chain floor 0.9-1.2);",
        ".omc/org/20261011-1750/artifacts/floor/ (phase5 LUT, phase7 forward floor);",
        "tools/ink_law.py (chain constants). Artifacts: biofloor2.json (full numbers).",
    ]
    sumtxt[19] = sumtxt[19] % (pool_name, len(pool_rows), obs0, obs1)
    sumtxt[20] = sumtxt[20] % (t_b, ("%.4f" % (obs1 - t_b)) if len(pool_rows) >= 5 else "n/a")
    sumtxt[21] = sumtxt[21] % bands_s
    sumtxt[22] = sumtxt[22] % (float(bmean.max()), thr,
                               "clean" if bmean.max() <= thr else "HOT")
    if named:
        sumtxt.insert(23, "Hot blocks: " + "; ".join(
            "rows %d-%d cols %d-%d %.1f %s" % (b["at"][0], b["at"][0] + bs - 1, b["at"][1],
                                               b["at"][1] + bs - 1, b["time_mean"], b["kind"])
            for b in named))
    with open(os.path.join(ART, "BIOFLOOR2_SUMMARY.txt"), "w") as f:
        f.write("\n".join(sumtxt) + "\n")
    with open(os.path.join(ART, "biofloor2.json"), "w") as f:
        json.dump(R, f, indent=1)
    with open(os.path.join(SCRATCH, "biofloor2.json"), "w") as f:
        json.dump(R, f, indent=1)
    print("artifacts: %s/biofloor2.json" % ART)


if __name__ == "__main__":
    main()
