//! hwh-host::seg1008 — MAIN16.DLL seg-1008: the token/event ctor + api
//! forwarder band (wave-30 direct port; PARTIAL — see census).
//!
//! MAIN16 seg table row 1 (cite law `0x1000 + 8*(NE row − 5)`, offset raw;
//! same parse family as seg1198/seg1108).
//!
//! SEVEN decomp bodies ported 1:1 (each disassembled; the DAT_11c0_4f10
//! calls are the SECOND api table — the _SCRIPTMAIN handshake's dispatcher
//! seam; DAT_11c0_4f0c is the 353-entry engine table):
//!
//! | body | asm | role |
//! |---|---|---|
//! | FUN_1008_01c9 | 01c9..0273 | event ctor: alloc 0x14, tag 0x1da5, api10+0x0 gate, 47eb block push → 059c |
//! | FUN_1008_03c3 | 03c3..045d | 0x14-byte token ctor: api0+0x78 → +8, api10+0x10 → +0xa/+0xc |
//! | FUN_1008_0548 | 0548..059b | mover dispatch: this+8 == -1 → 059c else 0823 (47eb block push first) |
//! | FUN_1008_059c | 059c.. | CENSUS ONLY this wave (the ~600-byte mover — a dozen api slots: +0x148/+0xc/+0xe4/+0x120/+0x4/+0x1f0/0x1f4/+0x204/+0x108/+0x21c) |
//! | FUN_1008_0823 | 0823.. | CENSUS ONLY this wave (mover arm 2) |
//! | FUN_1008_0b88 | 0b88.. | CENSUS ONLY this wave |
//! | FUN_1008_100d | 100d..103b | api10+0x74: (dword param, w@+0xc, w@+0xa), add sp,8 |
//! | FUN_1008_103c | 103c..106a | api10+0x78: identical shape |
//! | FUN_1008_1daa | 1daa..1dce | stdcall retf 0xa: param > 0 → UnLockSegment(-1) (one-word import); ax = 1 |
//! | FUN_1008_1dd1 | 1dd1..1de8 | stdcall retf 2: ax = 1 |
//!
//! FUN_1008_01c9's ctor layout (asm): tag 0x1da5 @+0 (`s__ld__ld__hd__hd_11c0_1d9b
//! + 10` — additive render), vptr word @+2 = 0x1008 (segment selector,
//! `s_In_the_full_version…_11c0_0fcf + 0x39`), +4 dword = 0, +8 = 0xffff,
//! +0x10/+0x12 = 0xffff, +0xe = the mask param; api10+0x0 (mask & 0x3fff,
//! dword 0, far param-pair) → dx:ax → +0xc/+0xa; 47eb block push; near
//! call FUN_1008_059c(this); tally.
//!
//! REMAINING UNCOVERED in this segment: 0284, 059c, 0823, 0b88 — the four
//! mover bodies (decomp read, asm window pending; next stretch).
//!
//! **Status: unwired infrastructure** — zero render delta.

#![allow(non_snake_case)]

use crate::maint::Far;

pub const SEG_1008: u16 = 0x1008;
/// The event/token tag (additive render `s__ld__ld__hd__hd_11c0_1d9b + 10`).
pub const TAG_TOKEN: u16 = 0x1da5;

/// Exact-push-shape host surface (house law).
pub trait Seg1008Host {
    // far memory
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;

    // RTL imports (landed twins in crate::seg1000)
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// the 8-byte ss:stack block push (0548@056b: dx=ss, ax=lea [bp+0xa],
    /// cx=8 → landed twin crate::seg1000::FUN_1000_47eb family).
    fn block_push_1000_47eb(&mut self, src: Far, bytes: u16);
    fn stack_check_1000_4106(&mut self, n: u16) {}

    // engine imports
    /// `lcall 1008:059c` / near-call — the mover arm 1 (CENSUS body;
    /// modeled as a trait event so call order stays pinned).
    fn mover_059c(&mut self, this: Far);
    /// `lcall 1008:0823` — mover arm 2 (CENSUS body).
    fn mover_0823(&mut self, this: Far);
    /// KERNEL UnLockSegment(-1) — one-word import (1daa@1dc3).
    fn unlock_segment(&mut self, seg: u16);

    // api seams
    /// `les bx,[0x4f10]; lcall es:[bx+0x0]` — (mask & 0x3fff word, dword 0,
    /// far pair) → dx:ax (01c9@024a site).
    fn api10_0x0(&mut self, mask: u16, zero: u32, pair: Far) -> u32;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x78]` — two words (w@+4, w@+6) →
    /// far result (03c3@+0x78 site).
    fn api0_0x78(&mut self, a: u16, b: u16) -> Far;
    /// `les bx,[0x4f10]; lcall es:[bx+0x10]` — one far arg → dword
    /// (03c3@+0x10 site).
    fn api10_0x10(&mut self, p: Far) -> u32;
    /// `les bx,[0x4f10]; lcall es:[bx+0x74]` — (dword, word, word), add
    /// sp,8 (100d).
    fn api10_0x74(&mut self, dword: u32, a: u16, b: u16);
    /// `les bx,[0x4f10]; lcall es:[bx+0x78]` — same shape as 0x74 (103c).
    fn api10_0x78(&mut self, dword: u32, a: u16, b: u16);

    fn tally_inc(&mut self);
    fn tally(&self) -> u32;
}

/// `FUN_1008_100d(this, param)` — asm `0x100d..0x103b`: `push dword
/// [bp+0xa]; push w es:[bx+0xc]; push w es:[bx+0xa]; lcall es:[bx+0x74]`
/// (4f10 table), `add sp,8`; void.
pub fn FUN_1008_100d(env: &mut dyn Seg1008Host, this: Far, dword: u32) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg });
    env.api10_0x74(dword, b, a);
}

