// law: the tick pump — WmTimer @ 1098:015b (FUN_1098_015b, HH16.EXE), the
// WM_TIMER ~30fps animation tick — decomp/src/engine/window_manager.cpp:
// 163-171 (body: deferred rect-batch drain + palette-half reload; movement
// is the thing-VM FUN_1020_1412). Determinism laws (root PLAN.md:25-31,
// readout 003 §1.4): NO wall-clock reads in the gameplay path — the tick
// counter is integer state advanced by the pump, never Instant::now() —
// and 16-bit wraparound is behavior (u16 + wrapping ops).
//
// The pump is PURE: `Pump::step`/`Pump::run` advance ticks synchronously
// and are driven N-ticks-at-a-time by tests and the headless host. The only
// wall-clock contact allowed in this module is `sleep_one_tick`, a
// presentation-pacing helper for a future thread wrapper — it is NEVER
// called by logic and reads no clock.
#![allow(dead_code)]

/// Pump rate: the WM_TIMER ~30 fps law (FUN_1098_015b,
/// window_manager.cpp:163-171).
pub const TICKS_PER_SECOND: u32 = 30;

/// Integer millisecond period of one tick: 1000/30 = 33.33 → 33 ms, the
/// same integer cadence the P0 window demo used for its request_redraw
/// pump (`port/crates/hwh-app/src/bin/hwh-scene.rs`, PUMP_MS = 33).
pub const PUMP_PERIOD_MS: u64 = 33;

/// The tick source. `u16` on purpose: 16-bit wraparound is behavior
/// (PLAN.md:285 readout-003 §1.4 #4).
#[derive(Debug, Clone, Copy, Default)]
pub struct Pump {
    tick: u16,
}

impl Pump {
    pub fn new() -> Pump {
        Pump { tick: 0 }
    }

    /// A pump already at `tick` (wraparound tests; integer state only).
    pub fn at(tick: u16) -> Pump {
        Pump { tick }
    }

    /// Current tick (integer counter — NOT a wall clock).
    pub fn tick(&self) -> u16 {
        self.tick
    }

    /// Advance exactly one WM_TIMER tick, wrapping at 16 bits.
    pub fn step(&mut self) -> u16 {
        self.tick = self.tick.wrapping_add(1);
        self.tick
    }

    /// Drive `n` ticks synchronously (tests, headless playback); returns
    /// the tick after the last step.
    pub fn run(&mut self, n: u32) -> u16 {
        for _ in 0..n {
            self.step();
        }
        self.tick
    }
}

/// Presentation-pacing helper ONLY (a future realtime thread wrapper sleeps
/// this between steps). Logic must never call it: it touches the OS clock
/// domain, and the gameplay path is integer-only (PLAN.md:25-31).
pub fn sleep_one_tick() {
    std::thread::sleep(std::time::Duration::from_millis(PUMP_PERIOD_MS));
}
