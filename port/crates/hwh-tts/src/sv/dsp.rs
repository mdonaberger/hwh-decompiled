//! The SVctl32 sample-stage DSP law (ticket L9 scope 3), as far as the
//! binary proves it.
//!
//! CORRECTION to the L6 model: the per-sample synthesis core is NOT x87 —
//! it is pure 16-bit INTEGER arithmetic with 16.16 fixed-point coefficient
//! ramps (SVctl32 .text+0x1c006298, the buffer-filling function the timer
//! pump drives; the x87 census L6 reported sits in the param-side functions
//! 0x1c008150+). This module transcribes the two laws the listing pins
//! completely — the second-order resonator section and the 26-bit phase
//! accumulator/excitation mix — and states exactly what remains undecoded
//! before `speak` may render real audio.
//!
//! # Arithmetic convention used throughout (proven by code sense)
//!
//! The binary's one-operand `imul r16/m16` is followed by `shld dx, ax, n`
//! and `ror eax/edx, 0x10` patterns that read BOTH registers as the FULL
//! 32-bit product (e.g. `ror eax,16; sub ax,cx` consumes the product's high
//! word — impossible if EDX:EAX held stale halves). The resonator output
//! would be noise under any other model, so the full-product model is the
//! one this code shipped with.
//!
//! Consequences used below: after `p = x * coeff` (both i16):
//! - `shld dx, ax, n` computes `((p_low16 << n) | ((p as u32) >> (16-n))) & 0xffff`
//!   (dx_old = the product's own low half, since edx = the full product);
//! - `ror r, 16` puts the product's HIGH word into the register's low half.
//!
//! # The resonator section (every formant bank stage, e.g. .text+0x64b9)
//!
//! State block at ctx offset `N` (all word fields unless noted):
//! - `N+0x00` y1, `N+0x02` y2 (the two delay-line outputs)
//! - `N+0x04` coeff ramp accumulator A (dword, 16.16; low word = coeff a1)
//! - `N+0x08` ramp delta A (dword, added to A every sample)
//! - `N+0x0a` coeff ramp accumulator B (dword; low word = coeff a2)
//! - `N+0x0e` ramp delta B (dword)
//!
//! One step, transcribed from .text+0x64b9-0x650c (state N=0x242):
//! ```text
//! y2  = y1                                  ; word[0x244] = ax
//! p1  = (y1 - input) * a1                   ; sub ax,cx; imul
//! p2  = (p1_high16 - input) * a2            ; ror eax,16; sub ax,cx; imul
//! t2  = ((p2_low16 << 1) | bit15(p2))       ; shld dx, ax, 1
//! out = (input - t2) + p2_high16            ; sub cx,dx; ror edx,16; add cx,dx
//! y1  = out
//! accA += deltaA; accB += deltaB            ; per-sample coefficient ramps
//! ```
//! (The first `shld dx, ax, 2` result t1 is dead — overwritten by the second
//! imul — and the port drops it the same way.)
//!
//! # The excitation phase law (.text+0x63f4-0x6466)
//!
//! ```text
//! phase = (phase + increment) & 0x03ff_ffff      ; 26-bit accumulator
//! i     = (phase >> 16) * 2                      ; word index into wave tables
//! ch1   = shldmix(table_a[i] * gain_a)
//! ch2   = shldmix(table_b[i] * gain_b)
//! t     = shldmix((ch1 + ch2) * gain_c)
//! pitchramp += pitchdelta                        ; dword ramp 0x27c += 0x280
//! amp_pair = t < 0 ? (0x29e, 0x2a6) : (0x2a2, 0x2aa)   ; cmp dx,0; jge
//! ```
//! where `shldmix(p)` = `((p_low16 << 1) | bit15(p)) & 0xffff` as i16.
//!
//! # The honest gap (why `speak` still refuses real text)
//!
//! The per-sample PARAMETER STREAM format is not decoded: the loop chases a
//! moving word pointer (`lodsw` from ctx+0x2ea, .text+0x6512-0x6518) whose
//! backing buffers are the 18 interpolation buffers fn+0x08 maintains, but
//! the word→parameter mapping and the frame-boundary pointer rewiring
//! (.text+0x6319-0x63f3 init, + the fn+0x08 hub permutation 0x1c204e67)
//! are not pinned. Rendering before that decode would mean inventing the
//! audio — the engine refuses instead ([`SynthGate::render`]).

