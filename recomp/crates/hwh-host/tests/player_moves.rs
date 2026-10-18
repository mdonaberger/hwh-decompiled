//! Player-level movement tests (ticket 015 re-scope, criterion 5): the
//! shipped HostDispatch path — op-15 animate (snap delta) and op-3 move_to
//! (absolute, view-y from bottom) — driven against the real resource fork.

use hwh_assets::{palette, ResourceLibrary};
use hwh_host::player::{Player, StageActor};
use hwh_logic::dispatch::HostDispatch;

fn repo_root() -> std::path::PathBuf {
    std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("../../..")
        .canonicalize()
        .unwrap()
}

fn player_with_gus() -> Player<'static> {
    // Leak the library: the fork load takes seconds and the test process
    // exits after — standard single-load pattern for these tests.
    let lib: &'static ResourceLibrary = Box::leak(Box::new(
        ResourceLibrary::load_dir(&repo_root().join("iso_extract")).expect("load forks"),
    ));
    let pal = palette::realize(&lib.clut999().expect("clut 999"));
    let mut p = Player::new(lib, pal);
    // Gus (char 1, body 11) mid-stage; y in screen coords (top-down).
    p.actors.push(StageActor {
        char_id: 1,
        body: 11,
        x: 139,
        y: 86,
        ring_seq: 0,
        visible: true,
        pose: 1,
        shot_pose: 1,
        mood: 0,
        speaking: false,
        has_spoken: false,
        first_para: false,
        talk_family: None,
        op_frame: None,
        facing: None,
        facing_at: 0,
        facing_applied: None,
        mirror_init: true,
        mouth: None,
        mouth_v20: 0,
        mouth_class: None,
        mouth_fam: None,
        facing_record: None,
        action: None,
        action_cel: None,
        pending_acts: Vec::new(),
        slot_pose: None,
        mouth_flip: false,
        pose_family: None,
        staged_stack: false,
    });
    p
}

#[test]
fn op15_snap_then_op3_anchor_lands_on_endpoint() {
    let mut p = player_with_gus();
    // The bioclass classroom is bg Im08 600 (height 250).
    p.set_bg_id(600);
    assert_eq!(p.bg.as_ref().unwrap().height, 250);

    p.animate(1, -88, 50, 1);
    assert_eq!(
        (p.actors[0].x, p.actors[0].y),
        (139 - 88, 86 - 50),
        "op-15 applies its delta in one tick (view coords, screen-down dy subtracts)"
    );

    p.move_to(1, 51, 36);
    assert_eq!(
        (p.actors[0].x, p.actors[0].y),
        (51, 36),
        "op-3 stores its view target AS-IS (x from left, y from bottom)"
    );

    // The shipped log path records both calls with exact fields.
    let log: Vec<&str> = p.events.iter().map(|(_, e)| e.as_str()).collect();
    assert!(log.contains(&"animate 1 -88 50 1"), "log: {log:?}");
    assert!(log.contains(&"move 1 51 36"), "log: {log:?}");
}

#[test]
fn animate_without_bg_still_moves() {
    let mut p = player_with_gus();
    p.animate(1, -88, 50, 1);
    assert_eq!((p.actors[0].x, p.actors[0].y), (51, 36));
}

#[test]
fn tick_step_pads_mix_and_fires_queue() {
    let mut p = player_with_gus();
    let t0 = p.mix.len();
    p.step();
    p.step();
    assert_eq!(p.tick, 2);
    assert_eq!(p.mix.len(), t0 + 2 * 735, "SAMPLES_PER_TICK padding");
}
