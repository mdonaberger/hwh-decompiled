# GUI-10 — the Profile dialog exists but nothing opens it
- **Summary**: The port's chrome has a full Character Profile surface (`Dialog::Profile` / `draw_dialog_profile`, matching the editor-10 golden capture and BLTd 204's label set), but `hwh-editor-gui` never assigns `ChromeDialog::Profile` — no decoded trigger opens it. In the original the dialog appears over the editor (editor-10 capture); which control opens it (the character strip's red star? a name-field click?) is not decoded in-tree.
- **Reported by**: DIALOG-AUDIT (round 107 BLTd-vs-port dialog audit)
- **Assignee**: GUI lane (hwh-editor-gui) / decode lane for the trigger
- **Priority**: Normal

## Background
Round-107 audit: record 204 (12 items — Speak/Cancel/OK + Name:/Role:/Hobby:/Voice: + 4 fields + kind-17 carrier "13") adjudicated MATCH against the port surface (which was measured from the editor-10 golden capture). The only gap is reachability: grep of `hwh-editor-gui/src` shows zero `ChromeDialog::Profile` assignments; the draw code and hit handling (`DLG_PROFILE_BUTTONS` in `editor_dialog_buttons`) are live.

## Scope
- Decode the authentic open trigger from HH16.EXE (or a golden session trace), then assign `ChromeDialog::Profile` at that hit.
- Do NOT invent a trigger; if undecodable this session, route it as a GUI-4-class owner decision.

## Acceptance
- [ ] The Profile dialog is reachable through an evidence-grounded trigger, or the trigger is ticketed as an owner decision with the search performed recorded.

## Inputs
- `port/crates/hwh-editor-gui/src/app.rs` (EditorHit dispatch)
- `golden/editor-portion/reference/editor-10.png` (the open-dialog state)

## Output contract
- Readout `port/docs/readouts/GUI-10.md`
