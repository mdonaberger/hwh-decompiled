# VIS-4 — original window furniture facade (OS9 title bar + window border) for the GUI
- **Summary**: The original presents the play inside a Mac OS 9 window (18 px gray title bar "DEMO.HHI" with close/zoom boxes, 1 px outline, bottom resize bar). The port's 640×455 video surface is content-only; the facade decision for `hwh-editor-gui` should pin this.
- **Reported by**: VISUAL ANALYST (round 88 visual sweep)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: Normal

## Background
Faithful-facade diff, not an engine diff. Measured furniture in `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg`:
- Title bar rows y 61–80 (gray ≈ RGB 204), black outline rows 61/80, title text "DEMO.HHI" centered at x≈620.
- Window outline columns x 311 / 957; left/right border strips x 312–314 / 957–960; content region x 315–956, y 81–542 (642×462).
- Bottom resize/grow bar rows y 543–548 (white line + gray + outline).
- The demo window itself contains the full theater (screen + beams + EXIT + captions) — i.e. the port canvas maps 1:1 onto this content region, aspect 462/642 ≈ 455/640.

Also confirmed in `golden/macos9/sessions/theater-idle-capture/` (idle chrome state) — coordinate with that lane's open Im08 chrome-strip question rather than re-deciding it here.

## Scope
- Decide and implement the facade: editor GUI play view should sit inside an OS9-style window frame with the .hhi filename as title, matching the furniture metrics above (or intentionally keep native chrome and record that decision).
- Acceptance: side-by-side of the GUI play window vs `f00136.jpg` reads as the same window furniture (title bar height, close/zoom box positions, grow bar); video content unaffected.

## Inputs
- Frames above; `golden/macos9/sessions/theater-idle-capture/meta.txt` + `band-evidence/`; `golden/macos9/sessions/menu1.png` (OS9 desktop context)

## Output contract
- Readout `port/docs/readouts/VIS-4.md`
