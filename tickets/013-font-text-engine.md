# Ticket 013 — Font: glyph atlas capture + text engine

- **Phase:** 3 — Rendering
- **Depends on:** 011 (text layer exists); 002 (golden VM for glyph capture)
- **Extends:** `recomp/crates/hwh-host/` (+ a capture step in `tools/goldencap`)
- **Original:** font load `FUN_1018_1429` (Monaco → Helvetica fallback); **pre-rendered
  glyph cache** (pre-render `1bf0`, get-glyph `1c51`); font ID global `0xF74`; TextEngine
  ctor `FUN_1138_02d2` (~390 lines), measure `FUN_1138_0db2` (~350 lines), word wrap
  `FUN_1138_1395` (~260 lines) — annotated in `src/util/module_utility.cpp`; text draw
  `FUN_1018_23d0`; text sprites are a **distinct sprite class**
  (`"ActivateSprite__non_text_sprite"`, `"ConvertSpriteTextRange__non_text"`).

## Background

The original renders text with GDI using Monaco (Helvetica fallback) — OS-rasterized,
so we cannot reproduce it by rasterizing a TTF ourselves (hinting/rounding differences
would break frame diffs). The engine itself keeps a **pre-rendered glyph cache**; we
capture that cache from the golden VM and use it as the authoritative font atlas.
Bit-perfect text = exact glyph bitmaps + exact layout math (measure + word wrap).

## Tasks

- [ ] Capture pipeline: from the QEMU Win98 VM, extract the glyph cache contents
      (preferred: memory-dump approach via QEMU monitor `pmemsave` at a breakpoint in
      the glyph cache path `1bf0`/`1c51`; fallback: render a known charset in-game and
      cut glyphs from screen captures). Store as `golden/font-atlas/` — glyph bitmaps
      + per-glyph metrics (advance, bearing) + the font ID mapping.
- [ ] `GlyphAtlas` in `hwh-host`: lookup by char → bitmap + metrics; blits to the text
      layer via the standard masked path.
- [ ] Port TextEngine measure (`FUN_1138_0db2`) and word wrap (`FUN_1138_1395`) with
      **exact integer/FP arithmetic as in the raw** (measure may use FP — pin op order;
      this is one of the two FP touchpoints, see ticket 016).
- [ ] Title rendering (op 9: style, text, alignment) and speech-bubble/caption text on
      the text layer, positioned per actor mouth offset (`ActorToken +0x37`).
- [ ] Tests: wrap/measure unit cases derived from the raw (long line, exact-fit line,
      word longer than line); a committed fixture frame with a full caption + title
      renders byte-exact.

## Acceptance criteria

1. Atlas capture documented + committed under `golden/font-atlas/`.
2. Text frames byte-match fixtures (captions + titles).
3. Measure/wrap port cites raw line numbers; FP ops pinned.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- --nocapture
ls golden/font-atlas/  # glyphs + metrics present
```
Checker: confirm the capture method is documented well enough to redo on a fresh VM,
and that wrap tests include the pathological cases above (wrap bugs hide in exact-fit
lines).
