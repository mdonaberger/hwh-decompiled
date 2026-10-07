# Ticket 019 — hwh-tts: TtsEngine trait + registry + SV-compat shim

- **Phase:** 6 — TTS
- **Depends on:** 017 (speech orchestration live end-to-end)
- **Creates:** `recomp/crates/hwh-tts/`
- **Original API surface:** HH16.EXE seg 1130, `decomp/hh16_raw.c` lines ~42378–42810.
  Init `FUN_1130_020e`: `RegisterWindowMessage("SVSyncMessages")`, `maxdelay` from INI
  (default 100), `LoadLibrary("SVTTS.dll")` + `LoadLibrary("SVTRAN.dll")`, 16 exports
  resolved via `FUN_1130_00aa` into table `0x8dc0–0x8e00`; failure →
  `"Speech_initialization_failed"` / `"Speech__svOpen"`. Async events: the sync WndProc
  `FUN_1130_0832` (registered message, **case 999 = engine speech-start hook**).
  Shutdown `FUN_1130_0449`. Param getter `FUN_1130_0814` = indexed 16-bit voice params
  at `0x3c5c`.

Named exports: `SVOpenSpeech_20`, `SVCloseSpeech_4`, `SVTextToPhon_24`, `SVNarrate_20`,
`SVGetErrorText_12`, `SVSetRate_8`, `SVSetPitch_8`, `SVSetF0Perturb_8`,
`SVSetVowelFactor_8`, `SVSetPersonality_8`, `SVSetVoicingMode_8`; unnamed slots at
globals `0x3cfe`, `0x3d37`, `0x3d41`, `0x3d76`, `0x3dcc`, `0x3d85` (slot `0x8dc8` is
called at shutdown with `0x1000 + handle` — likely a free/close variant).

## Tasks

- [ ] **Resolve the unnamed exports**: call-site analysis of the table in
      `hh16_raw.c` 42447–42810 (+ string table at the name offsets) to name/behavior-map
      all 16 slots; document the mapping in `crates/hwh-tts/docs/sv-api.md`.
- [ ] Define the trait mirroring the SV surface 1:1:
      ```rust
      pub trait TtsEngine: Send {
          fn open(&mut self) -> Result<SpeechHandle>;      // SVOpenSpeech
          fn close(&mut self, h: SpeechHandle);            // SVCloseSpeech
          fn text_to_phonemes(&self, h: SpeechHandle, t: &str) -> String; // SVTextToPhon (optional; default passthrough)
          fn speak(&self, h: SpeechHandle, text: &str) -> SpeechJob;      // SVNarrate
          fn stop(&self, job: SpeechJob);                  // SVNarrate cancel path
          fn error_text(&self, code: i32) -> String;       // SVGetErrorText
          fn set_rate(&self, v: u16); fn set_pitch(&self, v: u16);
          fn set_f0_perturb(&self, v: u16); fn set_vowel_factor(&self, v: u16);
          fn set_personality(&self, v: u16); fn set_voicing_mode(&self, v: u16);
          fn poll(&self) -> Option<SpeechEvent>;           // replaces SVSyncMessages (Start/Stop/Done)
          fn max_delay_ms(&self) -> u32;                   // the INI 'maxdelay' default 100
      }
      ```
      All params are `u16` — the original's `SVSet*_8` are single 16-bit values; ranges
      documented from decomp constants.
- [ ] Engine registry + TOML config (`engines.toml`): engine id → provider, per-
      `voiceType` (1–10) voice assignment, global param overrides. Config is the
      settings window's backend (ticket 024).
- [ ] `SilenceEngine`: the deterministic stub (produces no audio, consumes LUT
      durations) used for match mode — extract/generalize the stub from ticket 017.
- [ ] Timing contract: `poll()` events MUST be deliverable inside the tick-queue path
      (`FUN_1120_0ddd` speech-sync timer) — document the threading model (engine runs
      its own thread; events marshaled to tick boundaries).
- [ ] Tests: trait-object registry loads `SilenceEngine`; param setters round-trip;
      event polling marshals correctly; doc test for the SV mapping.

## Acceptance criteria

1. All 16 SV slots behavior-mapped in `sv-api.md` with hh16_raw.c line citations.
2. `cargo test -p hwh-tts` passes; crate core has zero dependencies.
3. `hwh-logic` speaks exclusively through this trait (grep: no engine names in logic).

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-tts
grep -rn "piper\|kokoro\|espeak" crates/hwh-logic/src/   # expect no hits
```
Checker: read the sv-api.md mapping against the raw and confirm at least slots `0x8dc8`
(shutdown call) and `0x3dcc`/`0x3d85` are accounted for with evidence, not guesses.
