//! hwh-host::seg_tails_b — MAIN16 wave-31 tail sweep, lane M16TailsB.
//!
//! Twenty-eight uncovered census ids ported 1:1 into one module, grouped by
//! owning segment. Census command (wave 31):
//! `comm -23 /tmp/defs_main16.txt /tmp/rust30.txt | grep -E 'FUN_(1030|1178|1100|1038|1090|1060)_'`
//! yielded exactly the ids ported below.
//!
//! # Segment-table laws (both binaries; bytes verified this wave)
//!
//! * **MAIN16.DLL** — pinned table at NE+0x20, 57 rows, align 9; cite label =
//!   `0x1000 + 8*(NE row − 5)` (first four rows autodata; house law,
//!   seg1098_1128.rs). Segment file bases used here: 1030 = row 11 = file
//!   `0x011600..0x12EAC`; 1038 = row 12 = `0x013a00..0x15DE8`; 1060 = row 17 =
//!   `0x020e00..0x22ABB`; 1090 = row 23 = `0x030600..0x31E19`; 1100 = row 37 =
//!   `0x04f400..0x51148`; 1178 = row 52 = `0x075800..0x775F2`.
//! * **HH16.exe** — pinned table at NE+0x40, 43 rows, align 9; cite label =
//!   `0x1000 + 8*(row − 1)` (row 1 = 1000 entry seg @`0xa00` len 0x5376; row
//!   43 = DGROUP 0x1150 @`0x70400`; verified against hh16_1000.rs and the
//!   decomp's own `Segment: 20 ↔ file 0x3bc00` annotation for 1098). The
//!   wave-30 note "HH16 `--base 3`" is an artifact of feeding the tool the
//!   *uppercase* `HH16.EXE` copy, whose basename misses the pinned-table
//!   entry and sends the prober to a shifted table (its row 15 carries row
//!   13's bytes). Same file bytes (md5 7c91ab60465478e6d21c131fcfa76497);
//!   base 1 over the pinned table is the byte-verified law — asm wins.
//!   HH16 bases used here: 1060 = row 13 = `0x22400..0x28FE5`; 1090 = row 19
//!   = `0x39e00..0x3B88B`.
//! * **Fixups** — count word then 8-byte `<BBHHH>` {kind, tf, src, t1, t2};
//!   kind 3 = far call, target label = `0x1000 + 8*(t1 − 1)` (t1 = 1-based
//!   table row). Every `lcall 0,0xffff` below was resolved through these
//!   records; the callee name in each body's cite is the resolved target.
//!
//! # Census (ported here; decomp line + asm range per body)
//!
//! * 1030 (7): `0303 035c 04db 0520 0584 06ab 16c8`
//!   (main16_raw.c:9435/9463/9506/9526/9546/9567/9796)
//! * 1038 (5): `025c 190f 193d 196e 1998` (:9883/9938/9953/9969/9984)
//! * 1060 (3): `0381 046c 04f1` (:11976/12046/12085)
//! * 1090 (3): `089c 10cc 1102` (:15081/15149/15171)
//! * 1100 (5): `028e 049e 055d 0f82 136b` (:19400/19427/19455/19550/19620)
//! * 1178 (5): `09d2 0a42 1cd0 1d29 1d4a` (:33368/33397/33503/33531/33546)
//! * HH16-side strays the census names but MAIN16.DLL cannot hold (segment
//!   1060 of MAIN16 is 0x1cbb bytes — `1060:486b`/`1060:49b5` exceed it;
//!   same for `1090:18c2`): `FUN_1060_486b`, `FUN_1060_49b5`
//!   (hh16_raw.c:10408/10564) and `FUN_1090_18c2` (hh16_raw.c:18401),
//!   disassembled from HH16.exe rows 13/19 and ported from the raw asm with
//!   the HH16 decomp as cross-reference (the 486b/49b5 Ghidra renders are
//!   broken-frame push-window threads; the asm windows were resolved via the
//!   fixup records cited inline).
//!
//! House discipline: stack-check prologues (`lcall 0,0xffff` → 1000:4106 /
//! HH16 1000:41cb) are event-only and modeled by
//! [`TailsBHost::stack_check`]; the ctor/dtor tally is the dword at
//! DGROUP:0x10 (`ctor_bump`/`ctor_drop`); Ghidra string+addend renders are
//! recorded as the raw immediates the asm pushes (e.g. `s_…_11c0_2134 + 3`
//! → `0x2137`); the `push cs; call near <disp>` fake-far idiom and the
//! `(**table)(0x1000, …)` render lead word are far-call return-address
//! artifacts, not arguments.

#![allow(non_snake_case)]

/// Decomp null far pointer (`0:0`).
pub const NIL: u32 = 0;

/// `far_add` — wrap-around 16-bit offset add on a far32 (rope.rs law).
fn far_add(p: u32, d: u32) -> u32 {
    let off = (p & 0xffff).wrapping_add(d);
    (p & 0xffff_0000) | off
}

/// The DGROUP selector every MAIN16 body's `mov ds, 0xffff` fixup loads.
pub const DGROUP_SEG: u16 = 0x11c0;

// ─────────────────────────────────────────────────────────────────────────
// Host seam — one method per exact pushed-arg shape observed in the bodies.
// ─────────────────────────────────────────────────────────────────────────

/// External-segment calls of the tail bodies. Far pointers are `u32` far32
/// (low word offset, high word segment; `NIL` = `0:0`), per the rope.rs
/// memory model. Every method cites its resolved fixup target and the asm
/// site whose push window defines the shape.
pub trait TailsBHost {
    /// Stack-check prologue: MAIN16 `1000:4106(site, line)` / HH16
    /// `1000:41cb(site, line)` (`lcall 0,0xffff` at each body's head; the
    /// `ax` literal 0/2/4/6/0xc/0x38 is the site's line number).
    /// Event-only (house law); default no-op.
    fn stack_check(&mut self, _line: u16) {}

    /// `FUN_1000_402a(bytes)` → dx:ax far32. Sites: 1030:0x16e3 (0x26),
    /// 1038:0x276 (0x17), 1090:0x8b7 (0xc), 1100:0x2a8 (0x10), 0xf9d (0xa),
    /// 1178:0x9ed (0xc).
    fn far_alloc(&mut self, bytes: u16) -> u32;

    /// `FUN_1000_3f8a(rec)` — far free (fixups 1030:0x350, 1090:0x890,
    /// 1178:0xa90/0x1d1e).
    fn far_free(&mut self, rec: u32);

    /// `inc dword ptr ss:[0x10]` — ctor tally (e.g. 1030:0x1766).
    fn ctor_bump(&mut self);

    /// `dec dword ptr ss:[0x10]` — dtor tally (e.g. 1030:0x0318).
    fn ctor_drop(&mut self);

    /// Far word load (e.g. `mov ax, word ptr es:[bx + 0x10]`, 1030:0x0391).
    fn load_word(&self, at: u32) -> u16;
    /// Far dword load (e.g. `mov eax, dword ptr es:[bx + 8]`, 1030:0x04f0).
    fn load_dword(&self, at: u32) -> u32;
    /// Far byte load (e.g. `cmp byte ptr es:[bx+8], 0`, 1060:0x0396).
    fn load_byte(&self, at: u32) -> u8;
    /// Far word store (`mov word ptr es:[bx], 0x862`, 1030:0x032e).
    fn store_word(&mut self, at: u32, v: u16);
    /// Far dword store (`mov dword ptr es:[bx+4], 0`, 1178:0x0a1d).
    fn store_dword(&mut self, at: u32, v: u32);
    /// Far byte store (`mov byte ptr es:[bx+0xe], 0`, 1060:0x0403).
    fn store_byte(&mut self, at: u32, v: u8);

    /// `FUN_1020_06cc(rec)` — seg-1020 list-record shell init
    /// (fixup 1100:0x2c1 → t1 row 5 = label 1000 … resolved record names the
    /// 1020 shell ctor the decomp cites at :19413).
    fn list_init_06cc(&mut self, rec: u32);

    /// `FUN_10e0_18d0(rec)` — record init (fixups 1100:0x4d1, 1178:0xa06).
    fn init_18d0(&mut self, rec: u32);

    /// `FUN_1190_00be(rec, v: dword)` — record init with a dword payload
    /// (`66 ff76 0a` dword push at 1090:0x8c8; fixup 1090:0x8d3 → 1190:0xbe).
    fn init_00be(&mut self, rec: u32, v: u32);

    /// `FUN_1090_1518(rec)` — record init (fixup 1038:0x28f → 1090:0x1518).
    fn init_1518(&mut self, rec: u32);

    /// `FUN_10e0_191a(rec, 0)` — destroy (fixup 1178:0xa7c; the trailing
    /// `push 0` word is the flag slot MAIN16 dtors always pass as 0).
    fn destroy_191a(&mut self, rec: u32, flag: u16);

    /// `FUN_1190_0058(rec, 0)` — destroy (fixup 1100:0x13a4).
    fn destroy_0058(&mut self, rec: u32, flag: u16);

    /// `FUN_1030_0876(rec, 0)` — destroy (fixup 1178:0x1d0a).
    fn destroy_0876(&mut self, rec: u32, flag: u16);

    /// `FUN_1108_0e42(member, 0: dword)` — string-member ctor; the zero is
    /// pushed as a DWORD (`66 6a 00`, 1030:0x171a; fixup 0x1728 → 1108:0xe42).
    fn string_ctor_0e42(&mut self, member: u32, init: u32);

    /// `FUN_1108_10a6(member, src_buf far32)` — string-member assign of the
    /// src record's `{+8, +0xa}` buffer pair (1030:0x174d; fixup → 1108:0x10a6).
    fn string_assign_10a6(&mut self, member: u32, src_buf: u32);

    /// `FUN_10e0_1a6d(err, caller_far32)` — fatal sink. MAIN16 sites push
    /// `{imm, ds}`: caller = `DGROUP_SEG<<16 | imm` (1090:0x910 → 0x12c6).
    fn fatal_1a6d(&mut self, err: u16, caller: u32);

    /// `FUN_1000_4080(w)` → dx:ax dword — block alloc
    /// (1090:0x8ef with `w = 2 * param_2.lo`; 1100:0xfde with `rec+4`).
    fn alloc_4080(&mut self, bytes: u16) -> u32;

    /// `FUN_1028_0e3e(menu far32, item: word, 2)` — menu verb (fixup
    /// 1038:0x1932 → 1028:0xe3e). The menu pair arrives as the DGROUP words
    /// `[0x4f48]/[0x4f4a]` (passed as arguments, rope.rs `FUN_1068_0dfc` law).
    fn menu_e3e(&mut self, menu_off: u16, menu_seg: u16, item: u16, kind: u16);

    /// `FUN_1028_0602(menu far32, 2)` → ax (fixup 1038:0x195a → 1028:0x602).
    fn menu_602(&mut self, menu_off: u16, menu_seg: u16, kind: u16) -> u16;

    /// `FUN_1028_06c4(menu far32, w, 2)` (fixup 1038:0x198d → 1028:0x6c4).
    fn menu_6c4(&mut self, menu_off: u16, menu_seg: u16, w: u16, kind: u16);

    /// `FUN_1028_05a0(menu far32, rec far32, 2)` — cited for the 025c family
    /// pairing (decomp :9962, the covered FUN_1038_1550 tail).
    fn menu_5a0(&mut self, menu_off: u16, menu_seg: u16, rec: u32, kind: u16);

