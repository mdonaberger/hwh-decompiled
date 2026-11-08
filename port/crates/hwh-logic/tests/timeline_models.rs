//! Timeline ORDER/counter gates (wave-1-era band; the law carrier is the
//! pilot evidence — readout 000/002 + `main16_raw.c`, cited per gate — the
//! band predates the src2 render): the golden tick constants as observed
//! values, the op-1 INLINE fire law's word counter (min(words × 5, span)
//! with the wrap-aware max against the cursor), the fire/drain laws, the
//! op-table's STRICT AUDIO QUEUE serialization (ticket 002's owner
//! interjection), and the zero-cost surface-rider arms (readout 000 §2).
//!
//! `RESTAGE_DRAIN_TICKS` is a NAMED, never-applied constant.
//!
//! # Gates over the REAL RF clock
//!
//! The op-table's untested arms (round 72): parallel one-shots serialize
//! back-to-back in the strict audio queue while the VISUAL gate stays
//! their max; mid/end-text riders are visually free but still queue
//! serialized; surface riders cost nothing and enter no queue; an op-1
//! fires only after the REAL audio queue drains (owner ruling
//! 2026-11-05).

mod common;

use common::repo_root;
use hwh_hhi::Command;
use hwh_assets::SoundClock;
use hwh_logic::timeline::{
    action_fire_tick, is_soundtrack, Timeline, ACTION_WORD_TICKS, BEAT_SETTLE_TICKS,
    DEAD_AIR_LEAD_TICKS, EXIT_GAP_TICKS, OPENING_SPEECH_EPSILON, RESTAGE_DRAIN_TICKS,
    TICKS_PER_SECOND, TITLE_HOLD_TICKS, TITLE_PERSIST_TICKS, WALK_LEAD_TICKS,
};

/// The golden-anchor constants as OBSERVED values (readout 000 §1/§3 +
/// the walk's measured laws; `TICKS_PER_SECOND` from the host clock law).
/// Counter gate: each constant is the tick PRICE its law charges.
#[test]
fn golden_tick_constants_are_observed_values() {
    assert_eq!(TICKS_PER_SECOND, 30, "the engine tick rate (hwh_host clock law)");
    assert_eq!(TITLE_HOLD_TICKS, 60, "the title tail hold (tests/timeline.rs golden pair)");
    assert_eq!(TITLE_PERSIST_TICKS, u16::MAX, "the persistent title = forever (u16 saturation)");
    assert_eq!(WALK_LEAD_TICKS, 60, "the op-15 walk-in +60 lead (readout 002 §1/§2)");
    assert_eq!(EXIT_GAP_TICKS, 45, "the op-16 exit gap (readout 000)");
    assert_eq!(DEAD_AIR_LEAD_TICKS, 60, "the after-exit dead-air lead (readout 000)");
    assert_eq!(BEAT_SETTLE_TICKS, 50, "the unbound beat settle (readout 000)");
    assert_eq!(OPENING_SPEECH_EPSILON, 15, "the play's first speech epsilon (readout 000)");
    assert_eq!(ACTION_WORD_TICKS, 5, "the op-1 inline fire: 5 ticks per spoken word (§3.3)");
    assert_eq!(RESTAGE_DRAIN_TICKS, 15, "the restage drain (op18-14#3 corpus counter-case, +0)");
}

/// THE OP-1 INLINE FIRE LAW (readout 000 §3.3, main16_raw.c:32044's
/// per-op booking as re-derived): fire = speech_open +
/// min(words × ACTION_WORD_TICKS, span), maxed wrap-aware against the
/// cursor. Counter gate: the word counter and the span clamp.
#[test]
fn fire_tick_word_counter_and_span_clamp() {
    // 3 words × 5 = 15 ticks ahead of the window start.
    assert_eq!(action_fire_tick((100, 200), "one two three", 0), 115,
        "speech_open + words × 5 (100 + 15)");
    // 100 words → 500, but the span is 100 → the clamp wins.
    assert_eq!(action_fire_tick((100, 200), &"w ".repeat(100), 0), 200,
        "min(words × 5, span) — the fire never leaves the para window");
    // The cursor never moves BACKWARDS (R5, wrap-aware max).
    assert_eq!(action_fire_tick((100, 200), "one", 500), 500,
        "wrap_max(cursor, fire) — the drain cannot rewind the pump");
}

