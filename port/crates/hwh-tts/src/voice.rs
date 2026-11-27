//! The voice/profile model — the personality table the engine speaks with.
//!
//! BINARY TRUTH (svtts.dll, all offsets are file offsets into the repo-root
//! copy): 20 personality records, 72 B (36 words) each, table at 0x16380,
//! stride 0x48. Word 0 of every record is the seg-4 offset of the record's
//! NUL-terminated name (seg 4 data base = file 0x13dd0; names at
//! 0x17b1a–0x17bd3). The remaining 35 words are the synthesis parameters
//! SVSETVOICEINFO writes / SVSETPERSONALITY selects from.
//!
//! WORD MEANINGS: raw values are grounded; the semantic names below are
//! [VERIFY] inference from the numbers (word 1 tracks base F0 plausibly —
//! Male 100, Female 220, Child 350, Giant 75; words 30–33 differ per
//! personality in F0-like ranges). The table is carried RAW so any future
//! decomp cross-check validates in place, never re-derived.
//!
//! The game-side model: `Char:` lines carry voiceType 1–10 (PLAN.md:66-72;
//! the old sidecar logged `svtts: vt=<n> voice=<n>`). The vt→personality
//! mapping is golden-side data and is NOT re-derived here [VERIFY]; the
//! engine contract is "SVSETPERSONALITY takes an index into THIS table".

/// One personality record: the engine's per-voice synthesis parameters.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Personality {
    /// NUL-terminated name in the DLL's data segment (grounded string).
    pub name: &'static str,
    /// Words 1–35 of the record (word 0 was the name pointer).
    /// File offsets: record *i* word *j* = 0x16380 + i*0x48 + j*2 (i≥0, j≥1).
    pub params: [u16; 35],
}

impl Personality {
    /// Candidate base F0 in Hz — word 1. [VERIFY] field semantics.
    pub fn base_f0_hz(&self) -> u16 {
        self.params[0]
    }
}

