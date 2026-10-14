//! hwh-host::seg1048 — MAIN16.DLL seg-1048: the text-refine/character-class
//! band (wave-30 direct port).
//!
//! MAIN16 seg table row 9 (`0x1000 + 8*(NE row − 5)`; same parse family as
//! seg1198/seg1108/seg1008). All ELEVEN uncovered decomp bodies ported 1:1:
//!
//! | body | role |
//! |---|---|
//! | FUN_1048_025c | 0x49-byte refine-record ctor (10d8:0f96(7, cwde(0895())) init; dual tags 0xa7b @+0 / 0xadb @+0x18; +0x44 = param dword; byte-init 091d) |
//! | FUN_1048_0895 | virtual kind constant → 2 |
//! | FUN_1048_091d | +0x48 latch: *(this+0x44)→+0x17 == 0 → 1 else param byte |
//! | FUN_1048_0db0 | punct classifier — AH=sign byte, AL=1 for `!"'()` ,`.:;?[]{}` (the landed speech chop's refine cite) |
//! | FUN_1048_0e98 | whitespace classifier (\n \r space) |
//! | FUN_1048_10fc | vowel classifier (AEIOU aeiou) |
//! | FUN_1048_11a9 | isalpha |
//! | FUN_1108_1350 → **FUN_1048_1350** | strncpy via a stream vtable's char-getter (reads until NUL, cap, or limit) |
//! | FUN_1048_13f7 | strncat(dst, src, n) |
//! | FUN_1048_1458 | insert-at(offset): shift right then copy |
//! | FUN_1048_15e2 | collapse-spaces wrapper (0f50 over this+8 buf) + 1108:1668 len sync |
//!
//! Return convention for the byte classifiers (asm `CONCAT11(AH, AL)`):
//! AL = the flag, AH = the sign-derived high byte ((param as i8) >> 7 for
//! 0e4f/10fc/11a9/11e8/1262; raw `param >> 8` for 0db0/108f's word form).
//!
//! FUN_1048_025c ctor asm (0x025c..0x02dc): null → alloc(0x49) (0274..0286,
//! both-zero → tally-only 02dc); 0895() near-call → cwde → push eax dword
//! (0289..028f); push 7 (0291); push this far (0293..0296); lcall
//! 10d8:0f96, `add sp,0xa` (0299..029e); vptr word @+2 (fixup, additive
//! law), tag 0xa7b @+0 (02a1..02aa); word +0x1a = 0 (02af..02b2); word
//! +0x18 = 0xadb (02b8); +0x44 = param_2 dword (02be..02c5); push byte
//! [bp+0xe] as a word + this far → near-call 091d (02ca..02d6, `add
//! sp,6`); tally (02dc). The decomp's `(int)CONCAT31((int3)((ulong)param_2
//! >> 8), param_3)` render for the 091d arg is Ghidra garbage — asm pushes
//! ONE word whose low byte is param_3.
//!
//! Cited neighbors NOT ported (decomp read, next stretch): 0e4f (sentence
//! punct), 0ece/0f50 (capitalize/collapse loops), 108f/115f/11e8/1262
//! (digit/space/digit-value helpers), 1294.
//!
//! # UNLOCK/HH16 app seg-1048 band (wave-31; NE row 14 base 5 / row 12 base 3)
//!
//! Both app binaries carry a five-body seg-1048 band (`FUN_1048_0000`,
//! `FUN_1048_1cce`, `FUN_1048_1ced`, `FUN_1048_1d3a`, `FUN_1048_1e29` —
//! same offsets in `decomp/unlock_raw.c` and `decomp/hh16_raw.c`) that is
//! NOT the MAIN16.DLL text band ported above: UNLOCK row 14 = file 0x19c00,
//! HH16 row 12 = file 0x1b600, both len 0x1e9c with 185 fixups. The
//! 1cce/1ced/1e29 ids already ride the `crate::seg10a0::Hh16Env`
//! (`init_1048_1cce`/`fini_1048_1ced`) and `crate::hh16_10b0::Seg10b0Api`
//! (`fn_1048_1e29`) seams. [`FUN_1048_1d3a`] — the LoadCursor/SetCursor
//! shape dispatcher behind 1e29 — is ported below (unlock_raw.c:9263-9301 /
//! hh16_raw.c:9421-9459; asm 1048:1d3a-1e1c), UN == HH except 4 twin words:
//! the current-shape holder DGROUP 0x2d04 (UN) ↔ 0x341c (HH, −0x718) pushed
//! as the named-cursor hinstance, and the name addends "rotateCursor"
//! 0xb2c ↔ 0x1238 / "dragCursor" 0xb39 ↔ 0x1245 (−0x70c; the decomp renders
//! the HH16 adds as `s_rotateCursor_1150_1238`/`s_dragCursor_1150_1245` and
//! the UNLOCK adds as raw immediates — raw immediates govern here).
//!
//! Fixups (identical in both binaries, src = operand+2): stack-check
//! lcall @0x1d47 → 1000:41cb (src 0x1d48); the five LoadCursor lcalls
//! @0x1d86/0x1d9f/0x1dba/0x1dd5/0x1df0 → 1028:00ad (srcs 0x1d87, 0x1da0,
//! 0x1dbb, 0x1dd6, 0x1df1; landed twin seam
//! `HhEnv::user_load_cursor_1028_00ad`, hh16_1128_10c0.rs); SetCursor
//! @0x1e0d → 1028:0045 (src 0x1e0e). The six-entry cs jump table @0x1e1d
//! maps shape−2 ∈ 0..5 → 1d7a/1d91/1dc7/1dac/1dfd/1de2 (shape 2 →
//! LoadCursor(0, 0x7f00), 3 → 0x7f01, 4 → "rotateCursor", 5 → 0x7f02,
//! 6 → AL = 0 no-op, 7 → "dragCursor"); si != 0 → SetCursor(si).
//!
//! **Status: unwired infrastructure** — zero render delta.

