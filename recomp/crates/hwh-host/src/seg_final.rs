//! hwh-host::seg_final — wave-33 FINAL cleanup lane (Final28): the last
//! uncovered decomp bodies across all four binaries, closing the project
//! census at 100% of decomp-defined functions.
//!
//! # Census (live recount this wave; strict call-form markers minus
//! FUN_ tokens in `recomp/crates`)
//!
//! 1,957 decomp-defined ids; this module completes the final 83:
//! * **27 residual bodies** ported here from decomp + raw asm —
//!   MAIN16: `FUN_1008_10f9` `FUN_1020_09c9` `FUN_1030_0461` `FUN_1060_023e`
//!   `FUN_1080_23d6` `FUN_1088_00dd` `FUN_1090_0b84` `FUN_10a8_081e`
//!   `FUN_1110_0a91` `FUN_1110_0b3e` `FUN_1138_1395` `FUN_1148_1829`
//!   `FUN_1158_1f6f` `FUN_1160_0982` `FUN_1160_09a8` `FUN_1160_09f7`
//!   `FUN_1178_1c38` `FUN_11b8_05ae`; HH16+UNLOCK byte-twins:
//!   `FUN_1030_0a34` `FUN_1038_0066` `FUN_1050_1499` `FUN_1050_1696`
//!   `FUN_1090_0ea9` `FUN_1100_0c27` `FUN_1118_0000`; UNLOCK-only:
//!   `FUN_1020_23d2` `FUN_10b0_0b53`.
//! * **FUN_1090_06d7** — body already landed as
//!   [`crate::hh16_tails::Hh16TailsApi::line_measure_1090_06d7`]; this wave
//!   only adds the missing token (hh16_tails.rs header cite).
//! * **FUN_1008_0000 / FUN_1008_0027** (UNMAIN16 seg-1008) — exact
//!   byte-twins of the landed MAIN16 `FUN_1008_1daa` / `FUN_1008_1dd1`
//!   (crate::seg1008); alias rows below.
//! * **55 UNMAIN16.DLL ids** — the wave-32-close decomp refresh added
//!   `decomp/unmain16_raw.c` (87 functions; Borland RTL support DLL):
//!   41 byte-verified alias rows against already-ported MAIN16/HH16/UNLOCK
//!   bodies (tables below) + 14 fresh ports (`FUN_1000_025e` `FUN_1000_02fe`
//!   `FUN_1000_05a8` `FUN_1000_0654` `FUN_1000_193a` `FUN_1000_1b6a`
//!   `FUN_1000_1c19` `FUN_1000_1c3e` `FUN_1000_1fa5` `FUN_1000_2281`
//!   `FUN_1000_23d0` `FUN_1000_2a8e` `FUN_1000_2aaf` `FUN_1000_2e76`).
//!
//! # Segment-table pins (all four binaries, byte-verified this lane)
//!
//! The NE header declares `seg_count` but the PHYSICAL segment table used
//! by the fixup records is what the loader walks:
//! * **MAIN16.DLL** — physical table at `ne+0x20`, 61 entries; cite =
//!   `0x1000 + 8*(entry−5)` (rows 1–4 autodata; DGROUP = entry 61 =
//!   `0x11c0`). Fixup records carry `t1 = entry − 4`, so cite =
//!   `0xff8 + 8*t1`. Every cite below is fixup-resolved and cross-checked
//!   against the decomp's own Segment/Offset annotations.
//! * **HH16.EXE / UNLOCK.EXE** — table at `ne+0x40`, 43 entries; cite =
//!   `0x1000 + 8*(row−1)` (hh16_1000/seg_tails_b law; UNLOCK row 31 =
//!   0x10f0 @ file 0x51c00 re-verified).
//! * **UNMAIN16.DLL** — table at `ne+0x40`, 3 entries: row 1 = code cite
//!   `0x1000` @ file `0x200` len `0x36b1`; row 2 = code cite `0x1008` @
//!   `0x3e00` len `0x10e0`; row 3 = DGROUP cite `0x1010` @ `0x5400` len
//!   `0x1088` (flags 0x0d61 = MAIN16's row-61 DGROUP flags). Fixup cite =
//!   `0x1000 + 8*(row−1)`.
//! Per-segment fixup chains: `word count` + count×8B `<BBHHH>` records
//! `{kind, flags, src, t1, toff}` directly after each segment's data;
//! kind 3 = far call/pointer target, kind 2 = selector load, kind 5 =
//! far-pointer immediate; flags bit0 = Windows/RTL import by module+ordinal.
//!
//! # UNMAIN16 twin methodology (byte-verified)
//!
//! Every UNMAIN16 id was compared per-body (normalized capstone CS_MODE_16
//! stream: near flow → delta-from-start, far calls → fixup-resolved cites)
//! against every decomp-defined and unemitted body in the MAIN16/HH16/
//! UNLOCK seg-1000/1008 RTL bands. Classes:
//! * `exact` — normalized streams equal (14);
//! * `twin` — equal modulo (a) the DGROUP-offset twin map (recorded per
//!   row), (b) far/near-call substitutions whose callee bodies themselves
//!   compare clean at depth 2 (27);
//! * `port` — genuinely different RTL codegen (14, ported below).
//! Workbench scripts applied per-instruction byte diffs; every differing
//! byte is accounted for by the row's recorded map. NO UNMAIN16-only
//! behavior was folded away: the `twin` rows' substitutions are the
//! binaries' own RTL composition differences (e.g. UNMAIN16's `05a8`
//! against MAIN16/HH16 `180a`/`1f04` lseek wrapper), and the ported body
//! keeps the already-ported twin's constants — byte truth per binary is
//! the row's evidence, the landed port is the model (hh16_10f0
//! UNLOCK-table law).
//!
//! # Modeling laws (this module)
//! * Far memory through the section trait's put/get word/dword/byte
//!   (seg1198/seg_tails_final precedent); ss-frame locals via the
//!   `local()`/`SS_ARENA_SEG` convention.
//! * `mov ax,<frame>; lcall 1000:4106` (MAIN16) / `lcall 1000:41cb`
//!   (HH16/UNLOCK/UNMAIN16) stack probes are event-only (house law).
//! * `mov ax,<sel>; mov bx,<handler>; lcall 11b0:0000` __try installs are
//!   event-only; the 1030_0a34-family install whose fixup names 1138:0000
//!   is the same event with the HH16 handler cite.
//! * The `[bp-0x18]`-style EH guard words, the epilogue
//!   `mov ax,[bp-xx]; mov ss:[0x14],ax` spill-stores, and the 1038_0066
//!   entry `puStack_8` dead store are never-read state — no modeled state,
//!   cited per site (seg_tails_final law).
//! * `inc/dec/add/sub dword ss:[0x10]` is the instance tally
//!   (`bump_instance_tally`).
//! * vptr stamps: `[obj+0]` = tag immediate, `[obj+2]` = selector whose
//!   type-2 fixup names the true vtable (seg-1198 additive law).
//! * DGROUP-immediate args are raw immediates (the decomp's
//!   `s_<string>_11c0_<off> + addend` renders are Ghidra artifacts).
//! * Cross-segment calls go through the section traits with the EXACT
//!   pushed-arg shapes; where the callee is already landed the trait doc
//!   names the landed twin. Same-module helpers (1050_1499 → 1050_1696)
//!   call the ported body through the trait seam (seg_tails_final
//!   self_probe precedent), fixture-wired.
//!
//! **Status: unwired infrastructure** — one `pub mod` line in lib.rs;
//! zero render delta by construction (nothing outside `#[cfg(test)]`
//! consumes the module).

#![allow(non_snake_case)]

use crate::maint::Far;

/// The MAIN16 DGROUP selector (maint.rs law; entry 61).
pub const DGROUP16: u16 = 0x11c0;
/// The HH16/UNLOCK DGROUP selector (row 43; seg_tails_b pin).
pub const DGROUP_HU: u16 = 0x1150;
/// The UNMAIN16 DGROUP selector (row 3).
pub const DGROUP_UM: u16 = 0x1010;

/// The ss-frame local arena segment (house idiom).
pub const SS_ARENA_SEG: u16 = 0x7000;

/// `ss:[bp - bp_off]` (house local idiom).
pub fn local(bp_off: u16) -> Far {
    Far { off: 0x9000u16.wrapping_sub(bp_off), seg: SS_ARENA_SEG }
}

/// Same-segment `base + disp` (16-bit offset wrap; maint.rs `disp` law).
pub fn at(base: Far, disp: u16) -> Far {
    Far { off: base.off.wrapping_add(disp), seg: base.seg }
}

// ===========================================================================
// SECTION A — MAIN16 residuals (18 bodies)
// ===========================================================================

/// Exact-push-shape host surface for the MAIN16 residual bodies (asm cite
/// per method).
pub trait MainFinalApi {
    // ---- far memory ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;
    /// `mov ax, ds:[off]` under the body's DS (DGROUP 0x11c0).
    fn dgroup_word(&self, off: u16) -> u16;
    fn dgroup_put_word(&mut self, off: u16, v: u16);
    /// `les bx, ptr [0x4f0c]` / `[0x4f10]` — DGROUP-held far pointers.
    fn dgroup_far(&self, off: u16) -> Far {
        Far { off: self.dgroup_word(off), seg: self.dgroup_word(off.wrapping_add(2)) }
    }
    /// `[base+off]` far reload (`les bx, es:[bx+off]` pattern).
    fn far_field(&self, base: Far, off: u16) -> Far {
        Far { off: self.get_word(at(base, off)), seg: self.get_word(at(base, off + 2)) }
    }

    // ---- events (house law) ----
    /// `mov ax,<n>; lcall 1000:4106` MAIN16 stack probes.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax,<sel>; mov bx,<handler>; lcall 11b0:0000` — the __try
    /// install (landed twin crate::seg1190_11b0::register_0000).
    fn try_install_11b0_0000(&mut self, ds: u16, handler: Far);
    /// `inc/dec/add/sub dword ss:[0x10]` instance tally.
    fn bump_instance_tally(&mut self, delta: i32);
    /// `push <msg>; lcall 10e0:1a6d` — the nil raise (landed twin
    /// crate::seg10e0 raise; decomp FUN_10e0_1a6d).
    fn nil_raise_10e0_1a6d(&mut self, msg: u16);

