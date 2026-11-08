# Readout — PARITY-BIOCLASS (golden parity re-measure at HEAD, round 76)

## Summary

Re-measured the bioclass golden parity baseline at HEAD (7e21e569) with the
frozen wave-33 procedure and triaged the deltas. The frozen chain
(`golden/baselines/bioclass.meta.json` @ ab432d88: sips crop 16,48,1296,964 →
455×640 → 125×250, BT.601 u8 luma, ±4 slide, --start 396) survives only in
git (recomp/tools/goldendiff @ 2b0987ef, deleted by c06d3131); the current
`port/tools/goldendiff` is a different tool (manifest/tick pairing for the
2 fps VM sessions, full-resolution crop window, no 125×250 chain). I rebuilt
the frozen tool verbatim from 2b0987ef as a standalone crate, rendered
bioclass at HEAD with the current toolchain (`hwh-play --video` — 1 tick = 1
frame @ 30 tps, f{TICK:05}.png; only `--lut` survives from the old render
flags: `--fps/--bg/--font` are internalized at HEAD), and re-measured.
**HEAD mean 9.9539 vs freeze 8.5206 (+1.4333, +16.8%)**: 1179 rows worse,
510 better. Regressions triaged to three root causes → tickets PARITY-1/2/3.

Golden-side interpretation (flagged, evidence-backed): the frozen resampler
recipe (crop x1=1296, y1=964) is authored for the 1308×978
`original-bioclass` 30 fps capture (its own meta: playback_start_s 13.23 =
diff_start 396); it cannot apply to the `bioclass-vm-capture` session (2 fps,
1280×768, 400 frames — the crop exceeds its geometry and 2 fps cannot produce
the 1:1 1689-pair table). The ticket's "VM capture" reading is honored as
"the golden VM session frames"; `bioclass-vm-capture/` was not overwritten
and remains the incident-capture auxiliary.

## Method

1. Render: `port/target/release/hwh-play bioclass.hhi --video
   port/target/gd-render-bioclass-head/frames --video-end 1688 --lut
   golden/macos9/sessions/original-bioclass/durations.json --walk-log …`
   → walk ticks 0..1814, 1699 files; pruned to exactly f00000..f01688
   (1689 files) so the frozen tool's `n = min(golden, recomp+396)` clip lands
   on the identical golden range 396..2084 (1689 pairs, same as freeze).
2. Diff: frozen goldendiff @ 2b0987ef, args `--start 396 --crop-golden
   16,48,1296,964 --cache port/target/gd-cache`; cache pre-warmed in parallel
   (Python port of the exact sips chain, same cache keys).
3. **Byte-verification of the pre-warm**: deleted 9 port + 5 golden cache
   entries; the frozen tool recomputed them cold through its own sips chain;
   the resulting table was `cmp`-identical to the deliverable (three runs).
4. Outputs (baseline NOT overwritten): `golden/baselines/bioclass.perframe.head.txt`,
   `golden/baselines/bioclass.perframe.head.json`. Row shape unchanged:
   `<golden idx> <port idx/tick> <mae.4>`; port idx = tick (tick-indexed video).

Pairing sanity: mode of `golden_idx − port_idx` is 400 in BOTH tables
(freeze: 1460/1689 rows at 400; head: 1531/1689), same ±edge spread — the
timeline registration is intact, deltas are content, not slide artifacts.

## Before/after (the deliverable table)

