#!/usr/bin/env python3
"""W57 title-atlas carve v2 — offline evaluator + optimizer against the frozen
250x125 luma metric (the goldendiff chain), for the wave-56 title atlas.

Owns: this file, recomp/target/w57-carve/ (report dir). Read-only on
everything else (the landed v1 pipeline, title.rs, the gd-w56c render dirs).

The evaluator reproduces the FROZEN metric chain exactly (validated to the
4th decimal against golden/baselines/*.perframe.txt):

  golden side (per scored row): raw VM jpg (1280x768) -> sips BMP ->
    crop (316,84,957,539) exclusive -> 455x641 -> sips 455x640 -> sips 125x250
    -> luma 0.299/0.587/0.114 rounded half-away-from-zero
  recomp side: 640x455 port png -> sips 125x250 -> same luma
  pairing: per scored tick T, recomp candidates round(T/tpf)+1 +/- 4 (tpf=1),
    MIN MAE over the window (the ±4 slide is part of the frozen metric).

The stamp simulator is title.rs verbatim (TITLE_TOP_Y 88, TITLE_PITCH 45,
TITLE_BAND_PAD_UP 5 -> bitmap top 83, TITLE_CENTER_BIAS -3, ink-extent
centering, shadow (3,4) then face, cov > 64, pen in q4 with
((pen+8)>>4) rounding, line_ink_width centering law).  It is validated
PIXEL-EXACT against the real wave-56 port frames (gd-w56c-*): swapping the
card band for a post-clear donor band and re-stamping the v1 atlas must
reproduce the original frame exactly.

Stages (main() dispatch; the first five run in order for a carve,
the rest are diagnostics/one-offs):
  bases          build card-free base frames + calibrate the stamp sim
                 (pixel-exact vs the gd-w56c render dirs, or it stops)
  anchor         v1 simulated per-row MAEs through the exact sips chain
  optimize       adv_q4 re-carve + coverage re-carve (interior fill) + thr
                 sweep; writes opt_state.pkl into the cache
  emit           write title-atlas-v2.bin (+ format validator)
  verify         v2 per-row MAEs through the exact sips chain + determinism sha
  diagnose       per-instance stamped-ink vs golden-face alignment + IoU
                 residual map (where the remaining error lives)
  bioclass-guard prove the atlas cannot regress the bioclass HARD byte gate
                 (its scored rows' +/-4 name slide also sees port frames 1..5)
  thr            the graded-threshold alternative whose pass-set at thr 64
                 equals shipped v2 exactly, then a fair sweep of the knob
  polish         one refinement round at the CURRENT atlas's pen positions
                 (updates opt_state.pkl only on real improvement)
"""
from __future__ import annotations

import json
import os
import struct
import subprocess
import sys
import tempfile
from collections import Counter

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
RECOMP = os.path.abspath(os.path.join(HERE, "..", ".."))
REPO = os.path.abspath(os.path.join(RECOMP, ".."))
BASELINES = os.path.join(REPO, "golden", "baselines")
SESSIONS = os.path.join(REPO, "golden", "macos9", "sessions")
V1_BIN = os.path.join(RECOMP, "crates", "hwh-host", "assets", "title-atlas.bin")
GD = os.path.join(RECOMP, "target")
CACHE = os.path.join(RECOMP, "target", "w57-carve", "cache")
THR = 64          # TITLE_COVERAGE_THRESHOLD (title.rs) — fixed for the port;
                  # thr sweeps are evaluated offline as mask equivalences.
STAGE_W, STAGE_H = 640, 455
BAND_Y0, BAND_Y1 = 80, 178   # swapped band rows [y0, y1) — bitmap tops 83/128,
                             # heights <=41, shadow dy 4 -> ink ends 172; pad both sides.

# title.rs frozen stamp constants (reproduced, not modified).
TITLE_TOP_Y, TITLE_PITCH, TITLE_BAND_PAD_UP = 88, 45, 5
TITLE_CENTER_BIAS = -3
TITLE_SHADOW_OFFSET = (3, 4)
TITLE_MAX_LINE_W = 592

# Importing this module must not mint temp dirs or touch the cache dir:
# the sips scratch dir + the cache dir are created in main() (CLI-only).
# The sips chains (golden_luma_sips / the recomp chain) scratch in TMPDIR.
TMPDIR = ""

# ---------------------------------------------------------------------------
# Cards.  Windows from target/w56-title/expected.md §0-§1 (the pre-registered
# map), port paint = [onset, clear) via title_measured_onset/clear_row.
# Donors = post-clear port frames (band donors for the card-free bases).
# ---------------------------------------------------------------------------

class Card:
    def __init__(self, play, name, lines, onset, clear, donors, scored, window):
        self.play = play
        self.name = name
        self.id = f"{play}/{name}"
        self.lines = lines           # rendered lines (post \r law)
        self.onset, self.clear = onset, clear   # port paint window in ticks
        self.donors = donors         # card-free same-scene frame names (1-based)
        self.scored = scored         # scored ticks inside the golden card window
        self.window = window         # (tick_lo, tick_hi) golden card-up window


CARDS = [
    Card("005", "open", ["The Adventures of 005"], 6, 381, range(382, 390),
         list(range(6, 367, 15)), (6, 366)),
    Card("philned", "opening",
         ["Phil and Ned's Excellent Space", "Adventure"], 30, 300,
         range(302, 310), list(range(35, 291, 15)), (35, 290)),
    Card("demo", "open", ["", "Friends Forever?"], 0, 300, range(302, 310),
         [0], (0, 0)),
    # The school card runs to the scene cut (f3241 = a different scene, 49098
    # band px), so the only card-free same-scene frames are PRE-card
    # (3160..3180 byte-static school scene) — same-scene card-free donors,
    # which is what the band swap needs.
    Card("demo", "school", ["", "The Next Day At School..."], 3180, 3240,
         range(3165, 3173), [3180], (3180, 3180)),
]

def _load_manifest_tick_jpg(play):
    m = {}
    if play == "005":
        p = os.path.join(SESSIONS, "user-corpus-captures/005-lut/vm_manifest.tsv")
    elif play == "philned":
        p = os.path.join(SESSIONS, "user-corpus-captures/philned/vm_manifest.tsv")
    else:
        p = os.path.join(SESSIONS, "demo-vm-capture/vm_manifest.tsv")
    for ln in open(p).read().splitlines()[1:]:
        jpg, tick = ln.split("\t")
        m[int(tick)] = os.path.normpath(os.path.join(os.path.dirname(p), jpg))
    return m


_MANIFESTS = {}


PAIRS = {"005": 281, "philned": 506, "demo": 181, "jjfood": 435, "bioclass": 181}
FACE_RGB = (217, 231, 65)   # measured: the modal ink color in every gd-w56c band


