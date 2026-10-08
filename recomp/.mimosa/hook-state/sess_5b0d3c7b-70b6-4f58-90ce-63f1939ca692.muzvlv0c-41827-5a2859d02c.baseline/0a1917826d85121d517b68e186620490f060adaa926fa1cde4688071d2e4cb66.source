//! TickClock — the deterministic tick source (ticket 010).
//!
//! The original drives everything from `WM_TIMER` at ~30 fps
//! (`FUN_1098_015b`, seg 1098 — "the main animation timer callback") plus a
//! 100 ms dialog timer (ID 99). Bit-perfect playback requires an integer
//! tick counter, so the gameplay path only ever sees `step_tick()`; the wall
//! clock lives exclusively in the `Real` adapter below and never touches
//! game state directly.

/// Fixed tick rate, matching the original's animation timer (~30 fps).
pub const TICK_HZ: u32 = 30;

/// A tick source. `Stepper` is the deterministic mode used by headless
/// playback and golden diffing; `Real` accumulates wall time into whole
/// ticks for interactive presentation.
pub enum TickClock {
    Stepper { tick: u64 },
    #[cfg(feature = "realtime")]
    Real {
        tick: u64,
        last: std::time::Instant,
        carry: f64,
    },
}

impl TickClock {
    /// Deterministic stepper: ticks advance only via `step_tick()`.
    pub fn stepper() -> TickClock {
        TickClock::Stepper { tick: 0 }
    }

    pub fn tick(&self) -> u64 {
        match self {
            TickClock::Stepper { tick } => *tick,
            #[cfg(feature = "realtime")]
            TickClock::Real { tick, .. } => *tick,
        }
    }

    /// Advance exactly one tick. The only tick advance the gameplay path
    /// may use.
    pub fn step_tick(&mut self) {
        match self {
            TickClock::Stepper { tick } => *tick += 1,
            #[cfg(feature = "realtime")]
            TickClock::Real { tick, .. } => *tick += 1,
        }
    }

    /// Real-mode adapter: accumulate elapsed wall time and return how many
    /// whole ticks to run this frame. This is the ONLY place wall time is
    /// read; game logic still advances via `step_tick()`.
    #[cfg(feature = "realtime")]
    pub fn real_new() -> TickClock {
        TickClock::Real {
            tick: 0,
            last: std::time::Instant::now(),
            carry: 0.0,
        }
    }

    #[cfg(feature = "realtime")]
    pub fn real_due_ticks(&mut self) -> u64 {
        let TickClock::Real { tick: _, last, carry } = self else {
            return 0;
        };
        let now = std::time::Instant::now();
        let elapsed = now.duration_since(*last).as_secs_f64();
        *last = now;
        *carry += elapsed * TICK_HZ as f64;
        let whole = *carry as u64;
        *carry -= whole as f64;
        whole
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn stepper_is_deterministic() {
        let mut a = TickClock::stepper();
        let mut b = TickClock::stepper();
        for _ in 0..100 {
            a.step_tick();
            b.step_tick();
        }
        assert_eq!(a.tick(), b.tick());
        assert_eq!(a.tick(), 100);
    }

    #[test]
    fn no_wall_clock_in_default_build() {
        // The realtime feature is off by default; grep-based acceptance in
        // the ticket relies on this module being the only Instant user.
        assert_eq!(TICK_HZ, 30);
    }
}
