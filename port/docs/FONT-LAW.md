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
