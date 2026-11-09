# Readout — VIS-3 (caption fill + AA halo: byte adjudication)

## Summary
Ground-truthed the caption band's ink color and the golden "anti-aliased halo"
from the original's bytes, not the lossy golden JPEGs. Verdict: **the port's
caption fill is byte-exact law — VIS-3 is retired as capture bias**; the golden
"warmer core" (220,222,168) is a color the original could not display from its
own palette. The halo verdict: **the original drew binary glyph masks — no AA
law exists in the engine bytes; the halo is capture-chain smear. No port change.**
One new, real finding while auditing the palette law: the bioclass session's
captions draw in an off-palette olive (~157,170,68) — per-play caption ink —
while the port hardcodes slot 61 for every play; ticketed as VIS-5 (no byte law
for the olive yet, so no fix landed from this lane).

## Evidence

### 1. The fill byte law — clut 999 entry 61, exact
- `iso_extract/MAIN.RF` resource `clut 999` (2,056 B: seed 0, flags 0x8000,
  ctSize 255 = 256 entries, `value u16be + R/G/B u16be` each): **entry 61 =
  (203, 217, 163)** — byte-identical to the port's `CAPTION_SLOT` law
  (`hwh-host/src/text.rs:51-52`) and to the port's rendered glyph pixels
  (851 px of exactly (203,217,163) in `/tmp/vs_demo/f03990.png` rows 310-330).
- Every shipped RF carries the same master palette: ACTORS1-4, MAIN, UNMAIN
  `clut 999` are entry-for-entry identical ([61] = (203,217,163) in all six) —
  no per-RF palette variation exists.
- The Mac `pltt 999` resource (4,112 B = 16-B header + 256×16-B PaletteManager
  entries, tolerance 10 on 254 entries) is **entry-for-entry identical to clut
  999** — the Palette-Manager wrapper adds no color law. pltt[61] = sage, L1 0.
- The port's `palette::realize` (18 reserved-slot nearest-match swaps, ported
  from `hollywood-asset-dumper/src/palette.rs`) does not touch slot 61:
  realized[61] = (203,217,163) = raw[61]. Swaps land only on slots 1-9, 246-254
  and their game-color partners (20, 22, 40, 59, 60, 72, 76, 80, 83, 87, 118,
  155, 161, 235, 244).

### 2. The golden "core" is not a displayable color
- VIS-88's golden caption core (220,222,168) matches **no entry of clut 999**
  (nearest: [42] (229,223,155) L1 23, [50] (218,221,186) L1 25, [61] L1 27).
  An indexed renderer drawing from this palette cannot produce that pixel —
  the color is capture-chain output, not screen content.
- Golden caption ink pixels are **never palette-exact** (0 exact, 0 within L1 3
  for [61]/[42]/[50] in the f00136 caption crop) while the same crop's
  background IS palette-exact: (24,24,24) = clut[223] as the crop's modal color
  (7,227 px), and (9,0,3) = clut[241] (canvas fill). Flats preserve; thin strokes
  shift — the JPEG/video-encode signature.
- Every caption ink pixel abuts the background (interior count 0 in the crop;
  13 px glyphs of 1-2 px strokes) — there is no flat ink area for the capture
  to preserve, so every ink pixel carries edge smear.
