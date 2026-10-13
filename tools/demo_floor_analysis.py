#!/usr/bin/env python3
"""demo capture-chain floor decomposition (wave 8, DemoFloor lane).

Measures the demo metric chain's floor terms in frozen-chain units.

Frozen chain (byte-matches recomp/tools/goldendiff/src/main.rs):
    sips -> full-size BMP, in-memory crop 310,60,962,548 (652x488),
    sips --resampleHeightWidth 455 640,
    sips --resampleHeightWidth 125 250,
    BT.601 luma (0.299R+0.587G+0.114B, unconditional bottom-up row flip),
    METRIC LAW: luma vectors are ALWAYS u8-rounded before MAE
    (goldendifd cached_luma returns Vec<u8>; Rust f64::round).

Every sips invocation copies goldendiff's exact argument order, so numbers
here are directly comparable to golden/baselines/demo.perframe.txt.

Read-only inputs:
  golden/macos9/sessions/demo-vm-capture   (VM frames + vm_manifest.tsv)
  golden/macos9/sessions/recomp-demo-hhi-lut/frames (640x455 render PNGs)
  golden/baselines/demo.perframe.txt       (frozen baseline rows)
Scratch output: recomp/target/demo-floor/ (gitignored).
"""

import math
import os
import struct
import subprocess
import sys
from itertools import combinations

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
VM = os.path.join(REPO, "golden/macos9/sessions/demo-vm-capture")
RECOMP = os.path.join(REPO, "golden/macos9/sessions/recomp-demo-hhi-lut/frames")
PERFRAME = os.path.join(REPO, "golden/baselines/demo.perframe.txt")
TMP = os.path.join(REPO, "recomp/target/demo-floor")
os.makedirs(TMP, exist_ok=True)

CROP = (310, 60, 962, 548)  # x0,y0,x1,y1 exclusive -- frozen --crop-golden
W, H = 250, 125
MW, MH = 640, 455

_seq = [0]



_FMT_EXT = {"bmp": ".bmp", "jpeg": ".jpg", "jpg": ".jpg", "png": ".png", "tiff": ".tif"}


def sips(args):
    _seq[0] += 1
    fmt = None
    for i, a in enumerate(args):
        if a == "-s" and i + 2 < len(args) and args[i + 1] == "format":
            fmt = args[i + 2].lower()
    ext = _FMT_EXT.get(fmt, ".out")
    out = os.path.join(TMP, "s%04d%s" % (_seq[0], ext))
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


def parse_bmp_bytes(data):
    """Exact port of goldendiff parse_bmp_bytes (UNCONDITIONAL bottom-up
    flip, BGR). sips writes top-down BMPs; the frozen parser flips them."""
    offset, width, height, _td, row_size = bmp_info(data)
    luma = [0.0] * (width * height)
    for y in range(height):
        src_y = height - 1 - y
        start = offset + src_y * row_size
        row = data[start:start + width * 3]
        base = y * width
        for x in range(width):
            b = row[x * 3]
            g = row[x * 3 + 1]
            r = row[x * 3 + 2]
            luma[base + x] = 0.299 * r + 0.587 * g + 0.114 * b
    return luma


def read_bmp(p):
    with open(p, "rb") as f:
        return f.read()


def quant8(v):
    """goldendiff metric law (cached_luma): round to u8 before any MAE."""
    return [math.floor(x + 0.5) for x in v]


def flip_mid(m):
    """Undo the frozen parser's unconditional bottom-up row flip so region
    and ink analysis run in display coordinates."""
    return [m[(MH - 1 - y) * MW + x] for y in range(MH) for x in range(MW)]


def mae(a, b):
    assert len(a) == len(b) and a
    return sum(abs(x - y) for x, y in zip(a, b)) / len(a)


def golden_chain(src, want_mid=False):
    """Frozen --crop-golden chain: conv BMP -> crop -> 455x640 -> 125x250."""
    conv = sips(["-s", "format", "bmp", src])
    cropped = os.path.join(TMP, "c%04d_cropped.bmp" % _seq[0])
    with open(cropped, "wb") as f:
        f.write(crop_bmp_bytes(read_bmp(conv), CROP))
    mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", cropped])
    small = sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", mid])
    v = quant8(parse_bmp_bytes(read_bmp(small)))
    m = None
    if want_mid:
        m = flip_mid(parse_bmp_bytes(read_bmp(mid)))  # display-space f64
    for p in (conv, cropped, mid, small):
        os.remove(p)
    return (v, m)


