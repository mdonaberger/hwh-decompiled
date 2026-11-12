// law: THE TEXT/SCRIPT-SUBSYSTEM DATA BANDS — src2 band 0x1108 (MAIN16.DLL
// gid 0x1108, ord 34: the stage-prop quartet JA025C/JD05FE + the TextList
// class JW0E42/KB12CC/KC13E5/KD14FA/KE1668/KG1907) and band 0x1160 (gid
// 0x1160, ord 45: the text-list pane NT025C fns 3-9, the dispatch NU05A9
// fns 10-18, the clipboard paste NX133D fn23). All functions ported from
// the src2 C renders verbatim (P1 rolls 5/6 byte evidence cited per
// function); same field offsets, same integer arithmetic (the (WORD)
// truncations, the 8-bit add wraps, the signed/unsigned compare laws are
// behavior). Cross-band far calls (ord2/ord5/ord8/ord10/ord12/ord24/ord33/
// ord35/ord42/ord44/ord55, seg1 string lib, USER/KERNEL clipboard) are
// modeled by the [`PaneHost`]/[`PropHost`]/[`TextApi`]/[`Ord33Host`]
// traits — the ported functions pin the call ORDER and argument shapes;
// the callees' bodies live in their own bands. Memory-model divergences
// (HAlloc/FarAlloc failure paths, the C's re-init handle leak, tracked EH
// releases, the ctor object-init ClipInit51 (seg51:0x0 — JW0E42 0x0e70 /
// KB12CC 0x12f8 / KD14FA 0x1526; folded, no seam: the ctor signatures are
// pinned by the roster/clip callers)) are documented at each site; the
// field/semantics surface is unchanged. The Z-trio heads have NO C body
// in src2: gid 0x1160's fns 0-2 ([0x0048,0x025c) — "rendered by
// reference to the PROVEN GA0048/ZX0048 trio render", NT025C header) and
// gid 0x1108's own head likewise unrendered (JA025C opens at fn03,
// 0x1108:0x025c) — cited in the coverage table, not ported.
#![allow(dead_code)]

/// ds:0x10 — gInstCount: THE shared instance tally (LONG) every ctor/dtor
/// in these bands touches (TextListInit/TextAlloc2/TextOf/PropNew +1,
/// PropFree/ScriptRelease −1, PropLoad's success path −1, ClipPaste's
/// fresh-init arms −4, the EhRelease55 ladders += the WORD result). One
/// cell across MAIN16; the port passes it by &mut.
#[derive(Debug, Default, Clone, Copy, PartialEq, Eq)]
pub struct Tally(pub i32);

// ---------------------------------------------------------------------------
// band 0x1108 — THE TEXT OBJECT (ord34 class, vt stamp 0x1de3)
// ---------------------------------------------------------------------------

/// TXT_VT — the vt pair stamp {0x1de3, sel(seg34-self − SEG fixup 0x22:0x1ddb
/// + literal 0x1de3)} every TextList ctor writes at +0 (JW0E42 0x0e7e,
///   KB12CC 0x1306, KD14FA 0x1534).
pub const TXT_VT: u32 = 0x1de3;

/// The seg1 string-lib external cells the text object leans on (JW0E42):
/// `Len1` seg1:0x0f52 (WORD strlen, movzx'd) and `Move1` seg1:0x0f26 (the
/// string copy; NUL-inclusive — BYTE LAW round 86: Move1's body is
/// `xor al,al; mov cx,0xffff; repne scasb` (0x0f32-0x0f37) + `not cx`
/// (0x0f39) + `rep movsb` (0x0f43) — the scasb/not-cx yields len+1, so
/// the copy includes the NUL; the null-src arm writes *h = 0 separately
/// because fresh HAlloc memory is not zeroed).
pub const SEG1_LEN: u16 = 0x0f52;
pub const SEG1_MOVE: u16 = 0x0f26;

/// WORD strlen — `Len1` (seg1:0x0f52, the movzx'd WORD return): the length
/// to the first NUL, truncated to 16 bits.
pub fn len1(s: &[u8]) -> u32 {
    let n = s.iter().position(|&b| b == 0).unwrap_or(s.len());
    (n.min(0xffff)) as u32
}

/// THE TEXT OBJECT (ord34 class; 0x10 bytes far-allocated). Fields carry the
/// C's exact offsets (JW0E42/KC13E5 field map). The C stores the buffer as a
/// far handle (`+8`) and its size as a LONG (`+0xc`); the port owns the bytes
/// in a Vec sized `cap` with the NUL terminator in place (HAlloc semantics:
/// the ctor laws write *buf = 0 explicitly).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TextList {
    /// +0x00 — the vt pair stamp (TXT_VT literal; the sel word is the SEG
    /// fixup and carries no object state).
    pub vt: u32,
    /// +0x04 — the length (LONG; every writer stores a WORD-sourced value,
    /// so ≤ 0xffff in the C's domain).
    pub len: u32,
    /// +0x08 — the NUL-terminated buffer (the C far handle).
    pub buf: Vec<u8>,
    /// +0x0c — the allocation size (LONG; len+1 at ctor).
    pub cap: u32,
}

/// The ctor-zeroed shape: the TextListInit `src == 0` arm (len 0, cap 1,
/// one-byte NUL buffer, vt stamp). The roster band embeds these as
/// base/name/line placeholders before their TextListInit calls.
impl Default for TextList {
    fn default() -> Self {
        Self {
            vt: TXT_VT,
            len: 0,
            buf: vec![0],
            cap: 1,
        }
    }
}

/// ord33 line range view — `TextOf` reads src->[0x10] − src->[0xc] (the
/// clip-range length; KD14FA 0x1542, the 66 sub form). Only these two
/// fields of the ord33 line object are pinned; the rest is band 0x1100.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LineRange {
    /// ord33 +0x0c — range start.
    pub start: i32,
    /// ord33 +0x10 — range end.
    pub end: i32,
}

/// ord33:0x1c24 (SELF-33 fn69) — `TextDupN`/`Ord33Build`: builds the string
/// buffer for a line range. External (band 0x1100); NX133D passes its result
/// onward as the "pair" (dx:ax) to Ord10Show/Ord2Insert.
pub trait Ord33Host {
    fn ord33_build(&mut self, r: &LineRange) -> Vec<u8>;
}

/// The APIVTBL text slot (KB12CC fn31): `+0x560` fills the 256-B local buf
/// from (a, b); `Match` seg1:0xef4 compares this->+8 against it. Both are
/// band-external; the ported law is the wrapper's 0/1 result.
pub trait TextApi {
    /// the [0x4f0c]+0x560 text slot (KB12CC 0x1295; add sp,8).
    fn query_text_560(&mut self, a: u16, b: u16, buf: &mut [u8; 0x100]);
    /// Match (seg1:0xef4; add sp,8) — non-zero = match.
    fn match_1(&mut self, a: &[u8], b: &[u8]) -> u16;
}

impl TextList {
    /// `TextListInit` (src2/app/JW0E42.CPP 0x1108:0x0e42 fn25, 250 B):
    /// null-this → FarAlloc(0x10); ClipInit51 (seg51:0x0 0x0e70 — the
    /// ctor object-init call; the PORT folds it into construction, no
    /// seam — see the module-header fold list); vt stamp; src == 0 →
    /// len = 0, cap = 1, HAlloc(1), *h = 0; else len = (WORD)Len1(src),
    /// cap = len+1, HAlloc(cap), Move1(h, src). gInstCount += 1.
    ///
    /// DIVERGENCE (documented): the C re-initializes a non-null `this` in
    /// place and LEAKS the old +8 handle (no Free1 on the re-init path);
    /// the port replaces the Vec (Rust Drop frees). Field semantics
    /// identical. HAlloc/FarAlloc failure returns null in C; Rust
    /// allocation is infallible here — the null-return path is
    /// unrepresentable (the callers' null guards below keep the shapes).
    pub fn init(this: Option<TextList>, src: Option<&[u8]>, t: &mut Tally) -> TextList {
        let _ = this; // the C's in-place re-init — see divergence note.
        match src {
            None => {
                // 0x0ef4: len = 0; 0x0f00: cap = 1; 0x0f0c: h = HAlloc(1);
                // 0x0f24: *h = 0.
                let mut p = TextList { vt: TXT_VT, len: 0, buf: vec![0; 1], cap: 1 };
                p.buf[0] = 0;
                t.0 += 1; // 0x0f2c
                p
            }
            Some(s) => {
                // 0x0e93: len = (LONG)(WORD)Len1(s); 0x0eb0: cap = len + 1;
                // 0x0ec2: h = HAlloc((WORD)cap); 0x0ee6: Move1(h, s).
                let len = len1(s);
                let cap = len + 1;
                let size = (cap as u16) as usize;
                let mut buf = vec![0u8; size];
                let n = (len as usize).min(size.saturating_sub(1));
                buf[..n].copy_from_slice(&s[..n]);
                buf[n] = 0;
                t.0 += 1; // 0x0f2c
                TextList { vt: TXT_VT, len, buf, cap }
            }
        }
    }

