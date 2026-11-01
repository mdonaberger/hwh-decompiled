//! Animation law gates (ticket 001, readout 000): the ACTN table load +
//! op-1 action-pose law (STATIC first cel + the X=0 legs underlay by the
//! +50 arm), the action-clear law on state ops, the op-1 INLINE fire law
//! (window.start + min(words×5, span)), and the demo no-op property (the
//! demo carries no op-1/op-13/ACTN — zero ActionPlay events, counts
//! unchanged). No frame cycling, no blink scheduler — golden-negative
//! (readout 000 §3.2/§3.3).
//!
//! law: thing_vm.rs module header (the corrected 11-op jump table
//! @1020:1944, api+0x0c = SetCel + Wait(6), the ACTN runner frame table
//! @1178:0564); cel_resolution.rs law 8; timeline.rs R6'.

mod common;

use common::{cmd, repo_root};
use hwh_host::HeadlessHost;
use hwh_logic::{
    action_fire_tick, apply, walk_play, CelResolver, EngineState, EventLog, Timeline,
    TimelineEvent, ACTION_WORD_TICKS,
};

/// The per-test asset store: one process-wide LazyLock (the initializer is
/// fixed — HWH_ROOT/repo default + Assets::open), handing out `&'static`
/// borrows to the resolver, exactly the sibling tests' store shape without
/// per-test re-opens.
static ASSETS: std::sync::LazyLock<hwh_assets::Assets> =
    std::sync::LazyLock::new(|| hwh_assets::Assets::open(&repo_root()).expect("assets"));

/// The per-test rig (owned host, resolver borrowing the static store).
struct Rig {
    host: HeadlessHost,
    cels: CelResolver<'static>,
}

fn rig() -> Rig {
    let assets: &'static hwh_assets::Assets = &ASSETS;
    Rig {
        host: HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized())),
        cels: CelResolver::new(assets),
    }
}

fn staged_state() -> EngineState {
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![hwh_host::Placement {
            slot: 3,
            x: 116,
            y: 59,
            z: 1,
            pose: 0,
            mood: 2,
        }],
    });
    state
}

// ---- the ACTN table + the action-cel law --------------------------------

#[test]
fn the_resolver_loads_the_183_script_actn_table_once() {
    let mut r = rig();
    let cels = &mut r.cels;
    assert_eq!(cels.actns.len(), 183, "183 ACTN scripts load at construction");
    assert!(
        cels.action_misses.is_empty(),
        "zero decode/duplicate failures: {:?}",
        cels.action_misses
    );
    // The design's action list = its ACTN ids ascending; arg n = 1-based
    // (readout 000 §5 [VERIFY §7 #1]).
    assert_eq!(cels.action_first_cel(13, 1), Some(13500), "design 13 action 1 = ACTN 1301 'sulk'");
    assert_eq!(cels.action_first_cel(11, 1), Some(11500), "design 11 action 1 = ACTN 1101 'rock back and forth'");
    assert_eq!(cels.action_first_cel(16, 5), Some(16591), "design 16 action 5 = ACTN 1605 'laff'");
    assert_eq!(
        cels.action_first_cel(13, 0),
        None,
        "arg 0 is out of the 1-based law — an honest miss"
    );
    assert!(
        !cels.action_misses.is_empty(),
        "the out-of-range query is logged, never silent"
    );
    // The legs underlay ids (readout 000 §4, `1050:12af-12d7`).
    assert_eq!(hwh_logic::action_legs_id(13, false), 13003);
    assert_eq!(hwh_logic::action_legs_id(13, true), 13004);
    assert_eq!(hwh_logic::action_legs_id(16, false), 16003);
    // The action body cel + the legs cel decode through the actor band law.
    let body = cels.actor_action_cel(13500).expect("13500 decodes");
    assert!(body.image.width * body.image.height > 0);
    let legs = cels.actor_legs_cel(13, false).expect("13003 decodes");
    let flipped = cels.actor_legs_cel(13, true).expect("13004 decodes");
    // The flipped pair is mirrored art (readout 000 §4: "near-mirrored
    // pair") — same bounding box.
    assert_eq!(
        (legs.image.width, legs.image.height),
        (flipped.image.width, flipped.image.height)
    );
}

