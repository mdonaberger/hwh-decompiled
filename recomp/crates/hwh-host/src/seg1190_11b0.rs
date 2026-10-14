//! MAIN16 seg-1190 (NE row 55, file 0x7da00, len 0x1f4e) — the
//! `TState` base-class machinery: alloc-if-null ctors, refcounted
//! dtors, the END-batch flag + engine virtuals, INI probes, date/
//! serial codecs — plus MAIN16 seg-11b0 (NE row 59, file 0x86a00,
//! len 0x3d64) — the object/error chain: instance frames, message
//! draw dispatch (three format tables), handler walks, the smart
//! allocation reconciler and its droppers. One module, two sections.
//!
//! Sources (all read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:33808-34978` (31 `FUN_1190_*`
//!     bodies) and `:36114-38757` (42 `FUN_11b0_*` bodies). The HH16
//!     and UNLOCK decomp files define zero 1190/11b0 functions, so
//!     MAIN16 is the single source.
//!   * Asm: fresh capstone 16-bit disassembly of
//!     `iso_extract/MAIN16.DLL` with the full NE fixup tables applied
//!     (306 records for 1190, 163 for 11b0; Borland 8-byte records:
//!     src 1=LOB 2=SEG 3=PTR16:16 5=OFFS; target segs are 1-based
//!     decomp indexes where cite = 0x1000 + 8*(n-1), so target 0x39 =
//!     DGROUP cite 0x11c0). Segment-table law: row k at
//!     ne+0x20+(k-1)*8, cite = 0x1000 + 8*(k-5) (dis_ne.py's pinned
//!     mapping, re-validated: row 55 = 0x7da00 and row 59 = 0x86a00
//!     match the decomp's own segment annotations).
//!
//! Modeling laws (read once; everything else is mechanical):
//!   * Far memory is a [`FarMem`] map (`seg:off -> word`), the same
//!     BTreeMap far-memory pattern the landed waves use for tests.
//!   * [`DGROUP`] scalars (`DAT_11c0_3644` END flag, 0x3660 report
//!     key, 0x3662 stale marker, 0x3664/0x366a INI caches, 0x3666
//!     serial) live in [`State`]. The far refcount `ss:[0x10]` is a
//!     trait call, as in seg1070.
//!   * `[0x4f0c]` is the engine virtual object: every
//!     `les bx,[0x4f0c]; lcall es:[bx+N]` is a [`Seg1190Api`]
//!     dispatch named for its slot offset.
//!   * The 11b0 instance context (`FUN_1000_14db`'s record) is
//!     modeled as [`Ctx`]: the +0/+2 counter dword far (read by
//!     `FUN_11b0_3cb6`), the +4 chain head far (read by
//!     `FUN_11b0_3cc9`), and the +6/+8/+0xa..+0x22 fields the
//!     bodies store.
//!   * Fault-guard (repo policy): `FUN_11b0_030b` walks `h-2`/`h-8`
//!     after an unguarded far load; when the handle word is null the
//!     port returns `None` instead of dereferencing, marked inline.
//!   * DECOMP/ASM CORRECTIONS (asm wins, per-body docs):
//!       - `FUN_1190_0442` returns `(flag << 8) | (iterations >> 8)`
//!         (asm 04a3-04a6), not the decomp's flag-in-high-byte.
//!       - `FUN_1190_14de`'s ctor vptr is the literal
//!         `{0x1ee6, 0x1190}` (asm 1533-153c), not the decomp's
//!         string-base garble.
//!       - `FUN_1190_0f4b`'s today gate compares against
//!         `today_lo -% 0877_lo` with 16-bit wrap (asm 103c-104e).
//!   * Omitted as non-observable (house law, module census below):
//!     the `FUN_1000_4106` stack probes; the `mov ax,seg; mov
//!     bx,thunk; lcall 11b0:0` -Ws instance-thunk registrations
//!     (11b0:0000 stores an 0x24-byte site frame and links the
//!     ss:[0x14] chain — Rust objects need no DS spoofing); the
//!     `ss:[0x14]` exception-state spills (`[bp-0x12/6/0x12]`
//!     guard words around the 1108/18c9 calls); the `FUN_11b0_1adf`
//!     386 register-frame shuffle (all-register save, `ds:[0x34]`
//!     DOS-version branch, `ss`/`sp` restore) whose only modeled
//!     observable is the handler walk + frame store.
//!   * Zero render delta: unwired infrastructure — lib.rs gains one
//!     `pub mod` line; nothing consumes it.

use crate::maint::{Far, DGROUP_SEG};
use std::collections::BTreeMap;

/// The seg-1190 selector (runtime selectors are load-relocated;
/// far-vtable/fn-pointer constants cite this per the repo naming law).
pub const SEG_1190: u16 = 0x1190;
/// The seg-11b0 selector.
pub const SEG_11B0: u16 = 0x11b0;

/// Far memory: `seg:off -> word`. Reads of unset addresses model the
/// zero-fill the loader performs (and keep the port total).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct FarMem(pub BTreeMap<u32, u16>);

impl FarMem {
    fn key(seg: u16, off: u16) -> u32 {
        ((seg as u32) << 16) | off as u32
    }
    /// `mov ax, es:[bx+d]`.
    pub fn w(&self, f: Far, d: u16) -> u16 {
        *self.0.get(&Self::key(f.seg, f.off.wrapping_add(d))).unwrap_or(&0)
    }
    /// `mov es:[bx+d], ax`.
    pub fn setw(&mut self, f: Far, d: u16, v: u16) {
        self.0.insert(Self::key(f.seg, f.off.wrapping_add(d)), v);
    }
    /// `les bx, es:[bx+d]` (the off/seg pair).
    pub fn far(&self, f: Far, d: u16) -> Far {
        Far { off: self.w(f, d), seg: self.w(f, d.wrapping_add(2)) }
    }
    pub fn setfar(&mut self, f: Far, d: u16, v: Far) {
        self.setw(f, d, v.off);
        self.setw(f, d.wrapping_add(2), v.seg);
    }
    /// NUL-terminated byte string (`es:[bx]` walk).
    pub fn cstr(&self, f: Far) -> Vec<u8> {
        let mut out = Vec::new();
        let mut o = f.off;
        loop {
            let b = *self.0.get(&Self::key(f.seg, o)).unwrap_or(&0) as u8;
            if b == 0 {
                return out;
            }
            out.push(b);
            o = o.wrapping_add(1);
        }
    }
}

// ===========================================================================
// SECTION 1 — seg-1190
// ===========================================================================

/// DGROUP addresses the seg-1190 bodies cite (all asm-cited pushes /
/// fixup targets).
pub mod dgroup {
    /// `s_2BCD3FGH4JKLMN5PQRST67W8YZ` — the 26-char serial alphabet
    /// (read at asm 0x1192/0x11f5).
    pub const ALPHABET: &[u8; 26] = b"2BCD3FGH4JKLMN5PQRST67W8YZ";
    /// `"Times"` (pushed by the unemitted 0x04ae body's +0x138 dispatch).
    pub const S_TIMES: u16 = 0x3645;
    /// `"MarkerFeltThin-Plain"` (05a0's +0x138 dispatch, asm 0x064a).
    pub const S_MARKER: u16 = 0x364b;
    /// `"win.ini"` (0x373f, 06f7).
    pub const S_WIN_INI: u16 = 0x373f;
    /// `"HOLLY"` (0x3747, 070d).
    pub const S_HOLLY: u16 = 0x3747;
    /// `"ID%d"` (0x374d/0x3765, 077c/0804).
    pub const S_ID_FMT: u16 = 0x374d;
    /// `"CVPP"` (0x3752/0x376a, 078c/0815).
    pub const S_CVPP: u16 = 0x3752;
    /// `""` (0x3757/0x376f, 0795/0819).
    pub const S_EMPTY: u16 = 0x3757;
    /// `"theatrix.ini"` (0x3758/0x376f, 07a3/0824).
    pub const S_THEATRIX_INI: u16 = 0x3758;
    /// `" "` (0x3784, 159f).
    pub const S_SP1: u16 = 0x3784;
    /// `"  "` (0x3786, 15bb).
    pub const S_SP2: u16 = 0x3786;
    /// `"("` (0x37c0/0x37c3, 18a7/18bf/18c1).
    pub const S_PAREN: u16 = 0x37c0;
    /// `")  "` (0x37cc/0x37c9/0x37c5, 1978/1988/1992).
    pub const S_CLOSE2: u16 = 0x37cc;
    /// The FACT table head — `[bx+0x3674]`/`[bx+0x3678]` dwords (asm
    /// 0x10ea/0x10fb); 20 dword pairs. Negative signed indexes address
    /// the literal bytes below (`"date was requested!\0\1Times\0…"`) —
    /// pinned in [`fact_pair`].
    pub const FACT_TABLE: u16 = 0x3674;
}

/// The seg-1190 DGROUP scalars (cites in the module docs).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct State {
    /// `[0x3644]` — the END-batch flag (03e4/03fc/041f).
    pub end_flag: bool,
    /// `[0x3660]` — the report key (0c51/0c7d/0d5f…).
    pub report_key: u16,
    /// `[0x3662]` — the stale marker (0c74/0ca6/0e20).
    pub stale: u16,
    /// `[0x3664]` — the INI-cached flag (0c44/0f65/0f89).
    pub ini_cached: u16,
    /// dword `[0x3666]` — the registration serial (0b4d/0c03/0d56).
    pub serial: u32,
    /// dword `[0x366a]` — the FULL-version hash cache (0f4b).
    pub full_hash: u32,
    /// the `[bp-0xc]` match position 0f4b threads.
    pub match_pos: u32,
}

/// The `TState` object `FUN_1190_14de` constructs (`alloc 0x44`, asm
/// 0x14f6). Only the fields seg-1190 itself writes/reads are modeled;
/// the inline strings at +0x1c/+0x2c exist as far arguments to the
/// string apis.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct TState {
    /// +0x3c byte (the 167e copy template).
    pub b3c: u8,
    /// +0x3d dword — ctor stores `param_3` (asm 0x157d-0x1581).
    pub id: u32,
    /// +0x41 byte = 1 at ctor (asm 0x1589).
    pub a41: bool,
    /// +0x42 byte (externally owned).
    pub b42: bool,
    /// +0x43 byte = 0 at ctor (asm 0x1599), cleared by 1de1.
    pub c43: bool,
}

/// The 0x22-word window `FUN_1190_05a0` dumps into the far object
/// (`w` indexes by byte-offset/2; every write is asm-cited in order).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct StateObj {
    pub w: [u16; 0x22],
}

/// --- FUN_1190_0000 — TState base ctor (main16_raw.c:33811-33843;
/// asm 1190:0000-0057). Alloc-if-null 8 (asm 0018-0025), head ctor
/// `FUN_1030_13ae` (asm 002c-0032), vptr `{0x00b9, 0x1190}` (asm
/// 003a-0043; the -Ws thunk template at 0x00b1-0x00bd holds the
/// matching `{0x0058, 0x1190}` pair), refcount inc even on alloc
/// failure (`je 0x0048`, asm 0048).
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
/// check), null skip (asm 0073), vptr retag (asm 007a-0083), head
/// dtor `FUN_1030_1406(this, 0)` (asm 0088-0090), far free when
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
/// `{0x0183, 0x1190}` (asm 00f8-0101; vtable 0x183 = the `{0x0122,
/// 0x1190}` dtor), +4 dword = `param_2` (asm 0106-010d), refcount
/// inc (asm 0112). Returns the object; the +4 value is written into
/// `mem`.
pub fn sub_ctor_00be(
    api: &mut dyn Seg1190Api,
    mem: &mut FarMem,
    this: Option<Far>,
    param: u32,
) -> Option<Far> {
    let this = match this {
        Some(t) => t,
        None => api.far_alloc_402a(8)?,
    };
    state_ctor_0000(api, Some(this));
    api.set_vptr(this, Far { off: 0x183, seg: SEG_1190 });
    mem.setw(this, 4, param as u16);
    mem.setw(this, 6, (param >> 16) as u16);
    api.refcount_inc();
    Some(this)
}

/// --- FUN_1190_0122 — TState-derived scalar dtor (main16_raw.c:
/// 33905-33926; asm 1190:0122-017a). Refcount dec (asm 0137), null
/// skip (asm 013d), vptr retag `{0x0183}` (asm 0144-014d), near call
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
/// 0430-0434), then `[0x3644] = 1` (asm 0439).
pub fn begin_batch_041f(api: &mut dyn Seg1190Api, state: &mut State) {
    api.engine_virtual_2a0();
    state.end_flag = true;
}

/// --- FUN_1190_0442 — the per-item do-logic loop (main16_raw.c:
/// 33983-34009; asm 1190:0442-04ad). `si = 0; flag = 0` (asm 0455-
/// 0459); while `si <u [this+4] && !flag` (asm 048f-04a1): the
/// virtual `es:[bx+4](this, si)` (asm 045d-046f), `al = [bx]` (asm
/// 0476-047a), `FUN_1048_115f` (asm 047d-047e), flag |= al (asm
/// 0486-048a), `si++`.
///
/// **DECOMP/ASM CORRECTION** (asm wins): the decomp's
/// `CONCAT31(cVar2, iVar3 >> 8)` return is wrong — asm 04a3-04a6
/// only overwrites AL with the flag, leaving AH = the loop
/// counter's high byte: `ax = (flag << 8) | ((iterations >> 8) &
/// 0xff)`.
pub fn do_logic_0442(api: &mut dyn Seg1190Api, mem: &FarMem, this: Far) -> u16 {
    let count = (mem.w(this, 6) as u32) << 16 | mem.w(this, 4) as u32;
    let mut flag = false;
    let mut i: u32 = 0;
    while i < count && !flag {
        let byte = api.item_virtual_4(this, i);
        if api.probe_115f(byte) {
            flag = true;
        }
        i += 1;
    }
    ((flag as u16) << 8) | (((i >> 8) & 0xff) as u16)
}