    /// `TextAlloc2` (src2/app/KB12CC.CPP 0x1108:0x12cc fn32, 172 B):
    /// null-this → FarAlloc(0x10); ClipInit51 (seg51:0x0 0x12f8 — folded,
    /// see the module-header fold list); vt stamp; len = 0; n > 0 →
    /// cap = n+1, else cap = 1; h = HAlloc((WORD)cap); *h = 0.
    /// gInstCount += 1. (fn45/fn47's near-call target.) The n+1 LONG add
    /// wraps (i32).
    pub fn alloc(this: Option<TextList>, n: i32, t: &mut Tally) -> TextList {
        let _ = this;
        let len = 0u32; // 0x1314
        let cap = if n > 0 { (n.wrapping_add(1)) as u32 } else { 1 }; // 0x1320 jle / 0x1337
        let size = (cap as u16) as usize;
        let mut buf = vec![0u8; size];
        buf[0] = 0; // 0x1364
        t.0 += 1; // 0x1368
        TextList { vt: TXT_VT, len, buf, cap }
    }

    /// `TextOf` (src2/app/KD14FA.CPP 0x1108:0x14fa fn36, 155 B): null-this
    /// → FarAlloc(0x10); ClipInit51 (seg51:0x0 0x1526 — folded, see the
    /// module-header fold list); vt stamp; len = src->[0x10] − src->[0xc]
    /// (the 66 sub form); cap = len + 1; +8 = TextDupN(src) (ord33:0x1c24 —
    /// the buffer comes from the dup, not from this object's alloc).
    /// gInstCount += 1.
    pub fn of(this: Option<TextList>, src: &LineRange, host: &mut dyn Ord33Host, t: &mut Tally) -> TextList {
        let _ = this;
        let len = src.end.wrapping_sub(src.start) as u32; // 0x1542
        let cap = len.wrapping_add(1); // 0x155a
        let buf = host.ord33_build(src); // 0x156e TextDupN
        t.0 += 1; // 0x1585
        TextList { vt: TXT_VT, len, buf, cap }
    }

    /// `Grow34` (src2/app/KC13E5.CPP 0x1108:0x13e5 fn34, 161 B): if n > cap
    /// (the 0f 87 ja — UNSIGNED above; capacity compares are unsigned):
    /// cap = n+1; h = HAlloc((WORD)cap); Move1(h, old); Free1(old);
    /// +8 = h; len = (WORD)Len1(h). THE GROW LAW: len RESETS to the actual
    /// string length, not n.
    ///
    /// DIVERGENCE: when (WORD)cap < the old string length the C's Move1
    /// far-writes past the new (truncated) allocation (its own UB); the
    /// port copies min(len, size−1) and re-terminates.
    pub fn grow(&mut self, n: i32) {
        if (n as u32) > self.cap {
            // 0x01405: cap = n + 1 (LONG add)
            self.cap = n.wrapping_add(1) as u32;
            let size = (self.cap as u16) as usize; // 0x01416 HAlloc((WORD)cap)
            let mut buf = vec![0u8; size];
            let n_copy = (len1(&self.buf) as usize).min(size.saturating_sub(1));
            buf[..n_copy].copy_from_slice(&self.buf[..n_copy]);
            buf[n_copy] = 0;
            self.buf = buf; // 0x01448 Free1(old) + 0x01457 +8 = h (Rust Drop)
            self.len = len1(&self.buf); // 0x01467 len = (WORD)Len1(h)
        }
    }

    /// `EntryQuery` (src2/app/KC13E5.CPP 0x1108:0x1486 fn35, 116 B): THE
    /// cell every Z-trio placement calls (seg34:0x1486). Grow34(this,
    /// +4 + src->+4); Move1(this->+8 + (WORD)+4, src->+8) — the copy
    /// offset truncates to WORD; +4 += src->+4; return this.
    pub fn entry_query(&mut self, src: &TextList) {
        let total = self.len.wrapping_add(src.len);
        self.grow(total as i32); // 0x014af (LONG bits)
        let off = (self.len & 0xffff) as usize; // 0x014d4 (WORD)+4
        let src_str = src.buf.as_slice();
        let src_len = len1(src_str) as usize;
        // Move1 copies the source string NUL-inclusive (BYTE LAW round
        // 86: seg1:0x0f26 = repne scasb + not cx + rep movsb, len+1).
        let avail = self.buf.len().saturating_sub(off + 1);
        let n = src_len.min(avail);
        self.buf[off..off + n].copy_from_slice(&src_str[..n]);
        self.buf[off + n] = 0;
        self.len = self.len.wrapping_add(src.len); // 0x14e8
    }

    /// `TextDup2` (src2/app/KD14FA.CPP 0x1108:0x1595 fn37, 77 B): h =
    /// HAlloc((WORD)cap); Move1(h, +8); return h — a raw duplicate of the
    /// buffer (the caller owns the handle; the port returns the bytes).
    pub fn dup_buffer(&self) -> Vec<u8> {
        // 0x15b5 HAlloc((WORD)cap); 0x15cd Move1(h, +8) — the C's Move1
        // is SRC-driven: it copies Len1+1 bytes into the (WORD)cap-sized
        // block (len == cap rides the far-heap slack; [VERIFY] the C's
        // own block, not the port's law). The port sizes the Vec to the
        // write window; the cap CELL is untouched.
        let size = (self.cap as u16) as usize;
        let n = len1(&self.buf) as usize;
        let mut h = vec![0u8; size.max(n + 1)];
        h[..n].copy_from_slice(&self.buf[..n]);
        h[n] = 0; // the NUL the display read stops at
        h
    }

    /// `FindChar` (src2/app/KD14FA.CPP 0x1108:0x15e2 fn38, 59 B): a SINGLE
    /// position check — j = i; buf[(WORD)j] == c → return j (the LONG as
    /// passed); else return −1 (the jne 0x161d arm). The 59-B census pins
    /// the single-compare shape (no scan back-edge). The caller ladders
    /// (NX133D 0x15f9/0x166f) step it one position per call.
    pub fn find_char(&self, c: u8, i: i32) -> i32 {
        let idx = (i as u32 & 0xffff) as usize; // the (WORD)j index
        if self.buf[idx] == c {
            i // the dx:ax pair shunt returns the LONG i unchanged
        } else {
            -1
        }
    }

    /// `TextReset` (src2/app/KE1668.CPP 0x1108:0x163c fn39, 44 B):
    /// +4 = 0; *this->+8 = 0. (NX133D cites this cell as Ord34End1's
    /// neighbor — ord34:0x1668 below is SyncLen.)
    pub fn reset(&mut self) {
        self.len = 0; // 0x164d
        self.buf[0] = 0; // 0x0165c
    }

    /// `SyncLen` (src2/app/KE1668.CPP 0x1108:0x1668 fn40, 82 B): len =
    /// (WORD)Len1(buf); if len > cap (the 0x16a3 JBE — unsigned above
    /// asserts) → ErrAssert29(ds:0x23b8). NX133D's ARM B calls this cell
    /// (ord34:0x1668 "Ord34End1") after its raw strip-copy to re-derive
    /// the length from the NUL.
    pub fn sync_len(&mut self) {
        self.len = len1(&self.buf).min(0xffff); // 0x01684 movzx
        if self.len > self.cap {
            // 0x16aa ErrAssert29(ds:0x23b8) — the terminal error assert.
            panic!("ErrAssert29 ds:0x23b8 (SyncLen: len {} > cap {})", self.len, self.cap);
        }
    }

    /// `ToUpper` (src2/app/KE1668.CPP 0x1108:0x16ba fn41, 107 B): for i in
    /// 0..len: c = buf[(WORD)i]; 0x61 ≤ c ≤ 0x7a → buf[i] = c + 0xe0 —
    /// the ADD AL,0xe0 8-BIT WRAP law: 'a'(0x61)→0x141→byte 0x41 'A'.
    /// Returns this (the port returns &mut Self).
    pub fn to_upper(&mut self) -> &mut Self {
        for i in 0..self.len as usize {
            let c = self.buf[i]; // 0x16dd (WORD)i index
            if (0x61..=0x7a).contains(&c) {
                self.buf[i] = c.wrapping_add(0xe0); // 0x016f5
            }
        }
        self
    }

    /// `ToLower` (src2/app/KE1668.CPP 0x1108:0x1725 fn42, 107 B): the
    /// sibling map — 0x41 ≤ c ≤ 0x5a → c + 0x20 (no wrap).
    pub fn to_lower(&mut self) -> &mut Self {
        for i in 0..self.len as usize {
            let c = self.buf[i]; // 0x0174b
            if (0x41..=0x5a).contains(&c) {
                self.buf[i] = c.wrapping_add(0x20); // 0x01760
            }
        }
        self
    }

