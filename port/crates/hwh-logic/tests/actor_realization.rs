//! Actor-realization gates (ticket 001, readout 000): the POSE-variant
//! resolver rows incl. the op-4 +50 arm, the speech-bound mouth driver's
//! per-tick table at the readout §4 discriminating ticks, and the op-15/op-3
//! walk-in glide + the lone-op-3 stepper. law: cel_resolution.rs
//! (POSE_VARIANTS), mouth.rs (the SVTTS-absent per-word law), state.rs
//! (WALK_SPEED/stepper_ticks/Glide — LAW #7, MAIN16 `1178:0624`),
//! dispatch.rs (the walk's surface + arm).

mod common;

use common::cmd;
use hwh_host::HeadlessHost;
use hwh_logic::{apply, walk_play, CelResolver, EngineState, EventLog, Glide, Timeline};

fn assets() -> hwh_assets::Assets {
    hwh_assets::Assets::open(&common::repo_root()).expect("assets")
}

// ---------------------------------------------------------------------------
// Resolver v1: the variant table + the +50 arm.
// ---------------------------------------------------------------------------

#[test]
fn resolver_variant_rows_and_the_plus50_arm() {
    let a = assets();
    let mut cels = CelResolver::new(&a);
    // The RF POSE rows (law 4, X = pose + 1 on all 88 rows): demo staged
    // rows (readout-002 re-key): scene-14/12 phone stagings (pose 3) →
    // 16402/13402; scene-20 Gary (pose 0) → 16102 (golden-fit 19.82 vs
    // 39.89 for the old parse's 16402 — readout 002 §2).
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 16, 3, false), Some(16402));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 3, false), Some(13402));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 16, 0, false), Some(16102));
    // The +50 arm appends 50 WITHOUT changing X (`1050:1fd7`, readout 002
    // §2): Matt walk-in (13,0,armed) → 13152; Gary op-4 6|2 (16,0,armed) →
    // 16152; Matt's mood rows carry the same arm (the walk materialization
    // marker never equals an op-4 facing): (13,1,armed) → 13252,
    // (13,2,armed) → 13352; the un-armed twins are the base cels.
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 0, true), Some(13152));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 16, 0, true), Some(16152));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 1, true), Some(13252));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 2, true), Some(13352));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 1, false), Some(13202));
    assert_eq!(hwh_logic::VARIANT_OR50, 50);
    // The 13152 row decodes through the live RF (84×234, anchor (70,18) →
    // offset (59,11) — window dest (244,82) from the op-3 endpoint
    // (115,50), the readout's measured position).
    let matt50 = cels.actor_cel(13, 0, true).expect("13152 decodes");
    assert_eq!((matt50.image.width, matt50.image.height), (84, 234));
    assert_eq!(matt50.offset, (59, 11));
    // The scene-20 Gary row decodes too.
    let gary = cels.actor_cel(16, 0, false).expect("16102 decodes");
    let _ = gary;
    // Lilly (readout-1653/000, law 4/5): design 12's POSE rows exist —
    // (12, 3, arm=false) resolves the plain 1:1 phone cel 12402 (the +50
    // twin 12452 golden-loses 33.06 vs 15.62; her demo rows never arm).
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 12, 3, false), Some(12402));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 12, 3, true), Some(12452));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 12, 0, false), Some(12102));
    let lilly = cels.actor_cel(12, 3, false).expect("12402 decodes");
    assert_eq!((lilly.image.width, lilly.image.height), (107, 222));
    assert_eq!(lilly.offset, (72 - 11, 21 - 7));
    // The honest-miss log no longer carries ANY design-12 row: her rows
    // left the miss list with the RF POSE table — which covers ALL 22
    // designs (scout-cast §2), so the other kid designs resolve too:
    // Gus 11, Susan 15, Stella 20 (the bioclass staged cast).
    assert!(!cels.misses.iter().any(|(d, _)| *d == 12));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 11, 0, false), Some(11102));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 15, 0, false), Some(15102));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 20, 0, false), Some(20102));
    assert!(cels.actor_cel(15, 0, false).is_some(), "15102 decodes");
    assert!(cels.actor_cel(11, 1, false).is_some(), "11202 decodes");
    assert!(cels.actor_cel(20, 0, false).is_some(), "20102 decodes");
    // Design 0 (an unresolved cast row) invents nothing.
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 0, 0, false), None);
    // THE FACE PIECE (scout-mouth-chrome §A.2/§A.3): face = base + 4, the
    // same base the body resolves — armed Gary (16, 0, armed) → 16154 (the
    // cover law's own cel, anchor (132,12) = the body's); his pose-3
    // phone staging → 16404; design 0 invents nothing.
    assert_eq!(hwh_logic::actor_face_id(&cels.cast, 16, 0, true), Some(16154));
    assert_eq!(hwh_logic::actor_face_id(&cels.cast, 16, 0, false), Some(16104));
    assert_eq!(hwh_logic::actor_face_id(&cels.cast, 16, 3, false), Some(16404));
    assert_eq!(hwh_logic::actor_face_id(&cels.cast, 13, 3, true), Some(13454));
    assert_eq!(hwh_logic::actor_face_id(&cels.cast, 0, 0, false), None);
    let face = cels.actor_face_cel(16, 0, true).expect("16154 decodes");
    assert_eq!((face.image.width, face.image.height), (58, 63));
    assert_eq!(face.offset, (132 - 11, 12 - 7));
}

#[test]
fn mouth_cel_resolves_inside_the_body_family() {
    let a = assets();
    let mut cels = CelResolver::new(&a);
    // OPEN = base + set×5 + 30 + shape 2 (asm 1050:21f5-2229). Set 0 = the
    // corpus default (unmapped mood); the base carries the +50 arm
    // (FUN_1050_1dfd), so an ARMED speaker draws the +50 mouth twins: Matt
    // 13182, Gary 16182 (both present in the RFs — readout 002 §2).
    assert_eq!(hwh_logic::mouth_cel_id(16400, 0, 2), 16432);
    assert_eq!(hwh_logic::mouth_cel_id(13400, 0, 2), 13432);
    assert_eq!(hwh_logic::mouth_cel_id(13150, 0, 2), 13182);
    assert_eq!(hwh_logic::mouth_cel_id(16150, 0, 2), 16182);
    // The set is the mood's EXPR w2 (law 9): Gary's scene-14 mood 7 →
    // set 2 → 16442 (14×15 @(187,69), RF-read) — his measured 13×13 P2
    // toggle box fits it (readout-1653/000 §4).
    assert_eq!(hwh_logic::mouth_set_of(&cels.cast, 16, 7), 2);
    let g = cels.actor_mouth_cel(16, 3, false, 7, 2).expect("16442 decodes");
    assert_eq!((g.image.width, g.image.height), (14, 15));
    assert_eq!(g.offset, (187 - 11, 69 - 7));
    // Matt pose 3 / mood 4 → set 0 → 13432 (anchor (101,68), RF-read).
    let m = cels.actor_mouth_cel(13, 3, false, 4, 2).expect("13432 decodes");
    assert_eq!(m.offset, (101 - 11, 68 - 7));
    let m50 = cels.actor_mouth_cel(13, 0, true, 18, 2).expect("13182 decodes");
    assert_eq!(hwh_logic::mouth_cel_id(13150, 1, 2), 13187, "Matt mood 18 set 1");
    let _ = m50;
    // Gary's P2 mouth dest from the staged body (57,42): (57,42) + origin
    // (70,21) + offset (176,62) = (303,125) — the readout-1653/000 §2
    // measured golden toggle box (304-316,125-137) region, exact to ±1.
    assert_eq!((57 + 70 + g.offset.0, 42 + 21 + g.offset.1), (303, 125));
}

