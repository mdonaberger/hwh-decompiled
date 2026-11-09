# Readout — VIS-1 (caption apostrophe glyph)
## Summary
Root-caused and fixed the caption apostrophe defect. The ticket's "curly hook vs straight tick" reading was a SYMPTOM of a metrics bug, not a wrong bitmap: every candidate atlas (frozen `font.bin`, comic, the embedded `font-times14.bin`) already stores a STRAIGHT 1px tick at code 0x27. The real defect: the generated atlas stores x-TIGHT cells and the caption pen blits each cell AT the pen, discarding the glyph's natural LEFT BEARING — so the tick (bearing 1) landed ON the preceding "I"'s serif (old draw: I ink 227–230, tick at 231, fused at cap height → reads as a curled hook "I˘m"; "didn't" fused with the n shoulder the same way). Fix: the LEFT-BEARING LAW in `gen_times14_atlas.py` — each cell carries `max(bearing, 0)` blank leading columns (negative bearings, only 'j', clamp tight), so ink lands at pen + bearing, the original engine's cache-cell behavior. Atlas regenerated deterministically (toolchain first re-verified byte-identical against the committed bin), `font-times14.bin` 95 glyphs / 11,374 B, sha256 `55ca2c78…a956aea`.

## Evidence
- Old atlas glyph 0x27: 1px straight tick, band rows 1..4 (dumped) — the bitmap was never the problem.
- Old port draw (tick 3990, f03990): I ink cols 227–230, tick ink col 231 (adjacent, fused with the serif corner), m at 234. Golden f00136 run analysis (window-relative ×1.013): I 540–543, blank 544, tick 545, blank 546, m 547 — the tick stands alone with gaps.
- New draw (f03990 re-render `/tmp/vis1b/f03990.png`): "I'm" tick inks col 232 (blank 231 and 233 both sides — golden-mapped 545→231.2 ✓); "didn't" tick inks col 320 (golden 635→320.1 ✓), blank 321 right, straight rows 313–316 only. Zooms `/tmp/vis1b/after_hey_im.png`, `/tmp/vis1b/after_didnt.png` vs golden `/tmp/apos_g.png`: straight cap-height tick, clear of the I — matches.
- Line width on the page: 302 → 303 px (the trailing '.' picks up its 1px bearing), exactly VIS-88's golden measure.
- Residual (within rasterizer noise): the port 'n' cell rasterizes 7px vs the golden capture's apparent 6 (JPEG-threshold ambiguity), so the didn't tick's LEFT side is edge-adjacent to the n shoulder (col 319 inked at one shared row) where the golden shows a full blank. The tick itself is gold-exact; chasing the 7th column would falsify PIL TNR-14 against a blurred JPEG — left on record, not chased.
- Spot-checks (comma after "sorry", periods, "know it was so", '?'): unchanged shapes; comma/period shifted +1px right by their own bearings — pinned by extents.
- Tests added: `the_apostrophe_cell_carries_its_left_bearing_tick` (cell law: 2-wide tick cell, blank col 0, ink col 1, rows 1..4, single straight column; adjacent quote glyphs ` / , pinned with their bearings) and `caption_ticks_ink_one_straight_column_at_the_golden_columns` (both demo-line ticks straight at cols 232/320, col 231 blank, 303px line width). Extent pin updated (254,386)→(254,387).
- Gates at landing (this lane's run): `cargo test --workspace --release` **1004 passed / 0 failed** (29 ignored; +2 this lane, +1 VIS-2 lane); `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0).

## Files changed
- `port/crates/hwh-assets/fonts/font-times14.bin` — regenerated under the bearing law (sha256 55ca2c782a956aea1295d77700ff1e11bf226afdc39fe148bc61e0767de0918f).
- `.omc/org/20261104-2119/evidence/gen_times14_atlas.py` — the bearing law + corrected extent helper.
- `port/docs/FONT-LAW.md` — §5 v4 LANDED paragraph: new size/sha + the LEFT-BEARING LAW.
- `port/crates/hwh-host/tests/text.rs` — extent pin 386→387; new tick-column test.
- `port/crates/hwh-assets/tests/glyph_atlas.rs` — new apostrophe-cell test.

## Issues / risks
- The atlas format has no bearing field (frozen 16-byte records); the bearing is baked into cell width. Any future consumer that measures cell width AS ink width would over-measure bearing glyphs (current consumers advance by the tail table and blit cells — both safe).
- The didn't left-side 1px adjacency (see Evidence) is a face-rasterization delta, not a metrics bug; recorded for the next visual sweep.

## Handoff to CEO (PLANNER)
VIS-1 closed; VIS-2 closed by its own lane (frame-line rect = registration shift, no bug). Remaining open: VIS-3 (caption fill color, engine) and VIS-4 (OS9 facade, GUI). No shared files touched besides PROGRESS (appended round 90); analysis lanes had no edits in flight.

## Suggested decision
accept — root cause was metrics (lost left bearings), fixed at the generator per the original's cache-cell behavior, gold-exact tick columns pinned, gates green.
