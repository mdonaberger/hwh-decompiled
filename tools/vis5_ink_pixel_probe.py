#!/usr/bin/env python3
"""VIS-5 pixel-truth probe v2. Ink filter = bright strokes (luma > 140)
inside the caption/title bands; per-band ink RGB mode+median. Title
smear vector (measured title vs its palette-exact source [53]) is the
per-chain control; caption smear assumed same-magnitude for the same
chain; corrected caption source = caption_measured - (title_measured -
title_source).
"""
import os
import struct
import subprocess
import tempfile

import numpy as np

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIO_VM = os.path.join(REPO, "golden/macos9/sessions/bioclass-vm-capture/frames")
DEMO_VM = os.path.join(REPO, "golden/macos9/sessions/demo-vm-capture/frames")
BIO30 = os.path.join(REPO, "golden/macos9/sessions/original-bioclass/frames")
VM_OFF = (316, 84)          # wave-9 crop origin on 1280x768 sessions
BIO30_Y0, BIO30_X0, BIO30_S = 48, 16, 2   # frozen bioclass crop origin+scale
TITLE_SRC = np.array([217, 231, 65])      # realized [53], byte law
CAPTION_SRC = np.array([203, 217, 163])   # realized [61], byte law


def load_jpg_rgb(path):
    with tempfile.NamedTemporaryFile(suffix=".bmp", delete=False) as tf:
        bmp = tf.name
    try:
        r = subprocess.run(["sips", "-s", "format", "bmp", path, "--out", bmp],
                           capture_output=True)
        data = open(bmp, "rb").read()
        if not data:
            raise IOError("sips produced empty output for %s" % path)
    finally:
        os.unlink(bmp)
    off = struct.unpack_from("<I", data, 10)[0]
    w = struct.unpack_from("<i", data, 18)[0]
    hs = struct.unpack_from("<i", data, 22)[0]
    bpp = struct.unpack_from("<H", data, 28)[0]
    assert bpp == 24, "want 24-bit BMP, got %d" % bpp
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


def band_ink(img, y0, y1, x0, x1, hue=None):
    band = img[y0:y1, x0:x1].reshape(-1, 3).astype(np.int32)
    luma = (band[:, 0] * 299 + band[:, 1] * 587 + band[:, 2] * 114) // 1000
    ink = band[luma > 140]
    if hue == "title":
        # the title ink family (source [53] (217,231,65)): strongly
        # yellow — kills the bright stage art sharing the band
        ink = ink[(ink[:, 0] > 180) & (ink[:, 1] > 170) & (ink[:, 2] < 130)]
    elif hue == "greenyellow":
        ink = ink[ink[:, 1] >= ink[:, 2]]
    if len(ink) < 20:
        return None
    q = ink // 8
    keys = q[:, 0] * 1024 + q[:, 1] * 32 + q[:, 2]
    vals, counts = np.unique(keys, return_counts=True)
    k = vals[counts.argmax()]
    mode = (int(k) // 1024 * 8 + 4, (int(k) // 32) % 32 * 8 + 4,
            (int(k) % 32) * 8 + 4)
    med = np.median(ink, axis=0)
    return {"n": int(len(ink)), "mode": mode,
            "median": tuple(int(v) for v in med)}


def measure(session, frames, bands):
    """bands: list of (name, y0, y1, x0, x1[, hue]) in GOLDEN coordinates
    (already offset — do NOT add VM_OFF here)."""
    acc = {nm: {"n": 0, "mode": np.zeros(3), "median": np.zeros(3), "k": 0}
           for nm, *_ in bands}
    for f in frames:
        img = load_jpg_rgb(os.path.join(session, f))
        for band in bands:
            nm, y0, y1, x0, x1 = band[:5]
            hue = band[5] if len(band) > 5 else None
            st = band_ink(img, y0, y1, x0, x1, hue)
            if st:
                acc[nm]["n"] += st["n"]
                acc[nm]["mode"] += np.array(st["mode"])
                acc[nm]["median"] += np.array(st["median"])
                acc[nm]["k"] += 1
    out = {}
    for nm, a in acc.items():
        if a["k"] == 0:
            out[nm] = None
            continue
        out[nm] = {"frames": a["k"], "ink_n": a["n"] // a["k"],
                   "mode": tuple(int(v / a["k"]) for v in a["mode"]),
                   "median": tuple(int(v / a["k"]) for v in a["median"])}
    return out


