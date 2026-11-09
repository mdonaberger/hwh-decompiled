# GUI-7 — the modal-alert family (BLTd 130/131/207/211) has no port surface
- **Summary**: The original ships four alert/message templates decoded from MAIN.RF — BLTd 130/211 ("Click OK please." two-height pair, absolute rects 93,62,197,450 / 93,62,217,450), BLTd 131 (the three-button close guard: Save / Cancel / Don't Save + "Save changes to this document before closing?"), BLTd 207 (135×376 OK box with a runtime-filled empty static). The port has no modal-alert surface: errors land in the status line, and save/close happens without the three-button guard.
- **Reported by**: DIALOG-AUDIT (round 107 BLTd-vs-port dialog audit)
- **Assignee**: GUI lane (hwh-editor-gui / hwh-host::editor_ui)
- **Priority**: Normal

## Background
The BLTd corpus is fully decoded (`hwh-assets::bltd`, census test-locked in `port/crates/hwh-assets/tests/bltd.rs`); `hwh_host::bltd_ui` renders the templates headlessly, but the editor chrome has no live modal path for any of these four records. No golden capture shows them (round-101 sweep: only wake3/step_setting/theater-idle carry app UI), so the records are the sole ground truth — the `bltd_ui` renderer is the faithful base.

## Scope
- A modal-alert host path over `bltd_ui::draw_dialog` (or an editor_ui modal family mirroring it): OK-only (130/211/207) and the three-button guard (131) with distinct default ring (Don't Save carries the 0x0004 default style bit in the record).
- Wire the close guard to the port's save/close path (BLTd 131's label set verbatim, including the 0x2019 apostrophe in "Don't Save").

## Acceptance
- [ ] The port can surface all four alert templates with the records' label sets verbatim (record census rows in `port/crates/hwh-assets/tests/bltd.rs` are the reference).
- [ ] Close-with-unsaved-changes routes through the 131 guard.

## Inputs
- `port/crates/hwh-assets/tests/bltd.rs` ITEMS census (130/131/207/211 rows)
- `port/crates/hwh-host/src/bltd_ui.rs` (the record renderer)

## Output contract
- Readout `port/docs/readouts/GUI-7.md`
