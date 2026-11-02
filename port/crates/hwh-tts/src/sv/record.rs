//! The SoftVoice phoneme-record CONTENT law (ticket L9 scope item 1).
//!
//! The record SIZE (32-byte allocation) was proven in L6/L8; this module pins
//! the CONTENT: which field lives at which offset, the ring walk law, and the
//! 5-pointer sliding window the expander/CTL use. Every offset below is cited
//! to the instruction that reads/writes it.
//!
//! # Record layout (stride 0x1a = 26 bytes of content; calloc over-allocates
//! 32 B per record — see `ALLOC`)
//!
//! | off | size | field | binary evidence |
//! |-----|------|-------|-----------------|
//! | +0x00 | 4 | token-stream ptr | fn+0x04 .text+0x1266 `mov ebx,[ecx]`, VM walks 6-byte tokens `add ebx,6` @0x131e |
//! | +0x04 | 4 | class-table ptr | classifier 0x1c203040 `mov eax,[ecx+4]; mov eax,[edx+eax+2]` (edx = code*26) |
//! | +0x08 | 4 | iface-block ptr | fn+0x04 `mov eax,[ecx+8]; mov edi,[eax+0x1c]` (features); CTL `call [ [rec+8]+8 ]` = iface fn+0x08 @0x1c007dce |
//! | +0x0c | 2 | phoneme code (0xff = end) | fn+0x04 `mov ax,[ecx+0xc]`; fn+0x08 `mov al,[ecx+0xc]`; CTL walks `cmp word [edi+0xc],0xff` @0x1c007dc8 |
//! | +0x0e | 2 | duration (ms; written by fn+0x04 tail .text+0x1a41) | fn+0x08 `mov ax,[ecx+0xe]` @0x1c204a57 |
//! | +0x10 | 2 | stress 0..9 | fn+0x04 `mov dx,[ecx-0xa]` → global 0x1c256552 (prev-record alias); CTL `cmp word [edi+0x10],bx` @0x1c00eaa5 |
//! | +0x12 | 4 | context dword (per-phoneme param handoff) | fn+0x08 `mov edx,[ecx+0x12]` @0x1c204a31 → frame globals |
//! | +0x16 | 4 | flags (bit 0x10 = ?; CTL ORs 0x10/0x80/8/4/0x60) | fn+0x08 `and al,0x10` @0x1c204a3d; CTL passes 0x1c00eabb/0x1c00ecb0 |
//!
//! # Ring laws
//!
//! - SVENG32 ring: `calloc(count, 0x20)` (fn+0x00 .text+0x6790,
//!   count = ctx[0x106]>>5) but the CONTENT stride walked everywhere is
//!   0x1a — the 6-byte slack per record is allocation granularity
//!   [VERIFY-calloc-vs-stride: no code reads bytes 0x1a..0x1f].
//! - The ring is PREFIX-PADDED: record 0 is an end-marker record with
//!   code 0xff (CTL 0x1c007d90: byte[0]=0xff ×3, byte[0x10]=0xff,
//!   word[0x18]=0xffff); real phonemes start at ring+0x1a.
//! - The ring is TERMINATED with code 0xff (every walk tests it).
//!
//! # The sliding window
//!
//! The engine ctx holds five record pointers (fn+0x04 reads them as
//! `[esi+0x20..0x30]`; fn+0x08 derefs each; the CTL initializes them at
//! 0x1c007da8-0x1c007dc5 and shifts at 0x1c007dd8-0x1c007df9):
//! `ctx+0x20` = R-2, `+0x24` = R-1, `+0x28` = P (center), `+0x2c` = R+1,
//! `+0x30` = R+2. fn+0x04 internally re-bases from the center
//! (`sub ecx,0x34` = 2×0x1a) and walks `add ecx,0x1a`.
//!
//! # Alignment law (who computes whom)
//!
//! The CTL walks record cursor `edi` from ring[0] and per record calls
//! iface fn+0x04 with the window centered on `edi+0x1a`; fn+0x04 stores
//! the computed duration to `(center-0x1a)+0x0e` = `edi+0x0e` — so
//! **fn+0x04(record i) computes and stores record i's own duration**,
//! running record i's token VM (`[center-0x1a]` = record i's +0x00 and
//! +0x08) with the context window [i-3..i+1] (fn+0x04 head reads codes at
//! center-0x5c/−0x28/−0xe/+0xc/+0x26 = i−3, i−2, i−1, i+1, i+2 — wait,
//! relative to the CENTER those are [c−4, c−2, c−1, c, c+1]; with
//! center = i+1 the record whose duration is computed sits at c−1 and the
//! window spans [i−3, i−2, i−1, i, i+1] = the stored record and its four
//! neighbours). [VERIFY-window-alignment: derived from 0x1c007d90's loop +
//! fn+0x04's store target; a hostile reading is that the first computed
//! record is the prefix pad.]