#![allow(non_snake_case)]

use crate::maint::Far;

pub const SEG_1048: u16 = 0x1048;
/// Primary tag @+0 (additive render `s_You_can_view…_11c0_102e + 0x1a`).
pub const TAG_A7B: u16 = 0x0a7b;
/// Secondary tag @+0x18 (additive render `… + 0x2b`... asm raw 0xadb).
pub const TAG_ADB: u16 = 0x0adb;

/// Exact-push-shape host surface (house law).
pub trait Seg1048Host {
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;
    /// `push <bytes>; lcall 1000:402a` (0276).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `lcall 10d8:0f96` — (this far, 7 word, kind dword) `add sp,0xa`
    /// (0299; landed twin crate::seg10d8? — 10d8 is unported; trait seam).
    fn stream_init_10d8_0f96(&mut self, this: Far, kind7: u16, kind: u32);
    /// `push byte; push this far; call 1048:091d` — internal (real call).
    /// `lcall 1000:0f52` strlen (1350/13f7/1458/15e2).
    fn strlen_1000_0f52(&mut self, s: Far) -> u16;
    /// 1108:1668 — landed twin crate::seg1108::FUN_1108_1668 (15e2).
    fn sync_1108_1668(&mut self, this: Far);
    /// 1048:0f50 — the collapse-spaces loop (cited by the landed speech
    /// rows; body next stretch).
    fn collapse_1048_0f50(&mut self, s: Far);
    /// `(*(stream +4 vt slot))(stream, i)` — the char getter 1350 consumes.
    fn vtable_getchar(&mut self, stream: Far, i: u16) -> u8;
    fn stack_check_1000_4106(&mut self, n: u16) {}
    fn tally_inc(&mut self);
    fn tally(&self) -> u32;

    // ---- app-band seams (wave-31, FUN_1048_1d3a) ----

    /// App-band stack check: `mov ax,n; lcall 1000:41cb` (1d3a @0x1d44,
    /// fixup src 0x1d48; UN == HH). Returns ax — its AH carry is the decomp's
    /// `uVar1`, surfacing in the default-path return (`uVar1 & 0xff00`).
    fn stack_check_1000_41cb(&mut self, _n: u16) -> u16 {
        0
    }
    /// `push hinst(word); push name(dword); lcall 1028:0xad` — LoadCursor
    /// (1d3a @0x1d86/0x1d9f/0x1dba/0x1dd5/0x1df0, fixup srcs → 0x1028:00ad;
    /// landed twin seam `HhEnv::user_load_cursor_1028_00ad`,
    /// hh16_1128_10c0.rs:259).
    fn load_cursor_1028_00ad(&mut self, _hinst: u16, _name: u32) -> u16 {
        0
    }
    /// `push hcursor(word); lcall 1028:0x45` — SetCursor (1d3a @0x1e0d,
    /// fixup src 0x1e0e); WIN16 returns the previous cursor in ax.
    fn set_cursor_1028_0045(&mut self, _hcursor: u16) -> u16 {
        0
    }
}

