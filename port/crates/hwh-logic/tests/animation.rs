//! Animation law gates (ticket 001, readout 000): the ACTN table load +
//! op-1 action law (the DECODED script — the CYCLING queue drawn at 6
//! ticks per SetCel by state::action_frame_cel — plus the X=0 legs
//! underlay by the +50 arm), the action-clear law on state ops, the END/
//! RESTORE law (the script's total_ticks(6) end → the fire-time stance
//! snapshot restores and the mood overlays resume — state.rs module
//! header), the op-1 INLINE fire law (window.start + min(words×5, span)),
//! and the demo no-op property (the demo carries no op-1/op-13/ACTN —
//! zero ActionPlay events, counts unchanged). The CYCLING draw landed in
//! ticket A2 (run 20261102-1424): the port now reproduces the engine's
//! frame cycle (golden 005 2fps f50-53); the static hold was the
//! frozen-handler interim law.
//!
//! law: thing_vm.rs module header (the corrected 11-op jump table
//! @1020:1944, api+0x0c = SetCel + Wait(6), the ACTN runner frame table
//! @1178:0564); cel_resolution.rs law 8; timeline.rs R6'; state.rs END/
//! RESTORE + CYCLING DRAW headers.

mod common;

use common::{cmd, repo_root};
use hwh_host::HeadlessHost;
use hwh_logic::{
    action_fire_tick, apply, walk_play, CelResolver, EngineState, EventLog, Timeline,
    TimelineEvent, WALK_MAT_FACING, ACTION_WORD_TICKS,
};
use hwh_logic::dispatch::walk_play_opt;
use hwh_logic::state::{ActionState, StanceSnapshot};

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
    // Matt's ACTR design (the demo cast's slot-3 row — scout-cast §5; the
    // walk loads this from the play's Char rows, direct-apply seeds it).
    state.cast.insert(3, 13);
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
    // (readout 000 §5 — CARRIED round 86: the capture readout is the
    // authority). action_script returns the DECODED
    // queue — the op-0 cels remapped + the op-3 waits as timed frames —
    // and the END law's Δ: 1301 'sulk' = cel 13500 first, 22 frames
    // (19 timed: cel × 6 + wait × 6, 3 snds = 0) = 114 ticks; 1101 = 96;
    // 1605 = 72.
    let sulk = cels
        .action_script(13, 1)
        .expect("design 13 action 1 = ACTN 1301 'sulk'");
    assert_eq!(sulk.frames[0].cel, Some(13500), "'sulk' opens on C13500");
    assert_eq!(sulk.total_ticks, 114, "the END law's Δ");
    let timed: Vec<Option<u32>> = sulk.frames.iter().map(|f| f.cel).collect();
    assert!(
        timed.iter().filter(|c| c.is_none()).count() > 0,
        "the wait frames ride the queue as cel:None entries"
    );
    assert_eq!(sulk.frames.iter().map(|f| f.ticks).sum::<u32>(), 114,
        "Σ frame ticks == total_ticks (the one-pass queue)");
    assert_eq!(
        cels.action_script(11, 1).expect("ACTN 1101").frames[0].cel,
        Some(11500),
        "design 11 action 1 = ACTN 1101 'rock back and forth'"
    );
    let laugh = cels
        .action_script(16, 5)
        .expect("design 16 action 5 = ACTN 1605 'laugh'");
    assert_eq!(laugh.frames[0].cel, Some(16591));
    assert_eq!(laugh.total_ticks, 72, "1605 'laugh': 12 cels × 6 + 0 waits = 72");
    assert!(
        laugh.frames.iter().all(|f| f.ticks == 6),
        "a pure-cel queue: every frame holds exactly 6 ticks (k = elapsed/6)"
    );
    assert_eq!(
        cels.action_script(22, 1).expect("ACTN 2201").total_ticks,
        84,
        "2201 'laugh': 13 cels × 6 + 1 wait × 6 = 84"
    );
    assert!(
        cels.action_script(13, 0).is_none(),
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
    let body = cels.actor_action_cel(13500).expect("the 'sulk' torso decodes");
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
fn op1_arms_the_cycling_script_and_pushes_the_event() {
    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut state = staged_state();
    let mut events = EventLog::new();
    apply(&cmd(1, &[3, 1]), 5000, &mut state, &mut events, cels, host)
        .expect("op-1 applies");
    // The action state = the DECODED script (the CYCLING queue + the END
    // law's Δ — plain fields, no encoding since ticket A2's unfreeze).
    let act = state.actors[&3].action.clone().expect("the action state is set");
    assert_eq!(
        act.first_cel(),
        Some(13500),
        "design 13 action 1 → ACTN 1301 first cel"
    );
    assert_eq!(act.total_ticks, 114, "1301 'sulk' = 114 ticks");
    assert_eq!(act.frames.len(), 12, "9 cels + 3 waits (snds never enter)");
    // The staged record's own fields stand (op-1 is NOT a pose write).
    assert_eq!(state.actors[&3].pose, 0);
    // THE LIFECYCLE (state.rs END/RESTORE law): fired at this op's stamp
    // (5000), restoring the fire-time stance at 5000 + 114.
    let live = state.actors[&3].action_lifecycle(5000).expect("live at the fire tick");
    assert_eq!(
        live,
        ActionState {
            cel: 13500,
            legs: 13003,
            started: 5000,
            restore: StanceSnapshot { pose: 0, mood: 2, facing: 0, mat_facing: 0 },
        },
        "cel/legs decoded, the fire stamp, the fire-time stance"
    );
    assert!(
        state.actors[&3].action_lifecycle(5000 + 113).is_some(),
        "the last cel frame's Wait still holds the action"
    );
    assert!(
        state.actors[&3].action_lifecycle(5000 + 114).is_none(),
        "the script ends AT fire + total — the stance resumes"
    );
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
    assert!(
        state.actors[&3].action_lifecycle(u16::MAX).is_none(),
        "the lifecycle dies with the clear (no restore fires for a cleared action)"
    );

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

    // A second op-1 REPLACES (not clears-then-none); the replacing fire
    // re-stamps (the new script runs from its own stamp).
    apply(&cmd(1, &[3, 2]), 0, &mut state, &mut events, cels, host).expect("op-1");
    let act = state.actors[&3].action.clone().expect("replaced by action 2");
    assert_eq!(
        act.first_cel(),
        Some(13601),
        "design 13 action 2 = ACTN 1302 'get embarrassed', first cel C13601"
    );
    assert_eq!(act.total_ticks, 72, "1302 = 72 ticks");
    assert_eq!(
        state.actors[&3].action_lifecycle(0),
        Some(ActionState {
            cel: 13601,
            legs: 13004,
            started: 0,
            restore: StanceSnapshot { pose: 0, mood: 11, facing: 2, mat_facing: 0 },
        }),
        "the replace re-fired at its own stamp; the snapshot is the CURRENT table \
         (the op-2 mood 11 + op-4 facing 2 applied above — actions never write the table)"
    );
    // Moves do NOT clear (not in the armed-op set) — and a move PAST the
    // script's end is what flips the record to restored state-side (the
    // actor_mut expire; the DRAW catch-up is dispatch's one-line sweep).
    apply(&cmd(3, &[3, 115, 50]), 0, &mut state, &mut events, cels, host).expect("op-3");
    assert!(state.actors[&3].action.is_some(), "op-3 move keeps the action");

    // THE NATURAL END (the END/RESTORE law): fire at 100, total 114 → the
    // script runs out at 214. The view dies there; the next actor touch
    // (an op-3 move, not a clearing op) restores the snapshot state-side.
    apply(&cmd(1, &[3, 1]), 100, &mut state, &mut events, cels, host).expect("op-1");
    assert_eq!(state.actors[&3].action.clone().expect("fired").total_ticks, 114);
    assert!(
        state.actors[&3].action_lifecycle(213).is_some(),
        "live through the last cel frame's Wait"
    );
    assert!(state.actors[&3].action_lifecycle(214).is_none(), "ended AT 100 + 114");
    assert!(state.actors[&3].action.is_some(), "the record waits for its next touch");
    apply(&cmd(3, &[3, 115, 50]), 300, &mut state, &mut events, cels, host).expect("op-3");
    assert!(
        state.actors[&3].action.is_none(),
        "the actor touch past the end expires the action (restored)"
    );
    // The restored stance == the fire-time stance, byte for byte.
    assert_eq!(
        state.actors[&3].action_lifecycle(300),
        None,
        "nothing live after the restore"
    );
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
        hwh_logic::action_legs_id(state.actors[&3].design, state.actors[&3].armed()),
        13004,
        "armed → the flipped legs underlay"
    );
    // The lifecycle's legs key the FIRE-TIME arm (the snapshot's facing
    // pair), and the snapshot carries the walk-marker materialization —
    // the restore must put the SAME arm state back.
    let live = state.actors[&3]
        .action_lifecycle(0)
        .expect("live at the fire tick");
    assert_eq!(live.legs, 13004, "the fire-time arm was ON (WALK_MAT_FACING)");
    assert_eq!(live.restore.mat_facing, WALK_MAT_FACING);
    assert_eq!(live.restore.facing, 0);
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

// ---- THE CYCLING DRAW LAW (state::action_frame_cel, pure) ----------------

/// Hand-built queues (the law is pure data — the resolver tests pin the
/// decoded corpus queues; these pin the arithmetic).
fn queue(frames: &[(Option<u32>, u32)]) -> hwh_logic::state::ActiveAction {
    use hwh_logic::state::ActionFrame;
    hwh_logic::state::ActiveAction {
        frames: frames
            .iter()
            .map(|(cel, ticks)| ActionFrame { cel: *cel, ticks: *ticks })
            .collect(),
        total_ticks: frames.iter().map(|(_, t)| *t).sum(),
        snds: Vec::new(),
    }
}

#[test]
fn the_cycling_law_walks_the_one_pass_queue() {
    use hwh_logic::action_frame_cel;
    // PURE-CEL queue (1605 'laugh' shape): k = elapsed/6 exactly.
    let pure = queue(&[(Some(11), 6), (Some(12), 6), (Some(13), 6), (Some(14), 6)]);
    for (elapsed, want) in [(0u32, 11), (1, 11), (5, 11), (6, 12), (11, 12), (12, 13), (23, 14)] {
        assert_eq!(
            action_frame_cel(&pure, 100, 100u16.wrapping_add(elapsed as u16)),
            Some(want),
            "elapsed {} → cel {}",
            elapsed,
            want
        );
    }
    // THE WAIT HOLD ('sulk'/1405 shape): a cel:None frame extends the
    // previous cel's hold without a SetCel (`1020:1cca`).
    let waits = queue(&[(Some(21), 6), (None, 12), (Some(22), 6), (None, 6)]);
    assert_eq!(waits.total_ticks, 30, "cel 6 + wait 12 + cel 6 + wait 6");
    for (elapsed, want) in [(0u32, 21), (5, 21), (6, 21), (17, 21), (18, 22), (23, 22), (29, 22)] {
        assert_eq!(
            action_frame_cel(&waits, 0, elapsed as u16),
            Some(want),
            "elapsed {} → cel {} (the wait holds)",
            elapsed,
            want
        );
    }
    // THE CLAMPS: a tick behind the fire stamp wraps to a huge elapsed —
    // the END law expires such a record before any draw, and the ≥ total
    // clamp arms there (the last shown cel). A leading wait stalls on the
    // first cel; a cel-less queue cannot arm and draws nothing.
    assert_eq!(
        action_frame_cel(&pure, 100, 99),
        Some(14),
        "a wrapped-behind tick is expired territory (huge elapsed → last-cel clamp)"
    );
    let lead_wait = queue(&[(None, 12), (Some(31), 6)]);
    assert_eq!(action_frame_cel(&lead_wait, 0, 11), Some(31), "the lead wait clamps to the first cel");
    assert_eq!(action_frame_cel(&pure, 100, 500), Some(14), "past-total clamp");
    // A cel-less queue cannot arm and draws nothing.
    let celless = queue(&[(None, 6)]);
    assert_eq!(action_frame_cel(&celless, 0, 3), None);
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
    assert_eq!(speak, 0, "the op-7 stamps at the line ARRIVAL (the cursor)");
    let fire = events
        .iter()
        .find_map(|e| match e {
            TimelineEvent::ActionPlay { tick, char_id, action } => Some((*tick, *char_id, *action)),
            _ => None,
        })
        .expect("the ActionPlay event");
    // Sequential: speech_open = arrival 0 + the play's opening epsilon 15;
    // the op-1 fires at speech_open + min(56×5, 570) = 15 + 280 = 295.
    assert_eq!(fire, (295, 3, 1), "speech_open(15) + min(56×5, 570) = 295");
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
fn the_005_discriminator_fires_inline_cycles_then_restores() {
    // Readout 000 §3.3 discriminator, as a port behavior (the A2 CYCLING
    // law): an op-1 inside a bound para fires ONCE at speech_open +
    // min(words×5, span) — the SEQUENTIAL law (ticket 001): the bound P19
    // window (315, 885) is the speech DURATION/chain anchor, never an
    // absolute stamp. Here nothing precedes the line, so speech_open =
    // arrival 0 + the opening epsilon 15, and the fire lands at 15 +
    // min(56×5, 870) = 295 — Gary (char 6 → design 16) playing action 5.
    // The body band then CYCLES the script's SetCel frames at 6 ticks
    // each (1605 'laugh': a PURE-cel queue — 12 cels, 72 ticks — so the
    // shown cel is exactly k = elapsed/6), and at the 367 end the
    // END/RESTORE law puts the fire-time stance back (the drain's expire
    // sweep — no op ever touches slot 6 again in this synthetic).
    let p19 = "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days.";
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 110 2 3 4 5 6 7 8 9 \r\n");
    // Gary's Char row (slot 6 — the recomp wave-35 CASTLAW: v110 design =
    // 9 + slot + 1 = 16, the pure slot arithmetic; the tuple/body fields
    // are designer-picker junk, never consulted).
    bytes.extend_from_slice(b"Char: 6 6 Gary\\0 1 8 7 4 0 7\r\n");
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
        &[255, 296, 301, 303, 307, 313, 319, 340, 368, 372, 595, 4000],
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Command { tick, .. } => {
                command_bands.insert(tick, stage_band(frame));
            }
            hwh_logic::WalkProgress::Surface { tick, .. } => {
                surface_bands.insert(tick, stage_band(frame));
            }
        },
    )
    .expect("walk");
    assert_eq!(stats.commands, 3, "op-18 stage + op-7 + op-1");
    // The sequential inline fire: speech_open 15 + 56 words × 5 = 295.
    let plays: Vec<_> = events
        .iter()
        .filter_map(|e| match e {
            TimelineEvent::ActionPlay { tick, char_id, action } => Some((*tick, *char_id, *action)),
            _ => None,
        })
        .collect();
    assert_eq!(
        plays,
        vec![(295, 6, 5)],
        "speech_open (arrival 0 + ε 15) + min(56×5, 870) = 295 — never the golden 315-anchored 595"
    );
    // THE SWAP: the body band changes exactly at the fire tick (the pre
    // frame is the as-of-255 snapshot — the stance, mouth closed below
    // the 315 window — the post frame the op-1's own application at 295).
    let pre = surface_bands[&255].clone();
    let fire = command_bands[&295].clone();
    assert_ne!(pre, fire, "the op-1 pose swap draws at the inline tick");
    // THE CYCLE (golden 005 2fps f50-53): the queue's k-th cel shows at
    // k×6. elapsed 1 → cel[0] (the fire band holds), elapsed 6 → cel[1]
    // (16592), elapsed 8 holds cel[1], elapsed 12 → cel[2] (16593),
    // elapsed 18 → cel[3], elapsed 45 → cel[7] — every boundary moves the
    // band, every hold keeps it. All these surfaces render through the
    // post-loop drain (no later command exists), so this also pins the
    // drain's action-DRAW path.
    assert_eq!(surface_bands[&296], fire, "elapsed 1: cel[0] still shows");
    let f1 = surface_bands[&301].clone();
    assert_ne!(f1, fire, "elapsed 6: cel[1] = 16592 takes over");
    assert_eq!(surface_bands[&303], f1, "elapsed 8: cel[1] holds (6 ticks each)");
    let f2 = surface_bands[&307].clone();
    assert_ne!(f2, f1, "elapsed 12: cel[2] = 16593 takes over");
    let f3 = surface_bands[&313].clone();
    assert_ne!(f3, f2, "elapsed 18: cel[3] = 16594 takes over");
    let f4 = surface_bands[&319].clone();
    assert_ne!(f4, f3, "elapsed 24: cel[4] = 16595 takes over");
    let f7 = surface_bands[&340].clone();
    assert_ne!(f7, f4, "elapsed 45: cel[7] = 16594 takes over (45/6 = 7)");
    // THE END (295 + 72 = 367) AND THE RESTORE: the drain's expire sweep
    // puts the fire-time stance back — the mouth window [315,885) is open
    // here, so these bands differ from every action band (the action
    // branch suppresses the mouth, the restored stance does not) AND from
    // the pre band (mouth on). At 4000 the window is closed again: the
    // restored stance band is BYTE-IDENTICAL to the pre-fire stance band
    // — THE OWNER'S LAW AS PIXELS, in the same walk.
    let restored = surface_bands[&368].clone();
    assert_ne!(restored, f7, "the action band is gone past the 367 end");
    for t in [595u16, 4000] {
        assert_ne!(
            surface_bands[&t], f7,
            "tick {} draws no action torso (restored)",
            t
        );
    }
    // THE OWNER'S LAW AS PIXELS, in the same walk: past the window
    // (4000) the restored stance band is BYTE-IDENTICAL to the pre-fire
    // band — both draw the SET-0 rest mouth (the speech-scoped set law,
    // scout-h-face-gov §5). INSIDE the window (368) the law-closed mouth
    // carries the IN-WINDOW set (the mood's w2), which lawfully differs
    // from the rest set's si0 — the restored band is byte-identical to
    // the in-window closed tick 372 (slot 5's hold), not to the rest.
    // (595 sits on an even slot → the mouth opens on the RESTORED body —
    // the mood overlays resumed with the stance.)
    assert_eq!(
        surface_bands[&4000], pre,
        "past the mouth window the restored stance is byte-identical to the pre-fire stance"
    );
    assert_eq!(
        restored, surface_bands[&372],
        "the restore lands at the 367→368 boundary (byte-identical to the in-window law-closed hold)"
    );
    // The END/RESTORE law's Δ for this action (state.rs): 1605 'laugh' =
    // 72 ticks → the script ran out at 295 + 72 = 367; the queue is
    // PURE-cel (12 frames × 6), the k = elapsed/6 law verbatim.
    let laugh = cels.action_script(16, 5).expect("1605 'laugh'");
    assert_eq!(laugh.total_ticks, 72, "1605 'laugh': 12 cels × 6 = 72");
    assert!(laugh.frames.iter().all(|f| f.cel.is_some()));
    // The resolved action cel is the design-16 list's 5th ACTN first cel
    // (1605 'laff' → 16591) and the corpus 005 args resolve too:
    // Dr X char 12 → design 22 action 1 = ACTN 2201 'laff' → 22500.
    assert_eq!(laugh.frames[0].cel, Some(16591));
    assert_eq!(
        cels.action_script(22, 1).expect("2201").frames[0].cel,
        Some(22500)
    );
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
        vec![(60, 6, 5), (165, 12, 1)],
        "005's two op-1 actions riding the unbound-para cursor (walk_play's no-LUT rig: every\n\
         005 para binds zero-time, the honest miss — the REAL render path re-walks with the\n\
         005 LUT via walk_play_opt). Fire 1: the cursor after the opening title hold (0+60).\n\
         Fire 2: the `That was a shot gun blast` exit (op-16) arms the +45 gap → arrival 105,\n\
         and the `Not so fast pale` walk-in's trailing op-2 settles at arrival + walk lead 60\n\
         = 165 — the sequential exit-gap/lead laws, not a static cursor."
    );
    // Every 005 para is reported unbound — the walk's per-line evidence
    // table (the LineRec kind; the v0 notes channel carries only the
    // clock-less sound reports on this rig).
    let bound = stats.lines.iter().filter(|l| l.window.is_some()).count();
    let unbound = stats
        .lines
        .iter()
        .filter(|l| l.kind == "para(unbound)")
        .count();
    assert_eq!(bound, 0, "005's paras never bind the demo LUT");
    assert_eq!(
        unbound, 25,
        "every 005 para line is reported unbound (the LineRec table)"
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

// ---- the END/RESTORE law (owner 2026-11-01) ------------------------------

#[test]
fn the_action_restores_its_stance_and_mood_overlays_at_script_end() {
    // THE OWNER'S LAW, in pixels: an op-1 fires inside a bound para, the
    // script plays total_ticks(6), and the actor RETURNS to the fire-time
    // stance + mood — the recomposed band after the end is BYTE-IDENTICAL
    // to the band before the fire (same stance cel, same EXPR eye overlay,
    // same position; the action had suppressed the eye and swapped the
    // body + legs in between). The restore becomes VISIBLE at the next
    // actor touch — here a same-coordinates op-3 move (not a clearing op,
    // so the touch exercises the expire, not the clear).
    //
    // Line 1: P19's text binds the baked demo window [315, 885); the op-1
    // fires at speech_open (15) + min(56×5, 570) = 295; 1301 'sulk' = 114
    // ticks → the script runs out at 409. Line 2 completes line 1's chain
    // anchor (885) and its op-3 rider lands at ~885 — past the end, so the
    // actor_mut expire restores BEFORE the move applies.
    let p19 = "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days.";
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 1 2 3 4 5 6 7 8 9 \r\n");
    // Matt's Char row (slot 3, Matt's ACTR identity tuple — the RF-driven
    // design law resolves it to design 13; scout-cast §5).
    bytes.extend_from_slice(b"Char: 3 3 Matt\\0 1 20 5 8 0 5\r\n");
    bytes.extend_from_slice(b"Chunk: 0 << 18 14 1 3 116 59 1 0 11 >><< 7 3 >>");
    bytes.extend_from_slice(p19.as_bytes());
    bytes.extend_from_slice(b"<< 1 3 1 >><< 7 6 >><< 3 3 116 59 >>");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");

    let mut r = rig();
    let (host, cels) = (&mut r.host, &mut r.cels);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let mut bands: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    let stats = walk_play(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &[200, 350, 950],
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Surface { tick, .. } => {
                bands.insert(tick, stage_band(frame));
            }
            hwh_logic::WalkProgress::Command { .. } => {}
        },
    )
    .expect("walk");
    // The fire: speech_open 15 + min(56×5, 570) = 295; total 114 → end 409.
    let plays: Vec<_> = events
        .iter()
        .filter_map(|e| match e {
            TimelineEvent::ActionPlay { tick, char_id, action } => Some((*tick, *char_id, *action)),
            _ => None,
        })
        .collect();
    assert_eq!(plays, vec![(295, 3, 1)]);
    assert_eq!(stats.commands, 5, "op-18 stage + op-7 + op-1 + op-7 + op-3");
    // MID-ACTION (350 < 409): the action torso + legs draw, the eye
    // overlay is suppressed — the band differs from the stance.
    let pre = bands[&200].clone();
    let mid = bands[&350].clone();
    let post = bands[&950].clone();
    assert_ne!(mid, pre, "the action pose + legs draw mid-action");
    // RESTORED (950 ≥ 409 and past the op-3 touch): byte-identical to the
    // pre-fire band — the LAST stance + mood, eye overlay resumed, the
    // same-coords move a no-op. THE OWNER'S LAW AS PIXELS.
    assert_eq!(post, pre, "the actor returned to its last stance + mood");
    assert!(stats.ticks_monotonic);
}

