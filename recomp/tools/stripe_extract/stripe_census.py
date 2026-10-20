#!/usr/bin/env python3
"""stripe_census.py — W59 stripe-band census (offline, read-only on all crates).

Owns: recomp/target/w59-stripe/ (crops + census.json). Never writes anywhere else.
Reads: golden captures, frozen baselines, existing w5x render dirs, the shared
recomp/target/gd-cache (read/append only, never cleared), iso_extract/*.RF.

Chain provenance (recomp/tools/goldendiff/src/main.rs, byte-exact replica):
  golden (corpus): sips -s format bmp <jpg> --out conv
                   crop_bmp_bytes(conv, (316,84,957,539))   [AMENDMENT-2 stage rect]
                   sips -s format bmp --resampleHeightWidth 455 640 cropped --out mid
                   sips -s format bmp --resampleHeightWidth 125 250 mid --out small
                   parse_bmp -> f64 luma 0.299R+0.587G+0.114B -> round+clamp u8
  golden (bioclass): same with crop (16,48,1296,964)  [baseline.sh GOLDEN_CROP]
  port:              sips -s format bmp --resampleHeightWidth 125 250 <png> --out small
  parse_bmp: src_y = H-1-y unconditionally (main.rs parse_bmp_bytes); sips writes
             top-down BMPs, so the metric luma is DISPLAY-FLIPPED. w58-resid
             masks are display-oriented: stripe display rows [0,10) = pin rows
             [115,125) (corpus), [0,18) = pin rows [107,125) (bioclass).
  cache key: f"{name}.{len}.{mtime}{tag}.luma", tag = "" or "-c{x0},{y0},{x1},{y1}".

Pairing: corpus perframe rows are "{tick} {port.png} {mae}" (vm-manifest mode);
bioclass rows are "{g} {r} {mae}" with g,r 0-based indices into the sorted
golden/port frame lists (goldendiff main loop) -> file names 1-based
(p%05d.jpg / %06d.png).

Port sides (each cmp-identical to golden/baselines/<play>.perframe.txt):
gd-w58-{005,demo,philned}/frames, gd-w57b-jjfood/frames, gd-render-bioclass/frames.

Usage:
  python3 stripe_census.py verify    # chain-vs-frozen perframe delta on sample rows
  python3 stripe_census.py sample    # band crops (PNG) + band stats for census rows
  python3 stripe_census.py corpus    # full-corpus stripe table, col histograms, ceiling
  python3 stripe_census.py asset     # Im08 170 decode vs golden vs port (the band law)
  python3 stripe_census.py all
"""

import json
import struct
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import numpy as np
from PIL import Image

REPO = Path(__file__).resolve().parents[3]
BASELINES = REPO / "golden" / "baselines"
CAPTURES = REPO / "golden" / "macos9" / "sessions" / "user-corpus-captures"
BIOCAP = REPO / "golden" / "macos9" / "sessions" / "original-bioclass"
CACHE = REPO / "recomp" / "target" / "gd-cache"
OUT = REPO / "recomp" / "target" / "w59-stripe"
CORPUS_CROP = (316, 84, 957, 539)
BIO_CROP = (16, 48, 1296, 964)
STRIPE_ROWS = 10          # corpus: display [0,10) -> pin [115,125)
STRIPE_ROWS_BIO = 18      # bioclass: display [0,18) -> pin [107,125)
METRIC_W, METRIC_H = 250, 125
RAW_BAND_H = 40           # raw-crop rows kept for the visual crops (canvas rows 0..40)
SCENE_AT = (69, 21)       # scene screen top-left in the 640x455 canvas (framebuf law)

