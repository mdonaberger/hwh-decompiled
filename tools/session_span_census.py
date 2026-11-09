#!/usr/bin/env python3
"""Per-session span census over a goldendiff perframe table (PARITY-SESSIONS
lane, round 89).

Inputs: the session dir (golden VM frames), its vm_manifest.tsv and the
perframe table produced by port/tools/goldendiff (rows `<tick> <frame> <mae>`).
Outputs (stdout):
  * pairs/mean/skipped echo,
  * VM self-MAE quartiles (consecutive manifest-tick golden pairs at the
    capture's own stride — the capture's noise floor),
  * static runs (>=3 rows, self-MAE <= 2.5) with their port-side MAE means,
  * the worst contiguous bad runs (row MAE > 1.5 x session median, >= 3 rows),
  * the top-12 worst single rows.

Laws identical to the corpus RESID tooling (tools/corpus_residual_decomp.py):
crop 316,84,957,539, BT.601 luma, u8-rounded before MAE.
"""

import os
import sys

import numpy as np
from PIL import Image

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SES = os.path.join(REPO, "golden/macos9/sessions")
X0, Y0, X1, Y1 = 316, 84, 957, 539


def luma_crop(path):
    im = np.asarray(Image.open(path).convert("RGB"), dtype=np.float64)
    lum = 0.299 * im[:, :, 0] + 0.587 * im[:, :, 1] + 0.114 * im[:, :, 2]
    crop = lum[Y0:Y1, X0:X1]
    return np.rint(crop).astype(np.uint8)[:, :640]  # plane-side clip law


def runs(rows, pred, min_n):
    out = []
    for r in rows:
        on = pred(r)
        if out and out[-1]["end_i"] == r["i"] - 1 and on == out[-1]["on"]:
            out[-1]["end_i"] = r["i"]
            out[-1]["tick_end"] = r["tick"]
            out[-1]["items"].append(r)
        else:
            out.append(
                {
                    "on": on,
                    "start_i": r["i"],
                    "end_i": r["i"],
                    "tick_start": r["tick"],
                    "tick_end": r["tick"],
                    "items": [r],
                }
            )
    return [r for r in out if r["on"] and len(r["items"]) >= min_n]


def main(session_dir, perframe_path, manifest_path=None):
    base = os.path.join(SES, session_dir)
    if manifest_path is None:
        manifest_path = os.path.join(base, "vm_manifest.tsv")
    elif not os.path.isabs(manifest_path):
        manifest_path = os.path.join(REPO, manifest_path)
    mbase = os.path.dirname(manifest_path)  # jpg_path resolves against the manifest
    manifest = []
    for line in open(manifest_path):
        if line.strip():
            jpg, tick = line.split("\t")[:2]
            manifest.append((os.path.join(mbase, jpg.strip()), int(tick)))

    rows = []
    for line in open(perframe_path):
        parts = line.split()
        if len(parts) == 3 and parts[0].isdigit():
            rows.append({"i": len(rows), "tick": int(parts[0]), "mae": float(parts[2])})

    print(f"rows {len(rows)} mean {np.mean([r['mae'] for r in rows]):.4f} "
          f"median {np.median([r['mae'] for r in rows]):.4f}")

    # golden luma per row + self-MAE vs the NEXT manifest tick's frame
    gold = {}
    ticks_present = {r["tick"] for r in rows}
    tick_to_jpg = {t: j for j, t in manifest}
    ordered = [t for _, t in manifest if t in ticks_present]
    selfs = []
    for a, b in zip(ordered, ordered[1:]):
        if b - a != 15:
            continue
        ga = gold.setdefault(a, luma_crop(tick_to_jpg[a]))
        gb = gold.setdefault(b, luma_crop(tick_to_jpg[b]))
        selfs.append((a, float(np.mean(np.abs(ga.astype(np.int16) - gb.astype(np.int16))))))
    if selfs:
        vals = np.array([s for _, s in selfs])
        print(f"VM self-MAE n={len(vals)} quartiles "
              f"{np.percentile(vals, 25):.3f}/{np.percentile(vals, 50):.3f}/{np.percentile(vals, 75):.3f}")

    mae_by_tick = {r["tick"]: r["mae"] for r in rows}
    self_by_tick = dict(selfs)
    seq = [{"i": i, "tick": t, "mae": mae_by_tick[t], "self": self_by_tick.get(t, None)}
           for i, t in enumerate(ordered)]

    print("\nstatic runs (>=3 rows, self-MAE<=2.5) — port MAE inside capture-static spans:")
    for r in runs(seq, lambda x: x["self"] is not None and x["self"] <= 2.5, 3):
        m = np.mean([x["mae"] for x in r["items"]])
        print(f"  ticks {r['tick_start']:>5}..{r['tick_end']:<5} n={len(r['items']):>3} "
              f"port-MAE mean {m:.2f}")

    med = np.median([r["mae"] for r in rows])
    print(f"\nbad runs (>=3 rows, MAE > 1.5x median {med:.2f}):")
    for r in runs(seq, lambda x: x["mae"] > 1.5 * med, 3):
        m = np.mean([x["mae"] for x in r["items"]])
        print(f"  ticks {r['tick_start']:>5}..{r['tick_end']:<5} n={len(r['items']):>3} "
              f"mean {m:.2f} max {max(x['mae'] for x in r['items']):.2f}")

    print("\ntop-12 worst rows:")
    for r in sorted(rows, key=lambda x: -x["mae"])[:12]:
        sfx = f" self {self_by_tick[r['tick']]:.2f}" if r["tick"] in self_by_tick else ""
        print(f"  tick {r['tick']:>5} mae {r['mae']:.4f}{sfx}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else None)
