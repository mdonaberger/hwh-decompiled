//! SCNE gates (INTRO-LANE.md §4, 2026-11-07): the strict overlap-law
//! decoder consumes ALL 52 SCNE resources exactly (MAIN 1 + SCENES1 19 +
//! SCENES2 18 + SCENES3 14); the head census (ambience band 1511..1562,
//! field6 ∈ {0, 256}, field5 == field7 == 0); the id ↔ Im08-decade law
//! (every row's art decade present in its own file); the op-18 → row+24
//! name corroboration (bioclass 36 → "classroom", demo 14 → "living
//! room"); and the intro's own MAIN.RF 9 "nowhere" record.

mod common;
use hwh_assets::{scene, scene::SceneRecord, Assets};
use common::repo_root;

fn all_scenes(root: &std::path::Path) -> Vec<(String, i16, SceneRecord)> {
    let assets = Assets::open(root).expect("open asset store");
    let mut out = Vec::new();
    for stem in ["MAIN", "SCENES1", "SCENES2", "SCENES3"] {
        let rf = assets.rf(stem).unwrap_or_else(|e| panic!("open {}: {}", stem, e));
        for res in &rf.resources {
            if res.type_code != "SCNE" {
                continue;
            }
            let data = rf
                .data_of(res)
                .unwrap_or_else(|| panic!("{}#{}: no data", stem, res.id));
            let rec = scene::decode(&data)
                .unwrap_or_else(|e| panic!("{}#{} failed: {}", stem, res.id, e));
            out.push((stem.to_string(), res.id, rec));
        }
    }
    out
}

#[test]
fn all_52_scne_records_decode_exactly() {
    let recs = all_scenes(&repo_root());
    assert_eq!(recs.len(), 52, "corpus census: 1 + 19 + 18 + 14");
    let by_stem = |stem: &str| recs.iter().filter(|(s, _, _)| s == stem).count();
    assert_eq!(by_stem("MAIN"), 1);
    assert_eq!(by_stem("SCENES1"), 19);
    assert_eq!(by_stem("SCENES2"), 18);
    assert_eq!(by_stem("SCENES3"), 14);
    for (stem, rid, rec) in &recs {
        // Head f3 is the scene number, NOT an echo: SCENES1 resource 15
        // ("jungle") declares 30 — the corpus's only override. Its art
        // stays in the RESOURCE id decade (150..153): the seg-31 loader
        // (MAIN16 `10f0:0x4c1`) loads SCNE si and Im08 si×10..si×10+9
        // from the CALLER's si alone (`imul ax,si,0xa` at 0x4f2/0x504;
        // it reads NO SCNE words), so a scene-30 address (SCNE 30 /
        // cels 300..303) would load nothing — 30 is inert data, never
        // an address (its origin gloss — Hollywood-1 import number —
        // is carried, not byte-decided).
        if !(stem == "SCENES1" && *rid == 15) {
            assert_eq!(rec.id as i16, *rid, "{}#{}: scene number", stem, rid);
        } else {
            assert_eq!(rec.id, 30, "the jungle override");
        }
        if *rid != 9 {
            assert_eq!(rec.field5, 0, "{}#{}: field5", stem, rid);
            assert_eq!(rec.field7, 0, "{}#{}: field7", stem, rid);
        }
        let f6_ok = rec.field6 == 0 || rec.field6 == 256 || (*rid == 9 && rec.field6 == 1);
        assert!(f6_ok, "{}#{}: field6 = {}", stem, rid, rec.field6);

        assert!(!rec.name.is_empty(), "{}#{}: name", stem, rid);
        assert!(!rec.phrase.is_empty(), "{}#{}: phrase", stem, rid);
    }
}

#[test]
fn ambience_and_flag_census() {
    let recs = all_scenes(&repo_root());
    // Every SCENES row 11..62 carries an ambience snd id in 1511..1562;
    // the four special SCENES3 rows (63..66) carry 0 AND field6 0.
    for (stem, rid, rec) in &recs {
        if *rid == 9 {
            // MAIN's "nowhere": own band (ambience 5 — a DANGLING id:
            // MAIN.RF carries NO snd resources at all and the SCENES
            // files' snd ids start at 1510, so no snd 5 exists in the
            // corpus — the row is silent by the RF-DB census).
            continue;
        }
        if (11..=62).contains(rid) {
            assert!(
                (1511..=1562).contains(&rec.ambience_snd),
                "{}#{}: ambience {}",
                stem,
                rid,
                rec.ambience_snd
            );
            assert_eq!(rec.field6, 256, "{}#{}: row with a hotspot grid", stem, rid);
        } else {
            assert_eq!(rec.ambience_snd, 0, "{}#{}: special row", stem, rid);
            assert_eq!(rec.field6, 0, "{}#{}: special row flags", stem, rid);
        }
    }
    let special: Vec<&str> = recs
        .iter()
        .filter(|(_, rid, _)| (63..=66).contains(rid))
        .map(|(_, _, r)| r.name.as_str())
        .collect();
    assert_eq!(special, ["eye of the storm", "comic strip", "time tunnel", "silent movie"]);
}