// ---------------------------------------------------------------------------
// The EXPR overlay table (law 9, readout-1653/000 §4): eye ids, mouth sets,
// and the decoded RF anchors.
// ---------------------------------------------------------------------------

#[test]
fn expr_eye_ids_and_mouth_sets() {
    let a = assets();
    let cels = CelResolver::new(&a);
    let db = &cels.cast;
    // Eye = design×1000 + X×100 + 10 + w1(mood) — X = the resolved variant.
    // Lilly (X=4 pose 3): mood 1 → w1 0 → 12410; moods 4/14 → w1 7 → 12417.
    assert_eq!(hwh_logic::actor_eye_id(db, 12, 4, 1), Some(12410));
    assert_eq!(hwh_logic::actor_eye_id(db, 12, 4, 4), Some(12417));
    assert_eq!(hwh_logic::actor_eye_id(db, 12, 4, 14), Some(12417));
    // Gary cross-validation (his scene-14 staging pose 3 → X=4): mood 7 →
    // w1 9 → 16419, the independent golden fit (9.80 vs 13.44 NONE).
    assert_eq!(hwh_logic::actor_eye_id(db, 16, 4, 7), Some(16419));
    // The variant rides the staging: Lilly/Gary pose 3 → X4, Gary school
    // pose 0 → X1 (his scene-20 eye = 16413).
    assert_eq!(hwh_logic::pose_variant_x(db, 12, 3), Some(4));
    assert_eq!(hwh_logic::pose_variant_x(db, 16, 3), Some(4));
    assert_eq!(hwh_logic::pose_variant_x(db, 16, 0), Some(1));
    assert_eq!(hwh_logic::actor_eye_id(db, 16, 1, 2), Some(16113), "Gary school (pose 0 → X1) mood-2 eye");
    // The RF rows cover ALL 20 moods per design — the former demo-mood-only
    // table's "unmapped" moods now carry their REAL RF rows (law 9, RF
    // data, never invented): Lilly mood 7 → (9, 2), a row the demo walk
    // never exercises. Only a mood outside the id run invents nothing.
    assert_eq!(hwh_logic::expr_overlay_of(db, 12, 7), Some((9, 2)), "RF EXPR 1207");
    assert_eq!(hwh_logic::expr_overlay_of(db, 12, 0), None, "mood 0 is outside the EXPR id run");
    // THE NEUTRAL DEFAULT (scout-h-face-gov §5): unmapped mood → w1=0 —
    // the neutral pair base+10, never None (jjfood #3/#5/#6/#10).
    assert_eq!(hwh_logic::actor_eye_id(db, 12, 4, 0), Some(12410));
    assert_eq!(hwh_logic::mouth_set_of(db, 12, 0), 0, "unmapped mood → corpus default set 0");
    assert_eq!(hwh_logic::mouth_set_of(db, 12, 7), 2, "RF EXPR 1207's w2");
    // Mouth sets: Lilly mood 4 → 0, 1 → 1, 14 → 2; Gary 7 → 2;
    // Matt 18 → 1.
    assert_eq!(hwh_logic::mouth_set_of(db, 12, 4), 0);
    assert_eq!(hwh_logic::mouth_set_of(db, 12, 1), 1);
    assert_eq!(hwh_logic::mouth_set_of(db, 12, 14), 2);
    assert_eq!(hwh_logic::mouth_set_of(db, 16, 7), 2);
    assert_eq!(hwh_logic::mouth_set_of(db, 13, 18), 1);
}

#[test]
fn lilly_overlay_cels_decode_at_their_own_anchors() {
    let a = assets();
    let mut cels = CelResolver::new(&a);
    // Eye overlays (RF anchors, law 3 dest): mood 1 → 12410 (20×16
    // @(117,31)), moods 4/14 → 12417 (23×14 @(115,33)).
    let e1 = cels.actor_eye_cel(12, 3, false, 1).expect("12410 decodes");
    assert_eq!((e1.image.width, e1.image.height), (20, 16));
    assert_eq!(e1.offset, (117 - 11, 31 - 7));
    let e4 = cels.actor_eye_cel(12, 3, false, 4).expect("12417 decodes");
    assert_eq!((e4.image.width, e4.image.height), (23, 14));
    assert_eq!(e4.offset, (115 - 11, 33 - 7));
    // Mouth sets (RF anchors): mood 4 set 0 open si=2 → 12432 (11×7
    // @(121,61)); mood 1 set 1 → 12437 (12×11 @(118,57)); mood 14 set 2 →
    // 12442 (9×9 @(120,60)).
    let m4 = cels.actor_mouth_cel(12, 3, false, 4, 2).expect("12432 decodes");
    assert_eq!((m4.image.width, m4.image.height), (11, 7));
    assert_eq!(m4.offset, (121 - 11, 61 - 7));
    let m1 = cels.actor_mouth_cel(12, 3, false, 1, 2).expect("12437 decodes");
    assert_eq!((m1.image.width, m1.image.height), (12, 11));
    assert_eq!(m1.offset, (118 - 11, 57 - 7));
    let m14 = cels.actor_mouth_cel(12, 3, false, 14, 2).expect("12442 decodes");
    assert_eq!((m14.image.width, m14.image.height), (9, 9));
    assert_eq!(m14.offset, (120 - 11, 60 - 7));
    // Gary's scene-14 mood-7 eye: 16419 (25×21 @(182,36)) — the golden-fit
    // cel (readout-1653/000 §4); Matt's mood-4 eye: 13417 (19×18 @(95,38)).
    let ge = cels.actor_eye_cel(16, 3, false, 7).expect("16419 decodes");
    assert_eq!((ge.image.width, ge.image.height), (25, 21));
    assert_eq!(ge.offset, (182 - 11, 36 - 7));
    let me = cels.actor_eye_cel(13, 3, false, 4).expect("13417 decodes");
    assert_eq!((me.image.width, me.image.height), (19, 18));
    assert_eq!(me.offset, (95 - 11, 38 - 7));
}

