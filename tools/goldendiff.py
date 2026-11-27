#!/usr/bin/env python3
"""goldendiff — per-frame differential verification against golden masters.

Rebuilt from scratch for the from-scratch static-lift plan (PLAN.md §4
Stage 0). The frozen baselines in golden/baselines/*.meta.json are pins:
goldendiff measures, never tunes (repo law).

CAPTURE SEAM CONTRACT (what the native binary must honor — PLAN §9.7):

  ./hwh16 --play demo.hhi --capture frames_out/

  * The binary writes ONE image per presented game tick, tick-indexed:
      <capture-dir>/frames/tNNNNN.png   (t00000 = the first presented tick)
  * Image content = the CPU-authored 640x455 framebuffer with the game
    palette already applied (RGB, no color-managed conversion), i.e. exactly
    the buffer goldendiff is meant to judge. 8-bit indexed PNG (P mode) is
    accepted and expanded via its own palette. Never resized.
  * Optional binary flags --capture-start-tick / --capture-until-tick bound
    the range; the harness has matching alignment knobs.

HARNESS RESOLUTION: each golden manifest row (golden frame file -> tick) is
compared against candidate `frames/tNNNNN.png` at that tick. With
`--slide N`, ticks t-N..t+N are tried and the best-MAE match wins (ticket-030
alignment lesson; reports the slide used). With `--candidate-stem-mirror`,
the candidate side instead mirrors the golden file stem — that exists ONLY
for identity self-tests against golden sessions (golden vs golden).

EXIT SEMANTICS (gate-verdict hygiene, PLAN §5):
  0  report produced, no pair above --threshold (default: no threshold ->
     raw report; there is NO calibrated default divergence threshold — the
     frozen per-frame pins in golden/baselines/<play>.perframe.* are the
     calibration, compare with --pin when a native render exists)
  2  --threshold was given and some pair exceeded it
  3  --expect-pairs given and the pair count differs (coverage pin)
  1  operational error (missing manifest, geometry mismatch, no pairs)

SELF-TEST (--self-test SESSION_DIR): runs three checks against a golden
session and exits non-zero on any failure:
  1. identity — session vs itself: every pair MAE == 0, pairs == rows.
  2. flipped pixel — one candidate byte mutated at tick T: first divergence
     must be exactly tick T.
  3. truncation — candidate missing its last frame: skipped == 1.

USAGE:
  goldendiff.py CANDIDATE_DIR GOLDEN_DIR [--vm-manifest PATH]
      [--crop-golden X1,Y1,X2,Y2] [--crop-candidate X1,Y1,X2,Y2]
      [--threshold MAE] [--slide N] [--candidate-stem-mirror]
      [--json PATH] [--expect-pairs N] [--limit N] [--self-test]
"""
import argparse
import json
import os
import shutil
import sys
import tempfile

from PIL import Image, ImageChops

# The game plane inside a captured window, per capture geometry. These are
# MEASURED, not guessed: the 1280x768 window frame lines sit at x=311, x=957
# and y=543 (verified by column/row near-white scans on jjfood f00009), and
# the plane (316,84,956,539) scores correlation 0.938 vs the stored recomp
# render (RGB MAE 10.84 @ tick 315) — while the previously committed crop
# (378,103,1018,558) scored 0.133 and belongs to the 1308x978-class capture
# geometry (e.g. original-bioclass), where it plausibly predates the plane
# measurement. Other capture geometries need an explicit --crop-golden until
# their plane is measured the same way.
PLANE_BY_GEOMETRY = {
    (1280, 768): (316, 84, 956, 539),
}
IMG_EXTS = (".png", ".jpg", ".jpeg")


