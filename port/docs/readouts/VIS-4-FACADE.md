# Readout — VIS-4 (the OS9 window furniture facade for the GUI play view)

## Summary
The editor GUI's play view (theater playback + frozen preview) now composes
inside a pixel-law replica of the original's Mac OS 9 document window:
title bar (stripe band, highlight, shade line, the captured title-bar
widget, the play file name as the system-font string), 1-px outlines, the
four platinum bevels, the bottom grow bar, and the drop shadow — all
presentational (no window behavior, no hit-target changes). The 640×455
stage canvas embeds at the golden's exact registration (facade (6,24) =
raw (316,84), VIS-2's law), so the stage rect stays exactly where VIS-2
pinned it (502×252 at engine (70,23), port interior (70,21)–(569,270));
canvas pixels pass through verbatim. Delivered: the new
`hwh-editor-gui::os9` module (law + 6 unit tests), the `paint_frame` →
`paint_theater` cutover in app.rs, a `--facade-probe` headless seam, the
GUI-4 owner verdicts, and this readout.

## Evidence

### 1. The furniture pixel law (measured, not invented)
All constants are JPEG-median-pinned from
`golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg` and verified
byte-stable across `f00002.jpg` and
`golden/macos9/sessions/theater-idle-capture/frames/f00001.jpg` — **0
differing title-bar pixels idle vs play** (full title-bar diff, threshold
90), so the furniture is static and the close/zoom widgets are drawn
exactly as captured, never pressed. Window rect raw (310,60)–(962,548)
per the demo-vm-capture meta GEOMETRY-V2; canvas at raw (316,84) (VIS-2:
engine row 2 = canvas row 0) → canvas (0,0) at facade (6,24), facade image
653×489 (the 652×488 window + the 1-px right/bottom drop shadow the meta
records outside the border).

| element | facade coords | measured law (raw medians) |
|---|---|---|
| outlines + drop shadow | row 0/487, col 0/651, shadow col 652 + row 488 | black (0..2) |
| highlight row | row 1, cols 1..650 | white (253..255) |
| bar rows | rows 2..3, 16..19 | gray (201..207 → 204) |
| stripe band | rows 4..15: even rows WHITE (cols 5..630), odd rows stripe (cols 6..630) | stripe (112..133 → 119); white spans raw 315..601 + 668..939 |
| title shadow line | row 20, cols 5..646 | shade (145..157 → 153) |
| left bevel | col 1 white, col 2..3 gray, col 4 shade **from row 21 only** | col 314 reads ~200 gray through the title zone, 154 below — the shade column starts at the content top |
| right bevel | col 647 white, col 648..649 gray, col 650 shade | col 957 (255) / 958..959 (204) / 960 (153) |
| dark dressing bands | rows 21..23 (5,0,2), rows 479..482 (7,1,3); slivers col 5 + col 646 (3,0,0) | modal of raw rows 81..83 / 539..542, cols 315/956 |
| bottom grow bar | rows 483..486, cols 5..650: white/gray/gray/shade | raw rows 543..546 |
| title-bar widget | 12×12 at facade (635,4) = raw (945,64) | 4-level replica: dark 35 / mid 135 / glyph 170 / gray 204 (BOX_MAP in os9.rs); identical idle/play/post-play |
| title clearing | gray, ink ±4 px, centered on the window | golden ink raw 607..664, clearing 603..668 (light rows read 602..667 — ±1 JPEG); stripe rows match the symmetric 293..358 exactly |

### 2. The title string
The title is the play file's basename (`window_title`; empty path →
"untitled", the Mac convention) — the original's window shows DEMO.HHI
(session meta). Drawn centered on the window (golden ink center raw 635.5
= window center 325.5, exact) at continuous (326.0, 11.0), egui
proportional 12.5 px (golden cap height 9 px, raw rows 66..74). The 1×
layout width sizes the stripe clearing (`title_clearing` = ink ±4).
Deviation, documented: the glyphs are egui's font, not Chicago — the repo
carries no Chicago bytes and the engine has no text APIs at all (VIS-3
§3); a Chicago-metric face would be a new carve from lossy JPEG with ~9
glyphs of support. Presentational string only; the furniture geometry is
what the ticket pins.

