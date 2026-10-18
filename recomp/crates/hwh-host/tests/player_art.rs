//! Slice 33c/33e art-rule tests: `select_actor_art` + the pending state-op
//! mechanism against the real resource fork (the rule's family/mirror/
//! overlay choices are id-existence aware). Pixel source of truth:
//! /tmp/s38_art_timeline.json (TICKET-33c-1); driver mechanism: TICKET-33e-RE
//! (ops fire one caption segment late through armed pending slots).

use hwh_assets::{palette, ResourceLibrary};
use hwh_hhi::parse;
use hwh_logic::state_ops::{pose_list_family, StateOpKind};
use hwh_host::player::{cast_body, select_actor_art, Player, StageActor};
use hwh_logic::dispatch::HostDispatch;

fn repo_root() -> std::path::PathBuf {
    std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("../../..")
        .canonicalize()
        .unwrap()
}

/// One fork load per test binary (leaked; the process exits after).
fn lib() -> &'static ResourceLibrary {
    static LIB: std::sync::OnceLock<ResourceLibrary> = std::sync::OnceLock::new();
    LIB.get_or_init(|| {
        ResourceLibrary::load_dir(&repo_root().join("iso_extract")).expect("load forks")
    })
}

/// A golden-classroom actor: roster body, shot-record pose/mood, speech
/// flags as flags (the tests drive the speak lifecycle states directly).
fn kid(body: u32, shot_pose: i32) -> StageActor {
    StageActor {
        char_id: 0,
        body,
        x: 0,
        y: 0,
        ring_seq: 0,
        visible: true,
        pose: 1,
        shot_pose,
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
    }
}

fn art(a: &mut StageActor) -> (i16, Option<i16>) {
    select_actor_art(lib(), a, None, 0).expect("art resolves for golden-cast bodies")
}

fn page(text: &str, start: u64, end: u64) -> hwh_host::player::CaptionPage {
    hwh_host::player::CaptionPage { text: text.to_string(), start_tick: start, end_tick: end, flip_window: None }
}

#[test]
fn stella_listening_unmirrored_base_plus_head() {
    // The measured (20,0)->7 listening binding: the cel 20702, its face
    // baked (no head patch - the patch = the family-1 fallback path only).
    let mut s = kid(20, 1);
    assert_eq!(art(&mut s), (20702, None));
    assert!(!s.has_spoken, "listening: no latch");
}

#[test]
fn stella_speech_flips_mirror_family1_until_pose_op_fires() {
    // 33e: her speak span starts (op-7 focus analog) -> mirrored, family 1
    // (golden 20152+20154 through ~1671 — she sits on the neutral talk art
    // until `<< 4 10 2 >>` drains). No mood-latch: nothing latches here.
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut s = kid(20, 1);
    s.char_id = 10;
    p.actors.push(s);
    p.speak_pages(10, &[page("I hate to say I told you so, but....", 1537, 1633)]);
    assert!(p.actors[0].speaking && p.actors[0].has_spoken, "speak span starts the mirror clock");
    assert_eq!(p.actors[0].talk_family, None);
    assert_eq!(art(&mut p.actors[0]), (20152, Some(20154)));
    // her pose op fires at the seg12→13 boundary -> family 3, still mirrored
    p.schedule_state_op(1671, StateOpKind::Facing, 10, 2);
    while p.tick < 1671 {
        p.step();
    }
    assert_eq!(p.actors[0].talk_family, Some(3), "pose-list map (20, 2) -> 3");
    assert_eq!(art(&mut p.actors[0]), (20352, Some(20354)));
}

#[test]
fn stella_after_para_unmirrors_but_keeps_shot_family() {
    // FLIP-BACK (2026-10-12): FUN_1170_1b03 33045 (end-flag → 0563(token,0))
    // and teardown FUN_11a8_085d 35953 un-flip token+0x14 when the own
    // speech ends, while the has_spoken latch keeps the post-speech FAMILY
    // (shot_pose). The old 33e "keeps mirrored forever" verdict modeled
    // only the family channel — the facing channel does reset.
    let mut s = kid(20, 1);
    s.speaking = true;
    s.has_spoken = true;
    assert_eq!(art(&mut s), (20152, Some(20154)), "during own speech: mirrored");
    s.speaking = false; // speak_stop closes the facing window
    assert_eq!(art(&mut s), (20102, Some(20104)), "after speech: unmirrored, family still shot_pose");
    assert!(s.has_spoken, "family latch survives the flip-back");
}