def parse_args():
    ap = argparse.ArgumentParser(
        description="Per-frame MAE + first-divergence-tick diff of two session dirs."
    )
    ap.add_argument("candidate", nargs="?", default=None,
                    help="candidate session dir (frames/tNNNNN.png); optional "
                         "with --self-test")
    ap.add_argument("golden", nargs="?", default=None,
                    help="golden session dir (frames/fNNNNN.jpg + vm_manifest.tsv); "
                         "with --self-test, the session dir to test against itself")
    ap.add_argument("--vm-manifest", help="manifest path (default: <golden>/vm_manifest.tsv)")
    ap.add_argument("--crop-golden", default=None,
                    help="X1,Y1,X2,Y2 crop of golden frames. Default: auto per "
                         "capture geometry (1280x768 -> %s); other geometries "
                         "must pass an explicit crop"
                         % (PLANE_BY_GEOMETRY[(1280, 768)],))
    ap.add_argument("--crop-candidate", default=None,
                    help="X1,Y1,X2,Y2 crop of candidate frames (default: none — "
                         "the capture seam writes the already-cropped 640x455 "
                         "buffer; needed only for identity self-tests against "
                         "uncropped golden captures)")
    ap.add_argument("--threshold", type=float, default=None,
                    help="per-frame MAE above which a pair counts as diverged. "
                         "Default: none (raw report; the calibrated gate is the "
                         "frozen per-frame pin, not an absolute number)")
    ap.add_argument("--slide", type=int, default=0,
                    help="alignment slide: try candidate ticks within +/-N of the "
                         "manifest tick and keep the best MAE (default 0 = exact)")
    ap.add_argument("--shift-candidate", type=int, default=0, metavar="N",
                    help="pair golden tick t with the candidate at t+N (the "
                         "recording-offset law); --slide N then widens the search")
    ap.add_argument("--candidate-stem-mirror", action="store_true",
                    help="resolve candidates by golden file stem instead of tick "
                         "index (identity self-tests only)")
    ap.add_argument("--json", dest="json_out", help="write the full report as JSON")
    ap.add_argument("--expect-pairs", type=int,
                    help="fail (exit 3) if the compared pair count differs (coverage pin)")
    ap.add_argument("--limit", type=int, help="compare at most the first N manifest rows")
    ap.add_argument("--self-test", action="store_true",
                    help="run identity + flipped-pixel + truncation checks against "
                         "SESSION_DIR (arg CANDIDATE is reused as the session)")
    ap.add_argument("--pin", metavar="PIN_TXT",
                    help="regression mode: rows come from a frozen perframe pin "
                         "(e.g. golden/baselines/demo.perframe.txt: 'tick file mae'); "
                         "candidate = <candidate>/frames/<file>, golden = the golden "
                         "session's frame for that tick; reports MAE and pin delta. "
                         "NOTE: frozen pins came from the swept pipeline — not "
                         "comparable to a native render until re-frozen (AMENDMENT)")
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
            try:
                tick = int(parts[1])
            except ValueError:
                # header row (e.g. demo-vm-capture's "tick" column) or junk
                print("SKIP non-integer tick on manifest line %d: %r" % (ln, parts[1]),
                      file=sys.stderr)
                continue
            rows.append((parts[0], tick))
    if not rows:
        sys.exit("FATAL: no usable rows in manifest %s" % path)
    return rows


def load_rgb(path, crop=None, expect_size=None):
    im = Image.open(path).convert("RGB")
    if crop is not None:
        # Fail loudly if the crop leaves the frame: PIL would silently pad
        # out-of-bounds regions with black and we would score garbage.
        x1, y1, x2, y2 = crop
        if x1 < 0 or y1 < 0 or x2 > im.size[0] or y2 > im.size[1]:
            sys.exit("FATAL: crop %s does not fit %s %s — wrong geometry for %s"
                     % (crop, im.size, "(capture is not 1280x768?)", path))
        im = im.crop(crop)
    if expect_size is not None and im.size != expect_size:
        sys.exit("FATAL: %s is %s, expected %s — never resize at diff time "
                 "(PLAN §5); fix the capture seam instead." % (path, im.size, expect_size))
    return im


def mae_of(g, c):
    diff = ImageChops.difference(g, c)
    h = diff.histogram()
    n_px = g.size[0] * g.size[1]
    chans = len(h) // 256
    acc = 0
    for ch in range(chans):
        base = ch * 256
        acc += sum(i * cnt for i, cnt in enumerate(h[base:base + 256]))
    return acc / (n_px * chans)


def stem_of(rel):
    return os.path.splitext(os.path.basename(rel))[0]


