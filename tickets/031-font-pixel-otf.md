# Ticket 031 — caption font from the user-provided pixel OTFs

- **Phase:** 2 — Assets/rendering (supersedes the ticket 013 atlas source)
- **Depends on:** 013 (atlas format + loader)
- **Extends:** `golden/macos9/sessions/original-bioclass/font/`, `hwh-host/text.rs`, `hwh-host/player.rs`
- **Status:** done 2026-10-08 (user-reported bug: the 013 editor-specimen
  atlas rendered "super duper garbled" in the player)

## Root cause (found while swapping)

The ticket 013 extractor `tight()`-cropped every glyph to its OWN ink box,
and `FontAtlas::draw_text` draws all glyphs TOP-ALIGNED with no baseline —
so descenders (g/y/p) and short letters (a/e/o) sit at effectively random
heights. Garbling was structural, not a bad harvest per se.

## Change

1. New atlas built from `recomp/fonts/helvetica-12-bold.otf` @ 12px
   (PIL-rendered, coverage threshold 100→255): 95 glyphs (33..126 + a 4px
   space), every glyph on the SAME ascent..descent band (ascent 10,
   descent 3 → 15 rows), x-tight columns. Installed at the canonical
   `font/font.bin`; the old specimen atlas kept as
   `font/font-editor-specimen.bin`.
2. `text.rs`: glyph advance `w+1` → `w` (the old +1 assumed specimen boxes
   with baked-in side-bearings; PIL tight boxes don't carry them — with +1
   the line rendered ~16% wider than the video: 211 vs ~181 stage px for
   the same sentence). Fallback gap 6 → 4.
3. `player.rs`: caption-color target (205,205,110) → (190,195,80) —
   measured off bright caption pixels of original frame p01394
   (mean RGB (184,193,80) post-h264; the old target was far too blue).

## Face/size selection evidence

Rendered the same sentence at helvetica-12 and -bold @ 12 and 13 px vs the
video caption crop (/tmp/font_compare.png): the video's letterforms are
bold with thick pixel stems; bold@12 matches weight and proportion; the
regulars are too thin; 13px runs large.

## Verification

```bash
cd recomp && cargo test --workspace          # 75 passed / 0 failed
cargo run --release -p hwh-app --bin play_hhi -- ../bioclass.hhi /tmp/font-check \
  --fps 30 --bg 600 --camera 89:12:459:197 \
  --font ../golden/macos9/sessions/original-bioclass/font/font.bin \
  --lut ../golden/macos9/sessions/original-bioclass/durations.json
# caption crop vs video: crisp, correctly baselined, correct yellow
time tools/goldendiff/baseline.sh bioclass   # 51.5s cached
```

## Evidence

- 2026-10-08 — suite 75/0 (text.rs advance change covered by existing
  atlas tests). Caption comparison sheet: video vs recomp both legible
  bold pixel Helvetica, correct color.
- 2026-10-08 — RE-BASELINE under the frozen procedure (render legitimately
  changed): mean MAE **54.2436** @ 1689 pairs (was 54.4996 with the
  garbled atlas); meta.json updated (commit, date, flags unchanged —
  procedure untouched, only the render). Run time 51.5s (< 60s).

## Iteration 2 (user feedback, same session): bigger + wrap

- Second report: font "a little bigger" + wrap at screen edges.
- Atlas re-rendered at PIL size 14 (18-row band). Advance still `= w`.
- `Player::render` caption path: word-wrap at stage margins (48px),
  centered lines stacked 20px apart from y=330.
- EVIDENCE: /tmp/wrap_check.png — 3 wrapped centered lines, legible,
  correct color; suite 0 FAILED.
