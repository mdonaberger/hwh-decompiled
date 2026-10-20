#!/usr/bin/env python3
"""geom_probe.py — the 005 geometry-retry verdict probe (w60).

Mechanical adjudication of the wave-59 no-mount recipe's improve-or-hold gate
(recomp/target/w59-geom/FINDINGS.md section 4), against the frozen pin
005 5.0950 @281 (golden/baselines/005.meta.json).

Two independent gates, both required for a verdict:

  1. TRACE GATE (--walk-trace PATH, optional but the recipe's precondition):
     the fresh render's walk_trace.tsv must byte-match the fixed-engine
     reference window (the w34/w35-era kit trace, preserved at
     golden/macos9/sessions/user-corpus-captures/005-lut/walk_trace.tsv):
       - char-3 rows in [3360,3401]: staged collapse x2 + arm
         `arm 3360 3 -72 69 257 68 41 walk_to` + exactly 41 steps
         (x = -64+8k, y=69; arrival row 3401 = 257,68)
       - char-1 rows at 3555 unchanged (the charge-law class, w34; the fix
         must not touch them)
       - no other char-3 arm/step rows anywhere
     The recipe gates the landing on this trace, "not MAE" (PROGRESS.md
     wave-34 law, per w59-geom FINDINGS section 1).

  2. MAE VERDICT (--fresh PATH): join the fresh 005 perframe against the
     frozen baseline per-frame on (tick, golden-frame) and branch:
       IMPROVE  fresh_mean <  baseline_mean      -> LAND (re-freeze)
       HOLD     fresh_mean == baseline_mean      -> LAND (pixel-neutral)
       WORSEN   fresh_mean >  baseline_mean      -> PACKET, do NOT land
     (the w35 precedent: Walk005L reverted at +0.016 — PROGRESS.md:1234-1241)

Row law: only the walk window's paired rows may move. MOVABLE rows are the
perframe rows whose render frames cover render ticks 3361..3419, where the
frozen build has Matt walking from the wrong anchor (726->257, 59 steps,
ticks 3361..3419) while the fixed build walks the script pin (-72,69 ->
257,68, 41 steps, ticks 3361..3401). Every OTHER row is STRICT: byte-identical
MAE at the same tick, because the fix is keyed (play 005, char 3, arm 3360)
and must default-return None for every non-005 path (w59-geom FINDINGS 4.5).

Exit codes: 0 IMPROVE/HOLD (or PASS with no --fresh), 1 WORSEN, 2 INVALID
(trace gate failed, or a STRICT row moved = unintended pixels moved).

Stdlib only. Reads only; never writes; never touches recomp/target/gd-cache.
"""

import argparse
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]

DEFAULT_BASELINE = REPO / "golden/baselines/005.perframe.txt"
DEFAULT_KIT_TRACE = (
    REPO / "golden/macos9/sessions/user-corpus-captures/005-lut/walk_trace.tsv"
)

# --- Enumerated rows (w60-blast/expected.md section 2; cites inline) --------
# key = perframe row tick (render frame). Golden state is read at golden tick
# = the paired golden frame number (col 2); frozen state at render tick = col 1
# (recomp/target/gd-w58-005/walk_trace.tsv). Floor 2.3283 = the measured
# matched-scene plateau, baseline rows 3426..3531 (8 rows exactly 2.3283:
# Matt standing at (257,68) both sides, wrong-art cels included) — the
# position-law floor for this scene.
FLOOR = 2.3283
MOVABLE = {
    3366: "both Matts offscreen (frozen x=686 > 640 view, golden x=-48 < 0); "
    "expected hold (any movement = cel-edge/balloon slack, small)",
    3381: "frozen (565,46) vs golden (72,69), both onscreen -> improve",
    3396: "frozen (443,53) vs golden (192,69), both onscreen -> improve",
    3411: "frozen walking (322,63), 8 ticks from arrival (3419) vs golden "
    "arrived standing (257,68) since 3401 -> improve (largest single row)",
}

# Kit-trace law rows (byte-exact, from the kit walk_trace.tsv).
KIT_ARM = ("arm", "3360", "3", "-72", "69", "257", "68", "41", "walk_to")
KIT_WINDOW_TICKS = range(3360, 3402)  # 3360..3401 inclusive
KIT_ARRIVAL_TICK = 3401
KIT_CHARGE_TICK = 3555  # char-1 collapse pair: the w34 charge class


