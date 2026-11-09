# GUI-5 — theater streaming leaves the stage black until buffering completes (speech synth stalls frame delivery)
- **Summary**: Entering theater mode with demo.hhi, the port's theater pane shows a spinner + progress bar while frames stay 0-buffered for >20 s ("synthesizing speech 19/19…" then "tick 2142/0 · frame 1/0 · streaming"): the canvas paints nothing. The original paints the stage live from tick 0 (theater-idle goldens show the running stage, and playback-frame captures f00001+ show continuous content).
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane (hwh-editor-gui / theater pipeline)
- **Priority**: High

## Background
Round-101 sweep, capture `port/docs/captures/gui-sweep/theater-live2.png` (cropped pane `theater-pane.png`). Sequence: 🎬 Play movie → status band "orchestrating → synthesizing speech 19/19…"; 20 s later the blue status bar reads "tick 2142/0 · frame 1/0 · streaming" and the stage below is black. `t.display_tick()` advances (audio cursor runs) but `t.frames` stays empty, so `paint_frame` never runs (`app.rs` theater branch paints only `t.frames.get(t.head)`).

## Measured refs
- Capture timestamps: spinner state at t≈+9 s, still frame 1/0 at t≈+29 s (capture `theater-live.png` vs `theater-live2.png`).
- Progress bar text moved tick 547 → 2142 between the same two captures — audio cursor live, frame pipe not.
- Golden: `golden/macos9/sessions/theater-idle-capture/frames/f00001.jpg..` show the theater painting real content (JPEG lossy — flag JPEG-bias when pixel-comparing).

## Classification
(a)/(c) boundary: the frame pipeline not delivering during synthesis is a port behavior (the MIX/stage stage serializes after all 19 speech cues synth); whether "black until buffered" matches the original needs the owner. The original streamed live on OS9 hardware, so live-paint is the expected law. The stuck-at-19/19-forever case (no progress past synth in this session, audio device absent) is a robustness bug regardless: the wall-clock fallback exists (`theater.rs` "no audio device — silent wall-clock playback") but never fired here.

## Scope
- Reproduce with `--theater-smoke` (headless) to isolate synth stall vs UI.
- Make frame delivery stream during synthesis (or paint the first composed frame immediately), and fire the no-audio fallback when the device/synth stalls.
- Acceptance: theater pane shows stage content within ~1 s of Play; progress reaches "· buffered"; EXIT/captions paint.

## Inputs
- Captures above; `port/crates/hwh-editor-gui/src/theater.rs` (stage machine), `app.rs` theater branch (paint gate)

## Output contract
- Readout `port/docs/readouts/GUI-5.md`
