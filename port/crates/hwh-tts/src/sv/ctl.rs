//! The SVctl32 sample stage (ticket L10): the per-sample synthesizer at
//! .text+0x1c006298, transcribed event-law and stream-law complete.
//!
//! # The pipeline this module implements (every law binary-cited)
//!
//! 1. **Utterance init** (first call, `[ebx+0x314] != 0`, .text+0x6319-0x63ef):
//!    zero the resonator y1/y2 pairs, the amplitude/pitch accumulators and
//!    the output delay; `[0x2f4] = 0x3ff` (the 1024-sample stream countdown);
//!    `[0x306] = 0x20000` (default phase increment); event cursor
//!    `[0xfe] = [0xfa] + 0x80` (the table holds 4 pre-roll events — playback
//!    starts at event 4); `[0x2ea] = 0x1c003570` (the static noise stream);
//!    `[0x2ee] = [0x2c6]` (the param-side stream pointer; its consumer is
//!    [VERIFY-2ee-consumer]).
//!
//! 2. **Per event** (0x20-byte records walked by `[0xfe]`, stride 0x20,
//!    .text+0x69c3-0x6e60): stop at `byte[ev] == 0xff` (the terminator the
//!    driver writes at fn+0x08's final cursor, 0x1c007e0f-0x1c007e25) or
//!    `byte[prev+0xb] in {1, 2}` (an end-silence phoneme code). Segment
//!    length `N = dword[0x48] * 150 / 60 / (dur*2) / 2` with
//!    `dur = max(1, byte[ev+0xa])` (.text+0x69f0-0x6a12) and
//!    `dword[0x48]` = the sample rate set by the SV-param sync
//!    (0x1c0105cc-0x1c0105e3: 8000 iff flags&0x02000000 else 11025).
//!    Ramp step `[0x300] = 65536 / N` (dx:ax = 0x1_0000 idiv N,
//!    .text+0x6a19-0x6a27). Then the event's quantized bytes select
//!    coefficient targets (see [`CtlEvent`] field docs) and the amplitude /
//!    pitch / wavetable slots.
//!
//! 3. **Per sample** (.text+0x63f4-0x6992):
//!    (a) excitation: 26-bit phase += increment; two 1024-word wavetables
//!    (event bytes +0xd/+0xe select from the 12-pointer table at
//!    0x1c016d28) mixed by `byte[ev+0xf]<<7` / `0x7f80 - that` and the
//!    ramping gain `[0x27e]` (ramping toward the T3308 BYTE-OFFSET read of
//!    `ev+0x10` — see [`t3308`]: the binary indexes the 512-byte table by
//!    the RAW event byte, no ×2, so the effective word index is byte>>1);
//!    (b) the mix's sign picks the amplitude pair (the byte-offset reads
//!    of ev+0x11 / ev+0x12, with the positive halves divided by 8 / 16
//!    when `ev+0x10 >= 0x3c` — .text+0x6dcf-0x6ded) into `[0x286]` /
//!    `[0x28e]`;
//!    (c) first difference of the excitation feeds resonator 0x242 (always);
//!    (d) `lodsw` — stream word 1 × `[0x286] >> 15` is ADDED to the
//!    resonator output (.text+0x6512-0x6526);
//!    (e) the formant chain: cascade (`flags&0x02000000`, the 8000 Hz law)
//!    runs F1 0x1b6 → F2 0x1de → F3 0x1ca; otherwise 0x206 → 0x1b6 →
//!    0x1de → 0x1f2 → 0x1ca (.text+0x6529-0x67d3);
//!    (f) second `lodsw` — stream word 2 `>> 2` drives resonator 0x21a;
//!    the branch term is `((0x21a-out)*[0x296])>>15 − (w2>>5)` — the
//!    resonated-noise MINUS the raw noise (sub ax,dx at .text+0x683f,
//!    operands NOT swapped) — × `[0x28e]` (amp_b) and added to the
//!    chain output (.text+0x67d4-0x6856);
//!    (g) silence gate (.text+0x6df3-0x6e25): when this AND the previous
//!    event's [+0x10]/[+0x11] bytes are all ≤ 0x0e, the y1/y2 state
//!    pairs of sections 0x1b6/0x1ca/0x1de/0x1f2/0x242 are zeroed (the
//!    coefficient accumulators are untouched);
//!    (h) output per format flags (0x00800000 = 16 bit, 0x08000000 = 22050:
//!    the core emits (cur+prev)<<2 then prev<<3 pairs — a 2× upsampler;
//!    8-bit mono emits `compand[clamp(mix>>5, -200..200)] + 0x80`).
//!    The stream pointer rewinds to 0x1c003570 every 1024 samples
//!    (.text+0x1c006998-0x69b0) — the 2048-word noise table loops seamlessly.
//!
//! # What rides as [VERIFY]
//!
//! - the fn+0x08 event-byte VALUES (the trajectory quantization — decoded in
//!   `fn08.rs`; the coefficient/amplitude TABLES here are exact);
//! - `[WORK+0x2ee]`'s consumer (set at init 0x1c0063e3, never read here);
//! - the per-event live-param side channel (0x1c006eef with ids 0x3ec-0x3f0,
//!   gated on `[0x4e]` bits 1/2/4/8/0x8000 — clear by default, no PCM effect).

use super::ctl_tables::{
    COMPAND_BYTES, EXC0, EXC1, EXC10, EXC11, EXC2, EXC3, EXC4, EXC5, EXC6, EXC7, EXC8, EXC9,
    NOISE_STREAM, T3308_BYTES, T4570, T5070, T5090, T56B0, T56D0, T5690,
};
use super::dsp::{shldmix, Excitation, Resonator};

/// One 0x20-byte event record (the fn+0x08 output; CTL offsets in brackets).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct CtlEvent {
    /// [+0x00] row (0..31) for F1 a1 target: T4570[row][hi(ev6)].
    pub row_f1: u8,
    /// [+0x01] row for F3 a1 target: T4570[row][lo(ev6)].
    pub row_f3: u8,
    /// [+0x02] row for F2 a1 target: T4570[row][hi(ev7)].
    pub row_f2: u8,
    /// [+0x03] row (0..31) for the 0x1f2 a1 target (parallel F4): T5090[row][hi(ev8)].
    pub row_p4: u8,
    /// [+0x04] row for the 0x206 a1 target (parallel F5): T5090[row][lo(ev8)].
    pub row_p5: u8,
    /// [+0x05] always 0 in the decoded writer (0x1c205bce).
    pub pad5: u8,
    /// [+0x06] nibble columns: hi → F1/F2 a2 col (T5070[hi]), lo → F3 a2 col.
    pub cols_f: u8,
    /// [+0x07] nibble columns: hi → F2 a2 col, lo → the 0x242 tilt section
    /// (T56b0/T56d0[lo]) and the T4570 col for F2 a1.
    pub cols_tilt: u8,
    /// [+0x08] nibble columns for the direct-set parallel a2 targets (T5690).
    pub cols_p: u8,
    /// [+0x09] row for the 0x21a a1 target (the noise-path resonator).
    pub row_noise: u8,
    /// [+0x0a] duration byte: max(1, word[ctx+0x44]>>1) (0x1c205ca0-0x1c205cb8).
    pub dur: u8,
    /// [+0x0b] the phoneme code (0x1c205c92-0x1c205c9d); 1 or 2 ends playback.
    pub code: u8,
    /// [+0x0c..0x0d] unwritten in the decoded writer ([VERIFY-event-unwritten-bytes]).
    pub pad0c: u8,
    /// [+0x0d] wavetable A selector (0x1c205e2b-0x1c006e38: [0x2de] = ptr_tbl[a]).
    pub wave_a: u8,
    /// [+0x0e] wavetable B selector ([0x2e2] = ptr_tbl[b]).
    pub wave_b: u8,
    /// [+0x0f] wavetable mix: gain_a = v<<7, gain_b = 0x7f80 - v<<7
    /// (0x1c205d30-0x1c006d47).
    pub wave_mix: u8,
    /// [+0x10] gain ramp target index: T3308[v] (0x1c205cbb-0x1c006d67).
    pub gain_idx: u8,
    /// [+0x11] amplitude A index (T3308; 0x1c205ce0-0x1c006d89).
    pub amp_a_idx: u8,
    /// [+0x12] amplitude B index (T3308; 0x1c205d05-0x1c006da3).
    pub amp_b_idx: u8,
    /// [+0x13] noise-path gain index: 0x101d - T3308[v] (0x1c205d2a-0x1c006dc9).
    pub noise_gain_idx: u8,
    /// [+0x14] hi nibble → 0x21a a2 col (T5690[hi]).
    pub col_noise: u8,
    /// [+0x17] flag byte: bit0 always; |2 if flags&0x100; |4 if flags&0x80
    /// (0x1c205eeb-0x1c205f1b); the init walk tests bit1 (0x1c0063c7).
    pub flags: u8,
    /// [+0x18] pitch word — the phase increment = v << 9 (0x1c205daa-0x1c006b74).
    pub pitch: u16,
    /// [+0x1a] the next-phoneme selector byte (0x1c205b0d-0x1c205b18 from
    /// byte[0x1c252069]; §1.8 — T4[code][0x17] with the carry fallback).
    pub sel_1a: u8,
    /// [+0x1b] event sequence counter (0x1c205d9d-0x1c205da7).
    pub seq: u8,
    /// [+0x1c] param word (esp+0x12; token 0x334 target).
    pub w1c: u16,
    /// [+0x1e] param word (esp+0x10; token 0x352 target).
    pub w1e: u16,
}

