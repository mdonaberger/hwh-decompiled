# Readout — GUI-9 (round 108)

Full detail: `port/docs/readouts/BLTD-DIALOGS.md` §GUI-9.

## Summary
The 205-shaped Voice picker is BUILT with the 26-entry vt table as its data.
The record's window (175,614) AND its carrier ("13") equal the Character
Profile's — assert-locked — so the panel renders at the profile's
capture-derived dest over the same cel-13 art (evidence-grounded, not
invented). The kind-26 "Voice" well sits at its record-placed rect
(220,336,236,20) with the label at the above-right pen; clicking it opens the
chrome's picker popup listing the 26 VOX casting names (`voice_names`, ids
0..=25); a row select writes the staged member's `voice_type` (the round-40/41
law; the `add_cast_member` write path). OK/Cancel at their placed rects. No
decoded trigger → `HWH_EDITOR_VOICE_PROBE=1` (opens on the staged member's
current voice). value 58 stays pinned exactly where the bytes pin it (the
kind-26 create param, the corpus's only nonzero value); the chrome does not
depend on it.

## Evidence
- `voice_picker_surface_matches_record_205_and_the_vox_table` (record rows,
  kind 26 / value 58, the shared window + carrier, the 26-name VOX decode)
  + the draw smoke. Gates: workspace 1042/0/29, clippy 0, first-shot PASS.

## Files changed
`hwh-host/src/editor_ui.rs`, `hwh-editor-gui/src/app.rs`, the two test files.

## Issues / risks
value 58's semantics beyond "read by the kind-26 handler" remain undecoded;
the surface is independent of it.

## Suggested decision
Accept.
