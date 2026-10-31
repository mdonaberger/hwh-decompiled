//! Pump law tests (ticket 006): tick arithmetic, u16 wraparound, and the
//! cited 30 Hz step constant.
//!
//! law: FUN_1098_015b (WmTimer @ 1098:015b, WM_TIMER ~30 fps) —
//! decomp/src/engine/window_manager.cpp:163-171; determinism: integer ticks
//! only, u16 wraparound is behavior (PLAN.md:25-31, readout 003 §1.4).

use hwh_host::{Pump, PUMP_PERIOD_MS, TICKS_PER_SECOND};

#[test]
fn constants_are_the_wm_timer_law() {
    assert_eq!(TICKS_PER_SECOND, 30, "FUN_1098_015b WM_TIMER ~30fps");
    // 1000/30 = 33.33 truncated: the same integer cadence the P0 window
    // demo pumped at (hwh-scene PUMP_MS = 33).
    assert_eq!(PUMP_PERIOD_MS, 33);
}

#[test]
fn step_advances_by_one_and_run_drives_exact_counts() {
    let mut pump = Pump::new();
    assert_eq!(pump.tick(), 0);
    assert_eq!(pump.step(), 1);
    assert_eq!(pump.step(), 2);
    assert_eq!(pump.run(30), 32, "one simulated second over the base");
    assert_eq!(pump.run(0), 32, "zero ticks is a no-op");
}

#[test]
fn tick_wraps_at_u16_like_the_engine_arithmetic() {
    let mut pump = Pump::at(u16::MAX - 2);
    assert_eq!(pump.step(), u16::MAX - 1);
    assert_eq!(pump.step(), u16::MAX);
    assert_eq!(pump.step(), 0, "u16 wraparound is behavior (PLAN.md:285)");
    assert_eq!(pump.step(), 1);
}

#[test]
fn pump_is_pure_integer_state_no_clock() {
    // Two pumps driven the same number of steps agree exactly — there is no
    // wall-clock input anywhere in the type.
    let mut a = Pump::new();
    let mut b = Pump::new();
    a.run(97);
    b.run(97);
    assert_eq!(a.tick(), b.tick());
}