def golden_path_nocrop(src_652x488):
    """Golden resample path WITHOUT the desktop crop: for art already at
    window geometry (652x488) -- identical-art probe of the golden side."""
    mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", src_652x488])
    small = sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", mid])
    v = quant8(parse_bmp_bytes(read_bmp(small)))
    for p in (mid, small):
        os.remove(p)
    return v


def recomp_chain(src):
    """Recomp-side chain: sips BMP 125x250 -> quantized luma (no crop)."""
    small = sips(["-s", "format", "bmp", "--resampleHeightWidth", "125", "250", src])
    v = quant8(parse_bmp_bytes(read_bmp(small)))
    os.remove(small)
    return v


def mid_luma_640x455(src, resample=True, display=True):
    """640x455 f64 luma: golden mids (crop + 455x640) or recomp frames.
    display=True undoes the frozen parser's row flip (region analysis only)."""
    if resample:
        conv = sips(["-s", "format", "bmp", src])
        cropped = os.path.join(TMP, "m%04d_cropped.bmp" % _seq[0])
        with open(cropped, "wb") as f:
            f.write(crop_bmp_bytes(read_bmp(conv), CROP))
        mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", cropped])
        for p in (conv, cropped):
            os.remove(p)
    else:
        # plain "-s format bmp" on PNG inputs yields zeroed pixel data on
        # this sips build; a same-size resample conversion is faithful.
        mid = sips(["-s", "format", "bmp", "--resampleHeightWidth", "455", "640", src])
    v = parse_bmp_bytes(read_bmp(mid))
    os.remove(mid)
    return flip_mid(v) if display else v


def png_luma_640x455(src):
    """Exact 640x455 BT.601 f64 luma in DISPLAY orientation, decoded from the
    render PNG (8-bit, color type 2 RGB or 6 RGBA, non-interlaced) without
    sips, whose same-size conversions zero out on this build."""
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
    w, h, depth, ctype, _comp, _filt, interlace = ihdr
    assert (w, h) == (MW, MH) and depth == 8 and interlace == 0
    if ctype == 3:
        assert plte is not None and len(plte) % 3 == 0
    ch = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ctype]
    raw = zlib.decompress(bytes(idat))
    stride = w * ch
    out = [0.0] * (w * h)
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
                b = prev[i]
                c = prev[i - ch] if i >= ch else 0
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                row[i] = (row[i] + pr) & 0xFF
        base = y * w
        for x in range(w):
            o = x * ch
            if ctype == 3:
                pi = row[o] * 3
                r_, g_, b_ = plte[pi], plte[pi + 1], plte[pi + 2]
            else:
                r_, g_, b_ = row[o], row[o + 1], row[o + 2]
            out[base + x] = 0.299 * r_ + 0.587 * g_ + 0.114 * b_
        prev = row
    return out


def read_manifest():
    rows = []
    with open(os.path.join(VM, "vm_manifest.tsv")) as f:
        next(f)
        for line in f:
            parts = line.rstrip("\n").split("\t")
            if len(parts) == 2:
                rows.append((os.path.join(VM, parts[0]), int(parts[1])))
    return rows


def read_perframe():
    rows = {}
    with open(PERFRAME) as f:
        for _ in range(3):
            next(f)
        for line in f:
            parts = line.split()
            if len(parts) == 3:
                rows[int(parts[0])] = (parts[1], float(parts[2]))
    return rows


def candidates(tick, tpf=1.0, max_name=4830):
    base = round(tick / tpf) + 1
    lo, hi = max(base - 4, 1), min(base + 4, max_name)
    return list(range(lo, hi + 1))


def best_pair(g, tick):
    return min(((mae(recomp_chain(os.path.join(RECOMP, "%06d.png" % n)), g), n)
                for n in candidates(tick)), key=lambda x: x[0])