#[test]
fn op1_sets_the_static_action_pose_and_pushes_the_event() {
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut state = staged_state();
    let mut events = EventLog::new();
    apply(&cmd(1, &[3, 1]), 5000, &mut state, &mut events, cels, host)
        .expect("op-1 applies");
    // The action state = the resolved first cel (STATIC — no frames array,
    // no cursor: cycling is not representable in the state, by law).
    let act = state.actors[&3].action.expect("the action state is set");
    assert_eq!(act.body_cel, 13500, "design 13 action 1 → ACTN 1301 first cel");
    // The staged record's own fields stand (op-1 is NOT a pose write).
    assert_eq!(state.actors[&3].pose, 0);
    let plays: Vec<_> = events
        .iter()
        .filter(|e| matches!(e, TimelineEvent::ActionPlay { .. }))
        .collect();
    assert_eq!(plays.len(), 1);
    assert_eq!(
        plays[0],
        &TimelineEvent::ActionPlay { tick: 5000, char_id: 3, action: 1 }
    );
    // The walk recomposed: the action body + legs actually blitted (the
    // compose() contract: actor pixels land over the fill in the stage
    // interior where Matt stands).
    let fb = host.frame();
    let mut ink = 0usize;
    for y in 0..fb.height() {
        for x in 0..fb.width() {
            if fb.index(x as i32, y as i32) != Some(hwh_host::CANVAS_FILL) {
                ink += 1;
            }
        }
    }
    assert!(ink > 1000, "the action pose + legs draw: {} ink pixels", ink);
}