/// One second-order resonator section with per-sample 16.16 coefficient ramps.
///
/// Field offsets in the doc comment refer to the synth ctx layout
/// (e.g. `Resonator` instances mirror ctx+0x1b6/+0x1de/+0x1ca/+0x206/+0x1f2/
/// +0x21a/+0x242...). The engine runs several banks of these (cascade vs
/// parallel selected by the rate flag 0x0200_0000, .text+0x6529-0x6646).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Resonator {
    /// y1 (word, ctx+N+0x00).
    pub y1: i16,
    /// y2 (word, ctx+N+0x02).
    pub y2: i16,
    /// Coefficient ramp accumulator A (dword 16.16; N+0x04).
    pub acc_a: i32,
    /// Coefficient ramp delta A (dword; N+0x08).
    pub delta_a: i32,
    /// Coefficient ramp accumulator B (dword 16.16; N+0x0a).
    pub acc_b: i32,
    /// Coefficient ramp delta B (dword; N+0x0e).
    pub delta_b: i32,
}

/// `shldmix(p)` — the binary's `imul r16` + `shld dx, ax, n` truncation:
/// `((p_low16 << n) | ((p as u32) >> (16 - n))) & 0xffff`, read as i16.
#[must_use]
fn shldmix(p: i32, n: u32) -> i16 {
    let low = (p as u16) as u32;
    let high_shift = ((p as u32) >> (16 - n)) & 1; // only bit (15) survives
    let v = ((low << n) | high_shift) & 0xffff;
    v as u16 as i16
}

impl Resonator {
    /// A zeroed section (the buffer init zeroes the state words and the
    /// accumulators before each utterance — .text+0x6333-0x6399 stores eax=0
    /// to 0x1b6/0x1ca/0x1de/0x1f2/0x206/0x21a/0x22e/0x242/0x256/0x290/0x288/
    /// 0x298/0x2b0/0x302 and word 0x2b4).
    #[must_use]
    pub const fn zeroed() -> Self {
        Resonator { y1: 0, y2: 0, acc_a: 0, delta_a: 0, acc_b: 0, delta_b: 0 }
    }

    /// Current a1 = low word of the ramp accumulator (the binary reads
    /// `word[N+8]` = the low half of dword[N+4]).
    #[must_use]
    pub fn a1(&self) -> i16 {
        self.acc_a as i16
    }

    /// Current a2 = low word of the B accumulator (word[N+0x0c] of dword[N+0x0a]).
    #[must_use]
    pub fn a2(&self) -> i16 {
        self.acc_b as i16
    }

    /// One sample step with `input`; returns the new output y1. The
    /// arithmetic mirrors .text+0x64b9-0x650c instruction-for-instruction
    /// (see the module docs) — including the truncating 16-bit wraps.
    #[must_use]
    pub fn step(&mut self, input: i16) -> i16 {
        self.y2 = self.y1; // .text+0x64bf
        let a1 = i32::from(self.a1());
        let a2 = i32::from(self.a2());
        // .text+0x64c6/0x64c9: p1 = (y1 - input) * a1
        let p1 = i32::from(self.y1.wrapping_sub(input)) * a1;
        // .text+0x64d5-0x64db: ror eax,16 -> p1 high word; sub ax, cx
        let p1h = (p1 >> 16) as i16;
        // .text+0x64de/0x64e5: p2 = (p1h - input) * a2; shld dx,ax,1
        let p2 = i32::from(p1h.wrapping_sub(input)) * a2;
        let t2 = shldmix(p2, 1);
        // .text+0x64ea-0x64f3: sub cx,dx; ror edx,16; add cx,dx
        let p2h = (p2 >> 16) as i16;
        let out = input.wrapping_sub(t2).wrapping_add(p2h);
        self.y1 = out;
        // .text+0x64fa-0x650c: per-sample coefficient ramps
        self.acc_a = self.acc_a.wrapping_add(self.delta_a);
        self.acc_b = self.acc_b.wrapping_add(self.delta_b);
        out
    }
}

