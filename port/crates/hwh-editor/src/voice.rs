// law: the VOX casting table (rounds 40-41) — a `Char:` voiceType is
// 1-BASED (corpus: vt spans 1..=26, demo Baby carries 26, no zeros) and
// indexes MAIN.RF's `VOX ` resource row vt−1: each row carries the
// display name ("husky male"), the `sv_PERS_*` personality constant, 6
// SVSet* param words, and the Macintalk fallback list
// (`hwh-assets::tables::voices`). The personality ROW comes through
// `hwh_tts::voice::vox_personality` (its table byte-corrected against
// the sv_PERS_* constants in round 41).
//
// The demo cast under the law: Narrator vt 2 "female 2", Gus vt 8
// "husky male", Lilly vt 11 "quivering", Matt vt 5 "male", Gary vt 7
// "mellow male", Baby vt 26 "weird 4" (Munchkin).
#![allow(dead_code)]

/// The VOX display name for a 1-based `Char:` voiceType — the editor's
/// voice picker label. `None` outside the shipped table's 1..=26 domain.
pub fn vox_name(vt: u8, vox: &[hwh_assets::tables::VoxVoice]) -> Option<&str> {
    vox.get(usize::from(vt.checked_sub(1)?))
        .map(|v| v.name.as_str())
}

/// The SoftVoice personality row for a 1-based voiceType (0-based row
/// index into `hwh_tts::voice::PERSONALITIES`).
pub fn vox_personality_row(vt: u8) -> Option<u8> {
    hwh_tts::voice::vox_personality(vt)
}
