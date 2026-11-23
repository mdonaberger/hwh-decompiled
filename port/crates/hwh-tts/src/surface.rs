//! The SVTTS/SVTRAN export surface — binary truth, one row per ordinal.
//!
//! Evidence chain per row (commands + rc in
//! `.omc/org/20261101-1852/readouts/L5-task-svtts-surface.md`):
//! - ordinals/entries: `python3 scripts/ne_disasm.py svtts.dll --exports`
//!   (NE entry-table walk; resident-name ordinals cross-check 1/29/30);
//! - names: the NE non-resident name tables (svtts.dll file 0x195,
//!   svtran.dll file 0x20d) — length-prefixed name + little-endian ordinal;
//! - `arg_bytes_root`: the immediate of the first `retf imm16` inside the
//!   function's entry-table extent (16-bit PASCAL epilogue pops its
//!   argument bytes; capstone CS_MODE_16);
//! - `name_game`/`arg_bytes_game`: HH16.EXE seg 1150 string table
//!   @file 0x740de (`strings -t x HH16.exe | grep 'SV.*@'`), the names
//!   `SpeechProcResolve` (FUN_1130_00aa) feeds GetProcAddress.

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
    /// Binary + HH16 call-site evidence (decomp summary / ticket 019).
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
    /// The `@nn` byte count HH16 was built to push.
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
    e(2, Dll::Svtts, "SVNARRATE", Some("SVNarrate@20"), "1:2574", Some(16), Some(20), Ground::Callsite,
        "speak text asynchronously: the synthesis+playback entry; HH16 parks the returned speech handle and awaits completion via the SVSyncMessages window message (case 999 = speech-start hook). Root build pops 16 B, game pushes 20 B — version delta"),
    e(3, Dll::Svtts, "SVABORT", Some("SVAbort@4"), "1:d21e", Some(2), Some(4), Ground::Callsite,
        "kill a pending/playing speech job by handle. HH16's shutdown path calls table slot 0x8dc8 (string order idx 2) with 0x1000 + handle — ticket 019's 'free/close variant' IS this export"),
    e(4, Dll::Svtts, "SVOPENSPEECH", Some("SVOpenSpeech@20"), "1:c8de", Some(16), Some(20), Ground::Callsite,
        "open/initialize the engine; returns the speech handle the rest of the API takes. SpeechInit (FUN_1130_020e) resolves it first; failure string 'Speech__svOpen'"),
    e(5, Dll::Svtts, "SVCLOSESPEECH", Some("SVCloseSpeech@4"), "1:ca0a", Some(2), Some(4), Ground::Callsite,
        "close a speech handle; shutdown FUN_1130_0449"),
    e(6, Dll::Svtts, "SVSETRATE", Some("SVSetRate@8"), "1:cb0c", Some(4), Some(8), Ground::Callsite,
        "set speech rate on a handle; per-voice rates are golden-only data (absent-DLL doctrine, PLAN.md:233-238)"),
    e(7, Dll::Svtts, "SVSETPITCH", Some("SVSetPitch@8"), "1:cb52", Some(4), Some(8), Ground::Callsite,
        "set pitch on a handle"),
    e(8, Dll::Svtts, "SVSETGENDER", None, "1:cb98", Some(4), None, Ground::Inferred,
        "voice gender switch — present in both SV builds, NOT resolved by HH16's 17-name table; personality table word[2..] likely carries the default [VERIFY]"),
    e(9, Dll::Svtts, "SVSETGLOTTALSOURCE", None, "1:cbd8", Some(4), None, Ground::Inferred,
        "glottal source model select — SDK-level synth knob, unused by HH16"),
    e(10, Dll::Svtts, "SVSETF0PERTURB", Some("SVSetF0Perturb@8"), "1:cc58", Some(4), Some(8), Ground::Callsite,
        "fundamental-frequency jitter amount (the PLAN.md:66 'SVSetF0Perturb' row)"),
    e(11, Dll::Svtts, "SVSETF0RANGE", Some("SVSetF0Range@8"), "1:cc9a", Some(4), Some(8), Ground::Callsite,
        "F0 range (semitone spread) — one of the six formerly-unnamed slots; pairs with SVSetF0Perturb/SVSetF0Style in the game's setter block"),
    e(12, Dll::Svtts, "SVSETF0STYLE", Some("SVSetF0Style@8"), "1:cc18", Some(4), Some(8), Ground::Callsite,
        "F0 contour style — the 17th game string, missed by PLAN's '+5' count (see PLAN.md:282 reconciliation)"),
    e(13, Dll::Svtts, "SVSETVOWELFACTOR", Some("SVSetVowelFactor@8"), "1:cd7e", Some(4), Some(8), Ground::Callsite,
        "vowel duration factor"),
    e(14, Dll::Svtts, "SVSETVOICINGMODE", Some("SVSetVoicingMode@8"), "1:cdb4", Some(4), Some(8), Ground::Callsite,
        "voicing mode"),
    e(15, Dll::Svtts, "SVSETPERSONALITY", Some("SVSetPersonality@8"), "1:cdf4", Some(4), Some(8), Ground::Callsite,
        "select the personality record — indexes the 20-entry table in voice.rs (name table at file 0x17b1a, records at 0x16380); per-Char: voiceType travels here"),
    e(16, Dll::Svtts, "SVSETSPEAKINGMODE", None, "1:ce42", Some(4), None, Ground::Inferred,
        "speaking mode (normal/word-by-word) — SDK-level, unused by HH16"),
    e(17, Dll::Svtts, "SVGETERRORTEXT", Some("SVGetErrorText@12"), "1:ce90", Some(10), Some(12), Ground::Callsite,
        "map an engine error code to text — the 23-string table in voice.rs (file 0x17bd4) is this function's data"),
    e(18, Dll::Svtts, "SVSETAVBIAS", Some("SVSetAVBias@8"), "1:ccdc", Some(4), Some(8), Ground::Callsite,
        "amplitude-of-voicing bias — formerly-unnamed slot; the root build also ships SVSETAHBIAS/SVSETAFBIAS (aspiration/frication biases) that HH16 never resolves"),
    e(19, Dll::Svtts, "SVSETAHBIAS", None, "1:cd12", Some(4), None, Ground::Binary,
        "aspiration bias — SDK-level, not in HH16's name table"),
    e(20, Dll::Svtts, "SVSETAFBIAS", None, "1:cd48", Some(4), None, Ground::Binary,
        "frication bias — SDK-level, not in HH16's name table"),
    e(21, Dll::Svtts, "SVPAUSE", Some("SVPause@4"), "1:cf2e", Some(2), Some(4), Ground::Callsite,
        "pause a playing speech job by handle — formerly-unnamed slot"),
    e(22, Dll::Svtts, "SVRESUME", Some("SVResume@4"), "1:cfd0", Some(2), Some(4), Ground::Callsite,
        "resume a paused speech job — formerly-unnamed slot"),
    e(23, Dll::Svtts, "SVGETVERSIONINFO", None, "1:d0b6", Some(4), None, Ground::Binary,
        "returns the build stamp: 'Theatrix Interactive' / 'October 21, 1995' (file 0x17ebc) — proves the root copy was an evaluation build delivered to the game's developer"),
    e(24, Dll::Svtts, "SVSETVOICEINFO", None, "1:d0f8", Some(8), None, Ground::Binary,
        "raw per-voice parameter block write (8 B args: handle + far pointer) — the personality records are this API's data; unused by HH16"),
    e(25, Dll::Svtts, "SVGETVOICEINFO", None, "1:d1ae", Some(10), None, Ground::Binary,
        "raw per-voice parameter block read (10 B args) — unused by HH16"),
    e(26, Dll::Svtts, "SVTIMERCALLBACK", None, "1:01f8", Some(16), None, Ground::Inferred,
        "the engine's timer tick (16 B args = window handle + timer params?) — the async clock behind SVSyncMessages delivery; HH16 instead drives its own tick queue [VERIFY: exact caller]"),
    e(27, Dll::Svtts, "SVWARP", None, "1:d29e", Some(2), None, Ground::Binary,
        "time-warp by handle (rate change mid-utterance?) — name is the only evidence, unused by HH16 [VERIFY]"),
    e(28, Dll::Svtts, "SVTTS", None, "1:d58c", None, None, Ground::Inferred,
        "the module's eponymous export — a monolithic one-call synthesize-and-play (the SDK's simplest entry); unused by HH16; epilogue beyond the 0x400 scan window [VERIFY]"),
    e(29, Dll::Svtts, "___EXPORTEDSTUB", None, "1:1b5c", None, None, Ground::Binary,
        "Borland toolchain stub (resident name) — not part of the engine surface"),
    e(30, Dll::Svtts, "NARRATORWNDPROC", None, "1:0000", None, None, Ground::Callsite,
        "the DLL's internal narrator window proc — owns the async completion path that posts SVSyncMessages back to HH16's window (decomp: FUN_1130_0832 WndProc, case 999 = speech start)"),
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
    e(2, Dll::Svtran, "SVTEXTTOPHON", Some("SVTextToPhon@24"), "1:1b30", None, Some(24), Ground::Callsite,
        "text → phoneme stream; the 17th game string resolves from SVTRAN, not SVTTS — exactly the 'multiple module/function name combinations' SpeechProcResolve documents. 24 B = 12 words (handle, text ptr/len, out buffer/len, …) [VERIFY: exact param order]"),
    e(3, Dll::Svtran, "SVLOADUSERDICTIONARY", None, "1:183a", Some(6), None, Ground::Binary,
        "load a user pronunciation dictionary (6 B args); error strings 'Can't open user dictionary' etc. live in svtts.dll's error table"),
    e(4, Dll::Svtran, "SVUNLOADUSERDICTIONARY", None, "1:1ac0", Some(6), None, Ground::Binary,
        "unload the user dictionary"),
    e(5, Dll::Svtran, "___EXPORTEDSTUB", None, "1:179c", None, None, Ground::Binary,
        "Borland toolchain stub"),
];

