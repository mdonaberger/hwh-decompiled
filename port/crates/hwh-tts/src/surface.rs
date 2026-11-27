//! The SVTTS/SVTRAN export surface — binary truth, one row per ordinal.
//!
//! Evidence chain per row (commands + rc in
//! `.omc/org/20261101-1852/readouts/L5-task-svtts-surface.md`; the
//! 2026-11-26 re-verification of every footprint is `docs/speech-protocol.md`):
//! - ordinals/entries: `python3 scripts/ne_disasm.py svtts.dll --exports`
//!   (NE entry-table walk; resident-name ordinals cross-check 1/29/30);
//!   re-read with `python3 work/svdis.py <dll> --exports` — the same 30 and
//!   5 rows (movable entries are 6 bytes in these files);
//! - names: the NE non-resident name tables (svtts.dll file 0x195,
//!   svtran.dll file 0x20d) — length-prefixed name + little-endian ordinal;
//! - `arg_bytes_root`: the immediate of the export's `retf imm16`
//!   (16-bit PASCAL epilogue pops its argument bytes);
//! - `name_game`: HH16.EXE seg 1150 string table @file 0x740de — the
//!   DECORATED names `SpeechProcResolve` (FUN_1130_00aa, lift `seg099_00aa`)
//!   feeds GetProcAddress;
//! - `arg_bytes_game`: the bytes HH16's own call sites push, measured on
//!   the lifted pushes with no caller cleanup after the call (lift seg099:
//!   040C open, 001C error text, 0045/007D/044D/0ADA abort+close, 057B and
//!   077D text-to-phoneme, 05D4 and 0745 narrate, 0621 the nine setters,
//!   0A66 pause, 0AA0 resume).
//!
//! # The `@nn` decoration is not a stack size
//!
//! It is `4 × parameter count`. `SVOpenSpeech@20` has five parameters and
//! HH16 pushes 16 bytes; `SVGetErrorText@12` has three and HH16 pushes 10;
//! the setters have two and HH16 pushes 4; `SVCloseSpeech@4` has one and
//! HH16 pushes 2. Every footprint HH16 pushes equals the root DLL's `retf`,
//! so the repo-root DLLs are the generation HH16 was built against — there
//! is no SDK "version delta" (an earlier reading compared the decoration
//! with the root epilogue).

/// Which module the export lives in.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Dll {
    /// svtts.dll — the engine (synthesis, audio out via MMSYSTEM waveOut).
    Svtts,
    /// svtran.dll — the text→phoneme translator (rule + dictionary tables).
    Svtran,
}

/// How strongly a row's behavior claim is grounded.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Ground {
    /// Binary evidence only (name + entry + argument size).
    Binary,
    /// Binary + HH16 call-site evidence (lift seg099 / ticket 019).
    Callsite,
    /// Binary name, behavior inferred from the name/domain — [VERIFY].
    Inferred,
}

/// One export: ordinal → names → signatures → behavior.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Export {
    /// Entry-table ordinal (GetProcAddress's `#<ordinal>` form also works).
    pub ordinal: u16,
    pub dll: Dll,
    /// The DLL's own name-table entry (undecorated, uppercase in NE).
    pub name: &'static str,
    /// HH16's decorated GetProcAddress name, when the game resolves it.
    pub name_game: Option<&'static str>,
    /// Entry point as `seg:off` in the root copy (svtts seg 1, svtran seg 1).
    pub entry: &'static str,
    /// `retf imm16` of the root copy's epilogue = argument bytes it pops.
    pub arg_bytes_root: Option<u16>,
    /// Argument bytes HH16's call site pushes. The `@nn` decoration is
    /// `4 × parameter count`, not this number.
    pub arg_bytes_game: Option<u16>,
    pub ground: Ground,
    /// Call-site behavior: what HH16 does with the slot (or why nothing does).
    pub behavior: &'static str,
}

/// One export-table row (the `e` constructor's nine arguments are the
/// row's own columns — name, dll, ordinal, arg bytes and their provenance
/// flags — never a call signature).
#[allow(clippy::too_many_arguments)]
const fn e(
    ordinal: u16,
    dll: Dll,
    name: &'static str,
    name_game: Option<&'static str>,
    entry: &'static str,
    arg_bytes_root: Option<u16>,
    arg_bytes_game: Option<u16>,
    ground: Ground,
    behavior: &'static str,
) -> Export {
    Export {
        ordinal,
        dll,
        name,
        name_game,
        entry,
        arg_bytes_root,
        arg_bytes_game,
        ground,
        behavior,
    }
}