    /// `Splice` (src2/app/KG1907.CPP 0x1108:0x1907 fn44, 253 B): n =
    /// src->+4; m = this->+4; n == 0 → return; Grow34(this, m + n); the
    /// SHIFT loop walks k = m..at copying buf[(WORD)(k+n)] = buf[(WORD)k]
    /// with the HIT flag (k == 0 → hit = 1 — the stop that keeps k from
    /// walking past 0 when at == 0); the COPY loop buf[(WORD)(k+at)] =
    /// src->+8[(WORD)k]; len = (WORD)Len1(buf) — RE-DERIVED (an embedded
    /// NUL in src pins len at the NUL).
    pub fn splice(&mut self, at: i32, src: &TextList) {
        let n = src.len as i32; // 0x191d
        let m = self.len as i32; // 0x01929
        if n == 0 {
            return; // 0x01932 jbe
        }
        self.grow(m.wrapping_add(n)); // 0x0194f near
        // C far-heap model: the ja gate may leave cap == m + n (no grow)
        // while the shift/copy loops write up to (WORD)(m + n) into the
        // block's slack. The port extends the Vec to that window; the
        // cap cell and the Grow34 law stand.
        let need = (m.wrapping_add(n).wrapping_add(1) & 0xffff) as usize;
        if self.buf.len() < need {
            self.buf.resize(need, 0);
        }
        let mut k = m; // 0x01956
        let mut hit = false; // 0x0195e
        while k >= at && !hit {
            let dst = (k.wrapping_add(n) & 0xffff) as usize; // 0x01977 (WORD)
            let srci = (k & 0xffff) as usize;
            self.buf[dst] = self.buf[srci];
            if k == 0 {
                hit = true; // 0x1985/0x0198c
            }
            k -= 1; // 0x1990
        }
        let mut k2 = 0i32; // 0x19a4
        while k2 < n {
            let dst = (k2.wrapping_add(at) & 0xffff) as usize;
            let srci = (k2 & 0xffff) as usize;
            self.buf[dst] = src.buf[srci]; // 0x019be
            k2 += 1; // 0x19cf
        }
        self.len = len1(&self.buf); // 0x019e8 (WORD)Len1
    }

    /// `TextQuery2` (src2/app/KB12CC.CPP 0x1108:0x1277 fn31, 85 B): the
    /// APIVTBL +0x560 slot fills the 256-B local; Match(this->+8, buf)
    /// != 0 → return 0, else 1 (the jne 0x12c3 arm).
    pub fn query2(&self, a: u16, b: u16, api: &mut dyn TextApi) -> u16 {
        let mut buf = [0u8; 0x100]; // [bp-0x102]
        api.query_text_560(a, b, &mut buf); // 0x1295
        if api.match_1(&self.buf, &buf) != 0 {
            0 // 0x12ba
        } else {
            1
        }
    }
}

// ---------------------------------------------------------------------------
// band 0x1108 — THE STAGE-PROP OBJECT (JA025C/JD05FE; vt stamp 0xbe1)
// ---------------------------------------------------------------------------

/// PROP_VT — the vt pair stamp {0xbe1, sel(seg34-self − 0x22:0xbd9 +
/// literal 0xbe1)} (JA025C 0x029e/0x0386).
pub const PROP_VT: u32 = 0xbe1;
/// ds:0x2396 — the DG literal the +0x148 api slot receives (JD05FE).
pub const DG_2396: u16 = 0x2396;

/// The band-external calls of the prop quartet (seg22 ops/drop/blockcopy/
/// clipapply, seg1 alloc/free/rectcopy, seg2 release pair, the APIVTBL
/// cells +4/+8/+0x60/+0x148, ord55 PushFree, and the handle +4/+6/+8
/// reads).
pub trait PropHost {
    /// PropOps22 (seg22:0x0a1c) — the C marshals &a,&b; the port passes
    /// the words.
    fn prop_ops22(&mut self, a: u16, b: u16);
    /// PropDrop22 (seg22:0x0a80) — Drop22(p, 0).
    fn prop_drop22(&mut self, p: &Prop, flag: u16);
    /// PushFree55 (ord55:0x030b; add sp,6 → WORD result).
    fn push_free55(&mut self, ent: u32, flag: u16) -> u16;
    /// the APIVTBL +8 slot — vcall es:[bx+8](&this->+8 pair) (JA 0x03a9).
    fn api_vtbl_8(&mut self, h8_pair: u32);
    /// the APIVTBL +4 slot — vcall (this->+0xc, this->+0x12, this->+0x14)
    /// → the far pair stored to +8/+0xa (JD05FE 0x06b6..0x06d0 call /
    /// 0x06d3..0x06dd store; add sp,6 — the pair PropLoad's BlockCopy22
    /// then sources). Default no-op keeps the wave-3/4 sibling recorders
    /// compiling; the textlist gate's recorder pins the call.
    fn api_vtbl_4(&mut self, f0c: u16, f12: u16, f14: u16) -> u32 {
        let _ = (f0c, f12, f14);
        0
    }
    /// the APIVTBL +0x60 slot — vcall (this, this->+8 pair) (JD 0x0761).
    fn api_vtbl_60(&mut self, this: &Prop, h8_pair: u32);
    /// the APIVTBL +0x148 slot — returns the WORD stored to +0xc
    /// (JD 0x069c; add sp,0xe).
    fn api_vtbl_148(&mut self, f16: u16, f10: u16, f0e: u16, l0: i32, dg: u16) -> u16;
    /// BlockCopy22 (seg22:0x03c3) — (this->+8, h).
    fn block_copy22(&mut self, from_pair: u32, to_h: u32);
    /// ClipApply22 (seg22:0x0548; add sp,0xc) — (handle, rect, rect).
    fn clip_apply22(&mut self, h: u32, r1: [u16; 4], r2: [u16; 4]);
    /// RectCopy1 (seg1:0x47eb; the ss: source form) — the 8-byte corner
    /// block (x1, x2, y1, y2).
    fn rect_copy1(&mut self, x1: u16, x2: u16, y1: u16, y2: u16);
    /// ReleaseShow2 (seg2:0x0ab9) / ReleaseHide2 (seg2:0x0a43).
    fn release_show2(&mut self, h: u32);
    fn release_hide2(&mut self, h: u32);
    /// FarAlloc (seg1:0x402a) — WORD size → handle (0 = fail; the port's
    /// fixtures model failure explicitly).
    fn far_alloc(&mut self, cb: u16) -> u32;
    /// the fetched handle's fields: +4/+6 pair (→ this->+8) and +8 (→
    /// this->+0xc) (JD 0x0736/0x076c).
    fn handle_pair_46(&mut self, h: u32) -> u32;
    fn handle_word_8(&mut self, h: u32) -> u16;
    /// the freed entry's FIRST vtable slot called with 3 (JA 0x03b7 arm;
    /// `(*(void(far*)(far*)) * *(far*)ent)(3)`).
    fn itab_rel0(&mut self, ent: u32, flag: u16);
}

/// THE STAGE-PROP OBJECT (0x1e bytes). Field offsets per JA025C's ctor
/// stores (0x02ac..0x030d).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Prop {
    /// +0x00 — the vt pair stamp (PROP_VT).
    pub vt: u32,
    /// +0x08 — the bitmap-handle far pair (0 at ctor; rewritten by
    /// PropLoad/PropRegion from the clip handle's +4/+6).
    pub h8: u32,
    /// +0x0c — 0xffff at ctor; then the +0x148 api result / handle +8.
    pub f0c: u16,
    /// +0x0e — height word (a).
    pub f0e: u16,
    /// +0x10 — width word (b).
    pub f10: u16,
    /// +0x12 — y word (c).
    pub f12: u16,
    /// +0x14 — x word (d).
    pub f14: u16,
    /// +0x16 — the class stamp 0xb.
    pub f16: u16,
    /// +0x18 — the bitmap-live byte.
    pub live18: u8,
    /// +0x19 — the clip handle (LONG; 0 = none; PropFree's PushFree arm).
    pub h19: u32,
    /// +0x1d — the show byte.
    pub f1d: u8,
}

