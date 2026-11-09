# VIS-1 — caption apostrophe glyph is the wrong shape
- **Summary**: Port captions render `'` as a curly comma-like hook; the original uses a straight vertical tick.
- **Reported by**: VISUAL ANALYST (round 88 visual sweep)
- **Assignee**: executor (caption/cel render lane)
- **Priority**: High

## Background
Tick-aligned visual sweep of `demo.hhi` port output vs the golden VM capture found every caption glyph matching 1:1 (line width 302 vs 303 px, glyph height 13 px both) except the apostrophe.

## Evidence
- Golden: `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg`, caption "Hey man, I'm sorry.  I didn't know it was so important", crop x 470–820, y 378–412 — apostrophe = straight vertical bar, full x-height, top-aligned at cap height.
- Port: `/tmp/vs_demo/f03990.png` (demo.hhi tick 3990), crop x 160–475, y 308–332 — apostrophe = left-curled comma/acute shape ("I˘m", "didn˘t"), visibly hooking.
- Also visible in port `/tmp/vs_demo/f00600.png` ("hadn`t" line at tick 600).

## Scope
- Locate the caption font glyph table cell for `'` (0x27) in the port's caption renderer and correct the bitmap to the straight-tick glyph (likely a glyph-index off-by-N into the original font resource; compare against the font bitmap in `golden/macos9/sessions/original-bioclass/font/` if present).
- Acceptance: `'` in rendered captions is a straight vertical tick matching the golden zoom; no other glyph regresses (spot-check comma, period, `?`).

## Inputs
- Crops above; `golden/macos9/sessions/original-bioclass/font/`

## Output contract
- Readout `port/docs/readouts/VIS-1.md`
