//! Timeline ORDER/counter gates (wave-1-era band; the law carrier is the
//! pilot evidence — readout 000/002 + `main16_raw.c`, cited per gate — the
//! band predates the src2 render): the golden tick constants as observed
//! values, the op-1 INLINE fire law's word counter (`min(words × 5, span)`
//! + the wrap-aware max against the cursor), and the fire/drain laws.
//!
//! `RESTAGE_DRAIN_TICKS` is a NAMED, never-applied constant.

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