/// The fire arithmetic is 16-bit wrap-aware end to end (PLAN.md:285): a
/// window crossing 0x0000 still places the fire past its start, and a
/// cursor just past the fire (in wrapped distance) wins.
#[test]
fn fire_tick_wraps_through_zero() {
    // window.0 + 2×5 = 0xfffa; wrap-aware against cursor 0xfff8 (2 ahead).
    assert_eq!(action_fire_tick((0xfff0, 0x0010), "two words", 0xfff8), 0xfffa,
        "0xfff0 + 2×5 = 0xfffa across the wrap (span 0x20 > 10)");
    assert_eq!(action_fire_tick((0xfff0, 0x0010), "two words", 0xfffb), 0xfffb,
        "cursor 0xfffb is 1 past 0xfffa — inside the lower half → the cursor wins");
    assert_eq!(action_fire_tick((0xfff0, 0x0010), "two words", 0), 0,
        "0xfffa is 6 BEHIND 0 in wrapped space (≥ half-space away) → wrap_max keeps the cursor");
}

/// THE SOUNDTRACK CLASS TABLE as a counter law: the measured set (demo 1538
/// / 1544, 'Tango' 1014, bioclass 1026, the SCENES2.RF bank 1535..=1552)
/// blocks at the ENGINE rate; every other op-5 id is a ONE-SHOT at the file
/// rate. The ORDER gate is the boundary membership (1534 out, 1535 in,
/// 1552 in, 1553 out).
#[test]
fn soundtrack_class_boundaries() {
    assert!(is_soundtrack(1535) && is_soundtrack(1552), "the SCENES2.RF ambience bank");
    assert!(!is_soundtrack(1534) && !is_soundtrack(1553), "just outside the bank");
    assert!(is_soundtrack(1014) && is_soundtrack(1026), "the named scene/bioclass ids");
    assert!(!is_soundtrack(5), "an unknown one-shot id misclassifies FORWARD-logged, never silent");
}

/// THE FIRE/DRAIN LAWS on the executor cursor: `advance_to` is a wrap-aware
/// pump — time never moves backwards, and the cursor view stays exact.
#[test]
fn cursor_pump_never_rewinds() {
    let mut t = Timeline::at(100);
    t.advance_to(90);
    assert_eq!(t.tick(), 100, "the pump never moves time backwards (R5)");
    t.advance_to(30000);
    assert_eq!(t.tick(), 30000, "a forward jump lands exactly");
    t.advance_to(0);
    assert_eq!(t.tick(), 30000, "0 is 30000 BEHIND (≥ half-space) → the max keeps 30000");
    t.advance_to(50000);
    assert_eq!(t.tick(), 50000, "20000 ahead — inside the lower half → the pump advances");
    t.advance_to(0x8005);
    assert_eq!(t.tick(), 50000, "0x8005 is 48309 past 50000 — the backward half → the max keeps 50000");
}

/// The demo's op-5 command literal: `<< 5 id >>`.
fn cmd(op: u8, args: &[i32]) -> Command {
    Command {
        op,
        args: args.iter().map(|v| v.to_string()).collect(),
        raw: Vec::new(),
    }
}

/// The REAL RF sound clock (the measured per-id lengths live in the corpus).
fn clock() -> SoundClock {
    SoundClock::open(&repo_root().join("iso_extract"))
}