/// The 20 personalities, IN TABLE ORDER (file 0x16380, stride 0x48).
/// Each `params` row is the verbatim word dump (probe: `assert` in tests).
#[rustfmt::skip]
pub const PERSONALITIES: [Personality; 20] = [
    Personality { name: "Male",          params: [0x0064,0x0000,0x009b,0x0000,0x0001,0x0000,0x0002,0x0000,0x007d,0x0000,0x0000,0x0078,0x0078,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0xfffe,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x0096] },
    Personality { name: "Female",        params: [0x00dc,0x0001,0x0096,0x0001,0x0002,0x0000,0x0000,0x0000,0x0064,0x0000,0x0000,0x0078,0x0078,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x1068,0x04b0,0x1068,0x04b0] },
    Personality { name: "Large Male",    params: [0x005a,0x0000,0x0096,0x0003,0x0001,0x0000,0x0000,0x0000,0x0096,0x0000,0x0000,0x0078,0x0078,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0003,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0ce4,0x00fa,0x0f0a,0x00c8] },
    Personality { name: "Child",         params: [0x015e,0x0001,0x0082,0x0002,0x0003,0x0000,0x0000,0x0000,0x0096,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x09c4,0x07d0,0x1194,0x07d0] },
    Personality { name: "Giant Male",    params: [0x004b,0xffff,0x008c,0x0003,0x0001,0x0000,0x0000,0x0000,0x0096,0x000a,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0003,0x0000,0x0000,0x0061,0x005f,0x005f,0x0064,0x0064,0x0064,0x0ce4,0x015e,0x0f0a,0x012c] },
    Personality { name: "Mellow Female", params: [0x00be,0x0001,0x008c,0x0001,0x0002,0x0001,0x0000,0x0000,0x007d,0x0000,0x0000,0x004b,0x004b,0x0000,0x0019,0x006e,0x0078,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x1068,0x04b0,0x1068,0x04b0] },
    Personality { name: "Mellow Male",   params: [0x006e,0x0000,0x0096,0x0000,0x0005,0x0001,0x0000,0x0000,0x0064,0x0000,0x0000,0x00b4,0x00b4,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0xffff,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x0096] },
    Personality { name: "Crisp Male",    params: [0x007d,0x0000,0x0096,0x0000,0x0006,0x0000,0x0002,0x0000,0x0064,0x0000,0x0000,0x0078,0x0078,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0xfff3,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x01f4] },
    Personality { name: "The Fly",       params: [0x01e0,0x0002,0x0096,0x0002,0x0004,0x0000,0xfffc,0x0000,0x00b4,0x0078,0x0000,0x0046,0x0046,0x0000,0x0019,0x006e,0x008c,0x0000,0x0000,0x0000,0x0000,0x0000,0xfff8,0x0000,0x0000,0x0078,0x0078,0x0078,0x006e,0x006e,0x0064,0x09c4,0x07d0,0x1194,0x07d0] },
    Personality { name: "Robotoid",      params: [0x005a,0x0000,0x0096,0x0000,0x0006,0x0000,0xffff,0x0002,0x0064,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0xfff3,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0ce4,0x01c2,0x0f0a,0x0190] },
    Personality { name: "Martian",       params: [0x0050,0x0000,0x0096,0x0000,0x0007,0x0000,0x0000,0x0002,0x0064,0x001e,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0xfffe,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x0096] },
    Personality { name: "Colossus",      params: [0x0042,0xffff,0x008a,0x0000,0x0008,0x0000,0x0003,0x0002,0x0064,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x006e,0x0000,0x0000,0x0000,0x0000,0x0000,0xfff9,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0dac,0x07d0,0x1194,0x07d0] },
    Personality { name: "Fast Fred",     params: [0x0087,0x0000,0x012c,0x0000,0x0001,0x0000,0x0000,0x0000,0x0041,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x0096] },
    Personality { name: "Old Woman",     params: [0x010e,0x0001,0x0073,0x0001,0x0002,0x0000,0x0001,0x0000,0x00a0,0x005a,0x0000,0x0041,0x0041,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0xfffd,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x1068,0x04b0,0x1068,0x04b0] },
    Personality { name: "Munchkin",      params: [0x005a,0x0000,0x0096,0x0002,0x0001,0x0000,0x0001,0x0000,0x00b4,0x000f,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0xffff,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x005f,0x005f,0x0064,0x0064,0x0064,0x0fa0,0x07d0,0x1194,0x07d0] },
    Personality { name: "Troll",         params: [0x006e,0x0000,0x00c8,0x0001,0x0001,0x0000,0x0000,0x0000,0x00a0,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x00a5,0x0000,0x0000,0x0000,0x0000,0x0000,0x0004,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x1068,0x04b0,0x1068,0x04b0] },
    Personality { name: "Nerd",          params: [0x008c,0x0000,0x009b,0x0000,0x0001,0x0000,0x0000,0x0000,0x00c8,0x0014,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0050,0x0000,0x0000,0x0000,0x0000,0x0000,0xfffe,0x0000,0x0000,0x0087,0x0064,0x0064,0x0096,0x0073,0x0064,0x0e10,0x0190,0x10cc,0x012c] },
    Personality { name: "Milktoast",     params: [0x0078,0x0000,0x00a5,0x0000,0x0001,0x0000,0xfffe,0x0000,0x00a0,0x0000,0x0000,0x0050,0x0050,0x0000,0x0019,0x006e,0x0064,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x005a,0x0078,0x0078,0x0064,0x0082,0x00c8,0x0e10,0x0190,0x10cc,0x0190] },
    Personality { name: "Tipsy",         params: [0x0091,0x0000,0x0073,0x0000,0x0001,0x0000,0x0002,0x0004,0x0064,0x000f,0x0000,0x0032,0x0032,0x0000,0x0019,0x006e,0x00fa,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0064,0x0064,0x0064,0x0064,0x0064,0x0064,0x0e10,0x0190,0x10cc,0x0096] },
    Personality { name: "Choir Boy",     params: [0x0136,0x0001,0x005a,0x0000,0x0002,0x0000,0x0000,0x0004,0x0064,0x000f,0x0000,0x007d,0x007d,0x0000,0x0019,0x006e,0x00fa,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0xfff6,0x0000,0x006e,0x0073,0x0073,0x0087,0x0073,0x0073,0x1004,0x0190,0x1324,0x03e8] },
];