/// The evidence renderer for the L4 readout (run EXPLICITLY:
/// `cargo test -p hwh-logic --test animation the_l4_evidence -- --ignored
/// --nocapture`). Renders (a) the visible-restore walk's pre/mid/restored
/// frames and (b) the real 005 corpus walk under the 005-lut oracle
/// (CastPlay::Five00, band 110) around slot 6's op-1 — its END is
/// restage-masked in 005 (fire + 126 > the 585 restage), which the test
/// asserts as the mask law. Ignored in the normal gate: it mutates the
/// process-global cast/title-band selects.
#[test]
#[ignore = "evidence renderer: mutates the process-global cast/band selects; run with --ignored"]
fn the_l4_evidence_renderer_writes_readout_frames() {
    let out_dir = std::env::var_os("HWH_L4_FRAME_DIR")
        .map(std::path::PathBuf::from)
        .unwrap_or_else(|| {
            repo_root().join(".omc/org/20261101-1852/readouts/L4-evidence")
        });
    std::fs::create_dir_all(&out_dir).expect("evidence dir");

    // ---- (a) the visible-restore walk ------------------------------------
    let p19 = "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days.";
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 1 2 3 4 5 6 7 8 9 \r\n");
    // Matt's Char row (slot 3 → design 13 through the RF identity law).
    bytes.extend_from_slice(b"Char: 3 3 Matt\\0 1 20 5 8 0 5\r\n");
    bytes.extend_from_slice(b"Chunk: 0 << 18 14 1 3 116 59 1 0 11 >><< 7 3 >>");
    bytes.extend_from_slice(p19.as_bytes());
    bytes.extend_from_slice(b"<< 1 3 1 >><< 7 6 >><< 3 3 116 59 >>");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");
    let mut r = rig();
    {
        let (host, cels) = (&mut r.host, &mut r.cels);
        let mut timeline = Timeline::new();
        let mut events = EventLog::new();
        let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
        walk_play(
            &play,
            cels,
            host,
            &mut timeline,
            &mut events,
            &[200, 350, 950],
            &mut |p, frame| match p {
                hwh_logic::WalkProgress::Surface { tick, .. } => {
                    frames.insert(tick, frame.plane().to_vec());
                }
                hwh_logic::WalkProgress::Command { .. } => {}
            },
        )
        .expect("walk");
        for (tick, name) in [(200u16, "restore-walk-pre-t0200"), (350, "restore-walk-mid-action-t0350"), (950, "restore-walk-restored-t0950")] {
            let plane = &frames[&tick];
            let path = out_dir.join(format!("{}.png", name));
            assert!(
                hwh_assets::png::write_indexed(
                    &path,
                    plane,
                    640,
                    455,
                    ASSETS.realized(),
                    None,
                ),
                "write {}",
                path.display()
            );
            println!("frame: {}", path.display());
        }
    }

    // ---- (b) the real 005 corpus walk (the LUT oracle) --------------------
    let lut_path = repo_root()
        .join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json");
    let lut_text = std::fs::read_to_string(&lut_path).expect("005-lut durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        &lut_path.display().to_string(),
    )
    .expect("parse lut");
    let prev_band = hwh_logic::cel_resolution::title_band_origin();
    hwh_logic::cel_resolution::set_title_band_origin(110);
    let root = repo_root();
    let raw = std::fs::read(root.join("example hhi/005.hhi")).expect("read 005.hhi");
    let play005 = hwh_hhi::Play::parse(&raw).expect("parse 005.hhi");

    // Pass 1: discover the fires (the LUT-bound inline stamps) + the totals.
    // The cast resolves through the RF identity law inside the walk (the
    // play's Char rows — scout-cast §5); the per-play title band stays
    // process-global (readout 000 §4).
    let plays: Vec<(u16, i16, i16)> = {
        let (host, cels) = (&mut r.host, &mut r.cels);
        let mut timeline = Timeline::new();
        let mut events = EventLog::new();
        walk_play_opt(
            &play005,
            cels,
            host,
            &mut timeline,
            &mut events,
            &[],
            &mut |_, _| {},
            Some(lut.clone()),
        )
        .expect("005 lut walk (pass 1)");
        events
            .iter()
            .filter_map(|e| match e {
                TimelineEvent::ActionPlay { tick, char_id, action } => {
                    Some((*tick, *char_id, *action))
                }
                _ => None,
            })
            .collect()
    };
    println!("005-lut ActionPlays: {:?}", plays);
    assert_eq!(plays.len(), 2, "the corpus op-1 pair");
    let (fire1, slot1, act1) = plays[0];
    let (cast005, _cast_misses005) = hwh_logic::cel_resolution::resolve_cast(&play005, &r.cels.cast);
    // The recomp wave-35 CASTLAW (v110): 005 slot 2 → design 12 (Lilly's
    // art) — pure slot arithmetic; the edited body 23 is never consulted.
    assert_eq!(cast005.get(&2), Some(&12), "005 slot 2 → ACTR 12");
    let design1 = cast005[&slot1];
    let total1 = {
        let mut c = CelResolver::new(&ASSETS);
        c.action_script(design1, act1).expect("script total").total_ticks
    };
    let end1 = fire1.wrapping_add(total1 as u16);
    // The SEQUENTIAL fire law (timeline R6', the port's own pinned clock):
    // line 1 arrives at 60 (the title line's R3 hold), speech_open 75, and
    // the spoken prefix before the op-1 is the WHOLE para (23 words × 5 =
    // 115) → fire 190. The AUDIO window is [390, 660) — the fire/arrival
    // clock and the audio clock are DIFFERENT laws (the divergence is the
    // staging/fire-clock lane's territory; here we pin the port's law).
    assert_eq!(fire1, 190, "arrival 60 + ε 15 + min(23×5, span)");
    println!(
        "005-lut action 1: slot {} design {} action {} fire {} total {} end {} — \
         the CYCLING queue spans [190, 316) on the port clock (the surface \
         arms sweep the expiry pre-recompose; the stance resumes at {})",
        slot1, design1, act1, fire1, total1, end1, end1
    );
    assert_eq!(act1, 5);
    // The PARITY-4 cast law (round 93): v110 design = 9 + slot + 1 pure
    // slot arithmetic (MAIN16 FUN_1170_2010/FUN_1170_1e55) — slot 6 → 16;
    // the pre-93 "14 (Dr X)" pin rode the deleted body_type fallback.
    assert_eq!(design1, 16, "the 005-lut cast: slot 6 = design 16 (v110 slot arithmetic)");
    assert_eq!(total1, 72, "design 16 act 5 = 12 pure-cel frames × 6 (the cycling queue, census-verified)");
    let (fire2, slot2, act2) = plays[1];
    let design2 = cast005[&slot2];
    let total2 = {
        let mut c = CelResolver::new(&ASSETS);
        c.action_script(design2, act2).expect("script total").total_ticks
    };
    println!(
        "005-lut action 2: slot {} design {} action {} fire {} total {} end {} — \
         the stage is CLEARED (the `<< 18 68 0 >>` restage): the action plays offstage",
        slot2,
        design2,
        act2,
        fire2,
        total2,
        fire2 as u32 + total2
    );
    // PARITY-4 slot arithmetic: slot 12 → design 22 (the pre-93 "4" pin
    // rode the deleted body_type fallback).
    assert_eq!(design2, 22, "the 005-lut cast: slot 12 = design 22");
    assert_eq!(total2, 84, "design 22 act 1 (2201) = 13 timed frames + 1 wait × 6 (census-verified)");

    // Pass 2: the frame pass — post-materialization, two mid-action ticks
    // (elapsed 40 → the wait window [36,42) holds 14568; elapsed 90 → the
    // wait-4 window [90,114) holds 14571), the restored tick
    // (400 sits past the 316 end: the surface arm's expire sweep has put
    // the stance back), a post-touch tick, and the restage context.
    let probe = [130u16, 230, 280, 400, 900, 1100];
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    {
        let (host, cels) = (&mut r.host, &mut r.cels);
        let mut timeline = Timeline::new();
        let mut events = EventLog::new();
        walk_play_opt(
            &play005,
            cels,
            host,
            &mut timeline,
            &mut events,
            &probe,
            &mut |p, frame| match p {
                hwh_logic::WalkProgress::Surface { tick, .. } => {
                    frames.insert(tick, frame.plane().to_vec());
                }
                hwh_logic::WalkProgress::Command { tick, cmd, .. } => {
                    if cmd.op == 1 {
                        frames.insert(tick, frame.plane().to_vec());
                    }
                }
            },
            Some(lut.clone()),
        )
        .expect("005 lut walk (pass 2)");
    }
    let names = [
        (130u16, "005-stance-pre-fire"),
        (230u16, "005-mid-action-cycling-a"),
        (280u16, "005-mid-action-cycling-b"),
        (400u16, "005-restored-after-end"),
        (900u16, "005-after-end"),
        (1100u16, "005-after-restage-context"),
    ];
    for (tick, name) in names {
        let plane = frames.get(&tick).expect("the walk rendered every probe");
        let path = out_dir.join(format!("{}-t{:05}.png", name, tick));
        assert!(
            hwh_assets::png::write_indexed(&path, plane, 640, 455, ASSETS.realized(), None),
            "write {}",
            path.display()
        );
        println!("frame: {}", path.display());
    }
    // Restore the process-global selects (the ignored test runs alone, but
    // leave no residue for a same-process follow-up). The cast itself is
    // per-walk state now (the RF identity law) — no global to restore.
    hwh_logic::cel_resolution::set_title_band_origin(prev_band);
}

