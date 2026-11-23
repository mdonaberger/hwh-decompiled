//! The tick law: `ticks = floor(frames × 30 / rate)`.
//!
//! THE duration contract of the whole port (snd.rs `frames_to_ticks`,
//! hwh-app `SynthAudio::duration_ticks`, the executor's speech windows):
//! audio is frames at the engine's own rate; the timeline is 30 ticks/s;
//! the conversion floors. This module is the canonical statement + tests;
//! every other carrier must match it bit-for-bit.

/// The law. `sample_rate == 0` → 0 (defensive; no caller passes it).
pub fn frames_to_ticks(frames: u32, sample_rate: u32) -> u32 {
    if sample_rate == 0 {
        return 0;
    }
    ((frames as u64 * 30) / sample_rate as u64) as u32
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn one_second_is_thirty_ticks_at_any_rate() {
        for rate in [8_000, 11_025, 22_050, 44_100, 48_000] {
            assert_eq!(frames_to_ticks(rate, rate), 30, "rate {rate}");
        }
    }

    #[test]
    fn floors_exactness() {
        // 22050 Hz: 735 frames = 1 tick exactly (735×30 = 22050).
        assert_eq!(frames_to_ticks(735, 22_050), 1);
        // 734 frames floor to 0 — sub-tick audio is not a tick.
        assert_eq!(frames_to_ticks(734, 22_050), 0);
        // 22050 frames = exactly 30 ticks; 22049 floors to 29.
        assert_eq!(frames_to_ticks(22_050, 22_050), 30);
        assert_eq!(frames_to_ticks(22_049, 22_050), 29);
        // 44100 Hz: 44100 frames = 30 ticks; 1470 frames = 1 tick.
        assert_eq!(frames_to_ticks(44_100, 44_100), 30);
        assert_eq!(frames_to_ticks(1_470, 44_100), 1);
    }

    #[test]
    fn large_values_do_not_overflow_u32() {
        // 10 minutes of 48 kHz audio: frames×30 needs u64 headroom.
        let frames = 48_000 * 600;
        assert_eq!(frames_to_ticks(frames, 48_000), 30 * 600);
    }

    #[test]
    fn zero_and_defensive_inputs() {
        assert_eq!(frames_to_ticks(0, 22_050), 0);
        assert_eq!(frames_to_ticks(0, 0), 0);
        assert_eq!(frames_to_ticks(1_000, 0), 0);
    }
}