#[test]
fn stella_flip_back_reflips_at_next_own_speech() {
    // End-to-end lifecycle: speak_pages mirrors, speak_stop un-mirrors
    // (has_spoken intact), the next own speak op re-mirrors — 0563 is
    // idempotent per speech start (1b03 33040: flips only when the getter
    // reads 0; 0563 itself no-ops when +0x14 already matches).
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut s = kid(20, 1);
    s.char_id = 10;
    p.actors.push(s);
    p.speak_pages(10, &[page("I hate to say I told you so, but....", 1537, 1633)]);
    assert_eq!(art(&mut p.actors[0]), (20152, Some(20154)));
    p.speak_stop(10);
    assert!(!p.actors[0].speaking && p.actors[0].has_spoken);
    assert_eq!(art(&mut p.actors[0]), (20102, Some(20104)), "flip-back at speech end");
    p.speak_pages(10, &[page("Gee, thanks for trying to make me feel better.", 1633, 1688)]);
    assert!(p.actors[0].speaking);
    assert_eq!(art(&mut p.actors[0]), (20152, Some(20154)), "re-mirrors at the next own speech");
}

#[test]
fn gary_listening_family1_mirrored_no_overlay() {
    let mut g = kid(16, 2);
    assert_eq!(art(&mut g), (16152, None), "verdict d: Gary is base-only");
}

#[test]
fn gary_pose_ops_fire_at_their_measured_boundaries() {
    // 33e-RE: `<< 4 6 1 >>`@988 drains at the seg7→8 boundary (~997) ->
    // 16252; `<< 2 6 4 >>`@1049 drains at his caption clear (~1061) ->
    // pointing 16352. Before the fires he draws listening family 1
    // (golden 16152 until ~1000); the mood value itself never drives art.
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut g = kid(16, 2);
    g.char_id = 6;
    p.actors.push(g);
    p.speak_pages(6, &[page("So Susan,", 969, 997), page("are you ready to cut up Mr. Froggie?", 997, 1061)]);
    assert_eq!(art(&mut p.actors[0]), (16652, None), "speech, no op fired yet: the measured (16,0)->6");
    p.schedule_state_op(997, StateOpKind::Facing, 6, 1);
    p.schedule_state_op(1061, StateOpKind::Mood, 6, 4);
    while p.tick < 997 {
        p.step();
    }
    assert_eq!(p.actors[0].talk_family, Some(2), "Facing payload 1 -> pose-list family 2");
    assert_eq!(art(&mut p.actors[0]), (16252, None));
    while p.tick < 1061 {
        p.step();
    }
    assert_eq!(p.actors[0].mood, 4, "op-2 fire records the mood");
    assert_eq!(p.actors[0].talk_family, Some(3), "Mood payload 4 -> pointing 16352");
    assert_eq!(art(&mut p.actors[0]), (16352, None));
    assert!(p.pending_state_ops.is_empty(), "armed slots fire once and clear");
}

#[test]
fn next_speak_span_resets_the_talk_family() {
    // Gary's pointing reverts at Susan's para start (golden 16252 from
    // ~1128): set_speak_state clears every talk_family; after speech he
    // draws the shot-record pose again.
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut g = kid(16, 2);
    g.char_id = 6;
    p.actors.push(g);
    p.speak_pages(6, &[page("So Susan,", 969, 997), page("are you ready to cut up Mr. Froggie?", 997, 1061)]);
    p.actors[0].talk_family = Some(3); // as if his pointing op fired at the clear
    p.speak_pages(5, &[page("Very funny Gary.", 1123, 1170)]);
    assert_eq!(p.actors[0].talk_family, None, "scene pose state resets per para");
    assert!(!p.actors[0].speaking && p.actors[0].has_spoken);
    assert_eq!(art(&mut p.actors[0]), (16252, None), "after speech: shot pose");
}