/// Record content stride: 26 bytes (0x1a). fn+0x04 advances `add ecx, 0x1a`
/// (SVENG32 .text+0x10f4/0x1126/0x1159/0x11d2); the CTL walks `add .., 0x1a`
/// (SVctl32 .text+0x1c005f29, 0x1c00ea9d, 0x1c00f232, 0x1c007dae-0x1c007dc2).
pub const RECORD_STRIDE: usize = 0x1a;

/// Allocation granularity: the calloc element size (fn+0x00 .text+0x6791:
/// `push 0x20` as the element size, count = ctx[0x106]>>5).
pub const ALLOC_STRIDE: usize = 0x20;

/// Field offsets (see module docs for the citation per field).
pub mod field {
    pub const TOKEN_STREAM: usize = 0x00;
    pub const CLASS_TABLE: usize = 0x04;
    pub const IFACE: usize = 0x08;
    pub const CODE: usize = 0x0c;
    pub const DURATION_MS: usize = 0x0e;
    pub const STRESS: usize = 0x10;
    pub const CONTEXT: usize = 0x12;
    pub const FLAGS: usize = 0x16;
}

/// The end-of-ring code (fn+0x04 `cmp ax, 0xff`; CTL walks, 0x1c007dc8).
pub const CODE_END: u16 = 0xff;

/// Flag bits the CTL ORs into +0x16 (SVctl32 0x1c00eabb `or [..+0x16], 0x10`,
/// 0x1c00ed67 `or .., 8`, 0x1c00ed9d `or .., 0x80`, 0x1c00edea `or ecx,0x40`,
/// 0x1c00ed4e `and eax,0x60; or`). Semantics per bit are NOT decoded —
/// the expander/DSP consumers test 0x10 (fn+0x08 @0x1c204a3d) and the
/// syllable pass (0x1c00ecb0) computes them. [VERIFY-flag-semantics]
pub mod flags {
    pub const BIT_04: u32 = 0x04;
    pub const BIT_08: u32 = 0x08;
    pub const BIT_10: u32 = 0x10;
    pub const BITS_60: u32 = 0x60;
    pub const BIT_80: u32 = 0x80;
}

/// One phoneme record's decoded content.
///
/// `raw` keeps the 26 content bytes verbatim (0x1a); the typed fields are the
/// pinned views. Codes ≥ `CODE_END` never occur in a live record.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PhonemeRecord {
    /// +0x0c: the phoneme code.
    pub code: u16,
    /// +0x0e: duration in ms (written by the expander's tail, clamp 25..4000).
    pub duration_ms: u16,
    /// +0x10: stress class 0..9 (drives [`super::frames::STRESS_PERCENT`]).
    pub stress: u16,
    /// +0x16: flag bits (see [`flags`]).
    pub flags: u32,
    /// +0x12: the context dword fn+0x08 hands to the frame stage.
    pub context: u32,
    /// The verbatim 26 content bytes (stride [`RECORD_STRIDE`]).
    pub raw: [u8; RECORD_STRIDE],
}

