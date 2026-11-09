# GUI-11 — BLTd 200/206: the "21" art-carrier screens have no port surface
- **Summary**: Two records are kind-17-only carriers of the string "21" — BLTd 200 (352×386, no controls at all) and BLTd 206 (433×588, one OK button). Kind 17 draws nothing (the builder writes a 3-string tuple into the dialog sub-object; the round-46/47 law), so these are full-panel ART screens with cel 21 as their backdrop ("21" = the sub-object's art reference, the same id family as 948/943/13/10 on the other dialogs). They are the startup/registration-class panels; the port renders neither.
- **Reported by**: DIALOG-AUDIT (round 107 BLTd-vs-port dialog audit)
- **Assignee**: GUI lane (hwh-editor-gui) / art lane for cel 21
- **Priority**: Low

## Background
Census rows 200/206 in `port/crates/hwh-assets/tests/bltd.rs`; the kind-17 no-control law is test-locked in `port/crates/hwh-host/tests/bltd_ui.rs` (kinds_and_values_flow_through_placement). The registration-dialog initializer @1190:05a0 (round 45's felt-font consumer) is plausibly the consumer of this family — the "game's signature font" is the registration dialog's. No golden capture shows them.

## Scope
- Identify cel 21 in the MAIN.RF art inventory; confirm the carrier-id reading; build the two screens (full-panel art + OK on 206) or record the owner verdict that startup panels are out of the port's scope.

## Acceptance
- [ ] Cel-21 carrier reading confirmed from bytes; either surfaces or a recorded owner verdict.

## Inputs
- `port/crates/hwh-assets/tests/bltd.rs` (rows 200/206)
- `port/PROGRESS.md` round 45 (registration initializer @1190:05a0)

## Output contract
- Readout `port/docs/readouts/GUI-11.md`
