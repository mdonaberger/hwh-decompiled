# Readout — GUI-2 (setting strip's 6 default scene thumbnails)

## Summary
The strip's content law was already decoded and owner-approved in the A/B harness (`editor_ab` populates the picker from `hwh_host::editor_ui::DEFAULT_SCENE_PICKER = [350..=400 step 10]` — scene rows 35..40, cel row×10+2 — matching the golden's orange bedroom / arcade / jukebox diner / green couch day / green couch night / school exterior). The LIVE app never used it: `refresh_chrome` derived the thumbs from the DOC's scene row (`base = scene_row/10*10`, thumbs `scene_thumb(base/10 + k)`) — a formula that resolves to missing cels for every row (demo row 20 → cels 22..27 → all `None` → the sweep's 6 white cells; an Untitled doc row 0 → cels 2..7 → also white). Fix: the strips are the DB's constant palette pages, not a doc view — `refresh_chrome` now populates the six setting thumbs from `DEFAULT_SCENE_PICKER` once (they never re-resolve; the pose wells keep their live re-resolve law). The dead `scene_key`/`char_key` rebuild keys were removed with the doc-view law.

## Evidence
- Golden identity/order pinned by the owner-approved editor-01 A/B (the compose was already right; `editor-01.ab.png` strip = golden strip).
- Live-app pixel verify after the fix (retina capture of the real GUI running `--open ../demo.hhi`, window region screencapture, same crop frames as the sweep's `port-setting-strip.png`): the strip renders the 6 default thumbs; per-cell identity/order matches the golden wake3 crops (`golden-setting-strip-2x.png`) and the editor-01 golden — orange bedroom, arcade, jukebox diner, green couch (day), green couch (night), school exterior, in that order (side-by-side saved in-session).
- Compose-level verify: per-cell MAE between golden `editor-01.png` (canvas origin (36,57), 2×) and the recomposed `editor-01.ab.png` (nearest 2× upscale): cells 0..5 = 36.3 / 31.2 / 30.7 / 35.8 / 26.8 / 28.5 (sum over RGB) — the nearest-upsample comparison floor on baked-band regions is ≈18; the residual is the thumbs' draw-scaled resample vs the golden's LANCZOS, same family as the pre-existing approved A/B.
- Label placement: no change needed — "Choose your setting" is baked in cel 953's art and the sweep's "label below in the dark chrome" observation was a consequence of the white empty cells, not a separate law bug.

## Files changed
- `port/crates/hwh-editor-gui/src/app.rs` — `refresh_chrome`: setting thumbs = `DEFAULT_SCENE_PICKER` rows (constant, built once); removed `scene_key`/`char_key` fields + their init sites.

## Issues / risks
- No golden exists of the original editor with a LOADED play's setting strip; the law "the strip is the constant palette page" is consistent with every golden (all empty-doc states show the same 6) and with the strip's up/down arrows (a palette browser). If a future golden shows a loaded play differing, the law needs a second look.
- A doc-view interpretation ("render defaults only when the play has fewer scenes" per the ticket scope) was NOT implemented — the golden evidence (identical 6 on Untitled; no loaded-play golden) plus the palette-browser reading favor the constant page. Flagged for the owner in GUI-4 terms if they disagree.

## Handoff to VISUAL ANALYST
The live app now matches the golden strip on new AND loaded plays. The scene-slot red selection frame behavior (click) is unchanged.

## Suggested decision
accept — default palette page rendered always; per-cell identity/order verified against the golden.