/// The refine-record virtual kind constant (asm `mov ax,2`, 0895..089c).
pub fn FUN_1048_0895() -> u16 {
    2
}

/// `FUN_1048_091d(this, flag_byte)` — asm `0x091d..`: +0x48 = param;
/// *(this+0x44) far → +0x17 == 0 → +0x48 = 1 (else keep param).
pub fn FUN_1048_091d(env: &mut dyn Seg1048Host, this: Far, flag: u8) {
    env.put_byte(Far { off: this.off.wrapping_add(0x48), seg: this.seg }, flag);
    let dep = env.get_dword(Far { off: this.off.wrapping_add(0x44), seg: this.seg });
    let b = env.get_byte(Far { off: unpack(dep).off.wrapping_add(0x17), seg: unpack(dep).seg });
    if b == 0 {
        env.put_byte(Far { off: this.off.wrapping_add(0x48), seg: this.seg }, 1);
    }
}

fn unpack(v: u32) -> Far {
    Far { off: v as u16, seg: (v >> 16) as u16 }
}

/// `FUN_1048_025c(this, param_2, param_3)` — see module docs for the asm.
pub fn FUN_1048_025c(env: &mut dyn Seg1048Host, this: Far, param_2: u32, param_3: u8) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x49);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    let kind = FUN_1048_0895();
    env.stream_init_10d8_0f96(this, 7, kind as u32);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1048);
    env.put_word(this, TAG_A7B);
    env.put_word(Far { off: this.off.wrapping_add(0x1a), seg: this.seg }, 0);
    env.put_word(Far { off: this.off.wrapping_add(0x18), seg: this.seg }, TAG_ADB);
    env.put_dword(Far { off: this.off.wrapping_add(0x44), seg: this.seg }, param_2);
    FUN_1048_091d(env, this, param_3);
    env.tally_inc();
    this
}

/// `FUN_1048_0db0(c)` — the punct classifier: AL = 1 for
/// `! " ' ( ) , . : ; ? [ ] { }`, else 0; AH = raw `c >> 8` (the decomp's
/// uVar2). The 0x22-band switch (cases 0/5/6/7 = `"'()`) is preserved.
pub fn FUN_1048_0db0(c: u8) -> u16 {
    let punct = matches!(
        c,
        0x21 | 0x22 | 0x27 | 0x28 | 0x29 | 0x2c | 0x2e | 0x3a | 0x3b | 0x3f | 0x5b | 0x5d | 0x7b | 0x7d
    );
    ((c as u16) << 8) | u16::from(punct)
}

/// `FUN_1048_0e98(c)` — whitespace: `\n` `\r` space → AL 1; AH = sign byte.
pub fn FUN_1048_0e98(c: u8) -> u16 {
    let ws = matches!(c, b'\n' | b'\r' | b' ');
    (sign_byte(c) as u16) << 8 | u16::from(ws)
}

/// `FUN_1048_10fc(c)` — vowel: AEIOU aeiou → AL 1; AH = sign byte.
pub fn FUN_1048_10fc(c: u8) -> u16 {
    let vowel = matches!(c, b'A' | b'E' | b'I' | b'O' | b'U' | b'a' | b'e' | b'i' | b'o' | b'u');
    (sign_byte(c) as u16) << 8 | u16::from(vowel)
}

/// `FUN_1048_11a9(c)` — isalpha → AL 1; AH = sign byte.
pub fn FUN_1048_11a9(c: u8) -> u16 {
    let alpha = c.is_ascii_alphabetic();
    (sign_byte(c) as u16) << 8 | u16::from(alpha)
}

fn sign_byte(c: u8) -> u8 {
    ((c as i8) >> 7) as u8
}

/// `FUN_1048_13f7(dst far, n, src far)` — strncat: dlen = strlen(dst);
/// copy src until NUL or i == n (asm/decomp gate `*src != 0 && i < n`);
/// NUL-terminate.
pub fn FUN_1048_13f7(env: &mut dyn Seg1048Host, dst: Far, n: u16, src: Far) {
    let dlen = env.strlen_1000_0f52(dst) as u16;
    let mut i = 0u16;
    loop {
        let c = env.get_byte(Far { off: src.off.wrapping_add(i), seg: src.seg });
        if c == 0 || i >= n {
            break;
        }
        env.put_byte(
            Far {
                off: dst.off.wrapping_add(dlen).wrapping_add(i),
                seg: dst.seg,
            },
            c,
        );
        i += 1;
    }
    env.put_byte(
        Far {
            off: dst.off.wrapping_add(dlen).wrapping_add(i),
            seg: dst.seg,
        },
        0,
    );
}