#[test]
fn susan_pose_ops_fire_and_revert_at_their_measured_boundaries() {
    // 33e-RE: `<< 2 5 3 >>`@1143 drains at seg9→10 (~1172) -> 15352;
    // `<< 4 5 2 >>`@1206 drains at seg10→11 (~1372) -> revert 15152. Before
    // the fires she draws 15152 (the 33c latch fired ~52 ticks early —
    // fixed by the op-driven rule).
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut u = kid(15, 1);
    u.char_id = 5;
    p.actors.push(u);
    p.speak_pages(
        5,
        &[
            page("Very funny Gary.", 1123, 1170),
            page("Not only do I think its wrong to kill these innocent animals just so I can get a real-live look at their insides,", 1172, 1369),
            page("I'm probably going to pass out or throw up before I make the first cut.", 1372, 1515),
        ],
    );
    assert_eq!(art(&mut p.actors[0]), (15452, None), "speech before her op fires: the measured (15,0)->4");
    p.schedule_state_op(1172, StateOpKind::Mood, 5, 3);
    p.schedule_state_op(1372, StateOpKind::Facing, 5, 2);
    while p.tick < 1172 {
        p.step();
    }
    assert_eq!(p.actors[0].talk_family, Some(3));
    assert_eq!(art(&mut p.actors[0]), (15352, None), "single sprite, no overlay");
    while p.tick < 1372 {
        p.step();
    }
    assert_eq!(p.actors[0].talk_family, Some(1), "Facing payload 2 -> pose-list family 1");
    assert_eq!(art(&mut p.actors[0]), (15152, None));
}

#[test]
fn pose_list_tables_are_the_measured_per_roster_maps() {
    // The observed payload->family pairs (TICKET-33e-RE bioclass/demo +
    // wave-20 jjfood); everything else is unobserved and maps to nothing.
    assert_eq!(pose_list_family(20, 2), Some(3), "Stella `<< 4 10 2 >>` -> 20352");
    assert_eq!(pose_list_family(15, 3), Some(3), "Susan `<< 2 5 3 >>` -> 15352");
    assert_eq!(pose_list_family(15, 2), Some(1), "Susan `<< 4 5 2 >>` -> 15152");
    assert_eq!(pose_list_family(16, 1), Some(2), "Gary `<< 4 6 1 >>` -> 16252");
    assert_eq!(
        pose_list_family(13, 1),
        Some(2),
        "Matt `<< 4 3 1 >>` -> 13252 turn-away (VM: M.52 ≈ 0.80-0.81 vs M.02 ≈ 0.30, school 3660-4830)"
    );
    // wave-20 jjfood roster (JJCelId sweep_c cel locks, REPORT.md §5):
    assert_eq!(pose_list_family(7, 3), Some(1), "Billie mood 3 @2151,2691 → 7140");
    assert_eq!(pose_list_family(7, 6), Some(3), "Billie mood 6 @1476,1551,1596,1821 → 7330");
    assert_eq!(pose_list_family(7, 9), Some(1), "Billie mood 9 @3126,3621,3831 → 7140");
    assert_eq!(pose_list_family(7, 12), Some(2), "Billie mood 12 @3981,4341,5166 → 7240");
    assert_eq!(pose_list_family(8, 5), Some(3), "J.J. mood 5 @1821,2511,3981 → 8354(M)/8304");
    assert_eq!(pose_list_family(10, 3), Some(2), "Lucille mood 3 @2151 → 10241 (n=1 STRONG-single)");
    assert_eq!(pose_list_family(8, 0), Some(1), "J.J. face 0 @2691,3126,4341 → 8104/8154(M)");
    assert_eq!(pose_list_family(8, 3), Some(3), "J.J. face 3 @1551,1596,2151,3831 → 8354(M)");
    assert_eq!(pose_list_family(10, 1), Some(2), "Lucille face 1 @2511..6066 ×10 → 10290(M)");
    assert_eq!(pose_list_family(7, 16), None, "tentative single stays OUT (n=1 weak)");
    assert_eq!(pose_list_family(7, 1), None, "no measured Billie payload-1 row");
    assert_eq!(pose_list_family(15, 0), Some(4), "(15,0): the measured listening binding (the gate -0.156)");
    assert_eq!(pose_list_family(12, 1), None, "other rosters: no measured list");
}

#[test]
fn susan_after_para_back_to_family1() {
    // The op-set talk_family = PERSISTENT (the selector consumes it
    // whenever set): 15352 holds past the para. The golden reverts at
    // ~1376 (the driver unknown, deliberately not modeled) - the known
    // honest divergence, documented since wave-20.
    let mut u = kid(15, 1);
    u.has_spoken = true;
    u.talk_family = Some(3);
    u.mood = 3; // never reset by any op — still must not drive art
    assert_eq!(art(&mut u), (15352, None));
}