impl Prop {
    /// `PropNew` (src2/app/JA025C.CPP 0x1108:0x025c fn03, 214 B): null →
    /// FarAlloc(0x1e) (je 0x322 null-return); Ops22(p, &a, &b); vt stamp;
    /// the FOUR word stores +0x0e/+0x10/+0x12/+0x14 ← args; +0x16 = 0xb;
    /// +8 = 0 pair, +0xc = 0xffff, +0x18 = 0, +0x1d = 0, +0x19 = 0;
    /// e != 0 → PropLoad (SELF fn12 near); gInstCount += 1. NON-EH.
    #[allow(clippy::too_many_arguments)] // the C's 5-arg + host + tally ctor
    pub fn new(
        this: Option<Prop>,
        a: u16,
        b: u16,
        c: u16,
        d: u16,
        e: u16,
        host: &mut dyn PropHost,
        t: &mut Tally,
    ) -> Prop {
        let _ = this; // the C's in-place re-init (FarAlloc only when null).
        host.prop_ops22(a, b); // 0x028a add sp,8
        let mut p = Prop {
            vt: PROP_VT, // 0x029e
            h8: 0,       // 0x02e0 (+8 = 0 pair)
            f0c: 0xffff, // 0x02ec
            f0e: a,      // 0x02ac
            f10: b,      // 0x02b6
            f12: c,      // 0x02c0
            f14: d,      // 0x02ca
            f16: 0xb,    // 0x02d4
            live18: 0,   // 0x02f8
            h19: 0,      // 0x0305
            f1d: 0,      // 0x02fd
        };
        if e != 0 {
            // 0x0314 near call SELF fn12
            p.load(t, host);
        }
        t.0 += 1; // 0x0322
        p
    }

    /// `PropFree` (src2/app/JA025C.CPP 0x1108:0x0356 fn04, 233 B): EH ON
    /// (the trio; not modeled); gInstCount −= 1 FIRST (0x0377); null skip
    /// (0f 84); vt re-stamp; +0x18 bitmap-live → vcall APIVTBL+8
    /// (&+8 pair); +0x19 live → ent = +0x19; gInstCount += (LONG)(WORD)
    /// PushFree55(ent, 0); itab[0](ent, 3); Drop22(p, 0); test si,1 →
    /// FarFree. The flag&1 free/no-free law is modeled by drop/forget.
    pub fn free(p: Option<Prop>, flag: u16, host: &mut dyn PropHost, t: &mut Tally) {
        t.0 -= 1; // 0x0377 — BEFORE the null check
        let mut p = match p {
            Some(p) => p,
            None => return, // 0x0382 (0f 84)
        };
        p.vt = PROP_VT; // 0x0386
        if p.live18 != 0 {
            // 0x0397 → 0x03a9 vcall es:[bx+8](&+8 pair)
            host.api_vtbl_8(p.h8);
        }
        if p.h19 != 0 {
            // 0x03b7 → 0x03d2
            let ent = p.h19;
            t.0 += host.push_free55(ent, 0) as i32; // 0x03d2 add sp,6
            host.itab_rel0(ent, 3); // the (ent, 3) vtable slot call
        }
        host.prop_drop22(&p, 0); // 0x040c add sp,6 — Drop22(p, 0)
        if flag & 1 != 0 {
            // 0x0422 FarFree — the port's Prop is a value; the free is a
            // no-op, the arm documents the C's ownership split.
            let _ = p;
        }
    }

    /// `PropLoad` (src2/app/JD05FE.CPP 0x1108:0x0667 fn12, 322 B; JA
    /// fn03's near-callee): +0xc = (WORD)APIVTBL+0x148(f16, f10, f0e, 0,
    /// ds:0x2396); +8/+0xa = APIVTBL+0x4(+0xc, +0x12, +0x14) (the body
    /// render omits this vcall — the fn12 header's byte accounting
    /// 0x06b6..0x06dd pins it); h = FarAlloc(0x14); if h != 0:
    /// BlockCopy22(+8, h); gInstCount −= 1 (THE 0x0710 success-path
    /// quirk); +0x19 = h; +0x18 = 1; +8 = h->+4/+6 pair; vcall
    /// +0x60(this, +8); +0xc = h->+8; +0x1d → ReleaseShow2(h).
    pub fn load(&mut self, t: &mut Tally, host: &mut dyn PropHost) {
        self.f0c = host.api_vtbl_148(self.f16, self.f10, self.f0e, 0, DG_2396); // 0x069c
        self.h8 = host.api_vtbl_4(self.f0c, self.f12, self.f14); // 0x06b6..0x06dd
        let h = host.far_alloc(0x14); // 0x06de
        if h != 0 {
            host.block_copy22(self.h8, h); // 0x0702
            t.0 -= 1; // 0x0710 — the success-path decrement
        }
        self.h19 = h; // 0x0723
        self.live18 = 1; // 0x072e
        self.h8 = host.handle_pair_46(self.h19); // 0x0736
        host.api_vtbl_60(self, self.h8); // 0x0761
        self.f0c = host.handle_word_8(self.h19); // 0x076c
        if self.f1d != 0 {
            host.release_show2(self.h19); // 0x077e
        }
    }

    /// `PropRegion` (src2/app/JD05FE.CPP 0x1108:0x07a9 fn13, 250 B): the
    /// four corner fetches — x1 = +0x14; x2 = +0x14 + +0x10 (WORD add,
    /// wraps); y1 = +0x12; y2 = +0x12 + +0x0e; +0x19 = r; RectCopy1(ss:
    /// &corners, 8); ClipApply22(+0x19, rect, rect); +0x18 = 0; +8 =
    /// +0x19->+4/+6; vcall +0x60; +0xc = +0x19->+8; +0x1d → Show2 else
    /// Hide2. NON-EH body.
    pub fn region(&mut self, r: u32, t: &mut Tally, host: &mut dyn PropHost) {
        let _ = t; // fn13 touches no tally cell
        let x1 = self.f14; // 0x07be
        let x2 = self.f14.wrapping_add(self.f10); // 0x07c8 WORD add
        let y1 = self.f12; // 0x07d9
        let y2 = self.f12.wrapping_add(self.f0e); // 0x07e3 WORD add
        self.h19 = r; // 0x07f4
        let rect = [x1, x2, y1, y2];
        host.rect_copy1(x1, x2, y1, y2); // 0x0802 ss: source
        host.clip_apply22(self.h19, rect, rect); // 0x0811 add sp,0xc
        self.live18 = 0; // 0x0820
        self.h8 = host.handle_pair_46(self.h19); // 0x0828
        host.api_vtbl_60(self, self.h8); // 0x0850
        self.f0c = host.handle_word_8(self.h19); // 0x085b
        if self.f1d != 0 {
            host.release_show2(self.h19); // 0x0877
        } else {
            host.release_hide2(self.h19); // 0x0889
        }
    }
}

// ---------------------------------------------------------------------------
// band 0x1160 — THE TEXT-LIST PANE (ord45; NT025C fns 3-9)
// ---------------------------------------------------------------------------

/// The pair-gate slot layout (NT025C fn5/6/7 operate on these cells):
/// +0x00 LONG d1 (read as a far-ptr off word by Ord44Bind's first arg and
/// as the +2 seg word), +0x04 LONG d2, +0x08 the changed byte, +0x09 the
/// armed byte.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct GateSlot {
    /// +0x00 — LONG d1; bits 16..31 double as the +0x02 WORD the bind
    /// reads (the far-ptr off:seg split).
    pub d0: u32,
    /// +0x04 — LONG d2.
    pub d4: u32,
    /// +0x08 — the changed byte.
    pub chg: u8,
    /// +0x09 — the armed byte.
    pub armed: u8,
}

impl GateSlot {
    /// the +0x02 WORD — bits 16..31 of d0 (the far-ptr seg half).
    pub fn w2(&self) -> u16 {
        (self.d0 >> 16) as u16
    }
}

