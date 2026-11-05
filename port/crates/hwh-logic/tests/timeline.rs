//! Timeline gates (ticket 001): THE SEQUENTIAL EXECUTOR — the cursor laws
//! (timeline.rs module header): the head-gate max, the bed gating, the
//! title-tail hold, the exit gap + dead-air lead, the beat settle, the
//! window.end chain anchor, the state-op settle, u16 wrap discipline, and
//! the demo PARA-WINDOW law that survives (the LUT = the speech-duration
//! oracle, chain-anchored on window.end).
//!
//! THE RECONCILIATION TABLE (readout 000 §3, 36/36 within ±15) lives in
//! tests/reconciliation.rs — it walks the REAL demo.hhi through the REAL
//! executor and is the acceptance.

mod common;

use common::repo_root;
use hwh_hhi::Command;
use hwh_logic::timeline::{
    action_fire_tick, is_soundtrack, Timeline, ACTION_WORD_TICKS, BEAT_SETTLE_TICKS,
    DEAD_AIR_LEAD_TICKS, EXIT_GAP_TICKS, OPENING_SPEECH_EPSILON, RESTAGE_DRAIN_TICKS,
    TITLE_HOLD_TICKS, WALK_LEAD_TICKS,
};

fn cmd(op: u8, args: &[i32]) -> Command {
    Command {
        op,
        args: args.iter().map(|v| v.to_string()).collect(),
        raw: Vec::new(),
    }
}

/// The REAL RF sound clock (the measured table lives in the corpus).
fn clock() -> hwh_assets::SoundClock {
    hwh_assets::SoundClock::open(&repo_root().join("iso_extract"))
}

/// A timeline whose play-open epsilon is already consumed (a throwaway
/// 10-tick para) — for tests that exercise NON-first paras.
fn primed_at(tick: u16) -> Timeline {
    let start = tick.wrapping_sub(15);
    let mut t = Timeline::at(start);
    t.begin_line(true);
    t.bind_para(Some((start, start.wrapping_add(5))), None);
    t.stamp_for(&cmd(7, &[9]), false);
    t.text_crossed();
    t.close_line(true);
    t
}

#[test]
fn anchor_constants_match_the_readout_000_table() {
    assert_eq!(TITLE_HOLD_TICKS, 60, "title hold (durations.json school trio)");
    assert_eq!(WALK_LEAD_TICKS, 60, "walk-in lead = glide 45 + settle 15");
    assert_eq!(EXIT_GAP_TICKS, 45, "exit gap (Gary 4605 → P19 4650)");
    assert_eq!(DEAD_AIR_LEAD_TICKS, 60, "dead-air lead (P19 speech 4710)");
    assert_eq!(BEAT_SETTLE_TICKS, 50, "the beat settle (one fitted constant [VERIFY])");
    assert_eq!(OPENING_SPEECH_EPSILON, 15, "the play-open epsilon (residual 4 [VERIFY])");
    assert_eq!(ACTION_WORD_TICKS, 5, "the op-1 inline fire rate [VERIFY]");
    assert_eq!(RESTAGE_DRAIN_TICKS, 15, "named-but-unapplied (module header disposition)");
}

#[test]
fn soundtrack_class_table_is_the_measured_set() {
    // readout 000 §1.4: demo 1538/1544, 005 1014, bioclass 1026, the SCENES2
    // bank 1535..1552; everything else in the demo is a one-shot.
    for id in (1535..=1552).chain([1014, 1026]) {
        assert!(is_soundtrack(id), "{} is a soundtrack", id);
    }
    for id in [804, 848, 821, 1141, 916, 822, 857, 1122, 1123, 856, 1111, 960, 515, 509] {
        assert!(!is_soundtrack(id), "{} is a one-shot", id);
    }
}