impl PhonemeRecord {
    /// Decode from a record slot.
    ///
    /// ```
    /// use hwh_tts::sv::record::{PhonemeRecord, RECORD_STRIDE, CODE_END};
    /// let mut raw = [0u8; RECORD_STRIDE];
    /// raw[0x0c] = 0x17; // AX
    /// raw[0x0e] = 100;
    /// let rec = PhonemeRecord::from_raw(&raw);
    /// assert_eq!(rec.code, 0x17);
    /// assert_eq!(rec.duration_ms, 100);
    /// ```
    #[must_use]
    pub fn from_raw(raw: &[u8; RECORD_STRIDE]) -> Self {
        PhonemeRecord {
            code: u16::from_le_bytes([raw[field::CODE], raw[field::CODE + 1]]),
            duration_ms: u16::from_le_bytes([raw[field::DURATION_MS], raw[field::DURATION_MS + 1]]),
            stress: u16::from_le_bytes([raw[field::STRESS], raw[field::STRESS + 1]]),
            flags: u32::from_le_bytes([
                raw[field::FLAGS],
                raw[field::FLAGS + 1],
                raw[field::FLAGS + 2],
                raw[field::FLAGS + 3],
            ]),
            context: u32::from_le_bytes([
                raw[field::CONTEXT],
                raw[field::CONTEXT + 1],
                raw[field::CONTEXT + 2],
                raw[field::CONTEXT + 3],
            ]),
            raw: *raw,
        }
    }

    /// The end marker test (`code == 0xff`).
    #[must_use]
    pub fn is_end(&self) -> bool {
        self.code == CODE_END
    }
}

/// The engine-side sliding window (the five ctx slots, ctx+0x20..0x34).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Window {
    /// ctx+0x20.
    pub minus2: usize,
    /// ctx+0x24.
    pub minus1: usize,
    /// ctx+0x28 — the center.
    pub center: usize,
    /// ctx+0x2c.
    pub plus1: usize,
    /// ctx+0x30.
    pub plus2: usize,
}

impl Window {
    /// The CTL's init (SVctl32 .text+0x1c007da8-0x1c007dc5): all five slots
    /// over the ring start with the prefix pad as R-2/R-1 and walk forward.
    /// `ring` is the byte offset of ring record 0; real phonemes begin at
    /// `ring + RECORD_STRIDE` (prefix pad law, module docs).
    #[must_use]
    pub fn new_at(ring: usize) -> Self {
        Window {
            minus2: ring,
            minus1: ring,
            center: ring + RECORD_STRIDE,
            plus1: ring + 2 * RECORD_STRIDE,
            plus2: ring + 3 * RECORD_STRIDE,
        }
    }

    /// The CTL's per-call shift (SVctl32 .text+0x1c007dd8-0x1c007df9):
    /// `[0x20]<-[0x24]<-[0x28]<-[0x2c]<-[0x30]`, `[0x30] += 0x1a`.
    /// `ring_end` is the absolute record limit used to stop advancing R+2
    /// (the CTL tests the new R+2's code for 0xff and keeps advancing while
    /// live; here the caller advances until it holds the end record).
    pub fn shift(&mut self, advance_plus2: bool) {
        self.minus2 = self.minus1;
        self.minus1 = self.center;
        self.center = self.plus1;
        self.plus1 = self.plus2;
        if advance_plus2 {
            self.plus2 += RECORD_STRIDE;
        }
    }
}

/// The phoneme class classifier (SVENG32 .text+0x3040 — called per window
/// record by fn+0x08 @0x1c204a6e/0x1c204ac4/0x1c204b22/0x1c204b84/0x1c204bec
/// after the duration `(d+4)>>3` rounding).
///
/// Returns the class 0..9 from the record's class-table feature dword
/// (`[[rec+0x04] + code*26 + 2]`). The bit→class law, transcribed exactly:
///
/// ```text
/// 0x10000000 set                    -> 0   (silence-ish; eax low half cleared)
/// 0x2000 (ah bit 0x20)              -> 1
/// 0x8000 (ah bit 0x80)              -> 2
/// 0x40 (al) + 0x08000000 selector   -> 3 (0x08000000 set) else 5
/// 0x40000 + 0x08000000 selector     -> 4 (0x08000000 set) else 6
/// 0x4  (al bit 2)                   -> 7
/// 0x20000000                        -> 9
/// 0x100                             -> 8
/// else                              -> 9
/// ```
///
/// The code 0xff record returns 9 directly (0x1c20304e `mov ax, 9`).
/// The rec+0x04 table's identity is filled by the phonemizer stage —
/// [VERIFY-class-table-source] — so the port takes the feature dword itself.
#[must_use]
pub fn classify(feature_dword: u32) -> u8 {
    // bit tests in the binary's exact order (0x1c203067..0x1c2030da).
    if feature_dword & 0x1000_0000 != 0 {
        return 0;
    }
    if feature_dword & 0x0000_2000 != 0 {
        return 1;
    }
    if feature_dword & 0x0000_8000 != 0 {
        return 2;
    }
    let sel = feature_dword & 0x0800_0000 != 0;
    if feature_dword & 0x0000_0040 != 0 {
        // `sbb eax,eax; and eax,2; add ax,3` -> 3 when selector set, else 5.
        return if sel { 3 } else { 5 };
    }
    if feature_dword & 0x0004_0000 != 0 {
        return if sel { 4 } else { 6 };
    }
    if feature_dword & 0x0000_0004 != 0 {
        return 7;
    }
    if feature_dword & 0x2000_0000 != 0 {
        return 9;
    }
    if feature_dword & 0x0000_0100 != 0 {
        return 8;
    }
    9
}

