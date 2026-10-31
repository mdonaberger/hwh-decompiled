//! Timeline stepping gates (ticket 007): the golden-anchor constants, the
//! school-trio drain replay (the one observable drain-law chain of the
//! demo capture), monotonic stamps on a mini play, and u16 wrap.
//! law: timeline.rs header — durations.json quotes + the WAV measurements.

use hwh_hhi::Command;
use hwh_logic::{
    DRAIN_TITLE_DELAY_TICKS, PARA_STEP_TICKS, TICKS_PER_SECOND, Timeline, TITLE_HOLD_TICKS,
    TimelineEvent,
};

fn cmd(op: u8, args: &[i32]) -> Command {
    Command {
        op,
        args: args.iter().map(|v| v.to_string()).collect(),
        raw: format!("<< {}{} >>", op, args.iter().map(|v| format!(" {}", v)).collect::<String>())
            .into_bytes(),
    }
}

#[test]
fn anchor_constants_match_the_golden_derivation() {
    // durations.json: "tick = 30 x seconds"
    assert_eq!(TICKS_PER_SECOND, 30);
    assert_eq!(hwh_host::TICKS_PER_SECOND, TICKS_PER_SECOND);
    // v0 uniform para step: ⌊30 × 125.0 s / 19 paras⌋ = 197
    assert_eq!(PARA_STEP_TICKS, (30.0_f64 * 125.0_f64 / 19.0_f64).floor() as u16);
    // school trio: "speech clear tick 3135, title2 at 3180 (sound 1122 =
    // 45 ticks, hold 60), school shot at 3240"
    assert_eq!(DRAIN_TITLE_DELAY_TICKS, 45);
    assert_eq!(TITLE_HOLD_TICKS, 60);
    // WAV corroboration: sound 1122 = 1.504 s → ⌊45.12⌋ = 45 ticks
    assert_eq!((1.504_f64 * 30.0).floor() as u16, DRAIN_TITLE_DELAY_TICKS);
}

#[test]
fn school_trio_drain_replays_the_golden_ticks() {
    // The demo's tail: para "Bye. Who does that Matt…" ends at the golden
    // tick 3135; `<< 18 68 0 >>` + sounds 1122/1123 + `<< 9 2 … >>` title;
    // school shot `<< 18 20 … >>`. Golden: title 3180, shot 3240 (VM ±2).
    let mut t = Timeline::new();
    // (the walk starts the para at t=0 for the mini play — offsets relative)
    let p = t.stamp_for(&cmd(7, &[3]));
    assert_eq!(p, 0, "para opens at the cursor");
    // para still open: stage ops defer to para_end + drain
    let s68 = t.stamp_for(&cmd(18, &[68, 0]));
    assert_eq!(s68, PARA_STEP_TICKS + DRAIN_TITLE_DELAY_TICKS, "18-68 at +45 after para");
    // sounds ride at the cursor
    assert_eq!(t.stamp_for(&cmd(5, &[1122])), s68);
    assert_eq!(t.stamp_for(&cmd(5, &[1123])), s68);
    // title applies at the (already advanced) cursor and sets the hold
    let title = t.stamp_for(&cmd(9, &[2, 0]));
    assert_eq!(title, s68);
    // the next stage op waits out the title hold
    let school = t.stamp_for(&cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]));
    assert_eq!(school, title + TITLE_HOLD_TICKS);
    // ratio check against the golden anchor: 45/45 and 60/60
    assert_eq!(school - title, 60);
}

#[test]
fn para_opens_and_stage_op_drains_after_it() {
    let mut t = Timeline::new();
    let p = t.stamp_for(&cmd(7, &[6]));
    assert_eq!(p, 0);
    // actionsets ride at the cursor mid-para (corpus: `<< 7 6 >>Bye. << 4 6 2 >>…`)
    assert_eq!(t.stamp_for(&cmd(4, &[6, 2])), 0);
    assert_eq!(t.stamp_for(&cmd(2, &[6, 3])), 0);
    // the next stage op closes the para and drains
    assert_eq!(t.stamp_for(&cmd(18, &[11, 1, 2, 122, 37, 2, 3, 4])), PARA_STEP_TICKS + DRAIN_TITLE_DELAY_TICKS);
    // a second para after that starts fresh
    let p2 = t.stamp_for(&cmd(7, &[2]));
    assert_eq!(p2, PARA_STEP_TICKS + DRAIN_TITLE_DELAY_TICKS);
    let s = t.stamp_for(&cmd(18, &[12, 1, 3, 156, 50, 1, 3, 4]));
    assert_eq!(s, p2 + PARA_STEP_TICKS + DRAIN_TITLE_DELAY_TICKS);
}

#[test]
fn stamps_are_monotonic_on_a_mini_play() {
    let mut t = Timeline::new();
    let seq = [
        cmd(18, &[14, 1, 6, 57, 42, 1, 3, 7]),
        cmd(5, &[1538]),
        cmd(9, &[4, 0]),
        cmd(7, &[0]),
        cmd(18, &[11, 1, 2, 122, 37, 2, 3, 4]),
        cmd(7, &[2]),
        cmd(2, &[2, 14]),
        cmd(17, &[0, 0]),
        cmd(18, &[68, 0]),
        cmd(5, &[1122]),
        cmd(9, &[2, 0]),
        cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]),
    ];
    let mut last = 0u16;
    let mut stamps = Vec::new();
    for c in &seq {
        let s = t.stamp_for(c);
        assert!(s >= last, "stamp {} went backwards from {}", s, last);
        last = s;
        stamps.push(s);
    }
    assert_eq!(stamps[0], 0, "the first shot stamps at tick 0");
    assert!(stamps.windows(2).all(|w| w[1] >= w[0]));
}

#[test]
fn u16_wrap_is_behavior() {
    // PLAN.md:285 — 16-bit wraparound. The cursor wraps; arithmetic wraps
    // with it. (Wrap-crossing comparisons are the P2 concern; the constant
    // arithmetic itself must wrap, not saturate.)
    let mut t = Timeline::at_for_test(65500);
    let stamp = t.stamp_for(&cmd(7, &[6])); // para opens at 65500
    assert_eq!(stamp, 65500);
    let next = t.stamp_for(&cmd(18, &[14, 0]));
    let expected = 65500u16.wrapping_add(PARA_STEP_TICKS).wrapping_add(DRAIN_TITLE_DELAY_TICKS);
    assert_eq!(next, expected, "para + drain wraps at 16 bits");
    assert_eq!(t.tick(), expected);
}

// test-only constructor on Timeline (wrap tests need a non-zero cursor)
trait AtForTest {
    fn at_for_test(tick: u16) -> Timeline;
}
impl AtForTest for Timeline {
    fn at_for_test(tick: u16) -> Timeline {
        let mut t = Timeline::new();
        t.advance_to(tick);
        t
    }
}

#[test]
fn events_carry_tick_stamps() {
    let mut t = Timeline::new();
    let _ = t.stamp_for(&cmd(7, &[6])); // para opens
    let stamp = t.stamp_for(&cmd(5, &[804]));
    let ev = TimelineEvent::SoundCue { tick: stamp, sound_id: 804 };
    match ev {
        TimelineEvent::SoundCue { tick, sound_id } => {
            assert_eq!((tick, sound_id), (0, 804));
        }
        _ => unreachable!(),
    }
}
