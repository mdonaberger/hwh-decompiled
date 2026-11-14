# Changelog

Cumulative entries per working session; newest first. All dates 2026.
`port/` is the only non-frozen tree; gates = `cargo test --workspace
--release` + `cargo clippy --workspace --all-targets --release` in
`port/`.

## Nov 13 — the chrome-only editor shell (rounds 216–226)

**The hwh-editor GUI presents only the reproduced program** — the egui
era's toolbar/panels/windows are stripped; every visible pixel is
chrome-drawn from MAIN.RF/ENGINE.RF censuses or capture-baked bands
(`hwh-host::editor_ui`, census-locked), with egui surviving purely as
the input/raster substrate.

### The screen (216)
- The viewport = the original's screen slice: the chrome's menu-bar
  strip (MBAR 128 law, pub `draw_menu_bar`/`draw_popup_menu`) above the
  OS9 document-window facade (`os9::facade`, 652×488 golden class) around
  the 640×455 chrome plane, golden 1:1 zoom (`shell_inner_size`).
- The in-canvas menu-bar fold retired (`with_menu_bar`, `EditorHit::
  MenuBar` deleted; the sidebar bake runs from row 0); the bar's popups
  drop over the facade top with the open title inverted (System 7,
  `ChromeMenu.bar_col`).
- Errors surface as the runtime-filled BLTd 207 alert (`fail`); statuses
  stay written, log-only (the original has no status strip).

### The boot lane (217, `intro.rs`)
- Every launch plays the main activity's intro before the editor: the
  splash (MAIN.RF Im08 9, 72 ticks [VERIFY]) + the 56-cel credits roll
  (5 ticks/cel, the owner's 6 fps ruling) — 352 ticks, silent (the
  boot's `snd` bands never shipped), fullscreen, wall-clock anchored.
  `HWH_EDITOR_NO_INTRO=1` skips (a port dev seam). Law test pins the
  352-tick walk.
- A fresh play's facade title reads "untitled" (the default path was a
  file that doesn't exist).

### The theater (218–219)
- Presentation verified against the theater-idle goldens: the golden
  `compose` screen (black field, letterboxed movie, projector, EXIT
  sign) — the streamed frames already carried it (`recompose` →
  `compose` with the chrome).
- The pre-Ready placeholder carries the theater chrome (`TheaterChrome`
  blitted over the stage compose — the session-static surround law).
- The EXIT sign's click leaves the theater (the pink census bbox in
  strip 961 → the frame rect (581,286)–(636,334)).
- The projector play/pause control is live: both arts carried
  (`projector_play` = Im08 931), the drawn state follows the pause, and
  clicking toggles through one law with SPACE (`toggle_theater_pause`).

### The dialogs' wells (221–222, 223)
- The Titles duration well opens BLTd 208's kind-26 menu (2/4/6/8/10
  Seconds verbatim); a select updates the dropdown (the op-17 token
  write stays [VERIFY]).
- The SFX list's rows select (the editor-04 golden's highlight state)
  and the scroller is real: `sfx_thumb_rect`/`sfx_thumb_top_to_scroll`
  (the script pane's proportional arithmetic), trough page + thumb drag
  + arrows; the scrollbar-inside-the-list-box census overlap pinned.
- The Pronounce field's typing zone (the third invisible zone; the
  `pron_text` borrow hack died).
- The invisible edit zones' selection band is a neutral translucent
  highlight (egui's theme blue no longer bleeds over the chrome).

### The SFX dialog's real data model (223)
- MAIN.RF sndF 0..13 decoded — FOURTEEN category tables (`sfx::
  sfx_categories`; Animals 58 … Weather 6). The Category well opens the
  categories popup; a select switches the list (scroll resets,
  selection clears); the scroller's total is the category's own. The
  invented `SFX_CATEGORIES` placeholder deleted (clean cutover).
- `ChromeMenu`'s flag creep retired into `MenuPayload`
  (Rows/Durations/Categories/Poses).

### The strips' paging arrows (224)
- Cel 953's baked ↑/↓ boxes beside each strip (measured off the
  editor-01 A/B render) are wired as the keyboard laws' mouse twins:
  the setting pair runs the block-jump body (⇧[ / ⇧], round 181), the
  character pair the strip-window body (⇧← / ⇧→, round 182).

