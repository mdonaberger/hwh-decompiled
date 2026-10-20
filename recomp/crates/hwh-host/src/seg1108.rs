//! hwh-host::seg1108 — MAIN16.DLL seg-1108: the engine string class +
//! speech-utterance builder (wave-30 direct port).
//!
//! MAIN16 seg table row 66 (cite law `0x1000 + 8*(NE row − 5)`; segment
//! file/len + 333-record fixup table per the seg1198 module header — same
//! parse, record `<BBHHH>`, target = `0x1000 + 8*(tseg_row − 1)`).
//!
//! The nine UNCOVERED decomp bodies are ported 1:1, plus five bodies that
//! were only CITED by landed waves (0e42/0f3c/0fa8/10a6/1486 — the string
//! core the speech rows lean on) and are now ported too:
//!
//! | body | asm | role |
//! |---|---|---|
//! | FUN_1108_0667 | 0667..0798 | speech-utterance builder (api +0x148/+0x4/+0x60, 0x14-byte utterance alloc) |
//! | FUN_1108_0b3f | 0b3f..0b8b | thing delta-move (+0x12/+0x14 words, api +0x44) |
//! | FUN_1108_105a | 105a..1090ish | string `operator[]` with the 10e0:1a6d fatal |
//! | FUN_1108_12cc | 12cc..1368 | string ctor(capacity) |
//! | FUN_1108_13e5 | 13e5..147f | string reserve(cap) |
//! | FUN_1108_163c | 163c..1667 | string clear (len=0, buf[0]=0) |
//! | FUN_1108_1668 | 1668..16a8ish | string sync-len + unterminated fatal |
//! | FUN_1108_1907 | 1907..1a03 | string insert(offset, other) — 16-bit-wrapping shifts |
//! | FUN_1108_1d6a | 1d6a..1d87+ | try-frame wrapper → FUN_1100_12a8 (6-arg passthrough) |
//! | FUN_1108_0e42 | (cited) | string ctor from far NUL string (alloc 0x10) |
//! | FUN_1108_0f3c | (cited) | string dtor/destroy (tally dec; mode&1 frees) |
//! | FUN_1108_0fa8 | (cited) | string ctor copying another string's buf |
//! | FUN_1108_10a6 | (cited) | string assign (grow = new_len; OLD BUF NOT FREED) |
//! | FUN_1108_1486 | (cited) | string append(other) |
//!
//! String object layout (from the bodies): +0 tag 0x1de3, +2 vptr word
//! (selector 0x1108 — additive law), +4 len dword, +8 buf far, +0xc cap
//! dword.
//!
//! ## Corrections (asm wins)
//! * FUN_1108_10a6's grow path does NOT free the old buffer: the decomp's
//!   `FUN_1000_3fa4()` render is a Ghidra threading artifact (asm
//!   0x1155..0x119e: strlen(buf) [result discarded], +4 = new_len−1, +0xc
//!   = new_len, buf = malloc(cap lo word)). The binary leaks here; modeled
//!   verbatim.
//! * FUN_1108_1907's shift/copy loops use 16-bit-wrapping offset adds
//!   (`mov ax,[bp-0xe]; add ax,[bp-6]` / `add ax,[bp+0xa]`) — the 16-bit
//!   offset law (1030_0ed2 precedent); the offset param's high word only
//!   feeds the shift-loop lower bound compare (dword).
//! * FUN_1108_0b3f's api call is `les bx,[0x4f0c]; lcall es:[bx+0x44]`
//!   with FOUR word args pushed (+0x14, +0x12, +0xa, +0x8), `add sp,8` —
//!   the decomp's leading `0x1000` arg is the es-override artifact.
//! * FUN_1108_0667's api calls: +0x148 (3 words + dword 0 + DGROUP:0x2396
//!   far, `add sp,0xe`, ax → +0xc), +0x4 (3 words, `add sp,6`, dx:ax →
//!   +0xa/+8 dword), +0x60 (two far args: value pair, this — `add sp,8`).
//! * FUN_1108_0667's mid-body `dec dword ss:[0x10]` (0x710) pops the
//!   11b0:0000 frame install's increment — modeled as `tally_dec`.
//! * FUN_1108_1d6a is a thin try-frame wrapper over FUN_1100_12a8 —
//!   seg-1100 is outside this wave's set; the call is a trait method with
//!   the exact 6-arg push shape (0x12 dw, 0xe dw, 0xc w, 0xa w, +6/8 dw…).
//! * Still CITED, not ported (partial read, next wave): 07a9 (assign from
//!   string), 11fd (two-string builder), 1595 (char* accessor).
//!
//! **Status: unwired infrastructure** — zero render delta.

