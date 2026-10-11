# Ticket 018 — hwh-audio: cpal output + channel model

- **Phase:** 5 — Audio
- **Depends on:** 017 (timeline already matches; audio layers onto it), 005 (PCM decode)
- **Extends:** `recomp/crates/hwh-host/` (audio module; keep it behind the `HostDispatch`
  seam consumed by `hwh-logic`)
- **Original:** Win16 `waveOut` family (thunks `qwaveBlockDone`, `qwaveMMClose`,
  `engine_soundsw_c` — annotated `src/engine/scene_composition.cpp`); play/stop/volume
  via the `HostDispatch` seam — NOT `FUN_1008_0ef8`/`FUN_1008_100d`/`FUN_1008_103c`
  (seg 1008; those are thing-engine field get/set forwarders, zero arithmetic —
  2026-10-10 33u, see PROGRESS); `VoicePlayer` — 5
  voice channels (offsets `0x27/0x36/0x45/0x54/0x63`, seg 1198), mode 1 (play) →
  7 channels via `FUN_1198_1147`; `SoundDocument` modes 1=play/2=stop/3=pause;
  voiceType→channel mapping `FUN_11a0_047d` (types 1,2,3,8,9 → 3 channels; 4,5 → 0;
  6,7,10 → 2; default 3); guard `"This voice is unavailable"`; 22 kHz mono 16-bit PCM.

## Background

Audio is channel-based with no effects mixing — which makes PCM-exact matching
plausible: same clips, same start ticks, deterministic mixdown. The match-mode audio
path is an **offline renderer** (deterministic WAV out for goldendiff); real-time cpal
playback shares the same mixer core.

## Tasks

- [ ] Mixer core: N channels (voice + sfx), 22 kHz mono i16, volume per channel
      (find the real volume math — it is NOT `FUN_1008_103c`, which is a thing-engine
      cel-id getter with zero arithmetic (33u); candidate truth = HH16 record-op 8 →
      `FUN_1018_1c51` → table[0x55ec] → `FUN_1080_065d`), start/stop/pause semantics
      from `SoundDocument` modes.
- [ ] Channel allocation matching `FUN_11a0_047d` + the 5-voice/7-sfx model; the
      "unavailable voice" guard verbatim.
- [ ] Offline render mode: given a playback session (the one from 017), emit the exact
      mixed WAV for goldendiff.
- [ ] Realtime backend: cpal output stream pulling from the mixer (thin; the mixer is
      the tested artifact).
- [ ] Tests: single-clip mixdown fixture byte-exact vs original `snd ` playback segment
      from the golden capture; overlapping clips on distinct channels; volume changes
      mid-clip; stop semantics (immediate vs fade — read the raw).

## Acceptance criteria

1. `cargo test -p hwh-host` (audio module) passes with PCM fixtures.
2. Offline WAV for `demo.hhi` diffs clean against the golden capture's audio for all
   non-speech segments (speech is LUT-timed, silence-substituted in match mode).
3. Mixer math documented with raw citations; no float in the mix path unless the raw
   uses it.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -- audio -- --nocapture
./target/debug/goldendiff ../golden/demo-hhi-win98 ../golden/recomp-demo-hhi  # audio section clean
```
Checker: confirm volume math matches the real sound path (HH16 record-op 8 →
`FUN_1018_1c51` → table[0x55ec] → `FUN_1080_065d`; a re-derived "sensible" curve is a
fail), and channel counts match `FUN_1198_1147`/`FUN_11a0_047d`. Do NOT cite
`FUN_1008_103c` (33u: it is a thing-engine cel-id getter, not volume math).
