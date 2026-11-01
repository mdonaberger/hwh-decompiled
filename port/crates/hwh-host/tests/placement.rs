//! Placement law tests (ticket 006): op-18 record decode (6-field + short
//! form), op-3 absolute move, op-15 walk start, raw signed stage pixels
//! (negatives = offstage, legal), and the [VERIFY]-grade scene→cel /
//! stage→window laws with their frame-verified anchors.
//!
//! law: HHI_FORMAT.md §4 (serializer-verified table, MAIN16.DLL 0x5561d),
//! field order re-keyed per readout 002 (z/pose/mood; op-15 absolute
//! start + pose); coordinate space note (raw signed pixels, no scaling).

mod common;

use hwh_hhi::Play;
use hwh_host::{
    absolute_move_of, decode_shot, scene_backdrop_cel, shot_of, stage_to_window, walk_start_of,
    STAGE_ORIGIN,
};

fn args(fields: &[&str]) -> Vec<String> {
    fields.iter().map(|s| s.to_string()).collect()
}

fn cmd(op: u8, fields: &[&str]) -> hwh_hhi::Command {
    hwh_hhi::Command {
        op,
        args: args(fields),
        raw: Vec::new(),
    }
}

#[test]
fn demo_first_op18_decodes_through_the_real_parser() {
    // The demo anchor: HHI_FORMAT.md:144 worked example IS demo.hhi's first
    // command — asserted through the real hwh-hhi parse surface.
    let root = common::repo_root();
    let bytes = std::fs::read(root.join("demo.hhi")).expect("read demo.hhi");
    let play = Play::parse(&bytes).expect("parse demo.hhi");
    let cmd = play
        .chunks()
        .flat_map(|c| c.commands())
        .find(|c| c.op == 18)
        .expect("demo.hhi has an op-18");
    let shot = shot_of(cmd).expect("decode");
    assert_eq!(shot.scene_id, 14);
    assert_eq!(shot.actors.len(), 1);
    let a = shot.actors[0];
    // Readout-002 re-key: fields 4/5/6 are z/pose/mood (the doc's former
    // `pose mood` names mis-selected every pose). Demo record
    // `6 57 42 1 3 7`: z 1, pose 3 (the phone entry → 16402), mood 7.
    assert_eq!(
        (a.slot, a.x, a.y, a.z, a.pose, a.mood),
        (6, 57, 42, 1, 3, 7)
    );
}

#[test]
fn op18_short_form_and_multi_actor_records() {
    // Short form (demo + 005 corpus: `<< 18 68 0 >>`): scene 68, none staged.
    let shot = decode_shot(&args(&["68", "0"])).expect("short form decodes");
    assert_eq!(shot.scene_id, 68);
    assert!(shot.actors.is_empty());

    // bioclass.hhi opens with THREE records including an offstage negative:
    // `<< 18 36 3 10 50 8 1 0 1  6 -102 43 2 0 10  5 326 30 1 0 7 >>`.
    let shot = decode_shot(&args(&[
        "36", "3", //
        "10", "50", "8", "1", "0", "1", //
        "6", "-102", "43", "2", "0", "10", //
        "5", "326", "30", "1", "0", "7",
    ]))
    .expect("decode");
    assert_eq!(shot.scene_id, 36);
    assert_eq!(shot.actors.len(), 3);
    // Negative coords are preserved verbatim — offstage is authored data.
    assert_eq!(shot.actors[1].x, -102);
    assert_eq!(shot.actors[1].slot, 6);
    assert_eq!(shot.actors[2].x, 326); // beyond the 500 backdrop: legal
    // Re-keyed fields 4/5/6 (readout 002): z 1, pose 0, mood 7.
    assert_eq!(shot.actors[2].z, 1);
    assert_eq!(shot.actors[2].pose, 0);
    assert_eq!(shot.actors[2].mood, 7);
}

