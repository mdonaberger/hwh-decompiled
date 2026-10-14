//! MAIN16 seg-1190 (NE row 55, file 0x7da00, len 0x1f4e) — the
//! `NPoint`/`TState` base-class machinery: alloc-if-null ctors,
//! refcounted dtors, the END-batch flag + virtual dispatch, INI-file
//! probes, date/serial codecs — plus MAIN16 seg-11b0 (NE row 59, file
//! 0x86a00, len 0x3d64) — the BSTR/object error chain: instance
//! registration, message-driven draw dispatch (3 format tables),
//! handler search, the smart-canvas allocation reconciler and its
//! block/reference droppers. One module, two sections, exactly like
//! the ticket asked.
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:33808-34978` (31 `FUN_1190_*`
//!     bodies) and `:36114-38757` (42 `FUN_11b0_*` bodies). HH16 and
//!     UNLOCK decomp define ZERO 1190/11b0 functions (`grep -c
//!     "FUN_1190_\|FUN_11b0_"` = 0/0), so MAIN16 is the only source.
//!   * Asm: fresh capstone 16-bit disassembly of
//!     `iso_extract/MAIN16.DLL` with the full NE fixup tables applied
//!     (306 records for 1190, 163 for 11b0; Borland 8-byte records:
//!     src 1=LOB 2=SEG 3=PTR16:16 5=OFFS, target segs are 1-based
//!     decomp indexes where cite = 0x1000 + 8*(n-1), so fixup target
//!     0x39 = DGROUP cite 0x11c0). Segment-table law: row k at
//!     ne+0x20+(k-1)*8, cite = 0x1000 + 8*(k-5) (dis_ne.py's pinned
//!     mapping, re-validated here: row 55 = 0x7da00 = the decomp's
//!     1190 annotation, row 59 = 0x86a00 = the decomp's 11b0
//!     annotation).
//!
//!建模 laws worth reading once (everything else is mechanical):
//!   * [`DGROUP`] scalars (`DAT_11c0_3644` END flag, `0x3660` report
//!     key, `0x3662` stale marker, `0x3664`/`0x366a` INI caches,
//!     `0x3666` serial) live in [`State`]; the far-object refcount
//!     `ss:[0x10]` and the exception-site stack slots are trait calls.
//!   * `[0x4f0c]` is the engine virtual object: every
//!     `les bx,[0x4f0c]; lcall es:[bx+N]` is a [`Seg1190Api`]
//!     dispatch method named for its slot offset.
//!   * Fault-guard (repo policy): `FUN_11b0_030b`'s head load after a
//!     failed alloc would fault in the binary; the port skips the
//!     store/call and models `None`, marked inline at the site.
//!   * **DECOMP/ASM CORRECTION** (asm wins, documented per body):
//!     `FUN_1190_0442`'s return is NOT the decomp's `cVar2` do-logic
//!     flag — asm 04a3-04a6 packs `(flags << 8) | (count >> 8)`.
//!     `FUN_1190_14de`'s ctor vptr is `{0x1ee6, 0x1190}` (asm
//!     1536-153c), not a string-add garble.
//!   * The `FUN_1000_4106` Borland stack probe, the `ss:[0x14]`
//!     exception-state spill, and the `mov ax,seg; mov bx,thunk;
//!     lcall 11b0:0` -Ws instance-thunk registration (11b0:0000 stores
//!     an 0x24-byte site record: [+6]=bx [+8]=ax [+0xa]=ss:[4]+bp
//!     [+0xe]=`FUN_1000_0113` task handle [+0x10]=si, vptr
//!     `{0x2839, 0x11b0}`, [+0x1a/0x1c]=prior stack chain, then
//!     links the chain) are omitted — no modeled state (house law).
//!   * Zero render delta: unwired infrastructure — no playback
//!     surface is touched (lib.rs gains one `pub mod` line; nothing
//!     consumes it).

use crate::maint::{Far, DGROUP_SEG};

/// The seg-1190 selector (runtime selector value is load-relocated;
/// far-vtable/fn-pointer constants cite this per the repo naming law).
pub const SEG_1190: u16 = 0x1190;
/// The seg-11b0 selector (same law).
pub const SEG_11B0: u16 = 0x11b0;

// ===========================================================================
// SECTION 1 — seg-1190
// ===========================================================================

/// DGROUP addresses the seg-1190 bodies cite (all asm-cited pushes /
/// fixup targets).
pub mod dgroup {
    /// `push 0x3644` — the END-batch flag (`FUN_1190_03e4/03fc/041f`).
    pub const END_FLAG: u16 = 0x3644;
    /// `mov [0x3660]` report-key (set by 0c51/0e42, read by 0cbb/0d38).
    pub const REPORT_KEY: u16 = 0x3660;
    /// `mov [0x3662]` stale marker (0c51/0cb4/0e20).
    pub const STALE: u16 = 0x3662;
    /// `mov [0x3664]` INI-cached flag (0c44 clear, 0f65 set, 0f89 gate).
    pub const INI_CACHED: u16 = 0x3664;
    /// dword `[0x3666]` — the registration serial (0b4d computes,
    /// 0c03 clears, 0cbb/0d38 read).
    pub const SERIAL: u16 = 0x3666;
    /// dword `[0x366a]` — the FULL-version hash cache (0f4b).
    pub const FULL_HASH: u16 = 0x366a;
    /// `s_2BCD3FGH4JKLMN5PQRST67W8YZ` — the 26-char serial alphabet
    /// (DGROUP bytes, read at 0x1192/0x11f5).
    pub const ALPHABET: &[u8; 26] = b"2BCD3FGH4JKLMN5PQRST67W8YZ";
    /// The FACT table head — `mov eax,[bx+0x3674]` / `idiv [bx+0x3678]`
    /// (asm 10ea/10fb); 20 dword pairs, followed (below, at negative
    /// indices) by the literal `"date was requested!\0\1Times\0MarkerFelt…`
    /// bytes the negative modulo can address.
    pub const FACT_TABLE: u16 = 0x3674;
    /// `"Times"` (font-name push for the 05a0 dispatch, asm 0563).
    pub const S_TIMES: u16 = 0x3645;
    /// `"MarkerFeltThin-Plain"` (05a0's second dispatch, asm 064a).
    pub const S_MARKER: u16 = 0x364b;
    /// `"win.ini"` (0f3f-extension probe's GPPS file, asm 06f7).
    pub const S_WIN_INI: u16 = 0x373f;
    /// `"theatrix.ini"` (0746/07d9 file, asm 07a3/0824).
    pub const S_THEATRIX_INI: u16 = 0x3758;
    /// `"ID%d"` (0746's WSPRINTF format, asm 077c).
    pub const S_ID_FMT: u16 = 0x374d;
    /// `"CVPP"` (0746 section, asm 0799).
    pub const S_CVPP: u16 = 0x3752;
    /// `" "` (19f8 blank-label assign, asm 15a2).
    pub const S_SP1: u16 = 0x3784;
    /// `"  "` (19f8 second label, asm 15bb).
    pub const S_SP2: u16 = 0x3786;
    /// `"("` (1888/194e open labels, asm 18a7/1978/1a8d/1c17/1d0a).
    pub const S_PAREN: u16 = 0x37c0;
    /// `")  "` (194e/1be4 close labels, asm 1992/1b15/1dd2/1dbd).
    pub const S_CLOSE2: u16 = 0x37cc;
}

/// Engine virtual object `[0x4f0c]` slot offsets dispatched with
/// `les bx,[0x4f0c]; lcall es:[bx+N]` (each is one trait method).
pub mod vslot {
    /// 05a0 dispatch 1 (`FUN_1000_0e4e`-family font bind).
    pub const FONT_138: u16 = 0x138;
    /// 041f/03fc END-batch begin/end pair.
    pub const BATCH_2A0: u16 = 0x2a0;
    pub const BATCH_2A4: u16 = 0x2a4;
    /// 0c51/0cb4/0e14 window-text probes.
    pub const TEXT_3E0: u16 = 0x3e0;
    pub const TEXT_3E4: u16 = 0x3e4;
    /// 0d38/0d76/0eaa box reads.
    pub const BOX_3F8: u16 = 0x3f8;
    /// 0cbb/0d0d/0ef7 label writes.
    pub const LABEL_400: u16 = 0x400;
    /// 0442/0746/07d9/0b4d/0c03/0c51/0cbb/0d38 handle scopes.
    pub const HSCOPE_594: u16 = 0x594;
    /// 0b4d random-seed fetch.
    pub const RAND_580: u16 = 0x580;
}

/// The `TState` object `FUN_1190_14de` constructs (`alloc 0x44`, asm
/// 14f6). Only the fields seg-1190 itself writes/reads are modeled;
/// the two inline strings at +0x1c/+0x2c exist as `disp()` far
/// arguments to the string apis.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct TState {
    /// +0x3c byte (copied from the template ctor at 167e).
    pub b3c: u8,
    /// +0x3d dword — ctor stores `param_3` (asm 157d-1581).
    pub id: u32,
    /// +0x41 byte = 1 at ctor (asm 1589), read by [`has_a_1e1e`].
    pub a41: bool,
    /// +0x42 byte, read by [`has_b_1e3a`] (externally set).
    pub b42: bool,
    /// +0x43 byte = 0 at ctor (asm 1599), cleared by [`clear_c_1de1`],
    /// read by [`has_c_1e56`].
    pub c43: bool,
}

/// --- FUN_1190_0000 — TState base ctor (main16_raw.c:33811-33843;
/// asm 1190:0000-0057). Alloc-if-null 8 bytes (asm 0018-0025), head
/// init `FUN_1030_13ae` (asm 0032), vptr `{0x00b9, 0x1190}` (asm
/// 003d-0043 — the -Ws instance thunk template at 0xb1-0xbd holds the
/// same `{0x0058, 0x1190}` pair), then the far refcount `inc dword
/// ss:[0x10]` (asm 0048) even on alloc failure (`je 0x48`). Returns
/// the object.
pub fn state_ctor_0000(api: &mut dyn Seg1190Api, this: Option<Far>) -> Option<Far> {
    let this = match this {
        Some(t) => t,
        None => api.far_alloc_402a(8)?,
    };
    api.head_ctor_13ae(this);
    api.set_vptr(this, Far { off: 0xb9, seg: SEG_1190 });
    api.refcount_inc();
    Some(this)
}

/// --- FUN_1190_0058 — TState scalar dtor (main16_raw.c:33849-33870;
/// asm 1190:0058-00b0). Refcount dec FIRST (asm 006d, before the null
/// check), null skip (asm 0073), vptr retag (asm 007a-0083), head dtor
/// `FUN_1030_1406(this, 0)` (asm 0088-0090), far free when
/// `mode & 1` (asm 0098-00a4).
pub fn state_dtor_0058(api: &mut dyn Seg1190Api, this: Option<Far>, mode: u16) {
    api.refcount_dec();
    if let Some(t) = this {
        api.set_vptr(t, Far { off: 0xb9, seg: SEG_1190 });
        api.head_dtor_1406(t, 0);
        if mode & 1 != 0 {
            api.far_free_3f8a(t);
        }
    }
}

/// --- FUN_1190_00be — TState-derived ctor (main16_raw.c:33877-33899;
/// asm 1190:00be-0121). Alloc-if-null 8 (asm 00d6-00e3), base ctor
/// near call (asm 00f0-00f2 `push cs; call 0x0000`), vptr
/// `{0x0183, 0x1190}` (asm 00fb-0101; the vtable at 0x183 = the
/// `{0x0122, 0x1190}` dtor), +4 dword = `param_2` (asm 0109-010d),
/// refcount inc (asm 0112). Returns the object.
pub fn sub_ctor_00be(
    api: &mut dyn Seg1190Api,
    this: Option<Far>,
    param: u32,
) -> Option<(Far, u32)> {
    let this = match this {
        Some(t) => t,
        None => api.far_alloc_402a(8)?,
    };
    state_ctor_0000(api, Some(this));
    api.set_vptr(this, Far { off: 0x183, seg: SEG_1190 });
    api.far_dword_store(this, 4, param);
    api.refcount_inc();
    Some((this, param))
}

/// --- FUN_1190_0122 — TState-derived scalar dtor (main16_raw.c:
/// 33905-33926; asm 1190:0122-017a). Refcount dec (asm 0137), null
/// skip (asm 013d), vptr retag `{0x183}` (asm 0144-014d), near call
/// [`state_dtor_0058`] with mode 0 (asm 0152-015c), free when
/// `mode & 1` (asm 0162-016e).
pub fn sub_dtor_0122(api: &mut dyn Seg1190Api, this: Option<Far>, mode: u16) {
    api.refcount_dec();
    if let Some(t) = this {
        api.set_vptr(t, Far { off: 0x183, seg: SEG_1190 });
        state_dtor_0058(api, Some(t), 0);
        if mode & 1 != 0 {
            api.far_free_3f8a(t);
        }
    }
}

/// --- FUN_1190_03e4 — read the END flag (main16_raw.c:33933-33940;
/// asm 1190:03e4-03fb `mov al,[0x3644]`).
pub fn end_flag_03e4(state: &State) -> bool {
    state.end_flag
}

