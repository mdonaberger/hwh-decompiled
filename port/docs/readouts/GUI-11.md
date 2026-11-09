# Readout — GUI-11 (round 108)

Full detail: `port/docs/readouts/BLTD-DIALOGS.md` §GUI-11.

## Summary
The cel-21 carrier reading is CONFIRMED from bytes/art: MAIN.RF Im08 21 exists
(402×368) — the Hollywood High splash panel (clapperboard, "IT'S YOUR LIFE.
WRITE IT. DIRECT IT. PRODUCE IT.", the 1996 copyright + TheaterX block;
`extracted/MAIN/images/21_21.png`) — and the carrier-id law (kind-17's label =
the dialog's backdrop cel) is proven in-tree by five independent matches
(201↔10, 203↔11, 204↔13, 208↔948, 209/210↔943). Both screens are BUILT as
`Dialog::ArtPanel(id)`: white panel + black frame at the centered origins —
200 (127,51) 386×352 with no controls (the record's only item is the
carrier), 206 (26,11) 588×433 with the lone OK at its record-placed rect. The
splash draws through the facade's fit law (200 downscales to fill; 206 draws
1:1 centered). The art's placement inside the window is [INFERENCE],
documented on the drawer: the record names the carrier but carries no
placement law. No decoded trigger (startup/registration-class screens;
round 45's initializer consumes DLOG 128, a different system) →
`HWH_EDITOR_ARTPANEL_PROBE=<200|206>`; owner verdict recorded.

## Evidence
- `art_panels_match_records_200_206_and_cel_21` (the carrier items, the
  window rects, cel 21's own 402×368 pixels) + the draw smoke. Gates:
  workspace 1042/0/29, clippy 0, first-shot PASS.

## Files changed
`hwh-host/src/editor_ui.rs`, `hwh-editor-gui/src/app.rs`, the two test files.

## Issues / risks
The art-fit placement is facade reuse, not a decode (documented).

## Suggested decision
Accept.