/// The band-external calls of the ord45 pane (ord24 fetch, ord33 release,
/// ord44 relink/bind, ord5 find/add, ord42 query/find/extents/sync, the
/// five ord35 slots, the ord12 slots, ord2/ord8/ord10, ord55 trio, the
/// USER/KERNEL clipboard cells, the APIVTBL open/close, the +0x60
/// sub-object dirty write and vt redraw, ord29 assert, ord34:0x1d6a line
/// extract, the ord48 OList48 ctor/dtor pair of fn23's clipboard
/// locals). Each method cites its callee.
#[allow(clippy::too_many_arguments)]
pub trait PaneHost {
    /// Ord24Get (ord24:0x0ec1; add sp,8 → dx:ax).
    fn ord24_get(&mut self, arr: u32, i: i32) -> u32;
    /// TextRelease33 (ord33:0x055d; add sp,4).
    fn text_release33(&mut self, item: u32);
    /// Ord44Relink (ord44:0x2daa; add sp,4).
    fn ord44_relink(&mut self, this: &mut TextPane);
    /// Ord44Bind (ord44:0x10a0; add sp,0x10 — EIGHT words).
    fn ord44_bind(&mut self, this: &mut TextPane, p0: u32, w2: u16, p4: u32, c: u16, d: u16);
    /// Find5 (ord5:0x0b5b — the family Find) → LONG (−1 = miss).
    fn find5(&mut self, lst: u32, key: u32) -> i32;
    /// Add5 (ord5:0x095b; add sp,8).
    fn add5(&mut self, lst: u32, key: u32);
    /// Ord42Query (ord42:0x0d8b; add sp,0x10) — the [bp] out slot folded
    /// to the return.
    fn ord42_query(&mut self, this: &mut TextPane, a: u32, b: u32, c: u16, d: u16) -> i32;
    /// Find42 (ord42:0x1db5; add sp,8 → dx:ax).
    fn find42(&mut self, this: &mut TextPane, zero: u32) -> u32;
    /// Ord42Extents (ord42:0x3be5; add sp,0xc) — the two out slots folded
    /// to the return pair.
    fn ord42_extents(&mut self, this: &mut TextPane) -> (i32, i32);
    /// Ord42Sync (ord42:0x3502; add sp,4).
    fn ord42_sync(&mut self, this: &mut TextPane);
    /// the five ord35 slots (NU05A9: 0x1536/0x15c4/0x1646/0x16c8/0x174a;
    /// each add sp,8 — the five-refetch copy law).
    fn ord35_call(&mut self, off: u16, item: u32, pair: u32);
    /// the four one-arg ord12 case-head slots (0x0942/0x09b8/0x0b78/0x091f).
    fn ord12_call(&mut self, off: u16, item: u32);
    /// the ord12 forwarder target slots: 3-word (0x0a2e/0x0ad1/0x1217),
    /// 4-word (0x0b27 — the Ord12Put slot), 2-word (0x0b5b/0x0b78).
    fn ord12_fwd3(&mut self, off: u16, a: u16, b: u16, c: u16);
    fn ord12_fwd4(&mut self, off: u16, a: u16, b: u16, c: u16, d: u16);
    fn ord12_fwd2(&mut self, off: u16, a: u16, b: u16);
    /// ord29:0x1963 Assert (add sp,4) — the EH-cell literal 0x2c3a.
    fn assert29(&mut self, cell: u16);
    /// Ord2Insert (ord2:0x0d71; add sp,0x1c — sel, pair, and FIVE LONGs).
    fn ord2_insert(&mut self, sel: u32, s: &[u8], a: i32, b: i32, c: i32, d: i32, e: i32);
    /// Ord8Add (ord8:0x0691; add sp,8).
    fn ord8_add(&mut self, sel: u32, item: &TextList);
    /// Ord10Show (ord10:0x12cd; add sp,4).
    fn ord10_show(&mut self, pair: &[u8]);
    /// Ord33Release (ord33:0x136b; add sp,6) — the flag-2 release of an
    /// extracted line local.
    fn ord33_release(&mut self, l: &mut TextList, flag: u16);
    /// LineExtract (ord34:0x1d6a; add sp,0x10) — builds an l33 for the
    /// range [a, b) of l. (Beyond lane A's rendered fns — external.)
    fn line_extract_1d6a(&mut self, l: &TextList, a: i32, b: i32) -> TextList;
    /// Ord33Build (ord33:0x1c24; add sp,4) — renders a TextList into a
    /// display pair buffer (the ord10/ord2 pair shape).
    fn ord33_build(&mut self, l: &TextList) -> Vec<u8>;
    /// TrioReg55 (ord55:0x0000).
    fn trio_reg55(&mut self);
    /// OList48 ctor (ord48:0x09d2 add sp,4) — fn23's head constructs the
    /// two clipboard locals in declaration order: [bp-0xe] objE, then
    /// [bp-0x1a] objA (the slot arg is the [bp-x] displacement of the
    /// ss: far address). Default no-op keeps the wave-3/4 sibling
    /// recorders compiling; the textlist gate's recorder pins the call.
    fn ord48_ctor(&mut self, slot: u16) {
        let _ = slot;
    }
    /// OList48 dtor (ord48:0x0a42 add sp,6) — the epilog's `Ord48Dtor x2
    /// (flag 2)` after the APIVTBL slot-0x290 close (NX133D epilog); the
    /// reverse-construction order (objA then objE) is the C++ local
    /// destruction law — [INFERENCE] (the header pins the pair + flag,
    /// not the per-slot order).
    fn ord48_dtor(&mut self, slot: u16, flag: u16) {
        let _ = (slot, flag);
    }
    /// EhRelease55 (ord55:0x030b; add sp,6 → WORD).
    fn eh_release55(&mut self, obj: &TextList, flag: u16) -> u16;
    /// the tracked object's FIRST vtable slot with 3 (NX 0x15b3/0x1852).
    fn itab_rel0(&mut self, obj: &TextList, flag: u16);
    /// APIVTBL +0x294 clipboard open / +0x290 close.
    fn api_clip_open(&mut self);
    fn api_clip_close(&mut self);
    /// USER 60/137/138/139/142 (the clipboard cells).
    fn u60_get_hwnd(&mut self) -> u16;
    fn u137_open(&mut self, hwnd: u16);
    fn u138_close(&mut self);
    fn u139_fetch(&mut self, fmt: u16) -> u16;
    fn u142_fetch(&mut self, fmt: u16) -> u16;
    /// KERNEL 18/19/20 (lock returns the locked bytes — the port copies
    /// where the C far-reads in place; the lock/unlock pairing is
    /// recorded by the host).
    fn k18_lock(&mut self, h: u16) -> Vec<u8>;
    fn k19_unlock(&mut self, h: u16);
    fn k20_size(&mut self, h: u16) -> i32;
    /// the +0x60 sub-object dirty byte (+0x14) = 1 (NX 0x1866 — a direct
    /// far write; the port routes it through the host).
    fn sub_set_dirty14(&mut self, sub: u32);
    /// the +0x60 object's vt +0xc redraw slot (this, &e16, &e12; add
    /// sp,0xc) (NX 0x18cd).
    fn vt_redraw(&mut self, this: &mut TextPane, e16: i32, e12: i32);
}

/// THE TEXT-LIST PANE (ord45 object). Field offsets per NT025C/NU05A9/NX133D
/// touches; unrendered cells are not carried (BYTE LAW round 86: NO
/// 0xbc alloc exists in either binary — zero `push 0xbc`/`mov ax,0xbc`
/// sites in HH16.EXE + MAIN16.DLL, so the decomp's "full 0xbc-byte
/// layout" gloss is void; the port carries exactly the byte-pinned walk
/// targets below).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TextPane {
    /// +0x08 — the item array handle (Ord24Get'd by disp_id/relink).
    pub items_h8: u32,
    /// +0x0c — the item count (LONG; bounds BOTH the +8 and +0x18 walks).
    pub count: i32,
    /// +0x18 — the release array handle (Ord24Get'd by release_all).
    pub rel_h18: u32,
    /// +0x28 — Reload45's target cell.
    pub reload28: u32,
    /// +0x30 — the reload source ptr (LONG null-check in relink).
    pub reload_src30: u32,
    /// +0x38 — the sync keyed list (Find5/Add5).
    pub sync_h38: u32,
    /// +0x48 — the pair handle (disp_id case 2's Ord35Call536 arg;
    /// zeroed by release_all).
    pub pair48: u32,
    /// +0x4c — zeroed by release_all.
    pub f4c: i32,
    /// +0x60 — the sub-object handle (dirty byte +0x14; vt redraw slot).
    pub sub60: u32,
    /// +0x66 — the Ord2 insert selector.
    pub sel66: u32,
    /// +0x88 — THE GATE (LONG; armed while negative; 0x12 → −2 sentinel).
    pub gate88: i32,
    /// [bp-0x6] — DispId45's pinned max-ladder RESULT slot (the C
    /// carries it to its epilogue; the per-op lanes read it back).
    pub r_bp6: i32,
    /// +0x91 — show byte (1 by show_hide — written TWICE, 0x02f1/0x030c).
    pub b91: u8,
    /// +0x92 — show byte (1).
    pub b92: u8,
    /// +0xbb — zeroed by show_hide.
    pub bbb: u8,
}

impl Default for TextPane {
    fn default() -> Self {
        // BYTE LAW round 86: the band's fns 0-2 ([0x0048,0x025c) of gid
        // 0x1160) contain NO es:[bx] field stores at all (linear scan) —
        // no ctor-output law exists in-band to contradict these values;
        // they stay the port's inert starting state, exercised only
        // through Gate45's negative-armed law.
        TextPane {
            items_h8: 0,
            count: 0,
            rel_h18: 0,
            reload28: 0,
            reload_src30: 0,
            sync_h38: 0,
            pair48: 0,
            f4c: 0,
            sub60: 0,
            sel66: 0,
            gate88: -1,
            r_bp6: 0,
            b91: 0,
            b92: 0,
            bbb: 0,
        }
    }
}