#[test]
fn every_row_art_decade_lives_in_its_own_file() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let recs = all_scenes(&root);
    for (stem, rid, _rec) in &recs {
        if stem == "MAIN" {
            continue;
        }
        let rf = assets.rf(stem).unwrap();
        let decade = (rid * 10) as i32;
        let present: Vec<i32> = rf
            .resources
            .iter()
            .filter(|r| r.type_code == "Im08" && (r.id as i32) >= decade && (r.id as i32) < decade + 10)
            .map(|r| r.id as i32)
            .collect();
        // The backdrop cel (row×10) exists for EVERY scene row; the
        // dressing (+1) for all but the four special rows.
        assert!(
            present.contains(&decade),
            "{} row {}: backdrop cel {} absent ({:?})",
            stem,
            rid,
            decade,
            present
        );
        if !(63..=66).contains(rid) {
            assert!(
                present.contains(&(decade + 1)),
                "{} row {}: dressing cel {} absent ({:?})",
                stem,
                rid,
                decade + 1,
                present
            );
        }
    }
}

#[test]
fn op18_scene_id_maps_to_row_plus_24_by_name() {
    // The port's backdrop law (scene+24)×10 (hwh_host::placement) reads as
    // row = scene+24; the SCNE names corroborate the mapping on the
    // corpus's own plays: bioclass is a biology class (scene 36 → row 60
    // "classroom"), the demo's staged rows are bathroom / arcade / living
    // room / school locker (11→35, 12→36, 14→38, 20→44).
    let recs = all_scenes(&repo_root());
    let name_of = |row: i16| -> String {
        recs.iter()
            .find(|(_, rid, _)| *rid == row)
            .unwrap_or_else(|| panic!("row {} has no SCNE", row))
            .2
            .name
            .clone()
    };
    assert_eq!(name_of(36 + 24), "classroom", "bioclass scene 36");
    assert_eq!(name_of(11 + 24), "bathroom", "demo scene 11");
    assert_eq!(name_of(12 + 24), "arcade", "demo scene 12");
    assert_eq!(name_of(14 + 24), "living room", "demo scene 14");
    assert_eq!(name_of(20 + 24), "school locker", "demo scene 20");
    // Scenes 67/68 address rows 91/92 — deliberately absent (the
    // port's no-backdrop special cases), and rows 30..34 are the gap.
    assert!(recs.iter().all(|(_, rid, _)| !(30..=34).contains(rid)), "the 30..34 gap");
    assert!(recs.iter().all(|(_, rid, _)| *rid <= 66 || *rid == 9), "nothing at 67+");
}

#[test]
fn main_scene_9_is_nowhere() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let rf = assets.rf("MAIN").unwrap();
    let res = rf
        .resources
        .iter()
        .find(|r| r.type_code == "SCNE" && r.id == 9)
        .expect("MAIN SCNE 9");
    let data = rf.data_of(res).unwrap();
    let rec = scene::decode(&data).expect("decode");
    assert_eq!(rec.name, "nowhere");
    assert_eq!(rec.phrase, "nowhere");
    assert_eq!((rec.grid_w, rec.grid_h), (34, 28));
    assert_eq!(rec.ambience_snd, 5);
    assert_eq!(rec.tail, [0, 0, 0], "the static full-screen scene carries no geometry");
}

#[test]
fn the_overlap_law_rejects_a_standalone_len2() {
    // Mutating block1's trailing len2 word to a plausible standalone
    // prefix must fail the strict decode (the phrase block would
    // mis-size) — pinning that len2 genuinely lives inside block1.
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let rf = assets.rf("SCENES1").unwrap();
    let res = rf
        .resources
        .iter()
        .find(|r| r.type_code == "SCNE" && r.id == 13)
        .expect("SCENES1 SCNE 13 (kitchen)");
    let data = rf.data_of(res).unwrap();
    // len1 for "kitchen" = pad_even(8)+2 = 10; block1 spans [18, 28);
    // its last word [26, 28) is len2 = 18. Corrupt it.
    let mut broken = data.clone();
    broken[26] = 0x00;
    broken[27] = 0x14; // 20: a valid-looking standalone length
    assert!(scene::decode(&broken).is_err());
    assert!(scene::decode(&data).is_ok());
}
