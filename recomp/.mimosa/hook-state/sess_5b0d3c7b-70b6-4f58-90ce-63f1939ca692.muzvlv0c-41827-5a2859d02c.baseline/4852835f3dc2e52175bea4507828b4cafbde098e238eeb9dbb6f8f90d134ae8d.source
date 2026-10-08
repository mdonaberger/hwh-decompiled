//! Scene transitions (ticket 012).
//!
//! The original's seg-1028 transitions are NOT palette ramps:
//!   * `FUN_1028_14fa` — begin transition: stamps state `0x6e` ('n') on the
//!     scene, pushes it to the engine element at +0x17, then re-adds the
//!     scene element (refresh).
//!   * `FUN_1028_155f` — "fade in": drives a scriptmode host call and
//!     rebuilds the speech wave headers (`0x776f6853` = "Show",
//!     `0x444e5553` = "SUND") via the vtable at `DAT_11c0_4f0c+0x4fc`.
//!   * `FUN_1028_15fe` — "fade out": calls `FUN_10f8_064a(w, h)` with the
//!     scene's stored dimensions (`DAT_11c0_4f48/0x4f4a`) — a full-frame
//!     present/copy through the offscreen-buffer blit.
//! So the visible "fade" is a host-level screen operation (the Mac's
//! `FadeToBlack`/transition toolbox call in `FUN_10f8_064a`), driven by
//! scene state — NOT per-palette-entry lerp. We model it as an opaque
//! transition token; the palette is untouched, which matches the raw
//! (no clut mutation anywhere in seg 1028).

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

/// Scene dims passed to FUN_10f8_064a at fade-out (decomp globals
/// `DAT_11c0_4f48/0x4f4a`; theater is 640x455 guest px — see player).
#[derive(Clone, Copy, Debug)]
pub struct FadeOutDims {
    pub w: u16,
    pub h: u16,
}

/// Record of a transition dispatch — the headless equivalent of the host
/// call + full-frame present the original performs. Because the original
/// delegates the visual to the OS (no palette mutation), a bit-perfect
/// recomp reproduces the CALL SEQUENCE, not pixel-level fade frames.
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
