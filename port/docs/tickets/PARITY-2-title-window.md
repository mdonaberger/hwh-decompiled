# PARITY-2 — bioclass op-9 scene title "Biology Class" held on screen for 391 ticks (golden shows none)

- **Reported by**: GoldenParity (org-mode generalist lane, re-measure round 76)
- **Assignee**: engine/timeline lane (timeline.rs title sentinel law)
- **Priority**: High (span golden idx 396-819: freeze 8.6536 → HEAD 10.0223, Δ+1.369/frame over 424 frames)
- **Ground truth**: golden/baselines/bioclass.perframe.txt + golden/macos9/sessions/original-bioclass/frames

## Observed regression

The play's first line fires `<< 9 4 Biology\sClass\0 0 >>` (bioclass.hhi,
chunk 0 line 1: op-18 shot + op-5 sound 1026 + op-9 title, style 4). At HEAD
the title card renders from tick 0 through tick 391 (walk.tsv row 0: `title
0..391`); the golden capture shows **no title anywhere after the click**.

## Evidence (pixels + ticks)

- **Golden title band** (crop-space cache rows 74-92 = display rows ~120-185,
  the op-9 text row): luma mean **76.9, constant**, at EVERY sampled golden
  frame from g=380 (12.67s, pre-click) through g=796 (26.5s), and still 76.9
  at every spot-check across all spans (g 1000/1400/1900/2050). Max luma
  unchanged (252 = chrome). The original never displays "Biology Class" in
  the observable window — the scene was entered before the recording's click
  (playback_start_s 13.23), so the original's own title flash predates g=396.
- **Port title band**: luma mean **90.1, constant** from tick 0 to tick ~380,
  dropping to 85.4 at tick 397 — the bright title text is present for exactly
  the walk.tsv title row 0..391, then clears.
- Visual: golden vs port at golden idx 500 (tick 100) — port shows the yellow
  "Biology Class" bitmap text mid-frame over the classroom; golden does not
  (`/tmp/parity-viz/band_500_t100.png`, cited in readout PARITY-BIOCLASS.md).
- **Freeze behavior**: freeze-era law was "a Title additionally holds
  style·TICKS_PER_SEC (op-9 arg: demo `<<9 2 …>>` = 2s — measured title card
  3180..~3240)" (`recomp/crates/hwh-app/src/bin/play_hhi.rs:1714` @ 2b0987ef)
  → bioclass style 4 ⇒ 120-tick hold from the line's fire. The freeze
  baseline rows at golden idx 396-516 are flat at the 8.6 floor (8.6261,
  8.6260, …) — **no title penalty existed at the freeze**, so the freeze-era
  port did not hold the title into the observed window either (and the
  freeze-era stage-op deferral decided its fire point separately).

## Root cause

`port/crates/hwh-logic/src/timeline.rs` title law ("THE title SURFACE's
visible-window sentinel", ~lines 149-154): "Every NON-final text-less title
has [the next line unit's arrival] (bioclass T1: 391; demo T2: 3240)". The
bioclass T1 sentinel inherits the **unbound line cadence** — 391 is row 1's
floored arrival (see PARITY-1), not a golden number. The demo T2 sentinel
(3240) is golden-verified; the bioclass T1=391 hold is not, and it directly
contradicts the golden pixels (no title ≥ click).

## Fix direction (parity law)

- The observable golden bounds the law: **no bioclass title may be visible at
  tick ≥ 0 of the capture** (golden proves the title cleared before the
  click). Any hold that reaches the golden-observable window is a bug.
- Restore the freeze-era shape (hold = style×30 from the title's own gate,
  gated by the stage-op deferral law) unless a VM/golden capture grounds a
  different bioclass-specific window; do NOT derive the window from the
  unbound line cadence (PARITY-1 dependency).

## Acceptance

- [ ] Port title band (cache rows 74-92) equals golden's 76.9-flat within
      noise at golden idx 396-819 probe ticks (0, 100, 300, 391, 397).
- [ ] demo title behavior unchanged (golden title2 anchor 3180..3240 intact;
      `--first-shot-check` PASS).
- [ ] Head span-A delta closes toward the freeze pin; re-measure recorded.
