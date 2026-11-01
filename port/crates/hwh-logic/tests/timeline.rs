//! Timeline gates (ticket 005): the readout-004 PARA-WINDOW law — the
//! golden op-18/title stamp table (§6), op-7 stamps at window starts, the
//! para-tail op-16 carrying the walk to 4830, the unbound op-7 note, and
//! u16 wrap re-derived on the window law.
//! law: timeline.rs header (R1'-R5) + paras.rs (the frozen window table).

use hwh_hhi::Command;
use hwh_logic::{
    para_window, DRAIN_TITLE_DELAY_TICKS, TICKS_PER_SECOND, Timeline, TITLE_HOLD_TICKS,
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

/// The demo para texts (the paras.rs keys, verbatim) — the tests drive the
/// SAME text-identity seam the walk uses.
fn speak(t: &mut Timeline, char_id: i16, text: &str) -> u16 {
    let c = cmd(7, &[char_id as i32]);
    t.stamp_for_speak(&c, Some(text))
}

#[test]
fn anchor_constants_match_the_golden_derivation() {
    // durations.json: "tick = 30 x seconds"
    assert_eq!(TICKS_PER_SECOND, 30);
    assert_eq!(hwh_host::TICKS_PER_SECOND, TICKS_PER_SECOND);
    // school trio: "speech clear tick 3135, title2 at 3180 (sound 1122 =
    // 45 ticks, hold 60), school shot at 3240"
    assert_eq!(DRAIN_TITLE_DELAY_TICKS, 45);
    assert_eq!(TITLE_HOLD_TICKS, 60);
    // WAV corroboration: sound 1122 = 1.504 s → ⌊45.12⌋ = 45 ticks — the
    // +45 gates the TITLE after the para-draining op-18 (R3'), NOT the
    // op-18 itself (all 7 golden op-18 onsets land at para END +0).
    assert_eq!((1.504_f64 * 30.0).floor() as u16, DRAIN_TITLE_DELAY_TICKS);
}

/// The readout-004 §6 projection table, replayed through the REAL timeline
/// with the REAL para texts: op-18 stamps 0/1035/1470/2025/2445/2715/2865/
/// 3135, title2 3180, scene-20 3240; op-7 stamps = the LINE ARRIVALS
/// (window.start − 60, readout 002 §1) — clamped forward to the cursor
/// where the previous stage op fired at the window start.
#[test]
fn golden_stamp_table_replays_through_the_window_law() {
    let mut t = Timeline::new();
    // op18-14#1 (open) + op9-T1: no para, no drain → both tick 0.
    assert_eq!(t.stamp_for(&cmd(18, &[14, 1, 6, 57, 42, 1, 3, 7])), 0);
    assert_eq!(t.stamp_for(&cmd(9, &[4, 0])), 0, "title 1 at tick 0");
    assert_eq!(t.stamp_for(&cmd(5, &[1538])), 0);

    // op-7 stamps = arrivals (readout 002 §1: window start − 60).
    assert_eq!(speak(&mut t, 6, "Hello, is this Lilly? This is Gary."), 870);
    assert_eq!(t.stamp_for(&cmd(18, &[11, 1, 2, 122, 37, 2, 3, 4])), 1035, "P2.end");
    assert_eq!(speak(&mut t, 2, "Oh, hi Gary. What's up?"), 1035, "P3 arrival 1035 = cursor");
    assert_eq!(speak(&mut t, 6, "I was...uh, just wondering, uh... if you would like to..."), 1140);
    assert_eq!(
        speak(&mut t, 2, "Could you hold on for a minute Gary, I have another call."),
        1275
    );
    assert_eq!(t.stamp_for(&cmd(18, &[12, 1, 3, 156, 50, 1, 3, 4])), 1470, "P5.end");
    assert_eq!(
        speak(&mut t, 3, "Hey, Lilly? This is Matt. I was calling to see if you wanted to come to the dance with me on Saturday."),
        1470,
        "P6 arrival 1410 is behind the cursor (P5.end = P6.start − 15)"
    );
    assert_eq!(speak(&mut t, 2, "Matt!!? I'd love to!"), 1650);
    assert_eq!(
        speak(&mut t, 3, "Great, babe. Saturday I'll pick you up at seven. See you at school tomorrow. Bye."),
        1740
    );
    assert_eq!(t.stamp_for(&cmd(18, &[11, 1, 2, 133, 48, 2, 3, 1])), 2025, "P8.end");
    assert_eq!(
        speak(&mut t, 2, "Bye! Gary, you still there? I have great news! Matt just asked me to the dance! This is wonderful, I've liked him forever!"),
        2025
    );
    assert_eq!(t.stamp_for(&cmd(18, &[14, 1, 6, 58, 50, 1, 3, 2])), 2445, "P9.end");
    assert_eq!(
        speak(&mut t, 6, "Oh. Well, I was just calling to ask for the homework in math."),
        2445
    );
    assert_eq!(t.stamp_for(&cmd(18, &[11, 1, 2, 127, 40, 2, 3, 14])), 2715, "P10.end");
    assert_eq!(
        speak(&mut t, 2, "I don't know, I don't do my homework. Call someone else."),
        2715
    );
    // THE decisive case: P11.end = 2865, 15 ticks BEFORE P12.start (2880) —
    // "para end", not "next para start" (readout 004 §3).
    assert_eq!(t.stamp_for(&cmd(18, &[14, 1, 6, 64, 40, 1, 3, 2])), 2865, "P11.end");
    assert_eq!(
        speak(&mut t, 6, "Bye. Who does that Matt think he is. He knew I was going to ask Lilly out. He makes me so mad!"),
        2865,
        "P12 arrival 2820 is behind the P11.end cursor — R5 keeps stamps forward"
    );
    // The school-trio drain chain: op18-68 at P12.end = 3135, then (sounds
    // ride) the title at +45 = 3180, then scene 20 after the 60 hold = 3240.
    assert_eq!(t.stamp_for(&cmd(18, &[68, 0])), 3135, "P12.end");
    assert_eq!(t.stamp_for(&cmd(5, &[1122])), 3135);
    assert_eq!(t.stamp_for(&cmd(5, &[1123])), 3135);
    assert_eq!(
        t.stamp_for(&cmd(9, &[2, 0])),
        3135 + DRAIN_TITLE_DELAY_TICKS,
        "title 2 = op18-68 stamp + the sound-1122 drain"
    );
    assert_eq!(
        t.stamp_for(&cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2])),
        3180 + TITLE_HOLD_TICKS,
        "scene 20 = title2 + hold (golden 3240, VM 3242 ≤ capture step)"
    );
}