/// ord12 case-head slot offsets (NU05A9 fn10's five heads).
pub const ORD12_0942: u16 = 0x0942;
pub const ORD12_09B8: u16 = 0x09b8;
pub const ORD12_0B78: u16 = 0x0b78;
pub const ORD12_091F: u16 = 0x091f;
/// the five ord35 relink/paste slots (NU05A9 fn11 + NX133D).
pub const ORD35_1536: u16 = 0x1536;
pub const ORD35_15C4: u16 = 0x15c4;
pub const ORD35_1646: u16 = 0x1646;
pub const ORD35_16C8: u16 = 0x16c8;
pub const ORD35_174A: u16 = 0x174a;
/// the ord29 EH-cell literal (NU05A9 fn10 default arm; NX133D's cell 0x2c3a
/// sibling is 0x2c66).
pub const EH_CELL_2C3A: u16 = 0x2c3a;

impl TextPane {
    /// `ReleaseAll45` (src2/app/NT025C.CPP 0x1160:0x025c fn3, 110 B; frame
    /// 4, si = 0): loop si over +0xc (movsx — SIGN-extended into the LONG
    /// bound compare): item = Ord24Get(+0x18, si); TextRelease33(item);
    /// then +0x48 = 0, +0x4c = 0.
    pub fn release_all(&mut self, host: &mut dyn PaneHost) {
        let mut si: u16 = 0; // 0x026f
        while (si as i16 as i32) < self.count {
            // 0x029c movsx/jb
            let i = si as i16 as i32; // 0x0273
            let item = host.ord24_get(self.rel_h18, i); // 0x028a add sp,8
            host.text_release33(item); // 0x0294 add sp,4
            si += 1;
        }
        self.pair48 = 0; // 0x02ad (LONG 0L)
        self.f4c = 0; // 0x02b9
    }

    /// `ShowHide45` (src2/app/NT025C.CPP 0x1160:0x02ca fn4, 90 B;
    /// zero-frame): if byte [bp+0xa]: ReleaseAll45 (push-cs NEAR);
    /// +0x91 = 1; +0xbb = 0; +0x92 = 1; +0x91 = 1 (the SECOND +0x91 write
    /// is pinned at 0x030c); Ord44Relink.
    pub fn show_hide(&mut self, flag: u8, host: &mut dyn PaneHost) {
        if flag != 0 {
            // 0x02db cmp byte,0 → 0x02e8 e8 71 ff (near 0x025c)
            self.release_all(host);
        }
        self.b91 = 1; // 0x02f1
        self.bbb = 0; // 0x02fa
        self.b92 = 1; // 0x0303
        self.b91 = 1; // 0x030c — the pinned double write
        host.ord44_relink(self); // 0x0319 add sp,4
    }

    /// `PairSet45` (src2/app/NT025C.CPP 0x1160:0x0324 fn5, 101 B): if
    /// slot->[0] != d1 (66-cmp, signed) && !slot->[+9]: slot->[0] = d1;
    /// slot->[+4] = d2; slot->[+8] = 1; Gate45(this, flag) (push-cs NEAR,
    /// the nop pad at 0x0375); slot->[+9] = 1.
    pub fn pair_set(&mut self, slot: &mut GateSlot, d1: i32, d2: i32, flag: i32, _host: &mut dyn PaneHost) {
        if (slot.d0 as i32) != d1 && slot.armed == 0 {
            // 0x033c/0x034a
            slot.d0 = d1 as u32; // 0x0353
            slot.d4 = d2 as u32; // 0x035e
            slot.chg = 1; // 0x0366
            self.gate45(flag); // 0x0377 e8 02 01 (near 0x047c)
            slot.armed = 1; // 0x0380
        }
    }

    /// `PairClear45` (src2/app/NT025C.CPP 0x1160:0x0389 fn6, 72 B): if
    /// !slot->[+9] && slot->[0] != 0: slot->[0] = 0; slot->[+4] = 0;
    /// slot->[+8] = 1. (No Gate call.)
    pub fn pair_clear(slot: &mut GateSlot) {
        if slot.armed == 0 && slot.d0 != 0 {
            // 0x03a2/0x03a7
            slot.d0 = 0; // 0x03b1
            slot.d4 = 0; // 0x03bc
            slot.chg = 1; // 0x03c8
        }
    }

    /// `PairApply45` (src2/app/NT025C.CPP 0x1160:0x03d1 fn7, 171 B; frame
    /// 4): if slot->[+8]: Ord44Bind(this, slot->[0..2], slot->[+2],
    /// slot->[+4..6], si, di); if slot->[0] == 0: Gate45(this, (LONG)(int)
    /// si); item = Ord24Get(this->[+8], di); Sync45(this, item); then
    /// slot->[+8] = 0; slot->[+9] = 0.
    pub fn pair_apply(&mut self, slot: &mut GateSlot, c: u16, d: u16, host: &mut dyn PaneHost) {
        let si = c;
        let di = d;
        if slot.chg != 0 {
            // 0x03ee
            host.ord44_bind(self, slot.d0, slot.w2(), slot.d4, si, di); // 0x0410 add sp,0x10
            if slot.d0 == 0 {
                // 0x041a
                self.gate45(si as i16 as i32); // 0x042f (LONG)(int)si
            }
            let item = host.ord24_get(self.items_h8, di as i16 as i32); // 0x0450
            self.sync45(item, host); // 0x045d push-cs NEAR
            slot.chg = 0; // 0x0466
            slot.armed = 0; // 0x046e
        }
    }

    /// `Gate45` (src2/app/NT025C.CPP 0x1160:0x047c fn8, 93 B; the ord43
    /// quad's OrdGate45 slot): g = +0x88; if g >= 0 (jge — signed) return;
    /// if g == 0x12 || gate == 0x12 → +0x88 = −2 (feffffff — the terminal
    /// gate id 18 sentinel); if +0x88 > gate (signed jle skip) → +0x88 =
    /// gate. NOTE: the g == 0x12 arm is dead under the early return (18 ≥
    /// 0) — the byte-identical C carries it; ported as carried.
    pub fn gate45(&mut self, gate_val: i32) {
        let g = self.gate88; // 0x04bc
        if g >= 0 {
            return; // 0x0497 jge
        }
        if g == 0x12 || gate_val == 0x12 {
            self.gate88 = -2; // 0x04af feffffff
        }
        if self.gate88 > gate_val {
            self.gate88 = gate_val; // 0x04cf
        }
    }

    /// `Sync45` (src2/app/NT025C.CPP 0x1160:0x0536 fn9, 115 B; frame 8;
    /// the ord43 quad's OrdSync45): key = [bp+0xa]; if Find5(+0x38, key)
    /// != −1 (the 66-form shl/shrd pack) return 1; else Add5(+0x38, key);
    /// return 0.
    pub fn sync45(&mut self, item: u32, host: &mut dyn PaneHost) -> u16 {
        let key = item; // 0x054c
        if host.find5(self.sync_h38, key) != -1 {
            return 1; // 0x0577
        }
        host.add5(self.sync_h38, key); // 0x059a add sp,8
        0 // 0x057c
    }

    /// `DispId45` (src2/app/NU05A9.CPP 0x1160:0x05a9 fn10, 578 B; frame
    /// 0x34): di == 3 → THREE Ord42Query calls (ids 3 / 0xf / 0x10) and
    /// the pinned max ladder — if r1|r2|r3 all zero: r = −1; else if q1 >
    /// q2: r = r1; else if q2 > q3: r = r2; else r = r3 (ties fall to r3
    /// — NOT a true max; the 66-cmp/jle signed law); other di → ONE
    /// query. Then bx = di − 2 (WORD wrap); bx > 0x11 (ja — unsigned) →
    /// Assert29(0x2c3a) and return; the 18-case cs-jump table routes onto
    /// the five rendered heads (0-4); item = Ord24Get(+8, si) INSIDE each
    /// case. The 13 further table words are DATA (BYTE LAW round 86: the
    /// 36-B table [0x07eb,0x080f) reads `06f5 074b 0720 07d4×8 0780 074b
    /// 074b 07d4 07d4 07aa` — 18 words, five distinct targets
    /// {0x06f5, 0x0720, 0x074b, 0x0780, 0x07aa} + 0x07d4 ×10 = the shared
    /// default arm; the next fn starts at 0x080f).
    pub fn disp_id(&mut self, a: u32, b: u32, c: u16, d: u16, host: &mut dyn PaneHost) {
        let si = c;
        let di = d;
        let r: i32;
        if di == 3 {
            // 0x05cb
            let q1 = host.ord42_query(self, a, b, si, 3); // 0x05ff
            let q2 = host.ord42_query(self, a, b, si, 0xf); // 0x0621
            let q3 = host.ord42_query(self, a, b, si, 0x10); // 0x0643
            if q1 != 0 || q2 != 0 || q3 != 0 {
                // 0x0650
                if q1 > q2 {
                    r = q1; // 0x066f
                } else if q2 > q3 {
                    r = q2; // 0x068b
                } else {
                    r = q3; // 0x069d
                }
            } else {
                r = -1; // 0x06b7
            }
        } else {
            r = host.ord42_query(self, a, b, si, di); // 0x06d5
        }
        self.r_bp6 = r; // [bp-6] — the C carries it to its epilogue
        let bx = di.wrapping_sub(2); // 0x06e2
        if bx > 0x11 {
            // 0x06e7 ja
            host.assert29(EH_CELL_2C3A); // 0x07d9 add sp,4
            return; // 0x07e2
        }
        match bx {
            0 => {
                let item = host.ord24_get(self.items_h8, si as i16 as i32); // 0x070b
                host.ord12_call(ORD12_0942, item); // 0x0716
            }
            1 => {
                let item = host.ord24_get(self.items_h8, si as i16 as i32); // 0x0736
                host.ord12_call(ORD12_09B8, item); // 0x0741
            }
            2 => {
                let item = host.ord24_get(self.items_h8, si as i16 as i32); // 0x0762
                host.ord35_call(ORD35_1536, item, self.pair48); // 0x0777 add sp,8
            }
            3 => {
                let item = host.ord24_get(self.items_h8, si as i16 as i32); // 0x0797
                host.ord12_call(ORD12_0B78, item); // 0x07a1
            }
            4 => {
                let item = host.ord24_get(self.items_h8, si as i16 as i32); // 0x07c1
                host.ord12_call(ORD12_091F, item); // 0x07cb
            }
            _ => {} // the 13 further case words route per the DATA table
        }
    }