impl CtlEvent {
    /// Parse the raw 0x20-byte record. Offsets per the fn+0x08 writer
    /// (0x1c205b70-0x1c205dd5) and the CTL reader (.text+0x69c3+).
    #[must_use]
    pub fn from_raw(b: &[u8; 0x20]) -> Self {
        CtlEvent {
            row_f1: b[0x00],
            row_f3: b[0x01],
            row_f2: b[0x02],
            row_p4: b[0x03],
            row_p5: b[0x04],
            pad5: b[0x05],
            cols_f: b[0x06],
            cols_tilt: b[0x07],
            cols_p: b[0x08],
            row_noise: b[0x09],
            dur: b[0x0a],
            code: b[0x0b],
            pad0c: b[0x0c],
            wave_a: b[0x0d],
            wave_b: b[0x0e],
            wave_mix: b[0x0f],
            gain_idx: b[0x10],
            amp_a_idx: b[0x11],
            amp_b_idx: b[0x12],
            noise_gain_idx: b[0x13],
            col_noise: b[0x14],
            flags: b[0x17],
            pitch: u16::from_le_bytes([b[0x18], b[0x19]]),
            sel_1a: b[0x1a],
            seq: b[0x1b],
            w1c: u16::from_le_bytes([b[0x1c], b[0x1d]]),
            w1e: u16::from_le_bytes([b[0x1e], b[0x1f]]),
        }
    }
}

/// The 12 wavetable pointers at 0x1c016d28 (file 0x15128), resolved — the
/// per-event selectors index THIS table (`mov eax,[idx<<2 + 0x1c016d28]`,
/// .text+0x1c006e2b-0x1c006e4b), NOT a uniform base+0x802 walk: the table
/// holds 0x1c008334, 0x1c008b36, 0x1c009338, 0x1c009b3a, 0x1c00a33c,
/// 0x1c00ab3e, then JUMPS to 0x1c00b37a (stride 0x83c), 0x1c00bb7c,
/// 0x1c00c37e, 0x1c00cb80, 0x1c00d382, 0x1c00db84. The B7 audit found the
/// old uniform-stride extraction had EXC6..EXC11 entirely wrong; all 12
/// tables are now byte-exact against those pointers.
pub(crate) const WAVETABLES: [&[i16]; 12] = [
    &EXC0, &EXC1, &EXC2, &EXC3, &EXC4, &EXC5, &EXC6, &EXC7, &EXC8, &EXC9, &EXC10, &EXC11,
];

/// T4570 as a 2D table: row = event byte (0..175), col = nibble (0..15),
/// 16-word rows (index = row*16 + col; extent 0x1c004570 + 0xb00 — the
/// T206004 quantizer output max 84 bounds the live rows).
fn t4570(row: u8, col: u8) -> i16 {
    T4570[(usize::from(row) * 16 + usize::from(col)) % T4570.len()]
}

/// T5090 as a 2D table: row = event byte (0..47), col = nibble (0..15),
/// 16-word rows (index = row*16 + col; extent 0x1c005090 + 0x600 — the
/// T206104 quantizer output max 47 bounds the live rows). The L10 port
/// indexed `(row*16+col) % 16`, which collapsed EVERY row onto row 0.
fn t5090(row: u8, col: u8) -> i16 {
    T5090[(usize::from(row) * 16 + usize::from(col)) % T5090.len()]
}

/// The compand lookup: `word[0x1c0011c6 + v]` with v in [-200, 200] — a BYTE
/// offset into COMPAND_BYTES (which spans base-200 .. base+201).
fn compand(v: i16) -> i16 {
    let idx = (i32::from(v) + 200) as usize;
    let b = &COMPAND_BYTES[idx.min(COMPAND_BYTES.len() - 2)..];
    i16::from_le_bytes([b[0], b[1]])
}

/// Output format flags (the OpenSpeech law, 0x1c010ae2-0x1c010bb5 + the
/// WORK+0x52 alias at [SVctx+0x18c]).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CtlFormat {
    /// flags & 0x00800000: 16-bit output (default set by OpenSpeech).
    pub sixteen_bit: bool,
    /// flags & 0x02000000: 8000 Hz — selects the cascade branch too.
    pub rate_8000: bool,
    /// flags & 0x08000000: 22050 Hz — doubles the output units per sample.
    pub rate_22050: bool,
}

impl CtlFormat {
    /// The OpenSpeech defaults: 16 bit, 11025 Hz (0x1c010b06: missing
    /// 16-bit-class bits OR 0x800000 in; 0x1c010b4c: missing rate bits
    /// OR 0x400000 in → 11025).
    #[must_use]
    pub const fn default_11025() -> Self {
        CtlFormat { sixteen_bit: true, rate_8000: false, rate_22050: false }
    }

    /// The sample rate the SV-param sync computes
    /// (0x1c0105cc-0x1c0105e3): 8000 iff flags&0x02000000 else 11025 —
    /// even at 22050 the core quantum stays 11025 (the 22050 path only
    /// doubles the emitted units per core sample).
    #[must_use]
    pub const fn core_rate(&self) -> u32 {
        if self.rate_8000 {
            8000
        } else {
            11025
        }
    }

    /// Output sample rate for the WAV law (L6 §F).
    #[must_use]
    pub const fn output_rate(&self) -> u32 {
        if self.rate_22050 {
            22050
        } else if self.rate_8000 {
            8000
        } else {
            11025
        }
    }

    /// Output units per core sample (the stos paths): 2 when 22050
    /// (two words or two bytes, 0x1c00688c-0x1c0068ab / 0x1c0068e0-0x1c00694e),
    /// else 1. Sixteen-bit emits `unit << 3` words; else bytes.
    #[must_use]
    pub const fn units_per_sample(&self) -> usize {
        if self.rate_22050 {
            2
        } else {
            1
        }
    }

    /// Output bytes per core sample: units × (2 if 16-bit else 1).
    #[must_use]
    pub const fn bytes_per_sample(&self) -> usize {
        self.units_per_sample() * if self.sixteen_bit { 2 } else { 1 }
    }

    /// The timer-pump buffer in output BYTES (0x1c0124f9 pushes 0x2000
    /// units with unit == byte here); samples per buffer for the pad law.
    #[must_use]
    pub const fn buffer_bytes(&self) -> usize {
        0x2000
    }
}