/// The school half: op-7s bind the school windows at their ARRIVALS
/// (readout 002 §1); state ops fire at the window starts (or −45 after the
/// exit gap); the para-tail op-16s fire at window.end — the walk's final
/// tick 4830.
#[test]
fn school_paras_and_para_tail_op16_reach_4830() {
    let mut t = Timeline::new();
    // Fast-forward the phone half with the real sequence's end state:
    // scene 20 staged at 3240.
    t.advance_to(3240);
    // `<< 5 1544 >>` rides; the EMPTY beat para `<< 7 6 >>` is unbound —
    // it rides the current tick and logs a note (never a silent fallback).
    let empty = cmd(7, &[6]);
    assert_eq!(t.stamp_for_speak(&empty, Some("")), 3240, "empty beat para rides");
    assert_eq!(t.take_notes().len(), 1, "the miss is reported");
    assert_eq!(t.stamp_for(&cmd(5, &[822])), 3240);

    // School paras P13..P19 bind at their arrivals (window start − 60);
    // the walk advances the cursor to every stamp, so the tests do too.
    let p = speak(&mut t, 3, "Hey man, what's going on?");
    t.advance_to(p);
    assert_eq!(t.tick(), 3615, "P13 arrival");
    // The line's state ops fire at the window START (readout 002 §1).
    assert_eq!(t.stamp_for(&cmd(15, &[3, 237, 54, 0])), 3615, "the move rides the arrival");
    assert_eq!(t.stamp_for(&cmd(19, &[3, 2])), 3675);
    let p = t.stamp_for(&cmd(2, &[3, 4]));
    t.advance_to(p);
    assert_eq!(t.tick(), 3675);
    let p = speak(
        &mut t,
        6,
        "You should know! You stole Lilly! You are my friend, why would you do that?",
    );
    t.advance_to(p);
    assert_eq!(t.tick(), 3705, "P14 arrival");
    let p = t.stamp_for(&cmd(4, &[6, 2]));
    t.advance_to(p);
    let p = t.stamp_for(&cmd(2, &[6, 3]));
    t.advance_to(p);
    assert_eq!(t.tick(), 3765);
    let p = speak(&mut t, 3, "Hey man, I'm sorry. I didn't know it was so important.");
    t.advance_to(p);
    assert_eq!(t.tick(), 3885);
    let p = t.stamp_for(&cmd(2, &[3, 11]));
    t.advance_to(p);
    let p = t.stamp_for(&cmd(4, &[3, 1]));
    t.advance_to(p);
    assert_eq!(t.tick(), 3945);
    let p = speak(&mut t, 6, "Okay, we're cool. I just want to stay friends.");
    t.advance_to(p);
    assert_eq!(t.tick(), 4035);
    let p = t.stamp_for(&cmd(4, &[6, 0]));
    t.advance_to(p);
    let p = t.stamp_for(&cmd(2, &[6, 6]));
    t.advance_to(p);
    assert_eq!(t.tick(), 4095);
    let p = speak(&mut t, 3, "Me too!");
    t.advance_to(p);
    assert_eq!(t.tick(), 4170);
    let p = speak(
        &mut t,
        6,
        "Oh, by the way. As long as we're still friends, I think I should tell you that I signed you up to clean out the rat cages in biology class. I'll see you later.",
    );
    t.advance_to(p);
    assert_eq!(t.tick(), 4200);
    let p = t.stamp_for(&cmd(2, &[6, 11]));
    t.advance_to(p);
    assert_eq!(t.tick(), 4260);
    // P18's para-tail cast op: applied at the para's speech completion
    // (FUN_1158_2daa +0x92) = window.end 4605, closing the para.
    assert_eq!(t.stamp_for(&cmd(16, &[6, 0])), 4605, "op-16 at P18.end — Gary's exit");
    t.advance_to(4605);
    // P19 binds AFTER the footsteps gap (4605 → 4710): arrival 4650, and
    // its state ops fire at window_start − 45 = 4665 (the exit-gap fire,
    // readout 002 §1: Matt's mood-16 re-select measured in (4635,4665]).
    let p = speak(
        &mut t,
        3,
        "Let's see how much he likes peanut butter in his track shoes.",
    );
    t.advance_to(p);
    assert_eq!(t.tick(), 4650, "P19 arrival");
    assert_eq!(t.stamp_for(&cmd(2, &[3, 16])), 4665, "the exit-gap fire: 4710 − 45");
    t.advance_to(4665);
    assert_eq!(t.stamp_for(&cmd(16, &[3, 0])), 4830, "op-16 at P19.end — the walk's final tick");
    t.advance_to(4830); // the walk advances the cursor to each stamp
    // The trailing sounds ride the completed para's tick.
    assert_eq!(t.stamp_for(&cmd(5, &[857])), 4830);
    assert_eq!(t.stamp_for(&cmd(5, &[1111])), 4830);
    assert_eq!(t.tick(), 4830);
}