    /// `Relink45` (src2/app/NU05A9.CPP 0x1160:0x080f fn11, 338 B; frame
    /// 0x18): pair = Find42(this, 0); loop si over +0xc: item =
    /// Ord24Get(+8, si); the FIVE slot calls per iteration (0x1536/15c4/
    /// 1646/16c8/174a — the five-refetch copy law); after the loop: if
    /// +0x30 != 0: Reload45(this, +0x30) (push-cs NEAR).
    pub fn relink(&mut self, host: &mut dyn PaneHost) {
        let pair = host.find42(self, 0); // 0x082c add sp,8
        let mut si: u16 = 0; // 0x0839
        while (si as i16 as i32) < self.count {
            // 0x0925 movsx/0f82
            let item = host.ord24_get(self.items_h8, si as i16 as i32);
            host.ord35_call(ORD35_1536, item, pair); // 0x0865
            host.ord35_call(ORD35_15C4, item, pair); // 0x0893
            host.ord35_call(ORD35_1646, item, pair); // 0x08c1
            host.ord35_call(ORD35_16C8, item, pair); // 0x08ef
            host.ord35_call(ORD35_174A, item, pair); // 0x091d
            si += 1;
        }
        if self.reload_src30 != 0 {
            // 0x093e
            let v = self.reload_src30;
            self.reload45(v); // 0x0953 e8 0b 00 (near fn12)
        }
    }

    /// `Reload45` (src2/app/NU05A9.CPP 0x1160:0x0961 fn12, 33 B):
    /// +0x28 = [bp+0xa] dword (0x0979). (The ord43 fn4 reload slot.)
    pub fn reload45(&mut self, val: u32) {
        self.reload28 = val;
    }
}

/// `Fwd94` (src2/app/NU05A9.CPP 0x1160:0x0982 fn13, 38 B) → Ord12x0a2e
/// (3 words).
pub fn fwd_94(host: &mut dyn PaneHost, a: u16, b: u16, c: u16) {
    host.ord12_fwd3(0x0a2e, a, b, c); // 0x099d add sp,6
}

/// `FwdAd1` (src2/app/NU05A9.CPP 0x1160:0x09a8 fn14, 38 B) → Ord12x0ad1.
pub fn fwd_ad1(host: &mut dyn PaneHost, a: u16, b: u16, c: u16) {
    host.ord12_fwd3(0x0ad1, a, b, c); // 0x09c3
}

/// `FwdB27` (src2/app/NU05A9.CPP 0x1160:0x09ce fn15, 41 B) → Ord12x0b27
/// (4 words — the Ord12Put slot).
pub fn fwd_b27(host: &mut dyn PaneHost, a: u16, b: u16, c: u16, d: u16) {
    host.ord12_fwd4(0x0b27, a, b, c, d); // 0x09ec add sp,8
}

/// `Fwd217` (src2/app/NU05A9.CPP 0x1160:0x09f7 fn16, 38 B) → Ord12x1217.
pub fn fwd_217(host: &mut dyn PaneHost, a: u16, b: u16, c: u16) {
    host.ord12_fwd3(0x1217, a, b, c); // 0x0a12
}

/// `FwdB5b` (src2/app/NU05A9.CPP 0x1160:0x0a1d fn17, 35 B) → Ord12x0b5b
/// (TWIN = ord27@0x1da8).
pub fn fwd_b5b(host: &mut dyn PaneHost, a: u16, b: u16) {
    host.ord12_fwd2(0x0b5b, a, b); // 0x0a35 add sp,4
}

/// `FwdB78` (src2/app/NU05A9.CPP 0x1160:0x0a40 fn18, 35 B) → Ord12x0b78
/// (TWIN = ord27@0x1da8).
pub fn fwd_b78(host: &mut dyn PaneHost, a: u16, b: u16) {
    host.ord12_fwd2(0x0b78, a, b); // 0x0a58
}

// ---------------------------------------------------------------------------
// band 0x1160 — THE CLIPBOARD PASTE (NX133D fn23)
// ---------------------------------------------------------------------------

/// CF_TEXT (the USER 139 fetch format; NX133D ARM B).
pub const CF_TEXT: u16 = 1;
/// the private clipboard format U142Fetch'd first (NX133D 0x13bb).
pub const FMT_3A19: u16 = 0x3a19;