/// The fn+0x08 duration->frame rounding: `(d + 4) >> 3` (arithmetic shift on
/// a nonneg word — the binary's `add eax,4; cdq; and edx,7; add eax,edx;
/// sar eax,3`, fn+0x08 @0x1c204a5c-0x1c204a68). One frame unit = 8 ms.
#[must_use]
pub fn duration_to_frames(duration_ms: u16) -> u16 {
    ((u32::from(duration_ms) + 4) >> 3) as u16
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn record_layout_roundtrip_at_cited_offsets() {
        let mut raw = [0u8; RECORD_STRIDE];
        raw[field::CODE] = 0x3c; // M
        raw[field::CODE + 1] = 0x00;
        raw[field::DURATION_MS] = 0x64; // 100 ms
        raw[field::DURATION_MS + 1] = 0x00;
        raw[field::STRESS] = 7;
        raw[field::CONTEXT..field::CONTEXT + 4].copy_from_slice(&0xdead_beefu32.to_le_bytes());
        raw[field::FLAGS..field::FLAGS + 4].copy_from_slice(&0x0000_0010u32.to_le_bytes());
        let rec = PhonemeRecord::from_raw(&raw);
        assert_eq!(rec.code, 0x3c);
        assert_eq!(rec.duration_ms, 100);
        assert_eq!(rec.stress, 7);
        assert_eq!(rec.context, 0xdead_beef);
        assert_eq!(rec.flags, 0x10);
        assert!(!rec.is_end());
        raw[field::CODE] = 0xff;
        assert!(PhonemeRecord::from_raw(&raw).is_end());
    }

    #[test]
    fn window_init_and_shift_match_the_ctl_law() {
        let ring = 0x1000;
        let mut w = Window::new_at(ring);
        assert_eq!(w.center, ring + 0x1a); // first real phoneme (prefix pad at ring)
        assert_eq!(w.minus2, ring); // the pad doubles as R-2/R-1 (0x1c007d90)
        w.shift(true);
        assert_eq!(w.center, ring + 2 * 0x1a);
        assert_eq!(w.minus1, ring + 0x1a);
        assert_eq!(w.plus2, ring + 4 * 0x1a); // +0x30 advances by 0x1a (0x1c007df6)
        w.shift(false);
        assert_eq!(w.plus2, ring + 4 * 0x1a); // held when the walk froze it
    }

    #[test]
    fn classifier_matches_the_disasm_branch_order() {
        // each arm pinned from .text+0x3040's sequential bit tests
        assert_eq!(classify(0x1000_0000), 0); // 0x1c203067
        assert_eq!(classify(0x0000_2000), 1); // ah & 0x20
        assert_eq!(classify(0x0000_8000), 2); // ah & 0x80
        assert_eq!(classify(0x0000_0040 | 0x0800_0000), 3); // sbb trick, selector set
        assert_eq!(classify(0x0000_0040), 5); // selector clear
        assert_eq!(classify(0x0004_0000 | 0x0800_0000), 4);
        assert_eq!(classify(0x0004_0000), 6);
        assert_eq!(classify(0x0000_0004), 7);
        assert_eq!(classify(0x2000_0000), 9); // 0x1c2030be
        assert_eq!(classify(0x0000_0100), 8); // adc trick -> 9-1
        assert_eq!(classify(0), 9); // fallthrough default
    }

    #[test]
    fn duration_rounding_is_the_d4_sar3_law() {
        assert_eq!(duration_to_frames(0), 0);
        assert_eq!(duration_to_frames(4), 1);
        assert_eq!(duration_to_frames(100), 13); // (100+4)>>3
        assert_eq!(duration_to_frames(4000), 500);
    }
}