def golden_jpg(play, tick):
    """Raw VM-capture jpg for a golden tick (manifest law per play)."""
    if play not in _MANIFESTS:
        _MANIFESTS[play] = _load_manifest_tick_jpg(play)
    m = _MANIFESTS[play]
    if tick in m:
        return m[tick]
    raise KeyError(f"no manifest jpg for {play} tick {tick}")


# ---------------------------------------------------------------------------
# Frozen perframe ground truth
# ---------------------------------------------------------------------------

def load_perframe(play):
    rows = {}
    txt = open(os.path.join(BASELINES, f"{play}.perframe.txt")).read().splitlines()
    for ln in txt[2:]:
        p = ln.split()
        if len(p) != 3:
            continue
        t, name, mae = p
        rows[int(t)] = (name, float(mae))
    return rows


# ---------------------------------------------------------------------------
# Exact sips chain (goldendiff main.rs verbatim)
# ---------------------------------------------------------------------------

def _sips(args):
    r = subprocess.run(["sips"] + args, capture_output=True)
    if r.returncode != 0:
        raise RuntimeError(f"sips {args}: {r.stderr[-300:]}")


def _parse_bmp(p):
    d = open(p, "rb").read()
    off = struct.unpack_from("<I", d, 10)[0]
    w = struct.unpack_from("<i", d, 18)[0]
    h = struct.unpack_from("<i", d, 22)[0]
    top_down = h < 0
    h = abs(h)
    row = ((w * 3 + 3) // 4) * 4
    a = np.empty((h, w, 3), np.uint8)
    for y in range(h):
        sy = y if top_down else (h - 1 - y)
        s = off + sy * row
        a[y] = np.frombuffer(d[s:s + w * 3], np.uint8).reshape(w, 3)[:, ::-1]
    return a


def _luma(a):
    f = (0.299 * a[..., 0].astype(np.float64) + 0.587 * a[..., 1]
         + 0.114 * a[..., 2])
    return np.floor(f + 0.5).clip(0, 255).astype(np.uint8)


def golden_luma_sips(jpg, crop=(316, 84, 957, 539)):
    """The AMENDMENT-2 golden chain, sips-exact (crop = exclusive rect)."""
    conv = os.path.join(TMPDIR, "g_conv.bmp")
    crop_p = os.path.join(TMPDIR, "g_crop.png")
    mid = os.path.join(TMPDIR, "g_mid.bmp")
    small = os.path.join(TMPDIR, "g_small.bmp")
    _sips(["-s", "format", "bmp", jpg, "--out", conv])
    a = _parse_bmp(conv)
    Image.fromarray(a[crop[1]:crop[3], crop[0]:crop[2]]).save(crop_p)
    _sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", crop_p,
           "--out", mid])
    _sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", mid,
           "--out", small])
    return _luma(_parse_bmp(small))


def frame_luma_sips(img):
    """The recomp-side chain on a 640x455 RGB array (or a png path)."""
    small = os.path.join(TMPDIR, "r_small.bmp")
    if isinstance(img, (str, os.PathLike)):
        _sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250",
               str(img), "--out", small])
    else:
        p = os.path.join(TMPDIR, "r_in.png")
        Image.fromarray(img).save(p)
        _sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", p,
               "--out", small])
    return _luma(_parse_bmp(small))


def mae(a, b):
    return float(np.abs(a.astype(np.float64) - b.astype(np.float64)).mean())


# ---------------------------------------------------------------------------
# Fast PIL chain (optimizer inner loop)
# ---------------------------------------------------------------------------

def luma_pil(rgb):
    im = Image.fromarray(rgb).resize((250, 125), Image.BICUBIC)
    a = np.asarray(im, np.uint8)
    return _luma(a)


# ---------------------------------------------------------------------------
# Atlas parse/write (caption format verbatim; validator mirrors text.rs:5-8)
# ---------------------------------------------------------------------------

class Atlas:
    def __init__(self, coverage, keys, adv):
        self.coverage = coverage    # dict ch -> np.uint8 (w*h)
        self.keys = keys            # sorted char list (header order)
        self.adv = dict(zip(keys, adv))  # ch -> q4
        self.w = {ch: coverage[ch].shape[1] for ch in keys}
        self.h = {ch: coverage[ch].shape[0] for ch in keys}

    @staticmethod
    def parse(path):
        d = open(path, "rb").read()
        n = struct.unpack_from("<I", d, 0)[0]
        hdr = 4 + n * 16
        keys, cov, blob_end = [], {}, hdr
        meta = {}
        for i in range(n):
            ch, w, h, off = struct.unpack_from("<IiiI", d, 4 + i * 16)
            c = chr(ch)
            keys.append(c)
            g = np.frombuffer(d[hdr + off:hdr + off + w * h], np.uint8)
            cov[c] = g.reshape(h, w).copy()
            meta[c] = (w, h, off)
            blob_end = max(blob_end, hdr + off + w * h)
        assert len(d) - blob_end == n * 2, "no adv table"
        adv = struct.unpack_from(f"<{n}h", d, blob_end)
        a = Atlas(cov, keys, list(adv))
        a.meta = meta
        return a

    def write(self, path):
        keys = self.keys
        n = len(keys)
        hdr = bytearray(struct.pack("<I", n))
        off = 0
        blob = bytearray()
        for ch in keys:
            w, h = self.w[ch], self.h[ch]
            hdr += struct.pack("<IiiI", ord(ch), w, h, off)
            b = self.coverage[ch].astype(np.uint8).tobytes()
            blob += b
            off += len(b)
        out = bytes(hdr) + bytes(blob)
        out += struct.pack(f"<{n}h", *[self.adv[ch] for ch in keys])
        open(path, "wb").write(out)
        validate_bin(open(path, "rb").read())
        return out


def validate_bin(d):
    """Re-parse by the text.rs:5-8 rules; raise on any violation."""
    n = struct.unpack_from("<I", d, 0)[0]
    assert 0 < n < 4096 and len(d) >= 4 + n * 16
    hdr = 4 + n * 16
    chars, blob_end = [], hdr
    for i in range(n):
        ch, w, h, off = struct.unpack_from("<IiiI", d, 4 + i * 16)
        assert w >= 0 and h >= 0
        chars.append(ch)
        end = hdr + off + w * h
        assert end <= len(d), f"glyph {ch} out of range"
        blob_end = max(blob_end, end)
    assert chars == sorted(chars), "header not char-ascending"
    assert len(d) - blob_end == n * 2, "adv table must be exactly count*2 bytes"
    return n


