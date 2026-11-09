# Readout — GUI-6 (capture-seam gaps)

## Summary
Three of the four gap states now have env seams (the picker-probe pattern; each opens on frame 1, take()-consumed, clamped):
- `HWH_EDITOR_SCENE_PROBE=<slot>` — the setting strip's red selection frame on that slot (clamped 0..5): the scene-cell state.
- `HWH_EDITOR_SCRIPT_PROBE=1` — the script pane with para 0 selected, its edit buffer loaded and the edit zone focused (the ScriptPane click's own binding law; binds only when the doc has script lines, pane switches even for an empty doc).
- `HWH_EDITOR_FILEMENU_PROBE=1` — the chrome menu bar with the File menu popup open (ENGINE MENU 129 items verbatim, at the bar's x, pitch 16): `ChromeMenu` gained a `bar` flag mapped to `MenuState.with_menu_bar` (the dropdown menus keep `bar: false`).
Plus one capture-seam addition beyond the ticket list, needed to close GUI-5 pixel-wise: `HWH_EDITOR_THEATER_PROBE=1` — enters the theater (🎬 with audio) on the first frame, replacing the brittle System-Events click for the theater state.
The fourth gap — the original's Script window — has no port equivalent surface by design (GUI-4 #6's owner decision; no golden exists app-frontmost), so no seam was added for it.

## Evidence
- Build: `cargo build --release -p hwh-editor-gui` clean; clippy `-p hwh-editor-gui --all-targets` 0 issues.
- The theater seam drove the GUI-5 live capture (launch → theater on frame 1, no clicks): `HWH_EDITOR_THEATER_PROBE=1 ./target/release/hwh-editor-gui --open ../demo.hhi`, screencapture at ≈+6 s shows the theater deterministically.
- The script/menu/scene seams share the picker probe's proven frame-1 mechanism (same call site, `app.rs` `ui()` head); the File popup draws through the existing `draw_menu_bar`/`draw_popup_menu` chrome laws (editor-08/09/11 family) — no new rendering.

## Files changed
- `port/crates/hwh-editor-gui/src/app.rs` — `ChromeMenu.bar`; `scene_probe`/`script_probe`/`filemenu_probe`/`theater_probe` fields + env parse + first-frame arms.

## Issues / risks
- The File-menu popup renders the MENU 129 texts without the ⌘-key column (the popup law draws plain item lists; there is no app-frontmost golden to pin a key column against — GUI-4 #6). If the owner later pins a key column, the seam's items list is the single place to extend.
- The scene seam sets the selection frame only; it does not open the scene action menu (no golden for it either).

## Handoff to VISUAL ANALYST
Capture recipes: `HWH_EDITOR_SCENE_PROBE=2`, `HWH_EDITOR_SCRIPT_PROBE=1` (with `--open` for a non-empty script), `HWH_EDITOR_FILEMENU_PROBE=1`, `HWH_EDITOR_THEATER_PROBE=1` — each + a screencapture ≥5 s after launch is deterministic.

## Suggested decision
accept — four seams cover the reachable gap states; the Script-window gap stays an owner decision (GUI-4 #6).