PLAYS = {
    "005": dict(
        manifest=CAPTURES / "005-lut" / "vm_manifest.tsv",
        crop=CORPUS_CROP, band=STRIPE_ROWS,
        port=REPO / "recomp" / "target" / "gd-w58-005" / "frames",
        perframe=BASELINES / "005.perframe.txt",
        sample_ticks=[0, 550, 1116, 1350, 2200, 2690],
    ),
    "demo": dict(
        manifest=REPO / "golden" / "macos9" / "sessions" / "demo-vm-capture" / "vm_manifest.tsv",
        crop=CORPUS_CROP, band=STRIPE_ROWS,
        port=REPO / "recomp" / "target" / "gd-w58-demo" / "frames",
        perframe=BASELINES / "demo.perframe.txt",
        sample_ticks=[0, 900, 1500, 2400, 3900, 4500],
    ),
    "jjfood": dict(
        manifest=CAPTURES / "jjfood" / "vm_manifest.tsv",
        crop=CORPUS_CROP, band=STRIPE_ROWS,
        port=REPO / "recomp" / "target" / "gd-w57b-jjfood" / "frames",
        perframe=BASELINES / "jjfood.perframe.txt",
        sample_ticks=[0, 300, 1650, 3300, 5100, 6490],
    ),
    "philned": dict(
        manifest=CAPTURES / "philned" / "vm_manifest.tsv",
        crop=CORPUS_CROP, band=STRIPE_ROWS,
        port=REPO / "recomp" / "target" / "gd-w58-philned" / "frames",
        perframe=BASELINES / "philned.perframe.txt",
        sample_ticks=[5, 300, 1200, 4400, 7000, 7570],
    ),
    "bioclass": dict(
        manifest=None,
        golden_dir=BIOCAP / "frames",
        crop=BIO_CROP, band=STRIPE_ROWS_BIO,
        port=REPO / "recomp" / "target" / "gd-render-bioclass" / "frames",
        perframe=BASELINES / "bioclass.perframe.txt",
        sample_rows=[2, 500, 1080, 1500, 2084, 1688],
        stride=8,  # corpus-table subsample; the stripe is static per w58 §1.4
    ),
}

COL_BANDS = [(i, i + 25) for i in range(0, 250, 25)]

_PIN = {"005": 5.0950, "demo": 3.4342, "jjfood": 7.8665, "philned": 4.8723,
        "bioclass": 8.5206}


def mae_of_pin(play):
    return _PIN[play]


# ── sips + BMP machinery (byte-exact goldendiff replica) ─────────────────────

def sips(args):
    r = subprocess.run(["sips"] + args, capture_output=True)
    return r.returncode == 0


def bmp_info(data):
    if len(data) < 54 or data[0:2] != b"BM":
        return None
    offset = struct.unpack_from("<I", data, 10)[0]
    width = struct.unpack_from("<i", data, 18)[0]
    height = struct.unpack_from("<i", data, 22)[0]
    bpp = struct.unpack_from("<H", data, 28)[0]
    if bpp != 24 or width <= 0 or height == 0:
        return None
    row = (width * 3 + 3) & ~3
    return dict(offset=offset, width=width, height=abs(height),
                top_down=height < 0, row_size=row)


def parse_bmp_bytes(data):
    """main.rs parse_bmp_bytes: unconditional src_y = H-1-y."""
    info = bmp_info(data)
    if info is None:
        return None
    w, h = info["width"], info["height"]
    luma = np.zeros((h, w), dtype=np.float64)
    off, rs = info["offset"], info["row_size"]
    for y in range(h):
        src_y = h - 1 - y
        start = off + src_y * rs
        row = np.frombuffer(data, dtype=np.uint8, count=w * 3, offset=start)
        b = row[0::3].astype(np.float64)
        g = row[1::3].astype(np.float64)
        r = row[2::3].astype(np.float64)
        luma[y] = 0.299 * r + 0.587 * g + 0.114 * b
    return luma


def bmp_display(data):
    """True display-orientation luma (for human-viewable crops only)."""
    info = bmp_info(data)
    if info is None:
        return None
    w, h = info["width"], info["height"]
    px = np.frombuffer(data, dtype=np.uint8, count=info["row_size"] * h, offset=info["offset"])
    px = px.reshape(h, info["row_size"])[:, :w * 3].reshape(h, w, 3)
    if not info["top_down"]:
        px = px[::-1]
    b, g, r = px[:, :, 0].astype(np.float64), px[:, :, 1].astype(np.float64), px[:, :, 2].astype(np.float64)
    return 0.299 * r + 0.587 * g + 0.114 * b