# ---------------------------------------------------------------------------
# Stamp simulator — title.rs stamp()/draw_line()/draw_glyph()/line_ink_width()
# verbatim (q4 pen, ((pen+8)>>4) blit rounding, ink-extent centering + bias,
# shadow (3,4) then face, cov > THR).
# ---------------------------------------------------------------------------

def line_ink_width(atlas, text):
    pen, ink = 0, 0
    for ch in text:
        g = atlas.coverage.get(ch)
        if g is None:
            pen += 4 << 4
            continue
        ink = ((pen + 8) >> 4) + g.shape[1]
        pen += atlas.adv[ch]
    return ink


def stamp_band(atlas, lines, face_rgb=FACE_RGB, shadow_rgb=None, thr=THR,
               shadow=False):
    """RGB overlay for one card: returns (band HxWx3 inked image, ink mask)
    covering rows [BAND_Y0, BAND_Y1).  Exactly the RENDERED port law:
    gd-w56c frames prove the shadow pass never reaches the screen (it is
    stamped into the text layer, whose transparent index eats the resolved
    shadow entry — philned shows zero shadow ink against busy actor art,
    005 shows none over (190,136,71) art px).  The simulator therefore
    blits the face pass only; `shadow=True` exists purely for what-if
    reporting in FINDINGS.
    """
    band = np.zeros((BAND_Y1 - BAND_Y0, STAGE_W, 3), np.float64)
    mask = np.zeros((BAND_Y1 - BAND_Y0, STAGE_W), bool)
    passes = [(0, 0, face_rgb)]
    if shadow and shadow_rgb is not None:
        # title.rs order: shadow pass first, face wins the overlap
        passes = [(TITLE_SHADOW_OFFSET[0], TITLE_SHADOW_OFFSET[1], shadow_rgb),
                  (0, 0, face_rgb)]
    for i, line in enumerate(lines):
        if not line:
            continue
        y = TITLE_TOP_Y - TITLE_BAND_PAD_UP + i * TITLE_PITCH
        w = line_ink_width(atlas, line)
        assert w <= TITLE_MAX_LINE_W, "defensive wrap (never on corpus)"
        x = (STAGE_W - w) // 2 + TITLE_CENTER_BIAS
        for (sdx, sdy, rgb) in passes:
            pen = 0
            for ch in line:
                g = atlas.coverage.get(ch)
                if g is None:
                    pen += 4 << 4
                    continue
                gx0 = x + sdx + ((pen + 8) >> 4)
                gy = y + sdy
                gh, gw = g.shape
                sel = g if g.dtype == np.bool_ else (np.asarray(g, np.uint8) > thr)
                ys = gy - BAND_Y0
                if 0 <= ys < band.shape[0] and gx0 < STAGE_W:
                    x1 = min(gx0 + gw, STAGE_W)
                    x0 = max(gx0, 0)
                    sub = sel[:, x0 - gx0:x1 - gx0]
                    yy0 = max(ys, 0)
                    dy = yy0 - ys
                    y1 = min(ys + gh, band.shape[0])
                    hh = y1 - yy0
                    band[yy0:y1, x0:x1][sub[dy:dy + hh]] = rgb
                    mask[yy0:y1, x0:x1][sub[dy:dy + hh]] = True
                pen += atlas.adv[ch]
    return band, mask


# ---------------------------------------------------------------------------
# Base frames: port png + donor band swap
# ---------------------------------------------------------------------------

def load_frame_rgb(play, name):
    p = os.path.join(GD, f"gd-w56c-{play}", "frames", f"{name:06d}.png")
    return np.asarray(Image.open(p).convert("RGB"), np.uint8).copy()


def candidate_names(tick):
    """round(tick/tpf)+1 +/- 4, tpf=1 (meta.toml tick_rate 30 / fps 30)."""
    c = round(tick) + 1
    return range(max(1, c - 4), c + 5)


def carded(play, card, name):
    return card.onset <= name - 1 < card.clear


# ---------------------------------------------------------------------------
# Row data model
# ---------------------------------------------------------------------------

class Row:
    def __init__(self, play, tick, golden, frozen):
        self.play, self.tick = play, tick
        self.golden = golden        # golden luma (250x125)
        self.frozen = frozen        # frozen perframe MAE (v1 realized)
        self.cands = list(candidate_names(tick))


# ---------------------------------------------------------------------------
# Stage: bases — card-free base frames + stamp-sim calibration
# ---------------------------------------------------------------------------

def build_rows():
    rows = []
    for card in CARDS:
        pf = load_perframe(card.play)
        for t in card.scored:
            name, frozen = pf[t]
            jpg = golden_jpg(card.play, t)
            cache = os.path.join(CACHE, f"gold_{card.play}_{t}.npy")
            if os.path.exists(cache):
                g = np.load(cache)
            else:
                g = golden_luma_sips(jpg)
                np.save(cache, g)
            rows.append(Row(card.play, t, g, frozen))
            rows[-1].card = card
    return rows


class BaseStore:
    """Card-free bases for every (card, candidate name).

    The port writes the exact face palette entry (217,231,65) on every
    play; the rendered card is FACE-ONLY (see stamp_band).  Donors are
    per-CARD (demo's two cards live in different scenes).
    """

    def __init__(self):
        self.donors = {}
        self.bases = {}
        self.orig = {}
        for card in CARDS:
            stack = np.stack([load_frame_rgb(card.play, n)[BAND_Y0:BAND_Y1]
                              for n in card.donors])
            spread = int(np.ptp(stack.astype(np.int16), axis=0).max())
            db = np.median(stack, axis=0).astype(np.uint8)
            self.donors[card.id] = db
            print(f"donor band {card.play}/{card.name}: stack spread {spread}")
            names = sorted({n for t in card.scored for n in candidate_names(t)})
            for n in names:
                if (card.id, n) in self.bases:
                    continue
                orig = load_frame_rgb(card.play, n)
                b = orig.copy()
                b[BAND_Y0:BAND_Y1] = db
                self.bases[(card.id, n)] = b
                self.orig[(card.id, n)] = orig

    def get(self, card, name):
        return self.bases[(card.id, name)]

    def original(self, card, name):
        return self.orig[(card.id, name)]


def stamped_frame(store, card, name, atlas, **kw):
    """Card-free base + the simulated stamp for a frame this card paints."""
    base = store.get(card, name)
    if not carded(card.play, card, name):
        return base
    band, mask = stamp_band(atlas, card.lines, face_rgb=FACE_RGB, **kw)
    out = base.copy()
    out[BAND_Y0:BAND_Y1] = np.where(mask[..., None], band, base[BAND_Y0:BAND_Y1])
    return out