// ---------------------------------------------------------------------------
// The op-15/op-3 walk-in + the lone op-3 (LAW #7): the stepper glide,
// N = trunc(dist/speed) steps, one per tick, endpoint exact.
// ---------------------------------------------------------------------------

#[test]
fn walk_in_glides_from_the_absolute_start_to_the_landing() {
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut cels = CelResolver::new(&a);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 20,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 116,
            y: 59,
            z: 1,
            pose: 0,
            mood: 2,
        }],
    });
    // Demo P13 line at its arrival (readout 002 §1: 3675 − 60):
    // `<< 15 3 237 54 0 >><< 3 3 115 50 >>` — the op-15's (x,y) are the
    // ABSOLUTE start; the op-3 lands the glide.
    apply(&cmd(15, &[3, 237, 54, 0]), 3615, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    // The op-15 materializes Matt at the absolute start with its pose.
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (237, 54));
    assert_eq!(state.actors[&3].pose, 0);
    assert_eq!(state.glides.len(), 0, "no op-3 yet → no glide");
    apply(&cmd(3, &[3, 115, 50]), 3615, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3");
    // The stored position is the op-3 endpoint; the DRAWN position glides.
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (115, 50));
    assert_eq!(state.glides.len(), 1, "the op-15/op-3 pair armed one glide");
    let g: &Glide = &state.glides[0];
    // LAW #7 (MAIN16 `1178:0624`): N = trunc(dist/speed) — dist
    // √(122²+4²) = 122.07, speed 8 → N = 15. The demo crosscheck the
    // scout pinned (WALK_STEPPER_SPEC.md §6); the fitted WALK_TICKS=45
    // modeled the walk-in's +60 lead, not the step count.
    assert_eq!(
        (g.slot, g.from, g.to, g.start, g.ticks),
        (3, (237, 54), (115, 50), 3615, 15)
    );
    assert_eq!(hwh_logic::WALK_SPEED, 8, "the stepper speed 8 — per-actor variation is golden-session ground truth (CARRIED round 86)");
    assert_eq!(hwh_logic::stepper_ticks((237, 54), (115, 50)), 15);
    assert_eq!(
        hwh_logic::stepper_ticks((326, 30), (247, 9)),
        10,
        "Susan's corpus move (bioclass): dist √6682 ≈ 81.7 → N = 10"
    );
    // start / mid / end positions (the stepper's integer per-tick schedule,
    // C truncation — x_i = x0 + (x1−x0)·i/N), then hold; endpoint EXACT.
    assert_eq!(g.position_at(3615), (237, 54));
    assert_eq!(g.position_at(3622), (237 - 122 * 7 / 15, 54 - 4 * 7 / 15));
    assert_eq!(g.position_at(3629), (237 - 122 * 14 / 15, 54 - 4 * 14 / 15));
    assert_eq!(g.position_at(3630), (115, 50), "step N lands exactly on `to`");
    assert_eq!(g.position_at(3631), (115, 50), "hold past the end");
    // The walk materialization stores the UNSET facing marker, so the +50
    // arm is ON from materialization (readout 002 §2, `1050:1fd7`).
    assert_eq!(state.actors[&3].mat_facing, hwh_logic::WALK_MAT_FACING);
    assert!(state.actors[&3].armed());
    // the op-15 event carries the absolute start + pose
    assert!(events.iter().any(|e| matches!(
        e,
        hwh_logic::TimelineEvent::WalkStart { slot: 3, x: 237, y: 54, pose: 0, .. }
    )));
}

#[test]
fn lone_op3_arms_the_same_stepper_from_the_drawn_position() {
    // LAW #7's lone-op-3 arm (the owner's side-by-side: the original
    // TWEENS Susan's lone `<< 3 5 247 9 >>` — bioclass, from (326,30)):
    // the op-15 pair is gone, the glide runs from the actor's CURRENT
    // stage position over the SAME stepper count. dist √(79²+21²) ≈ 81.7
    // → N = 10 ticks.
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut cels = CelResolver::new(&a);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 36,
        actors: vec![hwh_host::Placement {
            slot: 5,
            x: 326,
            y: 30,
            z: 1,
            pose: 0,
            mood: 0,
        }],
    });
    apply(&cmd(3, &[5, 247, 9]), 2975, &mut state, &mut events, &mut cels, &mut host)
        .expect("lone op 3");
    let g: &Glide = &state.glides[0];
    assert_eq!(
        (g.slot, g.from, g.to, g.start, g.ticks),
        (5, (326, 30), (247, 9), 2975, 10),
        "the lone op-3 walks the stepper from the stored position"
    );
    // A SECOND op-3 while the glide is live re-arms from the DRAWN
    // position (the engine books the new move job from the thing's current
    // spot, not the previous target).
    apply(&cmd(3, &[5, 323, 26]), 2979, &mut state, &mut events, &mut cels, &mut host)
        .expect("chained op 3");
    let g2: &Glide = &state.glides[0];
    let expect_x = 326 - (326 - 247) * 4 / 10;
    let expect_y = 30 - (30 - 9) * 4 / 10;
    assert_eq!(g2.from, (expect_x as i16, expect_y as i16), "step i=4 of the live glide");
    assert_eq!(
        (g2.to, g2.start, g2.ticks),
        ((323, 26), 2979, 3),
        "the new job walks from the drawn spot: dist √(28²+4²) ≈ 28.3 → N = 3"
    );
}