/// The personality's 1-based index (SVSETPERSONALITY's argument domain —
/// index into [`PERSONALITIES`]).
/// `personality_index` keeps SVSETPERSONALITY's own 1-BASED argument
/// convention for API symmetry; the internal 0-based row is `idx - 1`.
///
/// THE VOX VOICE MAP (scout-voicemap, 2026-11-05 — binary truth: the 26
/// `VOX ` resources in MAIN.RF, ids 0..25): the HHI Char-block voiceType
/// byte is 1..=26 and indexes `VOX [vt−1]`; each VOX record's
/// `sv_PERS_*` identifier string names the SoftVoice personality
/// EXPLICITLY (the record also carries per-voice SVSetRate/SVSetPitch
/// override words + sub-voice tables). The byte never passes verbatim to
/// SVSETPERSONALITY — the old verbatim reading stranded bioclass's
/// vt 21/22/24 outside svtts.dll's 0..=0x13 domain. The callsite chain:
/// HH16 seg 39 @0x63e-0x642 (the resolver slot table 0x8dc0..0x8e00),
/// MAIN16 seg 49 @0x0e80-0x0f52 (+0x3e → block+0x26), seg 48 fn20
/// fills the voice object from the VOX stream. Proof the sv_PERS_*
/// names are the svtts rows: each VOX's first override word equals the
/// row's natural pitch (17/17 distinct rows), and VOX 7's (90,0,150,3)
/// equal row 2 verbatim. ROUND 41 CORRECTION: the sv_PERS_* constants
/// decoded straight from the VOX records (`hwh-assets::tables::voices`)
/// are the PRIMARY truth — the param-inference had vt 15/16 swapped;
/// byte-truth: vt 15 "nerdy male" = sv_PERS_MILKTOAST = row 17, vt 16
/// "alien" = sv_PERS_MARTIAN = row 10 (26/26 constant-pinned; the
/// corpus confirms the 1-BASED vt domain: spans 1..=26, demo Baby =
/// vt 26, no zeros). [VERIFY] the literal `GetResource("VOX ", vt−1)`
/// fetch site (BCC ordinal dispatch hides it from byte scans —
/// structurally forced, 90%).
#[rustfmt::skip]
pub const VOX_PERSONALITY: [u8; 26] = [
//  vt:  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
        1, 1, 5, 1, 0, 6, 6, 2, 6,12,13, 4,16, 3,17,10, 9,19,19,18, 1, 2,13, 8, 2,14,
];

/// The HHI voiceType byte → the SoftVoice personality row (0-based, the
/// PRESETS index). `None` = out of the shipped VOX table's 1..=26 domain
/// (the engine retains its current row — the failed selection never
/// copies, svtts.dll 1:ce1a).
#[must_use]
pub fn vox_personality(vt: u8) -> Option<u8> {
    vt.checked_sub(1)
        .and_then(|i| VOX_PERSONALITY.get(usize::from(i)).copied())
}