/// A para bound to its LUT window completes at window.END (the chain
/// anchor); a pre-parsed para's speech opens at the arrival (+0 — the 14/19
/// demo law, readout 000 §1.5). The demo P5 window [1335,1470] through the
/// REAL baked table.
#[test]
fn para_completion_anchors_on_window_end_and_speech_opens_at_arrival() {
    let mut t = primed_at(1335);
    t.begin_line(true);
    let w = hwh_logic::para_window(
        "Could you hold on for a minute  Gary, I have another call.\r\r",
    )
    .map(|p| (p.start, p.end));
    assert_eq!(w, Some((1335, 1470)));
    t.bind_para(w, None);
    assert_eq!(t.stamp_for(&cmd(7, &[2]), false), 1335, "the op-7 stamps AT the cursor (the arrival 1335)");
    t.text_crossed();
    t.close_line(true);
    assert_eq!(t.tick(), 1470, "the line completes at the window end");
    let rec = t.lines.last().unwrap();
    assert_eq!(rec.speech_open, Some(1335), "pre-parsed +0 at arrival");
    assert_eq!(rec.kind, "para");
}

/// THE TITLE2 LAW: head one-shots are CONCURRENT channels — the gate is
/// their MAX, not their sum (3135 + max(1122 45, 1123 39) = 3180 EXACT;
/// a sum would give 3219) — and the tail title's hold 60 completes the line
/// (3240 EXACT).
#[test]
fn head_gate_pair_closes_at_max_and_title_tail_holds_60() {
    // The REAL RF clock backs the gate lengths (45/39 are MEASURED — the
    // clock-less `Timeline::at` rig measures them 0 and the pair never
    // gates). The cursor walks to the law stamp via advance_to.
    let mut t = Timeline::with_clock(clock());
    t.advance_to(3135);
    t.begin_line(true);
    assert_eq!(t.stamp_for(&cmd(5, &[1122]), true), 3135, "the gate is pending");
    assert_eq!(t.stamp_for(&cmd(5, &[1123]), true), 3135);
    assert_eq!(t.stamp_for(&cmd(9, &[2, 0, 0]), true), 3180, "gate = max(45, 39)");
    t.close_line(true);
    assert_eq!(t.tick(), 3240, "title hold 60 completes the line");
    assert_eq!(t.lines.last().unwrap().kind, "title");
}

/// THE L0 LAW (readout 000 §3 rows 1-3): the soundtrack bed registers its
/// full length WITHOUT moving the cursor — the title draws at arrival 0
/// (concurrent under the bed), the narrator speech opens at bed_end + the
/// opening epsilon (297 + 15 = 312), and the para completes at window.end
/// 885 (the chain anchor).
#[test]
fn bed_gates_speech_but_not_the_title_draw() {
    let mut t = Timeline::with_clock(clock());
    t.begin_line(true);
    assert_eq!(t.stamp_for(&cmd(5, &[1538]), false), 0, "the bed registers (no gate)");
    t.bind_para(Some((315, 885)), None);
    assert_eq!(t.stamp_for(&cmd(9, &[4, 0, 0]), false), 0, "the title draws at arrival");
    t.text_crossed();
    assert_eq!(t.open_window().unwrap().0, 312, "bed end + opening epsilon");
    t.close_line(true);
    assert_eq!(t.tick(), 885, "the para completes at the window end (the anchor)");
    assert_eq!(t.lines.last().unwrap().kind, "para");
}

/// THE EXIT LAW: a tail op-16 applies at the para's completion; the NEXT
/// line arrives +45 (exit gap) and its para speech opens +60 (dead-air
/// lead); its STATE OPS re-select at the ARRIVAL (P19's mood measured in
/// (4635,4665] = its arrival 4650 — not the speech open 4710).
#[test]
fn exit_gap_and_dead_air_lead_apply() {
    let mut t = Timeline::at(1095);
    t.begin_line(true);
    t.bind_para(Some((1095, 1200)), None);
    t.stamp_for(&cmd(7, &[2]), false);
    t.text_crossed();
    t.settle_speech();
    assert_eq!(t.tick(), 1200, "the tail blocker settles the para at its end");
    assert_eq!(t.stamp_for(&cmd(16, &[6, 0]), false), 1200);
    t.close_line(true);
    // Next line: arrival +45; state ops at the arrival; speech +60.
    t.begin_line(true);
    assert_eq!(t.tick(), 1245, "exit gap 45");
    assert_eq!(t.stamp_for(&cmd(2, &[3, 16]), false), 1245, "state op at the arrival");
    t.bind_para(Some((1290, 1335)), None);
    assert_eq!(t.stamp_for(&cmd(7, &[3]), false), 1245);
    t.text_crossed();
    assert_eq!(t.open_window().unwrap(), (1245 + 60, 1335), "dead-air lead 60");
}

