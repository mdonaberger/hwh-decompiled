# GUI-3 — "Choose your characters" strip thumbs: golden shows the 7 default-cast kids; the port shows its ACTR design-picker wells
- **Summary**: The golden character strip shows 7 generic kid thumbnails (spiky-hair boy, blonde girl, brown-hair boy, cap kid, blonde profile, dark-hair kid, red-haired woman — the default cast); the port renders 7 cells from its 22-ACTR design well set (bird-nose, purple figure, blue-hat woman, crocodile, dog, palm tree, pink lady). Same cell count, different thumb source and order.
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane (hwh-editor-gui)
- **Priority**: Normal

## Background
Round-101 GUI-state sweep. The original strip is a cast-picker over the DEFAULT cast designs; the port reuses the design-picker well art.

## Measured refs
- Golden: `wake3.png` crop (330,548)–(950,615) → `port/docs/captures/gui-sweep/golden-char-strip-2x.png` (2× nearest).
- Port: `port/docs/captures/gui-sweep/port-char-strip.png` (crop of `editor-demo-window.png` (1053,1235)–(2532,1385)).
- Golden and port both show 7 cells + arrows at right; cell pitch matches (≈100 screen px golden, same scaled pitch in port canvas).

## Classification
(a) Real GUI-law diff if the default-cast thumb table is decodable from bytes (the cast db / GDDT default designs already decoded in `hwh-assets`/cast db work); else (b) facade decision to be confirmed against the picker lane.

## Scope
- Identify the default cast id list and its thumbnail ids from the cast db bytes; render those 7 thumbs (order as decoded) in the strip.
- Acceptance: port strip thumbs match `golden-char-strip-2x.png` per-cell (design identity + order), or a written owner decision says otherwise.

## Inputs
- Captures above; cast db / default-design decode lanes

## Output contract
- Readout `port/docs/readouts/GUI-3.md`
