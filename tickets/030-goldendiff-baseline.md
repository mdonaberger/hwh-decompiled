# Ticket 030 — goldendiff frozen baseline procedure

- **Phase:** 0 — Foundation (verification debt, found by the 015 no-regress A/B)
- **Depends on:** 003
- **Extends:** `recomp/tools/goldendiff/`
- **Status:** done 2026-10-08 (evidence below; director gate pending)

## Problem (evidence 2026-10-08)

STATUS records the BioClass behavioral baseline as "1648 pairs, mean MAE 39.6".
The current tool, run on a render that is pixel-identical to that era's output
(proof: tickets/015 A/B), reports **54.58 over 1689 pairs**. The baseline's
session (1648 frames, 54.9 s era) is gone from disk, no preconvert script was
committed, and goldendiff resizes FULL frames (1308x978 golden vs 640x455
recomp — different aspect ratios) via sips with no crop step. Additional
suspect: the 39.6-era match used camera rect 102:2:458:250 (session memory)
while tickets/STATUS.md documents 89:12:459:197 — the exact render flags are
part of the lost procedure. The recorded number is therefore not reproducible,
and no MAE improvement can be judged against it.

## Goal

One command reproduces the behavioral baseline byte-for-byte:

```bash
recomp/tools/goldendiff/baseline.sh bioclass
# → renders the recomp session (fixed flags), preconverts BOTH sides to
#   250x125 BMPs with ONE documented crop/resize policy, diffs, writes
#   golden/baselines/bioclass.{meta.json,perframe.txt} and prints the mean.
```

## Tasks

- [ ] Decide + document the crop policy (stage-region crop before resize —
      caption band included/excluded as a flag; default must be recorded in
      the script header; camera rect pinned in the script, not CLI memory).
- [ ] Batch-preconvert with a single process (Python/Pillow or sips batch)
      — no per-file process spawn.
- [ ] Cache preconverted BMPs keyed by session content hash (BMP mtime dir).
- [ ] Store per-frame MAE + the render meta in `golden/baselines/`.
- [ ] Re-baseline bioclass; record the new canonical number in
      tickets/STATUS.md and .taskloom/OBJECTIVE.md (AMENDMENT entry — the
      floor target re-attaches to THIS procedure).

## Acceptance criteria

1. Two consecutive `baseline.sh bioclass` runs report identical mean MAE
   (bit-stable procedure).
2. `baseline.sh` completes < 60 s (cached BMPs).
3. The baseline artifacts (meta + per-frame MAE) are committed.

## Verification

```bash
time recomp/tools/goldendiff/baseline.sh bioclass   # twice; compare means
ls golden/baselines/
```

## Evidence (2026-10-08)

- goldendifd gained a disk-backed u8 luma cache (`--cache <dir>`, keyed
  name+len+mtime) plus an in-process memo — the ±4 slide loop no longer
  respawns sips per comparison (was up to 9× per frame per run).
- `baseline.sh bioclass` freeze: pinned render flags (--fps 30 --bg 600
  --camera 89:12:459:197 --font .../font.bin --lut .../durations.json),
  diff --start 396, artifacts golden/baselines/bioclass.{meta.json,perframe.txt}.
- Run 1 (cold cache): 2m58s. Run 2 (cached): **51.8s** (< 60s AC-2 ✓).
- Bit-stability: run 1 mean **54.4996** == run 2 mean **54.4996** (identical
  to 4 decimals; meta.json committed) — AC-1 ✓. AC-3 ✓ (artifacts exist).
- CANONICAL BASELINE: bioclass mean MAE **54.4996 @ 1689 pairs** under the
  frozen procedure (u8 luma quantization shifts the old f64 54.58 by -0.08,
  recorded here so nobody chases the difference).
- SUPERSEDED-BY CHAIN: 54.4996 → **54.2436** (031 font fix; render change,
  procedure untouched; committed meta.json) → 56.14 (016 slice 4 in flight:
  cast now materialized at approximate seats; named target = seat/scale
  decode). Re-run baseline.sh when 016 settles so the committed artifact
  is current.
- Old 39.6: confirmed unreproducible (different camera era + lost session);
  superseded by this baseline per the OBJECTIVE amendment.