def compare_sessions(cand_dir, gold_dir, args, crop, ccrop, crop_size, rows,
                     mutate=None):
    """mutate: optional fn(candidate_session_dir) applied before comparing."""
    if mutate is not None:
        cand_dir = mutate(cand_dir)
    pairs, skipped = [], []
    first_divergence = None
    # "first divergence" = first pair that differs AT ALL (always reported).
    # A --threshold only additionally arms the exit-2 gate; it does not gate
    # the report (gate-verdict hygiene: report everything, gate explicitly).
    div_limit = args.threshold if args.threshold is not None else 0.0
    for rel, tick in rows:
        gpath = os.path.join(gold_dir, rel)
        if args.candidate_stem_mirror:
            stem = stem_of(rel)
            cpath = None
            for ext in IMG_EXTS:
                p = os.path.join(cand_dir, "frames", stem + ext)
                if os.path.exists(p):
                    cpath = p
                    break
        else:
            cpath = None
            base = tick + args.shift_candidate
            for dt in range(0, args.slide + 1):
                for t in (base + dt, base - dt) if dt else (base,):
                    if t < 0:
                        continue
                    p = os.path.join(cand_dir, "frames", "t%05d.png" % t)
                    if os.path.exists(p):
                        cpath = p
                        break
                if cpath:
                    break
        if cpath is not None and not os.path.exists(cpath):
            cpath = None
        if not os.path.exists(gpath) or cpath is None:
            skipped.append({"file": rel, "tick": tick,
                            "reason": "missing golden" if not os.path.exists(gpath)
                                      else "missing candidate"})
            continue
        g = load_rgb(gpath, crop=crop)
        c = load_rgb(cpath, crop=ccrop, expect_size=crop_size)
        mae = mae_of(g, c)
        pairs.append({"file": rel, "tick": tick, "mae": round(mae, 6),
                      "cand": os.path.relpath(cpath, cand_dir)})
        if mae > div_limit and first_divergence is None:
            first_divergence = {"file": rel, "tick": tick, "mae": round(mae, 6)}
    return pairs, skipped, first_divergence


def emit(pairs, skipped, first_divergence, args, extra=None):
    mean_mae = round(sum(p["mae"] for p in pairs) / len(pairs), 6) if pairs else None
    max_mae = max((p["mae"] for p in pairs), default=None)
    report = {
        "candidate": args.candidate, "golden": args.golden,
        "crop_golden": args.crop_golden, "crop_candidate": args.crop_candidate,
        "threshold": args.threshold, "slide": args.slide,
        "shift_candidate": args.shift_candidate,
        "candidate_stem_mirror": args.candidate_stem_mirror,
        "pairs": len(pairs), "skipped": len(skipped), "skipped_detail": skipped,
        "mean_mae": mean_mae, "max_mae": max_mae,
        "first_divergence": first_divergence, "frames": pairs,
    }
    if extra:
        report.update(extra)
    print("pairs=%d skipped=%d mean_mae=%s max_mae=%s"
          % (len(pairs), len(skipped), mean_mae, max_mae if max_mae is not None else "-"))
    if first_divergence:
        print("FIRST DIVERGENCE: tick=%d file=%s mae=%s"
              % (first_divergence["tick"], first_divergence["file"],
                 first_divergence["mae"]))
    else:
        print("NO DIVERGENCE above %s"
              % ("threshold %.2f" % args.threshold if args.threshold is not None
                 else "any threshold (none given)"))
    if args.json_out:
        with open(args.json_out, "w") as f:
            json.dump(report, f, indent=1)
        print("report: %s" % args.json_out)
    return report


