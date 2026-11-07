//! The activity data-table gates (rounds 40-41): MAIN.RF's ROLE 27 /
//! HBBY 29 / MOOD 20 / VOX 26 decode exactly under the chained-block
//! law; the semantic pins (Larry's hobby gerund, the slacker role, the
//! VOX casting incl. the 1-BASED voiceType base law, the related-ids).

mod common;

use common::repo_root;
use hwh_assets::Assets;

fn tables() -> (
    Vec<hwh_assets::tables::RoleRecord>,
    Vec<hwh_assets::tables::HobbyRecord>,
    Vec<hwh_assets::tables::MoodRecord>,
    Vec<hwh_assets::tables::VoxVoice>,
) {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    (
        hwh_assets::tables::roles(&rf).expect("ROLE decodes"),
        hwh_assets::tables::hobbies(&rf).expect("HBBY decodes"),
        hwh_assets::tables::moods(&rf).expect("MOOD decodes"),
        hwh_assets::tables::voices(&rf).expect("VOX decodes"),
    )
}

#[test]
fn all_activity_tables_decode_exactly() {
    let (roles, hobbies, moods, voices) = tables();
    assert_eq!(roles.len(), 27, "ROLE census");
    assert_eq!(hobbies.len(), 29, "HBBY census");
    assert_eq!(moods.len(), 20, "MOOD census");
    assert_eq!(voices.len(), 26, "VOX census");
    assert_eq!(roles.first().unwrap().id, 1);
    assert_eq!(roles.last().unwrap().id, 27);
    assert_eq!(hobbies.first().unwrap().id, 1);
    assert_eq!(hobbies.last().unwrap().id, 29);
    assert_eq!(moods.first().unwrap().id, 1);
    assert_eq!(moods.last().unwrap().id, 20);
    assert_eq!(voices.first().unwrap().id, 0);
    assert_eq!(voices.last().unwrap().id, 25);
}

#[test]
fn role_and_hobby_word_forms_and_related_links() {
    let (roles, hobbies, _, _) = tables();
    let slacker = roles.iter().find(|r| r.id == 11).unwrap();
    assert_eq!(
        (
            slacker.singular.as_str(),
            slacker.plural.as_str(),
            slacker.gerund.as_str()
        ),
        ("slacker", "slackers", "slacking off"),
        "round 8's golden 'slacker' role = ROLE 11"
    );
    // the related-role links (the idea generator's pairings)
    assert_eq!(
        roles.iter().find(|r| r.id == 6).unwrap().related,
        12,
        "parent → class bully"
    );
    assert_eq!(
        roles.iter().find(|r| r.id == 26).unwrap().related,
        21,
        "teacher → prom queen"
    );
    let espresso = hobbies.iter().find(|h| h.id == 7).unwrap();
    assert_eq!(
        (espresso.singular.as_str(), espresso.gerund.as_str()),
        ("espresso drinker", "drinking espresso"),
        "Larry (ACTR 1, hobbyId 7) — round 8's metadata pin, now data-carried"
    );
    // the related-hobby links
    assert_eq!(hobbies.iter().find(|h| h.id == 2).unwrap().related, 12);
    assert_eq!(
        hobbies.iter().find(|h| h.id == 13).unwrap().related,
        4,
        "bungee jumping → martial arts"
    );
    assert_eq!(hobbies.iter().find(|h| h.id == 28).unwrap().related, 23);
}

#[test]
fn mood_names_are_the_expression_vocabulary() {
    let (_, _, moods, _) = tables();
    let names: Vec<&str> = moods.iter().map(|m| m.name.as_str()).collect();
    assert_eq!(
        names[..8].to_vec(),
        ["happy", "sad", "angry", "cool", "flirtatious", "shy", "embarrassed", "surprised"],
        "the mood list (EXPR's 1..20 index space)"
    );
    assert_eq!(names[17], "content");
    assert_eq!(names[19], "wistful");
    assert!(
        moods.iter().all(|m| m.tail == 0),
        "MOOD tails are 0 corpus-wide"
    );
}

#[test]
fn vox_is_the_voice_type_table() {
    let (_, _, _, voices) = tables();
    let by = |id: u16| voices.iter().find(|v| v.id == id).unwrap();
    // THE BASE LAW (round 41, corpus-pinned): a `Char:` voiceType is
    // 1-BASED over this table (vt spans 1..=26 across all plays, demo's
    // Baby carries vt 26, no zeros) — vt N = resource id N−1:
    //   Gus vt 8 → id 7 "husky male" (the chunky kid, LARGEMALE rate 150)
    //   Baby vt 26 → id 25 "weird 4" (Munchkin)
    //   Gary vt 7 → id 6 "mellow male" (round 40's comment misread the
    //   base — "husky male" is Gus's row — fixed here)
    assert_eq!(by(7).name, "husky male", "Gus's demo vt 8 → VOX 7");
    assert_eq!(by(7).pers, "sv_PERS_LARGEMALE");
    assert_eq!(by(25).name, "weird 4", "Baby's demo vt 26 → VOX 25");
    assert_eq!(by(6).name, "mellow male", "Gary's demo vt 7 → VOX 6");
    assert_eq!(by(10).name, "quivering", "Lilly's demo vt 11 → VOX 10");
    // the rate law: 100 natural, 150 large-male, 65 fast-talking
    assert_eq!(by(7).rate_percent(), 150);
    assert_eq!(by(9).name, "fast talking");
    assert_eq!(by(9).rate_percent(), 65);
    // the fallback-voice tails carry the Macintalk tags
    assert!(
        by(7).tail.windows(4).any(|w| w == b"mtk3"),
        "Macintalk fallback present"
    );
    // the sv_PERS_* constants bind the personality rows (round 41's
    // correction of hwh-tts::voice::VOX_PERSONALITY rows 15/16)
    assert_eq!(by(14).pers, "sv_PERS_MILKTOAST", "vt 15 'nerdy male'");
    assert_eq!(by(15).pers, "sv_PERS_MARTIAN", "vt 16 'alien'");
}