#[test]
fn susan_second_para_ignores_the_previous_para_family() {
    // Later paras start clean: the speak-span reset clears the family the
    // previous para's ops set (golden 15152 through her later paras even
    // with her mood still 3).
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut u = kid(15, 1);
    u.char_id = 5;
    p.actors.push(u);
    p.speak_pages(5, &[page("Very funny Gary.", 1123, 1170)]);
    p.actors[0].talk_family = Some(3); // as if her op fired
    p.actors[0].mood = 3;
    p.speak_pages(5, &[page("Gee, thanks for trying to make me feel better.", 1537, 1633)]);
    assert_eq!(p.actors[0].talk_family, None, "reset at the new speak span");
    // Post-reset she falls to the measured initial binding (15,0)->4 =
    // 15452 (was the family-1 fallback before the map landed).
    assert_eq!(art(&mut p.actors[0]), (15452, None));
}

#[test]
fn op1_pose_never_drives_art() {
    // Verdict c: Gary's op-1 pose-5 leaves the drawn art untouched.
    let mut g = kid(16, 2);
    g.pose = 5;
    assert_eq!(art(&mut g), (16152, None));
}

#[test]
fn speak_lifecycle_matches_caption() {
    // The per-actor speaking flag mirrors the caption lifecycle: set on the
    // speak op's charId, others cleared on the next speak op, all cleared
    // on speak_stop.
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    p.actors.push(kid(15, 1));
    p.actors.push(kid(16, 2));
    p.actors[0].char_id = 5;
    p.actors[1].char_id = 6;

    p.speak_start(5, "Very funny Gary.");
    assert!(p.actors[0].speaking && p.actors[0].first_para);
    assert!(!p.actors[1].speaking);

    p.speak_start(6, "So Susan,");
    assert!(!p.actors[0].speaking, "next speak op clears the previous");
    assert!(p.actors[1].speaking && p.actors[1].first_para);

    p.speak_stop(6);
    assert!(p.actors.iter().all(|a| !a.speaking && !a.first_para));
    assert!(p.caption.is_none());
}