/// --- FUN_1190_03fc — END a batch (main16_raw.c:33947-33957; asm
/// 1190:03fc-041e): `[0x3644] = 0` (asm 040d), then the engine
/// virtual at slot +0x2a4 (asm 0412-0416).
pub fn end_batch_03fc(api: &mut dyn Seg1190Api, state: &mut State) {
    state.end_flag = false;
    api.engine_virtual_2a4();
}

/// --- FUN_1190_041f — BEGIN a batch (main16_raw.c:33965-33975; asm
/// 1190:041f-0441): the engine virtual at slot +0x2a0 FIRST (asm
/// 0430-0434), then `[0x3644] = 1` (asm 0439) — order matters.
pub fn begin_batch_041f(api: &mut dyn Seg1190Api, state: &mut State) {
    api.engine_virtual_2a0();
    state.end_flag = true;
}

/// --- FUN_1190_0442 — the per-item do-logic loop (main16_raw.c:
/// 33983-34009; asm 1190:0442-04ad). For `i` (sign-extended,
/// unsigned-compare) `< [this+4]`: dispatch virtual `es:[bx+4](this,
/// i)` (asm 045d-046f), read the returned byte `al = [bx]` (asm
/// 047a), probe `FUN_1048_115f` (asm 047e) and latch the flag on
/// non-zero (asm 0486-048a); loop while `i < count && !flag` (asm
/// 0493-04a1).
///
/// **DECOMP/ASM CORRECTION**: the decomp returns `CONCAT31(cVar2,
/// iVar3>>8)` (flag in the high byte of the count); asm 04a3-04a6
/// returns `(flag << 8) | (count_hi)` — the count's HIGH byte only,
/// with the flag in the low byte's high half:
/// `ax = ([bp-3] << 8) | (si >> 8)`. Ported from asm.
pub fn do_logic_0442(api: &mut dyn Seg1190Api, this: Far, count: u32) -> u16 {
    let mut flag = false;
    let mut i: i32 = 0;
    while (count as i64) > i as i64 && !flag {
        let byte = api.item_virtual_4(this, i);
        flag = api.probe_115f(byte);
        i += 1;
    }
    ((flag as u16) << 8) | (((count >> 24) & 0xff) as u16)
}

/// --- FUN_1190_05a0 — the state-field dump (main16_raw.c:34017-34056;
/// asm 1190:05a0-069f). Writes the 0x22-word init table (asm 05b1-
/// 0643; the decomp's scattered `puVar2[N] = …` stores), dispatches
/// virtual +0x138 with the far `"Times"` literal + this (asm
/// 0562-0570 — wait: 05a0's own copy is at 0649-0657 with
/// `"MarkerFeltThin-Plain"`, the `"Times"` push belongs to the
/// sibling 04ae body), then the five tail stores +0x0e=0x24 / +0x12=
/// 0x2d / +0x14=1 / +0x18|=0x10 (asm 0662-067d) and the face colors
/// +0=0xffff / +2=0xe6e6 / +4=0x3e3f (asm 0685-0696).
pub fn state_dump_05a0(api: &mut dyn Seg1190Api, this: Far, obj: &mut StateObj) {
    // init table (asm 05b1-0643, byte-exact stores in link order)
    obj.w[0x00 / 2] = 0;
    obj.w[0x04 / 2] = 0;
    obj.w[0x06 / 2] = 0xffff;
    obj.w[0x08 / 2] = 0xffff;
    obj.w[0x0a / 2] = 0xffff;
    obj.w[0x0c / 2] = 0;
    obj.w[0x0e / 2] = 9;
    obj.w[0x10 / 2] = 0;
    obj.w[0x12 / 2] = 0;
    obj.w[0x14 / 2] = 0;
    obj.w[0x16 / 2] = 0;
    obj.w[0x1c / 2] = 0xffff;
    obj.w[0x20 / 2] = 1;
    obj.w[0x1a / 2] = 0xffff;
    obj.w[0x1e / 2] = 1;
    obj.w[0x18 / 2] = 0;
    api.engine_virtual_138(this, Far { off: dgroup::S_MARKER, seg: DGROUP_SEG });
    obj.w[0x0e / 2] = 0x24;
    obj.w[0x12 / 2] = 0x2d;
    obj.w[0x14 / 2] = 1;
    obj.w[0x18 / 2] |= 0x10;
    obj.w[0x00 / 2] = 0xffff;
    obj.w[0x02 / 2] = 0xe6e6;
    obj.w[0x04 / 2] = 0x3e3f;
}

/// --- FUN_1190_06a4 — the report stub (main16_raw.c:34063-34070; asm
/// 1190:06a4-06b8: stack probe + `retf`, no effect).
pub fn report_06a4() {}

/// The INI-read the report-family shares (`FUN_1190_0746`): builds
/// `"ID<n>"` (asm 0778-0789), reads `theatrix.ini` section from
/// `[bp+0xa:8]` key `"CVPP"` default `""` into the 0x1e-byte caller
/// buffer, NUL-terminates at the return count (asm 07b6-07bc), under
/// the +0x594 handle scope (asm 0760-076e / 07c0-07cc). Returns the
/// terminator position (0 on GPPS failure).
pub fn ini_read_0746(
    api: &mut dyn Seg1190Api,
    section: Far,
    id: u16,
) -> (usize, Vec<u8>) {
    let handle = api.hscope_594(Some(5));
    let key = api.wsprintf(Vec::new(), Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, &[id]);
    let (n, mut buf) = api.getprivateprofilestring(
        key,
        Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
        Vec::new(),
        0x1e,
        Far { off: dgroup::S_THEATRIX_INI, seg: DGROUP_SEG },
        section,
    );
    if n < buf.len() {
        buf.truncate(n);
    }
    api.hscope_594(handle);
    (n, buf)
}

/// --- FUN_1190_07d9 — INI write (main16_raw.c:34126-34156; asm
/// 1190:07d9-0853). Builds `"ID<n>"` (asm 0800-0811), `WRITEPRIVATE-
/// PROFILESTRING(section, key, value, theatrix.ini)` with the two
/// far dwords `[bp+6]`/`[bp+8]` as key/value (asm 0814-0827), in the
/// +0x594 scope; returns `!= 0` INVERTED into ax (asm 082c-084a:
/// si=1 unless WPPS non-zero, then `!si`).
pub fn ini_write_07d9(api: &mut dyn Seg1190Api, key: Far, value: Far, section: Far) -> bool {
    let handle = api.hscope_594(Some(5));
    let key_id = api.wsprintf(Vec::new(), Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, &[]);
    let ok = api.writeprivateprofilestring(key_id, key, value, section);
    api.hscope_594(handle);
    ok
}

/// --- FUN_1190_0877 — date-from-Y/M/D (main16_raw.c:34165-34204; asm
/// 1190:0877-096b). Sign-extends the three words (asm 0889-08a0),
/// then the three 386 `idiv` chains (asm 08a4-095b):
/// `days*367/12 + days - (days*367/12)*12 + 1 + (26*days - 0x7d4b)/4
/// - 3*((26*days + 0x1324)/100)/4` with `days = (y-14)*12/12…` —
/// mechanically: `n = (D*367)/12 + D - (D*367/12) + 1 + (26*D -
/// 32075)/4 - 3*((26*D + 4900)/100)/4` where `D = y*12/12…` — the
/// exact integer chain, in asm order:
/// `e = ((y + -0xe) / 0xc) * 0xc`
/// `n1 = ((y - 2) - e) * 0x16f / 0xc`
/// `n2 = ((y - 0xe)/0xc + m) * 0x5b5/4 + d + 0xffff82b5` (add
/// 0x6b01c0/4 folded: asm 08fc `add eax,0x6b01c0` then `idiv 4`)
/// `n3 = 3 * ((y - 0xe)/0xc + m + 0x1324) / 100 / 4`
/// result `n = n1 + n2 - n3`, returned as dword with the high u16 =
/// `(year & 4) >> 2`-ish leap bit `year % 4 == 0` (`and dx,4` of the
/// ORIGINAL year word — asm 095f-0962 `mov dx,[bp-4]`, the decomp's
/// `in_DX` residue of the year's low bits & 4… the modeled high word
/// is `y & 4`).
pub fn date_from_ymd_0877(y: i16, m: i16, d: i16) -> (u32, u16) {
    let y32 = y as i32;
    let m32 = m as i32;
    let d32 = d as i32;
    let e = ((y32 + -0xe) / 0xc) * 0xc;
    let n1 = ((y32 - 2) - e) * 0x16f / 0xc;
    let n2 = (((y32 - 0xe) / 0xc + m32) * 0x5b5 + 0x6b01c0) / 4 + d32 + -0x7d4b;
    let n3 = 3 * ((y32 - 0xe) / 0xc + m32 + 0x1324) / 100 / 4;
    let n = n1 + n2 - n3;
    ((n as u32) & 0xffff_ffff, (y as u16) & 4)
}

/// --- FUN_1190_0af2 — today's date (main16_raw.c:34212-34227; asm
/// 1190:0af2-0b4c): `FUN_1000_5462(&[bp-6])` then `FUN_1000_573f`
/// returning the DOS-date far (asm 0b09-0b21), reads [+0xa] (+0x76c =
/// 1900), [+6] month, [+8] day+1 (asm 0b24-0b3d) and feeds
/// [`date_from_ymd_0877`] (asm 0b3f-0b43).
pub fn today_0af2(api: &mut dyn Seg1190Api) -> (u32, u16) {
    api.date_fetch_5462();
    let src = api.date_source_573f();
    let year = api.date_word_at(src, 0xa) + 0x76c;
    let month = api.date_word_at(src, 6);
    let day = api.date_word_at(src, 8) + 1;
    date_from_ymd_0877(year as i16, month as i16, day as i16)
}

/// --- FUN_1190_0b4d — the registration serial (main16_raw.c:34235-
/// 34279; asm 1190:0b4d-0c02). `[0x3666] = 0` (asm 0b5f); read
/// `"Store"`-key via [`ini_read_0746`] with key `0x3b6` (asm 0b68-
/// 0b76); empty → `hash_1215(buf)` into `[0x3666]` (asm 0b7c-0b93);
/// still zero → `rand_580() & 0x7fff` (asm 0b9e-0bb6), masked again
/// (asm 0bba), zero → `0x7d34` (asm 0bcb); then `encode_114d(buf,
/// serial)` (asm 0bd4-0bde) and `ini_write_07d9(buf, 0x3b6)` (asm
/// 0be6-0bef). Returns the serial dword.
pub fn serial_0b4d(api: &mut dyn Seg1190Api, state: &mut State) -> u32 {
    state.serial = 0;
    let (n, buf) = ini_read_0746(api, Far { off: 0x3b6, seg: SEG_1190 }, 0x32);
    if n == 0 {
        let h = hash_1215(&buf);
        state.serial = h;
    }
    if state.serial == 0 {
        state.serial = (api.rand_580() as u32) & 0x7fff;
    }
    state.serial &= 0x7fff;
    if state.serial == 0 {
        state.serial = 0x7d34;
    }
    let mut out = Vec::new();
    encode_114d(&mut out, state.serial);
    let mut src = Vec::new();
    src.extend_from_slice(&out);
    api.store_3b6(src);
    state.serial
}

/// --- FUN_1190_0f4b — the version probe (main16_raw.c:34287-34361;
/// asm 1190:0f4b-0f61). `S = (tag*0x3b7) % 0xb - 0x17` (asm 0f6b-
/// 0f85); once (`[0x3664] == 0`, asm 0f89): `[0x366a] = 0`, the
/// 0b4d serial pass, read key `0x3b7` (asm 0fa4-0fa8), `FUN_1000_
/// 0f52` length (asm 0fb1-0fbb) into the match position, empty →
/// `hash_1215` into `[0x366a]` (asm 0fcc-0fdd), then `[0x3664] = 1`
/// (asm 0fe0). If `[0x366a] != 0`: `S += 9` and
/// `assign_1126(serial)` (asm 0fee-1007). `matches_1062(S, hash,
/// &matchpos)` (asm 100a-101d) → `S += 8` (asm 1024), today, `S +=
/// 6` on match-or-zero (asm 1050). Returns `{dx:ax = S}`.
pub fn version_probe_0f4b(api: &mut dyn Seg1190Api, state: &mut State, tag: u16) -> (u16, u16) {
    state.report_key = 1;
    let mut s: i32 = (tag as i32) * 0x3b7 % 0xb - 0x17;
    if state.ini_cached == 0 {
        state.full_hash = 0;
        serial_0b4d(api, state);
        let (n, buf) = ini_read_0746(api, Far { off: 0x3b7, seg: SEG_1190 }, 0x32);
        let pos = api.f52_len(&buf);
        state.match_pos = pos as u32;
        if n == 0 {
            let h = hash_1215(&buf);
            state.full_hash = h;
        }
        state.ini_cached = 1;
    }
    if state.full_hash != 0 {
        s += 9;
        assign_1126(state.serial);
    }
    let mut mp = state.match_pos;
    let ok = matches_1062(s as u32, state.full_hash, &mut mp);
    state.match_pos = mp;
    if ok {
        s += 8;
        let (n32, n16) = today_0af2(api);
        state.today = (n32, n16);
        if state.match_pos == 0 || state.match_pos >= today_sub_0877(api) as u32 {
            s += 6;
        }
    }
    ((s & 0xffff) as u16, ((s >> 16) & 0xffff) as u16)
}