| span (golden idx) | rows | freeze MAE | HEAD MAE | Δ mean | verdict |
|---|---|---|---|---|---|
| 396-819 (ticks 0-419, intro) | 424 | 8.6536 | 10.0223 | **+1.369** | WORSE — title card held 0..391 (PARITY-2) + captions late (PARITY-1) |
| 820-1220 (ticks 420-820) | 401 | 8.6909 | 8.3130 | **−0.378** | BETTER — static-scene fidelity landed (cel/registration/palette work) [INFERENCE: attribution] |
| 1221-1392 (ticks 821-992) | 172 | 8.4884 | 8.3793 | −0.109 | BETTER (small) |
| 1393-1456 (ticks 993-1056) | 64 | 8.5697 | 9.4170 | **+0.847** | WORSE — golden "So Susan" speech window vs static port (PARITY-1+3) |
| 1457-1515 (ticks 1057-1115) | 59 | 9.7880 | 9.6060 | −0.182 | BETTER (small) |
| 1516-2084 (ticks 1116-1684) | 569 | 8.1743 | 11.6319 | **+3.458** | WORST — port plays Gus entrance/restage ~300-580 ticks before golden (PARITY-1) |
| **total** | **1689** | **8.5206** | **9.9539** | **+1.433** | worse 1179 / better 510 |

Worst single rows: golden idx 2063-2084 (Δ up to +5.03) — the tail, where the
port's early Gus/restage staging sits over golden's still-seated class.

## Deltas → root causes (tickets written)

- **PARITY-1-timeline-lut-unbound.md** (High): freeze `--lut` bound paras to
  durations.json absolute golden ticks (`bind_para_segments`); HEAD `--lut`
  only feeds tts-dir injections → bioclass runs floored structural windows
  (22-tick minimums). Captions late at play start; dialog/walk events drift
  early; Gus entrance visible at tick ~1220-1500 vs golden > 1780 (outside
  the compared window). Evidence: walk.tsv vs LUT mapping table, caption
  present/absent at probe ticks, delta step series, port static holds.
- **PARITY-2-title-window.md** (High): op-9 "Biology Class" rendered ticks
  0..391; golden title band luma 76.9 flat through the whole capture (title
  cleared pre-click; nothing observable ≥ tick 0). Freeze law held
  style×30 = 120 ticks and left span A at the floor. HEAD's sentinel
  ("next line unit's arrival", bioclass T1: 391) inherits PARITY-1's unbound
  cadence; demo's golden-verified anchor (3180..3240) unaffected.
- **PARITY-3-mouth-idle-static-holds.md** (Normal): golden mouths animate
  inside LUT windows (diff bbox x228-257 y310-323 during "So Susan");
  port frames are byte-static (f00995 vs f01005 zero-diff) — mouth tables
  exist only for injected paras since the sidecar doctrine landed. Floor
  residual across all spans.

## Issues / risks

- The frozen tool no longer exists in-tree; the head numbers depend on a
  rebuild-from-git (command recorded in the meta `measurement_tool` field).
  If bioclass re-freezing becomes routine, the chain should be restored as a
  mode of `port/tools/goldendiff` (separate ticket-worthy decision; NOT done
  here to avoid touching a measuring tool mid-measurement).
- `--video` needs the output dir to pre-exist (the post-walk `create_dir_all`
  runs after the walk's first write attempt fails) — cosmetic tool bug,
  worked around, not fixed (out of lane).
- sips quirk found while composing visuals: plain `sips -s format bmp` on an
  indexed PNG emits headerless bytes; the resample path is fine. The frozen
  tool only uses the resample path — measurement unaffected.
- The gates at the end of this round ran the standard three commands once;
  totals in PROGRESS round 76.

## Handoff to ENGINE/TIMELINE lane

The three PARITY tickets carry the fix directions and acceptance probes.
Constraint reminders: only golden-observable behavior is ground truth (the
original's bioclass title window pre-click is unobservable — restore the
freeze shape, don't invent); re-freeze law = all plays improve or hold; after
fixes land, re-run this exact chain (tool @ 2b0987ef + `--video-end 1688` +
prune to 1689 files) and record the new head table under a fresh name —
`bioclass.perframe.head.txt` stays as THIS round's record.

## Suggested decision

**course-correct**: the corpus rounds (50-75) demonstrably improved static
scene fidelity (span B), but the timeline/caption/title laws regressed
against the frozen pins. Land PARITY-1 first (it also unblocks PARITY-2's
sentinel), re-measure, then PARITY-3.
