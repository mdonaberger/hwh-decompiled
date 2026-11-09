# The font law (evidence round 2026-11-06)

What the shipped binaries say about typefaces, what the session bins
contain, and where the port stands. Every claim is byte-cited or
tagged `[INFERENCE]`.

## 1. The executables' own font tables

**HH16.EXE — `ConfigureGPortModule`** (string cluster @ 0x718f6):

```
Mac:  Monaco  Geneva  Chicago  Helvetica  "New York"  Times
Win:  MS Sans Serif  Courier New  Arial  MS Serif
```

Two back-to-back name tables: the Mac faces the engine asks for by
name and their Windows substitutes (the Win table lists 4 names for
the 6 Mac faces — the mapping's pairing is code-side, not in the
strings `[INFERENCE]`).

**MAIN16.DLL** (the engine proper):
- `"Times"` × 9 sites: 0x8c5cd (HobbyField1/dialog punctuation
  cluster), 0x8db42 (offstage-enter text), 0x8e03f (Error format),
  0x8e666/0x8e66f (SCENE tokens), 0x8e95a (Play/Silence cluster),
  0x8ee38 ("hello world"/"small" cluster), 0x8f645, 0x8fcfc.
- `"MarkerFeltThin-Plain"` @ 0x8f64c — the handwriting face, adjacent
  to the 0x8f645 Times site (a face pair).

**UNLOCK.EXE**: `"Arial"` @ 0x6fa42 next to `"COMBOBOX"` — the Win
unlock dialog's UI font (the key-entry field).

So the corpus's real face set is small: **Times** (the workhorse),
**MarkerFeltThin-Plain** (handwriting), the six Mac system faces for
chrome/UI, and Arial on the Windows unlock dialog. "Comic Sans" is
NOT in any shipped binary — the session bin's name came from the
capture analyst (the rounded 10px face the original drew reads as
comic-style; its true engine-side name is unpinned `[VERIFY — need a
capture naming call or deeper code read]`).

## 2. The session bin census (all in
`golden/macos9/sessions/original-bioclass/font/`)

11 `.bin` files, all the frozen atlas format (u32 count, 16-B
records, 0/255 coverage). Seven carry no advance tail (the older
session format); `GlyphAtlas::decode` accepts both since this round.

| bin | glyphs | face (from the bitmaps) |
|---|---|---|
| `font.bin` | 95/95 | **≡ `font-times14-carvedadv.bin` byte-identical** (md5 d722d61466) — the port's frozen atlas IS Times-14 |
| `font-times14-carvedadv.bin` | 95/95 | Times serif, 9–13 px glyphs, 15-row window |
| `font-comicsans-10px.bin` | 95/95 | the rounded 10px face, 4–5 px glyphs |
| `font-helv12-bold.bin` | 95/95 | bold sans, 18-row window (taller!) |
| `font-helv12-bold-10/11/14px.bin` | 95/95 each | the same bold sans re-carved at 3 sizes |
| `font-helv13-s090.bin` | 95/95 | clean sans, ~90% scale variant |
| `font-editor-specimen.bin` | 94/95 | specimen carve (no space?) |
| `font_editor.bin` | 25/95 | partial editor carve |
| `font_specimen.bin` | 74/95 | partial specimen carve |

The full-coverage bins are five distinct faces at seven carves —
per-glyph bitmap dumps (`A`, `a`, `g`, `0`) confirm they are
genuinely different letterforms, not renames.

## 3. The outline font

`fonts/comic-sans-10px.otf` (repo-root, deliberately untracked,
12,020 B, CFF/OTTO): "Comic Sans MS scaled to 10px" — an outline
built in a prior session by tracing the bin's bitmaps. It is the
vector fallback for glyphs the captures never drew. No other outline
exists in the repo; the Mac system fonts (Monaco/Geneva/Chicago/
Helvetica/New York) would have to come from a Mac OS 9 image
`[INFERENCE]`.

## 4. Port status & obligations

- `hwh_assets::GlyphAtlas` renders text from the bins (the
  owner-approved dialog text path); advances fall back to the
  natural `tnr14_adv` table when a bin carries none.
- The bins cover ASCII 32..126 for five faces — anything else
  (curly quotes, accented letters, the unlock dialog's Mac Roman
  `0xd5` apostrophe) needs the outline path or new captures.
- The face map to implement in the port: Times → the frozen
  `font.bin` (already the default); the handwriting face →
  `[VERIFY]` which bin the original's MarkerFeltThin text carved;
  UI chrome faces → no bins, Mac system faces needed.
- Census tooling: `port/crates/hwh-app/examples/fontsheet.rs`
  renders every bin + gaps to `.omc/org/20261104-2119/readouts/
  fontsheet.png` for owner review.

## 5. The caption face = MarkerFeltThin (evidence round 2026-11-06, addendum)