def crop_bmp_bytes(data, rect):
    x0, y0, x1, y1 = rect
    info = bmp_info(data)
    if info is None:
        return None
    if x0 >= x1 or y0 >= y1 or x1 > info["width"] or y1 > info["height"]:
        return None
    cw, ch = x1 - x0, y1 - y0
    row_size = (cw * 3 + 3) & ~3
    image_size = row_size * ch
    out = bytearray()
    out += b"BM"
    out += struct.pack("<I", 54 + image_size)
    out += struct.pack("<I", 0)
    out += struct.pack("<I", 54)
    out += struct.pack("<I", 40)
    out += struct.pack("<i", cw)
    out += struct.pack("<i", -(ch) if info["top_down"] else ch)
    out += struct.pack("<HH", 1, 24)
    out += struct.pack("<I", 0)
    out += struct.pack("<I", image_size)
    out += struct.pack("<ii", 2835, 2835)
    out += struct.pack("<II", 0, 0)
    band = y0 if info["top_down"] else info["height"] - y1
    for k in range(ch):
        src = info["offset"] + (band + k) * info["row_size"] + x0 * 3
        out += data[src:src + cw * 3]
        out += b"\x00" * (row_size - cw * 3)
    return bytes(out)


def u8(luma):
    return np.clip(np.round(luma), 0, 255).astype(np.uint8)


class Chain:
    """Runs the goldendiff sips chain in a private mktemp TMPDIR."""

    def __init__(self, tmpdir):
        self.tmp = Path(tmpdir)
        self.n = 0

    def _tmp(self, stem):
        self.n += 1
        return self.tmp / f"{stem}.{self.n}.bmp"

    def golden(self, path, crop, use_cache=True):
        x0, y0, x1, y1 = crop
        for attempt in range(4):
            ck = self._cache_key(path, crop)
            if use_cache and ck is not None:
                v = self._cache_read(ck)
                if v is not None:
                    return v.reshape(METRIC_H, METRIC_W), ck
            conv = self._tmp("conv")
            cropped_path = self._tmp("cropped")
            mid = self._tmp("mid")
            small = self._tmp("small")
            try:
                if not sips(["-s", "format", "bmp", str(path), "--out", str(conv)]):
                    raise RuntimeError(f"sips conv failed: {path}")
                cropped = crop_bmp_bytes(conv.read_bytes(), crop)
                if cropped is None:
                    raise RuntimeError(f"crop failed: {path} {crop}")
                cropped_path.write_bytes(cropped)
                if not (sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640",
                              str(cropped_path), "--out", str(mid)])
                        and sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250",
                                  str(mid), "--out", str(small)])
                        and small.exists()):
                    raise RuntimeError(f"sips resample failed: {path}")
                luma = parse_bmp_bytes(small.read_bytes())
                if luma is None:
                    raise OSError(f"unparsable small bmp: {path}")
                return u8(luma), ck
            except (RuntimeError, OSError):
                if attempt == 3:
                    raise
                time.sleep(0.25)
            finally:
                for p in (conv, cropped_path, mid, small):
                    p.unlink(missing_ok=True)

    def port(self, path, use_cache=True):
        for attempt in range(4):
            ck = self._cache_key(path, None)
            if use_cache and ck is not None:
                v = self._cache_read(ck)
                if v is not None:
                    return v.reshape(METRIC_H, METRIC_W), ck
            small = self._tmp("psmall")
            try:
                if not (sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250",
                              str(path), "--out", str(small)]) and small.exists()):
                    raise RuntimeError(f"sips port failed: {path}")
                luma = parse_bmp_bytes(small.read_bytes())
                if luma is None:
                    raise OSError(f"unparsable small bmp: {path}")
                return u8(luma), ck
            except (RuntimeError, OSError):
                if attempt == 3:
                    raise
                time.sleep(0.25)
            finally:
                small.unlink(missing_ok=True)

    def golden_band_raw(self, path, crop):
        """Display-orientation raw band (crop rows 0..RAW_BAND_H, full crop width)."""
        x0, y0, x1, _ = crop
        for attempt in range(4):
            conv = self._tmp("conv")
            try:
                if not sips(["-s", "format", "bmp", str(path), "--out", str(conv)]):
                    raise RuntimeError(f"sips conv failed: {path}")
                disp = bmp_display(conv.read_bytes())
                if disp is None:
                    raise OSError(f"unparsable conv bmp: {path}")
                return disp[y0:y0 + RAW_BAND_H, x0:x1]
            except (RuntimeError, OSError):
                if attempt == 3:
                    raise
                time.sleep(0.25)
            finally:
                conv.unlink(missing_ok=True)

    def port_band_raw(self, path):
        """Display-orientation canvas band straight from the PNG (PIL: sips
        writes headerless/32bpp BMPs for these RGBA sources; the pinned
        goldendiff port chain only parses its own resampled output)."""
        for attempt in range(4):
            try:
                img = Image.open(path).convert("RGB")
                px = np.asarray(img, dtype=np.float64)
                luma = 0.299 * px[:, :, 0] + 0.587 * px[:, :, 1] + 0.114 * px[:, :, 2]
                if luma.shape[0] < RAW_BAND_H:
                    raise OSError(f"port frame too short: {path}")
                return luma[0:RAW_BAND_H, :]
            except (OSError, ValueError):
                if attempt == 3:
                    raise
                time.sleep(0.25)

    @staticmethod
    def _cache_key(path, crop):
        try:
            st = path.stat()
        except OSError:
            return None
        tag = "" if crop is None else "-c%d,%d,%d,%d" % crop
        return f"{path.name}.{st.st_size}.{int(st.st_mtime)}{tag}.luma"

    @staticmethod
    def _cache_read(ck):
        p = CACHE / ck
        try:
            v = p.read_bytes()
        except OSError:
            return None
        if len(v) != METRIC_W * METRIC_H:
            return None
        return np.frombuffer(v, dtype=np.uint8)


