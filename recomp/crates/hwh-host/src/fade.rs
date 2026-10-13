//! Scene transitions (ticket 012).
//!
//! The original's seg-1028 transitions are NOT palette ramps:
//!   * `FUN_1028_14fa` — begin transition: stamps state `0x6e` ('n') on the
//!     scene, pushes it to the engine element at +0x17, then re-adds the
//!     scene element (refresh).
//!   * `FUN_1028_155f` — "fade in": drives a scriptmode host call and
//!     rebuilds the speech wave headers (`0x776f6853` = "Show",
//!     `0x444e5553` = "SUND") via the vtable at `DAT_11c0_4f0c+0x4fc`.
//!   * `FUN_1028_15fe` — "fade out": loads the element-container far
//!     pointer at scene+0xa/+0xc and calls `FUN_10f8_064a` with it
//!     (main16_raw.c:9272; the caller at 15474 passes the scene far ptr
//!     `DAT_11c0_4f48/0x4f4a`). `064a` (18579-18606) is NOT a full-frame
//!     present/copy: it sweeps the scene's FIVE element lists
//!     (`FUN_10f8_1aab` from container+0x17, indices 0..4) and clears each
//!     element target's +0x14 byte (`*(*(elt+0x16)+0x14) = 0`, 18600-18602)
//!     — the `FUN_1060_0563` facing byte, i.e. fade-out resets the whole
//!     cast to initial facing. 064a itself performs no blit; the host-level
//!     visual (a Mac `FadeToBlack`-style toolbox transition) lives outside
//!     this call.
//! So the modeled surface is the begin stamp (0x6e) plus the scene-wide
//! facing-clear sweep — NOT per-palette-entry lerp. We model it as an
//! opaque transition token; the palette is untouched, which matches the
//! raw (no clut mutation anywhere in seg 1028).

/// Transition state byte stamped by `FUN_1028_14fa` (0x6e = 'n').
pub const TRANSITION_BEGIN_STATE: u16 = 0x6e;

/// Which seg-1028 transition is playing.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Transition {
    None,
    /// FUN_1028_14fa: transition armed (state 0x6e propagated).
    Begin,
    /// FUN_1028_155f: fade-in host call in flight.
    FadeIn,
    /// FUN_1028_15fe: fade-out (full-frame present of the scene dims).
    FadeOut,
}

impl Default for Transition {
    fn default() -> Self {
        Transition::None
    }
}

/// The two words `FUN_1028_15fe` loads from the scene record and passes to
/// `FUN_10f8_064a` (main16_raw.c:9272) — NOT dimensions: the call chain
/// treats the pair as a far pointer (offset/segment) to the scene's
/// element container, the five lists 064a sweeps. The headless model keeps
/// a 2×u16 carrier; the `w`/`h` field names are legacy from the misread.
#[derive(Clone, Copy, Debug)]
pub struct FadeOutDims {
    pub w: u16,
    pub h: u16,
}

/// Record of a transition dispatch — the headless equivalent of the host
/// call plus the scene-wide facing-clear sweep the original performs
/// (FUN_10f8_064a). Because the original delegates the visual to the OS
/// (no palette mutation), a bit-perfect recomp reproduces the CALL
/// SEQUENCE, not pixel-level fade frames.
#[derive(Clone, Debug)]
pub struct TransitionEvent {
    pub transition: Transition,
    pub dims: Option<FadeOutDims>,
}

/// A tick-driven transition sequencer: transitions take the original's
/// engine-tick cadence (armed on frame N, fades dispatched after).
#[derive(Default)]
pub struct TransitionPlayer {
    pub current: Transition,
    pub pending: Vec<TransitionEvent>,
}

impl TransitionPlayer {
    pub fn new() -> TransitionPlayer {
        TransitionPlayer::default()
    }

    /// FUN_1028_14fa — begin transition.
    pub fn begin(&mut self) {
        self.current = Transition::Begin;
        self.pending.push(TransitionEvent { transition: Transition::Begin, dims: None });
    }

    /// FUN_1028_155f — fade in (host speech-wave rebuild call).
    pub fn fade_in(&mut self) {
        self.current = Transition::FadeIn;
        self.pending.push(TransitionEvent { transition: Transition::FadeIn, dims: None });
    }

    /// FUN_1028_15fe — fade out with the scene's stored dims.
    pub fn fade_out(&mut self, w: u16, h: u16) {
        self.current = Transition::FadeOut;
        self.pending.push(TransitionEvent {
            transition: Transition::FadeOut,
            dims: Some(FadeOutDims { w, h }),
        });
    }

    pub fn clear(&mut self) {
        self.current = Transition::None;
        self.pending.clear();
    }
}