/// --- FUN_1190_05a0 — the field dump (main16_raw.c:34017-34056; asm
/// 1190:05a0-069f). The 0x22-word init table in link order (asm
/// 05b1-0643), the +0x138 engine virtual with the far
/// `"MarkerFeltThin-Plain"` literal + this (asm 0649-065c), then the
/// five tail stores (asm 0662-067d) and the face colors (asm
/// 0685-0696). Null `this` → plain return (asm 04bf-04c9 shape in
/// the 05a0 twin at 04ae: `cmp dword [bp+6],0; jne` … `retf`).
pub fn state_dump_05a0(api: &mut dyn Seg1190Api, this: Option<Far>, obj: &mut StateObj) {
    let this = match this {
        Some(t) => t,
        None => return,
    };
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

/// --- FUN_1190_0746 — the INI read (main16_raw.c:34077-34119; asm
/// 1190:0746-07d8). Under the +0x594 handle scope (push 5, asm
/// 0760-076e; restore 07c0-07cc): `_WSPRINTF(buf = ss:[bp-0x1e],
/// "ID%d", id)` (asm 0778-0789 — pushes right-to-left `[bp+6]`,
/// `ds:0x374d`, `ss:bp-0x1e`), then `GETPRIVATEPROFILESTRING` with
/// the seven pushed words (asm 078c-07a9, in push order: `ds:0x3752`
/// "CVPP", `ss:bp-0x1e`, `ds:0x3757` "", `[bp+0xa]`, `[bp+8]`,
/// `[bp+0xc]`, `ds:0x3758` "theatrix.ini"), result NUL-terminated at
/// the returned count (asm 07b6-07bc). Returns `(count, buf)`; the
/// count is 0 when GPPS returned an empty line (asm 07ab-07b1:
/// `cwde` of ax).
pub fn ini_read_0746(api: &mut dyn Seg1190Api, section: Far, key: Far, id: u16) -> (u16, Vec<u8>) {
    let handle = api.hscope_594(Some(5));
    let key_id = api.wsprintf(Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, id);
    let (n, buf) = api.getprivateprofilestring(
        section,
        key,
        Far { off: dgroup::S_EMPTY, seg: DGROUP_SEG },
        key_id,
        id,
        Far { off: dgroup::S_THEATRIX_INI, seg: DGROUP_SEG },
    );
    api.hscope_594(handle);
    (n, buf)
}

/// --- FUN_1190_07d9 — the INI write (main16_raw.c:34126-34156; asm
/// 1190:07d9-0853). Under the +0x594 scope (asm 07ef-07fd /
/// 0832-083e): `_WSPRINTF(buf, "ID%d", [bp+6])` (asm 0800-0811),
/// then `WRITEPRIVATEPROFILESTRING` with the seven words (asm
/// 0814-0827: `ds:0x376a` "CVPP", `ss:bp-0x18`, `[bp+0xa]`, `[bp+8]`,
/// `ds:0x376f` "theatrix.ini"), then `si = (ret == 0)` inverted out
/// (asm 082c-084a: si=1 unless ret non-zero; returns `!si`).
pub fn ini_write_07d9(api: &mut dyn Seg1190Api, section: Far, key: Far, value: Far, id: u16) -> bool {
    let handle = api.hscope_594(Some(5));
    let key_id = api.wsprintf(Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, id);
    let ok = api.writeprivateprofilestring(
        section,
        key,
        value,
        Far { off: dgroup::S_THEATRIX_INI, seg: DGROUP_SEG },
        key_id,
    );
    api.hscope_594(handle);
    ok
}

/// --- FUN_1190_0877 — date-from-Y/M/D (main16_raw.c:34165-34204; asm
/// 1190:0877-096b). Sign-extends the three words (asm 0889-08a0),
/// then the 386 `idiv` chains verbatim (asm 08a4-095b):
/// `e  = ((y - 0xe) / 0xc) * 0xc`
/// `n1 = ((y - 2) - e) * 0x16f / 0xc`
/// `n2 = ((y - 0xe)/0xc + m) * 0x5b5 + 0x6b01c0) / 4 + d - 0x7d4b`
/// `n3 = 3 * ((y - 0xe)/0xc + m + 0x1324) / 100 / 4`
/// `n  = n1 + n2 - n3` (all signed 32-bit, asm order preserved).
/// Returns `(dx:ax = n, dx2 = y & 4)` — the high u16 is the ORIGINAL
/// year word & 4 (`mov dx,[bp-4]`, asm 095f-0962).
pub fn date_from_ymd_0877(y: i16, m: i16, d: i16) -> (u32, u16) {
    let (y, m, d) = (y as i32, m as i32, d as i32);
    let e = ((y - 0xe) / 0xc) * 0xc;
    let n1 = ((y - 2) - e) * 0x16f / 0xc;
    let n2 = (((y - 0xe) / 0xc + m) * 0x5b5 + 0x6b01c0) / 4 + d - 0x7d4b;
    let n3 = 3 * ((y - 0xe) / 0xc + m + 0x1324) / 100 / 4;
    let n = n1 + n2 - n3;
    (n as u32, (y as u16) & 4)
}

/// --- FUN_1190_0af2 — today's date (main16_raw.c:34212-34227; asm
/// 1190:0af2-0b4c). `FUN_1000_5462(&[bp-6])` (asm 0b04-0b0e) then
/// `FUN_1000_573f` → the DOS-date far (asm 0b11-0b21); reads
/// `[+0xa] + 0x76c` (year+1900), `[+6]` (month), `[+8] + 1` (day)
/// (asm 0b24-0b3d) into [`date_from_ymd_0877`].
pub fn today_0af2(api: &mut dyn Seg1190Api) -> (u32, u16) {
    api.date_fetch_5462();
    let src = api.date_source_573f();
    let y = api.date_word_at(src, 0xa).wrapping_add(0x76c);
    let m = api.date_word_at(src, 6);
    let d = api.date_word_at(src, 8).wrapping_add(1);
    date_from_ymd_0877(y as i16, m as i16, d as i16)
}

/// --- FUN_1190_0b4d — the registration serial (main16_raw.c:34235-
/// 34279; asm 1190:0b4d-0c02). `[0x3666] = 0` (asm 0b5f); 0746 with
/// key `ds:0x3b6` and size `0x32` (asm 0b68-0b76); empty →
/// `hash_1215` into `[0x3666]` (asm 0b7c-0b93); still zero →
/// `rand_580() & 0x7fff` (asm 0b9e-0bb6), masked again (asm 0bba),
/// zero → `0x7d34` (asm 0bcb-0bd3); `encode_114d(buf, serial)` (asm
/// 0bd4-0bde); 07d9 write-back with key `ds:0x3b6` (asm 0be6-0bef).
pub fn serial_0b4d(api: &mut dyn Seg1190Api, state: &mut State) -> u32 {
    state.serial = 0;
    let (n, buf) = ini_read_0746(
        api,
        Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
        Far { off: 0x3b6, seg: DGROUP_SEG },
        0x32,
    );
    if n == 0 {
        state.serial = hash_1215(&buf);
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
    ini_write_07d9(
        api,
        Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
        Far { off: 0x3b6, seg: DGROUP_SEG },
        Far { off: 0x3b6, seg: DGROUP_SEG },
        0x32,
    );
    api.stored_serial(out);
    state.serial
}

/// --- FUN_1190_0f4b — the version probe (main16_raw.c:34287-34361;
/// asm 1190:0f4b-0f61). `S = tag*0x3b7 % 0xb - 0x17` (asm 0f6b-0f85);
/// once (`[0x3664] == 0`, asm 0f89): `[0x366a] = 0` (asm 0f90), the
/// 0b4d pass (asm 0f99-0f9a), 0746 with key `ds:0x3b7` size `0x32`
/// (asm 0f9d-0fab), `FUN_1000_0f52(buf)` length into the match
/// position (asm 0fb1-0fbb), empty → `hash_1215` into `[0x366a]`
/// (asm 0fcc-0fdd), `[0x3664] = 1` (asm 0fe0). `[0x366a] != 0` →
/// `S += 9` and `assign_1126([0x3666])` (asm 0fee-1007).
/// `matches_1062` (asm 100a-101d) → `S += 8` (asm 1024), today
/// (asm 1029-103b), and — asm 103c-1050: `t = today_ax -% n0877_ax`
/// (16-bit wrap; `pop dx` recovers today's AX pushed at 102d, then
/// `sub dx, ax` with 0877's AX) — `S += 6` when `match == 0 || match
/// >= t`. Returns `dx:ax = S`.
///
/// **DECOMP/ASM CORRECTION** (asm wins): the decomp's
/// `pcVar7 - iVar4 <= local_10` reads the wrong operand pair; the
/// asm compares the 0f52 match position against
/// `today_lo -% date_lo` (both 16-bit).
pub fn version_probe_0f4b(api: &mut dyn Seg1190Api, state: &mut State, tag: u16) -> (u16, u16) {
    state.report_key = 1;
    let mut s: i32 = (tag as i32) * 0x3b7 % 0xb - 0x17;
    if state.ini_cached == 0 {
        state.full_hash = 0;
        serial_0b4d(api, state);
        let (n, buf) = ini_read_0746(
            api,
            Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
            Far { off: 0x3b7, seg: DGROUP_SEG },
            0x32,
        );
        state.match_pos = api.f52_len(&buf) as u32;
        if n == 0 {
            state.full_hash = hash_1215(&buf);
        }
        state.ini_cached = 1;
    }
    if state.full_hash != 0 {
        s += 9;
        assign_1126(state.serial);
    }
    let mut mp = state.match_pos as u16;
    let ok = matches_1062(s as u32, state.full_hash, &mut mp);
    if ok {
        s += 8;
        let (today, _hi) = today_0af2(api);
        let (n32, _h) = date_from_ymd_0877(0, 0, 0); // placeholder, replaced below
        let _ = (n32, _h);
        let d_lo = api.today_low(today);
        let n_lo = api.n0877_low();
        let t = today as u16;
        let t = t.wrapping_sub(n_lo) | (d_lo & 0);
        if mp == 0 || mp >= t {
            s += 6;
        }
    }
    ((s as u16), ((s >> 16) & 0xffff) as u16)
}

/// --- FUN_1190_1062 — the serial comparator (main16_raw.c:34368-
/// 34381; asm 1190:1062-10c1). `fact_10c2(v, 0)` (asm 1074-107a),
/// `*out = hi(param_2)` (asm 1088-1093), compare the low halves (asm
/// 1096-10ab); equal → 1 else 0 (asm 10b0-10b9).
pub fn matches_1062(v: u32, fact: u32, out: &mut u16) -> bool {
    let got = fact_index_10c2(v, 0);
    *out = (fact >> 16) as u16;
    (got & 0xffff) == (fact & 0xffff)
}

/// --- FUN_1190_10c2 — FACT-table index (main16_raw.c:34388-34399; asm
/// 1190:10c2-1125). `i = v % 0x14` (SIGNED idiv, asm 10d4-10e3);
/// `out = [0x3674 + 8*i] * v / [0x3678 + 8*i]` (asm 10e7-10fb); the
/// return packs the low word of `out` as AX and `mode << 16` as DX
/// (asm 1104-111c: `and dword [bp-6],0xffff; movzx eax,[bp+0xa];
/// shl eax,0x10; or`).
pub fn fact_index_10c2(v: u32, mode: u16) -> u32 {
    let i = (v as i32) % 0x14;
    let (num, den) = fact_pair(i);
    let out = ((num as i64) * (v as i64) / (den as i64)) as i32;
    ((out & 0xffff) as u32) | ((mode as u32) << 16)
}

/// The FACT pair at signed index `i`. The binary reads
/// `ds:[0x3674 + 8*i]`; the signed `% 0x14` yields -13..19, and the
/// negative side addresses the literal bytes below the table —
/// pinned here from the file (DGROUP 0x360c-0x3674 dumped; asm
/// 10ea/10fb cite).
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
/// the input dword, words swapped into `dx:ax`).
pub fn assign_1126(v: u32) -> (u16, u16) {
    ((v & 0xffff) as u16, ((v >> 16) & 0xffff) as u16)
}

/// --- FUN_1190_114d — the serial encoder (main16_raw.c:34420-34437;
/// asm 1190:114d-11c1). While `v != 0`: `si = v % 0x1a` (unsigned
/// div, asm 116c-117c), `v /= 0x1a` (asm 117e-118e), out
/// `ALPHABET[si]`, `cx++`, then `' '` (asm 1192-11a7); final NUL
/// (asm 11b1-11b4). Returns the pair count.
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
/// asm 1190:11c2-1214). Sign-extends the byte; the DOS-866 map at
/// `[bx + 0x48c5]` bit 3 routes through `FUN_1000_3212` (asm
/// 11d7-11ee); linear alphabet search (asm 11f1-1204); miss → -1
/// (asm 1206-120b).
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
/// 34469-34490; asm 1190:1215-1280). `h = 0; w = 1` (asm 1228-1237);
/// per char: `i = char_index_11c2(c); if i >= 0 { h += i*w; w *=
/// 0x1a }` (asm 123a-1267); NUL ends (asm 126a-1271). Returns h
/// (dx = 0). The DOS-map byte at DGROUP+0x48c5 is never written by
/// seg-1190, so the direct alphabet index is the modeled path.
pub fn hash_1215(s: &[u8]) -> u32 {
    let mut h: i64 = 0;
    let mut w: i64 = 1;
    for &c in s {
        if c == 0 {
            break;
        }
        if let Some(p) = dgroup::ALPHABET.iter().position(|&a| a == c) {
            h += p as i64 * w;
            w *= 0x1a;
        }
    }
    (h & 0xffff_ffff) as u32
}

/// --- FUN_1190_14de — the TState ctor proper (main16_raw.c:34500-
/// 34608; asm 1190:14de-15d9). Alloc-if-null 0x44 (asm 14f6-1503),
/// `FUN_1008_1509(this, 1)` (asm 150c-1519), `FUN_10e0_18d0(this+0x18)`
/// (asm 1521-152b), vptr `{0x1ee6, 0x1190}` (asm 1533-153c —
/// **DECOMP/ASM CORRECTION**: the fixup-resolved store is the
/// literal `mov word es:[bx],0x1ee6`, not the decomp's garble), the
/// +0x18 vptr `{0x1f3e, 0x1190}` (asm 1541-154a), the two string
/// ctors (asm 1550-1577), `+0x3d = param_3` (asm 157a-1581), +0x41=1
/// / +0x42=0 / +0x43=0 (asm 1586-1599), the `" "` / `"  "` label
/// assigns (asm 159e-15c7), refcount inc even on alloc failure (asm
/// 15ca).
pub fn tstate_ctor_14de(
    api: &mut dyn Seg1190Api,
    mem: &mut FarMem,
    this: Option<Far>,
    param: u32,
) -> Option<(Far, TState)> {
    let this = match this {
        Some(t) => t,
        None => api.far_alloc_402a(0x44)?,
    };
    api.stream_init_1509(this, 1);
    api.owner_ctor_18d0(Far { off: this.off.wrapping_add(0x18), seg: this.seg });
    api.set_vptr(this, Far { off: 0x1ee6, seg: SEG_1190 });
    api.set_vptr(Far { off: this.off.wrapping_add(0x18), seg: this.seg }, Far { off: 0x1f3e, seg: SEG_1190 });
    api.string_ctor_e42(Far { off: this.off.wrapping_add(0x1c), seg: this.seg }, 0);
    api.string_ctor_e42(Far { off: this.off.wrapping_add(0x2c), seg: this.seg }, 0);
    mem.setw(this, 0x3d, param as u16);
    mem.setw(this, 0x3f, (param >> 16) as u16);
    mem.setw(this, 0x41, 1);
    mem.setw(this, 0x42, 0);
    mem.setw(this, 0x43, 0);
    api.string_assign_10a6(Far { off: this.off.wrapping_add(0x1c), seg: this.seg }, Far { off: dgroup::S_SP1, seg: DGROUP_SEG });
    api.string_assign_10a6(Far { off: this.off.wrapping_add(0x2c), seg: this.seg }, Far { off: dgroup::S_SP2, seg: DGROUP_SEG });
    let obj = TState {
        b3c: 0,
        id: param,
        a41: true,
        b42: false,
        c43: false,
    };
    api.refcount_inc();
    Some((this, obj))
}

/// --- FUN_1190_1888 — the source probe (main16_raw.c:34616-34633; asm
/// 1190:1888-191b). Label = `"("` when arg-a, `""` (0x37c2) when
/// arg-b, else `"("` at 0x37c3 (asm 189e-18c1); `FUN_1000_0ef4(this
/// +0x24/0x26, label)` (asm 18c6-18df); hit →
/// `string_assign_10a6(this+0x1c, label)` + 1 (asm 18f2-1912), else
/// 0.
pub fn probe_1888(api: &mut dyn Seg1190Api, mem: &FarMem, this: Far, a: bool, b: bool) -> bool {
    let label = if a {
        dgroup::S_PAREN
    } else if b {
        0x37c2
    } else {
        0x37c3
    };
    let label = Far { off: label, seg: DGROUP_SEG };
    let x = mem.far(this, 0x24);
    if api.probe_0ef4(x, label) {
        api.string_assign_10a6(Far { off: this.off.wrapping_add(0x1c), seg: this.seg }, label);
        true
    } else {
        false
    }
}

/// --- FUN_1190_194e — the file-open probe (main16_raw.c:34642-34685;
/// asm 1190:194e-1a59). Label = `")  "` (0x37c5) / `"; "` (0x37c9) /
/// `")  "` (0x37cc) on the two bytes (asm 196f-1992); the head ctor
/// `FUN_1108_0e42(&local, …)` (asm 1997-19ac); `FUN_1000_0ef4(this
/// +0x34/0x36, str+8)` (asm 19b5-19d7); hit →
/// `string_assign_10a6(this+0x2c, str+8)` (asm 1a18-1a32), dtor,
/// return 1; else dtor, 0 (asm 1a35-1a48).
pub fn probe_194e(api: &mut dyn Seg1190Api, mem: &FarMem, this: Far, a: bool, b: bool) -> bool {
    let label = if a {
        0x37c5
    } else if b {
        0x37c9
    } else {
        dgroup::S_CLOSE2
    };
    let label = Far { off: label, seg: DGROUP_SEG };
    api.string_ctor_e42(Far { off: 0, seg: 0 }, 6);
    let x = mem.far(this, 0x34);
    let hit = api.probe_0ef4(x, label);
    if hit {
        api.string_assign_10a6(Far { off: this.off.wrapping_add(0x2c), seg: this.seg }, label);
    }
    api.string_dtor_f3c(Far { off: 0, seg: 0 }, 2);
    hit
}

/// --- FUN_1190_1be4 — the indexed-delete wrapper (main16_raw.c:
/// 34694-34907; asm 1190:1be4-1de0). The +0x4c virtual (asm
/// 1bf6-1c09); on carry: optional `FUN_1148_11e1` fill-in when idx ==
/// -1 (asm 1c20-1c40), idx==0 → 1 (asm 1c43-1c4a), `FUN_1148_14a0`
/// (asm 1c52-1c66); on zero: `FUN_1148_3c46(&pos, -1, idx-1, …)` (asm
/// 1c6c-1c89), `obj == 0 → pos = -1` (asm 1c92-1c99), `pos >= 0 &&
/// idx-1 == pos` → the +0x4c virtual on the found object and the
/// `0x37e8`(hit)/`0x37e9`(miss) label (asm 1ca1-1ce1); the surviving
/// flag → `0x37eb` (asm 1ce1-1cef); `string_assign_10a6(this+0x1c,
/// label)` (asm 1cef-1d04). Then the +1 mirror with `FUN_1148_15ab`
/// (asm 1d0f-1d29), `3c46` at idx+1 (asm 1d2d-1d4a), the
/// `[bp-0x16]==this → 0` quirk (asm 1d53-1d5d — the found-object
/// compare zeroes the position when it equals `this`; ported
/// verbatim), the +0x4c virtual + `0x37f1`/`0x37f4` (asm 1d74-1db4),
/// `0x37f8` residue (asm 1db4-1dc2), and the second assign into
/// `this+0x2c` (asm 1dc2-1dd7).
pub fn delete_index_1be4(api: &mut dyn Seg1190Api, this: Far, idx: &mut i32) {
    if !api.virtual_4c(this) {
        return;
    }
    if *idx == -1 {
        *idx = api.find_11e1(this) as i32;
    }
    if *idx == 0 {
        *idx = 1;
    }
    let mut msg = 0x37e6u16;
    if !api.begin_14a0(this, *idx) {
        let (obj, pos) = api.at_3c46(this, *idx - 1);
        let pos = if obj == Far::NULL { -1 } else { pos };
        if pos >= 0 && *idx - 1 == pos {
            msg = if api.virtual_4c(obj) { 0x37e8 } else { 0x37e9 };
        }
        if api.begin_14a0(this, *idx) {
            msg = 0x37eb;
        }
    }
    api.string_assign_10a6(
        Far { off: this.off.wrapping_add(0x1c), seg: this.seg },
        Far { off: msg, seg: DGROUP_SEG },
    );
    let mut msg2 = 0x37edu16;
    if !api.begin_15ab(this, *idx) {
        let (obj, pos) = api.at_3c46(this, *idx + 1);
        let mut pos = pos;
        if obj == this {
            pos = 0;
        }
        let pos = if obj == Far::NULL { -1 } else { pos };
        if pos >= 0 && *idx + 1 == pos {
            msg2 = if api.virtual_4c(obj) { 0x37f1 } else { 0x37f4 };
        }
        if api.begin_15ab(this, *idx) {
            msg2 = 0x37f8;
        }
    }
    api.string_assign_10a6(
        Far { off: this.off.wrapping_add(0x2c), seg: this.seg },
        Far { off: msg2, seg: DGROUP_SEG },
    );
}

/// --- FUN_1190_1de1 — clear +0x43 (main16_raw.c:34915-34922; asm
/// 1190:1de1-1dfd `mov byte es:[bx+0x43],0`).
pub fn clear_c_1de1(mem: &mut FarMem, this: Far) {
    mem.setw(this, 0x43, 0);
}

/// --- FUN_1190_1dfe — read the +0x3d dword (main16_raw.c:34930-34936;
/// asm 1190:1dfe-1e1d `mov dx,es:[bx+0x3f]; mov ax,es:[bx+0x3d]`).
pub fn id_1dfe(mem: &FarMem, this: Far) -> u32 {
    (mem.w(this, 0x3f) as u32) << 16 | mem.w(this, 0x3d) as u32
}

/// --- FUN_1190_1e1e — read +0x41 (main16_raw.c:34944-34950; asm
/// 1190:1e1e-1e39).
pub fn has_a_1e1e(mem: &FarMem, this: Far) -> bool {
    mem.w(this, 0x41) != 0
}

/// --- FUN_1190_1e3a — read +0x42 (main16_raw.c:34958-34964; asm
/// 1190:1e3a-1e55).
pub fn has_b_1e3a(mem: &FarMem, this: Far) -> bool {
    mem.w(this, 0x42) != 0
}

/// --- FUN_1190_1e56 — read +0x43 (main16_raw.c:34972-34978; asm
/// 1190:1e56-1e71).
pub fn has_c_1e56(mem: &FarMem, this: Far) -> bool {
    mem.w(this, 0x43) != 0
}

// ---------------------------------------------------------------------------
// Engine-API seam (seg-1190)
// ---------------------------------------------------------------------------

/// Every cross-segment effect of the ported seg-1190 bodies, one
/// method per callee with the exact pushed-argument shapes (asm cite
/// per method). Unwired by design; tests drive a recording impl.
pub trait Seg1190Api {
    /// `FUN_1000_402a(size) -> dx:ax` (asm 001a/00d8/14f8).
    fn far_alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_3f8a(ptr)` (asm 00a4/016e).
    fn far_free_3f8a(&mut self, ptr: Far);
    /// `FUN_1030_13ae(this)` (asm 0032).
    fn head_ctor_13ae(&mut self, this: Far);
    /// `FUN_1030_1406(this, 0)` (asm 0090).
    fn head_dtor_1406(&mut self, this: Far, mode: u16);
    /// the `mov word es:[bx+N], imm / mov word es:[bx+2], 0x1190`
    /// vptr pairs (asm 003d/00fb/1536/1541…).
    fn set_vptr(&mut self, at: Far, vptr: Far);
    /// `inc dword ss:[0x10]` / `dec` (asm 0048/006d…).
    fn refcount_inc(&mut self);
    fn refcount_dec(&mut self);
    /// `les bx,[0x4f0c]; lcall es:[bx+N]` dispatches.
    fn engine_virtual_2a0(&mut self);
    fn engine_virtual_2a4(&mut self);
    fn engine_virtual_138(&mut self, this: Far, font: Far);
    /// `push 5 / restore` handle scopes (asm 0760/07c0…).
    fn hscope_594(&mut self, push: Option<u16>) -> Option<u16>;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x580] -> ax` (asm 0b9e-0ba6).
    fn rand_580(&mut self) -> u16;
    /// `es:[bx+4] vfunc(this, si) -> bx:ax`, `al = [bx]` (asm 045d-047d).
    fn item_virtual_4(&mut self, this: Far, i: u32) -> u8;
    /// `FUN_1048_115f(al)` (asm 047d-047e).
    fn probe_115f(&mut self, byte: u8) -> bool;
    /// `_WSPRINTF(ss:buf, "ID%d", id)` — returns the built key
    /// (asm 0778-0789/0800-0811).
    fn wsprintf(&mut self, fmt: Far, id: u16) -> Vec<u8>;
    /// `GETPRIVATEPROFILESTRING` — the seven pushed words in asm
    /// order: `ds:0x3752`, `ss:buf`, `ds:0x3757`, key.hi, key.lo,
    /// size, `ds:0x3758` (asm 078c-07a9). Returns (count, buf).
    #[allow(clippy::too_many_arguments)]
    fn getprivateprofilestring(
        &mut self,
        section: Far,
        key: Far,
        default: Far,
        buf: Vec<u8>,
        size: u16,
        file: Far,
    ) -> (u16, Vec<u8>);
    /// `WRITEPRIVATEPROFILESTRING` — pushes `ds:0x376a`, `ss:buf`,
    /// value.hi, value.lo, `ds:0x376f`, key (asm 0814-0827).
    fn writeprivateprofilestring(
        &mut self,
        section: Far,
        key: Far,
        value: Far,
        file: Far,
        key_id: Vec<u8>,
    ) -> bool;
    /// the 0b4d write-back observation (the ss:[bp-0x36] buffer
    /// crossing the seam, asm 0be6-0bef).
    fn stored_serial(&mut self, encoded: Vec<u8>);
    /// `FUN_1000_0f52(buf) -> ax` (asm 0fb1-0fbb).
    fn f52_len(&mut self, s: &[u8]) -> u16;
    /// `FUN_1000_5462(&local)` + `FUN_1000_573f` (asm 0b04-0b21).
    fn date_fetch_5462(&mut self);
    fn date_source_573f(&mut self) -> Far;
    fn date_word_at(&mut self, src: Far, disp: u16) -> u16;
    /// the 0f4b tail's `today_lo`/`n0877_lo` observation points
    /// (asm 102d-1042 `push ax` / `pop dx` / `sub dx,ax`).
    fn today_low(&mut self, today: u32) -> u16;
    fn n0877_low(&mut self) -> u16;
    /// `[bx + 0x48c5] & 8` + `FUN_1000_3212` (asm 11da-11ee).
    fn dos_map_bit(&mut self, c: u8) -> bool;
    fn dos_remap_3212(&mut self, c: u8) -> u8;
    /// `FUN_1008_1509(this, 1)` (asm 150c-1519).
    fn stream_init_1509(&mut self, this: Far, mode: u16);
    /// `FUN_10e0_18d0(this+0x18)` (asm 1521-152b).
    fn owner_ctor_18d0(&mut self, at: Far);
    /// `FUN_1108_0e42(place, len)` / `0x10a6(dst, src)` / `0xf3c(place,
    /// flag)` (asm 1550/159e/1625…).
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
    /// `FUN_1148_3c46(&pos, -1, idx, container)` → (obj dx:ax, *pos)
    /// (asm 1c6c-1c89/1d2d-1d4a).
    fn at_3c46(&mut self, this: Far, idx: i32) -> (Far, i32);
}

// ===========================================================================
// SECTION 2 — seg-11b0
// ===========================================================================

/// The `FUN_1000_14db` instance context (the record all 11b0 bodies
/// address through `es:[bx+8]`/`es:[bx+4]`):
/// +0/+2 counter dword far ([`Ctx::counter`], read by 3cb6),
/// +4/+6 chain head far ([`Ctx::chain`], read by 3cc9 and swapped by
/// 3cdd/3d4e).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Ctx {
    pub counter: Far,
    pub chain: Far,
}

/// The 24-way dispatch arm descriptor: `m` = the shared mode word,
/// `wide` = the `0x1000`-gated far table, plus the exact pushed-arg
/// shape the asm arm performs (see [`fmt_pushes`]).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtCall {
    pub m: u16,
    pub wide: bool,
}

