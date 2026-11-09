# Readout — WINDOW-GEOM (round 106: the editor shell window law)

## Summary
Measured the golden editor document window from the two PNG session
captures (lossless, cross-checked byte-for-byte on the frame), reconciled
it against the port shell, and adjudicated per the ticket's decision
rule: the golden metrics are fully decodable (652×488 — the theater
facade's own chrome class), and the port's 1280×800 with its accidental
1.2516× chrome zoom had no documented cause. LANDED the golden's
chrome-scale law: the shell now sizes itself (`app::shell_inner_size()`)
so the 640×455 chrome plane renders at zoom exactly **1.0** beside the
owner-kept panes — verified live at zoom 1.002/1.006 (±1 px). The raw
652×488 rect itself remains owner-ticketed (it cannot host the two
GUI-4-kept panes without breaking golden pane scale).

## Evidence

### 1. The golden editor window (pixel law, both sessions agree)
Sources: `golden/macos9/sessions/wake3.png` and `step_setting.png`
(1280×768 RGB PNG). Both show the identical window rect — measured
independently in each:

| element | measurement (screen px) |
|---|---|
| window border rect | **(314,142)–(965,629) = 652×488** |
| shadow class | 85-gray line col 966 + rows 630 (the 653×489 incl. 1-px right/bottom shadow, same as the VIS-4 theater meta) |
| title band | rows 143..162 (20 rows: highlight 143..147, plain-gray title "untitled" — NO stripes; Finder frontmost ⇒ inactive window), shade row 163 (85) |
| bevels | left col 314 dark + 315..318 light + 319 dark; right col 960 dark + 961..964 light + 965 dark |
| grow bar | rows 625..628 light between 85-gray rows 624 / 629..630 |
| content area | rows 164..623 × cols 320..959 = **640×460** |
| stage teal frame | rows 164..426 × cols 320..836 (highlight row/col 164/320 + 422/831-832) |
| stage interior | reddish-black (r≥g, dark) cols 331..829 (500) × rows 171..418 (248) — content (11,7) 500×250 per `editor_ui::STAGE_PANEL` (the port's decoded law; matches) |
| strips | Character/Narrator 430..475; setting label 478..496, thumbs 498..543; characters label 545..563, heads 565..611; dark separators 427..429, 476..477, 497, 544, 564, 612..617; bottom band 618..623 |
| right column | teal, content cols ~517..639 (stage-frame right edge → bevel), Script / Edit Scene / Theater ellipses + playback balls (GUI-1's cell law owns the labels) |
| menu bar | rows 0..19 screen-wide (Apple glyph at x≈307), NOT part of the window |

Cross-check: `step_setting.png` returns the identical border rect
(314..966 × 142..630 col/row profiles) — the editor chrome is
state-stable across the session, confirming GUI-SWEEP's classification.

### 2. The port before the fix (the divergence)
- Window inner 1280×800 (`with_inner_size` at founding commit 006a23e6,
  no rationale anywhere in code, docs, GUI-4, or readouts; GUI-4 #4
  explicitly recorded "the editor shell has no ticketed law this round").
- The chrome plane (640×455, pixel-exact golden decode) rendered at
  `fit_zoom` = **1.2516** (x-bound): pre-fix capture
  `editor-main-window.png` measured stage teal frame 647 logical px wide
  vs golden 517 → z=1.2516; strip border pitch ratio 47 golden px → 59
  logical → 1.255. Pixel art upscaled 1.25× (blurry at retina 2.5×
  device px per golden px) — divergence without cause.

### 3. The adjudication + landing
Decision rule: metrics decodable → land — with one wrinkle the raw rect
cannot survive: the golden 652-px width cannot host the two owner-KEPT
panes (GUI-4 #1 the egui top bar, #2 the 460-px script pane: 460+640 >
652, and a naive 652×488 landing would shrink the chrome to zoom ~0.28,
failing the ticket's own "each pane still matches its golden reference
at the new size" test). LANDED the golden's *chrome-scale* law — the
property the golden actually pins (content 640 wide, chrome 1:1):

- `app::shell_inner_size()` = `[460 + 19 + 640, 96 + 455 + 6]` =
  **1119×557** (pane + measured panel margins + chrome width; top
  region + chrome height + bottom margin), used by
  `with_inner_size` in `main.rs`.
- `fit_zoom` now pins to exactly 1.0 (unit-tested), so the stage panel,
  both strips, and the right column render golden-true 1:1 by
  construction (they are pixels of the chrome plane).
- Script pane (460) and top bar unchanged — their laws are untouched.

### 4. Live verification (fresh capture)
Post-fix run captured to
`port/docs/captures/gui-sweep/window-geom-zoom1.png` (retina
screenshot crop): stage black interior **501×249.5 logical** vs golden
500×248 (+1 px border) → zoom **1.002 / 1.006 ≈ 1.0**; teal stage
frame height 261 logical = golden 261. Every pane at golden scale.

### 5. Gates (run once)
- `cargo test --workspace --release` → **1035 passed / 0 failed / 29
  ignored** (incl. the 2 new `window_geom_tests`).
- `cargo clippy --workspace --all-targets --release` → **0 warnings**.
- `cargo run -p hwh-logic --release --bin hwh-play --quiet --
  "$PWD/../demo.hhi" --first-shot-check` → **P1 DISPATCH SELF-CHECK
  PASS** (rc 0).
- Not committed (the orchestrator integrates).

## Files changed
- `port/crates/hwh-editor-gui/src/app.rs` — the WINDOW-GEOM law consts +
  `shell_inner_size()` + 2 law tests.
- `port/crates/hwh-editor-gui/src/main.rs` — `with_inner_size` cutover.
- `port/docs/captures/gui-sweep/window-geom-zoom1.png` — NEW post-fix
  verification capture.
- `port/PROGRESS.md` — round 106 entry.
- `port/docs/readouts/WINDOW-GEOM.md` — this file.

## Issues / risks
- The 19/96/6 margin constants are measured from the egui default frame
  at this layout; if a later round restyles the top bar or panel
  margins, `shell_inner_size` must be re-measured (the tests pin the
  arithmetic, not the egui frame — a live-capture re-check is the
  honest gate, as done in §4).
- Minor zoom residue (1.002–1.006) is ±1-px mask noise in the
  measurement, not a layout error; `fit_zoom` computes 1.0 exactly.
- `--facade-probe` / theater / preview modes use their own
  `fit_zoom_dims` paths (facade 653×489) — unaffected; at 1119×557 the
  facade view letterboxes slightly smaller than before, still ≥1:0.96
  of its own law (VIS-4 fit-zoom behavior unchanged in code).

## Owner ticket (the remaining decision, with measurements)
**Pure 652×488 shell**: to present the editor at the golden's raw window
rect, the left 460-px script pane must yield — the chrome already
carries the original's own decoded Script pane
(`hwh_host::editor_ui::Pane::Script`, swapped by `dispatch_hit` at
app.rs:1498-1504 — the original's in-window pane swap, GUI-4 #5's
mechanism). Dropping the port's left pane for the chrome pane would make
`with_inner_size([652.0, 488.0])` render everything golden-true
including the window rect; keeping the pane is the current GUI-4 #2
verdict. Either is one owner sentence away; measurements above suffice
to execute either branch. Until ruled, the chrome-scale landing (this
round) is the golden-true state that keeps both owner verdicts.

## Handoff to CEO (PLANNER)
Law landed and verified; one owner decision queued (pure rect vs kept
pane — see above). GUI-1/2/3/5 strip-content tickets are unaffected
(their golden references are chrome-plane pixels; at zoom 1.0 they now
compare exactly 1:1 instead of 1.25×, which also makes future GUI
diffs cheaper — crop-and-compare without rescaling).

## Suggested decision
accept — close WINDOW-GEOM as landed (chrome-scale law + tests + live
verification), with the pure-rect shell queued as an owner sentence.
