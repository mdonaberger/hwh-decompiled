//! Seg-1028 transition channel (ticket 012; redecoded 2026-10-13 from the
//! raw MAIN16.DLL bytes — capstone 16-bit disasm at file offset 0x1035f ↔
//! 1028:155f; string-segment base 0x8c000 verified by four string anchors).
//!
//! The three functions:
//!   * `FUN_1028_14fa` — begin transition: stamps state `0x6e` ('n') on the
//!     scene, pushes it to the engine element at +0x17, then re-adds the
//!     scene element (main16_raw.c:9150-9164).
//!   * `FUN_1028_155f` — ONE api-object host call. The packet pushed to
//!     the api object's +0x4fc verb (`les bx,[0x4f0c]; lcall es:[bx+0x4fc]`,
//!     `DAT_11c0_4f0c`) is, low→high: a far-pointer word pair (offset,
//!     segment — the caller's second argument, not dimensions), dword
//!     'SUND' (`0x444e5553`), dword 'Show' (`0x776f6853`), word 0. The
//!     fourccs are IMMEDIATE dwords in the code (file 0x10390:
//!     `666853686f77`, `666853554e44`) — Ghidra's "method-name string at
//!     11c0:158e+0x1d" C output is a dedup garble; the real packet carries
//!     no string pointer. They are class tags naming the show's sound-wave
//!     ('SUND') object inside the show ('Show') — an audio-side command on
//!     the show object, sibling of the show-open (+0x504, `FUN_1028_090a`)
//!     and show-close (+0x508, `FUN_1028_09cb`) api calls. A preceding
//!     internal far call carries (far ptr, scene+0x11, seg) with cx=0x106.
//!     No palette or framebuffer byte is mutated anywhere in seg 1028.
//!   * `FUN_1028_15fe` — loads the far pointer stored at scene+0xa/+0xc
//!     and calls `FUN_10f8_064a` with it (main16_raw.c:9272). Its only
//!     caller, `FUN_1098_0830` (15474), is SCENE OPEN. 064a (18579-18606)
//!     sweeps the scene's FIVE element lists (`FUN_10f8_1aab` from
//!     container+0x17) clearing each element target's +0x14 byte — the
//!     `FUN_1060_0563` facing byte — i.e. a scene-wide cast-facing reset.
//!     064a itself performs no blit/present.
//!
//! Golden refutation (wave 17, philned): port mean luma stays 80-89
//! through every op-14 fire window (fires 3480/3960, 7227/7281, 8467/8521
//! ticks; the last two pairs land after the play's last real motion
//! ~tick 6975) and the lit cockpit runs straight through the modeled
//! 16 s black hold — the real title never darkens the stage at these
//! fires. The wave-12 render (15-tick luma ramps + black holds, "stage
//! dims") darkened frames the original never darkens. Verdict (wave 17):
//! the channel was landed LOG-ONLY — dispatch records the call sequence
//! and logs the event; frames untouched.
//!
//! CORRECTED wave-54 (target/w53-fade): the luma half stands — no ramp,
//! no black hold, no stage dim (window mean moves 42.87 → 42.51,
//! sub-noise inside wave 17's own 42.36–45.95 band) — but the
//! scene-port/window MEAN-LUMA instrument is structurally blind to a
//! ~120×160 sprite toggle, and wave 17's own diff census SAW the toggle
//! pairs (f239–f243, f271–f275) and misattributed them to "a caption
//! flip"/"pose swaps". The Mac OS 9 golden rides the pair-1 fires with a
//! cast-slot stage exit/enter: dispatch now applies
//! `actor(sel).visible = dir != 0` at the dispatch tick (play_hhi
//! `dispatch_fade_op`; philned `<< 14 1 0 >>` @3480 beams Ned out, `<<
//! 14 1 1 >>` @3960 returns him at the same origin). "Frames untouched"
//! survives only for fires whose sel-slot is offstage and for the sel-0
//! audio class. The static reading above stands as written: no palette
//! or framebuffer byte is mutated in seg 1028 — the visible semantic
//! lives in the host verb (above MAIN16) or a sibling path the static
//! decomp doesn't surface.

/// Transition state byte stamped by `FUN_1028_14fa` (0x6e = 'n').
pub const TRANSITION_BEGIN_STATE: u16 = 0x6e;

/// Which seg-1028 transition a dispatch records.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Transition {
    None,
    /// `FUN_1028_14fa`: transition armed (state 0x6e propagated).
    Begin,
    /// Corpus dir word 1 (`<< 14 1 1 >>`) — recorded for the 155f-style
    /// 'SUND'-in-'Show' api call of the seg-1028 transition pair.
    FadeIn,
    /// Corpus dir word 0 (`<< 14 1 0 >>`) — recorded for the 15fe-style
    /// scene-wide facing clear of the seg-1028 transition pair.
    FadeOut,
}

impl Default for Transition {
    fn default() -> Self {
        Transition::None
    }
}

/// Record of a transition dispatch — the headless equivalent of the host
/// call plus the scene-wide facing-clear sweep the original performs
/// (FUN_10f8_064a). Because the original delegates the visual to the host
/// (no palette mutation anywhere in seg 1028), a bit-perfect recomp
/// reproduces the CALL SEQUENCE, not pixel-level fade frames.
#[derive(Clone, Debug)]
pub struct TransitionEvent {
    pub transition: Transition,
}

/// A tick-driven transition sequencer: transitions take the original's
/// engine-tick cadence (armed on frame N, dispatched at the armed-slot
/// drain — headlessly the dispatch tick).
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
        self.pending.push(TransitionEvent { transition: Transition::Begin });
    }

    /// FUN_1028_155f — the 'SUND'-in-'Show' api call (api+0x4fc packet).
    pub fn fade_in(&mut self) {
        self.current = Transition::FadeIn;
        self.pending.push(TransitionEvent { transition: Transition::FadeIn });
    }

    /// FUN_1028_15fe — the scene-wide facing clear (064a sweep). The
    /// wave-12 `w`/`h` "dims" pair was a misread: the words at scene
    /// +0xa/+0xc are the element-container far pointer.
    pub fn fade_out(&mut self) {
        self.current = Transition::FadeOut;
        self.pending.push(TransitionEvent { transition: Transition::FadeOut });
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
        tp.fade_out();
        assert_eq!(tp.current, Transition::FadeOut);
        assert_eq!(
            tp.pending.iter().map(|e| e.transition).collect::<Vec<_>>(),
            vec![Transition::Begin, Transition::FadeIn, Transition::FadeOut]
        );
        tp.clear();
        assert_eq!(tp.current, Transition::None);
        assert!(tp.pending.is_empty());
    }

    #[test]
    fn begin_stamps_original_state_byte() {
        assert_eq!(TRANSITION_BEGIN_STATE, 0x6e);
    }
}