/// HH16's resolver name list, IN STRING-TABLE ORDER (HH16.EXE seg 1150,
/// file offsets 0x740de–0x741db): the order the game's 17 GetProcAddress
/// names appear in. Slot `0x8dc0 + 4*idx` in the resolve table — slot idx 2
/// (0x8dc8) is the shutdown `SVAbort@4` call (ticket 019). The 16 SVTTS
/// slots + the one SVTRAN lookup = 17; PLAN.md's "16 exports" counted the
/// SVTTS table, the "+5 unnamed" were actually SIX (globals 0x3cfe, 0x3d37,
/// 0x3d41, 0x3d76, 0x3dcc, 0x3d85 — ticket 019 lists six), all named here.
pub const GAME_RESOLVE_ORDER: [(&str, u16); 17] = [
    ("SVOpenSpeech@20", 20),
    ("SVCloseSpeech@4", 4),
    ("SVAbort@4", 4),
    ("SVTextToPhon@24", 24),
    ("SVNarrate@20", 20),
    ("SVGetErrorText@12", 12),
    ("SVPause@4", 4),
    ("SVResume@4", 4),
    ("SVSetRate@8", 8),
    ("SVSetPitch@8", 8),
    ("SVSetF0Perturb@8", 8),
    ("SVSetF0Range@8", 8),
    ("SVSetAVBias@8", 8),
    ("SVSetVowelFactor@8", 8),
    ("SVSetPersonality@8", 8),
    ("SVSetVoicingMode@8", 8),
    ("SVSetF0Style@8", 8),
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
        // 0x1000 + handle. String order idx 2 = SVAbort@4.
        let (name, _) = GAME_RESOLVE_ORDER[2];
        assert_eq!(name, "SVAbort@4");
        assert_eq!(game_export(2).unwrap().name, "SVABORT");
    }

    #[test]
    fn version_delta_is_carried_not_hidden() {
        // Root 1994 build pops fewer bytes than the game pushes — the
        // documented SDK-generation delta. Both numbers stay visible.
        let open = SVTTS_EXPORTS.iter().find(|x| x.name == "SVOPENSPEECH").unwrap();
        assert_eq!(open.arg_bytes_root, Some(16));
        assert_eq!(open.arg_bytes_game, Some(20));
        let rate = SVTTS_EXPORTS.iter().find(|x| x.name == "SVSETRATE").unwrap();
        assert_eq!(rate.arg_bytes_root, Some(4));
        assert_eq!(rate.arg_bytes_game, Some(8));
    }
}