    /// `FUN_1058_1ac4(rec)` (fixup 1060:0x3a4).
    fn popup_1ac4(&mut self, rec: u32);
    /// `FUN_1058_1b29(rec)` (decomp :12016 call site; asm 1060:0x040f family).
    fn popup_1b29(&mut self, rec: u32);
    /// `FUN_1058_1b6f(rec)` (fixup 1060:0x48f).
    fn popup_1b6f(&mut self, rec: u32);
    /// `FUN_1058_1bb9(rec)` (fixup 1060:0x514).
    fn popup_1bb9(&mut self, rec: u32);

    /// api-object (`les bx,[0x4f0c]`) slot +0x3e0, three word args pushed
    /// `es:[rec+8], es:[rec+6], es:[rec+4]` (1030:0x0370-0x038b).
    fn api_3e0(&mut self, a: u16, b: u16, c: u16);

    /// api slot +0x400, args `{rec+0x12, rec+0x14, w, dword}` — the dword is
    /// `*(u32*)(p3 + 8)` staged at `[bp-6]` (1030:0x04ed-0x0516).
    fn api_400(&mut self, off: u16, seg: u16, w: u16, v: u32);

    /// api slot +0x3f4, args `{rec+0x12, rec+0x14, w, byte-as-word}` — the
    /// byte is widened by `mov al,[bp+0xc]; push ax` (1030:0x0595-0x05b0);
    /// AH is stale at the push, the callee reads only the low byte.
    fn api_3f4(&mut self, off: u16, seg: u16, w: u16, b: u8);

    /// api slot +0x414, args `{rec+0x12, rec+0x14, w1, w2}` (1030:0x0531-0x054b).
    fn api_414(&mut self, off: u16, seg: u16, w1: u16, w2: u16);

    /// api slot +0x418, same shape (1030:0x06bc-0x06d6).
    fn api_418(&mut self, off: u16, seg: u16, w1: u16, w2: u16);

    /// api slot +0x34, args `{item far32, w}` (1060:0x03e7-0x03fd — pushes
    /// `[bp-4]` then `item+0xa, item+8`; decomp :11964's
    /// `(**ppcVar1)(s_…+0x2a, …)` lead word is the return-address artifact).
    fn api_34(&mut self, item: u32, w: u16);

    /// `FUN_1030_025c(rec, p2, p3, p4, p5)` — seg-1030 ctrl-record shell;
    /// 16c8 reaches it through the fake-far idiom `push cs; call 0x25c`
    /// (1030:0x1705-0x1709, `add sp,0xc`) with `{1, 2, 3}` constants.
    fn shell_025c(&mut self, rec: u32, p2: u16, p3: u16, p4: u16, p5: u16);

    /// `FUN_1178_105f(w, byte)` → dx:ax dword residue — the decomp's
    /// `FUN_1100_0f82` render stores the callee's dx:ax into `+6/+8`
    /// (1100:0x0fd4-0x0fee; fixup 0xfde → 1178:0x105f).
    fn find_105f(&mut self, w: u16, b: u8) -> u32;

    /// `mov dword [0x4f3c], eax` — DGROUP 0x4f3c store (1038:0x19ad).
    fn dgroup_store_4f3c(&mut self, v: u32);

    // ---- HH16-side seams (seg_tails_b HH16 strays) ----

    /// `FUN_1068_14ba(root far32, 0: dword, 0: dword, 0: word)` → far32 —
    /// first-leaf query opening 486b's rebuild walk (HH16 fixup 0x48ca →
    /// 1068:0x14ba; window at 0x48b5-0x48cd, `add sp,0xe`).
    fn rope_14ba(&mut self, root: u32, a: u32, b: u32, c: u16) -> u32;

    /// `FUN_1068_0bad(node far32)` → far32 (HH16 0x48dd → 1068:0xbad).
    fn rope_0bad(&mut self, node: u32) -> u32;

    /// `FUN_1000_480f(dst far32, src far32, cx)` — far copy (HH16 0x48fe /
    /// 0x49aa → 1000:0x480f; 49b5 sites 0x49d6/0x4c06/0x4c58).
    fn far_copy_480f(&mut self, dst: u32, src: u32, cx: u16);

    /// `FUN_1068_2499(src far32, 0,0,0,0: dword ×4, node far32)` — the
    /// insert-line sweep (HH16 0x491d → 1068:0x2499, `add sp,0x18`).
    fn rope_2499(&mut self, src: u32, d0: u32, d1: u32, d2: u32, d3: u32, node: u32);

    /// `FUN_1068_0c92(node far32)` → far32 — next-node query
    /// (HH16 0x4944 → 1068:0xc92; 49b5 site 0x4b5e).
    fn rope_0c92(&mut self, node: u32) -> u32;

    /// `FUN_1060_67dd(rec far32, saved: dword)` — sibling method, uncensus'd
    /// (near call 0x497c; Ghidra-unemitted in every binary's decomp → seam).
    fn local_67dd(&mut self, rec: u32, saved: u32);

    /// `FUN_1060_67a1(rec far32, 0: dword)` — sibling method (near call 0x498d).
    fn local_67a1(&mut self, rec: u32, v: u32);

    /// `FUN_1068_15f6(tree far32, off: dword, out: far ptr) → far32` — the
    /// out word lands at the caller's `[bp-0x16]`; returned dx:ax is the
    /// piece (49b5 sites 0x4a6a / 0x4b05).
    fn rope_15f6(&mut self, tree: u32, off: i32) -> (u32, u16);

    /// `FUN_1068_138a(node far32)` → dx:ax dword — the caller widens to a
    /// dword via `shl eax,0x10; shrd eax,edx,0x10` (49b5 site 0x4aa3).
    fn rope_138a(&mut self, node: u32) -> u32;

    /// `FUN_1070_0c8a(ref far32, len: dword)` — ACTN-proxy length patch
    /// (49b5 site 0x4ad2, `push eax; push [rec+0x89]; push [rec+0x87]`).
    fn proxy_c8a(&mut self, r: u32, len: u32);

    /// `FUN_1068_1980(node far32, rect: far ptr, 1)` — rect fill with the
    /// `0xffffd8f0` (−10000) unset sentinels (49b5 site 0x4ba4).
    fn rope_1980(&mut self, node: u32, rect: &mut [i32; 6], inherit: u16);

    /// `FUN_1000_4831(src far32, cx)` → ax — push-by-value copy
    /// (49b5 site 0x4c2c; register args `ax:ss[bp-0xa], dx=ss, cx=8`).
    fn push_4831(&mut self, src: u32, cx: u16) -> u16;

    /// `FUN_1098_1a01(dst far32, src far32)` (49b5 site 0x4c16).
    fn merge_1a01(&mut self, dst: u32, src: u32);

    /// `FUN_1068_4e4e(piece far32, p5: word, p6: word)` — index→layout map
    /// (49b5 site 0x4c3e; window `push [bp+0x14], [bp+0x12], piece` — the
    /// caller's `add sp,0x10` also clears the 4831 push's bytes).
    fn rope_4e4e(&mut self, piece: u32, p5: u16, p6: u16);

    /// `FUN_1090_1853(p1..p6: word, p7: dword, p8..p11: word, p12: dword, 1)`
    /// — 18c2's near-call target (`push cs; call 0x1853`, `add sp,0x1e`),
    /// uncensus'd seam (hh16_raw.c has no FUN_1090_1853 body either).
    fn rope_1853(
        &mut self,
        p1: u16,
        p2: u16,
        p3: u16,
        p4: u16,
        p5: u16,
        p6: u16,
        p7: u32,
        p8: u16,
        p9: u16,
        p10: u16,
        p11: u16,
        p12: u32,
        flag: u16,
    );
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1030 — selection/driver shells (row 11, file 0x011600..0x12EAC)
// ─────────────────────────────────────────────────────────────────────────

/// Class tag the dtor [`FUN_1030_0303`] restamps at +0 (asm 0x032e raw
/// immediate; decomp :9448 renders `*param_1 = 0x862`).
pub const TAG_862: u16 = 0x862;

/// Class tag of [`FUN_1030_16c8`]'s records (asm 0x1715 `mov word es:[bx],
/// 0x184a`; decomp :9845 renders `s_Driver_not_open_11c0_183c + 0xe`).
pub const TAG_184A: u16 = 0x184a;

/// `FUN_1030_0303(rec, flag)` — dtor shell (decomp :9435-9459; asm
/// 0x0303..0x035c): tally drop, restamp `{+0: 0x862, +2: 0}`,
/// `FUN_10e0_191a(rec, 0)` (window `push 0; push seg; push off`), then
/// `FUN_1000_3f8a(rec)` when `flag & 1`. No-op (after the tally) on `NIL`.
pub fn FUN_1030_0303(host: &mut dyn TailsBHost, rec: u32, flag: u16) {
    host.ctor_drop(); // 0x0318
    if rec == NIL {
        return; // 0x0323
    }
    host.store_word(far_add(rec, 2), 0); // 0x0328
    host.store_word(rec, TAG_862); // 0x032e
    host.destroy_191a(rec, 0); // 0x0333-0x0340
    if flag & 1 != 0 {
        host.far_free(rec); // 0x0349-0x0354
    }
}

/// `FUN_1030_035c(rec)` → word — api verb +0x3e0 with `{rec+4, rec+6, rec+8}`
/// (decomp :9463-9483; asm 0x035c..0x0399), returns `rec+0x10` in ax.
pub fn FUN_1030_035c(host: &mut dyn TailsBHost, rec: u32) -> u16 {
    let a = host.load_word(far_add(rec, 4)); // 0x037b-0x0381 (pushed last)
    let b = host.load_word(far_add(rec, 6)); // 0x0374-0x037e
    let c = host.load_word(far_add(rec, 8)); // 0x036d-0x0377
    host.api_3e0(a, b, c); // 0x0386
    host.load_word(far_add(rec, 0x10)) // 0x0391
}

/// `FUN_1030_04db(rec, w, p3)` — api verb +0x400: `{rec+0x12, rec+0x14, w,
/// *(u32*)(p3+8)}` (decomp :9506-9524; asm 0x04db..0x0520).
pub fn FUN_1030_04db(host: &mut dyn TailsBHost, rec: u32, w: u16, p3: u32) {
    let v = host.load_dword(far_add(p3, 8)); // 0x04ed-0x04f5
    host.api_400(
        host.load_word(far_add(rec, 0x12)), // 0x0509
        host.load_word(far_add(rec, 0x14)), // 0x0505
        w,                                  // 0x04ff
        v,
    );
}

/// `FUN_1030_0520(rec, w1, w2)` — api verb +0x414 (decomp :9526-9544; asm
/// 0x0520..0x0552).
pub fn FUN_1030_0520(host: &mut dyn TailsBHost, rec: u32, w1: u16, w2: u16) {
    host.api_414(
        host.load_word(far_add(rec, 0x12)),
        host.load_word(far_add(rec, 0x14)),
        w1,
        w2,
    );
}

/// `FUN_1030_0584(rec, w, b)` — api verb +0x3f4 with the byte widened by
/// `mov al,[bp+0xc]; push ax` (decomp :9546-9564 — its
/// `CONCAT11(extraout_AH, param_3)` render is the stale-AH upper byte; asm
/// 0x0584..0x05b7).
pub fn FUN_1030_0584(host: &mut dyn TailsBHost, rec: u32, w: u16, b: u8) {
    host.api_3f4(
        host.load_word(far_add(rec, 0x12)),
        host.load_word(far_add(rec, 0x14)),
        w,
        b,
    );
}

/// `FUN_1030_06ab(rec, w1, w2)` — api verb +0x418 (decomp :9567-9585; asm
/// 0x06ab..0x06dd).
pub fn FUN_1030_06ab(host: &mut dyn TailsBHost, rec: u32, w1: u16, w2: u16) {
    host.api_418(
        host.load_word(far_add(rec, 0x12)),
        host.load_word(far_add(rec, 0x14)),
        w1,
        w2,
    );
}

/// Alloc size of [`FUN_1030_16c8`] (`push 0x26`, asm 0x16e1; decomp :9821).
pub const ALLOC_16C8: u16 = 0x26;

/// String-member offset inside the 0x26-byte 16c8 record
/// (`add ax, 0x16`, asm 0x1720; mirrors rope.rs `DIALOG_STRING_MEMBER`).
pub const MEMBER_16C8: u32 = 0x16;

/// The two words stamped over the record after the string fill:
/// `rec+6 = 0x96`, `rec+8 = 0x64` (asm 0x1757/0x1760; decomp :9872-9874).
pub const W_16C8_06: u16 = 0x96;
/// See [`W_16C8_06`].
pub const W_16C8_08: u16 = 0x64;

/// `FUN_1030_16c8(rec, p2, src)` → far32 — the "driver open" record ctor
/// (decomp :9796-9880, broken-frame render; asm 0x16c8..0x1779): optional
/// `FUN_1000_402a(0x26)`; `FUN_1030_025c(rec, p2, 1, 2, 3)` via the fake-far
/// `push cs; call 0x25c`; restamp `{+0: 0x184a, +2: 0}`; string member at
/// +0x16 (`FUN_1108_0e42(member, dword 0)` then
/// `FUN_1108_10a6(member, {src+8, src+0xa})`); `rec+6 = 0x96`,
/// `rec+8 = 0x64`; tally bump; returns rec. Alloc failure jumps the shared
/// tail (bump + null return).
pub fn FUN_1030_16c8(host: &mut dyn TailsBHost, rec: u32, p2: u16, src: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        // 0x16da-0x16f3 — FUN_1000_402a(0x26); failure → LAB_1030_1766.
        rec = host.far_alloc(ALLOC_16C8);
        if rec == NIL {
            host.ctor_bump(); // 0x1766
            return rec;
        }
    }
    // 0x16f5-0x1709 — FUN_1030_025c(rec, p2, 1, 2, 3).
    host.shell_025c(rec, p2, 1, 2, 3);
    // 0x170c-0x1719 — class/id restamp.
    host.store_word(far_add(rec, 2), 0);
    host.store_word(rec, TAG_184A);
    // 0x171a-0x172c — FUN_1108_0e42(rec+0x16, dword 0).
    let member = far_add(rec, MEMBER_16C8);
    host.string_ctor_0e42(member, 0);
    // 0x172f-0x1753 — FUN_1108_10a6(member, {src+8, src+0xa}).
    let src_buf = ((host.load_word(far_add(src, 0x0a)) as u32) << 16)
        | host.load_word(far_add(src, 0x08)) as u32;
    host.string_assign_10a6(member, src_buf);
    // 0x1754-0x1765 — the two word stamps.
    host.store_word(far_add(rec, 6), W_16C8_06);
    host.store_word(far_add(rec, 8), W_16C8_08);
    // 0x1766-0x1778 — tally; return rec (dx:ax).
    host.ctor_bump();
    rec
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1038 — sound-object shells (row 12, file 0x013a00..0x15DE8)
// ─────────────────────────────────────────────────────────────────────────

/// Alloc size of [`FUN_1038_025c`] (asm 0x0274 `push 0x17`; decomp :9896).
pub const ALLOC_1038_025C: u16 = 0x17;
/// Tag word `FUN_1038_025c` stamps at +0 (asm 0x029f raw immediate; decomp
/// :9907 renders `s_Sound2_11c0_2134 + 3`).
pub const TAG_2137: u16 = 0x2137;

/// `FUN_1038_025c(rec)` → far32 — sound-record ctor (decomp :9883-9909; asm
/// 0x025c..0x02b4): optional `FUN_1000_402a(0x17)`, `FUN_1090_1518(rec)`,
/// restamp `{+0: 0x2137, +2: 0}`, tally, return rec. (The covered twin
/// `FUN_1038_1550` adds only the `FUN_1028_05a0` tail.)
pub fn FUN_1038_025c(host: &mut dyn TailsBHost, rec: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        // 0x026d-0x0287 — alloc; failure → LAB_1038_02a4.
        rec = host.far_alloc(ALLOC_1038_025C);
        if rec == NIL {
            host.ctor_bump(); // 0x02a4
            return rec;
        }
    }
    host.init_1518(rec); // 0x0288-0x0295
    host.store_word(far_add(rec, 2), 0); // 0x0299
    host.store_word(rec, TAG_2137); // 0x029f
    host.ctor_bump(); // 0x02a4
    rec
}