# ── per-play frame/pair tables ────────────────────────────────────────────────

def read_perframe(play):
    cfg = PLAYS[play]
    rows = []
    for ln in cfg["perframe"].read_text().splitlines():
        parts = ln.split()
        if len(parts) == 3 and parts[0] not in ("pairs", "mean", "skipped"):
            rows.append(dict(a=parts[0], b=parts[1], mae=float(parts[2])))
    return rows


_MANIFESTS = {}


def golden_for_tick(play, tick):
    if play not in _MANIFESTS:
        m = {}
        for ln in PLAYS[play]["manifest"].read_text().splitlines():
            parts = ln.split("\t")
            if len(parts) == 2:
                try:
                    m[int(parts[1])] = parts[0]
                except ValueError:
                    pass
        _MANIFESTS[play] = m
    return _MANIFESTS[play].get(tick)


def pair_table(play):
    """Per frozen-perframe row: (golden_path, port_path, frozen_mae)."""
    cfg = PLAYS[play]
    out = []
    for r in read_perframe(play):
        if cfg["manifest"] is None:
            # bioclass {g} {r} {mae}: g,r are 0-based list indices; names 1-based
            gp = cfg["golden_dir"] / f"p{int(r['a']) + 1:05d}.jpg"
            pp = cfg["port"] / f"{int(r['b']) + 1:06d}.png"
        else:
            gp = cfg["manifest"].parent / (golden_for_tick(play, int(r["a"])) or "")
            pp = cfg["port"] / r["b"]
        out.append((gp, pp, r["mae"]))
    return out


# ── modes ─────────────────────────────────────────────────────────────────────

