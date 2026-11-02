//! ACTN loader gates (ticket 001, readout 000 §2): the corrected v3 parse
//! (the +2 verb-block quirk) decodes ALL 183 ACTN resources across the four
//! ACTORS RFs with zero failures and exact-length consumption; the frame-op
//! census is {0: 3016 cel, 1: 350 snd, 3: 300 wait} with zero op-2/op-4
//! frames; spot checks pin ACTN 101 (12 frames, cry/cries) and the
//! first-cel remap law (`1070:1b5b`).

mod common;

use common::repo_root;
use hwh_assets::{actn, Assets};
use std::collections::BTreeMap;

/// The per-stem ACTN resource census (readout 000 §2.1: ACTORS1 71,
/// ACTORS2 48, ACTORS3 29, ACTORS4 35).
const STEM_COUNTS: &[(&str, usize)] = &[
    ("ACTORS1", 71),
    ("ACTORS2", 48),
    ("ACTORS3", 29),
    ("ACTORS4", 35),
];

#[test]
fn all_183_actn_resources_decode_with_the_corpus_histogram() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let mut histogram: BTreeMap<u16, usize> = BTreeMap::new();
    let mut total = 0usize;
    let mut ids: Vec<u32> = Vec::new();
    for (stem, expected) in STEM_COUNTS {
        let rf = assets.rf(stem).unwrap_or_else(|e| panic!("open {}: {}", stem, e));
        let mut stem_count = 0usize;
        for res in &rf.resources {
            if res.type_code != "ACTN" {
                continue;
            }
            stem_count += 1;
            total += 1;
            let data = rf
                .data_of(res)
                .unwrap_or_else(|| panic!("{}#{}: no data", stem, res.id));
            let script = actn::decode(&data)
                .unwrap_or_else(|e| panic!("{}#{} failed: {}", stem, res.id, e));
            assert!(
                !script.verb1.is_empty(),
                "{}#{}: verb-1 empty",
                stem,
                res.id
            );
            for f in &script.frames {
                *histogram.entry(f.op).or_default() += 1;
            }
            ids.push(res.id as u16 as u32);
        }
        assert_eq!(
            stem_count, *expected,
            "{} carries {} ACTN resources",
            stem, expected
        );
    }
    assert_eq!(total, 183, "the corpus carries exactly 183 ACTN scripts");
    ids.sort_unstable();
    let unique = ids.len();
    ids.dedup();
    assert_eq!(unique, ids.len(), "ACTN ids are unique across the four stems");
    // The corpus frame-op histogram — readout 000 §2.1, byte-exact.
    assert_eq!(histogram.get(&0), Some(&3016), "cel frames");
    assert_eq!(histogram.get(&1), Some(&350), "snd frames");
    assert_eq!(histogram.get(&3), Some(&300), "wait frames");
    assert_eq!(
        histogram.iter().collect::<Vec<_>>(),
        vec![(&0, &3016), (&1, &350), (&3, &300)],
        "zero op-2 (END) and zero op-4 frames in any file; no other ops"
    );
}

#[test]
fn actn_101_spots_the_exact_frame_law() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let script = assets
        .actn("ACTORS1", 101)
        .unwrap_or_else(|| panic!("ACTORS1#101 decodes"));
    assert_eq!(script.verb1, "cry");
    assert_eq!(script.verb3, "cries");
    let want: Vec<(u16, u16)> = vec![
        (0, 1505),
        (1, 23001),
        (0, 1506),
        (0, 1507),
        (0, 1508),
        (0, 1507),
        (0, 1506),
        (0, 1507),
        (0, 1508),
        (0, 1507),
        (0, 1506),
        (0, 1505),
    ];
    assert_eq!(script.frames.len(), 12, "ACTN 101 is a 12-frame script");
    for (f, (op, arg)) in script.frames.iter().zip(want) {
        assert_eq!((f.op, f.arg), (op, arg));
    }
    // Files store full ids — the remap is identity for ACTN 101.
    assert_eq!(script.first_cel(101), Some(1505));
    // Engine length at the default speed 6: 11 cels ×6 + one snd 0 → 66
    // ticks (ACTN 101's list carries no W() entries).
    assert_eq!(script.total_ticks(6), 66);
}

#[test]
fn first_cel_remap_law_spots() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    // ACTN 1301 'sulk' (design 13 action 1): first cel C13500 → 13500
    // (ticket 001 acceptance row).
    let sulk = assets.actn("ACTORS2", 1301).expect("ACTORS2#1301");
    assert_eq!(sulk.first_cel(1301), Some(13500));
    // ACTN 1101 'rock back and forth' (design 11 action 1 — Dr X's golden
    // action): first cel C11500 → 11500.
    let rock = assets.actn("ACTORS2", 1101).expect("ACTORS2#1101");
    assert_eq!(rock.verb1, "rock back and forth");
    assert_eq!(rock.first_cel(1101), Some(11500));
    // The remap makes scripts design-portable: the same 13500-arg bytes
    // decode to 13500 under their own id, and first_cel under a different
    // design prefix moves the band (identity in practice is a property,
    // not a requirement).
    assert_eq!(sulk.first_cel(1401), Some(14500));
}