def main():
    # --- demo-vm control: title + caption during playback
    demo_frames = [f for f in sorted(os.listdir(DEMO_VM)) if f.endswith(".jpg")]
    demo_picks = [f for f in ("f00136.jpg", "f00151.jpg", "f00286.jpg",
                              "f01126.jpg", "f01141.jpg") if f in demo_frames]
    ox, oy = VM_OFF
    demo = measure(DEMO_VM, demo_picks, [
        ("title", 212, 254, 376, 896, "title"),
        ("caption", 390, 418, 376, 896, "greenyellow")])
    print("demo-vm control:", demo_picks)
    for k, v in demo.items():
        print("  %s: %s" % (k, v))

    # --- bioclass-vm caption during playback
    bio_frames = [f for f in sorted(os.listdir(BIO_VM)) if f.endswith(".jpg")]
    bio_picks = bio_frames[40:120:8]
    bio = measure(BIO_VM, bio_picks, [
        ("caption", 390, 418, 376, 896, "greenyellow")])
    print("bioclass-vm:", bio_picks)
    for k, v in bio.items():
        print("  %s: %s" % (k, v))

    # --- bio30: title from the play-open poster frames, caption mid-play
    b30_frames = [f for f in sorted(os.listdir(BIO30)) if f.endswith(".jpg")]
    poster = [f for f in b30_frames if
              f >= "p00036.jpg" and f <= "p00380.jpg"][::40]
    mid = [f for f in ("p00420.jpg", "p00687.jpg", "p01170.jpg",
                       "p01470.jpg") if f in b30_frames]

    def b30_rect(r0, r1, c0, c1):
        return (BIO30_Y0 + BIO30_S * r0, BIO30_Y0 + BIO30_S * r1,
                BIO30_X0 + BIO30_S * c0, BIO30_X0 + BIO30_S * c1)

    t_rect = b30_rect(128, 170, 60, 580)
    c_rect = b30_rect(306, 334, 60, 580)
    bio30_t = measure(BIO30, poster, [("title", *t_rect, "title")])
    bio30_c = measure(BIO30, mid, [("caption", *c_rect, "greenyellow")])
    print("bio30 poster frames:", poster, " title:", bio30_t)
    print("bio30 mid frames:", mid, " caption:", bio30_c)

    # --- smear correction
    print("\n== smear correction (title source %s, caption source %s)"
          % (TITLE_SRC.tolist(), CAPTION_SRC.tolist()))
    if demo["title"]:
        smear_t = np.array(demo["title"]["median"]) - TITLE_SRC
        print("  demo-vm title smear (median-vs-source): %s"
              % smear_t.tolist())
        if demo["caption"]:
            smear_c = np.array(demo["caption"]["median"]) - CAPTION_SRC
            print("  demo-vm caption smear: %s" % smear_c.tolist())
        if bio["caption"]:
            m = np.array(bio["caption"]["median"])
            print("  bioclass-vm caption median %s -> corrected %s"
                  % (m.tolist(), (m - smear_t).tolist()))
            mmode = np.array(bio["caption"]["mode"])
            print("  bioclass-vm caption mode   %s -> corrected %s"
                  % (mmode.tolist(), (mmode - smear_t).tolist()))
        if bio30_t["title"] and bio30_c["caption"]:
            smear30 = np.array(bio30_t["title"]["median"]) - TITLE_SRC
            m = np.array(bio30_c["caption"]["median"])
            print("  bio30 title smear: %s" % smear30.tolist())
            print("  bio30 caption median %s -> corrected %s"
                  % (m.tolist(), (m - smear30).tolist()))


if __name__ == "__main__":
    main()