def parse_perframe(path):
    """Parse a goldendiff perframe file -> (rows, header_lines).

    rows: list of (tick:int, golden_png:str, mae_str:str).
    Header: 'pairs N' / 'mean M' / 'skipped K' (golden/baselines/005.perframe.txt).
    """
    rows, header = [], []
    with open(path, "r", encoding="utf-8") as fh:
        for i, line in enumerate(fh):
            line = line.rstrip("\n")
            if not line:
                continue
            parts = line.split()
            if i < 3 and parts[0] in ("pairs", "mean", "skipped"):
                header.append(line)
                continue
            if len(parts) != 3:
                raise SystemExit(
                    f"INVALID: malformed perframe row in {path}:{i + 1}: {line!r}"
                )
            rows.append((int(parts[0]), parts[1], parts[2]))
    return rows, header


def mean_of(rows):
    return round(sum(float(m) for _, _, m in rows) / len(rows), 4)


def parse_walk_trace(path):
    out = []
    with open(path, "r", encoding="utf-8") as fh:
        for i, line in enumerate(fh):
            line = line.rstrip("\n")
            if not line or i == 0:  # header: kind tick char rest...
                continue
            out.append(tuple(line.split("\t")))
    return out


def check_trace_gate(fresh_path, kit_path, problems):
    """Byte-compare the fresh trace's char-3 window + char-1 charge rows
    against the kit reference. Appends human-readable problems."""
    kit = parse_walk_trace(kit_path)
    fresh = parse_walk_trace(fresh_path)

    # char-3 window rows: collapse(3360) pair + arm + 41 steps
    kit3 = [r for r in kit if len(r) > 2 and r[2] == "3" and r[0] in ("collapse", "arm", "step")
            and KIT_WINDOW_TICKS[0] <= int(r[1]) <= KIT_WINDOW_TICKS[-1]]
    fresh3 = [r for r in fresh if len(r) > 2 and r[2] == "3" and r[0] in ("collapse", "arm", "step")
              and KIT_WINDOW_TICKS[0] <= int(r[1]) <= KIT_WINDOW_TICKS[-1]]
    kit1 = [r for r in kit if len(r) > 2 and r[2] == "1" and int(r[1]) == KIT_CHARGE_TICK]
    fresh1 = [r for r in fresh if len(r) > 2 and r[2] == "1" and int(r[1]) == KIT_CHARGE_TICK]

    if not fresh3:
        problems.append("trace: no char-3 window rows at all in the fresh trace")
    for label, k, f in (("char-3 window [3360,3401]", kit3, fresh3),
                        (f"char-1 charge rows @{KIT_CHARGE_TICK}", kit1, fresh1)):
        if k != f:
            problems.append(f"trace: {label} differs from the kit reference:")
            for i in range(max(len(k), len(f))):
                kr = k[i] if i < len(k) else None
                fr = f[i] if i < len(f) else None
                if kr != fr:
                    problems.append(f"    kit:   {kr}")
                    problems.append(f"    fresh: {fr}")

    arms = [r for r in fresh3 if r[0] == "arm"]
    steps = [r for r in fresh3 if r[0] == "step"]
    if arms != [KIT_ARM]:
        problems.append(f"trace: char-3 arm rows must be exactly {[KIT_ARM]}, got {arms}")
    if len(steps) != 41:
        problems.append(f"trace: expected exactly 41 char-3 step rows, got {len(steps)}")
    else:
        for idx, r in enumerate(steps):
            t, x, y, k = int(r[1]), int(r[3]), int(r[4]), int(r[5])
            exp_t = 3361 + idx
            exp_x = 257 if t == KIT_ARRIVAL_TICK else -64 + 8 * (idx)
            exp_y = 68 if t == KIT_ARRIVAL_TICK else 69
            if (t, x, y, k) != (exp_t, exp_x, exp_y, idx + 1):
                problems.append(
                    f"trace: step law violated at row {r}: expected "
                    f"(tick {exp_t}, x {exp_x}, y {exp_y}, k {idx + 1})"
                )
                break

    extra = [r for r in fresh if len(r) > 2 and r[2] == "3" and r[0] in ("arm", "step")
             and not (KIT_WINDOW_TICKS[0] <= int(r[1]) <= KIT_WINDOW_TICKS[-1])]
    if extra:
        problems.append(
            "trace: unexpected char-3 arm/step rows outside the 005 window "
            f"(the fix is keyed (3,3360) and must not walk anything else): {extra[:4]}"
        )