/// THE VOX RATE WORDS (AUDIO-PARITY round 109, decoded straight from the
/// 26 `VOX ` records' word w1 — `hwh-assets::tables::voices`, bridge-gated
/// in hwh-editor/tests/voice_vox.rs so the const can never drift from
/// MAIN.RF): the per-voiceType DURATION percent, 100 = the personality
/// row's own speed. Round 114's real-engine probe (`tools/vox_probe.py`,
/// readout ENGINE-VOX-LAW) RETIRED the [VERIFY]: on the engine, w1 as a
/// duration percent is reproduced exactly by SVSetRate(own_rate × 100/w1)
/// — Choir Boy w1=65 → arg 138 measured 0.651× own; Fast Fred w1=180 →
/// arg 167 measured 1.794×; Female w1=110 → 1.093× (predictions 0.65 /
/// 1.80 / 1.10). Residual: WHERE the game computes the transform (the
/// seg48 fn20 object fill vs the push site) is not byte-located — MAIN16's
/// raw decomp is not in-tree; the EFFECTIVE rate law is engine-proven.
#[rustfmt::skip]
pub const VOX_RATE_PERCENT: [u16; 26] = [
//  vt:   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20  21  22  23  24  25  26
        110,110,100,100,125,100,100,150,125, 65,160,150,200,100,160,100,100,100,100,100,100,150,160,180,150,180,
];

/// The VOX rate word → the SVSetRate engine argument (round 114's law):
/// **own_rate × 100 / w1**, where own_rate is the selected personality's
/// own preset rate (PRESETS_WIN16 w2 — the game's svtts.dll table: Male
/// 155, Fast Fred 300, Choir Boy 90). The engine's rate is an absolute
/// knob with duration ∝ current_rate/rate (probe E1, 20..500 domain,
/// ~±4% soft at the ≥400 extremes), so a duration percent w1 lands at
/// own × 100/w1 — NOT round 109's fixed 15000/w1, which is exact only
/// for own-rate-150 rows (it put vt10 "fast talking" on Fast Fred at
/// 1.29× own = SLOWER; the probe measured the relative arg at 0.67×).
/// Truncating division (the port's quantization; ±0.5 rate ≈ ±0.2%
/// duration). `None` = out of the VOX domain (no voice object, no write
/// — the same retention law as [`vox_personality`]).
#[must_use]
pub fn vox_rate_engine_units(vt: u8) -> Option<i32> {
    let pers = usize::from(vox_personality(vt)?);
    let own = i32::from(crate::sv::presets::PRESETS_WIN16[pers].rate());
    let w1 = i32::from(*VOX_RATE_PERCENT.get(usize::from(vt.checked_sub(1)?))?);
    (w1 > 0).then(|| own * 100 / w1)
}

/// THE VOX PITCH WORDS (round 114): w3 of every VOX record, verbatim —
/// RAW SVSetPitch engine units, the same domain as the personality
/// presets' own pitch words (45..480; the w3 corpus spans 70..300).
/// Retired by the same probe: the engine's event-table pitch column is
/// ABSOLUTELY linear in the SVSetPitch param (col = param × 11.887, one
/// line for every personality — Male 90 → 1069, Fast Fred 135 → 1604,
/// Choir Boy 310 → 3685, and param 45..480 → 534..5706), so w3 passes
/// through untransformed at obj+0x14 → SVSetPitch (the seg39:0x61d
/// wiring). The word→field order stays range-corroborated (the probe
/// pins the ENGINE side, not the VOX fill order — 4 of the 6 words are
/// name-corroborated: w0 perturb "quivering" 90, w2 AVBias "robotic"
/// −12, w1 rate "fast talking" 65, w4 F0Range "melodic" 200..250, and
/// w3/w4's ranges fit the engine pitch/F0-range domains exactly).
#[rustfmt::skip]
pub const VOX_PITCH: [u16; 26] = [
//  vt:   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20  21  22  23  24  25  26
        170,170,170,160,175,190,170,190,180,300,150,180,165,170,175,170,170,170,170,165,150,150,115,150, 70,150,
];

/// The VOX pitch word as the SVSetPitch engine argument — verbatim (the
/// engine domain is absolute; see [`VOX_PITCH`]). `None` = out of the
/// VOX domain (no write — the retention law).
#[must_use]
pub fn vox_pitch_engine_units(vt: u8) -> Option<i32> {
    let idx = usize::from(vt.checked_sub(1)?);
    (*VOX_PITCH.get(idx)? != 0).then(|| i32::from(VOX_PITCH[idx]))
}
pub fn personality_index(name: &str) -> Option<u16> {
    PERSONALITIES
        .iter()
        .position(|p| p.name.eq_ignore_ascii_case(name))
        .map(|i| i as u16 + 1)
}

