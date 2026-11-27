# C-01 — Establish the convergence loop protocol and the divergence ledger
Stage: 5 Convergence (PLAN.md §4 Stage 3 "goldendiff within pins", §5) · Depends on: M-02, M-03, M-04 · Blocks: C-04..C-21, D-03 · Size: S

## Why
Every C ticket repeats the same loop: measure → classify → root-cause → fix in HAL/lift → re-measure. Without one written protocol, a weaker implementer will "fix" MAE by tuning (changing crops, resamplers, thresholds, or forcing paths), which is forbidden (PLAN.md:1100-1102, 1393 risk R11). No goldendiff run on the recomp tree exists yet (HANDOFF.md:78).

## Background the implementer needs
- Measurement tool: the goldendiff produced by M-02. Baseline procedure: M-03. Divergence classes and their tags: M-04 (stage art, actors, captions, chrome/UI, timing/pacing, palette, plus capture-noise / renderer / TTS residual split per PLAN.md:1207-1211).
- Seam contract (PLAN.md:1223-1231): candidate frames are one 640×455 PNG per presented tick, tick-indexed; golden crop 640×455 at (378,103) in the 1280×768 VM plane; VM-capture tick mapping is tick = 15×(frame−9) (HANDOFF.md:78).
- Candidate capture env lives in `recomp/app/main_arm64.c:355-390` (`RECOMP_CAPTURE`, `RECOMP_CAPTURE_T0_MS`, ticks counted from play open). Deterministic clock: `HWH_DETERMINISTIC_TICK` (`recomp/hal/kernel16_mac.c:55-63`).
- Verdict hygiene (PLAN.md:1128-1132): a run that failed or did not happen is "no proof (blocked)", never "mismatch".
- Hard rules: never hand-edit `work/recomp/src/segNNN.c`; fixes go in `recomp/hal/*`, `recomp/shims/*`, `recomp/app/*`, `recomp/present/*`, or the lift tool / `tools/pcrecomp-patches/`. Every new HAL module or function opens with `// law: <carrier:lines>`.

## Do
1. Create `docs/convergence-ledger.md` with: (a) a one-paragraph statement of the loop below; (b) a table with one row per golden session group (bioclass, demo, 005, jjfood, philned, theater-idle, v100-unlock-gate, user-recording-1108, editor/shell stills) and columns: session dir, C ticket, gate pin (from C-02), latest mean_mae, pairs, first-divergence tick, verdict (pass / mismatch / no proof (blocked)), run date, binary git SHA; (c) a divergence-class table: class id, M-04 tag, sessions affected, owning C/R/F ticket, root cause (`path:line`), status.
2. Write the loop, in prose, as numbered steps in that doc: build (current build command, later P-01 `make`); run the M-01 drive for the session with capture on; run M-02 goldendiff with the frozen crop/tick law; record numbers in the ledger; run M-04 classification on the top divergent frames; for each class, find the first divergent tick, find the HAL call or lifted function responsible (trace with `RECOMP_TRACE` / `RECOMP_LOG_*` diagnostics), write the fix in host code, re-measure; append a dated PLAN.md entry.
3. Write the forbidden list explicitly in the doc: changing crop, resize, tick mapping, frame pairing, skip lists, thresholds, or pins to improve a number; adding any new `getenv` that forces a code path; editing generated C; re-freezing a baseline outside C-03.
4. State the acceptance rule per session: candidate mean_mae ≤ the C-02 pin; first-divergence tick non-decreasing vs the last frozen record; no new skipped pairs; pairs count not shrinking (PLAN.md:1177-1183).

## Done when
- `docs/convergence-ledger.md` exists with both tables (rows may read "no proof (blocked)") and the loop + forbidden list.
- A dated PLAN.md entry references it.

## Verify
`rg -n 'no proof \(blocked\)|forbidden' docs/convergence-ledger.md` returns lines from both sections.

## Risks / unknowns
- The exact goldendiff CLI is defined by M-02; quote it from that ticket's output, do not invent flags. [VERIFY]
- If M-04's class tags differ from the six names here, use M-04's names and keep a mapping row.