- Two-ink smear consistency pins the bias magnitude: the demo TITLE ink is
  palette[53] = (217,231,65) (exact entry; the port's `TITLE_SLOT` law) and the
  golden captures it as (216,223,87) — smear L1 31; the caption ink smears L1 27.
  Two independent palette inks, same capture, same ~30 smear → capture bias, not
  a port color error.
- Control experiment: JPEG-recompressing the port's binary caption band
  (quality 60/75/90) scatters ink pixels COOL (toward [50]/[78], never the warm
  [42]); the golden's warm shift must come from the lossy video-encode stage
  before the JPEG frames — no byte-traceable transfer function for that stage
  exists in the repo [INFERENCE on mechanism; the off-palette core itself is
  byte-proven].

### 3. The AA halo — no anti-aliasing law exists in the engine bytes
- **No text API anywhere in the shipped binaries**: `MAIN16.DLL` imports only
  KERNEL/USER/WIN87EM (NE module-ref table; no GDI at all); `HH16.EXE` imports
  GDI but its GDI surface is the DIB/printer blit band — the only GDI-ish
  strings in the binary are the `heatdib.c` error cluster ("StretchDIBits()
  failed!", "SetDIBitsToDevice() failed!", "DISPLAY" device). Neither binary
  contains the strings TextOut/ExtTextOut/DrawText/SetTextColor/GetGlyphOutline
  (byte scan over both files). The window_manager census line "SetTextColor @
  1098:1bb9" is a [VERIFY] guess the bytes refute.
- The engine's own text machinery pre-renders glyph bitmaps into a cache and
  blits them (FontPreRender `1018:1bf0` / FontGetGlyph `1018:1c51` census cites,
  MAIN16) — an indexed mask→ink copy, the exact law the port mirrors
  (`hwh-host::text::draw_caption` writes only slot 61; test
  `caption writes only slot 61` green).
- The palette has **no AA ramp** at the ink↔bg edge: nearest palette entries to
  the ink→bg blend corridor are scattered art colors (L1 2-36), not blend stops
  — an 8-bit device could not display a gradient there even if asked.
- The golden halo profile matches capture smear, not palette-quantized stops:
  golden halo pixels spread continuously (1,920 distinct colors in the ring,
  median nearest-palette L1 13), the same signature the port→JPEG control
  produces (1,424 distinct, L1 11). Verdict: **binary law stands; do not
  implement AA.**

### 4. New finding — per-play caption ink (ticketed VIS-5, not fixed here)
- The bioclass session's captions draw **olive ~ (157,170,68)**: 3,098 ink px
  in `original-bioclass/frames/p00420.jpg` and (162,172,73) mean across all 30
  `capline_*.png` strips — vs the demo's sage. L1 ≈ 180 apart; not a capture
  bias (the two sessions' shared art agrees: title yellow (213,206,87) vs
  (216,223,87), L1 20).
- The olive is **off-palette**: nearest clut 999 entry L1 51 ([97]). It is
  therefore also not the 8-bit rendering of any palette slot — the bioclass
  captions were drawn in a raw RGB the repo's bytes do not carry: not in the
  .hhi files (no color fields; no attribute control bytes in the text), not in
  any RF (cluts/pltt identical everywhere; `MOD 128` is 1 byte), not in MAIN16's
  code as an immediate (no `mov al,0x3d`-family stamping constants found).
- Port impact: `CAPTION_SLOT = 61` is drawn for every play, so the bioclass
  render's caption band ink is structurally sage-vs-olive wrong; the bioclass
  goldendiff pin (8.5206) absorbs it through the resample blur (16,48,1296,964
  crop → 455×640 downsample). Documented + ticketed; no fix without a byte law
  (would be invention).

## Files changed
- `port/docs/readouts/VIS-3.md` (this file) — new.
- `port/docs/tickets/VIS-5-bioclass-caption-ink.md` — new finding ticket.
- `port/PROGRESS.md` — round 92 entry appended.
- No port source, test, or asset changed (byte law already matched the port).

## Issues / risks
- The demo capture's video-encode stage (VM screen → video → JPEG frames) has no
  byte-traceable transfer function in the repo; the mechanism attribution
  ("warm shift from the encode stage") is [INFERENCE], while the decisive facts
  (off-palette core; palette-exact flats; two-ink smear consistency; no text
  APIs in the binaries; no palette AA ramp) are byte-proven.
- VIS-5 (bioclass olive ink) is open: the color's byte source is unknown.
  Candidates for the next lane: MAIN16 initialized-data scan for RGB triples
  near (157,170,68), the op-9 "style" byte semantics, and a per-view caption
  path distinct from the demo's well text.
- Sibling lanes were mid-flight when this lane read the workspace; gate totals
  below are this lane's single run.

## Handoff
- VIS-3 is CLOSED (retired as capture-bias with byte cites above). VIS-5 carries
  the bioclass ink question to the CEO's queue. VIS-1/VIS-2 closed by their
  lanes; VIS-4 (GUI facade) remains open.

## Suggested decision
accept — retire VIS-3 (port fill = palette byte law; halo = capture artifact,
do not implement AA); triage VIS-5 (real per-play ink gap, demo parity
unaffected, bioclass baseline currently absorbing it).
