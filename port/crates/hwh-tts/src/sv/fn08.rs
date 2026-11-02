//! The fn+0x08 EVENT EMISSION stage (ticket L10): how the per-frame slot
//! trajectories become the 0x20-byte CTL event stream the sample loop
//! consumes. Transcribed from SVENG32 .text+0x1c2046c0..0x1c205fbc; the
//! full law spec (with every proving address) is
//! `.omc/org/20261102-0036/notes/fn08-middle-law.md`.
//!
//! # Utterance flow (the driver law, SVctl32 0x1c007d90 + the prep chain)
//!
//! 1. The allocator (0x1c00e970) calloc's `(4 + Σ rendered frames)` events
//!    (zeroed — the +0x0c..+0x0f bytes are 0; no writer exists anywhere in
//!    the pipeline [VERIFY-writer-outside-fn08]), stores the base at
//!    [WORK+0xfa] and [WORK+0xfe], and writes word[code]=0xff into the
//!    terminal pad record (closing the L9 [VERIFY-pad-code]).
//! 2. fn+0x08 per record (the pad call re-arms the one-time init and emits
//!    nothing, 0x1c2046d3-0x1c2046f1).
//! 3. The terminator event at the final cursor (0x1c007e0f-0x1c007e25).
//! 4. The pitch passes (0x1c203ae0 + 0x1c0104d0 twice).
//! 5. [WORK+0x314] = 0xff arms the synth init (0x1c005aba); the synth plays
//!    from fe = fa+0x80 with the first read at fe+0x20 — the lead-trim law
//!    [VERIFY-playhead-lead-trim].

use super::ctl::CtlEvent;
use super::eng_data::{
    GLIDE_ENDPOINTS, GLIDE_FACTORS, T206004, T206104, T206204, T206304, T20661E,
};
use super::engine_tables::T4_PHONEMES;
use super::record::PhonemeRecord;

/// Slot indices (the 17 named slots; value buffers at 0x1c2520f0 + 0x400*i).
pub mod slot {
    pub const F0: usize = 0;
    pub const F1: usize = 1;
    pub const F2: usize = 2;
    pub const F3: usize = 3;
    pub const B1: usize = 4;
    pub const B2: usize = 5;
    pub const B3: usize = 6;
    pub const AV: usize = 7;
    pub const AF: usize = 8;
    pub const AH: usize = 9;
    pub const AK: usize = 10;
    pub const K1: usize = 11;
    pub const Q1: usize = 12;
    pub const TL: usize = 13;
    pub const DI: usize = 14;
    pub const MH: usize = 15;
    pub const MW: usize = 16;
    /// The six slots the per-phoneme target loader arms (0x1c201b87-bd2).
    pub const FB: [usize; 6] = [F1, B1, F2, B2, F3, B3];
}

const FRAME_BUF_WORDS: usize = 512; // 0x400 bytes per slot buffer

/// The utterance-scope ctx fields the frame law consumes (the SV-param sync
/// law, SVctl32 0x1c010590; names per the registry value order).
#[derive(Debug, Clone, Default)]
pub struct Ctx {
    /// +0x44 Rate carrier (event +0xa = max(1, v>>1)).
    pub rate: i16,
    /// +0x46 Pitch word (anchors + the style-2 events).
    pub pitch: i16,
    /// +0x4c Style (2 = per-event pitch word; 3 = running fill; 4 = token
    /// schedule; presets carry 0/2/4; 0 = the anchor contour).
    pub style: i16,
    /// +0x56 Tract (the 1/2/3/else shape branches).
    pub tract: i16,
    /// +0x60 ArticEff (the open-quotient scale cxi = v+0xa).
    pub artic_eff: i16,
    /// +0x64 Range (the anchor pitch scaling).
    pub range: i16,
    /// +0xb0 Key (the 0xb4 negative-arg fold law, 0x1c203b46).
    pub key: i16,
    /// +0xb2 Transpose (the 0x8c token handler, 0x1c203b34).
    pub transpose: i16,
    /// +0x66 Jitter (the CTL prep jitter law, 0x1c00e6d3; the SVctl32
    /// voice-table word at 0x1c0166ac + 74×voice + 0xa).
    pub jitter: i16,
    /// +0x5e Glottal source (the prep case table 0x1c00e908; the voice-
    /// table word at 0x1c0166ac + 74×voice).
    pub glottal: i16,
    /// The core output rate (SVctl32 0x1c0105cc-0x1c0105e3: 8000 iff
    /// flags&0x02000000 else 11025) — used by the §7 pitch-word rescale.
    pub core_rate: i32,
    /// +0x2f8 VMode (the 1/2/else slew branch).
    pub vmode: i16,
    /// +0x88/+0x8a/+0x8c: the AV/AH/AF bias cursor adders.
    pub avb: i16,
    pub ahb: i16,
    pub afb: i16,
    /// +0x90/+0x92/+0x94: B1/B2/B3 percent (the /0x64 laws).
    pub b1p: i16,
    pub b2p: i16,
    pub b3p: i16,
    /// +0x96/+0x98/+0x9a: F1/F2/F3 percent.
    pub f1p: i16,
    pub f2p: i16,
    pub f3p: i16,
    /// +0x9c/+0xa0: B1/B2 amp slew targets; +0x9e/+0xa2: B1/B2 bw targets.
    pub b1_amp: i16,
    pub b2_amp: i16,
    pub b1_bw: i16,
    pub b2_bw: i16,
    /// +0x8e Tone (the final AV add).
    pub tone: i16,
    /// +0x68 UpSmooth (the rising pitch smoothing factor).
    pub up_smooth: i16,
    /// +0x6a DownSmooth (the falling pitch smoothing factor).
    pub down_smooth: i16,
}

