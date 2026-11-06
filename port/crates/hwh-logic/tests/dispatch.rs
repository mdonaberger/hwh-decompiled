//! Dispatch state-transition gates (ticket 007): each handled op's
//! state transition, the op-18 restage (incl. negative coords + the
//! short form's stage clear), opaque passthrough, and the unstaged-slot
//! rule. law: dispatch.rs header (HHI_FORMAT.md §4 + the annotated
//! play-action/MoodSet/Orient appliers — op 1 renamed per ticket 001).

mod common;

use common::cmd;
use hwh_logic::{apply, CelResolver, EngineState, EventLog};
use hwh_host::HeadlessHost;

#[test]
fn op1_arms_the_cycling_script_through_the_real_path() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    // Gary's ACTR design (the demo cast's slot-6 row — scout-cast §5).
    state.cast.insert(6, 16);
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 57,
            y: 42,
            z: 1,
            pose: 3,
            mood: 7,
        }],
    });
    apply(&cmd(1, &[6, 5]), 10, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 1 applies");
    // law: op 1 = play action (readout 000 §5; ticket 001). Slot 6 →
    // design 16, action 5 = ACTN 1605 'laugh' → first cel 16591, stored as
    // the DECODED script — the CYCLING queue + the END law's Δ (plain
    // fields since ticket A2's unfreeze).
    let act = state.actors[&6].action.clone().expect("the action state is set");
    assert_eq!(act.first_cel(), Some(16591));
    assert_eq!(act.total_ticks, 72, "1605 'laugh' = 72 ticks (the END law's Δ)");
    assert_eq!(act.frames.len(), 12, "a pure-cel queue (the snd never enters)");
    assert_eq!(state.actors[&6].pose, 3, "op-1 is not a pose write");
    // (scout-iaction-sfx) the arm also emits the script's snd schedule —
    // 1605 'laugh' carries none, so the single ActionPlay stands; scripts
    // with snds push ActionSnd events after it.
    // (scout-iaction-sfx) the arm also emits the script's snd schedule
    // AFTER the play event — 1605 'laugh' carries snd 16014 at +24 ticks.
    assert!(matches!(
        events.as_slice(),
        [hwh_logic::TimelineEvent::ActionPlay { tick: 10, char_id: 6, action: 5 },
         hwh_logic::TimelineEvent::ActionSnd { tick: 34, sound_id: 16014 }]
    ));
    // the restage is direct state setup; the op-1 apply is the first counted
    assert_eq!(state.applied, 1);
    assert_eq!(state.last_tick, 10);
}

