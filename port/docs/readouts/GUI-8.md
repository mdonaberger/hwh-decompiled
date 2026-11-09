# Readout — GUI-8 (round 108)

Full detail: `port/docs/readouts/BLTD-DIALOGS.md` §GUI-8.

## Summary
The authentic 202-shaped prompt is BUILT (the ticket's first fork): the cel-12
art backdrop (the carrier "12" = Im08 12, width 224 = the record window's
width — carrier law gated), the kind-22 "name" static and the kind-18 edit
well at their record-placed rects, OK/Cancel through the chrome's button law,
all over the 224×292 record window centered at (208,81). Typing rides an
invisible egui TextEdit over the well (the Titles edit-zone precedent); OK
commits the typed name to the staged member's `CastMember.name` (the
`add_cast_member` plain-field write; the Char-stream rename op law stays a P3
lane and the status says so). No decoded trigger exists in-tree, so the
surface lives behind `HWH_EDITOR_NAMEPROMPT_PROBE=1`; the character-add flow
keeps the CAST_NAMES dropdown — the owner now holds the authentic prompt to
adopt or decline (the GUI-4 fork recorded).

## Evidence
- `name_prompt_surface_matches_record_202` (decode-locked rows/kinds + the
  carrier cel) + the draw smoke. Gates: workspace 1042/0/29, clippy 0,
  first-shot PASS.

## Files changed
`hwh-host/src/editor_ui.rs`, `hwh-editor-gui/src/app.rs`, the two test files.

## Issues / risks
The rename commit is doc-cast-field level, not an authored op (P3 lane).

## Suggested decision
Accept (owner fork: adopt the prompt or keep the dropdown).
