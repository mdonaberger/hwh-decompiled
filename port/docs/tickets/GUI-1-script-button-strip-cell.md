# GUI-1 — editor ellipse button #1 says "Script" in the golden; the port draws "Add Scene" (wrong chrome strip cell)
- **Summary**: In every golden editor state the top ellipse of the right-hand button column is labeled **Script**; the port's chrome canvas draws **Add Scene** in the same slot. Edit Scene / Theater match byte-for-art. One strip cell wrong.
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane (hwh-editor-gui) / chrome-strip decode
- **Priority**: High

## Background
Round-101 GUI-state sweep against `golden/macos9/sessions/{wake3,step_setting}.png`. The port's editor chrome is the pixel-exact canvas (`hwh-host::editor_ui`), so this is a cell-selection law diff, not a facade redraw.

## Measured refs
- Golden: `golden/macos9/sessions/wake3.png` crop (830,165)–(970,345) shows the ellipse stack Script / Edit Scene / Theater; Script ellipse ≈ x 860–945, y 173–217 (1280×768 screen px). Saved 3× zoom: `port/docs/captures/gui-sweep/golden-buttons-3x.png`.
- Port: `port/docs/captures/gui-sweep/port-buttons-2x.png` (crop of `port/docs/captures/gui-sweep/editor-demo-window.png` at (2270,270)–(2560,560), full-res 2×) shows Add Scene / Edit Scene / Theater — same ellipse art family, wrong first label.
- Identical states in `golden/macos9/sessions/step_setting.png` (same ellipse stack) — the label is mode-stable, not a transient.

## Classification
(a) Real GUI-law diff, decodable from bytes: the chrome strip inventory (the 902/903/938/962 Im08 family already pinned in `golden/macos9/sessions/theater-idle-capture/meta.txt`) must contain a "Script" ellipse; the port selected a cell from a different mode's strip (or a different strip). Decode which strip the editor-mode chrome composes and fix the cell index; no new art.

## Scope
- Locate the Script ellipse in the chrome strip bytes; identify which strip/cell the original editor mode uses for slot #1.
- Fix the port's editor_ui composition to use it.
- Acceptance: port editor canvas slot #1 renders the Script ellipse, pixel-compared against `wake3.png` crop.

## Inputs
- Captures above; `golden/macos9/sessions/theater-idle-capture/meta.txt` (strip inventory question)

## Output contract
- Readout `port/docs/readouts/GUI-1.md`