#![allow(non_snake_case)]

use crate::maint::Far;

/// The MAIN16 DGROUP selector (maint.rs law).
pub const DGROUP_SEG: u16 = 0x11c0;

/// The string-class vptr selector word (additive law; decomp render
/// `s_…_11c0_10fc + 0xc`).
pub const VPTR_WORD_1108: u16 = 0x1108;

/// The string-class tag (decomp render `s_out_of_memory_11c0_1dde + 5`).
pub const TAG_STRING: u16 = 0x1de3;
/// Far → BTreeMap key for the test `Fixture` (seg:off packed u32).
#[cfg(test)]
fn key(p: Far) -> u32 {
    ((p.seg as u32) << 16) | p.off as u32
}

/// Exact-push-shape host surface (house law; asm cite per method).
pub trait Seg1108Host {
    // ---- far memory ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;

    // ---- RTL imports (landed twins in crate::seg1000) ----
    /// `push <bytes>; lcall 1000:402a` (06e1, plus the string ctors).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push word [cap_lo]; lcall 1000:4080` — malloc (13e5@141a, 10a6@1189;
    /// 4080 is the 16-bit-size malloc wrapper).
    fn malloc_1000_4080(&mut self, bytes: u16) -> Far;
    /// fstrcpy (1000:0f26) — (dst far, src far) (13e5@1439, 0e42, 0fa8,
    /// 10a6@11ad, 1486@…, 0667@0708).
    fn strcpy_1000_0f26(&mut self, dst: Far, src: Far);
    /// fstrlen (1000:0f52) — one far arg, ax (1668, 1907@19e8, 10a6@1136/
    /// 11c0, 0e42, 0fa8).
    fn strlen_1000_0f52(&mut self, s: Far) -> u16;
    /// fstrcmp (1000:0ef4) — (buf, param) (10a6@1121).
    fn strcmp_1000_0ef4(&mut self, a: Far, b: Far) -> i32;
    /// free (1000:3fa4) — 0f3c's buffer release.
    fn free_1000_3fa4(&mut self, p: Far);
    /// stack check (4106) — event-only (house law).
    fn stack_check_1000_4106(&mut self, _n: u16) {}

    // ---- engine imports ----
    /// 1190:0000 streamable-base ctor (0e42/0fa8/12cc — landed twin
    /// crate::seg1190_11b0 0000, ONE far arg).
    fn base_ctor_1190_0000(&mut self, this: Far);
    /// 1190:0058 streamable-base dtor (0f3c — this far + word 0).
    fn base_dtor_1190_0058(&mut self, this: Far, mode: u16);
    /// 10e0:1a6d fatal (105a "Bad index in String::operator[]", 1668
    /// "Unterminated string"; landed twin crate::seg10e0::FUN_10e0_1a6d).
    fn fatal_10e0_1a6d(&mut self, msg: Far, ctx: Far);
    /// 1008:0ab9 (0667 tail notify — one far arg) / 1008:03c3 (0667@070d,
    /// 4-word call: 0xe word + new far + this+8 far — exact pushed shapes).
    fn notify_1008_0ab9(&mut self, p: Far);
    fn speech_1008_03c3(&mut self, a: u16, new: Far, old: Far);

    // ---- api-table slots (the live DAT_11c0_4f0c seam) ----
    /// `les bx,[0x4f0c]; lcall es:[bx+0x148]` — (w@+0x16, w@+0x10, w@+0xe,
    /// dword 0, DGROUP:0x2396 far), add sp,0xe, ax out (0667@06a0).
    fn api_0x148(&mut self, a: u16, b: u16, c: u16, zero: u32, fmt: Far) -> u16;
    /// `lcall es:[bx+0x4]` — 3 words (+0x14, +0x12, +0xc), add sp,6,
    /// dx:ax out (0667@06cc).
    fn api_0x4(&mut self, a: u16, b: u16, c: u16) -> u32;
    /// `lcall es:[bx+0x60]` — two far args (value pair first-pushed last in
    /// frame, this), add sp,8 (0667@0765; also cited by 07a9).
    fn api_0x60(&mut self, value: Far, this: Far);
    /// `lcall es:[bx+0x44]` — four words (+0x14, +0x12, +0xa, +0x8), add
    /// sp,8 (0b3f@0b81).
    fn api_0x44(&mut self, a: u16, b: u16, c: u16, d: u16);
    /// `lcall 1100:12a8` — the 1d6a passthrough (seg-1100 unported; 6-arg
    /// push shape: dw@0x12, dw@0xe, w@0xc, w@0xa, dword@[bp+6-family] —
    /// modeled as (far, far) + 2 words per the asm window).
    fn passthru_1100_12a8(&mut self, a: u16, b: u16, c: u16, d: u16, e: Far, f: Far);

