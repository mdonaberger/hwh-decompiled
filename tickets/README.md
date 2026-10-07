# tickets/ — Sequential implementation queue

Numbered tickets for the Hollywood High bit-perfect Rust recompilation
(see [`../PLAN.md`](../PLAN.md) for the full plan, architecture, and research
background). Work them in order; dependencies are listed in each ticket's header.

## How to work a ticket

1. Read the ticket fully, including its **Verification** section, before touching code.
2. Follow the decomp, not intuition: every behavioral choice cites `decomp/*.c` lines,
   `src/*` annotations, or `HHI_FORMAT.md`. If the evidence contradicts the ticket,
   the evidence wins — note it in the ticket's PR/commit and update the ticket.
3. Keep the crate boundaries and dependency policy (`recomp/README.md`, ticket 001):
   core crates dependency-free; engines are subprocesses; host/app take the GUI/audio
   libs.
4. Run the ticket's **Verification** commands. Then hand off to the reviewing model
   with: the diff, the verification output, and a one-paragraph summary of what the
   decomp evidence was for each behavioral decision.
5. A ticket is done when its acceptance criteria hold **and** the checker's notes are
   addressed — not when the code merely works.

## Status tracking

Each ticket gets a status line added to its header when worked on:

```
- **Status:** in-progress 2026-10-XX | done 2026-10-XX (report: <path>) | blocked (reason)
```

Cross-ticket progress also lives in `recomp/PROGRESS.md` (per-function ledger) once
ticket 001 creates it.

## Index

| # | Ticket | Phase |
|---|--------|-------|
| 001 | [Workspace scaffold + PROGRESS.md](001-workspace-scaffold.md) | 0 Foundation |
| 002 | [QEMU golden-capture harness (goldencap)](002-golden-capture-harness.md) | 0 Foundation |
| 003 | [Golden diff tool (goldendiff)](003-golden-diff-tool.md) | 0 Foundation |
| 004 | [hwh-assets: .RF + Im08 + PackBits](004-hwh-assets-rf-im08.md) | 1 Assets |
| 005 | [hwh-assets: clut, palette, snd/text](005-hwh-assets-palette-audio-text.md) | 1 Assets |
| 006 | [UNMAIN16.DLL annotation](006-unmain16-annotation.md) | 1 Assets |
| 007 | [hwh-hhi: .hhi parser](007-hwh-hhi-parser.md) | 2 Play files |
| 008 | [hwh-logic: token tree](008-hwh-logic-token-tree.md) | 2 Play files |
| 009 | [hwh-logic: opcodes + dispatch](009-hwh-logic-opcodes.md) | 2 Play files |
| 010 | [hwh-host: framebuffer](010-hwh-host-framebuffer.md) | 3 Rendering |
| 011 | [hwh-host: layers/z-sort/dirty](011-hwh-host-layers.md) | 3 Rendering |
| 012 | [hwh-host: sprites/fades](012-hwh-host-sprites-fades.md) | 3 Rendering |
| 013 | [Font atlas + text engine](013-font-text-engine.md) | 3 Rendering |
| 014 | [Tick queue + timers](014-tick-queue.md) | 4 Time |
| 015 | [Animation records](015-animation-records.md) | 4 Time |
| 016 | [Movement + actor state](016-movement-actor-state.md) | 4 Time |
| 017 | **MATCH: demo.hhi** | 4 Time |
| 018 | [Audio](018-audio.md) | 5 Audio |
| 019 | [TTS trait + registry](019-tts-trait.md) | 6 TTS |
| 020 | [piper engine](020-tts-piper.md) | 6 TTS |
| 021 | [espeak-ng engine](021-tts-espeak-ng.md) | 6 TTS |
| 022 | [kokoro engine](022-tts-kokoro.md) | 6 TTS |
| 023 | [Duration LUT](023-duration-lut.md) | 6 TTS |
| 024 | [Settings window](024-settings-window.md) | 6 TTS |
| 025 | [Dialog manager](025-dialog-manager.md) | 7 UI |
| 026 | [Select/About dialogs](026-select-dialogs.md) | 7 UI |
| 027 | [Registration/keygen](027-registration.md) | 7 UI |
| 028 | [Mac OS 9 reference](028-macos9-reference.md) | 8 Certification |
| 029 | [Certification](029-certification.md) | 8 Certification |

**Frozen zones** (never modify): `keygen/keygen.py` algorithm, `decomp/`,
`extracted/`, root install files. `src/` annotations may be updated only per
ticket 006's explicit allowance.