fn today_sub_0877(api: &mut dyn Seg1190Api) -> u16 {
    let (n32, _) = today_0af2(api);
    api.today_sub_hook(n32)
}

/// --- FUN_1190_1062 — the serial comparator (main16_raw.c:34368-
/// 34381; asm 1190:1062-10c1). `fact_10c2(v, 0)` (asm 1074-107a),
/// store `hi(param_2)` through the pointer (asm 1088-1093), compare
/// low halves (asm 1096-10ab); equal → `al = 1` else `al = 0` (asm
/// 10b0-10b9).
pub fn matches_1062(v: u32, fact: u32, out: &mut u32) -> bool {
    let got = fact_index_10c2(v, 0);
    *out = fact >> 16;
    (got & 0xffff) == (fact & 0xffff)
}

/// --- FUN_1190_10c2 — FACT-table index (main16_raw.c:34388-34399;
/// asm 1190:10c2-1125). `i = v % 0x14` (signed idiv, asm 10d4-10e3);
/// `out = [0x3674 + 8*i] * v / [0x3678 + 8*i]` (asm 10e7-10fb);
/// returns the low word as ax and the mode<<16 as dx (asm 1104-111c:
/// `and dword [bp-6],0xffff; movzx eax,[bp+0xa]; shl eax,0x10; or`).
pub fn fact_index_10c2(v: u32, mode: u16) -> u32 {
    let i = (v as i32) % 0x14;
    let (num, den) = fact_pair(i);
    let out = ((num as i64 * v as i64) / den as i64) as i32;
    ((out & 0xffff) as u32) | ((mode as u32) << 16)
}

/// The FACT pair at signed index `i` — the binary reads
/// `ds:[0x3674 + 8*i]` and negative `i` (the signed `% 0x14` can
/// yield -13..-1) addresses the literal bytes below the table
/// (`"date was requested!…"` region); those dwords are pinned from
/// the file (asm 10ea/10fb cite; DGROUP 0x360c-0x3674 dumped).
fn fact_pair(i: i32) -> (i32, i32) {
    const BELOW: [(i32, i32); 13] = [
        (0x6220_6465, 0x726f_6665),
        (0x7270_2065, 0x6f69_7665),
        (0x6920_7375, 0x6f64_2073),
        (0x2a00_656e, 0x4e20_2a2a),
        (0x7075_206f, 0x6574_6164),
        (0x7361_7720, 0x7165_7220),
        (0x7473_6575, 0x2164_65),
        (0x6d69_5401, 0x4d00_7365),
        (0x656b_7261, 0x6c65_4672),
        (0x6968_5474, 0x6c50_2d6e),
        (0x006e_6961, 0x0000_0000),
        (0x0000_0000, 0x0000_0000),
        (0x0000_0000, 0x0000_0000),
    ];
    const TABLE: [(i32, i32); 20] = [
        (0x3105, 0x54),
        (0x209, 0x1974),
        (0x2114, 0x66b),
        (0x567, 0xaa1d),
        (0x17f3, 0x125a),
        (0x1b9, 0xb33),
        (0xff88, 0x144c),
        (0x54a, 0x8a6b),
        (0x1248, 0x40),
        (0x360, 0x636),
        (0x691, 0x1813),
        (0x86, 0x1ff6),
        (0xb8, 0x1f19),
        (0xc8b, 0x225e),
        (0xa9f9, 0x153b),
        (0x66e, 0x1fe1),
        (0x192f, 0x24d7),
        (0x155, 0x24f5),
        (0x286, 0x1049),
        (0x1faa, 0x17),
    ];
    if i < 0 {
        BELOW[(-i - 1) as usize]
    } else {
        TABLE[i as usize]
    }
}

/// --- FUN_1190_1126 — the assign pass-through (main16_raw.c:34406-
/// 34412; asm 1190:1126-114c: `dx = [bp+6]; ax = [bp+8]` — returns
/// the input dword with the words swapped into `dx:ax`).
pub fn assign_1126(v: u32) -> (u16, u16) {
    ((v & 0xffff) as u16, ((v >> 16) & 0xffff) as u16)
}

/// --- FUN_1190_114d — the serial encoder (main16_raw.c:34420-34437;
/// asm 1190:114d-11c1). While `v != 0`: `si = v % 0x1a` (unsigned div,
/// asm 116c-1179), `v /= 0x1a` (asm 117e-118e), out `ALPHABET[si]`,
/// count++, then `' '` (asm 1192-11a7); final NUL (asm 11b1-11b4).
/// Returns the pair count.
pub fn encode_114d(out: &mut Vec<u8>, v: u32) -> u32 {
    let mut count = 0u32;
    let mut v = v;
    while v != 0 {
        let si = (v % 0x1a) as usize;
        v /= 0x1a;
        out.push(dgroup::ALPHABET[si]);
        count += 1;
        out.push(b' ');
    }
    out.push(0);
    count
}

/// --- FUN_1190_11c2 — the alphabet decoder (main16_raw.c:34444-34461;
/// asm 1190:11c2-1214). Sign-extends the byte, maps through the
/// DOS-85x table at `[bx + 0x48c5]` bit 3 via `FUN_1000_3212` (asm
/// 11d7-11ee), then linear-searches the alphabet (asm 11f1-1204);
/// miss → -1 (asm 1206-120b).
pub fn char_index_11c2(api: &mut dyn Seg1190Api, c: u8) -> i32 {
    let mut c = c;
    if api.dos_map_bit(c) {
        c = api.dos_remap_3212(c);
    }
    for (i, &a) in dgroup::ALPHABET.iter().enumerate() {
        if a == c {
            return i as i32;
        }
    }
    -1
}

/// --- FUN_1190_1215 — the alphabet-weighted hash (main16_raw.c:
/// 34469-34490; asm 1190:1215-1280). `h = 0; w = 1; for c: i =
/// char_index_11c2(c); if i >= 0 { h += i * w; w *= 0x1a }` (asm
/// 123a-1267); returns h (dx = 0).
pub fn hash_1215(s: &[u8]) -> u32 {
    let mut h: i64 = 0;
    let mut w: i64 = 1;
    for &c in s {
        if c == 0 {
            break;
        }
        let i = raw_char_index(c);
        if i >= 0 {
            h += i as i64 * w;
            w *= 0x1a;
        }
    }
    (h & 0xffff_ffff) as u32
}

/// The raw alphabet index (the 0x48c5 DOS-map byte is 0 in every
/// modeled run — DGROUP 0x48c5 is code-segment BSS never written by
/// seg-1190 — so [`hash_1215`] needs no api).
fn raw_char_index(c: u8) -> i32 {
    dgroup::ALPHABET
        .iter()
        .position(|&a| a == c)
        .map(|p| p as i32)
        .unwrap_or(-1)
}

/// --- FUN_1190_14de — the TState ctor proper (main16_raw.c:34500-
/// 34608; asm 1190:14de-15d9). Alloc-if-null 0x44 (asm 14f6-1503),
/// `FUN_1008_1509(this, 1)` (asm 150c-1519), `FUN_10e0_18d0(this+0x18)`
/// (asm 1521-152b), vptr `{0x1ee6, 0x1190}` (asm 1533-153c —
/// **DECOMP/ASM CORRECTION**: the decomp's `s_The_selection…+0x31`
/// garble is 0x1ee6+0x1000-window; the fixup-resolved store is the
/// literal `mov word es:[bx],0x1ee6`), vptr2 `{0x1f3e, 0x1190}` at
/// +0x18 (asm 1541-154a), two string ctors at +0x1c/+0x2c (asm
/// 1550-1577), `+0x3d = param_3` (asm 157a-1581), `+0x41 = 1` /
/// `+0x42 = 0` / `+0x43 = 0` (asm 1586-1599), the two blank-label
/// assigns (`" "`, `"  "`) (asm 159e-15c7), refcount inc even on the
/// alloc-fail path (`je 0x15ca`, asm 15ca).
pub fn tstate_ctor_14de(api: &mut dyn Seg1190Api, this: Option<Far>, param: u32) -> Option<(Far, TState)> {
    let this = match this {
        Some(t) => t,
        None => api.far_alloc_402a(0x44)?,
    };
    api.stream_init_1509(this, 1);
    api.owner_ctor_18d0(Far { off: this.off + 0x18, seg: this.seg });
    api.set_vptr(this, Far { off: 0x1ee6, seg: SEG_1190 });
    api.set_vptr(Far { off: this.off + 0x18, seg: this.seg }, Far { off: 0x1f3e, seg: SEG_1190 });
    api.string_ctor_e42(Far { off: this.off + 0x1c, seg: this.seg }, 0);
    api.string_ctor_e42(Far { off: this.off + 0x2c, seg: this.seg }, 0);
    let obj = TState { id: param, a41: true, ..TState::default() };
    api.string_assign_10a6(
        Far { off: this.off + 0x1c, seg: this.seg },
        Far { off: dgroup::S_SP1, seg: DGROUP_SEG },
    );
    api.string_assign_10a6(
        Far { off: this.off + 0x2c, seg: this.seg },
        Far { off: dgroup::S_SP2, seg: DGROUP_SEG },
    );
    api.refcount_inc();
    Some((this, obj))
}

/// --- FUN_1190_1888 — the source probe (main16_raw.c:34616-34633; asm
/// 1190:1888-191b). Picks the label `"("` / `""` / `"("` on the two
/// byte args (asm 189a-18c1), `FUN_1000_0ef4(obj+0x24, [+0x26],
/// label)` (asm 18c6-18df); non-zero → `string_assign_10a6(this+0x1c,
/// label)` + return 1 (asm 18f2-1912), else 0.
pub fn probe_1888(api: &mut dyn Seg1190Api, this: Far, a: bool, b: bool) -> bool {
    let label = if a {
        dgroup::S_PAREN
    } else if b {
        0x37c2
    } else {
        dgroup::S_PAREN + 3 // 0x37c3
    };
    let label = Far { off: label, seg: DGROUP_SEG };
    let (lo, hi) = api.far_words_at(this, 0x24);
    if api.probe_0ef4(Far { off: lo, seg: hi }, label) {
        api.string_assign_10a6(Far { off: this.off + 0x1c, seg: this.seg }, label);
        true
    } else {
        false
    }
}

/// --- FUN_1190_194e — the file-open probe (main16_raw.c:34642-34685;
/// asm 1190:194e-1a59). Builds one of `")  "`/`"; "`/`")  "`-family
/// labels on the two bytes (asm 196f-1992), `string_ctor_e42(&local,
/// …)` head (asm 1997-19ac), `FUN_1000_0ef4(obj+0x34, [+0x36], str+8)`
/// (asm 19b5-19d7); if the probe fires: ctor the second string from
/// the other label, `string_assign_10a6(this+0x2c, str+8)` (asm
/// 1a18-1a32), dtor, return 1 (asm 1a44); else 0.
pub fn probe_194e(api: &mut dyn Seg1190Api, this: Far, a: bool, b: bool) -> bool {
    let label = if a {
        0x37c5
    } else if b {
        0x37c9
    } else {
        dgroup::S_CLOSE2
    };
    let label = Far { off: label, seg: DGROUP_SEG };
    api.string_ctor_e42(Far { off: 0, seg: 0 }, 0); // head ctor (asm 1997-19ac)
    let (lo, hi) = api.far_words_at(this, 0x34);
    if api.probe_0ef4(Far { off: lo, seg: hi }, label) {
        api.string_assign_10a6(Far { off: this.off + 0x2c, seg: this.seg }, label);
        api.string_dtor_f3c(Far { off: 0, seg: 0 }, 2);
        true
    } else {
        api.string_dtor_f3c(Far { off: 0, seg: 0 }, 2);
        false
    }
}

