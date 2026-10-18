# recomp — Hollywood High bit-perfect recompilation (Rust)

Reimplements the decompiled Hollywood High engine so `.hhi` plays run identically to
the original Win16/Mac binary: same frames, same audio, same timing — on modern
systems. See `../PLAN.md` and `../tickets/` for the plan and ticket queue.

## Crate map (mirrors the original's binary seams)

| Crate | Original | Role |
|---|---|---|
| `hwh-assets` | UNMAIN16.DLL + asset formats | .RF resource forks, Im08 sprites, clut/palette realization, snd/TEXT decode |
| `hwh-hhi` | MAIN16.DLL seg 11c0 | `.hhi` plain-text play parser |
| `hwh-logic` | MAIN16.DLL | token tree, opcode dispatch, speech orchestration (pure logic — no I/O, no pixels) |
| `hwh-host` | HH16.EXE | framebuffer, layers (ring draw order, w43/46), tick queue, animation, movement, text, audio |
| `hwh-tts` | SVTTS.dll/SVTRAN.dll | TTS plugin trait + engines (subprocess-based) |
| `hwh-app` | UNLOCK.EXE shell | binary: main loop, settings, golden-match mode |
| `tools/goldencap` | — | capture the original (QEMU) into diffable sessions |
| `tools/goldendiff` | — | byte-diff two capture sessions |

## Dependency policy

**Core crates (`hwh-assets`, `hwh-hhi`, `hwh-logic`, `hwh-tts` core trait) stay
dependency-free — std only.** Only `hwh-host` and `hwh-app` may take `winit`/`cpal`
and a minimal UI lib. TTS engines are external subprocesses (piper / kokoro /
espeak-ng), never Rust dependencies. Keep it that way unless there's a strong reason.

## Build

```bash
cargo build --workspace
cargo test --workspace
```

## Progress

Per-function porting ledger lives in [PROGRESS.md](PROGRESS.md) (Ghidra address →
Rust item → status). Ticket queue: `../tickets/`.