#[test]
fn the_action_state_clears_on_the_next_state_op() {
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    // op-2 mood clears (and the arm law drops the second op-2's VALUE but
    // still clears the action — the op's arrival clears).
    let mut state = staged_state();
    let mut events = EventLog::new();
    apply(&cmd(1, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-1");
    assert!(state.actors[&3].action.is_some());
    apply(&cmd(2, &[3, 11]), 0, &mut state, &mut events, cels, host).expect("op-2");
    assert!(state.actors[&3].action.is_none(), "op-2 clears the action");

    // op-4 facing clears.
    apply(&cmd(1, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-1");
    apply(&cmd(4, &[3, 2]), 0, &mut state, &mut events, cels, host).expect("op-4");
    assert!(state.actors[&3].action.is_none(), "op-4 clears the action");

    // op-16 visibility (exit) and op-19 actor state clear too.
    apply(&cmd(1, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-1");
    apply(&cmd(16, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-16");
    assert!(state.actors[&3].action.is_none(), "op-16 clears the action");
    apply(&cmd(1, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-1");
    apply(&cmd(19, &[3, 2]), 0, &mut state, &mut events, cels, host).expect("op-19");
    assert!(state.actors[&3].action.is_none(), "op-19 clears the action");

    // A second op-1 REPLACES (not clears-then-none).
    apply(&cmd(1, &[3, 2]), 0, &mut state, &mut events, cels, host).expect("op-1");
    let act = state.actors[&3].action.expect("replaced by action 2");
    assert_eq!(act.body_cel, 13601, "design 13 action 2 = ACTN 1302 'get embarrassed', first cel C13601");
    // Moves do NOT clear (not in the armed-op set).
    apply(&cmd(3, &[3, 115, 50]), 0, &mut state, &mut events, cels, host).expect("op-3");
    assert!(state.actors[&3].action.is_some(), "op-3 move keeps the action");
}

#[test]
fn the_walk_materialization_arms_the_flipped_legs() {
    // The legs selection rides the SAME +50 arm predicate as the body
    // (armed() = facing ≠ materialization facing); a walk-materialized
    // actor (op-15/op-3, WALK_MAT_FACING) is armed → legs {D}004.
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut state = staged_state();
    let mut events = EventLog::new();
    apply(&cmd(15, &[3, 237, 54, 0]), 0, &mut state, &mut events, cels, host)
        .expect("op-15");
    apply(&cmd(3, &[3, 115, 50]), 0, &mut state, &mut events, cels, host)
        .expect("op-3 lands the glide");
    assert_eq!(state.actors[&3].mat_facing, hwh_logic::WALK_MAT_FACING);
    assert!(state.actors[&3].armed(), "the walk materialization is armed");
    apply(&cmd(1, &[3, 1]), 0, &mut state, &mut events, cels, host).expect("op-1");
    assert!(state.actors[&3].action.is_some());
    assert_eq!(
        hwh_logic::action_legs_id(state.actors[&3].design(), state.actors[&3].armed()),
        13004,
        "armed → the flipped legs underlay"
    );
    assert!(
        cels.actor_legs_cel(13, true).is_some(),
        "13004 decodes through the actor band law"
    );
}

// ---- the op-1 INLINE fire law -------------------------------------------

#[test]
fn the_inline_fire_law_arithmetic() {
    // window.start + min(words × 5, span), cursor maxed (R5).
    assert_eq!(action_fire_tick((390, 585), "one two three four", 0), 390 + 20);
    // Span clamp: a long para in a short window fires AT the window end.
    let long = (0..50).map(|i| format!("w{}", i)).collect::<Vec<_>>().join(" ");
    assert_eq!(action_fire_tick((100, 200), &long, 0), 200, "words×5=250 clamps to span 100");
    // Monotonic: never behind the cursor.
    assert_eq!(action_fire_tick((390, 585), "a b", 700), 700);
    assert_eq!(ACTION_WORD_TICKS, 5);
}

#[test]
fn a_synthetic_trailing_op1_fires_at_the_inline_position() {
    // A synthetic .hhi whose op-7 binds the DEMO P19 window [315, 885) and
    // carries a trailing `<< 1 3 1 >>`: the ActionPlay stamps at
    // 315 + min(words × 5, 570). P19's key is 56 words → 280 → 595.
    let p19 = "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days.";
    assert_eq!(p19.split_whitespace().count(), 56, "the law's word count");
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 1 2 3 4 5 6 7 8 9 \r\n");
    bytes.extend_from_slice(b"Chunk: 0 << 7 3 >>");
    bytes.extend_from_slice(p19.as_bytes());
    bytes.extend_from_slice(b"<< 1 3 1 >>");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse synthetic play");

    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let stats = walk_play(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &[],
        &mut |_, _| {},
    )
    .expect("walk");
    assert_eq!(stats.commands, 2, "op-7 + op-1");
    let speak = events
        .iter()
        .find_map(|e| match e {
            TimelineEvent::Speak { tick, .. } => Some(*tick),
            _ => None,
        })
        .expect("speak event");
    assert_eq!(speak, 255, "the op-7 stamps at the line arrival 315 − 60");
    let fire = events
        .iter()
        .find_map(|e| match e {
            TimelineEvent::ActionPlay { tick, char_id, action } => Some((*tick, *char_id, *action)),
            _ => None,
        })
        .expect("the ActionPlay event");
    assert_eq!(fire, (595, 3, 1), "window.start + min(56×5, 570) = 595");
    assert!(stats.ticks_monotonic);
}

#[test]
fn an_op1_outside_any_para_rides_the_cursor() {
    // No window (no bound para yet) → rides at the cursor, like any rider.
    let mut t = Timeline::new();
    assert_eq!(t.stamp_for_action(Some("words here")), 0);
    assert_eq!(t.stamp_for_action(None), 0);
}

// ---- the 005 static-pose discriminator (behavioral) ----------------------

/// The stage band (rows 21..271) of a frame — the actor body region. The
/// caption well (rows 271+) is excluded: the demo caption LUT pages key on
/// absolute ticks and this probe's law is the BODY.
fn stage_band(fb: &hwh_host::Framebuffer) -> Vec<u8> {
    let w = fb.width() as usize;
    let plane = fb.plane();
    let mut out = Vec::with_capacity(250 * w);
    for row in 21..271 {
        out.extend_from_slice(&plane[row * w..row * w + w]);
    }
    out
}

#[test]
fn the_005_discriminator_swaps_once_at_the_inline_tick_then_goes_static() {
    // Readout 000 §3.3 discriminator, as a port behavior: an op-1 inside a
    // bound para fires ONCE at window.start + min(words×5, span) — here
    // Gary (char 6 → design 16) playing action 5, the P19 window — the
    // body band swaps at the fire tick and is then PIXEL-STATIC forever
    // (no frame cycling, no blink; a cycling port fails the equality).
    let p19 = "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days.";
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 1 2 3 4 5 6 7 8 9 \r\n");
    bytes.extend_from_slice(b"Chunk: 0 << 18 14 1 6 57 42 1 3 7 >><< 7 6 >>");
    bytes.extend_from_slice(p19.as_bytes());
    bytes.extend_from_slice(b"<< 1 6 5 >>");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");

    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let mut command_bands: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    let mut surface_bands: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    let stats = walk_play(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &[255, 595, 600, 700, 2000, 4000],
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Command { tick, .. } => {
                command_bands.insert(tick, stage_band(frame));
            }
            hwh_logic::WalkProgress::Surface { tick } => {
                surface_bands.insert(tick, stage_band(frame));
            }
        },
    )
    .expect("walk");
    assert_eq!(stats.commands, 3, "op-18 stage + op-7 + op-1");
    // The inline fire: window [315, 885), 56 words × 5 = 280 → 595.
    assert!(matches!(
        events.as_slice()[..],
        [.., TimelineEvent::ActionPlay { tick: 595, char_id: 6, action: 5 }]
    ));
    // THE SWAP: the body band changes exactly at the fire tick.
    let pre = command_bands[&255].clone();
    let post = command_bands[&595].clone();
    assert_ne!(pre, post, "the op-1 pose swap draws at the inline tick");
    // THEN STATIC: every later snapshot is byte-identical to the post-fire
    // band (state as-of those ticks — the walk recomposed them).
    for t in [600u16, 700, 2000, 4000] {
        assert_eq!(
            surface_bands[&t], post,
            "tick {} is body-static after the swap (no cycling)",
            t
        );
    }
    // The resolved action cel is the design-16 list's 5th ACTN first cel
    // (1605 'laff' → 16591) and the corpus 005 args resolve too:
    // Dr X char 12 → design 22 action 1 = ACTN 2201 'laff' → 22500.
    assert_eq!(cels.action_first_cel(16, 5), Some(16591));
    assert_eq!(cels.action_first_cel(22, 1), Some(22500));
}

#[test]
fn the_real_005_corpus_walk_carries_exactly_two_action_plays() {
    // The corpus play 005 exercises op-1 twice (readout 000 §5): the port
    // walk applies both. Its paras are UNBOUND (the frozen LUT is the demo
    // oracle — no 005 rows), so the fires ride the arrival cursor and the
    // notes report the unbound lines honestly — never invented windows.
    let root = repo_root();
    let bytes = std::fs::read(root.join("example hhi/005.hhi")).expect("read 005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005.hhi");
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let stats = walk_play(&play, cels, host, &mut timeline, &mut events, &[], &mut |_, _| {})
        .expect("005 walk");
    let plays: Vec<_> = events
        .iter()
        .filter_map(|e| match e {
            TimelineEvent::ActionPlay { tick, char_id, action } => Some((*tick, *char_id, *action)),
            _ => None,
        })
        .collect();
    assert_eq!(
        plays,
        vec![(60, 6, 5), (60, 12, 1)],
        "005's two op-1 actions, riding the unbound-para cursor — the cursor\n\
         sits at 60, the R3 title hold (the opening op-9 fires hold_until = 0+60)\n\
         delaying the first op-18; both fires precede any bound para"
    );
    assert!(
        stats.para_unbound.len() >= 26,
        "every 005 para is reported unbound: {}",
        stats.para_unbound.len()
    );
    assert!(stats.ticks_monotonic);
}


// ---- the demo no-op property --------------------------------------------

#[test]
fn the_demo_walks_with_zero_actionplay_events_and_unchanged_counts() {
    let root = repo_root();
    let bytes = std::fs::read(root.join("demo.hhi")).expect("read demo.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse demo.hhi");
    // Census the SOURCE: the demo carries no op-1 at all (readout 000 §5).
    let op1_in_source = play
        .chunks()
        .flat_map(|c| c.commands())
        .filter(|c| c.op == 1)
        .count();
    assert_eq!(op1_in_source, 0, "demo.hhi has no op-1");
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let stats = walk_play(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &[],
        &mut |_, _| {},
    )
    .expect("demo walk");
    assert_eq!(stats.commands, 69, "69 commands (corpus gate)");
    assert_eq!(stats.events, 38, "38 events (corpus gate)");
    assert!(
        events
            .iter()
            .all(|e| !matches!(e, TimelineEvent::ActionPlay { .. })),
        "zero ActionPlay events — the demo never enters the action law"
    );
    assert!(
        cels.action_misses.is_empty(),
        "no action-law resolution happened: {:?}",
        cels.action_misses
    );
    assert_eq!(stats.last_tick, 4830);
    assert!(stats.ticks_monotonic);
}
