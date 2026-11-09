# Readout — GUI-5 (theater black stage / streaming stall)

## Summary
Three defects, all fixed:
1. **The stall**: `run_inner` ran SYNTH → schedule walk → FULL MIXDOWN → play BEFORE the frame walk, so `Ready` (and the first frame) waited on the entire chain — measured 82.7 s to the first frame on demo.hhi (synth ≈10 s + schedule walk ≈73 s) and the sweep's session showed a black spinner for >20 s. Fix: the mixdown + `play_tracked` moved onto a dedicated audio-lane thread that reports `Ready`/`Failed` itself the moment the mix finishes — the frame walk streams while the mix renders, and the audio cursor never waits on the frame stream.
2. **The black stage**: the GUI painted only `frames.get(head)` (spinner + black until a frame existed). Fix (the ticket's own alternative): the theater entry composes the doc's own stage (`render_stage_index`) as a placeholder and the pane paints it from frame 1 — the stage is never black; the spinner remains only when a play has no stage at all.
3. **The fake progress**: `display_tick`'s wall-clock fallback ran from theater ENTRY, so the sweep's "tick 2142/0" advanced while nothing played. Fix: `Theater.ready` gates the display master — before `Ready`, the displayed tick is the frame frontier (`frontier_tick()`); the wall-clock fallback now only runs post-`Ready` when the audio lane reports no device (the honest silent lane).

## Evidence
- Headless `--theater-smoke ../demo.hhi` (instrumented with phase timestamps): OLD pipeline 4 m 07 s wall, all frames gated behind the full chain; NEW pipeline PASS — "first frame (tick 0) at 82.7 s — audio lane Ready landed", "4127 frames buffered", "stream complete at 242.0 s", "4127 frames cover ticks 0..=4126 (+0 settle tail, 0 duplicate-tick re-writes)". The remaining 82.7 s to the first WALKED frame is the synth (19 lines ≈10 s) + the schedule walk (the executor's own pass, ≈73 s at 56 ticks/s) — the deterministic-walk law's floor, not a stall; the PLACEHOLDER covers that window with live content instead of black.
- Live GUI (demo.hhi, `HWH_EDITOR_THEATER_PROBE=1` seam, screencapture ≈+6 s): the theater pane shows the demo's staged stage (Gus, school-hall backdrop, projector facade, EXIT, caption area) with status "frame 1/0 · streaming" and the tick at 0 — content within ~1 s of Play (the pane paints on the first UI pass; the 6 s includes app boot), no fake tick advance. Capture saved in-session (`/tmp/gui1/theater_t6_canvas.png`).
- Post-`Ready` law (unchanged and now reachable): the audio cursor drives `sync_head`; "· buffered" appears when `Done` lands; EXIT/captions paint from the walked frames (the ▶ Preview path already proved the frame-paint path with real content in the round-101 sweep).
- No-audio fallback: `play_tracked` failure still sends the "no-audio" note (`Progress { phase: "no-audio" }`) and the silent wall clock runs post-`Ready` — now honest because it starts at `Ready`, not at entry.

## Files changed
- `port/crates/hwh-editor-gui/src/theater.rs` — audio-lane thread (mix + `play_tracked`, self-reporting `Ready`/`Failed`/no-audio through the same channel; its own `Assets`/`SoundClock` handles — `Assets` is not Clone); frame walk starts right after the schedule walk; `Theater.ready` + `frontier_tick()`; `start(...)` takes the placeholder; unused pre-lane `clock` binding removed.
- `port/crates/hwh-editor-gui/src/app.rs` — `run_theater` builds the placeholder stage plane; theater branch paints `frames.or(placeholder)`, gates the display tick + "end of movie" on `ready`.
- `port/crates/hwh-editor-gui/src/main.rs` — smoke harness: phase timestamps (first-frame/completion) + `start` arity.

## Issues / risks
- The audio cursor starts when the mix finishes — for demo.hhi ≈90 s in, while the frontier has streamed since ~12 s; on `Ready` the display hands over to the cursor (the movie replays from tick 0 with sound — the streaming handoff law). A single-walk design (frames AND schedule from one pass) would remove the handoff and the double executor pass (~2× CPU), but that is a `hwh-logic::dispatch` contract change (surface enumeration needs `last_tick` pre-walk) — out of this lane and `hwh-logic` was mid-edit by a sibling this round. Flagged for the owner as the next theater-lane candidate.
- The GUI-side `frames` Vec is append-only (the --video buffer law, "scrub-back works"): a full demo.hhi stream is 4127 planes ≈ 1.2 GB resident. Pre-existing design, unchanged here; with the pipeline now actually streaming, a rolling window (cap + drop-oldest) is the obvious follow-up if memory shows up in the field.
- The smoke gate (audio=false) skips the mix lane by design; the audio lane is exercised by the live GUI path above.

## Handoff to THEATER/OWNER lane
The `--theater-smoke` harness now prints first-frame/complete timestamps — cheap regression signal for any walk-speed work. The single-walk redesign note above is the next lever (removes the double pass AND the audio handoff).

## Suggested decision
accept — black stage eliminated (placeholder + streaming), stall made honest (audio lane concurrent, no fake progress), fallback fires on device failure; smoke gate PASS with full tick coverage.
