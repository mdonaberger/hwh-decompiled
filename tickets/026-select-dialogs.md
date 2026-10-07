# Ticket 026 — CharacterSelect / VoiceSelect / About dialogs

- **Phase:** 7 — UI
- **Depends on:** 025 (dialog manager), 024 (voice catalog plumbing)
- **Extends:** `recomp/crates/hwh-app/`
- **Original:** seg 1080 named procs — `CharacterSelectDlgProc` `FUN_1080_08af`,
  `VoiceSelectDlgProc` `FUN_1080_2633`, `AboutBox` `FUN_1080_111f`; also
  `ScenePropertiesDlgProc` `FUN_1080_09d3`, `SceneEditorDlgProc` `FUN_1080_0785`
  (scope-check against what the shipped flow reaches).

## Background

These are the identity dialogs of the product: cast selection (the cast of characters
with their portraits), voice assignment (the original's voiceType 1–10 picker — now
backed by our engine catalog), and the About box. Port them as the original laid them
out (dialog templates are in `HOLLYWD.RF` UI chrome resources — extract layouts from
there, per `src/scene/dialog_handlers.cpp`).

## Tasks

- [ ] Extract the dialog templates from `HOLLYWD.RF` (control positions/labels) into a
      layout source the widget layer consumes — do not eyeball layouts from
      screenshots; the .RF is the ground truth.
- [ ] Port `CharacterSelect`: cast list with portrait sprites (ACTORS1–4 `Im08`
      headshots), select-affects-cast wiring into scene setup.
- [ ] Port `VoiceSelect`: the original's voiceType picker bridged to the TTS engine
      catalog (original profiles listed; engine voice per profile chosen in ticket
      024's settings, shown read-only here or editable if the original allowed it —
      follow the original).
- [ ] Port `AboutBox` (verbatim text from resources).
- [ ] Interaction test: character select → scene reflects cast; voice select →
      playback uses the chosen profile.

## Acceptance criteria

1. Dialog layouts derive from extracted `HOLLYWD.RF` templates (cited in code).
2. Selections flow into playback (cast + voices) and persist per session.
3. Visuals match golden screenshots from the VM (capture these in this ticket via
   goldencap's dialog mode — screenshots of just these dialogs).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-app -- --nocapture
# golden dialog screenshots diffed
./target/debug/goldendiff --frames-only ../golden/dialogs-win98 ../golden/dialogs-recomp
```
Checker: confirm the layout source is the .RF extraction (a screenshot-traced layout is
a fail), and About text matches the resource byte-for-byte.