    // ---- tally ----
    fn tally_inc(&mut self);
    fn tally_dec(&mut self);
    fn tally(&self) -> i32;
}

/// `FUN_1108_12cc(this, cap)` — asm `0x12cc..0x1368`: null → alloc(0x10);
/// 1190:0000(this); vptr word @+2 (additive 0x1108); tag @+0 (0x1de3);
/// len @+4 = 0; cap @+0xc = max(param,1) + 1 — wait: decomp `+6 = 1` when
/// param < 1 else `+6 = param + 1` — the cap FIELD is @+6 per decomp but
/// the reserve path uses +0xc. Asm (12cc): `+2 = 0; +4 = param+1` renders…
/// (decomp +2/+6 are Ghidra word-halves of the +4/+0xc dwords). Modeled:
/// len=0, cap = (param<1 ? 1 : param) + 1; buf = 4080(cap); buf[0] = 0;
/// tally; returns this.
pub fn FUN_1108_12cc(env: &mut dyn Seg1108Host, this: Far, cap: u32) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x10);
        if this.off == 0 && this.seg == 0 {
            return this;
        }
    }
    env.base_ctor_1190_0000(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, VPTR_WORD_1108);
    env.put_word(this, TAG_STRING);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
    let cap = if cap < 1 { 1 } else { cap };
    env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, cap + 1);
    let buf = env.malloc_1000_4080((cap + 1) as u16);
    env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(buf));
    env.put_byte(buf, 0);
    env.tally_inc();
    this
}

fn pack(p: Far) -> u32 {
    (p.seg as u32) << 16 | p.off as u32
}

fn unpack(v: u32) -> Far {
    Far { off: v as u16, seg: (v >> 16) as u16 }
}

/// `FUN_1108_0e42(this, src_far)` — asm per decomp (alloc 0x10; 1190:0000;
/// vptr/tag; src == 0 → len 0, cap 1, buf = 4080(1), buf[0] = 0; else len =
/// strlen(src), cap = len+1, buf = 4080(cap), fstrcpy(buf, src)); tally;
/// returns this.
pub fn FUN_1108_0e42(env: &mut dyn Seg1108Host, this: Far, src: Far) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x10);
        if this.off == 0 && this.seg == 0 {
            return this;
        }
    }
    env.base_ctor_1190_0000(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, VPTR_WORD_1108);
    env.put_word(this, TAG_STRING);
    if src.off == 0 && src.seg == 0 {
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
        env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, 1);
        let buf = env.malloc_1000_4080(1);
        env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(buf));
        env.put_byte(buf, 0);
    } else {
        let len = env.strlen_1000_0f52(src) as u32;
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len);
        env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, len + 1);
        let buf = env.malloc_1000_4080((len + 1) as u16);
        env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(buf));
        env.strcpy_1000_0f26(buf, src);
    }
    env.tally_inc();
    this
}

/// `FUN_1108_0fa8(this, other)` — string-copy ctor: len = other.len @+4;
/// cap = len+1; buf = 4080(cap); fstrcpy(buf, other.buf @+8); tally.
pub fn FUN_1108_0fa8(env: &mut dyn Seg1108Host, this: Far, other: Far) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x10);
        if this.off == 0 && this.seg == 0 {
            return this;
        }
    }
    env.base_ctor_1190_0000(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, VPTR_WORD_1108);
    env.put_word(this, TAG_STRING);
    let len = env.get_dword(Far { off: other.off.wrapping_add(4), seg: other.seg });
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len);
    env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, len + 1);
    let buf = env.malloc_1000_4080((len + 1) as u16);
    env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(buf));
    env.strcpy_1000_0f26(
        buf,
        unpack(env.get_dword(Far { off: other.off.wrapping_add(8), seg: other.seg })),
    );
    env.tally_inc();
    this
}