/// The CTL synth state (the WORK ctx fields the loop touches, typed).
#[derive(Debug, Clone)]
pub struct CtlRenderer {
    fmt: CtlFormat,
    /// The nine resonator sections in layout order.
    /// Index → ctx base: 0:0x1b6 1:0x1ca 2:0x1de 3:0x1f2 4:0x206 5:0x21a
    /// 6:0x22e 7:0x242 8:0x256 (the .text+0x6335-0x6365 zero set).
    pub(crate) res: [Resonator; 9],
    /// ctx+0x26e / 0x276: the wavetable channel gains.
    gain_a: i16,
    gain_b: i16,
    /// ctx+0x27c/0x27e: the excitation gain ramp (16.16 acc / the ramp).
    pub(crate) gain_acc: i32,
    gain_delta: i32,
    /// ctx+0x280: pitch ramp delta (dword) and 0x27c the acc (in Excitation).
    exc: Excitation,
    /// ctx+0x286 / 0x28e: the per-half-cycle amplitudes.
    pub(crate) amp_a: i16,
    pub(crate) amp_b: i16,
    /// ctx+0x294 high word: the noise-path gain (0x101d - T3308[ev19]).
    noise_gain: i16,
    /// ctx+0x29c/0x2a0 (acc5/delta5) and 0x2a4/0x2a8 (acc6/delta6), 32-bit.
    amp5_acc: i32,
    amp5_delta: i32,
    amp6_acc: i32,
    amp6_delta: i32,
    /// ctx+0x2b0 / 0x2b4: the differencer delay and the output delay.
    diff_prev: i32,
    out_prev: i16,
    /// Set by the engine for the sidecar's output repair: every output
    /// sample's mix word, intact before the shift, kept in `mix`.
    pub(crate) keep_mix: bool,
    pub(crate) mix: Vec<i16>,
    /// ctx+0x2ea: the noise stream cursor (word index).
    stream_pos: usize,
    /// ctx+0x2f4: the 1024-sample rewind countdown.
    rewind: u16,
    /// ctx+0x300: the ramp step 65536/N.
    ramp_step: i32,
    /// ctx+0x302/0x306 ride inside `exc`; ctx+0x312 not needed (events drive
    /// the loop); ctx+0x102: the 64000-unit bookkeeping (0x1c006b00-0x6b16).
    bookkeeping: i32,
    /// ctx+0x2de/0x2e2: the current event's wavetable selectors.
    wave_a_idx: u8,
    wave_b_idx: u8,
    /// The previous event's record (the silence gate reads [esi-0x10] and
    /// [esi-0xf] — the previous frame's gain/amplitude-A bytes).
    prev_ev: Option<CtlEvent>,
    /// Diagnostic: the largest |chain_in| seen (never reset).
    pub(crate) chain_in_peak: i32,
    started: bool,
}

impl Default for CtlRenderer {
    /// The default format is the Win16 engine's own 11025 Hz (the CTL
    /// format the port renders at).
    fn default() -> Self {
        Self::new(CtlFormat::default_11025())
    }
}

impl CtlRenderer {
    /// THE CARRIED-STATE FINGERPRINT (round 121): a hash of the state that
    /// SURVIVES a per-utterance init — the coefficient ramp accumulators
    /// the binary's own persist-across-utterances law leaves stale (the
    /// engine-scoped renderer reproduces it). A synthesis cache keyed
    /// WITHOUT this would serve utterance 1's render for utterance 2 —
    /// different audio under the same text — so the fingerprint folds
    /// into the cache key.
    #[must_use]
    pub fn state_fingerprint(&self) -> u64 {
        let mut h: u64 = 0xcbf2_9ce4_8422_2325;
        let mut mix = |v: i64| {
            h ^= (v as u64).wrapping_add(0x9e37_79b9_7f4a_7c15);
            h = h.wrapping_mul(0x100_0000_01b3);
        };
        for r in &self.res {
            mix(i64::from(r.acc_a));
            mix(i64::from(r.acc_b));
            mix(i64::from(r.delta_a));
            mix(i64::from(r.delta_b));
        }
        mix(i64::from(self.gain_acc));
        mix(i64::from(self.gain_delta));
        mix(i64::from(self.amp5_acc));
        mix(i64::from(self.amp5_delta));
        mix(i64::from(self.amp6_acc));
        mix(i64::from(self.amp6_delta));
        h
    }

    /// A renderer for one output format.
    #[must_use]
    pub fn new(fmt: CtlFormat) -> Self {
        CtlRenderer {
            fmt,
            res: [Resonator::zeroed(); 9],
            gain_a: 0,
            gain_b: 0,
            gain_acc: 0,
            gain_delta: 0,
            exc: Excitation::default(),
            amp_a: 0,
            amp_b: 0,
            noise_gain: 0,
            amp5_acc: 0,
            amp5_delta: 0,
            amp6_acc: 0,
            amp6_delta: 0,
            diff_prev: 0,
            out_prev: 0,
            keep_mix: false,
            mix: Vec::new(),
            stream_pos: 0,
            rewind: 0x3ff,
            ramp_step: 0,
            bookkeeping: 0x40,
            wave_a_idx: 0,
            wave_b_idx: 0,
            prev_ev: None,
            chain_in_peak: 0,
            started: true,
        }
    }

    /// Per-utterance init (.text+0x6319-0x63ef): zero the y1/y2 pairs and
    /// the amplitude/pitch accumulators; the coefficient accumulators and
    /// deltas are NOT cleared (stale values persist exactly as in the
    /// binary; the first event's targets re-base them).
    pub fn begin_utterance(&mut self) {
        for r in &mut self.res {
            r.y1 = 0;
            r.y2 = 0;
        }
        self.exc = Excitation::default();
        self.amp5_acc = 0;
        self.amp6_acc = 0;
        self.diff_prev = 0;
        self.out_prev = 0;
        self.stream_pos = 0;
        self.rewind = 0x3ff;
        self.bookkeeping = 0x40;
        self.started = true;
    }

