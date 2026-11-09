# Readout — GUI-7 (round 108)

Full detail: `port/docs/readouts/BLTD-DIALOGS.md` §GUI-7.

## Summary
All four alert templates (BLTd 130/131/207/211) now surface as `Dialog::Alert(id)`
through `draw_dialog_alert` — the bltd_ui panel law with the records' kind-22
statics word-wrapped at their placed rects and kind-12 buttons through the
chrome's Mac-button law at census-derived rects (gated against the decode).
130/211 draw at their absolute rects (62,93); 207 at the centered (132,160)
with its runtime-filled message (`EditorState::alert_message`; the record's
static is authored empty). The BLTd-131 save guard IS wired: a window close
with unsaved changes (a serialization fingerprint vs the last save/open
baseline) opens the guard and vetoes the close; Save saves + closes, Cancel
stays, Don't Save closes without saving (bypass flag prevents re-guarding).
Labels verbatim incl. the record's U+2019 "Don't Save". Default ring: Don't
Save (the audit's lone-0x0004 read — the runtime never reads `style`; noted).

## Evidence
- `alert_family_panels_match_their_records_130_131_207_211` (decode-locked
  rects/labels/styles) + `bltd_gap_surfaces_draw_their_record_rects` (draw
  smoke) in `hwh-host/tests/{bltd_ui,editor_ui}.rs`.
- Gates: workspace 1042/0/29, clippy 0, first-shot PASS.

## Files changed
`hwh-host/src/editor_ui.rs` (Alert variant, consts, drawer, hit arms,
EditorState::alert_message), `hwh-editor-gui/src/app.rs` (guard + dispatch),
the two test files.

## Issues / risks
The 131 ring rests on the audit's style marker (builder never reads style) —
owner can move it to Save in one line.

## Suggested decision
Accept.