/// The 26-bit glottal phase accumulator + table-mixing excitation law
/// (.text+0x63f4-0x6466). The wave-table pair and gains come from the ctx
/// slots the frame stage maintains (0x2de/0x2e2 pointers, 0x26e/0x276/0x27e
/// gains); the per-source table selection is [VERIFY-excitation-source].
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Excitation {
    /// ctx+0x302, 26-bit phase.
    pub phase: u32,
    /// ctx+0x306, per-sample phase increment.
    pub increment: u32,
    /// ctx+0x27c pitch ramp (dword).
    pub pitch_ramp: i32,
    /// ctx+0x280 pitch ramp delta.
    pub pitch_delta: i32,
}

impl Default for Excitation {
    fn default() -> Self {
        // .text+0x6399: dword[0x306] = 0x20000 (the default increment — the
        // phase clock; 0x1c006393 `mov dword [ebx+0x306], 0x20000`), phase 0
        // (0x302 zeroed with the state block).
        Excitation { phase: 0, increment: 0x2_0000, pitch_ramp: 0, pitch_delta: 0 }
    }
}

impl Excitation {
    /// Advance one sample: returns `(table_index, mix_value)` where
    /// `table_index` is the word index both tables are read at and
    /// `mix_value` is the sign-tested gain mix (the binary branches on it at
    /// .text+0x6472 to select the amplitude pair).
    #[must_use]
    pub fn step(
        &mut self,
        table_a: &[i16],
        table_b: &[i16],
        gain_a: i16,
        gain_b: i16,
        gain_c: i16,
    ) -> (usize, i16) {
        // .text+0x63f4-0x6406: phase += increment; & 0x3ffffff
        self.phase = (self.phase.wrapping_add(self.increment)) & 0x03ff_ffff;
        // .text+0x640c-0x6414: edx = (phase >> 16) << 1 -> word index
        let idx = (self.phase >> 15) as usize;
        let read = |t: &[i16]| -> i16 {
            if idx < t.len() {
                t[idx]
            } else {
                0
            }
        };
        // channel 1: table_a[i] * gain_a; shld dx, ax, 1
        let p1 = i32::from(read(table_a)) * i32::from(gain_a);
        let c1 = shldmix(p1, 1);
        // channel 2: table_b[i] * gain_b; shld dx, ax, 1
        let p2 = i32::from(read(table_b)) * i32::from(gain_b);
        let c2 = shldmix(p2, 1);
        // .text+0x6455-0x6461: add ax, dx (c1+c2); imul gain_c; shld dx, ax, 1
        let p3 = i32::from(c1.wrapping_add(c2)) * i32::from(gain_c);
        let t = shldmix(p3, 1);
        // .text+0x6466-0x6471: pitch ramp
        self.pitch_ramp = self.pitch_ramp.wrapping_add(self.pitch_delta);
        (idx, t)
    }
}

/// The gate that keeps `speak` honest: the frame-stream -> PCM wiring needs
/// the parameter-stream decode documented in the module header. Until it
/// lands, rendering is refused — never invented.
#[derive(Debug, Clone, Copy, Default)]
pub struct SynthGate;