/// svtts.dll: the complete entry table, ordinals 1–30.
///
/// Resident names (WEP=1, ___EXPORTEDSTUB=29, NARRATORWNDPROC=30) agree with
/// the entry table; ordinals 2–28 are named by the non-resident table.
pub const SVTTS_EXPORTS: [Export; 30] = [
    e(1, Dll::Svtts, "WEP", None, "1:255e", Some(2), None, Ground::Binary,
        "Windows Exit Procedure (DLL unload); retf 2 = no args"),
    e(2, Dll::Svtts, "SVNARRATE", Some("SVNarrate@20"), "1:2574", Some(16), Some(16), Ground::Callsite,
        "speak text asynchronously: (0, flags, hwnd, phoneme buffer, handle). Argument 2 is a flags bitmask — HH16 passes 8 (the notification class whose message is wParam 1008); bit 0x20 aborts the speech in progress first, bit 0x40 disables timed notifications, and a second call while busy returns 0x1B66 without 0x20. Completion is the SVSyncMessages message with wParam 1001 (utterance finished), which HH16 re-posts to itself as 999"),
    e(3, Dll::Svtts, "SVABORT", Some("SVAbort@4"), "1:d21e", Some(2), Some(2), Ground::Callsite,
        "kill a pending/playing speech job by handle. HH16's shutdown and abort-once paths call table slot 0x8dc8 (string order idx 2) with the handle — ticket 019's 'free/close variant' IS this export"),
    e(4, Dll::Svtts, "SVOPENSPEECH", Some("SVOpenSpeech@20"), "1:c8de", Some(16), Some(16), Ground::Callsite,
        "open/initialize the engine: (0, 0, 0xFFFF, narrator hwnd, &handle); 0 = success. SpeechInit (FUN_1130_022d) resolves it first; failure string 'Speech: svOpen'"),
    e(5, Dll::Svtts, "SVCLOSESPEECH", Some("SVCloseSpeech@4"), "1:ca0a", Some(2), Some(2), Ground::Callsite,
        "close a speech handle; shutdown FUN_1130_0449"),
    e(6, Dll::Svtts, "SVSETRATE", Some("SVSetRate@8"), "1:cb0c", Some(4), Some(4), Ground::Callsite,
        "set speech rate on a handle, engine units 20..500 (1:cb0c; outside = 0x1B62), stored at voice+0xB4; per-voice rates are golden-only data (absent-DLL doctrine, PLAN.md:233-238)"),
    e(7, Dll::Svtts, "SVSETPITCH", Some("SVSetPitch@8"), "1:cb52", Some(4), Some(4), Ground::Callsite,
        "set pitch on a handle"),
    e(8, Dll::Svtts, "SVSETGENDER", None, "1:cb98", Some(4), None, Ground::Inferred,
        "voice gender switch — present in both SV builds, NOT resolved by HH16's 17-name table; personality table word[2..] likely carries the default [VERIFY]"),
    e(9, Dll::Svtts, "SVSETGLOTTALSOURCE", None, "1:cbd8", Some(4), None, Ground::Inferred,
        "glottal source model select — SDK-level synth knob, unused by HH16"),
    e(10, Dll::Svtts, "SVSETF0PERTURB", Some("SVSetF0Perturb@8"), "1:cc58", Some(4), Some(4), Ground::Callsite,
        "fundamental-frequency jitter amount, 0..500 (1:cc58; outside = 0x1B62), stored at voice+0xC2 — the crate's `ParamId::Roughness` slot (the PLAN.md:66 'SVSetF0Perturb' row)"),
    e(11, Dll::Svtts, "SVSETF0RANGE", Some("SVSetF0Range@8"), "1:cc9a", Some(4), Some(4), Ground::Callsite,
        "F0 range (semitone spread) — one of the six formerly-unnamed slots; pairs with SVSetF0Perturb/SVSetF0Style in the game's setter block"),
    e(12, Dll::Svtts, "SVSETF0STYLE", Some("SVSetF0Style@8"), "1:cc18", Some(4), Some(4), Ground::Callsite,
        "F0 contour style — the 17th game string, missed by PLAN's '+5' count (see PLAN.md:282 reconciliation)"),
    e(13, Dll::Svtts, "SVSETVOWELFACTOR", Some("SVSetVowelFactor@8"), "1:cd7e", Some(4), Some(4), Ground::Callsite,
        "vowel duration factor"),
    e(14, Dll::Svtts, "SVSETVOICINGMODE", Some("SVSetVoicingMode@8"), "1:cdb4", Some(4), Some(4), Ground::Callsite,
        "voicing mode"),
    e(15, Dll::Svtts, "SVSETPERSONALITY", Some("SVSetPersonality@8"), "1:cdf4", Some(4), Some(4), Ground::Callsite,
        "select the personality record, 0-based 0..0x13 — 1:cdf4 copies 106 bytes of the row to voice+0xAE. Indexes the 20-entry table in voice.rs (name table at file 0x17b1a, records at 0x16380); per-Char: voiceType travels here"),
    e(16, Dll::Svtts, "SVSETSPEAKINGMODE", None, "1:ce42", Some(4), None, Ground::Inferred,
        "speaking mode (normal/word-by-word) — SDK-level, unused by HH16"),
    e(17, Dll::Svtts, "SVGETERRORTEXT", Some("SVGetErrorText@12"), "1:ce90", Some(10), Some(10), Ground::Callsite,
        "map an engine error code to text — (DWORD code, LPSTR buf, WORD size); the 23-string table in voice.rs (file 0x17bd4) is this function's data"),
    e(18, Dll::Svtts, "SVSETAVBIAS", Some("SVSetAVBias@8"), "1:ccdc", Some(4), Some(4), Ground::Callsite,
        "amplitude-of-voicing bias — formerly-unnamed slot; the root build also ships SVSETAHBIAS/SVSETAFBIAS (aspiration/frication biases) that HH16 never resolves"),
    e(19, Dll::Svtts, "SVSETAHBIAS", None, "1:cd12", Some(4), None, Ground::Binary,
        "aspiration bias — SDK-level, not in HH16's name table"),
    e(20, Dll::Svtts, "SVSETAFBIAS", None, "1:cd48", Some(4), None, Ground::Binary,
        "frication bias — SDK-level, not in HH16's name table"),
    e(21, Dll::Svtts, "SVPAUSE", Some("SVPause@4"), "1:cf2e", Some(2), Some(2), Ground::Callsite,
        "pause a playing speech job by handle — formerly-unnamed slot"),
    e(22, Dll::Svtts, "SVRESUME", Some("SVResume@4"), "1:cfd0", Some(2), Some(2), Ground::Callsite,
        "resume a paused speech job — formerly-unnamed slot"),
    e(23, Dll::Svtts, "SVGETVERSIONINFO", None, "1:d0b6", Some(4), None, Ground::Binary,
        "returns the build stamp: 'Theatrix Interactive' / 'October 21, 1995' (file 0x17ebc) — proves the root copy was an evaluation build delivered to the game's developer"),
    e(24, Dll::Svtts, "SVSETVOICEINFO", None, "1:d0f8", Some(8), None, Ground::Binary,
        "raw per-voice parameter block write (8 B args: handle + far pointer) — the personality records are this API's data; unused by HH16"),
    e(25, Dll::Svtts, "SVGETVOICEINFO", None, "1:d1ae", Some(10), None, Ground::Binary,
        "raw per-voice parameter block read (10 B args) — unused by HH16"),
    e(26, Dll::Svtts, "SVTIMERCALLBACK", None, "1:01f8", Some(16), None, Ground::Binary,
        "the marker timer's callback — `timeSetEvent(50, 10, proc, dwUser = voice, TIME_PERIODIC)` from 1:2a37 unless narrate flags bit 0x40; a 16-byte Win16 TimerProc frame (1:2c6 `retf 0x10`). Every 50 ms it posts the timed SVSyncMessages whose due time has passed. HH16 never calls it"),
    e(27, Dll::Svtts, "SVWARP", None, "1:d29e", Some(2), None, Ground::Binary,
        "time-warp by handle (rate change mid-utterance?) — name is the only evidence, unused by HH16 [VERIFY]"),
    e(28, Dll::Svtts, "SVTTS", None, "1:d58c", None, None, Ground::Inferred,
        "the module's eponymous export — a monolithic one-call synthesize-and-play (the SDK's simplest entry); unused by HH16; epilogue beyond the 0x400 scan window [VERIFY]"),
    e(29, Dll::Svtts, "___EXPORTEDSTUB", None, "1:1b5c", None, None, Ground::Binary,
        "Borland toolchain stub (resident name) — not part of the engine surface"),
    e(30, Dll::Svtts, "NARRATORWNDPROC", None, "1:0000", None, None, Ground::Binary,
        "the DLL's own window proc: on its private message 0x3BD it unprepares the completed WAVEHDR, refills and rewrites it while data remains, and — when the last buffer has played — kills the timer, closes the wave device and posts SVSyncMessages wParam 1001. HH16's receiving proc is a different function (HH16.EXE seg 1150, lift seg099_0832 / FUN_1130_0832)"),
];

