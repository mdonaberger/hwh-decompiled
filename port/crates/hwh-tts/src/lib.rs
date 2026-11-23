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
//! - Personality table: 20 records × 72 B at svtts.dll file 0x16380
//!   (stride 0x48), each word-0 = NUL name pointer into seg 4; plus the
//!   SVGetErrorText error strings and the version stamp.
//!
//! [VERIFY] (decomp-side, not re-derivable from these binaries): the exact
//! HH16 slot↔global binding beyond slot 2 (table `0x8dc0`, shutdown slot
//! `0x8dc8` = `SVAbort@4` per ticket 019), the vt 1–10 → personality-index
//! mapping, and the semantic meaning of individual personality words (raw
//! values are grounded; field names are inference).
//!
//! ## Version delta (the reconciliation finding)
//!
//! The game resolves DECORATED names (`SVOpenSpeech@20`); the root DLLs
//! export UNDECORATED ones (`SVOPENSPEECH`). Win16 `GetProcAddress` matches
//! exactly (case-insensitive, no `@nn` stripping — Wine krnl386
//! `NE_GetOrdinal` is the reference walk), so the era-shipped DLLs must have
//! carried decorated table entries; the root copies are a different SDK
//! generation with SMALLER argument footprints (setters `retf 4` vs the
//! game's `@8`; OpenSpeech/Narrate `retf 0x10` vs `@20`). The game-facing
//! `@nn` signatures are normative for this crate (`surface.rs`); the root
//! copy's numbers are carried as `arg_bytes_root` evidence.
//!
//! ## Modules
//!
//! - [`surface`]: the export table — one row per ordinal, both name forms,
//!   argument sizes, call-site behavior.
//! - [`voice`]: the personality/profile model + error texts + version stamp.
//! - [`protocol`]: the engine subprocess protocol (WAV over stdio) + the
//!   synthesis-cache key law.
//! - [`duration`]: the tick law `floor(frames × 30 / rate)`.
//!
//! Binaries: `svtts-proto` — a protocol-honest demo engine (silence of
//! computed length proves the protocol, not the voice) with `--self-check`.

pub mod duration;
pub mod protocol;
pub mod surface;
pub mod voice;

// L7 (org 20261101-2001): the SoftVoice synthesis submodule — Win16
// presets, the SVSet* parameter model, and the SvEngine skeleton behind
// the VoiceEngine seam (protocol-honest silence + errors until the real
// stages land). Additive only; L5's modules are untouched.
pub mod sv;
