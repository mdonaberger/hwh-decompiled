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

## Phases → tickets (the 2026-10 original plan — historical; see the ROADMAP below for the live state)

Work was tracked as sequentially executable tickets in `tickets/NNN-slug.md`. Each has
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

## ROADMAP — 2026-10-19, post-wave-56 (supersedes the phase table above)

> Written from the ledger state after wave 56 (see `recomp/PROGRESS.md`,
> waves 4–56) and internalizing `recomp/report-2026-10-18.html` (the
> independent agent's mission report — its phase framing, frontier
> taxonomy, and standing doctrine are adopted here; the report itself
> remains a wave-54-era snapshot).
>
> **State**: pins bioclass 8.5206 · demo 3.4365 · 005 5.1276 · philned
> 4.9193 · jjfood 7.8723 (byte-held); suite 1779/0; ledger 71/71 + the
> 1,957-id decomp census closed; byte-exact .hhi save round-trip proven.

### Landed — wave 56 (the title lane)

The title lane landed per the w55 census (`target/w55-title/`): the
placement law (canvas x=320 centered, top y=172, pitch 45, leading `\r`
= blank line, face (216,222,87)+shadow, z over actors; op-9 style =
hold seconds — the port's trailing_fire_ticks confirmed against the
golden bracket), a harvested 40-glyph title atlas
(`assets/title-atlas.bin`) through `hwh-host/src/title.rs`, stamped
between the actor ring and the captions with the clear law at all four
dispatch shapes and the beat tighten moved to op-FIRE. Two measured
data rows ride it (the exitride/span-arm precedent):
`title_measured_onset` (005 → 6, philned → 30 — the VM's click→paint
latency) and `title_measured_clear_row` (demo → 300, 005 → 381 — the
LUT binds caption ink onset, which trails the speech-start clear).
Gates: **005 5.2729 → 5.1276 (25 improve / 0 worsen) · demo 3.4463 →
3.4365 (2/0) · philned 4.9335 → 4.9193 (18/0) · jjfood 7.8723
byte-held (0 rows moved) · bioclass 8.5206 byte-identical; suite
1779/0; zero worsened rows corpus-wide.**

