# Readout — GUI-1 (editor ellipse button #1: Script vs Add Scene)

## Summary
Root-caused and fixed. The sidebar's bit-identical bake band `chrome_bands::SIDEBAR_TOP` (rows 0..257, x 510..639) was stamped AFTER `draw_sidebar` and its source master is a script-pane capture — so the baked top oval reads "Add Scene" in BOTH pane modes, overwriting the mode-correct cel (904 "Script" in Setup / 906 "Add Scene" in Script pane; the cel triads and dests in `draw_sidebar` were already correct). The sweep's "wrong cell index" hypothesis was close but inverted: not a wrong cel picked, but the master band stomping the cel. Fix: bake the golden's own Script oval as a new band (`chrome_bands::SCRIPT_OVAL`, canvas rect (533,5) 90×43, editor-01 master, round-13c law) and stamp it at `DEST_SCRIPT_BTN` in `Pane::Setup` only, in both the main overlay and the dialog re-apply path; Script mode keeps the master's own Add Scene pixels. The earlier alternative (re-blitting cel 904 over the bake) measured MAE 44.3 vs the golden — the playback-palette realization divergence the bake lane exists to avoid — so the cel-blit was replaced by the band bake (MAE 7.7).

## Evidence
- Repro on the pre-fix tree: `golden/editor-portion/reference/editor-01.ab.png` top oval read "Add Scene" in Setup (`EditorState::default()`), while `editor-01.png` golden reads Script and `editor-03.png` (script pane) reads Add Scene — the mode law is real, the port's constant Add Scene was the bug. The sweep's live capture `port/docs/captures/gui-sweep/port-buttons-2x.png` shows the same constant Add Scene.
- Law of the source: `chrome_bands.rs` header — "The sidebar's OWN buttons draw over this; the bake is the panel field", contradicted by the draw order (bake after `draw_sidebar`) — the bake's doc stated the intent the code violated.
- Fix (band bake): editor-01.png crop (36+533·2, 57+5·2)−(36+623·2, 57+48·2), LANCZOS 2×→1×, nearest realized-slot quantize (squared euclidean, `nearest_slot`'s metric; palette dumped via a temporary `hwh-host` example, deleted after). Band reconstruction MSE vs the LANCZOS source = **33.7** — inside the round-13c range (20–34, "quantization noise only").
- Pixel verify (canvas-origin (36,57), scale 2.0; port compose upscaled 2× nearest; MAE over RGB):
  - Top oval, Setup: golden editor-01 vs port `editor-01.ab.png` → **7.7** (was 44.3 with the cel-blit approach; Edit Scene/Theater master-baked ovals calibrate at 23–24, the baked-band noise floor ≈17.9).
  - Top oval, Script pane: golden editor-03 vs port `editor-03.ab.png` → **22.1** (master's own pixels — same level as the other master-carried ovals).
  - Visual: golden Script oval vs port compose — identical label/art (saved `/tmp/gui1/cmp1_script.png` during the session).
- Test pinned: `crates/hwh-host/tests/editor_ui.rs::sidebar_bake_keeps_the_mode_top_oval` — Setup's oval rows equal `SCRIPT_OVAL` verbatim after the full compose; Script's oval rows equal the `SIDEBAR_TOP` master's pixels there (rows 0..2 of the oval sit under the full-width `TOP_BEVEL` stamp, checked from row 3). `cargo test -p hwh-host --release --test editor_ui` → 14 passed / 0 failed.

## Files changed
- `port/crates/hwh-host/src/chrome_bands.rs` — appended `SCRIPT_OVAL_X/Y/W/ROWS` + `SCRIPT_OVAL: [[u8; 90]; 43]` (generated from the editor-01 master, bake law as cited).
- `port/crates/hwh-host/src/editor_ui.rs` — `draw()`: Setup-mode SCRIPT_OVAL stamp after the SIDEBAR_TOP/TOP_BEVEL overlay (main path + dialog re-apply path).
- `port/crates/hwh-host/tests/editor_ui.rs` — the law test above (replaces nothing; new test).

## Issues / risks
- `draw_sidebar`'s per-mode triad selection (904/905/901 vs 906/907/908) is now shadowed by the bake + band stamp for the UP state; the pressed/disabled cels still route through `draw_sidebar` when the interaction layer asks. Consistent with the bake lane's existing treatment of the other (static) ovals.
- The ticket's premise ("every golden editor state shows Script") was half-right: editor-03 shows Add Scene in script mode, so the mode law — not a constant Script label — is the golden truth; the fix restores exactly that law.

## Handoff to VISUAL ANALYST
A/B PNGs regenerated (`editor_ab` example): editor-01.ab shows Script, editor-03.ab shows Add Scene, pixel-verified above. The GUI-4 item about menu/dialog goldens is untouched.

## Suggested decision
accept — mode oval law restored with the bake lane's own method, law test pinned.
