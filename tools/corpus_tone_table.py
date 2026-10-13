#!/usr/bin/env python3
"""corpus PORT TONE TABLE (CorpusTone, wave 16): (render - golden) mean R/G/B
per static run, port region only, for all five golden plays.

QUESTION (ticket): is the corpus port tone/chroma residual
  (a) a per-SCENE palette difference (per-scene CLUT realization),
  (b) a per-PLAY palette, or
  (c) capture-chain tone (QEMU screendump+JPG gamma vs h264 recording)?

METHOD
  census  : golden-side self-MAE timeline over each play's manifest rows
            (PIL bilinear small-luma, census-only), static predicate
            self_mae <= THR, runs >= 3 rows spanning >= 30 ticks.
  measure : FROZEN chain per static-run frame -- sips conv->bmp, crop
            (corpus/demo 316,84,957,539; bioclass 16,48,1296,964), sips
            455x640 mid, display-RGB planes; render side = the render PNGs
            (640x455) decoded directly. Regions (640x455 canvas):
            PORT = (69,21)-(571,273)  [primary, "port only"]
            WELL = (70,271)-(570,450) [caption band, secondary]
  pair    : tick -> render frame = best luma pair of round(tick)+1 +/-4
            (frozen golden250 + recomp 250x125 sips chains, memoized).
  curve   : pooled static port pixels per play, 16 golden-luma bins ->
            mean (render - golden) per bin (luma + R/G/B); linear fit
            render = a*golden + b; gamma fit on bin centers.

Chain groups: qemu-jpg = {jjfood, philned, 005, demo}; h264 = {bioclass}.
Backdrop timeline per play from the render's events.jsonl (shot/bg lines);
classroom Im08 600 appears in BOTH demo (qemu) and bioclass (h264) -- the
chain-vs-palette discriminator with backdrop controlled.

Inputs (read-only): capture dirs + scene8/005-para15 renders + perframe.
Scratch: recomp/target/tone16/. No Rust touched.
"""

import json
import os
import re
import struct
import subprocess
import sys
import zlib

import numpy as np
from PIL import Image

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SESS = os.path.join(REPO, "golden/macos9/sessions")
CAP = os.path.join(SESS, "user-corpus-captures")
T8 = os.path.join(REPO, "recomp/target/scene8")
TMP = os.path.join(REPO, "recomp/target/tone16")
os.makedirs(TMP, exist_ok=True)

CROP_QEMU = (316, 84, 957, 539)   # wave-9 content-rect law (demo + corpus)
CROP_BIO = (16, 48, 1296, 964)    # bioclass frozen whole-window crop
MW, MH = 640, 455
PORT = (69, 21, 571, 273)         # stage viewport (x0, y0, x1, y1) display
WELL = (70, 271, 570, 450)        # caption band below the port
INK_RECT = (20, 300, 620, 340)    # caption ink probe (cols, rows)

BI0_START = 396                   # bioclass --start: golden[396] <-> render 000001

_plays = {
    "jjfood": dict(
        gdir=os.path.join(CAP, "jjfood/frames"),
        manifest=os.path.join(CAP, "jjfood/vm_manifest.tsv"),
        render=os.path.join(T8, "jjfood-post/frames"),
        crop=CROP_QEMU, chain="qemu-jpg", thr=2.5),
    "philned": dict(
        gdir=os.path.join(CAP, "philned"),
        manifest=os.path.join(CAP, "philned/vm_manifest.tsv"),
        render=os.path.join(T8, "philned-post/frames"),
        crop=CROP_QEMU, chain="qemu-jpg", thr=2.5),
    "005": dict(
        gdir=os.path.join(CAP, "005/frames"),
        manifest=os.path.join(CAP, "005-lut/vm_manifest.tsv"),
        render=os.path.join(REPO, "recomp/target/005-para15/render-current/frames"),
        crop=CROP_QEMU, chain="qemu-jpg", thr=2.5),
    "demo": dict(
        gdir=os.path.join(SESS, "demo-vm-capture/frames"),
        manifest=os.path.join(SESS, "demo-vm-capture/vm_manifest.tsv"),
        render=os.path.join(T8, "demo-post/frames"),
        crop=CROP_QEMU, chain="qemu-jpg", thr=2.5),
    "bioclass": dict(
        gdir=os.path.join(SESS, "original-bioclass/frames"),
        manifest=None, render=os.path.join(T8, "bioclass-post/frames"),
        crop=CROP_BIO, chain="h264", thr=None),  # thr from quartiles
}
# backdrop labels (Im08 family -> scene name; scne_decode.py inventory)
BG_NAME = {600: "classroom", 380: "living", 350: "bath", 360: "arcade",
           440: "school", 170: "cafeteria", 110: "spaceship", 370: "planet370",
           0: "gray-fill", -1: "none"}