    /// Apply one event's coefficient/amplitude/pitch law
    /// (.text+0x69f0-0x6e60). Returns the segment length N (samples).
    #[must_use]
    pub fn apply_event(&mut self, ev: &CtlEvent) -> usize {
        let fs = i32::try_from(self.fmt.core_rate()).unwrap_or(11025);
        // .text+0x69f0-0x6a12: N = fs*150/60/(dur*2)/2, dur >= 1
        let dur = usize::from(ev.dur.max(1));
        let q1 = (fs.wrapping_mul(150)) / 60;
        let q2 = q1 / (dur as i32 * 2);
        let n = (q2 / 2).max(1) as usize;
        // .text+0x6a19-0x6a27: ramp step = 65536/N
        self.ramp_step = 65536 / n as i32;

        let step = self.ramp_step;
        // Coefficient targets — ramped sets (.text+0x6b1e-0x6c88):
        // delta = (target - current) * (65536/N) stored as the dword delta.
        let ramp = |acc_high: i16, target: i16| -> i32 {
            i32::from(target.wrapping_sub(acc_high)).wrapping_mul(step)
        };
        let h6 = ev.cols_f >> 4;
        let l6 = ev.cols_f & 0xf;
        let h7 = ev.cols_tilt >> 4;
        let l7 = ev.cols_tilt & 0xf;
        let h8 = ev.cols_p >> 4;
        let l8 = ev.cols_p & 0xf;
        let h14 = ev.col_noise >> 4;
        // index helper: (row<<5 | col<<1) is the BYTE offset; word index = row*16+col
        // F1 0x1b6 (res 0): a1 = T4570[ev0][h6], a2 = T5070[h6]
        self.res[0].delta_a = ramp(self.res[0].a1(), t4570(ev.row_f1, h6));
        self.res[0].delta_b = ramp(self.res[0].a2(), T5070[usize::from(h6)]);
        // F2 0x1de (res 2): a1 = T4570[ev2][h7], a2 = T5070[h7]
        self.res[2].delta_a = ramp(self.res[2].a1(), t4570(ev.row_f2, h7));
        self.res[2].delta_b = ramp(self.res[2].a2(), T5070[usize::from(h7)]);
        // F3 0x1ca (res 1): a1 = T4570[ev1][l6], a2 = T5070[l6]
        self.res[1].delta_a = ramp(self.res[1].a1(), t4570(ev.row_f3, l6));
        self.res[1].delta_b = ramp(self.res[1].a2(), T5070[usize::from(l6)]);
        // the tilt section 0x242 (res 7): a1 = T56b0[l7], a2 = T56d0[l7]
        self.res[7].delta_a = ramp(self.res[7].a1(), T56B0[usize::from(l7)]);
        self.res[7].delta_b = ramp(self.res[7].a2(), T56D0[usize::from(l7)]);
        // Direct sets, 16.16 (.text+0x6c8f-0x6d2a):
        // 0x1f2 (res 3): a1 = T5090[ev3][h8], a2 = T5690[h8]
        self.res[3].acc_a = i32::from(t5090(ev.row_p4, h8)) << 16;
        self.res[3].acc_b = i32::from(T5690[usize::from(h8)]) << 16;
        // 0x206 (res 4): a1 = T5090[ev4][l8], a2 = T5690[l8]
        self.res[4].acc_a = i32::from(t5090(ev.row_p5, l8)) << 16;
        self.res[4].acc_b = i32::from(T5690[usize::from(l8)]) << 16;
        // 0x21a (res 5): a1 = T5090[ev9][h14], a2 = T5690[h14]
        self.res[5].acc_a = i32::from(t5090(ev.row_noise, h14)) << 16;
        self.res[5].acc_b = i32::from(T5690[usize::from(h14)]) << 16;

        // Wavetable gains (.text+0x6d30-0x6d47)
        let mix = i32::from(ev.wave_mix);
        self.gain_a = ((mix << 7) & 0xffff) as i16;
        self.gain_b = (0x7f80 - (mix << 7)) as i16;

        // Excitation gain ramp toward T3308[ev+0x10] (.text+0x6d4e-0x6d6e):
        // delta = (target - current_high) * (65536/N); acc@0x27c, coeff@0x27e.
        self.gain_delta =
            i32::from(t3308(ev.gain_idx).wrapping_sub((self.gain_acc >> 16) as i16))
                .wrapping_mul(step);
        // Amplitude dwords (.text+0x6d75-0x6db4): acc = delta = T3308<<16
        // per half-cycle pair (ror-16 dword stores; [+0x284]/[+0x28c] carry
        // the same words again — no consumer in the decoded loop).
        let a5 = i32::from(t3308(ev.amp_a_idx)) << 16;
        let a6 = i32::from(t3308(ev.amp_b_idx)) << 16;
        self.amp5_acc = a5;
        self.amp5_delta = a5;
        self.amp6_acc = a6;
        self.amp6_delta = a6;
        // .text+0x6db5-0x6dc9 (UNCONDITIONAL — before the branch):
        // [0x294] = (0x101d − T3308[+0x13]) << 16. The sample loop consumes
        // its high word against the 0x21a resonator (imul [ebx+0x296] at
        // .text+0x682b) and NOTHING rewrites [+0x294] afterwards.
        self.noise_gain = (0x101d_i16).wrapping_sub(t3308(ev.noise_gain_idx));
        // .text+0x6dcf-0x6ded: `cmp byte [esi+0x10], 0x3c` / `72 1e` jb →
        // 0x1c006df3 (the silence gate). Fall-through (gain idx ≥ 0x3c, the
        // voiced events) re-stores the POSITIVE-HALF amplitude dwords —
        //   [ebx+0x2a0] = [ebx+0x29c] >> 3   (amp5 delta = acc5>>3)
        //   [ebx+0x2a8] = [ebx+0x2a4] >> 4   (amp6 delta = acc6>>4)
        // The per-sample select reads the high words of exactly these
        // dwords on the t ≥ 0 side ([ebx+0x2a2]/[ebx+0x2aa] at
        // .text+0x6488/0x648f; the t < 0 side reads the acc dwords'
        // [ebx+0x29e]/[ebx+0x2a6] at 0x1c006478/0x1c00647f). So the voiced
        // positive halves run at T3308/8 and T3308/16; the negative halves
        // stay full. (The L18 reading that put the >>3 into the noise dword
        // [+0x294] was wrong: 0x1c006dc9's store precedes the branch, and
        // the branch's stores are 0x2a0/0x2a8 — reverting that here.)
        if ev.gain_idx >= 0x3c {
            self.amp5_delta = a5 >> 3;
            self.amp6_delta = a6 >> 4;
        }

        // .text+0x6df3-0x6e25: the silence gate. When THIS event's AND the
        // previous event's gain/amplitude-A bytes are all ≤ 0x0e, the
        // formant/tilt resonator STATE pairs (y1/y2 only — the coefficient
        // accumulators at +4/+0xc are untouched) are zeroed: sections
        // 0x1b6 (F1), 0x1ca (F3), 0x1de (F2), 0x1f2, 0x242 (tilt). The
        // ring-down memory dies in sustained silence.
        if let Some(prev) = self.prev_ev {
            if ev.gain_idx <= 0x0e
                && ev.amp_a_idx <= 0x0e
                && prev.gain_idx <= 0x0e
                && prev.amp_a_idx <= 0x0e
            {
                for idx in [0usize, 1, 2, 3, 7] {
                    self.res[idx].y1 = 0;
                    self.res[idx].y2 = 0;
                }
            }
        }
        self.prev_ev = Some(*ev);

        // Pitch (.text+0x6b6d-0x6b77): increment = word[ev+0x18] << 9.
        self.exc.increment = (u32::from(ev.pitch) << 9) & 0x03ff_ffff;

        // Wavetable selection: [0x2de]/[0x2e2] are per-sample table pointers
        // (0x1c205e2b-0x1c006e4b); stored here, consumed by `sample`.
        self.wave_a_idx = ev.wave_a;
        self.wave_b_idx = ev.wave_b;
        n
    }

    /// Render the whole event list (the utterance), returning output BYTES
    /// in the selected format (16-bit little-endian words or 8-bit bytes).
    /// The synth plays from `[0xfe] = [0xfa] + 0x80` (utterance init,
    /// 0x1c0063a9-0x1c0063b4) and the event fetch PRE-ADVANCES the cursor
    /// (`esi = [0xfe] + 0x20` … `[0xfe] = esi`, 0x1c0069c4-0x1c0069ea)
    /// before rendering — so the first rendered event is at base+0xa0,
    /// **index 5**: the 5-slot playhead lead-trim ([VERIFY-playhead-lead-trim]
    /// closed — the first five written events are never played). The exit
    /// tests run per candidate: byte[ev] == 0xff (the driver's terminator,
    /// 0x1c007e0f-0x1c007e25) or the PREVIOUS event's code in {1, 2}
    /// (byte[candidate-0x35] = prev+0x0b, 0x1c0069d6-0x1c0069e4) ends
    /// playback AFTER that previous event renders.
    ///
    /// `pad` extends the tail to the pump's 0x2000-byte buffer boundary
    /// (0x1c006e65-0x6eaa) — multi-sentence utterances share one pump
    /// buffer stream, so only the FINAL sentence's render pads.
    pub fn render_events(&mut self, events: &[CtlEvent], pad: bool) -> Vec<u8> {
        let mut out = Vec::new();
        self.mix.clear();
        if !self.started {
            self.begin_utterance();
        }
        // The gate's "previous frame" for the first PLAYED event is the
        // pre-roll event 4 (the binary reads [esi-0x10]/[esi-0xf] of the
        // ring; the pre-roll records are real fn+0x08 emissions).
        self.prev_ev = events.get(4).copied();
        let mut prev_code: Option<u8> = None;
        for ev in events.iter().skip(5) {
            // .text+0x69cd: byte[ev] == 0xff → exit (pad silence below)
            if ev.row_f1 == 0xff {
                break;
            }
            // .text+0x69d6-0x69e4: byte[prev+0x0b] in {1,2} → exit
            if matches!(prev_code, Some(1 | 2)) {
                break;
            }
            let wave_a = WAVETABLES[usize::from(ev.wave_a) % 12];
            let wave_b = WAVETABLES[usize::from(ev.wave_b) % 12];
            let n = self.apply_event(ev);
            for _ in 0..n {
                let s = self.sample(wave_a, wave_b);
                self.push_output(&mut out, s);
            }
            prev_code = Some(ev.code);
            self.bookkeeping +=
                (64000 * n as i32) / i32::try_from(self.fmt.core_rate()).unwrap_or(11025);
        }
        // The pump pads the final 0x2000-byte buffer with silence on exit
        // (.text+0x6e65-0x6eaa: rep stosw 0 / stosb 0x80).
        if pad {
            self.pad_to_buffer(&mut out);
        }
        out
    }