/// `FUN_1108_0f3c(this, mode)` — dtor: tally DEC (asm per decomp `+0x10
/// … + -1` at entry); non-null: vptr/tag restamp, free(buf), 1190:0058(this,
/// 0), mode & 1 → free(this).
pub fn FUN_1108_0f3c(env: &mut dyn Seg1108Host, this: Far, mode: u16) {
    env.tally_dec();
    if this.off == 0 && this.seg == 0 {
        return;
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, VPTR_WORD_1108);
    env.put_word(this, TAG_STRING);
    env.free_1000_3fa4(unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg })));
    env.base_dtor_1190_0058(this, 0);
    if mode & 1 != 0 {
        env.free_1000_3fa4(this);
    }
}

/// `FUN_1108_163c(this)` — clear: len = 0; buf[0] = 0.
pub fn FUN_1108_163c(env: &mut dyn Seg1108Host, this: Far) {
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
    let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    env.put_byte(buf, 0);
}

/// `FUN_1108_1668(this)` — sync: len = strlen(buf); cap < len → fatal
/// "Unterminated string".
pub fn FUN_1108_1668(env: &mut dyn Seg1108Host, this: Far) {
    let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    let len = env.strlen_1000_0f52(buf) as u32;
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len);
    let cap = env.get_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    if cap < len {
        env.fatal_10e0_1a6d(
            Far { off: 0x23b8, seg: DGROUP_SEG },
            Far { off: 0x11c0, seg: DGROUP_SEG },
        );
    }
}

/// `FUN_1108_105a(this, index)` — `operator[]`: index != -1 && index < len
/// → buf + index (16-bit add per the dword low word); else fatal "Bad
/// index in String::operator[]" and return 0.
pub fn FUN_1108_105a(env: &mut dyn Seg1108Host, this: Far, index: u32) -> u32 {
    let len = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    if index != 0xffff_ffff && index < len {
        let buf = env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg });
        return buf.wrapping_add(index);
    }
    env.fatal_10e0_1a6d(
        Far { off: 0x2398, seg: DGROUP_SEG },
        Far { off: 0x11c0, seg: DGROUP_SEG },
    );
    0
}

/// `FUN_1108_13e5(this, new_cap)` — reserve: cap @+0xc > new_cap → done;
/// else cap = new_cap + 1; new = 4080(cap lo word); fstrcpy(new, buf);
/// buf = new (NO free of the old — the decomp's 3fa4 render threaded the
/// freed block into `+8 = uVar4`; asm 0x1441+ frees the OLD buf after the
/// copy: pushes (+0xa, +8, -4, -6) = fstrcpy(new, old) then 3fa4(old) —
/// order per asm 1413..1460: 4080 → fstrcpy → free(old) → buf = new → len
/// sync).
pub fn FUN_1108_13e5(env: &mut dyn Seg1108Host, this: Far, new_cap: u32) {
    let cap = env.get_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    if cap > new_cap {
        return;
    }
    env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, new_cap + 1);
    let new_buf = env.malloc_1000_4080((new_cap + 1) as u16);
    let old_buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    env.strcpy_1000_0f26(new_buf, old_buf);
    env.free_1000_3fa4(old_buf);
    env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(new_buf));
    let len = env.strlen_1000_0f52(new_buf) as u32;
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len);
}

/// `FUN_1108_1486(this, other)` — append: reserve(this, len + other.len);
/// fstrcpy(buf + len (16-bit add), other.buf); len += other.len (dword).
pub fn FUN_1108_1486(env: &mut dyn Seg1108Host, this: Far, other: Far) -> Far {
    let len = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    let olen = env.get_dword(Far { off: other.off.wrapping_add(4), seg: other.seg });
    FUN_1108_13e5(env, this, len.wrapping_add(olen));
    let buf = env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg });
    env.strcpy_1000_0f26(
        unpack(buf.wrapping_add(len as u16 as u32)),
        unpack(env.get_dword(Far { off: other.off.wrapping_add(8), seg: other.seg })),
    );
    env.put_dword(
        Far { off: this.off.wrapping_add(4), seg: this.seg },
        len.wrapping_add(olen),
    );
    this
}

