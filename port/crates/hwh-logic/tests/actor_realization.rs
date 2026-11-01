//! Actor-realization gates (ticket 001, readout 000): the POSE-variant
//! resolver rows incl. the op-4 +50 arm, the speech-bound mouth driver's
//! per-tick table at the readout §4 discriminating ticks, and the
//! op-15/op-3 walk-in glide. law: cel_resolution.rs (POSE_VARIANTS),
//! mouth.rs (the SVTTS-absent per-word law), state.rs (WALK_TICKS/Glide),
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
    // Demo staged rows (readout-002 re-key, POSE table pose 0→X1 … 3→X4):
    // scene-14/12 phone stagings (pose 3) → 16402/13402; scene-20 Gary
    // (pose 0) → 16102 (golden-fit 19.82 vs 39.89 for the old parse's
    // 16402 — readout 002 §2).
    assert_eq!(hwh_logic::actor_body_id(6, 3, false), Some(16402));
    assert_eq!(hwh_logic::actor_body_id(3, 3, false), Some(13402));
    assert_eq!(hwh_logic::actor_body_id(6, 0, false), Some(16102));
    // The +50 arm appends 50 WITHOUT changing X (`1050:1fd7`, readout 002
    // §2): Matt walk-in (3,0,armed) → 13152; Gary op-4 6|2 (6,0,armed) →
    // 16152; Matt's mood rows carry the same arm (the walk materialization
    // marker never equals an op-4 facing): (3,1,armed) → 13252,
    // (3,2,armed) → 13352; the un-armed twins are the base cels.
    assert_eq!(hwh_logic::actor_body_id(3, 0, true), Some(13152));
    assert_eq!(hwh_logic::actor_body_id(6, 0, true), Some(16152));
    assert_eq!(hwh_logic::actor_body_id(3, 1, true), Some(13252));
    assert_eq!(hwh_logic::actor_body_id(3, 2, true), Some(13352));
    assert_eq!(hwh_logic::actor_body_id(3, 1, false), Some(13202));
    assert_eq!(hwh_logic::VARIANT_OR50, 50);
    // The 13152 row decodes through the live RF (84×234, anchor (70,18) →
    // offset (59,11) — window dest (244,82) from the op-3 endpoint
    // (115,50), the readout's measured position).
    let matt50 = cels.actor_cel(3, 0, true).expect("13152 decodes");
    assert_eq!((matt50.image.width, matt50.image.height), (84, 234));
    assert_eq!(matt50.offset, (59, 11));
    // The scene-20 Gary row decodes too.
    let gary = cels.actor_cel(6, 0, false).expect("16102 decodes");
    let _ = gary;
    // Lilly: the RE-KEYED (2,3,·) query stays an honest miss — design 12
    // has NO POSE rows (her scene-11 art is SCALED, law 5, readout 009 §6):
    // the draw stays suppressed, never a 1:1 draw.
    assert_eq!(hwh_logic::actor_body_id(2, 3, false), None);
    assert!(cels.actor_cel(2, 3, false).is_none());
    assert!(cels.misses.contains(&(2, 3)));
}

#[test]
fn mouth_cel_resolves_inside_the_body_family() {
    let a = assets();
    let mut cels = CelResolver::new(&a);
    // OPEN = base + set×5 + 30 + shape 2 (asm 1050:21f5-2229): Gary 16432
    // (anchor (188,70)), Matt 13432 (anchor (101,68)) — both header-read
    // from the corpus. The base carries the +50 arm (FUN_1050_1dfd), so an
    // ARMED speaker draws the +50 mouth twins: Matt 13182, Gary 16182
    // (both present in the RFs — readout 002 §2).
    assert_eq!(hwh_logic::mouth_cel_id(16400), 16432);
    assert_eq!(hwh_logic::mouth_cel_id(13400), 13432);
    assert_eq!(hwh_logic::mouth_cel_id(13150), 13182);
    assert_eq!(hwh_logic::mouth_cel_id(16150), 16182);
    let g = cels.actor_mouth_cel(6, 3, false).expect("16432 decodes");
    assert_eq!(g.offset, (188 - 11, 70 - 7));
    let m = cels.actor_mouth_cel(3, 3, false).expect("13432 decodes");
    assert_eq!(m.offset, (101 - 11, 68 - 7));
    let m50 = cels.actor_mouth_cel(3, 0, true).expect("13182 decodes");
    let _ = m50;
    // Gary's mouth dest from the staged body (57,42): (57,42) + origin
    // (70,21) + offset (177,63) = (304,126) — the readout §2.2 measured
    // golden mouth bbox (304-316,125-137) anchor-law dest, exact.
    assert_eq!((57 + 70 + g.offset.0, 42 + 21 + g.offset.1), (304, 126));
}

