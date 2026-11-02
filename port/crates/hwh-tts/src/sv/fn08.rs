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
    AF_FRIC, AH_ENDPOINT, GLIDE_ENDPOINTS, GLIDE_FACTORS, T206004, T206104, T206204, T206304,
    T2065CE, T2065D8, T20661E, T4_AVBYTE_F, T4_AVBYTE_M,
};
use super::eng_data::NASAL_HL;
use super::engine_tables::T4_PHONEMES;
use super::pitch_reader::Window;
use super::record::PhonemeRecord;

/// The blend term `(a × k) / 100` — the binary's `imul` then `idiv 100`
/// (0x1c2035ec-0x1c2035f4); Rust `/` truncates toward zero like `idiv`.
fn blend100(a: i32, k: i32) -> i32 {
    a.wrapping_mul(k) / 100
}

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
    /// +0x88/+0x8a/+0x8c: the AV/AH/AF bias cursor adders (0x1c2057b9:
    /// AV_buf[0x1c251798] += arg+0x88; AH_buf[0x1c251784] += arg+0x8a;
    /// AF_buf[0x1c251778] += arg+0x8c; the buffer pointer table
    /// 0x1c204790-0x1c204860). The sync maps arg+0x88 ← row word w24,
    /// arg+0x8a ← w25, arg+0x8c ← w26 = the port preset indices
    /// 22/23/24 (0x1c205157-0x1c2051d4).
    pub avb: i16,
    pub ahb: i16,
    pub afb: i16,
    /// The glide-seed ctx words (the per-phoneme rec+0x34 = word + 3,
    /// 0x1c204c71-0x1c204cd7): F/B+K1/Q1 ← arg+0x62 (row word w20),
    /// AV ← arg+0x82 (w21), AH ← arg+0x84 (w22), AF/AK ← arg+0x86
    /// (w23). Port preset indices 18/19/20/21.
    pub seed_fb: i16,
    pub seed_av: i16,
    pub seed_ah: i16,
    pub seed_af: i16,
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

/// One slot record (the .data record fields the laws touch). Field offsets
/// are the record-layout offsets proven by the init loop 0x1c204c1d-0x1c204c43
/// ([+0x28]=50, [+0x2c]=7, [+0x30]=7, [+0x34]=3, [+0x38]=25, [+0x3c]=75 for
/// ALL 17 records) and the fill 0x1c2038a0.
#[derive(Debug, Clone)]
struct SlotRecord {
    /// +8: glide start (armed from the previous phoneme's +0x18).
    start: i32,
    /// +0xc: glide target (armed from +0x1c).
    target: i32,
    /// +0x10/+0x14: the arm's shadow pair — [0x10] = old start, [0x14] =
    /// old target (0x1c20301a/0x1c203026). AH's +0x14 is READ by the
    /// sibilant start law (0x1c203517); the +0x10 readers sit in the
    /// fn+0x04 param path (0x1c201e42) outside the amplitude stage.
    shadow10: i32,
    shadow14: i32,
    /// +0x18: the new target (the T4 row of the next phoneme / the
    /// per-phoneme amplitude setup 0x1c2030e0 + 0x1c249a50).
    tgt_new: i32,
    /// +0x1c: the target variant (copied from +0x18 unless the alt-row flag).
    tgt_new2: i32,
    /// +0x20/+0x24: the scratch/value glide endpoints.
    glide_a: i32,
    glide_b: i32,
    /// +0x28: the glide_b continuity blend percent (default 50; AV/AH/AF
    /// override per phoneme from the 0x1c24d460 endpoint table).
    blend_k: i32,
    /// +0x2c: the glide-A factor selector (default 7).
    sel_a: i32,
    /// +0x30: the glide-B factor selector (default 7).
    sel_b: i32,
    /// +0x34: the glide-speed seed (const 3; the ArticSp+3 overwrite).
    seed: i32,
    /// +0x38/+0x3c: the hold/len percents (defaults 25/75; AH + AF
    /// override per phoneme in the sibilant/fricative laws).
    hold_pct: i32,
    len_pct: i32,
}

