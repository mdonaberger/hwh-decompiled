// law: the SVTTS personality table (`hwh-tts::voice::PERSONALITIES` — the
// 20 Win16 records byte-diffed against the real svtts.dll personality block
// @file 0x16380, names @0x17b1a; 0 mismatches over 700 words). The engine
// protocol law (dispatch::para_speaker_voices' citation chain): voiceType
// IS the personality-table index (0-based; SVSetPersonality rejects ≥ 20
// without copying a row — the engine stays on its previous personality).
//
// This module EXPOSES the picker surface the GUI needs: the personality
// NAME per voiceType, derived from the table — never duplicated.
#![allow(dead_code)]

/// The personality name for a `Char:` voiceType — the editor's voice
/// picker label. `None` for out-of-domain values (≥ 20): the engine would
/// reject them (see module header).
pub fn vox_name(vt: u8) -> Option<&'static str> {
    hwh_tts::voice::PERSONALITIES
        .get(usize::from(vt))
        .map(|p| p.name)
}

/// All 20 names in table order (index = voiceType) — the picker's rows.
pub fn vox_names() -> [&'static str; 20] {
    let mut names = [""; 20];
    for (i, p) in hwh_tts::voice::PERSONALITIES.iter().enumerate() {
        names[i] = p.name;
    }
    names
}

/// The personality table (the full records, for pickers that show more).
pub use hwh_tts::voice::PERSONALITIES as VOX_PERSONALITIES;