def mode_verify(chain):
    print("== verify: own chain vs frozen perframe ==")
    report = {}
    for play in PLAYS:
        pairs = pair_table(play)
        picks = [0, len(pairs) // 3, len(pairs) // 2, (2 * len(pairs)) // 3, len(pairs) - 1]
        deltas = []
        for i in picks:
            gp, pp, mae = pairs[i]
            g, _ = chain.golden(gp, PLAYS[play]["crop"])
            p, _ = chain.port(pp)
            m = float(np.abs(g.astype(np.int16) - p.astype(np.int16)).mean())
            deltas.append((i, mae, round(m, 4), round(abs(m - mae), 5)))
        worst = max(d[3] for d in deltas)
        report[play] = deltas
        print(f"{play:9s} worst |Δ| = {worst:.5f}  rows {[(d[0], d[2]) for d in deltas]}")
    return report


def upscale(arr, f):
    img = Image.fromarray(np.clip(arr, 0, 255).astype(np.uint8))
    return img.resize((img.width * f, img.height * f), Image.NEAREST)


def mode_sample(chain):
    print("== sample: band crops + per-row band stats ==")
    crops = OUT / "crops"
    crops.mkdir(parents=True, exist_ok=True)
    report = {}
    for play, cfg in PLAYS.items():
        pairs = pair_table(play)
        rows_out = []
        rows_pf = read_perframe(play)
        idx_by_a = {r["a"]: i for i, r in enumerate(rows_pf)}

        def nearest(tick):
            best_i, best_d = None, None
            for i, r in enumerate(rows_pf):
                d = abs(int(r["a"]) - tick)
                if best_d is None or d < best_d:
                    best_i, best_d = i, d
            return best_i

        if cfg["manifest"] is None:
            picks = [str(rows_pf[nearest(x)]["a"]) for x in cfg["sample_rows"]]
        else:
            picks = [str(rows_pf[nearest(t)]["a"]) for t in cfg["sample_ticks"]]
        for a in picks:
            i = idx_by_a.get(a)
            if i is None:
                print(f"  {play}: sample {a} not in perframe; skipped")
                continue
            gp, pp, mae = pairs[i]
            g, _ = chain.golden(gp, cfg["crop"])
            p, _ = chain.port(pp)
            band = cfg["band"]
            pin0 = METRIC_H - band
            d = np.abs(g.astype(np.int16) - p.astype(np.int16))
            gb = chain.golden_band_raw(gp, cfg["crop"])
            pb = chain.port_band_raw(pp)
            stem = f"{play}-t{a}"
            upscale(gb, 5).save(crops / f"{stem}-goldraw.png")
            upscale(pb, 5).save(crops / f"{stem}-portraw.png")
            upscale(g[pin0:, :], 8).save(crops / f"{stem}-gold-metric.png")
            upscale(p[pin0:, :], 8).save(crops / f"{stem}-port-metric.png")
            heat = (255 - np.clip(d[pin0:, :] * 8, 0, 255)).astype(np.uint8)
            Image.fromarray(heat).resize((250 * 4, band * 4), Image.NEAREST).save(
                crops / f"{stem}-diff-heat.png")
            rows_out.append(dict(
                a=a,
                golden=str(gp.relative_to(REPO)) if gp.is_relative_to(REPO) else str(gp),
                port=str(pp.relative_to(REPO)) if pp.is_relative_to(REPO) else str(pp),
                frame_mae=round(mae, 4),
                band_mean=round(float(d[pin0:, :].mean()), 4),
                golden_band_luma=round(float(g[pin0:, :].mean()), 2),
                port_band_luma=round(float(p[pin0:, :].mean()), 2),
                golden_raw_band_luma=round(float(gb.mean()), 2),
                port_raw_band_luma=round(float(pb.mean()), 2),
            ))
        report[play] = rows_out
        print(f"{play}: {len(rows_out)} rows sampled")
    (OUT / "sample.json").write_text(json.dumps(report, indent=1))
    return report


def col_band_summary(colmean):
    return [round(float(colmean[a:b].mean()), 2) for (a, b) in COL_BANDS]


def mode_corpus(chain):
    print("== corpus: full stripe tables + what-if ceiling ==")
    report = {}
    for play, cfg in PLAYS.items():
        pairs = pair_table(play)
        pairs = pairs[::cfg.get("stride", 1)]
        band = cfg["band"]
        pin0 = METRIC_H - band
        n = len(pairs)
        band_sums = np.zeros(band)
        colsum = np.zeros(METRIC_W)
        g_luma_sum = 0.0
        p_luma_sum = 0.0
        total_abs = 0.0
        worst = 0.0
        cache_hits = 0
        for gp, pp, mae in pairs:
            g, gck = chain.golden(gp, cfg["crop"])
            p, _ = chain.port(pp)
            if gck is not None and (CACHE / gck).exists():
                cache_hits += 1
            d = np.abs(g.astype(np.int16) - p.astype(np.int16))[pin0:, :]
            total_abs += float(d.mean())
            worst = max(worst, float(d.mean()))
            band_sums += d.sum(axis=1)
            colsum += d.sum(axis=0)
            g_luma_sum += float(g[pin0:, :].mean())
            p_luma_sum += float(p[pin0:, :].mean())
        band_mean = total_abs / n
        rowmean = band_sums / (n * METRIC_W)
        colmean = colsum / (n * band)
        edge = float(np.median(np.concatenate([colmean[:25], colmean[225:]])))
        thr = max(2.0 * edge, 3.0)
        textcols = colmean > thr
        text_share = float(colmean[textcols].sum() / colmean.sum())
        # ceiling: band rows pasted to golden => those rows contribute 0;
        # play-mean drop = band |d| mass / (frames x full-frame px)
        mean_drop = band_sums.sum() / (n * METRIC_H * METRIC_W)
        # post-repair scenario: defect rows fall to the band's own clean-row mean
        row_sorted = np.sort(rowmean)
        clean = float(row_sorted[:max(1, band // 2)].mean())
        realistic_mass = float(band_sums.sum() - n * METRIC_W * clean * band)
        realistic_drop = max(0.0, realistic_mass) / (n * METRIC_H * METRIC_W)
        report[play] = dict(
            n=n, band_rows=band,
            band_mean=round(band_mean, 4),
            row_means=[round(float(x), 3) for x in rowmean],
            col_bands=col_band_summary(colmean),
            edge_median=round(edge, 3), text_threshold=round(thr, 3),
            text_col_count=int(textcols.sum()),
            text_col_share_of_band_mass=round(text_share, 4),
            golden_band_luma=round(g_luma_sum / n, 2),
            port_band_luma=round(p_luma_sum / n, 2),
            ceiling_mean_drop=round(mean_drop, 4),
            ceiling_pct_of_pin=round(100 * mean_drop / mae_of_pin(play), 2),
            clean_row_floor=round(clean, 3),
            realistic_drop_to_clean_floor=round(realistic_drop, 4),
            worst_band_frame=round(worst, 3),
            cache_hits=cache_hits,
        )
        print(f"{play:9s} n={n} band|d|={band_mean:.3f} ceiling=−{mean_drop:.4f} "
              f"({report[play]['ceiling_pct_of_pin']}% of pin) clean-row floor={clean:.2f} "
              f"realistic=−{realistic_drop:.4f}")
        np.save(OUT / f"{play}-colmean.npy", colmean)
    (OUT / "corpus.json").write_text(json.dumps(report, indent=1))
    return report


# ── asset mode: the band's engine law ─────────────────────────────────────────

def _parse_rsrc(data):
    do = struct.unpack_from(">I", data, 0)[0]
    mo = struct.unpack_from(">I", data, 4)[0]
    m = data[mo:]
    tlo = struct.unpack_from(">H", m, 24)[0]
    num_types = struct.unpack_from(">H", m, tlo)[0] + 1
    out = {}
    for i in range(num_types):
        e = tlo + 2 + i * 8
        tcode = m[e:e + 4].decode("latin1")
        num = struct.unpack_from(">H", m, e + 4)[0]
        reflo = struct.unpack_from(">H", m, e + 6)[0]
        for r in range(num + 1):
            ro = tlo + reflo + r * 12
            rid = struct.unpack_from(">h", m, ro)[0]
            abs_off = do + ((m[ro + 5] << 16) | struct.unpack_from(">H", m, ro + 6)[0])
            ln = struct.unpack_from(">I", data, abs_off)[0]
            out.setdefault((tcode, rid), data[abs_off + 4:abs_off + 4 + ln])
    return out


def _packbits(data, max_bytes):
    out = bytearray()
    i = 0
    while i < len(data) and len(out) < max_bytes:
        flag = data[i] - 256 if data[i] > 127 else data[i]
        i += 1
        if flag >= 0:
            ln = flag + 1
            if i + ln > len(data):
                break
            out += data[i:i + ln]
            i += ln
        elif flag > -128:
            ln = 257 - data[i - 1]
            if i >= len(data):
                break
            out += bytes([data[i]]) * ln
            i += 1
        else:
            break
    return bytes(out[:max_bytes])


def _decode_im08(d):
    assert struct.unpack_from(">I", d, 8)[0] == 0x00000101, "not Im08"
    ay = struct.unpack_from(">h", d, 0)[0]
    ax = struct.unpack_from(">h", d, 2)[0]
    h = struct.unpack_from(">h", d, 4)[0]
    w = struct.unpack_from(">h", d, 6)[0]
    c1 = struct.unpack_from("<I", d, 12)[0]
    c1s = struct.unpack_from("<I", d, 32)[0]
    rb = (w + 3) & ~3
    raw = _packbits(d[c1:c1 + c1s], h * rb)
    px = np.frombuffer(raw, dtype=np.uint8).reshape(h, rb)[:, :w]
    return w, h, ax, ay, px.copy()


def _decode_clut(d):
    count = struct.unpack_from(">H", d, 6)[0] + 1
    pal = np.zeros((256, 3), dtype=np.float64)
    for c in range(min(count, 256)):
        o = 8 + c * 8
        if o + 8 > len(d):
            break
        pal[c] = [struct.unpack_from(">H", d, o + 2)[0] >> 8,
                  struct.unpack_from(">H", d, o + 4)[0] >> 8,
                  struct.unpack_from(">H", d, o + 6)[0] >> 8]
    return pal


def _realize(pal):
    targets = {1: (191, 0, 0), 2: (0, 191, 0), 3: (191, 191, 0), 4: (0, 0, 191),
               5: (191, 0, 191), 6: (0, 191, 191), 7: (192, 192, 192),
               8: (192, 220, 192), 9: (164, 200, 240), 246: (255, 251, 240),
               247: (160, 160, 164), 248: (128, 128, 128), 249: (255, 0, 0),
               250: (0, 255, 0), 251: (255, 255, 0), 252: (0, 0, 255),
               253: (255, 0, 255), 254: (0, 255, 255)}
    pal = pal.copy()
    used = set()
    for slot, t in targets.items():
        best, bd = None, None
        for idx in range(1, 255):
            if idx in used or idx == slot:
                continue
            d = int(abs(pal[idx][0] - t[0]) + abs(pal[idx][1] - t[1]) + abs(pal[idx][2] - t[2]))
            if bd is None or d < bd:
                best, bd = idx, d
        if best is not None and best != slot:
            pal[[slot, best]] = pal[[best, slot]]
            used.add(slot)
    return pal


def mode_asset(chain):
    """The stripe band's engine law: decode Im08 170 (the jjfood play
    backdrop, scene key 17 -> Im08 170) and compare its top band against
    the golden crop and the port canvas at SCENE_AT (69,21)."""
    print("== asset: Im08 170 vs golden vs port ==")
    crops = OUT / "crops"
    crops.mkdir(parents=True, exist_ok=True)
    rf_dir = REPO / "iso_extract"
    res = {}
    for f in sorted(rf_dir.glob("*.RF"), key=lambda f: (f.name != "MAIN.RF", f.name)):
        for k, v in _parse_rsrc(f.read_bytes()).items():
            res.setdefault(k, (f.name, v))
    ck = res.get(("clut", 999))
    assert ck, "clut 999 missing"
    pal = _realize(_decode_clut(ck[1]))

    def idx_luma(idximg):
        p = pal.copy()
        p[0] = (0, 0, 0)  # index 0 -> realized slot 255 (black), im08.rs law
        rgbv = p[idximg]
        return 0.299 * rgbv[:, :, 0] + 0.587 * rgbv[:, :, 1] + 0.114 * rgbv[:, :, 2]

    for fid in (170, 171):
        hit = next((v for n in ("SCENES1.RF", "SCENES2.RF", "SCENES3.RF", "MAIN.RF")
                    if (v := res.get(("Im08", fid)))), None)
        assert hit, f"Im08 {fid} missing"
        w, h, ax, ay, px = _decode_im08(hit[1])
        print(f"  Im08 {fid} in {hit[0]}: {w}x{h} anchor ({ax},{ay})")
        np.save(OUT / f"jjfood-asset{fid}-idx.npy", px)
        upscale(idx_luma(px[:24, :]), 5).save(crops / f"jjfood-asset{fid}-top.png")
    a170 = np.load(OUT / "jjfood-asset170-idx.npy")

    cfg = PLAYS["jjfood"]
    pairs = pair_table("jjfood")
    gp, pp, _ = pairs[10]
    gb = chain.golden_band_raw(gp, cfg["crop"])
    pb = chain.port_band_raw(pp)
    ga = np.asarray(Image.fromarray(np.clip(gb, 0, 255).astype(np.uint8)).convert("L")).astype(int)
    pa = np.asarray(Image.fromarray(np.clip(pb, 0, 255).astype(np.uint8)).convert("L")).astype(int)
    a_band = idx_luma(a170[:16, :]).astype(int)
    SX, SY = SCENE_AT
    best = None
    for ddy in range(-4, 5):
        for ddx in range(-4, 5):
            gg = ga[SY + ddy:SY + ddy + 16, SX + ddx:SX + ddx + 500]
            if gg.shape != a_band.shape:
                continue
            d = float(np.abs(gg - a_band).mean())
            if best is None or d < best[0]:
                best = (d, ddx, ddy)
    print(f"  asset170-vs-golden best (mae,dx,dy) = {best[0]:.2f} @ ({best[1]},{best[2]})")
    _, ddx, ddy = best
    g_al = ga[SY + ddy:SY + ddy + 16, SX + ddx:SX + ddx + 500]
    p_al = pa[SY:SY + 16, SX:SX + 500]
    print("  ALIGNED asset170-vs-golden:", round(float(np.abs(a_band - g_al).mean()), 2))
    print("  ALIGNED asset170-vs-port:  ", round(float(np.abs(a_band - p_al).mean()), 2))
    print("  ALIGNED golden-vs-port:    ", round(float(np.abs(g_al - p_al).mean()), 2))
    print("  asset170-vs-golden per-row:", [round(float(x), 1) for x in np.abs(a_band - g_al).mean(axis=1)])
    print("  asset170-vs-port per-row:  ", [round(float(x), 1) for x in np.abs(a_band - p_al).mean(axis=1)])
    print("  golden-vs-port per-row:    ", [round(float(x), 1) for x in np.abs(g_al - p_al).mean(axis=1)])
    # where does the port depart from the ASSET? per-col over the defect rows
    dcol = np.abs(a_band - p_al).mean(axis=0)
    segs = [round(float(dcol[a:a + 50].mean()), 1) for a in range(0, 500, 50)]
    print("  asset170-vs-port per-col x50:", segs)
    np.save(OUT / "jjfood-asset170-colmean.npy", dcol)


def main():
    what = sys.argv[1] if len(sys.argv) > 1 else "all"
    OUT.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="stripe-census-") as td:
        chain = Chain(td)
        if what in ("verify", "all"):
            mode_verify(chain)
        if what in ("sample", "all"):
            mode_sample(chain)
        if what in ("corpus", "all"):
            mode_corpus(chain)
        if what in ("asset", "all"):
            mode_asset(chain)


if __name__ == "__main__":
    main()