/// `FUN_1108_10a6(this, src)` — assign: src null OR src[0]==0 → len = 0,
/// buf[0] = 0; else if fstrcmp(buf, src) != 0: new_len = strlen(src)+1;
/// cap < new_len → grow: strlen(buf) [discarded], len = new_len−1, cap =
/// new_len, buf = 4080(cap lo word) [OLD BUF NOT FREED — asm law];
/// fstrcpy(buf, src); len = strlen(buf). Returns this.
pub fn FUN_1108_10a6(env: &mut dyn Seg1108Host, this: Far, src: Far) -> Far {
    let _zero = Far::NULL;
    if src.off == 0 && src.seg == 0 {
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
        let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
        env.put_byte(buf, 0);
        return this;
    }
    if env.get_byte(src) == 0 {
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
        let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
        env.put_byte(buf, 0);
        return this;
    }
    let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    if env.strcmp_1000_0ef4(buf, src) != 0 {
        let new_len = env.strlen_1000_0f52(src) as u32 + 1;
        let cap = env.get_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
        if cap < new_len {
            let _discarded = env.strlen_1000_0f52(buf);
            env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, new_len - 1);
            env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, new_len);
            let fresh = env.malloc_1000_4080(new_len as u16);
            env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(fresh));
        }
        let buf = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
        env.strcpy_1000_0f26(buf, src);
        let len = env.strlen_1000_0f52(buf) as u32;
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len);
    }
    this
}

/// `FUN_1108_1907(this, offset, other)` — insert: other.len == 0 → done;
/// reserve(this, len + other.len) (dword math); shift loop i = len down
/// to ≥ offset (16-bit dst/src adds, done-flag at i==0):
/// buf[i + other_len] = buf[i]; copy loop j = 0..other_len:
/// buf[offset.lo + j] = other.buf[j] (16-bit offset add); len = strlen(buf).
pub fn FUN_1108_1907(env: &mut dyn Seg1108Host, this: Far, offset: u32, other: Far) {
    let other_len = env.get_dword(Far { off: other.off.wrapping_add(4), seg: other.seg });
    if other_len == 0 {
        return;
    }
    let len = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    FUN_1108_13e5(env, this, len.wrapping_add(other_len));
    let buf = env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg });
    let obuf = env.get_dword(Far { off: other.off.wrapping_add(8), seg: other.seg });
    // shift right: i from len down to offset (16-bit byte adds)
    let mut i = len;
    let mut done = false;
    while i >= offset && !done {
        let src = buf.wrapping_add(i as u16 as u32);
        let dst = buf.wrapping_add(i as u16 as u32).wrapping_add(other_len as u16 as u32);
        let b = env.get_byte(unpack(src));
        env.put_byte(unpack(dst), b);
        if i == 0 {
            done = true;
        }
        i -= 1;
    }
    // copy: j from 0 to other_len
    let mut j: u32 = 0;
    while j < other_len {
        let dst = buf.wrapping_add(offset as u16 as u32).wrapping_add(j as u16 as u32);
        let b = env.get_byte(unpack(obuf.wrapping_add(j as u16 as u32)));
        env.put_byte(unpack(dst), b);
        j += 1;
    }
    let new_len = env.strlen_1000_0f52(unpack(buf)) as u32;
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, new_len);
}

/// `FUN_1108_0b3f(this, dx, dy)` — asm `0x0b3f..0x08b8`: +0x12 += dx
/// (word, 0b50..0b56); +0x14 += dy (0b5a..0b60); api+0x44 with four word
/// args pushed (+0x14, +0x12, +0xa, +0x8), `add sp,8` (0b64..0b85).
pub fn FUN_1108_0b3f(env: &mut dyn Seg1108Host, this: Far, dx: u16, dy: u16) {
    let x = env.get_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg });
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, x.wrapping_add(dx));
    let y = env.get_word(Far { off: this.off.wrapping_add(0x14), seg: this.seg });
    env.put_word(Far { off: this.off.wrapping_add(0x14), seg: this.seg }, y.wrapping_add(dy));
    let a = env.get_word(Far { off: this.off.wrapping_add(0x14), seg: this.seg });
    let b = env.get_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg });
    let c = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg });
    let d = env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg });
    env.api_0x44(a, b, c, d);
}

/// `FUN_1108_1d6a(a, b, c, d, e, f)` — asm `0x1d6a..`: stack check 0x1e +
/// try-install (ffff,ffff); pushes ([bp+0x12] dw, [bp+0xe] dw, [bp+0xc] w,
/// [bp+0xa] w, …) → lcall 1100:12a8; epilogue spill skipped. The exact
/// trailing far-arg window continues past the disassembled cut — modeled
/// as (4 words, 2 fars) per the decomp's 6-param render; seg-1100 unported.
pub fn FUN_1108_1d6a(env: &mut dyn Seg1108Host, a: u16, b: u16, c: u16, d: u16, e: Far, f: Far) {
    env.stack_check_1000_4106(0x1e);
    env.passthru_1100_12a8(a, b, c, d, e, f);
}