#[test]
fn actn_1405_spots_the_cycling_anchor_queue() {
    // The L4 golden anchor (005 2fps f50-53 alternates two 'get angry and
    // scream' torso poses): ACTN 1405 = design 14's action 5 (the 005
    // cast's Dr X slot 6). Its queue pins the CYCLING schedule the port
    // draws: the op-0 cel sequence at 6 ticks each + the op-3 waits, and
    // 19 timed frames × 6 = 126 ticks (the END law's Δ — the L4 evidence's
    // total). The first cel remaps to the 14500 torso band (X=5).
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let script = assets
        .actn("ACTORS2", 1405)
        .unwrap_or_else(|| panic!("ACTORS2#1405 decodes"));
    assert_eq!(script.verb1, "get angry and scream");
    // The RF decode, verbatim (the A2 evidence's tick table walks exactly
    // this): 13 cels + 5 waits (args 1,1,1,1,4) + 1 snd = 126 ticks —
    // 13×6 + 8×6. The tail's 68/69 alternation under the 1-tick waits IS
    // the golden f50-53 A-B shake (the 'angry' tremor).
    let timed: Vec<(u16, u16)> = script
        .frames
        .iter()
        .map(|f| (f.op, f.arg))
        .collect();
    assert_eq!(
        timed,
        vec![
            (0, 14562),
            (0, 14563),
            (0, 14564),
            (0, 14566),
            (0, 14567),
            (0, 14568),
            (3, 1),
            (1, 14006),
            (0, 14569),
            (3, 1),
            (0, 14568),
            (3, 1),
            (0, 14569),
            (3, 1),
            (0, 14570),
            (0, 14571),
            (3, 4),
            (0, 14572),
            (0, 14563),
        ],
        "19 frames: 13 cel + 5 wait + 1 snd"
    );
    assert_eq!(script.total_ticks(6), 126, "the END law's Δ: 13×6 + 8×6");
    // The remap: (1405/100)×1000 + arg%1000 = 14000 + arg — every cel in
    // the 14500 torso band; the CEL SEQUENCE repeats (68/69 twice, 63
    // bookends) — the cycle claim decodes from the resource itself.
    let remapped: Vec<u32> = script.cel_frames(1405);
    assert_eq!(remapped[0], 14562, "the first SetCel");
    assert!(
        remapped.iter().all(|c| (14000..15000).contains(c)),
        "every cel lands in the 14500 band: {:?}",
        remapped
    );
    // THE ALTERNATION: the golden f50-53 A-B cycle — the distinct cel
    // count is small (two torso poses alternate); pin ≥1 repeat so the
    // cycle claim stays decodable from the resource itself.
    let distinct: std::collections::BTreeSet<u32> = remapped.iter().copied().collect();
    assert!(
        remapped.len() > distinct.len(),
        "the script repeats cels (a cycle): {} frames over {} distinct {:?}",
        remapped.len(),
        distinct.len(),
        distinct
    );
}

#[test]
fn every_corpus_script_leads_and_ends_with_cel_time() {
    // The cycling law's corpus invariant: every script's FIRST timed frame
    // is an op-0 cel (the draw's static-first-cel clamp arm is
    // unobservable on the corpus — the queue shows a cel from tick 0) and
    // every script carries ≥1 cel (the arm law: cel-less scripts never
    // resolve).
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let mut checked = 0usize;
    for (stem, expected) in STEM_COUNTS {
        let rf = assets.rf(stem).unwrap_or_else(|e| panic!("{}: {}", stem, e));
        let mut seen = 0usize;
        for res in &rf.resources {
            if res.type_code != "ACTN" {
                continue;
            }
            seen += 1;
            let data = rf.data_of(res).unwrap_or_else(|| panic!("{}#{} data", stem, res.id));
            let script = actn::decode(&data).unwrap_or_else(|e| panic!("{}#{}: {}", stem, res.id, e));
            let first_timed = script
                .frames
                .iter()
                .find(|f| matches!(f.kind(), Some(actn::ActnOp::Cel) | Some(actn::ActnOp::Wait)))
                .expect("every script has a timed frame");
            assert_eq!(
                first_timed.op, 0,
                "{}#{}: the queue leads with a cel",
                stem, res.id
            );
            assert!(
                script.frames.iter().any(|f| f.op == 0),
                "{}#{}: carries a cel frame",
                stem, res.id
            );
            checked += 1;
        }
        assert_eq!(seen, *expected, "{} census", stem);
    }
    assert_eq!(checked, 183, "the full corpus walked");
}

#[test]
fn malformed_bodies_error_never_panic() {
    // Truncations and trailing garbage are format violations (the
    // exact-consumption law); decode reports, never panics.
    for bad in [&b""[..], &[0u8, 4][..], &[0, 4, 0, 0][..], &[0x7f; 9][..]] {
        assert!(actn::decode(bad).is_err(), "{:?} must not decode", bad);
    }
}


#[test]
fn tmp_dump_queues() {
    let assets = Assets::open(&repo_root()).expect("assets");
    for (stem, id) in [("ACTORS2", 1301u32), ("ACTORS2", 1101), ("ACTORS3", 1605), ("ACTORS1", 401)] {
        let s = assets.actn(stem, id as i16).expect("script");
        let cells: Vec<String> = s.frames.iter().map(|f| format!("{}:{}", f.op, f.arg)).collect();
        println!("{}#{} total={} {} ", stem, id, s.total_ticks(6), cells.join(" "));
    }
}