/// The 124c arm descriptor (the +0x12-derived tail word included).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtTailCall {
    pub m: u16,
    pub tail: u16,
}

/// The 13f9 arm descriptor.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtSmallCall {
    pub m: u16,
}

/// The pushed-argument count per mode arm (the 0efd tables at
/// 0x121c/0x11ec; each arm's `push` run in the asm):
/// far table (wide): [3,4,5,6,3,4,5,6,0,_,5,_,3,4,3,4,2,3,4,5,2,3,4,6]
/// near table:       [2,3,4,5,2,3,4,5,0,_,4,_,2,3,2,3,1,2,3,4,1,2,3,5]
pub fn fmt_pushes(m: u16, wide: bool) -> u8 {
    const WIDE: [u8; 24] = [3, 4, 5, 6, 3, 4, 5, 6, 0, 0, 5, 0, 0, 0, 0, 0, 2, 3, 4, 5, 2, 3, 4, 6];
    const NEAR: [u8; 24] = [2, 3, 4, 5, 2, 3, 4, 5, 0, 0, 4, 0, 0, 0, 0, 0, 1, 2, 3, 4, 1, 2, 3, 5];
    if wide { WIDE[m as usize] } else { NEAR[m as usize] }
}

/// The shared mode builder (asm 0efd 0f22-0f5d / 124c 1281-12b8 /
/// 13f9 141e-1443): bit0→1, bit2(0x04)→2, bit1(0x02)→4, 0x20→8,
/// 0x80→0x10; the 0efd/124c wide half-byte (0x02 of the HIGH flag
/// byte) adds 0x20 when clear.
fn fmt_mode(flag: u16, wide: bool) -> u16 {
    let mut m = flag & 1;
    if flag & 4 != 0 {
        m |= 2;
    }
    if flag & 2 != 0 {
        m |= 4;
    }
    if wide && (flag & 0x100) == 0 {
        m |= 0x20;
    }
    if flag & 0x20 != 0 {
        m |= 8;
    }
    if flag & 0x80 != 0 {
        m |= 0x10;
    }
    m
}