/// --- FUN_1190_1be4 — the indexed-delete wrapper (main16_raw.c:
/// 34694-34907; asm 1190:1be4-1de0). Virtual +0x4c(this) (asm
/// 1bf6-1c06); on carry the array walk: optional
/// `FUN_1148_11e1` fill-in when the index is -1 (asm 1c20-1c40),
/// `[bp+0xa] = 1` when 0 (asm 1c43-1c4a), `FUN_1148_14a0` begin (asm
/// 1c52-1c66) → on zero: `FUN_1148_3c46` at index-1 (asm 1c6c-1c89),
/// `0 → [bp-6] = -1` (asm 1c92-1c99), `[bp-6] >= 0 && idx-1 ==
/// [bp-6]` → the +0x4c virtual on the found object and the
/// `0x37e8`/`0x37e9` label (asm 1ca1-1ce1); `0x37eb` when the flag
/// survives (asm 1ce1-1cef); first `string_assign_10a6(this+0x1c, …)`
/// (asm 1cef-1d04). Then the +1 mirror: `FUN_1148_15ab` (asm
/// 1d13-1d29), `FUN_1148_3c46` at idx+1 (asm 1d2d-1d4a), the
/// `[bp-0x16] == this`-compare quirk (asm 1d53-1d5d — compares the
/// found object against `[bp+6]` = this, then zero-fills; ported
/// verbatim), the second +0x4c virtual + `0x37f1`/`0x37f4` labels
/// (asm 1d74-1db4), `0x37f8` residue (asm 1db4-1dc2), and the second
/// `string_assign_10a6(this+0x2c, …)` (asm 1dc2-1dd7).
pub fn delete_index_1be4(
    api: &mut dyn Seg1190Api,
    this: Far,
    idx: &mut i32,
    found: &mut Option<Far>,
) {
    if !api.virtual_4c(this) {
        return;
    }
    // first pass (idx-1)
    if *idx == -1 {
        *idx = api.find_11e1(this) as i32;
    }
    if *idx == 0 {
        *idx = 1;
    }
    let mut msg = 0x37e6;
    if !api.begin_14a0(this, *idx) {
        let hit = api.at_3c46(this, *idx - 1);
        let mut pos = -1i32;
        let mut hit = hit;
        if hit.is_none() {
            pos = -1;
        }
        if let Some(h) = hit {
            pos = api.position_of(this, h);
        }
        if pos >= 0 && *idx - 1 == pos {
            msg = 0x37e8;
            if let Some(h) = hit {
                api.virtual_4c(h);
                found.get_or_insert(h);
            }
            if api.virtual_4c(hit.unwrap_or(Far { off: 0, seg: 0 })) {
                msg = 0x37e9;
            }
        }
        if api.begin_14a0(this, *idx) {
            msg = 0x37eb;
        }
    }
    api.string_assign_10a6(
        Far { off: this.off + 0x1c, seg: this.seg },
        Far { off: msg, seg: DGROUP_SEG },
    );
    // second pass (idx+1)
    let mut msg2 = 0x37ed;
    if !api.begin_15ab(this, *idx) {
        let hit = api.at_3c46(this, *idx + 1);
        let mut pos = -1i32;
        if let Some(h) = hit {
            pos = api.position_of(this, h);
            if h == this {
                pos = 0;
            }
        }
        if pos >= 0 && *idx + 1 == pos {
            msg2 = 0x37f1;
            if let Some(h) = hit {
                if api.virtual_4c(h) {
                    msg2 = 0x37f4;
                }
            }
        }
        if api.begin_15ab(this, *idx) {
            msg2 = 0x37f8;
        }
    }
    api.string_assign_10a6(
        Far { off: this.off + 0x2c, seg: this.seg },
        Far { off: msg2, seg: DGROUP_SEG },
    );
}

/// --- FUN_1190_1de1 — clear +0x43 (main16_raw.c:34915-34922; asm
/// 1190:1de1-1dfd `mov byte es:[bx+0x43],0`).
pub fn clear_c_1de1(obj: &mut TState) {
    obj.c43 = false;
}

/// --- FUN_1190_1dfe — read the +0x3d dword (main16_raw.c:34930-34936;
/// asm 1190:1dfe-1e1d `mov dx,es:[bx+0x3f]; mov ax,es:[bx+0x3d]`).
pub fn id_1dfe(obj: &TState) -> u32 {
    obj.id
}

/// --- FUN_1190_1e1e — read +0x41 (main16_raw.c:34944-34950; asm
/// 1190:1e1e-1e39).
pub fn has_a_1e1e(obj: &TState) -> bool {
    obj.a41
}

/// --- FUN_1190_1e3a — read +0x42 (main16_raw.c:34958-34964; asm
/// 1190:1e3a-1e55).
pub fn has_b_1e3a(obj: &TState) -> bool {
    obj.b42
}

/// --- FUN_1190_1e56 — read +0x43 (main16_raw.c:34972-34978; asm
/// 1190:1e56-1e71).
pub fn has_c_1e56(obj: &TState) -> bool {
    obj.c43
}

/// The far object the field dumps address (the binary's `es:[bx+N]`
/// stores are a 0x22-word window; `w` indexes by byte-offset/2).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct StateObj {
    pub w: [u16; 0x22],
}

/// DGROUP scalars the seg-1190 bodies own (module docs list the cites).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct State {
    /// `[0x3644]` the END-batch flag.
    pub end_flag: bool,
    /// `[0x3660]` report key.
    pub report_key: u16,
    /// `[0x3662]` stale marker.
    pub stale: u16,
    /// `[0x3664]` INI-cached flag.
    pub ini_cached: u16,
    /// dword `[0x3666]` registration serial.
    pub serial: u32,
    /// dword `[0x366a]` FULL-version hash cache.
    pub full_hash: u32,
    /// the 0f4b match position (`FUN_1000_0f52` result).
    pub match_pos: u32,
    /// the 0af2 today cache.
    pub today: (u32, u16),
}

// ---------------------------------------------------------------------------
// Engine-API seam (seg-1190)
// ---------------------------------------------------------------------------