def region_vals(vec, w, x0, y0, x1, y1):
    stride = W if w == W else MW
    out = []
    for y in range(y0, y1):
        out.extend(vec[y * stride + x0: y * stride + x1])
    return out


def ink_count_640(mid_disp):
    """Caption ink pixels in the caption well (display rows 305..330)."""
    return sum(1 for v in region_vals(mid_disp, MW, 20, 305, 620, 330) if v > 140)


def mean_vec(vecs):
    m = [0.0] * len(vecs[0])
    for v in vecs:
        for i, x in enumerate(v):
            m[i] += x
    return [x / len(vecs) for x in m]


def main():
    print("== 0. chain replication validation (frozen perframe rows) ==")
    manifest = read_manifest()
    by_tick = {t: p for p, t in manifest}
    pf = read_perframe()
    ok_all = True
    for tick in (300, 4605, 4830):
        g = golden_chain(by_tick[tick])[0]
        best_mae, name = best_pair(g, tick)
        ref = pf[tick][1]
        delta = abs(best_mae - ref)
        ok = delta < 5e-4
        ok_all = ok_all and ok
        print("  tick %4d: mine %.4f @ %06d | frozen %.4f | delta %.4f %s"
              % (tick, best_mae, name, ref, delta, "OK" if ok else "MISMATCH"))
    if not ok_all:
        print("  CHAIN REPLICATION FAILED -- aborting (numbers would be void)")
        sys.exit(1)

    # ---- VM caption timeline across the school span -----------------------
    print("\n== 1. VM caption timeline (school span; where does ink really end?) ==")
    school_ticks = sorted(t for _p, t in manifest if 3242 <= t <= 4890)
    runs = []
    for t in school_ticks:
        on = ink_count_640(mid_luma_640x455(by_tick[t])) > 100
        if runs and runs[-1][0] == on:
            runs[-1][2] = t
        else:
            runs.append([on, t, t])
    for on, a, b in runs:
        print("    ink %s %d..%d" % ("ON " if on else "OFF", a, b))

    # ---- hold groups: blank speech-gap (A) vs post-play deep hold (B) ------
    GA = [4605, 4620, 4635, 4665]            # blank caption gap, speech-era pose
    GB = [4830, 4845, 4860, 4890, 5160, 6705, 8490]  # post-play blank hold
    print("\n== 2. VM end-hold verification ==")
    print("  group A (speech-gap blank): %s" % GA)
    print("  group B (post-play blank):  %s" % GB)
    for t in GA + GB:
        ink = ink_count_640(mid_luma_640x455(by_tick[t]))
        assert ink <= 100, "tick %d has ink %d" % (t, ink)
    print("  all group frames ink-free: OK")

    # ---- T1 self-noise: golden-vs-golden on identical truth ---------------
    print("\n== 3. T1 capture self-noise (chain MAE, identical truth) ==")
    g250 = {t: golden_chain(by_tick[t])[0] for t in GA + GB}
    pairs_a = list(combinations(GA, 2))
    pairs_b = list(combinations(GB, 2))
    pairs_x = [(a, b) for a in GA for b in GB]
    sa = [mae(g250[x], g250[y]) for x, y in pairs_a]
    sb = [mae(g250[x], g250[y]) for x, y in pairs_b]
    sx = [mae(g250[x], g250[y]) for x, y in pairs_x]
    print("  within A (%d pairs): mean %.4f  max %.4f" % (len(sa), sum(sa) / len(sa), max(sa)))
    print("  within B (%d pairs): mean %.4f  max %.4f" % (len(sb), sum(sb) / len(sb), max(sb)))
    print("  between A/B (%d pairs): mean %.4f  max %.4f  <- actor-state delta, NOT noise"
          % (len(sx), sum(sx) / len(sx), max(sx)))
    print("  named long pairs: f00187/f00188 (59.5s)=%.4f ; f00186/f00188 (111s)=%.4f"
          % (mae(g250[6705], g250[8490]), mae(g250[5160], g250[8490])))
    mu_a = mean_vec([g250[t] for t in GA])
    mu_b = mean_vec([g250[t] for t in GB])
    noise_a = [mae(mu_a, g250[t]) for t in GA]
    noise_b = [mae(mu_b, g250[t]) for t in GB]
    f_cap_a = sum(noise_a) / len(noise_a)
    f_cap_b = sum(noise_b) / len(noise_b)
    print("  T_capture(A) = mean MAE(mu_A, G_i) = %.4f (max %.4f)"
          % (f_cap_a, max(noise_a)))
    print("  T_capture(B) = mean MAE(mu_B, G_i) = %.4f (max %.4f)"
          % (f_cap_b, max(noise_b)))

    # ---- T2 JPG q85 loss ---------------------------------------------------
    print("\n== 4. T2 JPG q85 loss (golden-side encoding) ==")
    src = by_tick[8490]
    conv = sips(["-s", "format", "bmp", src])
    truth_chain = golden_chain(conv)[0]
    jpg85 = sips(["-s", "format", "jpeg", "-s", "formatOptions", "85", conv])
    t2a = mae(truth_chain, golden_chain(jpg85)[0])
    jpg85b = sips(["-s", "format", "jpeg", "-s", "formatOptions", "85", jpg85])
    t2b = mae(golden_chain(jpg85)[0], golden_chain(jpg85b)[0])
    print("  BMP(truth) vs BMP->JPG q85:    %.4f  (one fresh q85 generation)" % t2a)
    print("  JPG q85 vs re-encoded JPG q85: %.4f  (one extra generation)" % t2b)

    # ---- T3 chain two-path difference on identical art ---------------------
    print("\n== 5. T3 chain two-path difference on identical art ==")
    xr = os.path.join(RECOMP, "004700.png")  # fully static school span 4606..4709
    a_path = recomp_chain(xr)
    up = sips(["-s", "format", "bmp", "--resampleHeightWidth", "488", "652", xr])
    b_path = golden_path_nocrop(up)
    t3 = mae(a_path, b_path)
    print("  recomp-path (640x455 -> 250x125) vs golden-path (652x488 -> 455x640 -> 250x125): %.4f" % t3)
    os.remove(up)

    # ---- T4 observed static-span decomposition -----------------------------
    print("\n== 6. T4 observed static-span decomposition ==")
    obs_ticks = GA + [4710, 4740, 4755, 4770, 4800, 4830]
    obs_rows = []
    for t in obs_ticks:
        g = g250.get(t) or golden_chain(by_tick[t])[0]
        best_mae, name = best_pair(g, t)
        obs_rows.append((t, name, best_mae))
    for t, nm, v in obs_rows:
        print("  tick %4d -> %06d.png  MAE %.4f  (frozen %.4f)" % (t, nm, v, pf[t][1]))
    obs_clean = [v for t, _nm, v in obs_rows if t in GA]
    obs_mean = sum(obs_clean) / len(obs_clean)
    sys_vals = []
    for t, nm, _v in obs_rows:
        if t not in GA:
            continue
        r = recomp_chain(os.path.join(RECOMP, "%06d.png" % nm))
        sys_vals.append(mae(r, mu_a))
    sys_mean = sum(sys_vals) / len(sys_vals)
    r_vs_b = mae(recomp_chain(os.path.join(RECOMP, "%06d.png" % obs_rows[0][1])), mu_b)
    print("  observed fully-static (A rows) mean = %.4f" % obs_mean)
    print("  systematic  MAE(R, mu_A)     = %.4f" % sys_mean)
    print("  state-delta MAE(R, mu_B)     = %.4f  (R vs post-play hold)" % r_vs_b)
    print("  capture     T_capture(A)     = %.4f" % f_cap_a)
    print("  sum systematic+capture = %.4f vs observed %.4f (additivity gap %+.4f)"
          % (sys_mean + f_cap_a, obs_mean, obs_mean - sys_mean - f_cap_a))

    # ---- T5 region attribution ---------------------------------------------
    print("\n== 7. T5 region attribution at 640x455 display space (G=mu_A vs R=004700) ==")
    mids_a = [mid_luma_640x455(by_tick[t]) for t in GA]
    g_mean = mean_vec(mids_a)
    r_mid = png_luma_640x455(xr)
    npix = MW * MH
    diff_mean = [r_mid[i] - g_mean[i] for i in range(npix)]
    regions = [
        ("top_chrome    rows 0..42 all cols", 0, 0, MW, 43),
        ("stage         rows 43..275 cols 75..565", 75, 43, 565, 275),
        ("caption_band  rows 276..449 cols 75..565", 75, 276, 565, 449),
        ("bottom_chrome rows 450..455", 0, 450, MW, MH),
    ]
    total = 0.0
    for name, x0, y0, x1, y1 in regions:
        idx = [y * MW + x for y in range(y0, y1) for x in range(x0, x1)]
        mad = sum(abs(diff_mean[i]) for i in idx) / npix
        off = sum(diff_mean[i] for i in idx) / len(idx)
        total += mad
        print("  %s: |diff| share %.3f  mean offset (G-R) %+.2f" % (name, mad, off))
    side_idx = [y * MW + x for y in range(43, 275)
                for x in list(range(0, 75)) + list(range(565, MW))]
    side_mad = sum(abs(diff_mean[i]) for i in side_idx) / npix
    side_off = sum(diff_mean[i] for i in side_idx) / len(side_idx)
    total += side_mad
    print("  side_chrome   rows 43..275 cols<75,>565: |diff| share %.3f  mean offset (G-R) %+.2f"
          % (side_mad, side_off))
    mean_abs = sum(abs(d) for d in diff_mean) / npix
    print("  sum of region |diff| shares = %.3f (mean |diff| = %.3f)" % (total, mean_abs))
    sidx = [y * MW + x for y in range(43, 275) for x in range(75, 565)]
    stage_off = sum(diff_mean[i] for i in sidx) / len(sidx)
    stage_struct = sum(abs(diff_mean[i] - stage_off) for i in sidx) / len(sidx)
    print("  stage region: |tone offset| %.3f + structure (offset-removed) %.3f"
          % (abs(stage_off), stage_struct))

    # ---- T6 school window spread --------------------------------------------
    print("\n== 8. T6 school window per-pair spread (frozen rows, ticks 3242..4800) ==")
    rows = sorted((t, v) for t, (nm, v) in pf.items() if 3242 <= t <= 4800)
    vs = [v for _, v in rows]
    m = sum(vs) / len(vs)
    sd = math.sqrt(sum((v - m) ** 2 for v in vs) / len(vs))
    tmin = rows[vs.index(min(vs))][0]
    tmax = rows[vs.index(max(vs))][0]
    print("  n=%d mean=%.4f std=%.4f min=%.4f (tick %d) max=%.4f (tick %d)"
          % (len(vs), m, sd, min(vs), tmin, max(vs), tmax))
    tight = sum(1 for v in vs if abs(v - m) <= 2.0)
    print("  rows within +/-2 of mean: %d/%d" % (tight, len(vs)))
    early = [v for t, v in rows if t <= 3660]
    cap = [v for t, v in rows if 3675 <= t <= 4590]
    tail = [v for t, v in rows if t >= 4605]
    for nm, g in (("early no-caption (<=3660)", early),
                  ("caption-on (3675..4590)", cap),
                  ("final stretch (>=4605)", tail)):
        if g:
            print("  %s: n=%d mean %.4f" % (nm, len(g), sum(g) / len(g)))
    allv = [v for _t, (_nm, v) in sorted(pf.items())]
    print("  sanity: whole-file mean = %.4f (frozen 31.5918), pairs %d"
          % (sum(allv) / len(allv), len(allv)))

    print("\n== 9. verdict arithmetic ==")
    print("  school-window observed        = %.2f" % m)
    print("  floor: capture T_capture(B)   = %.4f (deep hold; A=%.4f)" % (f_cap_b, f_cap_a))
    print("  floor: chain two-path T3      = %.4f" % t3)
    print("  floor: chrome+geometry share  = see region table")
    print("  systematic realization diff   = %.4f (tone+art)" % sys_mean)
    print("  fully-static observed (A)     = %.4f" % obs_mean)


if __name__ == "__main__":
    main()