/// Headless consumption law for the op-14 transition channel (wave 12):
/// the frame brightness multiplier at `tick` for a fire schedule
/// `fires` — `(fire_tick, Transition)` pairs in fire-tick order (the
/// playback walk is monotone, so dispatch order is fire order). A
/// FadeOut ramps 1.0 → 0.0 across `ramp_ticks` from its fire tick and
/// holds black; a FadeIn ramps 0.0 → 1.0 across `ramp_ticks` and holds
/// bright; each fire restates the level, so `FadeOut; …; FadeIn`
/// reproduces the corpus blackout windows (philned beams the character
/// out before the narrator's "Two hours pass." time-skip and back in on
/// the return line). Fires after `tick` are not yet in effect; ramp 0
/// is the instant cut. The ORIGINAL's transition length is host-paced —
/// the Mac toolbox fade lives outside the modeled calls (module header)
/// and the .hhi op carries no duration argument — so the ramp width is
/// the caller's policy, not a decode constant.
pub fn fade_level_at(fires: &[(u64, Transition)], tick: u64, ramp_ticks: u64) -> f32 {
    debug_assert!(
        fires.windows(2).all(|w| w[0].0 <= w[1].0),
        "fires must be in fire-tick order"
    );
    let mut level = 1.0f32;
    for &(at, kind) in fires {
        if at > tick {
            break;
        }
        let into = tick - at;
        match kind {
            Transition::FadeOut => {
                level = if into < ramp_ticks {
                    1.0 - into as f32 / ramp_ticks as f32
                } else {
                    0.0
                };
            }
            Transition::FadeIn => {
                level = if into < ramp_ticks {
                    into as f32 / ramp_ticks as f32
                } else {
                    1.0
                };
            }
            Transition::Begin | Transition::None => {}
        }
    }
    level
}

    #[test]
    fn fade_level_ramps_and_holds_per_direction() {
        let fires = [(10, Transition::FadeOut), (30, Transition::FadeIn)];
        assert_eq!(fade_level_at(&fires, 9, 10), 1.0, "before the fire");
        assert_eq!(fade_level_at(&fires, 10, 10), 1.0, "ramp start = full");
        assert_eq!(fade_level_at(&fires, 15, 10), 0.5, "mid-ramp");
        assert_eq!(fade_level_at(&fires, 20, 10), 0.0, "black hold");
        assert_eq!(fade_level_at(&fires, 29, 10), 0.0, "still black");
        assert_eq!(fade_level_at(&fires, 30, 10), 0.0, "in-ramp start");
        assert_eq!(fade_level_at(&fires, 35, 10), 0.5, "mid in-ramp");
        assert_eq!(fade_level_at(&fires, 40, 10), 1.0, "bright hold");
        assert_eq!(fade_level_at(&fires, 99, 10), 1.0);
    }

    #[test]
    fn fade_level_edge_laws() {
        assert_eq!(fade_level_at(&[], 5, 10), 1.0, "no fires = no effect");
        let out = [(7, Transition::FadeOut)];
        assert_eq!(fade_level_at(&out, 7, 0), 0.0, "ramp 0 = instant cut");
        let inn = [(7, Transition::FadeIn)];
        assert_eq!(fade_level_at(&inn, 7, 0), 1.0, "ramp 0 = instant restore");
        let bright = [(7, Transition::FadeIn)];
        assert_eq!(
            fade_level_at(&bright, 6, 10),
            1.0,
            "before the fire = bright"
        );
        assert_eq!(
            fade_level_at(&bright, 18, 10),
            1.0,
            "completed fade-in holds bright"
        );
        let black = [(7, Transition::FadeOut), (9, Transition::FadeOut)];
        assert_eq!(
            fade_level_at(&black, 9, 10),
            1.0,
            "re-fire restarts the ramp"
        );
        assert_eq!(
            fade_level_at(&black, 20, 10),
            0.0,
            "black hold after the ramp"
        );
    }

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn transition_sequence_records_calls_in_order() {
        let mut tp = TransitionPlayer::new();
        tp.begin();
        tp.fade_in();
        tp.fade_out(640, 455);
        assert_eq!(tp.current, Transition::FadeOut);
        assert_eq!(
            tp.pending.iter().map(|e| e.transition).collect::<Vec<_>>(),
            vec![Transition::Begin, Transition::FadeIn, Transition::FadeOut]
        );
        assert_eq!(tp.pending[2].dims.unwrap().w, 640);
        tp.clear();
        assert_eq!(tp.current, Transition::None);
        assert!(tp.pending.is_empty());
    }

    #[test]
    fn begin_stamps_original_state_byte() {
        assert_eq!(TRANSITION_BEGIN_STATE, 0x6e);
    }
}
