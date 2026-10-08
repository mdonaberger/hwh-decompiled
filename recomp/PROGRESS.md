# PROGRESS.md — per-function porting ledger

decomp.me-compatible ledger: Ghidra address → binary/segment → decomp name → Rust
item → status. Statuses: `todo · porting · matched · deferred`.

Seed rows come from the annotated decompilations under `../src/` (each file's header
comment names binary + segment + offsets). A row flips to `matched` when the Rust port
is verified against its decomp evidence per the ticket that owns it.

| Address | Binary/seg | Function | Rust item | Status | Notes |
|---|---|---|---|---|---|
| FUN_1138_0363 | HH16.EXE 1138 | Borland RTL startup | — | todo | init order matters (priority ctor tables) |
| FUN_1000_011e | HH16.EXE 1000 | `#pragma startup` ctor table walk | hwh-host::startup | todo | ascending init |
| FUN_1030_0be4 | HH16.EXE 1030 | main window class `blt_db_window_class` | hwh-host::window | todo | |
| FUN_1030_0ed2 | HH16.EXE 1030 | double-buffer init (gFinal + gDressed) | hwh-host::framebuf | porting | |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc | hwh-host::window | todo | |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump | hwh-host::window | todo | |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick | hwh-host::clock | todo | |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap) | hwh_assets::palette::realize | todo | ported from dumper palette.rs |
| FUN_10f0_1651 | HH16.EXE 10f0 | BitBlt gFinal→screen | hwh-host::framebuf | porting | |
| FUN_10f0_3e52 | HH16.EXE 10f0 | Im08 draw-with-mask | hwh-host::sprites | porting | QD Region mask |
| FUN_10f0_3ef8 | HH16.EXE 10f0 | Im08 load+draw | hwh-host::sprites | porting | |
| FUN_1020_0eb7 | HH16.EXE 1020 | render pass | hwh-host::compose | todo | |
| FUN_1020_10c9 | HH16.EXE 1020 | 3-layer init (bg/actor/text) | hwh-host::compose | todo | |
| FUN_1020_1412 | HH16.EXE 1020 | painter's z-sort | hwh-host::compose | todo | stability matters |
| FUN_1028_155f | HH16.EXE 1028 | fade A | hwh-host::fades | todo | |
| FUN_1028_15fe | HH16.EXE 1028 | fade B | hwh-host::fades | todo | |
| FUN_1120_0833 | HH16.EXE 1120 | tick-queue processing | hwh-host::ticks | todo | ordering semantics |
| FUN_1120_0fe6 | HH16.EXE 1120 | schedule(delay-in-ticks) | hwh-host::ticks | todo | |
| FUN_1120_0ddd | HH16.EXE 1120 | speech-completion timer cancel | hwh-host::ticks | todo | |
| FUN_1068_0290 | HH16.EXE 1068 | animation advance | hwh-host::anim | todo | UNVERIFIED: raw shows tree-node split, not frame advance (tickets/015 AMENDMENT) |
| FUN_1068_0ea7 | HH16.EXE 1068 | animation tick | hwh-host::anim | todo | |
| FUN_1068_2499 | HH16.EXE 1068 | sound-at-frame | hwh-host::anim | todo | |
| FUN_1068_3cdd | HH16.EXE 1068 | animation deserialize | hwh-host::anim | todo | op 15 payload |
| FUN_1068_4e4e | HH16.EXE 1068 | animation deep copy | hwh-host::anim | todo | |
| FUN_10c0_0667 | HH16.EXE 10c0 | movement interpolation | hwh-host::movement | todo | UNVERIFIED: function not found in raw (neighbors 0657/068d are flag toggles) — tickets/015 AMENDMENT |
| FUN_10c0_134c | HH16.EXE 10c0 | walk | hwh-host::movement | todo | |
| FUN_10d0_18b2 | HH16.EXE 10d0 | pose list | hwh-host::actors | todo | UNVERIFIED (seg-10c0/10d0/1068 maps inherit mis-recovery — tickets/015) |
| FUN_10d0_1968 | HH16.EXE 10d0 | expression list | hwh-host::actors | todo | UNVERIFIED (tickets/015 AMENDMENT) |
| FUN_10d0_1ae2 | HH16.EXE 10d0 | sprite lookup char/pose/expression | hwh-host::actors | todo | UNVERIFIED (tickets/015 AMENDMENT) |
| FUN_1130_020e | HH16.EXE 1130 | TTS init (SV export table) | hwh-tts (trait design) | todo | hh16_raw.c ~42447 |
| FUN_1130_0449 | HH16.EXE 1130 | TTS shutdown | hwh-tts | todo | |
| FUN_1130_0814 | HH16.EXE 1130 | voice param getter | hwh-tts | todo | indexed u16 params @0x3c5c |
| FUN_1130_0832 | HH16.EXE 1130 | SVSyncMessages WndProc (case 999) | hwh-tts (event model) | todo | |
| FUN_1018_1429 | HH16.EXE 1018 | font load (Monaco→Helvetica) | hwh-host::text | todo | superseded by glyph atlas capture |
| FUN_1018_23d0 | HH16.EXE 1018 | text draw | hwh-host::text | todo | |
| FUN_1018_0f2b | MAIN16 1018 | main game loop | hwh-logic::runtime | todo | |
| FUN_1018_0ded | MAIN16 1018 | actor SETUP (not render — mislabel) | hwh-logic::runtime | todo | expression-init → pose-array loop → sprite fetch → voice (decomp 6738-6848) |
| FUN_1008_0ef8 | MAIN16 1008 | sound play | hwh-logic → HostDispatch | todo | |
| FUN_1008_100d | MAIN16 1008 | sound stop | hwh-logic → HostDispatch | todo | |
| FUN_1008_103c | MAIN16 1008 | sound volume | hwh-logic → HostDispatch | todo | exact math |
| FUN_1148_02f8 | MAIN16 1148 | SceneToken ctor (~880 lines) | hwh_logic::tokens | matched | |
| FUN_1148_196e | MAIN16 1148 | event creation | hwh_logic::tokens | porting | 2026-10-08: calls EventToken ctor w/ char pos +0x28/+0x2a (decomp:24701-15) |
| FUN_1148_1b16 | MAIN16 1148 | EventToken ctor | hwh_logic::tokens | porting | 2026-10-08: 5-field entrance template family (string-table adjacency); ctor takes (charObj, ?, x, y, flag) |
| FUN_1148_24cb | MAIN16 1148 | ActionSet processor | hwh_logic::dispatch | todo | |
| FUN_1148_27d6 | MAIN16 1148 | movement intent | hwh_logic::dispatch | todo | chain: processors write char fields then FUN_1148_1829 -> 196e -> 1b16 snapshots pos into EventToken |
| FUN_1148_2b64 | MAIN16 1148 | animation intent | hwh_logic::dispatch | todo | |
| FUN_1148_2dee | MAIN16 1148 | instruction dispatch `%2hd%2hd%2hd%s` | hwh_logic::dispatch | todo | |
| FUN_1148_33a6 | MAIN16 1148 | get-instruction | hwh_logic::dispatch | todo | "Bad_instruction_type_in_ActionSe" |
| FUN_1158_02ea | MAIN16 1158 | ParaToken ctor (~540 lines) | hwh_logic::tokens | matched | SubString ranges |
| FUN_1158_1c24 | MAIN16 1158 | PrepareToSpeakText | hwh_logic::speech | matched | "Silence" fallback |
| FUN_1158_1e01 | MAIN16 1158 | start speaking | hwh_logic::speech | todo | |
| FUN_1158_1eba | MAIN16 1158 | stop speech | hwh_logic::speech | todo | "Trouble_with_StopSpeech" |
| FUN_1158_24f1 | MAIN16 1158 | text buffer (~640 lines) | hwh_logic::speech | todo | largest scene fn |
| FUN_11a0_047d | MAIN16 11a0 | voiceType→channel mapping | hwh_logic::voice | todo | 1,2,3,8,9→3; 4,5→0; 6,7,10→2; dflt 3 |
| FUN_1080_1150 | MAIN16 1080 | RegistrationDlgProc | hwh-app | todo | keygen UI — algorithm frozen |
| FUN_1080_2633 | MAIN16 1080 | VoiceSelectDlgProc | hwh-app | todo | |
| FUN_1080_08af | MAIN16 1080 | CharacterSelectDlgProc | hwh-app | todo | |
| FUN_1080_111f | MAIN16 1080 | AboutBox | hwh-app | todo | |
| FUN_10b0_0321 | UNLOCK.EXE 10b0 | LoadLibraryUsingPath | n/a (shell) | deferred | no shell in recomp |
| FUN_10b0_0373 | UNLOCK.EXE 10b0 | GetProcAddress("_SCRIPTMAIN") | hwh-host::dispatch | todo | dispatch-table seam |
| — | MAIN16 11c0 | scanf templates (Header/Char/Map) | hwh_hhi::parse | matched | format contract |
| — | MAIN16 51 | registration algorithm | hwh_logic::registration | matched | FROZEN — keygen.py oracle |
| — | UNMAIN16 | resource manager (all exports) | hwh-assets | todo | annotation ticket 006 |
