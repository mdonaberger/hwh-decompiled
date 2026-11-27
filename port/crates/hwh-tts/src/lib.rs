//! # hwh-tts — the SVTTS surface
//!
//! The Win16 SoftVoice text-to-speech contract as a typed, dependency-free
//! Rust surface: the drop-in specification any engine (a real DLL clone, the
//! Lej77 Windows engine, macOS `say`) satisfies to voice Hollywood High's
//! paragraphs at the original timeline's pace.
//!
//! ## The reproduction doctrine (what is grounded, what is not)
//!
//! GROUNDED (read-only binary analysis, every row cited):
//! - `svtts.dll` (repo root, 106 877 B, NE@0x80): 30 entry-table ordinals;
//!   resident names WEP=1 / ___EXPORTEDSTUB=29 / NARRATORWNDPROC=30; the
//!   NON-RESIDENT name table (file 0x195) carries 27 SV* names, ordinals
//!   2–28 (module description: "SoftVoice DLL - Copyright 1994, Joseph
//!   Katz"). Provenance strings: "SoftVoice TTS evaluation system for use
//!   by CREATIVE LABS", "SoftVoice Confidential", version stamp "Theatrix
//!   Interactive" / "October 21, 1995" — an evaluation build delivered to
//!   Hollywood High's own developer.
//! - `svtran.dll` (276.2 KB, 31 segments): 5 ordinals; non-resident names
//!   SVTEXTTOPHON=2, SVLOADUSERDICTIONARY=3, SVUNLOADUSERDICTIONARY=4
//!   (description: "(C) 1994, SoftVoice, Inc."). SVTTS⇄SVTRAN import each
//!   other (svtts modrefs KERNEL/USER/MMSYSTEM/SVTRAN; svtran modrefs
//!   KERNEL/SVTTS).
//! - `HH16.EXE` seg 1150 string table @file 0x740de: 17 decorated
//!   GetProcAddress names — the game-facing signatures (`SVOpenSpeech@20`,
//!   `SVTextToPhon@24`, …). 16 bind SVTTS; SVTextToPhon@24 binds SVTRAN.
//! - HH16's call sites (lift `seg099`): the bytes pushed for each of the
//!   17 calls, the slot table at `ds:0x8DC0`, and the window proc that
//!   receives the DLL's `SVSyncMessages` (`seg099_0832`) — the full
//!   protocol is recorded in `docs/speech-protocol.md`.
//! - Personality table: 20 records × 72 B at svtts.dll file 0x16380
//!   (stride 0x48), each word-0 = NUL name pointer into seg 4; plus the
//!   SVGetErrorText error strings and the version stamp.
//!
//! [VERIFY] (decomp-side, not re-derivable from these binaries): the vt
//! 1–10 → personality-index mapping, and the semantic meaning of
//! individual personality words (raw values are grounded; field names are
//! inference). The HH16 slot↔global binding is settled for all 17 slots
//! (`surface::GAME_RESOLVE_ORDER`).
//!
//! ## Argument footprints (corrected 2026-11-26)
//!
//! The game resolves DECORATED names (`SVOpenSpeech@20`); the root DLLs
//! export UNDECORATED ones (`SVOPENSPEECH`). Win16 `GetProcAddress` matches
//! exactly (case-insensitive, no `@nn` stripping — Wine krnl386
//! `NE_GetOrdinal` is the reference walk), so the era-shipped DLLs must have
//! carried decorated table entries. The `@nn` number is **`4 × parameter
//! count`, not a stack size**: HH16 pushes 16 bytes for `SVOpenSpeech@20`
//! (five parameters), 10 for `SVGetErrorText@12` (three), 4 for each
//! `SVSet*@8` (two) and 2 for `SVCloseSpeech@4` (one). Those are exactly
//! the root copies' `retf` immediates (16 / 10 / 4 / 2), so the root DLLs
//! are the generation HH16 was built against. The earlier "version delta"
//! finding compared the decoration with the root epilogue and is
//! withdrawn; a callee that popped `@nn` bytes would have skewed the
//! caller's stack by 4 bytes on every call. Both numbers stay visible in
//! `surface.rs` (`arg_bytes_root` = `retf`, `arg_bytes_game` = pushed).
//!
//! ## Modules
//!
//! - [`surface`]: the export table — one row per ordinal, both name forms,
//!   argument sizes, call-site behavior.
//! - [`voice`]: the personality/profile model + error texts + version stamp.
//! - [`protocol`]: the engine subprocess protocol — the nine `SVSet*`
//!   values and the text in; the `SVSyncMessages` posts and the WAV out —
//!   plus the synthesis-cache key law.
//! - [`duration`]: the tick law `floor(frames × 30 / rate)`.
//! - [`sv::sync`]: the frame marks and the `SVSyncMessages` the SoftVoice
//!   streamer derives from them.
//!
//! Binaries: `sv-session` — the real engine behind the protocol (one
//! `SvEngine` per session; `--wav` renders one utterance for listening);
//! `svtts-proto` — the protocol's demo engine (silence of computed length)
//! with `--self-check`.

pub mod duration;
pub mod protocol;
pub mod surface;
pub mod voice;

// L7 (org 20261101-2001): the SoftVoice synthesis submodule — Win16
// presets, the SVSet* parameter model, and the SvEngine skeleton behind
// the VoiceEngine seam (protocol-honest silence + errors until the real
// stages land). Additive only; L5's modules are untouched.
pub mod sv;
