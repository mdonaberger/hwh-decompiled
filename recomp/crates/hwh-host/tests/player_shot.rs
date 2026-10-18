//! Shot-op restage law (ticket: demo MATT/LILLY mis-cast at bath tick 1200).
//!
//! The op-18 shot record's placement list is the COMPLETE onstage cast:
//! every actor it does not list goes offstage. VM-proven on the demo
//! capture — each of the 8 demo shots stages exactly one character and the
//! VM shows exactly that character (bath tick 1200: ONLY Lilly; before the
//! restage port the tick-315 living shot's Gary stayed visible and
//! occluded her, z=7 over z=4). Engine validator strings tie the record's
//! position count to the onstage set: "No. positions does not match no.
//! onstage chartacters" [sic] and "More active characters than the stage
//! can handle." (MAIN16.DLL; applier FUN_1158_24f1, main16_raw.c:29506).
//! The demo school window confirms the complementary side: shot 9 stages
//! Gary alone, Matt is put back ON by an explicit move op, and the play
//! ends with explicit visibility-0 ops — no restage to undo there.
//!
//! bioclass byte-identity: its single shot fires at tick 0 while every
//! actor is still offstage, so the restage is inert there (golden gate
//! diff exit 0, 1689 pairs).

use hwh_assets::{palette, ResourceLibrary};
use hwh_host::player::{Player, StageActor};
use hwh_logic::dispatch::HostDispatch;

// The fork load takes seconds; share one instance for the test process.
static SHARED_LIB: std::sync::LazyLock<ResourceLibrary> = std::sync::LazyLock::new(|| {
    ResourceLibrary::load_dir(
        &std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .unwrap()
            .join("iso_extract"),
    )
    .expect("load forks")
});

fn player_with_demo_pair() -> Player<'static> {
    let pal = palette::realize(&SHARED_LIB.clut999().expect("clut 999"));
    let mut p = Player::new(&SHARED_LIB, pal);
    // Demo slots 6 (Gary, ACTR 16) and 2 (Lilly, ACTR 12), both onstage —
    // the state after the living-room shot has fired.
    for (char_id, body) in [(6, 16), (2, 12)] {
        p.actors.push(StageActor {
            char_id,
            body,
            x: 57,
            y: 42,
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
    }
    p
}

#[test]
fn shot_restages_the_stage_to_its_records() {
    let mut p = player_with_demo_pair();
    // Demo shot 2 (bath): `<<18 11 1 2 122 37 2 3 4>>` — Lilly only.
    p.shot(&[11, 1, 2, 122, 37, 2, 3, 4]);
    let gary = p.actors.iter().find(|a| a.char_id == 6).unwrap();
    let lilly = p.actors.iter().find(|a| a.char_id == 2).unwrap();
    assert!(
        !gary.visible,
        "the record's cast is complete: Gary (staged by the living shot) must go offstage"
    );
    assert!(lilly.visible, "the staged slot stays on");
    assert_eq!((lilly.x, lilly.y), (122, 37), "record placement applied");
}

#[test]
fn stage_clear_shot_rests_the_whole_cast() {
    let mut p = player_with_demo_pair();
    // Demo shot 8: `<<18 68 0>>` — zero placements, SCNE 92 does not
    // exist: the stage clears with the backdrop (VM black 3135..3227).
    p.shot(&[68, 0]);
    assert!(
        p.actors.iter().all(|a| !a.visible),
        "zero placements rest nobody: the whole cast goes offstage"
    );
    assert!(p.bg_id.is_none(), "68 clears the stage as before");
}

#[test]
fn move_puts_a_restaged_actor_back_on_stage() {
    let mut p = player_with_demo_pair();
    // Bath shot hides Gary; the school window's law says an explicit move
    // op puts an actor back on (Matt walks on after shot 9 stages Gary).
    p.shot(&[11, 1, 2, 122, 37, 2, 3, 4]);
    assert!(!p.actors.iter().find(|a| a.char_id == 6).unwrap().visible);
    p.move_to(6, 116, 59);
    let gary = p.actors.iter().find(|a| a.char_id == 6).unwrap();
    assert!(gary.visible, "op-3 move is the complementary on-stage op");
    assert_eq!((gary.x, gary.y), (116, 59));
}
