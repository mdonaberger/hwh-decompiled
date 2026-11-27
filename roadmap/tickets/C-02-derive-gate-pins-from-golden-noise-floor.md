# C-02 — Derive the DONE-gate per-frame pins from the golden-side noise floor
Stage: 5 Convergence · Depends on: M-02 · Blocks: C-03, C-04..C-12, D-03 · Size: M

## Why
The existing pins in `golden/baselines/*.meta.json` (bioclass 8.5206 @ 1689 pairs, demo 4.6981, 005 7.4340, philned 6.0825, jjfood 9.7092) were produced by the swept `port/` renderer and the swept goldendiff (`golden/baselines/bioclass.meta.json`: commit ab432d88, resampler "sips … 455 640 → 125 250 luma"). They are not evidence for the recomp (HANDOFF.md:78). The owner decided (2026-11-26, PLAN.md:1184-1197, "option (b)") that the gate is derived only from the ORIGINAL: capture-noise floor between two captures of the same play, plus a justified margin. A candidate render must never set its own bar.

## Background the implementer needs
- Two captures of bioclass: `golden/macos9/sessions/bioclass-vm-capture/` (1280×768 QEMU, 400 JPG frames at 2 fps, `vm_manifest.tsv`, `timestamps.tsv`, `meta.txt`) and `golden/macos9/sessions/original-bioclass/` (1308×978 screen recording, 3,691 frames, `durations.json`, `lines.json`, `spans.json`, `lut.tsv`, `analysis/biofloor2`).
- The 1280×768 game plane: 640×455 at (378,103). The 1308×978 game plane is NOT yet measured (PLAN.md:1189-1190): find it by the same frame-line method (locate the game window's border rows/columns on several frames), record the rect.
- JPEG floor is real: MAE ~5–40 between lossless and capture (PLAN.md:1134-1137).
- Old-pin family note: luma250-bil ≈ 4.53/4.57 vs pins 3.4979/3.5241 (PLAN.md:1193-1195). The exact old filter needs the swept tool — owner call; do NOT pursue without written sign-off.

## Do
1. Measure the 1308×978 game-plane rect; write it, with the frame numbers used, into a new section "Golden plane geometry" of `docs/convergence-ledger.md` (C-01).
2. Pair the two bioclass captures in time (use `durations.json` segment starts and the VM `play click` epoch in `bioclass-vm-capture/meta.txt`); bring both to the 640×455 game plane using one fixed, documented geometric mapping (no per-frame alignment search).
3. Run M-02 goldendiff golden-vs-golden over the paired set. Record per-frame MAE distribution (median, p90, p99, max) and mean. That is the floor.
4. Set margin = the measured steady-state separation documented in PLAN.md:1191-1193 (≈ +7 RGB-MAE full-res) only if you can reproduce that separation from the stored pair; otherwise propose a margin with its derivation and STOP for owner sign-off.
5. For sessions with only one capture (demo, 005, jjfood, philned, theater-idle), write the rule: pin = that session's capture-floor estimate from its own static hold frames (consecutive identical-scene frames; JPEG noise only) + the same margin. Record which frames.
6. Write pins into the ledger table (C-01). Do NOT edit `golden/baselines/*` here — C-03 owns re-freeze.

## Done when
- Ledger has the 1308×978 rect, the floor statistics, the margin with derivation, and one pin per session group, each traceable to golden-only frames.
- Owner sign-off line recorded in PLAN.md (dated entry) for the margin.

## Verify
Re-run step 3 a second time; floor numbers identical to 4 decimals (determinism of the tool on fixed inputs).

## Risks / unknowns
- If the two bioclass captures are different engine versions (Mac player vs recording), the floor overstates noise. [VERIFY] via meta.
- Owner decision point: margin value; whether to recover the swept goldendiff from git (`git show 2b0987ef:recomp/tools/goldendiff/src/main.rs`) — CLAUDE.md forbids restoring swept trees unless the owner signs off.