/// `SVGETERRORTEXT`'s string table (svtts.dll 1:ce90): 23 far pointers at
/// DGROUP `0x31EE`, one per error code from [`ERROR_CODE_BASE`]. The
/// function indexes `code - ERROR_CODE_BASE`, uses index `0x16` ("Error
/// index out of range") for anything outside `0..=0x15` and for that case
/// itself returns `0x1B62`. Code 0 answers "No error". Verified against the
/// DLL's own return paths: `0x1B5A` is the `LocalAlloc` failure,
/// `0x1B5F` / `0x1B60` the `waveOutPrepareHeader` / `waveOutWrite`
/// failures, `0x1B61` the handle check every export starts with,
/// `0x1B62` the setters' out-of-range answer, `0x1B66` narrate-while-busy.
pub const ERROR_TEXTS: [&str; 23] = [
    "No error",
    "Phoneme code error",
    "Can't allocate necessary memory",
    "Internal Error - Can't allocate COEF memory",
    "Internal Error - Can't allocate waveform header",
    "Internal Error - Can't allocate waveform data block",
    "Internal Error - Can't lock memory block",
    "Internal Error - waveOutPrepareHeader error",
    "Internal Error - waveOutWrite error",
    "Invalid speech engine handle",
    "Parameter out of range",
    "No waveOut devices installed",
    "Audio format not supported",
    "Can't open waveOut device",
    "Speech device busy",
    "Embedded command error",
    "Override abort failed",
    "Internal Error - Can't create window",
    "Can't open user dictionary",
    "Premature EOF on user dictionary",
    "Format error in user dictionary",
    "Evaluation period has expired (demo versions only)",
    "Error index out of range",
];

/// The first error code in [`ERROR_TEXTS`]: `ERROR_CODE_BASE + i` is row `i`.
pub const ERROR_CODE_BASE: u16 = 0x1B58;
/// `0x1B62` — "Parameter out of range" (the code, not the text), and
/// `SVGETERRORTEXT`'s own return code for a code outside the table.
pub const ERR_CODE_PARAM_OUT_OF_RANGE: u16 = 0x1B62;
/// `0x1B61` — "Invalid speech engine handle".
pub const ERR_INVALID_HANDLE: u16 = 0x1B61;
/// `0x1B66` — "Speech device busy" (narrate while a job is active).
pub const ERR_DEVICE_BUSY: u16 = 0x1B66;
/// The last table row's text (`SVGETERRORTEXT` index `0x16`).
pub const ERR_INDEX_OUT_OF_RANGE_TEXT: &str = ERROR_TEXTS[22];
/// Row 10's text — the parameter modules' grounded "out of range" string.
pub const ERR_PARAM_OUT_OF_RANGE_TEXT: &str = ERROR_TEXTS[10];

/// `SVGETERRORTEXT`'s text law: `(text, return code)`. A code inside the
/// table answers its row and returns 0; any other non-zero code answers the
/// last row and returns `0x1B62`.
#[must_use]
pub fn error_text(code: u32) -> (&'static str, u16) {
    if code == 0 {
        return (ERROR_TEXTS[0], 0);
    }
    match u16::try_from(code).ok().and_then(|c| c.checked_sub(ERROR_CODE_BASE)) {
        Some(i) if usize::from(i) < ERROR_TEXTS.len() - 1 => (ERROR_TEXTS[usize::from(i)], 0),
        _ => (ERR_INDEX_OUT_OF_RANGE_TEXT, ERR_CODE_PARAM_OUT_OF_RANGE),
    }
}