The original's caption strips (`golden/macos9/sessions/original-bioclass/
capline_00..17.png`, 740×90 @2×, the 25-page caption table's texts)
prove the play captions draw in the FELT-PEN face — wobbly baseline,
varying stroke width, single-story 'a'/'g' — i.e. MAIN16.DLL's
`MarkerFeltThin-Plain` (@0x8f64c). The port's caption path currently
draws the owner-ruled Comic Sans atlas (`text.rs` CAPTION law); the
A/B evidence for an owner re-ruling is at
`.omc/org/20261104-2119/readouts/caption-face-ab.png` (three pages:
the original strip above, the port's render below — same text, same
scale, clearly different letterforms).

Carve status [LANDED v1]: all 18 strips transcribed and paired to
their texts (they are the BIOCLASS captions — "Today was the day
that Susan had been dreading all year." … — not the demo page table;
strip 10/11 are left-clipped "…articipate." variants). The carve:
known-text DP alignment (width priors, spaces want empty) + median-
width instance consensus + anti-alias-aware 2:1 downsample from the
strips' intensity (ink = mean(2-col pair) ≥ 0.30 of the bg..cap
range) + per-strip baselines from the x-height chars. Result: 38
glyphs embedded as `font-markerfelt-capline.bin` behind
`Face::MarkerFelt` — legible ("Today was the day" reads). Refine
pass v2 (quantified): every glyph scored by ink density (solid
merges > 0.55) and expected enclosed counters ('a','b','d','e','g',
'n','o','p','0'); the five offenders ('!', 'S', 'a', 'b', 'p') were
re-picked under hole+density constraints — 'S'/'a'/'p' fixed,
'b' (tiny counter) and '!' (1-px stem) remain [VERIFY; the strips'
resolution limits them]. Segmentation lesson on record: strokes fragment at any
binary threshold (34 col-runs for "Saturday."), so the carve works
from intensity space, never binarized masks.

**v3 — THE REAL FONT + THE CORRECTED FACE LAW (owner session
2026-11-07).** The owner supplied `fonts/Marker Felt.ttf` and corrected
the round-24 inference: **the caption font is NOT MarkerFelt** — the
caption/text face is "something with serifs, like something related to
Times" (= the frozen `font.bin`, the Times-class atlas EXTRACTED FROM
the original's own session, under the natural `tnr14_adv` pen — the
pre-existing law, now owner-confirmed). **MarkerFeltThin-Plain
(@0x8f64c) is the TEXT OVERLAY feature's font** — and the capline
strips (the felt-pen look that seeded the round-24 inference) are
consistent with overlay text captured in that session's band.

What landed for the overlay face: `font-markerfelt-capline.bin`
regenerated (10,114 B, sha256 bc36325d…9c4b36) by
`.omc/org/20261104-2119/evidence/gen_markerfelt_atlas.py` — the owner's
Marker Felt.ttf at the strip-measured SIZE 14 (the capline_00 sentence
advances 313.1 px under this font vs the strip's 314 px ink width),
full ASCII 32..=126, per-glyph hmtx advances in 1/16 px, baseline band
row 12. This retires the 38-glyph carve (whose advance-less bin also
rendered garbled under any pen). En-route discovery, fixed and kept:
`hwh_host::draw_caption` and the paging math both advance by the
natural TNR-14 table — which is CORRECT for the serif caption law (the
atlas-carried-advance docstrings were aspirational, not law; font.bin's
own carved advances stay [VERIFY] cross-checks). Exhibit:
readouts/caption-markerfelt-v3-vs-original.png — the OVERLAY face's
render (felt-pen, single-story) against the caption strip (machine
serif): a FAMILY CONTRAST exhibit (post-v4 clarification, vision-QA
round 42 — the strip was never felt-pen); the comparable datum is the
line width only (324 vs 328 px on a 313 px line).

**v4 — THE CAPTION FACE LANDED: Times New Roman 14 (owner ruling
2026-11-07: "probably something like Garamond or Times").** The chain:
(1) the session's own extracted glyph masks (`font/glyphs.npz`, Oct 7)
show a TWO-STORY machine serif — not hand-drawn; (2) a width fit of the
macOS serif candidates against the three capline sentences picks Times
New Roman 14 (mean error 1.8%; Georgia 3.8%; nothing Garamond-class
ships with macOS); (3) the golden-validated pen (`tnr14_adv`, natural
TNR-14 advances × 0.99 — 25/25 frame-measured demo page widths,
readouts 002/003) was ALWAYS Times-14. **The discovery:** the frozen
`font.bin`'s GLYPH bits are a CASUAL single-story face (hand-drawn
'a'/'e'/'S' — ASCII-art proof below) despite its
`font-times14-carvedadv` filename — its glyph plane most plausibly
carved from the overlay-face ink in an earlier session. The file stays
untouched as the historical artifact.

    font.bin 'a' (single-story — NOT the original's captions):
    .####..../ #..#..../ ....#..../ ...##..../ #..#..../ .##.##...

LANDED: `fonts/font-times14.bin` (95 glyphs, 11,374 B, sha256
55ca2c78…a956aea; gen_times14_atlas.py — Times New Roman 14,
threshold >100, 15-row band baseline 11, trailing advances = the SAME
natural law as tnr14_adv so pen and atlas can never disagree) loaded
through `Assets::font_atlas`. **LEFT-BEARING LAW (VIS-1, round 90):**
each glyph's cell carries its natural PIL left bearing (pad blank
columns before the ink; negative bearings clamp tight), so ink lands at
pen + bearing — the engine's cache-cell behavior. Without it the "'"
tick fused with the preceding "I" serif ("I˘m"); the golden f00136
zoom shows the tick as a straight cap-height bar with a clear gap.
Widths vs the strips: 318.7/54.3/360 px
against 317/53/356. Verification: readouts/caption-face-ab.png — the
three pairs match family, widths and x-heights. OWNER CONFIRMED
2026-11-07: "that's the exact font!" — Times New Roman 14 is THE
caption face (the heavier-stroke read was the capture's AA bloom, not a
weight variant). Face law summary:
CAPTIONS/TEXT = Times-14; TITLE = Comic Sans (round-5 ruling); TEXT
OVERLAY = MarkerFeltThin (the owner's Marker Felt.ttf, §5 v3).