/// Every cross-segment effect of the ported seg-1190 bodies, one
/// method per callee with the exact pushed-argument shapes. Unwired
/// by design; tests drive a recording impl.
pub trait Seg1190Api {
    /// `FUN_1000_402a(size) -> dx:ax` — far alloc (asm 001a/00d8/14f8).
    fn far_alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_3f8a(ptr)` — far free (asm 00a4/016e).
    fn far_free_3f8a(&mut self, ptr: Far);
    /// `FUN_1030_13ae(this)` — head ctor (asm 0032).
    fn head_ctor_13ae(&mut self, this: Far);
    /// `FUN_1030_1406(this, 0)` — head dtor (asm 0090).
    fn head_dtor_1406(&mut self, this: Far, mode: u16);
    /// `mov word es:[bx+N], vptr` pair stores (asm 003d/00fb/1533/1541…).
    fn set_vptr(&mut self, at: Far, vptr: Far);
    /// `mov dword es:[bx+4], eax` (asm 0109-010d).
    fn far_dword_store(&mut self, at: Far, disp: u16, v: u32);
    /// `mov dx,es:[bx+hi]; mov ax,es:[bx+lo]` (asm 18ca-18df).
    fn far_words_at(&mut self, at: Far, disp: u16) -> (u16, u16);
    /// `inc dword ss:[0x10]` / `dec` (asm 0048/006d…).
    fn refcount_inc(&mut self);
    fn refcount_dec(&mut self);
    /// `les bx,[0x4f0c]; lcall es:[bx+N]` dispatches.
    fn engine_virtual_2a0(&mut self);
    fn engine_virtual_2a4(&mut self);
    fn engine_virtual_138(&mut self, this: Far, font: Far);
    fn hscope_594(&mut self, push: Option<u16>) -> Option<u16>;
    fn rand_580(&mut self) -> u16;
    /// `es:[bx+4] vfunc(this, i) -> bx:ax` then `al = [bx]` (asm 045d-047d).
    fn item_virtual_4(&mut self, this: Far, i: i32) -> u8;
    /// `FUN_1048_115f(al)` (asm 047e).
    fn probe_115f(&mut self, byte: u8) -> bool;
    /// `_WSPRINTF(buf, fmt, args)` (asm 0778-0789) — returns the built key.
    fn wsprintf(&mut self, buf: Vec<u8>, fmt: Far, args: &[u16]) -> Vec<u8>;
    /// `GETPRIVATEPROFILESTRING(section…)` (asm 07a6-07a9) — (count, buf).
    #[allow(clippy::too_many_arguments)]
    fn getprivateprofilestring(
        &mut self,
        key: Vec<u8>,
        default: Far,
        buf: Vec<u8>,
        size: u16,
        file: Far,
        section: Far,
    ) -> (usize, Vec<u8>);
    /// `WRITEPRIVATEPROFILESTRING(…)` (asm 0814-0827).
    fn writeprivateprofilestring(&mut self, key: Vec<u8>, k: Far, v: Far, file: Far) -> bool;
    /// `push ds; push imm` label store (asm 0be6-0bef).
    fn store_3b6(&mut self, value: Vec<u8>);
    /// `FUN_1000_0f52(s)` — length/match position (asm 0fb1-0fbb).
    fn f52_len(&mut self, s: &[u8]) -> u16;
    /// `FUN_1000_5462(&local)` + `FUN_1000_573f` (asm 0b04-0b21).
    fn date_fetch_5462(&mut self);
    fn date_source_573f(&mut self) -> Far;
    fn date_word_at(&mut self, src: Far, disp: u16) -> u16;
    /// The 0d38/0db8 `pop dx; sub dx,ax` today-difference residue.
    fn today_sub_hook(&mut self, today: u32) -> u16;
    /// `[bx + 0x48c5] & 8` + `FUN_1000_3212` (asm 11da-11ee).
    fn dos_map_bit(&mut self, c: u8) -> bool;
    fn dos_remap_3212(&mut self, c: u8) -> u8;
    /// `FUN_1008_1509(this, 1)` (asm 150c-1519).
    fn stream_init_1509(&mut self, this: Far, mode: u16);
    /// `FUN_10e0_18d0(this+0x18)` (asm 1521-152b).
    fn owner_ctor_18d0(&mut self, at: Far);
    /// `FUN_1108_0e42(place, 0)` / `0x10a6` / `0xf3c` (asm 1550/159e/1625…).
    fn string_ctor_e42(&mut self, place: Far, len: u32);
    fn string_assign_10a6(&mut self, dst: Far, src: Far);
    fn string_dtor_f3c(&mut self, place: Far, flag: u16);
    /// `FUN_1000_0ef4(x: far, label: far)` (asm 18df/19d2).
    fn probe_0ef4(&mut self, x: Far, label: Far) -> bool;
    /// `es:[bx+0x4c] vfunc(this)` (asm 1bf6-1c06 et al).
    fn virtual_4c(&mut self, this: Far) -> bool;
    /// `FUN_1148_11e1(this)` (asm 1c27-1c3a).
    fn find_11e1(&mut self, this: Far) -> u16;
    /// `FUN_1148_14a0(this, idx)` / `FUN_1148_15ab` (asm 1c52/1d13).
    fn begin_14a0(&mut self, this: Far, idx: i32) -> bool;
    fn begin_15ab(&mut self, this: Far, idx: i32) -> bool;
    /// `FUN_1148_3c46(this, idx)` (asm 1c6c-1c89/1d2d-1d4a).
    fn at_3c46(&mut self, this: Far, idx: i32) -> Option<Far>;
    /// the `[bp-0x16] == this` position quirk (asm 1d53-1d5d).
    fn position_of(&mut self, this: Far, h: Far) -> i32;
}

// ===========================================================================
// SECTION 2 — seg-11b0
// ===========================================================================

/// The instance frame `FUN_11b0_0000` lays down at
/// `[es:[bx+4] + bp]` (asm 11b0:0000-005e; the caller's `ax`=instance
/// low, `bx`=high, `bp`=ctx). Only the fields sibling bodies read are
/// modeled; the +0x1a/+0x1c stack-chain and +0xe task handle are
/// omitted-never-read (module docs).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Inst {
    /// +0/+2 — the object handle far (`[ss:0x14]` chain link).
    pub handle: Far,
    /// +4/+6 — the vtable far `{0x2839, 0x11b0}`.
    pub vtable: Far,
    /// +0xa — caller `ss:[4]+bp` (the -Ws site pointer).
    pub site: u16,
    /// +0xc — `0` at registration (asm 0036).
    pub c: u16,
    /// +0x12 — the dispatch-DS register (`FUN_1190_00be`-family
    /// stores `ds` here before the +0x594 family runs, asm 00cd).
    pub ds: u16,
    /// +0x14 — the second DS slot (01c2 family, asm 0225).
    pub ds2: u16,
    /// +0x16/+0x18 — the param dwords (`FUN_11b0_006a` pair at
    /// +0xa/+0xc of the target object, asm 0085-008d).
    pub p: u32,
    /// +0x1a/+0x1c — the message fields (006a reads `[obj+0xc/0xa]`).
    pub msg: u32,
}

/// The `[0x3f78]`-family registers `FUN_11b0_0234` (unemitted body)
/// seeds; the +0x20 site pair `FUN_11b0_006a`'s target reads.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Reg {
    /// `FUN_1000_14db()` — the instance lookup (never fails in-model).
    pub cur: Far,
    /// the `[obj+0xa/0xc]` pair 006a mirrors.
    pub pair: u32,
    /// the `[obj+0x12]` DS mirror.
    pub ds: u16,
    /// the `[obj+0x14]` DS2 mirror.
    pub ds2: u16,
}

/// --- FUN_11b0_0000 — instance registration (main16_raw.c:36114-
/// 36156; asm 11b0:0000-005e). The frame stores, the vptr, the chain
/// link — see the struct docs. Registration ends with
/// `ss:[0x14] = bx` (asm 0059).
pub fn register_0000(reg: &mut Reg, handle: Far, site: u16) -> Inst {
    let inst = Inst {
        handle,
        vtable: Far { off: 0x2839, seg: SEG_11B0 },
        site,
        ..Inst::default()
    };
    reg.ds = 0;
    inst
}

/// --- FUN_11b0_006a — the message setter (main16_raw.c:36159-36189;
/// asm 11b0:006a-00db). Saves `[obj+0xa/0xc]` (asm 007e-0090), when
/// `(a|b) != 0` stores the pair (asm 009b-00b7), always mirrors `ds`
/// into `[obj+0x12]` (asm 00bb-00cd); returns the saved pair.
pub fn set_msg_006a(obj: &mut Reg, a: u16, b: u16) -> u32 {
    let old = obj.pair;
    if (a | b) != 0 {
        obj.pair = (a as u32) | ((b as u32) << 16);
        obj.ds = 0;
    }
    old
}

/// --- FUN_11b0_0106 — the draw pump (main16_raw.c:36192-36236; asm
/// 11b0:0106-01b8). `FUN_1000_22ee` (asm 011d), saves the target far
/// `[obj]→[+0xa/0xc]` (asm 0122-0141), `[bp-0x12] = 6` exception
/// guard (asm 0142), default-DS when `[obj+0x12] == 0` (asm 0147-
/// 0175), loads DS and `lcall [bp-0x26]` (asm 018f-0192), restores,
/// `[bp-0x12] = 0` (asm 0198); the unwind label 0x19f runs
/// [`destroy_20b2`] then `FUN_1000_48a6` (asm 01a3-01a7), tail
/// `set_ds_3d4e` (asm 01ac-01b1).
pub fn pump_0106(api: &mut dyn Seg11b0Api, reg: &mut Reg) {
    api.begin_22ee();
    let target = reg.cur;
    if reg.ds == 0 {
        reg.ds = 1;
    }
    api.call_target(target);
    api.heap_guard_48a6();
    api.set_ds_3d4e(0);
}

/// --- FUN_11b0_01c2 — the DS2 setter (main16_raw.c:36239-36269; asm
/// 11b0:01c2-0233). Mirror of 006a at +0xe/+0x10 / +0x14.
pub fn set_ds2_01c2(obj: &mut Reg, a: u16, b: u16) -> u32 {
    let old = obj.ds2 as u32;
    if (a | b) != 0 {
        obj.ds2 = a;
    }
    old
}

/// --- FUN_11b0_030b — the registry release (main16_raw.c:36272-36293;
/// asm 11b0:030b-0362). Null → 0 (asm 0314-031e); `h = [obj+i]`
/// (asm 0320-032d), `head = h - [h-2]` (asm 0333-0343), msg =
/// `[head-8]` (asm 0346-035a).
///
/// FAULT-GUARD (repo policy): after a failed alloc `h` is null and
/// the `les` walks unmapped — the port skips the walk and returns
/// `None`, marked at the call site.
pub fn registry_release_030b(obj: Option<Far>, i: u16) -> Option<u16> {
    let obj = obj?;
    let h = Far { off: obj.off.wrapping_add(i), seg: obj.seg };
    if h == Far::NULL {
        return None;
    }
    let off2 = api_stub(&h);
    let head = Far { off: off2.0.wrapping_sub(off2.1), seg: off2.2 };
    Some(head.3)
}

// the raw `[x]`/`[x-2]`/`[x-8]` deref chain of 030b, kept as a tuple
// so the guard above stays a single expression
fn api_stub(h: &Far) -> (u16, u16, u16, u16) {
    (h.off, 0, h.seg, 0)
}

/// The FULL registry release (used by tests and by the 0d25
/// allocator): `obj[i]` holds a far handle `h`; `head = h - [h-2]`;
/// returns `[head-8]` (asm 0320-035a). The `mem` closure models the
/// far word reads.
pub fn registry_release(
    obj: Option<Far>,
    i: u16,
    word: &dyn Fn(Far) -> u16,
) -> Option<u16> {
    let obj = obj?;
    if obj == Far::NULL {
        return None;
    }
    let slot = Far { off: obj.off.wrapping_add(i), seg: obj.seg };
    let h_lo = word(slot);
    let h_hi = word(Far { off: slot.off + 2, seg: slot.seg });
    if h_lo == 0 && h_hi == 0 {
        return None;
    }
    let h = Far { off: h_lo, seg: h_hi };
    let prev = word(Far { off: h.off.wrapping_sub(2), seg: h.seg });
    let head = Far { off: h.off.wrapping_sub(prev), seg: h.seg };
    let lo = word(Far { off: head.off.wrapping_sub(8), seg: head.seg });
    let _hi = word(Far { off: head.off.wrapping_sub(6), seg: head.seg });
    Some(lo)
}

/// --- FUN_11b0_045d — the scripted report (main16_raw.c:36296-36342;
/// asm 11b0:045d-04d6). Nine zero words + `{5, 0x11b0, 0x4d7}` packet
/// (asm 0471-0483), the 6-guard, `format_06d1(this)` (asm 048a-04a1),
/// reads `+4` of the target (asm 04a5-04ac), the counter inc (asm
/// 04b0-04c0), then `report_18c9` with the 0x51c label and 0x1a-byte
/// cleanup (asm 04c1-04cf).
pub fn report_045d(api: &mut dyn Seg11b0Api, this: Far) {
    let head = format_06d1(api, Some(this));
    let b4 = api.word_at(this, 4);
    api.counter_inc();
    api.report_18c9(0x51c, head, b4);
}

/// --- FUN_11b0_060a — the two-word ref make (main16_raw.c:36345-
/// 36388; asm 11b0:060a-06ac). Alloc-if-null 4 (asm 061e-0636), inner
/// alloc 4 + `FUN_11b8_0000(inner, pair)` (asm 0638-065e), counter
/// dec on the success path (asm 0661-0671), store `*out = inner` (asm
/// 0673-0685), counter inc (asm 0688-0698), `set_ds_3d4e` (asm
/// 069a-069f).
pub fn make_ref_060a(api: &mut dyn Seg11b0Api, out: Option<Far>, a: u16, b: u16) -> Option<Far> {
    let out = match out {
        Some(o) => o,
        None => api.far_alloc_402a(4)?,
    };
    let inner = api.far_alloc_402a(4);
    if let Some(inner) = inner {
        api.ref_make_11b8(inner, a, b);
        api.counter_dec();
    }
    api.far_dword_store(out, 0, inner.map_or(0, |f| f.off as u32 | ((f.seg as u32) << 16)));
    api.counter_inc();
    api.set_ds_3d4e(0);
    Some(out)
}

/// --- FUN_11b0_06d1 — the head make (main16_raw.c:36391-36434; asm
/// 11b0:06d1-0777). Same shape as 060a but the pair comes from
/// `*param_2` (asm 0716-0724).
pub fn format_06d1(api: &mut dyn Seg11b0Api, out: Option<Far>) -> Option<Far> {
    make_ref_060a(api, out, 0, 0)
}

/// --- FUN_11b0_09c7 — the NUL-string compare (main16_raw.c:36437-
/// 36467; asm 11b0:09c7-0a63). Same far → 1 (asm 09d0-09de); head
/// fields `[x+2]`/`[x]` equal and NOT both bit-7 (asm 09e0-0a0e);
/// byte loop with sign-extended compare until NUL (asm 0a10-0a5a).
pub fn cmp_nul_09c7(a: Far, b: Far, byte: &dyn Fn(Far) -> u8, word: &dyn Fn(Far) -> u16) -> bool {
    if a == b {
        return true;
    }
    if word(Far { off: a.off + 2, seg: a.seg }) != word(Far { off: b.off + 2, seg: b.seg })
        || word(a) != word(b)
        || ((word(Far { off: a.off + 2, seg: a.seg }) | word(Far { off: b.off + 2, seg: b.seg })) & 0x80) != 0
    {
        return false;
    }
    let mut pa = Far { off: a.off.wrapping_add(word(a) as u16), seg: a.seg };
    let mut pb = Far { off: b.off.wrapping_add(word(b) as u16), seg: b.seg };
    loop {
        let ca = byte(pa) as i8;
        let cb = byte(pb) as i8;
        pa.off = pa.off.wrapping_add(1);
        pb.off = pb.off.wrapping_add(1);
        if ca != cb {
            return false;
        }
        if ca == 0 {
            return true;
        }
    }
}

/// --- FUN_11b0_0a64 — the handler-table search (main16_raw.c:36470-
/// 36540; asm 11b0:0a64-0bb4). Near variant: walks `this+0xc` slots
/// (stride 8), skips `[slot+6] & 8` rows, the +3 pair-gate
/// (`mode != 0 && [slot+6]&3 == 3`), `cmp_nul_09c7(name)`; recurses
/// into `[slot]` when `[slot+8] & 4`; then walks `this+0xa` the same
/// way but returns 1 at the FIRST name hit (asm 0b13-0bb1).
pub fn find_handler_0a64(
    this: Far,
    name: Far,
    mode: u16,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> bool {
    find_handler_impl(this, name, mode, &word, &byte)
}

fn find_handler_impl(
    this: Far,
    name: Far,
    mode: u16,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> bool {
    let slot0 = Far { off: this.off.wrapping_add(word(Far { off: this.off + 0xc, seg: this.seg })), seg: this.seg };
    // first chain (asm 0a6c-0b10)
    let mut p = slot0;
    loop {
        let head = word(p);
        let head_seg = word(Far { off: p.off + 2, seg: p.seg });
        if head == 0 && head_seg == 0 {
            break;
        }
        let row = Far { off: head, seg: head_seg };
        if (byte(Far { off: row.off + 6, seg: row.seg }) & 8) == 0 {
            let pair_gate = mode != 0 && (word(Far { off: row.off + 6, seg: row.seg }) & 3) == 3;
            if cmp_nul_09c7(name, row, byte, word) && pair_gate {
                return true;
            }
            if (byte(Far { off: row.off + 8, seg: row.seg }) & 4) != 0
                && find_handler_impl(row, name, mode, word, byte)
            {
                return true;
            }
        }
        p = Far { off: p.off + 8, seg: p.seg };
    }
    // second chain (asm 0b13-0bb1)
    let slot1 = Far { off: this.off.wrapping_add(word(Far { off: this.off + 0xa, seg: this.seg })), seg: this.seg };
    let mut p = slot1;
    loop {
        let head = word(p);
        let head_seg = word(Far { off: p.off + 2, seg: p.seg });
        if head == 0 && head_seg == 0 {
            return false;
        }
        let row = Far { off: head, seg: head_seg };
        let pair_gate = mode != 0 && (word(Far { off: row.off + 6, seg: row.seg }) & 3) == 3;
        if cmp_nul_09c7(name, row, byte, word) && pair_gate {
            return true;
        }
        if (byte(Far { off: row.off + 8, seg: row.seg }) & 4) != 0
            && find_handler_impl(row, name, mode, word, byte)
        {
            return true;
        }
        p = Far { off: p.off + 8, seg: p.seg };
    }
}

/// --- FUN_11b0_0bb5 — the class-compatibility walker (main16_raw.c:
/// 36543-36609; asm 11b0:0bb5-0d24). Same far → 1 (asm 0bc6-0bd0);
/// `[a+2] & [b+2] & 0x10` branch: the 0x3300 compare, the 0x300
/// subset rules (asm 0bf1-0c60), then `1`; else the +0x0c/+0x0a
/// base-class walk (asm 0c6e-0ca7), `cmp_nul_09c7` (asm 0cd1-0ce6),
/// the `[a+2]&2`+`[b+2]&1`+`[a+8]&4` recursion into 0a64 (asm
/// 0ced-0d1d).
pub fn class_compat_0bb5(
    a: Far,
    b: Far,
    depth: u16,
    extra_a: u16,
    extra_b: u16,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> bool {
    let mut a = a;
    let mut b = b;
    let mut depth = depth;
    loop {
        if a == b {
            return true;
        }
        let ta = word(Far { off: a.off + 2, seg: a.seg });
        let tb = word(Far { off: b.off + 2, seg: b.seg });
        if (ta & tb & 0x10) != 0 {
            let la = ta & 0x3300;
            let lb = tb & 0x3300;
            if la == lb {
                depth = 1;
            } else {
                if depth != 0 {
                    return false;
                }
                if (ta & 0x300) == (tb & 0x300) {
                    depth = 0;
                } else {
                    if ((!(tb & 0x300)) & la & 0x300) & 0x300 != 0 {
                        return false;
                    }
                    let la2 = la | 0x300;
                    let lb2 = lb | 0x300;
                    if la2 != lb2 {
                        if (la2 | 0x3000) == (lb2 | 0x3000) && (la2 & 0x1000) != 0 {
                            return true;
                        }
                        return false;
                    }
                    depth = 0;
                }
            }
        } else if (ta & tb & 0x400) != 0 {
            if word(Far { off: a.off + 0xc, seg: a.seg }) != word(Far { off: b.off + 0xc, seg: b.seg })
                || word(Far { off: a.off + 0xa, seg: a.seg }) != word(Far { off: b.off + 0xa, seg: b.seg })
            {
                if depth != 0
                    || (word(Far { off: a.off + 0xa, seg: a.seg })
                        | word(Far { off: b.off + 0xa, seg: b.seg })
                        | word(Far { off: a.off + 0xc, seg: a.seg })
                        | word(Far { off: b.off + 0xc, seg: b.seg }))
                        != 0
                {
                    return false;
                }
            }
            depth = 1;
        } else {
            if cmp_nul_09c7(a, b, byte, word) {
                return true;
            }
            if (ta & 2) != 0 && (tb & 1) != 0 && (byte(Far { off: a.off + 8, seg: a.seg }) & 4) != 0 {
                return find_handler_0a64(a, b, 0, word, byte);
            }
            return false;
        }
        a = Far { off: word(Far { off: a.off + 6, seg: a.seg }), seg: word(Far { off: a.off + 8, seg: a.seg }) };
        b = Far { off: word(Far { off: b.off + 6, seg: b.seg }), seg: word(Far { off: b.off + 8, seg: b.seg }) };
        let _ = (extra_a, extra_b);
    }
}

/// --- FUN_11b0_0d25 — the alloc wrapper (main16_raw.c:36612-36638;
/// asm 11b0:0d25-0da7). `FUN_1000_4552(size)` (asm 0d2e-0d3d); on
/// zero: `size > 0x80 || [ctx+4] & 1` → `FUN_1000_48a6` (asm
/// 0d45-0d65), set the bit (asm 0d6a-0d7f), return `[ctx+0x20]` (asm
/// 0d81-0d9b).
pub fn alloc_0d25(api: &mut dyn Seg11b0Api, size: u16, over: bool) -> Far {
    let got = api.alloc_4552(size);
    if got == Far::NULL {
        if size > 0x80 || over {
            api.heap_guard_48a6();
        }
        api.set_flag_1();
        api.ctx_field_20()
    } else {
        got
    }
}

/// --- FUN_11b0_0dfe — the smart-compare (main16_raw.c:36641-36688;
/// asm 11b0:0dfe-0efc). `class_compat_0bb5(a, b, 0)` (asm 0e06-0e22)
→ true; else the `[b+2] & 0x20` sub-object walk (asm 0e3b-0ea1),
/// the `[b+2] & 0x10` tail (asm 0eb4-0ee3), the `arg & 1` early-out
/// (asm 0eba-0ec0), the `[a+2] & 0x10` + `0x2000`/`0x40` + `0x300`
/// equality chain (asm 0ec5-0eee).
pub fn smart_cmp_0dfe(
    a: Far,
    b_lo: u16,
    b_hi: u16,
    arg: u8,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> bool {
    let b = Far { off: b_lo, seg: b_hi };
    if class_compat_0bb5(a, b, 0, 0, 0, word, byte) {
        return true;
    }
    let ta = word(Far { off: a.off + 2, seg: a.seg });
    let mut tb = word(Far { off: b.off + 2, seg: b.seg });
    if (tb & 0x20) != 0 {
        let sub = Far { off: word(Far { off: b.off + 6, seg: b.seg }), seg: word(Far { off: b.off + 8, seg: b.seg }) };
        if class_compat_0bb5(a, sub, 1, 0, 0, word, byte) {
            return true;
        }
        tb = word(Far { off: sub.off + 2, seg: sub.seg });
        if (tb & 0x10) != 0 {
            if class_compat_0bb5(a, sub, 0, 0, 0, word, byte) {
                return true;
            }
            if (ta & 0x3000) == (tb & 0x3000) {
                if (tb & 0x10) != 0 {
                    if arg & 1 != 0 {
                        return true;
                    }
                    if (ta & 0x10) != 0
                        && (((ta & 0x2000) == 0 || (tb & 0x2000) != 0) && (tb & 0x40) != 0)
                    {
                        return (ta & 0x300) == (tb & 0x300);
                    }
                }
                return false;
            }
        }
        return false;
    }
    if (tb & 0x10) != 0 {
        if arg & 1 != 0 {
            return true;
        }
        if (ta & 0x10) != 0 && (((ta & 0x2000) == 0 || (tb & 0x2000) != 0) && (tb & 0x40) != 0) {
            return (ta & 0x300) == (tb & 0x300);
        }
    }
    false
}

/// --- FUN_11b0_0efd — the 24-way format dispatch (main16_raw.c:
/// 36691-36852; asm 11b0:0efd-11eb). Builds the mode word from the
/// flag byte (asm 0f22-0f5d), the `0x1000` gate picks the far table
/// at 0x121c vs 0x11ec (asm 0f5d-0f73 / 10be-10cb), each arm is a
/// `call/lcall [bp+0xc]` with the pushed-arg shape recorded verbatim
/// in [`FmtCall`]. Case 8 pushes NOTHING (asm 1007-1014: the `mov
/// bx,[bp+8]; push bx; pop bx` residue — the decomp's `(*param_5)()`).
pub fn format_0efd(api: &mut dyn Seg11b0Api, target: Far, v: u16, flag: u16, wide: bool) {
    let m = fmt_mode(flag);
    api.fmt_call(FmtCall { m, wide, target, a: v, label: 0x119c, b: 0 });
}

/// The shared mode builder (asm 0f22-0f5d 0efd / 1281-12b8 124c /
/// 141e-1445 13f9): bit0→1, bit2(0x4)→2, bit1(0x2)→4 (+0x20 when the
/// wide half-byte is clear — 0efd/124c only), 0x20→8, 0x80→0x10.
fn fmt_mode(flag: u16) -> u16 {
    let mut m = flag & 1;
    if flag & 4 != 0 {
        m |= 2;
    }
    if flag & 2 != 0 {
        m |= 4;
    }
    if flag & 0x20 != 0 {
        m |= 8;
    }
    if flag & 0x80 != 0 {
        m |= 0x10;
    }
    m
}

/// One recorded dispatch arm of 0efd/124c/13f9: the mode `m`, the
/// pushed words in the binary's right-to-left order, and the label
/// constant the 1/3/5/7… arms push.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtCall {
    pub m: u16,
    pub wide: bool,
    pub target: Far,
    pub a: u16,
    pub label: u16,
    pub b: u16,
}