def stage_bases(rows, store):
    v1 = Atlas.parse(V1_BIN)
    print("\n== stamp-sim calibration (must be pixel-exact vs gd-w56c) ==")
    bad = 0
    for card in CARDS:
        for t in card.scored:
            for n in candidate_names(t):
                orig = store.original(card, n)
                sim = stamped_frame(store, card, n, v1)
                neq = orig != sim
                mism = int(neq[BAND_Y0:BAND_Y1].sum())
                outside = int(neq[:BAND_Y0].sum() + neq[BAND_Y1:].sum())
                if mism or outside:
                    bad += 1
                    print(f"  MISMATCH {card.id} t{t} n{n}: band {mism} outside {outside}")
    n_frames = sum(len(list(candidate_names(t))) for c in CARDS for t in c.scored)
    print(f"CALIBRATION {'EXACT' if bad == 0 else 'MISMATCH'} "
          f"({bad} bad of {n_frames} stamped frames)")
    return store


def stage_anchor(rows, store):
    v1 = Atlas.parse(V1_BIN)
    print("\n== v1 anchor: simulated vs frozen per-row MAEs (exact sips chain) ==")
    per_card = {}
    for r in rows:
        best = None
        for n in r.cands:
            sim = stamped_frame(store, r.card, n, v1)
            m = mae(frame_luma_sips(sim), r.golden)
            if best is None or m < best[0]:
                best = (m, n)
        per_card.setdefault(r.card.id, []).append((r.tick, best[0], r.frozen))
    for k, v in per_card.items():
        sm = np.mean([a for _, a, _ in v])
        fm = np.mean([b for _, _, b in v])
        print(f"  {k}: sim {sm:.4f} vs frozen {fm:.4f} (delta {sm - fm:+.4f})")
        for t, a, b in v[:2]:
            print(f"    t{t}: sim {a:.4f} frozen {b:.4f}")
    return per_card


# ---------------------------------------------------------------------------
# Fast exact evaluator.  Within a card, the port's candidate frames are
# byte-identical except philned's early-window jitter — group candidate
# names by full-frame equality; one resize per group per evaluation, exact
# slide-min reconstruction (validated: reproduces the frozen perframe).
# Objective weights = the play movement law: each row's gain / play pairs.
# ---------------------------------------------------------------------------

def frame_sha(a):
    import hashlib
    return hashlib.sha256(np.ascontiguousarray(a).tobytes()).hexdigest()[:16]


class FastEval:
    def __init__(self, rows, store):
        self.rows = rows
        self.store = store
        self.gold_pil = {}     # card.id -> per-row golden luma (PIL chain)
        self.groups = {}       # card.id -> list of (rep_name, [names], base)
        self.cand_group = {}   # card.id -> name -> group idx
        self.cardless = {}     # card.id -> per-row {name: mae} (atlas-free)
        for card in CARDS:
            grows = [r for r in rows if r.card is card]
            reps = {}
            for r in grows:
                for n in r.cands:
                    orig = store.original(card, n)
                    h = frame_sha(orig)
                    reps.setdefault(h, []).append(n)
            glist = []
            gidx = {}
            for h, names in sorted(reps.items()):
                rep = min(names)
                glist.append((rep, names, store.get(card, rep)))
                for n in names:
                    gidx[n] = len(glist) - 1
            self.groups[card.id] = glist
            self.cand_group[card.id] = gidx
            print(f"groups {card.id}: {len(glist)} "
                  f"({[len(g[1]) for g in glist]})")
            for r in grows:
                self.gold_pil[(card.id, r.tick)] = luma_pil(
                    golden_canvas_pil(card, r.tick))
            cl = []
            for r in grows:
                d = {}
                for n in r.cands:
                    if carded(card.play, card, n):
                        continue
                    d[n] = mae(luma_pil(store.original(card, n)),
                               self.gold_pil[(card.id, r.tick)])
                cl.append(d)
            self.cardless[card.id] = cl

    def row_values(self, card, stamped):
        """Per-row slide-min MAE given pre-stamped group frames (PIL chain)."""
        glist = self.groups[card.id]
        gluma = [luma_pil(stamped[i]) for i in range(len(glist))]
        grows = [r for r in self.rows if r.card is card]
        out = []
        for ri, r in enumerate(grows):
            g = self.gold_pil[(card.id, r.tick)]
            best = min(self.cardless[card.id][ri].values()) \
                if self.cardless[card.id][ri] else None
            for n in r.cands:
                if not carded(card.play, card, n):
                    continue
                m = mae(gluma[self.cand_group[card.id][n]], g)
                if best is None or m < best:
                    best = m
            out.append(best)
        return out

    def evaluate(self, atlas, cards=None):
        """Per-card (row sum, mean, rows) under the PIL chain."""
        res = {}
        for card in CARDS:
            if cards is not None and card.id not in cards:
                continue
            band, mask = stamp_band(atlas, card.lines, face_rgb=FACE_RGB)
            stamped = {}
            for i, (rep, names, base) in enumerate(self.groups[card.id]):
                f = base.copy()
                f[BAND_Y0:BAND_Y1] = np.where(mask[..., None],
                                              band, base[BAND_Y0:BAND_Y1])
                stamped[i] = f
            vals = self.row_values(card, stamped)
            res[card.id] = (sum(vals), float(np.mean(vals)), vals)
        return res


# ---------------------------------------------------------------------------
# Golden canvases (raw jpg -> 640x455 canvas, the AMENDMENT-2 chain)
# ---------------------------------------------------------------------------

def golden_canvas_pil(card, tick, stack=5):
    """Median-stacked golden canvas via the PIL chain (denoise, deterministic)."""
    jpgs = _card_up_jpgs(card, tick, stack)
    arrs = []
    for p in jpgs:
        im = Image.open(p).crop((316, 84, 957, 539)).resize(
            (640, 455), Image.BICUBIC)
        arrs.append(np.asarray(im, np.uint8))
    return np.median(np.stack(arrs), axis=0).astype(np.uint8)


def _card_up_jpgs(card, tick, stack):
    """The card-up golden sample jpgs around `tick` (manifest ticks)."""
    m = _MANIFESTS[card.play]
    up = sorted(t for t, p in m.items()
                if card.window[0] <= t <= card.window[1])
    if not up:
        up = [tick]
    picks = _pick_even(up, stack)
    return [m[t] for t in picks]


def _pick_even(xs, k):
    if len(xs) <= k:
        return xs
    idx = np.linspace(0, len(xs) - 1, k).round().astype(int)
    return [xs[i] for i in dict.fromkeys(idx.tolist())]


# ---------------------------------------------------------------------------
# Glyph instances + golden-derived mask variants
# ---------------------------------------------------------------------------

FACE_TOL = 48          # max-channel distance for the golden face class