#[test]
fn glide_starts_at_the_walk_line_arrival_not_the_op_stamp() {
    // Readout 002 §1 (sequential form — ticket 001): the op-15/op-3 pair
    // arms ONE glide starting at the walk line's ARRIVAL (the executor's
    // cursor; the v0 law keyed the start off the LUT window, which was
    // oracle stamping). Direct-apply form: the op-15's own stamp IS the
    // arrival.
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut cels = CelResolver::new(&a);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    apply(&cmd(15, &[3, 237, 54, 0]), 3614, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    apply(&cmd(3, &[3, 115, 50]), 3614, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3");
    assert_eq!(state.glides[0].start, 3614, "the glide starts at the walk line's arrival");
}

#[test]
fn op15_pairing_breaks_at_a_new_para_line_and_restage_clears_glides() {
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut cels = CelResolver::new(&a);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 20,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 116,
            y: 59,
            z: 1,
            pose: 0,
            mood: 2,
        }],
    });
    // Same-line pair (no op-7 between) = the glide (see the walk-in test).
    // A NEW PARA LINE breaks the pairing (readout §3.3: the walk-in is a
    // same-line pair): the op-7 clears the pending, and the later op-3 is
    // a LONE move — which under LAW #7 still arms the stepper, from the
    // actor's stored position (Matt stands at the op-15's (237,54)):
    // dist √(122²+4²) → N = 15.
    apply(&cmd(15, &[3, 237, 54, 0]), 10, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (237, 54));
    assert_eq!(state.glides.len(), 0, "no op-3 yet → no glide");
    apply(&cmd(7, &[6]), 10, &mut state, &mut events, &mut cels, &mut host).expect("op 7");
    assert!(state.pending_walk.is_none(), "a new para line breaks the pair");
    apply(&cmd(3, &[3, 115, 50]), 10, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3 after the break");
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (115, 50));
    assert_eq!(
        (state.glides[0].from, state.glides[0].to, state.glides[0].start, state.glides[0].ticks),
        ((237, 54), (115, 50), 10, 15),
        "the lone op-3 arms the stepper from the stored position (pairing still broken)"
    );
    // restage clears any armed movement (the engine's composite reset)
    apply(&cmd(15, &[3, 10, 0, 0]), 30, &mut state, &mut events, &mut cels, &mut host).expect("15");
    apply(&cmd(3, &[3, 50, 0]), 30, &mut state, &mut events, &mut cels, &mut host).expect("3");
    assert_eq!(state.glides.len(), 1);
    apply(&cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]), 40, &mut state, &mut events, &mut cels, &mut host)
        .expect("restage");
    assert!(state.glides.is_empty(), "restage clears glides");
    assert!(state.pending_walk.is_none());
    assert!(state.para_window.is_none(), "restage closes the line window");
}

// ---------------------------------------------------------------------------
// The mouth driver's per-tick table at the readout §4 discriminating ticks,
// measured on the RENDERED frames through the real walk (the golden §2.2
// method, port-side: px>40 in the mouth box vs the idle base).
// ---------------------------------------------------------------------------

/// The Gary P2 mouth box: the staged body (57,42) → window (245,77); the
/// mouth overlay dest (304,126) + cel 16432's 10×14 — probed with margin.
const MOUTH_BOX: (i32, i32, i32, i32) = (296, 118, 324, 146); // x0, y0, x1 excl, y1 excl

fn box_diff(base: &[u8], frame: &[u8]) -> usize {
    let (x0, y0, x1, y1) = MOUTH_BOX;
    let mut n = 0usize;
    for y in y0..y1 {
        for x in x0..x1 {
            let i = y as usize * 640 + x as usize;
            if (base[i] as i32 - frame[i] as i32).abs() > 40 {
                n += 1;
            }
        }
    }
    n
}

#[test]
fn mouth_table_at_the_discriminating_ticks() {
    let (_root, bytes) = {
        let root = common::repo_root();
        let bytes = std::fs::read(root.join("demo.hhi")).expect("demo.hhi");
        (root, bytes)
    };
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let mut cels = CelResolver::new(&a);
    // The speech surface: the golden 15-tick grid over Gary P2's window
    // (the demo's mouth-law window) plus the idle anchors around it.
    let surface: Vec<u16> = (300..=1035).step_by(15).collect();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            let tick = match p {
                hwh_logic::WalkProgress::Command { tick, .. }
                | hwh_logic::WalkProgress::Surface { tick, .. } => tick,
            };
            frames.insert(tick, frame.plane().to_vec());
        },
    )
    .expect("walk");
    for t in [300, 315, 885, 930, 945, 960, 975, 990, 1005, 1020, 1035] {
        assert!(frames.contains_key(&t), "surface frame at {t} missing");
    }

    // IDLE: the mouth box is pixel-stable across the whole narrator window
    // (golden: MAE 0.000, readout §2.2 — the mouth moves ONLY inside the
    // speech window; no op-7 → no arm). Under the wave-4 composite law the
    // box carries the face piece + the REST si0 closed-lips cel (base +
    // set×5 + 30, the reset law 1050:086b) — a constant cel at a constant
    // dest, so the stability law is unchanged (scout-mouth-chrome §A.2).
    for t in [315, 450, 585, 720, 795, 870] {
        assert_eq!(
            box_diff(&frames[&885], &frames[&t]),
            0,
            "idle tick {t} must not move the mouth box"
        );
    }

    // THE LAW TABLE (port): open on even word slots of the page-anchored
    // uniform split (7 words × 15 ticks). Golden §2.2 measured
    // o c o c o o c — the law diverges at 1005/1020, the audio-viseme gap
    // (CARRIED round 86: golden holds two consecutive OPEN slots,
    // which no uniform binary per-word law can produce; never fit ticks).
    // CLOSED slots draw the si0 closed-lips cel — the SAME cel the idle
    // rest shows (Gary unarmed here, so no +50 twins) — hence the closed
    // rows still diff 0 against the idle anchor; the OPEN rows' si2 viseme
    // cel differs and lights the box.
    // WAVE-7 BASE (scout-h-face-gov §5): the closed slots draw the
    // IN-WINDOW set's si0 (Gary mood 7 → set 2), which lawfully differs
    // from the set-0 REST cel — the diff base is the law-closed in-window
    // tick t1005 (the P3 pattern), not the idle anchor.
    let open = |t: u16| box_diff(&frames[&1005], &frames[&t]);
    assert!(open(930) > 0, "t930 OPEN draws the si2 viseme ink");
    assert_eq!(open(945), 0, "t945 CLOSED = the in-window si0 cel");
    assert!(open(960) > 0, "t960 OPEN");
    assert_eq!(open(975), 0, "t975 CLOSED");
    assert!(open(990) > 0, "t990 OPEN");
    assert_eq!(open(1005), 0, "t1005 law-CLOSED (golden OPEN2 — [VERIFY] #1)");
    assert!(open(1020) > 0, "t1020 law-OPEN (slot 6, golden CLOSED — [VERIFY] #1)");
    // Window ends are exclusive (the disarm law): the P2 arm evaluates
    // None at its end tick. (The 1035 frame is the scene-12 op-18's own
    // stamp — the post-command state overwrites it in this map, so the
    // pure law is asserted instead of the frame.)
    assert_eq!(
        hwh_logic::mouth_open_at(
            &hwh_logic::MouthArm::uniform(6, 930, 1035),
            1035
        ),
        None,
        "disarmed at window end"
    );
    // The body NEVER flips to +50 during speech: the body box outside the
    // mouth region stays identical to the idle base on every probed tick
    // (golden-falsified for 16452, readout §2.2 evidence §5). The wave-4
    // face piece + rest si0 band draw IDENTICALLY at the idle anchor and
    // every probed tick (same staging, same cels, same dests), so they
    // cancel in this diff — the assert stays the pure body-flip detector.
    for t in [930u16, 960, 990, 1005, 1020] {
        let (x0, y0, x1, y1) = (245, 77, 245 + 105, 77 + 221);
        let mut body_diff = 0usize;
        for y in y0..y1 {
            for x in x0..x1 {
                let in_mouth = x >= MOUTH_BOX.0 && x < MOUTH_BOX.2 && y >= MOUTH_BOX.1 && y < MOUTH_BOX.3;
                if in_mouth {
                    continue;
                }
                let i = y as usize * 640 + x as usize;
                if (frames[&885][i] as i32 - frames[&t][i] as i32).abs() > 40 {
                    body_diff += 1;
                }
            }
        }
        assert_eq!(body_diff, 0, "t{t}: no body flip outside the mouth box");
    }
}

