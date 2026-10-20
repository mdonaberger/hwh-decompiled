#!/usr/bin/env python3
"""probe_windows.py — per-window scored-row movement for the W56 title lane.

Compares a fresh perframe diff (BASE -> POST) against the title card windows
pre-registered in recomp/target/w56-title/expected.md and reports, per window:
improve/worsen/flat row counts and means, guard-row movement (the rows that must
NOT move: pre-fire and post-clear samples), and the projected play-mean movement
vs the frozen baseline mean.

Input format = whatever `tools/goldendiff --out` emits (and the frozen
golden/baselines/*.perframe.txt, same shape): header lines whose first token is
not an integer (`pairs N`, `mean X`, optional `skipped N`, ...), then one row per
scored pair: `<tick> <recomp-frame-name> <mae>`.

Usage:
    probe_windows.py BASE POST [--play NAME]... [--eps E] [--quiet]

Plays are per-play perframe files (one play per file, like the frozen baselines).
Exit status: 0 = every baked gate holds (windows improve, guards hold, byte gates
byte-identical, projected movement inside the expected band); 1 = any gate fails.
Stdlib only.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

# --- Baked windows (expected.md §1/§4; tick ranges are [lo, hi) in port ticks) ---
# (window name, lo, hi)
WINDOWS: dict[str, list[tuple[str, int, int]]] = {
    "005": [("open(+reprise-union)", 6, 381), ("THE END (unscored)", 4200, 4320)],
    "philned": [("open", 35, 300)],
    "jjfood": [("open", 6, 126)],
    "demo": [("open", 0, 300), ("school", 3180, 3242)],
}
# Rows that must hold still: (pre-fire guards, post-clear guards)
GUARDS: dict[str, tuple[list[int], list[int]]] = {
    "005": ([0], [381, 396]),
    "philned": ([5, 20], [305]),
    "jjfood": ([0], [126]),
    "demo": ([], [300, 315, 3242]),
}
# pairs count + frozen mean + expected play-mean movement band (clean..mechanical)
FROZEN: dict[str, tuple[int, float, tuple[float, float]]] = {
    "005": (281, 5.2729, (-0.20, -0.18)),
    "philned": (506, 4.9335, (-0.116, -0.088)),
    "jjfood": (435, 7.8723, (-0.025, -0.022)),
    "demo": (181, 3.4463, (-0.021, -0.016)),
}
# Byte-identical gates: play -> baseline file that must not change at all.
# bioclass: the card window [0, 396) ends exactly at diff_start 396 -> the card
# can never touch a scored row; the file must be byte-identical.
BYTE_GATE_BASELINE = "bioclass"


def parse_perframe(path: str | Path) -> tuple[dict[int, float], dict[str, str]]:
    """Return ({tick: mae}, {header: value})."""
    rows: dict[int, float] = {}
    headers: dict[str, str] = {}
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            parts = line.split()
            if not parts:
                continue
            try:
                tick = int(parts[0])
            except ValueError:
                headers[parts[0]] = parts[1] if len(parts) > 1 else ""
                continue
            if len(parts) < 3:
                headers[f"malformed@{tick}"] = line.strip()
                continue
            try:
                rows[tick] = float(parts[-1])
            except ValueError:
                headers[f"malformed@{tick}"] = line.strip()
    return rows, headers


def fmt(x: float) -> str:
    return f"{x:+.4f}"


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("base", help="baseline perframe txt (golden/baselines/<play>.perframe.txt)")
    ap.add_argument("post", help="fresh perframe txt from the A/B run")
    ap.add_argument("--play", action="append", default=[],
                    help="restrict to play(s); default: auto-detect from --base filename")
    ap.add_argument("--eps", type=float, default=1e-3,
                    help="guard hold tolerance in MAE (default 1e-3)")
    ap.add_argument("--quiet", action="store_true", help="only print failures + summary")
    args = ap.parse_args(argv)

    base_rows, base_h = parse_perframe(args.base)
    post_rows, post_h = parse_perframe(args.post)

    plays = args.play or []
    if not plays:
        stem = Path(args.base).stem.lower()
        plays = [p for p in FROZEN if p in stem] or (
            [BYTE_GATE_BASELINE] if BYTE_GATE_BASELINE in stem else [])
        if not plays:
            print("error: could not infer play from basename; pass --play", file=sys.stderr)
            return 2

    failures: list[str] = []
    for play in plays:
        if play == BYTE_GATE_BASELINE:
            same = Path(args.base).read_bytes() == Path(args.post).read_bytes()
            if not args.quiet or not same:
                print(f"[{play}] byte gate: {'IDENTICAL' if same else 'DIFFERS'}")
            if not same:
                failures.append(f"{play}: byte gate violated (bioclass.perframe.txt must be byte-identical)")
            continue
        if play not in FROZEN:
            print(f"error: unknown play {play}", file=sys.stderr)
            return 2
        pairs, frozen_mean, (band_lo, band_hi) = FROZEN[play]

        def rowstr(t: int) -> str:
            b = base_rows.get(t)
            p = post_rows.get(t)
            if b is None or p is None:
                return f"tick {t}: MISSING (base={b} post={p})"
            return f"tick {t}: {b:.4f} -> {p:.4f} ({fmt(p - b)})"

        print(f"[{play}] frozen mean {frozen_mean:.4f}, pairs {pairs}")
        total_delta = 0.0
        matched = 0
        for t in sorted(set(base_rows) & set(post_rows)):
            total_delta += post_rows[t] - base_rows[t]
            matched += 1
        missing = len(base_rows) - matched
        if missing:
            print(f"  !! {missing} base rows absent from post (paired over {matched})")

        for wname, lo, hi in WINDOWS.get(play, []):
            wt = [t for t in base_rows if lo <= t < hi]
            if not wt:
                line = f"  window {wname} [{lo},{hi}): 0 scored rows (expected unscored)"
                if "unscored" not in wname:
                    failures.append(f"{play}/{wname}: no baseline rows inside window")
                print(line)
                continue
            imp = sum(1 for t in wt if post_rows[t] < base_rows[t] - 1e-9)
            wor = sum(1 for t in wt if post_rows[t] > base_rows[t] + 1e-9)
            flat = len(wt) - imp - wor
            mb = sum(base_rows[t] for t in wt) / len(wt)
            mp = sum(post_rows[t] for t in wt) / len(wt)
            print(f"  window {wname} [{lo},{hi}): rows {len(wt)} "
                  f"improve {imp} worsen {wor} flat {flat} | mean {mb:.4f} -> {mp:.4f} ({fmt(mp - mb)})")
            if wor:
                worst = max(wt, key=lambda t: post_rows[t] - base_rows[t])
                failures.append(f"{play}/{wname}: {wor} window rows worsen (worst {rowstr(worst)})")
            if imp == 0:
                failures.append(f"{play}/{wname}: no window row improved")

        pre_g, post_g = GUARDS.get(play, ([], []))
        for t in pre_g + post_g:
            kind = "pre-fire" if t in pre_g else "post-clear"
            b = base_rows.get(t)
            p = post_rows.get(t)
            if b is None or p is None:
                print(f"  guard {kind} {rowstr(t)}")
                failures.append(f"{play}: guard {kind} tick {t} missing")
                continue
            d = p - b
            tag = "HOLDS" if abs(d) <= args.eps else ("improved" if d < 0 else "WORSENED")
            if not args.quiet or tag == "WORSENED":
                print(f"  guard {kind} {rowstr(t)}  {tag}")
            if abs(d) > args.eps and d > 0:
                failures.append(f"{play}: guard {kind} tick {t} worsened {fmt(d)}")

        projected = frozen_mean + total_delta / pairs
        delta = projected - frozen_mean  # negative = improvement
        inside = band_lo - 1e-6 <= delta <= band_hi + 1e-6
        print(f"  play movement: {fmt(delta)} (projected mean {projected:.4f}); "
              f"expected band [{band_lo:+.4f},{band_hi:+.4f}] -> "
              f"{'INSIDE' if inside else 'OUTSIDE'}")
        if not inside:
            failures.append(f"{play}: projected movement {delta:+.4f} outside "
                            f"[{band_lo:+.4f},{band_hi:+.4f}]")

    if failures:
        print(f"\nFAIL ({len(failures)}):")
        for f in failures:
            print(f"  - {f}")
        return 1
    print("\nPASS: all baked window/guard/byte gates hold.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