_seq = [0]
_FMT_EXT = {"bmp": ".bmp"}


def sips(args):
    _seq[0] += 1
    out = os.path.join(TMP, "s%05d_%d.bmp" % (_seq[0], os.getpid()))
    r = subprocess.run(["sips"] + args + ["--out", out], capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(out):
        raise RuntimeError("sips failed: %s\n%s%s" % (args, r.stdout, r.stderr))
    return out


def bmp_info(data):
    if len(data) < 54 or data[0:2] != b"BM":
        return None
    offset = struct.unpack_from("<I", data, 10)[0]
    width = struct.unpack_from("<i", data, 18)[0]
    height = struct.unpack_from("<i", data, 22)[0]
    bpp = struct.unpack_from("<H", data, 28)[0]
    if bpp != 24 or width <= 0 or height == 0:
        return None
    return offset, width, abs(height), height < 0, (width * 3 + 3) & ~3


def crop_bmp_bytes(data, rect):
    """Exact port of goldendiff crop_bmp_bytes (orientation-preserving)."""
    offset, width, height, top_down, row_size = bmp_info(data)
    x0, y0, x1, y1 = rect
    assert x0 < x1 and y0 < y1 and x1 <= width and y1 <= height
    cw, ch = x1 - x0, y1 - y0
    rs = (cw * 3 + 3) & ~3
    image_size = rs * ch
    out = bytearray()
    out += b"BM"
    out += struct.pack("<I", 54 + image_size)
    out += struct.pack("<I", 0)
    out += struct.pack("<I", 54)
    out += struct.pack("<I", 40)
    out += struct.pack("<i", cw)
    out += struct.pack("<i", -ch if top_down else ch)
    out += struct.pack("<HH", 1, 24)
    out += struct.pack("<I", 0)
    out += struct.pack("<I", image_size)
    out += struct.pack("<ii", 2835, 2835)
    out += struct.pack("<II", 0, 0)
    band = y0 if top_down else height - y1
    for k in range(ch):
        src = offset + (band + k) * row_size + x0 * 3
        out += data[src:src + cw * 3]
        out += b"\0" * (rs - cw * 3)
    return bytes(out)


def parse_bmp_rgb(data):
    """RGB planes of a BMP, display orientation (frozen parser flips)."""
    off, w, h, _neg, pad = bmp_info(data)
    stride = (w * 3 + 3) & ~3
    r = np.zeros((h, w), np.float64)
    g = np.zeros((h, w), np.float64)
    b = np.zeros((h, w), np.float64)
    for yy in range(h):
        row = data[off + yy * stride: off + yy * stride + w * 3]
        arr = np.frombuffer(row, np.uint8).reshape(w, 3)
        r[h - 1 - yy] = arr[:, 2]
        g[h - 1 - yy] = arr[:, 1]
        b[h - 1 - yy] = arr[:, 0]
    return r[::-1], g[::-1], b[::-1]  # display orientation


_gmemo = {}


def mid_rgb_cached(src, crop):
    """Frozen golden chain, memoized per source path."""
    if src not in _gmemo:
        _gmemo[src] = golden_mid_rgb(src, crop)
    return _gmemo[src]


_pmemo = {}


def png_rgb_cached(src):
    if src not in _pmemo:
        _pmemo[src] = png_rgb(src)
    return _pmemo[src]


def golden_mid_rgb(src, crop):
    """FROZEN golden chain to a 640x455 display-RGB mid (crop parameterized)."""
    conv = sips(["-s", "format", "bmp", src])
    with open(conv, "rb") as f:
        data = f.read()
    os.remove(conv)
    cropped = os.path.join(TMP, "c%05d_%d_crop.bmp" % (_seq[0], os.getpid()))
    with open(cropped, "wb") as f:
        f.write(crop_bmp_bytes(data, crop))
    mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", cropped])
    with open(mid, "rb") as f:
        mdata = f.read()
    os.remove(cropped)
    os.remove(mid)
    return parse_bmp_rgb(mdata)


def png_rgb(src):
    """RGB planes of a 640x455 render PNG (display orientation)."""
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
    assert (w, h) == (MW, MH) and depth == 8 and interlace == 0, (w, h, depth, ctype)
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


def small_luma(path, crop):
    """Census-only small luma (PIL bilinear one-step; NOT the frozen chain)."""
    im = Image.open(path).convert("RGB").crop(crop).resize((250, 125), Image.BILINEAR)
    a = np.asarray(im, np.float64)
    return 0.299 * a[:, :, 0] + 0.587 * a[:, :, 1] + 0.114 * a[:, :, 2]


def frozen_small(src, crop):
    """FROZEN 250x125 quantized luma (sips chain, crop parameterized)."""
    conv = sips(["-s", "format", "bmp", src])
    with open(conv, "rb") as f:
        data = f.read()
    os.remove(conv)
    cropped = os.path.join(TMP, "c%05d_%d_crop.bmp" % (_seq[0], os.getpid()))
    with open(cropped, "wb") as f:
        f.write(crop_bmp_bytes(data, crop))
    mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", cropped])
    small = sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", mid])
    with open(small, "rb") as f:
        sdata = f.read()
    for pth in (cropped, mid, small):
        os.remove(pth)
    off, w, h, _neg, pad = bmp_info(sdata)
    stride = (w * 3 + 3) & ~3
    luma = np.zeros((h, w), np.float64)
    for yy in range(h):
        row = sdata[off + yy * stride: off + yy * stride + w * 3]
        arr = np.frombuffer(row, np.uint8).reshape(w, 3).astype(np.float64)
        luma[h - 1 - yy] = 0.299 * arr[:, 2] + 0.587 * arr[:, 1] + 0.114 * arr[:, 0]
    return np.floor(luma + 0.5)


def read_manifest(path):
    rows = []
    base = os.path.dirname(path)
    with open(path) as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("jpg_path"):
                continue
            p, t = line.split("\t")
            rows.append((os.path.normpath(os.path.join(base, p)), int(t)))
    return rows


def bioclass_rows():
    d = _plays["bioclass"]["gdir"]
    fs = sorted(f for f in os.listdir(d) if f.startswith("p") and f.endswith(".jpg"))
    rows = []
    for i in range(BI0_START, len(fs)):
        rows.append((os.path.join(d, fs[i]), i - BI0_START))  # tick = idx-396
    return rows


def render_frames(render_dir):
    fs = os.listdir(render_dir)
    return len([f for f in fs if f.endswith(".png")])


_recomp_memo = {}


def recomp_small(render_dir, n):
    """FROZEN recomp-side 250x125 (dfa.recomp_chain semantics: single sips
    resample, no crop) -> quantized luma, memoized."""
    key = (render_dir, n)
    if key not in _recomp_memo:
        small = sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250",
                      os.path.join(render_dir, "%06d.png" % n)])
        with open(small, "rb") as f:
            sdata = f.read()
        os.remove(small)
        off, w, h, _neg, pad = bmp_info(sdata)
        stride = (w * 3 + 3) & ~3
        luma = np.zeros((h, w), np.float64)
        for yy in range(h):
            row = sdata[off + yy * stride: off + yy * stride + w * 3]
            arr = np.frombuffer(row, np.uint8).reshape(w, 3).astype(np.float64)
            luma[h - 1 - yy] = 0.299 * arr[:, 2] + 0.587 * arr[:, 1] + 0.114 * arr[:, 0]
        _recomp_memo[key] = np.floor(luma + 0.5)
    return _recomp_memo[key]