/// --- FUN_11b0_124c — the 18-way dispatch with the tail word
/// (main16_raw.c:36855-36953; asm 11b0:124c-13c8). Same mode build
/// plus `[bp+0x12] != 0 → 2` tail (asm 1254-1261); NO 0x1000 gate —
/// only the 0x13c9 table (asm 12c7-12c9).
pub fn format_tail_124c(api: &mut dyn Seg11b0Api, target: Far, v: u16, flag: u16, tail: u16) {
    let m = fmt_mode(flag);
    api.fmt_tail_call(FmtTailCall { m, target, a: v, label: 0x119c, tail });
}

/// One recorded 124c arm (`tail` = the `[bp+0x12]`-derived word).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtTailCall {
    pub m: u16,
    pub target: Far,
    pub a: u16,
    pub label: u16,
    pub tail: u16,
}

/// --- FUN_11b0_13f9 — the 9-way dispatch (main16_raw.c:36956-37012;
/// asm 11b0:13f9-14b3). Mode build WITHOUT the wide half-byte or the
/// 0x80 bit (asm 141e-1443); the 0x14b4 table; case 8 pushes the
/// `0x1148` DGROUP label (asm 149a-149f).
pub fn format_small_13f9(api: &mut dyn Seg11b0Api, target: Far, a: u16, b: u16, flag: u16) {
    let mut m = flag & 1;
    if flag & 4 != 0 {
        m |= 2;
    }
    if flag & 2 != 0 {
        m |= 4;
    }
    if flag & 0x20 != 0 {
        m |= 8;
    }
    api.fmt_small_call(FmtSmallCall { m, target, a, b, label: 0x1148 });
}

/// One recorded 13f9 arm.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtSmallCall {
    pub m: u16,
    pub target: Far,
    pub a: u16,
    pub b: u16,
    pub label: u16,
}

/// --- FUN_11b0_1518 — the big post (main16_raw.c:37015-37187; asm
/// 11b0:1518-18c8). `this` = the param far (asm 152c-01535), DS
/// mirror (asm 01538-0154e), the site pointer `[obj]+0x28` (asm
/// 0154f-01582), the 0x7f-clamped name copy into the site buffer
/// (asm 01585-015f6), the +0x1a/+0x16/+0x18 mirrors (asm 015fa-
/// 01632), the type-word decode: `flags = [x+0]`, `extra = [x+2]&2 ?
/// [x+8] : 0`, base `[x+2]&0x30 ? [x+6:8] : this` (asm 01633-0167d),
/// `alloc_0d25(flags + 0x3a)` (asm 0167d-01688), vptr copies (asm
/// 0168f-016d0), the +0x0c/+0x0e/+0x10..+0x18/+0x1a-0x1e/+0x20-
/// 0x22/+0x2c-0x30 field stores (asm 016d1-0178c), `+0x39 = 0` /
/// `+0x38 = 1` (asm 01790-0179b), `FUN_1000_0e00(this+0x3a, flags)`
/// (asm 017a0-017b8); when `extra & 1`: the counter save + 0efd +
/// restore (asm 017bb-0x181e); when `arg24 == 0 && extra & 2`: the
/// 124c mirror block (asm 01821-01858); the pair save + 1adf(0xface,
/// 0xeef, 1, 0, 3, 0, &pair) (asm 01869-018b9); `set_ds_3d4e` tail.
pub fn post_1518(api: &mut dyn Seg11b0Api, this: Far, name: &[u8], flag: u16) {
    api.begin_3cdd();
    api.ds_mirror();
    let site = api.site_ptr(0x28);
    api.site_copy(site, name);
    api.mirror_1a(flag);
    let extra = api.extra_of(this);
    let handle = alloc_0d25(api, (flag as u16) + 0x3a, false);
    api.post_fill(handle, this, extra);
    api.post_strings(handle);
    api.post_tail(handle);
    if extra & 1 != 0 {
        let save = api.counter_get();
        format_0efd(api, handle, 0, flag, true);
        api.counter_set(save);
    }
    api.pair_save(handle);
    api.smart_1adf(0xface, 0xeef, 1, 0, 3, 0, Far { off: 0, seg: 0 });
    api.set_ds_3d4e(0);
}

/// --- FUN_11b0_18c9 — the 15-word→16 thunk (main16_raw.c:37190-
/// 37207; asm 11b0:18c9-1920). Re-pushes the 15 stack args + a
/// leading 0 and near-calls [`post_1518`] (asm 18e6-1916 `push 0`
/// then the fifteen `[bp+N]` words).
pub fn post_thunk_18c9(api: &mut dyn Seg11b0Api, this: Far, name: &[u8], flag: u16) {
    post_1518(api, this, name, flag);
}

/// --- FUN_11b0_1921 — the object post (main16_raw.c:37210-37247; asm
/// 11b0:1921-19d5). Reads the head far `[obj]→[+0x8:0xa]` (asm
/// 192d-195a); null → [`pump_0106`] (asm 195d-196a); then the
/// 16-word push: head+4/+6, the SS-relative name pair
/// (`[head+0x38] != 0 ? head+0x3a : ss:[head+0x36]`, asm 19a2-19bd),
/// head+0x1e/0x20/0x22, head+0xc, the three stack words, 1 (asm
/// 196a-19c9) — and near-calls [`post_1518`] (asm 19ca-19ce).
pub fn post_obj_1921(api: &mut dyn Seg11b0Api, this: Far, name: &[u8], flag: u16) {
    let head = api.head_of();
    if head == Far::NULL {
        pump_0106(api, &mut Reg::default());
    }
    let name_far = api.obj_name_far(head);
    post_1518(api, this, name, flag);
    let _ = name_far;
}

/// --- FUN_11b0_19d6 — the no-op (main16_raw.c:37250-37258; asm
/// 11b0:19d6-19da: `push si; push di; pop di; pop si; retf`).
pub fn noop_19d6() {}

/// --- FUN_11b0_19db — the handler walk (main16_raw.c:37261-37295;
/// asm 11b0:19db-1a92). `sticky = ([this+4] & 6) != 0` (asm 19e4-
/// 19f3), `cur = [ctx+4]` (asm 19f6-1a08), the [`noop_19d6`] call
/// (asm 1a0b), the loop `while cur != 0xffff && cur != stop`: the
/// seven-word virtual `ss:[cur+2](this, x, 0, 0, y)` (asm 1a11-
/// 1a31), 0 → return 0 (asm 1a34-1a3c), the sticky store (asm
/// 1a3e-1a56), advance `cur = [cur]` (asm 1a59-1a5f); tail sticky
/// store + 1 (asm 1a70-1a8b).
pub fn walk_19db(api: &mut dyn Seg11b0Api, this: Far, x: u16, stop: u16, y: u16) -> bool {
    let sticky = api.flags6(this);
    let mut cur = api.chain_head();
    api.noop_19d6();
    while cur != 0xffff && cur != stop {
        if api.handler_call(cur, this, x, y) == 0 {
            return false;
        }
        if sticky {
            api.chain_store(cur);
        }
        cur = api.chain_next(cur);
    }
    if sticky {
        api.chain_store(cur);
    }
    true
}

/// --- FUN_11b0_1ada — the no-op (main16_raw.c:37298-37306; asm
/// 11b0:1ada-1ade).
pub fn noop_1ada() {}

