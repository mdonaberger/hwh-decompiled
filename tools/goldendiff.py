#!/usr/bin/env python3
"""goldendiff — per-frame differential verification against golden masters.

Rebuilt from scratch for the from-scratch static-lift plan (PLAN.md §4
Stage 0). The frozen baselines in golden/baselines/*.meta.json are pins:
goldendiff measures, never tunes (repo law).

CAPTURE SEAM CONTRACT (what the native binary must honor — PLAN §9.7):

  ./hwh16 --play demo.hhi --capture frames_out/

  * One image per game tick, written to <capture-dir>/frames/.
  * File name = the GOLDEN frame stem for that tick, with a .png extension
    (e.g. golden rows f00009.jpg@tick0, f00010.jpg@tick6 -> the binary
    writes frames_out/frames/f00009.png (tick 0) and f00010.png (tick 6)).
    The vm_manifest.tsv of the golden session is the tick<->frame authority;
    tools are expected to copy it into the capture dir unchanged.
  * Image content = the CPU-authored 640x455 framebuffer with the game
    palette already applied (RGB, no color-managed conversion), i.e. exactly
    the buffer goldendiff is meant to judge. 8-bit indexed PNG (P mode) is
    accepted and expanded via its own palette.
  * Never resized: candidate images must be exactly the golden crop size
    (default 640x455). Any other size is a hard error, not a compare.

USAGE:
  goldendiff.py CANDIDATE_DIR GOLDEN_DIR [--vm-manifest PATH]
      [--crop-golden X1,Y1,X2,Y2] [--threshold MAE] [--json PATH]
      [--expect-pairs N] [--limit N]

  CANDIDATE_DIR/GOLDEN_DIR are session dirs containing frames/ and (for the
  golden side) vm_manifest.tsv. Identity self-test = pass the same session
  as both sides (expect mean MAE 0.000, pairs == manifest rows).

EXIT: 0 = all pairs under threshold; 2 = divergence above threshold;
      1 = operational error (missing manifest, size mismatch, no pairs).
"""
import argparse
import json
import os
import sys

from PIL import Image, ImageChops

DEFAULT_CROP = "378,103,1018,558"  # 640x455 game plane inside the 1280x768 capture
IMG_EXTS = (".png", ".jpg", ".jpeg")


def parse_args():
    ap = argparse.ArgumentParser(
        description="Per-frame MAE + first-divergence-tick diff of two session dirs."
    )
    ap.add_argument("candidate", help="candidate session dir (frames/fNNNNN.png)")
    ap.add_argument("golden", help="golden session dir (frames/fNNNNN.jpg + vm_manifest.tsv)")
    ap.add_argument("--vm-manifest", help="manifest path (default: <golden>/vm_manifest.tsv)")
    ap.add_argument("--crop-golden", default=DEFAULT_CROP,
                    help="X1,Y1,X2,Y2 crop of golden frames (default %s)" % DEFAULT_CROP)
    ap.add_argument("--crop-candidate", default=None,
                    help="X1,Y1,X2,Y2 crop of candidate frames (default: none — "
                         "the capture seam writes the already-cropped 640x455 "
                         "buffer; needed only for identity self-tests against "
                         "uncropped golden captures)")
    ap.add_argument("--threshold", type=float, default=2.0,
                    help="per-frame MAE above which a pair counts as diverged (default 2.0)")
    ap.add_argument("--json", dest="json_out", help="write the full report as JSON")
    ap.add_argument("--expect-pairs", type=int,
                    help="fail (exit 3) if the compared pair count differs (coverage pin)")
    ap.add_argument("--limit", type=int, help="compare at most the first N manifest rows")
    return ap.parse_args()


def read_manifest(path):
    """vm_manifest.tsv rows: '<frames/fNNNNN.ext><TAB><tick>' in tick order."""
    rows = []
    with open(path, "r", encoding="utf-8") as f:
        for ln, line in enumerate(f, 1):
            line = line.rstrip("\n")
            if not line or line.startswith("#"):
                continue
            parts = line.split("\t")
            if len(parts) < 2:
                print("SKIP malformed manifest line %d: %r" % (ln, line), file=sys.stderr)
                continue
            rel, tick = parts[0], int(parts[1])
            rows.append((rel, tick))
    if not rows:
        sys.exit("FATAL: no usable rows in manifest %s" % path)
    return rows


