# Readout — GUI-10 (round 108)

Full detail: `port/docs/readouts/BLTD-DIALOGS.md` §GUI-10 (the full search
record).

## Summary
The Profile dialog's open trigger was HUNTED per the ticket and is NOT
decodable this session — per the ticket's own fork ("Do NOT invent a
trigger"), the drawer stays (complete since round 107) and the assignment
routes as a GUI-4-class owner decision. Landed: `HWH_EDITOR_PROFILE_PROBE=1`,
a documented CAPTURE SEAM (not a trigger).

## The search performed (all negative)
1. HH16.EXE bytes (the BLTd consumer): NE header parsed (43 segments; the
   consumer chain in seg 34, file 0x5ec00..0x61a49 — builder 1108:0bbd, ctor
   1108:1fa4 per round 46). No direct callers: no `E8 rel16` in seg 34
   targets the ctor, no `9A` far call in the whole 507,904-byte file carries
   its seg:off, and the ctor's references are relocation-materialized far
   pointers (indirect dispatch) that static scanning could not follow to a UI
   arm.
2. decomp/src (the HH16 atlas): no dialog-open arms — its dialog_handlers.cpp
   is the Win16 DLG-side summary, a different dialog system from BLTd.
3. src2 recomp bands: no BLTd/dialog-open decode.
4. Golden captures: editor-10 shows the dialog open with no pressed control;
   editor-09 the mood menu — no click trace.
5. MAIN.RF's own UI resources: 'spot'/'spt#' are animation spot sets (no
   dialog ids), DLOG/DITL/DLGX 128 is the registration dialog, no
   MBAR/MENU in MAIN.RF.

## Evidence
The gates keep the existing Profile drawer's record fidelity (round 107);
workspace 1042/0/29, clippy 0, first-shot PASS.

## Files changed
`hwh-editor-gui/src/app.rs` (the probe seam only).

## Issues / risks
Until a trigger decodes (or the owner assigns one), the Profile surface is
reachable only through the probe seam.

## Suggested decision
Accept the verdict; the owner owns the trigger assignment.