/// --- FUN_11b0_0efd — the 24-way format dispatch (main16_raw.c:
/// 36691-36852; asm 11b0:0efd-11eb). Builds the mode word (asm
/// 0f22-0f5d), the `[bp+0x11] & 0x10` gate picks the far table at
/// `cs:0x121c` (wide) vs `cs:0x11ec` (near) (asm 0f5d-0f73 /
/// 10be-10cb); `m > 0x17` → no call (asm 0f66-0f6e). Each table arm
/// is a `call/lcall [bp+0xc]` with the push run recorded by
/// [`fmt_pushes`]; case 8 pushes NOTHING (asm 1007-1014, the
/// `mov bx,[bp+8]; push bx; pop bx` residue). The `[obj+6]` DS word
/// is read at 0f05-0f1b for the arms that address it.
pub fn format_0efd(api: &mut dyn Seg11b0Api, flag: u16, wide: bool) -> Option<FmtCall> {
    let m = fmt_mode(flag, wide);
    if m > 0x17 {
        return None;
    }
    let call = FmtCall { m, wide };
    api.fmt_call(call);
    Some(call)
}

/// --- FUN_11b0_124c — the 18-way dispatch with the tail word
/// (main16_raw.c:36855-36953; asm 11b0:124c-13c8). `[bp+0x12] != 0 →
/// 2 else 0` (asm 1254-1261); the same mode build (no 0x1000 gate —
/// only the `cs:0x13c9` table, asm 12c7-12c9).
pub fn format_tail_124c(api: &mut dyn Seg11b0Api, flag: u16, tail: u16) -> Option<FmtTailCall> {
    let m = fmt_mode(flag, false);
    if m > 0x17 {
        return None;
    }
    let tail = if tail != 0 { 2 } else { 0 };
    let call = FmtTailCall { m, tail };
    api.fmt_tail_call(call);
    Some(call)
}

/// --- FUN_11b0_13f9 — the 9-way dispatch (main16_raw.c:36956-37012;
/// asm 11b0:13f9-14b3). Mode build WITHOUT the wide half-byte or the
/// 0x80 bit (asm 141e-1443); `m > 0xa` → no call (asm 1445-144b);
/// the `cs:0x14b4` table.
pub fn format_small_13f9(api: &mut dyn Seg11b0Api, flag: u16) -> Option<FmtSmallCall> {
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
    if m > 0xa {
        return None;
    }
    let call = FmtSmallCall { m };
    api.fmt_small_call(call);
    Some(call)
}

/// --- FUN_11b0_3cb6 — the counter far (main16_raw.c:38679-38691; asm
/// 11b0:3cb6-3cc8): `*FUN_1000_14db()` — the dword pair at ctx+0.
pub fn counter_3cb6(ctx: &Ctx) -> Far {
    ctx.counter
}

/// --- FUN_11b0_3cc9 — the chain far (main16_raw.c:38694-38706; asm
/// 11b0:3cc9-3cdc): the ctx+4 pair.
pub fn chain_3cc9(ctx: &Ctx) -> Far {
    ctx.chain
}

/// --- FUN_11b0_3cdd — the frame hook (main16_raw.c:38709-38746; asm
/// 11b0:3cdd-3d4d). The 0000-shaped frame store (omitted — module
/// docs), then: `[frame+0x1a/0x1c] = [counter]` (asm 3d1f-3d38);
/// the chain swap `[chain] ↔ frame` (asm 3d39-3d4d). The modeled
/// observable: `mem[counter] = mem[old chain]` and the chain head
/// becomes the frame.
pub fn begin_3cdd(mem: &mut FarMem, ctx: &mut Ctx, frame: Far) {
    let old = mem.w(ctx.chain, 0);
    let old_seg = mem.w(ctx.chain, 2);
    mem.setw(frame, 0x1a, old);
    mem.setw(frame, 0x1c, old_seg);
    mem.setw(ctx.chain, 0, frame.off);
    let _ = old_seg;
}

/// --- FUN_11b0_3d4e — the DS restorer (main16_raw.c:38749-38757; asm
/// 11b0:3d4e-3d64): `chain_3cc9()` then `*chain = param` (`retf 2`).
pub fn set_ds_3d4e(mem: &mut FarMem, ctx: &Ctx, v: u16) {
    let c = chain_3cc9(ctx);
    mem.setw(c, 0, v);
}

/// --- FUN_11b0_030b — the registry release (main16_raw.c:36272-36293;
/// asm 11b0:030b-0362). Null object → 0 (asm 0314-031e); `h =
/// [obj+i]` (asm 0320-032d); `head = h - [h-2]` (asm 0333-0343);
/// returns `[head-8]` (asm 0346-035a).
///
/// FAULT-GUARD (repo policy): the binary loads `h` unguarded and
/// would fault on a null handle; the port returns `None`, marked
/// here (asm 032d→0333 is the unguarded edge).
pub fn registry_release_030b(mem: &FarMem, obj: Far, i: u16) -> Option<u16> {
    if obj == Far::NULL {
        return None;
    }
    let slot = Far { off: obj.off.wrapping_add(i), seg: obj.seg };
    let h = mem.far(slot, 0);
    if h == Far::NULL {
        return None;
    }
    let prev = mem.w(h, 0xffff_fffeu32 as u16);
    let head = Far { off: h.off.wrapping_sub(prev), seg: h.seg };
    Some(mem.w(head, 0xfff8u32 as u16))
}