_golden250_memo = {}


def golden250(path, crop):
    if path not in _golden250_memo:
        _golden250_memo[path] = frozen_small(path, crop)
    return _golden250_memo[path]


def best_pair(play, g250, tick):
    rdir = play["render"]
    nmax = render_frames(rdir)
    base = min(max(round(tick / 1.0) + 1, 1), nmax)
    lo, hi = max(base - 4, 1), min(base + 4, nmax)
    best = None
    for n in range(lo, hi + 1):
        v = float(np.abs(recomp_small(rdir, n).astype(np.int16)
                         - g250.astype(np.int16)).mean())
        if best is None or v < best[0]:
            best = (v, n)
    return best[1]


def region_mean(planes, rect):
    x0, y0, x1, y1 = rect
    return [float(p[y0:y1, x0:x1].mean()) for p in planes]


def ink_count(planes):
    x0, y0, x1, y1 = INK_RECT
    lum = 0.299 * planes[0] + 0.587 * planes[1] + 0.114 * planes[2]
    return int((lum[y0:y1, x0:x1] > 140).sum())


def runs_of(rows, pred):
    runs = []
    on, a = False, None
    for i, r in enumerate(rows):
        if pred(r):
            if not on:
                on, a = True, i
        elif on:
            on = False
            runs.append((True, a, i - 1, rows[a:i]))
    if on:
        runs.append((True, a, len(rows) - 1, rows[a:]))
    return runs