/// The `SVGETVERSIONINFO` build stamp (file 0x17ebc, NUL strings): the root
/// copy is the SoftVoice evaluation build delivered to Hollywood High's
/// developer, stamped October 21, 1995. "Evaluation period has expired
/// (demo versions only)" in the error table confirms the build class.
pub const VERSION_VENDOR: &str = "Theatrix Interactive";
pub const VERSION_DATE: &str = "October 21, 1995";

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn twenty_personalities_in_table_order() {
        assert_eq!(PERSONALITIES.len(), 20);
        assert_eq!(PERSONALITIES[0].name, "Male");
        assert_eq!(PERSONALITIES[19].name, "Choir Boy");
    }

    /// THE VOX MAP PINS (scout-voicemap 2026-11-05): the shipped plays'
    /// casts resolve through MAIN.RF's VOX table — bioclass's 12 named
    /// characters (incl. the previously-stranded vt 21/22/24) and demo's
    /// five, with the personality NAMES the owner's ear expects.
    #[test]
    fn vox_map_pins_both_shipped_casts() {
        let row_name = |vt: u8| {
            PERSONALITIES[usize::from(vox_personality(vt).expect("in-domain"))].name
        };
        // bioclass
        assert_eq!(row_name(1), "Female"); // Narrator
        assert_eq!(row_name(8), "Large Male"); // Gus (the punk)
        assert_eq!(row_name(11), "Old Woman"); // Lilly
        assert_eq!(row_name(5), "Male"); // Matt
        assert_eq!(row_name(14), "Child"); // Susan
        assert_eq!(row_name(21), "Female"); // Gary
        assert_eq!(row_name(10), "Fast Fred"); // Ruth
        assert_eq!(row_name(17), "Robotoid"); // Glenn
        assert_eq!(row_name(26), "Munchkin"); // Baby
        assert_eq!(row_name(22), "Large Male"); // Stella
        assert_eq!(row_name(24), "The Fly"); // Mr. Sternwell
        // demo
        assert_eq!(row_name(2), "Female");
        assert_eq!(row_name(7), "Mellow Male"); // Gary (VOX 6 "mellow male")
        assert_eq!(row_name(18), "Choir Boy"); // Dr X (VOX 17 "melodic 1" — the old "Tipsy" note was wrong)
        // out of the shipped domain: retain
        assert_eq!(vox_personality(0), None);
        assert_eq!(vox_personality(27), None);
    }

    /// THE VOX RATE LAW (round 114, engine-proven — readout
    /// ENGINE-VOX-LAW): the duration-percent words land at
    /// `own_rate × 100 / w1` SVSetRate engine units, where own_rate is
    /// the selected personality's PRESETS_WIN16 w2. The old fixed
    /// `15000/w1` is exact only for own-150 rows (it put Ruth — vt 10
    /// "fast talking" on Fast Fred — at 1.29× own, slower; the probe
    /// measured the relative arg at 0.67× own).
    #[test]
    fn vox_rate_words_convert_to_engine_units() {
        assert_eq!(vox_rate_engine_units(1), Some(136)); // Female (own 150): 110 %
        assert_eq!(vox_rate_engine_units(8), Some(100)); // Large Male (150): 150 %
        assert_eq!(vox_rate_engine_units(10), Some(461)); // Fast Fred (300): 65 %
        assert_eq!(vox_rate_engine_units(26), Some(83)); // Munchkin (150): 180 %
        assert_eq!(vox_rate_engine_units(23), Some(71)); // Old Woman (115): 160 %
        for vt in 1u8..=26 {
            let own = i32::from(
                crate::sv::presets::PRESETS_WIN16
                    [usize::from(vox_personality(vt).expect("in domain"))]
                .rate(),
            );
            if VOX_RATE_PERCENT[usize::from(vt) - 1] == 100 {
                assert_eq!(
                    vox_rate_engine_units(vt),
                    Some(own),
                    "vt {vt}: 100 % is the natural write (own rate)"
                );
            }
        }
        assert_eq!(vox_rate_engine_units(0), None);
        assert_eq!(vox_rate_engine_units(27), None);
    }

    /// THE VOX PITCH LAW (round 114): w3 passes through verbatim as
    /// SVSetPitch engine units (the probe's absolute-linear column).
    #[test]
    fn vox_pitch_words_pass_through_verbatim() {
        assert_eq!(vox_pitch_engine_units(1), Some(170)); // female 1
        assert_eq!(vox_pitch_engine_units(10), Some(300)); // fast talking — the top
        assert_eq!(vox_pitch_engine_units(25), Some(70)); // weird 3 — the floor
        assert_eq!(vox_pitch_engine_units(0), None);
        assert_eq!(vox_pitch_engine_units(27), None);
    }
    #[test]
    fn spot_check_ground_truth_words() {
        // svtts.dll file 0x16380: Male word1=0x0064, word32=0x0e10.
        let male = &PERSONALITIES[0];
        assert_eq!(male.base_f0_hz(), 100);
        assert_eq!(male.params[31], 0x0e10);
        // Female base = 220 (0x00dc) — the classic F0 split.
        assert_eq!(PERSONALITIES[1].base_f0_hz(), 220);
        // Child base = 350 (0x015e).
        assert_eq!(PERSONALITIES[3].base_f0_hz(), 350);
        // Fast Fred word3 = 300 (0x012c) — the rate-happy one [VERIFY: field].
        assert_eq!(PERSONALITIES[12].params[2], 300);
    }

    #[test]
    fn name_lookup_is_case_insensitive_1_based() {
        assert_eq!(personality_index("male"), Some(1));
        assert_eq!(personality_index("Choir Boy"), Some(20));
        assert_eq!(personality_index("Zarvox"), None);
    }

    #[test]
    fn error_table_is_the_dll_pointer_table_in_code_order() {
        // svtts.dll DGROUP 0x31EE, 23 far pointers; SVGETERRORTEXT (1:ce90)
        // indexes `code - 0x1B58` and answers index 0x16 for anything else.
        assert_eq!(ERROR_TEXTS[0], "No error");
        assert_eq!(ERROR_TEXTS[9], "Invalid speech engine handle");   // 0x1B61
        assert_eq!(ERROR_TEXTS[10], ERR_PARAM_OUT_OF_RANGE_TEXT);     // 0x1B62
        assert_eq!(ERROR_TEXTS[14], "Speech device busy");            // 0x1B66
        assert_eq!(ERROR_TEXTS[15], "Embedded command error");        // 0x1B67
        assert_eq!(ERROR_TEXTS[22], ERR_INDEX_OUT_OF_RANGE_TEXT);
        assert!(!ERROR_TEXTS.contains(&""), "the DLL table has no empty slots");
        assert_eq!(ERR_CODE_PARAM_OUT_OF_RANGE, ERROR_CODE_BASE + 10);
    }

    #[test]
    fn error_text_follows_svgeterrortext() {
        // code 0 → "No error"; 0x1B58..=0x1B6D → that row, return 0.
        assert_eq!(error_text(0), ("No error", 0));
        assert_eq!(error_text(u32::from(ERROR_CODE_BASE)), ("No error", 0));
        assert_eq!(error_text(u32::from(ERROR_CODE_BASE) + 0x15), (ERROR_TEXTS[0x15], 0));
        // outside the range → the last row, and the call itself fails 0x1B62
        assert_eq!(error_text(1), (ERR_INDEX_OUT_OF_RANGE_TEXT, ERR_CODE_PARAM_OUT_OF_RANGE));
        assert_eq!(error_text(u32::from(ERROR_CODE_BASE) + 0x16), (ERR_INDEX_OUT_OF_RANGE_TEXT, ERR_CODE_PARAM_OUT_OF_RANGE));
        assert_eq!(error_text(0x1D50), (ERR_INDEX_OUT_OF_RANGE_TEXT, ERR_CODE_PARAM_OUT_OF_RANGE));
    }
}