### The idea generator + mood speech grammar (225–226)
- The corpus located and decoded (`hwh_assets::idea`): MAIN.RF's
  per-role STR# bands (roles 1..30, sub-tables 1/2/3/4/8) whose speech
  pool self-classifies by edge tokens (leading `MoodStatementIntro{k}`/
  `MoodQuestionIntro{k}`, trailing `MoodStatementTag{k}`/
  `MoodQuestionTag{k}`, unmarked = plain dialogue).
- The substitution grammar (`compose` + `IdeaSubs`): `Name1..4`,
  `RoleVerb/RoleVerbing/RoleAbility/RoleAbilitying/
  RoleSingularNoun/RoleSingularObject/RolePluralNoun{k}` (the band's
  rows, the number suffix picking distinct rows), `RoleTitle{}`/
  `RoleTitlePlural{}`, `HobbyVerbing{}/HobbyPluralNoun{}`, `Mood{}`,
  `Setting{}` (the SCNE name), `SheHe{}` [VERIFY]. Classifier tokens
  strip.
- LANE 1: the Idea Machine's three buttons compose real corpus
  sentences (the selected member's role band; each button cycles its
  own pick — no PRNG; the golden's seed line at open). The button→table
  stride rides [VERIFY].
- LANE 2: the mood-speech pools land gated (`mood_speech_rows` — the
  rock star's 10 rows); the THEATER wiring awaits the trigger/timing
  decode (every playback walk carries a runtime oracle — the caption
  surface is the play's own para text).

### The strips are palette browsers (227)
- The strips' ↑/↓ arrows now PAGE — the original's palette-browser law
  (the round-224 wiring no-op'd: the character arrows gated on cast > 7,
  the setting arrows jumped the doc's row instead of the palette).
- The setting carousel: 51 scene rows (35..66, then 11..29), 6 per page,
  9 pages; page 0 = the golden's 35..40. A thumb click selects its
  palette row; the round-186 "current block" law + the
  DEFAULT_SCENE_PICKER fallback die (the palette rows all resolve — the
  demo's page 0 is golden-exact, no fallback).
- The character carousel: the 22 designs rotated to the golden's page 0
  (designs 11..17 — Gus..Ruth); the arrows page unconditionally; a thumb
  click SELECTS the staged member with that design or STAGES the
  unstaged design (the CastBtn path).
- The keyboard remaps: ⇧← / ⇧→ = the page keys; ← / → and the type-ahead
  walk the staged cast with the palette page following; ⇧[ / ⇧] keep the
  doc-row block jump with the page following. The thumbs rebuild stamps
  on the pages alone (the constant-palette law, now literal).

### The palette laws hardened (228)
- The lit frame is PAGE-AWARE: paging away from the doc's row drops the
  red frame (a frame on a row the landed page doesn't hold would lie
  about the doc's state). The fix rode a carousel-math correction: the
  setting palette is two contiguous runs (35..66, then 11..29), not a
  rotation — the old mod formula lied at the seam (row 11 read pos 27,
  its true pos is 32) — and rows outside the runs (the fresh doc's row
  0, the 30..34 gap, 67+) hold no position and never light a well.
- Corpus gates: every setting row 35..=66 resolves a thumb and all 22
  designs resolve portraits — the browsable universe has real art, no
  blank wells. Page-law test: the arrows page with both end clamps, the
  character page resets the lit frame, the setting page keeps it only
  page-aware, both carousels round-trip.

### Retired / cleaned
- `preview.rs` (the frozen-frame lane — the Theater oval and Play
  button enter the theater directly), the design grid + its machinery
  (the staging surface = the captured name popup), the Actions egui
  window (a chrome popup now), the title-dot lane, the scene-row
  DragValue, `stance_icon_rgba`, `cast_thumbnails`.

### Gates
- Workspace 1270/0; clippy --workspace --all-targets 0; `--nogui`,
  `--theater-smoke` (4823 frames cover 0..=4822), `--screen-probe`,
  `--intro-probe` visual passes; live boot/theater smokes panic-free;
  the editor_ab A/B harness re-rendered all eight states with no
  chrome regression.

## Nov 12 and earlier
See `port/PROGRESS.md` (the per-function ledger, rounds 1–215) and the
git history ("updates cumulative to Nov 12, 2026" and earlier).