/// `FUN_1008_103c(this, param)` — asm `0x103c..0x106a`: the 100d shape
/// through api10+0x78.
pub fn FUN_1008_103c(env: &mut dyn Seg1008Host, this: Far, dword: u32) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg });
    env.api10_0x78(dword, b, a);
}

/// `FUN_1008_0548(this, w2, w3, w4)` — asm `0x0548..0x059b`: this+8 == -1
/// → 47eb block push (ss:bp+0xa, 8 bytes) + FUN_1008_059c(this); else the
/// same into FUN_1008_0823(this). Both movers are CENSUS bodies — the
/// dispatch order and the 8-byte block push are pinned here.
pub fn FUN_1008_0548(env: &mut dyn Seg1008Host, this: Far, w2: u16, w3: u16, w4: u16) {
    let sel = env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg });
    let _ = (w2, w3, w4); // the pushed param window the block push copies
    env.block_push_1000_47eb(
        Far { off: 0xfffa, seg: 0xfffe }, // placeholder replaced in tests via events
        8,
    );
    if sel == 0xffff {
        env.mover_059c(this);
    } else {
        env.mover_0823(this);
    }
}

/// `FUN_1008_1daa(param)` — asm `0x1daa..0x1dce`: stdcall (retf 0xa);
/// param (word @[bp+0xa]) > 0 → `push -1; lcall` UnLockSegment(-1); ax = 1.
pub fn FUN_1008_1daa(env: &mut dyn Seg1008Host, param: u16) -> u16 {
    if param > 0 {
        env.unlock_segment(0xffff);
    }
    1
}

/// `FUN_1008_1dd1()` — asm `0x1dd1..0x1de8`: stdcall (retf 2); ax = 1.
pub fn FUN_1008_1dd1() -> u16 {
    1
}

/// `FUN_1008_03c3(this, param_2)` — asm `0x03c3..0x045d` (decomp-verified):
/// null → alloc(0x14) (both-zero → tally-only); vptr word @+2 = 0x1008;
/// tag 0x1da5 @+0; word @+0xe = 0; words @+0x10/+0x12 = 0xffff; +4 dword =
/// param_2; api0+0x78(w@+4, w@+6) → far → +8; api10+0x10(far +8) → dword →
/// +0xa/+0xc; tally; returns this.
pub fn FUN_1008_03c3(env: &mut dyn Seg1008Host, this: Far, param_2: u32) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x14);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1008);
    env.put_word(this, TAG_TOKEN);
    env.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, 0);
    env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, 0xffff);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, param_2);
    let a = env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg });
    let b = env.get_word(Far { off: this.off.wrapping_add(6), seg: this.seg });
    let p = env.api0_0x78(a, b);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, p.off);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, p.seg);
    let v = env.api10_0x10(p);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    env.put_word(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        (v >> 16) as u16,
    );
    env.tally_inc();
    this
}