#[test]
fn hotspots_are_stage_rects_and_id_lists() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let spots = hwh_assets::tables::spots(&rf).expect("spot decodes");
    let lists = hwh_assets::tables::spot_lists(&rf).expect("spt# decodes");
    assert_eq!(spots.len(), 10, "MAIN spot census");
    assert_eq!(lists.len(), 2, "MAIN spt# census");
    // the stage-space tiling: left/right halves, top/bottom bands
    let by = |id: u16| spots.iter().find(|s| s.id == id).unwrap();
    assert_eq!(by(1).rect, [7, 10, 257, 510], "the left half");
    assert_eq!(by(4).rect, [257, 10, 500, 510], "the right half");
    assert_eq!(by(3).rect, [-20, -20, 500, 10], "the top band (negatives reach offstage)");
    assert_eq!(by(5).rect, [-20, 510, 500, 660], "the bottom band");
    // the degenerate placeholders
    assert_eq!(by(0).rect, [132, 260, 132, 260]);
    assert_eq!(by(9).rect, [100, 510, 100, 510]);
    // the id lists
    assert_eq!(lists[0].ids, vec![0, 1, 2, 3, 4, 5, 6, 7, 8, 9]);
    assert_eq!(lists[1].ids, vec![1, 2, 3, 4, 5, 7], "one surface's subset");
    // The SCENES RFs carry NO spot/spt# (the round-42 falsification of
    // round-40's field6 reading).
    for stem in ["SCENES1", "SCENES2", "SCENES3"] {
        let srf = assets.rf(stem).expect(stem);
        assert!(
            hwh_assets::tables::spots(&srf).unwrap().is_empty()
                && hwh_assets::tables::spot_lists(&srf).unwrap().is_empty(),
            "{stem} carries no hotspot resources"
        );
    }
}

#[test]
fn str_lists_decode_exactly_the_idea_banks() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let lists = hwh_assets::tables::str_lists(&rf).expect("STR# decodes");
    assert_eq!(lists.len(), 1108, "the STR# census");
    assert_eq!(lists.first().unwrap().id, 1010);
    assert_eq!(lists.last().unwrap().id, 5224);
    let empty = lists.iter().filter(|l| l.strings.is_empty()).count();
    assert_eq!(empty, 139, "the empty-list census (round 42)");
    // semantic spot pins: the setting-objects and plurals banks
    let by = |id: i16| lists.iter().find(|l| l.id == id).unwrap();
    assert_eq!(
        by(4493).strings[..6],
        ["sale sign", "dressing room", "credit card", "mannequin", "pair of boots", "rack of clothes"],
        "SETTINGObject 4493"
    );
    assert_eq!(
        by(5224).strings[..3],
        ["whistles", "telephones", "baseball mitts"],
        "the plurals bank"
    );
}

#[test]
fn snd_families_decode_exactly() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let fams = hwh_assets::tables::snd_families(&rf).expect("sndF decodes");
    assert_eq!(fams.len(), 14, "the family census (ids 0..13)");
    let by = |id: u16| fams.iter().find(|f| f.id == id).unwrap();
    assert_eq!(by(0).family, "Animals");
    assert_eq!(by(9).family, "Musical Themes");
    // spot pins: the first Animals entries and their snd ids
    let animals = &by(0).entries;
    assert_eq!(animals[0].0, "bluebird");
    assert_eq!(animals[0].1, 124, "the snd id (u32be)");
    let bells = &by(1).entries;
    assert_eq!(bells[0].0, "alarm clock");
    // Every entry's snd id lands in the SFX band (101..1465, the
    // shipped SOUND1..5 corpus) or the AMBIENCE band (1511..1566 — the
    // scene-ambience ids the SCNE records also carry; unshipped on this
    // CD, like round 37's other high bands) — except the ("", 0)
    // TERMINATOR entry (Animals' 59th).
    let animals_last = animals.last().unwrap();
    assert_eq!(animals_last.0, "", "the terminator entry's name");
    assert_eq!(animals_last.1, 0, "the terminator entry's id");
    for f in &fams {
        for (name, id) in &f.entries {
            if name.is_empty() && *id == 0 {
                continue; // the terminator
            }
            assert!(
                (101..=1465).contains(id) || (1511..=1566).contains(id),
                "{} / {:?}: snd id {} outside the SFX (101..1465) or ambience (1511..1566) bands",
                f.family,
                name,
                id
            );
        }
    }
}