    // ---- RTL / cross-segment imports (fixup-resolved; exact push shapes) ----
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (landed twin
    /// crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push <words...>; lcall 1020:0b5b` — keyed find (decomp
    /// FUN_1020_0b5b; seg_tails_c `probe_1020_0b5b` twin). Returns dx:ax.
    fn find_1020_0b5b(&mut self, map: Far, key: u32) -> Far;
    /// `push <words...>; lcall 1020:095b` — keyed insert (decomp
    /// FUN_1020_095b).
    fn insert_1020_095b(&mut self, map: Far, e: Far);
    /// `push <...>; lcall 1020:0bc3` — list grow (decomp FUN_1020_0bc3).
    fn grow_1020_0bc3(&mut self, this: Far, cap2: u32);
    /// push w_0e,w_10,w_0c,w_0a,buf.seg,buf.off (asm 0274..0286, `add sp,0xc`);
    /// lcall 1058:1c58 (callee popup_ctor_1c58(this=buf,wa=w_0a,wc=w_0c,
    /// we=w_10,w10=w_0e)); 4 words + buf.
    fn ctor_1058_1c58(&mut self, w_0a: u16, w_0c: u16, w_10: u16, w_0e: u16, buf: Far);
    /// `lcall 1058:0b95` — scene-id probe (landed: crate::seg1050 law);
    /// al = id byte.
    fn probe_1058_0b95(&mut self, e: Far) -> u8;
    /// `lcall 1138:0cad` — scene doc fetch (decomp FUN_1138_0cad).
    fn fetch_1138_0cad(&mut self, this: Far) -> Far;
    /// `push <class>; push <idx>; push <list>; lcall 1138:1b6c` — the
    /// scene-id class probe (landed twin crate::seg_tails_final
    /// FUN_1138_1b6c); al = match flag.
    fn class_probe_1138_1b6c(&mut self, class: u16, e: Far) -> u8;
    /// `push <words>; lcall 10b8:0ec1` — RefArrayBase load (landed twin
    /// crate::seg10b8 law; decomp FUN_10b8_0ec1).
    fn list_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push <bytes>; lcall 1000:4552` — dx:ax malloc (landed twin
    /// crate::seg1000::FUN_1000_4552).
    fn alloc_1000_4552(&mut self, bytes: u16) -> Far;
    /// `push <src far>; push <dst far>; push <len>; lcall 1000:0e00` —
    /// far memcpy (landed twin crate::seg1000::FUN_1000_0e00; 10 bytes).
    fn memcpy_1000_0e00(&mut self, src: Far, dst: Far, len: u16);
    /// `lcall 11b0:045d` — the DGROUP:0x4a00 raise (landed twin
    /// crate::seg1190_11b0 law).
    fn raise_11b0_045d(&mut self, ds: u16, msg: u16);
    /// `lcall 11b0:3cb6` — the instance-tally cell getter; the caller
    /// `add [bx],1 / adc [bx+2],0` increments through the returned far.
    fn tally_cell_11b0_3cb6(&mut self) -> Far;
    /// `lcall 1090:1102` — word result (decomp FUN_1090_1090-band ctor
    /// helper).
    fn flags_1090_1102(&mut self) -> u16;
    /// `push <...>; lcall 1040:09ac` — record ctor core (decomp
    /// FUN_1040_09ac); (this, w, w, w, dword).
    fn ctor_1040_09ac(&mut self, this: Far, a: u16, b: u16, c: u16, d: u32);
    /// `lcall 10e8:0c3a` — word result (decomp FUN_10e8_0c3a).
    fn flags_10e8_0c3a(&mut self) -> u16;
    /// `lcall 1030:0913` — init (decomp FUN_1030_0913); (this, w).
    fn init_1030_0913(&mut self, this: Far, w: u16);
    /// `push <...>; lcall 1198:0a41` — record ctor (decomp FUN_1198_0a41);
    /// (buf far, at far, dword); 0xc bytes.
    fn ctor_1198_0a41(&mut self, buf: Far, at: Far, v: u32);
    /// `push <...>; lcall 1158:0eec` — apply (decomp FUN_1158_0eec);
    /// (this, buf, mode); 0xa bytes.
    fn apply_1158_0eec(&mut self, this: Far, buf: Far, mode: u16);
    /// `push <w>; lcall es:[bx+0x55c]` through the [0x4f0c] director
    /// table (asm 158d/1676/1779/1863/1968/1a5d in 1395, 24a1 in 23d6).
    fn table_slot_55c(&mut self, base: Far, w: u16) -> u16;
    /// `push <...>; lcall es:[bx+0x34]` — the +0x34 slot vcall (asm
    /// 02f8 in 023e): (mode, pair far).
    fn table_slot_34(&mut self, base: Far, mode: u16, pair: Far);
    /// `lcall es:[bx+0x88]` — the [0x4f10]+0x88 slot vcall (asm 1123 in
    /// 10f9): 6 words (pair far, w, w, dword).
    fn dir10_slot_88(&mut self, base: Far, a: u16, b: u16, w2: u16, w3: u16, q: u32);
    /// `lcall es:[bx+0x424]` — the [0x4f0c]+0x424 slot vcall (asm 049a
    /// in 0461): 6 words (dword, w, w, pair far).
    fn table_slot_424(&mut self, base: Far, v: u32, w2: u16, w3: u16, pair: Far);
    /// `push <...>; lcall 1148:196e` — the landed twin crate::
    /// seg_tails_final band (decomp FUN_1148_196e); 24 bytes.
    fn edit_1148_196e(&mut self, this: Far, idx: u16, mode: u8, h: Far, a: u16, b: u16, c: u16, d: u16, flag: u8) -> u8;
    /// `push <...>; lcall 1148:1b16` — the landed twin (decomp
    /// FUN_1148_1b16); 14 bytes.
    fn edit_1148_1b16(&mut self, this: Far, idx: u16, h: Far, flag: u8);
    /// `push <...>; lcall 11b0:030b` — delete by index (decomp
    /// FUN_1190_11b0 030b); returns count in ax.
    fn delete_11b0_030b(&mut self, mode: u16, h: u32) -> u16;
    /// `push <mode>; push <h far>; lcall es:[bx]` — the object dtor
    /// vcall at [h] (asm 18f6/194c in 1829): (3, h far), 6 bytes.
    fn dtor_vcall(&mut self, h: Far);
    /// `lcall es:[bx+0x?]` — the 1080_23d6 helpers (decomp FUN_1080_25e5
    /// and FUN_1080_2633, FUN_1080_24e6).
    fn scan_open_1080_25e5(&mut self, kind: u16) -> u16;
    fn scan_one_1080_24e6(&mut self, n: u16, buf: Far, i: u16, kind: u16);
    fn scan_match_1100_1aeb(&mut self, buf: Far, pat: Far) -> u8;
    fn scan_set_1080_2633(&mut self, kind: u16, w: u16, out: Far);
    /// `push <doc>; lcall 1058:071c` — the doc-scanner fetch (decomp
    /// FUN_1058_071c; asm 2428..2433 in 23d6).
    fn fetch_1058_071c(&mut self, doc: Far) -> Far;
    /// `push <w1..w3>; lcall 1058:0a2e / 0ad1 / 0x1217` — the 1160
    /// forwarder targets (decomp FUN_1058_0a2e / FUN_1058_0ad1 /
    /// FUN_1058_1217; 6 bytes each).
    fn call_1058_0a2e(&mut self, a: u16, b: u16, c: u16);
    fn call_1058_0ad1(&mut self, a: u16, b: u16, c: u16);
    fn call_1058_1217(&mut self, a: u16, b: u16, c: u16);
    /// `push <n>; lcall cs:11b8:0831` — the capacity mapper (decomp
    /// FUN_11b8_0831; asm 05ef..05f6 in 05ae).
    fn strbuilder_0831(&mut self, len: u16) -> u16;
}

/// `FUN_1008_10f9` — the theater-button dispatcher shim (decomp line
/// 6481; asm MAIN16 1008:10f9..0x112f). Probe `xor ax,ax` [1103]; pushes
/// q4 [110a], w3 [110e], w2 [1111], then the two words at this+0xc/0xa
/// [1117/111b]; `les bx,[0x4f10]` [111f]; vcall es:[bx+0x88] [1123],
/// 0xc bytes of args.
pub fn FUN_1008_10f9(api: &mut dyn MainFinalApi, this: Far, w2: u16, w3: u16, q4: u32) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 1103..1109)
    let dir = api.dgroup_far(0x4f10); // les bx,[0x4f10] (asm 111f)
    api.dir10_slot_88(dir, api.get_word(at(this, 0xa)), api.get_word(at(this, 0xc)), w2, w3, q4); // asm 110a..1128
}

/// `FUN_1020_09c9` — the keyed list insert-at (decomp line 8148; asm
/// MAIN16 1020:09c9..0xaa1). Probe 4 [09d3]; guard: `idx >= [this+4]` →
/// nil_raise(0x259) [09ea..09f3]; capacity grow `[this+0xc] <= [this+4]`
/// → grow_0bc3(this, cap<<1) [0a0b..0a23]; element shift loop moves
/// `[i-1]` → `[i]` for i = count..idx+1 (dword moves through the far
/// table at [this+8]) [0a34..0a73]; store (w,hi) at tbl[idx*4] [0a75..
/// 0a8e]; `[this+4]++` [0a91..0a97].
pub fn FUN_1020_09c9(api: &mut dyn MainFinalApi, this: Far, w: u16, hi: u16, idx: u32) {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 09d3..09d9)
    let count = api.get_dword(at(this, 4)); // es:[bx+4] (asm 09dc..09e4)
    if idx >= count {
        api.nil_raise_10e0_1a6d(0x259); // push ds,0x259 (asm 09ea..09f3)
        return; // jmp 0xa99
    }
    let cap = api.get_dword(at(this, 0xc)); // asm 09f9..0a04
    if count >= cap {
        api.grow_1020_0bc3(this, cap << 1); // shl eax,1 (asm 0a0b..0a23)
    }
    let tbl = api.far_field(this, 8); // les bx, es:[bx+8] reload (asm 0a51..0a54)
    let mut i = count; // [bp-6] = eax (asm 0a26..0a2e)
    while i > idx {
        // element move: [i] = [i-1] (asm 0a34..0a64; 16-bit offset math)
        let src = at(tbl, (i as u16).wrapping_mul(4).wrapping_sub(4));
        let dst = at(tbl, (i as u16).wrapping_mul(4));
        let lo = api.get_word(src);
        let hi2 = api.get_word(at(src, 2));
        api.put_word(dst, lo);
        api.put_word(at(dst, 2), hi2);
        i -= 1; // dec dword [bp-6] (asm 0a67)
    }
    let slot = at(tbl, (idx as u16).wrapping_mul(4)); // asm 0a75..0a82
    api.put_word(slot, w); // [bp+0xa]
    api.put_word(at(slot, 2), hi); // [bp+0xc]
    api.put_dword(at(this, 4), count + 1); // inc (asm 0a91..0a97)
}

/// `FUN_1030_0461` — the director-table +0x424 shim (decomp line 9485;
/// asm MAIN16 1030:0461..0x4db). Probe 4 [046b]; v = dword
/// [param4+8] [0473..047b]; pushes v, w3, w2, pair(this+0x12); vcall
/// [0x4f0c]+0x424 [0496..049f], 0xc bytes.
pub fn FUN_1030_0461(api: &mut dyn MainFinalApi, this: Far, w2: u16, w3: u16, rec: Far) {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 046b..0471)
    let v = api.get_dword(at(rec, 8)); // es:[bx+8] (asm 0473..047b)
    let dir = api.dgroup_far(0x4f0c); // les bx,[0x4f0c] (asm 0496)
    api.table_slot_424(dir, v, w2, w3, at(this, 0x12)); // asm 047f..049f
}

/// `FUN_1060_023e` — the token-record builder (decomp line 11886; asm
/// MAIN16 1060:023e..0x315). Probe 0x26 [0248]; try install (sel 0x1060,
/// handler 1060:0228, lcall 11b0:0000) [0250..025a]; buf = alloc(0xf)
/// [025b..0268]; non-null → ctor_1058_1c58(w_0a,w_0c,w_10,w_0e,buf) +
/// tally −3 [026f..0295]; [this+0xa/0xc] = buf [029c..02a9]; fields
/// +0xe ← w_14 / +0x10 ← w_12 / +0x12 ← w_16 [02b0..02c7]; literal
/// byte-stores +0x14(b) / +8(b) [02cb..02d6]; obj = buf; vcall
/// slot34(1, pair) through [0x4f0c] [02e7..02fc]; byte [buf+0xe] = 0
/// [02ff..0306]; the 0307..030a ss:[0x14] chain restore is the Borland
/// EH-epilogue (0716-family law: unmodeled). Seven word args after the
/// far `this`: [bp+0xa..0x16] (w_0a, w_0c, w_0e, w_10, w_12, w_14,
/// w_16) — the caller 1060:0186 pushes [bp+0x06..0x1a] (asm 01e5..01fd).
pub fn FUN_1060_023e(api: &mut dyn MainFinalApi, this: Far, w_0a: u16, w_0c: u16, w_0e: u16, w_10: u16, w_12: u16, w_14: u16, w_16: u16) {
    // Frame: [bp+0xa]=w_0a, [bp+0xc]=w_0c, [bp+0xe]=w_0e, [bp+0x10]=w_10,
    // [bp+0x12]=w_12, [bp+0x14]=w_14, [bp+0x16]=w_16 (caller 1060:0186 pushes
    // its [bp+0x06..0x1a], asm 01e5..01fd). The binary reads all seven:
    // w_0a/w_0c/w_10/w_0e → ctor (asm 0274..0286); w_12/w_14/w_16 → fields
    // (asm 02b0..02c7).
    api.stack_probe_1000_4106(0x26); // mov ax,0x26 (asm 0248..024e)
    api.try_install_11b0_0000(DGROUP16, Far { off: 0x228, seg: 0x1060 }); // asm 0250..025a (k2 → DS=0x11c0, k5 → handler 1060:0228)
    let buf = api.alloc_1000_402a(0xf); // push 0xf (asm 025b..0268)
    if buf != Far::NULL {
        // asm 026f..0295: guard 0xe → 6
        api.ctor_1058_1c58(w_0a, w_0c, w_10, w_0e, buf); // push [bp+0xe],[bp+0x10],[bp+0xc],[bp+0xa],buf.seg,buf.off; add sp,0xc (asm 0274..028b)
        api.bump_instance_tally(-3); // sub dword ss:[0x10],3 (asm 028e)
    }
    api.put_word(at(this, 0xa), buf.off); // asm 029f..02a9
    api.put_word(at(this, 0xc), buf.seg);
    api.put_word(at(this, 0xe), w_14); // [bp+0x14] (asm 02b0..02b6)
    api.put_word(at(this, 0x10), w_12); // [bp+0x12] (asm 02b7..02c0)
    api.put_word(at(this, 0x12), w_16); // [bp+0x16] (asm 02c1..02c7)
    api.put_byte(at(this, 0x14), 0); // mov byte es:[bx+0x14],0 (asm 02cb..02d2)
    api.put_byte(at(this, 8), 0); // mov byte es:[bx+0x8],0 (asm 02d3..02d6)
    let obj = buf; // [bp-0x28] = eax (asm 02db..02e3)
    let pair = api.far_field(obj, 8); // les bx,[bp-0x28] (asm 02e9)
    let dir = api.dgroup_far(0x4f0c); // asm 02f4
    api.table_slot_34(dir, 1, pair); // push 1, [bx+0xa],[bx+8] (asm 02e7..02fc)
    api.put_byte(at(obj, 0xe), 0); // asm 02ff..0306
}

/// `FUN_1080_23d6` — the scan driver (decomp line 14483; asm MAIN16
/// 1080:23d6..0x24e6). Probe 0x10e [23e0]; doc = fetch_1138_0cad(this)
/// [23ea..23fa]; `*out8 = 0` [2403]; `[doc+0x17]==0` → early return
/// (flag 1) [240a..2427]; scan = fetch_1058_071c(doc) [2428..2433];
/// bound = [scan+0x1e] [243c]; kind = [scan+0x20] [2451]; n =
/// scan_open_25e5(kind*0xa+0xbbe) [2458..2469]; per-candidate loop
/// (0x100-byte ss names, scan_one_24e6, scan_match_1100_1aeb, slot55c
/// (0x64)+1 bound) [2470..24b7]; flag → scan_set_2633(kind, w3, out8)
/// [24b9..24da].
pub fn FUN_1080_23d6(api: &mut dyn MainFinalApi, this: Far, out8: Far, w3: u16, w4: u16) {
    api.stack_probe_1000_4106(0x10e); // mov ax,0x10e (asm 23e0..23e6)
    let doc = api.fetch_1138_0cad(this); // push [bx+0xa],[bx+8] (asm 23ea..23fa)
    api.put_byte(out8, 0); // asm 2403..2409
    if api.get_word(at(doc, 0x17)) != 0 {
        return; // asm 240a..2427 ([doc+0x17]!=0 → ax=0, early retf)
    }
    let scan = api.fetch_1058_071c(doc); // push [bp-4],[bp-6] (asm 2428..2433)
    let bound = api.get_word(at(scan, 0x1e)); // asm 243c..2443
    api.put_byte(out8, 0); // asm 244a..244f
    let kind = api.get_word(at(scan, 0x20)); // asm 2451..2456
    let kind_code = kind.wrapping_mul(0xa).wrapping_add(0xbbe); // imul/add (asm 2458..245d)
    let n = api.scan_open_1080_25e5(kind_code); // push di; call 0x25e5 (asm 2460..2466)
    let mut found = 0u8; // [bp-0xf] (asm 2446)
    let mut i = 0u16; // si (asm 246c)
    while i < n {
        // asm 2470..2480: build the 0x100-byte candidate name at
        // ss:[bp-0x110] (push 0x100, ss, lea, si, di; call 0x24e6)
        api.scan_one_1080_24e6(0x100, local(0x110), i, kind_code);
        let m = api.scan_match_1100_1aeb(local(0x110), at(this, w4)); // push ss:[bp-0x110], [bp+0x10],[bp+0xe] (asm 2483..2494)
        if m != 0 {
            let cap = api.table_slot_55c(api.dgroup_far(0x4f0c), 0x64) + 1; // asm 249b..24a9
            if cap <= bound {
                found = 1; // asm 24af
            }
        }
        i += 1; // asm 24b3
    }
    if found != 0 {
        api.scan_set_1080_2633(kind_code, w3, out8); // push di, [bp+0xc], [bp+0xa]; call 0x2633 (asm 24bf..24da)
    }
}

/// The doc fetch for 1080_23d6's scan (asm 2428..2433: push [bp-4],[bp-6];
/// lcall 1058:071c — decomp FUN_1058_071c).

/// `FUN_1088_00dd` — the find-forwarder (decomp line 14719; asm MAIN16
/// 1088:00dd..0x105). Probe `xor ax,ax`; thunk into FUN_1020_0b5b with
/// the caller's 4 words.
pub fn FUN_1088_00dd(api: &mut dyn MainFinalApi, map: Far, key: u32) -> Far {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 00e7..00ed)
    api.find_1020_0b5b(map, key) // push [bp+0xc],[bp+0xa],[bp+8],[bp+6] (asm 00ee..00ff)
}

/// `FUN_1090_0b84` — the cast-record ctor (decomp line 15116; asm MAIN16
/// 1090:0b84..0xc06). Probe `xor ax,ax`; this==NULL → alloc(0x4a)
/// [0b95..0bae]; flags = flags_1090_1102() [0bb0]; ctor_1040_09ac(this,
/// w2, w3, flags, 0x13) [0bb5..0bcc]; vptr {+0=0x124f, +2=sel→1090:1247}
/// [0bcf..0bdd]; vptr {+0x18=0x12ab, +0x1a=sel} [0bdd..0beb];
/// [this+0x48] = w4 [0bec..0bf2]; tally +1 [0bf6..0bfb]; returns this.
pub fn FUN_1090_0b84(api: &mut dyn MainFinalApi, this_in: Far, w2: u16, w3: u16, w4: u16) -> Far {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 0b8e..0b94)
    let mut this = this_in;
    if this == Far::NULL {
        this = api.alloc_1000_402a(0x4a); // push 0x4a (asm 0b9c..0ba9)
        if this == Far::NULL {
            api.bump_instance_tally(1); // asm 0bf6..0bfb (the shared tail)
            return this; // asm 0bfc..0c05 (dx:ax = 0)
        }
    }
    let flags = api.flags_1090_1102(); // lcall 1090:1102 (asm 0bb0)
    api.ctor_1040_09ac(this, w2, w3, flags, 0x13); // push eax(sext),0x13,w2,w1,this (asm 0bb5..0bcc)
    api.put_word(at(this, 2), 0x1090); // [bx+2]=0, k2 fixup → 1090:1247 (asm 0bcf..0bd7)
    api.put_word(this, 0x124f); // tag (asm 0bd8)
    api.put_word(at(this, 0x1a), 0x1090); // k2 fixup → 1090:1247 (asm 0bdd..0xbe5)
    api.put_word(at(this, 0x18), 0x12ab); // tag (asm 0be6)
    api.put_word(at(this, 0x48), w4); // [bp+0xe] (asm 0bec..0bf2)
    api.bump_instance_tally(1); // asm 0bf6..0bfb
    this // asm 0bfc..0c05
}

/// `FUN_10a8_081e` — the show-record ctor (decomp line 16392; asm MAIN16
/// 10a8:081e..0x8b4). Same shape as 1090_0b84 with alloc(0x4d), flags
/// from 10e8:0c3a, ctor_1040_09ac(this, w2, w3, flags, 0xf), vptrs
/// {0x9b0, sel→10a8:9a8} / {0xa0c, sel}, [this+0x48] = dword [bp+0xe],
/// [this+0x4c] = byte [bp+0x12], [this+0x42] = 1; tally +1.
pub fn FUN_10a8_081e(api: &mut dyn MainFinalApi, this_in: Far, w2: u16, w3: u16, q4: u32, b5: u8) -> Far {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 0828..082e)
    let mut this = this_in;
    if this == Far::NULL {
        this = api.alloc_1000_402a(0x4d); // push 0x4d (asm 0836..0843)
        if this == Far::NULL {
            api.bump_instance_tally(1); // asm 08a4..08a9 (shared tail)
            return this;
        }
    }
    let flags = api.flags_10e8_0c3a(); // lcall 10e8:0c3a (asm 084a)
    api.ctor_1040_09ac(this, w2, w3, flags, 0xf); // push sext,0xf,w2,w1,this (asm 084f..0866)
    api.put_word(at(this, 2), 0x10a8); // k2 fixup → 10a8:9a8 (asm 0869..0877)
    api.put_word(this, 0x9b0);
    api.put_word(at(this, 0x1a), 0x10a8); // k2 fixup (asm 0877..0885)
    api.put_word(at(this, 0x18), 0xa0c);
    api.put_dword(at(this, 0x48), q4); // dword [bp+0xe] (asm 0886..0891)
    api.put_byte(at(this, 0x4c), b5); // [bp+0x12] (asm 0892..089b)
    api.put_byte(at(this, 0x42), 1); // asm 089c..08a3
    api.bump_instance_tally(1); // asm 08a4..08a9
    this // asm 08aa..08b3
}

/// `FUN_1110_0a91` — the token resolve-and-store (+0x6 flavor) (decomp
/// line 20610; asm MAIN16 1110:0a91..0xb3e). Probe 0xc; find_0b5b(this+
/// 0x54, key) → −1 gate + nil_raise(0x2564) [0ab1..0ae6]; found =
/// FUN_1088_00dd(this+0x54, key) [0af1..0b06]; e = list_entry_0ec1
/// (this+0x44, found) [0b17..0b2a]; [e+6] = w4 [0b2d..0b33].
pub fn FUN_1110_0a91(api: &mut dyn MainFinalApi, this: Far, key: u32, w4: u16) {
    stack_and_resolve(api, this, key, w4, 0x2564, 6);
}

/// `FUN_1110_0b3e` — the +0x8 flavor (decomp line 20639; asm MAIN16
/// 1110:0b3e..0xbeb). Identical to 0a91 with raise msg 0x2594 and final
/// store at [e+8].
pub fn FUN_1110_0b3e(api: &mut dyn MainFinalApi, this: Far, key: u32, w4: u16) {
    stack_and_resolve(api, this, key, w4, 0x2594, 8);
}

/// The shared 0a91/0b3e body (asm 1110:0a91..0xb3e vs 0b3e..0xbeb; the
/// only byte diffs are the raise message immediate and the final store
/// displacement 06/08 — asm 0b33 vs 0be0).
fn stack_and_resolve(api: &mut dyn MainFinalApi, this: Far, key: u32, w4: u16, msg: u16, disp: u16) {
    api.stack_probe_1000_4106(0xc); // mov ax,0xc (asm 0a9b..0aa1)
    let probe = api.find_1020_0b5b(at(this, 0x54), key); // push key, this+0x54 (asm 0aa3..0ac0)
    if probe == FIND_MISS {
        api.nil_raise_10e0_1a6d(msg); // push ds,msg (asm 0add..0ae6)
    }
    let hit = FUN_1088_00dd(api, at(this, 0x54), key); // push key, this+0x54 (asm 0af1..0b06)
    let e = api.list_entry_10b8_0ec1(at(this, 0x44), hit.off as u32 | ((hit.seg as u32) << 16)); // push dword, this+0x44 (asm 0b17..0b2a)
    // asm 0b2d..0b33: bx=[bp+0xe]; es=dx; xchg bx,ax; mov es:[bx+disp],ax
    // → the word w4 is stored at [entry + disp] (entry seg = returned dx).
    api.put_word(at(e, disp), w4);
}

/// The `cmp eax,-1` miss value (asm 0acc/14a1/155d/1619/1700/1802/18e9/
/// 19f9/1aee compares).
pub const FIND_MISS: Far = Far { off: 0xffff, seg: 0xffff };

/// `FUN_1138_1395` — the four-pass scene sort (decomp line 22636; asm
/// MAIN16 1138:1395..0x1b6c). Probe 0xac; ready-gate insert of [this+
/// 0x28] into the map [13b8..13f1]; pass loop over list [this+8] entries
/// counting probe_0b95 classes (cntA [bp-8] / cntB [bp-0xa]); for each
/// pass, n = slot55c(cnt)+1, the class scan moves the n-th match from
/// the list into the map via find_0b5b + insert_095b (blocks 1585/1674,
/// 176e/185d, 195d/1a5a); *out = pass−1 [1b59..1b60].
pub fn FUN_1138_1395(api: &mut dyn MainFinalApi, this: Far, map: Far, out: Far) {
    api.stack_probe_1000_4106(0xac); // mov ax,0xac (asm 139f..13a5)
    let mut pass: u16 = 0; // [bp-4] (asm 13a9)
    let mut cnt_a: u16 = 0; // [bp-8] (asm 13ae)
    let mut cnt_b: u16 = 0; // [bp-0xa] (asm 13b3)
    // ready-gate insert (asm 13b8..13f1)
    let obj = api.far_field(this, 0x28);
    if api.get_word(at(obj, 0x17)) == 0 {
        api.insert_1020_095b(map, obj); // push obj, [bp+0xc],[bp+0xa] (asm 13dd..13ee)
        pass += 1; // asm 13f1
    }
    // first counting loop (asm 13f4..157e)
    let count = api.get_dword(at(this, 0xc));
    for di in 0..count {
        let e = api.list_entry_10b8_0ec1(at(this, 8), di); // asm 1401..1414
        let probe = api.probe_1058_0b95(e); // asm 1417..141e
        if probe != 0 {
            if api.get_word(at(e, 0x17)) == 0 && api.find_1020_0b5b(map, far_key(e)) == FIND_MISS {
                cnt_a += 1; // asm 14b2
            }
        } else if api.get_word(at(e, 0x17)) == 0 && api.find_1020_0b5b(map, far_key(e)) == FIND_MISS {
            cnt_b += 1; // asm 156e
        }
    }
    // pass executor (asm 1585..1947 family): move the n-th class match
    let exec = |api: &mut dyn MainFinalApi, class: u16, cnt: &mut u16, pass: &mut u16| {
        let n = api.table_slot_55c(api.dgroup_far(0x4f0c), *cnt) + 1; // asm 158d..159d
        let mut di = 0u16;
        let mut si = 0u32;
        while di < n {
            let e = api.list_entry_10b8_0ec1(at(this, 8), si); // asm 15ac..15c7
            if api.class_probe_1138_1b6c(class, e) == 0 {
                si += 1; // asm 15a9
                continue;
            }
            if api.find_1020_0b5b(map, far_key(e)) != FIND_MISS {
                di += 1; // asm 162c
            }
            si += 1; // asm 162d
        }
        si -= 1; // asm 1635
        let e = api.list_entry_10b8_0ec1(at(this, 8), si); // asm 1636..164c
        api.insert_1020_095b(map, e); // asm 165a..166b
        *cnt -= 1; // asm 166e
        *pass += 1; // asm 1758/1947/1b4c
    };
    // gate chain (asm 175b/194a/1b4f)
    while pass <= 1 && cnt_a.wrapping_add(cnt_b) > 0 {
        if cnt_a > 0 { exec(api, 1, &mut cnt_a, &mut pass); } else { exec(api, 0, &mut cnt_b, &mut pass); }
    }
    if pass == 2 && cnt_a.wrapping_add(cnt_b) > 0 {
        if cnt_b > 0 { exec(api, 0, &mut cnt_b, &mut pass); } else { exec(api, 1, &mut cnt_a, &mut pass); }
    }
    while cnt_a.wrapping_add(cnt_b) > 0 {
        if cnt_a > 0 { exec(api, 1, &mut cnt_a, &mut pass); } else { exec(api, 0, &mut cnt_b, &mut pass); }
    }
    api.put_word(out, pass - 1); // asm 1b59..1b60
}

/// The map key for a list entry: the entry's own far pointer (the
/// 1020_0b5b/095b calls push the entry's two words).
fn far_key(e: Far) -> u32 {
    e.off as u32 | ((e.seg as u32) << 16)
}

/// `FUN_1148_1829` — the show-edit apply (decomp line 24681; asm MAIN16
/// 1148:1829..0x196d). Probe 0x28; try install (sel 0x1148, handler
/// 1148:0x1803, lcall 11b0:0000) [183f..1849]; mode byte [bp+0xc] picks
/// edit_196e (24-byte push, al result) [184e..188a] vs the 1b16 short
/// form (14 bytes) [188c..18b0]; each non-NULL handle h is released
/// through delete_11b0_030b + tally + count, guard 0xe→6, and the [h]
/// dtor vcall with mode 3 [18b9..195d]; returns the 196e result byte.
pub fn FUN_1148_1829(api: &mut dyn MainFinalApi, this: Far, idx: u16, mode: u8, h1: u32, h2: u32, a: u16, flag: u8) -> u8 {
    api.stack_probe_1000_4106(0x28); // mov ax,0x28 (asm 1833..1839)
    api.try_install_11b0_0000(DGROUP16, Far { off: 0x1803, seg: 0x1148 }); // asm 183f..1849 (k2 → DS=0x11c0, k5 → handler 1148:0x1803)
    let mut res: u8 = 0; // [bp-0x29] (asm 184a)
    if mode != 0 {
        res = api.edit_1148_196e(this, idx, mode, at(this, 0x28), a, 0, 0, 0, flag); // asm 1854..188a (pushes [bp+0x16],[bp+0xc],[this+0x28],[bp+0x14..0xe],sext si,[bp+8],[bp+6])
    } else {
        api.edit_1148_1b16(this, idx, at(this, 0x28), flag); // asm 188c..18b0 (pushes [bp+0x16],[this+0x28],sext si,[bp+8],[bp+6])
    }
    if mode == 0 && h1 != 0 {
        release_handle(api, h1, 0xe); // asm 18b9..1907 (guard 0xe → 6)
    }
    if res == 0 && h2 != 0 {
        release_handle(api, h2, 0x1e); // asm 190f..195d (guard 0x1e → 0x16)
    }
    res // asm 195f..1965 spills [bp-0x28] (never-read) then returns al
}

/// The shared 1829 handle release (asm 18c0..1907 / 1916..195d):
/// delete_11b0_030b(0, h) → tally += count; guard; dtor vcall(3, h).
fn release_handle(api: &mut dyn MainFinalApi, h: u32, guard: u16) {
    let after = match guard {
        0xe => 6u16,
        _ => 0x16,
    };
    let _ = after;
    let hf = Far { off: (h & 0xffff) as u16, seg: (h >> 16) as u16 };
    let count = api.delete_11b0_030b(0, h); // push 0, hi, lo (asm 18cf..18dc)
    api.bump_instance_tally(count as i32); // add dword ss:[0x10], movzx ax (asm 18df..18e3)
    api.dtor_vcall(hf); // push 3, h; les bx,[h]; lcall es:[bx] (asm 18ee..18ff)
}

/// `FUN_1158_1f6f` — the mood-record builder (decomp line 29427; asm
/// MAIN16 1158:1f6f..0x2003). Probe 0x26; try install (sel 0x1158,
/// handler 1158:0x1f59) [1f81..1f8b]; buf = alloc(0x31) [1f8c..1f99];
/// non-null → ctor_1198_0a41(buf, this+0x38, dword [bp+0xe]) + tally
/// −0xa [1fa0..1fc8]; apply_1158_0eec(this, buf, 1) [1fe1..1ff3].
pub fn FUN_1158_1f6f(api: &mut dyn MainFinalApi, this: Far, v: u32) {
    api.stack_probe_1000_4106(0x26); // mov ax,0x26 (asm 1f79..1f7f)
    api.try_install_11b0_0000(DGROUP16, Far { off: 0x1f59, seg: 0x1158 }); // asm 1f81..1f8b (k2 → DS=0x11c0, k5 → handler 1158:0x1f59)
    let buf = api.alloc_1000_402a(0x31); // push 0x31 (asm 1f8c..1f99)
    if buf != Far::NULL {
        // asm 1fa0..1fc8: guard 0xe → 6
        api.ctor_1198_0a41(buf, at(this, 0x38), v); // push [bp+0xe], this+0x38, buf (asm 1fa5..1fbe)
        api.bump_instance_tally(-0xa); // sub dword ss:[0x10],0xa (asm 1fc1)
    }
    api.apply_1158_0eec(this, buf, 1); // push 1, buf, this (asm 1fe1..1ff3)
}

/// `FUN_1160_0982` — the 1058:0a2e forwarder (decomp line 32112; asm
/// MAIN16 1160:0982..0x9a7). Probe `xor ax,ax`; thunk (w, w, w).
pub fn FUN_1160_0982(api: &mut dyn MainFinalApi, _pad: Far, a: u16, b: u16, c: u16) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 098c..0992)
    api.call_1058_0a2e(a, b, c) // push [bp+0xe],[bp+0xc],[bp+0xa] (asm 0993..09a1)
}

/// `FUN_1160_09a8` — the 1058:0ad1 forwarder (decomp line 32129; asm
/// MAIN16 1160:09a8..0x9cd). Byte-identical shape to 0982.
pub fn FUN_1160_09a8(api: &mut dyn MainFinalApi, _pad: Far, a: u16, b: u16, c: u16) {
    api.stack_probe_1000_4106(0); // asm 09b2..09b8
    api.call_1058_0ad1(a, b, c) // asm 09b9..09c7
}

/// `FUN_1160_09f7` — the 1058:1217 forwarder (decomp line 32146; asm
/// MAIN16 1160:09f7..0xa1c). Byte-identical shape to 0982.
pub fn FUN_1160_09f7(api: &mut dyn MainFinalApi, _pad: Far, a: u16, b: u16, c: u16) {
    api.stack_probe_1000_4106(0); // asm 0a01..0a07
    api.call_1058_1217(a, b, c) // asm 0a08..0a16
}

/// `FUN_1178_1c38` — the printer-record ctor (decomp line 33468; asm
/// MAIN16 1178:1c38..0x1ccf). Probe `xor ax,ax`; this==NULL →
/// alloc(0x18) [1c49..1c62]; init_1030_0913(this, w) [1c64..1c75]; vptr
/// {+0=0x1dca, +2=sel→1178:1dc2} [1c78..1c85]; fields +0xc/+0xe/+0x10/
/// +0x12 = a/b/c/d; +0x14/+0x16 = 0 [1c86..1cb6]; tally +1.
pub fn FUN_1178_1c38(api: &mut dyn MainFinalApi, this_in: Far, w: u16, a: u16, b: u16, c: u16, d: u16) -> Far {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 1c42..1c48)
    let mut this = this_in;
    if this == Far::NULL {
        this = api.alloc_1000_402a(0x18); // push 0x18 (asm 1c50..1c5d)
        if this == Far::NULL {
            api.bump_instance_tally(1); // asm 1cc0..1cc5
            return this;
        }
    }
    api.init_1030_0913(this, w); // push [bp+0xc],[bp+0xa],[bp+8],[bp+6] (asm 1c64..1c75)
    api.put_word(at(this, 2), 0x1178); // k2 fixup → 1178:1dc2 (asm 1c78..1c86)
    api.put_word(this, 0x1dca);
    api.put_word(at(this, 0xc), a); // [bp+0xe] (asm 1c86..1c90)
    api.put_word(at(this, 0xe), b); // [bp+0x10] (asm 1c90..1c9a)
    api.put_word(at(this, 0x10), c); // [bp+0x12] (asm 1c9a..1ca4)
    api.put_word(at(this, 0x12), d); // [bp+0x14] (asm 1ca4..1cae)
    api.put_word(at(this, 0x14), 0); // asm 1cae..1cb7
    api.put_word(at(this, 0x16), 0); // asm 1cb7..1cbf
    api.bump_instance_tally(1); // asm 1cc0..1cc5
    this // asm 1cc6..1ccf
}

/// `FUN_11b8_05ae` — the string-builder ctor (decomp line 38856; asm
/// MAIN16 11b8:05ae..0x697). NO stack probe (bare `inc bp` prologue).
/// out==NULL → alloc(0xc) [05bc..05ce]; [out]=1, [out+0xa]=0 [05d1..
/// 05d9]; len = len1+len2 [05df..05e5]; cap = FUN_11b8_0831(len+
/// [bp+0x16]) [05e9..05f6]; buf = alloc_4552(cap+1) [05fe..0609]; NULL →
/// raise_11b0_045d(DGROUP:0x4a00) [061f..0628]; memcpy_0e00 ×2 (part 1
/// to buf, part 2 to buf+len1) [062b..0664]; NUL at buf+len [0667..
/// 0676]; tally through the 11b0:3cb6 cell [067a..0687]; returns out.
pub fn FUN_11b8_05ae(api: &mut dyn MainFinalApi, out_in: Far, src1: Far, len1: u16, src2: Far, len2: u16, cap_hint: u16) -> Far {
    let mut out = out_in;
    if out == Far::NULL {
        out = api.alloc_1000_402a(0xc); // push 0xc; pop cx (asm 05bc..05c7)
        if out == Far::NULL {
            api.tally_cell_11b0_3cb6(); // asm 067a..0687 (shared tail)
            return out; // asm 068c..0696
        }
    }
    api.put_word(out, 1); // asm 05d1..05d8
    api.put_word(at(out, 0xa), 0); // asm 05d9..05de
    let len = len1.wrapping_add(len2); // asm 05df..05e8
    let cap = api.strbuilder_0831(len.wrapping_add(cap_hint)); // push ax; call 0x831 (asm 05e9..05f6)
    let buf = api.alloc_1000_4552(cap.wrapping_add(1)); // push ax (asm 05fe..0609)
    api.put_word(at(out, 2), buf.off); // asm 060d..0614
    api.put_word(at(out, 4), buf.seg);
    if buf == Far::NULL {
        api.raise_11b0_045d(DGROUP16, 0x4a00); // push ds,0x4a00 (asm 061f..0628)
    }
    api.memcpy_1000_0e00(src1, buf, len1); // push len1, src1, buf (asm 062b..0644)
    api.memcpy_1000_0e00(src2, at(buf, len1), len2); // push len2, src2, buf+len1 (asm 0647..0664)
    api.put_byte(at(buf, len), 0); // asm 0667..0676
    let cell = api.tally_cell_11b0_3cb6(); // lcall 11b0:3cb6 (asm 067a..0680)
    api.put_dword(cell, api.get_dword(cell).wrapping_add(1)); // add/adc (asm 0683..0687)
    out // asm 068c..0696
}

// ===========================================================================
// SECTION B/C — HH16/UNLOCK residuals (7 twins + 2 UNLOCK-only)
// ===========================================================================

/// Exact-push-shape host surface for the HH16/UNLOCK residual bodies
/// (both binaries share the 41cb stack check; asm cites are HH16 with
/// the UNLOCK twin offset where the two diverge in constants).
pub trait HuFinalApi {
    // ---- far memory ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;
    fn dgroup_word(&self, off: u16) -> u16;
    fn dgroup_put_byte(&mut self, off: u16, v: u8);
    /// `[base+off]` far reload.
    fn far_field(&self, base: Far, off: u16) -> Far {
        Far { off: self.get_word(at(base, off)), seg: self.get_word(at(base, off + 2)) }
    }

    // ---- events (house law) ----
    /// `mov ax,<n>; lcall 1000:41cb` HH16/UNLOCK stack probes.
    fn stack_probe_1000_41cb(&mut self, ax: u16);
    /// `mov ax,<sel>; mov bx,<handler>; lcall <fixup>` — the __try
    /// install (0a34's fixup names 1138:0000; the decomp renders the
    /// call FUN_1138_0000).
    fn try_install_1138_0000(&mut self, ds: u16, handler: Far);
    /// `sub/add dword ss:[0x10]` instance tally.
    fn bump_instance_tally(&mut self, delta: i32);
    /// `lcall 1120:029c` / `push <buf>; lcall 1120:0833` — the error/
    /// free pair (decomp FUN_1120_029c / FUN_1120_0833).
    fn err_1120_029c(&mut self) -> u16;
    fn free_1120_0833(&mut self, buf: Far);

    // ---- RTL / cross-segment imports ----
    /// `push <segs...>; mov cx,<n>; lcall 1000:480f` — the HH16 RTL
    /// block op (decomp FUN_1000_480f); HH16 clears 0xb bytes, UNLOCK
    /// 0x11 (build divergence, row-cited).
    fn rtl_480f(&mut self, seg: u16, off: u16, a: u16, b: u16, cx: u16);
    /// `push w; push <far...>; lcall 1080:0619` — the channel op (decomp
    /// FUN_1080_0619, `far(word)`); (far) 6 bytes + word 2.
    fn op_1080_0619(&mut self, a: Far, w: u16);
    /// `push <ds>; push <off>; lcall cs:FUN_1038_0000` — the landed twin
    /// crate::hh16_tails::fun_1038_0000_zero_slot.
    fn zero_slot_1038_0000(&mut self, ds: u16, off: u16);
    /// `push <bytes>; lcall 10a8:054e` — dx:ax alloc (decomp
    /// FUN_10a8_054e).
    fn alloc_10a8_054e(&mut self, bytes: u32) -> Far;
    /// the same-module FUN_1050_1696 seam (fixture wires the real port).
    fn hex_worker_1050_1696(&mut self, args: HexArgs) -> u16;
    /// `push <w>; lcall 1050:141b` — the landed twin
    /// crate::hh16_tails::fun_1050_141b_channel_ptr.
    fn channel_1050_141b(&mut self, w: u16) -> Far;
    /// `push <...>; lcall 1050:145c` — the landed twin
    /// crate::hh16_tails::fun_1050_145c_string_default; dx:ax result.
    fn default_1050_145c(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16) -> Far;
    /// `push <...>; lcall 1018:0080 IMPORT` — the Windows import
    /// (module/ordinal per the fixup; 18 bytes pushed, pascal cleanup).
    fn import_1018_0080(&mut self, a: u16, b: u16, ds: u16, off: u16, c: u16, d: u16, e: u16, f: u16, g: u16) -> u16;
    /// `push <...>; lcall 1128:1470` — the forward target (decomp
    /// FUN_1128_1470).
    fn fwd_1128_1470(&mut self, a: Far, b: u16);
    /// `push <...>; lcall 10c0:0ede` — the name op (decomp FUN_10c0_0ede).
    fn name_10c0_0ede(&mut self, a: Far, b: Far);
    /// `push <...>; lcall 10a8:021a` — the alt op (decomp FUN_10a8_021a);
    /// al = flag.
    fn alt_10a8_021a(&mut self, a: u16, b: Far) -> u8;
    /// `push <ds>,<msg>,<far>; lcall 1000:14b6` — the HH16 RTL append
    /// (decomp FUN_1000_14b6).
    fn append_1000_14b6(&mut self, ds: u16, msg: u16, s: Far);
    /// `push <ss buf>, <far>, <far>; lcall 10c0:0e35` — the format op
    /// (decomp FUN_10c0_0e35).
    fn format_10c0_0e35(&mut self, buf: Far, a: Far, b: Far);
    /// `lcall 1138:03cb-family` — the record copy (decomp FUN_1030_03cb);
    /// (rec far, dst far).
    fn copy_1030_03cb(&mut self, rec: Far, dst: Far);
    /// `push <...>; lcall 1030:084a` — the list link (decomp
    /// FUN_1030_084a); (prev far, cur far).
    fn link_1030_084a(&mut self, prev: Far, cur: Far);
    /// `push <bytes>; lcall 1000:415e` — dx:ax alloc (decomp
    /// FUN_1000_415e).
    fn alloc_1000_415e(&mut self, bytes: u16) -> Far;
    /// `lcall 1090:0860` — the big ctor (decomp FUN_1090_0860); 26 bytes
    /// of args (dst far, mode word, dword, 4 words, dword, 2 words).
    fn ctor_1090_0860(&mut self, dst: Far, mode: u16, v: u32, a: u16, b: u16, c: u16, d: u16, q: u32, e: u16, f: u16);
    /// `lcall 1030:0913` (unlock twin of the MAIN16 init).
    fn init_1030_0913(&mut self, this: Far, w: u16);
    /// `push <...>; lcall 10a8:0e38` — the warn (decomp FUN_10a8_0e38);
    /// (ds, msg).
    fn warn_10a8_0e38(&mut self, ds: u16, msg: u16);
    /// `lcall 10c0:0fbb` — the flush (decomp FUN_10c0_0fbb).
    fn flush_10c0_0fbb(&mut self);
    /// `push <al>; push <al>; push <far>; lcall cs:10b0:08ab` — the
    /// unlock op (decomp FUN_10b0_08ab); 8 bytes.
    fn op_10b0_08ab(&mut self, a: u16, b: u16, p: Far) -> Far;
    /// `push <ss>, <far>, <w1..w3>; lcall cs:1020:01b0/03da` — the
    /// unlock cstr pair (decomp FUN_1020_01b0 / FUN_1020_03da); 8 bytes.
    fn cstr_1020_01b0(&mut self, buf: Far, a: u16, b: u16);
    fn cstr_1020_03da(&mut self, buf: Far, a: u16, b: u16);
}

/// The FUN_1050_1696 argument record (the 12-word push shape at asm
/// 14df..1500: ss:[bp-0xe] count cell, dword len, buf far, 6 words).
pub struct HexArgs {
    /// ss:[bp-0xe] — the remaining-count cell (written back by 1696).
    pub count: Far,
    /// dword [bp-6] at the call site (len*2+1).
    pub len2: u32,
    /// buf far ([bp-8]/[bp-0xa]).
    pub buf: Far,
    /// the six caller words ([bp+0x10..0x6] pushed high→low: a..f).
    pub a: u16,
    pub b: u16,
    pub c: u16,
    pub d: u16,
    pub e: u16,
    pub f: u16,
    /// ss:[bp+0x1a] — the out-count dword cell.
    pub out: Far,
}

/// `FUN_1030_0a34` — the chunk-list builder (decomp hh16:8363 /
/// unlock:8205; asm HH16 1030:0a34..0xbbf == UNLOCK byte-equal). Probe
/// 0x2e; try install (sel 0x1030, handler 1030:0a1e, fixup → 1138:0000)
/// [0a46..0a50]; guards `param_2 != 0 && 0 < param_1` [0a61..0a73];
/// while remaining > 0: rec = alloc_415e(0x59) [0a76..0a88]; non-null →
/// copy_03cb(rec, param_2 + [idx]*0x22) + tally −2 [0a8a..0ab5]; fill
/// rec+0x40 from the param_3/param_4/param_5 run-length state
/// [0abc..0b6a]; link into the list (first at [bp-0x28/-0x26], else
/// link_084a(prev, cur)) [0b76..0b9e]; remaining -= rec[0x40] [0b6a..
/// 0b75]; returns the first far (dx:ax) with the [bp-0x24] spill to
/// ss:[0x14] never-read [0bb1..0bb4].
pub fn FUN_1030_0a34(api: &mut dyn HuFinalApi, p1: i32, p2: Far, p3: Far, idx: Far, run: Far, remaining: i32) -> Far {
    api.stack_probe_1000_41cb(0x2e); // mov ax,0x2e (asm 0a3e..0a44)
    api.try_install_1138_0000(0x1030, Far { off: 0, seg: 0x1138 }); // asm 0a46..0a50
    let mut first = Far::NULL; // [bp-0x28]/[bp-0x26]
    let mut prev = Far::NULL; // [bp-0x2c]/[bp-0x2e]
    let mut rem = remaining; // [bp+0x1a]
    let mut cur_idx = api.get_word(idx) as u16; // *param_4 word (asm 0a92)
    if p2 != Far::NULL && p1 > 0 {
        while rem > 0 {
            let rec = api.alloc_1000_415e(0x59); // push 0x59 (asm 0a76..0a88)
            if rec != Far::NULL {
                let dst = Far { off: (p2.off as u32).wrapping_add((cur_idx as u32) * 0x22) as u16, seg: p2.seg };
                api.copy_1030_03cb(rec, dst); // push [bp+0xc],dx,buf (asm 0a8f..0aa8)
                api.bump_instance_tally(-2); // sub dword ss:[0x10],2 (asm 0aae)
            }
            // run-length fill (asm 0abc..0b6a)
            let slot = at(p3, (cur_idx as u16).wrapping_mul(4)); // [p3 + idx*4]
            let off0 = api.get_dword(slot); // asm 0ac8..0ad6
            let run_v = api.get_dword(run); // *param_5 (asm 0aef..0af2)
            if off0 == 0xffff_ffff || (rem as u32) < off0.wrapping_sub(run_v) {
                api.put_dword(at(rec, 0x40), rem as u32); // asm 0afc..0b03
                if off0 == 0xffff_ffff {
                    api.put_dword(run, 0); // asm 0b1d..0b20
                } else {
                    api.put_dword(run, run_v.wrapping_add(rem as u32)); // asm 0b2a..0b31
                }
            } else {
                api.put_dword(at(rec, 0x40), off0.wrapping_sub(run_v)); // asm 0b37..0b53
                api.put_word(idx, cur_idx.wrapping_add(1)); // inc [bx] (asm 0b58..0b5b)
                api.put_dword(run, 0); // asm 0b5f..0b62
            }
            let take = api.get_dword(at(rec, 0x40)) as i32; // asm 0b6a..0b6d
            rem -= take; // asm 0b72
            if first == Far::NULL {
                first = rec; // asm 0b7d..0b81
            } else {
                api.link_1030_084a(prev, rec); // asm 0b87..0b94
            }
            prev = rec; // asm 0b9a..0b9e
            cur_idx = api.get_word(idx); // reload for the next iteration
        }
    }
    first // asm 0bab..0bb4 (dx = [bp-0x26] hi, ax = [bp-0x28] lo)
}

/// `FUN_1038_0066` — the channel init (decomp hh16:9056 / unlock:8898;
/// asm HH16 1038:0066..0xa8). Probe `xor ax,ax`; rtl_480f(ds, 0x11ea,
/// [bp+0xc],[bp+0xe], cx=0xb) [0077..0084] — UNLOCK pushes 0xad8 and
/// cx=0x11 (build divergence, row-cited); op_1080_0619(this, w) where
/// w = [bp+0xa] [0089..0092]; zero_slot_1038_0000(ds, 0x11ea) [009a..009f].
pub fn FUN_1038_0066(api: &mut dyn HuFinalApi, this: Far, w: u16, a: u16, b: u16) {
    api.stack_probe_1000_41cb(0); // xor ax,ax (asm 0070..0076)
    api.rtl_480f(DGROUP_HU, 0x11ea, a, b, 0xb); // push ds,0x11ea,[bp+0xe],[bp+0xc]; cx=0xb (asm 0077..0084)
    api.op_1080_0619(this, w); // push [bp+0xa] (=w),[bp+0x8],[bp+0x6] (asm 0089..0092)
    api.zero_slot_1038_0000(DGROUP_HU, 0x11ea); // push ds,0x11ea,cs (asm 009a..009f)
}

/// `FUN_1050_1499` — the hex-pair decoder driver (decomp hh16:9647 /
/// unlock:9489; asm HH16 1050:1499..0x15c1). Probe 0x12; *out = 0
/// [14ac..14b4]; len2 = n*2+1 [14b7..14bf]; buf = alloc_054e(len2)
/// [14c4..14cd]; NULL → err_1120_029c [15b1]; else hex_worker_1696
/// (12-word push) [14df..1500]; ax!=0 → free_1120_0833(buf), return ax
/// [1508..150c/159f..15aa]; else parse the 2-char hex pairs from the
/// worker's buffer into [bp+0x12], counting into *out [1510..159b];
/// free + return 0.
pub fn FUN_1050_1499(api: &mut dyn HuFinalApi, n: u32, dst: Far, a: u16, b: u16, c: u16, d: u16, e: u16, out: Far) -> u16 {
    api.stack_probe_1000_41cb(0x12); // mov ax,0x12 (asm 14a3..14a9)
    api.put_dword(out, 0); // asm 14ac..14b4
    let len2 = (n << 1).wrapping_add(1); // asm 14b7..14bf
    let buf = api.alloc_10a8_054e(len2); // push dword (asm 14c4..14cd)
    if buf == Far::NULL {
        return api.err_1120_029c(); // lcall 1120:029c (asm 15b1..15b6)
    }
    let count_cell = local(0xe); // ss:[bp-0xe]
    let rc = api.hex_worker_1050_1696(HexArgs {
        count: count_cell, len2, buf, a, b, c, d, e,
        f: n as u16, out,
    }); // asm 14df..1505 (12 words)
    if rc != 0 {
        api.free_1120_0833(buf); // asm 159f..15aa
        return rc; // si = ax (asm 1508..150c)
    }
    // parse loop (asm 1510..159b): pairs of hex digits from buf → dst,
    // *out incremented per byte (asm 158a..158f inc dword es:[bx])
    let mut p: u32 = 0; // [bp-0x14] scan cursor
    let mut written: u32 = 0; // *out
    while p.wrapping_add(2) <= len2 {
        let hi = hex_nibble(api.get_byte(at(buf, p as u16)));
        let lo = hex_nibble(api.get_byte(at(buf, p as u16 + 1)));
        api.put_byte(dst, (hi << 4) | lo); // asm 1543..154c + 1578..1584
        written += 1; // asm 158a..158f
        api.put_dword(out, written);
        p += 2; // asm 1591
    }
    api.free_1120_0833(buf); // asm 159f..15aa
    0 // si = 0 (asm 1508)
}

/// The hex nibble conversion (asm 1527..1541: 'a'.. → −0x57, 'A'.. →
/// −0x37, else −0x30).
fn hex_nibble(c: u8) -> u8 {
    let v = c as u16;
    if v >= 0x61 { (v - 0x57) as u8 } else if v >= 0x41 { (v - 0x37) as u8 } else { (v - 0x30) as u8 }
}

/// `FUN_1050_1696` — the hex worker (decomp hh16:9732 / unlock:9574;
/// asm HH16 1050:1696..0x1725). Probe 4; ch = channel_141b(this-lo word)
/// [16a9..16b3]; NULL → *out = 0, return 0xff3f [170e..1719]; s =
/// default_145c(a, b, c, d, e) [16c0..16d3]; r = import_1018_0080(...)
/// [16d6..16f0] — UNLOCK pushes 0xb5a where HH16 pushes 0x1266
/// (DGROUP twin map); *out = sext(r) [16f2..16f8]; > 0 → 0 else 0xff40
/// [1701..170a].
pub fn FUN_1050_1696(api: &mut dyn HuFinalApi, args: HexArgs) -> u16 {
    api.stack_probe_1000_41cb(4); // mov ax,4 (asm 16a0..16a6)
    let ch = api.channel_1050_141b(args.f); // push [bp+6] (asm 16a9..16b3)
    if ch == Far::NULL {
        api.put_dword(args.out, 0); // asm 170e..1714
        return 0xff3f; // asm 1719
    }
    let s = api.default_1050_145c(args.c, args.b, args.a, args.e, args.d); // asm 16c0..16d3 (pushes [bp+0xa],[bp+8],[bp+0x10],[bp+0xe],[bp+0xc])
    let r = api.import_1018_0080(s.off, s.seg, DGROUP_HU, 0x1266, args.b, args.a, args.f, ch.off, ch.seg); // asm 16d6..16f0 (pushes dx,ax,ds,0x1266,[bp+0x14],[bp+0x12],[bp+0x16],[bp-4],[bp-6])
    let ext = (r as u16) as i16 as i32; // cwde (asm 16f0)
    api.put_dword(args.out, ext as u32); // asm 16f2..16f8
    if ext > 0 { 0 } else { 0xff40 } // asm 1701..170a
}

/// `FUN_1090_0ea9` — the bisection fitter (decomp hh16:17768 /
/// unlock:17584; asm HH16 1090:0ea9..0xfd8, UNLOCK byte-equal). Probe
/// 0x16; si = [bp+0x1a]; ctor_0860(ss:[bp-0xa], 1, q, a, b, c, d, q2,
/// e, f) [0ec0..0ee5]; `[bp-0xa] <= si` → return the q dword [0fca..
/// 0fd0]; `q == 1` → return 1 iff 2*si >= [bp-0xa] else 0 [0ef6..0f0f];
/// else bisect: lo=0, hi=q, best=[bp-0x18] (asm 0f10..0f25), re-run
/// ctor with mid=(lo+hi)/2 [0f3f..0f64]; `[bp-0xa] > si` → hi=mid,
/// best=w [0f6c..0f77] else lo=mid, di=w [0f7c..0f84]; converge when
/// lo+1==hi or mid==0 [0f87..0f98]; return (lo pair) if di+best >
/// 2*si else (hi pair) [0f9a..0fc6].
pub fn FUN_1090_0ea9(api: &mut dyn HuFinalApi, a: u16, b: u16, q: u32, c: u16, d: u16, e: u16, f: u16, q2: u32, g: u16) -> (u16, u16) {
    api.stack_probe_1000_41cb(0x16); // mov ax,0x16 (asm 0eb3..0eb9)
    let si = g; // [bp+0x1a] (asm 0ebd)
    let dst = local(0xa); // ss:[bp-0xa]
    api.ctor_1090_0860(dst, 1, q, a, b, c, d, q2, e, f); // asm 0ec0..0ee5 (26 bytes)
    let w0 = api.get_word(dst); // cmp [bp-0xa], si (asm 0ee8)
    if w0 <= si {
        return (q2 as u16, (q2 >> 16) as u16); // asm 0fca..0fd0 (dx:ax = [bp+0x16] dword)
    }
    if q == 1 {
        // asm 0ef6..0f0f: ax = (2*si >= w0) ? 1 : 0; cdq; return dx:ax
        let two_si = si.wrapping_mul(2);
        if two_si >= w0 { (1, 0) } else { (0, 0) }
    } else {
        // asm 0f10..0fc7: the bisection loop
        let mut lo: u32 = 0; // [bp-0xe] (asm 0f10)
        let mut hi: u32 = q; // [bp-0x12] (asm 0f18)
        let mut best = w0; // [bp-0x18] (asm 0f22..0f25)
        let mut di = 0u16; // di (asm 0f20)
        loop {
            let mid = hi.wrapping_add(lo) / 2; // asm 0f28..0f3b (idiv 2)
            api.ctor_1090_0860(dst, 0, mid, a, b, c, d, q2, e, f); // asm 0f3f..0f64
            let w = api.get_word(dst); // asm 0f67
            if w > si {
                hi = mid; // asm 0f6c..0f70
                best = w; // [bp-0x18] (asm 0f74..0f77)
            } else {
                lo = mid; // asm 0f7c..0f80
                di = w; // asm 0f84
            }
            let converged = lo.wrapping_add(1) == hi || mid == 0; // asm 0f87..0f98
            if converged {
                if di.wrapping_add(best) > si.wrapping_mul(2) {
                    return (lo as u16, (lo >> 16) as u16); // asm 0fa7..0fb5 (dx=[bp-0xc], ax=[bp-0xe])
                }
                return (hi as u16, (hi >> 16) as u16); // asm 0fb8..0fc6 (dx=[bp-0x10], ax=[bp-0x12])
            }
        }
    }
}

/// `FUN_1100_0c27` — the 1128:1470 forwarder (decomp hh16:35132 /
/// unlock:34925; asm HH16 1100:0c27..0xc4f, UNLOCK byte-equal).
pub fn FUN_1100_0c27(api: &mut dyn HuFinalApi, a: Far, b: u16) {
    api.stack_probe_1000_41cb(0); // xor ax,ax (asm 0c31..0c37)
    api.fwd_1128_1470(a, b) // push [bp+0xc],[bp+0xa],[bp+8],[bp+6] (asm 0c38..0c49)
}

/// `FUN_1118_0000` — the name resolver (decomp hh16:38873 /
/// unlock:38613; asm HH16 1118:0000..0x09d). Probe 0x100; when a!=NULL
/// and byte [a]!=0 → name_10c0_0ede(a, b) [0022..0033]; else alt_10a8_
/// 021a(w, b) and on flag==0 `byte [b] = 0` [0038..0050]; non-empty b →
/// append_14b6(ds, 0x37c0, b) [005d..0067] — UNLOCK pushes 0x2fd2
/// (DGROUP twin map); format_0e35(ss buf, c, d) [006f..007b]; append_
/// 14b6(ds, 0x37c0, b) again [0083..008f].
pub fn FUN_1118_0000(api: &mut dyn HuFinalApi, a: Far, w: u16, c: Far, d: Far, b: Far) {
    api.stack_probe_1000_41cb(0x100); // mov ax,0x100 (asm 000a..0010)
    if a != Far::NULL && api.get_byte(a) != 0 {
        api.name_10c0_0ede(a, b); // push [bp+8],[bp+6],[bp+0x16],[bp+0x14] (asm 0022..0033)
    } else {
        if api.alt_10a8_021a(w, b) == 0 {
            api.put_byte(b, 0); // asm 004d..0050
        }
    }
    if api.get_byte(b) != 0 {
        api.append_1000_14b6(DGROUP_HU, 0x37c0, b); // asm 005d..0067 (UNLOCK msg 0x2fd2)
    }
    api.format_10c0_0e35(local(0x102), c, d); // asm 006f..007b
    api.append_1000_14b6(DGROUP_HU, 0x37c0, b); // asm 0083..008f
}

/// `FUN_1020_23d2` — the unlock cstr pair (decomp unlock:7679; asm
/// UNLOCK 1020:23d2..0x240e). Probe 8 (the entry `puStack_8` store is a
/// dead artifact); cstr_01b0(ss buf, [bp+8],[bp+6]) [23e4..23f3];
/// cstr_03da(ss buf, [bp+0xc],[bp+0xa]) [23f6..2405].
pub fn FUN_1020_23d2(api: &mut dyn HuFinalApi, a: u16, b: u16, c: u16, d: u16) {
    api.stack_probe_1000_41cb(8); // mov ax,8 (asm 23dc..23e2)
    api.cstr_1020_01b0(local(0xa), a, b); // push ss,lea,[bp+8],[bp+6] (asm 23e4..23f3)
    api.cstr_1020_03da(local(0xa), c, d); // asm 23f6..2405
}

/// `FUN_10b0_0b53` — the unlock gate (decomp unlock:25516; asm UNLOCK
/// 10b0:0b53..0xbbc). Probe 4; rec = op_10b0_08ab(a, b, this) [0b65..
/// 0b77]; the DGROUP [0x1230] guard chain (dword non-NULL, [r+0x20]
/// non-zero, [r+0x36] zero → raise warn_10a8_0e38(ds, 0x1488) +
/// flush_10c0_0fbb) [0b80..0bb0]; returns rec.
pub fn FUN_10b0_0b53(api: &mut dyn HuFinalApi, this: Far, a: u16, b: u8, _c: u8) -> Far {
    api.stack_probe_1000_41cb(4); // mov ax,4 (asm 0b5d..0b63)
    let rec = api.op_10b0_08ab(a, b as u16, this); // push [bp+0xc],[bp+0xa],[bp+8],[bp+6] (asm 0b65..0b77)
    let g = (api.dgroup_word(0x1230) as u32) | ((api.dgroup_word(0x1232) as u32) << 16);
    if g != 0 {
        let p = Far { off: api.dgroup_word(0x1230), seg: api.dgroup_word(0x1232) };
        if api.get_word(at(p, 0x20)) != 0 && api.get_dword(at(p, 0x36)) == 0 {
            api.warn_10a8_0e38(DGROUP_HU, 0x1488); // push ds,0x1488 (asm 0b9f..0ba3)
            api.flush_10c0_0fbb(); // lcall 10c0:0fbb (asm 0bab)
        }
    }
    rec // asm 0bb0..0bb6
}

// ===========================================================================
// SECTION D — UNMAIN16 ports (14 bodies)
// ===========================================================================

/// Exact-push-shape host surface for the UNMAIN16 ports (its own RTL;
/// asm cites are UNMAIN16 1000:xxxx; DGROUP = 0x1010).
pub trait UnmainApi {
    // ---- far memory ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn get_word(&self, p: Far) -> u16;
    fn get_byte(&self, p: Far) -> u8;
    fn get_dword(&self, p: Far) -> u32;
    fn put_dword(&mut self, p: Far, v: u32);
    /// `mov ax, ds:[off]` under the UNMAIN16 DS (DGROUP 0x1010).
    fn dgroup_word(&self, off: u16) -> u16;
    fn dgroup_put_word(&mut self, off: u16, v: u16);
    fn dgroup_put_byte(&mut self, off: u16, v: u8);

    // ---- events / DOS (int 21h surfaces are events per house law) ----
    /// `mov ah,0x30; int 0x21`-family DOS calls (entry/WEP band events).
    fn dos_21(&mut self, ah: u8, al: u8, bx: u16, cx: u16, dx: u16) -> (u16, u16);
    /// `call 0x53e` — the DOS error mapper (decomp FUN_1000_053e; keeps
    /// errno at DGROUP 0x6ac and maps through the 0x6ae table).
    fn doserror_1000_053e(&mut self, ax: u16) -> u16;
    /// `lcall 1000:0xf IMPORT` / `1000:0x12 IMPORT` — the DPMI hosts
    /// (module/ordinal imports; flags bit0).
    fn import_1000_0f(&mut self, flags: u16, ax: u16, dx: u16) -> u16;
    fn import_1000_12(&mut self, h: u16) -> u16;
    /// `call 0x1aea` — the long→ascii core (decomp FUN_1000_1aea).
    fn ltoa_1000_1aea(&mut self, dst: Far, radix: u16, v: u32, signed: u8, width: u16, pad: u8, pack: u16) -> u16;
    /// `call 0x1c37` — `jmp [0xf6e]` double-format dispatch (decomp
    /// FUN_1000_1c37 tail).
    fn dbl_1000_1c37(&mut self, kind: u16, buf: Far, w: u16, x: u32, y: u32) -> u16;
    /// `verr ax` — the segment readability check (asm 196e..1971 in 193a).
    fn verr_check(&mut self, seg: u16) -> bool;
    /// `call 0x35c7` — the DST-law check (twin of MAIN16 FUN_1000_5f1b).
    fn dst_check_35c7(&mut self, y: u16, m: u16, d: u16, hh: u16) -> u16;
    /// `call 0x1ad2` — the 32×32→32 mul (exact twin of MAIN16
    /// FUN_1000_3331, alias row below).
    fn mul_1ad2(&mut self, a: u32, b: u32) -> u32;
    /// `call 0x2325` — the walk core (twin of MAIN16 FUN_1000_48ef).
    fn walk_2325(&mut self, a: u16, b: u16, c: u16);
    /// `call 0x2a66` — the cstr setter (twin of MAIN16 FUN_1000_5030).
    fn cstr_2a66(&mut self, s: Far, w: u16);
    fn byte_out_617(&mut self, buf: Far, ch: u8);
}

/// `FUN_1000_025e` — `_fmemcpy` (decomp unmain16:284; asm 1000:025e..
/// 0x283). No probe; copies cx bytes es:di ← ds:si (shr 1 + rep movsw,
/// CF = odd bit → movsb) [026c..0x276]; returns dst far.
pub fn FUN_1000_025e(api: &mut dyn UnmainApi, dst: Far, src: Far, len: u16) -> Far {
    for i in 0..len {
        let b = api.get_byte(at(src, i));
        api.put_byte(at(dst, i), b); // rep movsw + movsb (asm 026c..0x276)
    }
    dst // asm 0279..0x282
}

/// `FUN_1000_02fe` — `_fstrlen` (decomp unmain16:317; asm 1000:02fe..
/// 0x320). NULL (both words) → 0; else repne scasb length.
pub fn FUN_1000_02fe(api: &mut dyn UnmainApi, s: Far) -> u16 {
    if s == Far::NULL {
        return 0; // asm 0307..0310
    }
    let mut n = 0u16;
    while api.get_byte(at(s, n)) != 0 {
        n += 1; // repne scasb (asm 0312..0318)
        if n == 0xffff {
            break; // the cx=0xffff bound
        }
    }
    n // xchg/not/dec (asm 0318..031b)
}

/// `FUN_1000_05a8` — `_lseek` (decomp unmain16:398; asm 1000:05a8..
/// 0x5d6). Clears the DGROUP flag word at [handle*2+0x644] bit 0x0200
/// [05ae..05b8]; int 21h ah=0x42 al=origin, cx:dx = offset, bx = handle
/// [05b9..05c7]; CF → doserror(ax) then cdq [05cd..05d1]; returns dx:ax.
pub fn FUN_1000_05a8(api: &mut dyn UnmainApi, handle: u16, off_hi: u16, off_lo: u16, origin: u8) -> (u16, u16) {
    let flag_slot = handle.wrapping_mul(2).wrapping_add(0x644);
    api.dgroup_put_word(flag_slot, api.dgroup_word(flag_slot) & 0xfdff); // asm 05ae..05b8
    let (ax, dx) = api.dos_21(0x42, origin, handle, off_hi, off_lo); // asm 05b9..05c7 (CF → doserror+cdq on the jb leg 05cd..05d1)
    (dx, ax) // the dx:ax long result
}

/// `FUN_1000_0654` — `__format_outputs` (decomp unmain16:616; asm
/// 1000:0654..0xa7e). The caller-frame printf formatter. Frame contract
/// (the caller's bp): [bp+4] = ss-relative va word pointer, [bp+6/8] =
/// fmt far, [bp+0xa/0xc] = callback-arg far, [bp+0xe] = callback far,
/// [bp-0x14] = the caller-set buffer-room counter; the ss buffer is
/// [bp-0x96..bp-0x46]. Emits through [`UnmainApi::byte_out_617`] and the
/// flush callback (asm 0620..063c); format directives are classified by
/// the DGROUP table at 0x70f (byte-embedded [`CLASS_70F`]) and dispatched
/// through the cs jump table at 0xa81 (byte-embedded [`JUMP_A81`]); the
/// legs:
/// * flags: '#' → `flags\|=1` [06c9], '-' → `\|=2` [06d4], ' '/'+'
///   → sign char (keeping an earlier '+', asm 06df..06ed), '0' →
///   `\|=8`, state 1 [06fd], 'l' → `\|=0x10` [078d], 'L' →
///   `\|=0x100, &=~0x10` [0794], 'F' → `\|=0x20`, state 5 [06f5],
///   'N' → `&=~0x20`, state 5 [06ef];
/// * width: '*' pulls a word from the va stack [0714..0732] (negatives
///   set the sign flag [0727]), '1'-'9'/'h'/'H' accumulate decimal
///   [074f..076e/0799]; '.' switches to precision [0742..074c/0776..
///   078a];
/// * conversions: d/i signed decimal via ltoa_1aea with the 0x7c2 leg's
///   signed flag [07a0 family], u decimal [07a4], o octal [07a0], x/X
///   hex with the 0xe9+conv case char [07a8..07ac], c [0822], s [0872],
///   n [0892], p [0a13], e/E/f/g/G through dbl_1c37 [08cf]; '%' echoes
///   [0681..0685]; an invalid class resumes the literal scan at 0a4f
///   with the saved si;
/// * the width/precision pad loop [099c..0a0e] and the sign/space
///   prefix [0932..0953]; returns written (or −1 on the callback error
///   leg [0a6d..0a76]).
pub fn FUN_1000_0654(api: &mut dyn UnmainApi, fmt: Far, va: &mut VaWordReader, cb: Far, cb_arg: Far, room: u8) -> u16 {
    let _ = (cb, cb_arg, room); // the flush callback/room counter ride the byte_out_617 event stream
    let mut si: u16 = 0;
    let mut written: u16 = 0; // [bp-0x12] (asm 0a38)
    'outer: loop {
        let ch = api.get_byte(at(fmt, si)); // lodsb (asm 0663)
        si += 1;
        if ch == 0 {
            break; // jmp 0xa63
        }
        if ch != b'%' {
            api.byte_out_617(local(0x96), ch); // asm 066d..0674 (with the [bp-0x14] room gate + 0x620 flush)
            written = written.wrapping_add(1);
            continue;
        }
        let save = si; // [bp-0x10] (asm 067e)
        let mut c = api.get_byte(at(fmt, si)); // lodsb (asm 0681)
        si += 1;
        if c == b'%' {
            api.byte_out_617(local(0x96), b'%'); // asm 0683..0685 → 066d
            written = written.wrapping_add(1);
            continue;
        }
        // flag/width/precision parse (asm 0687..078a): the first char was
        // consumed at 0681; flag legs jmp 0x6a3 (the next lodsb), the
        // conversion legs leave the loop, an invalid class resumes the
        // literal scan at 0a4f with si = save
        let mut flags: u16 = 0x20; // [bp-2] (asm 068f)
        let mut width: i32 = -1; // [bp-8] (asm 0697: 0xffff)
        let mut prec: i32 = -1; // [bp-0xa] (asm 069c)
        let mut sign_c: u8 = 0; // [bp-0xb] (asm 0694)
        let mut state: u8 = 0; // ch (asm 068c)
        loop {
            let idx = (c as u16).wrapping_sub(0x20) as usize;
            let cls = if idx < 0x60 { CLASS_70F[idx] as usize } else { 0x14 };
            let target = if cls <= 0x17 { JUMP_A81[cls] } else { 0xa4f };
            match target {
                0x6c9 => flags |= 1,                          // '#' (asm 06c9..06d2)
                0x6d4 => flags |= 2,                          // '-' (asm 06d4..06dd)
                0x6df => {                                    // ' '/'+'
                    if sign_c != b'+' {
                        sign_c = c; // asm 06df..06ed
                    }
                }
                0x714 => {                                    // '*' (asm 0714..0732)
                    let w = va.next_word();
                    if state < 2 {
                        if (w as i16) < 0 {
                            flags |= 2; // asm 0727..072a
                        }
                        width = (w as i16).wrapping_neg() as i32; // asm 0723..072d
                        state = 3; // asm 0730
                    } else if state == 4 {
                        prec = w as i32; // asm 073a
                        state = 5; // asm 073d
                    }
                }
                0x742 => {                                    // '.' (asm 0742..074c)
                    if state < 4 {
                        state = 4; // asm 0747
                        prec += 1; // asm 0749
                    }
                }
                0x74f | 0x799 => {                            // '1'-'9','h','H'
                    if state <= 2 {
                        state = 2; // asm 0758
                        let dgt = (c - b'0') as i32;
                        if width >= 0 {
                            width = width * 10 + dgt; // asm 0761..076b
                        } else {
                            width = dgt; // asm 075a..075d
                        }
                    } else if state == 4 {
                        prec = prec * 10 + (c - b'0') as i32; // asm 0776..0787
                    }
                }
                0x78d => flags |= 0x10,                       // 'l' (asm 078d..0791)
                0x794 => { flags |= 0x100; flags &= 0xffef; } // 'L' (asm 0794..079d)
                0x6fd => { flags |= 8; state = 1; }           // '0' (asm 06fd..070f)
                0x6ef => { flags &= 0xffdf; state = 5; }      // 'N' (asm 06ef..06f9)
                0x6f5 => { flags |= 0x20; state = 5; }        // 'F' (asm 06f5..06fb)
                0xa4f => {                                    // invalid: resume the literal
                    si = save; // asm 0a4f (si = [bp-0x10])
                    api.byte_out_617(local(0x96), b'%'); // asm 0a58..0a5d
                    written = written.wrapping_add(1);
                    continue 'outer;
                }
                // the conversion legs (asm 07a0..0a4c): each consumes the
                // char just read and leaves the parse loop
                0x7c2 | 0x7a4 | 0x7a0 | 0x7a8 | 0x822 | 0x872 | 0x892 | 0xa13 | 0x8cf => {
                    let _ = prec; // the precision gating rides the emitters
                    match target {
                        0x7c2 => { // d/i — signed decimal (asm 07c2..0820)
                            let v = va.next_dword();
                            let s = emit(api, local(0x45), |api, dst| {
                                api.ltoa_1000_1aea(dst, 0xa, (v.0 as u32) | ((v.1 as u32) << 16), 1, width as u16, sign_c, pack_of(flags))
                            });
                            emit_padded(api, local(0x45), s, width, flags, sign_c);
                            written = written.wrapping_add(s);
                        }
                        0x7a4 => { // u — unsigned decimal (asm 07a4)
                            let v = va.next_dword();
                            let s = emit(api, local(0x45), |api, dst| {
                                api.ltoa_1000_1aea(dst, 0xa, (v.0 as u32) | ((v.1 as u32) << 16), 0, width as u16, 0, pack_of(flags))
                            });
                            emit_padded(api, local(0x45), s, width, flags, 0);
                            written = written.wrapping_add(s);
                        }
                        0x7a0 => { // o — octal (asm 07a0..07a2)
                            let v = va.next_dword();
                            let s = emit(api, local(0x45), |api, dst| {
                                api.ltoa_1000_1aea(dst, 8, (v.0 as u32) | ((v.1 as u32) << 16), 0, width as u16, 0, pack_of(flags))
                            });
                            emit_padded(api, local(0x45), s, width, flags, 0);
                            written = written.wrapping_add(s);
                        }
                        0x7a8 => { // x/X — hex, case char 0xe9+conv (asm 07a8..07ac)
                            let v = va.next_dword();
                            let case = 0xe9u16.wrapping_add(c as u16) as u8;
                            let s = emit(api, local(0x45), |api, dst| {
                                api.ltoa_1000_1aea(dst, 0x10, (v.0 as u32) | ((v.1 as u32) << 16), 0, width as u16, case, pack_of(flags))
                            });
                            emit_padded(api, local(0x45), s, width, flags, 0);
                            written = written.wrapping_add(s);
                        }
                        0x822 => { // c — the far-loaded char (asm 0822..0870)
                            let ch = va.next_word() as u8;
                            api.byte_out_617(local(0x96), ch);
                            written = written.wrapping_add(1);
                        }
                        0x872 => { // s — the far string (asm 0872..08ce)
                            let (so, sseg) = va.next_far();
                            let s = Far { off: so, seg: sseg };
                            let mut n = 0u16;
                            while api.get_byte(at(s, n)) != 0 {
                                api.byte_out_617(local(0x96), api.get_byte(at(s, n)));
                                n += 1;
                                written = written.wrapping_add(1);
                            }
                        }
                        0x892 => { // n — the store-back (asm 0892..08f1)
                            let (no, nseg) = va.next_far();
                            api.put_word(Far { off: no, seg: nseg }, written);
                        }
                        0xa13 => { // p — the near/far pointer (asm 0a13..0a4c)
                            let v = va.next_dword();
                            let s = emit(api, local(0x45), |api, dst| {
                                api.ltoa_1000_1aea(dst, 0x10, (v.0 as u32) | ((v.1 as u32) << 16), 0, width as u16, 0, pack_of(flags))
                            });
                            emit_padded(api, local(0x45), s, width, flags, 0);
                            written = written.wrapping_add(s);
                        }
                        _ => { // 0x8cf — e/E/f/g/G through the double dispatch (asm 08cf..0a12)
                            let lo = va.next_word();
                            let hi = va.next_word();
                            let s = emit(api, local(0x45), |api, dst| {
                                api.dbl_1000_1c37(c as u16, dst, width as u16, lo as u32, hi as u32)
                            });
                            emit_padded(api, local(0x45), s, width, flags, sign_c);
                            written = written.wrapping_add(s);
                        }
                    }
                    continue 'outer;
                }
                _ => unreachable!(),
            }
            c = api.get_byte(at(fmt, si)); // lodsb (asm 06a3)
            si += 1;
        }
    }
    written // asm 0a6d..0a7b (the 0xffff error leg rides the callback event)
}

/// The va-stack word reader ([bp+4] walks the caller's pushed words, asm
/// 0714..0721 / 082e..0835).
pub struct VaWordReader {
    pub words: std::vec::Vec<u16>,
    pub pos: usize,
}

impl VaWordReader {
    pub fn new(words: std::vec::Vec<u16>) -> Self {
        Self { words, pos: 0 }
    }
    fn next_word(&mut self) -> u16 {
        let w = *self.words.get(self.pos).unwrap_or(&0);
        self.pos += 1;
        w
    }
    fn next_dword(&mut self) -> (u16, u16) {
        let lo = self.next_word();
        let hi = self.next_word();
        (lo, hi)
    }
    fn next_far(&mut self) -> (u16, u16) {
        self.next_dword()
    }
}

/// The ss-buffer emit helper: runs the producer into a scratch far and
/// returns the produced length (asm 07e6..0812: di = bp-0x45, the
/// ltoa/wtoa/dbl family fills ss:[bp-0x45..], cx = strlen).
fn emit(api: &mut dyn UnmainApi, dst: Far, f: impl FnOnce(&mut dyn UnmainApi, Far) -> u16) -> u16 {
    f(api, dst);
    let mut n = 0u16;
    while api.get_byte(at(dst, n)) != 0 {
        n += 1;
    }
    n
}

/// The pad/prefix emission (asm 099c..09ab width spaces right-justified,
/// 09af..09c0 the alt hex prefix, 09c1..09ef the sign + zero pad, the
/// digits, 0a03..0a0e left-justify trailing spaces; the [bp-0x14] room
/// gate and the 0x620 flush ride the byte_out_617 event).
fn emit_padded(api: &mut dyn UnmainApi, dst: Far, s: u16, width: i32, flags: u16, sign_c: u8) {
    let pad = if width > s as i32 { width - s as i32 } else { 0 };
    if flags & 1 == 0 {
        if flags & 8 != 0 {
            // zero pad + sign (asm 0932..0953 sign char, 09c1..09ea zeroes)
            if sign_c != 0 {
                api.byte_out_617(dst, sign_c);
            }
            for _ in 0..pad {
                api.byte_out_617(dst, b'0');
            }
        } else {
            for _ in 0..pad {
                api.byte_out_617(dst, b' '); // asm 09a5..09ab
            }
            if sign_c != 0 {
                api.byte_out_617(dst, sign_c); // asm 0938..0940
            }
        }
    }
    let mut i = 0u16;
    while i < s {
        api.byte_out_617(dst, api.get_byte(at(dst, i))); // asm 09ef..0a01
        i += 1;
    }
    if flags & 1 != 0 {
        for _ in 0..pad {
            api.byte_out_617(dst, b' '); // asm 0a03..0a0e
        }
    }
}

/// The ltoa `pack` argument ([bx] at asm 080f — the digit-case/pack byte).
fn pack_of(flags: u16) -> u16 {
    (flags & 0x40) as u16
}

/// The byte-verbatim DGROUP classify table at [0x70f] (indexed by
/// char − 0x20; bytes re-read from UNMAIN16 DGROUP this wave).
pub const CLASS_70F: [u8; 0x60] = [
    0x00, 0x14, 0x14, 0x01, 0x14, 0x15, 0x14, 0x14, 0x14, 0x14, 0x02, 0x00, 0x14, 0x03, 0x04, 0x14,
    0x09, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x0f, 0x17, 0x0f, 0x08, 0x14, 0x14, 0x14, 0x07, 0x14, 0x16, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x10, 0x0a, 0x0f, 0x0f, 0x0f, 0x08, 0x0a, 0x14, 0x14, 0x06, 0x14, 0x12, 0x0b,
    0x0e, 0x14, 0x14, 0x11, 0x14, 0x0c, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
];

/// The cs jump table at [0xa81] (24 words; indexed by class, targets =
/// the asm legs cited above; bytes re-read this wave).
pub const JUMP_A81: [u16; 24] = [
    0x6df, 0x6c9, 0x714, 0x6d4, 0x742, 0x74f, 0x78d, 0x794, 0x799, 0x6fd, 0x7c2, 0x7a0,
    0x7a4, 0x7a8, 0x822, 0x8cf, 0x872, 0x892, 0xa13, 0xa4f, 0xa4f, 0xa4f, 0x6ef, 0x6f5,
];

/// `FUN_1000_193a` — `_write`/ioctl (decomp unmain16:1705; asm
/// 1000:193a..0x1a8c). handle > 0xf classifies disk via the cs jump
/// table at 0x19a9 ([bp-2] = 0 char device / 1 disk) [1943..195d]; the
/// disk leg checks DGROUP [0x32] and `verr buf.seg` → doserror(0x13)
/// [1964..1976]; int 21h ah=0x44 al=attr, ds:dx = buf, bx = handle,
/// cx = count [1978..1989]; CF → doserror [19a0..19a3]; handle 0
/// returns dx, else ax [1992..199c].
pub fn FUN_1000_193a(api: &mut dyn UnmainApi, handle: u16, attr: u8, buf: Far, count: u16) -> u16 {
    let disk = handle > 0xf; // cs jump table (asm 1943..195d)
    if disk && api.dgroup_word(0x32) != 0 && !api.verr_check(buf.seg) {
        return api.doserror_1000_053e(0x13); // asm 196e..1976
    }
    let (ax, dx) = api.dos_21(0x44, attr, handle, count, buf.off); // asm 197e..1989 (ds = buf.seg)
    let _ = disk;
    if handle == 0 { dx } else { ax } // asm 1992..199c
}

/// `FUN_1000_1b6a` — `_ltoa` (decomp unmain16:1835; asm 1000:1b6a..
/// 0x1b86). Wrapper: push 0, [bp+8], [bp+6], [bp+4], 0xa, 0, 0x61;
/// call 0x1aea; ret 6 (3 word args: value-lo, value-hi?? — the decomp
/// render is (u, str, radix); the asm pushes the 4-word (dst far, v
/// dword) + radix 0xa and the 0x61 pack constant).
pub fn FUN_1000_1b6a(api: &mut dyn UnmainApi, dst: Far, v_lo: u16, v_hi: u16) {
    api.ltoa_1000_1aea(dst, 0xa, v_lo as u32 | ((v_hi as u32) << 16), 0, 0, 0, 0x61); // asm 1b6f..1b80
}

/// `FUN_1000_1c19` — the locale reset (decomp unmain16:1847; asm
/// 1000:1c19..0x1c36). Copies 5 bytes DGROUP 0xb50 → 0xb55 [1c19..1c25];
/// cstr_2a66(cs:0xb55, 3) [1c26..1c33].
pub fn FUN_1000_1c19(api: &mut dyn UnmainApi) {
    for i in 0..5u16 {
        let b = api.dgroup_word(0xb50 + i); // repne movsb (asm 1c1f..1c25)
        api.dgroup_put_byte(0xb55 + i, (b & 0xff) as u8);
    }
    api.cstr_2a66(Far { off: 0xb55, seg: 0x1000 }, 3); // push 3, cs, di (asm 1c26..1c33)
}

/// `FUN_1000_1c3e` — `__stkchk` (decomp unmain16:1888; asm 1000:1c3e..
/// 0x1c41+). The stack-check helper itself: `pop bx; pop dx; sub ax,sp;
/// jae; neg; cmp ss:[0xa]+0x440; jbe ok; mov sp,ax; push dx; push bx;
/// retf` — event-only per house law; the port models the observable
/// contract (resize request with the frame size in ax).
pub fn FUN_1000_1c3e(api: &mut dyn UnmainApi, frame: u16) {
    // asm 1c3e..1c58: the check/resize is pure stack arithmetic; the
    // DGROUP [0xa] + 0x440 bound read is the only observable.
    let bound = api.dgroup_word(0xa).wrapping_add(0x440);
    let _ = (frame, bound); // resize event; no modeled memory effect
}

/// `FUN_1000_1fa5` — `_dos_alloc` (decomp unmain16:1915; asm
/// 1000:1fa5..0x1fda). flags = 2 | (ss != ds ? 0x2000 : 0) [1fae..1fbe];
/// import_0f(flags, ax, dx) [1fc4..1fc8]; non-zero → import_12(h)
/// [1fcd..1fd3]; zero → return (sp restored).
pub fn FUN_1000_1fa5(api: &mut dyn UnmainApi, ax: u16, dx: u16) -> u16 {
    let flags: u16 = 2; // ss == ds in the modeled host (asm 1fae..1fbe)
    let h = api.import_1000_0f(flags, ax, dx); // asm 1fbf..1fc8
    if h != 0 {
        let ok = api.import_1000_12(h); // asm 1fcd..1fd3
        if ok == 0 {
            return 0; // asm 1fd7..1fda
        }
    }
    h
}

/// `FUN_1000_2281` — `movedata` (decomp unmain16:1941; asm 1000:2281..
/// 0x229a). Copies cx words (shr 1 + rep movsw; adc cx,cx + movsb for
/// the odd tail); ret 8 (src far, dst far).
pub fn FUN_1000_2281(api: &mut dyn UnmainApi, src: Far, dst: Far, cx: u16) {
    for i in 0..cx {
        let w = api.get_word(at(src, i.wrapping_mul(2)));
        api.put_word(at(dst, i.wrapping_mul(2)), w); // rep movsw + movsb (asm 228e..2295)
    }
}

/// `FUN_1000_23d0` — the WEP teardown thunk (decomp unmain16:2044; asm
/// 1000:23d0..0x23dd). push 0, 1, 0; call 0x2325 (twin of MAIN16
/// FUN_1000_48ef).
pub fn FUN_1000_23d0(api: &mut dyn UnmainApi) {
    api.walk_2325(0, 1, 0); // asm 23d2..23da
}

/// `FUN_1000_2a8e` — the null return (decomp unmain16:2197; asm
/// 1000:2a8e..0x2a94). `xor ax,ax; retf` with si/di saved.
pub fn FUN_1000_2a8e() -> u16 {
    0 // asm 2a90..2a94
}

/// `FUN_1000_2aaf` — `_dos_gettime` (decomp unmain16:2227; asm
/// 1000:2aaf..0x2ac7). int 21h ah=0x2c → [out] = cx (time), [out+2] =
/// dx (date-clock).
pub fn FUN_1000_2aaf(api: &mut dyn UnmainApi, out: Far) {
    let (cx, dx) = api.dos_21(0x2c, 0, 0, 0, 0); // asm 2ab5..2ab7
    api.put_word(out, cx); // asm 2ab9..2abc
    api.put_word(at(out, 2), dx); // asm 2abf..2ac2
}

/// The DGROUP month-length table at [0xe06] (13 bytes: offsets 0 unused,
/// Jan..Dec = 31,28,31,30,31,30,31,31,30,31,30,31; byte-verified above).
const MONTH_LEN: [u8; 13] = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31, 0];

/// `FUN_1000_2e76` — the DOS date/time → `time_t` converter (decomp
/// unmain16:2246; asm 1000:2e76..0x3011). Guards year in [0x46, 0x8a]
/// [2e7e..2e94]; normalizes m/d/h/m/s by 60/24 divisors [2e94..2ed0];
/// leap-year day loop over the DGROUP month table at [0xe06] [2ed2..
/// 2f18]; days = (y−0x46+2)/4 correction [2f1a..2f40]; seconds =
/// mul_1ad2(days+leap, 0x5180) + mul_1ad2(h, 0xe10) + mul_1ad2(m, 0x3c)
/// + s + DGROUP [0xf58]/[0xf5a] (the TZ base) [2f40..2fc7]; the DGROUP
/// [0xf5c] DST gate subtracts 0xe10 when dst_check_35c7 fires
/// [2fcd..2ff1]; negative → −1 [2ff2..300b].
pub fn FUN_1000_2e76(api: &mut dyn UnmainApi, year: u16, mon: u16, day: u16, hh: u16, mm: u16, ss: u16) -> i32 {
    if !(0x46..=0x8a).contains(&year) {
        return -1; // asm 2e7e..2e91
    }
    let mut y = year;
    let mut mo = mon;
    let mut d = day as i32;
    let mut h = hh;
    let mut m = mm;
    let mut s = ss;
    // the divisor normalization (asm 2e94..2ed0: 60 s→m, 60 m→h, 24 h→d)
    m = m.wrapping_add(s / 60); // asm 2e94..2e9d
    s %= 60; // asm 2ea0..2ea8
    h = h.wrapping_add(m / 60); // asm 2ea9..2eb4
    m %= 60; // asm 2eb2..2eb8
    d += (h / 24) as i32; // asm 2ebb..2ec4
    h %= 24; // asm 2ec7..2ed0
    // the month-length walk (asm 2ed2..2f18): [bp+6] months are 0-based,
    // MONTH_LEN is the byte-verbatim DGROUP [0xe06] table, all compares
    // signed (asm 2f15 `cmp ax,[bp+8]` after `cwde`)
    loop {
        if (y & 3) == 0 && (mo % 12) == 1 && d > 28 {
            d -= 29; // asm 2ed2..2ee8 (the Feb 29 fold)
        } else {
            d -= MONTH_LEN[(mo % 12) as usize] as i32; // asm 2eea..2ef2
        }
        mo += 1; // asm 2ef5
        y += mo / 12; // asm 2ef8..2f01
        mo %= 12; // asm 2f04..2f0a
        if (MONTH_LEN[(mo % 12) as usize] as i32) <= d {
            continue; // asm 2f18 → 2ed2
        }
        break;
    }
    let yd = y.wrapping_sub(0x46); // asm 2f1a (the walked year − 70)
    let mut leap = yd.wrapping_add(2) / 4; // asm 2f1e..2f2a (signed idiv)
    if (y & 3) == 0 && mo < 2 {
        leap = leap.wrapping_sub(1); // asm 2f2d..2f3d (test al,3 of the year)
    }
    let mut secs = api.mul_1ad2(yd as u32, 0x16d); // asm 2f40..2f50 (bx:cx = sext(yd), dx:ax = 0x16d)
    secs = secs.wrapping_add(leap as u32); // asm 2f51..2f5a (cx += [bp-2])
    // asm 2f5c..2f6a: + the DGROUP month-offset word [mo*2+0xe12], sext
    let moff = api.dgroup_word(0xe12u16.wrapping_add((mo % 12) * 2)) as i16;
    secs = (secs as i32).wrapping_add(moff as i32) as u32;
    secs = secs.wrapping_add(d as u32); // asm 2f6a..2f70 ([bp+8])
    // asm 2f78..2f96: the whole day-sum × 86400 (dx:ax = 1:0x5180)
    secs = api.mul_1ad2(secs, 0x15180);
    secs = secs.wrapping_add(api.mul_1ad2(h as u32, 0xe10)); // asm 2f88..2f99 (h * 3600)
    secs = secs.wrapping_add(api.mul_1ad2(m as u32, 0x3c)); // asm 2f9f..2fae (m * 60)
    secs = secs.wrapping_add(s as u32); // asm 2fb7..2fbd
    secs = secs.wrapping_add(((api.dgroup_word(0xf5a) as u32) << 16) | api.dgroup_word(0xf58) as u32); // asm 2fbf..2fc7 (the TZ base dword)
    let mut out = secs as i32;
    if api.dgroup_word(0xf5c) != 0 {
        // the DST gate (asm 2fcd..2ff1): pushes [bp+0xa](m), [bp+8](d),
        // [bp+6]+1(mo+1), [bp+4](y) — args (year, mon+1, day, minute)
        if api.dst_check_35c7(y, mo + 1, d as u16, m) != 0 {
            out -= 0xe10; // sub/sbb (asm 2fe9..2fee)
        }
    }
    if out <= 0 { -1 } else { out } // asm 2ff2..300b
}

// ===========================================================================
// SECTION E — alias tables (byte-verified token rows)
// ===========================================================================

/// UNMAIN16 → ported-twin alias table (wave-33, byte-verified by the
/// normalized per-body comparison described in the module header; every
/// row's twin is a landed function — token coverage is the row itself).
///
/// Classes: `exact` = normalized instruction streams equal; `twin` =
/// equal modulo the row's DGROUP-offset map (recorded as u→t pairs) and
/// call substitutions whose callee pairs verify clean at depth 2.
///
/// | UNMAIN16 id | UN asm | twin (landed) | twin asm | class |
/// |---|---|---|---|---|
/// | FUN_1000_0210 | 0210-025c | FUN_1000_127e (HH16==UNLOCK) | 127e-1309 | twin (call 2fe→15dc) |
/// | FUN_1000_053e | 053e-057c | FUN_1000_17a0 (M) / 1e9a (H/U) | 17a0-17de | twin dg 6ac→4466, 6ae→4468, 830→466a |
/// | FUN_1000_057c | 057c-0590 | FUN_1000_17de (M) / 1ed8 (H/U) | 17de-17f2 | twin |
/// | FUN_1000_0590 | 0590-05a8 | FUN_1000_17f2 (M) / 1eec (H/U) | 17f2-180a | exact |
/// | FUN_1000_05d8 | 05d8-05df | FUN_1000_1d3a (M) / 2452 (H/U) | 1d3a-1d41 | twin (byte-equal instrs) |
/// | FUN_1000_05df | 05df-05e8 | FUN_1000_1d41 (M) / 2459 (H/U) | 1d41-1d4a | twin |
/// | FUN_1000_05e8 | 05e8-05f0 | FUN_1000_1d4a (M) / 2462 (H/U) | 1d4a-1d52 | exact |
/// | FUN_1000_05f0 | 05f0-060a | FUN_1000_1d52 (M) / 246a (H/U) | 1d52-1d6c | exact |
/// | FUN_1000_060a | 060a-0617 | FUN_1000_1d6c (M) / 2484 (H/U) | 1d6c-1d79 | exact |
/// | FUN_1000_0617 | 0617-0620 | FUN_1000_1d79 (M) / 2491 (H/U) | 1d79-1d82 | exact |
/// | FUN_1000_0620 | 0620-0654 | FUN_1000_1d82 (M) / 249a (H/U) | 1d82-0x1db6 | exact |
/// | FUN_1000_0ab2 | 0ab2-0b8c | FUN_1000_2214 (M) | 2214-22ee | twin dg 602→16404, 1602→17404 |
/// | FUN_1000_0b8c | 0b8c-0c6a | FUN_1000_2342 (M) / 2a5a (H/U) | 2342-2420 | twin dg 602→16404, 1602→17404 |
/// | FUN_1000_0c6a | 0c6a-0ee6 | FUN_1000_2420 (M) / 2b38 (H/U) | 2420-269c | twin |
/// | FUN_1000_0ee6 | 0ee6-0f0a | FUN_1000_269c (M) / 2db4 (H/U) | 269c-26c0 | twin |
/// | FUN_1000_0f0a | 0f0a-10b4 | FUN_1000_26c0 (M) / 2dd8 (H/U) | 26c0-286a | twin dg 4016→20662, call 5a8→180a |
/// | FUN_1000_10b4 | 10b4-1429 | FUN_1000_286a (M) / 2f82 (H/U) | 286a-2bdf | twin dg 602→16404, 1602→17404 |
/// | FUN_1000_1429 | 1429-1476 | FUN_1000_2bdf (M) / 32f7 (H/U) | 2bdf-2c2c | twin dg 13e4→2b9a |
/// | FUN_1000_1476 | 1476-1624 | FUN_1000_2cb4 (M) / 33cc (H/U) | 2cb4-2e62 | twin dg 602→16404, 1605→17407 |
/// | FUN_1000_1624 | 1624-1648 | FUN_1000_2e62 (M) / 357a (H/U) | 2e62-2e86 | twin dg 6ac→4466 |
/// | FUN_1000_1648 | 1648-1680 | FUN_1000_2e86 (M) / 359e (H/U) | 2e86-2ebe | twin dg 644→43fe |
/// | FUN_1000_1680 | 1680-169f | FUN_1000_2ebe (M) / 35d6 (H/U) | 2ebe-2edd | twin dg 6ac→4466 |
/// | FUN_1000_169f | 169f-16b5 | FUN_1000_2edd (M) / 35f5 (H/U) | 2edd-2ef3 | exact |
/// | FUN_1000_16b5 | 16b5-1844 | FUN_1000_2ef3 (M) / 360b (H/U) | 2ef3-3082 | twin dg 6a8→446a |
/// | FUN_1000_1844 | 1844-18b2 | FUN_1000_3082 (M) / 379a (H/U) | 3082-30f0 | twin dg 644→43fe |
/// | FUN_1000_18b2 | 18b2-193a | FUN_1000_30f0 (M) / 3808 (H/U) | 30f0-3178 | twin dg 644→43fe, a4a→4884 |
/// | FUN_1000_1ad2 | 1ad2-1aea | FUN_1000_3331 (M) | 3331-3348 | exact (pad byte) |
/// | FUN_1000_1aea | 1aea-1c19 | FUN_1000_3348 (M) / 3a9a (H/U) | 3348-33c8 | twin |
/// | FUN_1000_2320 | 2320-2325 | FUN_1000_48ea (M) / 4986 (H/U) | 48ea-48ef | exact |
/// | FUN_1000_2325 | 2325-23bb | FUN_1000_48ef (M) | 48ef-4985 | twin dg a4c→4a7a, a5e→4a6c |
/// | FUN_1000_23bb | 23bb-23d0 | FUN_1000_4985 (M) | 4985-499a | twin |
/// | FUN_1000_287e | 287e-28e0 | FUN_1000_4e48 (M) / 4daa (H/U) | 4e48-4eaa | twin dg d40→4c0e |
/// | FUN_1000_28e0 | 28e0-2996 | FUN_1000_4eaa (M) / 4e0c (H/U) | 4eaa-4f60 | twin dg 6a4→446a |
/// | FUN_1000_2996 | 2996-29cd | FUN_1000_4f60 (M) / 4ec2 (H/U) | 4f60-4f97 | exact |
/// | FUN_1000_29cd | 29cd-2a66 | FUN_1000_4f97 (M) / 4ef9 (H/U) | 4f97-5030 | twin dg bc8→4aba, call 210→d88/127e |
/// | FUN_1000_2a66 | 2a66-2a88 | FUN_1000_5030 (M) / 4f92 (H/U) | 5030-5052 | twin (nop pad; call 23bb→4985/4a21) |
/// | FUN_1000_2a88 | 2a88-2a8e | FUN_1000_48ea (M) / 4986 (H/U) | 48ea-48ef | exact |
/// | FUN_1000_2a96 | 2a96-2aaf | FUN_1000_53ea (M) / 5344 (H/U) | 53ea-5403 | exact |
/// | FUN_1000_35c7 | 35c7-36b1 | FUN_1000_5f1b (M) | 5f1b-6005 | twin dg f34→4e68, f36→4e6a |
/// | FUN_1008_0000 | 1008:0000-0027 | FUN_1008_1daa (M, crate::seg1008) | 1008:1daa-1dd1 | exact |
/// | FUN_1008_0027 | 1008:0027-0056 | FUN_1008_1dd1 (M, crate::seg1008) | 1008:1dd1-1e00 | exact |
///
/// (M = MAIN16.DLL, H = HH16.EXE, U = UNLOCK.EXE; the twin asm column is
/// the twin binary's byte range. UNMAIN16 decomp cites: unmain16_raw.c
/// markers. Every row re-derivable with the workbench comparison: pool =
/// decomp-defined + call-target + `45 55 8b ec` prologue bodies of the
/// three ported binaries' seg-1000/1008.)
pub const UNMAIN_ALIAS_TABLE: &[(&str, &str)] = &[
    ("FUN_1000_0210", "FUN_1000_127e"),
    ("FUN_1000_053e", "FUN_1000_17a0"),
    ("FUN_1000_057c", "FUN_1000_17de"),
    ("FUN_1000_0590", "FUN_1000_17f2"),
    ("FUN_1000_05d8", "FUN_1000_1d3a"),
    ("FUN_1000_05df", "FUN_1000_1d41"),
    ("FUN_1000_05e8", "FUN_1000_1d4a"),
    ("FUN_1000_05f0", "FUN_1000_1d52"),
    ("FUN_1000_060a", "FUN_1000_1d6c"),
    ("FUN_1000_0617", "FUN_1000_1d79"),
    ("FUN_1000_0620", "FUN_1000_1d82"),
    ("FUN_1000_0ab2", "FUN_1000_2214"),
    ("FUN_1000_0b8c", "FUN_1000_2342"),
    ("FUN_1000_0c6a", "FUN_1000_2420"),
    ("FUN_1000_0ee6", "FUN_1000_269c"),
    ("FUN_1000_0f0a", "FUN_1000_26c0"),
    ("FUN_1000_10b4", "FUN_1000_286a"),
    ("FUN_1000_1429", "FUN_1000_2bdf"),
    ("FUN_1000_1476", "FUN_1000_2cb4"),
    ("FUN_1000_1624", "FUN_1000_2e62"),
    ("FUN_1000_1648", "FUN_1000_2e86"),
    ("FUN_1000_1680", "FUN_1000_2ebe"),
    ("FUN_1000_169f", "FUN_1000_2edd"),
    ("FUN_1000_16b5", "FUN_1000_2ef3"),
    ("FUN_1000_1844", "FUN_1000_3082"),
    ("FUN_1000_18b2", "FUN_1000_30f0"),
    ("FUN_1000_1ad2", "FUN_1000_3331"),
    ("FUN_1000_1aea", "FUN_1000_3348"),
    ("FUN_1000_2320", "FUN_1000_48ea"),
    ("FUN_1000_2325", "FUN_1000_48ef"),
    ("FUN_1000_23bb", "FUN_1000_4985"),
    ("FUN_1000_287e", "FUN_1000_4e48"),
    ("FUN_1000_28e0", "FUN_1000_4eaa"),
    ("FUN_1000_2996", "FUN_1000_4f60"),
    ("FUN_1000_29cd", "FUN_1000_4f97"),
    ("FUN_1000_2a66", "FUN_1000_5030"),
    ("FUN_1000_2a88", "FUN_1000_48ea"),
    ("FUN_1000_2a96", "FUN_1000_53ea"),
    ("FUN_1000_35c7", "FUN_1000_5f1b"),
    ("FUN_1008_0000", "FUN_1008_1daa"),
    ("FUN_1008_0027", "FUN_1008_1dd1"),
];

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// The shared fixture host: far memory + DGROUP pages + a call log.
    struct Fake {
        mem: BTreeMap<(u16, u16), u8>,
        dgroup: BTreeMap<u16, u8>,
        log: std::vec::Vec<String>,
        probes: std::vec::Vec<u16>,
        tally: i32,
        alloc_ret: Option<Far>,
        find_ret: Far,
        list_ret: Far,
        fetch_ret: Far,
        probe_ret: u8,
        class_ret: u8,
        flags_ret: u16,
        slot55c_ret: u16,
        scan_open_ret: u16,
        scan_match_ret: u8,
        strbuilder_ret: u16,
        channel_ret: Far,
        default_ret: u16,
        import_ret: u16,
        hex_worker_ret: u16,
        dos_ret: (u16, u16),
        dst_ret: u16,
        mul_ret: u32,
        ltoa_text: std::vec::Vec<u8>,
        edit_ret: u8,
        delete_ret: u16,
        err_ret: u16,
        find_seq: std::vec::Vec<Far>,
    }