/// svtran.dll: the complete entry table, ordinals 1–5.
///
/// The translator: rule tables + pronunciation dictionaries live in its
/// data segments (e.g. "[NARRAT]=NAE5REYT" strings). SVTTS.dll imports
/// SVTRAN (modref 4) and svtran.dll imports SVTTS (modref 2) — the pair
/// is circular by design.
pub const SVTRAN_EXPORTS: [Export; 5] = [
    e(1, Dll::Svtran, "WEP", None, "1:1824", Some(2), None, Ground::Binary,
        "Windows Exit Procedure"),
    e(2, Dll::Svtran, "SVTEXTTOPHON", Some("SVTextToPhon@24"), "1:1b30", Some(20), Some(20), Ground::Callsite,
        "text → phoneme stream: (HANDLE 0, LPSTR text, LPSTR out, DWORD size, DWORD flags) — HH16 passes (0, text, its 0x2000-byte buffer, 0x2000, 1) and never reads the records back, only hands the buffer to SVNarrate. The 17th game string resolves from SVTRAN, not SVTTS — exactly the 'multiple module/function name combinations' SpeechProcResolve documents"),
    e(3, Dll::Svtran, "SVLOADUSERDICTIONARY", None, "1:183a", Some(6), None, Ground::Binary,
        "load a user pronunciation dictionary (6 B args); error strings 'Can't open user dictionary' etc. live in svtts.dll's error table"),
    e(4, Dll::Svtran, "SVUNLOADUSERDICTIONARY", None, "1:1ac0", Some(6), None, Ground::Binary,
        "unload the user dictionary"),
    e(5, Dll::Svtran, "___EXPORTEDSTUB", None, "1:179c", None, None, Ground::Binary,
        "Borland toolchain stub"),
];

