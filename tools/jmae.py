#!/usr/bin/env python3
"""jmae — the same pairs goldendiff scores, measured past the golden's own
compression.

  tools/jmae.py CANDIDATE_DIR GOLDEN_DIR [--vm-manifest PATH]
      [--crop-golden X1,Y1,X2,Y2] [--crop-candidate X1,Y1,X2,Y2]
      [--slide N] [--shift-candidate N] [--blur N] [--json OUT] [--limit N]

WHY. The golden masters are 4:2:0 JPEGs of a dithered 256-colour picture;
their compression alone costs about 5.2 MAE against the exact original
(measured 2026-11-28 on a static classroom frame of bioclass: 5.21 by
re-encoding the port's own frame with the golden's tables and subsampling;
5.33 golden against the port, the same per-channel split and the same
10.8% of pixels over 24). So an MAE against the golden cannot show
"virtually 1:1", however exact the port is.

WHAT. Pairing is goldendiff's law, unchanged — each manifest row's tick
with the candidate at tick + shift, the best raw MAE within ±slide — so
the pairs are the very ones goldendiff reports. For each pair:
  raw    the ordinary MAE (what goldendiff reports);
  jmae   the candidate frame first JPEG-encoded with THIS golden frame's
         own quantisation tables and subsampling, then decoded, so the
         compression is paid on both sides;
  blurN  with --blur N: both sides box-blurred N times after that step.
         Two encoders realise a high-frequency texture differently (the
         golden re-encoded with its own tables is still 0.7 from itself),
         so what survives the blur is structure, the part that can be
         right or wrong in the port.
Measured on that static frame: the golden's texture and the port's
correlate at 0.78 in phase with equal energy and differ by 0.36 blurred —
the same picture; the raw 5.3 is the golden's compression.

EXIT: 0 when a report was produced, 1 on an operational error.
"""
import argparse, io, json, os, sys
import numpy as np
from PIL import Image, ImageFilter, JpegImagePlugin


def read_manifest(path):
    rows = []
    with open(path) as f:
        for i, line in enumerate(f):
            line = line.rstrip("\n")
            if not line.strip():
                continue
            parts = line.split("\t") if "\t" in line else line.split()
            if len(parts) < 2:
                continue
            try:
                tick = int(parts[-1])
            except ValueError:
                print(f"SKIP non-integer tick on manifest line {i + 1}: {parts[-1]!r}",
                      file=sys.stderr)
                continue
            rows.append((parts[0], tick))
    return rows


def jpeg_through(img, qtables, sampling):
    """The compression acts on the whole captured picture, as it did on the golden."""
    buf = io.BytesIO()
    img.save(buf, "JPEG", qtables=qtables, subsampling=sampling)
    buf.seek(0)
    return Image.open(buf).convert("RGB")


def blurred(img, n):
    for _ in range(n):
        img = img.filter(ImageFilter.BoxBlur(1))
    return img