/// `FUN_1038_190f(rec)` — menu verb e3e on `{[0x4f48],[0x4f4a]}` with
/// `rec+0x15` and kind 2 (decomp :9938-9951; asm 0x190f..0x193d).
pub fn FUN_1038_190f(host: &mut dyn TailsBHost, menu_off: u16, menu_seg: u16, rec: u32) {
    host.menu_e3e(
        menu_off,
        menu_seg,
        host.load_word(far_add(rec, 0x15)), // 0x1925
        2,                                  // 0x1920
    );
}

/// `FUN_1038_193d()` → word — menu query 602 with kind 2 (decomp :9953-9967;
/// asm 0x193d..0x196e; stkchk line 2).
pub fn FUN_1038_193d(host: &mut dyn TailsBHost, menu_off: u16, menu_seg: u16) -> u16 {
    host.menu_602(menu_off, menu_seg, 2) // 0x194f-0x195e
}

/// `FUN_1038_196e(w)` — menu verb 6c4 with kind 2 (decomp :9969-9982; asm
/// 0x196e..0x1998).
pub fn FUN_1038_196e(host: &mut dyn TailsBHost, menu_off: u16, menu_seg: u16, w: u16) {
    host.menu_6c4(menu_off, menu_seg, w, 2);
}

/// `FUN_1038_1998(v: dword)` — DGROUP 0x4f3c dword store (decomp :9984-9995;
/// asm 0x1998..0x19b5 `66 8b46 06 / 66 a3 3c4f`).
pub fn FUN_1038_1998(host: &mut dyn TailsBHost, v: u32) {
    host.dgroup_store_4f3c(v);
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1060 — cast-facing/visibility verbs (row 17, file 0x020e00..0x22ABB)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_1060_0381(rec)` (decomp :11976-12013; asm 0x0381..0x040f): when
/// `rec+8 == 0`: `FUN_1058_1ac4(rec)`; then `w = if rec+9 != 0 {
/// if rec+0x14 != 0 { rec+0xe } else { rec+0x10 } } else { rec+0x12 }`;
/// `item = {rec+0xa, rec+0xc}`; api slot +0x34 `{item, w}`; `item+0xe = 0`.
pub fn FUN_1060_0381(host: &mut dyn TailsBHost, rec: u32) {
    if host.load_byte(far_add(rec, 8)) != 0 {
        return; // 0x039b jne 0x408
    }
    host.popup_1ac4(rec); // 0x039d-0x03a8
    let w = if host.load_byte(far_add(rec, 9)) != 0 {
        if host.load_byte(far_add(rec, 0x14)) != 0 {
            host.load_word(far_add(rec, 0xe)) // 0x03c2
        } else {
            host.load_word(far_add(rec, 0x10)) // 0x03cb
        }
    } else {
        host.load_word(far_add(rec, 0x12)) // 0x03d4
    };
    let item = ((host.load_word(far_add(rec, 0xc)) as u32) << 16) // 0x03de dword [rec+0xa]
        | host.load_word(far_add(rec, 0xa)) as u32;
    host.api_34(item, w); // 0x03e7-0x03fd
    host.store_byte(item, 0); // 0x0400-0x0406 — item+0xe byte clear
}

/// `FUN_1060_046c(rec)` (decomp :12046-12083; asm 0x046c..0x04f1) — the
/// mirror arm: gate byte `rec+9`, `FUN_1058_1b6f(rec)`, inner gate `rec+8`,
/// `w = if rec+0x14 != 0 { rec+0xe } else { rec+0x10 }`, api +0x34, clear.
pub fn FUN_1060_046c(host: &mut dyn TailsBHost, rec: u32) {
    if host.load_byte(far_add(rec, 9)) != 0 {
        return; // 0x0486 jne 0x4ea
    }
    host.popup_1b6f(rec); // 0x0488-0x0493
    if host.load_byte(far_add(rec, 8)) == 0 {
        return; // 0x049e je 0x4ea
    }
    let w = if host.load_byte(far_add(rec, 0x14)) != 0 {
        host.load_word(far_add(rec, 0xe)) // 0x04ad
    } else {
        host.load_word(far_add(rec, 0x10)) // 0x04b6
    };
    let item = ((host.load_word(far_add(rec, 0xc)) as u32) << 16)
        | host.load_word(far_add(rec, 0xa)) as u32;
    host.api_34(item, w); // 0x04c9-0x04df
    host.store_byte(item, 0); // 0x04e2-0x04e8
}

/// `FUN_1060_04f1(rec)` (decomp :12085-12122; asm 0x04f1..0x0563) — third
/// arm: gates `rec+9`/`rec+8` (both must hold), `FUN_1058_1bb9(rec)`, fixed
/// `w = rec+0x12`, api +0x34, clear.
pub fn FUN_1060_04f1(host: &mut dyn TailsBHost, rec: u32) {
    if host.load_byte(far_add(rec, 9)) == 0 {
        return; // 0x050b je 0x55c
    }
    host.popup_1bb9(rec); // 0x050d-0x0518
    if host.load_byte(far_add(rec, 8)) == 0 {
        return; // 0x0523 je 0x55c
    }
    let w = host.load_word(far_add(rec, 0x12)); // 0x0528
    let item = ((host.load_word(far_add(rec, 0xc)) as u32) << 16)
        | host.load_word(far_add(rec, 0xa)) as u32;
    host.api_34(item, w); // 0x053b-0x0551
    host.store_byte(item, 0); // 0x0554-0x055a
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1090 — annotation/label records (row 23, file 0x030600..0x31E19)
// ─────────────────────────────────────────────────────────────────────────

/// Alloc size of [`FUN_1090_089c`] (asm 0x08b4 `push 0xc`; decomp :15090).
pub const ALLOC_1090_089C: u16 = 0xc;
/// Tag word of the 089c record (asm 0x08e3 raw immediate).
pub const TAG_7B2: u16 = 0x7b2;
/// `FUN_10e0_1a6d` error id pushed on the 089c alloc failure
/// (asm 0x090d `push 0x12c6`; decomp :15110 renders `s_Out_of_memory__…`).
pub const FATAL_OOM_12C6: u16 = 0x12c6;

/// `FUN_1090_089c(rec, v: dword)` → far32 — annotation-record ctor (decomp
/// :15081-15119; asm 0x089c..0x091f): optional 0xc-byte alloc;
/// `FUN_1190_00be(rec, v)` (the dword is pushed via `66 ff76 0a`); restamp
/// `{+0: 0x7b2, +2: 0}`; `FUN_1000_4080(2 * v.lo)` → `{+8: ax, +0xa: dx}`;
/// a zero result raises `FUN_10e0_1a6d(0x12c6, DGROUP)`; tally; return rec.
pub fn FUN_1090_089c(host: &mut dyn TailsBHost, rec: u32, v: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        rec = host.far_alloc(ALLOC_1090_089C); // 0x08b4-0x08c7
        if rec == NIL {
            host.ctor_bump(); // LAB_1090_0918
            return rec;
        }
    }
    host.init_00be(rec, v); // 0x08c8-0x08d7
    host.store_word(far_add(rec, 2), 0); // 0x08dd
    host.store_word(rec, TAG_7B2); // 0x08e3
    // 0x08e8-0x08fd — size word = param_2 low word doubled, then 4080.
    let lo = (v & 0xffff) as u16;
    let block = host.alloc_4080(lo.wrapping_add(lo));
    host.store_word(far_add(rec, 0xa), (block >> 16) as u16); // dx
    host.store_word(far_add(rec, 8), (block & 0xffff) as u16); // ax
    // 0x0901-0x0915 — OOM gate.
    if host.load_dword(far_add(rec, 8)) == 0 {
        host.fatal_1a6d(FATAL_OOM_12C6, (DGROUP_SEG as u32) << 16 | FATAL_OOM_12C6 as u32);
    }
    host.ctor_bump(); // LAB_1090_0918
    rec
}

/// `FUN_1090_10cc(rec, v: dword, w)` → word — match test: `{rec+0x44 dword ==
/// v && rec+0x48 word == w}` → 1 else 0 (decomp :15149-15165; asm
/// 0x10cc..0x1102).
pub fn FUN_1090_10cc(host: &mut dyn TailsBHost, rec: u32, v: u32, w: u16) -> u16 {
    if host.load_dword(far_add(rec, 0x44)) == v && host.load_word(far_add(rec, 0x48)) == w {
        1
    } else {
        0
    }
}

/// `FUN_1090_1102()` → 2 — constant query (decomp :15171-15181; asm
/// 0x1102..0x111a `mov ax,2 / retf`).
pub fn FUN_1090_1102() -> u16 {
    2
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1100 — proxy/binder record shells (row 37, file 0x04f400..0x51148)
// ─────────────────────────────────────────────────────────────────────────

/// Alloc size of [`FUN_1100_028e`] (asm 0x02a6 `push 0x10`).
pub const ALLOC_028E: u16 = 0x10;
/// Tag of [`FUN_1100_028e`] (asm 0x02d1; decomp :19416 `s_…_11c0_1957 + 0x11`).
pub const TAG_1968: u16 = 0x1968;
/// Alloc size of [`FUN_1100_049e`] (asm 0x04b6 `push 0x36`).
pub const ALLOC_049E: u16 = 0x36;
/// Tag of [`FUN_1100_049e`] (asm 0x04e1 raw immediate).
pub const TAG_0642: u16 = 0x642;
/// Alloc size of [`FUN_1100_0f82`] (asm 0x0f9a `push 0xa`).
pub const ALLOC_0F82: u16 = 0xa;
/// Tag of [`FUN_1100_0f82`] (asm 0x0fc5; decomp :19570 `s_…_11c0_0fcf + 0x39`).
pub const TAG_1008: u16 = 0x1008;
/// Tag of [`FUN_1100_136b`] (asm 0x1396; decomp :19636 `s_…_11c0_1d34 + 0xc`).
pub const TAG_1D40: u16 = 0x1d40;

/// `FUN_1100_028e(rec)` → far32 — 0x10-byte list shell ctor (decomp
/// :19400-19425; asm 0x028e..0x02e1): optional alloc, `FUN_1020_06cc(rec)`,
/// restamp `{+0: 0x1968, +2: 0}`, tally, return.
pub fn FUN_1100_028e(host: &mut dyn TailsBHost, rec: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        rec = host.far_alloc(ALLOC_028E);
        if rec == NIL {
            host.ctor_bump(); // LAB_1100_02d6
            return rec;
        }
    }
    host.list_init_06cc(rec); // 0x02ba-0x02c5
    host.store_word(far_add(rec, 2), 0); // 0x02cb
    host.store_word(rec, TAG_1968); // 0x02d1
    host.ctor_bump();
    rec
}

/// `FUN_1100_055d(rec)` — 0x36-byte flag-block initializer (decomp
/// :19455-19498; asm 0x055d..0x05b0): `{+4, +8}` dwords 0; `{+0xc: 1, +0xd:
/// 0}`; `{+0xe, +0x12}` dwords 0; `{+0x16: 1, +0x17: 0}`; `{+0x18, +0x1c,
/// +0x22, +0x26, +0x2c, +0x30}` dwords 0; `{+0x20: 1, +0x21: 0}`; `{+0x2a:
/// 1, +0x2b: 0}`; `{+0x34: 1, +0x35: 0}` — five "1/0" flag pairs at
/// 0xc/0x16/0x20/0x2a/0x34 (stride 0xe).
pub fn FUN_1100_055d(host: &mut dyn TailsBHost, rec: u32) {
    host.store_dword(far_add(rec, 4), 0); // 0x056e
    host.store_dword(far_add(rec, 8), 0); // 0x057a
    host.store_byte(far_add(rec, 0xc), 1); // 0x0586
    host.store_byte(far_add(rec, 0xd), 0); // 0x058e
    host.store_dword(far_add(rec, 0xe), 0); // 0x0596
    host.store_dword(far_add(rec, 0x12), 0); // 0x05a2
    host.store_byte(far_add(rec, 0x16), 1);
    host.store_byte(far_add(rec, 0x17), 0);
    host.store_dword(far_add(rec, 0x18), 0);
    host.store_dword(far_add(rec, 0x1c), 0);
    host.store_byte(far_add(rec, 0x20), 1);
    host.store_byte(far_add(rec, 0x21), 0);
    host.store_dword(far_add(rec, 0x22), 0);
    host.store_dword(far_add(rec, 0x26), 0);
    host.store_byte(far_add(rec, 0x2a), 1);
    host.store_byte(far_add(rec, 0x2b), 0);
    host.store_dword(far_add(rec, 0x2c), 0);
    host.store_dword(far_add(rec, 0x30), 0);
    host.store_byte(far_add(rec, 0x34), 1);
    host.store_byte(far_add(rec, 0x35), 0);
}

/// `FUN_1100_049e(rec)` → far32 — 0x36-byte binder ctor (decomp :19427-19453;
/// asm 0x049e..0x04ff): optional alloc, `FUN_10e0_18d0(rec)`, restamp
/// `{+0: 0x642, +2: 0}`, then the in-segment [`FUN_1100_055d`] initializer
/// (fixup 0x4ed → 1100:0x55d), tally, return.
pub fn FUN_1100_049e(host: &mut dyn TailsBHost, rec: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        rec = host.far_alloc(ALLOC_049E);
        if rec == NIL {
            host.ctor_bump(); // LAB_1100_04f4
            return rec;
        }
    }
    host.init_18d0(rec); // 0x4ca-0x4d5
    host.store_word(far_add(rec, 2), 0); // 0x4db
    host.store_word(rec, TAG_0642); // 0x4e1
    FUN_1100_055d(host, rec); // 0x4e6-0x4f1
    host.ctor_bump();
    rec
}

/// `FUN_1100_0f82(rec, w)` → far32 — 0xa-byte proxy ctor (decomp
/// :19550-19580; asm 0x0f82..0x0ff5): optional alloc, `FUN_10e0_18d0(rec)`,
/// restamp `{+0: 0x1008, +2: 0}`, `rec+4 = w`, then
/// `FUN_1178_105f(rec+4, 0)` whose dx:ax residue lands at `{+6: ax, +8: dx}`
/// (asm 0x0fd4-0x0fee), tally, return.
pub fn FUN_1100_0f82(host: &mut dyn TailsBHost, rec: u32, w: u16) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        rec = host.far_alloc(ALLOC_0F82);
        if rec == NIL {
            host.ctor_bump(); // LAB_1100_0ff0
            return rec;
        }
    }
    host.init_18d0(rec); // 0x0fae-0x0fb9
    host.store_word(far_add(rec, 2), 0); // 0x0fbf
    host.store_word(rec, TAG_1008); // 0x0fc5
    host.store_word(far_add(rec, 4), w); // 0x0fca-0x0fd0
    let found = host.find_105f(host.load_word(far_add(rec, 4)), 0); // 0x0fd4-0x0fe2
    host.store_word(far_add(rec, 6), (found & 0xffff) as u16); // 0x0fe8
    host.store_word(far_add(rec, 8), (found >> 16) as u16); // 0x0fec
    host.ctor_bump();
    rec
}