/// THE WALK LAW: an op-15 line's speech opens at arrival + 60 (glide 45 +
/// settle 15) and its STATE OPS settle with the walk lead (arrival + 60 —
/// the glide must complete before the pose re-select; the v0 R4' green
/// value for P13's school rows).
#[test]
fn walk_line_speech_and_state_ops_settle_at_arrival_plus_60() {
    // P13 is the demo's 13th speech — the opening epsilon is long consumed
    // (the primed rig; a fresh timeline would add it and open at 3689).
    let mut t = primed_at(3614);
    t.begin_line(true);
    t.bind_para(Some((3675, 3765)), None);
    assert_eq!(t.stamp_for(&cmd(15, &[3, 237, 54, 0]), false), 3614);
    assert_eq!(
        t.stamp_for(&cmd(19, &[3, 2]), false),
        3614 + 60,
        "walk-line state ops settle at arrival + 60"
    );
    t.text_crossed();
    assert_eq!(t.open_window().unwrap().0, 3674, "speech at arrival + 60");
    t.close_line(true);
    assert_eq!(t.tick(), 3765, "the completion anchors on window.end");
}

/// THE BEAT LAW: an empty op-7 (no text, no title, no bed) completes at its
/// head-gate cursor + the 50 settle (readout 000 §3 residual 1 — the ONE
/// fitted constant). The REAL RF clock measures the sigh 822 at 21 ticks —
/// the reconciliation school chain needs it (3240 + 303 + 21 + 50 = 3614).
#[test]
fn unbound_beat_line_takes_head_gate_plus_settle() {
    let mut t = Timeline::with_clock(clock());
    t.begin_line(true);
    t.bind_para(None, None);
    assert_eq!(t.stamp_for(&cmd(7, &[6]), false), 0);
    assert_eq!(t.stamp_for(&cmd(5, &[822]), true), 0, "head gate pending");
    t.close_line(true);
    assert_eq!(
        t.tick(),
        21 + BEAT_SETTLE_TICKS,
        "the measured 21-tick sigh gate closes at the settle + the 50-tick beat settle"
    );
    assert_eq!(t.lines.last().unwrap().kind, "beat");
    assert!(
        t.take_notes().is_empty(),
        "822 resolves in the real clock — nothing to log"
    );
}

/// A para that misses text identity binds its FLOOR (the play's own LUT
/// minimum — zero-time lines are a BUG after ticket 001).
#[test]
fn floored_para_takes_its_floor() {
    let mut t = primed_at(0);
    t.begin_line(true);
    t.bind_para(None, Some(30));
    assert_eq!(t.stamp_for(&cmd(7, &[3]), false), 0);
    t.text_crossed();
    t.close_line(true);
    assert_eq!(t.lines.last().unwrap().kind, "para(floored)");
    assert_eq!(t.lines.last().unwrap().speech_open, Some(0));
    assert_eq!(t.tick(), 30, "speech_open + floor");
}

/// THE OP-1 INLINE LAW over the COMPUTED window: speech_open + min(words ×
/// 5, span). The v0 R6' shape kept (readout 000 §3.3 [VERIFY] rate).
#[test]
fn op1_inline_law_over_the_computed_window() {
    // The pure arithmetic keeps its golden anchors.
    assert_eq!(action_fire_tick((390, 585), "one two three four", 0), 390 + 20);
    let long = (0..50).map(|i| format!("w{}", i)).collect::<Vec<_>>().join(" ");
    assert_eq!(action_fire_tick((100, 200), &long, 0), 200, "clamps to the span");
    assert_eq!(action_fire_tick((390, 585), "a b", 700), 700, "never behind the cursor");
    // Through the executor: speech_open 15 (the play's first, +epsilon) +
    // min(4×5, 570).
    let mut t = Timeline::new();
    t.begin_line(true);
    t.bind_para(Some((315, 885)), None);
    t.stamp_for(&cmd(7, &[6]), false);
    t.text_crossed();
    assert_eq!(
        t.stamp_for_action(Some("one two three four")),
        15 + 20,
        "speech_open + words × 5"
    );
}