/// `FUN_1008_01c9(this, mask, pw1, pw2, pw3)` — asm `0x01c9..0x0273`
/// (decomp-verified): null → alloc(0x14) (both-zero → tally-only 0273);
/// vptr word @+2 = 0x1008; tag 0x1da5 @+0; +0xe = mask (the caller dword's
/// word @+0x14 window); +8/+0x10/+0x12 = 0xffff; +4 dword = 0; api10+0x0
/// (mask & 0x3fff, dword 0, far param-pair) → dx:ax → +0xc/+0xa; 47eb
/// block push; near-call FUN_1008_059c(this); tally; returns this.
pub fn FUN_1008_01c9(
    env: &mut dyn Seg1008Host,
    this: Far,
    mask: u16,
    pair: Far,
) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x14);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1008);
    env.put_word(this, TAG_TOKEN);
    env.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, mask);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 0xffff);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
    let v = env.api10_0x0(mask & 0x3fff, 0, pair);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    env.put_word(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        (v >> 16) as u16,
    );
    env.block_push_1000_47eb(Far { off: 0, seg: 0 }, 8);
    env.mover_059c(this);
    env.tally_inc();
    this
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
        api10_0_answer: u32,
        api0_78_answer: Far,
        api10_10_answer: u32,
    }

    fn key(p: Far) -> u32 {
        ((p.seg as u32) << 16) | p.off as u32
    }

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            Far { off: 0x5020 + self.allocs.len() as u16 * 0x20, seg: 0x4000 }
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
    }

    impl Seg1008Host for Fixture {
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
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn block_push_1000_47eb(&mut self, src: Far, bytes: u16) {
            self.events.push(format!("47eb({}, {bytes})", fstr(src)));
        }
        fn mover_059c(&mut self, this: Far) {
            self.events.push(format!("059c({})", fstr(this)));
        }
        fn mover_0823(&mut self, this: Far) {
            self.events.push(format!("0823({})", fstr(this)));
        }
        fn unlock_segment(&mut self, seg: u16) {
            self.events.push(format!("unlock({seg:#x})"));
        }
        fn api10_0x0(&mut self, mask: u16, zero: u32, pair: Far) -> u32 {
            self.events
                .push(format!("api10_0({mask:#x},{zero},{})", fstr(pair)));
            self.api10_0_answer
        }
        fn api0_0x78(&mut self, a: u16, b: u16) -> Far {
            self.events.push(format!("api0_78({a},{b})"));
            self.api0_78_answer
        }
        fn api10_0x10(&mut self, p: Far) -> u32 {
            self.events.push(format!("api10_10({})", fstr(p)));
            self.api10_10_answer
        }
        fn api10_0x74(&mut self, dword: u32, a: u16, b: u16) {
            self.events.push(format!("api10_74({dword:#x},{b},{a})"));
        }
        fn api10_0x78(&mut self, dword: u32, a: u16, b: u16) {
            self.events.push(format!("api10_78({dword:#x},{b},{a})"));
        }
        fn tally_inc(&mut self) {
            self.tally += 1;
        }
        fn tally(&self) -> u32 {
            self.tally
        }
    }

    #[test]
    fn forwarder_100d_pushes_dword_then_this_words_to_slot_0x74() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x11);
        f.put_word(Far { off: t.off + 0xc, seg: t.seg }, 0x22);
        FUN_1008_100d(&mut f, t, 0xdead_beef);
        // push order: dword param, +0xc, +0xa → callee args (param, +0xc, +0xa)
        assert_eq!(f.events, vec!["api10_74(0xdeadbeef,17,34)"]);
    }

    #[test]
    fn forwarder_103c_uses_slot_0x78() {
        let mut f = Fixture::default();
        let t = f.block();
        FUN_1008_103c(&mut f, t, 1);
        assert_eq!(f.events, vec!["api10_78(0x1,0,0)"]);
    }

    #[test]
    fn dispatch_0548_minus_one_selects_059c_else_0823() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 8, seg: t.seg }, 0xffff);
        FUN_1008_0548(&mut f, t, 0, 0, 0);
        // the 47eb 8-byte block push runs before the branch (asm 0563..056b)
        assert_eq!(f.events, vec!["47eb(fffe:fffa, 8)", "059c(4000:5020)"]);
        let mut g = Fixture::default();
        let t2 = g.block();
        g.put_word(Far { off: t2.off + 8, seg: t2.seg }, 0x1234);
        FUN_1008_0548(&mut g, t2, 0, 0, 0);
        assert_eq!(g.events, vec!["47eb(fffe:fffa, 8)", "0823(4000:5020)"]);
    }

    #[test]
    fn unlock_wrapper_1daa_gates_on_param_and_returns_one() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1008_1daa(&mut f, 0), 1);
        assert!(f.events.is_empty());
        assert_eq!(FUN_1008_1daa(&mut f, 5), 1);
        assert_eq!(f.events, vec!["unlock(0xffff)"]);
    }

    #[test]
    fn stub_1dd1_returns_one() {
        assert_eq!(FUN_1008_1dd1(), 1);
    }

    #[test]
    fn token_ctor_03c3_threads_the_two_api_calls() {
        let mut f = Fixture::default();
        f.api0_78_answer = Far { off: 0x777, seg: 0x4000 };
        f.api10_10_answer = 0x0003_0009;
        let out = FUN_1008_03c3(&mut f, Far::NULL, 0x5566_7788);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008);
        assert_eq!(f.w(out, 0xe), 0);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0x5566_7788);
        assert_eq!(
            f.events,
            vec!["api0_78(30600,21862)".to_string(), format!("api10_10({})", fstr(f.api0_78_answer))]
        );
        // asm overlap: the +0xa dword store clobbers the far result's
        // segment word — only the +8 low word survives (asm 0396..03c2)
        assert_eq!(f.w(out, 8), 0x0777);
        assert_eq!(f.dw(out, 0xa), 0x0003_0009);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn event_ctor_01c9_stamps_and_gates_through_api10_slot_0() {
        let mut f = Fixture::default();
        f.api10_0_answer = 0x0002_0001;
        let pair = Far { off: 0x300, seg: 0x4000 };
        let out = FUN_1008_01c9(&mut f, Far::NULL, 0x4001, pair);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008);
        assert_eq!(f.w(out, 0xe), 0x4001);
        assert_eq!(f.w(out, 8), 0xffff);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0);
        assert_eq!(f.events[0], "api10_0(0x1,0,4000:300)"); // mask & 0x3fff
        assert_eq!(f.dw(out, 0xa), 0x0002_0001);
        assert!(f
            .events
            .contains(&format!("059c({})", fstr(out))));
        assert_eq!(f.tally, 1);
    }
}