#[test]
fn walk_in_tracks_the_golden_right_to_left_glide() {
    let (_root, bytes) = {
        let root = common::repo_root();
        let bytes = std::fs::read(root.join("demo.hhi")).expect("demo.hhi");
        (root, bytes)
    };
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    // The sequential construction (the reconciliation path — reconciliation.rs):
    // the REAL RF sound clock backs the per-op sound durations. The stale
    // fixture's `Timeline::new()` measured sounds 0 ticks, so the cursor never
    // reached the P13 law stamps (arrival 3614, glide [3614, 3659)) and the
    // glide's own probe surfaces never fired.
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(
        &common::repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    let mut cels = CelResolver::new(&a);
    // The school surface: a pre-onset anchor (3585), the golden glide grid
    // 3615-3660, and the hold/speech frames through P13.
    let surface: Vec<u16> = (3585..=3765).step_by(15).collect();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            let tick = match p {
                hwh_logic::WalkProgress::Command { tick, .. }
                | hwh_logic::WalkProgress::Surface { tick, .. } => tick,
            };
            frames.insert(tick, frame.plane().to_vec());
        },
    )
    .expect("walk");
    // The glide's own probe ticks are the STEPPER's schedule (LAW #7,
    // MAIN16 `1178:0624`): N = trunc(√(122²+4²)/8) = 15 steps from the
    // P13 arrival 3614 — start/mid/end probes 3614/3621/3629, one step
    // per tick, endpoint EXACT at 3629. (The former 45-tick fitted
    // WALK_TICKS window modeled the walk-in's +60 lead, not the step
    // count; the lead pacing lives in timeline::WALK_LEAD_TICKS.)
    for t in [3585u16, 3614, 3615, 3621, 3629, 3630, 3645, 3660, 3675, 3720, 3765] {
        assert!(frames.contains_key(&t), "school surface frame at {t} missing");
    }

    // New-ink vs the pre-onset anchor (3585 — Matt not yet materialized):
    // the walk-in's own law probes (readout 002 §4 discriminating ticks).
    let sw = 640usize;
    let new_ink_bbox = |f: &Vec<u8>| -> Option<(usize, usize)> {
        let (mut lo, mut hi) = (usize::MAX, 0usize);
        let mut count = 0usize;
        for y in 21..271 {
            for x in 70..570 {
                let i = y * sw + x;
                if (f[i] as i32 - frames[&3585][i] as i32).abs() > 40 {
                    count += 1;
                    lo = lo.min(x);
                    hi = hi.max(x);
                }
            }
        }
        (count > 40).then_some((lo, hi))
    };
    // NO Matt ink at 3585 (≤3614): the anchor frame's own diff is empty by
    // construction; the law is that 3615 is the FIRST ink tick.
    let b3615 = new_ink_bbox(&frames[&3615]).expect("glide ink onsets at 3615");
    let b3621 = new_ink_bbox(&frames[&3621]).expect("glide ink at 3621 (stepper step 7)");
    let b3629 = new_ink_bbox(&frames[&3629]).expect("glide ink at 3629 (stepper landing)");
    // Matt enters from the RIGHT moving LEFT: the 3615 ink lies entirely
    // right of the landing ink (golden bboxes 389-414 vs 248-301 — readout
    // 002 §4; the port's full-cel boxes overlap mid-glide, so the
    // monotone discriminator is the LEFT EDGE decreasing every step).
    assert!(
        b3615.0 > b3629.1,
        "3615 ink {b3615:?} must sit right of the 3629 landing ink {b3629:?}"
    );
    assert!(
        b3615.0 > b3621.0 && b3621.0 > b3629.0,
        "the stepper's left edge must decrease 3615→3621→3629: {b3615:?} {b3621:?} {b3629:?}"
    );
    // Static from the landing (3629 — step N is `to` EXACT): the frame
    // stops changing outside the P13 mouth box (the mouth opens at the
    // window start 3675 — the para-window law, unchanged; golden measured
    // (316,132) bbox → probed with margin) AND outside the EXPR eye rect:
    // the op-2 3|4 at the P13 arrival arms mood 4, whose w1 row is eye cel
    // 13467 (19×18, RF anchor (101,38)) — the ARMED +50 twin, riding the
    // same base as his 13152 body (law 9) — at the walk-in landing
    // (115,50) → window (275,102). A lawful overlay draw, not motion
    // (readout-1653/000 §4).
    let in_mouth = |x: usize, y: usize| (300..=340).contains(&x) && (118..=155).contains(&y);
    let in_eye = |x: usize, y: usize| (265..=298).contains(&x) && (98..=124).contains(&y);
    for t in [3675u16, 3690, 3720] {
        let mut diff = 0usize;
        for y in 21..271 {
            for x in 70..570 {
                if in_mouth(x, y) || in_eye(x, y) {
                    continue;
                }
                let i = y * sw + x;
                if (frames[&3629][i] as i32 - frames[&t][i] as i32).abs() > 40 {
                    diff += 1;
                }
            }
        }
        assert_eq!(
            diff, 0,
            "static from the 3629 landing (t{t} moved {diff}px outside the mouth/eye boxes)"
        );
    }
}