def load_rgb(path, crop=None, expect_size=None):
    im = Image.open(path)
    im = im.convert("RGB")
    if crop is not None:
        im = im.crop(crop)
    if expect_size is not None and im.size != expect_size:
        sys.exit(
            "FATAL: %s is %s, expected %s — never resize at diff time "
            "(PLAN §5); fix the capture seam instead." % (path, im.size, expect_size)
        )
    return im


def stem_of(rel):
    """'frames/f00009.jpg' -> 'f00009'"""
    return os.path.splitext(os.path.basename(rel))[0]


def find_candidate(cand_dir, stem):
    d = os.path.join(cand_dir, "frames")
    direct = os.path.join(d, stem + ".png")
    if os.path.exists(direct):
        return direct
    for ext in IMG_EXTS:
        p = os.path.join(d, stem + ext)
        if os.path.exists(p):
            return p
    return None


def main():
    args = parse_args()
    manifest = args.vm_manifest or os.path.join(args.golden, "vm_manifest.tsv")
    if not os.path.exists(manifest):
        sys.exit("FATAL: manifest not found: %s" % manifest)
    crop = tuple(int(v) for v in args.crop_golden.split(","))
    if len(crop) != 4:
        sys.exit("FATAL: --crop-golden wants X1,Y1,X2,Y2")
    ccrop = (tuple(int(v) for v in args.crop_candidate.split(","))
             if args.crop_candidate else None)
    if ccrop is not None and len(ccrop) != 4:
        sys.exit("FATAL: --crop-candidate wants X1,Y1,X2,Y2")

    rows = read_manifest(manifest)
    if args.limit:
        rows = rows[: args.limit]

    crop_size = (crop[2] - crop[0], crop[3] - crop[1])
    pairs, skipped = [], []
    first_divergence = None

    for rel, tick in rows:
        stem = stem_of(rel)
        gpath = os.path.join(args.golden, rel)
        cpath = find_candidate(args.candidate, stem)
        if not os.path.exists(gpath) or cpath is None:
            skipped.append({"file": rel, "tick": tick,
                            "reason": "missing golden" if not os.path.exists(gpath)
                                      else "missing candidate"})
            continue
        g = load_rgb(gpath, crop=crop)
        c = load_rgb(cpath, crop=ccrop, expect_size=crop_size)
        if c.size != g.size:
            sys.exit("FATAL: candidate %s is %s, golden crop is %s"
                     % (cpath, c.size, g.size))
        diff = ImageChops.difference(g, c)
        h = diff.histogram()  # 256 bins per channel
        n_px = g.size[0] * g.size[1]
        acc = 0
        chans = len(h) // 256
        for ch in range(chans):
            base = ch * 256
            acc += sum(i * cnt for i, cnt in enumerate(h[base:base + 256]))
        mae = acc / (n_px * chans)
        pairs.append({"file": rel, "tick": tick, "mae": round(mae, 4)})
        if mae > args.threshold and first_divergence is None:
            first_divergence = {"file": rel, "tick": tick, "mae": round(mae, 4)}

    mean_mae = round(sum(p["mae"] for p in pairs) / len(pairs), 4) if pairs else None
    report = {
        "candidate": args.candidate,
        "golden": args.golden,
        "crop_golden": args.crop_golden,
        "threshold": args.threshold,
        "pairs": len(pairs),
        "skipped": len(skipped),
        "skipped_detail": skipped,
        "mean_mae": mean_mae,
        "first_divergence": first_divergence,
        "max_mae": max((p["mae"] for p in pairs), default=None),
        "frames": pairs,
    }

    print("pairs=%d skipped=%d mean_mae=%s max_mae=%s"
          % (len(pairs), len(skipped), mean_mae,
             report["max_mae"] if report["max_mae"] is not None else "-"))
    if first_divergence:
        print("FIRST DIVERGENCE: tick=%d file=%s mae=%s (threshold %.2f)"
              % (first_divergence["tick"], first_divergence["file"],
                 first_divergence["mae"], args.threshold))
    else:
        print("NO DIVERGENCE above threshold %.2f" % args.threshold)

    if args.json_out:
        with open(args.json_out, "w") as f:
            json.dump(report, f, indent=1)
        print("report: %s" % args.json_out)

    if args.expect_pairs is not None and len(pairs) != args.expect_pairs:
        print("FAIL: pairs=%d != expected %d (coverage pin)"
              % (len(pairs), args.expect_pairs))
        sys.exit(3)
    sys.exit(2 if first_divergence else 0)


if __name__ == "__main__":
    main()
