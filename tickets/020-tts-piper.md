# Ticket 020 — TTS engine: piper

- **Phase:** 6 — TTS
- **Depends on:** 019 (trait + registry)
- **Extends:** `recomp/crates/hwh-tts/` (engine module `piper.rs`)
- **Engine:** [Piper](https://github.com/rhasspy/piper) — local ONNX neural TTS, ~100+
  downloadable voices across languages, fast on CPU. Invoked as a **subprocess**
  (`piper --model X --output-raw` → WAV/PCM on stdout), zero Rust deps.

## Background

Piper is the primary modern voice engine: high-quality local neural voices with many
varied options (per-language, per-speaker models, multi-speaker models with dozens of
speakers each). The engine adapter owns: binary discovery (config path or `$PATH`),
voice catalog enumeration (scan a voices dir for `.onnx` + `.json` metadata: name,
language, speakers), synthesis via subprocess, and duration reporting (PCM length /
22 kHz-equivalent rate — note piper outputs 22050 Hz; resample or rate-convert to what
the mixer expects, documenting the choice).

## Tasks

- [ ] `PiperEngine` implementing `TtsEngine`: subprocess lifecycle (spawn per utterance
      or long-lived stdin-driven process — pick per piper's CLI capabilities and
      document), WAV/PCM parse, error mapping to `error_text`.
- [ ] Voice catalog: scan voices dir; expose (id, human name, language, speaker list,
      gender if known) for the settings UI (ticket 024).
- [ ] Param mapping: `set_rate`/`set_pitch` → piper's `--length-scale` /
      `--pitch-scale` etc. Document the mapping (SV u16 ranges → piper float ranges)
      in `sv-api.md`'s engine-adapter table.
- [ ] Event model: synthesis is synchronous per utterance; `poll()` emits Start on
      playback begin, Done when the mixer drains the produced PCM (wire via the audio
      mixer's channel-complete signal — coordinate with ticket 018).
- [ ] Tests (engine offline, binary mocked): catalog parsing, param mapping table,
      PCM handoff shape; an integration test gated on piper being installed
      (`#[ignore]` by default, run in verification).

## Acceptance criteria

1. `cargo test -p hwh-tts` passes; ignored integration test passes locally with piper
   installed (`cargo test -p hwh-tts -- --ignored`).
2. Speaking a line through the full stack (logic → trait → piper → mixer) produces
   audible speech with correct `Done` timing.
3. Zero new crate dependencies.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-tts -- --include-ignored
```
Checker: confirm subprocess isolation (no linking piper as a lib), voice catalog works
from a plain directory of `.onnx`+`.json`, and duration math is documented (source
sample rate → mixer rate).