def run_pin_mode(args, crop, ccrop, crop_size, manifest):
    """Frozen-pin regression: per-tick MAE vs the pin's own recorded MAE."""
    tick2golden = {}
    for rel, tick in read_manifest(manifest):
        tick2golden.setdefault(tick, os.path.join(args.golden, rel))
    rows = []
    with open(args.pin, "r", encoding="utf-8") as f:
        for ln, line in enumerate(f, 1):
            parts = line.split()
            if len(parts) != 3 or not parts[0].isdigit():
                continue  # header lines (pairs/mean/skipped)
            tick, file_col, pin_mae = int(parts[0]), parts[1], float(parts[2])
            rows.append((tick, file_col, pin_mae))
    if args.limit:
        rows = rows[: args.limit]
    out, skipped, deltas = [], [], []
    first_divergence = None
    for tick, file_col, pin_mae in rows:
        gpath = tick2golden.get(tick)
        cpath = os.path.join(args.candidate, "frames", file_col)
        if gpath is None or not os.path.exists(cpath):
            skipped.append({"tick": tick, "file": file_col,
                            "reason": "missing golden" if gpath is None
                                      else "missing candidate"})
            continue
        g = load_rgb(gpath, crop=crop)
        c = load_rgb(cpath, crop=ccrop, expect_size=crop_size)
        m = mae_of(g, c)
        out.append({"tick": tick, "file": file_col,
                    "mae": round(m, 4), "pin": pin_mae,
                    "delta": round(m - pin_mae, 4)})
        deltas.append(m - pin_mae)
        if first_divergence is None:
            first_divergence = {"tick": tick, "mae": round(m, 4), "pin": pin_mae}
    mean_delta = round(sum(deltas) / len(deltas), 4) if deltas else None
    print("pin pairs=%d skipped=%d mean pin-delta=%s (mine - pin; "
          "pins are from the swept pipeline — not a native-render gate)"
          % (len(out), len(skipped), mean_delta))
    for r in out[:8]:
        print("  tick=%d %s mae=%s pin=%s delta=%+s"
              % (r["tick"], r["file"], r["mae"], r["pin"], r["delta"]))
    if len(out) > 8:
        print("  … %d more" % (len(out) - 8))
    if args.json_out:
        with open(args.json_out, "w") as f:
            json.dump({"mode": "pin", "pairs": len(out), "skipped": len(skipped),
                       "mean_pin_delta": mean_delta, "frames": out}, f, indent=1)
        print("report: %s" % args.json_out)