impl TextPane {
    /// `ClipPaste45` (src2/app/NX133D.CPP 0x1160:0x133d fn23, 1486 B, 48
    /// fixups; EH cell 0x2c66): TrioReg55; the APIVTBL +0x294 clipboard
    /// open; Ord42Extents (r0/r1 saved — r0 parks in the epilogue);
    /// U137Open(U60()); di = U142Fetch(0x3a19).
    ///
    /// ARM A (di != 0): text = K18Lock(di); fresh = FarAlloc(0x10);
    /// TextListInit34(fresh, text); gInstCount −= 4 (THE −4 quirk,
    /// 0x1402/0x1496); K19Unlock; U137Open AGAIN (0x1423); fresh != 0 →
    /// ARM C.
    ///
    /// ARM B (di == 0): U137Open; si = U139Fetch(CF_TEXT); si == 0 →
    /// epilogue; size = K20Size(si); text = K18Lock(si); fresh;
    /// TextListInit34(fresh, 0); gInstCount −= 4; Grow34(fresh, size+1);
    /// THE CR-STRIP COPY LOOP (0x14df..0x1523 — per byte: skip 0x0a, keep
    /// everything else incl. CR); NUL-terminate; Ord34End1 (=
    /// [`TextList::sync_len`], the ord34:0x1668 reconciliation);
    /// K19Unlock; U138Close; Ord2Insert(+0x66, fresh->+8, −1, −1, 0, 0,
    /// 0); the fresh release ladder (EhRelease55 + itab(3)).
    ///
    /// ARM C (the per-line walk): lastIdx = 0; while l84->len > lastIdx:
    /// r = the 0x3c find [`TextList::find_char`] + the one-step ladder;
    /// q = the 0x3e find + ladder (q == −1 → r = −1); block 1 (r == −1 ||
    /// r > lastIdx): idx = r == −1 ? len : r; Extract34(lastIdx, idx);
    /// Ord33Build; Ord33Release(2); Ord10Show; Ord2Insert(−1, −1, 0, 0,
    /// 0); Delete1; lastIdx = idx; block 2 (r != −1): Extract34(r+1, q);
    /// Ord8Add; Ord33Release(2); lastIdx = q + 1. NOTE (render law): with
    /// fn38's single-position FindChar the ladders admit ONE step, so
    /// block 2 is unreachable through this path and ARM C inserts the
    /// whole remaining tail once — pinned by test. BYTE LAW round 86 (the
    /// [VERIFY] re-walk retires): 0x1638 = `cmp [bp−0x8c],−1; jne` (the
    /// outer r-snapshot guard); 0x16ac = the inner q-ladder's break; and
    /// 0x17d6's start arg = `mov eax,[bp−0x90]; inc eax` @0x17bf-0x17c7 —
    /// **r + 1**, NOT r2 + 1 ([bp−0x90] IS r — written @0x1468/0x1618,
    /// snapshotted to [bp−0x8c] @0x162f; r2 lives at [bp−0x94] set
    /// @0x16a0 — never read by the Extract34 push). The header's "q+1"
    /// prose named the same slot; the body render's "r2+1" was the
    /// mis-read — the port's render is corrected below.
    ///
    /// EPILOGUE: +0x60->+0x14 = 1 (the dirty byte); Ord42Extents x2
    /// (park74 = the OPENING r0; park78 = the second r1); Ord42Sync;
    /// Ord42Extents; the vt +0xc redraw; the APIVTBL +0x290 close; the
    /// Ord48Dtor x2 (flag 2) scope-end release of the two clipboard
    /// locals. HEAD: the two OList48 locals ([bp-0xe]/[bp-0x1a]) are
    /// constructed (ord48:0x09d2) before TrioReg55.
    pub fn clip_paste(&mut self, host: &mut dyn PaneHost, t: &mut Tally) {
        host.ord48_ctor(0xe); // [bp-0xe] objE — declaration order
        host.ord48_ctor(0x1a); // [bp-0x1a] objA
        host.trio_reg55(); // 0x1358 ord55:0x0000
        host.api_clip_open(); // 0x138f the slot-0x294 open
        let (r0, _r1) = host.ord42_extents(self); // 0x13a5 add sp,0xc
        let hw = host.u60_get_hwnd(); // 0x13ad
        host.u137_open(hw); // 0x13b3
        let di = host.u142_fetch(FMT_3A19); // 0x13bb
        if di != 0 {
            // ARM A (0x13c5..0x142b)
            let text = host.k18_lock(di); // 0x13c7 -> [-0x84]
            let fresh = TextList::init(None, Some(&text), t); // 0x13fb add sp,8
            t.0 -= 4; // 0x1402 — THE −4 quirk
            host.k19_unlock(di); // 0x141e
            let hw2 = host.u60_get_hwnd(); // 0x1423 the SECOND open
            host.u137_open(hw2);
            // 0x1427: fresh != 0 → ARM C (the C's null-alloc fall-through
            // into ARM B is unrepresentable here — Rust allocation is
            // infallible).
            self.paste_arm_c(fresh, host, t); // 0x15c3
            self.paste_epilog(r0, host);
            return;
        }
        // ARM B (0x1430..0x15c0)
        let hw3 = host.u60_get_hwnd(); // 0x1430/0x1437
        host.u137_open(hw3);
        let si = host.u139_fetch(CF_TEXT); // 0x143e
        if si == 0 {
            self.paste_epilog(r0, host); // 0x1446 → 0x15c0 epilogue
            return;
        }
        let size = host.k20_size(si); // 0x144c shl/shrd pack
        let text = host.k18_lock(si); // 0x1460 -> [-0x90]
        let fresh = TextList::init(None, None, t); // 0x148f add sp,8
        t.0 -= 4; // 0x1496 — THE −4 quirk
        let mut l7c = fresh; // 0x14aa
        l7c.grow(size.wrapping_add(1)); // 0x14c0 add sp,8
        // THE CR-STRIP COPY LOOP (0x14df..0x1523): per byte — skip 0x0a
        // ('\n'); store everything else (CR 0x0d KEPT — 16-bit CRLF text
        // becomes CR-broken lines); stop at size or the source NUL.
        {
            let mut i: usize = 0; // 0x14c7
            let mut wr: usize = 0; // 0x14d3 fresh->+8 write ptr
            while i < size as usize && i < text.len() && text[i] != 0 {
                let ch = text[i]; // 0x14e7
                if ch != 0x0a {
                    // 0x14eb
                    l7c.buf[wr] = ch; // 0x14ff
                    wr += 1; // 0x1502
                }
                i += 1; // 0x1506
            }
            l7c.buf[wr] = 0; // 0x1529 NUL
            let _ = wr + 1; // 0x152d wr++ (the C's dead increment)
        }
        l7c.sync_len(); // 0x1537 Ord34End1 (ord34:0x1668 = SyncLen)
        host.k19_unlock(si); // 0x1541
        host.u138_close(); // 0x1546
        host.ord2_insert(self.sel66, &l7c.buf, -1, -1, 0, 0, 0); // 0x1570 add sp,0x1c
        // the fresh release ladder (states 0x36/0x2e) 0x1577..0x15bd
        t.0 += host.eh_release55(&l7c, 0) as i32; // 0x158e add sp,6
        host.itab_rel0(&l7c, 3); // 0x15b3 add sp,6
        drop(l7c); // the tracked release (Rust Drop)
        self.paste_epilog(r0, host); // 0x15c0 → 0x185f
    }

    /// ARM C — the per-line walk (NX133D 0x15c3..0x185d), factored only to
    /// keep `clip_paste`'s arm ladder legible; the body is the C's walk
    /// verbatim (see the render-law note on [`TextPane::clip_paste`]).
    fn paste_arm_c(&mut self, l7c: TextList, host: &mut dyn PaneHost, t: &mut Tally) {
        let mut last_idx: i32 = 0; // 0x15cc [-0x88]
        loop {
            if !((l7c.len as i32) > last_idx) {
                break; // 0x1812 head
            }
            // 0x15d8 the 0x3c find + the one-step ladder
            let mut r = l7c.find_char(0x3c, last_idx); // 0x15e8 add sp,0xa
            loop {
                if r == -1 {
                    break; // the C's r2 [-0x94] stays uninitialized (round 86: nothing reads it — block 2 rides r+1)
                }
                let r2 = l7c.find_char(0x3c, r.wrapping_add(1)); // 0x160d
                if r.wrapping_add(1) == r2 {
                    break; // 0x1636
                }
                r = r2; // 0x162a
            }
            
            let q: i32 = if r == -1 {
                -1 // 0x16c9 [-0x94]
            } else {
                let mut qi = l7c.find_char(0x3e, r.wrapping_add(1)); // 0x165e
                loop {
                    if qi == -1 {
                        break;
                    }
                    let q2 = l7c.find_char(0x3e, qi.wrapping_add(1)); // 0x1683
                    if qi.wrapping_add(1) == q2 {
                        break; // 0x16ac
                    }
                    qi = q2; // 0x16a0
                }
                if qi == -1 {
                    r = -1; // 0x16be [-0x8c]
                }
                qi
            };
            if r == -1 || r > last_idx {
                // 0x16d2/0x16df block 1
                let idx1 = if r == -1 {
                    l7c.len as i32 // 0x16f4 l84->+4
                } else {
                    r
                };
                let mut l3a = host.line_extract_1d6a(&l7c, last_idx, idx1); // 0x1722 add sp,0x10
                let pair = host.ord33_build(&l3a); // 0x172f ord33:0x1c24
                host.ord33_release(&mut l3a, 2); // 0x1746 add sp,6
                host.ord10_show(&pair); // 0x1756 add sp,4
                host.ord2_insert(self.sel66, &pair, -1, -1, 0, 0, 0); // 0x1780 add sp,0x1c
                drop(pair); // 0x1790 Delete1(pair)
                last_idx = idx1; // 0x1797 [-0x88]
            }
            if r == -1 {
                continue; // 0x1804 head
            }
            // block 2 (0x17b5..0x17f8) — unreachable as rendered (see the
            // clip_paste header note); ported verbatim.
            let mut l4e = host.line_extract_1d6a(&l7c, r.wrapping_add(1), q); // 0x17d6 (BYTE LAW round 86: `mov eax,[bp-0x90]; inc eax` = r+1, not r2+1)
            host.ord8_add(self.sel66, &l4e); // 0x17e2 add sp,8
            host.ord33_release(&mut l4e, 2); // 0x17f1 add sp,6
            last_idx = q.wrapping_add(1); // 0x17f8
        }
        // the l84 release ladder (states 0x56/0x4e) 0x1816..0x1858
        t.0 += host.eh_release55(&l7c, 0) as i32; // 0x182d add sp,6
        host.itab_rel0(&l7c, 3); // 0x1852 add sp,6
        drop(l7c);
    }

    /// the epilogue (NX133D 0x185f..0x190a): dirty byte; Ord42Extents;
    /// park74 = the OPENING r0; park78 = the second r1; Ord42Sync;
    /// Ord42Extents; vt redraw; clipboard close.
    fn paste_epilog(&mut self, r0_first: i32, host: &mut dyn PaneHost) {
        host.sub_set_dirty14(self.sub60); // 0x1866 the dirty byte
        let (_e16, e12) = host.ord42_extents(self); // 0x187c add sp,0xc
        let park74 = r0_first; // 0x1883 [-0x74]
        let park78 = e12; // 0x188b [-0x78]
        host.ord42_sync(self); // 0x189a add sp,4
        let (e16, e12) = host.ord42_extents(self); // 0x18b2
        host.vt_redraw(self, e16, e12); // 0x18cd add sp,0xc
        host.api_clip_close(); // 0x18d8 the slot-0x290 close
        // the OList48 scope-end release (NX133D epilog: Ord48Dtor x2,
        // flag 2) — reverse construction order [INFERENCE].
        host.ord48_dtor(0x1a, 2); // ~objA
        host.ord48_dtor(0xe, 2); // ~objE
        let _ = (park74, park78); // the EH park slots (dead in the C too)
    }
}