/// The A2 evidence renderer (run EXPLICITLY: `cargo test -p hwh-logic
/// --test animation the_a2_evidence -- --ignored --nocapture`): the
/// 005-cast walk under the 005-lut oracle renders THE TICK TABLE for Dr
/// X's action 1 (fire → the CYCLING queue's per-cel windows → the end →
/// the restore) into the run tree, one PNG per distinct drawn cel (the
/// fresh frames the law changed). Ignored in the normal gate: it mutates
/// the process-global title-band select.
#[test]
#[ignore = "evidence renderer: mutates the process-global band select; run with --ignored"]
fn the_a2_evidence_renderer_writes_the_action_tick_table() {
    let out_dir = std::env::var_os("HWH_A2_FRAME_DIR")
        .map(std::path::PathBuf::from)
        .unwrap_or_else(|| {
            repo_root().join(".omc/org/20261102-1424/evidence/A2/action-tick-table")
        });
    std::fs::create_dir_all(&out_dir).expect("evidence dir");
    hwh_logic::cel_resolution::set_title_band_origin(110);

    let lut_path = repo_root()
        .join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json");
    let lut_text = std::fs::read_to_string(&lut_path).expect("005-lut durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        &lut_path.display().to_string(),
    )
    .expect("parse lut");
    let raw = std::fs::read(repo_root().join("example hhi/005.hhi")).expect("read 005.hhi");
    let play = hwh_hhi::Play::parse(&raw).expect("parse 005.hhi");

    // Pass 1: discover the fire + the queue.
    let mut r = rig();
    let fire;
    let queue_frames;
    {
        let (host, cels) = (&mut r.host, &mut r.cels);
        let mut timeline = Timeline::new();
        let mut events = EventLog::new();
        walk_play_opt(
            &play,
            cels,
            host,
            &mut timeline,
            &mut events,
            &[],
            &mut |_, _| {},
            Some(lut.clone()),
        )
        .expect("005 lut walk (pass 1)");
        let (tick, slot, action) = events
            .iter()
            .find_map(|e| match e {
                TimelineEvent::ActionPlay { tick, char_id, action } => {
                    Some((*tick, *char_id, *action))
                }
                _ => None,
            })
            .expect("the corpus op-1 fires");
        fire = tick;
        let (cast005, _) = hwh_logic::cel_resolution::resolve_cast(&play, &cels.cast);
        let design = cast005[&slot];
        let script = cels.action_script(design, action).expect("the action script");
        queue_frames = script.frames;
        println!(
            "005 action 1: slot {} design {} action {} fire {} total {} (end {})",
            slot,
            design,
            action,
            fire,
            script.total_ticks,
            fire as u32 + script.total_ticks
        );
    }
    let end = fire.wrapping_add(queue_frames.iter().map(|f| f.ticks).sum::<u32>() as u16);

    // The table: one row per queue frame (its [start, start+ticks) window
    // and cel), then the END/RESTORE rows. Walk the queue accumulating
    // exactly as action_frame_cel does.
    let mut table = String::from("frame\ttick_from\ttick_to\tcel\tnote\n");
    let mut acc: u32 = 0;
    let mut boundaries: Vec<(u16, u32)> = Vec::new(); // (tick, shown cel) per cel change
    let mut prev_shown: Option<u32> = None;
    for (i, f) in queue_frames.iter().enumerate() {
        let from = fire.wrapping_add(acc as u16);
        let to = fire.wrapping_add((acc + f.ticks) as u16);
        let note = match f.cel {
            Some(cel) => {
                if prev_shown != Some(cel) {
                    boundaries.push((from, cel));
                    prev_shown = Some(cel);
                }
                "SetCel (api+0x0c, 6 ticks)".to_string()
            }
            None => "Wait(n×6) — holds the previous cel (api+0x24)".to_string(),
        };
        table.push_str(&format!(
            "{}\t{}\t{}\t{}\t{}\n",
            i,
            from,
            to,
            f.cel.map(|c| c.to_string()).unwrap_or_else(|| "—".into()),
            note
        ));
        acc += f.ticks;
    }
    table.push_str(&format!(
        "END\t{}\t\t\tthe script runs out — the fire-time stance + mood restore (the END/RESTORE law)\n",
        end
    ));
    let table_path = out_dir.join("005-action1-tick-table.tsv");
    std::fs::write(&table_path, &table).expect("write tick table");
    println!("table: {}", table_path.display());

    // The fresh frames: one PNG per distinct drawn cel (at its boundary
    // tick) + the restored stance — the frames the law changed.
    let mut probes: Vec<u16> = boundaries.iter().map(|(t, _)| *t).collect();
    probes.push(end); // the restored stance (the drain/surface sweep)
    probes.sort_unstable();
    probes.dedup();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    {
        let (host, cels) = (&mut r.host, &mut r.cels);
        let mut timeline = Timeline::new();
        let mut events = EventLog::new();
        walk_play_opt(
            &play,
            cels,
            host,
            &mut timeline,
            &mut events,
            &probes,
            &mut |p, frame| match p {
                hwh_logic::WalkProgress::Surface { tick, .. } => {
                    frames.insert(tick, frame.plane().to_vec());
                }
                hwh_logic::WalkProgress::Command { tick, .. } => {
                    frames.insert(tick, frame.plane().to_vec());
                }
            },
            Some(lut.clone()),
        )
        .expect("005 lut walk (pass 2)");
    }
    for (tick, cel) in &boundaries {
        let plane = frames.get(tick).expect("every boundary rendered");
        let path = out_dir.join(format!("005-action1-cel{}-t{:05}.png", cel, tick));
        assert!(
            hwh_assets::png::write_indexed(&path, plane, 640, 455, ASSETS.realized(), None),
            "write {}",
            path.display()
        );
        println!("frame: {}", path.display());
    }
    let restored = frames.get(&end).expect("the end tick rendered");
    let path = out_dir.join(format!("005-action1-restored-t{:05}.png", end));
    assert!(
        hwh_assets::png::write_indexed(&path, restored, 640, 455, ASSETS.realized(), None),
        "write {}",
        path.display()
    );
    println!("frame: {}", path.display());

    hwh_logic::cel_resolution::set_title_band_origin(134);
}