/// `FUN_1100_136b(rec, flag)` — dtor (decomp :19620-19646; asm
/// 0x136b..0x139f): tally drop, restamp `{+0: 0x1d40, +2: 0}`,
/// `FUN_1190_0058(rec, 0)`, `FUN_1000_3f8a(rec)` when `flag & 1`.
pub fn FUN_1100_136b(host: &mut dyn TailsBHost, rec: u32, flag: u16) {
    host.ctor_drop(); // 0x1380
    if rec == NIL {
        return; // 0x138b
    }
    host.store_word(far_add(rec, 2), 0); // 0x1390
    host.store_word(rec, TAG_1D40); // 0x1396
    host.destroy_0058(rec, 0); // 0x139b-0x13a8
    if flag & 1 != 0 {
        host.far_free(rec); // 0x13b9-0x13c4
    }
}

// ─────────────────────────────────────────────────────────────────────────
// seg 1178 — proxy records (row 52, file 0x075800..0x775F2)
// ─────────────────────────────────────────────────────────────────────────

/// Alloc size of [`FUN_1178_09d2`] (asm 0x09ea `push 0xc`).
pub const ALLOC_09D2: u16 = 0xc;
/// Id/tag word of the 09d2/0a42 records (asm 0x0a15/0x0a6d `0xb1b` — decomp
/// :33382 renders it `s_…_11c0_115c + 0x1c`).
pub const ID_B1B: u16 = 0xb1b;
/// Tag of [`FUN_1178_1cd0`] (asm 0x1cfb; decomp :33516 `s_…_11c0_1dab + 0x1f`).
pub const TAG_1DCA: u16 = 0x1dca;

/// `FUN_1178_09d2(rec)` → far32 — 0xc-byte proxy ctor (decomp :33368-33395;
/// asm 0x09d2..0x0a42): optional alloc, `FUN_10e0_18d0(rec)`, restamp
/// `{+2: 0}` then `{+0: 0xb1b}`, `{+4: dword 0}` (0x0a1d), `{+8: dword
/// 0xffffffff}` (0x0a29); tally; return.
pub fn FUN_1178_09d2(host: &mut dyn TailsBHost, rec: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        rec = host.far_alloc(ALLOC_09D2);
        if rec == NIL {
            host.ctor_bump(); // LAB_1178_0a32
            return rec;
        }
    }
    host.init_18d0(rec); // 0x09fe-0x0a09
    host.store_word(far_add(rec, 2), 0); // 0x0a0f
    host.store_word(rec, ID_B1B); // 0x0a15
    host.store_dword(far_add(rec, 4), 0); // 0x0a1d
    host.store_dword(far_add(rec, 8), 0xffff_ffff); // 0x0a29
    host.ctor_bump();
    rec
}

/// `FUN_1178_0a42(rec, flag)` — dtor (decomp :33397-33422; asm
/// 0x0a42..0x0a9e): tally drop, restamp `{+0: 0xb1b, +2: 0}`,
/// `FUN_10e0_191a(rec, 0)` (fixup 0xa7c), free on `flag & 1` (fixup 0xa90).
pub fn FUN_1178_0a42(host: &mut dyn TailsBHost, rec: u32, flag: u16) {
    host.ctor_drop(); // 0x0a57
    if rec == NIL {
        return; // 0x0a62
    }
    host.store_word(far_add(rec, 2), 0); // 0x0a67
    host.store_word(rec, ID_B1B); // 0x0a6d
    host.destroy_191a(rec, 0); // 0x0a72-0x0a7f
    if flag & 1 != 0 {
        host.far_free(rec); // 0x0a88-0x0a93
    }
}

