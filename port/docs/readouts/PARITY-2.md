# Readout — PARITY-2 (op-9 "Biology Class" title held 0..391; golden shows none ≥ tick 0)

## Summary

Decoded the title-clear ground truth from the golden original-bioclass frames
and replaced the bioclass title window law. The old law bound the visible
window to the opening line's "bed-gated completion 391" — which the ticket
showed to be the unbound line cadence (PARITY-1 dependency). The golden
frames prove the real shape: the theater stages the scene and draws the
title while WAITING for the user's click (frames p00036–p00385 show it),
and the title clears when playback begins — frame 386, BEFORE the recording's
playback_start_s 13.23 (= frame 396.9). The walk window IS playback, so the
play-open title is never visible at tick ≥ 0. Implemented as the PLAY-OPEN
POSTER law: a text-less op-9 in the play's OPENING line unit arms its overlay
already-expired (`until = draw tick`); demo anchors (R3 inline-text draw,
title2 3180..3240, THE END persist) and the op-8 v100 opener titles (jjfood
golden f010: title VISIBLE during playback) are untouched. Executor pacing
unchanged (walk row 0 stays `title 0..391`).

## Evidence

- **Golden title presence, per frame** (original-bioclass/frames, 3691 frames;
  yellow-pixel count in the title text zone — crop 16,48,1296,964 → resize,
  rows 30–60/cols 30–90 of the 125×250 cache, threshold R>150∧G>130∧B<120):
  - g1–g385: 267–285 yellow px (title VISIBLE; stage blank g30–33, title
    redraws g36 — the play-open wait, pre-click).
  - **g385 → g386: 282 → 168 (THE CLEAR).** Constant 167–168 through g469+
    (no re-draw).
  - durations.json `playback_start_s: 13.23` = frame 396.9 → the clear
    precedes playback start by ~11 frames; **no frame ≥ 386 carries the
    title** — the old dispatch comment's "bed-gated completion 391" window
    was a cadence artifact, and even 391 is past the click in capture space.
  - Visual: `/tmp/h385.png` (title up) vs `/tmp/h31.png` (blank wait) vs
    golden g400 (cleared, first caption).
- **Port render after the fix** (`hwh-play bioclass.hhi --frames … --lut
  durations.json`): title-band luma and yellow count CONSTANT at probe ticks
  0, 15, 100, 105, 300, 315, 390, 391, 397, 405, 420 (band 87.89 flat,
  yellow 200 flat — fixed classroom content; the composed frame carries the
  theater surround so absolute levels differ from the golden window capture;
  flatness is the parity signal). Visual `/tmp/port_t0.png` (tick 0: staged
  classroom, NO title) matches golden g400.
- **Re-measure** (frozen goldendiff @ 2b0987ef rebuilt from git to
  /tmp/gd-frozen; args `--start 396 --crop-golden 16,48,1296,964 --cache
  port/target/gd-cache`; render pruned to f00000..f01688 = 1689 pairs;
  NOTE: PARITY-1's LUT binding landed in the workspace mid-round, so this
  number is the combined head): **total mean MAE 9.9539 → 9.1324**.
  Span A (396–819): **10.0223 → 9.2342** (probe rows: g396 10.0995→9.1694,
  g496 10.0990→9.1694, g696 10.1521→9.3042, g787 9.4667→9.2119). PARITY-1's
  own round-78 re-measure on the settled merged tree records total 9.2227
  (same span A 9.2342) — the total difference is tree state at diff time
  (their full settle vs my mid-round run); span A, the PARITY-2 span,
  agrees exactly. Residual over the freeze pin (8.6536) is PARITY-1
  caption/window timing + PARITY-3 static mouths — the title penalty
  (bright text ticks 0..391) is gone.
- **Gates**: `cargo test --workspace --release` **983 passed / 0 failed /
  29 ignored**; `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH
  SELF-CHECK). Clippy showed 2 warnings at dispatch.rs:752 and paras.rs:656
  at this round's run — NOT from this lane (PARITY-1's in-flight edits;
  round 76 recorded 0). CLOSED by PARITY-1's round-78 settle: merged-tree
  gates green — tests **987/0/29**, clippy `--workspace --all-targets`
  **0**, first-shot-check PASS (`port/docs/readouts/PARITY-1-TIMELINE-LUT.md`).
- Byte note: the op-9 arm lives in the ported dispatch law (dispatch.rs
  op-9, readout 002 §1 + scout-fseriallaws LAW #1); the MAIN16.DLL
  play-executor's title-arm bytes remain un-decoded [VERIFY-bytes] — the law
  here is grounded in the golden pixels, which the ticket permits ("unless a
  VM/golden capture grounds a different bioclass-specific window" — it does:
  clear at frame 386).

## Files changed

- `port/crates/hwh-logic/src/state.rs` — new stream-context field
  `play_open_line` (+ law doc).
- `port/crates/hwh-logic/src/dispatch.rs` — op-9 arm: the play-open-poster
  `until = draw tick` case; walk feeds `state.play_open_line = li == 0`;
  LAW #1 close_line comment updated (bioclass 391 citation corrected).
- `port/crates/hwh-logic/src/timeline.rs` — `TITLE_PERSIST_TICKS` doc: the
  play-open exception + the corrected anchors.

## Issues / risks

- A hypothetical v100 play with a TEXT-LESS op-9 in its opening line has no
  corpus case; the law is scoped to the op-9 arm only (op-8 opener titles
  never pass it) — flagged [VERIFY] in the state.rs doc.
- The re-measure is confounded with PARITY-1's landed LUT binding (same
  workspace). If the CEO wants the PARITY-2 delta isolated, re-run the diff
  at `git stash` of paras.rs/dispatch.rs binding sites — not done here
  (mid-round sibling edits; isolating would have required reverting a
  sibling's landed work).
- Golden frames g1–g29 show the title too (count 267–270) with band luma
  74.15 — the capture started mid-wait; irrelevant to the walk window.

## Handoff to CEO / PROGRESS round 79

Record: total 9.9539 → 9.1324 (combined with PARITY-1's binding), span A
10.0223 → 9.2342, title cleared pre-click per golden frame 386. Next
residuals in span A are PARITY-1 caption/window timing and PARITY-3 static
mouths; clippy re-run owed after PARITY-1 settles.

## Suggested decision

Accept — golden-cited law, render verified, tests + first-shot-check green;
course-correct only if the CEO wants the PARITY-2 delta measured in
isolation from PARITY-1's binding.