#[test]
fn op18_malformed_shapes_are_none_not_panics() {
    assert!(decode_shot(&[]).is_none());
    assert!(decode_shot(&args(&["14"])).is_none());
    // count disagrees with the record bytes
    assert!(decode_shot(&args(&["14", "1", "6", "57"])).is_none());
    // non-numeric field
    assert!(decode_shot(&args(&["14", "1", "six", "57", "42", "1", "3", "7"])).is_none());
    // wrong op
    assert!(shot_of(&cmd(3, &["14", "0"])).is_none());
}

#[test]
fn op3_absolute_move_decodes() {
    // demo.hhi: `<< 3 3 115 50 >>` — Matt moved to raw stage (115, 50).
    let m = absolute_move_of(&cmd(3, &["3", "115", "50"])).expect("decode");
    assert_eq!((m.slot, m.x, m.y), (3, 115, 50));
    let m = absolute_move_of(&cmd(3, &["5", "247", "9"])).expect("decode");
    assert_eq!((m.slot, m.x, m.y), (5, 247, 9));
    // Offstage negatives pass through (005: `<< 3 3 -72 69 >>`).
    let m = absolute_move_of(&cmd(3, &["3", "-72", "69"])).expect("decode");
    assert_eq!((m.slot, m.x, m.y), (3, -72, 69));
    assert!(absolute_move_of(&cmd(3, &["3", "115"])).is_none());
    assert!(absolute_move_of(&cmd(15, &["3", "115", "50", "0"])).is_none());
}

#[test]
fn op15_walk_start_with_pose_decodes() {
    // demo.hhi: `<< 15 3 237 54 0 >>` — ABSOLUTE walk start (237,54), the
    // glide's from-end, pose 0 (readout 002 §1/§2 re-key).
    let m = walk_start_of(&cmd(15, &["3", "237", "54", "0"])).expect("decode");
    assert_eq!((m.slot, m.x, m.y, m.pose), (3, 237, 54, 0));
    // bioclass: `<< 15 1 -88 50 1 >>` — negative (offstage) start, pose 1.
    let m = walk_start_of(&cmd(15, &["1", "-88", "50", "1"])).expect("decode");
    assert_eq!((m.slot, m.x, m.y, m.pose), (1, -88, 50, 1));
    assert!(walk_start_of(&cmd(15, &["1", "-88", "50"])).is_none());
    assert!(walk_start_of(&cmd(3, &["1", "-88", "50", "1"])).is_none());
}

#[test]
fn scene_backdrop_cel_frame_verified_anchors() {
    // [VERIFY] law (see placement.rs header): (sceneId + 24) × 10, pinned on
    // four demo shots against the golden VM captures — scene 14 → cel 380
    // (corner MAE 9.06), 11 → 350 (10.11), 12 → 360 (4.77), 20 → 440/441
    // (16.21), each the decisive best over all 500×250 SCENES* cels.
    assert_eq!(scene_backdrop_cel(14), 380);
    assert_eq!(scene_backdrop_cel(11), 350);
    assert_eq!(scene_backdrop_cel(12), 360);
    assert_eq!(scene_backdrop_cel(20), 440);
    // Scene 68 is the no-backdrop scene (title/blank form `<< 18 68 0 >>`);
    // its arithmetic result 920 does not exist in the corpus — the
    // dispatcher must special-case it (documented, not silently mapped).
    assert_eq!(scene_backdrop_cel(68), 920);
}

#[test]
fn stage_to_window_applies_the_named_verify_origin() {
    // The op-18 anchor at the measured origin: window (127, 63).
    assert_eq!(stage_to_window(57, 42), (STAGE_ORIGIN.0 + 57, STAGE_ORIGIN.1 + 42));
    // Offstage negatives pass through unclamped; clipping is the blit's job.
    assert_eq!(stage_to_window(-102, 43), (STAGE_ORIGIN.0 - 102, STAGE_ORIGIN.1 + 43));
}