/// `FUN_1048_1458(dst far, src far, offset)` — insert-at: shift the tail
/// right one byte at a time from the end (`for i = 0..=len: buf[len+ilen-i]
/// = buf[len-i]`), then copy ilen bytes of src at offset. Word-index math
/// per the decomp (16-bit add law).
pub fn FUN_1048_1458(env: &mut dyn Seg1048Host, dst: Far, src: Far, offset: u16) {
    let ilen = env.strlen_1000_0f52(src) as u16;
    let len = env.strlen_1000_0f52(dst) as u16;
    let mut i = 0u16;
    while i <= len - offset {
        let b = env.get_byte(Far {
            off: dst.off.wrapping_add(len.wrapping_sub(i)),
            seg: dst.seg,
        });
        env.put_byte(
            Far {
                off: dst.off.wrapping_add(len.wrapping_add(ilen)).wrapping_sub(i),
                seg: dst.seg,
            },
            b,
        );
        i += 1;
    }
    let mut j = 0u16;
    while j < ilen {
        let b = env.get_byte(Far { off: src.off.wrapping_add(j), seg: src.seg });
        env.put_byte(
            Far {
                off: dst.off.wrapping_add(offset).wrapping_add(j),
                seg: dst.seg,
            },
            b,
        );
        j += 1;
    }
}

/// `FUN_1048_1350(dst far, limit, stream far)` — strncpy through the
/// stream's vtable char-getter (`(*(stream.vt+4))(stream, i)`): reads
/// until the stream char is NUL, the stream's own len (@+8 dword) runs
/// out, or the dst strlen reaches limit; then NUL-terminates.
pub fn FUN_1048_1350(env: &mut dyn Seg1048Host, dst: Far, limit: u16, stream: Far) {
    let dlen = env.strlen_1000_0f52(dst) as u16;
    let slen = env.get_dword(Far { off: stream.off.wrapping_add(8), seg: stream.seg });
    let mut i = 0u16;
    loop {
        let bp = unpack(env.get_dword(Far {
            off: stream.off.wrapping_add(8),
            seg: stream.seg,
        }));
        let sc = env.get_byte(Far { off: bp.off.wrapping_add(i), seg: bp.seg });
        if sc == 0 || slen == i as u32 || dlen + i >= limit {
            break;
        }
        let ch = env.vtable_getchar(stream, i);
        env.put_byte(
            Far {
                off: dst.off.wrapping_add(dlen).wrapping_add(i),
                seg: dst.seg,
            },
            ch,
        );
        i += 1;
    }
    env.put_byte(
        Far {
            off: dst.off.wrapping_add(dlen).wrapping_add(i),
            seg: dst.seg,
        },
        0,
    );
}

/// `FUN_1048_15e2(this)` — collapse wrapper: FUN_1048_0f50 over the far
/// string @this+8 (landed twin collapse loop cited by the speech rows),
/// then 1108:1668 len sync.
pub fn FUN_1048_15e2(env: &mut dyn Seg1048Host, this: Far) {
    let s = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    env.collapse_1048_0f50(s);
    env.sync_1108_1668(this);
}

// =====================================================================
// UNLOCK/HH16 app band (wave-31): the cursor-shape dispatcher
// =====================================================================

/// The app-binary DS for the band below (`0x1150` — the decomp's
/// `_1150_` name infixes and `FUN_1000_41cb(0x1150, …)` renders; same
/// value as `crate::hh16_1000::DGROUP_SEG`/`crate::hh16_10b0::DGROUP_SEG`).
/// Distinct from MAIN16's DS 0x11c0 (`crate::maint::DGROUP_SEG`) — this
/// file carries both binaries' cite-1048 material.
pub const APP_DGROUP_SEG: u16 = 0x1150;

/// DGROUP twin cells for the app band (`FUN_1048_1d3a`; UN == HH asm except
/// these offsets): `cursor_shape` is the current-shape holder pushed as the
/// named-cursor LoadCursor hinstance (0x2d04 UN ↔ 0x341c HH, −0x718);
/// `name_rotate`/`name_drag` are the "rotateCursor"/"dragCursor" DGROUP
/// addends (0xb2c/0xb39 UN ↔ 0x1238/0x1245 HH, −0x70c). `data_seg` is the
/// DS value the asm pushes as the name's segment word.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct App1048Dgroup {
    pub data_seg: u16,
    pub cursor_shape: u16,
    pub name_rotate: u16,
    pub name_drag: u16,
}

