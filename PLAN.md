# PLAN.md — Hollywood High Bit-Perfect Rust Recompilation

## Mission

Reimplement the decompiled Hollywood High engine (HH16.EXE + MAIN16.DLL + UNMAIN16.DLL
behavior) in Rust so that it **plays `.hhi` plays back identically to the original
Win16/Mac binary** — same frames, same audio, same timing — while building and running
on modern macOS/Linux. The 1996 "SV soft-voice" TTS (SVTTS.dll/SVTRAN.dll, native to the
Win 3.1/95 and Mac OS 7 era) is replaced by a **plugin system of modern local TTS
engines with many varied voices**, selectable in a settings window.

Modeled on console decomp/recomp projects (see https://decomp.dev/projects —
Super Smash Bros. Melee, Pikmin, Legend of Mana etc., and https://decompilation.wiki/):
a per-function progress ledger, seams that mirror the original's module boundaries, and
a verification harness that stands in for the binary-diff step console projects use.

## What "bit-for-bit" means here

The original is a Win16 NE binary; we are not emitting a byte-identical NE file.
"Match" = **behavioral match verified by golden capture**: per-tick 256-color
framebuffers, PCM audio, and TTS event/duration logs recorded from the original
(QEMU + Win98 SE; Mac OS 9 as a second reference) and diffed byte-for-byte against the
reimplementation's output (`tools/goldendiff`).

This is achievable because the codebase exploration confirmed:

- **No PRNG anywhere** in `decomp/` (no `rand`/`_rand`/seed calls).
- **No wall-clock reads in the gameplay path** (`GETTICKCOUNT` only in the error-report path).
- All timing is **integer tick arithmetic** (ticks/frame, delay-in-ticks), pumped by
  WM_TIMER (~30fps, `FUN_1098_015b`) and a 100 ms dialog timer (ID 99).
- The engine is fully deterministic given: script + tick counts + speech durations.

## Architecture (mirrors the original's seams)

The original splits host/guest: HH16.EXE (all OS APIs: GDI, waveOut, TTS DLLs) hosts
MAIN16.DLL (pure game logic) through a registered function-pointer table bound via
`GetProcAddress("_SCRIPTMAIN")` (`FUN_10b0_0373`); UNMAIN16.DLL is the .RF resource
manager. UNLOCK.EXE is just an OWL DDE launcher shell. We preserve the split as a trait
boundary between `hwh-host` and `hwh-logic`.

```
recomp/
├── Cargo.toml               # workspace
├── PROGRESS.md              # per-function ledger: Ghidra address → name → Rust item → status (decomp.me-compatible)
├── docs/golden-capture.md   # QEMU harness recipe
├── crates/
│   ├── hwh-assets/          # .RF container, Im08, PackBits, clut 999, palette realization, snd/TEXT — port of hollywood-asset-dumper
│   ├── hwh-hhi/             # .hhi text parser (Header/Char/Chunk/Map) — port of hhi-reader + seg 11c0 scanf templates
│   ├── hwh-logic/           # MAIN16.DLL port: token tree, opcode dispatch, speech orchestration, keygen, dialog logic
│   ├── hwh-host/            # engine host: framebuffer, layers/z-sort, tick queue, animation, movement, text engine
│   ├── hwh-tts/             # TTS plugin system (trait + engines)
│   └── hwh-app/             # binary: main loop, settings window, golden-match mode
└── tools/
    ├── goldencap/           # capture harness: original → per-tick frame PNGs + PCM + events.jsonl
    └── goldendiff/          # byte-diff two captures; reports first divergence tick
```

**Dependency policy** (extends the repo's std-only convention): core crates
(`hwh-assets`, `hwh-hhi`, `hwh-logic`, `hwh-tts` trait) stay dependency-free; only
`hwh-host` and `hwh-app` may take `winit`/`cpal` and a small UI lib. TTS engines are
**external subprocesses** (piper / kokoro / espeak-ng binaries) speaking WAV over
stdio — zero Rust deps, hundreds of local voices, swappable without rebuilds.

## TTS plugin system (replaces SV soft-voice)

Original surface (hh16_raw.c lines ~42447–42810, seg 1130): 16 dynamically-resolved
exports — `SVOpenSpeech`, `SVCloseSpeech`, `SVTextToPhon`, `SVNarrate`,
`SVGetErrorText`, `SVSetRate`, `SVSetPitch`, `SVSetF0Perturb`, `SVSetVowelFactor`,
`SVSetPersonality`, `SVSetVoicingMode` (+5 with unresolved names) — with async
speech-completion delivered as a registered window message (`SVSyncMessages`,
case 999 = engine start hook). Per-character `voiceType` 1–10 in `Char:` lines picks a
voice profile; voice→channel mapping in `FUN_11a0_047d`.

The plugin trait mirrors this 1:1 (`speak`/`stop`/`set_rate`/`set_pitch`/
`set_f0_perturb`/`set_vowel_factor`/`set_personality`/`set_voicing_mode`/
`duration_of`/`event`). Engines: **piper** (local ONNX, ~100+ voices), **kokoro**
(local, top quality), **espeak-ng** (local, 100+ voices, fast/robotic), cloud providers
feature-gated off. **Bit-perfect timing**: `goldencap` records the original's per-line
speech durations into a duration LUT; match mode replays those exact durations so the
timeline stays frame-identical regardless of the audible engine.

## Phases → tickets

Work is tracked as sequentially executable tickets in `tickets/NNN-slug.md`. Each has
background (with decomp addresses), tasks, acceptance criteria, verification commands,
and checker notes for a reviewing model.

| Phase | Tickets | Match point |
|---|---|---|
| 0 — Foundation | 001 workspace · 002 QEMU goldencap · 003 goldendiff | harness records original deterministically |
| 1 — Assets | 004 RF/Im08 · 005 palette/audio/text · 006 UNMAIN16 annotation | sprites byte-identical to `extracted/` |
| 2 — Play files | 007 parser · 008 token tree · 009 opcodes | token tree matches original parse logs |
| 3 — Rendering | 010 framebuffer · 011 layers/z-sort · 012 sprites/fades · 013 font/text | frozen scene frame-identical |
| 4 — Time & animation | 014 tick queue · 015 animation · 016 movement/actor · **017 demo.hhi match** | **every frame identical** (the big one) |
| 5 — Audio | 018 cpal + channel model | PCM-identical sound cues |
| 6 — TTS | 019 trait · 020 piper · 021 espeak-ng · 022 kokoro · 023 duration LUT · 024 settings window | timeline frame-identical with modern voice |
| 7 — UI | 025 dialog manager · 026 select/about dialogs · 027 registration | full user session matches |
| 8 — Certification | 028 Mac OS 9 reference (optional) · 029 certification | 100% byte-clean runs + match report |

## Key risks & mitigations

| Risk | Mitigation |
|---|---|
| UNMAIN16.DLL annotation is an empty stub (`src/util/resource_manager.cpp`) | Ticket 006 reconstructs it from `decomp/unmain16_raw.c` (~66K chars, smallest binary) before the asset layer freezes |
| 5 unnamed SVTTS exports (globals 0x3cfe/0x3d37/0x3d41/0x3d76/0x3dcc/0x3d85) | Ticket 019: call-site analysis of hh16_raw.c 42447–42810 maps them to open/close/get-error |
| GDI text rasterization (Monaco → Helvetica) | Ticket 013 captures the engine's pre-rendered glyph cache (seg 1bf0) from the golden VM — never re-rasterize |
| Borland x87 extended-precision floats (interp `FUN_10c0_0667`, text measure `FUN_1138_0db2`) | Ticket 016 pins exact f32/f64 op sequences + boundary tests |
| 16-bit integer wraparound in tick/ID math | `u16`/`i16` + wrapping ops in logic crates; vectors from decomp constants |
| Fixed-size pool exhaustion ("Too_many_rects_in_one_time_slice" cap 100, "No_room_for_animation_record", "Too_many_backgrounds__Increase_k") | Replicate pool sizes exactly — they are behavior |

## Conventions

- Frozen reference material: `decomp/`, `extracted/`, `src/`, root install files — never hand-edit.
- Keygen algorithm frozen (verified on real XP hardware; canonical: `keygen/keygen.py`).
- Golden artifacts under `golden/` (gitignored).
- Every ported function lands in `recomp/PROGRESS.md` against its Ghidra address.

## Ticket index

- [001 — Workspace scaffold + PROGRESS.md](tickets/001-workspace-scaffold.md)
- [002 — QEMU golden-capture harness (goldencap)](tickets/002-golden-capture-harness.md)
- [003 — Golden diff tool (goldendiff)](tickets/003-golden-diff-tool.md)
- [004 — hwh-assets: .RF container + Im08 + PackBits](tickets/004-hwh-assets-rf-im08.md)
- [005 — hwh-assets: clut, palette realization, snd/text decode](tickets/005-hwh-assets-palette-audio-text.md)
- [006 — Reconstruct UNMAIN16.DLL resource-manager annotation](tickets/006-unmain16-annotation.md)
- [007 — hwh-hhi: .hhi text parser](tickets/007-hwh-hhi-parser.md)
- [008 — hwh-logic: token tree](tickets/008-hwh-logic-token-tree.md)
- [009 — hwh-logic: opcode dispatch + instruction semantics](tickets/009-hwh-logic-opcodes.md)
- [010 — hwh-host: window + 256-color double buffer](tickets/010-hwh-host-framebuffer.md)
- [011 — hwh-host: layers, z-sort, dirty rects](tickets/011-hwh-host-layers.md)
- [012 — hwh-host: Im08 masked draw + fades](tickets/012-hwh-host-sprites-fades.md)
- [013 — Font: glyph atlas capture + text engine](tickets/013-font-text-engine.md)
- [014 — hwh-host: tick queue + timers](tickets/014-tick-queue.md)
- [015 — hwh-host: animation records](tickets/015-animation-records.md)
- [016 — Movement interpolation + actor state machine](tickets/016-movement-actor-state.md)
- [017 — MATCH POINT: demo.hhi frame-identical playback](tickets/017-match-demo-hhi.md)
- [018 — hwh-audio: cpal output + channel model](tickets/018-audio.md)
- [019 — hwh-tts: TtsEngine trait + registry](tickets/019-tts-trait.md)
- [020 — TTS engine: piper](tickets/020-tts-piper.md)
- [021 — TTS engine: espeak-ng](tickets/021-tts-espeak-ng.md)
- [022 — TTS engine: kokoro](tickets/022-tts-kokoro.md)
- [023 — Duration LUT + match-mode timing](tickets/023-duration-lut.md)
- [024 — Settings window + voice catalog](tickets/024-settings-window.md)
- [025 — Dialog manager + core dialogs](tickets/025-dialog-manager.md)
- [026 — CharacterSelect / VoiceSelect / About dialogs](tickets/026-select-dialogs.md)
- [027 — Registration dialog (keygen port)](tickets/027-registration.md)
- [028 — Mac OS 9 golden reference (optional)](tickets/028-macos9-reference.md)
- [029 — Certification + match report + docs](tickets/029-certification.md)