/// R1' via the public lookup: the walk's exact accumulation of P5 (op-17
/// surface "minute " interpolated between the Text spans) binds.
#[test]
fn op17_surface_interpolation_binds_through_the_real_seam() {
    let w = para_window("Could you hold on for a minute  Gary, I have another call.\r\r")
        .expect("P5 binds");
    assert_eq!((w.start, w.end), (1335, 1470));
}

/// Actionsets/sounds/poses ride INSIDE an open para at the current tick
/// (R4); a mid-para op-16 without a para rides too (the corpus has none —
/// the law keeps the default).
#[test]
fn non_stage_ops_ride_the_cursor() {
    let mut t = Timeline::new();
    let p = speak(
        &mut t,
        2,
        "Bye! Gary, you still there? I have great news! Matt just asked me to the dance! This is wonderful, I've liked him forever!",
    );
    t.advance_to(p); // the walk advances the cursor to each stamp
    assert_eq!(p, 1965, "P9 opens at its ARRIVAL (2025 − 60, readout 002 §1)");
    assert_eq!(t.stamp_for(&cmd(5, &[821])), 1965, "sound rides the arrival");
    // State ops fire at the window start (readout 002 §1), advancing the
    // cursor (R5); a mid-para op-16 without a para rides too (the corpus
    // has none — the law keeps the default).
    assert_eq!(t.stamp_for(&cmd(2, &[2, 14])), 2025, "mood fires at the window start");
    assert_eq!(t.stamp_for(&cmd(4, &[6, 2])), 2025, "facing fires at the window start");
    // The para is still open: the next stage op still fires at its END.
    assert_eq!(t.stamp_for(&cmd(18, &[14, 1, 6, 58, 50, 1, 3, 2])), 2445);
}