def events_timeline(render_dir):
    """tick -> bg Im08 family, from the render's events.jsonl."""
    cuts = [(0, None)]
    ev = os.path.join(os.path.dirname(os.path.abspath(render_dir)), "events.jsonl")
    with open(ev) as f:
        for line in f:
            try:
                d = json.loads(line)
            except Exception:
                continue
            if d.get("event") not in ("bg", "shot", "opening"):
                continue
            m = re.search(r"Im08 (\d+)", d.get("msg", ""))
            if m:
                cuts.append((int(d["tick"]), int(m.group(1))))
            elif "cleared" in d.get("msg", ""):
                cuts.append((int(d["tick"]), 0))  # stage cleared -> fill
    cuts.sort(key=lambda c: c[0])
    return cuts


def bg_at(cuts, tick):
    bg = cuts[0][1]
    for t, b in cuts:
        if t <= tick:
            bg = b
        else:
            break
    return bg if bg is not None else -1


def luma_of(rgb):
    r, g, b = rgb
    return 0.299 * r + 0.587 * g + 0.114 * b


def fit_curve(gv, rv):
    """Linear fit rv = a*gv + b + gamma fit on pooled static pixels."""
    a, b = np.polyfit(gv, rv, 1)
    # gamma: rv = 255*(gv/255)^gam  ->  log(rv/255) = gam*log(gv/255)
    m = (gv > 8) & (gv < 250)
    gam = float("nan")
    if m.sum() > 100:
        gam = float(np.polyfit(np.log(gv[m] / 255.0), np.log(rv[m] / 255.0), 1)[0])
    return float(a), float(b), gam


