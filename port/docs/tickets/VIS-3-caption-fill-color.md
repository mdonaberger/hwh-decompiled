# VIS-3 — caption fill slightly desaturated / blue-shifted vs original
- **Summary**: Port caption glyphs are one flat pale-sage fill; the original's glyph core is warmer/more saturated yellow.
- **Reported by**: VISUAL ANALYST (round 88 visual sweep)
- **Assignee**: executor (caption/palette lane)
- **Priority**: Low

## Background
Measured on the same caption line at tick ≈3990 (golden `f00136.jpg` x 470–820, y 378–412 vs port `f03990.png` x 160–475, y 308–332):
- Port glyph pixels: single flat RGB (203, 217, 163) — 100% of glyph pixels one color.
- Golden glyph pixels: distribution with brightest-decile core ≈ (220, 222, 168) and overall mean (211, 214, 146) — warmer (more red, less blue) than the port fill, plus JPEG-scale antialiasing halo.
- Deltas are small (~17 red, ~17 blue at core) but consistent across sampled frames; note part of the visual gap in raw comparisons is capture blur, not port error.

## Scope
- If the caption color is LUT/palette-driven, nudge the caption fill toward the golden core (≈ (220, 222, 168) before considering capture gamma) or re-derive from the palette bytes.
- Optional: check whether the original dithers/antialiases glyph edges (golden shows a gradient halo; port is flat) and reproduce if cheap.
- Acceptance: caption fill RGB within ~5 units of the golden core on a tick-aligned same-line comparison; no regression in the bioclass MAE pin (must stay ≤ 8.5206 sensitivity).

## Inputs
- Frames above; `golden/macos9/sessions/original-bioclass/lut.tsv`

## Output contract
- Readout `port/docs/readouts/VIS-3.md`