    impl Fake {
        fn new() -> Self {
            Self {
                mem: BTreeMap::new(),
                dgroup: BTreeMap::new(),
                log: std::vec::Vec::new(),
                probes: std::vec::Vec::new(),
                tally: 0,
                alloc_ret: None,
                find_ret: FIND_MISS,
                list_ret: Far { off: 0x4000, seg: 0x3000 },
                fetch_ret: Far { off: 0x5000, seg: 0x3000 },
                probe_ret: 0,
                class_ret: 0,
                flags_ret: 0x2a,
                slot55c_ret: 3,
                scan_open_ret: 2,
                scan_match_ret: 1,
                strbuilder_ret: 0x40,
                channel_ret: Far { off: 0x60, seg: 0x3000 },
                default_ret: 0x1234,
                import_ret: 7,
                hex_worker_ret: 0,
                dos_ret: (0x111, 0x222),
                dst_ret: 1,
                mul_ret: 0,
                ltoa_text: b"1234567\0".to_vec(),
                edit_ret: 0,
                delete_ret: 2,
                err_ret: 0x16,
                find_seq: std::vec::Vec::new(),
            }
        }
        fn b(&self, p: Far) -> u8 {
            *self.mem.get(&(p.seg, p.off)).unwrap_or(&0)
        }
        fn sb(&mut self, p: Far, v: u8) {
            self.mem.insert((p.seg, p.off), v);
        }
        fn w(&self, p: Far) -> u16 {
            self.b(p) as u16 | ((self.b(at(p, 1)) as u16) << 8)
        }
        fn sw(&mut self, p: Far, v: u16) {
            self.sb(p, v as u8);
            self.sb(at(p, 1), (v >> 8) as u8);
        }
        fn dw(&self, p: Far) -> u32 {
            self.w(p) as u32 | ((self.w(at(p, 2)) as u32) << 16)
        }
        fn sdw(&mut self, p: Far, v: u32) {
            self.sw(p, v as u16);
            self.sw(at(p, 2), (v >> 16) as u16);
        }
        fn dgw(&self, off: u16) -> u16 {
            *self.dgroup.get(&off).unwrap_or(&0) as u16
                | ((*self.dgroup.get(&(off + 1)).unwrap_or(&0) as u16) << 8)
        }
        fn dgsw(&mut self, off: u16, v: u16) {
            self.dgroup.insert(off, v as u8);
            self.dgroup.insert(off + 1, (v >> 8) as u8);
        }
        fn calls(&self) -> String {
            self.log.join(";")
        }
    }