/// HH16's resolver name list, IN STRING-TABLE ORDER (HH16.EXE seg 1150,
/// file offsets 0x740de–0x741db): the order the game's 17 GetProcAddress
/// names appear in, each with the argument bytes its call site pushes.
/// Slot `0x8dc0 + 4*idx` in the resolve table — slot idx 2 (0x8dc8) is the
/// shutdown `SVAbort@4` call (ticket 019). The 16 SVTTS slots + the one
/// SVTRAN lookup = 17; PLAN.md's "16 exports" counted the SVTTS table, the
/// "+5 unnamed" were actually SIX (globals 0x3cfe, 0x3d37, 0x3d41, 0x3d76,
/// 0x3dcc, 0x3d85 — ticket 019 lists six), all named here.
///
/// The `@nn` in each name is `4 × parameter count`, not the byte count
/// (see the module doc).
pub const GAME_RESOLVE_ORDER: [(&str, u16); 17] = [
    ("SVOpenSpeech@20", 16),
    ("SVCloseSpeech@4", 2),
    ("SVAbort@4", 2),
    ("SVTextToPhon@24", 20),
    ("SVNarrate@20", 16),
    ("SVGetErrorText@12", 10),
    ("SVPause@4", 2),
    ("SVResume@4", 2),
    ("SVSetRate@8", 4),
    ("SVSetPitch@8", 4),
    ("SVSetF0Perturb@8", 4),
    ("SVSetF0Range@8", 4),
    ("SVSetAVBias@8", 4),
    ("SVSetVowelFactor@8", 4),
    ("SVSetPersonality@8", 4),
    ("SVSetVoicingMode@8", 4),
    ("SVSetF0Style@8", 4),
];