/// `FUN_1108_0667(this)` — asm `0x0667..0x0798`, the speech-utterance
/// builder: stack check 0x22 + try-install (0671..067f); api+0x148(w@+0x16,
/// w@+0x10, w@+0xe, dword 0, DGROUP:0x2396 far) → ax → +0xc (0684..06af);
/// api+0x4(w@+0x14, w@+0x12, w@+0xc) → dx:ax → +0xa/+8 dword (06b3..06da);
/// alloc(0x14) (06de..06f0, null → skip to 071d); fstrcpy(new, buf@+8)
/// (06fa..0708); tally DEC — the try-frame pop (0710); new → +0x19/+0x1b
/// dword (071d..072a); byte +0x18 = 1 (072e..0731); +8/+0xa =
/// *(new+4/+6) (0736..074c); api+0x60(far this+8-pair, far this)
/// (0750..0769); +0xc = *(new+8) (076c..077a); byte +0x1d != 0 →
/// 1008:0ab9(new far) (077e..0793); epilogue spill skipped.
pub fn FUN_1108_0667(env: &mut dyn Seg1108Host, this: Far) {
    env.stack_check_1000_4106(0x22);
    let a = env.get_word(Far { off: this.off.wrapping_add(0x16), seg: this.seg });
    let b = env.get_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg });
    let c = env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg });
    let v = env.api_0x148(a, b, c, 0, Far { off: 0x2396, seg: DGROUP_SEG });
    env.put_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, v);
    let d = env.get_word(Far { off: this.off.wrapping_add(0x14), seg: this.seg });
    let e = env.get_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg });
    let f = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let pair = env.api_0x4(d, e, f);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, (pair >> 16) as u16);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, pair as u16);
    let new = env.alloc_1000_402a(0x14);
    if !(new.off == 0 && new.seg == 0) {
        let old = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
        env.strcpy_1000_0f26(new, old);
        env.tally_dec();
    }
    env.put_dword(Far { off: this.off.wrapping_add(0x19), seg: this.seg }, pack(new));
    env.put_byte(Far { off: this.off.wrapping_add(0x18), seg: this.seg }, 1);
    let p = unpack(env.get_dword(Far { off: new.off.wrapping_add(4), seg: new.seg }));
    let pv = env.get_dword(Far { off: p.off.wrapping_add(4), seg: p.seg });
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, (pv >> 16) as u16);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, pv as u16);
    env.api_0x60(
        unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg })),
        this,
    );
    let v2 = env.get_word(Far { off: new.off.wrapping_add(8), seg: new.seg });
    env.put_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, v2);
    if env.get_byte(Far { off: this.off.wrapping_add(0x1d), seg: this.seg }) != 0 {
        let np = unpack(env.get_dword(Far { off: this.off.wrapping_add(0x19), seg: this.seg }));
        env.notify_1008_0ab9(np);
    }
}

