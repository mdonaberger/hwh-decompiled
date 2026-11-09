# Readout — GUI-FIXES (round 102)

## Summary
All four actionable GUI-sweep tickets fixed in `port/crates/hwh-editor-gui` + `port/crates/hwh-host`, plus GUI-6's capture seams (the cheap in-scope extra). GUI-4 untouched (owner decisions). Per-ticket readouts with full evidence: `GUI-1.md`, `GUI-2.md`, `GUI-3.md`, `GUI-5.md`, `GUI-6.md` (same directory).
- **GUI-1**: the sidebar bake's master (a script-pane capture) stamped "Add Scene" over the mode law in both panes. The golden's own Script oval is now baked (`chrome_bands::SCRIPT_OVAL`, round-13c law, recon MSE 33.7) and stamped in Setup only. Pixel: MAE 7.7 (Script, editor-01) / 22.1 (Add Scene, editor-03; master-carried ovals calibrate 23–24). Law test `sidebar_bake_keeps_the_mode_top_oval`.
- **GUI-2**: the setting strip shows `DEFAULT_SCENE_PICKER` (rows 35..40) — the DB's constant palette page, not a doc view (the old doc-row math resolved to missing cels → the sweep's white cells). Per-cell identity/order matches the golden (bedroom/arcade/diner/couch-day/couch-night/school).
- **GUI-3**: the character strip shows the default-cast portraits ACTR 11..17 (Gus, Lilly, Matt, Jenny, Susan, Gary, Ruth — the demo cast's first seven, golden slot order), replacing the 22-design well set's first seven. Per-cell identity/order matches the golden.
- **GUI-5**: the theater paints from Play — the doc's stage composes as the instant placeholder (no black pane), the mixdown + stream moved to a concurrent audio lane reporting `Ready` itself (frames stream during the mix), and the display master gates on `ready` (the pre-Ready wall clock no longer fakes "tick 2142/0"). `--theater-smoke` PASS: 4127 frames cover ticks 0..=4126; live capture at ≈+6 s shows the staged stage + honest status.
- **GUI-6**: `HWH_EDITOR_SCENE_PROBE` / `_SCRIPT_PROBE` / `_FILEMENU_PROBE` / `_THEATER_PROBE` env seams (frame-1, take()-consumed, like the picker probe); the Script-window gap remains GUI-4 #6 (owner).

## Evidence
- Pixel verifications vs the pinned golden reference (canvas origin (36,57), scale 2.0): GUI-1 MAEs above; GUI-2/3 per-cell MAE 26.8–38.4 (RGB-sum) with per-cell identity/order side-by-sides; live-app retina captures for both strips and the theater pane (post-fix GUI running demo.hhi).
- Test pinned: `crates/hwh-host/tests/editor_ui.rs::sidebar_bake_keeps_the_mode_top_oval` (band-verbatim pixels, both panes; `-p hwh-host --test editor_ui` 14 passed / 0 failed).
- `--theater-smoke ../demo.hhi`: OLD pipeline first walked frame gated behind the whole chain; NEW: first walked frame at 82.7 s (synth ≈10 s + schedule walk ≈73 s — the deterministic-walk floor, covered by the placeholder), stream complete 242.0 s, coverage gate PASS.
- Gates: `cargo test --workspace --release` **1028 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `cargo run -p hwh-logic --release --bin hwh-play --quiet -- "$PWD/../demo.hhi" --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS, rc 0).

## Files changed
- `port/crates/hwh-host/src/chrome_bands.rs` — `SCRIPT_OVAL` band + consts (generated from the editor-01 master).
- `port/crates/hwh-host/src/editor_ui.rs` — Setup-mode oval stamp (main + dialog paths).
- `port/crates/hwh-host/tests/editor_ui.rs` — GUI-1 law test.
- `port/crates/hwh-editor-gui/src/app.rs` — strip palette pages (GUI-2/3), placeholder + ready-gated theater display (GUI-5), GUI-6 seams (`ChromeMenu.bar`, four probes).
- `port/crates/hwh-editor-gui/src/theater.rs` — concurrent audio lane, `ready`/`frontier_tick`/`placeholder`, unused clock binding removed.
- `port/crates/hwh-editor-gui/src/main.rs` — smoke instrumentation + `start` arity.
- `port/PROGRESS.md` — round 102 entry.
- Not committed (the orchestrator integrates).

## Issues / risks
- GUI-2/3's constant-palette-page law rests on empty-doc goldens (no loaded-play editor golden exists); flagged per-ticket for the owner if a future golden shows otherwise.
- GUI-5 residuals (owner-flagged next-lane): the schedule walk is still serial before walked frames (the placeholder covers the window); the audio cursor takes over when the mix lands (a visible handoff for long synths); the append-only frames Vec is ~1.2 GB for a full demo stream (pre-existing --video buffer law).
- The hwh-logic tree carried a sibling's (RemeasureWaves') in-flight census-mouth edits during this round; final gates ran green with both lanes' changes in the tree (their round-99 note: render-inert, no consumers).

## Handoff to CEO (PLANNER)
GUI-1/2/3/5/6 closed with golden refs; GUI-4 remains the owner-decision ticket (untouched by design). GUI-4 #6's capture path (File menu) now has a deterministic seam for a future golden session. The theater lane's next lever (single-walk design removing the double executor pass + the audio handoff) is documented in GUI-5.md.

## Suggested decision
accept — all named acceptance criteria met: GUI-1/2/3/5 fixed with golden pixel refs, GUI-6 seams landed, GUI-4 untouched, gates green (1028/0/29 · clippy 0 · first-shot PASS).