impl SlotRecord {
    fn new(level: i32) -> Self {
        SlotRecord {
            start: level,
            target: level,
            shadow10: level,
            shadow14: level,
            tgt_new: level,
            tgt_new2: level,
            glide_a: level,
            glide_b: level,
            blend_k: 50,
            sel_a: 7,
            sel_b: 7,
            seed: 3,
            hold_pct: 25,
            len_pct: 75,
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

impl Default for Fn08Emitter {
    fn default() -> Self {
        Self::new()
    }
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

    /// The per-phoneme default reset (SVENG32 0x1c204c1d-0x1c204c43, run
    /// for ALL 17 records before the seed overrides and the setup calls):
    /// blend_k=50, hold=25, len=75, sel_a=sel_b=7, seed=3. The glide
    /// state (start/target/shadows/tgt/glide) is NOT touched — it is the
    /// cross-phoneme continuity.
    pub(crate) fn reset_phoneme(&mut self) {
        for r in &mut self.recs {
            r.blend_k = 50;
            r.hold_pct = 25;
            r.len_pct = 75;
            r.sel_a = 7;
            r.sel_b = 7;
            r.seed = 3;
        }
    }

    /// The per-phoneme seed overrides (SVENG32 0x1c204c71-0x1c204cd7):
    /// rec+0x34 = the ctx word + 3 for F1/F2/F3/B1/B2/B3/K1/Q1
    /// (word[arg+0x62] = the F/B seed word), AV (word[arg+0x82]),
    /// AH (word[arg+0x84]) and AF/AK (word[arg+0x86]); TL/DI/MH/MW/F0
    /// keep the reset 3. The sync maps the words from the personality
    /// row: arg+0x62 ← w20, arg+0x82 ← w21, arg+0x84 ← w22, arg+0x86 ←
    /// w23 (row words = port preset index + 2; 0x1c2051db-0x1c2051e7).
    /// All 20 shipped rows carry 0 in w18..w21, so every seed lands on
    /// the row-3 factor table today; the law is wired for exactness.
    pub(crate) fn apply_seeds(&mut self, ctx: &Ctx) {
        for &s in &[
            slot::F1,
            slot::B1,
            slot::F2,
            slot::B2,
            slot::F3,
            slot::B3,
            slot::K1,
            slot::Q1,
        ] {
            self.recs[s].seed = i32::from(ctx.seed_fb) + 3;
        }
        self.recs[slot::AV].seed = i32::from(ctx.seed_av) + 3;
        self.recs[slot::AH].seed = i32::from(ctx.seed_ah) + 3;
        self.recs[slot::AF].seed = i32::from(ctx.seed_af) + 3;
        self.recs[slot::AK].seed = i32::from(ctx.seed_af) + 3;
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

    /// The per-phoneme target load (0x1c201b80 + the arm 0x1c203010).
    /// `next_code` = R+1's code (R+2's when R+1 ∈ {0x4b, 0x4c});
    /// `class`/`prev_class` = the classifier outputs for R / R-1. ONLY the
    /// F1/F2/F3/B1/B2/B3 rows live here — the AV/AH/AF amplitude targets
    /// belong to the per-phoneme amplitude setup ([`Self::
    /// setup_amplitudes`], SVENG32 0x1c2030e0 + 0x1c249a50), which also
    /// arms its slots AFTER this load, exactly as the binary's call order
    /// 0x1c204c56 → 0x1c204c5f → 0x1c204c6c does.
    pub fn load_targets(&mut self, next_code: u8, p_ctx: u32, p_code: u8) {
        // arm: [+0x10]=[+8]; [+0x14]=[+0xc]; [+8]=[+0x18]; [+0xc]=[+0x1c];
        // [+0x20]=[+0x24] (0x1c203010)
        for &s in &slot::FB {
            let r = &mut self.recs[s];
            r.shadow10 = r.start;
            r.shadow14 = r.target;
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
        // the nasal/sonorant F/B hold-len law (SVENG32 0x1c2037a0-0x1c203895,
        // called from the formant path 0x1c202402): when P.ctx bit 4 is
        // set, look P.code up in the 21-entry hold/len table 0x1c24d420
        // (3-byte rows); P.ctx bits 30/31 → hold −10, len −15; clamp hold
        // [0, 0x5f], len [dx+5, 0x64]; write hold/len to all six F/B
        // records; P code 0x23 → B1/F1 hold 50, len 95 (0x1c203870-88e).
        if p_ctx & 0x10 != 0 {
            let row = NASAL_HL
                .iter()
                .find(|&&(c, _, _)| u32::from(c) == u32::from(p_code))
                .copied()
                .unwrap_or((p_code, 0, 0));
            let mut hold = i32::from(row.1);
            let mut len = i32::from(row.2);
            if p_ctx & 0xc000_0000 != 0 {
                hold -= 10; // 0x1c2037fa
                len -= 15; // 0x1c2037fe
            }
            hold = hold.clamp(0, 0x5f); // 0x1c203802-0x1c203811
            len = len.min(0x64); // 0x1c203817-0x1c20381d
            len = len.max(hold + 5); // 0x1c203824-0x1c20382b
            for &s in &[
                slot::B1, slot::F1, slot::B2, slot::F2, slot::B3, slot::F3,
            ] {
                self.recs[s].hold_pct = hold;
                self.recs[s].len_pct = len;
            }
            if p_code == 0x23 {
                self.recs[slot::B1].hold_pct = 50;
                self.recs[slot::F1].hold_pct = 50;
                self.recs[slot::B1].len_pct = 95;
                self.recs[slot::F1].len_pct = 95;
            }
        }
    }

    /// The per-phoneme amplitude setup (SVENG32 0x1c2030e0-0x1c20375e for
    /// AV/AH/TL/DI, called per record from 0x1c204c5f, and the AF/K1/Q1/AK
    /// head 0x1c249a50-0x1c249bcb, called from 0x1c204c6c). Runs after
    /// [`Self::load_targets`]; arms AV/AH (0x1c2030e3/0x2030f0) and
    /// AF/K1/Q1/AK (0x1c249a57-0x1c249a88) first, then writes the new
    /// start/target/glide_b values + the blend/factor bytes.
    ///
    /// Every value below is binary-cited in
    /// `.omc/org/20261102-0712/notes/synth-balance-law.md` §2; nothing is
    /// tuned. `w` = the literal R±2 window (`Window::at`), `male` selects
    /// the class-table family for the +0x16 AV column (the ring builder's
    /// table pointer; the port's default voice is male
    /// [VERIFY-family-selector]).
    pub fn setup_amplitudes(&mut self, w: &Window, male: bool, ctx: &Ctx) {
        // -- arm AV + AH (0x1c203010, called at 0x1c2030e3/0x1c2030f0) --
        for &s in &[slot::AV, slot::AH] {
            let r = &mut self.recs[s];
            r.shadow10 = r.start;
            r.shadow14 = r.target;
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        // -- the class triple (classifier 0x1c203040 on the T4 feature
        //    dword; window globals 0x1c204ac9/0x1c204b27/0x1c204b89) -----
        let cls = |code: u8| -> u16 {
            u16::from(super::record::classify(super::engine_tables::t4_feature(u16::from(code))))
        };
        let cls_p = cls(w.p_code);
        let cls_r1 = cls(w.next_code);
        let cls_rm1 = cls(w.prev_code);
        // the 0x1c24d460 endpoint table reader (10×10 class matrix, byte k)
        let ep = |a: u16, b: u16, k: usize| -> i32 {
            let idx = usize::from(a) * 100 + usize::from(b) * 10 + k;
            i32::from(GLIDE_ENDPOINTS[idx.min(GLIDE_ENDPOINTS.len() - 1)])
        };

        // -- AV (slot 7): start/target law 0x1c2031d7-0x1c2032a7 ---------
        let avb = if male { &T4_AVBYTE_M } else { &T4_AVBYTE_F };
        let r1c = usize::from(w.next_code).min(avb.len() - 1);
        // bl = byte[table(R+1) + 26*code(R+1) + 0x16] (0x1c2031e2-0x1c2031f9)
        let mut av_start = i32::from(avb[r1c]);
        // pads 0x1b/0x1c with P.ctx bit 27 clear → 0 (0x1c2031ff-0x1c20320f)
        if (w.next_code == 0x1b || w.next_code == 0x1c)
            && w.p_ctx & 0x0800_0000 == 0
        {
            av_start = 0;
        }
        // P.ctx b28 && R+1.ctx b27 && R+1.ctx b6 && R+2.ctx b28 → +6
        // (0x1c203219-0x1c203242)
        if w.p_ctx & 0x1000_0000 != 0
            && w.next_ctx & 0x0800_0000 != 0
            && w.next_ctx & 0x40 != 0
            && w.next2_ctx & 0x1000_0000 != 0
        {
            av_start += 6;
        }
        let mut av_tgt = av_start; // 0x1c203249-0x1c20324e
        // R+1.ctx b27 && !R+2.ctx b27 → target −3 (0x1c203253-0x1c203270)
        if w.next_ctx & 0x0800_0000 != 0 && w.next2_ctx & 0x0800_0000 == 0 {
            av_tgt = av_start - 3;
        }
        // both through T2065CE (0x1c203287-0x1c2032a7)
        let t65 = |v: i32| -> i32 {
            i32::from(T2065CE[usize::try_from(v).unwrap_or(255).min(255)])
        };
        av_start = t65(av_start);
        av_tgt = t65(av_tgt);
        self.recs[slot::AV].tgt_new = av_start;
        self.recs[slot::AV].tgt_new2 = av_tgt;
        // AV blend/selector bytes (0x1c203120-0x1c203126 k0; 0x1c203152-0x1c203191):
        self.recs[slot::AV].blend_k = ep(cls_p, cls_r1, 0);
        self.recs[slot::AV].sel_a = ep(cls_rm1, cls_p, 3);
        self.recs[slot::AV].sel_b = ep(cls_p, cls_r1, 6);
        if w.prev_code == 0x3f {
            self.recs[slot::AV].sel_a = 1; // R-1 code DX (0x1c203166)
        }
        if w.p_code == 0x3f || w.next_code == 0x3f {
            self.recs[slot::AV].sel_b = 1; // P/R+1 code DX (0x1c203179/0x1c203191)
        }
        // the AV hold/len per-phoneme defaults (0x1c20319b-0x1c2031ac,
        // unconditional): AV +0x38 = 0 and +0x3c = 75 EVERY phoneme —
        // the sibilant /s/ tail below is the only override.
        self.recs[slot::AV].hold_pct = 0;
        self.recs[slot::AV].len_pct = 75;

        // -- AH (slot 9): 0x1c20327d + 0x1c2032ae-0x1c203325 -------------
        let mut ah_start = 0; // 0x1c20327d: dword[0x1c2519e8] = 0
        if w.next_ctx & 0x44 != 0 {
            // code(R+1) − 0x35 ≤ 0x17 → byte table 0x1c203780 + jump
            // table 0x1c203760 (targets 0x1c2032c5-0x1c203301)
            if let Some(&(_, v)) = AH_ENDPOINT
                .iter()
                .find(|&(c, _)| u32::from(*c) == u32::from(w.next_code))
            {
                ah_start = i32::from(v);
            }
        }
        ah_start = i32::from(T2065D8[usize::try_from(ah_start).unwrap_or(255).min(255)]);
        self.recs[slot::AH].tgt_new = ah_start;
        self.recs[slot::AH].tgt_new2 = ah_start; // 0x1c20331f/0x1c203325
        self.recs[slot::AH].blend_k = ep(cls_p, cls_r1, 1); // 0x1c2031af-0x1c2031b7
        self.recs[slot::AH].sel_a = ep(cls_rm1, cls_p, 4); // 0x1c2031be-0x1c2031c8
        self.recs[slot::AH].sel_b = ep(cls_p, cls_r1, 7); // 0x1c2031cf-0x1c2031dd

        // -- the sibilant AH/A-shape block (0x1c203331-0x1c203566) -------
        if w.prev_ctx & 0x40040 != 0
            && (w.p_ctx & 0x1000_2000 != 0 || w.p_code == 0x1c)
        {
            let mut cur6e: i32 = 5; // 0x1c20335c
            let mut cur52: i32 = 0x2e; // 0x1c20336c
            if w.prev_flags & 0x10 == 0 {
                // byte[0x1c252068] = R-1 flags & 0x10 (0x1c203365-0x1c203380)
                cur6e = 2;
                cur52 = 0x28;
            }
            if w.p_ctx & 0x1000_0000 == 0 {
                // 0x1c203389-0x1c2033aa (edi = P.ctx & 0x10000000)
                if w.p_ctx & 0x800 != 0 {
                    // byte[0x1c252071] & 8 = P.ctx bit 11
                    cur6e = 6;
                } else if w.prev_ctx & 0x400 != 0 {
                    // byte[0x1c252065] & 4 = R-1.ctx bit 10
                    cur6e = 6;
                } else {
                    cur6e = 7;
                }
            }
            if w.prev2_ctx & 0x0800_0000 != 0 && w.p_flags & 0x10 == 0 {
                // 0x1c2033b3-0x1c2033c5: byte[0x1c2520db] & 8 = R-2.ctx
                // bit 27 (the R-2 window copy, 0x1c204a31-0x1c204a34)
                // && P.flags bit 4 clear → cur6e −= 1.
                cur6e -= 1;
            }
            if w.prev_ctx & 1 != 0 {
                cur6e -= 3; // 0x1c2033cc-0x1c2033d5
            }
            if w.p_code == 0x1b || w.p_code == 0x1c {
                cur6e = 8; // 0x1c2033dd-0x1c2033f8
                cur52 -= 3;
            }
            if w.prev_ctx & 0x40000 != 0
                && w.prev2_code == 0x41
                && w.prev_flags & 0x8000_0000 == 0
            {
                // 0x1c203400-0x1c203420: R-1.ctx bit 18 && R-2 code S &&
                // !R-1.flags bit 31 [VERIFY-rm1flags-f0]
                cur6e = 0;
            } else if w.prev_ctx & 0x40 != 0 {
                // 0x1c20342b-0x1c20344d
                if w.p_ctx & 0x1000_0000 != 0 {
                    cur6e = 1;
                } else {
                    cur6e = i32::from(w.frames >> 1);
                }
            }
            cur6e = cur6e.min(i32::from(w.frames)); // 0x1c203453-0x1c203469
            // 0x1c20346c-0x1c203497: P.ctx bit 19 && R-1.ctx bit 1 →
            // cursor52 += 6 (P code R) / +1
            if w.p_ctx & 0x80000 != 0 && w.prev_ctx & 2 != 0 {
                cur52 += if w.p_code == 0x36 { 6 } else { 1 };
            }
            // the stress pair 0x1c20349e-0x1c2034d4: word[arg+0x56] (the
            // tract word, sync 0x1c2050da) must be 0 or 3; R-1.ctx bit 10
            // clear; and the block-entry ebx (P.ctx & 0x10002000) nonzero
            // → +2; then a second +2 when P.flags bit 4 is clear and
            // P.flags bit 2 is set (0x1c2034c2-0x1c2034d4).
            if (ctx.tract == 0 || ctx.tract == 3)
                && w.prev_ctx & 0x400 == 0
                && (w.p_ctx & 0x1000_2000 != 0)
            {
                cur6e += 2;
                if w.p_flags & 0x10 == 0 && w.p_flags & 4 != 0 {
                    cur6e += 2;
                }
            }
            // word[arg+0x4c] (the style word, sync 0x1c2050ca) == 3 →
            // cur6e >>= 1 (0x1c2034dc-0x1c2034e3).
            if ctx.style == 3 {
                cur6e >>= 1;
            }
            if cur6e > 0 {
                // 0x1c2034f9-0x1c20350f: AH START = T2065D8[cursor52]
                // ([0x1c2519d8] = AHrec+0x8 — the glide_a walk target).
                let cs = usize::try_from(cur52).unwrap_or(255).min(255);
                self.recs[slot::AH].start = i32::from(T2065D8[cs]);
                if w.prev_ctx & 0x40 != 0 {
                    // 0x1c203515-0x1c20351c: AH start = AHrec+0x14 (the
                    // arm's old-target shadow, 0x1c203026).
                    self.recs[slot::AH].start = self.recs[slot::AH].shadow14;
                }
                self.recs[slot::AH].sel_a = 2; // 0x1c203521
                self.recs[slot::AH].target = 0; // 0x1c203536 (AHrec+0xc = 0)
                self.recs[slot::AH].hold_pct = 0; // 0x1c20352d-0x1c20353b (AHrec+0x38)
                // len = min(0x64, (20*cur6e + 50)/F) (0x1c203540-0x1c20355e)
                let f = i32::from(w.frames).max(1);
                self.recs[slot::AH].len_pct = ((cur6e * 20 + 50) / f).min(0x64);
                // 0x1c20355f: B2 rec+0x8 (start) += 0x64.
                self.recs[slot::B2].start += 0x64;
                // the /s/ tail (0x1c20356b-0x1c2035d7), gated on
                // R-1.ctx bit 18 (esi = [0x1c252064] & 0x40000, live from
                // 0x1c203400 to the 0x1c20356b test):
                if w.prev_ctx & 0x40000 != 0 {
                    if w.prev_ctx & 0x0400_0000 != 0 {
                        // 0x1c20356f-0x1c203578: B3 glide_a += 150
                        self.recs[slot::B3].glide_a += 0x96;
                    }
                    // 0x1c203587-0x1c20359b: the sel clears
                    self.recs[slot::AH].sel_a = 0;
                    self.recs[slot::AV].start = 0; // AVrec+0x8
                    self.recs[slot::B2].sel_a = 0;
                    self.recs[slot::B1].sel_a = 0;
                    self.recs[slot::AV].sel_a = 0;
                    // 0x1c2035a0-0x1c2035d7: AV/B1/B2 hold = AH len −
                    // 400/frames (≥ 0); AV/B1/B2 len = AH len.
                    let derived = (self.recs[slot::AH].len_pct - 400 / f).max(0);
                    self.recs[slot::B2].hold_pct = derived;
                    self.recs[slot::B1].hold_pct = derived;
                    self.recs[slot::AV].hold_pct = derived;
                    let al = self.recs[slot::AH].len_pct;
                    self.recs[slot::B2].len_pct = al;
                    self.recs[slot::B1].len_pct = al;
                    self.recs[slot::AV].len_pct = al;
                }
            }
        }

        // -- AV/AH glide_b continuity blend (0x1c2035dc-0x1c203626) ------
        // glide_b = OLD target + (NEW start − OLD target) × blend_k / 100
        // (signed idiv truncation), then AV ≥ 0 clamps (0x1c203631-0x1c20365c).
        for &s in &[slot::AV, slot::AH] {
            let r = &mut self.recs[s];
            let blend = blend100(r.tgt_new.wrapping_sub(r.target), r.blend_k);
            r.glide_b = r.target.wrapping_add(blend);
        }
        let av = &mut self.recs[slot::AV];
        av.tgt_new = av.tgt_new.max(0);
        av.tgt_new2 = av.tgt_new2.max(0);
        av.glide_b = av.glide_b.max(0);

        // -- TL (slot 13): 0x1c203657 arm + 0x1c203673-0x1c2036f4 --------
        {
            // the TL arm (0x1c203010 at 0x1c20366e) + the TL tgt law
            // (0x1c203673-0x1c2036f4: the value << 8 into tgt_new AND
            // tgt_new2 at 0x1c2036f4/0x1c20370a).
            let r = &mut self.recs[slot::TL];
            r.shadow10 = r.start;
            r.shadow14 = r.target;
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        {
            // 0x1c251c28 = 0xc; R+1.ctx bit 27 CLEAR → 8; R+1.flags & 0x10
            // → +2; R+1.flags bit 2 && !(R+1.flags & 0x10) → −2; R+1.ctx
            // bit 24 → −5; then << 8 into start AND target.
            let mut v: i32 = 0xc;
            if w.next_ctx & 0x0800_0000 == 0 {
                v = 8;
            }
            if w.next_flags & 0x10 != 0 {
                v += 2;
            }
            if w.next_flags & 4 != 0 && w.next_flags & 0x10 == 0 {
                v -= 2;
            }
            if w.next_ctx & 0x0100_0000 != 0 {
                v -= 5;
            }
            let r = &mut self.recs[slot::TL];
            r.tgt_new = v.wrapping_mul(0x100);
            r.tgt_new2 = r.tgt_new;
            r.sel_a = 3; // 0x1c251c3c (0x1c2036dc-0x1c2036ef)
            r.sel_b = 3; // 0x1c251c40
            r.blend_k = 50; // 0x1c251c38 = 0x32 (0x1c203736)
        }

        // -- the TL glide_b continuity blend (0x1c203720-0x1c203758):
        //    glide_b = old target + ((tgt_new<<8) − old target)·50/100
        //    (the esi<<8 delta × 25·5/100 path, idiv truncation).
        {
            let r = &mut self.recs[slot::TL];
            // r.tgt_new already carries the <<8 (0x1c2036f4 store); the
            // blend reloads it shifted (0x1c2036e1 → 0x1c203720).
            let blend = blend100(r.tgt_new.wrapping_sub(r.target), 50);
            r.glide_b = r.target.wrapping_add(blend);
        }

        // -- DI (slot 14): armed at 0x1c203657 (0x1c203010), then its own
        //    glide_b blend at 0x1c2036fa-0x1c203730 with blend_k = DI
        //    +0x28 (the reset 50; no override decoded).
        {
            let r = &mut self.recs[slot::DI];
            r.shadow10 = r.start;
            r.shadow14 = r.target;
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        {
            let r = &mut self.recs[slot::DI];
            let blend =
                blend100(r.tgt_new.wrapping_sub(r.target), r.blend_k);
            r.glide_b = r.target.wrapping_add(blend);
        }

        // -- AF/K1/Q1/AK (0x1c249a50 head, 0x1c249a8b-0x1c249bcb) --------
        for &s in &[slot::K1, slot::Q1, slot::AF, slot::AK] {
            let r = &mut self.recs[s];
            r.shadow10 = r.start;
            r.shadow14 = r.target;
            r.start = r.tgt_new;
            r.target = r.tgt_new2;
            r.glide_a = r.glide_b;
        }
        // AF start/target (0x1c249a8b-0x1c249bcb)
        let mut af_start = 0;
        if w.next_ctx & 0x40 != 0 {
            // code(R+1) − 0x41 ≤ 7 → jump table 0x1c24a3d0
            if let Some(&(_, v)) = AF_FRIC
                .iter()
                .find(|&(c, _)| u32::from(*c) == u32::from(w.next_code))
            {
                af_start = i32::from(v);
            }
            // P.ctx bit 16 && !R+1.ctx bit 31 → +3 (0x1c249b24-0x1c249b36)
            if w.p_ctx & 0x1_0000 != 0 && w.next_ctx & 0x8000_0000 == 0 {
                af_start += 3;
            }
            // !(R+1.flags & 0x10) → −2; + R+1.flags bit 2 → −2 more
            // (0x1c249b3d-0x1c249b56)
            if w.next_flags & 0x10 == 0 {
                af_start -= 2;
                if w.next_flags & 4 != 0 {
                    af_start -= 2;
                }
            }
            self.recs[slot::AF].tgt_new2 = af_start; // 0x1c249b5d-0x1c249b62
        }
        af_start = i32::from(T2065CE[usize::try_from(af_start).unwrap_or(255).min(255)]);
        self.recs[slot::AF].tgt_new = af_start;
        if w.next_ctx & 0x40 != 0 {
            self.recs[slot::AF].tgt_new2 =
                i32::from(T2065CE[usize::try_from(self.recs[slot::AF].tgt_new2)
                    .unwrap_or(255)
                    .min(255)]);
        } else {
            self.recs[slot::AF].tgt_new2 = af_start; // armed 0 stays 0
        }
        self.recs[slot::AF].hold_pct = 0; // 0x1c251948 (0x1c249b6e)
        self.recs[slot::AF].len_pct = 0x4b; // 0x1c25194c (0x1c249b78)
        // AF blend/selector bytes (0x1c249ea9-0x1c249f06)
        self.recs[slot::AF].blend_k = ep(cls_p, cls_r1, 2);
        self.recs[slot::AF].sel_a = ep(cls_rm1, cls_p, 5);
        self.recs[slot::AF].sel_b = ep(cls_p, cls_r1, 8);
        // K1/Q1/AK starts + selectors (0x1c249b82-0x1c249b96 + 0x1c249eb5-0x1c249f20)
        self.recs[slot::AK].tgt_new = -10; // 0x1c251a38 = −10
        self.recs[slot::K1].tgt_new = 0xbb8; // 0x1c251b08 = 3000
        self.recs[slot::Q1].tgt_new = 0x190; // 0x1c251b48 = 400
        let kqa_sel = if w.prev_ctx & 0x40 != 0 { 2 } else { 5 };
        self.recs[slot::K1].sel_a = kqa_sel; // 0x1c251a4c
        self.recs[slot::Q1].sel_a = kqa_sel; // 0x1c251b5c
        self.recs[slot::AK].sel_a = kqa_sel; // 0x1c251b1c
        self.recs[slot::K1].blend_k = 50; // 0x1c251b18
        self.recs[slot::Q1].blend_k = 50; // 0x1c251b58
        self.recs[slot::AK].blend_k = 50; // 0x1c251a48
        // the K1/Q1/AK/AF glide_b continuity blends (0x1c249fa7-0x1c24a030,
        // the same old-target + (tgt_new − old target)·blend/100 idiv as
        // AV/AH; blend order AF → K1 → Q1 → AK).
        for &s in &[slot::AF, slot::K1, slot::Q1, slot::AK] {
            let r = &mut self.recs[s];
            let blend =
                blend100(r.tgt_new.wrapping_sub(r.target), r.blend_k);
            r.glide_b = r.target.wrapping_add(blend);
        }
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
            // hold/len/span/step (0x1c2038b2-0x1c2038ed) — the percents
            // ride the record fields +0x38/+0x3c (defaults 25/75; the
            // AH/AF sibilant laws override per phoneme).
            let hold = (rec.hold_pct * fi) / 100 + 1;
            let len = (rec.len_pct * fi + 50) / 100;
            let span = (len - hold).max(1);
            let step = 0x8000 / span;
            let mut ramp = vec![0x100i32; f];
            let mut e = 0x8000 - step;
            for r in ramp.iter_mut().skip(hold as usize) {
                if e < 0 {
                    e = 0;
                }
                *r = e >> 7;
                e -= step;
            }
            ramp[f - 1] = 0;
            // TWO factor selectors (0x1c203954-0x1c203987 + 0x1c2039f3-0x1c2039fb):
            // facA = FACTORS[seed*16 + +0x2c], facB = FACTORS[seed*16 + +0x30].
            let seed = rec.seed.clamp(0, 8) as usize;
            let fac_a = GLIDE_FACTORS[seed * 16 + usize::try_from(rec.sel_a).unwrap_or(0).min(16)] as i32;
            let fac_b = GLIDE_FACTORS[seed * 16 + usize::try_from(rec.sel_b).unwrap_or(0).min(16)] as i32;
            // scratch glide rec+0x20 -> rec+8, ramp-weighted
            let mut cur = rec.glide_a;
            let mut scr = vec![0i16; f];
            for k in 0..f {
                cur += ((rec.start - cur) * fac_a) >> 8;
                scr[k] = ((ramp[k] * cur) >> 8) as i16;
            }
            // value glide rec+0x24 -> rec+0xc, time-reversed
            // (0x1c2039cd-0x1c203a4e): the value reads glide_b BEFORE the
            // walk step (0x1c203a1f-0x1c203a2c uses esi, THEN 0x1c203a34-
            // 0x1c203a42 walks) — the opposite order of the glide_a loop.
            let mut cur2 = rec.glide_b;
            let buf = &mut self.bufs[s];
            for k in 0..f {
                let j = f - 1 - k;
                let v = ((((0x100 - ramp[j]) * cur2) >> 8) as u16 as i16).wrapping_add(scr[j]);
                cur2 += ((rec.target - cur2) * fac_b) >> 8;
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
        self.slew_amp_b1 = sa1 + (((i32::from(ctx.b1_amp) - sa1) * 625) >> 16);
        self.slew_amp_b2 = sa2 + (((i32::from(ctx.b2_amp) - sa2) * 625) >> 16);
        self.slew_bw_b1 = sw1 + (((i32::from(ctx.b1_bw) - sw1) * 625) >> 16);
        self.slew_bw_b2 = sw2 + (((i32::from(ctx.b2_bw) - sw2) * 625) >> 16);

        // 1.7 the AV finish + the 11/8 emphasis (0x1c20597d-0x1c205a9d)
        av += i32::from(ctx.tone);
        av = av.clamp(0, 0xf);
        let mut tl = i32::from(self.bufs[slot::Q1][k]);
        let mut k1v = i32::from(self.bufs[slot::K1][k]);
        if self.emphasis {
            esp1c = (esp1c * 11) >> 3;
            b1o = (b1o * 11) >> 3;
            ebp = (ebp * 11) >> 3;
            b2o = (b2o * 11) >> 3;
            esp18 = (esp18 * 11) >> 3;
            b3o = (b3o * 11) >> 3;
            self.slew_amp_b1 = ((self.slew_amp_b1 * 11) >> 3).min(0xdac);
            self.slew_bw_b1 = (self.slew_bw_b1 * 11) >> 3;
            self.slew_amp_b2 = (self.slew_amp_b2 * 11) >> 3;
            self.slew_bw_b2 = (self.slew_bw_b2 * 11) >> 3;
            k1v = ((k1v * 11) >> 3).min(0xdac);
            tl = (tl * 11) >> 3;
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

/// `dst = max(other − dec, dst)` — the binary's max idiom
/// (e.g. 0x1c2054b6-0x1c2054d4: ecx = AV − 0x14; eax = AH_cur;
/// `cmp ecx,eax; jg / mov ecx,eax`; store AH — the DEC comes off the
/// OTHER buffer, and dst survives as the floor).
fn slew_max(dst: &mut i16, other: &i16, dec: i32) {
    let v = i32::from(*other) - dec;
    let t = i32::from(*dst);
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
    for ev in &mut events[..n] {
        let target = i32::from(ev.pitch);
        let factor = i32::from(if (target << 8) > cur { up } else { down });
        cur = cur.wrapping_add(target.wrapping_sub(cur >> 8).wrapping_mul(factor));
        ev.pitch = ((cur >> 8) & 0xffff) as u16;
    }
    for i in (1..n).rev() {
        let target = i32::from(events[i].pitch);
        let factor = i32::from(if (target << 8) >= cur { down } else { up });
        cur = cur.wrapping_add(target.wrapping_sub(cur >> 8).wrapping_mul(factor));
        events[i].pitch = ((cur >> 8) & 0xffff) as u16;
    }
}

/// L16 scratch (`--ignored` probes only): mirrors `emit_utterance`'s
/// per-phoneme setup flow and dumps, for every phoneme, the window
/// bytes and the glide-relevant slot records plus the filled AV/AH/AF
/// frames — the instruction-diff surface for the glide-blend law
/// (SVENG32 0x1c203010-0x1c2038a0).
#[doc(hidden)]
pub fn setup_trace(
    phonemes: &[PhonemeRecord],
    ctx: &Ctx,
    _classes: &[u16],
) -> Vec<String> {
    let mut em = Fn08Emitter::new();
    let mut lines: Vec<String> = Vec::new();
    for (ri, rec) in phonemes.iter().enumerate() {
        if rec.code == super::record::CODE_END {
            break;
        }
        let feat = u32::from(rec.code).min(109);
        if T4_PHONEMES[feat as usize].feature & 0x0010_0000 != 0 {
            continue;
        }
        let next_code = phonemes
            .iter()
            .skip(ri + 1)
            .find(|p| {
                T4_PHONEMES[usize::from(p.code).min(109)].feature & 0x0010_0000 == 0
            })
            .map_or(0x1bu8, |p| p.code as u8);
        em.reset_phoneme();
        em.apply_seeds(ctx);
        em.begin_phoneme(rec.context, false, None);
        em.load_targets(next_code, rec.context, rec.code as u8);
        let w = super::pitch_reader::Window::at(phonemes, ri);
        em.setup_amplitudes(&w, true, ctx);
        let frames = usize::try_from((u32::from(rec.duration_ms) + 4) >> 3).unwrap_or(0);
        em.fill_buffers(frames, ctx);
        let mut evs: Vec<String> = Vec::new();
        for k in 0..frames {
            let ev = em.frame(k, rec.code as u8, ctx);
            evs.push(format!(
                "k{} g{} aA{} aB{} nG{} AV{} AH{} AF{}",
                k, ev.gain_idx, ev.amp_a_idx, ev.amp_b_idx, ev.noise_gain_idx,
                em.bufs[slot::AV][k], em.bufs[slot::AH][k], em.bufs[slot::AF][k]
            ));
        }
        let snap = |s: usize| -> String {
            let r = &em.recs[s];
            format!(
                "{}[st{} tg{} n{} n2{} ga{} gb{} k{} a{} b{} h{} l{}]",
                s, r.start, r.target, r.tgt_new, r.tgt_new2, r.glide_a, r.glide_b,
                r.blend_k, r.sel_a, r.sel_b, r.hold_pct, r.len_pct
            )
        };
        let bufv = |s: usize| -> String {
            let b = &em.bufs[s];
            let f = frames.min(b.len());
            b[..f].iter().map(|v| v.to_string()).collect::<Vec<_>>().join(",")
        };
        lines.push(format!(
            "PH {:3} code={:#04x} dur={} frames={} voiced={} | win P={:#04x}/{:08x} R-1={:#04x}/{:08x} R+1={:#04x}/{:08x} R+2={:#04x}/{:08x} R-1fl={:08x} Pfl={:08x}",
            ri, rec.code, rec.duration_ms, frames, em.voiced,
            w.p_code, w.p_ctx, w.prev_code, w.prev_ctx, w.next_code, w.next_ctx,
            w.next2_code, w.next2_ctx, w.prev_flags, w.p_flags,
        ));
        lines.push(format!(
            "   {} {} {} {} {} {}",
            snap(slot::AV), snap(slot::AH), snap(slot::AF),
            snap(slot::TL), snap(slot::DI), snap(slot::AK)
        ));
        lines.push(format!("   AV: {}", bufv(slot::AV)));
        lines.push(format!("   AH: {}", bufv(slot::AH)));
        lines.push(format!("   AF: {}", bufv(slot::AF)));
        for chunk in evs.chunks(6) {
            lines.push(format!("   EV {}", chunk.join(" | ")));
        }
    }
    lines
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
        // the per-phoneme prep order (SVENG32 0x1c204bf0-0x1c204cd7): the
        // 17-record default reset, then the seed overrides, then the
        // window copy + the setup calls.
        em.reset_phoneme();
        em.apply_seeds(ctx);
        em.begin_phoneme(rec.context, false, None);
        em.load_targets(next_code, rec.context, rec.code as u8);
        // the per-phoneme amplitude setup (0x1c2030e0 + 0x1c249a50): the
        // literal window globals, R±1/R±2 neighbours included (0x1c204a26-
        // 0x1c204bc7). Male class-table family = the port's default voice
        // [VERIFY-family-selector].
        let w = super::pitch_reader::Window::at(phonemes, ri);
        em.setup_amplitudes(&w, true, ctx);
        let _ = (class, prev_class);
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
impl Fn08Emitter {
    /// White-box buffer read for the L13 evidence probes (same crate only).
    pub(crate) fn buf_v(&self, slot: usize, k: usize) -> i16 {
        self.bufs[slot][k]
    }

    /// (start, target, tgt_new, tgt_new2, glide_b, blend_k, sel_a, sel_b)
    pub(crate) fn rec_view(&self, slot: usize) -> (i32, i32, i32, i32, i32, i32, i32, i32) {
        let r = &self.recs[slot];
        (r.start, r.target, r.tgt_new, r.tgt_new2, r.glide_b, r.blend_k, r.sel_a, r.sel_b)
    }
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
        let last_scr = ((0x100 * em.recs[slot::F1].target) >> 8) as i16;
        // value = (0x100 - ramp)*cur2>>8 + scr; with ramp=0: cur2-only
        assert!(i32::from(em.bufs[slot::F1][19]) - i32::from(last_scr) <= 1);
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

    // ---- L16: the glide-blend decode (SVENG32 0x1c203010-0x1c2038a0) ----

    fn blank_window() -> super::super::pitch_reader::Window {
        super::super::pitch_reader::Window::default()
    }

    #[test]
    fn arm_copies_the_shadow_pair_and_glides() {
        // 0x1c203010: [0x10]=old start; [0x8]=tgt_new; [0x14]=old target;
        // [0xc]=tgt_new2; [0x20]=glide_b.
        let mut em = Fn08Emitter::new();
        let ctx = Ctx::default();
        em.recs[slot::AV].start = 11;
        em.recs[slot::AV].target = 13;
        em.recs[slot::AV].tgt_new = 35;
        em.recs[slot::AV].tgt_new2 = 32;
        em.recs[slot::AV].glide_b = 17;
        em.setup_amplitudes(&blank_window(), true, &ctx);
        // the arm runs BEFORE the law recomputes tgt_new — the AV law then
        // overwrites tgt_new from the (blank) window; the shadows keep the
        // pre-arm pair regardless.
        assert_eq!(em.recs[slot::AV].shadow10, 11);
        assert_eq!(em.recs[slot::AV].shadow14, 13);
        assert_eq!(em.recs[slot::AV].start, 35);
        assert_eq!(em.recs[slot::AV].target, 32);
        assert_eq!(em.recs[slot::AV].glide_a, 17);
    }

    #[test]
    fn per_phoneme_reset_restores_glide_defaults() {
        // 0x1c204c1d-0x1c204c43: blend 50, hold 25, len 75, sels 7,
        // seed 3 — every record, every phoneme.
        let mut em = Fn08Emitter::new();
        em.recs[slot::AV].blend_k = 65;
        em.recs[slot::AV].sel_a = 2;
        em.recs[slot::AV].hold_pct = 41;
        em.recs[slot::AV].len_pct = 90;
        em.recs[slot::AV].seed = 6;
        em.recs[slot::B2].sel_b = 5;
        em.recs[slot::B2].len_pct = 12;
        em.reset_phoneme();
        for s in 0..17 {
            assert_eq!(em.recs[s].blend_k, 50, "blend {s}");
            assert_eq!(em.recs[s].hold_pct, 25, "hold {s}");
            assert_eq!(em.recs[s].len_pct, 75, "len {s}");
            assert_eq!(em.recs[s].sel_a, 7, "sel_a {s}");
            assert_eq!(em.recs[s].sel_b, 7, "sel_b {s}");
            assert_eq!(em.recs[s].seed, 3, "seed {s}");
        }
        // the glide continuity fields survive the reset
        em.recs[slot::AV].start = 99;
        em.reset_phoneme();
        assert_eq!(em.recs[slot::AV].start, 99);
    }

    #[test]
    fn seed_overrides_add_three_to_ctx_words() {
        // 0x1c204c71-0x1c204cd7: rec+0x34 = ctx word + 3.
        let mut em = Fn08Emitter::default();
        let ctx = Ctx {
            seed_av: -2,
            seed_ah: -4,
            seed_af: -8,
            seed_fb: 0,
            ..Ctx::default()
        };
        em.apply_seeds(&ctx);
        assert_eq!(em.recs[slot::AV].seed, 1);
        assert_eq!(em.recs[slot::AH].seed, -1); // fill clamps to row 0
        assert_eq!(em.recs[slot::AF].seed, -5);
        assert_eq!(em.recs[slot::AK].seed, -5);
        assert_eq!(em.recs[slot::F1].seed, 3);
        assert_eq!(em.recs[slot::Q1].seed, 3);
        assert_eq!(em.recs[slot::TL].seed, 3); // TL/DI keep the reset 3
        assert_eq!(em.recs[slot::DI].seed, 3);
    }

    #[test]
    fn tl_and_di_glide_b_take_the_continuity_blend() {
        // 0x1c203720-0x1c203758: TL glide_b = old target +
        // ((tgt_new<<8) − old target)·50/100 (idiv trunc); DI at
        // 0x1c2036fa-0x1c203730 with its own +0x28 blend_k.
        let mut em = Fn08Emitter::new();
        em.recs[slot::TL].target = 15;
        em.recs[slot::TL].tgt_new = 12; // the law shifts <<8 in setup
        em.recs[slot::DI].tgt_new2 = 40; // the arm re-targets from +0x1c
        em.recs[slot::DI].tgt_new = 0;
        em.recs[slot::DI].blend_k = 50;
        em.setup_amplitudes(&blank_window(), true, &Ctx::default());
        // the blank window's R+1.ctx has no bit 27 → the TL law drops to
        // v = 8 → tgt_new = 2048 (0x1c203689); glide_b = 15 + (2048−15)/2
        assert_eq!(em.recs[slot::TL].tgt_new, 2048);
        assert_eq!(em.recs[slot::TL].glide_b, 15 + (2048 - 15) / 2);
        // DI: glide_b = 40 + (0 − 40)/2 = 20
        assert_eq!(em.recs[slot::DI].glide_b, 20);
    }

    #[test]
    fn av_hold_is_forced_to_zero_len_75_every_phoneme() {
        // 0x1c20319b-0x1c2031ac: AV +0x38 = 0, +0x3c = 75, unconditional.
        let mut em = Fn08Emitter::new();
        em.recs[slot::AV].hold_pct = 41;
        em.recs[slot::AV].len_pct = 90;
        em.setup_amplitudes(&blank_window(), true, &Ctx::default());
        assert_eq!(em.recs[slot::AV].hold_pct, 0);
        assert_eq!(em.recs[slot::AV].len_pct, 75);
    }

    #[test]
    fn sibilant_writes_ah_start_and_the_shadow14_fallback() {
        // Block entry (0x1c203331): R-1.ctx & 0x40040 and P.ctx &
        // 0x10002000. Case A: R-1.ctx bit 6 only → AH START = +0x14
        // (0x1c203517), sel_a stays 2 (no /s/ tail: bit 18 clear);
        // B2 start += 100 (0x1c20355f).
        let mut em = Fn08Emitter::new();
        let mut w = blank_window();
        w.prev_ctx = 0x40; // bit 6 only
        w.p_ctx = 0x10002000;
        // the arm (0x1c203010) copies the PRE-ARM target into +0x14 — the
        // previous phoneme's tgt_new2 must sit in `target` for the
        // sibilant law to read 29.
        em.recs[slot::AH].target = 29;
        em.recs[slot::B2].start = 5;
        em.setup_amplitudes(&w, true, &Ctx::default());
        assert_eq!(em.recs[slot::AH].shadow14, 29); // armed (0x1c203026)
        assert_eq!(em.recs[slot::AH].start, 29); // shadow14 (bit 6 set)
        assert_eq!(em.recs[slot::AH].sel_a, 2); // 0x1c203521
        assert_eq!(em.recs[slot::AH].target, 0); // 0x1c203536
        assert_eq!(em.recs[slot::AH].hold_pct, 0); // 0x1c20353b
        assert_eq!(em.recs[slot::B2].start, 105); // 0x1c20355f
        // Case B: R-1.ctx bit 18 only, R-1.flags bit 4 set (cur52 stays
        // 0x2e) → AH start = T2065D8[0x2e] = 63 (0x1c20350f); the /s/
        // tail (bit 18, 0x1c20356b) then clears sel_a and zeroes AV start.
        let mut em2 = Fn08Emitter::new();
        let mut w2 = blank_window();
        w2.prev_ctx = 0x40000; // bit 18 only
        w2.prev_flags = 0x10;
        w2.p_ctx = 0x10002000;
        em2.setup_amplitudes(&w2, true, &Ctx::default());
        assert_eq!(em2.recs[slot::AH].start, 63);
        assert_eq!(em2.recs[slot::AH].sel_a, 0); // 0x1c203587
        assert_eq!(em2.recs[slot::AV].start, 0); // 0x1c20358c
        assert_eq!(em2.recs[slot::B1].sel_a, 0); // 0x1c203596
    }

    #[test]
    fn nasal_sonorant_law_sets_fb_hold_len() {
        // 0x1c2037a0-0x1c203895 via the formant path (0x1c202402): P.ctx
        // bit 4 gates; 0x27 → (25, 80); bits 30/31 → −10/−15; clamps
        // hold [0, 0x5f], len [hold+5, 0x64]; all six F/B records.
        let mut em = Fn08Emitter::new();
        em.load_targets(0x1b, 0x9aa0_0010, 0x27); // bits 4 | 31
        for &s in &[
            slot::F1, slot::B1, slot::F2, slot::B2, slot::F3, slot::B3,
        ] {
            assert_eq!(em.recs[s].hold_pct, 15, "hold {s}"); // 25 − 10
            assert_eq!(em.recs[s].len_pct, 65, "len {s}"); // 80 − 15
        }
        // no bit 4 → the law never runs
        let mut em2 = Fn08Emitter::new();
        em2.load_targets(0x1b, 0x2080_0100, 0x1b);
        assert_eq!(em2.recs[slot::F1].hold_pct, 25);
        assert_eq!(em2.recs[slot::F1].len_pct, 75);
    }
}