def main():
    args = parse_args()
    if args.self_test:
        session = args.golden or args.candidate
        if not session:
            sys.exit("FATAL: --self-test needs a session dir (pass it as the "
                     "positional argument)")
        if args.candidate in (None, session):
            # identity/mutation suite against a golden session: resolve the
            # candidate side by golden stem, not tick index
            args.candidate = session
            args.candidate_stem_mirror = True
        args.golden = session
    manifest = args.vm_manifest or os.path.join(args.golden, "vm_manifest.tsv")
    if not os.path.exists(manifest):
        sys.exit("FATAL: manifest not found: %s" % manifest)
    rows = read_manifest(manifest)
    if args.limit:
        rows = rows[: args.limit]
    # Geometry: auto plane per capture geometry, explicit --crop-golden wins,
    # unknown geometry fails loudly (never guess a plane).
    first_g = os.path.join(args.golden, rows[0][0])
    im0 = Image.open(first_g)
    if args.crop_golden:
        crop = tuple(int(v) for v in args.crop_golden.split(","))
        if len(crop) != 4:
            sys.exit("FATAL: --crop-golden wants X1,Y1,X2,Y2")
    elif im0.size in PLANE_BY_GEOMETRY:
        crop = PLANE_BY_GEOMETRY[im0.size]
        print("plane for %s (measured): %s" % (im0.size, crop))
    else:
        sys.exit("FATAL: no measured game plane for capture geometry %s — pass "
                 "--crop-golden X1,Y1,X2,Y2 (measured planes: %s)"
                 % (im0.size, PLANE_BY_GEOMETRY))
    if crop[2] > im0.size[0] or crop[3] > im0.size[1]:
        sys.exit("FATAL: golden geometry %s does not contain crop %s"
                 % (im0.size, crop))
    del im0
    crop_size = (crop[2] - crop[0], crop[3] - crop[1])

    # Candidate crop: mirror-identity self-tests compare the golden session
    # against itself, so BOTH sides get the same auto-detected plane —
    # --crop-candidate is ignored in self-test mode (a different crop for
    # the same image compares different rectangles; that failure mode
    # masked the PLANE_BY_GEOMETRY fix once already).
    if args.self_test and args.candidate == args.golden:
        ccrop = crop
    else:
        ccrop = (tuple(int(v) for v in args.crop_candidate.split(","))
                 if args.crop_candidate else None)
        if ccrop is not None and len(ccrop) != 4:
            sys.exit("FATAL: --crop-candidate wants X1,Y1,X2,Y2")

    if args.pin:
        run_pin_mode(args, crop, ccrop, crop_size, manifest)
        sys.exit(0)

    if args.self_test:
        failures = []
        session = args.golden  # identity suite runs the golden against itself
        print("SELF-TEST 1/3 identity (expect 0 MAE, pairs == %d)" % len(rows))
        p, s, fd = compare_sessions(session, session, args, crop, ccrop,
                                    crop_size, rows)
        if p and all(x["mae"] == 0 for x in p) and len(p) == len(rows) and not fd:
            print("  PASS identity (%d pairs, mean %s)" %
                  (len(p), round(sum(x["mae"] for x in p) / len(p), 6)))
        else:
            failures.append("identity: pairs=%d first_div=%s" % (len(p), fd))

        print("SELF-TEST 2/3 flipped pixel (expect first divergence exactly at "
              "the mutated tick)")

        def make_tmp_cand(then):
            """Candidate dir = symlinked copy of the session frames (the golden
            session itself is NEVER written) + `then(tmp_dir)` applied."""
            tmp = tempfile.mkdtemp(prefix="gdselftest.")
            os.makedirs(os.path.join(tmp, "frames"))
            src_f = os.path.join(session, "frames")
            for fn in os.listdir(src_f):
                os.symlink(os.path.abspath(os.path.join(src_f, fn)),
                           os.path.join(tmp, "frames", fn))
            then(tmp)
            return tmp

        mut_rel, mut_tick = rows[min(20, len(rows) - 1)]
        mut_stem = stem_of(mut_rel)

        def write_flip(tmp):
            im = Image.open(os.path.join(session, mut_rel))  # full-size capture
            im = im.convert("RGB")
            px = im.load()
            fx, fy = crop[0], crop[1]  # a pixel inside the compared plane
            px[fx, fy] = (px[fx, fy][0] ^ 0xFF, px[fx, fy][1], px[fx, fy][2])
            im.save(os.path.join(tmp, "frames", mut_stem + ".png"))

        cand_flip = make_tmp_cand(write_flip)
        # stem-mirror mode: the tmp dir mirrors the golden frames by stem, and
        # the mutated fNNNNN.png shadows the golden jpg for exactly that tick
        p, s, fd = compare_sessions(cand_flip, session, args, crop, ccrop,
                                    crop_size, rows)
        want = mut_tick
        if fd and fd["tick"] == want:
            print("  PASS flip: first divergence at tick %d (mae %s)"
                  % (fd["tick"], fd["mae"]))
        else:
            failures.append("flip: first_divergence=%s want tick %d" % (fd, want))
        shutil.rmtree(cand_flip, ignore_errors=True)

        print("SELF-TEST 3/3 truncation (expect skipped == 1)")
        last_rel = rows[-1][0]
        last_tick = rows[-1][1]

        def write_trunc(tmp):
            for ext in IMG_EXTS:  # remove ALL exts or the resolver fallback masks it
                lp = os.path.join(tmp, "frames",
                                  stem_of(last_rel) + ext)
                if os.path.lexists(lp):
                    os.remove(lp)

        cand_trunc = make_tmp_cand(write_trunc)
        p2, s2, fd2 = compare_sessions(cand_trunc, session, args, crop, ccrop,
                                       crop_size, rows)
        if len(s2) == 1 and len(p2) == len(rows) - 1:
            print("  PASS truncation: skipped=1, pairs=%d (want %d)"
                  % (len(p2), len(rows) - 1))
        else:
            failures.append("truncation: skipped=%d pairs=%d (want 1 / %d)"
                            % (len(s2), len(p2), len(rows) - 1))
        shutil.rmtree(cand_trunc, ignore_errors=True)

        if failures:
            for f in failures:
                print("SELF-TEST FAIL: %s" % f, file=sys.stderr)
            sys.exit(1)
        print("SELF-TEST PASS (identity + flip + truncation)")
        sys.exit(0)

    pairs, skipped, first_divergence = compare_sessions(
        args.candidate, args.golden, args, crop, ccrop, crop_size, rows)
    report = emit(pairs, skipped, first_divergence, args)

    if args.expect_pairs is not None and report["pairs"] != args.expect_pairs:
        print("FAIL: pairs=%d != expected %d (coverage pin)"
              % (report["pairs"], args.expect_pairs))
        sys.exit(3)
    sys.exit(2 if first_divergence else 0)


if __name__ == "__main__":
    main()
