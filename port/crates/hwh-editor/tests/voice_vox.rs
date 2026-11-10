//! The VOX↔personality bridge gate (round 41): every VOX row's
//! `sv_PERS_*` constant equals the personality row that
//! `hwh_tts::voice::vox_personality(vt)` assigns — the 26/26
//! constant-pinned reconciliation of the L5 lane's param inference
//! (which had vt 15/16 swapped: byte-truth vt 15 "nerdy male" =
//! sv_PERS_MILKTOAST = row 17, vt 16 "alien" = sv_PERS_MARTIAN =
//! row 10). Lives here because only this crate sees both tables
//! (hwh-assets is dependency-free).

mod common;

use common::repo_root;
use hwh_assets::Assets;

fn pers_to_personality_name(p: &str) -> String {
    let key = p
        .strip_prefix("sv_PERS_")
        .unwrap_or(p)
        .to_ascii_lowercase();
    match key.as_str() {
        "female" => "Female".into(),
        "male" => "Male".into(),
        "largemale" => "Large Male".into(),
        "mellowfem" => "Mellow Female".into(),
        "mellowmale" => "Mellow Male".into(),
        "giantmale" => "Giant Male".into(),
        "fastfred" => "Fast Fred".into(),
        "oldwoman" => "Old Woman".into(),
        "nerd" => "Nerd".into(),
        "child" => "Child".into(),
        "milktoast" => "Milktoast".into(),
        "martian" => "Martian".into(),
        "robotoid" => "Robotoid".into(),
        "choirboy" => "Choir Boy".into(),
        "tipsy" => "Tipsy".into(),
        "thefly" => "The Fly".into(),
        "munchkin" => "Munchkin".into(),
        other => other.into(),
    }
}

#[test]
fn vox_personality_rows_match_the_constant_names() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let voices = hwh_assets::tables::voices(&rf).expect("VOX decodes");
    assert_eq!(voices.len(), 26);
    for v in &voices {
        let vt = (v.id + 1) as u8;
        let row = usize::from(hwh_tts::voice::vox_personality(vt).unwrap());
        let want = pers_to_personality_name(&v.pers);
        let got = hwh_tts::voice::PERSONALITIES[row].name;
        assert_eq!(
            got, want,
            "vt {vt} (VOX {}): constant {} → row {row}",
            v.id, v.pers
        );
    }
}

/// THE VOX RATE BRIDGE (round 109): `VOX_RATE_PERCENT` is the decoded w1
/// of every VOX record — this gate re-decodes MAIN.RF so the const can
/// never drift from the bytes.
#[test]
fn vox_rate_percent_matches_the_vox_words() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let voices = hwh_assets::tables::voices(&rf).expect("VOX decodes");
    assert_eq!(voices.len(), 26);
    for v in &voices {
        let vt = (v.id + 1) as u8;
        assert_eq!(
            hwh_tts::voice::VOX_RATE_PERCENT[usize::from(vt) - 1],
            v.params[1],
            "vt {vt} (VOX {}, {:?}): rate word",
            v.id,
            v.name
        );
    }
}

/// THE VOX PITCH BRIDGE (round 114): `VOX_PITCH` is the decoded w3 of
/// every VOX record — same gate shape as the rate bridge.
#[test]
fn vox_pitch_words_match_the_vox_records() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let voices = hwh_assets::tables::voices(&rf).expect("VOX decodes");
    assert_eq!(voices.len(), 26);
    for v in &voices {
        let vt = (v.id + 1) as u8;
        assert_eq!(
            hwh_tts::voice::VOX_PITCH[usize::from(vt) - 1],
            v.params[3],
            "vt {vt} (VOX {}, {:?}): pitch word",
            v.id,
            v.name
        );
    }
}

#[test]
fn the_demo_cast_binds_the_law() {
    // The corpus pins: vt 1..=26, no zeros (demo Baby = 26), and the
    // demo's own rows under the 1-based law.
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let voices = hwh_assets::tables::voices(&rf).expect("VOX");
    let name = |vt: u8| -> &str {
        hwh_editor::voice::vox_name(vt, &voices).unwrap_or("?")
    };
    assert_eq!(name(2), "female 2", "the Narrator's demo vt");
    assert_eq!(name(8), "husky male", "Gus's demo vt");
    assert_eq!(name(11), "quivering", "Lilly's demo vt");
    assert_eq!(name(5), "male", "Matt's demo vt");
    assert_eq!(name(7), "mellow male", "Gary's demo vt");
    assert_eq!(name(26), "weird 4", "Baby's demo vt (the domain's top)");
    assert_eq!(hwh_editor::voice::vox_name(0, &voices), None, "vt 0 is outside the table");
}

#[test]
fn the_char_role_word_binds_the_role_table() {
    // Round 42: the `Char:` block's LAST word is the ROLE id (the old
    // "costume" name was wrong) — pinned through the corpus's own plays:
    // jjfood/hippie Larry = 11 = "slacker" (the round-8 golden UI pin),
    // Tiffanie = 15 "whiz kid", JJ = 3 "class clown".
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let roles = hwh_assets::tables::roles(&rf).expect("ROLE decodes");
    let role_name = |id: u16| -> String {
        roles
            .iter()
            .find(|r| r.id == id)
            .map(|r| r.singular.clone())
            .unwrap_or_default()
    };
    let read = |path: &str| -> Vec<(String, i32)> {
        let bytes = std::fs::read(root.join(path)).expect(path);
        let play = hwh_hhi::Play::parse(&bytes).expect("parse");
        play.characters()
            .map(|c| (c.name.clone(), c.role))
            .collect()
    };
    let jjfood = read("example hhi/jjfood.hhi");
    let larry = jjfood.iter().find(|(n, _)| n == "Larry").unwrap();
    assert_eq!(larry.1, 11);
    assert_eq!(role_name(11), "slacker", "the round-8 golden pin, data-bound");
    let tiffanie = jjfood.iter().find(|(n, _)| n == "Tiffanie").unwrap();
    assert_eq!(tiffanie.1, 15);
    assert_eq!(role_name(15), "whiz kid");
    let jj = jjfood.iter().find(|(n, _)| n == "JJ").unwrap();
    assert_eq!(jj.1, 3);
    assert_eq!(role_name(3), "class clown");
    // the demo's Gus = student
    let demo = read("demo.hhi");
    let gus = demo.iter().find(|(n, _)| n == "Gus").unwrap();
    assert_eq!(gus.1, 9);
    assert_eq!(role_name(9), "student");
}
