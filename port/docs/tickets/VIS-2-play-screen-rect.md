# VIS-2 — play-screen rect is too large in the port theater
- **Summary**: The port's in-theater play-screen rectangle is ~3% wider and ~7% taller (relative to canvas) than the original's; the screen bottom sits visibly lower, shrinking the theater floor band under it.
- **Reported by**: VISUAL ANALYST (round 88 visual sweep)
- **Assignee**: executor (theater facade / screen-rect lane)
- **Priority**: Normal

## Background
The original DEMO.HHI window content is 642×462 (borders x 311/957, content y 81–542 in the 1280×768 VM capture; 642:462 aspect ≈ 640:455 port canvas). Measured inside that window:

| | original (window-relative) | port `/tmp/vs_demo/f03990.png` |
|---|---|---|
| screen x span | 0.109–0.916 (w 0.807) | 0.108–0.936 (w 0.828) |
| screen y span | 0.050–0.621 (h 0.574) | 0.044–0.657 (h 0.613) |

The screen bottom lands at 0.621 of frame height in the original vs 0.657 in the port (~16 px of 455 too low); left/top edges match. Caption anchor, by contrast, matches (caption top 0.684 vs 0.688) — only the screen rect is off, so the caption-to-screen gap differs (28 px-equiv vs 14 px).

## Evidence
- Golden: `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg` (screen x 385–903, y 104–369 capture-abs) and `f00006.jpg` (same rect, different scene — confirms rect is static across scenes).
- Port: `f03990.png` screen x 69–599, y 20–299; `f00600.png` same.

## Scope
- Re-derive the play-screen destination rect in the theater render (facade/overlay code) from the golden numbers above; fix the rect; verify caption gap and beam origin still match.
- If the rect turns out content-driven (per-scene SCNE words), document which and pin the static case first.
- Acceptance: screen bottom within ±3 px (canvas scale) of 0.62 × frame height on tick-600 and tick-3990 renders; caption position unchanged.

## Inputs
- Frames above; `port/docs/tickets/PARITY-2-title-window.md` (adjacent facade work)

## Output contract
- Readout `port/docs/readouts/VIS-2.md`