/// One slot record (the .data record fields the laws touch).
#[derive(Debug, Clone)]
struct SlotRecord {
    /// +8: glide start (armed from the previous phoneme's +0x18).
    start: i32,
    /// +0xc: glide target (armed from +0x1c).
    target: i32,
    /// +0x18: the new target (the T4 row of the next phoneme).
    tgt_new: i32,
    /// +0x1c: the target variant (copied from +0x18 unless the alt-row flag).
    tgt_new2: i32,
    /// +0x20/+0x24: the scratch/value glide endpoints.
    glide_a: i32,
    glide_b: i32,
    /// +0x34: the glide-speed seed (const 3; the ArticSp+3 overwrite).
    seed: i32,
    /// +0x2c: the sel low part (7).
    sel_lo: i32,
}

impl SlotRecord {
    fn new(level: i32) -> Self {
        SlotRecord {
            start: level,
            target: level,
            tgt_new: level,
            tgt_new2: level,
            glide_a: level,
            glide_b: level,
            seed: 3,
            sel_lo: 7,
        }
    }
}

/// The fn+0x08 emitter (per engine; re-armed per utterance by the pad call).
#[derive(Debug, Clone)]
pub struct Fn08Emitter {
    recs: [SlotRecord; 17],
    bufs: [[i16; FRAME_BUF_WORDS]; 17],
    /// esp+0x38: the B1-amp slew state (seeded from ctx once).
    slew_amp_b1: i32,
    /// esp+0x3c: the B2-amp slew state.
    slew_amp_b2: i32,
    /// esp+0x40: the B1-bw slew state.
    slew_bw_b1: i32,
    /// esp+0x44: the B2-bw slew state.
    slew_bw_b2: i32,
    /// esp+0x2c stack persistence [VERIFY-voiced-esp2c]: the voiced paths
    /// never write it; the unvoiced cursor load does.
    stack_esp2c: i32,
    /// per-phoneme transients (the window decode's stored bytes)
    voiced: bool,
    emphasis: bool,
    s_class_dec: Option<u8>,
    frame_seq: u8,
    token_flags: u8,
}

impl Fn08Emitter {
    /// The one-time init (0x1c20470b-0x1c204a1c): the +8 level defaults
    /// (F0 100, F1 400, F2 1400, F3 2400, B1 100, B2 100, B3 200, K1 3000,
    /// Q1 400, TL 15, AV/AH/AF/AK/DI/MH/MW 0) seed every dword field.
    #[must_use]
    pub fn new() -> Self {
        let defaults: [i32; 17] = [
            0x64, 0x190, 0x578, 0x960, 0x64, 0x64, 0xc8, 0, 0, 0, 0, 0xbb8, 0x190, 0xf, 0, 0, 0,
        ];
        Fn08Emitter {
            recs: std::array::from_fn(|i| SlotRecord::new(defaults[i])),
            bufs: [[0; FRAME_BUF_WORDS]; 17],
            slew_amp_b1: 0,
            slew_amp_b2: 0,
            slew_bw_b1: 0,
            slew_bw_b2: 0,
            stack_esp2c: 0,
            voiced: false,
            emphasis: false,
            s_class_dec: None,
            frame_seq: 0,
            token_flags: 0,
        }
    }

    /// The per-phoneme transient decode (the window bytes):
    /// `voiced` = dword[R+0x12] & 0x8000 (byte[0x1c252071]&0x80);
    /// `emphasis` = byte[WORK+0x55]&2 [VERIFY-emphasis-flag — default off];
    /// `s_class` = Some(dec) when R.ctx&0x0004_0000 and &0x0800_0000, with
    /// dec = 5 (the voiced-neighbour law, 0x1c204d9c-0x1c204dc0) or 0x3c.
    pub fn begin_phoneme(&mut self, ctx_dword: u32, emphasis: bool, s_class: Option<u8>) {
        self.voiced = ctx_dword & 0x8000 != 0;
        self.emphasis = emphasis;
        self.s_class_dec = s_class;
    }