/// THE STRICT AUDIO QUEUE (ticket 002's owner interjection, module header):
/// TWO one-shots stamped at the SAME tick (demo title2's 1122+1123@3135)
/// NEVER run parallel — the second cue enters the serialized schedule at
/// the first cue's END (back-to-back), while the VISUAL line gate stays
/// their MAX (3135 + max(45, 39) = 3180 EXACT; a serialized-sum gate would
/// give 3219 and the golden pacing is pinned at 3180).
#[test]
fn op5_parallel_one_shots_serialize_back_to_back_never_parallel() {
    let mut t = Timeline::with_clock(clock());
    t.advance_to(3135);
    t.begin_line(true);
    assert_eq!(t.stamp_for(&cmd(5, &[1122]), true), 3135);
    assert_eq!(t.stamp_for(&cmd(5, &[1123]), true), 3135);
    let cues = t.audio_cues();
    assert_eq!(cues.len(), 2, "both one-shots are queued");
    assert_eq!((cues[0].tick, cues[0].sound_id, cues[0].ticks), (3135, 1122, 45),
        "the first cue owns the output from its stamp for its full length");
    assert_eq!((cues[1].tick, cues[1].sound_id), (3180, 1123),
        "the second starts at the first cue's END — never a parallel start");
    assert_eq!(t.audio_until(), 3135 + 45 + 39, "the queue runs 3135..3219");
    assert_eq!(t.stamp_for(&cmd(9, &[2, 0, 0]), true), 3180,
        "the VISUAL gate is the max (3180), never the serialized sum (3219)");
}

/// THE RIDER ARMS (readout 000 §1.4 + §2, ticket 002): a mid/end-text
/// one-shot (857/1111 riding past Gary's exit @4830) has ZERO VISUAL cost —
/// the cursor never moves — but its audio still enters the serialized
/// queue at the first free tick, so the two riders at the same tick run
/// back-to-back instead of simultaneously.
#[test]
fn op5_riders_are_visually_free_but_queue_serialized() {
    let mut t = Timeline::with_clock(clock());
    t.advance_to(4830);
    assert_eq!(t.stamp_for(&cmd(5, &[857]), false), 4830, "zero visual cost");
    assert_eq!(t.stamp_for(&cmd(5, &[1111]), false), 4830, "still zero cost");
    let cues = t.audio_cues();
    assert_eq!(cues.len(), 2);
    assert_eq!(cues[0].tick, 4830);
    assert_eq!(cues[1].tick, cues[0].tick + cues[0].ticks,
        "the rider queues at the first free tick (its sibling's end)");
    assert_eq!(t.audio_until(), cues[1].tick + cues[1].ticks);
    assert_eq!(t.tick(), 4830, "the cursor never waited on the queue");
}

/// THE SURFACE-RIDER ARMS (readout 000 §2: 13/17/8/12/14 zero-cost at the
/// cursor): no gate, no bed, NO AUDIO CUE — the op-5 queue law is op-5's
/// alone; these ops are retained verbatim and cost nothing.
#[test]
fn surface_riders_cost_nothing_and_enter_no_queue() {
    let mut t = Timeline::at(500);
    t.begin_line(true);
    for op in [8, 12, 13, 14, 17] {
        assert_eq!(t.stamp_for(&cmd(op, &[1, 2, 3]), true), 500,
            "op {op} rides the cursor verbatim");
    }
    assert!(t.audio_cues().is_empty(), "riders never enter the audio queue");
}

/// THE OWNER RULING (2026-11-05, the 005 t≈00:18 overlap): NOTHING
/// parallels — an action fires only after the REAL audio queue drains
/// (`real_audio_until`: actual sound cues + injected speech). LUT pacing
/// windows carry no audio and never hold an action. Without any bound
/// line the op-1 stamps at `wrap_max(cursor, real_audio_until)` — here a
/// queued one-shot holds the fire past the cursor.
#[test]
fn stamp_for_action_queues_behind_the_real_audio() {
    let mut t = Timeline::with_clock(clock());
    t.advance_to(4830);
    t.stamp_for(&cmd(5, &[857]), false);
    let queued = t.audio_until();
    assert!(queued > 4830, "the cue occupies the queue past the cursor");
    // The op-1 sits at a para tail: open the line, bind the window, cross
    // the text (speech_open = arrival + the play-open epsilon).
    t.begin_line(true);
    t.bind_para(Some((4830, 5000)), None);
    t.stamp_for(&cmd(7, &[6]), false);
    t.text_crossed();
    assert_eq!(t.stamp_for_action(Some("a")), queued,
        "the action queues behind the real audio (owner ruling 2026-11-05): \
         the word law lands early, the REAL queue end holds it");
    assert_eq!(t.tick(), queued, "the cursor rides to the stamp");
}