    /// One core sample (.text+0x63f4-0x6856) — returns the mix value.
    #[must_use]
    fn sample(&mut self, wave_a: &[i16], wave_b: &[i16]) -> i16 {
        self.sample_parts(wave_a, wave_b).2
    }

    /// `sample` with the decomposition exposed: `(chain_input, branch,
    /// mix)` where chain_input = tilt(first-difference) + noise word 1 ×
    /// amp_a (the cascade feed) and branch = the amp_b noise-path term.
    /// Diagnostic-only; `sample` discards the parts.
    #[must_use]
    pub(crate) fn sample_parts(&mut self, wave_a: &[i16], wave_b: &[i16]) -> (i16, i16, i16) {
        // (a) excitation + amplitude select
        let (_, t) = self.exc.step(wave_a, wave_b, self.gain_a, self.gain_b, (self.gain_acc >> 16) as i16);
        self.gain_acc = self.gain_acc.wrapping_add(self.gain_delta);
        // amplitude pair select on t's sign (.text+0x6472-0x649d)
        if t < 0 {
            self.amp_a = (self.amp5_acc >> 16) as i16;
            self.amp_b = (self.amp6_acc >> 16) as i16;
        } else {
            self.amp_a = (self.amp5_delta >> 16) as i16;
            self.amp_b = (self.amp6_delta >> 16) as i16;
        }

        // (c) first difference of the excitation (.text+0x64a4-0x64b6):
        // ecx = ((t_low16 << 16) - diff_prev) << 1, read via ror16 → cx.
        let cur: i32 = i32::from(t as u16) << 16;
        let diff = ((cur.wrapping_sub(self.diff_prev)).wrapping_mul(2)) >> 16;
        self.diff_prev = cur;
        let mut cx = self.res[7].step(diff as i16); // 0x242 tilt section

        // (d) stream word 1 (.text+0x6512-0x6526)
        let w1 = noise_word(self.stream_pos);
        self.stream_pos += 1;
        cx = cx.wrapping_add(shldmix(i32::from(w1) * i32::from(self.amp_a), 1));
        let chain_in = cx; // the cascade feed (tilt + noise word 1 × amp_a)
        self.chain_in_peak = self.chain_in_peak.max(i32::from(chain_in).abs());

        // (e) the formant chain
        if self.fmt.rate_8000 {
            // cascade: 0x1b6 → 0x1de → 0x1ca
            cx = self.res[0].step(cx);
            cx = self.res[2].step(cx);
            cx = self.res[1].step(cx);
        } else {
            // parallel: 0x206 → 0x1b6 → 0x1de → 0x1f2 → 0x1ca
            cx = self.res[4].step(cx);
            cx = self.res[0].step(cx);
            cx = self.res[2].step(cx);
            cx = self.res[3].step(cx);
            cx = self.res[1].step(cx);
        }

        // (f) stream word 2 → 0x21a, subtractive mix (.text+0x67d4-0x6856):
        // w2>>2 drives 0x21a; the branch is (w2>>2)>>5 - (out*gain)>>15,
        // × amp_b, then the double shld (net dx2 law).
        let w2 = noise_word(self.stream_pos);
        self.stream_pos += 1;
        let cin = w2 >> 2;
        let nout = self.res[5].step(cin);
        let p1 = i32::from(nout) * i32::from(self.noise_gain);
        // .text+0x682b-0x683f: dx = shld(p1, 1) (0x1c006832); ax = cin, sar 5
        // (0x1c006837/0x1c006839); xchg dx, ax (0x1c00683d); sub ax, dx
        // (0x1c00683f) — the branch term is
        // ((nout*noise_gain)>>15) − (cin>>5), THEN × amp_b (0x1c006842).
        // The L14 port had the operands swapped ((cin>>5) − shld), flipping
        // the polarity of a ±16k contribution to the mix.
        let branch_t = shldmix(p1, 1).wrapping_sub((i32::from(cin) >> 5) as i16);
        let p2 = i32::from(branch_t) * i32::from(self.amp_b);
        // .text+0x6849/0x684e: shld dx,ax,1 then shld dx,ax,3 —
        // dx1 = p2>>15; dx2 = ((dx1<<3) | (p2_low>>13)) & 0xffff
        let dx1 = (p2 >> 15) & 0xffff;
        let dx2 = (((dx1 << 3) | ((p2 & 0xffff) >> 13)) & 0xffff) as u16 as i16;
        let mix = i32::from(cx).wrapping_add(i32::from(dx2));

        // stream rewind every 1024 samples (.text+0x6998-0x69b0)
        self.rewind -= 1;
        if self.rewind == 0 {
            self.rewind = 0x3ff;
            self.stream_pos = 0;
        }
        (chain_in, dx2, mix as i16)
    }

    /// Output stage (.text+0x6858-0x6992): 16-bit emits (mix<<3) as words;
    /// 22050 doubles via the (cur+prev)<<2 / cur<<3 word pairs (the xchg
    /// puts cur into [0x2b4] at 0x1c00688c, so BOTH halves read cur after
    /// it — 0x1c006893-0x1c0068ab); 8-bit pairs are (cur+prev) sar 6 then
    /// cur sar 5 (0x1c0068e7-0x1c006922), both clamped ±200 through COMPAND.
    fn push_output(&mut self, out: &mut Vec<u8>, mix: i16) {
        if self.keep_mix {
            self.mix.push(mix);
        }
        if self.fmt.sixteen_bit {
            if self.fmt.rate_22050 {
                let prev = self.out_prev;
                let a = ((i32::from(mix).wrapping_add(i32::from(prev)) << 2) & 0xffff) as u16;
                let b = ((i32::from(mix) << 3) & 0xffff) as u16;
                out.extend_from_slice(&a.to_le_bytes());
                out.extend_from_slice(&b.to_le_bytes());
                self.out_prev = mix;
            } else {
                let v = ((i32::from(mix) << 3) & 0xffff) as u16;
                out.extend_from_slice(&v.to_le_bytes());
            }
        } else if self.fmt.rate_22050 {
            // (cur+prev) sar 6, then cur sar 5 (0x1c0068e7-0x1c006922)
            let a = (i32::from(mix).wrapping_add(i32::from(self.out_prev)) >> 6)
                .clamp(-200, 200) as i16;
            let b = (i32::from(mix) >> 5).clamp(-200, 200) as i16;
            for v in [a, b] {
                out.push((compand(v).wrapping_add(0x80)) as u8);
            }
            self.out_prev = mix;
        } else {
            let v = (i32::from(mix) >> 5).clamp(-200, 200) as i16;
            out.push((compand(v).wrapping_add(0x80)) as u8);
            self.out_prev = mix;
        }
    }

    /// Pad the final buffer to the pump's 0x2000-byte boundary
    /// (.text+0x6e65-0x6eaa: 16-bit → zero words; 8-bit → 0x80 bytes).
    fn pad_to_buffer(&self, out: &mut Vec<u8>) {
        let rem = (self.fmt.buffer_bytes() - out.len() % self.fmt.buffer_bytes())
            % self.fmt.buffer_bytes();
        if self.fmt.sixteen_bit {
            out.extend(std::iter::repeat_n(0u8, rem));
        } else {
            out.extend(std::iter::repeat_n(0x80u8, rem));
        }
    }
}

/// T3308 read at a BYTE offset. The binary consumes every amplitude/gain
/// table slot with `movzx edi,byte [esi+off]` followed by `mov/movzx ax,
/// [edi+0x1c003308]` (.text+0x1c006d52 gain, +0x1c006d79/+0x1c006d99 the
/// amp dwords, +0x1c006dbb the noise dword) — the event byte is a BYTE
/// index into the 512-byte table, so the effective word index is byte>>1
/// and odd bytes read the byte-shifted word spanning two entries. This is
/// why the fn+0x08 writer's ×2 quantizations always emit EVEN bytes (the
/// cl2 laws, 0x1c205cbb-0x1c205d45). The word-indexed reading
/// (`T3308[byte]`) made every gain byte ≥ 34 select entries from the
/// saturated 32767 region (indices 64-79) — the B7 "engine renders its
/// pad events at full scale" inversion, disproven by the engine's own
/// runtime state (see `T3308_BYTES`).
fn t3308(idx: u8) -> i16 {
    let b = usize::from(idx);
    i16::from_le_bytes([T3308_BYTES[b], T3308_BYTES[b + 1]])
}