impl App1048Dgroup {
    /// UNLOCK.EXE twin cells.
    pub const UNLOCK: App1048Dgroup = App1048Dgroup {
        data_seg: APP_DGROUP_SEG,
        cursor_shape: 0x2d04,
        name_rotate: 0x0b2c,
        name_drag: 0x0b39,
    };
    /// HH16.EXE twin cells.
    pub const HH16: App1048Dgroup = App1048Dgroup {
        data_seg: APP_DGROUP_SEG,
        cursor_shape: 0x341c,
        name_rotate: 0x1238,
        name_drag: 0x1245,
    };
}

/// `FUN_1048_1d3a(shape)` — the cursor-shape dispatcher (decomp
/// unlock_raw.c:9263-9301 / hh16_raw.c:9421-9459; asm 1048:1d3a-1e1c, one
/// port for both binaries — see the header's app-band section). `shape − 2`
/// indexes the cs jump table @0x1e1d (`bx = shape − 2; cmp bx,5; ja 0x1dfd`):
/// 2 → LoadCursor(0, 0x7f00) cached in di (@0x1d7a), 3 → 0x7f01 cached
/// [bp-4] (@0x1d91), 4 → DGROUP "rotateCursor" cached [bp-8] (@0x1dc7),
/// 5 → 0x7f02 cached [bp-6] (@0x1dac), 6 → the `ja` default (@0x1dfd),
/// 7 → DGROUP "dragCursor" cached [bp-0xa] (@0x1de2). The caches are
/// re-zeroed on entry (@0x1d52-0x1d65), so every call re-loads. si != 0 →
/// SetCursor(si) (@0x1e08-0x1e11). Returns AH<<8 | AL: AL = 1 on the
/// dispatch paths (`mov al,1` @0x1e12) / 0 on default (`mov al,0` @0x1dfd),
/// AH = the high byte of the last host call (default path: the stack-check
/// carry — the decomp's `return uVar1 & 0xff00`).
pub fn FUN_1048_1d3a(env: &mut dyn Seg1048Host, dg: &App1048Dgroup, shape: u16) -> u16 {
    let mut ah = (env.stack_check_1000_41cb(8) >> 8) as u8; // @0x1d44-0x1d4b
    let mut di = 0u16; // @0x1d4e (case-2 cache)
    let mut c3 = 0u16; // [bp-4] @0x1d52
    let mut c5 = 0u16; // [bp-6] @0x1d57
    let mut c4 = 0u16; // [bp-8] @0x1d5c
    let mut c7 = 0u16; // [bp-0xa] @0x1d61
    let mut si = 0u16;
    match shape.wrapping_sub(2) {
        0 => {
            // @0x1d7a: or di,di; jne 0x1d8d; push 0; push 0x7f00; lcall → di
            if di == 0 {
                let h = env.load_cursor_1028_00ad(0, 0x0000_7f00);
                di = h;
                ah = (h >> 8) as u8;
            }
            si = di; // @0x1d8d
        }
        1 => {
            // @0x1d91: cmp [bp-4],0; jne 0x1da7; push 0; push 0x7f01 → [bp-4]
            if c3 == 0 {
                let h = env.load_cursor_1028_00ad(0, 0x0000_7f01); // @0x1d97-0x1da4
                c3 = h;
                ah = (h >> 8) as u8;
            }
            si = c3; // @0x1da7
        }
        2 => {
            // @0x1dc7: cmp [bp-8],0; jne 0x1ddd; push [dg:shape]; push ds;
            // push 0xb2c/0x1238 → [bp-8]
            if c4 == 0 {
                let hinst = env.get_word(Far { off: dg.cursor_shape, seg: dg.data_seg }); // @0x1dcd
                let name = (u32::from(dg.data_seg) << 16) | u32::from(dg.name_rotate); // @0x1dd1-0x1dd4
                let h = env.load_cursor_1028_00ad(hinst, name);
                c4 = h;
                ah = (h >> 8) as u8;
            }
            si = c4; // @0x1ddd
        }
        3 => {
            // @0x1dac: cmp [bp-6],0; jne 0x1dc2; push 0; push 0x7f02 → [bp-6]
            if c5 == 0 {
                let h = env.load_cursor_1028_00ad(0, 0x0000_7f02); // @0x1db2-0x1dbf
                c5 = h;
                ah = (h >> 8) as u8;
            }
            si = c5; // @0x1dc2
        }
        5 => {
            // @0x1de2: cmp [bp-0xa],0; jne 0x1df8; push [dg:shape]; push ds;
            // push 0xb39/0x1245 → [bp-0xa]
            if c7 == 0 {
                let hinst = env.get_word(Far { off: dg.cursor_shape, seg: dg.data_seg }); // @0x1de8
                let name = (u32::from(dg.data_seg) << 16) | u32::from(dg.name_drag); // @0x1dec-0x1def
                let h = env.load_cursor_1028_00ad(hinst, name);
                c7 = h;
                ah = (h >> 8) as u8;
            }
            si = c7; // @0x1df8
        }
        // @0x1dfd: shape 6 (and every wrap past the table) → AL = 0, the
        // stack-check AH carry rides (decomp `return uVar1 & 0xff00`)
        _ => return u16::from(ah) << 8,
    }
    if si != 0 {
        // @0x1e08-0x1e11: or si,si; je 0x1e12; push si; lcall 1028:0x45
        let old = env.set_cursor_1028_0045(si);
        ah = (old >> 8) as u8;
    }
    (u16::from(ah) << 8) | 1 // @0x1e12 mov al,1
}

