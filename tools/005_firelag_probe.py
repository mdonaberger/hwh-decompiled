#!/usr/bin/env python3
"""005 fire-lag probe (FireLag lane, wave 14) — scratch analysis, read-only inputs.

MEASUREMENT: VM scene-cut sample ticks around the 5 heuristic op fires
(585/1845/2430/2745/3930) plus the caption-band ink on the SAME manifest grid,
so the lead can be decoded against ink onsets/clears at identical resolution.

Inputs (read-only):
  golden/macos9/sessions/user-corpus-captures/005/frames   (VM desktop JPGs)
  golden/macos9/sessions/user-corpus-captures/005-lut/vm_manifest.tsv
  golden/macos9/sessions/user-corpus-captures/005-lut/durations.json
Scratch output: recomp/target/005-firelag/probe.txt (gitignored target dir).

Crop law identical to the metric chain: golden content crop 316,84,957,539.
Caption band law identical to the LUT build: scan rows 394..412 x cols
330..950, ink RGB ~(213,216,148) max-channel distance < 45, on = > 60 px.
"""

import json
import os

import numpy as np
from PIL import Image

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAP = os.path.join(REPO, "golden/macos9/sessions/user-corpus-captures/005/frames")
LUTDIR = os.path.join(REPO, "golden/macos9/sessions/user-corpus-captures/005-lut")
OUT = os.path.join(REPO, "recomp/target/005-firelag")
os.makedirs(OUT, exist_ok=True)
MANIFEST = os.path.join(LUTDIR, "vm_manifest.tsv")
CROP = (316, 84, 957, 539)
BAND = (330, 394, 950, 412)
INK = np.array([213, 216, 148], dtype=np.int16)
INK_D = 45
INK_ON = 60

FIRES = [585, 1845, 2430, 2745, 3930]


def manifest_rows():
    rows = []
    base = os.path.dirname(MANIFEST)
    with open(MANIFEST) as f:
        for line in f:
            parts = line.rstrip("\n").split("\t")
            if len(parts) == 2 and parts[1].lstrip("-").isdigit():
                rows.append((os.path.normpath(os.path.join(base, parts[0])), int(parts[1])))
    return rows


def main():
    rows = manifest_rows()
    samples = []  # (tick, port_rgb_mean, ink_px)
    lums = []
    for path, tick in rows:
        img = Image.open(path)
        port = img.crop(CROP)
        rgb = np.asarray(port, dtype=np.uint8)
        mean = tuple(float(x) for x in rgb.reshape(-1, 3).mean(axis=0))
        band = np.asarray(img.crop(BAND), dtype=np.int16)
        inkpx = int(((np.abs(band - INK).max(axis=2)) < INK_D).sum())
        lums.append(np.asarray(port.convert("L"), dtype=np.float32))
        samples.append((tick, mean, inkpx))

    n = len(samples)
    diffs = [float(np.abs(lums[i] - lums[i - 1]).mean()) for i in range(1, n)]

    with open(os.path.join(OUT, "probe.txt"), "w") as out:
        out.write("== per-sample port state (tick | port RGB mean | ink px | tag) ==\n")
        for i, (tick, mean, inkpx) in enumerate(samples):
            tag = ""
            if mean[0] < 15 and mean[1] < 15 and mean[2] < 15:
                tag = "BLACK"
            elif 100 < mean[0] < 122 and abs(mean[0] - mean[1]) < 4 and abs(mean[1] - mean[2]) < 4:
                tag = "GRAY?"
            if inkpx > INK_ON:
                tag += " INK"
            if i:
                if diffs[i - 1] > 12.0:
                    tag += " CUT?%.1f" % diffs[i - 1]
            out.write("%5d | %6.1f %6.1f %6.1f | %4d | %s\n" % (tick, mean[0], mean[1], mean[2], inkpx, tag))

        out.write("\n== consecutive-sample port MAE (threshold 12) ==\n")
        for i in range(1, n):
            if diffs[i - 1] > 12.0:
                out.write("sample %5d -> %5d  MAE %.2f\n" % (samples[i - 1][0], samples[i][0], diffs[i - 1]))

        out.write("\n== windows around the 5 fires (ours) ==\n")
        lut = json.load(open(os.path.join(LUTDIR, "durations.json")))
        wins = sorted((round(s["start"] * 30), round(s["end"] * 30), s["text"][:40]) for s in lut["segments"])
        for fire in FIRES:
            out.write("\n-- fire %d --\n" % fire)
            lo = fire - 105
            hi = fire + 165
            for i, (tick, mean, inkpx) in enumerate(samples):
                if lo <= tick <= hi:
                    d = diffs[i - 1] if i else 0.0
                    out.write(
                        "%5d rgb(%6.1f,%6.1f,%6.1f) ink%4d d%7.2f\n"
                        % (tick, mean[0], mean[1], mean[2], inkpx, d)
                    )
            pre = [w for w in wins if w[1] <= fire]
            nxt = [w for w in wins if w[0] >= fire]
            if pre:
                out.write("   LUT win ending at fire: %d..%d %r\n" % (pre[-1][0], pre[-1][1], pre[-1][2]))
            if nxt:
                out.write("   LUT win starting after:  %d..%d %r\n" % (nxt[0][0], nxt[0][1], nxt[0][2]))

        # ink edges on the manifest grid (onset = first ink after blank; clear = first blank after ink)
        out.write("\n== ink edges (manifest grid) ==\n")
        on = [inkpx > INK_ON for _, _, inkpx in samples]
        i = 0
        edges = []
        while i < n:
            if on[i] and (i == 0 or not on[i - 1]):
                edges.append(("onset", samples[i][0]))
            if not on[i] and i and on[i - 1]:
                edges.append(("clear", samples[i][0]))
            i += 1
        for kind, tick in edges:
            out.write("%s %d\n" % (kind, tick))

    print("wrote %s (%d samples, %d cut candidates >12 MAE)" % (os.path.join(OUT, "probe.txt"), n, sum(1 for d in diffs if d > 12.0)))


if __name__ == "__main__":
    main()