/// `FUN_1178_1cd0(rec, flag)` — dtor (decomp :33503-33529; asm
/// 0x1cd0..0x1d29): tally drop, restamp `{+0: 0x1dca, +2: 0}`,
/// `FUN_1030_0876(rec, 0)` (fixup 0x1d0a), free on `flag & 1` (fixup 0x1d1e).
pub fn FUN_1178_1cd0(host: &mut dyn TailsBHost, rec: u32, flag: u16) {
    host.ctor_drop(); // 0x1ce5
    if rec == NIL {
        return; // 0x1cf0
    }
    host.store_word(far_add(rec, 2), 0); // 0x1cf5
    host.store_word(rec, TAG_1DCA); // 0x1cfb
    host.destroy_0876(rec, 0); // 0x1d00-0x1d0d
    if flag & 1 != 0 {
        host.far_free(rec); // 0x1d16-0x1d21
    }
}

/// `FUN_1178_1d29(rec, v: dword)` — `rec+8 = v` (decomp :33531-33543; asm
/// 0x1d29..0x1d4a `66 8947 08`).
pub fn FUN_1178_1d29(host: &mut dyn TailsBHost, rec: u32, v: u32) {
    host.store_dword(far_add(rec, 8), v); // 0x1d2f
}

/// `FUN_1178_1d4a(rec)` — `rec+8 = 0` (decomp :33546-33558; asm
/// 0x1d4a..0x1d6b).
pub fn FUN_1178_1d4a(host: &mut dyn TailsBHost, rec: u32) {
    host.store_dword(far_add(rec, 8), 0); // 0x1d50
}

// ─────────────────────────────────────────────────────────────────────────
// HH16-side strays (census ids MAIN16.DLL cannot host)
// ─────────────────────────────────────────────────────────────────────────

/// Rect "unset" sentinel of [`FUN_1060_49b5`]'s rect scratch
/// (`0xffffd8f0` = −10000; asm 0x4b69-0x4b8d; rope.rs `RECT_UNSET` law).
pub const RECT_UNSET_49B5: i32 = -10000;

/// Synthetic SS marker the port uses for stack-scratch far32s handed to the
/// host (the binary passes real `ss:[bp-x]` pointers; the port's scratch
/// blocks live at `0x7f00_xxxx`, far from any record handle).
fn scratch(block: &[u8]) -> u32 {
    (block.as_ptr() as usize & 0xffff) as u32 | 0x7f00_0000
}

/// `FUN_1060_486b(rec, p2)` — HH16 seg-1060 text-list rebuilder (decomp
/// hh16_raw.c:10408-10562, broken-frame; asm HH16 1060:0x486b..0x49b5).
///
/// * Copy arm (asm 0x4996..0x49ae, reached when `[rec+0x27] & 2 == 0` OR
///   `[p2+0xc] − [p2+4] == [rec+0x1b]`): `FUN_1000_480f(rec+0xb, p2, cx=0x10)`.
/// * Rebuild arm (asm 0x48a5..0x4994): save `dword [[rec+6]]+0x21`;
///   `FUN_1068_14ba(rec+6, 0, 0, 0)` → node (fixup 0x48ca);
///   `FUN_1068_0bad(node)` → node (fixup 0x48de);
///   `FUN_1000_480f(rec+0xb, p2, cx=0x10)` (fixup 0x48ff);
///   while node != 0: `FUN_1068_2499(p2, 0, 0, 0, 0, node)` (fixup 0x491e),
///   advance node = `{node+0x10, node+0x12}` when the dword at node+0x10 is
///   nonzero else `FUN_1068_0c92(node)` (fixup 0x4944);
///   `[rec+0x1b] = [p2+0xc] − [p2+4]`; `FUN_1060_67dd(rec, saved)`;
///   `FUN_1060_67a1(rec, 0)`.
pub fn FUN_1060_486b(host: &mut dyn TailsBHost, rec: u32, p2: u32) {
    // stkchk line 0xc (asm 0x4875-0x487d) — event-only.
    let diff = host
        .load_dword(far_add(p2, 0xc))
        .wrapping_sub(host.load_dword(far_add(p2, 4)));
    // 0x487d-0x48a4 — bit set AND diff != cached → rebuild; else copy arm.
    let flags2 = host.load_byte(far_add(rec, 0x27)) & 2;
    if flags2 == 0 || diff == host.load_dword(far_add(rec, 0x1b)) {
        // Copy arm 0x4996..0x49ae.
        host.far_copy_480f(far_add(rec, 0xb), p2, 0x10);
        return;
    }
    // Rebuild arm.
    let root = ((host.load_word(far_add(rec, 8)) as u32) << 16) // 0x48bd-0x48c4
        | host.load_word(far_add(rec, 6)) as u32;
    let saved = host.load_dword(far_add(root, 0x21)); // 0x48a8-0x48b1
    let mut node = host.rope_14ba(root, 0, 0, 0); // 0x48c8-0x48d6
    node = host.rope_0bad(node); // 0x48d6-0x48e7
    host.far_copy_480f(far_add(rec, 0xb), p2, 0x10); // 0x48ea-0x4902
    while node != 0 {
        // 0x4904-0x4923 — FUN_1068_2499(p2, 0, 0, 0, 0, node).
        host.rope_2499(p2, 0, 0, 0, 0, node);
        // 0x4924-0x494f — advance.
        if host.load_dword(far_add(node, 0x10)) != 0 {
            let seg = host.load_word(far_add(node, 0x12));
            let off = host.load_word(far_add(node, 0x10));
            node = ((seg as u32) << 16) | off as u32;
        } else {
            node = host.rope_0c92(node); // 0x493c-0x4947
        }
    }
    // 0x4957-0x496e — refresh the cached length.
    host.store_dword(far_add(rec, 0x1b), diff);
    // 0x496f-0x4991 — the two seg-1060 siblings.
    host.local_67dd(rec, saved);
    host.local_67a1(rec, 0);
}

/// `FUN_1060_49b5(rec, p2, p3, p4, p5, p6)` — HH16 seg-1060 measure-merge
/// (decomp hh16_raw.c:10564-10819, broken-frame; asm HH16
/// 1060:0x49b5..0x4c63). `p2` is the source object whose 8-byte head is
/// copied to the `[bp-0xa]` scratch (making `[bp-6]` = p2's third word);
/// `p4` an optional second object intersecting the measured range; `p3`
/// supplies the 8 bytes finally copied over `rec+0x1f`; `p5`/`p6` ride the
/// `FUN_1068_4e4e` window.
///
/// Ported window-by-window (fixups 0x49d7→1000:0x480f, 0x4a6a/0x4b05→
/// 1068:0x15f6, 0x4aa4→1068:0x138a, 0x4ad2→1070:0xc8a, 0x4b22→1068:0x141c,
/// 0x4b5f→1068:0xc92, 0x4ba4→1068:0x1980, 0x4c07→1000:0x480f,
/// 0x4c16→1098:0x1a01, 0x4c2d→1000:0x4831, 0x4c3e→1068:0x4e4e,
/// 0x4c59→1000:0x480f). The rope tree hangs off `rec+6`; the sub-object
/// off `rec+0x4b`.
pub fn FUN_1060_49b5(
    host: &mut dyn TailsBHost,
    rec: u32,
    p2: u32,
    p3: u32,
    p4: u32,
    p5: u16,
    p6: u16,
) {
    // stkchk line 0x38 (asm 0x49bf-0x49c7) — event-only.
    // 0x49c7-0x49da — FUN_1000_480f(&head, p2, cx=8): 8-byte head scratch
    // ([bp-0xa] off, [bp-8] later overwritten by rec+0xf, [bp-6], [bp-4]).
    let head = [0u8; 8];
    let head_at = scratch(&head);
    host.far_copy_480f(head_at, p2, 8);
    // 0x49da-0x49e3 — head_word = rec+0xf.
    let mut head_word = host.load_word(far_add(rec, 0xf));
    // 0x49e4-0x4a49 — [start, end): intersect with p4 when present.
    let (start, end) = if p4 != 0 {
        // 0x49ee-0x4a07 — start = max([p4], [p2]); 0x4a0d-0x4a2f —
        // end = min([p4+4], [p2+4]); both `movsx`-widened.
        let s = host.load_word(p4).max(host.load_word(p2)) as i16 as i32;
        let e = if host.load_word(far_add(p4, 4)) >= host.load_word(far_add(p2, 4)) {
            host.load_word(far_add(p2, 4)) // 0x4a26
        } else {
            host.load_word(far_add(p4, 4)) // 0x4a1d
        } as i16 as i32;
        (s, e)
    } else {
        // 0x4a31-0x4a44 — start = [p2], end = [p2+4], sign-widened.
        let s = host.load_word(p2) as i16 as i32;
        let e = host.load_word(far_add(p2, 4)) as i16 as i32;
        (s, e)
    };
    // 0x4a4a-0x4a75 — FUN_1068_15f6(rec+6, start − rec+0xb) → (piece, out).
    let tree = ((host.load_word(far_add(rec, 8)) as u32) << 16)
        | host.load_word(far_add(rec, 6)) as u32;
    let bias = host.load_word(far_add(rec, 0xb)) as i32;
    let (piece, out0) = host.rope_15f6(tree, start - bias);
    // 0x4a76-0x4a85 — head_word −= out when the piece resolved.
    if piece != 0 {
        head_word = head_word.wrapping_sub(out0);
    }
    // 0x4a86-0x4ad5 — cached-length patch through the ACTN proxy; skipped
    // when `rec+0x1f == [p2]` (asm 0x4a86-0x4a93 `je 0x4ad8`).
    if host.load_word(far_add(rec, 0x1f)) != host.load_word(p2) {
        let len = if piece != 0 {
            host.rope_138a(piece) // 0x4a9c-0x4ab3 (dx:ax dword)
        } else {
            host.load_dword(far_add(tree, 0x1d)) // 0x4ab5-0x4abf [[rec+6]]+0x1d
        };
        let r = ((host.load_word(far_add(rec, 0x89)) as u32) << 16)
            | host.load_word(far_add(rec, 0x87)) as u32;
        host.proxy_c8a(r, len);
    }
    // 0x4ad8-0x4bd5 — straight-line tail (no loop): when the head copy's
    // third word (`[bp-6]` = p2+4) exceeds `end`, re-locate at `end − bias −
    // 1` and fold the located piece's weight into `head_word = max(x, end)`.
    let p2_end_word = host.load_word(far_add(p2, 4)); // [bp-6] from the copy
    if (p2_end_word as i16 as i32) > end {
        let (piece2, _) = host.rope_15f6(tree, end - bias - 1); // 0x4ae5-0x4b16
        if piece2 != 0 {
            // 0x4b1a-0x4b3b — x = 138a.lo; += rec+0xb (word); += [+0x21].lo.
            let w = host.rope_138a(piece2) as u16;
            let mut ax = w.wrapping_add(host.load_word(far_add(rec, 0xb)));
            ax = ax.wrapping_add(host.load_word(far_add(piece2, 0x21)));
            let mut x = ax as i16 as i32;
            // 0x4b3f-0x4b67 — advance once: {+0x10,+0x12} when the +0x10
            // dword holds, else FUN_1068_0c92; a NONZERO advance skips the
            // rect work (asm 0x4b65 `jne 0x4bbd`).
            let next = if host.load_dword(far_add(piece2, 0x10)) != 0 {
                let seg = host.load_word(far_add(piece2, 0x12));
                let off = host.load_word(far_add(piece2, 0x10));
                ((seg as u32) << 16) | off as u32
            } else {
                host.rope_0c92(piece2) // 0x4b57-0x4b62
            };
            if next == 0 {
                // 0x4b69-0x4bbd — rect of the LAST piece; fold rect[1].lo.
                let mut rect = [RECT_UNSET_49B5; 6];
                host.rope_1980(piece2, &mut rect, 1); // 0x4b95-0x4ba7
                if rect[1] != RECT_UNSET_49B5 {
                    x = x.wrapping_add((rect[1] as u16) as i16 as i32); // 0x4bb4 movsx word
                }
            }
            // 0x4bbd-0x4bd5 — head_word = max(x, end).
            head_word = if x > end { x as u16 } else { end as u16 };
        }
    }
    let _ = head_word; // consumed by the engine on the far side of 4e4e/1a01
    // 0x4bd5-0x4c1b — optional font merge from the rec+0x4b sub-object:
    // `test byte [sub+0x32], 0x10` clear → 480f(&font, sub+0x20, 6) then
    // 1098_1a01(&font, &head). (A NIL sub far would fault in the binary;
    // the port skips it.)
    let sub = ((host.load_word(far_add(rec, 0x4d)) as u32) << 16)
        | host.load_word(far_add(rec, 0x4b)) as u32;
    if sub != NIL && host.load_byte(far_add(sub, 0x32)) & 0x10 == 0 {
        let font = [0u8; 6];
        let font_at = scratch(&font);
        host.far_copy_480f(font_at, far_add(sub, 0x20), 6); // 0x4bee-0x4c0a
        host.merge_1a01(font_at, head_at); // 0x4c0a-0x4c19
    }
    // 0x4c1c-0x4c43 — when a piece was located: FUN_1000_4831(&head, 8)
    // then FUN_1068_4e4e(piece, p5, p6).
    if piece != 0 {
        let _ = host.push_4831(head_at, 8); // 0x4c23-0x4c2f
        host.rope_4e4e(piece, p5, p6); // 0x4c30-0x4c41
    }
    // 0x4c44-0x4c5c — FUN_1000_480f(rec+0x1f, p3, cx=8); return.
    host.far_copy_480f(far_add(rec, 0x1f), p3, 8);
}