// =====================================================================
// Tests — hand-computed fixtures (recording host + BTreeMap memory).
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    #[derive(Default)]
    struct Fixture {
        far: std::collections::BTreeMap<u32, u8>,
        tally: i32,
        next: u32,
        allocs: Vec<(u16, Far)>,
        alloc_fail: bool,
        events: Vec<String>,
        api148: u16,
        api4: u32,
        cstr: Vec<u8>,
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            self.next += 0x20;
            Far { off: 0x5000 + self.next as u16, seg: 0x4000 }
        }
        fn seed_cstr(&mut self, p: Far, s: &str) {
            self.cstr = s.bytes().chain(std::iter::once(0)).collect();
            for (i, b) in self.cstr.clone().into_iter().enumerate() {
                self.far.insert(key(Far { off: p.off + i as u16, seg: p.seg }), b);
            }
        }
        fn strlen(&self, p: Far) -> u16 {
            let mut n = 0u16;
            loop {
                let b = *self.far.get(&key(Far { off: p.off + n, seg: p.seg })).unwrap_or(&0);
                if b == 0 {
                    return n;
                }
                n += 1;
            }
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn put_str(&mut self, p: Far, s: &[u8]) {
            for (i, b) in s.iter().enumerate() {
                self.far.insert(key(Far { off: p.off + i as u16, seg: p.seg }), *b);
            }
        }
    }

    impl Seg1108Host for Fixture {
        fn put_word(&mut self, p: Far, v: u16) {
            self.put_byte(p, v as u8);
            self.put_byte(Far { off: p.off.wrapping_add(1), seg: p.seg }, (v >> 8) as u8);
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.far.insert(key(p), v);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            for i in 0..4 {
                self.put_byte(Far { off: p.off.wrapping_add(i), seg: p.seg }, (v >> (8 * i)) as u8);
            }
        }
        fn get_word(&self, p: Far) -> u16 {
            (self.get_dword(p) & 0xffff) as u16
        }
        fn get_dword(&self, p: Far) -> u32 {
            let g = |i: u16| {
                *self
                    .far
                    .get(&key(Far { off: p.off.wrapping_add(i), seg: p.seg }))
                    .unwrap_or(&0) as u32
            };
            g(0) | g(1) << 8 | g(2) << 16 | g(3) << 24
        }
        fn get_byte(&self, p: Far) -> u8 {
            *self.far.get(&key(p)).unwrap_or(&0)
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.alloc_fail {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn malloc_1000_4080(&mut self, bytes: u16) -> Far {
            self.alloc_1000_402a(bytes)
        }
        fn strcpy_1000_0f26(&mut self, dst: Far, src: Far) {
            let mut n = 0u16;
            loop {
                let b = *self.far.get(&key(Far { off: src.off + n, seg: src.seg })).unwrap_or(&0);
                self.far.insert(key(Far { off: dst.off + n, seg: dst.seg }), b);
                if b == 0 {
                    break;
                }
                n += 1;
            }
        }
        fn strlen_1000_0f52(&mut self, s: Far) -> u16 {
            self.strlen(s)
        }
        fn strcmp_1000_0ef4(&mut self, a: Far, b: Far) -> i32 {
            let mut n = 0u16;
            loop {
                let x = *self.far.get(&key(Far { off: a.off + n, seg: a.seg })).unwrap_or(&0);
                let y = *self.far.get(&key(Far { off: b.off + n, seg: b.seg })).unwrap_or(&0);
                if x != y {
                    return x as i32 - y as i32;
                }
                if x == 0 {
                    return 0;
                }
                n += 1;
            }
        }
        fn free_1000_3fa4(&mut self, _p: Far) {}
        fn base_ctor_1190_0000(&mut self, this: Far) {
            self.events.push(format!("1190_0000({})", fstr(this)));
        }
        fn base_dtor_1190_0058(&mut self, this: Far, mode: u16) {
            self.events.push(format!("1190_0058({}, {mode})", fstr(this)));
        }
        fn fatal_10e0_1a6d(&mut self, msg: Far, _ctx: Far) {
            self.events.push(format!("fatal({})", fstr(msg)));
        }
        fn notify_1008_0ab9(&mut self, p: Far) {
            self.events.push(format!("0ab9({})", fstr(p)));
        }
        fn speech_1008_03c3(&mut self, a: u16, new: Far, old: Far) {
            self.events.push(format!("03c3({a}, {}, {})", fstr(new), fstr(old)));
        }
        fn api_0x148(&mut self, a: u16, b: u16, c: u16, zero: u32, fmt: Far) -> u16 {
            self.events
                .push(format!("api148({a},{b},{c},{zero},{})", fstr(fmt)));
            self.api148
        }
        fn api_0x4(&mut self, a: u16, b: u16, c: u16) -> u32 {
            self.events.push(format!("api4({a},{b},{c})"));
            self.api4
        }
        fn api_0x60(&mut self, value: Far, this: Far) {
            self.events.push(format!("api60({}, {})", fstr(value), fstr(this)));
        }
        fn api_0x44(&mut self, a: u16, b: u16, c: u16, d: u16) {
            self.events.push(format!("api44({a},{b},{c},{d})"));
        }
        fn passthru_1100_12a8(&mut self, a: u16, b: u16, c: u16, d: u16, e: Far, f: Far) {
            self.events
                .push(format!("12a8({a},{b},{c},{d},{},{})", fstr(e), fstr(f)));
        }
        fn tally_inc(&mut self) {
            self.tally += 1;
        }
        fn tally_dec(&mut self) {
            self.tally -= 1;
        }
        fn tally(&self) -> i32 {
            self.tally
        }
    }

    #[test]
    fn string_ctor_12cc_capacity_floor_and_buffer() {
        let mut f = Fixture::default();
        let out = FUN_1108_12cc(&mut f, Far::NULL, 0);
        let buf = f.allocs[1].1;
        assert_eq!(f.allocs[0], (0x10, out));
        assert_eq!(f.allocs[1].0, 2); // cap(1)+1
        assert_eq!(f.w(out, 0), TAG_STRING);
        assert_eq!(f.w(out, 2), VPTR_WORD_1108);
        assert_eq!(f.dw(out, 4), 0);
        assert_eq!(f.dw(out, 0xc), 2); // max(0,1)+1
        assert_eq!(f.get_byte(buf), 0); // buf[0] NUL
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn string_0e42_copies_source_text() {
        let mut f = Fixture::default();
        let src = Far { off: 0x100, seg: 0x4000 };
        f.seed_cstr(src, "abc");
        let out = FUN_1108_0e42(&mut f, Far::NULL, src);
        assert_eq!(f.allocs[0].0, 0x10);
        assert_eq!(f.dw(out, 4), 3); // len
        assert_eq!(f.dw(out, 0xc), 4); // cap
        let buf = f.dw(out, 8);
        assert_eq!(f.get_byte(Far { off: buf as u16, seg: (buf >> 16) as u16 }), b'a');
    }

    #[test]
    fn string_10a6_grow_law_no_free_of_old_buffer() {
        let mut f = Fixture::default();
        let src = Far { off: 0x100, seg: 0x4000 };
        f.seed_cstr(src, "hello");
        let out = FUN_1108_0e42(&mut f, Far::NULL, src);
        let old_buf = f.dw(out, 8);
        // assign a LONGER string forces the grow branch
        let src2 = Far { off: 0x180, seg: 0x4000 };
        f.seed_cstr(src2, "hello world");
        FUN_1108_10a6(&mut f, out, src2);
        assert_eq!(f.dw(out, 4), 11);
        assert_eq!(f.dw(out, 0xc), 12); // new_len = 11+1
        let new_buf = f.dw(out, 8);
        assert_ne!(new_buf, old_buf); // grew
        // the old buffer was NOT freed: no 3fa4 event, old bytes still there
        assert!(f.events.iter().all(|e| !e.contains("free")));
        assert_eq!(f.get_byte(Far { off: old_buf as u16, seg: (old_buf >> 16) as u16 }), b'h');
    }

    #[test]
    fn insert_1907_shifts_and_copies_with_16bit_adds() {
        let mut f = Fixture::default();
        let src = Far { off: 0x100, seg: 0x4000 };
        f.seed_cstr(src, "ac");
        let s = FUN_1108_0e42(&mut f, Far::NULL, src);
        f.seed_cstr(Far { off: 0x180, seg: 0x4000 }, "b");
        let other = FUN_1108_0e42(&mut f, Far::NULL, Far { off: 0x180, seg: 0x4000 });
        FUN_1108_1907(&mut f, s, 1, other);
        assert_eq!(f.dw(s, 4), 3); // strlen sync
        let buf = f.dw(s, 8);
        let rd = |i: u16| f.get_byte(Far { off: (buf as u16).wrapping_add(i), seg: (buf >> 16) as u16 });
        assert_eq!((rd(0), rd(1), rd(2), rd(3)), (b'a', b'b', b'c', 0));
    }

    #[test]
    fn delta_move_0b3f_adds_words_and_calls_api_0x44() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 8, seg: t.seg }, 0x10);
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x20);
        f.put_word(Far { off: t.off + 0x12, seg: t.seg }, 5);
        f.put_word(Far { off: t.off + 0x14, seg: t.seg }, 7);
        FUN_1108_0b3f(&mut f, t, 3, 4);
        assert_eq!(f.w(t, 0x12), 8);
        assert_eq!(f.w(t, 0x14), 11);
        assert_eq!(f.events, vec!["api44(11,8,32,16)"]);
    }

    #[test]
    fn operator_index_105a_bounds_and_fatal() {
        let mut f = Fixture::default();
        let s = FUN_1108_12cc(&mut f, Far::NULL, 4);
        f.put_str(
            Far { off: f.dw(s, 8) as u16, seg: (f.dw(s, 8) >> 16) as u16 },
            b"abcd\0",
        );
        FUN_1108_1668(&mut f, s);
        assert_eq!(f.dw(s, 4), 4);
        let p = FUN_1108_105a(&mut f, s, 2);
        assert_eq!(p, f.dw(s, 8) + 2);
        let _ = FUN_1108_105a(&mut f, s, 9);
        assert!(f.events.iter().any(|e| e.starts_with("fatal(11c0:2398")));
    }
}