def main():
    ap = argparse.ArgumentParser(
        description="goldendiff's pairs, measured past the golden's JPEG")
    ap.add_argument("candidate_dir")
    ap.add_argument("golden_dir")
    ap.add_argument("--vm-manifest", help="manifest path (default: <golden>/vm_manifest.tsv)")
    ap.add_argument("--crop-golden", default="316,87,956,542")
    ap.add_argument("--crop-candidate", default="0,5,640,460")
    ap.add_argument("--slide", type=int, default=0)
    ap.add_argument("--shift-candidate", type=int, default=0)
    ap.add_argument("--blur", type=int, default=0,
                    help="also box-blur both sides N times and report that MAE")
    ap.add_argument("--json", help="write every pair to this file")
    ap.add_argument("--limit", type=int, help="at most the first N manifest rows")
    a = ap.parse_args()

    cg = tuple(int(v) for v in a.crop_golden.split(","))
    cc = tuple(int(v) for v in a.crop_candidate.split(","))
    manifest = a.vm_manifest or os.path.join(a.golden_dir, "vm_manifest.tsv")
    rows = read_manifest(manifest)
    if a.limit:
        rows = rows[:a.limit]
    if not rows:
        print("operational error: empty manifest", file=sys.stderr)
        return 1

    bkey = "blur%d" % a.blur
    pairs, skipped, cache = [], 0, {}
    for jpg, tick in rows:
        gpath = os.path.join(a.golden_dir, jpg)
        if not os.path.exists(gpath):
            skipped += 1
            continue
        gim = Image.open(gpath)
        qtabs, sampling = gim.quantization, JpegImagePlugin.get_sampling(gim)
        grgb = gim.convert("RGB")
        g = np.asarray(grgb.crop(cg), dtype=np.float64)
        best = None
        for d in range(-a.slide, a.slide + 1):
            ct = tick + a.shift_candidate + d
            cpath = os.path.join(a.candidate_dir, "frames", f"t{ct:05d}.png")
            if not os.path.exists(cpath):
                continue
            if ct not in cache:
                cache[ct] = Image.open(cpath).convert("RGB")
            c = np.asarray(cache[ct].crop(cc), dtype=np.float64)
            if c.shape != g.shape:
                continue
            raw = float(np.abs(c - g).mean())
            if best is None or raw < best[0]:
                best = (raw, ct)
        if best is None:
            skipped += 1
            continue
        raw, ct = best
        jimg = jpeg_through(cache[ct], qtabs, sampling).crop(cc)
        row = {"tick": tick, "golden": jpg, "candidate_tick": ct,
               "raw": raw, "jmae": float(np.abs(np.asarray(jimg, dtype=np.float64) - g).mean())}
        if a.blur:
            bj = np.asarray(blurred(jimg, a.blur), dtype=np.float64)
            bg = np.asarray(blurred(grgb.crop(cg), a.blur), dtype=np.float64)
            row[bkey] = float(np.abs(bj - bg).mean())
        pairs.append(row)
        cache = {k: v for k, v in cache.items() if k >= ct}   # keep memory flat

    if not pairs:
        print("operational error: no pairs", file=sys.stderr)
        return 1
    raws = np.array([p["raw"] for p in pairs])
    js = np.array([p["jmae"] for p in pairs])
    print(f"pairs={len(pairs)} skipped={skipped} "
          f"raw_mean_mae={raws.mean():.6f} raw_max_mae={raws.max():.6f} "
          f"jmae_mean={js.mean():.6f} jmae_median={np.median(js):.6f} "
          f"jmae_p90={np.percentile(js, 90):.6f} jmae_max={js.max():.6f}")
    key = bkey if a.blur else "jmae"
    vals = np.array([p[key] for p in pairs])
    if a.blur:
        print(f"{key}_mean={vals.mean():.6f} {key}_median={np.median(vals):.6f} "
              f"{key}_p90={np.percentile(vals, 90):.6f} {key}_max={vals.max():.6f}")
    print(f"worst pairs by {key}:")
    for p in sorted(pairs, key=lambda p: -p[key])[:12]:
        extra = f" {bkey}={p[bkey]:.2f}" if a.blur else ""
        print(f"  tick={p['tick']:5d} golden={p['golden']} ours=t{p['candidate_tick']:05d} "
              f"raw={p['raw']:.2f} jmae={p['jmae']:.2f}{extra}")
    if a.json:
        with open(a.json, "w") as f:
            json.dump({"candidate": a.candidate_dir, "golden": a.golden_dir,
                       "shift_candidate": a.shift_candidate, "slide": a.slide, "blur": a.blur,
                       "pairs": pairs, "skipped": skipped,
                       "raw_mean_mae": float(raws.mean()), "jmae_mean": float(js.mean()),
                       "structure_mean": float(vals.mean()) if a.blur else None}, f)
    return 0


if __name__ == "__main__":
    sys.exit(main())
