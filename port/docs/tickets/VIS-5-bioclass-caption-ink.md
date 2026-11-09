# VIS-5 — per-play caption ink: bioclass draws off-palette olive, port hardcodes sage slot 61
- **Summary**: The original's caption ink differs per play (demo sage = clut 999[61]; bioclass olive ≈ (157,170,68), no palette entry). The port draws `CAPTION_SLOT = 61` for every play — wrong ink for every non-demo play.
- **Reported by**: VIS-3 byte-adjudication lane (round 92)
- **Assignee**: engine (caption/palette lane)
- **Priority**: Normal

## Background
While byte-adjudicating VIS-3 (readout `port/docs/readouts/VIS-3.md`, round 92),
the caption fill law was verified against clut 999: the demo's sage
(203,217,163) IS palette entry 61 and the port matches it exactly (VIS-3
retired as capture bias). The bioclass session — audited as a cross-check —
turned out to draw its captions in a DIFFERENT ink entirely: olive
~(157,170,68) mean over 3,098 ink px in `original-bioclass/frames/p00420.jpg`
and (162,172,73) across all 30 `capline_*.png` strips. The difference is real,
not capture bias: the two sessions' shared art agrees cross-session (title
yellow L1 20), while the caption inks sit L1 ~180 apart. The olive matches NO
clut 999 entry (nearest [97] (151,139,85) at L1 51), so the original rendered a
raw RGB for bioclass captions. The port hardcodes slot 61 in
`hwh-host/src/text.rs` (`CAPTION_SLOT`), so its bioclass caption band is
structurally sage-vs-olive wrong; the bioclass goldendiff pin (8.5206) absorbs
the error through its resample blur (16,48,1296,964 crop → 455×640), so no gate
currently fails on it.

## Scope
- Locate the byte law for the per-play caption ink. Searched and ruled out
  (round 92, readout VIS-3 §4): the .hhi files (no color fields, no attribute
  control bytes), per-RF palettes (all `clut 999`/`pltt 999` identical),
  `MOD 128` (1 byte), single-byte immediates in MAIN16/HH16 code
  (`mov al,0x3d`-family scan empty). Remaining candidates, in order:
  1. MAIN16/HH16 initialized-data scan for an RGB triple near (157,170,68) or
     a small per-play ink table (3×u8 / 3×u16 patterns);
  2. the op-9 title "style" byte semantics (`<< 9 style \rTitle\0 align >>`) —
     a style→ink map would also explain demo style 4;
  3. the caption draw path in MAIN16 seg 4 (FontPreRender `1018:1bf0` /
     FontGetGlyph `1018:1c51` census band) — find the ink operand's data source
     and whether it reads a global set per play/scene.
- Fix ONLY once the law is byte-sourced (a measured palette entry, a data-seg
  literal, or a play-file field): wire the per-play ink through
  `hwh-host::text`/`compositor` (the caption stage carries one ink slot today).
- If the law is unreachable from repo bytes, close as CARRIED with the evidence
  above (never fit to capture pixels).

## Acceptance criteria
- [ ] The ink color's byte source is cited (file + offset), or the ticket is
      closed CARRIED with the ruled-out list extended.
- [ ] If fixed: the port's bioclass render inks captions with the byte law
      color; the demo render is byte-unchanged (slot 61); a test pins the
      per-play ink selection.
- [ ] Bioclass goldendiff mean does not regress above the 8.5206 pin (a real
      fix should LOWER the caption-band contribution).

## Inputs
- `port/docs/readouts/VIS-3.md` (round 92) — full byte audit + ruled-out list
- `iso_extract/MAIN.RF`, `iso_extract/MAIN16.DLL`, `iso_extract/HH16.EXE`
- `golden/macos9/sessions/original-bioclass/{frames/p00420.jpg, capline_*.png}`
- `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg` (sage reference)
- `port/crates/hwh-host/src/text.rs` (`CAPTION_SLOT`), `port/crates/hwh-assets/src/palette.rs`

## Output contract
- Readout `port/docs/readouts/VIS-5.md`