    /// The per-phoneme target load (0x1c201b80 + the arm 0x1c203010 +
    /// the AV/AH endpoint tables 0x1c2030e0). `next_code` = R+1's code
    /// (R+2's when R+1 ∈ {0x4b, 0x4c}); `class`/`prev_class` = the
    /// classifier outputs for R / R-1.
    pub fn load_targets(&mut self, next_code: u8, class: u16, prev_class: u16) {
        // arm: [+8]=[+0x18]; [+0xc]=[+0x1c]; [+0x20]=[+0x24] (0x1c203010)
        for &s in &slot::FB {
            let r = &mut self.recs[s];
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        for &s in &[slot::AV, slot::AH] {
            let r = &mut self.recs[s];
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        // the T4 row targets (0x1c201c0d-0x1c201c48: +6/+8/+0xa/+0xc/+0xe/
        // +0x10 -> F1/F2/F3/B1/B2/B3 rec+0x18)
        let row = &T4_PHONEMES[usize::from(next_code).min(T4_PHONEMES.len() - 1)];
        self.recs[slot::F1].tgt_new = i32::from(row.params[0]);
        self.recs[slot::F2].tgt_new = i32::from(row.params[1]);
        self.recs[slot::F3].tgt_new = i32::from(row.params[2]);
        self.recs[slot::B1].tgt_new = i32::from(row.params[3]);
        self.recs[slot::B2].tgt_new = i32::from(row.params[4]);
        self.recs[slot::B3].tgt_new = i32::from(row.params[5]);
        // +0x1c := +0x18 (the flag-clear copy, 0x1c201c92-0x1c201cd0)
        for &s in &slot::FB {
            let r = &mut self.recs[s];
            r.tgt_new2 = r.tgt_new;
        }
        // the IM/IN bandwidth overrides (0x1c201cec-0x1c201d2f)
        if next_code == 0x4b || next_code == 0x4c {
            let b1 = i32::from(row.params[3]) + 0xc8;
            self.recs[slot::B1].tgt_new = b1;
            self.recs[slot::B1].tgt_new2 = b1;
            let b2 = (i32::from(row.params[4]) + 0x28).max(0xc8);
            self.recs[slot::B2].tgt_new = b2;
            self.recs[slot::B2].tgt_new2 = b2;
            let b3 = (i32::from(row.params[5]) + 0x3c).max(0x12c);
            self.recs[slot::B3].tgt_new = b3;
            self.recs[slot::B3].tgt_new2 = b3;
        }
        // the AV/AH endpoint tables (0x1c2030e0-0x1c203150):
        // AV = byte[class(R)*100 + code(R+1)*10 + {0, 6}],
        // AH = byte[class(R-1)*100 + class(R)*10 + 3].
        let g = |row_sel: u16, col: u16, off: usize| -> i32 {
            let idx = usize::from(row_sel) * 100 + usize::from(col) * 10 + off;
            i32::from(GLIDE_ENDPOINTS[idx.min(GLIDE_ENDPOINTS.len() - 1)])
        };
        let cls = u16::from(class & 0xff);
        let nc = u16::from(next_code);
        self.recs[slot::AV].tgt_new = g(cls, nc, 0);
        self.recs[slot::AV].tgt_new2 = g(cls, nc, 6);
        self.recs[slot::AH].tgt_new = g(u16::from(prev_class & 0xff), cls, 3);
    }

    /// Fill the 17 value buffers for `frames` frames (0x1c2038a0 per slot +
    /// the amplitude conditioning) and apply the /s/ intro law
    /// (0x1c204d7e-0x1c204e40) when armed.
    pub fn fill_buffers(&mut self, frames: usize, ctx: &Ctx) {
        let f = frames;
        if f == 0 || f > FRAME_BUF_WORDS {
            return;
        }
        let fi = f as i32;
        for s in 0..17 {
            let rec = &self.recs[s];
            // hold/len/span/step (0x1c2038b2-0x1c2038ed)
            let hold = (0x19 * fi) / 100 + 1;
            let len = (0x4b * fi + 50) / 100;
            let span = (len - hold).max(1);
            let step = 0x8000 / span;
            let mut ramp = vec![0x100i32; f];
            let mut e = 0x8000 - step;
            for i in hold as usize..f {
                if e < 0 {
                    e = 0;
                }
                ramp[i] = e >> 7;
                e -= step;
            }
            ramp[f - 1] = 0;
            let sel = (rec.seed.min(8) * 16 + rec.sel_lo) as usize;
            let fac = GLIDE_FACTORS[sel.min(GLIDE_FACTORS.len() - 1)] as i32;
            // scratch glide rec+0x20 -> rec+8, ramp-weighted
            let mut cur = rec.glide_a;
            let mut scr = vec![0i16; f];
            for k in 0..f {
                cur += ((rec.start - cur) * fac) >> 8;
                scr[k] = ((ramp[k] * cur) >> 8) as i16;
            }
            // value glide rec+0x24 -> rec+0xc, time-reversed
            // (0x1c2039cd-0x1c203a4e)
            let mut cur2 = rec.glide_b;
            let buf = &mut self.bufs[s];
            for k in 0..f {
                let j = f - 1 - k;
                cur2 += ((rec.target - cur2) * fac) >> 8;
                let v = ((((0x100 - ramp[j]) * cur2) >> 8) as u16 as i16).wrapping_add(scr[j]);
                buf[j] = v;
            }
        }
        // the amplitude-table conditioning (0x1c204cf7-0x1c204d77):
        // AV/AF through T20661E; AH through T20661E then -0xa.
        for k in 0..f {
            let av = self.bufs[slot::AV][k];
            self.bufs[slot::AV][k] =
                i16::from(T20661E[usize::try_from(i32::from(av).max(0)).unwrap_or(255).min(255)]);
            let ah = self.bufs[slot::AH][k];
            let t = i32::from(
                T20661E[usize::try_from(i32::from(ah).max(0)).unwrap_or(255).min(255)],
            )
            .wrapping_sub(0xa);
            self.bufs[slot::AH][k] = t as i16;
            let af = self.bufs[slot::AF][k];
            self.bufs[slot::AF][k] =
                i16::from(T20661E[usize::try_from(i32::from(af).max(0)).unwrap_or(255).min(255)]);
        }
        // the /s/ intro law (0x1c204d7e-0x1c204e40)
        if let Some(dec) = self.s_class_dec.take() {
            let d = i16::from(dec);
            for k in 0..f {
                self.bufs[slot::AV][k] = self.bufs[slot::AV][k].wrapping_sub(d);
                self.bufs[slot::AH][k] = 0;
                self.bufs[slot::F1][k] = if ctx.tract == 1 { 0xfa } else { 0x78 };
                self.bufs[slot::B1][k] = self.bufs[slot::B1][k].wrapping_add(0x28);
                self.bufs[slot::B2][k] = self.bufs[slot::B2][k].wrapping_add(0xfa);
            }
        }
    }

    /// One frame (0x1c205324-0x1c205dd5): the slot math + the event write.
    /// `k` = the frame index, `frames` = this phoneme's count, `code` =
    /// R's code byte. The cursor adders mutate the buffers in place exactly
    /// as the binary's +2-cursor writes do.
    #[allow(clippy::too_many_lines)]
    pub fn frame(&mut self, k: usize, code: u8, ctx: &Ctx) -> CtlEvent {
        // 1.1 the AV seed: word[[0x1c251a64]] >> 8 (the TL slot cursor)
        let mut av = i32::from(self.bufs[slot::TL][k]) >> 8;
        // 1.2 the voiced/unvoiced bases (0x1c205330-0x1c205410)
        let (f1, f2, f3, mut b1, b2, b3);
        if self.voiced {
            let idx = i32::from(code).wrapping_sub(0x3c);
            if idx >= 0 && (idx as u32) <= 0x1c {
                // the class constants (0x1c205fcc dispatch resolved from
                // the DLL data — see eng_data.rs); esp+0x2c keeps its stack
                // value [VERIFY-voiced-esp2c]
                let cls = super::eng_data::T205FE4_CLASS[idx as usize] as usize;
                let b2s = self.stack_esp2c;
                match super::eng_data::T205FCC[cls.min(5)] {
                    0x1c205389 => {
                        (f1, f2, f3, b1, b2, b3) = (0x640, 0x1f4, 0x109, 0x8fc, b2s, 0x3c);
                    }
                    0x1c2053ad => {
                        (f1, f2, f3, b1, b2, b3) = (0x6d6, 0x1f4, 0xfa, 0x8ca, b2s, 0x3c);
                    }
                    _ => {
                        (f1, f2, f3, b1, b2, b3) = (0x4a1, 0x1f4, 0x14a, 0x898, b2s, 0x3c);
                    }
                }
            } else {
                // the ja path (fall-in at 0x1c205414): no constants
                (f1, f2, f3, b1, b2, b3) = (0, 0, 0, 0, self.stack_esp2c, 0);
            }
        } else {
            f1 = i32::from(self.bufs[slot::F1][k]);
            f2 = i32::from(self.bufs[slot::F2][k]);
            f3 = i32::from(self.bufs[slot::F3][k]);
            b1 = i32::from(self.bufs[slot::B1][k]);
            b2 = i32::from(self.bufs[slot::B2][k]);
            b3 = i32::from(self.bufs[slot::B3][k]);
            self.stack_esp2c = b2; // the esp+0x2c store (0x1c205406-0x1c20540c)
        }
        // 1.3 the vmode slew (0x1c205414-0x1c2054e5)
        match ctx.vmode {
            1 => {
                if ctx.tract == 0 {
                    b1 += 0x3c;
                }
                {
                    let other = self.bufs[slot::AV][k];
                    slew_max(&mut self.bufs[slot::AH][k], &other, 7);
                }
                let w = i32::from(self.bufs[slot::AV][k]);
                if w > 0x14 {
                    self.bufs[slot::AV][k] = (w + 4) as i16;
                }
                av -= 4;
            }
            2 => {
                {
                    let other = self.bufs[slot::AV][k];
                    slew_max(&mut self.bufs[slot::AH][k], &other, 3);
                }
                b1 = 0xc8;
                self.bufs[slot::AV][k] = 0;
            }
            _ => {
                if self.voiced {
                    self.bufs[slot::AH][k] = 0;
                } else {
                    {
                    let other = self.bufs[slot::AV][k];
                    slew_max(&mut self.bufs[slot::AH][k], &other, 0x14);
                }
                }
            }
        }
        if self.voiced {
            let v = i32::from(self.bufs[slot::AH][k]) - 7;
            self.bufs[slot::AH][k] = v as i16;
        }

        // 1.4 the tract shape branch (0x1c2054e9-0x1c2057b7)
        let cxi = i32::from(ctx.artic_eff) + 0xa;
        let mut esp1c = f1;
        let mut ebp = f2;
        let mut esp18 = f3;
        let mut b1o;
        let mut b2o;
        let mut b3o = b3;
        if ctx.tract == 1 {
            // 0x1c2054f4-0x1c205527
            av -= 5;
            add(&mut self.bufs[slot::AV][k], -0xa);
            add(&mut self.bufs[slot::AH][k], -0x14);
            add(&mut self.bufs[slot::AF][k], -6);
            add(&mut self.bufs[slot::K1][k], 0x96);
            b1o = b1;
            b2o = b2;
        } else if ctx.tract == 2 {
            // 0x1c20552c-0x1c20560b
            av -= 1;
            add(&mut self.bufs[slot::AV][k], -0xd);
            let f1orig = esp1c;
            add(&mut self.bufs[slot::AH][k], -0x16);
            let f2orig = ebp;
            add(&mut self.bufs[slot::AF][k], -7);
            esp18 += 0x429;
            let f1n = ((esp1c - 0x1c2) * cxi).wrapping_mul(145) / 1000 + 0x2e4;
            let f2n = ((ebp - 0x5aa) * cxi).wrapping_mul(145) / 1000 + 0x834;
            esp18 = esp18.max(f2n + 0x15e);
            b1o = (f1n * b1 / f1orig.max(1)) + 0x96;
            b2o = b2 * f2n / f2orig.max(1) + 0x32;
            b1o = b1o.clamp(0x64, 0x12c);
            add(&mut self.bufs[slot::K1][k], 0xfa);
            esp1c = f1n;
            ebp = f2n;
        } else {
            // 0x1c205610-0x1c2057b7 (tract 3 and else)
            let f1orig = esp1c;
            let f2orig = ebp;
            let f3base = esp18;
            let d1 = esp1c - 0x1c2;
            let d2 = ebp - 0x5aa;
            let d3 = esp18 - 0x9a1;
            let (f1n, f2n, f3n);
            if ctx.tract == 3 {
                f1n = (d1 * cxi).wrapping_mul(92) / 1000 + 0x190;
                f2n = (d2 * cxi).wrapping_mul(92) / 1000 + 0x564;
                let mut x3 = (d3 * cxi).wrapping_mul(92) / 1000 + 0x92e;
                if x3 - f2n < 0xfa {
                    x3 = f2n + 0xfa;
                }
                f3n = x3;
                add(&mut self.bufs[slot::K1][k], -0x64);
            } else {
                f1n = (d1 * cxi) * 4 * 25 / 1000 + 0x1c2;
                f2n = (d2 * cxi) * 4 * 25 / 1000 + 0x5aa;
                f3n = (d3 * cxi) * 4 * 25 / 1000 + 0x9a1;
            }
            esp18 = f3n;
            ebp = f2n;
            // STEP5 (0x1c205724-0x1c205767)
            let t1 = (f1n * b1) / f1orig.max(1);
            let t2 = b2 * f2n / f2orig.max(1);
            let t3 = b3 * f3n / f3base.max(1);
            b1o = t1.clamp(0x28, 0x12c);
            b2o = t2;
            b3o = t3;
            // the STEP7 common head (0x1c205769-0x1c2057b7)
            let d = ((i32::from(ctx.pitch) - 0x6e).max(0)) / 14;
            let d = d.min(0x14);
            add(&mut self.bufs[slot::AV][k], -d);
            add(&mut self.bufs[slot::AH][k], -0xd);
            add(&mut self.bufs[slot::AF][k], -2);
            esp1c = (f1n * 34) / 0x21;
        }
        // 1.5 the cursor adders + the /0x64 quantizations
        // (0x1c2057b9-0x1c2058e9)
        add(&mut self.bufs[slot::AV][k], i32::from(ctx.avb));
        add(&mut self.bufs[slot::AH][k], i32::from(ctx.ahb));
        add(&mut self.bufs[slot::AF][k], i32::from(ctx.afb));
        let fq = |pct: i16, x: i32| ((i32::from(pct) * x) / 0x64).clamp(0x64, 0xff0);
        let fqf = |pct: i16, x: i32| ((i32::from(pct) * x) / 0x64).clamp(0x28, 0x1f4);
        // the quantized values store BACK into esp+0x1c/ebp/esp+0x18
        // (0x1c2057e8-0x1c205864) — the event rows read them quantized.
        esp1c = fq(ctx.f1p, esp1c);
        ebp = fq(ctx.f2p, ebp);
        esp18 = fq(ctx.f3p, esp18);
        b1o = fqf(ctx.b1p, b1o);
        b2o = fqf(ctx.b2p, b2o);
        b3o = fqf(ctx.b3p, b3o);

        // 1.6 the amplitude slews (0x1c2058ed-0x1c205984, factor 625/8192)
        // — carried on the emitter between frames
        let (sa1, sa2, sw1, sw2) = (self.slew_amp_b1, self.slew_amp_b2, self.slew_bw_b1, self.slew_bw_b2);
        self.slew_amp_b1 = sa1 + ((i32::from(ctx.b1_amp) - sa1) * 625 >> 16);
        self.slew_amp_b2 = sa2 + ((i32::from(ctx.b2_amp) - sa2) * 625 >> 16);
        self.slew_bw_b1 = sw1 + ((i32::from(ctx.b1_bw) - sw1) * 625 >> 16);
        self.slew_bw_b2 = sw2 + ((i32::from(ctx.b2_bw) - sw2) * 625 >> 16);

        // 1.7 the AV finish + the 11/8 emphasis (0x1c20597d-0x1c205a9d)
        av += i32::from(ctx.tone);
        av = av.clamp(0, 0xf);
        let mut tl = i32::from(self.bufs[slot::Q1][k]);
        let mut k1v = i32::from(self.bufs[slot::K1][k]);
        if self.emphasis {
            esp1c = esp1c * 11 >> 3;
            b1o = b1o * 11 >> 3;
            ebp = ebp * 11 >> 3;
            b2o = b2o * 11 >> 3;
            esp18 = esp18 * 11 >> 3;
            b3o = b3o * 11 >> 3;
            self.slew_amp_b1 = (self.slew_amp_b1 * 11 >> 3).min(0xdac);
            self.slew_bw_b1 = self.slew_bw_b1 * 11 >> 3;
            self.slew_amp_b2 = self.slew_amp_b2 * 11 >> 3;
            self.slew_bw_b2 = self.slew_bw_b2 * 11 >> 3;
            k1v = (k1v * 11 >> 3).min(0xdac);
            tl = tl * 11 >> 3;
        }

        // 1.9/1.10 the event write (0x1c205b0d-0x1c205dd5)
        let q16t = |v: i32| -> u8 {
            let i = (v + 8 + if v < 0 { 15 } else { 0 }) >> 4;
            T206004[i.clamp(0, 255) as usize]
        };
        let q32t = |v: i32| -> u8 {
            let i = (v + 0x10 + if v < 0 { 31 } else { 0 }) >> 5;
            T206104[i.clamp(0, 255) as usize]
        };
        let q8t = |v: i32, t: &[u8; 256]| -> u8 {
            let i = (v + 4 + if v < 0 { 7 } else { 0 }) >> 3;
            t[i.clamp(0, 255) as usize]
        };
        let mut e = [0u8; 0x20];
        e[0x00] = q16t(esp1c);
        e[0x01] = q16t(ebp);
        e[0x02] = q16t(esp18);
        e[0x03] = q32t(self.slew_amp_b1);
        e[0x04] = q32t(self.slew_amp_b2);
        e[0x05] = 0;
        e[0x06] = (q8t(b1o + 4, &T206204) << 4) | q8t(b2o + 4, &T206204);
        e[0x07] = (q8t(b3o + 4, &T206204) << 4) | (av as u8);
        e[0x08] =
            (q8t(self.slew_bw_b1 + 4, &T206304) << 4) | q8t(self.slew_bw_b2 + 4, &T206304);
        e[0x09] = q32t(k1v + 0x10);
        e[0x0a] = u8::try_from((i32::from(ctx.rate) >> 1).max(1)).unwrap_or(u8::MAX);
        e[0x0b] = code;
        let cl2 = |s: usize| -> u8 {
            let v = i32::from(self.bufs[s][k]) * 2;
            if v >= 0x80 {
                0x80
            } else if v <= 0 {
                0
            } else {
                v as u8
            }
        };
        e[0x10] = cl2(slot::AV);
        e[0x11] = cl2(slot::AH);
        e[0x12] = cl2(slot::AF);
        let x13 = i32::from(self.bufs[slot::AK][k]) * 2 + 0x5c;
        e[0x13] = u8::try_from(x13.max(0)).unwrap_or(0xff);
        e[0x14] = q8t(tl + 4, &T206304) << 4;
        // +0x17: the token flag byte (8/0x20 OR'd by pitch tokens; the tail
        // adds 1 | flags&0x100<<1.. on the phoneme's FIRST event — the
        // caller applies that via `first_flags`).
        e[0x17] = self.token_flags;
        self.token_flags = 0; // one-shot (0x1c205ddc-0x1c205df3)
        // +0x18: the style law (0x1c205daa-0x1c205dd5). Style 2 stores
        // ctx+0x46 verbatim; the §7 rescale turns the Hz-domain value into
        // the period word at this store.
        let pw: u16 = if ctx.style == 2 { raw_pitch(ctx.pitch) } else { 0 };
        e[0x18] = (pw & 0xff) as u8;
        e[0x19] = (pw >> 8) as u8;
        e[0x1a] = 0; // the T1[·][0x17] selector — feeds only the flag-gated
                     // 0x3f0 side channel, no PCM effect [VERIFY-1a-selector]
        e[0x1b] = self.frame_seq;
        self.frame_seq = self.frame_seq.wrapping_add(1);
        CtlEvent::from_raw(&e)
    }

    /// OR extra flag bits into the phoneme's FIRST event
    /// (0x1c205eeb-0x1c205f1b: |1 always; |2 if rec.flags&0x100; |4 if
    /// rec.flags&0x80).
    pub fn first_event_flags(rec_flags: u32) -> u8 {
        let mut b = 1u8;
        if rec_flags & 0x0100 != 0 {
            b |= 2;
        }
        if rec_flags & 0x0080 != 0 {
            b |= 4;
        }
        b
    }

    /// OR token flag bits into the next event's +0x17 (the 0x334/0x352
    /// token handlers).
    pub fn or_token_flags(&mut self, bits: u8) {
        self.token_flags |= bits;
    }
}

/// `new = max(new - dec, other)` — the slew-max idiom (0x1c20542b-0x1c205444).
fn slew_max(dst: &mut i16, other: &i16, dec: i32) {
    let v = i32::from(*dst) - dec;
    let t = i32::from(*other);
    *dst = v.max(t) as i16;
}

/// 16-bit wrapping add (the binary's word adds wrap).
fn add(dst: &mut i16, v: i32) {
    *dst = (i32::from(*dst) + v) as i16;
}

/// The binary's word store of a Hz-domain pitch value (the fn08/reader
/// stores happen BEFORE the CTL prep rescale, so they carry raw Hz; the
/// word truncation is the binary's u16 store).
fn raw_pitch(v: i16) -> u16 {
    u16::try_from(i32::from(v).max(0)).unwrap_or(u16::MAX)
}

/// The anchor-pitch law core (0x1c204535-0x1c20456a): k = Range-scaled arg,
/// v = pitch * k / 0x6e.
#[must_use]
pub fn anchor_pitch(arg: i32, range: i16, pitch: i16) -> i16 {
    let k = if arg > 0x6e {
        (i32::from(range) * (arg - 0x6e)) / 0x64 + 0x6e
    } else {
        arg
    };
    ((i32::from(pitch) * k) / 0x6e) as i16
}

/// The pitch-contour smoothing pass (SVctl32 0x1c0104d0, called twice).
/// Two sweeps over the pre-terminator events:
/// 1. forward (0x1c010501-0x1c010532): cur = ev0.pitch<<8; for each event i
///    the walk `cur += (target_i − cur>>8) × factor` stores into event i's
///    OWN +0x18 (the pre-advanced `edx−=8` idiom) — factor = UpSmooth when
///    `target<<8 > cur` else DownSmooth (0x1c01050c-0x1c010512);
/// 2. backward (0x1c010534-0x1c010567): n−1 iterations from the last event
///    down to index 1, same walk, but the factor pick is INVERTED
///    (DownSmooth when `target<<8 >= cur`, 0x1c010547-0x1c01054f).
pub fn smooth_pitch(events: &mut [CtlEvent], up: i16, down: i16) {
    let n = events
        .iter()
        .position(|e| e.row_f1 == 0xff) // byte[+0x00] terminator
        .unwrap_or(events.len());
    if n == 0 {
        return;
    }
    let mut cur = i32::from(events[0].pitch) << 8;
    for i in 0..n {
        let target = i32::from(events[i].pitch);
        let factor = i32::from(if (target << 8) > cur { up } else { down });
        cur = cur.wrapping_add(target.wrapping_sub(cur >> 8).wrapping_mul(factor));
        events[i].pitch = ((cur >> 8) & 0xffff) as u16;
    }
    for i in (1..n).rev() {
        let target = i32::from(events[i].pitch);
        let factor = i32::from(if (target << 8) >= cur { down } else { up });
        cur = cur.wrapping_add(target.wrapping_sub(cur >> 8).wrapping_mul(factor));
        events[i].pitch = ((cur >> 8) & 0xffff) as u16;
    }
}

/// The whole fn+0x08 pipeline over one utterance's phoneme records:
/// per-phoneme targets/buffers/frames + the terminator + the pitch passes.
/// Records whose T4 feature carries the no-render bit (0x0010_0000 — the
/// allocator's skip test, 0x1c00e99a) emit nothing, matching the count.
pub fn emit_utterance(
    phonemes: &[PhonemeRecord],
    ctx: &Ctx,
    classes: &[u16],
) -> Vec<CtlEvent> {
    let mut em = Fn08Emitter::new();
    let mut out: Vec<CtlEvent> = Vec::new();
    let mut first = true;
    for (ri, rec) in phonemes.iter().enumerate() {
        if rec.code == super::record::CODE_END {
            break; // the pad: re-arms the init, emits nothing
        }
        let feat = u32::from(rec.code).min(109);
        let t4 = &T4_PHONEMES[feat as usize];
        if t4.feature & 0x0010_0000 != 0 {
            continue; // the no-render class (the allocator's skip)
        }
        // the next rendered phoneme's code (the lookahead target)
        let next_code = phonemes
            .iter()
            .skip(ri + 1)
            .find(|p| {
                T4_PHONEMES[usize::from(p.code).min(109)].feature & 0x0010_0000 == 0
            })
            .map_or(0x1bu8, |p| p.code as u8);
        let class = classes.get(ri).copied().unwrap_or(0);
        let prev_class = if ri > 0 { classes.get(ri - 1).copied().unwrap_or(0) } else { 0 };
        em.begin_phoneme(rec.context, false, None);
        em.load_targets(next_code, class, prev_class);
        let frames = usize::try_from((u32::from(rec.duration_ms) + 4) >> 3).unwrap_or(0);
        em.fill_buffers(frames, ctx);
        let first_flags = Fn08Emitter::first_event_flags(rec.flags);
        for k in 0..frames {
            let mut ev = em.frame(k, rec.code as u8, ctx);
            if first {
                ev.flags |= first_flags;
                first = false;
            }
            out.push(ev);
        }
    }
    // The pitch passes (fn08 record tail 0x1c205e82-0x1c205ee8 + the CTL
    // driver 0x1c005a91-0x1c005aa8). Style law: 2 = the per-frame words
    // (already stored by `frame`), 3 = the running fill (0x1c20430d), 0/4
    // = the anchor reader (0x1c203ae0; the style-4 token schedule needs
    // token streams the port does not build yet [VERIFY-style4-tokens]).
    // Event 0's word = ctx+0x46 (the init 0x1c20499f + the per-record tail
    // 0x1c205e74 rewrite of [ctx+0xfa]+0x18).
    if !out.is_empty() {
        out[0].pitch = raw_pitch(ctx.pitch); // the init 0x1c20499f + 0x1c205e74
    }
    let n_real = out.len();
    if ctx.style == 3 {
        let v = raw_pitch(ctx.pitch);
        for ev in out.iter_mut().take(n_real) {
            ev.pitch = v;
        }
    } else if ctx.style == 0 {
        let streams = super::pitch_reader::build_contour_streams(phonemes);
        let mut state = super::pitch_reader::ReaderState::default();
        let mut rctx = ctx.clone();
        let mut idx = 0usize;
        for (ri, rec) in phonemes.iter().enumerate() {
            if rec.code == super::record::CODE_END {
                break;
            }
            let t4 = &T4_PHONEMES[usize::from(rec.code).min(T4_PHONEMES.len() - 1)];
            if t4.feature & 0x0010_0000 != 0 {
                continue; // the no-render class: no events, not in the walk
            }
            let frames = usize::try_from((u32::from(rec.duration_ms) + 4) >> 3).unwrap_or(0);
            if frames == 0 {
                continue;
            }
            // The window globals come from the literal R±1/R±2 ring
            // neighbours (0x1c204a26-0x1c204bc7), including no-render
            // records — `Window::at` handles that.
            let w = super::pitch_reader::Window::at(phonemes, ri);
            let toks: Vec<super::pitch_reader::Token> = Vec::new(); // the
            // port builds no token streams yet [VERIFY-reader-token-streams]
            super::pitch_reader::read_record(
                &mut state,
                &streams,
                &w,
                &toks,
                &mut rctx,
                &mut out,
                idx,
                ctx.core_rate,
            );
            idx += frames;
        }
    }
    // The zero-fill interpolator (SVctl32 0x1c00f3e0, driver 0x1c005a91)
    // then the double smoothing pass (0x1c0104d0 × 2, 0x1c005a9a/aa3).
    super::pitch_reader::interpolate_zero_pitch(&mut out);
    // the terminator event (0x1c007e0f-0x1c007e25)
    let mut t = [0u8; 0x20];
    t[0] = 0xff;
    t[1] = 0xff;
    t[2] = 0xff;
    t[0x10] = 0xff;
    t[0x18] = 0xff;
    t[0x19] = 0xff;
    out.push(CtlEvent::from_raw(&t));
    // the double smoothing pass (0x1c0104d0 called twice)
    smooth_pitch(&mut out, ctx.up_smooth, ctx.down_smooth);
    smooth_pitch(&mut out, ctx.up_smooth, ctx.down_smooth);
    // the CTL event prep (0x1c00e390, driver 0x1c005aac): the ×2^17/fs
    // pitch rescale + the jitter + +0x0f/+0x0d/+0x0e fill
    super::pitch_reader::prep_events(&mut out, ctx.glottal, ctx.jitter, ctx.core_rate);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn quantizer_idioms_match_the_cdq_mask_sar_sequences() {
        // q16: (v + 8 + neg*15) >> 4
        let q = |v: i32| -> i32 { (v + 8 + if v < 0 { 15 } else { 0 }) >> 4 };
        assert_eq!(q(15), 1);
        assert_eq!(q(16), 1);
        assert_eq!(q(17), 1);
        assert_eq!(q(-1), 1); // (-1+8+15)=22>>4
        assert_eq!(q(-16), 0); // (-16+8+15)=7>>4
        assert_eq!(q(-17), 0); // 6>>4
    }

    #[test]
    fn buffer_fill_shapes_a_hold_then_decay_ramp() {
        let mut em = Fn08Emitter::new();
        let ctx = Ctx::default();
        em.recs[slot::F1].start = 400;
        em.recs[slot::F1].target = 300;
        em.recs[slot::F1].glide_a = 400;
        em.recs[slot::F1].glide_b = 300;
        em.fill_buffers(20, &ctx);
        // first frames hold the full scratch weight (ramp 0x100)
        assert_eq!(em.bufs[slot::F1][0], em.bufs[slot::F1][1]);
        // the ramp decays to 0 at the last frame (0x1c203942)
        let last_scr = ((0x100 - 0) * em.recs[slot::F1].target >> 8) as i16;
        // value = (0x100 - ramp)*cur2>>8 + scr; with ramp=0: cur2-only
        assert_eq!(i32::from(em.bufs[slot::F1][19]) - i32::from(last_scr) <= 1, true);
    }

    #[test]
    fn pitch_smoothing_walks_between_anchors() {
        let mut evs = vec![
            CtlEvent { pitch: 100, code: 0x30, ..CtlEvent::default() },
            CtlEvent { pitch: 100, code: 0x30, ..CtlEvent::default() },
            CtlEvent { pitch: 110, code: 0x30, ..CtlEvent::default() },
            CtlEvent { row_f1: 0xff, pitch: 0xff, code: 0xff, ..CtlEvent::default() },
        ];
        smooth_pitch(&mut evs, 80, 80);
        assert_eq!(evs[0].pitch, 100);
        assert!(evs[2].pitch > 100);
        assert_eq!(evs[3].code, 0xff);
    }

    #[test]
    fn smoothing_runs_the_backward_sweep_with_inverted_pick() {
        // 0x1c0104d0: forward walk toward each event's own target, then the
        // backward sweep (n−1 iterations, DownSmooth when target<<8 >= cur).
        // up=64, down=64: [100, 200, 100] → forward walk: cur 25600
        // + (200−100)×64 = 32000 → 125; then (100−125)×64 = −1600 → 118.
        // backward: ev2 re-walks toward 118 (no move, cur already there);
        // ev1 re-walks toward 200 with DOWN → (125−118)×64 = +448 → 120.
        let mut evs = vec![
            CtlEvent { pitch: 100, code: 0x30, ..CtlEvent::default() },
            CtlEvent { pitch: 200, code: 0x30, ..CtlEvent::default() },
            CtlEvent { pitch: 100, code: 0x30, ..CtlEvent::default() },
            CtlEvent { row_f1: 0xff, pitch: 0xff, code: 0xff, ..CtlEvent::default() },
        ];
        smooth_pitch(&mut evs, 64, 64);
        assert_eq!(evs[0].pitch, 100);
        assert_eq!(i32::from(evs[1].pitch), 120);
        assert_eq!(i32::from(evs[2].pitch), 118);
    }

    #[test]
    fn anchor_pitch_applies_the_range_scaling() {
        let p = anchor_pitch(0x6e, 170, 90);
        assert_eq!(i32::from(p), 90); // neutral arg passes the pitch through
        let hi = anchor_pitch(0xf0, 170, 90);
        assert!(hi > 90); // above-neutral arg raises the pitch
    }

    #[test]
    fn terminator_event_carries_the_driver_bytes() {
        let mut t = [0u8; 0x20];
        t[0] = 0xff;
        t[1] = 0xff;
        t[2] = 0xff;
        t[0x10] = 0xff;
        t[0x18] = 0xff;
        t[0x19] = 0xff;
        let ev = CtlEvent::from_raw(&t);
        assert_eq!(ev.row_f1, 0xff); // byte[+0x00] — the synth's exit test
        assert_eq!(ev.pitch, 0xffff);
    }
}