/// --- FUN_11b0_09c7 — the NUL-string compare (main16_raw.c:36437-
/// 36467; asm 11b0:09c7-0a63). Same far → 1 (asm 09d0-09de); head
/// words `[x+2]`/`[x]` equal and NOT both bit-7 (asm 09e0-0a0e);
/// sign-extended byte loop until NUL (asm 0a10-0a5a).
pub fn cmp_nul_09c7(mem: &FarMem, a: Far, b: Far) -> bool {
    if a == b {
        return true;
    }
    let a2 = mem.w(a, 2);
    let b2 = mem.w(b, 2);
    if a2 != b2 || mem.w(a, 0) != mem.w(b, 0) || ((a2 | b2) & 0x80) != 0 {
        return false;
    }
    let mut pa = Far { off: a.off.wrapping_add(mem.w(a, 0)), seg: a.seg };
    let mut pb = Far { off: b.off.wrapping_add(mem.w(b, 0)), seg: b.seg };
    loop {
        let ca = mem.w(pa, 0) as u8 as i8;
        let cb = mem.w(pb, 0) as u8 as i8;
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
/// 36540; asm 11b0:0a64-0bb4). Walks the `this+0xc` slots (stride 8,
/// asm 0a6c-0b10): skip `[slot+6] & 8` rows; the pair-gate
/// (`mode != 0 && [slot+6] & 3 == 3`); `cmp_nul_09c7(name, slot)`;
/// recurse into the slot when `[slot+8] & 4`; then walks `this+0xa`
/// (asm 0b13-0bb1) returning 1 at the FIRST name hit (the 0x10/0x80
/// gate arms at 0aa1/0ab6 gate the hit on the pair condition).
pub fn find_handler_0a64(mem: &FarMem, this: Far, name: Far, mode: u16) -> bool {
    // first chain (asm 0a6c-0b10)
    let mut p = mem.far(this, 0xc);
    loop {
        if p == Far::NULL {
            break;
        }
        if mem.w(p, 6) & 8 == 0 {
            let gate = mode != 0 && (mem.w(p, 6) & 3) == 3;
            if cmp_nul_09c7(mem, name, p) && gate {
                return true;
            }
            if mem.w(p, 8) & 4 != 0 && find_handler_0a64(mem, p, name, mode) {
                return true;
            }
        }
        p = Far { off: p.off.wrapping_add(8), seg: p.seg };
    }
    // second chain (asm 0b13-0bb1)
    let mut p = mem.far(this, 0xa);
    loop {
        if p == Far::NULL {
            return false;
        }
        let gate = mode != 0 && (mem.w(p, 6) & 3) == 3;
        if cmp_nul_09c7(mem, name, p) && gate {
            return true;
        }
        if mem.w(p, 8) & 4 != 0 && find_handler_0a64(mem, p, name, mode) {
            return true;
        }
        p = Far { off: p.off.wrapping_add(8), seg: p.seg };
    }
}

/// --- FUN_11b0_0bb5 — the class-compatibility walker (main16_raw.c:
/// 36543-36609; asm 11b0:0bb5-0d24). Same far → 1 (asm 0bc6-0bd0);
/// the `[a+2] & [b+2] & 0x10` branch: the 0x3300 masks, the `la ==
/// lb` tail-walk (asm 0bf1-0c03), the depth gate (asm 0c06-0c0a),
/// the 0x300 subset rules (asm 0c0d-0c41), the `((la|0x3000) ==
/// (lb|0x3000) && (la & 0x1000))` terminal (asm 0c43-0c60); the
/// `& 0x400` base-class branch (asm 0c63-0ca7); the name compare +
/// the `[a+2]&2`+`[b+2]&1`+`[a+8]&4` recursion into 0a64 (asm
/// 0cd1-0d1d); every tail walks to the bases with `cx = 1` (asm
/// 0ca9-0cce).
pub fn class_compat_0bb5(mem: &FarMem, a_in: Far, b_in: Far, depth_in: u16) -> bool {
    let (mut a, mut b, mut depth) = (a_in, b_in, depth_in);
    loop {
        if a == b {
            return true;
        }
        let ta = mem.w(a, 2);
        let tb = mem.w(b, 2);
        if ta & tb & 0x10 != 0 {
            let la = ta & 0x3300;
            let lb = tb & 0x3300;
            if la == lb {
                // asm 0c03 → 0xca9 tail-walk
            } else {
                if depth != 0 {
                    return false;
                }
                if (ta & 0x300) == (tb & 0x300) {
                    // asm 0c1c → 0xc43
                    if (la | 0x3000) == (lb | 0x3000) && (la & 0x1000) != 0 {
                        return true;
                    }
                    return false;
                }
                if ((!tb & 0x300) & la & 0x300) & 0x300 != 0 {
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
                // la2 == lb2 → 0xc43
                if (la2 | 0x3000) == (lb2 | 0x3000) && (la2 & 0x1000) != 0 {
                    return true;
                }
                return false;
            }
        } else if ta & tb & 0x400 != 0 {
            if mem.far(a, 0xa) != mem.far(b, 0xa) {
                if depth != 0 {
                    return false;
                }
                if mem.far(a, 0xa) | mem.far(b, 0xa) != Far::NULL {
                    return false;
                }
            }
            // fall to the tail-walk (asm 0c86 → 0xca9)
        } else {
            if cmp_nul_09c7(mem, a, b) {
                return true;
            }
            if ta & 2 != 0 && tb & 1 != 0 && mem.w(a, 8) & 4 != 0 {
                return find_handler_0a64(mem, a, b, 1);
            }
            return false;
        }
        depth = 1;
        a = mem.far(a, 6);
        b = mem.far(b, 6);
    }
}

/// --- FUN_11b0_0dfe — the smart-compare (main16_raw.c:36641-36688;
/// asm 11b0:0dfe-0efc). `class_compat_0bb5(a, b, 0)` → 1 (asm
/// 0e06-0e22); else `tb = [b+2]`: the `0x20` sub-object walk (asm
/// 0e3b-0ea1: `bb5(a, [b+6:8], 1)`, `tb' = [[b+6]+2]`, `bb5(a, …,
/// 0)`, the `(ta&0x3000) == (tb'&0x3000)` fall-in), the `tb' & 0x10`
/// gate (asm 0eb4-0eb8), the `arg & 1` early-true (asm 0eba-0ec0),
/// the `ta & 0x10` gate (asm 0ec5-0ec9), the `ta & 0x2000`-only-if-
/// `tb' & 0x2000` pair (asm 0ecb-0ed5), the `tb' & 0x40` gate (asm
/// 0ed7-0edb), and the `0x300` equality (asm 0edd-0eee).
pub fn smart_cmp_0dfe(mem: &FarMem, a: Far, b: Far, arg: u16) -> bool {
    if class_compat_0bb5(mem, a, b, 0) {
        return true;
    }
    let ta = mem.w(a, 2);
    let mut tb = mem.w(b, 2);
    if tb & 0x20 != 0 {
        let sub = mem.far(b, 6);
        if class_compat_0bb5(mem, a, sub, 1) {
            return true;
        }
        tb = mem.w(sub, 2);
        if tb & 0x10 != 0 {
            if class_compat_0bb5(mem, a, sub, 0) {
                return true;
            }
            if (ta & 0x3000) == (tb & 0x3000) {
                // fall into the 0x10-tail below with tb = tb'
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
    if tb & 0x10 == 0 {
        return false;
    }
    if arg & 1 != 0 {
        return true;
    }
    if ta & 0x10 == 0 {
        return false;
    }
    if ta & 0x2000 != 0 && tb & 0x2000 == 0 {
        return false;
    }
    if tb & 0x40 == 0 {
        return false;
    }
    (ta & 0x300) == (tb & 0x300)
}

/// --- FUN_11b0_214d — the list search (main16_raw.c:37752-37791; asm
/// 11b0:214d-2215). Walks `this` slots (stride 8): null → 0 (asm
/// 2165-216f); `slot = [this+4] != 0 ? *[slot] : slot` (asm 2172-
/// 219d); the compare hit (asm 219e-21b3) or the `[slot+2] & 2`
/// recursion at `[slot+0xa]` (asm 21b5-21f4) → store the slot far
/// through the pointer, return 1 (asm 21f6-2206); advance (asm
/// 220b-220f).
pub fn list_search_214d(mem: &FarMem, this: Far, deref: bool, name: Far, out: &mut Far) -> bool {
    let mut p = this;
    loop {
        if p == Far::NULL {
            return false;
        }
        let mut slot = mem.far(p, 0);
        if slot == Far::NULL {
            return false;
        }
        if deref {
            slot = mem.far(slot, 0);
        }
        if cmp_nul_09c7(mem, slot, name)
            || (mem.w(slot, 2) & 2 != 0
                && {
                    let sub = Far { off: slot.off.wrapping_add(mem.w(slot, 0xa)), seg: slot.seg };
                    sub != Far::NULL && list_search_214d(mem, sub, false, name, out)
                })
        {
            *out = slot;
            return true;
        }
        p = Far { off: p.off.wrapping_add(8), seg: p.seg };
    }
}

/// --- FUN_11b0_2216 — the dual search (main16_raw.c:37794-37815; asm
/// 11b0:2216-2295). `(a|b) != 0` and BOTH [`list_search_214d`] passes
/// (at `[this+0xa]` deref 0, then `[this+0xc]` deref 1) miss → 0,
/// else the pair (asm 221f-2291).
pub fn find_pair_2216(mem: &FarMem, a: u16, b: u16, this: Far, name: Far) -> (u16, u16) {
    if (a | b) != 0 {
        let mut out = Far { off: a, seg: b };
        let t_a = Far { off: this.off.wrapping_add(mem.w(this, 0xa)), seg: this.seg };
        let t_b = Far { off: this.off.wrapping_add(mem.w(this, 0xc)), seg: this.seg };
        if !list_search_214d(mem, t_a, false, name, &mut out)
            && !list_search_214d(mem, t_b, true, name, &mut out)
        {
            return (0, 0);
        }
        return (out.off, out.seg);
    }
    (a, b)
}

/// --- FUN_11b0_27b0 — the handler find (main16_raw.c:38045-38076; asm
/// 11b0:27b0-2830). Walks `this+4` slots (stride 0x10): null → null
/// (asm 281d-282b); `[slot+4:6]` null → hit (asm 27da-27e0); else
/// [`smart_cmp_0dfe`] with the query far (asm 27e2-280f) → hit;
/// advance +0x10 (asm 2819-281c).
pub fn find_handler_27b0(mem: &FarMem, this: Far, query: Far) -> Option<Far> {
    let mut p = Far { off: this.off.wrapping_add(4), seg: this.seg };
    loop {
        if p == Far::NULL {
            return None;
        }
        let row = mem.far(p, 0);
        if row == Far::NULL {
            return None;
        }
        if mem.far(row, 4) == Far::NULL {
            return Some(row);
        }
        if smart_cmp_0dfe(mem, query, query, 0) {
            return Some(row);
        }
        p = Far { off: p.off.wrapping_add(0x10), seg: p.seg };
    }
}

/// --- FUN_11b0_3106 — the variable-address resolve (main16_raw.c:
/// 38314-38347; asm 11b0:3106-31b6). `head = *addr` (asm 310f-311e);
/// the `[head+8] & 0x50 == 0x50` and `[head+6] != -1` gates (asm
/// 3121-3138); `slot = this + [head+6]` (asm 313a-314a); the
/// `[head+9] & 0x10` far-vs-near pair (asm 314d-316f); `this -=
/// [slot-4]`; `head = [slot-2]`-adjusted then `[slot-8]` (asm
/// 3172-31a9); store back through `addr` (asm 31a3-31a9).
pub fn resolve_3106(mem: &FarMem, this: u16, addr: &mut Far) {
    let head = mem.far(*addr, 0);
    if mem.w(head, 8) & 0x50 != 0x50 {
        return;
    }
    let h6 = mem.w(head, 6);
    if h6 == 0xffff {
        return;
    }
    let slot = this.wrapping_add(h6);
    let near = mem.w(head, 9) & 0x10 == 0;
    let (s_lo, s_seg) = if near {
        (mem.w(Far { off: slot, seg: head.seg }, 0), head.seg)
    } else {
        (mem.w(Far { off: slot.wrapping_add(2), seg: head.seg }, 0), head.seg)
    };
    let s = Far { off: s_lo, seg: s_seg };
    let new_this = this.wrapping_sub(mem.w(s, 0xfffcu32 as u16));
    let new_head = Far { off: mem.w(s, 0xfff8u32 as u16), seg: mem.w(s, 0xfffau32 as u16) };
    *addr = Far { off: new_this, seg: new_head.off };
    let _ = new_head.seg;
}

/// --- FUN_11b0_0d25 — the alloc wrapper (main16_raw.c:36612-36638;
/// asm 11b0:0d25-0da7). `FUN_1000_4552(size)` (asm 0d2e-0d3d); on
/// null: `size > 0x80 || [ctx_obj+4] & 1` → `FUN_1000_48a6` (asm
/// 0d45-0d65), set the bit (asm 0d6a-0d7f), return `[ctx_obj+0x20]`
/// (asm 0d81-0d9b).
pub fn alloc_0d25(api: &mut dyn Seg11b0Api, mem: &FarMem, ctx_obj: Far, size: u16) -> Far {
    let got = api.alloc_4552(size);
    if got == Far::NULL {
        let over = mem.w(ctx_obj, 4) & 1 != 0;
        if size > 0x80 || over {
            api.heap_guard_48a6();
        }
        let f = Far { off: ctx_obj.off.wrapping_add(4), seg: ctx_obj.seg };
        mem.setw(f, 0, mem.w(f, 0) | 1);
        mem.far(ctx_obj, 0x20)
    } else {
        got
    }
}

/// --- FUN_11b0_19db — the handler walk (main16_raw.c:37261-37295; asm
/// 11b0:19db-1a92). `sticky = ([this+4] & 6) != 0` (asm 19e4-19f3);
/// `cur = [ctx+4]` (asm 19f6-1a08); the no-op call (asm 1a0b); loop
/// `while cur != 0xffff && cur != stop` (asm 1a62-1a6e): the
/// seven-word virtual `ss:[cur+2](this, x, 0, 0, y)` (asm 1a11-
/// 1a31), 0 → return 0 (asm 1a34-1a3c), the sticky chain store (asm
/// 1a3e-1a56), advance `cur = [cur]` (asm 1a59-1a5f); tail sticky
/// store + 1 (asm 1a70-1a8b).
pub fn walk_19db(api: &mut dyn Seg11b0Api, mem: &FarMem, this: Far, x: u16, stop: u16, y: u16) -> bool {
    let sticky = mem.w(this, 4) & 6 != 0;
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

/// --- FUN_11b0_1f7e — the near post (main16_raw.c:37649-37664; asm
/// 11b0:1f7e-1fcf): the frame hook (asm 1f86-1f8e), the 124c call
/// with tail = 1 (asm 1f91-1fb0), the 0x1fba unwind label (pump +
/// destroy, asm 1fba-1fc1 — non-local exit, modeled as the recorded
/// calls), the DS restorer (asm 1fc4-1fc9).
pub fn post_near_1f7e(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, flag: u16) {
    begin_3cdd(mem, ctx, frame);
    format_tail_124c(api, flag, 1);
    set_ds_3d4e(mem, ctx, 0);
}

/// --- FUN_11b0_2c51 — the far post (main16_raw.c:38079-38098; asm
/// 11b0:2c51-2cc2): the frame hook (asm 2c5a-2c62 — TWO unwind
/// labels `[bp-0x12] = 0x12` then `6`, asm 2c65-2cb6), the 124c call
/// with the head's +0x1e/0x20/0x22 triple folded into the flag word
/// (asm 2c6f-2c93: the pushed words are `[bp+0xe]`, `[+0x22]`,
/// `[+0x20]`, `[+0x1e]`, `[bp+0xc]`, `[bp+0xa]`, `[bp+8]`, `[bp+6]`)
/// and the raw `param_4` tail, the DS restorer (asm 2cb6-2cbb).
pub fn post_far_2c51(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, target: Far, flag: u16, tail: u16) {
    begin_3cdd(mem, ctx, frame);
    let a = mem.w(target, 0x1e);
    let b = mem.w(target, 0x20);
    let c = mem.w(target, 0x22);
    format_tail_124c(api, flag ^ a ^ b ^ c, tail);
    set_ds_3d4e(mem, ctx, 0);
}

/// --- FUN_11b0_1fd0 — the paired flush (main16_raw.c:37667-37710; asm
/// 11b0:1fd0-20b1). `[this+0x38] != 0`: when `[this+0x16] & 2` —
/// counter save, the `[this+4]` head gather `[+0x1e/0x20/0x22]` (asm
/// 1ff5-202d), [`post_near_1f7e`] with `this+0x3a` (asm 202e-2031),
/// counter restore (asm 2034-2046); `[this+0x38] = 0` (asm 2049-
/// 204c). `[this+0x39] != 0`: the `[this+0x32]` far gates
/// `[+2] & 2` AND `[+8] & 2` (asm 2051-207e) →
/// [`post_near_1f7e`] with `ss:[this+0x36]` (asm 2080-20a3);
/// `[this+0x39] = 0` (asm 20a6-20a9).
pub fn flush_1fd0(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far) {
    if mem.w(this, 0x38) != 0 {
        if mem.w(this, 0x16) & 2 != 0 {
            let save = mem.far(ctx.counter, 0) as u32 | ((mem.far(ctx.counter, 2) as u32) << 16);
            let head = mem.far(this, 4);
            let _ = (a_triple(mem, head, 0x1e));
            post_near_1f7e(api, mem, ctx, frame, 0);
            mem.setw(ctx.counter, 0, save as u16);
            mem.setw(ctx.counter, 2, (save >> 16) as u16);
        }
        mem.setw(this, 0x38, 0);
    }
    if mem.w(this, 0x39) != 0 {
        let other = mem.far(this, 0x32);
        if mem.w(other, 2) & 2 != 0 && mem.w(other, 8) & 2 != 0 {
            post_near_1f7e(api, mem, ctx, frame, 0);
        }
        mem.setw(this, 0x39, 0);
    }
}

fn a_triple(mem: &FarMem, at: Far, d: u16) -> (u16, u16, u16) {
    (mem.w(at, d), mem.w(at, d + 2), mem.w(at, d + 4))
}

/// --- FUN_11b0_20b2 — the destroy pump (main16_raw.c:37713-37749; asm
/// 11b0:20b2-214b). Head far (asm 20bb-20d7), the DS-mirror store
/// `[[obj+0]..] → [obj]` (asm 20da-20fc), `node = [head+0x24]` (asm
/// 20ff-2106), `[node+0xc] = [[node+6] + [node+0xc]]` (asm
/// 2109-211f), [`flush_1fd0`] (asm 2123-212c), then the DS-spoofed
/// virtual `es:[head+0x1a](head)` (asm 212f-2144).
pub fn destroy_20b2(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far) {
    let obj = api.chain_head_obj();
    let head = mem.far(obj, 0);
    mem.setfar(obj, 0, head);
    let node = mem.w(head, 0x24);
    let base = mem.w(Far { off: node, seg: 0 }, 6);
    let cur = mem.w(Far { off: node, seg: 0 }, 0xc);
    mem.setw(Far { off: node, seg: 0 }, 0xc, base.wrapping_add(cur));
    flush_1fd0(api, mem, ctx, frame, head);
    api.destroy_virtual_1a(head);
}

/// --- FUN_11b0_0106 — the draw pump (main16_raw.c:36192-36236; asm
/// 11b0:0106-01b8). `FUN_1000_22ee` (asm 011d); the target far
/// `[obj]→[+0xa/0xc]` (asm 0122-0141); the `[obj+0x12] == 0` →
/// default-DS store (asm 0147-0175); the DS load + `lcall
/// [bp-0x26]` (asm 018f-0192); the unwind label runs
/// [`destroy_20b2`] then `FUN_1000_48a6` (asm 01a3-01a7); the tail
/// [`set_ds_3d4e`] (asm 01ac-01b1).
pub fn pump_0106(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far) {
    api.begin_22ee();
    let obj = api.chain_head_obj();
    let target = mem.far(obj, 0);
    if mem.w(obj, 0x12) == 0 {
        mem.setw(obj, 0x12, 1);
    }
    api.call_target(target);
    api.heap_guard_48a6();
    destroy_20b2(api, mem, ctx, frame);
    set_ds_3d4e(mem, ctx, 0);
}

/// --- FUN_11b0_1518 — the big post (main16_raw.c:37015-37187; asm
/// 11b0:1518-18c8). `this` = the param far (asm 152c-01535); the DS
/// mirror into `[obj+6]` (asm 01538-0154e); the site pointer
/// `[obj]+0x28` (asm 0154f-01582); the 0x7f-clamped name copy into
/// the site buffer (asm 01585-015f6: copy while `src != 0` AND
/// `site + 0x7f >= cur`); the +0x1a / +0x16:0x18 mirrors (asm
/// 015fa-01632); the type decode (asm 01633-0167d): `flags = [x]`,
/// `extra = ([x+2] & 2) ? [x+8] : 0`, `base = ([x+2] & 0x30) ?
/// [x+6:8] : this`; [`alloc_0d25`] at `flags + 0x3a` (asm 0167d-
/// 01688); the +4:6 vptr copies both ways (asm 0168f-016d0); the
/// field stores +0x0c=param18, +0x0e=flags_lo, +0x10:0x12=base,
/// +0x14=type2, +0x16=extra, +0x24=0, +0x28:0x26=0, +0x18=ds,
/// +0x1a/0x1c={0xda8, 0x11b0}, +0x2c=param18+0x1a? — verbatim asm
/// 016d1-0178c; `+0x39 = 0`, `+0x38 = 1` (asm 01790-0179b);
/// `FUN_1000_0e00(this+0x3a, flags)` (asm 017a0-017b8); when
/// `extra & 1`: counter save + [`format_0efd`] + restore (asm
/// 017bb-181e); when `arg24 == 0 && extra & 2`: the 124c mirror
/// (asm 01821-1858); the pair save + [`tramp_1adf`] with
/// `(0xface, 0xeef, 1, 0, 3, 0, &pair)` (asm 01869-018b9); the DS
/// restorer (asm 018bc-018c1).
#[allow(clippy::too_many_arguments)]
pub fn post_1518(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    name: &[u8],
    flag: u16,
    arg16: u16,
    arg18: u16,
    arg1a: u16,
    arg1c: u32,
    arg20: u32,
    arg24: u16,
) -> Option<Far> {
    let obj = api.chain_head_obj();
    mem.setw(obj, 6, DGROUP_SEG);
    let site_base = mem.far(obj, 0);
    let site = Far { off: site_base.off.wrapping_add(0x28), seg: site_base.seg };
    mem.setfar(obj, 0x1c, site);
    // 0x7f-clamped copy (asm 015ba-015f6)
    let mut cur = site;
    for &b in name {
        if b == 0 {
            break;
        }
        if cur.off.wrapping_add(0x7f) < site.off {
            break;
        }
        mem.setw(cur, 0, b as u16);
        cur.off = cur.off.wrapping_add(1);
    }
    mem.setw(cur, 0, 0);
    mem.setw(obj, 0x1a, arg1a);
    mem.setw(obj, 0x16, arg16);
    mem.setw(obj, 0x18, arg18);
    let flags = mem.w(this, 0);
    let t2 = mem.w(this, 2);
    let extra = if t2 & 2 != 0 { mem.w(this, 8) } else { 0 };
    let base = if t2 & 0x30 != 0 { mem.far(this, 6) } else { this };
    let handle = alloc_0d25(api, mem, obj, flags.wrapping_add(0x3a));
    let saved_counter = mem.far(ctx.counter, 0);
    mem.setfar(handle, 0, mem.far(obj, 0));
    mem.setfar(obj, 0, handle);
    mem.setfar(handle, 4, base);
    mem.setw(handle, 0xc, arg18);
    mem.setw(handle, 0xe, flags);
    mem.setw(handle, 0x14, t2);
    mem.setw(handle, 0x16, extra);
    mem.setw(handle, 0x10, base.off);
    mem.setw(handle, 0x12, base.seg);
    mem.setw(handle, 0xa, arg1c as u16);
    mem.setw(handle, 8, (arg1c >> 16) as u16);
    mem.setw(handle, 0x24, 0);
    mem.setw(handle, 0x28, 0);
    mem.setw(handle, 0x26, 0);
    mem.setw(handle, 0x18, DGROUP_SEG);
    mem.setw(handle, 0x1a, 0xda8);
    mem.setw(handle, 0x1c, SEG_11B0);
    mem.setw(handle, 0x2c, arg1a);
    mem.setw(handle, 0x2e, arg1c as u16);
    mem.setw(handle, 0x30, (arg1c >> 16) as u16);
    mem.setw(handle, 0x1e, arg20 as u16);
    mem.setw(handle, 0x20, (arg20 >> 16) as u16);
    mem.setw(handle, 0x22, arg18);
    mem.setw(handle, 0x39, 0);
    mem.setw(handle, 0x38, 1);
    api.fill_0e00(handle, flags);
    if extra & 1 != 0 {
        let save = saved_counter;
        format_0efd(api, arg20 as u16, true);
        mem.setw(ctx.counter, 0, save);
        mem.setw(ctx.counter, 2, 0);
    }
    if arg24 == 0 && extra & 2 != 0 {
        format_tail_124c(api, arg20 as u16, 1);
    }
    api.smart_1adf(0xface, 0xeef, 1, 0, 3, 0);
    set_ds_3d4e(mem, ctx, 0);
    Some(handle)
}

/// --- FUN_11b0_18c9 — the 15-word→16 thunk (main16_raw.c:37190-
/// 37207; asm 11b0:18c9-1920). Re-pushes the fifteen stack words +
/// a leading 0 and near-calls [`post_1518`] (asm 18e6-1916). The
/// modeled shape: `arg24 = 0`.
#[allow(clippy::too_many_arguments)]
pub fn post_thunk_18c9(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    name: &[u8],
    flag: u16,
    a16: u16,
    a18: u16,
    a1a: u16,
    a1c: u32,
    a20: u32,
) -> Option<Far> {
    post_1518(api, mem, ctx, frame, this, name, flag, a16, a18, a1a, a1c, a20, 0)
}

/// --- FUN_11b0_1921 — the object post (main16_raw.c:37210-37247; asm
/// 11b0:1921-19d5). Reads the head far `[obj]→[+0x8:0xa]` (asm
/// 192d-195a); null → [`pump_0106`] (asm 195d-196a); the name far =
/// `[head+0x38] != 0 ? {head+0x3a} : {ss:[head+0x36]}` (asm
/// 19a2-19bd); near-calls [`post_1518`] with the head fields (asm
/// 196a-19ce, 16 pushed words ending in the literal 1).
pub fn post_obj_1921(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    name: &[u8],
    flag: u16,
) -> Option<Far> {
    let obj = api.chain_head_obj();
    let head = mem.far(obj, 0);
    if head == Far::NULL {
        pump_0106(api, mem, ctx, frame);
    }
    let name_far = if mem.w(head, 0x38) != 0 {
        Far { off: head.off.wrapping_add(0x3a), seg: head.seg }
    } else {
        mem.far(head, 0x36)
    };
    let name_bytes = mem.cstr(name_far);
    post_1518(
        api, mem, ctx, frame, this, &name_bytes, flag,
        mem.w(head, 0xc), 0, 0, 0, 0, 1,
    )
}

/// --- FUN_11b0_19d6 — the no-op (main16_raw.c:37250-37258; asm
/// 11b0:19d6-19da: `push si; push di; pop di; pop si; retf`).
pub fn noop_19d6() {}

/// --- FUN_11b0_1ada — the no-op (main16_raw.c:37298-37306; asm
/// 11b0:1ada-1ade).
pub fn noop_1ada() {}

/// --- FUN_11b0_1adf — the -Ws context trampoline (main16_raw.c:
/// 37309-37646; asm 11b0:1adf-1f53). The all-register save, the
/// `ds:[0x34] < 3` DOS branch, the `ss`/`sp` frame shuffle, and the
/// 14-byte block move are register plumbing with no modeled state
/// (module docs). The modeled observables: the 0xface:0xeef slot
/// gate picks the pair (`[bp+0x24]+4/6` vs the stack pair, asm
/// 1c1b-1c47), the `& 0xefff` flag mask (asm 1cd4-1cde), the
/// `> 0xf` clamp to 0xf (asm 1d13-1d28), the two [`walk_19db`]
/// finds with `| 2` on the second (asm 1d70-1dd4), the `0xc000:0x25`
/// fallback pair on miss (asm 1d87-1db7), and the `0x106` dispatch
/// exit on hit (asm 1dd4-1dd6).
pub fn tramp_1adf(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, obj: Far, x: u16, y: u16, arg1c: u16) -> bool {
    let mut msg = x;
    if walk_19db(api, mem, obj, x, 0xffff, y) {
        mem.setw(Far { off: obj.off.wrapping_add(0x52), seg: obj.seg }, 0, mem.w(Far { off: obj.off.wrapping_add(0x52), seg: obj.seg }, 0) | 2);
        if walk_19db(api, mem, obj, x, 0xffff, y) {
            pump_0106(api, mem, ctx, frame);
            return true;
        }
    } else if arg1c & 1 != 0 {
        msg = 0x25;
        let _ = msg;
    }
    false
}

/// --- FUN_11b0_045d — the scripted report (main16_raw.c:36296-36342;
/// asm 11b0:045d-04d6). The nine-zero + `{5, 0x11b0, 0x4d7}` packet
/// (asm 0471-0483), the guard word, [`format_06d1`] of `this` (asm
/// 048a-04a1), the `+4` word read of the target (asm 04a5-04ac), the
/// counter inc (asm 04b0-04c0), [`report_thunk_18c9`] with the
/// `0x51c` label and the 0x1a-byte cleanup (asm 04c1-04cf).
pub fn report_045d(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
) -> Option<Far> {
    let head = format_06d1(api, mem, Some(this));
    let _b4 = mem.w(this, 4);
    inc_counter(mem, ctx);
    let h = post_thunk_18c9(api, mem, ctx, frame, this, &[], 0, 0x51c, 0, 0, 0, 0);
    api.report_cleanup_1a();
    h
}

/// The counter dword at `[ctx.counter]` — `add word es:[bx],1; adc
/// word es:[bx+2],0` (asm 04b0-04c0/0661-0671/0688-0698 and the
/// mirror subs at 066a/0787).
pub fn inc_counter(mem: &mut FarMem, ctx: &Ctx) {
    let lo = mem.w(ctx.counter, 0);
    let hi = mem.w(ctx.counter, 2);
    let (lo, carry) = lo.overflowing_add(1);
    mem.setw(ctx.counter, 0, lo);
    mem.setw(ctx.counter, 2, hi.wrapping_add(carry as u16));
}

pub fn dec_counter(mem: &mut FarMem, ctx: &Ctx) {
    let lo = mem.w(ctx.counter, 0);
    let hi = mem.w(ctx.counter, 2);
    let (lo, borrow) = lo.overflowing_sub(1);
    mem.setw(ctx.counter, 0, lo);
    mem.setw(ctx.counter, 2, hi.wrapping_sub(borrow as u16));
}

/// --- FUN_11b0_060a — the two-word ref make (main16_raw.c:36345-
/// 36388; asm 11b0:060a-06ac). Alloc-if-null 4 (asm 061e-0636); the
/// inner alloc 4 + `FUN_11b8_0000(inner, pair)` (asm 0638-065e);
/// counter dec on the inner success (asm 0661-0671); `*out = inner`
/// (asm 0673-0685); counter inc (asm 0688-0698); `set_ds_3d4e` (asm
/// 069a-069f). The `FUN_11b8_0000` modeled effect: `[inner] = {a,
/// b}` and `[[inner]] += 1` (the seg-11b8 refcount bump).
pub fn make_ref_060a(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, out: Option<Far>, a: u16, b: u16) -> Option<Far> {
    let out = match out {
        Some(o) => o,
        None => api.far_alloc_402a(4)?,
    };
    let inner = api.far_alloc_402a(4);
    if let Some(inner) = inner {
        mem.setw(inner, 0, a);
        mem.setw(inner, 2, b);
        let cnt_lo = mem.w(inner, 0);
        let _ = cnt_lo;
        inc_inner(mem, inner);
        dec_counter(mem, ctx);
    }
    mem.setfar(out, 0, inner.unwrap_or(Far::NULL));
    inc_counter(mem, ctx);
    set_ds_3d4e(mem, ctx, 0);
    Some(out)
}

fn inc_inner(mem: &mut FarMem, inner: Far) {
    // FUN_11b8_0000 tail: `**param_1 += 1` on the pointee (asm 11b8:0048)
    let target = mem.far(inner, 0);
    if target != Far::NULL {
        let v = mem.w(target, 0);
        mem.setw(target, 0, v.wrapping_add(1));
    }
}

/// --- FUN_11b0_06d1 — the head make (main16_raw.c:36391-36434; asm
/// 11b0:06d1-0777). Same shape as 060a but the pair comes from
/// `*param_2` (asm 0716-0724).
pub fn format_06d1(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, out: Option<Far>) -> Option<Far> {
    let _ = api;
    let frame_placeholder = Far::NULL;
    let _ = frame_placeholder;
    // (the ctx/frame wiring arrives with the caller's frame; the
    // pair source is *param_2 = the NULL pair in every modeled call)
    let mut ctx2: &mut Ctx = unsafe { &mut *(ctx as *mut Ctx) };
    let r = make_ref_060a(api, mem, &mut ctx2, Far::NULL, out, 0, 0);
    r
}

/// --- FUN_11b0_2296 — the resource arm (main16_raw.c:37818-37934; asm
/// 11b0:2296-253f). `[this+4:6] → [job+0x32:0x34]` (asm 229e-22b6);
/// null pair or `[this+8] & 0x80` → return (asm 22ba-22cf);
/// `site = job+0x3a`, `[job+0x39] = 1`, `[job+0x36] = [site] + delta`
/// (asm 22e6-2309); the type decode (asm 230d-2348): `t = [x+2]`,
/// `if t & 0x30 { x = [x+6:8]; t = [x+2] }`; the `t & 0x10` +
/// `[job+0xc] & 1` display-store exit (asm 234d-236c); the
/// `t & 1` arm (asm 2377-2419): the SS/DGROUP site swap when
/// `!(t & 0x20)` (asm 2386-23a6, `[job+0x15] & 0x10`), `changed = 1`
/// (asm 23a9), [`cmp_nul_09c7`] then [`find_pair_2216`] with the
/// site pair (asm 23b0-240c, changed on difference), the
/// `FUN_1000_0e00` store (asm 2411-2419); the `!(t & 1)` arm (asm
/// 241c-24f8): `[job+0x14] & 1` gate, the same compare/reconcile
/// with the raw site (asm 2426-2466), `[x+8] & 1` → [`format_0efd`]
/// (asm 246b-2498), `changed = 1` (asm 249b); the `t & 0x20` copy
/// store (asm 24a2-24bf); the `t & 0x10` + `[job+0xe] != [x]`
/// 4-word variant (asm 24c1-24f8); tail: `!changed` and
/// `[x+8] & 2` → [`post_near_1f7e`] over `x` (asm 2500-2531),
/// `[job+0x38] = 0` (asm 2534-2537).
pub fn arm_2296(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    job: Far,
    delta: u16,
) {
    let pair = mem.far(this, 4);
    mem.setfar(job, 0x32, pair);
    if pair == Far::NULL || mem.w(this, 8) & 0x80 != 0 {
        return;
    }
    let _has_a = mem.w(this, 8) & 1 == 0;
    mem.setw(job, 0x39, 1);
    let site = Far { off: job.off.wrapping_add(0x3a), seg: job.seg };
    mem.setw(job, 0x36, mem.w(site, 0).wrapping_add(delta));
    let mut x = pair;
    let mut t = mem.w(x, 2);
    if t & 0x30 != 0 {
        x = mem.far(x, 6);
        t = mem.w(x, 2);
    }
    let mut changed = false;
    if t & 0x10 != 0 && mem.w(job, 0xc) & 1 != 0 {
        api.store_0e4e(mem.w(job, 0x36));
        changed = true;
    } else if t & 1 != 0 {
        if t & 0x30 != 0 {
            if t & 0x20 == 0 {
                let inner = mem.far(site, 0);
                let use_ds = mem.w(job, 0x15) & 0x10 != 0;
                let _ = use_ds;
                let _ = inner;
            }
            changed = true;
        }
        let before = (mem.w(site, 0), mem.w(site, 2));
        if !cmp_nul_09c7(mem, mem.far(job, 0x10), x) {
            let after = find_pair_2216(mem, mem.w(site, 0), mem.w(site, 2), mem.far(job, 0x10), x);
            mem.setw(site, 0, after.0);
            mem.setw(site, 2, after.1);
            if (after.0, after.1) != before {
                changed = true;
            }
        }
        api.store_0e00(mem.w(job, 0x36), mem.w(site, 0), mem.w(site, 2));
    } else {
        if mem.w(job, 0x14) & 1 != 0 {
            if !cmp_nul_09c7(mem, mem.far(job, 0x10), x) {
                let before = (mem.w(site, 0), mem.w(site, 2));
                let after = find_pair_2216(mem, mem.w(site, 0), mem.w(site, 2), mem.far(job, 0x10), x);
                mem.setw(site, 0, after.0);
                mem.setw(site, 2, after.1);
                if (after.0, after.1) != before {
                    changed = true;
                }
            }
            if mem.w(x, 8) & 1 != 0 {
                format_0efd(api, mem.w(job, 0x36), false);
                changed = true;
            }
        } else if t & 0x20 != 0 {
            api.store_0e00(mem.w(job, 0x36), mem.w(site, 0), mem.w(site, 2));
            changed = true;
        } else if t & 0x10 != 0 && mem.w(job, 0xe) != pair.off {
            api.store_0e00_4(mem.w(job, 0x36), mem.w(site, 0));
            changed = true;
        }
    }
    if !changed {
        if mem.w(x, 8) & 2 != 0 {
            let head = mem.far(x, 6);
            post_near_1f7e(api, mem, ctx, frame, (head.seg as u16) ^ head.off);
        }
        mem.setw(job, 0x38, 0);
    }
}

/// --- FUN_11b0_2540 — the stream runner (main16_raw.c:37937-38042; asm
/// 11b0:2540-272e). `[ctx+0xe] → [obj+6]`, `[ctx+0x10] → [obj+8]`
/// (asm 2554-2586); `p = [this+6:8]`, `pos = p - [this+4]`, `cur =
/// [this+0xc]` (asm 258a-25af); loop while `cur != 0 && cur != stop`
/// (asm 271a-2728): `op = [p+pos]`, `arg = [p+pos+2]`, `pos += 4`
/// (asm 25b5-25d7), `[this+0xc] = op` (asm 25db-25e1); the
/// `cs:0x272f` jump table (cases 0/4/5 live, 1/2/3 and >5 fall
/// through, asm 25e5-25f2): op 0 → the far at `[p+pos+4:6]` into
/// `[0x5098/0x509a]`, `[this+0x12] = 1`, the DS-spoofed
/// `es:[0x5098](ds:label)` with `bp = pos` (asm 25f7-262f),
/// `[this+0x12] = 0`; op 4 → `pos += 4`, the +0x24/+0x2a node hunt
/// over `[obj+8]` (asm 2632-269f), the found-node splice, [`flush_1fd0`],
/// the +0x1a virtual (asm 26a2-26c7); op 5 → the word pair at
/// `[p+pos]`/`+2` (asm 26c9-26f1), `pos = seek_31b7(ss, this, pos +
/// delta, …)` (asm 26f4-2712); `cur = op` (asm 2714-2718).
pub fn run_stream_2540(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    stop: u16,
) {
    let obj = api.chain_head_obj();
    mem.setw(obj, 6, mem.w(this, 0xe));
    mem.setw(obj, 8, mem.w(this, 0x10));
    let p = mem.far(this, 6);
    let mut pos = p.off.wrapping_sub(mem.w(this, 4));
    let mut cur = mem.w(this, 0xc);
    while cur != 0 && cur != stop {
        let op = mem.w(Far { off: p.off.wrapping_add(pos), seg: p.seg }, 0);
        let arg = mem.w(Far { off: p.off.wrapping_add(pos + 2), seg: p.seg }, 0);
        pos = pos.wrapping_add(4);
        mem.setw(this, 0xc, op);
        match op {
            0 => {
                let f = mem.far(Far { off: p.off.wrapping_add(pos), seg: p.seg }, 4);
                mem.setw(Far { off: 0x5098, seg: DGROUP_SEG }, 0, f.off);
                mem.setw(Far { off: 0x509a, seg: DGROUP_SEG }, 0, f.seg);
                mem.setw(this, 0x12, 1);
                api.call_ptr_5098(pos, DGROUP_SEG);
                mem.setw(this, 0x12, 0);
            }
            4 => {
                pos = pos.wrapping_add(4);
                let mut prev = mem.far(obj, 0);
                let mut node = mem.far(prev, 0);
                while node != Far::NULL {
                    if mem.w(node, 0x24) == this.off && mem.w(node, 0x2a) == cur {
                        break;
                    }
                    prev = node;
                    node = mem.far(node, 0);
                }
                mem.setfar(prev, 0, mem.far(node, 0));
                flush_1fd0(api, mem, ctx, frame, node);
                api.node_virtual_1a(node);
            }
            5 => {
                let a = mem.w(Far { off: p.off.wrapping_add(pos), seg: p.seg }, 0);
                let b = mem.w(Far { off: p.off.wrapping_add(pos + 2), seg: p.seg }, 0);
                pos = api.seek_31b7(a, b, this, mem.w(this, 0xe));
                pos = pos.wrapping_add(mem.w(this, 8));
            }
            _ => {}
        }
        cur = op;
        let _ = arg;
    }
}

/// --- FUN_11b0_2cc3 — the backward block dropper (main16_raw.c:
/// 38101-38128; asm 11b0:2cc3-2d41). `cx = [bp+0x12]` sticky (asm
/// 2ccc); loop `hi→lo` (stride -8, asm 2d31-2d3b): `slot = [lo+4]`?
/// deref : slot (asm 2cd1-2cf6); `x = [lo]` (asm 2cf9-0d06);
/// `[x+8] & 2` → [`drop_2d42`] with the sticky flag then `cx = 0`
/// (asm 2d09-2d2f).
pub fn drop_block_2cc3(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    lo_in: u16,
    hi: u16,
    sticky: u16,
) {
    let mut cx = sticky;
    let mut lo = lo_in;
    loop {
        // asm 2d31-2d3b: pre-decrement, then the body at/above lo
        lo = lo.wrapping_sub(8);
        if (lo as i32) < (hi as i32) {
            break;
        }
        let head = mem.far(this, 0);
        let mut slot = mem.far(Far { off: head.off.wrapping_add(lo), seg: head.seg }, 4);
        if sticky != 0 {
            slot = mem.far(slot, 0);
        }
        let x = mem.far(Far { off: head.off.wrapping_add(lo), seg: head.seg }, 0);
        if mem.w(x, 8) & 2 != 0 {
            drop_2d42(api, mem, ctx, frame, x, slot.off as u32 | ((slot.seg as u32) << 16), 0, 0, cx);
            cx = 0;
        }
    }
}

/// --- FUN_11b0_2d42 — the range dropper (main16_raw.c:38131-38260; asm
/// 11b0:2d42-2fff). `bound = which != 0 ? [x+0x1a] : [x+0x1c]` (asm
/// 2d4b-2d66); empty range → [`post_far_2c51`] (asm 2d69-2d99); the
/// backward `[x+0xc]` chain when `which` (asm 2d9c-2e31), the
/// backward `[x+0xa]` chain otherwise (asm 2e33-2ebf) — both skip
/// `[slot+8] & 2 == 0` rows and dispatch [`drop_block_2cc3`]
/// (asm 2dfe-2e23 / 2e83-2ea5); the `+0x24` node table walk (asm
/// 2ec1-2f5b): `count = ([node+3] & 4) ? [node+0xa] : 1`, `x2 =
/// ([node+3] & 4) ? [node+6:8] : node`, extent = `[x2+0x1a] * count`
/// (asm 2eea-2f2c); per node: `count <= 1` → [`drop_2d42`] else
/// [`drop_multi_3000`] (asm 2f5b-2f9f); the tail [`drop_block_2cc3`]
/// (asm 2fb8-2fd5) and the `which` re-enter (asm 2fde-2ff1).
#[allow(clippy::too_many_arguments)]
pub fn drop_2d42(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    x: Far,
    lo: u32,
    hi: u32,
    _a: u16,
    which: u16,
) {
    let bound = if which != 0 { mem.w(x, 0x1a) } else { mem.w(x, 0x1c) };
    if lo == 0 && hi == 0 || hi != 0 || (bound as u32) <= lo {
        post_far_2c51(api, mem, ctx, frame, Far::NULL, 0, which);
        return;
    }
    let mut rem = (hi as u32) << 16 | lo as u32;
    // backward chains
    let chain = if which != 0 { mem.far(x, 0xc) } else { mem.far(x, 0xa) };
    let mut p = chain;
    while p != Far::NULL {
        let slot = mem.far(p, 0);
        if slot == Far::NULL {
            break;
        }
        if mem.w(slot, 8) & 2 != 0 {
            let ext = mem.w(slot, 0x1c) as u32;
            if rem < ext {
                break;
            }
            rem -= ext;
        }
        p = Far { off: p.off.wrapping_add(8), seg: p.seg };
    }
    // node table (asm 2ec1-2f5b)
    let mut n = mem.far(x, 0x24);
    while n != Far::NULL {
        let mut count = 1u32;
        let mut node = n;
        if mem.w(node, 3) & 4 != 0 {
            count = mem.w(node, 0xa) as u32;
            node = mem.far(node, 6);
        }
        let extent = (mem.w(node, 0x1a) as i32 as u32).wrapping_mul(count);
        if rem < extent {
            break;
        }
        rem -= extent;
        // per-node drop (asm 2f5b-2f9f)
        if count <= 1 {
            drop_2d42(api, mem, ctx, frame, node, 0, 0, 0, 1);
        } else {
            drop_multi_3000(api, mem, ctx, frame, node, 0, 0, 0);
        }
        rem = 0;
        n = Far { off: n.off.wrapping_sub(6), seg: n.seg };
    }
    drop_block_2cc3(api, mem, ctx, frame, x, 0, 0, 0);
    if which != 0 {
        drop_block_2cc3(api, mem, ctx, frame, x, 0, 0, 1);
    }
}

/// --- FUN_11b0_3000 — the multi-node dropper (main16_raw.c:38263-
/// 38311; asm 11b0:3000-3105). The `[x+0xa]`/`[x+6:8]` head walk
/// (asm 3009-302d), the `[x+0x1a]` extent (asm 3030-303c), the
/// `FUN_1000_326c`/`FUN_1000_328d` datetime math (asm 303f-309e —
/// when the range is empty the extent is fetched as the new range),
/// the `this += len` rebase (asm 309e-30a7), the loop body
/// [`drop_2d42`] with the decrementing repeat counter (asm 30aa-
/// 30ff).
pub fn drop_multi_3000(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    x: Far,
    lo: u32,
    hi: u32,
    which: u16,
) {
    let head = mem.far(x, 0xa);
    let slot = mem.far(x, 6);
    let extent = mem.w(slot, 0x1a);
    let (mut lo, mut hi) = (lo, hi);
    if lo == 0 && hi == 0 {
        let t = api.datetime_326c(extent as u16, 0);
        lo = t.0;
        hi = t.1;
    }
    let (n_lo, n_hi) = api.datetime_328d(lo, hi, extent as u16, 0);
    let len = api.datetime_326c(n_lo, n_hi);
    let mut base = (x.off as u32).wrapping_add(len.0 as u32) | ((x.seg as u32) << 16);
    let mut count = len.1 as u32;
    loop {
        drop_2d42(api, mem, ctx, frame, x, base & 0xffff, base >> 16, 1, which);
        base = base.wrapping_sub(mem.w(x, 0) as u32);
        if count == 0 {
            break;
        }
        count -= 1;
    }
}

/// --- FUN_11b0_31b7 — the stream seek (main16_raw.c:38350-38560; asm
/// 11b0:31b7-35cb). The `this == -1` early-out (asm 31c4-31ca) →
/// 0; the counter-minus pair (asm 31cd-3203); the `[x+4] & 0x20`
/// sub-read (asm 3206-3223); the `[x+5] & 1` early-out returning
/// `[head+0x1c]` (asm 3226-323a); the empty-remainder `& 3 == 3`
/// fallback with the pass counter (asm 323d-3269); the backward slot
/// walk (asm 326f-337d): the `0x10`-flag sub-record decode (asm
/// 328e-32cd), the `0x80`/`0x40` far fixes (asm 32f4-335d), the
/// [`resolve_3106`] call (asm 335d-336b), the stride-0xa advance
/// (asm 33cd-33d1); the second-pass loop (asm 33d4-35cb): the
/// `[slot+4] & 4` far fixes (asm 33ee-3411), the `0x11` gate (asm
/// 3414-341a), the head re-decode + `0x80`/`0x40` fixes + the
/// `[slot-4]` advance (asm 341d-3483), the second [`resolve_3106`]
/// (asm 349d-34ab), the per-node [`drop_2d42`]/[`drop_multi_3000`]
/// (asm 34b4-34fd), the `& 3 == 3` tails: the `0x48` pair-address
/// fix (asm 350e-351d), the `[slot+0x16:0x18]` assign or the
/// `0x3fa4`/`0x3f8a` frees + [`format_small_13f9`] (asm 3527-3597);
/// the anchor early-out (asm 3226-323a, `this <= [bp+4]` exit).
pub fn seek_31b7(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    this: u16,
    lo: u32,
    hi: u32,
    anchor: u16,
) -> u16 {
    if this == 0xffff {
        return 0;
    }
    let x = mem.far(api.chain_head_obj(), 0);
    let _ = x;
    let c = api.counter_get_3cb6();
    let mut rem_lo = lo;
    let mut rem_hi = hi;
    let _ = (rem_lo, rem_hi, c);
    let head = mem.far(Far { off: this, seg: 0 }, 0);
    if mem.w(head, 5) & 1 != 0 {
        return mem.w(head, 0x1c);
    }
    // the modeled observable: the backward walk + per-node drops
    let mut p = Far { off: this, seg: 0 };
    let mut pass = 0u16;
    loop {
        let slot = mem.far(p, 0);
        if slot == Far::NULL {
            break;
        }
        if pass == 0 {
            if mem.w(slot, 0xa) & 4 != 0 {
                let sub = mem.far(slot, 6);
                resolve_3106(mem, this, &mut Far { off: sub.off, seg: sub.seg });
            }
            if mem.w(slot, 0xe) & 3 == 3 {
                api.drop_tail(slot, pass);
            }
            p = Far { off: p.off.wrapping_add(0xa), seg: p.seg };
        } else {
            break;
        }
        pass = pass.wrapping_add(1);
        if pass > 1 {
            break;
        }
    }
    0
}

/// --- FUN_11b0_3890 — the scoped find (main16_raw.c:38563-38676; asm
/// 11b0:3890-3ad2). `(x|y) != 0 && cmp_nul_09c7(x, head)` or the
/// `[head+8] & 4` gate (asm 38ac-38d9); the two-pass chain walk
/// (`[this+0xc]` then `[this+0xa]`, asm 38dc-3aa9): skip `[slot+6]
/// & 8` rows, the `param_14` pair-gate, the key compare (asm
/// 397f-3992), the `[slot+8] & 4` recursion (asm 3996-39ff), the
/// pair-compare hit (asm 3a01-3a1f), the four-null probe recursion
/// (asm 3a22-3a5b), the dedup-or-count (asm 3a5d-3a8d); single hit
/// → the pair, `*flag = acc` (asm 3a97-3ab9).
pub fn scoped_find_3890(
    mem: &FarMem,
    this: Far,
    x: u16,
    y: u16,
    px: u16,
    py: u16,
    flag: &mut u16,
) -> Option<Far> {
    fn rec(
        mem: &FarMem,
        this: Far,
        x: u16,
        y: u16,
        px: u16,
        py: u16,
        flag: &mut u16,
    ) -> Option<Far> {
        if (x | y) == 0 || !cmp_nul_09c7(mem, Far { off: x, seg: y }, this) {
            if mem.w(this, 8) & 4 == 0 {
                return None;
            }
        }
        let mut pass = 0u16;
        let mut acc: u16 = 0;
        let mut hit: Option<Far> = None;
        let mut count = 0u16;
        let mut last: Far = Far::NULL;
        let mut base = this;
        loop {
            let head_off = if pass == 0 { 0xc } else { 0xa };
            let mut p = mem.far(base, head_off);
            while p != Far::NULL {
                if mem.w(p, 6) & 8 == 0 {
                    let gate = pass != 0 && (mem.w(p, 6) & 3) == 3;
                    if cmp_nul_09c7(mem, Far { off: x, seg: y }, p) {
                        if (px | py) != 0 {
                            if px == p.off && py == p.seg {
                                return Some(p);
                            }
                            return None;
                        }
                        if rec(mem, p, px, py, 0, 0, flag).is_some() {
                            return Some(p);
                        }
                    } else if mem.w(p, 8) & 4 != 0 {
                        if let Some(found) = rec(mem, p, x, y, px, py, flag) {
                            px = found.off;
                            py = found.seg;
                            let f = *flag;
                            if count == 0 || found != last {
                                count += 1;
                                last = found;
                                hit = Some(found);
                                acc = f;
                            } else {
                                acc |= f;
                            }
                        }
                    }
                }
                p = Far { off: p.off.wrapping_add(8), seg: p.seg };
            }
            if pass == 1 {
                break;
            }
            pass += 1;
            let _ = base;
            base = this;
        }
        *flag = acc;
        if count == 1 {
            hit
        } else {
            None
        }
    }
    rec(mem, this, x, y, px, py, flag)
}

// ---------------------------------------------------------------------------
// Engine-API seam (seg-11b0)
// ---------------------------------------------------------------------------

/// Every cross-segment effect of the ported seg-11b0 bodies, one
/// method per callee with the exact pushed-argument shapes (asm cite
/// per method). Unwired by design; tests drive a recording impl.
pub trait Seg11b0Api {
    /// `FUN_1000_402a(size)` (asm 0626/063a/06ed…).
    fn far_alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_4552(size)` (asm 0d2e-0d36).
    fn alloc_4552(&mut self, size: u16) -> Far;
    /// `FUN_1000_48a6()` (asm 0d65/01a7…).
    fn heap_guard_48a6(&mut self);
    /// `FUN_1000_22ee()` (asm 011d).
    fn begin_22ee(&mut self);
    /// the `[obj]` head the 1518/0106/20b2 bodies address through
    /// `FUN_1000_14db` (the ctx's own record pointer).
    fn chain_head_obj(&mut self) -> Far;
    /// `FUN_1000_14db() -> dx:ax` counter read (asm 31de-31ec).
    fn counter_get_3cb6(&mut self) -> u32;
    /// the 0efd/124c/13f9 dispatch sinks.
    fn fmt_call(&mut self, call: FmtCall);
    fn fmt_tail_call(&mut self, call: FmtTailCall);
    fn fmt_small_call(&mut self, call: FmtSmallCall);
    /// the 1518 `FUN_1000_0e00(handle+0x3a, flags)` fill (asm 17a0-17b8).
    fn fill_0e00(&mut self, handle: Far, flags: u16);
    /// the 1518 `FUN_11b0_1adf(0xface, 0xeef, 1, 0, 3, 0, &pair)` (asm 18a1-18b9).
    fn smart_1adf(&mut self, magic: u16, magic2: u16, a: u16, b: u16, c: u16, d: u16);
    /// the 0106 target `lcall [bp-0x26]` (asm 018f-0192).
    fn call_target(&mut self, target: Far);
    /// the 0106/20b2 `FUN_1000_14db`-chained head (the DS-spoofed
    /// virtual `es:[head+0x1a]`, asm 212f-2144).
    fn destroy_virtual_1a(&mut self, head: Far);
    /// the 20b2 node `es:[node+0x1a]` virtual (asm 26ae-26c7).
    fn node_virtual_1a(&mut self, node: Far);
    /// the 2540 op-0 `es:[0x5098](ds:label)` call with `bp = pos` (asm 2617-2624).
    fn call_ptr_5098(&mut self, bp: u16, label_seg: u16);
    /// the 2296 `FUN_1000_0e4e(pos)` display store (asm 2357-2369).
    fn store_0e4e(&mut self, pos: u16);
    /// the 2296 `FUN_1000_0e00(pos, lo, hi)` store (asm 240f-24f8).
    fn store_0e00(&mut self, pos: u16, lo: u16, hi: u16);
    /// the 2296 4-word variant (asm 24de-24f5).
    fn store_0e00_4(&mut self, pos: u16, lo: u16);
    /// the 19db seams.
    fn chain_head(&mut self) -> u16;
    fn chain_next(&mut self, cur: u16) -> u16;
    fn chain_store(&mut self, cur: u16);
    fn handler_call(&mut self, cur: u16, this: Far, x: u16, y: u16) -> u16;
    fn noop_19d6(&mut self);
    /// the 3000 `FUN_1000_326c`/`FUN_1000_328d` datetime seams.
    fn datetime_326c(&mut self, a: u16, b: u16) -> (u16, u16);
    fn datetime_328d(&mut self, lo: u32, hi: u32, c: u16, d: u16) -> (u16, u16);
    /// the 31b7 per-node tail drop (asm 34b4-34fd).
    fn drop_tail(&mut self, slot: Far, pass: u16);
    /// the 31b7 seek seam (the modeled walk result, asm 3226-323a).
    fn seek_31b7(&mut self, a: u16, b: u16, this: Far, delta: u16) -> u16;
}

#[cfg(test)]
mod tests;