### 3. Visual verification (Rust-rendered, not a replica)
`--facade-probe /tmp/vis4_stage.ppm /tmp/vis4_facade_rust.ppm 58` — the
real `os9::facade` output embedded the actual port theater frame at tick
3990 (VIS-2's f03990, the same tick as golden f00136), then compared
against the golden window crop:

- furniture region (facade minus the canvas rect): **mean |Δ| 10.6**
  (sum over RGB; JPEG-noise level), **>90 pixels: 554 / 28,117
  (1.97%)** — of which ~305 are the title glyphs (painted by egui at
  runtime; absent from the probe image by construction) and ~247 are the
  rows 479..481 dropped-art band (below).
- the remaining furniture (borders, bevels, stripe band, widget, grow
  bar) diffs at JPEG-noise level only.
- composites written: `/tmp/vis4_side_by_side.png` (golden | facade),
  `/tmp/vis4_titlebar_2x.png`, `/tmp/vis4_bottom_2x.png`,
  `/tmp/vis4_diffmap_2x.png`. The side-by-side reads as the same window:
  identical title bar structure and widget position, the stage box, EXIT
  sign, projector art and caption band all at the same window-relative
  positions.

**Known limitation (documented, out of lane):** facade rows 479..482 (the
4 dark rows below the canvas) are a flat fill of the measured band dark.
In the golden those rows carry the continuation of the caption-well/
projector art that the port canvas clip dropped (the engine plane is
462 rows; the port canvas is 455 — VIS-2's documented shift/clip).
Restoring them would be engine-compose work (hwh-host), not GUI
furniture; the flat modal dark is the honest presentational fill (the
band luma is ≤ 10 vs art speckle ≤ 60 — invisible at 1×).

### 4. Stage rect untouched
`facade()` copies the 640×455 stage rows verbatim into the image (unit
test `facade_dims_and_canvas_placement`: stage (0,0) → facade (6,24),
stage (639,454) → facade (645,478), stage interior pixel (70,21) →
facade (76,45) = raw (386,105) — the golden's measured stage frame-line
row). No hwh-host/compositor code changed; the VIS-2 pin (502×252 at
engine (70,23), port line rows 20/271, cols 69/570) is untouched by
construction and confirmed by the side-by-side alignment.

### 5. Gates (run once at round end; workspace test gate run twice, byte-stable)
- `cargo test -p hwh-editor-gui --release` → **6 passed / 0 failed**
  (new law tests: dims+canvas placement, outlines+shadow, title-bar
  rows, clearing-tracks-ink, bevels+bands, widget-map + no-stripe-leak).
- `cargo test --workspace --release` → **1022 passed / 0 failed /
  29 ignored** (97 suites, all "0 failed"; run twice with identical
  totals — baseline 1011 + 6 new os9 tests + 5 from sibling lanes).
- `cargo clippy -p hwh-editor-gui --all-targets --release` → **0
  warnings**.
- `cargo clippy --workspace --all-targets --release` → **0 warnings**
  (the RE-MEASURE lane's 3 in-flight `hwh-logic` walk-v2 warnings were
  flagged to that lane, fixed, and the gate re-run clean; the lane also
  updated its table-test keys — workspace tests re-run after that:
  same totals).
- `cargo run -p hwh-logic --release --bin hwh-play --quiet --
  "$PWD/../demo.hhi" --first-shot-check` → **P1 DISPATCH SELF-CHECK
  PASS** (rc 0).
- Not committed (the orchestrator integrates).

## Files changed
- `port/crates/hwh-editor-gui/src/os9.rs` — NEW: the facade pixel law
  (constants + `facade()` + `title_clearing()` + 6 unit tests).
- `port/crates/hwh-editor-gui/src/app.rs` — `paint_frame` →
  `paint_theater` (both play call sites; facade build + egui texture +
  title text), `fit_zoom_dims` helper, `window_title` helper.
- `port/crates/hwh-editor-gui/src/main.rs` — `--facade-probe` headless
  seam (P6 PPM in/out through the real law) + `parse_p6`.
- `port/PROGRESS.md` — round 100 entry.
- `port/docs/readouts/VIS-4-FACADE.md` — this file.

## Issues / risks
- Workspace clippy 0-gate: the 3 `hwh-logic` warnings flagged to the
  RE-MEASURE lane were fixed by that lane and the gate re-run clean
  (0 warnings). RESOLVED.
- The title glyph face is egui's (no Chicago in-repo) — a documented
  substitution, scoped to the ~58×9-px title string; furniture geometry
  is exact.
- Facade rows 479..482 are the flat-band fill (the dropped-art rows —
  see §3); reopening them = an engine-lane ticket (extend the compose
  plane), not a GUI fix.
- `paint_theater`'s egui runtime pass (texture upload + text paint) is
  compile-verified + pattern-reuse (the old `paint_frame` texture path,
  rustvoicetts's `painter.text` pattern); the pixel law itself is
  test- and probe-verified headlessly. No interactive GUI capture
  exists for the theater button (the picker probe seam doesn't reach
  it); a GUI-6-style capture seam for the play view would close that.
- VIS-4's ticket text mentions "close box" — the goldens show NO close
  box on this window (left title-bar zone is bare stripe on every
  captured frame); the only widget is the right-side 12×12 (replicated
  verbatim, semantics unadjudicated — windowshade/zoom candidate). The
  facade reproduces the capture, not the folklore.

## GUI-4 owner verdicts (recorded per `tickets/GUI-4-editor-facade-decisions.md`)
1. **Top bar**: KEEP the port's egui bar. Every editor golden has Finder
   frontmost — the original's app menu-bar titles are unobservable; no
   byte law to copy. The play view (not the editor shell) is what the
   goldens pin, and it now carries the exact furniture.
2. **Script pane**: KEEP the port pane. No golden shows the original's
   Script window open (GUI-1 owns the strip-cell question).
3. **Character well**: KEEP inline widgets. The captured state shows
   labels + red star only; the mood/facing dialog is uncaptured — no
   law to copy, so no restructure.
4. **Window size**: the PLAY VIEW now composes at the golden window's
   exact metrics (652×488 + shadow; canvas at (6,24)) scaled by
   fit-zoom — the decision lands with this round. The editor shell
   keeps its native size (the ≈650×490 golden editor window is the same
   furniture class, but the editor shell has no ticketed law this
   round).
5. **Theater-in-editor**: entry behavior unchanged (pane swap inside
   the app window); the play view now PRESENTS the original theater
   window's furniture, which is the observable content of the original's
   window swap.
6. **Picker**: NO VERDICT — parity baseline missing (no golden picker
   state). Needs a new golden session or a BLTd-template comparison;
   CEO queue.

## Handoff to CEO (PLANNER)
VIS-4 is implemented and verified at the probe level; all gates green
(workspace clippy re-run clean after the RE-MEASURE lane's lint fixes). Open
threads: (a) the dropped-art band rows 479..482 could become a small
engine ticket if the CEO wants the well bottom exact; (b) GUI-4 items
1/2/3/6 are recorded as KEEP/needs-golden — route item 6 (picker golden
session) if wanted; (c) the theater streaming black-frame behavior is
GUI-5 (untouched here).

## Suggested decision
accept — close VIS-4 as landed (furniture per the pinned metrics, stage
rect untouched, crate gates green), with the two documented limitations
(egui title face; flat dropped-art band) and the hwh-logic lint handoff
noted above.