/// Stamps stay monotonic across a representative stream (R5).
#[test]
fn stamps_are_monotonic_on_a_mini_play() {
    let mut t = Timeline::new();
    let seq: Vec<(Command, Option<&str>)> = vec![
        (cmd(18, &[14, 1, 6, 57, 42, 1, 3, 7]), None),
        (cmd(5, &[1538]), None),
        (cmd(9, &[4, 0]), None),
        (cmd(7, &[0]), None), // unbound through the command-only path
        (cmd(7, &[6]), Some("Hello, is this Lilly? This is Gary.")),
        (cmd(18, &[11, 1, 2, 122, 37, 2, 3, 4]), None),
        (cmd(7, &[2]), Some("Oh, hi Gary. What's up?")),
        (cmd(2, &[2, 14]), None),
        (cmd(17, &[0, 0]), None),
        (cmd(18, &[68, 0]), None),
        (cmd(5, &[1122]), None),
        (cmd(9, &[2, 0]), None),
        (cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]), None),
    ];
    let mut stamps = Vec::new();
    for (c, text) in &seq {
        let s = match text {
            Some(text) => t.stamp_for_speak(c, Some(text)),
            None => t.stamp_for(c),
        };
        stamps.push(s);
        t.advance_to(s);
    }
    assert_eq!(stamps[0], 0, "the first shot stamps at tick 0");
    assert!(stamps.windows(2).all(|w| w[1] >= w[0]), "monotonic: {:?}", stamps);
    assert_eq!(stamps[3], 0, "the unbound op-7 rides tick 0");
    assert_eq!(stamps[4], 870, "P2 opens at its arrival (930 − 60)");
    assert_eq!(stamps[5], 1035, "P2.end");
    assert_eq!(stamps[6], 1035, "P3 opens at its arrival (1095 − 60 = cursor)");
    assert_eq!(stamps[7], 1095, "mood fires at the window start (advances the cursor)");
    assert_eq!(stamps[8], 1095, "word-replace rides the advanced cursor");
    assert_eq!(stamps[9], 1200, "P3.end");
    assert_eq!(stamps[10], 1200);
    assert_eq!(stamps[11], 1245, "title = 1200 + drain 45");
    assert_eq!(stamps[12], 1305, "scene = title + hold 60");
    // the unbound op-7 through the text path logged its note
    assert_eq!(t.take_notes().len(), 1);
}

/// u16 wrap re-derived on the window law: the cursor near the wrap binds a
/// window whose start lies across the 0 — the stamps wrap forward (never
/// saturate); the drain and hold arithmetic wrap with them (PLAN.md:285).
#[test]
fn u16_wrap_is_behavior() {
    let mut t = Timeline::at_for_test(65000);
    // P2's arrival (930 − 60 = 870) is wrap-forward from 65000.
    let p = speak(&mut t, 6, "Hello, is this Lilly? This is Gary.");
    assert_eq!(p, 870, "arrival across the wrap is forward in 16-bit space");
    let s68 = t.stamp_for(&cmd(18, &[68, 0]));
    assert_eq!(s68, 1035, "para end wraps with it");
    let title = t.stamp_for(&cmd(9, &[2, 0]));
    assert_eq!(title, 1035u16.wrapping_add(DRAIN_TITLE_DELAY_TICKS), "drain wraps");
    let school = t.stamp_for(&cmd(18, &[20, 1, 6, 116, 59, 1, 0, 2]));
    assert_eq!(school, title.wrapping_add(TITLE_HOLD_TICKS), "hold wraps");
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
    let p = speak(&mut t, 6, "Hello, is this Lilly? This is Gary.");
    t.advance_to(p); // the walk advances the cursor to each stamp
    let stamp = t.stamp_for(&cmd(5, &[804]));
    let ev = TimelineEvent::SoundCue { tick: stamp, sound_id: 804 };
    match ev {
        TimelineEvent::SoundCue { tick, sound_id } => {
            assert_eq!((tick, sound_id), (870, 804), "the sound rides the arrival");
        }
        _ => unreachable!(),
    }
}
