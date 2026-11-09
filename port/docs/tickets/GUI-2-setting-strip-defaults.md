# GUI-2 — golden "Choose your setting" strip is pre-populated with 6 default scene thumbnails; the port renders empty white cells
- **Summary**: In the golden editor (even for a brand-new "Untitled" play) the setting strip always shows 6 filled scene thumbnails + up/down arrows; the port's strip shows 6 empty white cells, with a loaded play (demo.hhi) too. The label position differs as a consequence (golden draws "Choose your setting" inside the strip band; the port moves it below into the dark chrome).
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: High

## Background
Round-101 GUI-state sweep. Goldens `wake3.png` (empty new play) and `step_setting.png` (2 sessions, same state) both show the SAME 6 thumbnails: orange bedroom, arcade, juke-box diner, green couch (day), green couch (night), school exterior — i.e. the default scene palette, independent of play content.

## Measured refs
- Golden strip band: `wake3.png` crop (330,482)–(950,548) → saved `port/docs/captures/gui-sweep/golden-setting-strip-2x.png` (2× nearest). 6 cells ≈ 100×33 screen px each (1280×768), plus −/+ arrow buttons at the right edge (~x 956).
- Port strip: `port/docs/captures/gui-sweep/port-setting-strip.png` (crop of `editor-demo-window.png` (1053,1095)–(2532,1225)): 6 white cells, count matches, content does not.

## Classification
(a) Real GUI-law diff, decodable: the strip's default content is the first-6 scene-thumbnail palette from the scene db bytes (SCENES/Im08 already in `hwh-assets`). The port currently treats the strip as a view of the play's chosen scenes.

## Scope
- Decode the default strip fill (which 6 scenes, which order) from the scene db; render thumbnails in the strip when the play has no/fewer scenes.
- Acceptance: port new-play editor strip shows the same 6 thumbnails in the same order, pixel-compared to `golden-setting-strip-2x.png`; label sits inside the strip band.

## Inputs
- Captures above; scene db bytes via `hwh-assets`

## Output contract
- Readout `port/docs/readouts/GUI-2.md`