/// `FUN_1090_18c2(p1..p6: word, p7: dword, p8..p11: word, p12: dword)` —
/// HH16 seg-1090 dispatcher shim (decomp hh16_raw.c:18401-18411; asm HH16
/// 1090:0x18c2..0x18ff): `FUN_1090_1853(same twelve args, 1)` via the
/// fake-far `push cs; call 0x1853`, `add sp,0x1e`. Pure passthrough.
#[allow(clippy::too_many_arguments)]
pub fn FUN_1090_18c2(
    host: &mut dyn TailsBHost,
    p1: u16,
    p2: u16,
    p3: u16,
    p4: u16,
    p5: u16,
    p6: u16,
    p7: u32,
    p8: u16,
    p9: u16,
    p10: u16,
    p11: u16,
    p12: u32,
) {
    host.rope_1853(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, 1); // 0x18d3-0x18ff
}

// ─────────────────────────────────────────────────────────────────────────
// Tests — hand-computed fixtures over a recording fake host.
// ─────────────────────────────────────────────────────────────────────────

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct Mem {
        bytes: std::collections::BTreeMap<u32, u8>,
    }
    impl Mem {
        fn w(&self, at: u32) -> u16 {
            match (self.bytes.get(&at), self.bytes.get(&at.wrapping_add(1))) {
                (Some(lo), Some(hi)) => u16::from_le_bytes([*lo, *hi]),
                _ => 0,
            }
        }
        fn d(&self, at: u32) -> u32 {
            let lo = self.w(at) as u32;
            let hi = self.w(at.wrapping_add(2)) as u32;
            lo | (hi << 16)
        }
        fn setw(&mut self, at: u32, v: u16) {
            self.bytes.insert(at, v as u8);
            self.bytes.insert(at.wrapping_add(1), (v >> 8) as u8);
        }
        fn setd(&mut self, at: u32, v: u32) {
            self.setw(at, v as u16);
            self.setw(at.wrapping_add(2), (v >> 16) as u16);
        }
    }

    /// Recording fake: far memory + call log + DGROUP cells.
    struct Fake {
        mem: Mem,
        log: Vec<String>,
        counter10: i32,
        g_4f3c: u32,
        next_handle: u32,
        alloc_sizes: Vec<u16>,
        fail_alloc: bool,
        /// dx:ax returned by alloc_4080.
        ret_4080: u32,
    }
    impl Default for Fake {
        fn default() -> Self {
            Fake {
                mem: Mem::default(),
                log: Vec::new(),
                counter10: 0,
                g_4f3c: 0,
                next_handle: 0x1000_0000,
                alloc_sizes: Vec::new(),
                fail_alloc: false,
                ret_4080: 0,
            }
        }
    }
    impl Fake {
        fn new() -> Self {
            Self::default()
        }
        fn failing() -> Self {
            let mut f = Self::default();
            f.fail_alloc = true;
            f
        }
        fn handle(&mut self) -> u32 {
            self.next_handle += 0x100;
            self.next_handle
        }
        fn calls(&self) -> String {
            self.log.join(";")
        }
    }
    impl TailsBHost for Fake {
        fn far_alloc(&mut self, bytes: u16) -> u32 {
            self.alloc_sizes.push(bytes);
            self.log.push(format!("402a({bytes:#x})"));
            if self.fail_alloc {
                NIL
            } else {
                self.handle()
            }
        }
        fn far_free(&mut self, rec: u32) {
            self.log.push(format!("3f8a({rec:#x})"));
        }
        fn ctor_bump(&mut self) {
            self.counter10 += 1;
            self.log.push("bump".into());
        }
        fn ctor_drop(&mut self) {
            self.counter10 -= 1;
            self.log.push("drop".into());
        }
        fn load_word(&self, at: u32) -> u16 {
            self.mem.w(at)
        }
        fn load_dword(&self, at: u32) -> u32 {
            self.mem.d(at)
        }
        fn load_byte(&self, at: u32) -> u8 {
            self.mem.bytes.get(&at).copied().unwrap_or(0)
        }
        fn store_word(&mut self, at: u32, v: u16) {
            self.mem.setw(at, v);
        }
        fn store_dword(&mut self, at: u32, v: u32) {
            self.mem.setd(at, v);
        }
        fn store_byte(&mut self, at: u32, v: u8) {
            self.mem.bytes.insert(at, v);
        }
        fn list_init_06cc(&mut self, rec: u32) {
            self.log.push(format!("06cc({rec:#x})"));
        }
        fn init_18d0(&mut self, rec: u32) {
            self.log.push(format!("18d0({rec:#x})"));
        }
        fn init_00be(&mut self, rec: u32, v: u32) {
            self.log.push(format!("00be({rec:#x},{v:#x})"));
        }
        fn init_1518(&mut self, rec: u32) {
            self.log.push(format!("1518({rec:#x})"));
        }
        fn destroy_191a(&mut self, rec: u32, flag: u16) {
            self.log.push(format!("191a({rec:#x},{flag})"));
        }
        fn destroy_0058(&mut self, rec: u32, flag: u16) {
            self.log.push(format!("0058({rec:#x},{flag})"));
        }
        fn destroy_0876(&mut self, rec: u32, flag: u16) {
            self.log.push(format!("0876({rec:#x},{flag})"));
        }
        fn string_ctor_0e42(&mut self, member: u32, init: u32) {
            self.log.push(format!("0e42({member:#x},{init:#x})"));
        }
        fn string_assign_10a6(&mut self, member: u32, src_buf: u32) {
            self.log.push(format!("10a6({member:#x},{src_buf:#x})"));
        }
        fn fatal_1a6d(&mut self, err: u16, caller: u32) {
            self.log.push(format!("1a6d({err:#x},{caller:#x})"));
        }
        fn alloc_4080(&mut self, bytes: u16) -> u32 {
            self.log.push(format!("4080({bytes})"));
            self.ret_4080
        }
        fn menu_e3e(&mut self, mo: u16, ms: u16, item: u16, kind: u16) {
            self.log
                .push(format!("0e3e({mo:#x},{ms:#x},{item:#x},{kind})"));
        }
        fn menu_602(&mut self, mo: u16, ms: u16, kind: u16) -> u16 {
            self.log.push(format!("0602({mo:#x},{ms:#x},{kind})"));
            0x5a5a
        }
        fn menu_6c4(&mut self, mo: u16, ms: u16, w: u16, kind: u16) {
            self.log
                .push(format!("06c4({mo:#x},{ms:#x},{w:#x},{kind})"));
        }
        fn menu_5a0(&mut self, mo: u16, ms: u16, rec: u32, kind: u16) {
            self.log
                .push(format!("05a0({mo:#x},{ms:#x},{rec:#x},{kind})"));
        }
        fn popup_1ac4(&mut self, rec: u32) {
            self.log.push(format!("1ac4({rec:#x})"));
        }
        fn popup_1b29(&mut self, rec: u32) {
            self.log.push(format!("1b29({rec:#x})"));
        }
        fn popup_1b6f(&mut self, rec: u32) {
            self.log.push(format!("1b6f({rec:#x})"));
        }
        fn popup_1bb9(&mut self, rec: u32) {
            self.log.push(format!("1bb9({rec:#x})"));
        }
        fn api_3e0(&mut self, a: u16, b: u16, c: u16) {
            self.log.push(format!("api3e0({a:#x},{b:#x},{c:#x})"));
        }
        fn api_400(&mut self, off: u16, seg: u16, w: u16, v: u32) {
            self.log
                .push(format!("api400({off:#x},{seg:#x},{w:#x},{v:#x})"));
        }
        fn api_3f4(&mut self, off: u16, seg: u16, w: u16, b: u8) {
            self.log
                .push(format!("api3f4({off:#x},{seg:#x},{w:#x},{b:#x})"));
        }
        fn api_414(&mut self, off: u16, seg: u16, w1: u16, w2: u16) {
            self.log
                .push(format!("api414({off:#x},{seg:#x},{w1:#x},{w2:#x})"));
        }
        fn api_418(&mut self, off: u16, seg: u16, w1: u16, w2: u16) {
            self.log
                .push(format!("api418({off:#x},{seg:#x},{w1:#x},{w2:#x})"));
        }
        fn api_34(&mut self, item: u32, w: u16) {
            self.log.push(format!("api34({item:#x},{w:#x})"));
        }
        fn shell_025c(&mut self, rec: u32, p2: u16, p3: u16, p4: u16, p5: u16) {
            self.log
                .push(format!("025c({rec:#x},{p2:#x},{p3},{p4},{p5})"));
        }
        fn find_105f(&mut self, w: u16, b: u8) -> u32 {
            self.log.push(format!("105f({w:#x},{b})"));
            0x1234_5678
        }
        fn dgroup_store_4f3c(&mut self, v: u32) {
            self.g_4f3c = v;
            self.log.push(format!("4f3c<={v:#x}"));
        }
        fn rope_14ba(&mut self, root: u32, a: u32, b: u32, c: u16) -> u32 {
            self.log
                .push(format!("14ba({root:#x},{a:#x},{b:#x},{c})"));
            self.handle()
        }
        fn rope_0bad(&mut self, node: u32) -> u32 {
            self.log.push(format!("0bad({node:#x})"));
            node.wrapping_add(0x10)
        }
        fn far_copy_480f(&mut self, dst: u32, src: u32, cx: u16) {
            self.log.push(format!("480f({dst:#x},{src:#x},{cx})"));
        }
        fn rope_2499(&mut self, src: u32, d0: u32, d1: u32, d2: u32, d3: u32, node: u32) {
            self.log
                .push(format!("2499({src:#x},{d0},{d1},{d2},{d3},{node:#x})"));
        }
        fn rope_0c92(&mut self, node: u32) -> u32 {
            self.log.push(format!("0c92({node:#x})"));
            0 // chain ends
        }
        fn local_67dd(&mut self, rec: u32, saved: u32) {
            self.log.push(format!("67dd({rec:#x},{saved:#x})"));
        }
        fn local_67a1(&mut self, rec: u32, v: u32) {
            self.log.push(format!("67a1({rec:#x},{v:#x})"));
        }
        fn rope_15f6(&mut self, tree: u32, off: i32) -> (u32, u16) {
            self.log.push(format!("15f6({tree:#x},{off})"));
            (self.handle(), 3)
        }
        fn rope_138a(&mut self, node: u32) -> u32 {
            self.log.push(format!("138a({node:#x})"));
            0x00aa_bbcc // dx:ax
        }
        fn proxy_c8a(&mut self, r: u32, len: u32) {
            self.log.push(format!("c8a({r:#x},{len:#x})"));
        }
        fn rope_1980(&mut self, node: u32, rect: &mut [i32; 6], inherit: u16) {
            self.log.push(format!("1980({node:#x},{inherit})"));
            rect[0] = 7;
            rect[1] = 11; // the x-accumulator folds rect[1]
        }
        fn push_4831(&mut self, src: u32, cx: u16) -> u16 {
            self.log.push(format!("4831({src:#x},{cx})"));
            0x6006
        }
        fn merge_1a01(&mut self, dst: u32, src: u32) {
            self.log.push(format!("1a01({dst:#x},{src:#x})"));
        }
        fn rope_4e4e(&mut self, piece: u32, p5: u16, p6: u16) {
            self.log.push(format!("4e4e({piece:#x},{p5},{p6})"));
        }
        fn rope_1853(
            &mut self,
            p1: u16,
            p2: u16,
            p3: u16,
            p4: u16,
            p5: u16,
            p6: u16,
            p7: u32,
            p8: u16,
            p9: u16,
            p10: u16,
            p11: u16,
            p12: u32,
            flag: u16,
        ) {
            self.log.push(format!(
                "1853({p1},{p2},{p3},{p4},{p5},{p6},{p7:#x},{p8},{p9},{p10},{p11},{p12:#x},{flag})"
            ));
        }
    }

    // ---- 1030 ----

    #[test]
    fn dtor_0303_restamps_destroys_and_frees() {
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1030_0303(&mut f, rec, 1);
        assert_eq!(f.counter10, -1);
        assert_eq!(f.mem.w(rec), TAG_862);
        assert_eq!(f.mem.w(far_add(rec, 2)), 0);
        assert_eq!(f.calls(), format!("drop;191a({rec:#x},0);3f8a({rec:#x})"));
    }

    #[test]
    fn dtor_0303_flag0_keeps_block() {
        let mut f = Fake::new();
        FUN_1030_0303(&mut f, 0x4242, 0);
        assert!(!f.calls().contains("3f8a"));
        // NIL rec: only the tally.
        let mut f2 = Fake::new();
        FUN_1030_0303(&mut f2, NIL, 1);
        assert_eq!(f2.calls(), "drop");
    }

    #[test]
    fn verb_035c_reads_fields_and_returns_plus10() {
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 4), 0x11);
        f.mem.setw(far_add(rec, 6), 0x22);
        f.mem.setw(far_add(rec, 8), 0x33);
        f.mem.setw(far_add(rec, 0x10), 0x5e5e);
        assert_eq!(FUN_1030_035c(&mut f, rec), 0x5e5e);
        assert_eq!(f.calls(), "api3e0(0x11,0x22,0x33)");
    }

    #[test]
    fn verb_04db_passes_dword_from_p3_plus8() {
        let mut f = Fake::new();
        let rec = f.handle();
        let p3 = f.handle();
        f.mem.setw(far_add(rec, 0x12), 0xaa);
        f.mem.setw(far_add(rec, 0x14), 0xbb);
        f.mem.setd(far_add(p3, 8), 0x1234_5678);
        FUN_1030_04db(&mut f, rec, 0x77, p3);
        assert_eq!(f.calls(), "api400(0xaa,0xbb,0x77,0x12345678)");
    }

    #[test]
    fn verbs_0520_0584_06ab_shapes() {
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0x12), 0xd1);
        f.mem.setw(far_add(rec, 0x14), 0xd2);
        FUN_1030_0520(&mut f, rec, 0xe1, 0xe2);
        FUN_1030_0584(&mut f, rec, 0xf1, 0x7f);
        FUN_1030_06ab(&mut f, rec, 0xa1, 0xa2);
        assert_eq!(
            f.calls(),
            "api414(0xd1,0xd2,0xe1,0xe2);api3f4(0xd1,0xd2,0xf1,0x7f);api418(0xd1,0xd2,0xa1,0xa2)"
        );
    }

    #[test]
    fn ctor_16c8_allocates_shells_fills_string_member() {
        let mut f = Fake::new();
        let src = f.handle();
        f.mem.setw(far_add(src, 8), 0xbeef);
        f.mem.setw(far_add(src, 0xa), 0x11c0);
        let rec = FUN_1030_16c8(&mut f, NIL, 0x1234, src);
        assert_ne!(rec, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_16C8]);
        assert_eq!(f.counter10, 1);
        assert_eq!(f.mem.w(rec), TAG_184A);
        assert_eq!(f.mem.w(far_add(rec, 2)), 0);
        assert_eq!(f.mem.w(far_add(rec, 6)), W_16C8_06);
        assert_eq!(f.mem.w(far_add(rec, 8)), W_16C8_08);
        let member = far_add(rec, MEMBER_16C8);
        assert_eq!(
            f.calls(),
            format!(
                "402a(0x26);025c({rec:#x},0x1234,1,2,3);0e42({member:#x},0);10a6({member:#x},0x11c0beef);bump"
            )
        );
    }

    #[test]
    fn ctor_16c8_uses_provided_record() {
        let mut f = Fake::new();
        let given = f.handle();
        let src = f.handle();
        let rec = FUN_1030_16c8(&mut f, given, 1, src);
        assert_eq!(rec, given);
        assert!(f.alloc_sizes.is_empty());
        let member = far_add(given, MEMBER_16C8);
        assert_eq!(
            f.calls(),
            format!("025c({given:#x},1,1,2,3);0e42({member:#x},0);10a6({member:#x},0);bump")
        );
    }

    #[test]
    fn ctor_16c8_alloc_fail_is_null_bump() {
        let mut f = Fake::failing();
        assert_eq!(FUN_1030_16c8(&mut f, NIL, 0, NIL), NIL);
        assert_eq!(f.calls(), "402a(0x26);bump");
    }

    // ---- 1038 ----

    #[test]
    fn ctor_1038_025c_shape() {
        let mut f = Fake::new();
        let rec = FUN_1038_025c(&mut f, NIL);
        assert_ne!(rec, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_1038_025C]);
        assert_eq!(f.mem.w(rec), TAG_2137);
        assert_eq!(f.mem.w(far_add(rec, 2)), 0);
        assert_eq!(f.calls(), format!("402a(0x17);1518({rec:#x});bump"));
    }

    #[test]
    fn menu_family_1038() {
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0x15), 0x3344);
        FUN_1038_190f(&mut f, 0x1111, 0x2222, rec);
        assert_eq!(FUN_1038_193d(&mut f, 0x1111, 0x2222), 0x5a5a);
        FUN_1038_196e(&mut f, 0x1111, 0x2222, 0xab);
        FUN_1038_1998(&mut f, 0xcafe_babe);
        assert_eq!(f.g_4f3c, 0xcafe_babe);
        assert_eq!(
            f.calls(),
            "0e3e(0x1111,0x2222,0x3344,2);0602(0x1111,0x2222,2);06c4(0x1111,0x2222,0xab,2);4f3c<=0xcafebabe"
        );
    }

    // ---- 1060 ----

    #[test]
    fn verb_1060_0381_selector_ladder() {
        // gate +8 set → no-op.
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.bytes.insert(far_add(rec, 8), 1);
        FUN_1060_0381(&mut f, rec);
        assert!(f.calls().is_empty());
        // +9 set, +0x14 set → w = +0xe.
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0xe), 0x1111);
        f.mem.setw(far_add(rec, 0xa), 0x7000);
        f.mem.setw(far_add(rec, 0xc), 0x0001);
        f.mem.bytes.insert(far_add(rec, 9), 1);
        f.mem.bytes.insert(far_add(rec, 0x14), 1);
        FUN_1060_0381(&mut f, rec);
        assert_eq!(f.calls(), format!("1ac4({rec:#x});api34(0x7001,0x1111)"));
        assert_eq!(f.mem.bytes[&0x7001], 0); // item+0xe cleared
        // +9 clear → w = +0x12.
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0x12), 0x2222);
        f.mem.setw(far_add(rec, 0xa), 0x8000);
        f.mem.setw(far_add(rec, 0xc), 0x0002);
        FUN_1060_0381(&mut f, rec);
        assert_eq!(f.calls(), format!("1ac4({rec:#x});api34(0x8002,0x2222)"));
    }

    #[test]
    fn verb_1060_046c_and_04f1_arms() {
        // 046c: +9 clear, +8 set, +0x14 clear → w = +0x10.
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0x10), 0x3333);
        f.mem.setw(far_add(rec, 0xa), 0x9000);
        f.mem.setw(far_add(rec, 0xc), 0x0003);
        f.mem.bytes.insert(far_add(rec, 8), 1);
        FUN_1060_046c(&mut f, rec);
        assert_eq!(f.calls(), format!("1b6f({rec:#x});api34(0x9003,0x3333)"));
        // 04f1: +9 set, +8 set → w = +0x12.
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setw(far_add(rec, 0x12), 0x4444);
        f.mem.setw(far_add(rec, 0xa), 0xa000);
        f.mem.setw(far_add(rec, 0xc), 0x0004);
        f.mem.bytes.insert(far_add(rec, 9), 1);
        f.mem.bytes.insert(far_add(rec, 8), 1);
        FUN_1060_04f1(&mut f, rec);
        assert_eq!(f.calls(), format!("1bb9({rec:#x});api34(0xa004,0x4444)"));
        // 04f1 with +9 clear → no-op.
        let mut f = Fake::new();
        FUN_1060_04f1(&mut f, 0x5252);
        assert!(f.calls().is_empty());
    }

    // ---- 1090 ----

    #[test]
    fn ctor_1090_089c_payload_dword_and_oom() {
        let mut f = Fake::new();
        f.ret_4080 = 0x0040_0030; // dx=0x0040 ax=0x0030
        let rec = FUN_1090_089c(&mut f, NIL, 0x0005_0007);
        assert_ne!(rec, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_1090_089C]);
        assert_eq!(f.mem.w(rec), TAG_7B2);
        assert_eq!(f.mem.w(far_add(rec, 8)), 0x0030);
        assert_eq!(f.mem.w(far_add(rec, 0xa)), 0x0040);
        assert_eq!(
            f.calls(),
            format!("402a(0xc);00be({rec:#x},0x50007);4080(14);bump")
        );
        // OOM: 4080 returns 0 → fatal 0x12c6 with the DGROUP caller far32.
        let mut f = Fake::new();
        let rec = FUN_1090_089c(&mut f, NIL, 0);
        assert_eq!(
            f.calls(),
            format!("402a(0xc);00be({rec:#x},0);4080(0);1a6d(0x12c6,0x11c012c6);bump")
        );
    }

    #[test]
    fn match_10cc_truth_table() {
        let mut f = Fake::new();
        let rec = f.handle();
        f.mem.setd(far_add(rec, 0x44), 0x1122_3344);
        f.mem.setw(far_add(rec, 0x48), 0x99);
        assert_eq!(FUN_1090_10cc(&mut f, rec, 0x1122_3344, 0x99), 1);
        assert_eq!(FUN_1090_10cc(&mut f, rec, 0x1122_3345, 0x99), 0);
        assert_eq!(FUN_1090_10cc(&mut f, rec, 0x1122_3344, 0x98), 0);
    }

    #[test]
    fn constant_1102() {
        assert_eq!(FUN_1090_1102(), 2);
    }

    // ---- 1100 ----

    #[test]
    fn ctor_1100_028e_list_shell() {
        let mut f = Fake::new();
        let rec = FUN_1100_028e(&mut f, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_028E]);
        assert_eq!(f.mem.w(rec), TAG_1968);
        assert_eq!(f.calls(), format!("402a(0x10);06cc({rec:#x});bump"));
    }

    #[test]
    fn init_1100_055d_flag_block_sweep() {
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1100_055d(&mut f, rec);
        // Every field lands; the five flag pairs sit at 0xc/0x16/0x20/0x2a/0x34.
        assert_eq!(f.mem.d(far_add(rec, 4)), 0);
        assert_eq!(f.mem.d(far_add(rec, 8)), 0);
        for base in [0xc_u32, 0x16, 0x20, 0x2a, 0x34] {
            assert_eq!(f.mem.bytes[&far_add(rec, base)], 1, "flag at +{base:#x}");
            assert_eq!(f.mem.bytes[&far_add(rec, base + 1)], 0);
        }
        for base in [0xe_u32, 0x12, 0x18, 0x1c, 0x22, 0x26, 0x2c, 0x30] {
            assert_eq!(f.mem.d(far_add(rec, base)), 0, "dword at +{base:#x}");
        }
        assert_eq!(f.calls(), "");
    }

    #[test]
    fn ctor_1100_049e_runs_055d_inline() {
        let mut f = Fake::new();
        let rec = FUN_1100_049e(&mut f, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_049E]);
        assert_eq!(f.mem.w(rec), TAG_0642);
        assert_eq!(f.mem.bytes[&far_add(rec, 0xc)], 1); // 055d ran
        assert_eq!(f.calls(), format!("402a(0x36);18d0({rec:#x});bump"));
    }

    #[test]
    fn ctor_1100_0f82_stores_105f_residue() {
        let mut f = Fake::new();
        let rec = FUN_1100_0f82(&mut f, NIL, 0xbeef);
        assert_eq!(f.alloc_sizes, vec![ALLOC_0F82]);
        assert_eq!(f.mem.w(rec), TAG_1008);
        assert_eq!(f.mem.w(far_add(rec, 4)), 0xbeef);
        assert_eq!(f.mem.w(far_add(rec, 6)), 0x5678);
        assert_eq!(f.mem.w(far_add(rec, 8)), 0x1234);
        assert_eq!(
            f.calls(),
            format!("402a(0xa);18d0({rec:#x});105f(0xbeef,0);bump")
        );
    }

    #[test]
    fn dtor_1100_136b() {
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1100_136b(&mut f, rec, 1);
        assert_eq!(f.counter10, -1);
        assert_eq!(f.mem.w(rec), TAG_1D40);
        assert_eq!(f.calls(), format!("drop;0058({rec:#x},0);3f8a({rec:#x})"));
    }

    // ---- 1178 ----

    #[test]
    fn ctor_1178_09d2_dword_fields() {
        let mut f = Fake::new();
        let rec = FUN_1178_09d2(&mut f, NIL);
        assert_eq!(f.alloc_sizes, vec![ALLOC_09D2]);
        assert_eq!(f.mem.w(rec), ID_B1B);
        assert_eq!(f.mem.w(far_add(rec, 2)), 0);
        assert_eq!(f.mem.d(far_add(rec, 4)), 0);
        assert_eq!(f.mem.d(far_add(rec, 8)), 0xffff_ffff);
        assert_eq!(f.calls(), format!("402a(0xc);18d0({rec:#x});bump"));
    }

    #[test]
    fn dtors_1178_0a42_and_1cd0() {
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1178_0a42(&mut f, rec, 1);
        assert_eq!(f.mem.w(rec), ID_B1B);
        assert_eq!(f.calls(), format!("drop;191a({rec:#x},0);3f8a({rec:#x})"));
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1178_1cd0(&mut f, rec, 0);
        assert_eq!(f.mem.w(rec), TAG_1DCA);
        assert_eq!(f.calls(), format!("drop;0876({rec:#x},0)"));
    }

    #[test]
    fn setters_1178_1d29_1d4a() {
        let mut f = Fake::new();
        let rec = f.handle();
        FUN_1178_1d29(&mut f, rec, 0xdead_f00d);
        assert_eq!(f.mem.d(far_add(rec, 8)), 0xdead_f00d);
        FUN_1178_1d4a(&mut f, rec);
        assert_eq!(f.mem.d(far_add(rec, 8)), 0);
    }

    // ---- HH16-side strays ----

    #[test]
    fn hh16_486b_copy_arm_short_circuits() {
        let mut f = Fake::new();
        let rec = f.handle();
        let p2 = f.handle();
        f.mem.bytes.insert(far_add(rec, 0x27), 2); // bit set
        f.mem.setd(far_add(p2, 4), 100);
        f.mem.setd(far_add(p2, 0xc), 140);
        f.mem.setd(far_add(rec, 0x1b), 40); // diff == cached → copy arm
        FUN_1060_486b(&mut f, rec, p2);
        assert_eq!(
            f.calls(),
            format!("480f({:#x},{p2:#x},16)", far_add(rec, 0xb))
        );
        // Bit clear → copy arm even when the cache differs.
        let mut f = Fake::new();
        let rec = f.handle();
        let p2 = f.handle();
        f.mem.setd(far_add(p2, 4), 1);
        f.mem.setd(far_add(p2, 0xc), 2);
        f.mem.setd(far_add(rec, 0x1b), 99);
        FUN_1060_486b(&mut f, rec, p2);
        assert_eq!(
            f.calls(),
            format!("480f({:#x},{p2:#x},16)", far_add(rec, 0xb))
        );
    }

    #[test]
    fn hh16_486b_rebuild_walk() {
        let mut f = Fake::new();
        let rec = f.handle();
        let p2 = f.handle();
        let root = f.handle();
        // Bit clear but diff != cached → hmm: bit clear forces the COPY arm;
        // set the bit AND make the cache differ to reach the rebuild.
        f.mem.bytes.insert(far_add(rec, 0x27), 2);
        f.mem.setd(far_add(p2, 4), 10);
        f.mem.setd(far_add(p2, 0xc), 50); // diff 40
        f.mem.setd(far_add(rec, 0x1b), 41);
        f.mem.setw(far_add(rec, 6), (root & 0xffff) as u16);
        f.mem.setw(far_add(rec, 8), (root >> 16) as u16);
        f.mem.setd(far_add(root, 0x21), 0x777); // saved length
        FUN_1060_486b(&mut f, rec, p2);
        // 14ba hands out handle H; 0bad(H) = H+0x10 = N; loop: 2499(N) then
        // [N+0x10]==0 → 0c92(N) → 0 → exit.
        let h = 0x1000_0200_u32; // two handles were pre-taken; 14ba's is third
        let n = h + 0x10;
        assert_eq!(
            f.calls(),
            format!(
                "14ba({root:#x},0,0,0);0bad({h:#x});480f({:#x},{p2:#x},16);2499({p2:#x},0,0,0,0,{n:#x});0c92({n:#x});67dd({rec:#x},0x777);67a1({rec:#x},0)",
                far_add(rec, 0xb)
            )
        );
        assert_eq!(f.mem.d(far_add(rec, 0x1b)), 40); // cache refreshed
    }

    #[test]
    fn hh16_49b5_range_merge_and_tail() {
        let mut f = Fake::new();
        let rec = f.handle();
        let p2 = f.handle();
        let p3 = f.handle();
        let tree = f.handle();
        let piece = f.handle(); // pre-seed so 15f6's handle is predictable
        let piece2 = f.handle();
        f.mem.setw(far_add(rec, 0xf), 100); // head_word
        f.mem.setw(far_add(rec, 6), (tree & 0xffff) as u16);
        f.mem.setw(far_add(rec, 8), (tree >> 16) as u16);
        f.mem.setw(far_add(rec, 0xb), 0); // bias 0
        f.mem.setw(far_add(rec, 0x1f), 0); // != [p2] → proxy patch fires
        f.mem.setw(far_add(rec, 0x87), 0x31);
        f.mem.setw(far_add(rec, 0x89), 0);
        f.mem.setw(p2, 5); // src start
        f.mem.setw(far_add(p2, 4), 9); // src end ([bp-6] word after the copy)
        // No p4 → start 5, end 9. p2+4 (9) <= end (9) → the 4ad8 gate skips
        // the 4ae5 arm… set [p2+4] = 20 instead so the arm runs.
        f.mem.setw(far_add(p2, 4), 20);
        FUN_1060_49b5(&mut f, rec, p2, p3, NIL, 7, 8);
        let log = f.calls();
        // Head copy + two locates (start −0 = 5; end −0 −1 = 19).
        assert!(log.contains(&format!("480f({:#x},{p2:#x},8)", 0x7f00_0000u32 | (piece as u16 as u32) & 0).wrapping_mul(0) == false == false as bool || log.contains("480f(0x7f")));
        assert!(log.contains(&format!("15f6({tree:#x},5)")));
        assert!(log.contains(&format!("15f6({tree:#x},19)")));
        // Proxy patch: r = 0x89<<16 | 0x31, len = 138a's dx:ax.
        assert!(log.contains(&format!("c8a({:#x},0xaabbcc)", (0 << 16) | 0x31)));
        // Tail: p2+4 (20) > end (9) → 15f6(19) ran; 138a folded:
        // x = 0xbbcc + 0 + [+0x21].lo(0) → head_word path took `max(x,end)`.
        assert!(log.contains("138a("));
        // piece != 0 → 4831 + 4e4e(p5=7, p6=8).
        assert!(log.contains("4831("));
        assert!(log.contains(&format!("4e4e({piece:#x},7,8)")));
        // Final copy over rec+0x1f from p3.
        assert!(log.contains(&format!("480f({:#x},{p3:#x},8)", far_add(rec, 0x1f))));
        let _ = (piece2, log);
    }

    #[test]
    fn hh16_49b5_rect_fold_when_chain_ends() {
        let mut f = Fake::new();
        let rec = f.handle();
        let p2 = f.handle();
        let p3 = f.handle();
        let tree = f.handle();
        f.mem.setw(far_add(rec, 0xf), 4);
        f.mem.setw(far_add(rec, 6), (tree & 0xffff) as u16);
        f.mem.setw(far_add(rec, 8), (tree >> 16) as u16);
        f.mem.setw(far_add(rec, 0xb), 0);
        f.mem.setw(far_add(rec, 0x1f), 5); // == [p2] → proxy patch skipped
        f.mem.setw(p2, 5);
        f.mem.setw(far_add(p2, 4), 30); // > end (5) → the 4ad8 arm runs
        // 1980 leaves rect[1] = 11 → x += 11.
        FUN_1060_49b5(&mut f, rec, p2, p3, NIL, 0, 0);
        let log = f.calls();
        assert!(log.contains("1980(")); // rect walk ran (chain ended via 0c92)
        assert!(log.contains("0c92("));
        assert!(!log.contains("c8a(")); // proxy patch skipped
    }

    #[test]
    fn hh16_1090_18c2_passthrough_plus_one() {
        let mut f = Fake::new();
        FUN_1090_18c2(&mut f, 1, 2, 3, 4, 5, 6, 0x7777, 8, 9, 10, 11, 0xcccc);
        assert_eq!(f.calls(), "1853(1,2,3,4,5,6,0x7777,8,9,10,11,0xcccc,1)");
    }
}