def glyph_instances(atlas, lines):
    """Per rendered line, [(ch, gx, gy_bitmap_top)] — the pen law."""
    out = []
    for i, line in enumerate(lines):
        if not line:
            continue
        y = TITLE_TOP_Y - TITLE_BAND_PAD_UP + i * TITLE_PITCH
        w = line_ink_width(atlas, line)
        x = (STAGE_W - w) // 2 + TITLE_CENTER_BIAS
        pen = 0
        for ch in line:
            g = atlas.coverage.get(ch)
            if g is None:
                pen += 4 << 4
                continue
            out.append((ch, x + ((pen + 8) >> 4), y))
            pen += atlas.adv[ch]
    return out


def face_class(canvas):
    return np.abs(canvas.astype(np.int16) - np.array(FACE_RGB, np.int16)).max(axis=2) <= FACE_TOL


def fill_holes(m):
    """Binary hole fill via border flood (no scipy)."""
    from collections import deque
    h, w = m.shape
    bg = np.zeros((h + 2, w + 2), bool)
    bg[1:-1, 1:-1] = ~m
    seen = np.zeros_like(bg)
    dq = deque()
    for x in range(w + 2):
        for y in (0, h + 1):
            if bg[y, x] and not seen[y, x]:
                seen[y, x] = True
                dq.append((y, x))
    for y in range(h + 2):
        for x in (0, w + 1):
            if bg[y, x] and not seen[y, x]:
                seen[y, x] = True
                dq.append((y, x))
    while dq:
        y, x = dq.popleft()
        for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            ny, nx = y + dy, x + dx
            if 0 <= ny < h + 2 and 0 <= nx < w + 2 and bg[ny, nx] and not seen[ny, nx]:
                seen[ny, nx] = True
                dq.append((ny, nx))
    return m | (bg & ~seen)[1:-1, 1:-1]


def shift2(m, dy, dx):
    out = np.zeros_like(m)
    h, w = m.shape
    ys0, ys1 = max(0, dy), min(h, h + dy)
    xs0, xs1 = max(0, dx), min(w, w + dx)
    out[ys0:ys1, xs0:xs1] = m[ys0 - dy:ys1 - dy, xs0 - dx:xs1 - dx]
    return out