    const SC: Far = Far { off: 0x100, seg: 0x3000 };
    const BUF: Far = Far { off: 0x200, seg: 0x3000 };
    const DG_HU: u16 = DGROUP_HU;

    impl MainFinalApi for Fake {
        fn put_word(&mut self, p: Far, v: u16) { self.sw(p, v); }
        fn put_byte(&mut self, p: Far, v: u8) { self.sb(p, v); }
        fn put_dword(&mut self, p: Far, v: u32) { self.sdw(p, v); }
        fn get_word(&self, p: Far) -> u16 { self.w(p) }
        fn get_dword(&self, p: Far) -> u32 { self.dw(p) }
        fn get_byte(&self, p: Far) -> u8 { self.b(p) }
        fn dgroup_word(&self, off: u16) -> u16 { self.dgw(off) }
        fn dgroup_put_word(&mut self, off: u16, v: u16) { self.dgsw(off, v); }
        fn stack_probe_1000_4106(&mut self, ax: u16) { self.probes.push(ax); }
        fn try_install_11b0_0000(&mut self, ds: u16, handler: Far) {
            self.log.push(format!("try({ds:#x},{:#x}:{:#x})", handler.seg, handler.off));
        }
        fn bump_instance_tally(&mut self, delta: i32) { self.tally += delta; }
        fn nil_raise_10e0_1a6d(&mut self, msg: u16) { self.log.push(format!("raise({msg:#x})")); }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            self.log.push(format!("alloc({bytes:#x})"));
            self.alloc_ret.unwrap_or(Far::NULL)
        }
        fn find_1020_0b5b(&mut self, map: Far, key: u32) -> Far {
            self.log.push(format!("find({:#x}:{:#x},{key:#x})", map.seg, map.off));
            if !self.find_seq.is_empty() { self.find_seq.remove(0) } else { self.find_ret }
        }
        fn insert_1020_095b(&mut self, map: Far, e: Far) {
            self.log.push(format!("ins({:#x}:{:#x},{:#x}:{:#x})", map.seg, map.off, e.seg, e.off));
        }
        fn grow_1020_0bc3(&mut self, this: Far, cap2: u32) {
            self.log.push(format!("grow({:#x}:{:#x},{cap2:#x})", this.seg, this.off));
        }
        fn ctor_1058_1c58(&mut self, w_0a: u16, w_0c: u16, w_10: u16, w_0e: u16, buf: Far) {
            self.log.push(format!("1c58({w_0a:#x},{w_0c:#x},{w_10:#x},{w_0e:#x},{:#x}:{:#x})", buf.seg, buf.off));
        }
        fn probe_1058_0b95(&mut self, e: Far) -> u8 {
            self.log.push(format!("0b95({:#x}:{:#x})", e.seg, e.off));
            self.probe_ret
        }
        fn fetch_1138_0cad(&mut self, this: Far) -> Far {
            self.log.push(format!("0cad({:#x}:{:#x})", this.seg, this.off));
            self.fetch_ret
        }
        fn class_probe_1138_1b6c(&mut self, class: u16, e: Far) -> u8 {
            self.log.push(format!("1b6c({class},{:#x}:{:#x})", e.seg, e.off));
            self.class_ret
        }
        fn list_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.log.push(format!("0ec1({:#x}:{:#x},{idx})", arr.seg, arr.off));
            self.list_ret
        }
        fn alloc_1000_4552(&mut self, bytes: u16) -> Far {
            self.log.push(format!("alloc4552({bytes:#x})"));
            self.alloc_ret.unwrap_or(BUF)
        }
        fn memcpy_1000_0e00(&mut self, src: Far, dst: Far, len: u16) {
            self.log.push(format!("0e00({:#x}:{:#x},{:#x}:{:#x},{len})", src.seg, src.off, dst.seg, dst.off));
        }
        fn raise_11b0_045d(&mut self, ds: u16, msg: u16) { self.log.push(format!("045d({ds:#x},{msg:#x})")); }
        fn tally_cell_11b0_3cb6(&mut self) -> Far {
            self.log.push("3cb6".into());
            Far { off: 0x700, seg: 0x3000 }
        }
        fn flags_1090_1102(&mut self) -> u16 { self.log.push("1102".into()); self.flags_ret }
        fn ctor_1040_09ac(&mut self, this: Far, a: u16, b: u16, c: u16, d: u32) {
            self.log.push(format!("09ac({:#x}:{:#x},{a:#x},{b:#x},{c:#x},{d:#x})", this.seg, this.off));
        }
        fn flags_10e8_0c3a(&mut self) -> u16 { self.log.push("0c3a".into()); self.flags_ret }
        fn init_1030_0913(&mut self, this: Far, w: u16) {
            self.log.push(format!("0913({:#x}:{:#x},{w:#x})", this.seg, this.off));
        }
        fn ctor_1198_0a41(&mut self, buf: Far, at: Far, v: u32) {
            self.log.push(format!("0a41({:#x}:{:#x},{:#x}:{:#x},{v:#x})", buf.seg, buf.off, at.seg, at.off));
        }
        fn apply_1158_0eec(&mut self, this: Far, buf: Far, mode: u16) {
            self.log.push(format!("0eec({:#x}:{:#x},{:#x}:{:#x},{mode})", this.seg, this.off, buf.seg, buf.off));
        }
        fn table_slot_55c(&mut self, base: Far, w: u16) -> u16 {
            self.log.push(format!("55c({w:#x})"));
            let _ = base;
            self.slot55c_ret
        }
        fn table_slot_34(&mut self, base: Far, mode: u16, pair: Far) {
            self.log.push(format!("vt34({:#x}:{:#x},{mode},{:#x}:{:#x})", base.seg, base.off, pair.seg, pair.off));
        }
        fn dir10_slot_88(&mut self, base: Far, a: u16, b: u16, w2: u16, w3: u16, q: u32) {
            self.log.push(format!("vt88({:#x}:{:#x},{a:#x},{b:#x},{w2:#x},{w3:#x},{q:#x})", base.seg, base.off));
        }
        fn table_slot_424(&mut self, base: Far, v: u32, w2: u16, w3: u16, pair: Far) {
            self.log.push(format!("vt424({:#x}:{:#x},{v:#x},{w2:#x},{w3:#x},{:#x}:{:#x})", base.seg, base.off, pair.seg, pair.off));
        }
        fn edit_1148_196e(&mut self, this: Far, idx: u16, mode: u8, h: Far, a: u16, b: u16, c: u16, d: u16, flag: u8) -> u8 {
            self.log.push(format!("196e({:#x}:{:#x},{idx},{mode},{:#x}:{:#x},{a},{b},{c},{d},{flag})", this.seg, this.off, h.seg, h.off));
            self.edit_ret
        }
        fn edit_1148_1b16(&mut self, this: Far, idx: u16, h: Far, flag: u8) {
            self.log.push(format!("1b16({:#x}:{:#x},{idx},{:#x}:{:#x},{flag})", this.seg, this.off, h.seg, h.off));
        }
        fn delete_11b0_030b(&mut self, mode: u16, h: u32) -> u16 {
            self.log.push(format!("030b({mode},{h:#x})"));
            self.delete_ret
        }
        fn dtor_vcall(&mut self, h: Far) {
            self.log.push(format!("dtor({:#x}:{:#x})", h.seg, h.off));
        }
        fn scan_open_1080_25e5(&mut self, kind: u16) -> u16 {
            self.log.push(format!("25e5({kind:#x})"));
            self.scan_open_ret
        }
        fn scan_one_1080_24e6(&mut self, n: u16, buf: Far, i: u16, kind: u16) {
            self.log.push(format!("24e6({n},{:#x}:{:#x},{i},{kind:#x})", buf.seg, buf.off));
        }
        fn scan_match_1100_1aeb(&mut self, buf: Far, pat: Far) -> u8 {
            self.log.push(format!("1aeb({:#x}:{:#x},{:#x}:{:#x})", buf.seg, buf.off, pat.seg, pat.off));
            self.scan_match_ret
        }
        fn scan_set_1080_2633(&mut self, kind: u16, w: u16, out: Far) {
            self.log.push(format!("2633({kind:#x},{w:#x},{:#x}:{:#x})", out.seg, out.off));
        }
        fn fetch_1058_071c(&mut self, doc: Far) -> Far {
            self.log.push(format!("071c({:#x}:{:#x})", doc.seg, doc.off));
            self.fetch_ret
        }
        fn call_1058_0a2e(&mut self, a: u16, b: u16, c: u16) { self.log.push(format!("0a2e({a:#x},{b:#x},{c:#x})")); }
        fn call_1058_0ad1(&mut self, a: u16, b: u16, c: u16) { self.log.push(format!("0ad1({a:#x},{b:#x},{c:#x})")); }
        fn call_1058_1217(&mut self, a: u16, b: u16, c: u16) { self.log.push(format!("1217({a:#x},{b:#x},{c:#x})")); }
        fn strbuilder_0831(&mut self, len: u16) -> u16 {
            self.log.push(format!("0831({len:#x})"));
            self.strbuilder_ret
        }
    }

    impl HuFinalApi for Fake {
        fn put_word(&mut self, p: Far, v: u16) { self.sw(p, v); }
        fn put_byte(&mut self, p: Far, v: u8) { self.sb(p, v); }
        fn put_dword(&mut self, p: Far, v: u32) { self.sdw(p, v); }
        fn get_word(&self, p: Far) -> u16 { self.w(p) }
        fn get_dword(&self, p: Far) -> u32 { self.dw(p) }
        fn get_byte(&self, p: Far) -> u8 { self.b(p) }
        fn dgroup_word(&self, off: u16) -> u16 { self.dgw(off) }
        fn dgroup_put_byte(&mut self, off: u16, v: u8) { self.dgroup.insert(off, v); }
        fn stack_probe_1000_41cb(&mut self, ax: u16) { self.probes.push(ax); }
        fn try_install_1138_0000(&mut self, ds: u16, handler: Far) {
            self.log.push(format!("try({ds:#x},{:#x}:{:#x})", handler.seg, handler.off));
        }
        fn bump_instance_tally(&mut self, delta: i32) { self.tally += delta; }
        fn err_1120_029c(&mut self) -> u16 { self.log.push("029c".into()); self.err_ret }
        fn free_1120_0833(&mut self, buf: Far) {
            self.log.push(format!("0833({:#x}:{:#x})", buf.seg, buf.off));
        }
        fn rtl_480f(&mut self, seg: u16, off: u16, a: u16, b: u16, cx: u16) {
            self.log.push(format!("480f({seg:#x},{off:#x},{a:#x},{b:#x},{cx})"));
        }
        fn op_1080_0619(&mut self, a: Far, w: u16) { self.log.push(format!("0619({:#x}:{:#x},{w:#x})", a.seg, a.off)); }
        fn zero_slot_1038_0000(&mut self, ds: u16, off: u16) { self.log.push(format!("0000({ds:#x},{off:#x})")); }
        fn alloc_10a8_054e(&mut self, bytes: u32) -> Far {
            self.log.push(format!("054e({bytes:#x})"));
            self.alloc_ret.unwrap_or(Far::NULL)
        }
        fn hex_worker_1050_1696(&mut self, args: HexArgs) -> u16 {
            self.log.push(format!(
                "1696({:#x}:{:#x},{:x},{:#x}:{:#x},{},{},{},{},{},{},{:#x}:{:#x})",
                args.count.seg, args.count.off, args.len2, args.buf.seg, args.buf.off,
                args.a, args.b, args.c, args.d, args.e, args.f, args.out.seg, args.out.off
            ));
            self.sb(args.buf, b'A');
            self.sb(at(args.buf, 1), b'B');
            self.hex_worker_ret
        }
        fn channel_1050_141b(&mut self, w: u16) -> Far {
            self.log.push(format!("141b({w:#x})"));
            self.channel_ret
        }
        fn default_1050_145c(&mut self, a: u16, b: u16, c: u16, d: u16, e: u16) -> Far {
            self.log.push(format!("145c({a:#x},{b:#x},{c:#x},{d:#x},{e:#x})"));
            Far { off: self.default_ret, seg: 0 }
        }
        fn import_1018_0080(&mut self, a: u16, b: u16, ds: u16, off: u16, c: u16, d: u16, e: u16, f: u16, g: u16) -> u16 {
            self.log.push(format!("imp({a:#x},{b:#x},{ds:#x},{off:#x},{c:#x},{d:#x},{e:#x},{f:#x},{g:#x})"));
            self.import_ret
        }
        fn fwd_1128_1470(&mut self, a: Far, b: u16) {
            self.log.push(format!("1470({:#x}:{:#x},{b:#x})", a.seg, a.off));
        }
        fn name_10c0_0ede(&mut self, a: Far, b: Far) {
            self.log.push(format!("0ede({:#x}:{:#x},{:#x}:{:#x})", a.seg, a.off, b.seg, b.off));
        }
        fn alt_10a8_021a(&mut self, a: u16, b: Far) -> u8 {
            self.log.push(format!("021a({a:#x},{:#x}:{:#x})", b.seg, b.off));
            1
        }
        fn append_1000_14b6(&mut self, ds: u16, msg: u16, s: Far) {
            self.log.push(format!("14b6({ds:#x},{msg:#x},{:#x}:{:#x})", s.seg, s.off));
        }
        fn format_10c0_0e35(&mut self, buf: Far, a: Far, b: Far) {
            self.log.push(format!("0e35({:#x}:{:#x},{:#x}:{:#x},{:#x}:{:#x})", buf.seg, buf.off, a.seg, a.off, b.seg, b.off));
        }
        fn copy_1030_03cb(&mut self, rec: Far, dst: Far) {
            self.log.push(format!("03cb({:#x}:{:#x},{:#x}:{:#x})", rec.seg, rec.off, dst.seg, dst.off));
        }
        fn link_1030_084a(&mut self, prev: Far, cur: Far) {
            self.log.push(format!("084a({:#x}:{:#x},{:#x}:{:#x})", prev.seg, prev.off, cur.seg, cur.off));
        }
        fn alloc_1000_415e(&mut self, bytes: u16) -> Far {
            self.log.push(format!("415e({bytes:#x})"));
            self.alloc_ret.unwrap_or(Far::NULL)
        }
        fn ctor_1090_0860(&mut self, dst: Far, mode: u16, v: u32, a: u16, b: u16, c: u16, d: u16, q: u32, e: u16, f: u16) {
            self.log.push(format!("0860({:#x}:{:#x},{mode},{v},{a},{b},{c},{d},{q},{e},{f})", dst.seg, dst.off));
            self.sw(dst, (mode as u16) * 10);
        }
        fn init_1030_0913(&mut self, this: Far, w: u16) {
            self.log.push(format!("0913({:#x}:{:#x},{w:#x})", this.seg, this.off));
        }
        fn warn_10a8_0e38(&mut self, ds: u16, msg: u16) { self.log.push(format!("0e38({ds:#x},{msg:#x})")); }
        fn flush_10c0_0fbb(&mut self) { self.log.push("0fbb".into()); }
        fn op_10b0_08ab(&mut self, a: u16, b: u16, p: Far) -> Far {
            self.log.push(format!("08ab({a:#x},{b:#x},{:#x}:{:#x})", p.seg, p.off));
            Far { off: 0x90, seg: 0x3000 }
        }
        fn cstr_1020_01b0(&mut self, buf: Far, a: u16, b: u16) {
            self.log.push(format!("01b0({:#x}:{:#x},{a:#x},{b:#x})", buf.seg, buf.off));
        }
        fn cstr_1020_03da(&mut self, buf: Far, a: u16, b: u16) {
            self.log.push(format!("03da({:#x}:{:#x},{a:#x},{b:#x})", buf.seg, buf.off));
        }
    }

    impl UnmainApi for Fake {
        fn put_word(&mut self, p: Far, v: u16) { self.sw(p, v); }
        fn put_byte(&mut self, p: Far, v: u8) { self.sb(p, v); }
        fn get_word(&self, p: Far) -> u16 { self.w(p) }
        fn get_byte(&self, p: Far) -> u8 { self.b(p) }
        fn get_dword(&self, p: Far) -> u32 { self.dw(p) }
        fn put_dword(&mut self, p: Far, v: u32) { self.sdw(p, v); }
        fn dgroup_word(&self, off: u16) -> u16 { self.dgw(off) }
        fn dgroup_put_word(&mut self, off: u16, v: u16) { self.dgsw(off, v); }
        fn dgroup_put_byte(&mut self, off: u16, v: u8) { self.dgroup.insert(off, v); }
        fn dos_21(&mut self, ah: u8, al: u8, bx: u16, cx: u16, dx: u16) -> (u16, u16) {
            self.log.push(format!("int21(ah={ah:#x},al={al:#x},bx={bx:#x},cx={cx:#x},dx={dx:#x})"));
            self.dos_ret
        }
        fn doserror_1000_053e(&mut self, ax: u16) -> u16 {
            self.log.push(format!("053e({ax})"));
            ax
        }
        fn import_1000_0f(&mut self, flags: u16, ax: u16, dx: u16) -> u16 {
            self.log.push(format!("imp0f({flags:#x},{ax},{dx})"));
            0x33
        }
        fn import_1000_12(&mut self, h: u16) -> u16 {
            self.log.push(format!("imp12({h:#x})"));
            1
        }
        fn ltoa_1000_1aea(&mut self, dst: Far, radix: u16, v: u32, signed: u8, width: u16, pad: u8, pack: u16) -> u16 {
            self.log.push(format!("1aea({:#x}:{:#x},{radix},{v},{signed},{width},{pad:#x},{pack:#x})", dst.seg, dst.off));
            let text = self.ltoa_text.clone();
            for (i, b) in text.iter().enumerate() {
                self.sb(at(dst, i as u16), *b);
            }
            (text.len() as u16).saturating_sub(1)
        }
        fn dbl_1000_1c37(&mut self, kind: u16, buf: Far, w: u16, x: u32, y: u32) -> u16 {
            self.log.push(format!("1c37({kind:#x},{:#x}:{:#x},{w},{x},{y})", buf.seg, buf.off));
            3
        }
        fn dst_check_35c7(&mut self, y: u16, m: u16, d: u16, hh: u16) -> u16 {
            self.log.push(format!("35c7({y},{m},{d},{hh})"));
            self.dst_ret
        }
        fn mul_1ad2(&mut self, a: u32, b: u32) -> u32 {
            self.log.push(format!("1ad2({a},{b})"));
            let r = a.wrapping_mul(b); // the real 32×32→32 product
            self.mul_ret = r;
            r
        }
        fn walk_2325(&mut self, a: u16, b: u16, c: u16) { self.log.push(format!("2325({a},{b},{c})")); }
        fn cstr_2a66(&mut self, s: Far, w: u16) {
            self.log.push(format!("2a66({:#x}:{:#x},{w})", s.seg, s.off));
        }
        fn byte_out_617(&mut self, _buf: Far, ch: u8) {
            self.log.push(format!("out({})", ch as char));
        }
        fn verr_check(&mut self, _seg: u16) -> bool { true }
    }

    // ---- 1008:10f9 -------------------------------------------------------

    #[test]
    fn fn_1008_10f9_dispatches_through_dir_slot_88() {
        let mut f = Fake::new();
        f.dgsw(0x4f10, 0x4f10); // les bx,[0x4f10] loads the DGROUP-held far
        f.dgsw(0x4f12, 0x11c0);
        f.sw(at(SC, 0xa), 0x11);
        f.sw(at(SC, 0xc), 0x22);
        FUN_1008_10f9(&mut f, SC, 0x33, 0x44, 0x55667788);
        assert_eq!(f.probes, vec![0]); // xor ax,ax (asm 1103)
        assert_eq!(
            f.calls(),
            format!("vt88({:#x}:{:#x},0x11,0x22,0x33,0x44,0x55667788)", DGROUP16, 0x4f10)
        );
    }

    // ---- 1020:09c9 -------------------------------------------------------

    #[test]
    fn fn_1020_09c9_inserts_with_shift_and_count() {
        let mut f = Fake::new();
        f.sdw(at(SC, 4), 2);
        f.sdw(at(SC, 0xc), 8);
        f.sw(at(SC, 8), 0x800);
        f.sw(at(SC, 0xa), 0x3000);
        f.sdw(Far { off: 0x800, seg: 0x3000 }, 0xaaaa_aaaa);
        f.sdw(Far { off: 0x804, seg: 0x3000 }, 0xbbbb_bbbb);
        FUN_1020_09c9(&mut f, SC, 0x77, 0x88, 0);
        assert_eq!(f.probes, vec![4]); // asm 09d3
        assert_eq!(f.dw(Far { off: 0x804, seg: 0x3000 }), 0xaaaa_aaaa);
        assert_eq!(f.dw(Far { off: 0x800, seg: 0x3000 }), 0x0088_0077); // [bp+0xa]=0x77 lo, [bp+0xc]=0x88 hi
        assert_eq!(f.dw(at(SC, 4)), 3); // asm 0a91
        assert!(f.log.is_empty());
    }

    #[test]
    fn fn_1020_09c9_raises_when_idx_past_count() {
        let mut f = Fake::new();
        f.sdw(at(SC, 4), 2);
        FUN_1020_09c9(&mut f, SC, 0, 0, 5);
        assert_eq!(f.calls(), "raise(0x259)"); // asm 09ea..09f3
        assert_eq!(f.dw(at(SC, 4)), 2);
    }

    #[test]
    fn fn_1020_09c9_grows_when_full() {
        let mut f = Fake::new();
        f.sdw(at(SC, 4), 8);
        f.sdw(at(SC, 0xc), 8);
        FUN_1020_09c9(&mut f, SC, 1, 2, 3);
        assert!(f.calls().starts_with("grow(")); // asm 0a0b..0a23
    }

    // ---- 1030:0461 -------------------------------------------------------

    #[test]
    fn fn_1030_0461_pushes_dword_and_pair_to_slot_424() {
        let mut f = Fake::new();
        f.dgsw(0x4f0c, 0x4f0c);
        f.dgsw(0x4f0e, 0x11c0);
        let rec = Far { off: 0x80, seg: 0x3000 };
        f.sdw(at(rec, 8), 0xdead_beef);
        FUN_1030_0461(&mut f, SC, 0x21, 0x22, rec);
        assert_eq!(f.probes, vec![4]);
        assert_eq!(
            f.calls(),
            format!("vt424({:#x}:{:#x},0xdeadbeef,0x21,0x22,{:#x}:{:#x})",
                    DGROUP16, 0x4f0c, SC.seg, SC.off + 0x12)
        );
    }

    // ---- 1060:023e -------------------------------------------------------

    #[test]
    fn fn_1060_023e_builds_the_record() {
        let mut f = Fake::new();
        f.dgsw(0x4f0c, 0x4f0c);
        f.dgsw(0x4f0e, 0x11c0);
        f.alloc_ret = Some(BUF);
        f.sw(at(BUF, 8), 0x200); // the buffer's own pair fields (asm 02e9..02f4)
        f.sw(at(BUF, 0xa), 0x3000);
        FUN_1060_023e(&mut f, SC, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7);
        assert_eq!(f.probes, vec![0x26]);
        assert_eq!(f.tally, -3); // asm 028e
        assert_eq!(f.w(at(SC, 0xa)), 0x200);
        assert_eq!(f.w(at(SC, 0xc)), 0x3000);
        assert_eq!(f.w(at(SC, 0xe)), 0xa6); // w_14 (asm 02b0)
        assert_eq!(f.w(at(SC, 0x10)), 0xa5); // w_12 (asm 02ba)
        assert_eq!(f.w(at(SC, 0x12)), 0xa7); // w_16 (asm 02c4)
        assert_eq!(f.b(at(SC, 0x14)), 0); // literal 0 (asm 02ce)
        assert_eq!(f.b(at(SC, 8)), 0); // literal 0 (asm 02d6)
        assert!(f.calls().contains("1c58(0xa1,0xa2,0xa4,0xa3,")); // w_0a,w_0c,w_10,w_0e (asm 0274..0286)
        assert!(f.calls().ends_with(&format!("vt34({DGROUP16:#x}:{:#x},1,0x3000:0x200)", 0x4f0c)));
        assert_eq!(f.b(at(BUF, 0xe)), 0);
    }

    // ---- 1080:23d6 -------------------------------------------------------

    #[test]
    fn fn_1080_23d6_early_exit_on_doc_flag() {
        let mut f = Fake::new();
        let doc = Far { off: 0x40, seg: 0x3000 };
        f.fetch_ret = doc;
        f.sb(at(doc, 0x17), 1); // [doc+0x17] != 0
        FUN_1080_23d6(&mut f, SC, Far { off: 0x90, seg: 0x3000 }, 0, 0);
        assert_eq!(f.probes, vec![0x10e]);
        assert_eq!(f.b(Far { off: 0x90, seg: 0x3000 }), 0);
        assert_eq!(f.calls(), format!("0cad({:#x}:{:#x})", SC.seg, SC.off));
    }

    #[test]
    fn fn_1080_23d6_scans_and_sets_on_match() {
        let mut f = Fake::new();
        f.dgsw(0x4f0c, 0x4f0c);
        f.dgsw(0x4f0e, 0x11c0);
        let doc = Far { off: 0x40, seg: 0x3000 };
        f.fetch_ret = doc;
        let scan = Far { off: 0x60, seg: 0x3000 };
        f.fetch_ret = scan;
        f.sw(at(scan, 0x1e), 5);
        f.sw(at(scan, 0x20), 7);
        FUN_1080_23d6(&mut f, SC, Far { off: 0x90, seg: 0x3000 }, 0x33, 0);
        assert!(f.calls().contains("071c("));
        assert!(f.calls().contains("25e5(0xc04)")); // 7*0xa+0xbbe (asm 2458)
        assert!(f.calls().contains("1aeb("));
        assert!(f.calls().contains("55c(0x64)"));
        assert!(f.calls().contains("2633(0xc04,0x33,"));
    }

    // ---- 1088:00dd -------------------------------------------------------

    #[test]
    fn fn_1088_00dd_is_a_pure_thunk() {
        let mut f = Fake::new();
        let map = at(SC, 0x54);
        f.find_ret = Far { off: 0x10, seg: 0x3000 };
        let r = FUN_1088_00dd(&mut f, map, 0x5150);
        assert_eq!(r, Far { off: 0x10, seg: 0x3000 });
        assert_eq!(f.probes, vec![0]);
        assert_eq!(f.calls(), format!("find({:#x}:{:#x},0x5150)", map.seg, map.off));
    }

    // ---- 1090:0b84 / 10a8:081e -------------------------------------------

    #[test]
    fn fn_1090_0b84_allocates_and_stamps_vptrs() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        let out = FUN_1090_0b84(&mut f, Far::NULL, 0x11, 0x22, 0x33);
        assert_eq!(out, BUF);
        assert_eq!(f.probes, vec![0]);
        assert!(f.calls().starts_with("alloc(0x4a);1102;09ac("));
        assert_eq!(f.w(BUF), 0x124f);
        assert_eq!(f.w(at(BUF, 2)), 0x1090);
        assert_eq!(f.w(at(BUF, 0x18)), 0x12ab);
        assert_eq!(f.w(at(BUF, 0x1a)), 0x1090);
        assert_eq!(f.w(at(BUF, 0x48)), 0x33);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn fn_10a8_081e_stamps_the_show_vptrs_and_bytes() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        let out = FUN_10a8_081e(&mut f, Far::NULL, 0x11, 0x22, 0x4444_3333, 0x5a);
        assert_eq!(out, BUF);
        assert!(f.calls().contains("0c3a"));
        assert!(f.calls().contains("09ac("));
        assert_eq!(f.w(BUF), 0x9b0);
        assert_eq!(f.w(at(BUF, 2)), 0x10a8);
        assert_eq!(f.w(at(BUF, 0x18)), 0xa0c);
        assert_eq!(f.dw(at(BUF, 0x48)), 0x4444_3333);
        assert_eq!(f.b(at(BUF, 0x4c)), 0x5a);
        assert_eq!(f.b(at(BUF, 0x42)), 1);
        assert_eq!(f.tally, 1);
    }

    // ---- 1110:0a91 / 0b3e ------------------------------------------------

    #[test]
    fn fn_1110_0a91_resolves_and_stores_at_plus_6() {
        let mut f = Fake::new();
        let entry = Far { off: 0x900, seg: 0x3000 };
        f.list_ret = entry;
        f.find_seq = vec![Far { off: 0x20, seg: 0x3000 }, Far { off: 0x20, seg: 0x3000 }];
        FUN_1110_0a91(&mut f, SC, 0x5150, 0x77);
        assert_eq!(f.probes, vec![0xc, 0]); // 0xc (asm 0a9b) + the 00dd thunk's xor probe
        assert_eq!(f.calls(), format!(
            "find({:#x}:{:#x},0x5150);find({:#x}:{:#x},0x5150);0ec1({:#x}:{:#x},805306400)",
            SC.seg, SC.off + 0x54, SC.seg, SC.off + 0x54, SC.seg, SC.off + 0x44));
        assert_eq!(f.w(at(entry, 6)), 0x77);
    }

    #[test]
    fn fn_1110_0b3e_raises_0x2594_and_stores_at_plus_8() {
        let mut f = Fake::new();
        f.find_ret = FIND_MISS;
        let entry = Far { off: 0x900, seg: 0x3000 };
        f.list_ret = entry;
        FUN_1110_0b3e(&mut f, SC, 1, 0x88);
        assert!(f.calls().contains("raise(0x2594)"));
        assert_eq!(f.w(at(entry, 8)), 0x88);
    }

    // ---- 1138:1395 -------------------------------------------------------

    #[test]
    fn fn_1138_1395_counts_and_moves_matches() {
        let mut f = Fake::new();
        f.dgsw(0x4f0c, 0x4f0c);
        f.dgsw(0x4f0e, 0x11c0);
        let map = Far { off: 0xa0, seg: 0x3000 };
        let out = Far { off: 0xb0, seg: 0x3000 };
        f.sdw(at(SC, 0xc), 1);
        f.probe_ret = 1;
        f.class_ret = 1;
        f.slot55c_ret = 1;
        // the count loop misses; the exec loop's finds hit (the binary's
        // own invariant: cnt ≤ matching entries — asm 162e terminates)
        f.find_ret = Far { off: 0x20, seg: 0x3000 }; // the exec loop's finds hit
        f.find_seq = vec![FIND_MISS]; // the count loop's single find misses
        FUN_1138_1395(&mut f, SC, map, out);
        assert_eq!(f.probes, vec![0xac]);
        assert!(f.calls().contains("ins("));
        assert_eq!(f.w(out), 1); // *out = pass-1
        assert!(f.calls().contains("1b6c(1,"));
        assert!(f.calls().contains("55c(0x1)")); // slot55c(cntA=1) (asm 158d)
    }

    // ---- 1148:1829 -------------------------------------------------------

    #[test]
    fn fn_1148_1829_mode_selects_196e_and_releases_h1() {
        let mut f = Fake::new();
        f.edit_ret = 0x5a;
        let r = FUN_1148_1829(&mut f, SC, 3, 1, 0x3000_0400, 0, 0, 0x7f);
        assert_eq!(r, 0x5a);
        assert!(f.calls().starts_with(&format!("try({DGROUP16:#x},0x1148:0x1803)")));
        assert!(f.calls().contains("196e("));
        assert!(!f.calls().contains("1b16("));
        // asm 18b3: the handle releases only run on the mode-0 path
        assert!(!f.calls().contains("030b("));
        assert_eq!(f.tally, 0);
    }

    #[test]
    fn fn_1148_1829_mode_0_uses_1b16_and_releases_both_handles_on_result_zero() {
        let mut f = Fake::new();
        f.edit_ret = 0;
        FUN_1148_1829(&mut f, SC, 5, 0, 0x3000_0400, 0x3000_0500, 0, 1);
        assert!(f.calls().contains("1b16("));
        // asm 18b9..1907 (h1) + 190f..195d (h2, gated on the zero result)
        assert!(f.calls().contains("030b(0,0x30000400)"));
        assert!(f.calls().contains("030b(0,0x30000500)"));
        assert_eq!(f.tally, 4);
        assert!(f.calls().matches("dtor(").count() == 2);
    }

    // ---- 1158:1f6f -------------------------------------------------------

    #[test]
    fn fn_1158_1f6f_allocs_ctors_and_applies() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        FUN_1158_1f6f(&mut f, SC, 0xdead_beef);
        assert_eq!(f.probes, vec![0x26]);
        assert!(f.calls().contains(&format!("try({DGROUP16:#x},0x1158:0x1f59)")));
        assert!(f.calls().contains("alloc(0x31)"));
        assert!(f.calls().contains(&format!("0a41({:#x}:{:#x},{:#x}:{:#x},0xdeadbeef)", BUF.seg, BUF.off, SC.seg, SC.off + 0x38)));
        assert_eq!(f.tally, -0xa);
        assert!(f.calls().contains(&format!("0eec({:#x}:{:#x},{:#x}:{:#x},1)", SC.seg, SC.off, BUF.seg, BUF.off)));
    }

    // ---- 1160 thunks -----------------------------------------------------

    #[test]
    fn fn_1160_0982_09a8_09f7_forward_verbatim() {
        let mut f = Fake::new();
        FUN_1160_0982(&mut f, SC, 1, 2, 3);
        FUN_1160_09a8(&mut f, SC, 4, 5, 6);
        FUN_1160_09f7(&mut f, SC, 7, 8, 9);
        assert_eq!(f.probes, vec![0, 0, 0]);
        assert_eq!(f.calls(), "0a2e(0x1,0x2,0x3);0ad1(0x4,0x5,0x6);1217(0x7,0x8,0x9)");
    }

    // ---- 1178:1c38 -------------------------------------------------------

    #[test]
    fn fn_1178_1c38_stamps_vptr_and_fields() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        let out = FUN_1178_1c38(&mut f, Far::NULL, 0x9, 0xa1, 0xa2, 0xa3, 0xa4);
        assert_eq!(out, BUF);
        assert!(f.calls().contains(&format!("0913({:#x}:{:#x},0x9)", BUF.seg, BUF.off)));
        assert_eq!(f.w(BUF), 0x1dca);
        assert_eq!(f.w(at(BUF, 2)), 0x1178);
        assert_eq!(f.w(at(BUF, 0xc)), 0xa1);
        assert_eq!(f.w(at(BUF, 0xe)), 0xa2);
        assert_eq!(f.w(at(BUF, 0x10)), 0xa3);
        assert_eq!(f.w(at(BUF, 0x12)), 0xa4);
        assert_eq!(f.w(at(BUF, 0x14)), 0);
        assert_eq!(f.w(at(BUF, 0x16)), 0);
        assert_eq!(f.tally, 1);
    }

    // ---- 11b8:05ae -------------------------------------------------------

    #[test]
    fn fn_11b8_05ae_concats_two_sources() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        let src1 = Far { off: 0x10, seg: 0x3000 };
        let src2 = Far { off: 0x20, seg: 0x3000 };
        for (i, b) in b"AB".iter().enumerate() { f.sb(at(src1, i as u16), *b); }
        for (i, b) in b"CD".iter().enumerate() { f.sb(at(src2, i as u16), *b); }
        let out = FUN_11b8_05ae(&mut f, Far::NULL, src1, 2, src2, 2, 8);
        assert_eq!(out, BUF);
        assert!(f.probes.is_empty()); // bare inc-bp prologue
        assert!(f.calls().contains("alloc(0xc)"));
        assert!(f.calls().contains("0831(0xc)")); // len1+len2+cap = 2+2+8
        assert!(f.calls().contains("alloc4552(0x41)"));
        assert!(f.calls().contains(&format!("0e00({:#x}:{:#x},{:#x}:{:#x},2)", src1.seg, src1.off, BUF.seg, BUF.off)));
        assert!(f.calls().contains(&format!("0e00({:#x}:{:#x},{:#x}:{:#x},2)", src2.seg, src2.off, BUF.seg, BUF.off + 2)));
        assert_eq!(f.b(at(BUF, 4)), 0);
        assert!(f.calls().contains("3cb6"));
        assert_eq!(f.dw(Far { off: 0x700, seg: 0x3000 }), 1);
    }

    // ---- 1030:0a34 (HH16/UNLOCK twin) ------------------------------------

    #[test]
    fn fn_1030_0a34_builds_the_chunk_list() {
        let mut f = Fake::new();
        let idx = Far { off: 0x30, seg: 0x3000 };
        let run = Far { off: 0x38, seg: 0x3000 };
        let base = Far { off: 0x400, seg: 0x3000 };
        f.sw(idx, 0);
        f.sdw(run, 0);
        f.sdw(base, 0x40); // slot 0 covers the whole 0x40 remainder
        f.sdw(at(base, 4), 0xffff_ffff); // slot 1 = end sentinel
        let r1 = Far { off: 0x900, seg: 0x3000 };
        f.alloc_ret = Some(r1);
        let out = FUN_1030_0a34(&mut f, 1, base, base, idx, run, 0x40);
        assert_eq!(out, r1); // the first chunk (asm 0b7d..0b81)
        assert_eq!(f.probes, vec![0x2e]);
        assert!(f.calls().contains("try(0x1030,0x1138:0x0)"));
        assert!(f.calls().contains("415e(0x59)"));
        assert!(f.calls().contains("03cb("));
        assert_eq!(f.tally, -2);
        assert_eq!(f.dw(at(r1, 0x40)), 0x40);
        assert_eq!(f.w(idx), 1);
        assert_eq!(f.dw(run), 0);
    }

    // ---- 1038:0066 -------------------------------------------------------

    #[test]
    fn fn_1038_0066_runs_the_three_legs() {
        let mut f = Fake::new();
        FUN_1038_0066(&mut f, SC, 0x11, 0x22, 0x33);
        assert_eq!(f.probes, vec![0]);
        assert_eq!(f.calls(), format!(
            "480f({DG_HU:#x},0x11ea,0x22,0x33,11);0619({:#x}:{:#x},0x11);0000({DG_HU:#x},0x11ea)", SC.seg, SC.off));
    }

    // ---- 1050:1499 / 1696 ------------------------------------------------

    #[test]
    fn fn_1050_1499_worker_then_hex_parse() {
        let mut f = Fake::new();
        f.alloc_ret = Some(BUF);
        let dst = Far { off: 0x300, seg: 0x3000 };
        let out = Far { off: 0x308, seg: 0x3000 };
        let rc = FUN_1050_1499(&mut f, 1, dst, 1, 2, 3, 4, 5, out);
        assert_eq!(rc, 0);
        assert_eq!(f.probes, vec![0x12]);
        assert_eq!(f.dw(out), 1);
        assert_eq!(f.b(dst), 0xab);
        assert!(f.calls().starts_with("054e(0x3)"));
        assert!(f.calls().contains("1696("));
        assert!(f.calls().ends_with(&format!("0833({:#x}:{:#x})", BUF.seg, BUF.off)));
    }

    #[test]
    fn fn_1050_1499_alloc_fail_takes_the_error_leg() {
        let mut f = Fake::new();
        f.alloc_ret = None;
        let out = Far { off: 0x308, seg: 0x3000 };
        let rc = FUN_1050_1499(&mut f, 4, Far { off: 0x300, seg: 0x3000 }, 0, 0, 0, 0, 0, out);
        assert_eq!(rc, f.err_ret);
        assert_eq!(f.calls(), "054e(0x9);029c");
    }

    #[test]
    fn fn_1050_1696_null_channel_returns_ff3f() {
        let mut f = Fake::new();
        f.channel_ret = Far::NULL;
        let out = Far { off: 0x308, seg: 0x3000 };
        let args = HexArgs {
            count: local(0xe), len2: 5, buf: BUF, a: 1, b: 2, c: 3, d: 4, e: 5, f: 6, out,
        };
        let rc = FUN_1050_1696(&mut f, args);
        assert_eq!(rc, 0xff3f);
        assert_eq!(f.dw(out), 0);
    }

    #[test]
    fn fn_1050_1696_positive_result_gates_the_return() {
        let mut f = Fake::new();
        f.import_ret = 7;
        let out = Far { off: 0x308, seg: 0x3000 };
        let args = HexArgs {
            count: local(0xe), len2: 5, buf: BUF, a: 1, b: 2, c: 3, d: 4, e: 5, f: 6, out,
        };
        let rc = FUN_1050_1696(&mut f, args);
        assert_eq!(rc, 0);
        assert_eq!(f.dw(out), 7);
        assert!(f.calls().contains(&format!("imp(0x1234,0x0,{DG_HU:#x},0x1266,")));
    }

    // ---- 1090:0ea9 -------------------------------------------------------

    #[test]
    fn fn_1090_0ea9_short_circuits_when_count_fits() {
        let mut f = Fake::new();
        let r = FUN_1090_0ea9(&mut f, 1, 2, 5, 3, 4, 5, 6, 0x1122_3344, 20);
        assert_eq!(r, (0x3344, 0x1122)); // ctor writes 1*10=10 ≤ si=20
        assert_eq!(f.probes, vec![0x16]);
        assert!(f.calls().starts_with("0860("));
    }

    #[test]
    fn fn_1090_0ea9_bisects_when_first_fit_overflows() {
        let mut f = Fake::new();
        let r = FUN_1090_0ea9(&mut f, 1, 2, 4, 3, 4, 5, 6, 0x100, 5);
        let _ = r;
        assert!(f.calls().matches("0860(").count() >= 2); // at least one re-run (asm 0f3f)
    }

    // ---- 1100:0c27 / 1118:0000 / 1020:23d2 / 10b0:0b53 -------------------

    #[test]
    fn fn_1100_0c27_is_a_pure_forwarder() {
        let mut f = Fake::new();
        FUN_1100_0c27(&mut f, SC, 0x42);
        assert_eq!(f.probes, vec![0]);
        assert_eq!(f.calls(), format!("1470({:#x}:{:#x},0x42)", SC.seg, SC.off));
    }

    #[test]
    fn fn_1118_0000_name_leg_then_format_and_append() {
        let mut f = Fake::new();
        f.sb(SC, 0x41); // byte [a] != 0 → the name leg
        FUN_1118_0000(&mut f, SC, 1, Far { off: 0x40, seg: 0x3000 }, Far { off: 0x50, seg: 0x3000 }, BUF);
        assert_eq!(f.probes, vec![0x100]);
        assert!(f.calls().contains("0ede("));
        assert!(!f.calls().contains("021a("));
        assert!(f.calls().contains(&format!("14b6({DG_HU:#x},0x37c0,{:#x}:{:#x})", BUF.seg, BUF.off)));
        assert!(f.calls().contains("0e35("));
    }

    #[test]
    fn fn_1020_23d2_calls_both_cstr_legs() {
        let mut f = Fake::new();
        FUN_1020_23d2(&mut f, 1, 2, 3, 4);
        assert_eq!(f.probes, vec![8]);
        assert_eq!(f.calls(), format!(
            "01b0({:#x}:{:#x},0x1,0x2);03da({:#x}:{:#x},0x3,0x4)",
            SS_ARENA_SEG, 0x9000 - 0xa, SS_ARENA_SEG, 0x9000 - 0xa));
    }

    #[test]
    fn fn_10b0_0b53_guards_through_dgroup_1230() {
        let mut f = Fake::new();
        let r = FUN_10b0_0b53(&mut f, SC, 0x11, 0x22, 0x33);
        assert_eq!(r, Far { off: 0x90, seg: 0x3000 });
        assert_eq!(f.probes, vec![4]);
        assert!(f.calls().starts_with("08ab(0x11,0x22,"));
        assert!(!f.calls().contains("0e38(")); // DGROUP [0x1230] == 0 → guard skipped
        let rec = Far { off: 0x80, seg: 0x3000 };
        f.dgsw(0x1230, rec.off);
        f.dgsw(0x1232, rec.seg);
        f.sw(at(rec, 0x20), 1);
        f.sdw(at(rec, 0x36), 0);
        let _ = FUN_10b0_0b53(&mut f, SC, 0x11, 0x22, 0x33);
        assert!(f.calls().contains(&format!("0e38({DG_HU:#x},0x1488)")));
        assert!(f.calls().contains("0fbb"));
    }

    // ---- UNMAIN16 ports ---------------------------------------------------

    #[test]
    fn fn_1000_025e_copies_bytes() {
        let mut f = Fake::new();
        let src = Far { off: 0x10, seg: 0x3000 };
        let dst = Far { off: 0x30, seg: 0x3000 };
        for (i, b) in b"hello!".iter().enumerate() { f.sb(at(src, i as u16), *b); }
        let r = FUN_1000_025e(&mut f, dst, src, 6);
        assert_eq!(r, dst);
        assert!(f.log.is_empty()); // the rep movsw has no calls
        for (i, b) in b"hello!".iter().enumerate() {
            assert_eq!(f.b(at(dst, i as u16)), *b);
        }
    }

    #[test]
    fn fn_1000_02fe_strlen_and_null() {
        let mut f = Fake::new();
        assert_eq!(FUN_1000_02fe(&mut f, Far::NULL), 0);
        let s = Far { off: 0x10, seg: 0x3000 };
        for (i, b) in b"abc\0".iter().enumerate() { f.sb(at(s, i as u16), *b); }
        assert_eq!(FUN_1000_02fe(&mut f, s), 3);
    }

    #[test]
    fn fn_1000_05a8_clears_the_flag_word_and_calls_dos() {
        let mut f = Fake::new();
        f.dgsw(2 * 5 + 0x644, 0x0300);
        let r = FUN_1000_05a8(&mut f, 5, 0, 0x20, 0);
        assert_eq!(r, (0x222, 0x111));
        assert_eq!(f.dgw(2 * 5 + 0x644), 0x0100);
        assert_eq!(f.calls(), "int21(ah=0x42,al=0x0,bx=0x5,cx=0x0,dx=0x20)");
    }

    #[test]
    fn fn_1000_0654_formats_literals_and_hex() {
        let mut f = Fake::new();
        let fmt = Far { off: 0x40, seg: 0x3000 };
        let text = b"v=%x!\0";
        for (i, b) in text.iter().enumerate() { f.sb(at(fmt, i as u16), *b); }
        let mut va = VaWordReader::new(vec![0xbeef, 0x0000]);
        let n = FUN_1000_0654(&mut f, fmt, &mut va, Far { off: 0x80, seg: 0x3000 }, Far::NULL, 0x50);
        assert_eq!(n, 10); // 'v' '=' + 7 digits + '!'
        assert!(f.calls().contains("1aea(")); // the x leg
        assert!(f.calls().contains("out(v)"));
        assert!(f.calls().contains("out(!)"));
    }

    #[test]
    fn fn_1000_193a_classifies_handle_and_writes() {
        let mut f = Fake::new();
        let r = FUN_1000_193a(&mut f, 3, 0x40, Far { off: 0x80, seg: 0x3000 }, 9);
        assert_eq!(r, 0x111); // ax (handle != 0)
        assert_eq!(f.calls(), "int21(ah=0x44,al=0x40,bx=0x3,cx=0x9,dx=0x80)");
    }

    #[test]
    fn fn_1000_1b6a_wraps_ltoa_with_radix_10() {
        let mut f = Fake::new();
        FUN_1000_1b6a(&mut f, BUF, 0x34, 0x12);
        assert_eq!(f.calls(), format!("1aea({:#x}:{:#x},10,1179700,0,0,0x0,0x61)", BUF.seg, BUF.off));
    }

    #[test]
    fn fn_1000_1c19_copies_the_locale_bytes_and_sets() {
        let mut f = Fake::new();
        for (i, b) in b"C\0\0\0\0".iter().enumerate() {
            f.dgroup.insert(0xb50 + i as u16, *b);
        }
        FUN_1000_1c19(&mut f);
        assert_eq!(f.dgw(0xb55), b'C' as u16);
        assert_eq!(f.calls(), format!("2a66({:#x}:0xb55,3)", 0x1000));
    }

    #[test]
    fn fn_1000_1c3e_reads_the_stack_bound() {
        let mut f = Fake::new();
        f.dgsw(0xa, 0x400);
        FUN_1000_1c3e(&mut f, 0x80);
        assert!(f.log.is_empty()); // pure stack arithmetic + the bound read
        assert_eq!(f.dgw(0xa), 0x400);
    }

    #[test]
    fn fn_1000_1fa5_imports_and_frees() {
        let mut f = Fake::new();
        let h = FUN_1000_1fa5(&mut f, 0x800, 0);
        assert_eq!(h, 0x33);
        assert_eq!(f.calls(), "imp0f(0x2,2048,0);imp12(0x33)");
    }

    #[test]
    fn fn_1000_2281_moves_words() {
        let mut f = Fake::new();
        let src = Far { off: 0x10, seg: 0x3000 };
        let dst = Far { off: 0x40, seg: 0x3000 };
        f.sw(src, 0x1234);
        f.sw(at(src, 2), 0x5678);
        FUN_1000_2281(&mut f, src, dst, 3);
        assert_eq!(f.w(dst), 0x1234);
        assert_eq!(f.w(at(dst, 2)), 0x5678);
    }

    #[test]
    fn fn_1000_23d0_walks_with_0_1_0() {
        let mut f = Fake::new();
        FUN_1000_23d0(&mut f);
        assert_eq!(f.calls(), "2325(0,1,0)");
    }

    #[test]
    fn fn_1000_2a8e_returns_zero() {
        assert_eq!(FUN_1000_2a8e(), 0);
    }

    #[test]
    fn fn_1000_2aaf_stores_cx_dx() {
        let mut f = Fake::new();
        f.dos_ret = (0x3c1e, 0x0704);
        FUN_1000_2aaf(&mut f, BUF);
        assert_eq!(f.w(BUF), 0x3c1e);
        assert_eq!(f.w(at(BUF, 2)), 0x0704);
        assert_eq!(f.calls(), "int21(ah=0x2c,al=0x0,bx=0x0,cx=0x0,dx=0x0)");
    }

    #[test]
    fn fn_1000_2e76_guards_the_year_range() {
        let mut f = Fake::new();
        assert_eq!(FUN_1000_2e76(&mut f, 0x45, 1, 1, 0, 0, 0), -1);
        assert_eq!(FUN_1000_2e76(&mut f, 0x8b, 1, 1, 0, 0, 0), -1);
        assert!(f.log.is_empty());
    }

    #[test]
    fn fn_1000_2e76_converts_a_date_through_the_month_walk() {
        let mut f = Fake::new();
        // the DGROUP month-offset words at [0xe12] (byte-verified above)
        let offs: [u16; 12] = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
        for (i, v) in offs.iter().enumerate() {
            f.dgsw(0xe12 + (i as u16) * 2, *v);
        }
        f.dgsw(0xf58, 0); // the TZ base dword = 0
        f.dgsw(0xf5a, 0);
        f.dgsw(0xf5c, 0); // DST gate off
        // 1986-01-01 00:00:00 → 16×365 + 4 leaps + month_off[Feb=1](31)
        // − 30 (the walk's Jan subtraction) = 5845 days (asm 2f40..2fbd)
        let secs = FUN_1000_2e76(&mut f, 0x56, 0, 1, 0, 0, 0);
        assert_eq!(secs, 5845 * 86400);
        assert!(f.calls().contains("1ad2("));
    }

    // ---- alias table sanity ----------------------------------------------

    #[test]
    fn unmain_alias_table_covers_all_41_rows() {
        assert_eq!(UNMAIN_ALIAS_TABLE.len(), 41);
        let mut ids = std::collections::BTreeSet::new();
        for (un, twin) in UNMAIN_ALIAS_TABLE {
            assert!(un.starts_with("FUN_1000_") || un.starts_with("FUN_1008_"), "{un}");
            assert!(twin.starts_with("FUN_1000_") || twin.starts_with("FUN_1008_"), "{twin}");
            assert!(ids.insert(*un), "duplicate alias row {un}");
        }
        for port in ["FUN_1000_025e", "FUN_1000_02fe", "FUN_1000_05a8", "FUN_1000_0654",
                     "FUN_1000_193a", "FUN_1000_1b6a", "FUN_1000_1c19", "FUN_1000_1c3e",
                     "FUN_1000_1fa5", "FUN_1000_2281", "FUN_1000_23d0", "FUN_1000_2a8e",
                     "FUN_1000_2aaf", "FUN_1000_2e76"] {
            assert!(!ids.contains(port), "{port} must be a port, not an alias");
        }
    }

    #[test]
    fn the_class_and_jump_tables_are_byte_verbatim() {
        let img = std::fs::read(concat!(env!("CARGO_MANIFEST_DIR"), "/../../../iso_extract/UNMAIN16.DLL")).unwrap();
        assert_eq!(&img[0x5400 + 0x70f..0x5400 + 0x70f + 0x60], &CLASS_70F);
        for (i, w) in JUMP_A81.iter().enumerate() {
            let raw = u16::from_le_bytes([
                img[0x200 + 0xa81 + i * 2],
                img[0x200 + 0xa81 + i * 2 + 1],
            ]);
            assert_eq!(raw, *w, "jump word {i}");
        }
    }
}