/// The noise stream word at position `pos` (mod 2048 — the rewind makes the
/// table loop seamlessly; the mod is the faithful bounds law).
fn noise_word(pos: usize) -> i16 {
    NOISE_STREAM[pos % NOISE_STREAM.len()]
}

#[cfg(test)]
mod tests {
    use super::*;

    /// B7/001 differential: the ENGINE'S OWN event table (the winedbg dump
    /// at SVctl32 .text+0x1c0063a3 — [ebx+0xfa] = the fn+0x08-built table)
    /// rendered through THIS CTL. With identical events (codes, durations,
    /// coefficient bytes) a spectral match against the frozen reference
    /// WAV proves the CONSUMPTION side — the sample-stage DSP — so every
    /// remaining port-vs-reference delta is emission-side (L1). Reads the
    /// dumps; writes the port PCM to /tmp/b7/ for the offline analysis.
    #[test]
    #[ignore]
    fn engine_table_through_port_ctl_matches_reference() {
        let pid: usize = std::env::var("SV_PROBE_PID")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(0);
        let slug = std::env::var("SV_PROBE_SLUG").unwrap_or_else(|_| "Male".into());
        for word in ["banana", "hello", "cafe", "cabana", "fox"] {
            let table = std::fs::read(format!(
                "/tmp/b7/engine_events_p{pid:02}_{word}.bin"
            ))
            .expect("engine table dump (run /tmp/b7/dump_events.py first)");
            let events: Vec<CtlEvent> = table
                .as_chunks::<0x20>()
                .0
                .iter()
                .map(CtlEvent::from_raw)
                .collect();
            let out = CtlRenderer::new(CtlFormat::default_11025())
                .render_events(&events, true);
            std::fs::write(format!("/tmp/b7/ctl_engine_bytes_p{pid:02}_{word}.pcm"), &out)
                .expect("write pcm");
            let port: Vec<i16> = out
                .as_chunks::<2>()
                .0
                .iter()
                .map(|c| i16::from_le_bytes(*c))
                .collect();
            // the L14 wrap-jump metric on the ENGINE's own events
            let wraps = port[1..]
                .iter()
                .zip(&port[..port.len() - 1])
                .filter(|(&a, &b)| i32::from(a).abs_diff(i32::from(b)) > 32768)
                .count();
            let peak = port.iter().map(|&v| i32::from(v).abs()).max().unwrap_or(0);
            // the frozen reference render of the same word
            let raw = std::fs::read(format!(
                "{}/../../..//svref/svwin/p{pid:02}_{slug}_{word}.wav",
                env!("CARGO_MANIFEST_DIR")
            ))
            .expect("reference wav");
            let mut pos = 12usize;
            let mut data: Option<&[u8]> = None;
            while pos + 8 <= raw.len() {
                let id = &raw[pos..pos + 4];
                let size = u32::from_le_bytes([
                    raw[pos + 4], raw[pos + 5], raw[pos + 6], raw[pos + 7],
                ]) as usize;
                if id == b"data" {
                    data = Some(&raw[pos + 8..pos + 8 + size]);
                }
                pos += 8 + size + (size & 1);
            }
            let reff: Vec<i16> = data
                .expect("data chunk")
                .as_chunks::<2>()
                .0
                .iter()
                .map(|c| i16::from_le_bytes(*c))
                .collect();
            let rms = |x: &[i16]| {
                (x.iter().map(|&v| f64::from(v) * f64::from(v)).sum::<f64>()
                    / x.len() as f64)
                    .sqrt()
            };
            let n = port.len().min(reff.len());
            let maxd = port[..n]
                .iter()
                .zip(&reff[..n])
                .map(|(&p, &r)| (p - r).abs())
                .max()
                .unwrap_or(0);
            println!(
                "p{pid:02} {word}: port_n {} ref_n {} port_rms {:.0} ref_rms {:.0} maxd {maxd} events {} wraps {wraps} peak {peak}",
                port.len(),
                reff.len(),
                rms(&port),
                rms(&reff),
                events.len(),
            );
        }
    }

