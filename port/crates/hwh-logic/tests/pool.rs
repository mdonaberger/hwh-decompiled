//! Pool-cap gates through the real dispatch path (ticket 007, G1.3): the
//! 101st rect queued in one time slice is refused with the exact law
//! string. law: hwh-host::host (window_manager.cpp:56 +
//! "Too_many_rects_in_one_time_slice", RECT_BATCH_CAP = 100).

mod common;

use common::cmd;
use hwh_logic::{apply, CelResolver, EngineState, EventLog};
use hwh_host::{HeadlessHost, TOO_MANY_RECTS};

#[test]
fn the_101st_move_in_one_slice_is_refused_through_dispatch() {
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
            pose: 1,
            mood: 0,
            z: 2,
        }],
    });
    // op 3 moves queue one rect each; no tick drains between them, so the
    // slice accumulates: 100 succeed, the 101st is the law refusal.
    for i in 0..100 {
        let r = apply(
            &cmd(3, &[6, 100 + i as i32, 50]),
            0,
            &mut state,
            &mut events,
            &mut cels,
            &mut host,
        );
        assert!(r.is_ok(), "rect {} refused early: {:?}", i + 1, r.err());
    }
    assert_eq!(host.rects_pending(), 100, "the slice holds exactly the cap");
    let r = apply(
        &cmd(3, &[6, 200, 50]),
        0,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    );
    let err = r.err().expect("the 101st rect must be refused");
    match err {
        hwh_logic::ApplyError::RectCap(s) => assert_eq!(s, TOO_MANY_RECTS),
        other => panic!("wrong error: {:?}", other),
    }
    assert_eq!(err.to_string(), "Too many rects in one time slice");

    // one WM_TIMER tick drains the batch (FUN_1098_015b) and the pool frees
    host.tick_once();
    assert_eq!(host.rects_pending(), 0);
    let r = apply(
        &cmd(3, &[6, 200, 50]),
        1,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    );
    assert!(r.is_ok(), "after the drain the queue accepts again: {:?}", r.err());
}