#[test]
fn cast_body_version_split() {
    // The cast→family law (FUN_1170_2010 decomp main16_raw.c:33278 + the
    // golden split): v110 plays resolve family = ACTR[base(9)+slot+1] by
    // SLOT — the name and the Char-line body_type are never consulted
    // (wave-35 CASTLAW; recomp/target/w34-cast/READOUT.md). v100 plays
    // carry the art body DIRECTLY in the Char-line castId column
    // (golden-verified 2026-10-13). Three classes:
    //
    // 1. canonical v110 names (demo — the name==slot coincidence class):
    let v110 = parse(&std::fs::read(repo_root().join("demo.hhi")).unwrap()).unwrap();
    let gus = v110.char_by_slot(1).unwrap();
    assert_eq!(gus.name, "Gus");
    assert_eq!(cast_body(v110.header.version(), gus, lib()), 11);
    let gary = v110.char_by_slot(6).unwrap();
    assert_eq!(cast_body(v110.header.version(), gary, lib()), 16);
    // Slot 0 = narrator: no stage sprite (ACTR 0 is the voice record).
    assert_eq!(cast_body(v110.header.version(), v110.char_by_slot(0).unwrap(), lib()), 0);
    // body_type is designer picker junk, not the family (Susan 6 vs 15).
    let susan = v110.char_by_slot(5).unwrap();
    assert_eq!(susan.body_type, 6);
    assert_eq!(cast_body(v110.header.version(), susan, lib()), 15);

    // 2. renamed v110 slots (005 — the divergent class; slot arithmetic
    //    must win over the missing roster names):
    let five = parse(&std::fs::read(repo_root().join("example hhi/005.hhi")).unwrap()).unwrap();
    assert_eq!(five.header.version(), 110);
    // slot 3 "Double O 5" → Matt 13 (body_type 19/Baby ignored — THE
    // wrong-art defect the name law produced).
    let dbl5 = five.char_by_slot(3).unwrap();
    assert_eq!(dbl5.name, "Double O 5");
    assert_eq!(dbl5.body_type, 19);
    assert_eq!(cast_body(five.header.version(), dbl5, lib()), 13);
    // slot 1 "Double O 4" → Gus 11 (body_type 16 ignored).
    let dbl4 = five.char_by_slot(1).unwrap();
    assert_eq!(dbl4.name, "Double O 4");
    assert_eq!(cast_body(five.header.version(), dbl4, lib()), 11);
    // slot 6 "John-Luke Pe air" → Gary 16; slot 12 "Dr X" → Ed 22.
    assert_eq!(
        cast_body(five.header.version(), five.char_by_slot(6).unwrap(), lib()),
        16
    );
    assert_eq!(
        cast_body(five.header.version(), five.char_by_slot(12).unwrap(), lib()),
        22
    );
    // Canonical keepers resolve identically (slot 9 "Baby" → 19 even
    // though its body_type 27 is beyond the roster).
    assert_eq!(
        cast_body(five.header.version(), five.char_by_slot(9).unwrap(), lib()),
        19
    );

    // 3. v100 cast-sheet bodies (philned/jjfood — castId IS the family;
    //    jjfood's names are all canonical and its numbers never move).
    let v100 =
        parse(&std::fs::read(repo_root().join("example hhi/philned.hhi")).unwrap()).unwrap();
    assert_eq!(v100.header.version(), 100);
    let phil = v100.char_by_slot(4).unwrap();
    assert_eq!(phil.name, "Phil");
    assert_eq!(phil.body_type, 17); // designer picker — NOT the family
    assert_eq!(cast_body(v100.header.version(), phil, lib()), 4); // sprite 4106
    let sid = v100.char_by_slot(2).unwrap();
    assert_eq!(cast_body(v100.header.version(), sid, lib()), 2);
    let ned = v100.chars.iter().find(|c| c.name == "Ned").unwrap();
    assert_eq!(cast_body(v100.header.version(), ned, lib()), 1);
    let jj = parse(&std::fs::read(repo_root().join("example hhi/jjfood.hhi")).unwrap()).unwrap();
    assert_eq!(jj.header.version(), 100);
    for slot in [7, 8, 10, 6, 3] {
        let c = jj.char_by_slot(slot).unwrap();
        assert_eq!(c.cast_id, slot as u32, "jjfood castId == slot");
        assert_eq!(
            cast_body(jj.header.version(), c, lib()),
            c.cast_id as u32,
            "jjfood slot {slot} keeps its cast-sheet body"
        );
    }
}
#[test]
fn jjfood_op_commit_pins_the_measured_frame() {
    // wave-20 frame law: a fired pose op on the jjfood roster (bodies 7/8)
    // pins the measured unmirrored cel frame (op_commit_frame); the silent
    // path draws it against the resolved family. Golden-exact checks:
    // 7140 @2151 (op-driven family-1 span) and 8104 @2691 ((8,0)->1).
    assert_eq!(art(&mut kid(7, 1)), (7102, None), "base law: no pin, frame 2");
    let pal = palette::realize(&lib().clut999().expect("clut 999"));
    let mut p = Player::new(lib(), pal);
    let mut b = kid(7, 1);
    b.char_id = 7;
    p.actors.push(b);
    p.schedule_state_op(1476, StateOpKind::Mood, 7, 6);
    while p.tick < 1476 {
        p.step();
    }
    assert_eq!(p.actors[0].talk_family, Some(3), "wave-20 map (7,6) -> 3");
    assert_eq!(p.actors[0].op_frame, Some(30), "commit pins measured f30");
    assert_eq!(art(&mut p.actors[0]), (7330, None), "silent: resolved family 3 (the fired op's), pinned frame 30");
    p.schedule_state_op(2151, StateOpKind::Mood, 7, 3);
    while p.tick < 2151 {
        p.step();
    }
    assert_eq!(p.actors[0].op_frame, Some(40), "family-1 commit keeps the (7,1) pin");
    assert_eq!(art(&mut p.actors[0]), (7140, None), "golden-exact 7140 @2151");
    let mut j = kid(8, 1);
    j.char_id = 8;
    p.actors.push(j);
    p.schedule_state_op(2691, StateOpKind::Facing, 8, 0);
    while p.tick < 2691 {
        p.step();
    }
    assert_eq!(p.actors[1].op_frame, Some(4), "(8,0) -> 1 pins the (8,1) f04 row");
    assert_eq!(art(&mut p.actors[1]), (8104, None), "golden-exact 8104 @2691");
    p.speak_pages(8, &[page("Got to go to my next assignment.", 4935, 5000)]);
    assert_eq!(p.actors[1].op_frame, None, "the speak span clears the pin with the family");
    assert_eq!(p.actors[1].talk_family, None);
    p.speak_stop(8);
    assert_eq!(art(&mut p.actors[1]), (8102, None), "post-speech: base 2/52 law restored");
}