    /// FRAME TRACE (temporary diagnostic, 20261103-0758): per-frame
    /// intermediates (voiced, slot F/B values, esp values, emitted rows)
    /// beside the ENGINE's rows for the same event. Env:
    /// SV_PROBE_PID/SV_PROBE_WORD; SV_TRACE_N frames (default 40).
    #[test]
    #[ignore]
    fn frame_trace() {
        use crate::sv::engine::SvEngine;
        use crate::sv::fn08;
        use crate::sv::param::ParamId;

        let pid: usize = std::env::var("SV_PROBE_PID")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(3);
        let word = std::env::var("SV_PROBE_WORD").unwrap_or_else(|_| "banana".into());
        let trace_n: usize = std::env::var("SV_TRACE_N")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(40);
        let mut eng = SvEngine::new();
        eng.set_reference_generation(true);
        eng.set_param(ParamId::Personality, pid as i32).expect("pid");
        let ctx = eng.render_config();
        let frames = eng.frames_text(&word).expect("frames");
        let recs: Vec<crate::sv::PhonemeRecord> = frames
            .iter()
            .map(|f| crate::sv::PhonemeRecord {
                code: f.code,
                duration_ms: f.duration_ms,
                stress: f.stress,
                flags: f.flags,
                context: crate::sv::engine_tables::t4_feature(f.code),
                raw: [0; crate::sv::record::RECORD_STRIDE],
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        let port_events = fn08::emit_utterance(&recs, &ctx, &classes);
        let blob = std::fs::read(format!("/tmp/b7/engine_events_p{pid:02}_{word}.bin"))
            .expect("engine dump");
        let engine_events: Vec<CtlEvent> = blob
            .as_chunks::<0x20>()
            .0
            .iter()
            .map(CtlEvent::from_raw)
            .collect();
        println!("-- frame trace p{pid} {word} (ctx pitch {} range {} art {} tract {} style {} fam {})",
            ctx.pitch, ctx.range, ctx.artic_eff, ctx.tract, ctx.style, ctx.family_male);
        for i in 0..trace_n.min(port_events.len()).min(engine_events.len()) {
            let ev = &port_events[i];
            let ee = &engine_events[i];
            println!(
                "[{i:3}] code {:02x} rows {:02x} {:02x} {:02x} {:02x} {:02x} | eng {:02x} {:02x} {:02x} {:02x} {:02x} | cols {:02x}/{:02x}/{:02x} eng {:02x}/{:02x}/{:02x} | p {:04x} eng {:04x}",
                ev.code, ev.row_f1, ev.row_f3, ev.row_f2, ev.row_p4, ev.row_p5,
                ee.row_f1, ee.row_f3, ee.row_f2, ee.row_p4, ee.row_p5,
                ev.cols_f, ev.cols_tilt, ev.cols_p,
                ee.cols_f, ee.cols_tilt, ee.cols_p,
                ev.pitch, ee.pitch,
            );
        }
    }

    /// 001 emission diff (`--ignored --nocapture`): the PORT's fn+0x08
    /// emission for one personality/word byte-diffed against the ENGINE's
    /// own 0x20-byte table (the winedbg dump). Env: SV_PROBE_PID (default
    /// 19 Choir Boy — the `twenty_personalities` RMS-floor outlier),
    /// SV_PROBE_WORD (default hello). Classifies each diverging field so
    /// the blocker names its stage (codes/durations = L1's streams; the
    /// gain/amplitude/row/col bytes = this lane's preset row sync).
    #[test]
    #[ignore]
    fn personality_emission_vs_engine_table() {
        use crate::sv::engine::SvEngine;
        use crate::sv::fn08;
        use crate::sv::param::ParamId;

        let pid: usize = std::env::var("SV_PROBE_PID")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(19);
        let word = std::env::var("SV_PROBE_WORD").unwrap_or_else(|_| "hello".into());
        let path = format!("/tmp/b7/engine_events_p{pid:02}_{word}.bin");
        let Ok(engine_blob) = std::fs::read(&path) else {
            panic!("no engine table dump at {path} (run /tmp/b7/dump_events.py first)");
        };
        let mut eng = SvEngine::new();
        eng.set_reference_generation(true);
        eng.set_param(ParamId::Personality, pid as i32).expect("pid");
        let ctx = eng.render_config();
        let frames = eng.frames_text(&word).expect("frames");
        let recs: Vec<crate::sv::PhonemeRecord> = frames
            .iter()
            .map(|f| {
                // the +0x16 flag words ride the Frame (the expander's flag
                // passes) — the fn+0x08 window laws + first_event_flags
                // need the real bits, not the vowel|stress approximation.
                crate::sv::PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                }
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(
                f.code,
            ))))
            .collect();
        let port_events = fn08::emit_utterance(&recs, &ctx, &classes);
        let engine_events: Vec<CtlEvent> = engine_blob
            .as_chunks::<0x20>()
            .0
            .iter()
            .map(CtlEvent::from_raw)
            .collect();
        println!(
            "p{pid} {word}: port {} events, engine {} events (dump {path})",
            port_events.len(),
            engine_events.len(),
        );
        let n = port_events.len().min(engine_events.len());
        let mut field_diffs: Vec<(&'static str, usize)> = Vec::new();
        let bump = |name: &'static str, hits: &mut Vec<(&'static str, usize)>| {
            match hits.iter_mut().find(|(n, _)| *n == name) {
                Some((_, c)) => *c += 1,
                None => hits.push((name, 1)),
            }
        };
        let raws = |ev: &CtlEvent| {
            let mut b = [0u8; 0x20];
            b[0x00] = ev.row_f1;
            b[0x01] = ev.row_f3;
            b[0x02] = ev.row_f2;
            b[0x03] = ev.row_p4;
            b[0x04] = ev.row_p5;
            b[0x06] = ev.cols_f;
            b[0x07] = ev.cols_tilt;
            b[0x08] = ev.cols_p;
            b[0x09] = ev.row_noise;
            b[0x0a] = ev.dur;
            b[0x0b] = ev.code;
            b[0x0d] = ev.wave_a;
            b[0x0e] = ev.wave_b;
            b[0x0f] = ev.wave_mix;
            b[0x10] = ev.gain_idx;
            b[0x11] = ev.amp_a_idx;
            b[0x12] = ev.amp_b_idx;
            b[0x13] = ev.noise_gain_idx;
            b[0x14] = ev.col_noise;
            b[0x17] = ev.flags;
            b[0x18..0x1a].copy_from_slice(&ev.pitch.to_le_bytes());
            b[0x1a] = ev.sel_1a;
            b[0x1b] = ev.seq;
            b[0x1c..0x1e].copy_from_slice(&ev.w1c.to_le_bytes());
            b[0x1e..0x20].copy_from_slice(&ev.w1e.to_le_bytes());
            b
        };
        for i in 0..n {
            let pe = raws(&port_events[i]);
            let ee = raws(&engine_events[i]);
            if pe == ee {
                continue;
            }
            let names = [
                ("row_f1", 0x00), ("row_f3", 0x01), ("row_f2", 0x02),
                ("row_p4", 0x03), ("row_p5", 0x04), ("cols_f", 0x06),
                ("cols_tilt", 0x07), ("cols_p", 0x08), ("row_noise", 0x09),
                ("dur", 0x0a), ("code", 0x0b), ("wave_a", 0x0d), ("wave_b", 0x0e),
                ("wave_mix", 0x0f), ("gain_idx", 0x10), ("amp_a_idx", 0x11),
                ("amp_b_idx", 0x12), ("noise_gain_idx", 0x13), ("col_noise", 0x14),
                ("flags", 0x17), ("pitch", 0x18), ("sel_1a", 0x1a), ("seq", 0x1b),
                ("w1c", 0x1c), ("w1e", 0x1e),
            ];
            let mut fields = String::new();
            for (name, off) in names {
                let w = &pe[off..off
                    + if matches!(name, "pitch" | "w1c" | "w1e") { 2 } else { 1 }];
                let e = &ee[off..off + w.len()];
                if w != e {
                    bump(name, &mut field_diffs);
                    fields.push_str(&format!(" {name} {w:02x?}≠{e:02x?}"));
                }
            }
            if i < 24 || field_diffs.iter().map(|(_, c)| c).sum::<usize>() < 60 {
                println!("  [{i}] port {} vs engine {}", hexs(&pe), hexs(&ee));
                if !fields.is_empty() {
                    println!("       {fields}");
                }
            }
        }
        println!("field divergence counts:");
        for (name, c) in &field_diffs {
            println!("  {name}: {c}/{n}");
        }
    }

    /// byte-row helper for the emission probe (space-separated hex).
    fn hexs(b: &[u8]) -> String {
        b.iter().map(|x| format!("{x:02x}")).collect::<Vec<_>>().join(" ")
    }

    /// 001 level census (`--ignored --nocapture`): every Win16 preset's
    /// hello RMS (raw i16 units) under the TRUE resonator law — the
    /// calibration data for the completeness floor in
    /// `twenty_personalities_render_distinct_audio` (its 0.005 floor was
    /// set under the L10 chained resonator, which inflated level for hot
    /// emission bytes; the engine's own Choir Boy reference renders at
    /// RMS 1632 while the port's emission diverges — see the p19 probe).
    #[test]
    #[ignore]
    fn level_census_all_personalities() {
        use crate::sv::engine::{SvEngine, VoiceEngine, VoiceSpec};
        use crate::sv::param::ParamId;
        for (idx, preset) in crate::sv::presets::PRESETS_WIN16.iter().enumerate() {
            let mut eng = SvEngine::new();
            eng.set_param(ParamId::Personality, idx as i32).expect("pid");
            let a = eng.speak("hello", &VoiceSpec::default()).expect("render");
            let rms = (a.samples.iter().map(|s| s * s).sum::<f32>() / a.samples.len() as f32)
                .sqrt();
            println!("p{:02} {:12} rms {:.5} (raw {:.0})", idx, preset.name, rms, rms * 32768.0);
        }
    }