def main():
    only = sys.argv[1:] or list(_plays)
    report = {}
    curves = {}
    for name in only:
        play = _plays[name]
        crop = play["crop"]
        rows = bioclass_rows() if name == "bioclass" else read_manifest(play["manifest"])
        nmax = render_frames(play["render"])
        rows = [r for r in rows if os.path.exists(r[0])]
        print("== %s: %d manifest rows, render frames %d, thr %s" %
              (name, len(rows), nmax, play["thr"]))

        # --- census (PIL small luma, golden self-MAE) ---
        cens = []
        for path, tick in rows:
            cens.append({"path": path, "tick": tick,
                         "l": small_luma(path, crop)})
        cens.sort(key=lambda r: r["tick"])
        selfs = []
        for i, r in enumerate(cens):
            if i and r["tick"] - cens[i - 1]["tick"] <= 30:
                r["self"] = float(np.abs(r["l"] - cens[i - 1]["l"]).mean())
                selfs.append(r["self"])
            else:
                r["self"] = None
        v = np.array(sorted(x for x in selfs if x is not None))
        q = np.percentile(v, [10, 25, 50, 75]) if len(v) else [0, 0, 0, 0]
        thr = play["thr"]
        if thr is None:
            thr = float(np.clip(q[0] * 1.5, 1.0, 4.0))
            play["thr"] = thr
        print("   self-MAE n=%d q10/25/50/75 = %.2f/%.2f/%.2f/%.2f -> thr %.2f"
              % (len(v), q[0], q[1], q[2], q[3], thr))
        sruns = [rs for _on, _a, _b, rs in runs_of(
            cens, lambda r: r["self"] is not None and r["self"] <= thr)
            if _on and len(rs) >= 3 and (rs[-1]["tick"] - rs[0]["tick"]) >= 30]
        print("   static runs: %d" % len(sruns))

        cuts = events_timeline(play["render"])

        # --- measurement (frozen chain, static-run rows only) ---
        table = []
        pool_g, pool_r = [], []
        for rs in sruns:
            ticks, pairs, gms = [], [], []
            for r in rs:
                n = best_pair(play, golden250(r["path"], crop), r["tick"])
                pairs.append(n)
                gms.append(mid_rgb_cached(r["path"], crop))
                ticks.append(r["tick"])
            rframe_cache = {}
            for n in sorted(set(pairs)):
                rm = png_rgb_cached(os.path.join(play["render"], "%06d.png" % n))
                rframe_cache[n] = (region_mean(rm, PORT), region_mean(rm, WELL),
                                   ink_count(rm))
            # render mean over the run's paired frames (repeat per tick)
            rp = [rframe_cache[n] for n in pairs]
            gport = np.mean([region_mean(gm, PORT) for gm in gms], axis=0)
            gwell = np.mean([region_mean(gm, WELL) for gm in gms], axis=0)
            rport = np.mean([x[0] for x in rp], axis=0)
            rwell = np.mean([x[1] for x in rp], axis=0)
            rink = float(np.mean([x[2] for x in rp]))
            bg = bg_at(cuts, int(np.mean(ticks)))
            # gray-fill tagging: flat golden port?
            sl = (slice(PORT[1], PORT[3]), slice(PORT[0], PORT[2]))
            gl0 = 0.299 * gms[0][0][sl] + 0.587 * gms[0][1][sl] + 0.114 * gms[0][2][sl]
            flat = float(gl0.std())
            lbl = BG_NAME.get(bg, "im08_%d" % bg if bg else "gray-fill")
            if flat < 2.0:
                lbl = "gray-fill"
            row = dict(t0=rs[0]["tick"], t1=rs[-1]["tick"], n=len(rs),
                       bg=bg, backdrop=lbl, golden_flat_std=round(flat, 2),
                       port_g=[round(x, 2) for x in gport],
                       port_r=[round(x, 2) for x in rport],
                       port_d=[round(float(d), 2) for d in (rport - gport)],
                       well_g=[round(x, 2) for x in gwell],
                       well_d=[round(float(d), 2) for d in (rwell - gwell)],
                       ink=round(rink, 1))
            table.append(row)
            print("   ticks %5d..%5d n=%2d bg=%-12s port_d RGB=%s luma %+.2f well_d RGB=%s"
                  % (row["t0"], row["t1"], row["n"], lbl,
                     row["port_d"], luma_of(row["port_d"]), row["well_d"]))
            # pooled transfer-curve pixels (subsample)
            for gm, n in zip(gms, pairs):
                rm = png_rgb_cached(os.path.join(play["render"], "%06d.png" % n))
                gl3 = np.stack([p[sl][::6, ::6] for p in gm])
                rl3 = np.stack([p[sl][::6, ::6] for p in rm])
                pool_g.append(gl3)
                pool_r.append(rl3)
        if pool_g:
            G = np.concatenate([p.reshape(3, -1).T for p in pool_g])
            R = np.concatenate([p.reshape(3, -1).T for p in pool_r])
            gl = 0.299 * G[:, 0] + 0.587 * G[:, 1] + 0.114 * G[:, 2]
            rl = 0.299 * R[:, 0] + 0.587 * R[:, 1] + 0.114 * R[:, 2]
            bins = np.clip((gl // 16).astype(int), 0, 15)
            curve = []
            for k in range(16):
                m = bins == k
                if m.sum() >= 30:
                    curve.append(dict(bin=k, n=int(m.sum()),
                                      g=float(gl[m].mean()),
                                      d_luma=float((rl[m] - gl[m]).mean()),
                                      d_r=float((R[m, 0] - G[m, 0]).mean()),
                                      d_g=float((R[m, 1] - G[m, 1]).mean()),
                                      d_b=float((R[m, 2] - G[m, 2]).mean())))
            a, bb, gam = fit_curve(gl, rl)
            curves[name] = dict(bins=curve, lin_a=round(a, 4), lin_b=round(bb, 2),
                                gamma=round(gam, 4) if gam == gam else None,
                                n=int(len(gl)))
            print("   curve: lin a=%.4f b=%.2f gamma=%s n=%d" %
                  (a, bb, curves[name]["gamma"], len(gl)))
            for c in curve:
                print("     bin %2d g=%6.1f n=%6d  d_luma %+6.2f  dRGB %+6.2f %+6.2f %+6.2f"
                      % (c["bin"], c["g"], c["n"], c["d_luma"], c["d_r"], c["d_g"], c["d_b"]))
        report[name] = dict(chain=play["chain"], thr=play["thr"], runs=table,
                            curve=curves.get(name))

    out = os.path.join(TMP, "tone_table_%s.json" % ("all" if len(only) > 1 else only[0]))
    with open(out, "w") as f:
        json.dump(report, f, indent=1)
    print("\nJSON: %s" % out)


if __name__ == "__main__":
    main()
