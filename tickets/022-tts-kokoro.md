# Ticket 022 — TTS engine: kokoro

- **Phase:** 6 — TTS
- **Depends on:** 020 (subprocess-engine pattern established)
- **Extends:** `recomp/crates/hwh-tts/` (engine module `kokoro.rs`)
- **Engine:** [Kokoro](https://huggingface.co/hexgrad/Kokoro-82M) — 82M-param local
  neural TTS, top-tier quality, 8+ built-in voices (af_*, am_*, bf_*, bm_*...) with
  varied genders/accents. Run via a small Python shim (`kokoro` pip package) or an
  ONNX runtime invocation — **subprocess, never a Rust dependency**.

## Background

Kokoro is the quality ceiling of the local lineup. The practical integration is a
shipped helper script (`recomp/tools/kokoro-serve.py` or a one-shot CLI wrapper)
that loads the model once and serves synthesis requests over stdin/stdout (JSON lines:
text → 24 kHz float/int PCM), because model load time (~seconds) must not be paid per
line. Duration = PCM length at the model's rate, converted for the mixer.

## Tasks

- [ ] Ship + document the shim (model download instructions; HF license note — Apache-2.0
      weights, confirm and cite).
- [ ] `KokoroEngine` implementing `TtsEngine`: long-lived subprocess, request/response
      over stdio, catalog from the shim's `list-voices` command, health/timeout
      handling (if the shim dies, engine reports error state rather than hanging the
      tick queue).
- [ ] Param mapping: kokoro has rate via `speed`; pitch/F0/personality map to voice
      choice only — document honestly in `sv-api.md` (approximation table).
- [ ] `voiceType` 1–10 default preset table (mix of the 8+ voices).
- [ ] Tests: stdio protocol with a mocked shim, catalog parse, timeout/restart path;
      `#[ignore]`-gated integration with the real model.

## Acceptance criteria

1. `cargo test -p hwh-tts` passes (incl. ignored integration when model present).
2. Long-lived-process lifecycle proven (no per-line model reload).
3. Zero new crate dependencies.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-tts -- --include-ignored
```
Checker: kill the shim mid-run in a test scenario and confirm the engine surfaces an
error instead of blocking playback; confirm license documentation exists.
