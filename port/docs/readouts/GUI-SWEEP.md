# Readout — GUI-SWEEP (round 101)

## Summary
GUI-state sweep of the editor's own states vs the original's UI-state captures. Cataloged all 46 named golden session captures, classified each as app-UI evidence vs Finder/session context. Drove the port GUI through 6 states (main editor, editor with demo.hhi, cast-picker probe, script-pane click, ▶ Preview, 🎬 theater live) via the `HWH_EDITOR_PICKER_PROBE` seam + System Events clicks, captured at retina resolution, and pixel-probed both sides. Four real GUI-law diffs ticketed (GUI-1..3, GUI-5), one owner decision list assembled (GUI-4: six items), one tooling gap (GUI-6). No fixes landed (read-only lane).

## Evidence
### Golden catalog (46 captures; ticket target set + theater-idle dir)
| Capture(s) | Content | App-UI evidence? |
|---|---|---|
| `wake3.png` | EMPTY editor, "Untitled", Finder frontmost | YES — primary empty-editor golden |
| `step_setting.png` | Same editor state, 4 min later (clock 2:51→2:55) | YES — confirms editor chrome is state-stable |
| `theater1.png`, `theater2.png` | Finder windows OVER the app; only a teal chrome sliver visible | marginal (occluded) |
| `theater-idle-capture/frames/*.jpg` (34, 1280×768 JPEG) | theater view, DEMO.HHI post-play hold + idle | YES — theater chrome (JPEG-bias flag) |
| `menu1-5.png` | Finder desktop + menu bar states (2:33 AM) | no — session context |
| `vcd1-5.png` | Virtual CD/DVD-ROM Utility + Mac OS 9 Lives + desktop icons | no — session context |
| `kb1.png` (320×260), `clock.png` (360×40), `special*.png` | Finder keyboard/clock/menu fragments | no — session context |
| `wake1-2.png` | VM wake sequence, desktop | no — session context |

**Consequence**: the original app's own menu bar and dialogs are NEVER captured frontmost in this set — menu/dialog parity has no golden baseline here (flagged in GUI-4 #6; needs a new golden session or comparison against the decoded BLTd dialog templates).

### Port states captured (retina 2×, window frame from System Events: pos 116,50 size 1280×832)
`port/docs/captures/gui-sweep/`: `editor-main.png` (+ window crop `editor-main-window.png`), `editor-demo.png` (+`editor-demo-window.png`), `picker0.png`, `script-focus.png`, `preview.png`, `theater-live2.png` (+`theater-pane.png`), plus golden crops `golden-wake3-editor.png`, `golden-step-setting-editor.png`, `golden-buttons-3x.png`, `port-buttons-2x.png`, `golden-setting-strip-2x.png`, `port-setting-strip.png`, `golden-char-strip-2x.png`, `port-char-strip.png`.

### Measured diffs → tickets
- **GUI-1 (High, law)**: top ellipse button golden **Script** vs port **Add Scene**; Edit Scene/Theater match. Same strip art family → wrong cell index. Refs: `golden-buttons-3x.png` vs `port-buttons-2x.png`.
- **GUI-2 (High, law)**: setting strip golden = 6 default scene thumbs always (even "Untitled"); port = 6 empty white cells (with demo.hhi too). Cell count/pitch match; label placement follows content. Refs: `golden-setting-strip-2x.png` vs `port-setting-strip.png`.
- **GUI-3 (Normal, law/probably)**: character strip golden = 7 default-cast kid thumbs; port = 7 ACTR design-picker wells. Count/pitch match, thumb source differs.
- **GUI-5 (High, behavior)**: theater mode with demo.hhi: spinner → status "tick 2142/0 · frame 1/0 · streaming" for >20 s with BLACK stage; progress advances (audio cursor) but `t.frames` stays empty, `paint_frame` never runs. Original paints live from tick 0 (theater-idle frames).
- **GUI-6 (Low, tooling)**: only the picker seam exists; script-focus/title-dialog/File-menu states need click-driving (brittle) — seam gap.
- **No visible diff found**: ▶ Preview (first-frame walk) and the script-pane click on an empty pane behaved plausibly; stage canvas chrome geometry matches golden scale (port canvas ≈631 logical wide vs golden chrome ≈630 px — same strip at ~1:1).

### JPEG-bias flags
Theater-idle goldens are JPEG (lossy): pixel-diff vs port theater frames must use band/region metrics, not byte equality (same caveat as the six parity tables' MAE measures).

## Files changed
none (read-only lane). Evidence artifacts written under `port/docs/captures/gui-sweep/`; tickets `port/docs/tickets/GUI-1..6`.

## Issues / risks
- The port GUI in this session had no audio device path exercised end-to-end; the theater stall (GUI-5) may be session-environment-dependent — GUI-5's first scope step is the headless `--theater-smoke` repro to separate env from pipeline.
- Golden set lacks app-frontmost menu/dialog states: GUI dialog parity (title dialog, Script window) cannot be closed from existing captures.
- Editor goldens show Finder frontmost — treat "no app menu bar in golden" as a capture property, NOT evidence the original had no menus.

## Handoff to GUI lane / owner (FacadeOS9)
1. GUI-1 is the cheapest real law fix: decode the Script ellipse cell and swap the index.
2. GUI-2/3 need the scene-db default palette and default-cast thumb list — both already inside decoded `hwh-assets` domains.
3. GUI-4's six decision items need owner verdicts (coordinate with VIS-4); GUI-4 #6 needs either a fresh VM golden session (app frontmost, dialogs open) or a BLTd-template render comparison.
4. GUI-5: verify with `--theater-smoke` headless before touching the UI paint gate.
5. Gates (main agent): `cargo test --workspace --release` (1011+/0/29), clippy 0, `hwh-play --first-shot-check` PASS — no code changed in this lane, gates expected green.

## Suggested decision
accept — sweep complete: every golden capture in the target set classified, all reachable port states captured and measured, actionable diffs ticketed with pixel refs, owner decision list assembled (GUI-4). Remaining work needs either new golden captures or code changes, both out of this lane.