    /// `sample_parts` — `(chain_in, branch_dx2, mix)` per core sample for
    /// the first 300 samples, beside the reference PCM. Whichever column
    /// diverges first names the stage (excitation/gain/tilt vs resonator
    /// chain vs the 0x21a noise path).
    #[test]
    #[ignore]
    fn engine_table_sample_bisect() {
        let table =
            std::fs::read("/tmp/b7/engine_events_p00_banana.bin").expect("dump");
        let events: Vec<CtlEvent> = table
            .as_chunks::<0x20>()
            .0
            .iter()
            .map(CtlEvent::from_raw)
            .collect();
        let mut r = CtlRenderer::new(CtlFormat::default_11025());
        r.begin_utterance();
        let mut prev_code: Option<u8> = None;
        let mut samples = Vec::new();
        let mut ev_stats: Vec<(usize, String, i32)> = Vec::new();
        'outer: for (ei, ev) in events.iter().skip(5).enumerate() {
            if ev.row_f1 == 0xff {
                break;
            }
            if matches!(prev_code, Some(1 | 2)) {
                break;
            }
            let wave_a = WAVETABLES[usize::from(ev.wave_a) % 12];
            let wave_b = WAVETABLES[usize::from(ev.wave_b) % 12];
            let n = r.apply_event(ev);
            let mut peak = 0i32;
            let start = samples.len();
            for _ in 0..n {
                let parts = r.sample_parts(wave_a, wave_b);
                peak = peak.max(parts.2.unsigned_abs() as i32);
                samples.push(parts);
                if samples.len() >= 12288 {
                    break 'outer;
                }
            }
            ev_stats.push((
                start,
                format!(
                    "ev{:3} g{:3} aA{:3} aB{:3} ns{:3} w{}/{} m{:02x} p{:5} peak {peak}",
                    ei + 5, ev.gain_idx, ev.amp_a_idx, ev.amp_b_idx,
                    ev.noise_gain_idx, ev.wave_a, ev.wave_b, ev.wave_mix, ev.pitch,
                ),
                peak,
            ));
            prev_code = Some(ev.code);
        }
        for (start, desc, peak) in &ev_stats {
            if *peak > 2000 {
                println!("EV {start:5} {desc}");
            }
        }
        let raw = std::fs::read(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/../../..//svref/svwin/p00_Male_banana.wav"
        ))
        .expect("reference wav");
        let mut pos = 12usize;
        let mut data: Option<&[u8]> = None;
        while pos + 8 <= raw.len() {
            let id = &raw[pos..pos + 4];
            let size = u32::from_le_bytes([
                raw[pos + 4], raw[pos + 5], raw[pos + 6], raw[pos + 7],
            ]) as usize;
            if id == b"data" {
                data = Some(&raw[pos + 8..pos + 8 + size]);
            }
            pos += 8 + size + (size & 1);
        }
        let reff: Vec<i16> = data
            .expect("data chunk")
            .as_chunks::<2>()
            .0
            .iter()
            .map(|c| i16::from_le_bytes(*c))
            .collect();
        // the reference's units are OUTPUT words: 16-bit mono = one word
        // per core sample, and each output word = (mix << 3) & 0xffff —
        // compare reff against mix<<3 >>3 sanity: print raw pairs.
        for (i, (cin, dx2, mix)) in samples.iter().enumerate() {
            println!(
                "{i:4} chain_in {cin:6} dx2 {dx2:6} mix {mix:6} out {:6} ref {:6}",
                ((*mix as u16 as i32) << 3) as u16 as i16,
                reff.get(i).copied().unwrap_or(0),
            );
        }
    }

    /// The synth plays from event index 5 (the 0x1c0063a9/0x1c0069ca
    /// lead-trim): a list with five trimmed head events renders identical
    /// output bytes to the same events without them.
    #[test]
    fn render_trims_the_five_head_events() {
        // gain_idx 1 (T3308[1]=23 ≠ 0) makes the played events audible so
        // the byte identity below proves WHICH events played, not just how
        // many. The two lists share events[5..] but differ in the first
        // five slots (pitch AND gain) — if the trim were missing, the heads
        // would leak into the output and the bytes would differ.
        let mk = |p: u16| CtlEvent { pitch: p, dur: 75, ..CtlEvent::default() };
        let loud = |p: u16| CtlEvent { pitch: p, dur: 75, gain_idx: 1, ..CtlEvent::default() };
        let trimmed = vec![mk(1), mk(2), mk(3), mk(4), mk(5), loud(6), loud(7)];
        let other_head = vec![
            loud(200), loud(210), loud(220), loud(230), loud(240),
            loud(6), loud(7),
        ];
        let a = CtlRenderer::new(CtlFormat::default_11025()).render_events(&trimmed, true);
        let b = CtlRenderer::new(CtlFormat::default_11025()).render_events(&other_head, true);
        // both play exactly their events[5..]: loud(6), loud(7) — the first
        // five slots are the unplayed pre-roll whatever their content.
        assert_eq!(a, b);
        assert!(!a.iter().all(|&b| b == 0), "the played events must be audible");
        // two events × N=91 samples = 182 words, padded to the 0x2000-byte
        // pump buffer (4096 words).
        assert_eq!(a.len(), 8192);
    }

    /// The silence gate (.text+0x6df3-0x6e25): when this AND the previous
    /// event's [+0x10]/[+0x11] bytes are all ≤ 0x0e, the y1/y2 state pairs
    /// of 0x1b6/0x1ca/0x1de/0x1f2/0x242 are zeroed at the gated event's
    /// prep — the coefficient deltas survive, the ring-down does not.
    #[test]
    fn silence_gate_zeroes_state_pairs_on_two_consecutive_quiet_events() {
        let loud = CtlEvent { pitch: 800, dur: 100, gain_idx: 60, amp_a_idx: 60, ..CtlEvent::default() };
        let quiet = CtlEvent { pitch: 0, dur: 100, gain_idx: 2, amp_a_idx: 2, ..CtlEvent::default() };
        let quiet_amp20 = CtlEvent { pitch: 0, dur: 100, gain_idx: 2, amp_a_idx: 20, ..CtlEvent::default() };
        let wave = &EXC4;

        // Ring the sections with a loud event.
        let mut r = CtlRenderer::new(CtlFormat::default_11025());
        let _ = r.apply_event(&loud);
        for _ in 0..34 {
            let _ = r.sample(wave, wave);
        }
        assert!([0usize, 1, 2, 3, 7].iter().any(|&i| r.res[i].y1 != 0),
            "the loud event must leave the sections ringing");

        // prev = None: the first quiet event cannot gate.
        let _ = r.apply_event(&quiet);
        assert!([0usize, 1, 2, 3, 7].iter().any(|&i| r.res[i].y1 != 0));
        // prev qualifies too: the gate fires and cuts all five state pairs.
        let deltas = [r.res[0].delta_a, r.res[1].delta_a, r.res[2].delta_a];
        let _ = r.apply_event(&quiet);
        for i in [0usize, 1, 2, 3, 7] {
            assert_eq!(r.res[i].y1, 0, "section {i} y1 must be zeroed by the gate");
            assert_eq!(r.res[i].y2, 0, "section {i} y2 must be zeroed by the gate");
        }
        // the coefficient deltas survive the gate (only state dies).
        assert_eq!(r.res[0].delta_a, deltas[0]);
        assert_eq!(r.res[1].delta_a, deltas[1]);
        assert_eq!(r.res[2].delta_a, deltas[2]);

        // amp_a = 20 breaks the ≤ 0x0e chain: no gate.
        let mut r2 = CtlRenderer::new(CtlFormat::default_11025());
        let _ = r2.apply_event(&loud);
        for _ in 0..34 {
            let _ = r2.sample(wave, wave);
        }
        let kept: [i16; 5] = [0usize, 1, 2, 3, 7].map(|i| r2.res[i].y1);
        let _ = r2.apply_event(&quiet_amp20);
        let _ = r2.apply_event(&quiet);
        for (i, y) in [0usize, 1, 2, 3, 7].iter().zip(kept) {
            assert_eq!(r2.res[*i].y1, y, "a broken chain must leave section {i} ringing");
        }

        // a loud event after quiet events does not gate (its gain > 0x0e).
        let mut r3 = CtlRenderer::new(CtlFormat::default_11025());
        let _ = r3.apply_event(&loud);
        for _ in 0..34 {
            let _ = r3.sample(wave, wave);
        }
        let kept3: [i16; 5] = [0usize, 1, 2, 3, 7].map(|i| r3.res[i].y1);
        let _ = r3.apply_event(&quiet);
        let _ = r3.apply_event(&loud);
        for (i, y) in [0usize, 1, 2, 3, 7].iter().zip(kept3) {
            assert_eq!(r3.res[*i].y1, y, "a loud event must never gate (section {i})");
        }
    }

    /// The (f)-branch polarity (.text+0x682b-0x683f): the branch term is
    /// `((0x21a-out)*noise_gain)>>15 − (w2>>2)>>5` — the resonated noise
    /// MINUS the raw noise — × amp_b. With zeroed sections and amp_a = 0
    /// the whole sample reduces to `amp_b * (21 − 10) >> 15-ish = 45`.
    #[test]
    fn branch_f_drives_amp_b_times_resonated_minus_raw_noise() {
        let mut r = CtlRenderer::new(CtlFormat::default_11025());
        r.amp5_acc = 0;
        r.amp5_delta = 0; // amp_a = 0: the (d) noise add dies
        r.amp6_acc = 0;
        r.amp6_delta = 16384_i32 << 16; // t ≥ 0 → amp_b = 16384
        r.noise_gain = 2048;
        let wave = &EXC4;
        // w1 = NOISE_STREAM[0] (×0), w2 = NOISE_STREAM[1] = 1374:
        // cin = 1374>>2 = 343; res[5].step(343) with zero coeffs → 343;
        // shld(343*2048, 1) = 21; 21 − (343>>5 = 10) = 11;
        // p2 = 11*16384 = 180224; dx1 = 5; dx2 = (5<<3)|(0xC000>>13 = 6) = 46.
        let mix = r.sample(wave, wave);
        assert_eq!(mix, 46);
        assert_ne!(mix, -46, "the L14 operand swap would flip this sign");
    }
}