// ---------------------------------------------------------------------------
// The op-15/op-3 walk-in (readout §3.3): the 45-tick linear glide.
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
    assert_eq!(
        (g.slot, g.from, g.to, g.start, g.ticks),
        (3, (237, 54), (115, 50), 3615, hwh_logic::WALK_TICKS)
    );
    assert_eq!(hwh_logic::WALK_TICKS, 45, "golden 3615→3660 (readout 002 §1)");
    // start / mid / end positions (linear), then hold.
    assert_eq!(g.position_at(3615), (237, 54));
    assert_eq!(g.position_at(3637), (237 - 122 * 22 / 45, 54 - 4 * 22 / 45));
    assert_eq!(g.position_at(3660), (115, 50));
    assert_eq!(g.position_at(3661), (115, 50), "hold past the end");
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
fn glide_starts_at_the_walk_line_arrival_not_the_op_stamp() {
    // Readout 002 §1 (sequential form — ticket 001): the op-15/op-3 pair
    // arms ONE glide starting at the walk line's ARRIVAL (the executor's
    // cursor; golden P13: arrival 3614, glide [3614, 3659) — the v0 law
    // keyed the start off the LUT window, which was oracle stamping).
    // Direct-apply form: the op-15's own stamp IS the arrival.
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
    // same-line pair): the op-7 clears the pending, the later op-3 is the
    // plain v0 absolute move.
    apply(&cmd(15, &[3, 237, 54, 0]), 10, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (237, 54));
    assert_eq!(state.glides.len(), 0, "no op-3 yet → no glide");
    apply(&cmd(7, &[6]), 10, &mut state, &mut events, &mut cels, &mut host).expect("op 7");
    assert!(state.pending_walk.is_none(), "a new para line breaks the pair");
    apply(&cmd(3, &[3, 115, 50]), 10, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3 after the break");
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (115, 50));
    assert_eq!(state.glides.len(), 0, "unpaired op-3 stays the v0 move");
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
                | hwh_logic::WalkProgress::Surface { tick } => tick,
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
    // speech window; no op-7 → no arm).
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
    // ([VERIFY] mouth.rs header: golden holds two consecutive OPEN slots,
    // which no uniform binary per-word law can produce; never fit ticks).
    let open = |t: u16| box_diff(&frames[&885], &frames[&t]);
    assert!(open(930) > 0, "t930 OPEN draws mouth ink");
    assert_eq!(open(945), 0, "t945 CLOSED draws nothing");
    assert!(open(960) > 0, "t960 OPEN");
    assert_eq!(open(975), 0, "t975 CLOSED");
    assert!(open(990) > 0, "t990 OPEN");
    assert_eq!(open(1005), 0, "t1005 law-CLOSED (golden OPEN2 — [VERIFY] #1)");
    assert!(open(1020) > 0, "t1020 law-OPEN (golden CLOSED — [VERIFY] #1)");
    // Window ends are exclusive (the disarm law): the P2 arm evaluates
    // None at its end tick. (The 1035 frame is the scene-12 op-18's own
    // stamp — the post-command state overwrites it in this map, so the
    // pure law is asserted instead of the frame.)
    assert_eq!(
        hwh_logic::mouth_open_at(
            &hwh_logic::MouthArm { slot: 6, start: 930, end: 1035 },
            1035
        ),
        None,
        "disarmed at window end"
    );
    // The body NEVER flips to +50 during speech: the body box outside the
    // mouth region stays identical to the idle base on every probed tick
    // (golden-falsified for 16452, readout §2.2 evidence §5).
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
                | hwh_logic::WalkProgress::Surface { tick } => tick,
            };
            frames.insert(tick, frame.plane().to_vec());
        },
    )
    .expect("walk");
    // The glide's own probe ticks are SEQUENTIAL now (the executor's glide
    // [3614, 3659) — 1 tick off the golden grid, the P13 arrival Δ−1): the
    // walk surfaces start/mid/end 3614/3636/3659 (ticket 001).
    for t in [3585u16, 3614, 3615, 3630, 3636, 3645, 3659, 3660, 3675, 3720, 3765] {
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
    let b3630 = new_ink_bbox(&frames[&3630]).expect("glide ink at 3630");
    let b3645 = new_ink_bbox(&frames[&3645]).expect("glide ink at 3645");
    let b3660 = new_ink_bbox(&frames[&3660]).expect("glide ink at 3660");
    // Matt enters from the RIGHT moving LEFT: the 3615 ink lies entirely
    // right of the 3660 ink (golden bboxes 389-414 vs 248-301 — readout
    // 002 §4; the port's full-cel boxes overlap at 3630/3645, so the
    // monotone discriminator is the LEFT EDGE decreasing every frame).
    assert!(
        b3615.0 > b3660.1,
        "3615 ink {b3615:?} must sit right of the 3660 ink {b3660:?}"
    );
    assert!(
        b3615.0 > b3630.0 && b3630.0 > b3645.0 && b3645.0 > b3660.0,
        "the glide's left edge must decrease 3615→3660: {b3615:?} {b3630:?} {b3645:?} {b3660:?}"
    );
    // Static from 3660: the frame stops changing outside the P13 mouth
    // box (the mouth opens at the window start 3675 — the para-window law,
    // unchanged; golden measured (316,132) bbox → probed with margin).
    let in_mouth = |x: usize, y: usize| (300..=340).contains(&x) && (118..=155).contains(&y);
    for t in [3675u16, 3690, 3720] {
        let mut diff = 0usize;
        for y in 21..271 {
            for x in 70..570 {
                if in_mouth(x, y) {
                    continue;
                }
                let i = y * sw + x;
                if (frames[&3660][i] as i32 - frames[&t][i] as i32).abs() > 40 {
                    diff += 1;
                }
            }
        }
        assert_eq!(diff, 0, "static from 3660 (t{t} moved {diff}px outside the mouth box)");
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
    let body = |slot: i16, state: &EngineState| -> u32 {
        let act = &state.actors[&slot];
        hwh_logic::actor_body_id(slot, act.resolved_pose(), act.armed()).unwrap_or_else(|| {
            panic!(
                "cel unresolved for slot {slot} pose {} armed {}",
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