The jjfood card is the pacing disposition: the golden span [6,126) ends
at the para-1 move-op fire 126, but the port's v100 immediate model
fires that cluster at tick 0, so under the beat-at-op-fire law the card
window collapses to empty — the engine-truth card renders and jjfood
byte-holds its baseline (A/B-proven). Expressing the golden span is the
pacing lane's job (queue row 1): once it lands, the beat law composes
to 126 with no title-side change. The census's two hazards retired by
law, not suppression: 005's act-2 reprise paints the opening window
(the header's own op-9 never dispatches); THE END fires at 4200, past
the last scored row (4191).

### The frontier queue (post-wave-56, priority order)

Standing gate on every row that renders: the five-play improve-or-hold
whole-render gate, and bioclass's 8.5206 byte pin — it moves only
through the owner's refreeze protocol, never as a side effect.

1. (`S`) **measured_fire_page pacing lane** — census at
   `target/w57-pacing`; unlocks jjfood's card (the beat law then
   composes to the golden's fire-126 span with zero title-side change),
   the bioclass laugh arm rows, and the act arm gap (the wave-26 TODO).
   Acceptance: the golden jjfood card span expressed; five-play
   improve-or-hold, bioclass byte-identical.
2. (`S`) **title carve-v2** — decision pending `target/w57-carve`: a
   re-carve against the 250×125 metric (not raw FP+FN) if the lane is
   worth another pass. Acceptance: closes part of 005's card-share
   residual (the stamped card ~6.06 vs the census's post-clear floor
   5.21); five-play improve-or-hold, bioclass byte-flat by
   construction.
3. (`S`) **`delivery_fam_at` pocket** — landing w57; the sentinel-row
   mechanism spec'd in `.ultrawork/TICKET-w56-delivery-fam-gap.md`
   (size S) covers the walk-boundary pocket (5 ticks, ≈−0.005) + the
   4821 terminal that one payload cannot restate. Acceptance: coverage
   through the 4590 walk boundary; five-play improve-or-hold, bioclass
   byte-identical.
4. (`O`) **PR-B — Mitch's metric ruling** — Phase 0.1 + Phase 2: the
   per-slot realization LUT, the single biggest lever on the board
   (jjfood −1.55 · bioclass −0.19 · philned −0.13 · demo −0.08 · 005
   inert). Acceptance: lands bioclass-checked-first, globally second,
   only after the ruling (fix the chain = a methodology change, all
   five pins re-freeze); five-play improve-or-hold.
5. (`O`) **bioclass τ-band — the first-bioclass-refreeze packet** —
   Phase 0.2 (`target/w54-captionband/DECISION.md`, GO): Gary's laugh
   ACTN 1605 at τ=1 vs the golden's τ=5; two hunks, expected ≈8.477.
   Acceptance: the packet's fully-specified first-bioclass-refreeze
   protocol executed under a gate PASS — moving the byte-pin is
   policy, not law.
6. (`B`) **ticket-003 audio** — capture-blocked: needs TTS + a
   play-anchored full-play capture (the demo golden holds only a 6.33s
   TTS-speech window). Capture work, not recomp code; no render gate.
7. (`S`) **UI shell tickets 024–027** — settings window, dialog
   manager, select dialogs, registration UI (Phase 5). Acceptance: the
   full user session matches; wire when the engine beneath stops
   moving.

### Phase 0 — Rulings before laws (owner; they gate queue rows 4–5)

Two gates are policy, not code — a 1994 shop's *known-good reference
build* decision: you don't move the reference the same night you move
the code. Wave 56 proved the data lanes move without them (the title
lane landed; bioclass byte-identical throughout).

1. **The metric-chain ruling** (`target/w48-fg/`): the frozen chain's
   golden-side 641→640 squeeze mis-samples demo (PR-A's engine truth is
   decoded and golden-verified on all 8 overlays: `fg_canvas =
   (59+anchor_x, 14+anchor_y)`); fix the chain (a methodology change →
   all five pins re-freeze) or play-gate the engine-correct x-base.
   **PR-B (−1.55 jjfood estimate) waits on this** (queue row 4).
2. **The first-bioclass-refreeze ruling**
   (`target/w54-captionband/DECISION.md`, GO): Gary's laugh ACTN 1605 at
   τ=1 vs the golden's τ=5; two hunks; bioclass's byte-pin is the
   project's regression anchor — moving it is policy, not law
   (queue row 5).

### Phase 1 — Land the spec'd data lanes (no ruling needed)

- ~~JJ fam-pin rows~~ **landed w55** (jjfood −0.2947; the walk-boundary
  pocket parked behind the `delivery_fam_at` gap ticket — the one new
  engine decode this lane opened).
- ~~philned opening mouth rows~~ **landed w55** (−0.0137; the rest of
  the block belongs to the title lane).
- ~~THE TITLE LANE~~ **landed w56** (the harvested 40-glyph atlas over
  the censused placement law; the measured rows + the jjfood pacing
  disposition — see Landed above). Realized vs the w55 census bounds:
  005 −0.1453 of the −0.197 headline (the gap = the atlas's per-row
  card-share fidelity vs the post-clear floor 5.21); philned −0.0142 ·
  demo −0.0098; jjfood's −0.021 stays parked on the pacing lane
  (queue row 1). Refinement if ever worth another pass: the carve-v2
  (queue row 2).
- The `delivery_fam_at` gap ticket (one payload cannot restate both the
  base and strip consumers at the walk boundary; ≈−0.005) — queue
  row 3, landing w57.

### Phase 2 — PR-B after the ruling (queue row 4)

The per-slot realization LUT (per-slot CONTENT, not a color transform —
raw slots 3+60 share RGB yet realize differently). Seed tables measured
×5 plays (`target/w49-prb/`); r1750 compliance argued; **bioclass
checked first, globally second**. Estimates: jjfood −1.55 · bioclass
−0.19 · philned −0.13 · demo −0.08 · 005 inert. The single biggest
lever on the board.

### Phase 3 — The absent-DLL doctrine (standing, not a work item)

SVTTS.dll never shipped in the ISO — per-voice rates and the per-word
phoneme stream are golden-only. Doctrine (proven ×3: WalkProfile,
RATELAND, the mouth class stream): **carry measured data openly, print
its provenance, validate on reproduction %, never fit row-by-row.** The
word-sync act clock was ruled redundant on this evidence.

### Phase 4 — Finish the editor lane (MAIN16's remaining surface)

Byte-exact save proven end-to-end (the document model is right). What
remains is finite message-driven UI decode: the popup system (law
unmapped), the recorder census beyond 22ee/24cb/2dee, the seg-1000 scan
engine FUN_1000_1f52, 1108_0bbd's pump exit path.

### Phase 5 — The shell, last (queue rows 6–7)

OWL dialogs are plumbing; all four DlgProcs sit ported 1:1 and the
keygen is frozen. Wire tickets 024–027 when the engine beneath stops
moving. Blocked/external: ticket-003 audio (needs a play-anchored
full-play capture), CloudMounter (005 geometry + the Matt/Gus body
byte-lock).

### Frontier taxonomy (O/S/B/D/F — keep every queue row classified)

**O** owner ruling · **S** spec ready / census-first · **B** blocked
externally · **D** decode/data open (documented, not hidden — e.g. the
walk bounded-opens in `walk.rs`) · **F** floor & document-only (the
r1750 certified capture floor: 46.8% recorder tone + 13.7% capture +
~39% era-encoder = 0% code-addressable; never model the recorder).

### Standing doctrine (what 56 waves proved)

1. **Census first, always.** One probe is an anecdote; the sweeps are
   the law. F1's −0.4..−0.7 prediction died on a broken golden chain.
2. **The whole-render gate outranks the spec.** Three landings were
   falsified by their own gates (the Tiffanie exit, PR-A's first form,
   the exit-ride park rows) — reverted clean, each revert producing the
   correct law on re-adjudication.
3. **Byte pins are the regression anchor.** bioclass's 0/1689 row-exact
   gate held through 25 consecutive landings (wave 56's title lane the
   latest).
4. **Never model the recorder.** The CEO ruling stands.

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
