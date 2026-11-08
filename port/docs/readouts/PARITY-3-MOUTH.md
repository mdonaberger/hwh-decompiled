# Readout — PARITY-3 (mouth/idle static holds during golden speech)

## Summary
Extended the post-crossing mouth law (`dispatch.rs::arm_after_text_crossing`):
it no longer gates on the tts-dir injection flow. Injected paras keep the
FINAL-window + per-phoneme viseme stream; LUT-bound and floored spoken paras
now arm the same uniform word-slot mouth over their display window
(`timeline.line_display_window()` — bound window, or speech_open+floor for a
floored para) and record their actual slices into the `--mouth-table`
evidence table. Directions never arm (silent by law). Caption pages remain
injection-gated (the LUT page paths are the no-injection caption source —
untouched, zero-delta). LUT-bound paras re-arm the identical uniform arm the
op-7 already installed (same window/slot/text), so the demo's golden-verified
mouth law is unchanged. The floor-bioclass render went from 0 armed timelines
to 396 table rows / 25 armed timelines.

## Evidence
- Baseline reproduction: HEAD render (bioclass.hhi + durations.json),
  f00995 vs f01005 and all 100 consecutive pairs in ticks 960-1060: zero
  changed pixels (>40 RGB-sum) — full static hold confirmed.
- After the fix, floored-window render (durations.json, all paras floored —
  PARITY-1 un-landed): window 428..450 shows 11/22 consecutive pairs
  changing; window 820..842 changes. `--mouth-table` prints 25 armed
  timeline(s), rows like `So Susan, are you ready to cut up Mr. Froggie?
  428..450 0 2 2` (uniform word-slot slices).
- LUT-bound simulation (durations copy with the para's text as one key, so
  the walk binds a real LUT window 1365..1457): mouth animates on the
  9-tick uniform word-slot cadence — changes at 1365, 1374, 1383, …, bbox
  x 125-138 y 121-130 (mouth region), 13 pairs inside the window. Once
  PARITY-1 binds the real LUT windows this path is the production one.
- Files: scratch renders under `port/target/p3b` / `port/target/p3c`
  (uncommitted scratch).

## Files changed
- `port/crates/hwh-logic/src/dispatch.rs` — `arm_after_text_crossing` law
  extension + doc comment (only this function).

## Issues / risks
- At HEAD-without-PARITY-1 bioclass paras are floored (22-tick structural
  windows), so the port's speech windows do not coincide with golden's
  (968-1060 etc.); the mouth animates on the PORT's windows. The ticket's
  probe (non-zero delta inside golden LUT window 968-1060) fully lands only
  with PARITY-1's real window binding — verified here via the simulated
  binding; re-check after PARITY-1 lands.
- Mouth viseme identities stay the uniform word-slot fallback for
  non-injected paras (the demo's byte-identical golden law); per-phoneme
  streams remain injection-only. Golden-side cadence is therefore
  approximate — the ticket explicitly allows this ("viseme identities may
  remain approximate").
- Idle cadence (non-speech idle cel movement) is NOT addressed — the ticket
  title mentions idle, but its observed evidence and acceptance are
  mouth-during-speech-windows only.

## Handoff to re-measure lane
Re-run the frozen bioclass chain after PARITY-1 + PARITY-2 land (this fix's
residual contribution only shows once windows register with golden). The
probe to re-use: render consecutive frames inside a bound window and diff
(>40 RGB-sum); expect non-zero mouth-region deltas on a ~word-slot cadence.

## Suggested decision
accept — law extended as specified, gates reported in PROGRESS round 80.
