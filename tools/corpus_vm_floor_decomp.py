#!/usr/bin/env python3
"""corpus VM-session static floor decomposition at HEAD (PARITY-6).

Full-res 640x455 chain (the head tables' scale: goldendiff --crop-golden
316,84,957,539, pairing asof, luma MAE). For each measured VM session
this tool:

  1. reads the session's head perframe table (frozen, this round's
     head3/head4 files), rebuilds the static-run census from the golden
     VM frames' self-MAE timeline (v1/v3 law: runs >= 3 rows at
     self-MAE <= 2.5), and reports the observed static floor;
  2. splits every row's |port-golden| luma into region shares (top
     chrome / stage / caption band / text rows / side chrome / bottom
     chrome) -- all rows and static rows only;
  3. decomposes the residual into the PARITY-6 named shares per span:
       - palette/tone: per-region mean dR/dG/dB + L1-optimal constant
         luma offset closable (v3 lever (a) at full res);
       - caption ink: ink-pixel counts both sides in the glyph band
         (VIS-5: the port's slot-61 ink matches the VM-capture family);
       - backdrop fill: |d| mass on stage pixels flat in BOTH images
         (3x3 std < 2);
       - cel staging: |d| mass on stage pixels with detail on either
         side (the complement);
       - chain floor: theater-idle's own decomposition (3.27 proof) and
         the within-span golden self-MAE (capture noise, v3 T1).
  4. excludes the documented capture-transient rows (philned pre-play
     ticks <= 100 with pf > 20) from every floor claim.

Scratch + JSON: port/target/corpus-vm-floor/<session>/ (crop cache +
<session>_vmfloor.json + RESID3-style summary). Baselines untouched.
"""
import json
import os
import struct
import subprocess
import tempfile

import numpy as np

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, "port/target/corpus-vm-floor")
CROP = (316, 84, 957, 539)          # wave-9 VM desktop content rect
CW, CH = 640, 455
LUMA_W = np.array([0.299, 0.587, 0.114])

SESSIONS = {
    "philned-vm": {
        "perframe": "golden/baselines/philned.perframe.head3.txt",
        "session": "golden/macos9/sessions/user-corpus-captures/philned",
        "frames_dir": "",                      # manifest rows are bare names
        "port": "port/target/gd-p4-philned",   # PARITY-4 HEAD render
    },
    "bioclass-vm": {
        "perframe": "golden/baselines/bioclass-vm.perframe.head4.txt",
        "session": "golden/macos9/sessions/bioclass-vm-capture",
        "frames_dir": "",                      # manifest rows carry frames/
        "port": "port/target/gd-p6-bioclass",  # this round's HEAD render
    },
    "theater-idle": {
        "perframe": "golden/baselines/theater-idle.perframe.head4.txt",
        "session": "golden/macos9/sessions/theater-idle-capture",
        "frames_dir": "",
        "port": "port/target/gd-render-theater-idle/frames",
    },
}

# full-res display-space regions (x0, y0, x1, y1); corpus_residual_decomp
# G_PORT / CAP_BAND / chrome rects at 640x455
REGIONS = [
    ("top_chrome", (0, 0, 640, 21)),
    ("stage", (70, 22, 570, 271)),
    ("caption_band", (70, 271, 570, 450)),
    ("text_rows", (70, 306, 570, 340)),
    ("side_L", (0, 21, 70, 271)),
    ("side_R", (570, 21, 640, 271)),
    ("bottom_chrome", (0, 450, 640, 455)),
]
STAT_THR = 2.5