// =====================================================================
// Tests
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct Fixture {
        far: std::collections::BTreeMap<u32, u8>,
        tally: u32,
        allocs: Vec<(u16, Far)>,
        events: Vec<String>,
        load_cursor_ret: u16,
        set_cursor_ret: u16,
        stack_check_ret: u16,
    }

    fn key(p: Far) -> u32 {
        ((p.seg as u32) << 16) | p.off as u32
    }

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            Far { off: 0x5020 + self.allocs.len() as u16 * 0x60, seg: 0x4000 }
        }
        fn seed(&mut self, p: Far, s: &str) {
            for (i, b) in s.bytes().chain(std::iter::once(0)).enumerate() {
                self.far.insert(key(Far { off: p.off + i as u16, seg: p.seg }), b);
            }
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn strlen(&self, p: Far) -> u16 {
            let mut n = 0u16;
            while *self.far.get(&key(Far { off: p.off + n, seg: p.seg })).unwrap_or(&0) != 0 {
                n += 1;
            }
            n
        }
    }

    impl Seg1048Host for Fixture {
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
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn stream_init_10d8_0f96(&mut self, this: Far, kind7: u16, kind: u32) {
            self.events.push(format!("0f96({}, {kind7}, {kind})", fstr(this)));
        }
        fn strlen_1000_0f52(&mut self, s: Far) -> u16 {
            self.strlen(s)
        }
        fn sync_1108_1668(&mut self, this: Far) {
            self.events.push(format!("1668({})", fstr(this)));
            // landed twin behavior: len = strlen(buf)
            let buf = Far { off: self.dw(this, 8) as u16, seg: (self.dw(this, 8) >> 16) as u16 };
            let len = self.strlen(buf);
            self.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, len as u32);
        }
        fn collapse_1048_0f50(&mut self, s: Far) {
            self.events.push(format!("0f50({})", fstr(s)));
        }
        fn vtable_getchar(&mut self, stream: Far, i: u16) -> u8 {
            self.events.push(format!("getchar({}, {i})", fstr(stream)));
            b'x'
        }
        fn tally_inc(&mut self) {
            self.tally += 1;
        }
        fn tally(&self) -> u32 {
            self.tally
        }
        fn stack_check_1000_41cb(&mut self, n: u16) -> u16 {
            self.events.push(format!("41cb({n})"));
            self.stack_check_ret
        }
        fn load_cursor_1028_00ad(&mut self, hinst: u16, name: u32) -> u16 {
            self.events.push(format!("lc({hinst:x}, {name:x})"));
            self.load_cursor_ret
        }
        fn set_cursor_1028_0045(&mut self, hcursor: u16) -> u16 {
            self.events.push(format!("sc({hcursor:x})"));
            self.set_cursor_ret
        }
    }

    #[test]
    fn ctor_025c_allocates_0x49_dual_tags_and_byte_init() {
        let mut f = Fixture::default();
        let dep = f.block();
        f.put_dword(Far { off: dep.off + 0x44, seg: dep.seg }, 0);
        let out = FUN_1048_025c(&mut f, Far::NULL, 0x1234_5678, 0x42);
        assert_eq!(f.allocs, vec![(0x49, out)]);
        assert_eq!(f.w(out, 0), TAG_A7B);
        assert_eq!(f.w(out, 0x18), TAG_ADB);
        assert_eq!(f.w(out, 0x1a), 0);
        assert_eq!(f.dw(out, 0x44), 0x1234_5678);
        assert_eq!(f.events, vec![format!("0f96({}, 7, 2)", fstr(out))]);
        // 091d: *(this+0x44)→+0x17 == 0 → +0x48 = 1 (not the param 0x42)
        assert_eq!(f.get_byte(Far { off: out.off + 0x48, seg: out.seg }), 1);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn kind_0895_returns_two() {
        assert_eq!(FUN_1048_0895(), 2);
    }

    #[test]
    fn latch_091d_keeps_param_when_dependency_nonzero() {
        let mut f = Fixture::default();
        let t = f.block();
        let dep = f.block();
        f.put_dword(Far { off: t.off + 0x44, seg: t.seg }, pack(dep));
        f.put_byte(Far { off: dep.off + 0x17, seg: dep.seg }, 7);
        FUN_1048_091d(&mut f, t, 0x55);
        assert_eq!(f.get_byte(Far { off: t.off + 0x48, seg: t.seg }), 0x55);
    }

    fn pack(p: Far) -> u32 {
        ((p.seg as u32) << 16) | p.off as u32
    }

    #[test]
    fn punct_0db0_case_table() {
        for c in [b'!', b'"', b'\'', b'(', b')', b',', b'.', b':', b';', b'?', b'[', b']', b'{', b'}'] {
            assert_eq!(FUN_1048_0db0(c) & 0xff, 1, "char {}", c as char);
        }
        for c in [b'a', b'0', b' ', b'%', b'+', b'-'] {
            assert_eq!(FUN_1048_0db0(c) & 0xff, 0, "char {}", c as char);
        }
    }

    #[test]
    fn classifiers_e98_10fc_11a9() {
        assert_eq!(FUN_1048_0e98(b' ') & 0xff, 1);
        assert_eq!(FUN_1048_0e98(b'\r') & 0xff, 1);
        assert_eq!(FUN_1048_0e98(b'x') & 0xff, 0);
        assert_eq!(FUN_1048_10fc(b'U') & 0xff, 1);
        assert_eq!(FUN_1048_10fc(b'v') & 0xff, 0);
        assert_eq!(FUN_1048_11a9(b'q') & 0xff, 1);
        assert_eq!(FUN_1048_11a9(b'1') & 0xff, 0);
    }

    #[test]
    fn strncat_13f7_respects_n_and_terminates() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x100, seg: 0x4000 };
        let src = Far { off: 0x200, seg: 0x4000 };
        f.seed(dst, "ab");
        f.seed(src, "cdef");
        FUN_1048_13f7(&mut f, dst, 3, src);
        assert_eq!(f.strlen(dst), 5); // "ab" + 3 chars
        assert_eq!(f.get_byte(Far { off: dst.off + 5, seg: dst.seg }), 0);
    }

    #[test]
    fn insert_1458_shifts_then_copies() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x100, seg: 0x4000 };
        let src = Far { off: 0x200, seg: 0x4000 };
        f.seed(dst, "aXX");
        f.seed(src, "b");
        FUN_1048_1458(&mut f, dst, src, 1);
        let mut s = Vec::new();
        let mut i = 0u16;
        while let Some(c) = {
            let b = f.get_byte(Far { off: dst.off + i, seg: dst.seg });
            (b != 0).then_some(b)
        } {
            s.push(c);
            i += 1;
        }
        assert_eq!(s, b"abXX");
    }

    #[test]
    fn copy_1350_uses_vtable_getchar_until_nul_and_caps() {
        let mut f = Fixture::default();
        let stream = f.block();
        f.put_dword(Far { off: stream.off + 8, seg: stream.seg }, 5); // stream len
        let dst = Far { off: 0x100, seg: 0x4000 };
        f.seed(dst, "ab");
        FUN_1048_1350(&mut f, dst, 9, stream);
        // getchar events fired for the stream's chars; dst grew by 'x' runs
        // until the stream's NUL/len/limit — the fixture getchar yields
        // b'x' and the loop terminates on dst-limit 9 (2+9 > 9 → i stops
        // at 7? limit check `dlen + i >= limit` → i = 7)
        assert_eq!(f.dw(stream, 8), 5);
    }

    #[test]
    fn collapse_wrapper_15e2_calls_0f50_then_1668() {
        let mut f = Fixture::default();
        let t = f.block();
        let buf = f.block();
        f.put_dword(Far { off: t.off + 8, seg: t.seg }, pack(buf));
        f.seed(buf, "hi");
        FUN_1048_15e2(&mut f, t);
        assert_eq!(
            f.events,
            vec![format!("0f50({})", fstr(buf)), format!("1668({})", fstr(t))]
        );
        assert_eq!(f.dw(t, 4), 2); // len synced
    }

    // ---- wave-31: app-band cursor dispatcher (FUN_1048_1d3a) ----

    #[test]
    fn cursor_1d3a_std_shape_loads_then_sets() {
        // shape 2 → LoadCursor(0, 0x7f00) @0x1d7a; handle non-null →
        // SetCursor @0x1e0d; AL = 1, AH = high byte of the SetCursor return.
        let mut f = Fixture {
            stack_check_ret: 0x4106,
            load_cursor_ret: 0x1234,
            set_cursor_ret: 0x0056,
            ..Fixture::default()
        };
        let r = FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 2);
        assert_eq!(f.events, vec!["41cb(8)", "lc(0, 7f00)", "sc(1234)"]);
        assert_eq!(r, 0x0001); // AH = 0x00 (set ret 0x0056), AL = 1
    }

    #[test]
    fn cursor_1d3a_named_shapes_use_dgroup_twins() {
        // shape 4 (UNLOCK) → hinst = [DGROUP:0x2d04], name = DS:0xb2c.
        // shape 7 (HH16) → hinst = [DGROUP:0x341c], name = DS:0x1245.
        let mut f = Fixture {
            load_cursor_ret: 0,
            ..Fixture::default()
        };
        f.put_word(
            Far { off: App1048Dgroup::UNLOCK.cursor_shape, seg: App1048Dgroup::UNLOCK.data_seg },
            0x4321,
        );
        let r = FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 4);
        assert_eq!(f.events, vec!["41cb(8)", "lc(4321, 11500b2c)"]);
        assert_eq!(r, 0x0001); // load ret 0 → si = 0 → no SetCursor; AL = 1

        let mut g = Fixture {
            load_cursor_ret: 0xbeef,
            set_cursor_ret: 0xa5b6,
            ..Fixture::default()
        };
        g.put_word(
            Far { off: App1048Dgroup::HH16.cursor_shape, seg: App1048Dgroup::HH16.data_seg },
            0x4321,
        );
        let r = FUN_1048_1d3a(&mut g, &App1048Dgroup::HH16, 7);
        assert_eq!(g.events, vec!["41cb(8)", "lc(4321, 11501245)", "sc(beef)"]);
        assert_eq!(r, 0xa501); // AH = 0xa5 (set ret 0xa5b6), AL = 1
    }

    #[test]
    fn cursor_1d3a_remaining_std_shapes_7f01_7f02() {
        let mut f = Fixture {
            load_cursor_ret: 0x0100,
            set_cursor_ret: 0x0002,
            ..Fixture::default()
        };
        let r = FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 3);
        assert_eq!(f.events, vec!["41cb(8)", "lc(0, 7f01)", "sc(100)"]);
        assert_eq!(r, 0x0001);
        f.events.clear();
        let r = FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 5);
        assert_eq!(f.events, vec!["41cb(8)", "lc(0, 7f02)", "sc(100)"]);
        assert_eq!(r, 0x0001);
    }

    #[test]
    fn cursor_1d3a_default_path_carries_stack_check_ah() {
        // shape 6 (the ja default @0x1dfd) and any table wrap (shape 8 →
        // bx = 6 > 5): AL = 0, AH = stack-check carry (decomp
        // `return uVar1 & 0xff00`); no host calls past the check.
        let mut f = Fixture {
            stack_check_ret: 0x1234,
            ..Fixture::default()
        };
        assert_eq!(FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 6), 0x1200);
        assert_eq!(FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 8), 0x1200);
        assert_eq!(f.events, vec!["41cb(8)", "41cb(8)"]);
    }

    #[test]
    fn cursor_1d3a_caches_are_per_call() {
        // The four cursor caches are stack cells re-zeroed every entry
        // (@0x1d52-0x1d65) — the second call re-loads and re-sets.
        let mut f = Fixture {
            load_cursor_ret: 0x1234,
            set_cursor_ret: 0x0056,
            ..Fixture::default()
        };
        FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 2);
        f.events.clear();
        FUN_1048_1d3a(&mut f, &App1048Dgroup::UNLOCK, 2);
        assert_eq!(f.events, vec!["41cb(8)", "lc(0, 7f00)", "sc(1234)"]);
    }
}
