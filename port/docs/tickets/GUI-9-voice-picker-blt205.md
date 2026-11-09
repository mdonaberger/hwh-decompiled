# GUI-9 — BLTd 205: the Voice picker dialog has no port surface
- **Summary**: BLTd 205 (175×614) is OK / Cancel + the kind-26 "Voice" picker carrying the corpus's only nonzero create value (58) — the character's voice-chooser dialog. The port's Profile dialog shows the voice as a dropdown row, but the standalone picker surface does not exist; the port's Speak button already answers "voice preview is a P3 lane".
- **Reported by**: DIALOG-AUDIT (round 107 BLTd-vs-port dialog audit)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: Low

## Background
Decoded record: OK (12) at [110,490,130,556], Cancel (12, 0x0804), "Voice" kind-26 picker at [58,204,78,440] with value 58 (the builder's only clamped create parameter — the round-46 law). Value 58's meaning (a voice id / scroll param) is [VERIFY] — pinned only as "read by the kind-26 handler". The VOX voice map already loads in `app.rs` (`vox`), so the picker's backing data exists.

## Scope
- Build the 205-shaped picker (kind-26 well + value semantics once 58 is decoded) or record an owner verdict that the Profile row covers it.

## Acceptance
- [ ] Either a 205-shaped picker wired to the VOX map, or an explicit owner verdict.

## Inputs
- `port/crates/hwh-assets/tests/bltd.rs` (row 205; kinds/values gate in `port/crates/hwh-host/tests/bltd_ui.rs`)
- `port/crates/hwh-editor-gui/src/app.rs` (vox map)

## Output contract
- Readout `port/docs/readouts/GUI-9.md`