def main():
    ap = argparse.ArgumentParser(description="005 geometry-retry verdict probe")
    ap.add_argument("--fresh", type=Path, help="fresh 005 perframe from the A/B render")
    ap.add_argument("--baseline", type=Path, default=DEFAULT_BASELINE)
    ap.add_argument("--walk-trace", type=Path, help="fresh render's walk_trace.tsv")
    ap.add_argument("--kit-trace", type=Path, default=DEFAULT_KIT_TRACE)
    args = ap.parse_args()

    base_rows, _ = parse_perframe(args.baseline)
    base_map = {t: (png, m) for t, png, m in base_rows}
    problems = []

    print(f"baseline: {args.baseline}  rows={len(base_rows)}  mean={mean_of(base_rows):.4f}")

    if args.walk_trace:
        check_trace_gate(args.walk_trace, args.kit_trace, problems)

    verdict = None
    if args.fresh:
        fresh_rows, _ = parse_perframe(args.fresh)
        fresh_map = {t: (png, m) for t, png, m in fresh_rows}
        if len(fresh_rows) != len(base_rows):
            problems.append(
                f"perframe: row count changed: baseline {len(base_rows)} vs fresh {len(fresh_rows)}"
            )
        missing = [t for t, _, _ in base_rows if t not in fresh_map]
        if missing:
            problems.append(f"perframe: fresh file missing baseline ticks: {missing[:8]}")

        moved_strict, movable_report = [], []
        for t, png, m in base_rows:
            if t not in fresh_map:
                continue
            fpng, fm = fresh_map[t]
            if fpng != png:
                problems.append(f"perframe: pairing changed at tick {t}: {png} -> {fpng}")
                continue
            if t in MOVABLE:
                d = round(float(fm) - float(m), 4)
                movable_report.append((t, png, m, fm, d))
            elif fm != m:
                moved_strict.append((t, png, m, fm))

        print(f"\nenumerated rows (floor {FLOOR:.4f}, the matched-scene plateau, "
              "baseline rows 3426..3531):")
        print(f"{'tick':>6}  {'golden':>12}  {'current':>8}  {'fresh':>8}  {'delta':>8}  expectation")
        for t in sorted(MOVABLE):
            png, m = base_map[t]
            fm = fresh_map[t][1] if t in fresh_map else "?"
            d = round(float(fm) - float(m), 4) if fm != "?" else float("nan")
            print(f"{t:>6}  {png:>12}  {m:>8}  {fm:>8}  {d:>+8.4f}  {MOVABLE[t]}")

        if moved_strict:
            problems.append(
                "perframe: STRICT rows moved (fix is keyed to the 005 walk window; "
                "unintended pixels changed):"
            )
            for t, png, m, fm in moved_strict[:12]:
                problems.append(f"    tick {t} {png}: {m} -> {fm}")

        base_mean, fresh_mean = mean_of(base_rows), mean_of(fresh_rows)
        delta = round(fresh_mean - base_mean, 4)
        print(f"\nmean: baseline {base_mean:.4f}  fresh {fresh_mean:.4f}  delta {delta:+.4f}")
        if not problems:
            if fresh_mean < base_mean:
                verdict = "IMPROVE"
            elif fresh_mean == base_mean:
                verdict = "HOLD"
            else:
                verdict = "WORSEN"

    if problems:
        print("\nINVALID — pre-gates failed; no MAE verdict:")
        for p in problems:
            print(f"  - {p}")
        return 2

    if verdict is None:
        print("\nTRACE GATE: PASS (matches the kit reference window; "
              "charge rows unchanged)")
        return 0

    action = {
        "IMPROVE": "LAND — improve-or-hold satisfied; re-freeze 005 "
        "(update golden/baselines/005.{perframe.txt,meta.json}); "
        "coordinate the bioclass HARD gate run",
        "HOLD": "LAND — pixel-neutral at the metric (improve-or-hold); "
        "same re-freeze steps as IMPROVE",
        "WORSEN": "PACKET, DO NOT LAND — file the E5-style ruling packet "
        "(per-row ledger above, net delta, art-floor attribution); "
        "the lane's remaining mass is the art half (CloudMounter)",
    }[verdict]
    print("TRACE GATE: PASS" if args.walk_trace
          else "TRACE GATE: not run (no --walk-trace)")
    print(f"VERDICT: {verdict} vs {base_mean:.4f} @281 -> {action}")
    return 0 if verdict in ("IMPROVE", "HOLD") else 1


if __name__ == "__main__":
    sys.exit(main())
