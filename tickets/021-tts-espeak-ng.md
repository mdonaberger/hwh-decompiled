# Ticket 021 — TTS engine: espeak-ng

- **Phase:** 6 — TTS
- **Depends on:** 019 (trait + registry)
- **Extends:** `recomp/crates/hwh-tts/` (engine module `espeak.rs`)
- **Engine:** eSpeak-NG — local, ~100+ voices, instant, robotic; the closest *character*
  to a 1996 formant synthesizer, making it the natural "period-correct flavor" option
  and a fast fallback.

## Background

eSpeak-NG is a formant synthesizer — mechanically the same family as SV soft-voice.
Its voice variants (`m1`–`m7`, `f1`–`f5`, `croak`, `whisper`, `klatt`...) plus
rate/pitch knobs map naturally onto the SV param surface. Like piper: subprocess
(`espeak-ng -v <voice> -s <rate> -p <pitch> --stdin -w out.wav` or stdout raw), zero
Rust deps.

## Tasks

- [ ] `EspeakEngine` implementing `TtsEngine`: subprocess synth → WAV parse → mixer;
      `--voices` enumeration for the catalog (parse `espeak-ng --voices` output:
      name, language, gender-ish flags).
- [ ] Param mapping: SV `set_rate` → `-s` (wpm), `set_pitch` → `-p` (0–99),
      `set_f0_perturb` → `-g` (word gap — document honestly if it's not F0),
      personality/voicing → voice variant selection. Full table into `sv-api.md`.
- [ ] Voice preset table: map `voiceType` 1–10 (the game's profiles) to espeak
      voice+variant presets as the default assignment.
- [ ] Tests: catalog parse fixture, param mapping table, default preset resolution;
      `#[ignore]`-gated integration test with the real binary.

## Acceptance criteria

1. `cargo test -p hwh-tts` passes (incl. ignored integration when espeak-ng installed).
2. Default `voiceType`→preset table committed (users can override via settings).
3. Zero new crate dependencies; subprocess isolation.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-tts -- --include-ignored
```
Checker: confirm honest param mapping (no pretending `-g` is F0 perturbation — document
approximations as approximations), and that the engine is usable offline with no
model downloads.