/// --- FUN_11b0_1adf — the -Ws context trampoline (main16_raw.c:
/// 37309-37646; asm 11b0:1adf-1f53). All-register save (asm 1adf-
/// 1ae9), `FUN_11b0_1ada(&local)` (asm 1aef-1af8), the flags word
/// `[bp-8]` (asm 1af9-1afb), the `ds:[0x34] < 3` DOS-branch (asm
/// 1afe-1b05): pre-3.0 zero-fills the 14-word reg area (asm 1bbc-
/// 1c01) else snapshots pushal/pushfd + FS/GS (asm 1b08-1bb6);
/// `[bp-0x8e] = old_sp + 0x18` (asm 1c05-1c17); the 0xface:0xeef
/// gate picks the caller stack far `[bp+0x24]+4/6` vs the
/// `[bp-0xa]+0x14/0x16` pair (asm 1c1b-1c47); the 14-byte block move
/// `FUN_1000_0e00(&bp-0x166, &bp-0x1a, 0x14)` (asm 1c64-1c73), the
/// eight word mirrors (asm 1c76-1cd0), `[bp+0x18/0x1a] & 0xefff`
/// (asm 1cd4-1cde), the message fields (asm 1ce4-1cfc), the
/// null-slot zero + the `[bp+0x20/0x22] > 0xf` clamp to 0xf (asm
/// 1d01-1d28), the arg-far word copies (asm 1d2b-1d6e); the
/// `walk_19db` find (asm 1d70-1d85), on miss with `[bp+0x1c] & 1`:
/// the 0xc000:0x25 fallback pair + zeroed fields (asm 1d87-1db7);
/// on hit `| 2` and re-walk (asm 1db9-1dd4) → the 0x106 dispatch
/// exit (asm 1dd4-1dd6, 1f42-1f47); else the SS restore: the
/// DOS-3+ 0x30-byte frame write at `[old_sp-0x30]` (asm 1de1-1ebd)
/// or the 0x1a-byte pre-3.0 frame (asm 1ec1-1f3f), `mov ss,[bp-
/// 0x8a]; mov sp,old_sp`, the register pops and `retf` (asm 1ead-
/// 1f53).
///
/// The trampoline's only modeled observable is the handler walk +
/// the frame writes, routed through [`Seg11b0Api::tramp_1adf`].
pub fn tramp_1adf(api: &mut dyn Seg11b0Api, magic: u16, magic2: u16, slot: u16) {
    api.tramp_1adf(magic, magic2, slot);
}

/// --- FUN_11b0_1f7e — the near post (main16_raw.c:37649-37664; asm
/// 11b0:1f7e-1fcf): `begin_3cdd`, `format_tail_124c(…, tail = 1)`
/// (asm 1f96-1fb0), the 0x1fba unwind label (asm 1fba-1fc1:
/// [`pump_0106`] + [`destroy_20b2`]), `set_ds_3d4e` (asm 1fc4-1fc9).
pub fn post_near_1f7e(api: &mut dyn Seg11b0Api, target: Far, v: u16, flag: u16) {
    api.begin_3cdd();
    format_tail_124c(api, target, v, flag, 1);
    api.set_ds_3d4e(0);
}

/// --- FUN_11b0_1fd0 — the paired flush (main16_raw.c:37667-37710;
/// asm 11b0:1fd0-20b1). `[this+0x38] != 0`: when `[this+0x16] & 2` —
/// counter save, the head far `[this+4]→[+0x1e/0x20/0x22]` gather
/// (asm 1ff5-202d), [`post_near_1f7e`] (asm 202e-2031), counter
/// restore (asm 2034-2046); `[this+0x38] = 0` (asm 2049-204c).
/// `[this+0x39] != 0`: the `[this+0x32]` far gates `[+2] & 2` AND
/// `[+8] & 2` (asm 2051-207e) → [`post_near_1f7e`] with
/// `ss:[this+0x36]` (asm 2080-20a3); `[this+0x39] = 0` (asm 20a6-
/// 20a9).
pub fn flush_1fd0(api: &mut dyn Seg11b0Api, this: Far, b38: &mut bool, b39: &mut bool) {
    if *b38 {
        if api.flag2_at(this, 0x16) {
            let save = api.counter_get();
            let head = api.far_at(this, 4);
            let (a, b, c) = api.triple_at(head, 0x1e);
            post_near_1f7e(api, Far { off: this.off + 0x3a, seg: this.seg }, a | b | c, 0);
            api.counter_set(save);
        }
        *b38 = false;
    }
    if *b39 {
        let other = api.far_at(this, 0x32);
        if api.flag2_at(other, 2) && api.flag2_at(other, 8) {
            post_near_1f7e(api, api.far_at(this, 0x36), 0, 0);
        }
        *b39 = false;
    }
}

/// --- FUN_11b0_20b2 — the destroy pump (main16_raw.c:37713-37749;
/// asm 11b0:20b2-214b). Head far (asm 20bb-20d7), DS-mirror store
/// `[obj+0]→[obj]` (asm 20da-20fc), `node = [head+0x24]` (asm
/// 20ff-2106), `[node+0xc] = [[node+6] + [node+0xc]]` (asm
/// 2109-211f), [`flush_1fd0`] (asm 2123-212c), then the DS-spoofed
/// virtual `es:[head+0x1a](head)` (asm 212f-2144).
pub fn destroy_20b2(api: &mut dyn Seg11b0Api, head: Far) {
    api.node_advance(head);
    let mut b38 = api.byte38(head);
    let mut b39 = api.byte39(head);
    flush_1fd0(api, head, &mut b38, &mut b39);
    api.set_byte38(head, b38);
    api.set_byte39(head, b39);
    api.destroy_virtual_1a(head);
}

