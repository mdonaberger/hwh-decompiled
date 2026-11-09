# GUI-8 — BLTd 202: the "name" prompt dialog has no port surface
- **Summary**: BLTd 202 (292×224, kind-17 carrier "12") is OK / Cancel + a kind-18 edit well + the static label "name" — the original's name-entry prompt (add-character path). The port's character-add path uses the chrome CAST_NAMES dropdown instead and has no free-text name prompt.
- **Reported by**: DIALOG-AUDIT (round 107 BLTd-vs-port dialog audit)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: Low

## Background
Decoded record (census row 202 in `port/crates/hwh-assets/tests/bltd.rs`): OK (12), Cancel (12, 0x0804), edit well (18) at [79,30,224,191], "name" static at [59,33,78,201]. No golden capture of it exists; the record is the sole ground truth. The Titles dialog's invisible-egui-TextEdit-over-chrome pattern (`app.rs` "title-edit-zone") is the in-tree precedent for a text prompt.

## Scope
- Decide whether the port's character flow needs the authentic prompt or keeps the dropdown (GUI-4-class owner decision if kept); if built, mirror the record's kind/rect layout through the chrome.

## Acceptance
- [ ] Either an authentic 202-shaped prompt or an explicit owner verdict recorded.

## Inputs
- `port/crates/hwh-assets/tests/bltd.rs` (row 202)
- `port/crates/hwh-editor-gui/src/app.rs` (title-edit-zone precedent)

## Output contract
- Readout `port/docs/readouts/GUI-8.md`