impl SynthGate {
    /// The exact missing decode, stated for the next ticket.
    ///
    /// # Errors
    /// Always: the stream-format decode is pending; see `sv::dsp` module docs.
    pub fn render(&self) -> Result<Vec<f32>, String> {
        Err(
            "sv: DSP core transcribed (resonator + excitation laws, sv::dsp) but the \
             per-sample parameter STREAM format is undecoded (SVctl32 .text+0x6319-0x63f3 \
             pointer init, lodsw chase [ctx+0x2ea], fn+0x08 buffer-hub permutation \
             .text+0x1c204e67) — refusing to invent audio"
                .to_string(),
        )
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Hand-computed resonator step (a1 = 0x4000, a2 = 0x2000, y1 = 100,
    /// input = 10):
    ///   p1 = (100-10)*0x4000 = 1_474_560 (0x0016_8000); p1h = 0x0016 = 22
    ///   p2 = (22-10)*0x2000 = 98_304 (0x0001_8000)
    ///   p2_low16 = 0x8000; bit15(p2) = 1; t2 = ((0x8000<<1)|1)&0xffff = 1
    ///   p2h = 1; out = (10 - 1) + 1 = 10
    #[test]
    fn resonator_step_matches_hand_computed_binary_arithmetic() {
        let mut r = Resonator::zeroed();
        r.acc_a = 0x4000;
        r.acc_b = 0x2000;
        r.y1 = 100;
        let out = r.step(10);
        assert_eq!(out, 10);
        assert_eq!(r.y2, 100); // y2 := old y1
        // coefficient ramps advanced
        r.delta_a = 0x100;
        let _ = r.step(0);
        assert_eq!(r.acc_a, 0x4100);
    }

    #[test]
    fn resonator_negative_product_uses_sign_extended_high_word() {
        // y1 = -1, input = 1, a1 = 1, a2 = 1:
        //   p1 = (-2)*1 = -2; p1h = -1
        //   p2 = (-1-1)*1 = -2; p2_low = 0xfffe; bit15(0xfffffffe>>15)=1;
        //   t2 = ((0xfffe<<1)|1)&0xffff = (0xfffc|1)&0xffff = 0xfffd = -3
        //   p2h = -1; out = (1 - (-3)) + (-1) = 3
        let mut r = Resonator::zeroed();
        r.acc_a = 1;
        r.acc_b = 1;
        r.y1 = -1;
        assert_eq!(r.step(1), 3);
    }

    #[test]
    fn shldmix_is_low16_shift_plus_single_carry_bit() {
        // p = 0x0001_8000: low = 0x8000, n=1 -> (0x10000 & 0xffff) | 1 = 1
        assert_eq!(shldmix(0x1_8000, 1), 1);
        // p = 0x0000_0005: low = 5, n=1 -> 10 | 0 = 10
        assert_eq!(shldmix(5, 1), 10);
        // negative p: 0xfffffff6 (= -10): low = 0xfff6 -> <<1 = 0xffec;
        // (p as u32)>>15 = 0x1ffff & 1 = 1 -> 0xffed = -19
        assert_eq!(shldmix(-10, 1), -19);
    }

    #[test]
    fn excitation_phase_wraps_at_26_bits() {
        let mut e = Excitation { increment: 0x2_0000, ..Excitation::default() };
        let (idx, _) = e.step(&[100; 2048], &[-100; 2048], 1, 1, 1);
        assert_eq!(idx, 4); // (0x20000 >> 16) * 2 = 4 word index
        e.phase = 0x03ff_ffff;
        let (idx2, _) = e.step(&[100; 2048], &[-100; 2048], 1, 1, 1);
        // 0x03ff_ffff + 0x20000 = 0x0401_ffff -> wrapped 0x0001_ffff:
        // idx = (0x1_ffff >> 16) * 2 = 3
        assert_eq!(idx2, 3);
    }

    #[test]
    fn excitation_mix_truncates_like_shld() {
        // table value 0x4000 * gain 1 = 0x4000: shldmix -> 0x8000; second
        // channel 0; sum 0x8000 * gain_c 1 -> shldmix(0x8000,1) = 0 | bit15(0x8000)=1 -> 1
        let mut e = Excitation { increment: 0, ..Excitation::default() };
        let (_, t) = e.step(&[0x4000; 16], &[0; 16], 1, 0, 1);
        assert_eq!(t, 1);
    }

    #[test]
    fn synth_gate_refuses_with_the_exact_missing_decode() {
        let err = SynthGate.render().unwrap_err();
        assert!(err.contains("parameter STREAM format"));
        assert!(err.contains("refusing to invent audio"));
    }
}
