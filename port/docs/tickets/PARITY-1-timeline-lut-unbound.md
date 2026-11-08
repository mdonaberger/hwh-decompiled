# PARITY-1 — bioclass script-line scheduling unbound from the golden LUT (caption/dialog/walk timing drift, then breakage)

- **Reported by**: GoldenParity (org-mode generalist lane, re-measure round 76)
- **Assignee**: engine/timeline lane (timeline.rs / paras.rs / hwh-play `--lut`)
- **Priority**: High (largest single regression: Σ+1967 MAE over 569 frames)
- **Ground truth**: golden/baselines/bioclass.perframe.txt (ab432d88 freeze) + golden/macos9/sessions/original-bioclass/{frames,durations.json}

## Observed regression

HEAD mean 9.9539 vs freeze 8.5206 (+1.4333). Worst span **golden idx 1516-2084
(= play ticks ~1116-1684): freeze 8.1743 → HEAD 11.6319 (Δ+3.458/frame)**;
secondary span golden 1393-1456 (ticks ~993-1056): 8.5697 → 9.4170 (Δ+0.847).

## Evidence (pixels + ticks)

- **Golden at golden idx 1900 (≈ play tick 1503)** shows Susan's caption
  "but I'm probably going to pass out or throw up before I make the first cut"
  on the theater band — exactly its LUT window (durations.json seg 11:
  ticks 1371..1514). Seated class, no Gus.
- **Port at tick 1500** (comparison frame `port/target/gd-render-bioclass-head/frames/f01500.png`):
  NO caption; Gus's entrance already staged (Gus standing waving front-left,
  purple-cap kid standing right). In golden, Gus's entrance (op-15 `-88,50` /
  op-3 → `51,36`, bioclass.hhi line "What's up dudes?") cannot start before
  LUT tick ~1780 — **outside the entire compared window** (golden idx ≤ 2084 ≈
  tick 1684). The port fires it ~300-580 ticks early.
- **Port-side timing table** (`port/target/gd-render-bioclass-head/walk.tsv`)
  vs the LUT: intro narration runs at port ticks 391-428 ("para(floored)");
  the golden LUT puts it at ticks 0..112 (durations.json seg 0, playback_start_s
  13.23 = click = tick 0). Down the play, every line runs on a derived
  structural cadence (22-tick minimum holds: walk.tsv rows 11-15, 20-23) that
  drifts against the golden-measured windows, then breaks order entirely
  (Gus at 1503 vs golden ≥1780).
- **Port static holds**: `f00995.png` vs `f01005.png` have ZERO changed pixels
  (>40 RGB-sum threshold, full frame) while golden moves (mouth/activity) —
  the port has nothing scheduled when golden has speech.
- **Delta step series**: port-vs-golden front-left band (grid x20-60, cache
  rows 74-115) steps 9.1 → 27.9 exactly at golden idx 1400 (port tick 1000,
  inside port row 10 "Good morning class" 842-1097) — golden-side speech
  activity ("So Susan" LUT 968-1060) vs a port holding a static frame.

## Root cause

The freeze-era `play_hhi --lut` **bound bioclass's para windows to the golden
LUT**: `recomp/crates/hwh-app/src/bin/play_hhi.rs` @ 2b0987ef —
`parse_durations_json` + `bind_para_segments(&text, &lut, &mut used)`,
"bound paras walk absolute golden ticks" (baseline render_flags included
`--lut golden/macos9/sessions/original-bioclass/durations.json`).

At HEAD, `hwh-play --lut` only feeds **injected** para windows (tts-dir flow:
`RuntimeWindows::with_injections` + `set_duration_injections`); without
`--tts-dir` the walk falls back to structural windows (`para_window` /
`PARA_WINDOWS` is demo.hhi-only data — `port/crates/hwh-logic/src/paras.rs:52`
keys are Gary/Lilly phone-call text) floored to 22-tick minimums. Bioclass
therefore renders with **no golden-anchored timing at all**.

## Fix direction (parity law: never improve away, restore the observable)

Restore LUT-bound para timing for non-injected plays: bind each bioclass line
to its durations.json segment by para-text identity (the freeze's
`bind_para_segments` law), walking absolute golden ticks; fall back to the
structural floor only for lines the LUT does not cover (bioclass LUT ends
mid-line-4, seg 14 `end: null` — the remainder legitimately uses the derived
cadence). The head table must be re-struck after the fix per the re-freeze
law.

## Acceptance

- [ ] Port caption state (present/absent + text identity) matches the LUT at
      probe ticks 0, 50, 1503 (golden idx 396, 446, 1900).
- [ ] Gus entrance staging does not appear before the golden-observable bound
      (no Gus in ticks 1116-1684 for bioclass).
- [ ] bioclass head mean improves toward the freeze pin (all-improve-or-hold);
      re-measure with the frozen tool and record the delta in a readout.
