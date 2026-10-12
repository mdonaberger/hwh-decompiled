# OBJECTIVE — taskloom loop for the Hollywood High bit-perfect recomp

## Verbatim request

> begin looping and continuing until the bit-perfect rebuild is achieved for all of
> the HWH binaries and passes all honest tests. The idea is to just continue the
> ticket dev process, work on bugs, then refine, document, iterate, and only move on
> once you've made and confirmed progress.

## Refined objective

Continue the existing ticket process (`tickets/001–029`, per `PLAN.md`) from the
current frontier (tickets 015/016 — animation records, movement + actor state — the
enumerated residual of the first full BioClass goldendiff match at MAE 39.6) until
the recomp plays the `.hhi` corpus behaviorally bit-perfect against the original:
frames, non-speech audio, and events all diff-clean per the goldendiff tool, with
every honest test green. Work one ticket at a time: implement, verify against the
decomp, test, document, gate through the director, then advance. Do not declare
victory on intention — every step leaves executed-green evidence.

"Bit-perfect" per PLAN.md = behavioral match verified by golden capture (the
user-recorded BioClass session is the active oracle; a demo.hhi capture is still an
external dependency — see Out of scope / blockers). Tickets blocked on hardware or
user-provided artifacts stay honestly `blocked` with the blocker documented; they do
not get faked green and do not silently vanish.

## Acceptance criteria (each must be command-provable)

1. `cd recomp && cargo test --workspace` — 0 failures, 0 ignored-tests-hiding-failures
   (suite grows from the 65-test baseline as tickets land).
2. Every ticket `tickets/001–029` that is implementable on this machine reaches a
   `done` status recorded in its file with executed-green evidence per its own
   Verification section; the per-function ledger `recomp/PROGRESS.md` flips
   corresponding rows to `matched`.
3. BioClass behavioral match: `tools/goldendiff` between the recomp BioClass session
   and the original user-recorded session reports mean MAE at the documented capture
   floor (dither/blur; blur-close measured ≈ 28.6 vs the 39.6 baseline) with zero
   timing drift (flat MAE across the timeline) and zero enumerated structural
   mismatches (actor placement, overlay, captions) remaining.
4. demo.hhi end-to-end regression: `play_hhi` on `demo.hhi` completes and emits
   frames/audio/events without error after every landed ticket (regression smoke).
5. Ticket 029 certification gates (goldendiff exit 0 on the corpus in LUT mode,
   match reports committed, zero waivers) hold for every script that has a golden
   capture available; scripts lacking captures are listed with their exact missing
   artifact in STATUS.md.
6. Documentation stays true: STATUS.md/CHANGELOG.md/LEARNINGS.md updated at every
   ticket transition; no claim of green without the observed output recorded.

## Out of scope (external dependencies — documented, not faked)

- Ticket 002 (Win98 SE QEMU golden capture): no Win98 image on this machine.
- demo.hhi original recording (ticket 017's oracle): Mitch records it when available
  (memory: user drives when automation struggles).
- Installing piper/espeak-ng/kokoro TTS engines (tickets 020–022) if installation
  requires network approval or large downloads — attempt, and honestly BLOCKED if
  the machine lacks them and network installs are declined.
- Obtaining `the_exchange/` play files (ticket 029's third script — none exist on
  disk; archived copies were removed).

## Loop mechanics

- Canonical ticket definitions live in `tickets/` (do not duplicate here; this
  loop's PROGRESS.md board references them by number).
- Completion gate = final director audit over OBJECTIVE.md criteria 1–6, then
  `state: complete`, LOOP_ACTIVE.md removed.
- The one legitimate mid-loop stop: `.taskloom/BLOCKED` naming exactly what a human
  must provide (captures, engines, decisions).

## AMENDMENT 1 (2026-10-08, ticket 030)

Criterion 3's "documented capture floor" target re-attaches to the FROZEN
baseline procedure (recomp/tools/goldendiff/baseline.sh; u8 luma + sips
resampler; artifacts in golden/baselines/). The 2026-10-07 "MAE 39.6"
baseline is superseded: its session and procedure were not reproducible
(canonical procedure today = mean MAE 54.4996 @ 1689 pairs on the unchanged
render; the delta vs the ad-hoc 54.58 f64 measurement is u8 quantization,
recorded in tickets/030). The floor target (~28.6 blur-close equivalent)
must be re-derived under the frozen procedure before "at floor" claims are
made; until then criterion 3 progress is judged as mean-MAE DECREASES under
the frozen procedure with the per-frame artifacts committed.

## AMENDMENT 2 (2026-10-10, goldendiff golden-side content alignment)

The frozen goldendiff procedure (recomp/tools/goldendiff/baseline.sh) gains
`--crop-golden <x0,y0,x1,y1>` (exclusive x1/y1). When set — bioclass pins
16,48,1296,964, the game-window content rect of the 1308×978 golden capture —
the golden frame is converted to BMP, cropped to the rect in memory, resampled
by sips onto the recomp canvas geometry (640×455), and only then run through
the unchanged common 250×125 step. Why: the v1 comparison squashed the full
golden window (incl. OS chrome) and the 640×455 recomp stage onto the same
250×125 canvas, applying a 2.2%x/7.5%y aspect stretch plus an OS-chrome
penalty measured at 21.3% of v1 residual — enough to INVERT registration
decisions: the corrected registration scores 42.87 under v1 but 13.71 under
v2 (current tree measured 2026-10-10: 34.97 v1 vs 29.79 v2). Cache safety: luma-cache filenames
and temp BMP names carry the crop tag ("-c<params>"), so v1-cached entries
are never reused for v2 or vice versa. Absent the flag, goldendiff is
bit-identical to v1. ALL chain numbers recorded above (AMENDMENT 1 chain
54.4996 → 34.9666) are v1-procedure numbers; the v2 chain starts at the
re-baseline under the new flag.

AMENDMENT 2026-10-11 (run 20261011-1519): baseline re-frozen 12.0279 →
11.3658 @1689 — stage-port presentation law landed (bg 1:1 at 250 rows +
unconditional 3-row chrome band); frozen procedure unchanged (same flags,
sips chain, --start 396, crop-golden). Prior re-freezes: 12.90 (0036 clip-era
start state) → 12.0744 (1306 scene-rect clip) → 12.0279 (1403 pagination) →
11.3658 (1519 chrome).

AMENDMENT 2026-10-11 (run 20261011-1630): baseline re-frozen 11.3658 →
8.0461 @1689 — theater-backdrop law landed (MAIN.RF Im08 961+962 painted
below the port via the engine SetImage slot path). Frozen procedure
unchanged. The ≤8.0 gate in ticket 002 was mis-derived (nearest-2x MAD
confused with the goldendiff metric); corrected expectation 7.7-8.1,
landed 8.0461 — recorded per judge ruling 003.

AMENDMENT 2026-10-11 (run 20261011-1825): baseline re-frozen 8.0461 →
7.9396 @1689 — caption atlas swapped to the evidence-derived hybrid
(Times New Roman-14 glyphs + golden-carved advances; generator
tools/font_extract/gen_times14_gadv.py; sha 1666b5db…). Frozen procedure
unchanged; --font now font-times14-carvedadv.bin (font.bin bytes swapped,
old helv13-s090 preserved alongside). Determinism is machine-bound
(PIL/FreeType + system TNR.ttf) — re-run sha+chain gates on any other
machine.