/// The exports HH16 resolves, by `GAME_RESOLVE_ORDER` position.
pub fn game_export(i: usize) -> Option<&'static Export> {
    let (name, _) = GAME_RESOLVE_ORDER.get(i)?;
    SVTTS_EXPORTS
        .iter()
        .chain(SVTRAN_EXPORTS.iter())
        .find(|x| x.name_game == Some(*name))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn svtts_table_is_complete_and_numbered() {
        assert_eq!(SVTTS_EXPORTS.len(), 30);
        for (i, x) in SVTTS_EXPORTS.iter().enumerate() {
            assert_eq!(x.ordinal as usize, i + 1, "ordinal continuity");
            assert_eq!(x.dll, Dll::Svtts);
        }
    }

    #[test]
    fn resident_names_cross_check() {
        // The NE resident-name table pins three ordinals; they must agree.
        assert_eq!(SVTTS_EXPORTS[0].name, "WEP");
        assert_eq!(SVTTS_EXPORTS[28].name, "___EXPORTEDSTUB");
        assert_eq!(SVTTS_EXPORTS[29].name, "NARRATORWNDPROC");
    }

    #[test]
    fn every_game_name_resolves_to_a_row() {
        assert_eq!(GAME_RESOLVE_ORDER.len(), 17);
        for (i, &(name, bytes)) in GAME_RESOLVE_ORDER.iter().enumerate() {
            let x = game_export(i).expect("game name must bind an export row");
            assert_eq!(x.name_game, Some(name));
            assert_eq!(x.arg_bytes_game, Some(bytes));
        }
    }

    #[test]
    fn exactly_one_svtran_lookup_in_the_game_surface() {
        let n = (0..GAME_RESOLVE_ORDER.len())
            .filter(|i| game_export(*i).map(|x| x.dll) == Some(Dll::Svtran))
            .count();
        assert_eq!(n, 1, "SVTextToPhon@24 is the sole SVTRAN resolution");
    }

    #[test]
    fn the_formerly_unnamed_six_are_now_named() {
        // PLAN.md:282's risk row (5 unnamed, six globals) is closed: every
        // game string carries a real export name. Abort/Pause/Resume/
        // SetF0Range/SetAVBias/SetF0Style — the six that PLAN's 11 named
        // exports did not cover.
        for n in [
            "SVAbort@4",
            "SVPause@4",
            "SVResume@4",
            "SVSetF0Range@8",
            "SVSetAVBias@8",
            "SVSetF0Style@8",
        ] {
            assert!(
                SVTTS_EXPORTS.iter().any(|x| x.name_game == Some(n)),
                "missing {n}"
            );
        }
    }

    #[test]
    fn shutdown_slot_binds_abort() {
        // Ticket 019: slot 0x8dc8 (idx 2) called at shutdown with
        // the handle. String order idx 2 = SVAbort@4.
        let (name, _) = GAME_RESOLVE_ORDER[2];
        assert_eq!(name, "SVAbort@4");
        assert_eq!(game_export(2).unwrap().name, "SVABORT");
    }

    #[test]
    fn every_footprint_hh16_pushes_matches_the_root_copy() {
        // 2026-11-26: what HH16's call sites push equals what the root
        // DLL's `retf` pops, for all 17 names — the repo-root DLLs are the
        // generation the game was built against.
        for i in 0..GAME_RESOLVE_ORDER.len() {
            let x = game_export(i).unwrap();
            assert_eq!(x.arg_bytes_root, x.arg_bytes_game, "{x:?}");
        }
    }

    #[test]
    fn the_decoration_is_not_the_stack_size() {
        // A callee that popped its `@nn` would skew HH16's stack by 4 bytes
        // per call. The decoration is 4 × parameter count: five parameters
        // → @20 against 16 pushed bytes, three → @12 against 10, two → @8
        // against 4, one → @4 against 2.
        for &(name, pushed) in GAME_RESOLVE_ORDER.iter() {
            let nn: u16 = name
                .rsplit('@')
                .next()
                .unwrap()
                .parse()
                .expect("decorated name carries a number");
            assert_eq!(nn % 4, 0, "{name}");
            assert_ne!(nn, pushed, "{name}: decoration equals the pushed bytes");
        }
    }
}
