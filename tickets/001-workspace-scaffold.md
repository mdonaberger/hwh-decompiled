# Ticket 001 — Workspace scaffold + PROGRESS.md

- **Phase:** 0 — Foundation
- **Depends on:** nothing (first ticket)
- **Creates:** `recomp/` Cargo workspace, `recomp/PROGRESS.md`
- **Verified by:** `cargo build` / `cargo test` clean; ledger exists and is seeded

## Background

All recompilation code lives in a new `recomp/` workspace so the existing RE material
(`decomp/`, `src/`, `extracted/`, `scripts/`) stays untouched reference. Crate boundaries
mirror the original's module seams:

| Original binary | Crate |
|---|---|
| HH16.EXE (engine host: GDI, waveOut, TTS host, timers) | `hwh-host` |
| MAIN16.DLL (pure game logic, bound via `_SCRIPTMAIN` dispatch table) | `hwh-logic` |
| UNMAIN16.DLL (.RF resource manager) | `hwh-assets` |
| .hhi parsing (seg 11c0 templates) | `hwh-hhi` |
| SVTTS.dll/SVTRAN.dll (SV soft-voice API) | `hwh-tts` |
| Shell/app | `hwh-app` |
| — | `tools/goldencap`, `tools/goldendiff` |

The EXE↔DLL boundary in the original is a registered function-pointer table (see
`src/util/module_utility.cpp` — `engineDispatch = *(0x11c0:0x4f0c)` etc.). In Rust this
becomes a trait (`HostDispatch`) implemented by `hwh-host` and consumed by `hwh-logic`.
Keep that seam even where a direct call would be easier — it is the recomp discipline.

## Tasks

- [ ] Create `recomp/Cargo.toml` workspace (edition 2021, resolver 2) with members:
      `crates/hwh-assets`, `crates/hwh-hhi`, `crates/hwh-logic`, `crates/hwh-host`,
      `crates/hwh-tts`, `crates/hwh-app`, `tools/goldencap`, `tools/goldendiff`.
      Each member starts as an empty lib/bin scaffold that compiles.
- [ ] Add `recomp/README.md` documenting the dependency policy: **core crates
      (`hwh-assets`, `hwh-hhi`, `hwh-logic`, `hwh-tts` core) must stay dependency-free
      (std only)**; only `hwh-host` and `hwh-app` may depend on `winit`, `cpal`, and a
      minimal UI lib; TTS engines are external subprocesses, never Rust deps.
- [ ] Create `recomp/PROGRESS.md` — the per-function ledger, decomp.me-compatible:
      columns `Ghidra address | binary/segment | decomp name | Rust item (crate::path) |
      status (todo/porting/matched) | notes`. Seed it with the key functions listed
      below (status `todo`).
- [ ] Add `.gitignore` entries: `recomp/target/`, `golden/`.
- [ ] Confirm the whole workspace builds and `cargo test` runs clean (empty tests OK).

## Seed the ledger with at least these rows

| Address | Binary/seg | Function |
|---|---|---|
| FUN_1138_0363 | HH16.EXE 1138 | Borland RTL startup |
| FUN_1030_0be4 / FUN_1030_0ed2 | HH16.EXE 1030 | main window class / double-buffer init (gFinal+gDressed) |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap cascade) |
| FUN_10f0_3e52 / FUN_10f0_3ef8 | HH16.EXE 10f0 | Im08 draw-with-mask / load+draw |
| FUN_1020_0eb7 / FUN_1020_10c9 / FUN_1020_1412 | HH16.EXE 1020 | render pass / 3-layer init / z-sort |
| FUN_1028_155f / FUN_1028_15fe | HH16.EXE 1028 | fades |
| FUN_1120_0833 / FUN_1120_0fe6 | HH16.EXE 1120 | tick-queue processing / schedule(delay ticks) |
| FUN_1068_0290 / FUN_1068_0ea7 / FUN_1068_2499 / FUN_1068_3cdd / FUN_1068_4e4e | HH16.EXE 1068 | animation record ops |
| FUN_10c0_0667 / FUN_10c0_134c | HH16.EXE 10c0 | movement interpolation / walk |
| FUN_10d0_1968 | HH16.EXE 10d0 | expressions |
| FUN_1130_020e / FUN_1130_0449 / FUN_1130_0814 / FUN_1130_0832 | HH16.EXE 1130 | TTS init/shutdown/param-getter/sync WndProc |
| FUN_1018_1429 / FUN_1018_23d0 | HH16.EXE 1018 | font load (Monaco→Helvetica) / text draw |
| FUN_1018_0f2b / FUN_1018_0ded | MAIN16 seg 1018 | main game loop / render |
| FUN_1008_0ef8 / FUN_1008_100d / FUN_1008_103c | MAIN16 seg 1008 | thing-engine field get/set forwarders (33u: NOT sound play/stop/volume) |
| FUN_1148_02f8 / FUN_1148_1b16 / FUN_1148_24cb / FUN_1148_33a6 | MAIN16 seg 1148 | SceneToken/EventToken ctors, ActionSet processor, get-instruction |
| FUN_1158_02ea / FUN_1158_1c24 / FUN_1158_24f1 | MAIN16 seg 1158 | ParaToken ctor / PrepareToSpeakText / text buffer |
| FUN_11a0_047d | MAIN16 seg 11a0 | voiceType→channel mapping |
| FUN_1080_1150 / FUN_1080_2633 / FUN_1080_08af / FUN_1080_111f | MAIN16 seg 1080 | Registration/VoiceSelect/CharacterSelect/About dialogs |
| FUN_10b0_0321 / FUN_10b0_0373 | UNLOCK.EXE 10b0 | LoadLibraryUsingPath / GetProcAddress("_SCRIPTMAIN") |

## Acceptance criteria

1. `cd recomp && cargo build --workspace && cargo test --workspace` succeed with zero
   warnings-as-errors issues (`#![deny(warnings)]` optional — do not add if noisy).
2. `recomp/PROGRESS.md` exists with the seeded table (≥ 25 rows, all `todo`).
3. Core crates have **zero entries** under `[dependencies]` in their Cargo.toml.
4. No file outside `recomp/` is modified.

## Verification (for checker)

```bash
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/recomp
cargo build --workspace && cargo test --workspace
grep -c todo PROGRESS.md   # ≥ 25
grep -A2 '\[dependencies\]' crates/hwh-assets/Cargo.toml crates/hwh-hhi/Cargo.toml crates/hwh-logic/Cargo.toml  # expect empty sections
git status --porcelain     # only recomp/ additions (+ PLAN.md/tickets)
```

## Checker notes

Verify the ledger addresses match the table above (they came from the annotated
decompilations under `src/` — spot-check 3 against `src/engine/engine_main.cpp`,
`src/scene/scene_manager.cpp`, `src/util/module_utility.cpp` header comments). Verify
no crate boundary is collapsed (host/logic must be separate crates).