def sips_bmp_rgb(path):
    with tempfile.NamedTemporaryFile(suffix=".bmp", delete=False) as tf:
        bmp = tf.name
    try:
        subprocess.run(["sips", "-s", "format", "bmp", path, "--out", bmp],
                       capture_output=True, check=True)
        data = open(bmp, "rb").read()
    finally:
        os.unlink(bmp)
    off = struct.unpack_from("<I", data, 10)[0]
    w = struct.unpack_from("<i", data, 18)[0]
    hs = struct.unpack_from("<i", data, 22)[0]
    bpp = struct.unpack_from("<H", data, 28)[0]
    assert bpp == 24, path
    row = ((w * 3 + 3) // 4) * 4
    h = abs(hs)
    img = np.zeros((h, w, 3), np.uint8)
    for y in range(h):
        s = off + y * row
        bgr = np.frombuffer(data, np.uint8, w * 3, s).reshape(w, 3)
        dst = y if hs < 0 else h - 1 - y
        img[dst, :, 0] = bgr[:, 2]
        img[dst, :, 1] = bgr[:, 1]
        img[dst, :, 2] = bgr[:, 0]
    return img


def load_png_rgb(path):
    d = open(path, "rb").read()
    assert d[:8] == b"\x89PNG\r\n\x1a\n", path
    pos, idat, plte, meta = 8, b"", None, None
    while pos < len(d):
        ln = struct.unpack_from(">I", d, pos)[0]
        typ = d[pos + 4:pos + 8]
        body = d[pos + 8:pos + 8 + ln]
        if typ == b"IHDR":
            meta = struct.unpack_from(">IIBB", body)
        elif typ == b"IDAT":
            idat += body
        elif typ == b"PLTE":
            plte = np.frombuffer(body, np.uint8).reshape(-1, 3)
        pos += 12 + ln
    w, h, bitd, ct = meta
    assert bitd == 8 and ct in (2, 3, 6), meta
    bpp = {2: 3, 3: 1, 6: 4}[ct]
    raw = zlib_decompress(idat)
    stride = w * bpp
    prev = np.zeros(stride, np.int32)
    out = np.zeros((h, stride), np.int32)
    p = 0
    for y in range(h):
        f = raw[p]
        p += 1
        line = np.frombuffer(raw, np.uint8, stride, p).astype(np.int32)
        p += stride
        if f == 0:
            cur = line
        elif f == 1:
            cur = line.copy()
            for i in range(bpp, stride):
                cur[i] = (cur[i] + cur[i - bpp]) & 255
        elif f == 2:
            cur = (line + prev) & 255
        elif f == 3:
            cur = line.copy()
            for i in range(stride):
                a = cur[i - bpp] if i >= bpp else 0
                cur[i] = (cur[i] + ((a + prev[i]) >> 1)) & 255
        else:
            cur = line.copy()
            for i in range(stride):
                a = cur[i - bpp] if i >= bpp else 0
                b = prev[i]
                c = prev[i - bpp] if i >= bpp else 0
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                cur[i] = (cur[i] + pr) & 255
        out[y] = cur
        prev = cur
    if ct == 3:
        return plte[out]
    return out.reshape(h, w, bpp)[:, :, :3].astype(np.uint8)


def zlib_decompress(data):
    import zlib
    return zlib.decompress(data)


class CropCache:
    """Golden JPG / port PNG -> (rgb 640x455 crop) disk cache (.npy)."""

    def __init__(self, session_key):
        self.dir = os.path.join(OUT, session_key, "cache")
        os.makedirs(self.dir, exist_ok=True)

    def golden(self, path):
        key = os.path.join(self.dir, "g_" + os.path.basename(path) + ".npy")
        if os.path.exists(key):
            return np.load(key)
        img = sips_bmp_rgb(path)
        x0, y0, x1, y1 = CROP
        crop = img[y0:min(y1, img.shape[0]), x0:min(x1, img.shape[1])]
        crop = crop[:CH, :CW]
        np.save(key, crop)
        return crop

    def port(self, path):
        key = os.path.join(self.dir, "p_" + os.path.basename(path) + ".npy")
        if os.path.exists(key):
            return np.load(key)
        img = load_png_rgb(path)
        # the port plane IS the compare window: golden (x0+dx, y0+dy)
        # pairs with port (dx, dy) — no crop offset on this side
        crop = img[:CH, :CW]
        np.save(key, crop)
        return crop


def read_perframe(path):
    head, rows = {}, []
    for line in open(path):
        parts = line.split()
        if not parts:
            continue
        if parts[0] == "pairs":
            head["pairs"] = int(parts[1])
        elif parts[0] == "mean":
            head["mean"] = float(parts[1])
        elif parts[0] == "skipped":
            head["skipped"] = int(parts[1])
        else:
            rows.append((int(parts[0]), parts[1], float(parts[2])))
    return head, rows


def read_manifest(path):
    rows = []
    for i, line in enumerate(open(path)):
        if i == 0 and line.startswith("jpg_path"):
            continue
        if line.strip():
            a, b = line.rstrip("\n").split("\t")[:2]
            rows.append((a, int(b)))
    return rows


def luma(rgb):
    return (rgb.astype(np.int32) @ LUMA_W).astype(np.int16)


def local_std(v):
    """3x3 per-pixel std of an int image (luma)."""
    p = np.pad(v.astype(np.float64), 1, mode="edge")
    stack = np.stack([p[y:y + v.shape[0], x:x + v.shape[1]]
                      for y in range(3) for x in range(3)])
    return stack.std(axis=0)


def main():
    import sys
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    session_key = args[0] if args else "bioclass-vm"
    cfg = SESSIONS[session_key]
    os.makedirs(os.path.join(OUT, session_key), exist_ok=True)
    cache = CropCache(session_key)
    S = []

    def say(line=""):
        print(line)
        S.append(line)

    head, pf = read_perframe(os.path.join(REPO, cfg["perframe"]))
    mrows = read_manifest(os.path.join(cfg["session"], "vm_manifest.tsv"))
    say("== %s: head table %s (pairs %d mean %.4f)" %
        (session_key, cfg["perframe"], head["pairs"], head["mean"]))

    # ---- rows: golden path, tick, port frame name, mae --------------------
    # goldendiff emits one perframe row per PAIRED manifest row, in
    # manifest order; when the counts match (skipped == 0) zip them 1:1.
    rows = []
    if len(mrows) == len(pf):
        for (jpath, tick), (ptick, pf_name, mae) in zip(mrows, pf):
            gpath = os.path.join(cfg["session"], jpath)
            rows.append({"tick": tick, "gpath": gpath,
                         "ppath": os.path.join(cfg["port"], pf_name),
                         "mae": mae})
    else:
        by_tick = {}
        for jpath, tick in mrows:
            by_tick.setdefault(tick, []).append(jpath)
        for tick, pf_name, mae in pf:
            cands = by_tick.get(tick)
            if not cands:
                continue
            gpath = os.path.join(cfg["session"], cands[0])
            rows.append({"tick": tick, "gpath": gpath,
                         "ppath": os.path.join(cfg["port"], pf_name),
                         "mae": mae})
    rows.sort(key=lambda r: r["tick"])
    say("rows %d (ticks %d..%d)" % (len(rows), rows[0]["tick"], rows[-1]["tick"]))

    # ---- golden self-MAE timeline + static runs ---------------------------
    gl = [luma(cache.golden(r["gpath"])) for r in rows]
    for i, r in enumerate(rows):
        r["g"] = gl[i]
        r["self_mae"] = (float(np.abs(gl[i] - gl[i - 1]).mean())
                         if i and rows[i]["tick"] - rows[i - 1]["tick"] <= 30
                         else None)
    static_runs = []
    run = []
    for r in rows:
        if r["self_mae"] is not None and r["self_mae"] <= STAT_THR:
            run.append(r)
        else:
            if len(run) >= 3:
                static_runs.append(run)
            run = []
    if len(run) >= 3:
        static_runs.append(run)
    say("static runs (>=3 rows, self-MAE<= %.1f):" % STAT_THR)
    for rs in static_runs:
        say("  ticks %5d..%5d n=%2d pf-mean %.2f  mu %.1f"
            % (rs[0]["tick"], rs[-1]["tick"], len(rs),
               sum(r["mae"] for r in rs) / len(rs),
               sum(float(r["g"].mean()) for r in rs) / len(rs)))
    preplay = {r["tick"] for r in rows if r["tick"] <= 100 and r["mae"] > 20.0}
    if preplay:
        say("pre-play transient rows (excluded from floor claims): %s"
            % sorted(preplay))
    static_ticks = {r["tick"] for rs in static_runs for r in rs}

    # ---- region shares (all rows + static rows) ----------------------------
    say("\n== region shares (|d| luma, full-res) ==")
    acc = {nm: [0.0, 0] for nm, _ in REGIONS}
    acc_st = {nm: [0.0, 0] for nm, _ in REGIONS}
    tot = [0.0, 0]
    tot_st = [0.0, 0]
    rvecs = {}
    for r in rows:
        pv = luma(cache.port(r["ppath"]))
        rvecs[r["tick"]] = pv
        r["r"] = pv
        d = np.abs(pv - r["g"])
        st = r["tick"] in static_ticks and r["tick"] not in preplay
        for nm, (x0, y0, x1, y1) in REGIONS:
            s = float(d[y0:y1, x0:x1].sum())
            n = d[y0:y1, x0:x1].size
            acc[nm][0] += s
            acc[nm][1] += n
            if st:
                acc_st[nm][0] += s
                acc_st[nm][1] += n
        tot[0] += float(d.sum())
        tot[1] += d.size
        if st:
            tot_st[0] += float(d.sum())
            tot_st[1] += d.size
    say("  region          |   mean|d|   share        (static rows: mean share)")
    split = {}
    for nm, _ in REGIONS:
        m = acc[nm][0] / acc[nm][1]
        sh = acc[nm][0] / tot[0] * 100.0
        mst = acc_st[nm][0] / acc_st[nm][1] if acc_st[nm][1] else float("nan")
        sst = acc_st[nm][0] / tot_st[0] * 100.0 if tot_st[0] else float("nan")
        say("  %-14s |  %7.3f  %5.1f%%       %7.3f %5.1f%%"
            % (nm, m, sh, mst, sst))
        split[nm] = {"mean": round(m, 3), "share": round(sh, 1),
                     "static_mean": round(mst, 3), "static_share": round(sst, 1)}
    say("  full MAE recomputed %.4f" % (tot[0] / tot[1]))

    # ---- per-span decomposition (RESID3 style) ------------------------------
    say("\n== per-span decomposition (span mids; |d| shares + levers) ==")
    spans = []
    dyn = [r for r in rows if r["self_mae"] is not None
           and r["self_mae"] > STAT_THR and r["tick"] not in preplay]
    picks = [rs[len(rs) // 2] for rs in static_runs]
    if dyn:
        picks.append(max(dyn, key=lambda r: r["mae"]))
    for r in picks:
        tick = r["tick"]
        g_rgb = cache.golden(r["gpath"]).astype(np.int32)
        p_rgb = cache.port(r["ppath"]).astype(np.int32)
        d = np.abs(rvecs[tick] - r["g"])
        tag = "static" if tick in static_ticks else "dynamic"
        parts = {}
        for nm, (x0, y0, x1, y1) in REGIONS:
            parts[nm] = round(float(d[y0:y1, x0:x1].sum()) / d.sum(), 3)
        # (a) tone: per-region dRGB means + L1-optimal stage offset
        tone = {}
        for nm, (x0, y0, x1, y1) in (("stage", REGIONS[1][1]),
                                     ("caption_band", REGIONS[2][1])):
            dr = (p_rgb[y0:y1, x0:x1, 0] - g_rgb[y0:y1, x0:x1, 0]).mean()
            dg = (p_rgb[y0:y1, x0:x1, 1] - g_rgb[y0:y1, x0:x1, 1]).mean()
            db = (p_rgb[y0:y1, x0:x1, 2] - g_rgb[y0:y1, x0:x1, 2]).mean()
            tone[nm] = [round(float(v), 2) for v in (dr, dg, db)]
        x0, y0, x1, y1 = REGIONS[1][1]
        base = float(np.abs(rvecs[tick][y0:y1, x0:x1].astype(np.int32)
                            - r["g"][y0:y1, x0:x1].astype(np.int32)).sum())
        best_off, best_gain = 0, 0.0
        for off in range(-40, 41):
            gain = base - float(np.abs(np.clip(
                rvecs[tick][y0:y1, x0:x1].astype(np.int32) + off, 0, 255)
                - r["g"][y0:y1, x0:x1].astype(np.int32)).sum())
            if gain > best_gain:
                best_gain, best_off = gain, off
        # (b) captions: ink pixels in text_rows (luma>140)
        tx0, ty0, tx1, ty1 = REGIONS[3][1]
        g_ink = int((r["g"][ty0:ty1, tx0:tx1] > 140).sum())
        p_ink = int((rvecs[tick][ty0:ty1, tx0:tx1] > 140).sum())
        # (c/d) backdrop fill vs cel staging inside the stage
        gs = local_std(r["g"][y0:y1, x0:x1])
        ps = local_std(rvecs[tick][y0:y1, x0:x1])
        dstage = d[y0:y1, x0:x1]
        flat = (gs < 2) & (ps < 2)
        fill_share = float(dstage[flat].sum()) / max(float(dstage.sum()), 1)
        # (e) capture noise T1 within enclosing span
        enc = None
        for rs in static_runs:
            if any(x["tick"] == tick for x in rs):
                vals = [x["self_mae"] for x in rs if x["self_mae"] is not None]
                enc = round(sum(vals) / len(vals), 3)
        say("  tick %5d (%s) MAE %.2f: shares stage %.3f cap %.3f text %.3f"
            " chrome %.3f | dRGB stage %s cap %s | stage L1-opt off %+d"
            " (closable %.3f MAE) | ink G %d R %d | fill %.3f detail %.3f"
            " | span self-MAE %s"
            % (tick, tag, r["mae"], parts["stage"], parts["caption_band"],
               parts["text_rows"],
               parts["top_chrome"] + parts["side_L"] + parts["side_R"]
               + parts["bottom_chrome"],
               tone["stage"], tone["caption_band"], best_off,
               best_gain / d.size, g_ink, p_ink, fill_share,
               1.0 - fill_share, enc))
        spans.append({"tick": tick, "tag": tag, "mae": round(r["mae"], 2),
                      "shares": parts, "tone_dRGB": tone,
                      "stage_l1_opt_offset": best_off,
                      "stage_offset_closable_mae": round(best_gain / d.size, 4),
                      "ink_golden": g_ink, "ink_port": p_ink,
                      "backdrop_fill_share": round(fill_share, 3),
                      "cel_detail_share": round(1.0 - fill_share, 3),
                      "span_self_mae": enc})

    # ---- floor statement -----------------------------------------------------
    static_rows_sel = [r for r in rows if r["tick"] in static_ticks
                       and r["tick"] not in preplay]
    obs = sum(r["mae"] for r in static_rows_sel) / len(static_rows_sel)
    allv = [r["mae"] for r in rows if r["tick"] not in preplay]
    say("\n== FLOOR STATEMENT ==")
    say("  static-span observed MAE %.4f (n=%d); all rows excl transients %.4f (n=%d)"
        % (obs, len(static_rows_sel), sum(allv) / len(allv), len(allv)))
    t1s = [x["self_mae"] for x in rows
           if x["self_mae"] is not None and x["tick"] in static_ticks]
    say("  capture self-noise within static spans (T1): %.4f"
        % (sum(t1s) / len(t1s) if t1s else float("nan")))
    say("  chain floor proof: theater-idle head mean 3.2684 (its own table); "
        "the VM chain compares 1:1 with no resampler (640x455 vs the 641x455 "
        "crop window clipped to the plane).")

    out = {"session": session_key, "head": head,
           "static_runs": [{"ticks": [rs[0]["tick"], rs[-1]["tick"]],
                            "n": len(rs),
                            "pf_mean": round(sum(r["mae"] for r in rs) / len(rs), 2)}
                           for rs in static_runs],
           "region_split": split, "spans": spans,
           "floor": {"static_observed": round(obs, 4),
                     "t1": round(sum(t1s) / len(t1s), 4) if t1s else None,
                     "all_rows_excl_transients": round(sum(allv) / len(allv), 4)}}
    jpath = os.path.join(OUT, session_key, "%s_vmfloor.json" % session_key)
    with open(jpath, "w") as f:
        json.dump(out, f, indent=1)
    with open(os.path.join(OUT, session_key, "RESID_VM_SUMMARY.txt"), "w") as f:
        f.write("\n".join(S) + "\n")
    say("\nJSON: %s" % jpath)


if __name__ == "__main__":
    main()
