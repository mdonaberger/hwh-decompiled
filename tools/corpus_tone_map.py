#!/usr/bin/env python3
"""Per-COLOR mapping render->golden on static runs (CorpusTone, wave 16).

The render PNG is palette-indexed (exact realized-palette RGB values); the
golden mid is the frozen sips chain of the VM capture. For each distinct
render color present in the port (count >= N, interior pixels only: all 8
neighbors same color, so sips resampling edge-mixing is excluded), measure
the mean golden RGB at those pixels. diff = golden - render.

Discriminator:
  same mapping across plays   -> global realize/chain difference (palette.rs)
  mapping differs per play    -> per-play palette (hhi op-8?)
  mapping differs per run/bg  -> per-scene palette
"""

import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import corpus_tone_table as CTT  # noqa: E402
from corpus_tone_clut import decode_clut, realize, read_res  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ISO = os.path.join(REPO, "iso_extract")
TMP = CTT.TMP
PORT = CTT.PORT
MINN = 200


def uniform_mask(color_key):
    m = np.ones_like(color_key, bool)
    m[1:, :] &= color_key[1:, :] == color_key[:-1, :]
    m[:-1, :] &= color_key[1:, :] == color_key[:-1, :]
    m[:, 1:] &= color_key[:, 1:] == color_key[:, :-1]
    m[:, :-1] &= color_key[:, 1:] == color_key[:, :-1]
    return m


import struct
import zlib

_idx_memo = {}


def png_idx(src):
    """Palette-index image of a 640x455 render PNG (ctype 3 only)."""
    if src in _idx_memo:
        return _idx_memo[src]
    with open(src, "rb") as f:
        data = f.read()
    pos, idat, ihdr = 8, bytearray(), None
    while pos < len(data):
        ln = struct.unpack_from(">I", data, pos)[0]
        typ = data[pos + 4:pos + 8]
        chunk = data[pos + 8:pos + 8 + ln]
        if typ == b"IHDR":
            ihdr = struct.unpack_from(">IIBBBBB", chunk, 0)
        elif typ == b"IDAT":
            idat += chunk
        pos += 12 + ln
    w, h, depth, ctype = ihdr[0], ihdr[1], ihdr[2], ihdr[3]
    assert (w, h) == (640, 455) and depth == 8 and ctype == 3, (w, h, depth, ctype)
    raw = zlib.decompress(bytes(idat))
    stride = w
    idx = np.zeros((h, w), np.int32)
    prev = bytearray(stride)
    p = 0
    for y in range(h):
        ft = raw[p]
        p += 1
        row = bytearray(raw[p:p + stride])
        p += stride
        if ft == 1:
            for i in range(1, stride):
                row[i] = (row[i] + row[i - 1]) & 0xFF
        elif ft == 2:
            for i in range(stride):
                row[i] = (row[i] + prev[i]) & 0xFF
        elif ft == 3:
            for i in range(stride):
                a = row[i - 1] if i >= 1 else 0
                row[i] = (row[i] + ((a + prev[i]) >> 1)) & 0xFF
        elif ft == 4:
            for i in range(stride):
                a = row[i - 1] if i >= 1 else 0
                b2 = prev[i]
                c = prev[i - 1] if i >= 1 else 0
                pa, pb, pc = abs(b2 - c), abs(a - c), abs(a + b2 - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (b2 if pb <= pc else c)
                row[i] = (row[i] + pr) & 0xFF
        idx[y] = np.frombuffer(bytes(row), np.uint8)
        prev = row
    _idx_memo[src] = idx
    return idx


def uniform_mask_idx(idx):
    m = np.ones_like(idx, bool)
    m[1:, :] &= idx[1:, :] == idx[:-1, :]
    m[:-1, :] &= idx[1:, :] == idx[:-1, :]
    m[:, 1:] &= idx[:, 1:] == idx[:, :-1]
    m[:, :-1] &= idx[:, 1:] == idx[:, :-1]
    return m


def port_rect(arrs):
    x0, y0, x1, y1 = PORT
    return [a[y0:y1, x0:x1] for a in arrs]


def measure(play_name, max_runs=8):
    play = CTT._plays[play_name]
    pal = realize(decode_clut(read_res(os.path.join(ISO, "MAIN.RF"), b"clut", 999)))
    inv = {}
    for slot in pal:
        inv.setdefault(tuple(pal[slot]), slot)
    rows = (CTT.bioclass_rows() if play_name == "bioclass"
            else CTT.read_manifest(play["manifest"]))
    rows = [r for r in rows if os.path.exists(r[0])]
    table = json.load(open(os.path.join(TMP, "tone_table_%s.json" % play_name)))
    runs = table[play_name]["runs"]
    def pair_golden(tick):
        return min(rows, key=lambda r: abs(r[1] - tick))[0]

    out = {}
    raw = decode_clut(read_res(os.path.join(ISO, "MAIN.RF"), b"clut", 999))
    for r in runs[:max_runs]:
        tick = (r["t0"] + r["t1"]) // 2
        g = pair_golden(tick)
        g250 = CTT.golden250(g, play["crop"])
        rp = CTT.best_pair(play, g250, tick)
        gm = CTT.mid_rgb_cached(g, play["crop"])
        idx = png_idx(os.path.join(play["render"], "%06d.png" % rp))
        gk = port_rect(gm)
        si = port_rect([idx])[0]
        unif = uniform_mask_idx(si)
        slots, counts = np.unique(si[unif], return_counts=True)
        ents = []
        for s, n in sorted(zip(slots, counts), key=lambda t: -t[1]):
            if n < MINN:
                break
            sel = (si == s) & unif
            gmean = [float(gk[0][sel].mean()), float(gk[1][sel].mean()),
                     float(gk[2][sel].mean())]
            rc = tuple(int(x) for x in pal[int(s)])
            ents.append(dict(slot=int(s), count=int(n),
                             realized=list(rc), raw=list(raw[int(s)]),
                             golden=[round(x, 1) for x in gmean],
                             diff=[round(gmean[0] - rc[0], 1),
                                   round(gmean[1] - rc[1], 1),
                                   round(gmean[2] - rc[2], 1)]))
        out[str(tick)] = dict(t0=r["t0"], t1=r["t1"], render_frame=rp,
                              golden=os.path.basename(str(g)), slots=ents)
        print("== %s run tick %d..%d sampled %d render %06d (%d slots)" %
              (play_name, r["t0"], r["t1"], tick, rp, len(ents)))
        for e in ents[:16]:
            print("   slot %3d n=%6d realized=%-16s raw=%-16s golden=%-18s diff=%s" %
                  (e["slot"], e["count"], e["realized"], e["raw"], e["golden"], e["diff"]))
    with open(os.path.join(TMP, "colormap_%s.json" % play_name), "w") as f:
        json.dump(out, f, indent=1)
    print("wrote colormap_%s.json" % play_name)


if __name__ == "__main__":
    measure(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 8)
