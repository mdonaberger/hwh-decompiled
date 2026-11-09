#!/usr/bin/env python3
"""session VM manifests + crop verification (PARITY-SESSIONS lane, round 89).

Builds the goldendiff `jpg_path<TAB>tick` manifests for the two VM sessions
that predate the convention (bioclass-vm-capture, theater-idle-capture) from
their own timing sidecars (timestamps.tsv seq\\tepoch + play_click*.tsv click
epoch = tick 0, the corpus law), and runs the corpus window-rect landmark
probe (corpus_residual_decomp.verify_window law) against the wave-9 content
crop 316,84,957,539 for every measured session.

Manifest convention = in-tree (jjfood/philned/005-lut vm_manifest.tsv): no
header, paths relative to the manifest's own directory, 15-tick (0.5 s @ 30
tps) stride as captured. Negative-tick rows (pre-click frames) are skipped —
the port timeline has no state there; the count is reported.

Read-only on golden inputs except the two NEW vm_manifest.tsv files written
into the sessions themselves (the in-tree convention). Scratch probes print
to stdout.
"""

import os
import subprocess
import tempfile

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SES = os.path.join(REPO, "golden/macos9/sessions")
CROP = (316, 84, 957, 539)

# session -> (dir, frames subdir or "" for loose, click file, play-seq window)
BUILDS = {
    "bioclass-vm-capture": ("bioclass-vm-capture", "frames", "play_click3.tsv", None),
    "theater-idle-capture": ("theater-idle-capture", "frames", "play_click.tsv", (21, 54)),
}


def verify_window(jpg_path):
    """Corpus landmark law: title-bar pinstripes rows 40..120 (expect 60),
    port frame band rows expect 104, against CROP."""
    import numpy as np
    from PIL import Image

    im = np.asarray(Image.open(jpg_path).convert("RGB"), dtype=np.float64)
    luma = 0.299 * im[:, :, 0] + 0.587 * im[:, :, 1] + 0.114 * im[:, :, 2]
    prof = luma[:, 330:940].mean(axis=1)
    stripe = [y for y in range(40, 120) if prof[y] > 100]
    dark = [
        y
        for y in range(90, 380)
        if 100 < luma[y, 400:860].mean() < 165 and luma[y, 400:860].std() < 25
    ]
    stripe_pair = (min(stripe), max(stripe)) if stripe else None
    ok = (
        stripe_pair is not None
        and abs(stripe_pair[0] - 60) <= 3
        and bool(dark)
        and abs(dark[0] - 104) <= 4
    )
    return {
        "vm_frame_size": [int(luma.shape[1]), int(luma.shape[0])],
        "title_stripe_rows": stripe_pair,
        "first_port_row": dark[0] if dark else None,
        "crop_applies": bool(ok),
    }


def build(session):
    sess_dir, frames_sub, click_file, seq_window = BUILDS[session]
    base = os.path.join(SES, sess_dir)
    click = float(open(os.path.join(base, click_file)).read().strip().split("\t")[0])
    ts = {}
    for line in open(os.path.join(base, "timestamps.tsv")):
        if line.strip():
            seq, ep = line.split("\t")[:2]
            ts[int(seq)] = float(ep)
    rows, skipped_neg, out_of_window = [], 0, 0
    for seq in sorted(ts):
        if seq_window and not (seq_window[0] <= seq <= seq_window[1]):
            out_of_window += 1
            continue
        tick = round((ts[seq] - click) * 30)
        if tick < 0:
            skipped_neg += 1
            continue
        rel = os.path.join(frames_sub, f"f{seq:05d}.jpg") if frames_sub else f"f{seq:05d}.jpg"
        jpg = os.path.join(base, rel)
        if not os.path.exists(jpg):
            raise SystemExit(f"{session}: manifest row for missing frame {jpg}")
        rows.append((rel, tick))
    out = os.path.join(base, "vm_manifest.tsv")
    with open(out, "w") as f:
        for rel, tick in rows:
            f.write(f"{rel}\t{tick}\n")
    print(
        f"{session}: wrote {out}: {len(rows)} rows "
        f"(ticks {rows[0][1]}..{rows[-1][1]}), skipped pre-click {skipped_neg}, "
        f"outside play window {out_of_window}, click epoch {click}"
    )


def main():
    for session in BUILDS:
        build(session)
    probes = [
        ("bioclass-vm-capture", "frames/f00200.jpg"),
        ("theater-idle-capture", "frames/f00030.jpg"),
        ("user-corpus-captures/005", "frames/f00200.jpg"),
        ("user-corpus-captures/jjfood", "frames/f00200.jpg"),
        ("user-corpus-captures/philned", "f00200.jpg"),
    ]
    print(f"\nwindow-rect landmark probe (expect stripes ~60, port row ~104, crop {CROP}):")
    for sess, jpg in probes:
        r = verify_window(os.path.join(SES, sess, jpg))
        print(f"  {sess}: {r}")


if __name__ == "__main__":
    main()