#[test]
fn an_op1_outside_any_para_rides_the_cursor() {
    // No window (no bound para yet) → rides at the cursor, like any rider.
    let mut t = Timeline::new();
    assert_eq!(t.stamp_for_action(Some("words here")), 0);
    assert_eq!(t.stamp_for_action(None), 0);
}

/// u16 wrap re-derived on the executor: the cursor near the wrap binds a
/// window across the 0 — the stamps wrap forward (never saturate); the
/// chain anchor wraps with them (PLAN.md:285).
#[test]
fn u16_wrap_is_behavior() {
    let mut t = Timeline::at(65530); // near the wrap
    t.begin_line(true);
    assert_eq!(t.stamp_for(&cmd(7, &[6]), false), 65530);
    t.bind_para(Some((20, 90)), None);
    t.text_crossed();
    t.close_line(true);
    assert_eq!(t.tick(), 90, "the para completes at its window end across the wrap");
    assert_eq!(t.lines.last().unwrap().completion, 90);
    assert_eq!(t.lines.last().unwrap().kind, "para");
}

/// The demo para-window keys stay normalized fixpoints (the binding seam).
#[test]
fn paras_normalize_their_keys() {
    for w in hwh_logic::PARA_WINDOWS {
        assert_eq!(
            hwh_logic::paras::normalize_para_text(w.key),
            w.key,
            "seg {} key is not normalized",
            w.seg
        );
    }
}

/// Events carry their stamps at the cursor (the emission surface kept).
#[test]
fn events_carry_tick_stamps() {
    let mut t = Timeline::new();
    t.begin_line(true);
    assert_eq!(t.stamp_for(&cmd(5, &[1122]), true), 0);
    assert_eq!(t.stamp_for(&cmd(13, &[1]), false), 0);
    assert_eq!(t.stamp_for(&cmd(17, &[0, 0]), false), 0);
    assert_eq!(t.stamp_for(&cmd(8, &[1]), false), 0);
}

// ---- LAW #6: the ACTN block on the voice open (scout-fseriallaws) -------

#[test]
fn actn_block_holds_the_next_voice_open_and_rebases_the_window() {
    // The sequential executor's job order: the finite action job
    // (fire + total) runs first; the next para's speech queues behind it —
    // the VOICE open waits (the visual open never moves), and an injected
    // para's window rebases onto the blocked voice open.
    let marker = (hwh_logic::paras::MARKER_BASE, hwh_logic::paras::MARKER_BASE + 300);
    let mut t = primed_at(2661);
    t.set_duration_injections([(marker, 300u16)].into_iter().collect());
    t.begin_line(true);
    // The line begins while the laugh (fire 2628, 72 ticks → 2700) is live
    // — the walk's begin_line snapshot.
    t.set_line_action_block(Some(2700));
    t.bind_para(Some(marker), None);
    assert_eq!(t.stamp_for(&cmd(7, &[12]), false), 2661, "the arrival never moves");
    t.text_crossed();
    assert_eq!(
        t.line_window().unwrap(),
        (2700, 3000),
        "the injected window rebases onto the blocked voice open"
    );
    assert_eq!(t.line_marker(), Some(marker));
    t.close_line(true);
    let rec = t.lines.last().unwrap();
    assert_eq!(rec.speech_open, Some(2661), "the VISUAL speech open never moves");
    assert_eq!(rec.voice_open, Some(2700), "the voice queues behind the action job");
    assert_eq!(rec.window, Some((2700, 3000)));
    assert_eq!(t.audio_until(), 3000, "the speech occupies the queue from the voice open");
    // A line WITHOUT the snapshot (the arming line itself) is unblocked.
    let mut t2 = primed_at(2628);
    t2.begin_line(true);
    // (no set_line_action_block — the laugh arms INSIDE this line)
    t2.bind_para(Some((2628, 2661)), None);
    t2.stamp_for(&cmd(7, &[6]), false);
    t2.text_crossed();
    t2.close_line(true);
    assert_eq!(
        t2.lines.last().unwrap().voice_open,
        Some(2628),
        "the arming line's own voice is not blocked"
    );
}