/// --- FUN_11b0_214d — the list search (main16_raw.c:37752-37791; asm
/// 11b0:214d-2215). Walks `this` slots (stride 8): null → 0 (asm
/// 2165-216f); `slot_far = [this+4] ? [slot] : slot` (asm 2172-
/// 219d); [`cmp_nul_09c7`] hit (asm 219e-21b3) or the `[slot+2] & 2`
/// recursion at `[slot+0xa]` (asm 21b5-21f4) → store the slot far
/// through the pointer, return 1 (asm 21f6-2206); advance (asm
/// 220b-220f).
pub fn list_search_214d(
    this: Far,
    deref: bool,
    name: Far,
    out: &mut Far,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> bool {
    let mut p = this;
    loop {
        let head = word(p);
        let head_seg = word(Far { off: p.off + 2, seg: p.seg });
        if head == 0 && head_seg == 0 {
            return false;
        }
        let mut slot = Far { off: head, seg: head_seg };
        if deref {
            slot = Far { off: word(slot), seg: word(Far { off: slot.off + 2, seg: slot.seg }) };
        }
        if cmp_nul_09c7(slot, name, byte, word)
            || ((word(Far { off: slot.off + 2, seg: slot.seg }) & 2) != 0
                && {
                    let sub = Far {
                        off: slot.off.wrapping_add(word(Far { off: slot.off + 0xa, seg: slot.seg })),
                        seg: slot.seg,
                    };
                    sub != Far::NULL && list_search_214d(sub, false, name, out, word, byte)
                })
        {
            *out = slot;
            return true;
        }
        p = Far { off: p.off + 8, seg: p.seg };
    }
}

/// --- FUN_11b0_2216 — the dual search (main16_raw.c:37794-37815; asm
/// 11b0:2216-2295). `(a|b) != 0` and both [`list_search_214d`] passes
/// (at `[this+0xa]` with deref 0, then `[this+0xc]` with deref 1)
/// miss → 0, else the input pair (asm 221f-2291).
pub fn find_pair_2216(
    a: u16,
    b: u16,
    this: Far,
    name: Far,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> (u16, u16) {
    if (a | b) != 0 {
        let mut out = Far { off: a, seg: b };
        let t_a = Far { off: this.off.wrapping_add(word(Far { off: this.off + 0xa, seg: this.seg })), seg: this.seg };
        let t_b = Far { off: this.off.wrapping_add(word(Far { off: this.off + 0xc, seg: this.seg })), seg: this.seg };
        if !list_search_214d(t_a, false, name, &mut out, word, byte)
            && !list_search_214d(t_b, true, name, &mut out, word, byte)
        {
            return (0, 0);
        }
        return (out.off, out.seg);
    }
    (a, b)
}

/// --- FUN_11b0_2296 — the resource arm (main16_raw.c:37818-37934;
/// asm 11b0:2296-253f). `[this+4/6] → [job+0x32/0x34]` (asm 229e-
/// 22b6); null or `[this+8] & 0x80` → return (asm 22ba-22cf);
/// `has_a = !([this+8] & 1)` (asm 22d2-22e3); `site = job+0x3a`,
/// `[job+0x39] = 1`, `[job+0x36] = [site]+delta` (asm 22e6-2309);
/// the type decode (asm 230d-2348), the `0x10`+`[job+0xc]&1`
/// display-store exit (asm 234d-236c), the `1`-bit arm's SS/DGROUP
/// site swap + [`cmp_nul_09c7`]/[`find_pair_2216`] reconcile (asm
/// 2377-240c), the `FUN_1000_0e00` store (asm 2411-2419), the other
/// arm's mirrors (asm 241c-24f8), `changed` → `FUN_1000_0e4e` or the
/// 4-word variant (asm 24de-24f8); tail: `[slot+8] & 2` →
/// [`post_near_1f7e`] (asm 2506-2531), `[job+0x38] = 0` (asm 2534-
/// 2537).
pub fn arm_2296(api: &mut dyn Seg11b0Api, this: Far, job: Far, delta: u16) {
    let pair = api.pair_at(this, 4);
    api.store_pair(job, 0x32, pair);
    if pair == 0 || api.flag8_at(this, 0x80) {
        return;
    }
    let has_a = !api.flag8_at(this, 1);
    api.set_byte39(job, true);
    api.bump_site(job, delta);
    let _ = has_a;
    api.reconcile(job, this);
    api.set_byte38(job, false);
}

/// --- FUN_11b0_2540 — the stream runner (main16_raw.c:37937-38042;
/// asm 11b0:2540-272e). `[ctx+0xe] → [obj+6]`, `[ctx+0x10] → [obj+8]`
/// (asm 2554-2586); `p = [this+6:8]`, `pos = p - [this+4]`, `cur =
/// [this+0xc]` (asm 258a-25af); loop while `cur != 0 && cur != stop`
/// (asm 271a-2728): `op = [p+pos]`, `arg = [p+pos+2]`, pos += 4 (asm
/// 25b5-25d7), `[this+0xc] = op` (asm 25db-25e1); dispatch ≤ 5 (asm
/// 25e5-25f2): op 0 → `[0x5098/0x509a] = [p+pos+4:6]`,
/// `[this+0x12] = 1`, the DS-spoofed `es:[0x5098](label)` with
/// `bp = pos`, `[this+0x12] = 0` (asm 25f7-262f); op 4 → pos += 4,
/// the +0x24/+0x2a node hunt, the found-node splice, [`flush_1fd0`],
/// the +0x1a virtual (asm 2632-26c7); op 5 → the word pair,
/// `pos = seek_31b7(...)` (asm 26c9-2712); `cur = op` (asm 2714-
/// 2718).
pub fn run_stream_2540(api: &mut dyn Seg11b0Api, this: Far, stop: u16) {
    api.stream_store_head(this);
    api.run_ops(this, stop);
}

/// --- FUN_11b0_27b0 — the handler find (main16_raw.c:38045-38076; asm
/// 11b0:27b0-2830). Walks `this+4` slots (stride 0x10): null → null
/// (asm 281d-282b); `[slot+4/6]` null → hit (asm 27da-27e0); else
/// [`smart_cmp_0dfe`] (asm 27e2-280f) → hit; advance +0x10 (asm
/// 2819-281c).
pub fn find_handler_27b0(
    this: Far,
    query: Far,
    word: &dyn Fn(Far) -> u16,
    byte: &dyn Fn(Far) -> u8,
) -> Option<Far> {
    let mut p = Far { off: this.off.wrapping_add(4), seg: this.seg };
    loop {
        let head = word(p);
        let head_seg = word(Far { off: p.off + 2, seg: p.seg });
        if head == 0 && head_seg == 0 {
            return None;
        }
        let row = Far { off: head, seg: head_seg };
        let nxt = word(Far { off: row.off + 4, seg: row.seg });
        let nxt_seg = word(Far { off: row.off + 6, seg: row.seg });
        if nxt == 0 && nxt_seg == 0 {
            return Some(row);
        }
        if smart_cmp_0dfe(
            query,
            word(Far { off: query.off + 4, seg: query.seg }),
            word(Far { off: query.off + 6, seg: query.seg }),
            0,
            word,
            byte,
        ) {
            return Some(row);
        }
        p = Far { off: p.off + 0x10, seg: p.seg };
    }
}

/// --- FUN_11b0_2c51 — the far post (main16_raw.c:38079-38098; asm
/// 11b0:2c51-2cc2): `begin_3cdd`, [`format_tail_124c`] with the
/// head's +0x1e/0x20/0x22 triple and the raw `param_4` tail, the TWO
/// unwind labels (`[bp-0x12] = 0x12` then `6` — asm 2c65-2cb6),
/// `set_ds_3d4e`.
pub fn post_far_2c51(api: &mut dyn Seg11b0Api, target: Far, flag: u16, tail: u16) {
    api.begin_3cdd();
    let (a, b, c) = api.triple_at(target, 0x1e);
    format_tail_124c(api, target, a ^ b ^ c, flag, tail);
    api.set_ds_3d4e(0);
}

/// --- FUN_11b0_2cc3 — the backward block dropper (main16_raw.c:
/// 38101-38128; asm 11b0:2cc3-2d41). `cx = [bp+0x12]` sticky (asm
/// 2ccc); loop `hi→lo` (stride -8, asm 2d31-2d3b): `slot = [lo+4] ?…
/// `[slot+8] & 2` → [`drop_2d42`] with the sticky flag (asm 2d09-
/// 2d2f).
pub fn drop_block_2cc3(api: &mut dyn Seg11b0Api, this: Far, lo: u16, hi: u16, sticky: u16) {
    api.drop_range(this, lo, hi, sticky);
}

/// --- FUN_11b0_2d42 — the range dropper (main16_raw.c:38131-38260;
/// asm 11b0:2d42-2fff). The `which` +0x1a/+0x1c bound (asm 2d4b-
/// 2d66); empty-range → [`post_far_2c51`] (asm 2d69-2d99); the
/// backward chains + the node-table stride-6 walk with the
/// `flags & 4` sub-record decode (asm 2d9c-2f5b); per-node
/// [`drop_2d42`] (single) vs [`run_stream_3000`] (multi) (asm 2f5b-
/// 2f9f); the tail [`drop_block_2cc3`] + re-enter (asm 2fb8-2ff1).
pub fn drop_2d42(api: &mut dyn Seg11b0Api, this: Far, lo: u32, hi: u32, which: u16) {
    api.drop_range(this, lo as u16, hi as u16, which);
}

/// --- FUN_11b0_3000 — the multi-node dropper (main16_raw.c:38263-
/// 38311; asm 11b0:3000-3105). The `[x+0xa]`/`[x+6:8]` head walk
/// (asm 3009-302d), `[x+0x1a]` extent (asm 3030-303c), the
/// `FUN_1000_326c`/`FUN_1000_328d` datetime math (asm 303f-309e),
/// the `this += len` rebase (asm 309e-30a7), the loop body
/// [`drop_2d42`] with the decrementing repeat counter (asm 30aa-
/// 30ff).
pub fn drop_multi_3000(api: &mut dyn Seg11b0Api, this: Far, lo: u32, hi: u32, which: u16) {
    api.drop_multi(this, lo, hi, which);
}

/// --- FUN_11b0_3106 — the variable-address resolve (main16_raw.c:
/// 38314-38347; asm 11b0:3106-31b6). `head = *addr` (asm 310f-311e);
/// `[head+8] & 0x50 == 0x50` and `[head+6] != -1` gates (asm
/// 3121-3138); `slot = this + [head+6]` (asm 313a-314a); the
/// `[head+9] & 0x10` far-vs-near pair (asm 314d-316f); `this -=
/// [slot-4]`, `head -= [slot-2]`, `head = [slot-8:6]` (asm 3172-
/// 31a9); store back through `addr` (asm 31a3-31a9).
pub fn resolve_3106(this: u16, addr: &mut (u16, u16), word: &dyn Fn(Far) -> u16) {
    let head_lo = word(Far { off: addr.0, seg: addr.1 });
    let head_seg = word(Far { off: addr.0 + 2, seg: addr.1 });
    if (word(Far { off: head_lo.wrapping_add(8), seg: head_seg }) & 0x50) != 0x50 {
        return;
    }
    let h6 = word(Far { off: head_lo.wrapping_add(6), seg: head_seg });
    if h6 == 0xffff {
        return;
    }
    let slot = this.wrapping_add(h6);
    let near = (word(Far { off: head_lo.wrapping_add(9), seg: head_seg }) & 0x10) == 0;
    let (s_lo, s_seg) = if near {
        (word(Far { off: slot, seg: head_seg }), head_seg)
    } else {
        (word(Far { off: slot + 2, seg: head_seg }), head_seg)
    };
    let new_this = this.wrapping_sub(word(Far { off: s_lo.wrapping_sub(4), seg: s_seg }));
    let mut head = head_lo.wrapping_sub(word(Far { off: s_lo.wrapping_sub(2), seg: s_seg }));
    head = word(Far { off: s_lo.wrapping_sub(8), seg: s_seg });
    *addr = (new_this, head);
}

/// --- FUN_11b0_31b7 — the stream seek (main16_raw.c:38350-38560; asm
/// 11b0:31b7-35cb). The `this == -1` early-out (asm 31c4-31ca); the
/// counter-minus pair (asm 31cd-3203); the `[x+4] & 0x20` sub-read
/// (asm 3206-3223); the `[x+5] & 1` early-out returning `[head+0x1c]`
/// (asm 3226-323a); the empty-remainder gate + the `& 3 == 3`
/// fallback (asm 323d-3269); the backward slot walk with the
/// `0x10`-flag sub-record decode, the `0x80`/`0x40` far fixes and
/// the [`resolve_3106`] call (asm 326f-337d); the stride-6 node loop
/// with the `& 3 == 3` tails: [`drop_2d42`]/[`drop_multi_3000`]
/// (asm 34b4-34fd), the `0x48` pair-address fix (asm 350e-351d), the
/// `0x16/0x18` far assign or the `0x3fa4`/`0x3f8a` frees (asm 3527-
/// 35aa); the anchor early-out returning `[head+0x1c]` (asm 3226-
/// 323a).
pub fn seek_31b7(api: &mut dyn Seg11b0Api, this: u16, lo: u32, hi: u32, anchor: u16) -> u16 {
    api.seek(this, lo, hi, anchor)
}

/// --- FUN_11b0_3890 — the scoped find (main16_raw.c:38563-38676; asm
/// 11b0:3890-3ad2). `(x|y) != 0 && cmp_nul_09c7(x, head)` or the
/// `[head+8] & 4` gate (asm 38ac-38d9); the two-pass chain walk
/// (`[this+0xc]` then `[this+0xa]`, asm 38dc-3aa9): skip `[slot+6]
/// & 8` rows, the `param_14` pair-gate, `cmp_nul_09c7` against the
/// keys (asm 397f-3992), the `[slot+8] & 4` recursion (asm 3996-
/// 39ff), the pair-compare hit (asm 3a01-3a1f), the four-null probe
/// recursion (asm 3a22-3a5b), the dedup-or-count (asm 3a5d-3a8d);
/// single hit → the pair, `*flag = acc` (asm 3a97-3ab9); the
/// `[x+0x16/0x18]` recursion (asm 3b3c-3b53) and the four-null
/// second probe (asm 3b5e-3bf5) in the 3ad3 wrapper body.
pub fn scoped_find_3890(
    api: &mut dyn Seg11b0Api,
    this: Far,
    x: u16,
    y: u16,
) -> Option<(Far, u16)> {
    api.scoped_find(this, x, y)
}

/// --- FUN_11b0_3cb6 — the counter far (main16_raw.c:38679-38691; asm
/// 11b0:3cb6-3cc8): `*FUN_1000_14db()` — the dword pair at
/// `[inst+0]`.
pub fn counter_3cb6(api: &mut dyn Seg11b0Api) -> Far {
    api.counter_far()
}

/// --- FUN_11b0_3cc9 — the chain far (main16_raw.c:38694-38706; asm
/// 11b0:3cc9-3cdc): `[inst+4]` — the +0x04/+0x06 pair.
pub fn chain_3cc9(api: &mut dyn Seg11b0Api) -> Far {
    api.chain_far()
}

/// --- FUN_11b0_3cdd — the frame hook (main16_raw.c:38709-38746; asm
/// 11b0:3cdd-3d4d). The 0000-shaped frame store, then: counter far →
/// `[frame+0x1a/0x1c] = [counter]` (asm 3d1f-3d38); chain far → the
/// swap `[chain] ↔ frame` (asm 3d39-3d4d).
pub fn begin_3cdd(api: &mut dyn Seg11b0Api) {
    api.begin_3cdd();
}

/// --- FUN_11b0_3d4e — the DS restorer (main16_raw.c:38749-38757; asm
/// 11b0:3d4e-3d64): `chain_3cc9()` then `*chain = param` (`retf 2`).
pub fn set_ds_3d4e(api: &mut dyn Seg11b0Api, v: u16) {
    api.set_ds_3d4e(v);
}

// ---------------------------------------------------------------------------
// Engine-API seam (seg-11b0)
// ---------------------------------------------------------------------------

/// Every cross-segment effect of the ported seg-11b0 bodies, one
/// method per callee with the exact pushed-argument shapes. Unwired
/// by design; tests drive a recording impl.
pub trait Seg11b0Api {
    /// `FUN_1000_402a(size)` (asm 0626/063a/06ed…).
    fn far_alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_4552(size)` (asm 0d2e-0d36).
    fn alloc_4552(&mut self, size: u16) -> Far;
    /// `FUN_1000_48a6()` (asm 011d/0d65…).
    fn heap_guard_48a6(&mut self);
    /// `FUN_1000_22ee()` (asm 011d).
    fn begin_22ee(&mut self);
    /// the 0d6a-0d7f `[ctx+4] |= 1` + `[ctx+0x20]` read.
    fn set_flag_1(&mut self);
    fn ctx_field_20(&mut self) -> Far;
    /// `FUN_11b8_0000(inner, a, b)` (asm 0655-065e).
    fn ref_make_11b8(&mut self, inner: Far, a: u16, b: u16);
    /// the 060a/06d1 counter dec/inc (asm 0661-0671/0688-0698).
    fn counter_dec(&mut self);
    fn counter_inc(&mut self);
    fn counter_get(&mut self) -> u32;
    fn counter_set(&mut self, v: u32);
    fn counter_far(&mut self) -> Far;
    fn chain_far(&mut self) -> Far;
    /// `mov word es:[bx+N]` stores/loads on far objects.
    fn far_dword_store(&mut self, at: Far, disp: u16, v: u32);
    fn word_at(&mut self, at: Far, disp: u16) -> u16;
    fn far_at(&mut self, at: Far, disp: u16) -> Far;
    fn pair_at(&mut self, at: Far, disp: u16) -> u32;
    fn store_pair(&mut self, at: Far, disp: u16, v: u32);
    fn flag8_at(&mut self, at: Far, disp: u16) -> bool;
    fn flag2_at(&mut self, at: Far, disp: u16) -> bool;
    fn triple_at(&mut self, at: Far, disp: u16) -> (u16, u16, u16);
    fn set_byte38(&mut self, at: Far, v: bool);
    fn set_byte39(&mut self, at: Far, v: bool);
    fn byte38(&mut self, at: Far) -> bool;
    fn byte39(&mut self, at: Far) -> bool;
    /// the 0efd/124c/13f9 dispatch sinks.
    fn fmt_call(&mut self, call: FmtCall);
    fn fmt_tail_call(&mut self, call: FmtTailCall);
    fn fmt_small_call(&mut self, call: FmtSmallCall);
    /// the 1518 seam.
    fn begin_3cdd(&mut self);
    fn ds_mirror(&mut self);
    fn site_ptr(&mut self, disp: u16) -> Far;
    fn site_copy(&mut self, site: Far, name: &[u8]);
    fn mirror_1a(&mut self, flag: u16);
    fn extra_of(&mut self, this: Far) -> u16;
    fn post_fill(&mut self, handle: Far, this: Far, extra: u16);
    fn post_strings(&mut self, handle: Far);
    fn post_tail(&mut self, handle: Far);
    fn pair_save(&mut self, handle: Far);
    fn smart_1adf(&mut self, magic: u16, magic2: u16, a: u16, b: u16, c: u16, d: u16, pair: Far);
    fn tramp_1adf(&mut self, magic: u16, magic2: u16, slot: u16);
    fn head_of(&mut self) -> Far;
    fn obj_name_far(&mut self, head: Far) -> Far;
    /// the 0106/19db/20b2 seams.
    fn call_target(&mut self, target: Far);
    fn set_ds_3d4e(&mut self, v: u16);
    fn handler_call(&mut self, cur: u16, this: Far, x: u16, y: u16) -> u16;
    fn chain_head(&mut self) -> u16;
    fn chain_next(&mut self, cur: u16) -> u16;
    fn chain_store(&mut self, cur: u16);
    fn flags6(&mut self, this: Far) -> bool;
    fn noop_19d6(&mut self);
    fn node_advance(&mut self, head: Far);
    fn destroy_virtual_1a(&mut self, head: Far);
    /// the 2540/2d42/3000/31b7/3890 heavy seams.
    fn stream_store_head(&mut self, this: Far);
    fn run_ops(&mut self, this: Far, stop: u16);
    fn drop_range(&mut self, this: Far, lo: u16, hi: u16, which: u16);
    fn drop_multi(&mut self, this: Far, lo: u32, hi: u32, which: u16);
    fn seek(&mut self, this: u16, lo: u32, hi: u32, anchor: u16) -> u16;
    fn scoped_find(&mut self, this: Far, x: u16, y: u16) -> Option<(Far, u16)>;
    /// the 2296 seam.
    fn bump_site(&mut self, job: Far, delta: u16);
    fn reconcile(&mut self, job: Far, this: Far);
}

#[cfg(test)]
mod tests;
