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
    /// Diagnostic: the largest |y1| seen (never reset by `step`).
    pub peak_y: i16,
}

/// `shldmix(p)` — the binary's `imul r16` + `shld dx, ax, n` truncation.
/// `imul` leaves EDX:EAX = p; `shld dx, ax, n` shifts the HIGH word left n
/// places, filling from the LOW word's top n bits:
/// `((p_high << n) | (p_low >> (16-n))) & 0xffff` = `(p >> (16-n)) & 0xffff`.
/// (L9's one-bit fill was wrong: shld fills ALL n low bits from ax — e.g.
/// p=0x12345678, n=1 → 0x2468, not 0xacf0.)
#[must_use]
pub(crate) fn shldmix(p: i32, n: u32) -> i16 {
    (((p >> (16 - n)) & 0xffff) as u16) as i16
}

impl Resonator {
    /// A zeroed section (the buffer init zeroes the state words and the
    /// accumulators before each utterance — .text+0x6333-0x6399 stores eax=0
    /// to 0x1b6/0x1ca/0x1de/0x1f2/0x206/0x21a/0x22e/0x242/0x256/0x290/0x288/
    /// 0x298/0x2b0/0x302 and word 0x2b4).
    #[must_use]
    pub const fn zeroed() -> Self {
        Resonator { y1: 0, y2: 0, acc_a: 0, delta_a: 0, acc_b: 0, delta_b: 0, peak_y: 0 }
    }

    /// Current a1 = HIGH word of the A ramp accumulator. L10 correction,
    /// binary-proven: the CTL reads the coefficient at `word[N+6]` — the
    /// accumulator dword sits at N+4 (0x246 for the 0x242 section), so its
    /// high half N+6 (0x248) is what `imul word[ebx+0x248]` consumes
    /// (.text+0x1c0064c9), and the event law writes ramp deltas
    /// `(target-current)*(65536/N)` at N+8 so the HIGH word walks linearly
    /// from current to target over the event's N samples
    /// (.text+0x1c006b27-0x1c006b43). The low word is ramp remainder only.
    #[must_use]
    pub fn a1(&self) -> i16 {
        (self.acc_a >> 16) as i16
    }

    /// Current a2 = HIGH word of the B accumulator (word[N+0x0e] of the
    /// dword at N+0x0c; e.g. `imul word[ebx+0x250]` .text+0x1c0064de).
    #[must_use]
    pub fn a2(&self) -> i16 {
        (self.acc_b >> 16) as i16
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
        self.peak_y = self.peak_y.max(out.abs());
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
    /// ctx+0x27c, the excitation GAIN accumulator (dword; its high word
    /// 0x27e is the applied coefficient — `imul word[ebx+0x27e]`,
    /// .text+0x645a). The ramp walks toward T3308[ev+0x10] via the per-event
    /// delta (ctl.rs `gain_delta`); NOT a pitch ramp (0x1c006466).
    pub pitch_ramp: i32,
    /// ctx+0x280, the gain ramp's per-sample delta (0x1c006466:
    /// `[0x27c] += [0x280]`).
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
        // .text+0x640c-0x6421: edx = (phase >> 16) << 1 is a BYTE offset into
        // the 1024-word table (0x800 B at 0x1c008334 + k*0x802); the WORD
        // index is phase >> 16 (L10 correction — L9 doubled it).
        let idx = (self.phase >> 16) as usize;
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
        // .text+0x6466-0x6471: the excitation gain ramp acc += delta
        self.pitch_ramp = self.pitch_ramp.wrapping_add(self.pitch_delta);
        (idx, t)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Hand-computed resonator step (a1 = 0x4000 via acc_a = 0x4000_0000,
    /// a2 = 0x2000, y1 = 100, input = 10):
    ///   y2 = 100; p1 = (100-10)*0x4000 = 0x16_8000; p1h = 0x16 = 22
    ///   p2 = (22-10)*0x2000 = 0x1_8000
    ///   t2 = p2>>15 = 3; p2h = p2>>16 = 1; out = 10 - 3 + 1 = 8
    #[test]
    fn resonator_step_matches_hand_computed_binary_arithmetic() {
        let mut r = Resonator::zeroed();
        r.acc_a = 0x4000_0000;
        r.acc_b = 0x2000_0000;
        r.y1 = 100;
        let out = r.step(10);
        assert_eq!(out, 8);
        assert_eq!(r.y2, 100); // y2 := old y1
        // coefficient ramps advanced (raw accumulator adds, .text+0x64fa)
        r.delta_a = 0x100;
        let _ = r.step(0);
        assert_eq!(r.acc_a, 0x4000_0100);
    }

    #[test]
    fn resonator_negative_product_uses_sign_extended_high_word() {
        // y1 = -1, input = 1, a1 = a2 = 1 (acc high words = 1):
        //   p1 = (-2)*1 = -2; p1h = -1
        //   p2 = (-1-1)*1 = -2; t2 = (-2>>15)&0xffff = 0xffff = -1;
        //   p2h = -1; out = (1 - (-1)) + (-1) = 1
        let mut r = Resonator::zeroed();
        r.acc_a = 1 << 16;
        r.acc_b = 1 << 16;
        r.y1 = -1;
        assert_eq!(r.step(1), 1);
    }

    #[test]
    fn shldmix_fills_all_n_low_bits_from_the_low_word() {
        // p = 0x0012_3456, n=1: dx=0x0012, ax=0x3456 ->
        //   (0x0012<<1 | 0x3456>>15) & 0xffff = 0x0024
        assert_eq!(shldmix(0x0012_3456, 1), 0x0024);
        // n=2 on the same product: (0x0012<<2 | 0x3456>>14) & 0xffff = 0x0048 | 0 = 0x0048
        assert_eq!(shldmix(0x0012_3456, 2), 0x0048 | 0x3456 >> 14);
        // negative product: p = -2 (0xffff_fffe), n=1:
        //   (0xffff<<1 | 0xfffe>>15) & 0xffff = (0xfffe | 1) = 0xffff = -1
        assert_eq!(shldmix(-2, 1), -1);
        // p = 0x0001_8000, n=2: (0x0001<<2 | 0x8000>>14) & 0xffff = 4 | 2 = 6
        assert_eq!(shldmix(0x0001_8000, 2), 6);
    }

    #[test]
    fn excitation_phase_wraps_at_26_bits() {
        let mut e = Excitation { increment: 0x2_0000, ..Excitation::default() };
        let ta = [100i16; 1024];
        let tb = [-100i16; 1024];
        let (idx, _) = e.step(&ta, &tb, 1, 1, 1);
        assert_eq!(idx, 2); // 0x20000 >> 16 = 2 (word index, L10 law)
        e.phase = 0x03ff_ffff;
        let (idx2, _) = e.step(&ta, &tb, 1, 1, 1);
        // (0x3ff_ffff + 0x2_0000) & 0x3ff_ffff = 0x1_ffff -> idx = 1
        assert_eq!(idx2, 1);
    }

    #[test]
    fn excitation_mix_truncates_like_shld() {
        // table value -1 (0xffff) * gain_a 1 = 0xffff: c1 = 0xffff>>15 = 1.
        // channel B zero. sum = 1; * gain_c 0x8000 = 0x8000; t = 0x8000>>15 = 1.
        let mut e = Excitation { increment: 0, phase: 0, pitch_ramp: 0, pitch_delta: 0 };
        let ta = [-1i16; 1024];
        let tb = [0i16; 1024];
        let (_, t) = e.step(&ta, &tb, 1, 0, -32768_i16 /* 0x8000 */);
        assert_eq!(t, 1);
    }

}
