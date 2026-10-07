# Ticket 024 — Settings window + voice catalog

- **Phase:** 6 — TTS
- **Depends on:** 019–023 (engines + LUT exist), 010 (window/app shell)
- **Extends:** `recomp/crates/hwh-app/`
- **Original look-and-feel reference:** OWL widget layer seg 1080; `VoiceSelectDlgProc`
  `FUN_1080_2633`; the original's Win95 dialog aesthetic.

## Background

The user-facing control surface for the TTS plugin system: pick the engine, browse and
audition its voices, assign voices to the game's `voiceType` 1–10 profiles (per
`Char:` definitions), and adjust the six SV parameters (rate, pitch, F0 perturbation,
vowel factor, personality, voicing mode) where the engine supports them. Backed by
`engines.toml` (ticket 019). Style: match the original's Win95 dialog chrome — this is
part of the product's identity (the keygen page already established that standard).

## Tasks

- [ ] Settings window: engine dropdown (registered engines), voice catalog list
      (name/language/speaker + **Audition** button playing a sample line through the
      selected engine), per-voiceType voice assignment table, SV parameter sliders
      (disabled/greyed where the engine doesn't support a param, per `sv-api.md`).
- [ ] Match-mode notice: when a LUT covers the script, show "timeline: bit-perfect
      (golden durations)" vs "timeline: engine-reported" state.
- [ ] Persistence: read/write `engines.toml`; validation errors surfaced in-window;
      defaults committed so first-run works with espeak-ng auto-detected and piper/
      kokoro offered when installed.
- [ ] Voice-type defaults: ship sensible `voiceType` 1–10 → default-voice tables per
      engine (espeak presets from 021, piper/kokoro picks from 020/022), gender-aware
      where the `Char:` gender field allows.
- [ ] Tests: config round-trip; invalid engine id rejected; param ranges clamped to
      the SV u16 surface.

## Acceptance criteria

1. Settings open from the app, changes persist, and a playback started after a voice
   swap uses the new voice without restart.
2. In match mode with full LUT, swapping voice does not move the timeline (023's
   guarantee, surfaced in UI).
3. Window chrome consistent with the Win95 aesthetic; keyboard-navigable.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-app
cargo run -p hwh-app   # manual: open settings, switch engine to piper, audition, save, play demo.hhi
```
Checker: verify persistence file after a settings change, verify greyed-out unsupported
params match `sv-api.md`, and confirm match-mode notice switches correctly with/without
a LUT.