#[test]
fn op2_sets_mood_and_op4_sets_facing() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 57,
            y: 42,
            z: 1,
            pose: 3,
            mood: 7,
        }],
    });
    apply(&cmd(2, &[6, 14]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 2");
    apply(&cmd(4, &[6, 2]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 4");
    assert_eq!(state.actors[&6].mood, 14);
    assert_eq!(state.actors[&6].facing, 2);
}

#[test]
fn op3_absolute_move_raw_signed_pixels() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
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
    // demo scene 20: Matt enters offstage — absolute move to (115, 50)
    apply(&cmd(3, &[3, 115, 50]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3");
    let matt = &state.actors[&3]; // materialized by the move
    assert_eq!((matt.x, matt.y), (115, 50));

    // negative (offstage) coordinates pass through unclamped
    apply(&cmd(3, &[6, -102, 43]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 3 negative");
    assert_eq!((state.actors[&6].x, state.actors[&6].y), (-102, 43));
}

#[test]
fn op15_walk_start_materializes_at_the_absolute_point() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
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
    // demo: `<< 15 3 237 54 0 >>` — the ABSOLUTE walk start + pose 0
    // (readout 002 §1/§2 re-key); the op-3 lands the glide.
    apply(&cmd(15, &[3, 237, 54, 0]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15");
    assert_eq!((state.actors[&3].x, state.actors[&3].y), (237, 54));
    assert_eq!(state.actors[&3].pose, 0, "the op-15's POSE entry selects the walk cel");
    assert_eq!(events.len(), 1, "the walk start is recorded as an event");
    assert!(matches!(
        &events[0],
        hwh_logic::TimelineEvent::WalkStart { slot: 3, x: 237, y: 54, pose: 0, .. }
    ));

    // 16-bit wrapping is behavior (PLAN.md:285)
    apply(&cmd(15, &[3, 32767, 32767, 0]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 15 wrap");
    assert_eq!(state.actors[&3].x, 32767);
}

#[test]
fn op16_visibility_and_op19_state_apply_at_dispatch() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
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
    // demo exits: `<< 16 6 0 >>` (slot, state) order proven from w41-visjj
    apply(&cmd(16, &[6, 0]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 16");
    assert!(!state.actors[&6].visible);
    apply(&cmd(16, &[6, 1]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 16 back on");
    assert!(state.actors[&6].visible);
    apply(&cmd(19, &[3, 2]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 19");
    assert_eq!(state.actors[&3].state, 2);
}

#[test]
fn op13_beat_is_an_event_not_state() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 57,
            y: 42,
            z: 1,
            pose: 3,
            mood: 7,
        }],
    });
    let before = state.actors[&6].clone();
    apply(&cmd(13, &[1]), 77, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 13");
    assert_eq!(state.actors[&6], before, "no state change is derivable");
    assert!(matches!(&events[0], hwh_logic::TimelineEvent::Beat { n: 1, tick: 77 }));
}

#[test]
fn op18_restages_and_short_form_clears() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    // a real op-18 with two records, one offstage-negative (bioclass-style)
    apply(
        &cmd(18, &[14, 2, 6, 57, 42, 1, 3, 7, 2, -102, 43, 2, 3, 4]),
        0,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    )
    .expect("op 18");
    assert_eq!(state.scene, 14);
    assert_eq!(state.backdrop_cel, Some(380)); // (14+24)×10, SCENES2
    assert_eq!(state.actors.len(), 2);
    assert_eq!((state.actors[&2].x, state.actors[&2].y), (-102, 43));

    // the short form clears the stage (demo `<< 18 68 0 >>`)
    apply(&cmd(18, &[68, 0]), 0, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 18 short");
    assert_eq!(state.scene, 68);
    assert_eq!(state.backdrop_cel, None, "scene 68 = the no-backdrop scene");
    assert!(state.actors.is_empty());
}

#[test]
fn events_and_opaque_passthrough() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    apply(&cmd(5, &[1538]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 5");
    apply(&cmd(7, &[6]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 7");
    // string-arg commands (op 9 title / op 17 replacement) keep the raw
    // escaped tokens verbatim
    let title = hwh_hhi::Command {
        op: 9,
        args: vec!["4".into(), "\\rFriends\\sForever?\\0".into(), "0".into()],
        raw: b"<< 9 4 \\rFriends\\sForever?\\0 0 >>".to_vec(),
    };
    apply(&title, 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 9");
    let replace = hwh_hhi::Command {
        op: 17,
        args: vec!["minute\\s\\0".into(), "menete\\0".into()],
        raw: b"<< 17 minute\\s\\0 menete\\0 >>".to_vec(),
    };
    apply(&replace, 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 17");
    // ops 8/12/14 + unknown ride through verbatim, never dropped
    apply(&cmd(8, &[19, 1]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 8");
    apply(&cmd(12, &[3, 1]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 12");
    apply(&cmd(14, &[2, 1, 5]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("op 14");
    apply(&cmd(77, &[1, 2]), 3, &mut state, &mut events, &mut cels, &mut host)
        .expect("unknown op");
    let kinds: Vec<String> = events
        .iter()
        .map(|e| match e {
            hwh_logic::TimelineEvent::SoundCue { sound_id, .. } => format!("sound{}", sound_id),
            hwh_logic::TimelineEvent::Speak { char_id, .. } => format!("speak{}", char_id),
            hwh_logic::TimelineEvent::TitleCard { .. } => "title".into(),
            hwh_logic::TimelineEvent::WordReplace { .. } => "replace".into(),
            hwh_logic::TimelineEvent::Opaque { op, args, .. } => {
                format!("opaque{}:{}", op, args.join(","))
            }
            _ => "?".into(),
        })
        .collect();
    assert_eq!(
        kinds,
        vec![
            "sound1538".to_string(),
            "speak6".to_string(),
            "title".to_string(),
            "replace".to_string(),
            "opaque8:19,1".to_string(),
            "opaque12:3,1".to_string(),
            "opaque14:2,1,5".to_string(),
            "opaque77:1,2".to_string(),
        ]
    );
}

#[test]
fn malformed_args_are_errors_not_panics() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    let bad = hwh_hhi::Command {
        op: 18,
        args: vec!["14".into(), "garbage".into()],
        raw: b"<< 18 14 garbage >>".to_vec(),
    };
    let r = apply(&bad, 0, &mut state, &mut events, &mut cels, &mut host);
    assert_eq!(r, Err(hwh_logic::ApplyError::Malformed { op: 18 }));
}