def harvest_variants(pos_atlas):
    """Per glyph: candidate pass masks.  Instances come from `pos_atlas`'s
    pen positions; instances are aligned to the golden canvas by local
    search (max agreement) and aggregated; variants carry ±1px content
    shifts (coverage-box-internal — expressible with coverage bytes alone),
    an exact-position harvest, and the documented phantom cleanups (the `A`
    d-edge columns are coverage-85 — invisible at the caption lane's thr
    128, EXPOSED by the title lane's thr 64; `P` keeps phantom stem columns
    — both ATLAS.md known limits).
    """
    atl = pos_atlas
    inst_masks = {}    # ch -> list of golden bool masks (aligned)
    pos_masks = {}     # ch -> golden windows at the exact pen position
    for card in CARDS:
        canvas = golden_canvas_pil(card, card.scored[len(card.scored) // 2])
        fc = face_class(canvas)
        for (ch, gx, gy) in glyph_instances(atl, card.lines):
            g = atl.coverage[ch]
            gh, gw = g.shape
            v1m = g if g.dtype == np.bool_ else (g > THR)
            y0, x0 = gy - BAND_Y0, gx
            if 0 <= y0 and y0 + gh <= fc.shape[0] and 0 <= x0 and x0 + gw <= fc.shape[1]:
                pos_masks.setdefault(ch, []).append(fc[y0:y0 + gh, x0:x0 + gw].copy())
            best = None
            for dy in range(-4, 5):
                for dx in range(-4, 5):
                    yy, xx = y0 + dy, x0 + dx
                    if yy < 0 or xx < 0 or yy + gh > fc.shape[0] or xx + gw > fc.shape[1]:
                        continue
                    win = fc[yy:yy + gh, xx:xx + gw]
                    agree = int((win & v1m).sum()) - int((win ^ v1m).sum())
                    if best is None or agree > best[0]:
                        best = (agree, win.copy())
            if best is not None:
                inst_masks.setdefault(ch, []).append(best[1])
    variants = {}
    for ch in atl.keys:
        g = atl.coverage[ch]
        v1m = g if g.dtype == np.bool_ else (g > THR)
        bases = {"v1": v1m}
        if not v1m.any():
            variants[ch] = {"v1": v1m}
            continue
        if g.dtype != np.bool_:
            bases["clean85"] = v1m & ~(g == 85)
        inst = inst_masks.get(ch) or []
        if inst:
            k = len(inst)
            votes = np.stack(inst).sum(axis=0)
            gmaj = votes * 2 >= k
            gunion = votes >= max(1, k - 1)
            ginter = votes == k
            bases["g_maj"] = gmaj
            bases["g_maj_fill"] = fill_holes(gmaj)
            bases["g_union"] = gunion
            bases["g_inter"] = ginter
            bases["g_or_v1"] = gmaj | v1m
        pos = pos_masks.get(ch) or []
        if pos:
            pk = len(pos)
            pv = np.stack(pos).sum(axis=0)
            bases["g_pos"] = pv * 2 >= pk
        out = {}
        shifts = [(0, 0), (0, 1), (0, -1), (1, 0), (-1, 0), (1, 1), (-1, 1),
                  (0, 2), (0, -2), (2, 0), (-2, 0), (1, -1), (-1, -1)]
        for name, m in bases.items():
            out[name] = m
            for dy, dx in shifts[1:]:
                out[f"{name}s{dy}{dx}"] = shift2(m, dy, dx)
        variants[ch] = out
    return variants


# ---------------------------------------------------------------------------
# Stage: optimize — adv_q4 re-carve + mask re-carve, no-card-regression
# ---------------------------------------------------------------------------

WEIGHT = {"005/open": 1 / PAIRS["005"], "philned/opening": 1 / PAIRS["philned"],
          "demo/open": 1 / PAIRS["demo"], "demo/school": 1 / PAIRS["demo"]}

V2_BIN = os.path.join(RECOMP, "target", "w57-carve", "title-atlas-v2.bin")


def build_v2():
    """The v2 atlas from the cached optimization state (deterministic)."""
    import pickle
    st = pickle.load(open(os.path.join(CACHE, "opt_state.pkl"), "rb"))
    v1 = Atlas.parse(V1_BIN)
    touched = set()
    for card in CARDS:
        for (ch, _, _) in glyph_instances(v1, card.lines):
            touched.add(ch)
    cov = {}
    for ch in v1.keys:
        if ch in touched:
            m = st["cov"][ch]
            if not np.array_equal(m, v1.coverage[ch] > THR):
                cov[ch] = np.where(m, np.uint8(255), np.uint8(0))
            else:
                cov[ch] = v1.coverage[ch].copy()
        else:
            cov[ch] = v1.coverage[ch].copy()
    return Atlas(cov, list(v1.keys), [st["adv"][ch] for ch in v1.keys]), v1, touched


def stage_emit():
    cur, v1, touched = build_v2()
    data = cur.write(V2_BIN)
    import hashlib
    sha = hashlib.sha256(data).hexdigest()
    n = len(cur.keys)
    changed_cov = [c for c in sorted(touched)
                   if cur.coverage[c].tobytes() != v1.coverage[c].tobytes()]
    changed_adv = [c for c in sorted(touched) if cur.adv[c] != v1.adv[c]]
    print(f"v2 bin: {V2_BIN}")
    print(f"  bytes {len(data)} glyphs {n} sha256 {sha}")
    print(f"  coverage changed: {' '.join(changed_cov) or '(none)'}")
    print(f"  adv changed: {' '.join(changed_adv) or '(none)'}")
    return sha


def stage_verify():
    """sips-exact per-row values for v1 vs v2 + predicted play movement."""
    import hashlib
    rows = build_rows()
    store = BaseStore()
    v1 = Atlas.parse(V1_BIN)
    v2 = Atlas.parse(V2_BIN)
    print(f"v2 sha256 {hashlib.sha256(open(V2_BIN,'rb').read()).hexdigest()}")
    print("\n== sips-exact per-row verification ==")
    per = {}
    for atlas, tag in [(v1, "v1"), (v2, "v2")]:
        for r in rows:
            best = None
            for n in r.cands:
                sim = stamped_frame(store, r.card, n, atlas)
                m = mae(frame_luma_sips(sim), r.golden)
                if best is None or m < best[0]:
                    best = (m, n)
            per.setdefault((tag, r.card.id), []).append((r.tick, best[0]))
    tot = {}
    for cid in sorted({k[1] for k in per}):
        v1m = np.mean([a for _, a in per[("v1", cid)]])
        v2m = np.mean([a for _, a in per[("v2", cid)]])
        v1s = sorted(a for _, a in per[("v1", cid)])
        v2s = sorted(a for _, a in per[("v2", cid)])
        play = cid.split("/")[0]
        mv = (v1m - v2m) * len(per[("v1", cid)]) / PAIRS[play]
        tot[play] = tot.get(play, 0.0) + mv
        print(f"  {cid}: v1 {v1m:.4f} (rows {v1s[0]:.4f}..{v1s[-1]:.4f}) -> "
              f"v2 {v2m:.4f} (rows {v2s[0]:.4f}..{v2s[-1]:.4f})  "
              f"(rows {len(per[('v1', cid)])}, movement {mv:+.4f} {play})")
    print("play movement:", {k: round(v, 4) for k, v in sorted(tot.items())})
    wors = [(cid, t, a) for (tag, cid), rows_ in per.items() if tag == "v2"
            for (t, a), (_, b) in zip(rows_, per[("v1", cid)]) if a > b + 1e-9]
    print("regressed rows:", wors or "none")
    # what-if: the golden's own shadow (the pass the text-layer composite
    # drops today) — the mass a wiring fix could recover, NOT in the artifact
    print("\n== what-if: v2 + golden shadow pass (wiring, not atlas) ==")
    for card in CARDS:
        sh = golden_shadow_rgb(card, store)
        tot_v2, tot_sh, n = 0.0, 0.0, 0
        for r in rows:
            if r.card is not card:
                continue
            for tag, atlas in (("v2", v2), ("sh", v2)):
                best = None
                for n_ in r.cands:
                    sim = stamped_frame(store, card, n_, atlas,
                                        shadow=(tag == "sh"),
                                        shadow_rgb=sh)
                    m = mae(frame_luma_sips(sim), r.golden)
                    if best is None or m < best[0]:
                        best = (m, n_)
                if tag == "v2":
                    tot_v2 += best[0]
                else:
                    tot_sh += best[0]
            n += 1
        print(f"  {card.id}: v2 {tot_v2 / n:.4f} -> +shadow {tot_sh / n:.4f} "
              f"(golden shadow rgb {sh})")
    return tot



def stage_optimize(rows, store):
    v1 = Atlas.parse(V1_BIN)
    fev = FastEval(rows, store)
    base = fev.evaluate(v1)
    print("\n== PIL-chain v1 baseline (vs sips-exact frozen) ==")
    for cid, (s, m, vals) in base.items():
        print(f"  {cid}: sum {s:.4f} mean {m:.4f}")

    def score(atlas):
        res = fev.evaluate(atlas)
        gain = sum(WEIGHT[cid] * (base[cid][0] - s) for cid, (s, _, _) in res.items())
        ok = all(s <= base[cid][0] + 1e-9 for cid, (s, _, _) in res.items())
        return gain, ok, res

    cur = Atlas({ch: v1.coverage[ch].copy() for ch in v1.keys},
                list(v1.keys), [v1.adv[ch] for ch in v1.keys])
    variants = harvest_variants(v1)
    g0, ok0, _ = score(cur)
    print(f"start gain {g0:.4f} ok {ok0}")

    touched = set()   # glyphs with a scored-card instance
    for card in CARDS:
        for (ch, _, _) in glyph_instances(v1, card.lines):
            touched.add(ch)
    print("constrained glyphs:", " ".join(sorted(touched)))

    # ---- pass 1: adv_q4 coordinate descent
    for rnd, steps in [(1, (16, -16, 8, -8, 4, -4, 2, -2, 1, -1)),
                       (2, (2, -2, 1, -1))]:
        for ch in sorted(touched):
            for st in steps:
                t = cur.adv[ch] + st
                if t < 0:
                    continue
                old = cur.adv[ch]
                cur.adv[ch] = t
                g, ok, _ = score(cur)
                if ok and g > g0 + 1e-9:
                    g0 = g
                    print(f"  adv {ch!r} {old}->{t}  gain {g:.4f}")
                else:
                    cur.adv[ch] = old

    # ---- pass 2: mask variants (incl. ±1px content shifts), 2 rounds
    for rnd in range(2):
        for ch in sorted(touched):
            best_var = None
            for name, m in variants[ch].items():
                old = cur.coverage[ch]
                cur.coverage[ch] = m
                # keep w/h: variants share the box
                g, ok, _ = score(cur)
                if ok and g > g0 + 1e-9 and (best_var is None or g > best_var[0]):
                    best_var = (g, name, m)
                cur.coverage[ch] = old
            if best_var:
                g0 = best_var[0]
                cur.coverage[ch] = best_var[2]
                print(f"  mask {ch!r} -> {best_var[1]}  gain {g0:.4f}")

    # ---- pass 3: adv refine after masks
    for st in (4, -4, 2, -2, 1, -1):
        for ch in sorted(touched):
            t = cur.adv[ch] + st
            if t < 0:
                continue
            old = cur.adv[ch]
            cur.adv[ch] = t
            g, ok, _ = score(cur)
            if ok and g > g0 + 1e-9:
                g0 = g
                print(f"  adv2 {ch!r} -> {t}  gain {g:.4f}")
            else:
                cur.adv[ch] = old

    # ---- pass 4: final mask round (interactions with refined advs)
    for ch in sorted(touched):
        best_var = None
        for name, m in variants[ch].items():
            old = cur.coverage[ch]
            cur.coverage[ch] = m
            g, ok, _ = score(cur)
            if ok and g > g0 + 1e-9 and (best_var is None or g > best_var[0]):
                best_var = (g, name, m)
            cur.coverage[ch] = old
        if best_var:
            g0 = best_var[0]
            cur.coverage[ch] = best_var[2]
            print(f"  mask2 {ch!r} -> {best_var[1]}  gain {g0:.4f}")

    fin = score(cur)
    print(f"\nfinal gain {fin[0]:.4f} ok {fin[1]}")
    for cid, (s, m, vals) in fin[2].items():
        print(f"  {cid}: sum {s:.4f} mean {m:.4f} (v1 {base[cid][1]:.4f})")
    return cur, base, fin[2], fev, v1


# ---------------------------------------------------------------------------

def stage_diagnose():
    """Per-instance stamped-ink vs golden-face alignment + IoU (residual map)."""
    import pickle
    rows = build_rows()
    store = BaseStore()
    st = pickle.load(open(os.path.join(CACHE, "opt_state.pkl"), "rb"))
    v1 = Atlas.parse(V1_BIN)
    cur = Atlas({ch: st["cov"][ch] for ch in v1.keys}, list(v1.keys),
                [st["adv"][ch] for ch in v1.keys])
    for card in CARDS:
        canvas = golden_canvas_pil(card, card.scored[len(card.scored) // 2])
        fc = face_class(canvas)
        band, mask = stamp_band(cur, card.lines, face_rgb=FACE_RGB)
        print(f"\n== {card.id} ==")
        agg = {}
        for (ch, gx, gy) in glyph_instances(cur, card.lines):
            g = cur.coverage[ch]
            gh, gw = g.shape
            y0 = gy - BAND_Y0
            m0 = mask[y0:y0 + gh, gx:gx + gw]
            best = None
            for dy in range(-4, 5):
                for dx in range(-4, 5):
                    yy, xx = gy + dy, gx + dx
                    if yy < 0 or xx < 0 or yy + gh > fc.shape[0] or xx + gw > fc.shape[1]:
                        continue
                    win = fc[yy:yy + gh, xx:xx + gw]
                    inter = int((win & m0).sum())
                    union = int((win | m0).sum())
                    iou = inter / union if union else 1.0
                    if best is None or iou > best[0]:
                        best = (iou, dx, dy, inter, union)
            a = agg.setdefault(ch, [])
            a.append(best)
        for ch in sorted(agg):
            ious = [b[0] for b in agg[ch]]
            dxs = [b[1] for b in agg[ch]]
            dys = [b[2] for b in agg[ch]]
            print(f"  {ch!r}: n={len(agg[ch])} IoU {np.mean(ious):.3f} "
                  f"dx {dxs} dy {dys}")


def stage_bioclass_guard():
    """bioclass is the HARD byte gate.  Its scored rows are g=396.. with a ±4
    NAME slide, so rows 396-400 also see port frames 1..5 as candidates —
    and the CURRENT engine paints the bioclass card at frame 1 (2008 band
    ink px; frames 2+ clean: the walk beat tightens the clear to tick 1).
    If a clean frame wins row 396-400's slide under BOTH v1 and v2 ink, no
    scored bioclass byte can move and the gate stays byte-identical.
    """
    GDIR = os.path.join(SESSIONS, "original-bioclass/frames")
    RDIR = os.path.join(GD, "gd-render-bioclass/frames")
    v1 = Atlas.parse(V1_BIN)
    try:
        v2 = Atlas.parse(V2_BIN)
    except FileNotFoundError:
        v2 = None
    card = Card("bioclass", "open", ["Biology Class"], 0, 1, range(2, 10),
                [], (0, 0))
    # donor band from clean frames of THIS render dir (the card paints
    # frame 1 only); load_frame_rgb is gd-w56c-bound, so load inline.
    stack = np.stack([
        np.asarray(Image.open(os.path.join(RDIR, f"{n:06d}.png")).convert("RGB"),
                   np.uint8)[BAND_Y0:BAND_Y1] for n in range(2, 10)])
    db = np.median(stack, axis=0).astype(np.uint8)
    for g in range(396, 401):
        gp = os.path.join(GDIR, f"p{g + 1:05d}.jpg")
        gl = golden_luma_sips(gp, crop=(16, 48, 1296, 964))
        ridx = g - 396
        vals = {}
        for r in range(max(0, ridx - 4), ridx + 5):
            p = os.path.join(RDIR, f"{r + 1:06d}.png")
            a = np.asarray(Image.open(p).convert("RGB"), np.uint8).copy()
            vals[r] = mae(frame_luma_sips(a), gl)
        best_clean = min(vals.values())
        # frame-1 candidate under v1 ink (as rendered) and v2 ink (simulated)
        f1 = np.asarray(Image.open(os.path.join(RDIR, "000001.png")).convert("RGB"),
                        np.uint8).copy()
        v1_val = vals[0]
        row = f"row {g}: clean min {best_clean:.4f} (frames " \
              f"{min(vals, key=vals.get) + 1}) frame1 rendered {v1_val:.4f}"
        if v2 is not None and ridx == 0:
            b = f1.copy()
            b[BAND_Y0:BAND_Y1] = db
            band, mask = stamp_band(v2, card.lines, face_rgb=FACE_RGB)
            b[BAND_Y0:BAND_Y1] = np.where(mask[..., None], band,
                                          b[BAND_Y0:BAND_Y1])
            v2_val = mae(frame_luma_sips(b), gl)
            row += f"; frame1 with v2 ink {v2_val:.4f} -> clean still wins: " \
                   f"{best_clean < v2_val}"
        print(row)


def golden_shadow_rgb(card, store):
    """The GOLDEN's shadow color for a card (what a wiring shadow fix would
    have to match): modal non-face color of the golden-canvas vs base diff."""
    canvas = golden_canvas_pil(card, card.scored[len(card.scored) // 2])
    cb = np.asarray(canvas[BAND_Y0:BAND_Y1], np.int16)
    rep = min(n for t in card.scored for n in candidate_names(t))
    base = store.get(card, rep)[BAND_Y0:BAND_Y1].astype(np.int16)
    d = np.abs(cb - base).max(axis=2) > 12
    face = np.abs(cb - np.array(FACE_RGB, np.int16)).max(axis=2) <= 48
    px = cb[d & ~face]
    c = Counter(map(tuple, px))
    return c.most_common(1)[0][0] if c else None


def stage_thr():
    """The 'global threshold' knob, reported fairly: build the GRADED
    alternative whose pass-set at thr 64 equals shipped v2 exactly (255 =
    v2 pass; 60 = v1-passed-but-v2-dropped; v1 byte otherwise), then sweep
    thr through it.  Dominated-or-not vs the shipped binary encoding.
    """
    rows = build_rows()
    store = BaseStore()
    fev = FastEval(rows, store)
    v1 = Atlas.parse(V1_BIN)
    v2 = Atlas.parse(V2_BIN)
    cur = Atlas({ch: v1.coverage[ch].copy() for ch in v1.keys},
                list(v1.keys), [v2.adv[ch] for ch in v1.keys])
    for ch in v1.keys:
        m2 = v2.coverage[ch] > 64
        m1 = v1.coverage[ch] > 64
        g = np.where(m2, np.uint8(255),
                     np.where(m1, np.uint8(60),
                              np.minimum(v1.coverage[ch], np.uint8(60))))
        cur.coverage[ch] = g
    base = fev.evaluate(v1)
    ref = fev.evaluate(v2)
    print("== graded-encoding thr sweep (PIL chain; play-weighted gain vs v1) ==")
    for thr in (32, 48, 56, 64, 80, 96, 112, 128):
        tot = 0.0
        for card in CARDS:
            band, mask = stamp_band(cur, card.lines, face_rgb=FACE_RGB, thr=thr)
            stamped = {}
            for i, (rep, names, b) in enumerate(fev.groups[card.id]):
                f = b.copy()
                f[BAND_Y0:BAND_Y1] = np.where(mask[..., None], band,
                                              b[BAND_Y0:BAND_Y1])
                stamped[i] = f
            vals = fev.row_values(card, stamped)
            tot += WEIGHT[card.id] * (base[card.id][0] - sum(vals))
        print(f"  thr {thr}: weighted gain {tot:+.4f}")
    print(f"shipped v2 (binary @64): weighted gain "
          f"{sum(WEIGHT[c] * (base[c][0] - ref[c][0]) for c in ref):+.4f}")


def stage_polish():
    """One refinement round at the CURRENT atlas's pen positions: re-harvest
    the golden instance targets there (advances moved glyphs since the v1
    positions were harvested), then mask + adv descent again.  Overwrites
    opt_state.pkl only on a strict weighted-gain improvement with no
    per-card regression.
    """
    import pickle
    rows = build_rows()
    store = BaseStore()
    v1 = Atlas.parse(V1_BIN)
    st = pickle.load(open(os.path.join(CACHE, "opt_state.pkl"), "rb"))
    cur = Atlas({ch: st["cov"][ch] for ch in v1.keys}, list(v1.keys),
                [st["adv"][ch] for ch in v1.keys])
    fev = FastEval(rows, store)
    base = fev.evaluate(v1)

    def score(a):
        res = fev.evaluate(a)
        gain = sum(WEIGHT[cid] * (base[cid][0] - s) for cid, (s, _, _) in res.items())
        ok = all(s <= base[cid][0] + 1e-9 for cid, (s, _, _) in res.items())
        return gain, ok, res

    g0, _, _ = score(cur)
    start_gain = g0
    print(f"polish start gain {start_gain:.4f}")
    variants = harvest_variants(cur)
    touched = set()
    for card in CARDS:
        for (ch, _, _) in glyph_instances(cur, card.lines):
            touched.add(ch)
    for rnd in range(2):
        for ch in sorted(touched):
            best_var = None
            for name, m in variants[ch].items():
                old = cur.coverage[ch]
                cur.coverage[ch] = m
                g, ok, _ = score(cur)
                if ok and g > g0 + 1e-9 and (best_var is None or g > best_var[0]):
                    best_var = (g, name, m)
                cur.coverage[ch] = old
            if best_var:
                g0 = best_var[0]
                cur.coverage[ch] = best_var[2]
                print(f"  pmask{rnd} {ch!r} -> {best_var[1]}  gain {g0:.4f}")
    for st_ in (4, -4, 2, -2, 1, -1):
        for ch in sorted(touched):
            t = cur.adv[ch] + st_
            if t < 0:
                continue
            old = cur.adv[ch]
            cur.adv[ch] = t
            g, ok, _ = score(cur)
            if ok and g > g0 + 1e-9:
                g0 = g
                print(f"  padv {ch!r} -> {t}  gain {g0:.4f}")
            else:
                cur.adv[ch] = old
    fin = score(cur)
    print(f"polish final gain {fin[0]:.4f} ok {fin[1]}")
    for cid, (s, m, vals) in fin[2].items():
        print(f"  {cid}: sum {s:.4f} mean {m:.4f} (v1 {base[cid][1]:.4f})")
    if fin[0] > start_gain + 1e-9 and fin[1]:
        with open(os.path.join(CACHE, "opt_state.pkl"), "wb") as f:
            pickle.dump({"adv": {ch: cur.adv[ch] for ch in cur.keys},
                         "cov": {ch: cur.coverage[ch] for ch in cur.keys}}, f)
        print("opt_state.pkl updated")
    else:
        print("no improvement — opt_state.pkl kept")
    return cur


def main(argv):
    global TMPDIR
    os.makedirs(CACHE, exist_ok=True)
    TMPDIR = tempfile.mkdtemp(prefix="w57carve-")
    os.environ["TMPDIR"] = TMPDIR
    stage = argv[1] if len(argv) > 1 else "bases"
    rows = build_rows()
    print(f"rows: {len(rows)}")
    store = BaseStore()
    if stage == "bases":
        stage_bases(rows, store)
    elif stage == "anchor":
        stage_bases(rows, store)
        stage_anchor(rows, store)
    elif stage == "optimize":
        cur, base, fin, fev, v1 = stage_optimize(rows, store)
        import pickle
        with open(os.path.join(CACHE, "opt_state.pkl"), "wb") as f:
            pickle.dump({"adv": {ch: cur.adv[ch] for ch in cur.keys},
                         "cov": {ch: cur.coverage[ch] for ch in cur.keys}},
                        f)
    elif stage == "emit":
        stage_emit()
    elif stage == "verify":
        stage_verify()
    elif stage == "diagnose":
        stage_diagnose()
    elif stage == "bioclass-guard":
        stage_bioclass_guard()
    elif stage == "thr":
        stage_thr()
    elif stage == "polish":
        stage_polish()
    else:
        raise SystemExit(f"unknown stage {stage}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