/// The school cel timeline (readout 002 §2/§4 — the acceptance probes),
/// through the real dispatch state machine at the law stamps:
/// Matt 13152 @3675 → 13252 @3945 → 13152 @4230 → 13352 @4665;
/// Gary 16102 @3675 → 16152 @3765 → 16102 @4095, absent 4605+.
#[test]
fn school_cel_timeline_at_the_discriminating_ticks() {
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut cels = CelResolver::new(&a);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    // The demo cast (scout-cast §5): slot 6 = Gary's ACTR design 16, slot
    // 3 = Matt's design 13 (the walk loads this from the play's Char rows;
    // the direct-apply form seeds the same table).
    state.cast.insert(6, 16);
    state.cast.insert(3, 13);
    let cast = cels.cast.clone();
    let body = |slot: i16, state: &EngineState| -> u32 {
        let act = &state.actors[&slot];
        hwh_logic::actor_body_id(&cast, act.design, act.resolved_pose(), act.armed())
            .unwrap_or_else(|| {
                panic!(
                    "cel unresolved for design {} pose {} armed {}",
                    act.design,
                    act.resolved_pose(),
                    act.armed()
                )
            })
    };
    // The scene-20 staging (re-keyed record: z 1, pose 0, mood 2).
    apply(
        &cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]),
        3240,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    )
    .expect("restage");
    assert_eq!((state.actors[&6].pose, state.actors[&6].mood, state.actors[&6].z), (0, 2, 1));
    assert_eq!(body(6, &state), 16102, "scene-20 Gary = pose 0 → 16102");

    // P13 @3615/3675: the walk-in + Matt's mood 4 (no re-select row).
    // (Direct-apply form of the real stream: each line begins with its
    // op-7, which re-arms the mood slots — apply's op-7 handler.)
    apply(&cmd(7, &[3]), 3615, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P13");
    apply(&cmd(15, &[3, 237, 54, 0]), 3615, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    apply(&cmd(3, &[3, 115, 50]), 3615, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3");
    apply(&cmd(19, &[3, 2]), 3675, &mut state, &mut events, &mut cels, &mut host).expect("op 19");
    apply(&cmd(2, &[3, 4]), 3675, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    assert_eq!(body(3, &state), 13152, "Matt walk-in: (3,0) + arm from materialization");

    // P14 @3765: Gary op-4 6|2 (arm ON) + mood 3 (no design-16 row).
    apply(&cmd(7, &[6]), 3705, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P14");
    apply(&cmd(4, &[6, 2]), 3765, &mut state, &mut events, &mut cels, &mut host).expect("op 4");
    apply(&cmd(2, &[6, 3]), 3765, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    assert_eq!(body(6, &state), 16152, "Gary +50 arm on facing 2");
    assert_eq!(body(3, &state), 13152, "Matt unchanged through P14");

    // P15 @3945: Matt mood 11 (→ X2) + op-4 3|1 — the walk marker keeps
    // the arm ON (no op-4 facing equals it).
    apply(&cmd(7, &[3]), 3885, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P15");
    apply(&cmd(2, &[3, 11]), 3945, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    apply(&cmd(4, &[3, 1]), 3945, &mut state, &mut events, &mut cels, &mut host).expect("op 4");
    assert_eq!(state.actors[&3].resolved_pose(), 1, "mood 11 re-selects X2");
    assert!(state.actors[&3].armed(), "the walk marker never equals an op-4 facing");
    assert_eq!(body(3, &state), 13252);

    // P16 @4095: Gary op-4 6|0 (arm OFF).
    apply(&cmd(7, &[6]), 4035, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P16");
    apply(&cmd(4, &[6, 0]), 4095, &mut state, &mut events, &mut cels, &mut host).expect("op 4");
    apply(&cmd(2, &[6, 6]), 4095, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    assert_eq!(body(6, &state), 16102);

    // P17 @4230: op-4 3|0 + FIRST op-2 3|18 wins over 3|1.
    apply(&cmd(7, &[3]), 4170, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P17");
    apply(&cmd(4, &[3, 0]), 4230, &mut state, &mut events, &mut cels, &mut host).expect("op 4");
    apply(&cmd(2, &[3, 18]), 4230, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    apply(&cmd(2, &[3, 1]), 4230, &mut state, &mut events, &mut cels, &mut host)
        .expect("dropped re-arm still applies cleanly");
    assert_eq!(state.actors[&3].mood, 18, "first op-2 per line wins");
    assert_eq!(body(3, &state), 13152);

    // P18 @4260: Gary mood 11 — NO design-16 re-select rows: pose stands.
    apply(&cmd(7, &[6]), 4200, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P18");
    apply(&cmd(2, &[6, 11]), 4260, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    assert_eq!(body(6, &state), 16102, "Gary's cel changes are arm-driven only");

    // P18 tail @4605: the para-tail op-16 hides Gary (readout 002 §1).
    apply(&cmd(16, &[6, 0]), 4605, &mut state, &mut events, &mut cels, &mut host).expect("op 16");
    assert!(!state.actors[&6].visible, "Gary exits at 4605");

    // P19 @4665 (the exit-gap fire, 4710 − 45): mood 16 first-wins (the
    // trailing op-2 3|3 dropped) + op-4 3|2 → still armed.
    apply(&cmd(7, &[3]), 4650, &mut state, &mut events, &mut cels, &mut host).expect("op 7 P19");
    apply(&cmd(2, &[3, 16]), 4665, &mut state, &mut events, &mut cels, &mut host).expect("op 2");
    apply(&cmd(4, &[3, 2]), 4665, &mut state, &mut events, &mut cels, &mut host).expect("op 4");
    apply(&cmd(2, &[3, 3]), 4665, &mut state, &mut events, &mut cels, &mut host)
        .expect("dropped re-arm still applies cleanly");
    assert_eq!(state.actors[&3].mood, 16, "first op-2 per line wins");
    assert_eq!(body(3, &state), 13352, "mood 16 → X3, armed");

    // P19 tail @4830: the para-tail op-16 hides Matt.
    apply(&cmd(16, &[3, 0]), 4830, &mut state, &mut events, &mut cels, &mut host).expect("op 16");
    assert!(!state.actors[&3].visible, "Matt exits at 4830");
}

// ---------------------------------------------------------------------------
// LILLY, scene 11 (readout-1653/000 — ticket 001): presence at the law
// dests, scene-12/14 absence, and the mouth windows P3/P5/P9/P11.
// ---------------------------------------------------------------------------

/// The stage-interior diff bbox between two planes through the REALIZED
/// PALETTE luma (the readout §6 method: BT.601 int luma, px > 60 — the
/// raw-index compare misses dark-ponytail-vs-curtain pixels the luma law
/// catches): `None` when fewer than `min_px` differ.
fn stage_diff_bbox_luma(
    a: &hwh_assets::Assets,
    base: &[u8],
    frame: &[u8],
    min_px: usize,
) -> Option<(usize, usize, usize, usize, usize)> {
    let binding = hwh_host::Palette::from_realized(a.realized());
    let pal = binding.entries();
    let luma = |p: &[u8]| -> Vec<i32> {
        p.iter()
            .map(|&i| {
                let c = &pal[i as usize];
                (299 * c.r as i32 + 587 * c.g as i32 + 114 * c.b as i32 + 500) / 1000
            })
            .collect()
    };
    let b = luma(base);
    let f = luma(frame);
    let (mut lo_x, mut hi_x, mut lo_y, mut hi_y, mut n) =
        (usize::MAX, 0usize, usize::MAX, 0usize, 0usize);
    for y in 21..271 {
        for x in 70..570 {
            let i = y * 640 + x;
            if (b[i] - f[i]).abs() > 60 {
                n += 1;
                lo_x = lo_x.min(x);
                hi_x = hi_x.max(x);
                lo_y = lo_y.min(y);
                hi_y = hi_y.max(y);
            }
        }
    }
    (n >= min_px).then_some((lo_x, lo_y, hi_x, hi_y, n))
}

/// The three REAL scene-11 staging records (the demo stream, cited in
/// readout-1653/000 §2) and their law dests `staging + (59,14) + anchor`:
/// 1035 `<< 18 11 1 2 122 37 2 3 4 >>` → (253,72); 2025
/// `<< 18 11 1 2 133 48 2 3 1 >>` → (264,83); 2715
/// `<< 18 11 1 2 127 40 2 3 14 >>` → (258,75).
#[test]
fn lilly_scene11_presence_at_the_law_dests() {
    let a = assets();
    let records: [(&[i16], (i32, i32), &str); 3] = [
        (&[11, 1, 2, 122, 37, 2, 3, 4], (253, 72), "era 1 (P3/P5, mood 4)"),
        (&[11, 1, 2, 133, 48, 2, 3, 1], (264, 83), "era 3 (P9, mood 1)"),
        (&[11, 1, 2, 127, 40, 2, 3, 14], (258, 75), "era 4 (P11, mood 14)"),
    ];
    for &(rec, dest, era) in &records {
        let compose = |args: &[i16]| -> Vec<u8> {
            let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
            let mut cels = CelResolver::new(&a);
            let mut events = EventLog::new();
            let mut state = EngineState::new();
            // Lilly's ACTR design (the demo cast's slot-2 row; the walk
            // loads this from the play's Char rows — scout-cast §5).
            state.cast.insert(2, 12);
            let args: Vec<i32> = args.iter().map(|&v| v as i32).collect();
            apply(&cmd(18, &args), 1050, &mut state, &mut events, &mut cels, &mut host)
                .expect("restage");
            host.frame().plane().to_vec()
        };
        let with = compose(rec);
        let without = compose(&[11, 0]); // the same scene, stage cleared
        let (lo_x, lo_y, hi_x, hi_y, n) =
            stage_diff_bbox_luma(&a, &without, &with, 2000)
                .unwrap_or_else(|| panic!("{era}: no Lilly ink"));
        // head-top EXACT at the law dest (golden y72/y83/y75, readout §6)
        assert_eq!(lo_y as i32, dest.1, "{era}: head top row");
        // left edge within the cel's transparent margin (golden x255 for
        // era 1 = dest+2; the +50 twin 12452 anchors (41,21) — 32 cols
        // left — and every scaled draw would shift/widen the bbox)
        assert!(
            lo_x as i32 >= dest.0 && lo_x as i32 <= dest.0 + 8,
            "{era}: ink left {lo_x} vs dest {}",
            dest.0
        );
        // the 1:1 width law: cel 107 cols → ink right ≈ dest+107 (golden
        // 362 = dest+109 incl. JPEG smear); a 1.10× draw would be ~395
        assert!(
            hi_x as i32 >= dest.0 + 90 && hi_x as i32 <= dest.0 + 112,
            "{era}: ink right {hi_x} vs dest {} (1:1 width law)",
            dest.0
        );
        // the dressing occlusion: the counter (SCENES2#351, top ≈ y208)
        // covers her lowest ~86 rows — ink ends ≈211, NEVER at the cel
        // bottom (dest+222 ≈ 294)
        assert!(hi_y <= 218, "{era}: ink bottom {hi_y} (counter occlusion law)");
        let _ = n;
    }
}

/// The absence + mouth-window law on the RENDERED walk (the golden §2.2
/// method): no 12xxx ink in scenes 12/14 (t1485/t1995); her mouth box
/// toggles ≥3 times INSIDE each of P3/P5/P9/P11 and ZERO times outside
/// them on scene-11 rows; window ends draw closed.
#[test]
fn lilly_scene11_absence_and_mouth_windows() {
    let (_root, bytes) = {
        let root = common::repo_root();
        let bytes = std::fs::read(root.join("demo.hhi")).expect("demo.hhi");
        (root, bytes)
    };
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");
    let a = assets();
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(
        &common::repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    let mut cels = CelResolver::new(&a);
    // The scene-11 surface: the 15-grid over [1035, 2880] plus the law
    // probes 1305 (the P3/P5 closed base) and 2116 (the golden P9 tick).
    let mut surface: Vec<u16> = (1035..=2880).step_by(15).collect();
    surface.extend([1305u16, 2116]);
    surface.sort_unstable();
    surface.dedup();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            let tick = match p {
                hwh_logic::WalkProgress::Command { tick, .. }
                | hwh_logic::WalkProgress::Surface { tick, .. } => tick,
            };
            frames.insert(tick, frame.plane().to_vec());
        },
    )
    .expect("walk");
    for t in surface.iter() {
        assert!(frames.contains_key(t), "surface frame at {t} missing");
    }

    // ---- ABSENCE (t1485..t1995 = ALL scene 12 — the demo's scene-14
    // op-18s fire at the FOLLOWING line's arrival: 2445/2865, the walklog
    // stage rows): the walk frame must equal a fresh direct-apply compose
    // of the SAME real scene-12 record (which stages no slot 2) — any
    // extra ink would be a wrongly-staged/scaled Lilly. Matt speaks P6
    // [1470,1710) (his law slot at 1485 = odd → closed, no draw) and
    // Lilly's own P7 arm [1710,1800) finds her unstaged → no draw.
    let reference = |tick: u16, rec: &[i32]| -> Vec<u8> {
        let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(a.realized()));
        let mut cels = CelResolver::new(&a);
        let mut events = EventLog::new();
        let mut state = EngineState::new();
        // The SAME cast the walk loaded (the play's Char rows — without it
        // the reference would under-draw vs the cast-aware walk frame).
        state.load_cast(&play, &cels.cast);
        apply(&cmd(18, rec), tick.wrapping_sub(15), &mut state, &mut events, &mut cels, &mut host)
            .expect("reference restage");
        apply(&cmd(18, rec), tick, &mut state, &mut events, &mut cels, &mut host)
            .expect("reference recompose at tick");
        host.frame().plane().to_vec()
    };
    let scene12: Vec<i32> = vec![12, 1, 3, 156, 50, 1, 3, 4];
    for tick in [1485u16, 1995] {
        let got = &frames[&tick];
        let want = reference(tick, &scene12);
        let mut diff = 0usize;
        for y in 21..271 {
            for x in 70..570 {
                let i = y * 640 + x;
                if (got[i] as i32 - want[i] as i32).abs() > 40 {
                    diff += 1;
                }
            }
        }
        assert_eq!(diff, 0, "t{tick}: extra ink vs the Matt-only scene-12 compose (no Lilly)");
    }

    // ---- THE MOUTH WINDOWS. Her mouth probe box: the union of the port
    // dests (P3 12432 @(291,105); P5 12440 @(289,105); P9 12437 @(299,112);
    // P11 12442 @(295,107)) with margin — the golden boxes (§2: x300-323,
    // y111-129) sit inside it too.
    let box_diff = |base: &Vec<u8>, f: &Vec<u8>| -> usize {
        let mut n = 0usize;
        for y in 100..130 {
            for x in 283..322 {
                let i = y * 640 + x;
                if (base[i] as i32 - f[i] as i32).abs() > 40 {
                    n += 1;
                }
            }
        }
        n
    };
    let open = |t: u16| -> bool { box_diff(&frames[&1305], &frames[&t]) > 0 };
    // P3 [1095,1200): 5 words × 21 ticks. Law o/c/o/c/o; golden
    // o o o o c (§6: 1110/1140/1170 open, 1200 closed) — the 1170
    // divergence is the viseme-stream gap [VERIFY] #1 (never fit).
    // WAVE-4 BASES: the closed rows draw the si0 closed-lips cel now (the
    // reset law — scout-mouth-chrome §A.2), so the diff base is an
    // IN-WINDOW law-closed tick, not the pre-window rest (the rest set can
    // lawfully differ — the composite's +0x73 record follows the CURRENT
    // mood's set). P3's in-window closed grid tick = 1170 (slot 3).
    let open3 = |t: u16| -> bool { box_diff(&frames[&1170], &frames[&t]) > 0 };
    assert!(open3(1110), "P3 t1110 OPEN");
    assert!(open3(1140), "P3 t1140 OPEN");
    assert!(!open3(1170), "P3 t1170 law-CLOSED (golden OPEN — [VERIFY] #1)");
    assert!(!open3(1200), "P3 t1200 window end draws CLOSED");
    // P5 [1335,1470): 12 words × 11 ticks; 1380 = slot 4 → OPEN (golden
    // small-8px); 1440 = slot 9 → law-CLOSED (golden OPEN-42px — the
    // viseme-stream gap [VERIFY] #1, never fit). Base = the in-window
    // law-closed grid tick 1350 (slot 1).
    let open5 = |t: u16| -> bool { box_diff(&frames[&1350], &frames[&t]) > 0 };
    assert!(open5(1380), "P5 t1380 OPEN (golden small-8px)");
    assert!(!open5(1440), "P5 t1440 law-CLOSED (golden OPEN — [VERIFY] #1)");

    // P9 [2025,2445): 23 words × 18 ticks; base = the closed tick 2055
    // (slot 1). Law open slots on the grid: 2025 (s0), 2250 (s12),
    // 2355 (s18); 2116 (s5) and 2415 (s21) law-CLOSED — golden reads
    // 2116 open-25px / 2250-2415 open-44px (§6); the closed-tick
    // divergences are the viseme-stream gap [VERIFY] #1, never fit.
    // (The 2445 window end sits ON the scene-14 restage stamp — its frame
    // is post-restage, so the end law is pinned at P3's 1200 instead, and
    // at the MouthArm level by the P2 unit test.)
    let open9 = |t: u16| -> bool { box_diff(&frames[&2055], &frames[&t]) > 0 };
    assert!(open9(2025), "P9 t2025 window start OPEN (slot 0)");
    assert!(!open9(2116), "P9 t2116 law-CLOSED (golden OPEN-25px — [VERIFY] #1)");
    assert!(open9(2250) && open9(2355), "P9 t2250/2355 OPEN (slots 12/18)");
    assert!(!open9(2415), "P9 t2415 law-CLOSED (golden OPEN-44px — [VERIFY] #1)");
    // P11 [2715,2865): 11 words × 13 ticks; base = the closed tick 2730
    // (slot 1). Law open slots on the grid: 2745 (s2), 2820 (s8);
    // 2790 (s5) and 2835 (s9) law-CLOSED (golden: 2745/2790/2820 open-44,
    // 2835 partial-22 — the s5 divergence is [VERIFY] #1). The 2865 end
    // frame is the scene-14 restage — end law pinned at P3/1200.
    let open11 = |t: u16| -> bool { box_diff(&frames[&2730], &frames[&t]) > 0 };
    assert!(open11(2745), "P11 t2745 OPEN (slot 2)");
    assert!(!open11(2790), "P11 t2790 law-CLOSED (golden OPEN-44px — [VERIFY] #1)");
    assert!(open11(2820), "P11 t2820 OPEN (slot 8)");
    assert!(!open11(2835), "P11 t2835 law-CLOSED (golden 22px partial)");

    // ---- TRANSITION CENSUS: ≥3 open↔closed transitions inside EACH of
    // her four windows (on the 15-grid, window ends excluded), ZERO
    // outside them on scene-11 rows (the pre-P3 hold 1035..1095 and Gary's
    // P4 window 1200..1335 — her box is pixel-static there).
    let count_transitions = |ticks: &[u16], ev: &dyn Fn(u16) -> bool| -> usize {
        ticks.windows(2).filter(|w| ev(w[0]) != ev(w[1])).count()
    };
    let win = |a: u16, b: u16| -> Vec<u16> { (a..b).step_by(15).collect() };
    // WAVE-4: the census events ride the SAME in-window closed bases as the
    // law table (the rest si0 now draws, so a pre-window rest base would
    // differ from EVERY in-window tick and collapse the flip census).
    assert!(count_transitions(&win(1095, 1200), &open3) >= 3, "P3 transitions");
    assert!(count_transitions(&win(1335, 1470), &open5) >= 3, "P5 transitions");
    assert!(count_transitions(&win(2025, 2445), &open9) >= 3, "P9 transitions");
    assert!(count_transitions(&win(2715, 2865), &open11) >= 3, "P11 transitions");
    // outside the windows, on her on-stage rows: static (base 1305).
    let outside: Vec<u16> = win(1050, 1095).into_iter().chain(win(1200, 1335)).collect();
    assert_eq!(count_transitions(&outside, &open), 0, "no mouth motion outside her windows");
    for t in outside.iter() {
        assert_eq!(box_diff(&frames[&1305], &frames[t]), 0, "her box is static at t{t}");
    }
}
