# WINDOW-GEOM-2 — the pure 652×488 editor shell rect (owner decision executor)
- **Summary**: execute the owner's sentence on the editor window rect: either drop the port's left script pane for the chrome's own decoded `Pane::Script` and pin `with_inner_size([652.0, 488.0])` (golden-true raw rect), or affirm the round-106 chrome-scale landing (1119×557, zoom 1.0) as final.
- **Reported by**: WindowGeom (visual analyst, round 106)
- **Assignee**: GUI lane (executor) — unblocks only on the GUI-4-class owner verdict
- **Priority**: Normal

## Background
Round 106 (WINDOW-GEOM) measured the golden editor document window:
border rect (314,142)–(965,629) = **652×488** in both `wake3.png` and
`step_setting.png` (the theater facade's chrome class), with a 640-wide
content area embedding the chrome plane 1:1. The port's chrome plane is
a pixel-exact decode of that content, so at zoom 1.0 every pane is
golden-true — which round 106 landed (`app::shell_inner_size()` =
1119×557, live-verified zoom 1.002/1.006). The raw 652×488 rect itself
cannot host the two GUI-4-kept panes (top bar + 460-px script pane:
460+640 > 652); the naive landing would shrink the chrome to zoom ~0.28.

## Scope
- On owner verdict "pure rect": remove the left script panel (the chrome
  already carries the original's own Script pane:
  `hwh_host::editor_ui::Pane::Script`, swapped by `dispatch_hit`,
  app.rs:1498-1504), pin `with_inner_size([652.0, 488.0])`, re-verify
  all chrome panes 1:1 + the window rect by live capture.
- On owner verdict "keep": record the chrome-scale landing as final in
  GUI-4's verdict list (item 4 amendment) and close this ticket with no
  code change.

## Acceptance criteria
- [ ] Owner verdict recorded in `tickets/GUI-4-editor-facade-decisions.md` (item 4 amendment).
- [ ] Chosen branch executed and live-capture-verified (zoom + window rect measured, ±1 px).
- [ ] Gates green: `cargo test --workspace --release` (1035+/0/29), clippy 0, `hwh-play --first-shot-check` PASS.

## Inputs
- `port/docs/readouts/WINDOW-GEOM.md` (the measurement + adjudication)
- `port/docs/tickets/GUI-4-editor-facade-decisions.md` (items 1/2/4)
- `port/crates/hwh-editor-gui/src/app.rs` (`shell_inner_size`, `window_geom_tests`)

## Output contract
- Readout: `port/docs/readouts/WINDOW-GEOM-2.md`
- PROGRESS round entry appended to `port/PROGRESS.md`
