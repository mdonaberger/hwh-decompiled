# Readout — GUI-3 (character strip's 7 default-cast kids)

## Summary
Same root shape as GUI-2: the chrome compose is palette-driven and the owner-approved `editor_ab` A/B already pins the strip's law — the seven default-cast portraits ACTR 11..17 (Gus, Lilly, Matt, Jenny, Susan, Gary, Ruth — the demo cast's first seven designs, cel design×1000+0, the RF's own finished 80×48 picker icons; golden slot order). The live app instead fed the strip from `self.thumbs[0..7]` — the 22-ACTR design-well set (designs resolved from the whole cast db; the sweep's bird-nose / purple figure / crocodile / dog / palm tree cells). Fix: `refresh_chrome` populates the seven character thumbs from ACTR 11..=17 once (constant palette page, same reading as GUI-2's scene strip); the doc-view branch is gone.

## Evidence
- The demo's Char rows 1..12 = ACTR 11..22 verbatim (`hwh-logic/src/cel_resolution.rs` header; `cast_database.rs` "Gus stages design 11") — the default-cast source is the ACTR defaults, and 11..17 are its first seven.
- Live-app pixel verify (the same capture session as GUI-2): the strip renders the seven kids; per-cell identity + order matches `golden-char-strip-2x.png` and golden editor-01 — spiky-hair boy (Gus), blonde ponytail girl, brown bowl-cut boy, brown girl w/ green cap, blonde girl w/ purple cap (profile), dark-haired boy w/ glasses (red shirt), red-haired woman w/ glasses (pink glasses). Side-by-side saved in-session (`/tmp/gui1/cmp_char_wake3.png` during the session).
- Compose-level per-cell MAE (golden editor-01 vs `editor-01.ab.png`, method as GUI-1): cells 0..6 = 33.5 / 37.5 / 34.6 / 34.6 / 37.3 / 32.7 / 38.4 (RGB-sum) — the portrait slots' resample-vs-LANCZOS family, same level as the approved A/B.

## Files changed
- `port/crates/hwh-editor-gui/src/app.rs` — `refresh_chrome`: char thumbs = `portrait_cel(d)` for `d in 11..=17` (constant, built once); `char_key` machinery removed (with GUI-2's `scene_key`).

## Issues / risks
- No golden exists of the original strip with a loaded play; the constant-palette-page law (strip = the cast picker's default page, arrows page the 22-design palette) is the reading consistent with all evidence, shared with GUI-2. The strip's click-to-stage behavior is unchanged.
- The design-picker POPUP (the 22-well chooser) is a separate surface and keeps `self.thumbs` — untouched, as the ticket scopes the strip only.

## Handoff to VISUAL ANALYST
Strip matches the golden per-cell. The pose wells / flip / action cells (the LOADED strip cel 903 region) were already correct and are untouched.

## Suggested decision
accept — default-cast portraits rendered in golden order; per-cell identity verified.
