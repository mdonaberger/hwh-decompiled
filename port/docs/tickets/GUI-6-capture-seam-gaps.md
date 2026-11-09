# GUI-6 — GUI capture-seam gaps: only the picker seam exists; four GUI states cannot be captured click-free
- **Summary**: The GUI smoke surface is `HWH_EDITOR_PICKER_PROBE=<slot>` only. The round-101 sweep had to drive clicks via System Events and could not capture: (1) script-pane focus with a selected para, (2) title dialog, (3) the original's Script window (no port equivalent), (4) File-menu-open state (egui popup closed on the accessibility click).
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: Low

## Background
Round-101 GUI sweep. Click-driving through `osascript … click at` works but is brittle (logical-point coords, egui popups close on synthetic clicks) and cannot be run headless in CI.

## Scope
- Add env-seam analogues of the picker probe, e.g. `HWH_EDITOR_SCENE_PROBE=<slot>` (open a scene strip/cell state), `HWH_EDITOR_SCRIPT_PROBE=1` (select para 0 + focus the text edit), `HWH_EDITOR_FILEMENU_PROBE=1` (open the File menu on first frame).
- Acceptance: each seam opens the state on frame 1 like `HWH_EDITOR_PICKER_PROBE` does; a screencapture after 5 s shows the state deterministically.

## Inputs
- `port/crates/hwh-editor-gui/src/app.rs:127-190, 661-667` (existing picker seam pattern)

## Output contract
- Readout `port/docs/readouts/GUI-6.md`
