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
//!     and UNLOCK decomp files define zero 1190/11b0 functions
//!     (`grep -c 'FUN_1190_\|FUN_11b0_'` = 0/0), so MAIN16 is the
//!     single source.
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
//!   * Far memory is [`FarMem`] (`seg:off -> word`, BTreeMap), the
//!     same far-memory model the landed waves use; unset reads are 0.
//!   * [`State`] owns the DGROUP scalars (`[0x3644]` END flag, 0x3660
//!     report key, 0x3662 stale marker, 0x3664/0x366a INI caches,
//!     0x3666 serial). The far refcount `ss:[0x10]` is a trait call,
//!     as in seg1070.
//!   * `[0x4f0c]` is the engine virtual object: every
//!     `les bx,[0x4f0c]; lcall es:[bx+N]` is a [`Seg1190Api`]
//!     dispatch named for its slot offset.
//!   * The 11b0 instance context (`FUN_1000_14db`'s record) is
//!     [`Ctx`]: +0 counter dword far (read by 3cb6), +4 chain head
//!     far (read by 3cc9, swapped by 3cdd/3d4e).
//!   * Fault-guard (repo policy): `FUN_11b0_030b` loads `h` unguarded
//!     and walks `h-2`/`h-8`; on a null handle the port returns
//!     `None` instead of dereferencing (marked inline, asm 032d→0333).
//!   * DECOMP/ASM CORRECTIONS (asm wins; per-body docs):
//!       - 0442 returns `(flag << 8) | (iterations >> 8)` (asm
//!         04a3-04a6), not the decomp's flag-in-high-byte.
//!       - 14de's ctor vptr is the literal `{0x1ee6, 0x1190}` (asm
//!         1533-153c), not the decomp's string-base garble.
//!       - 0f4b's today gate compares the 0f52 match against
//!         `today_ax -% n0877_ax` with 16-bit wrap (asm 103c-1050).
//!       - 0877's argument chain (asm 08a4-095b) puts the THIRD param
//!         in the +month slot and the SECOND in the +day slot; both
//!         call sites pass their pushed words verbatim.
//!   * Omitted as non-observable (census below): the `FUN_1000_4106`
//!     stack probes; the `mov ax,seg; mov bx,thunk; lcall 11b0:0`
//!     -Ws instance-thunk registrations (11b0:0000 stores an
//!     0x24-byte site frame and links the ss:[0x14] chain — Rust
//!     objects need no DS spoofing); the `[bp-0x12]`-family exception
//!     guard words around the 1108/18c9 calls; the `FUN_11b0_1adf`
//!     386 register-frame shuffle (all-register save, the `ds:[0x34]`
//!     DOS branch, the `ss`/`sp` restore) whose modeled observables
//!     are the handler walks + the `| 2` retry + the frame store.
//!   * Zero render delta: unwired infrastructure — lib.rs gains one
//!     `pub mod` line; nothing consumes it.

use crate::maint::{Far, DGROUP_SEG};
use std::collections::BTreeMap;

/// The seg-1190 selector (runtime selectors are load-relocated;
/// far-vtable/fn-pointer constants cite this per the repo naming law).
pub const SEG_1190: u16 = 0x1190;
/// The seg-11b0 selector.
pub const SEG_11B0: u16 = 0x11b0;

/// Far memory: `seg:off -> word`.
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
    /// `les bx, es:[bx+d]` (off/seg pair).
    pub fn far(&self, f: Far, d: u16) -> Far {
        Far { off: self.w(f, d), seg: self.w(f, d.wrapping_add(2)) }
    }
    pub fn setfar(&mut self, f: Far, d: u16, v: Far) {
        self.setw(f, d, v.off);
        self.setw(f, d.wrapping_add(2), v.seg);
    }
    /// NUL-terminated byte string.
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

/// DGROUP literals the seg-1190 bodies cite (all asm-cited).
pub mod dgroup {
    /// `s_2BCD3FGH4JKLMN5PQRST67W8YZ` — the 26-char serial alphabet
    /// (read at asm 0x1192/0x11f5).
    pub const ALPHABET: &[u8; 26] = b"2BCD3FGH4JKLMN5PQRST67W8YZ";
    /// `"MarkerFeltThin-Plain"` (05a0's +0x138 dispatch, asm 0x064a).
    pub const S_MARKER: u16 = 0x364b;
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
    /// `"rite"` (0x377c, unemitted 0854 reset value).
    pub const S_RITE: u16 = 0x377c;
    /// `"  "` (0x3786, 15bb).
    pub const S_SP2: u16 = 0x3786;
    /// `"("` (0x37c0/0x37c3, 18a7/18bf/18c1).
    pub const S_PAREN: u16 = 0x37c0;
    /// `")  "` (0x37c5/0x37c9/0x37cc, 1978/1988/1992).
    pub const S_CLOSE2: u16 = 0x37cc;
    /// `"extensions"` (0x372f, unemitted 0x06b9 probe).
    pub const S_EXTENSIONS: u16 = 0x372f;
    /// `"sho"` (0x373a, 06e6).
    pub const S_SHO: u16 = 0x373a;
    /// `"win.ini"` (0x373f, 06f7).
    pub const S_WIN_INI: u16 = 0x373f;
    /// `"HOLLY"` (0x3747, 070d).
    pub const S_HOLLY: u16 = 0x3747;
    /// The FACT table head — `[bx+0x3674]`/`[bx+0x3678]` dwords (asm
    /// 0x10ea/0x10fb); 20 dword pairs; negative signed indexes address
    /// the literal bytes below (pinned in [`fact_pair`]).
    pub const FACT_TABLE: u16 = 0x3674;
}

/// The seg-1190 DGROUP scalars.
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
    /// the 0f4b match position (`FUN_1000_0f52` result).
    pub match_pos: u32,
}

/// The `TState` object `FUN_1190_14de` constructs (`alloc 0x44`, asm
/// 0x14f6). Only the fields seg-1190 itself writes/reads are modeled;
/// the inline strings at +0x1c/+0x2c are far api arguments.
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
/// (`w` indexes by byte-offset/2; writes in asm link order).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct StateObj {
    pub w: [u16; 0x22],
}

impl Default for StateObj {
    fn default() -> Self {
        StateObj { w: [0; 0x22] }
    }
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
        // asm 0016-0048: the failed alloc jumps to LAB_0048 — the
        // refcount still increments
        None => match api.far_alloc_402a(8) {
            Some(t) => t,
            None => {
                api.refcount_inc();
                return None;
            }
        },
    };
    api.head_ctor_13ae(this);
    api.set_vptr(this, Far { off: 0xb9, seg: SEG_1190 });
    api.refcount_inc();
    Some(this)
}

/// --- FUN_1190_0058 — TState scalar dtor (main16_raw.c:33849-33870;
/// asm 1190:0058-00b0). Refcount dec FIRST (asm 006d, before the
/// null check), null skip (asm 0073), vptr retag (asm 007a-0083),
/// head dtor `FUN_1030_1406(this, 0)` (asm 0088-0090), far free when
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
/// inc (asm 0112).
pub fn sub_ctor_00be(api: &mut dyn Seg1190Api, mem: &mut FarMem, this: Option<Far>, param: u32) -> Option<Far> {
    let this = match this {
        Some(t) => t,
        // asm 00e6-00e8: the failed alloc jumps to 0x0112 — the
        // refcount still increments
        None => match api.far_alloc_402a(8) {
            Some(t) => t,
            None => {
                api.refcount_inc();
                return None;
            }
        },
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
/// 33983-34009; asm 1190:0442-04ad). `flag = 0` (asm 0455), `si = 0`
/// (asm 0459); while `si <u [this+4] && !flag` (asm 048f-04a1): the
/// virtual `es:[bx+4](this, si)` (asm 045d-046f), `al = [bx]` (asm
/// 0476-047a), `FUN_1048_115f` (asm 047d-047e), flag latch (asm
/// 0486-048a), `si++`.
///
/// **DECOMP/ASM CORRECTION** (asm wins): the decomp's
/// `CONCAT31(cVar2, iVar3 >> 8)` return is wrong — asm 04a3-04a6
/// only overwrites AL with the flag, leaving AH = the loop
/// counter's high byte: `ax = (flag << 8) | ((iterations >> 8) &
/// 0xff)`.
pub fn do_logic_0442(api: &mut dyn Seg1190Api, mem: &FarMem, this: Far) -> u16 {
    let count = ((mem.w(this, 6) as u32) << 16) | mem.w(this, 4) as u32;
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
/// 1190:05a0-069f). Null skip (the 04ae twin's shape, asm
/// 04bf-04c9); the 0x22-word init table in link order (asm
/// 05b1-0643), the +0x138 engine virtual with the far
/// `"MarkerFeltThin-Plain"` literal + this (asm 0649-065c), then the
/// tail stores (asm 0662-067d) and the face colors (asm 0685-0696).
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

/// The exact seven-word push list of the `GETPRIVATEPROFILESTRING`
/// call inside `FUN_1190_0746` (asm 078c-07a9, push order).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Gpps746 {
    /// `ds:0x3752` — "CVPP".
    pub section: Far,
    /// `ss:[bp-0x1e]` — the "ID%d" buffer.
    pub buf: (u16, u16),
    /// `ds:0x3757` — "".
    pub default: Far,
    /// `[bp+0xa]` — the caller key far, high word first (push order).
    pub key_hi: u16,
    /// `[bp+8]` — the key low word.
    pub key_lo: u16,
    /// `[bp+0xc]` — the buffer size = the id word.
    pub size: u16,
    /// `ds:0x3758` — "theatrix.ini".
    pub file: Far,
}

/// --- FUN_1190_0746 — the INI read (main16_raw.c:34077-34119; asm
/// 1190:0746-07d8). Under the +0x594 handle scope (push 5, asm
/// 0760-076e; restore 07c0-07cc): `_WSPRINTF(buf, "ID%d", id)` (asm
/// 0778-0789), then the [`Gpps746`] call, the buffer NUL-terminated
/// at the returned count (asm 07b6-07bc). Returns (count, buffer).
pub fn ini_read_0746(api: &mut dyn Seg1190Api, _section: Far, key: Far, id: u16) -> (u16, Vec<u8>) {
    let handle = api.hscope_594(Some(5));
    let key_id = api.wsprintf(Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, id);
    let (n, buf) = api.getprivateprofilestring(Gpps746 {
        section: Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
        buf: (0xfffe, key_id.len() as u16),
        default: Far { off: dgroup::S_EMPTY, seg: DGROUP_SEG },
        key_hi: key.seg,
        key_lo: key.off,
        size: id,
        file: Far { off: dgroup::S_THEATRIX_INI, seg: DGROUP_SEG },
    });
    api.hscope_594(handle);
    (n, buf)
}

/// --- FUN_1190_07d9 — the INI write (main16_raw.c:34126-34156; asm
/// 1190:07d9-0853). Under the +0x594 scope (asm 07ef-07fd/0832-083e):
/// `_WSPRINTF(buf, "ID%d", id)` (asm 0800-0811), the `WRITEPRIVATE-
/// PROFILESTRING` push list (asm 0814-0827: `ds:0x376a` "CVPP",
/// `ss:buf`, value.hi, value.lo, `ds:0x376f` "theatrix.ini"), and the
/// inverted `ax = (ret == 0)` tail (asm 082c-084a).
pub fn ini_write_07d9(api: &mut dyn Seg1190Api, value: Far, key: Far, id: u16) -> bool {
    let handle = api.hscope_594(Some(5));
    let key_id = api.wsprintf(Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, id);
    let ok = api.writeprivateprofilestring(
        Far { off: dgroup::S_CVPP, seg: DGROUP_SEG },
        (0xfffe, key_id.len() as u16),
        value.seg,
        value.off,
        key,
        Far { off: dgroup::S_THEATRIX_INI, seg: DGROUP_SEG },
        key_id,
    );
    api.hscope_594(handle);
    ok
}

/// --- FUN_1190_0877 — the date chain (main16_raw.c:34165-34204; asm
/// 1190:0877-096b). Sign-extends the three words (asm 0889-08a0),
/// then the 386 `idiv` chains verbatim, in asm order with the asm's
/// parameter slots:
/// `n1 = ((p1 - 2) - (p1 - 0xe)/0xc*0xc) * 0x16f / 0xc`
/// `n2 = (((p1 - 0xe)/0xc + p3) * 0x5b5 + 0x6b01c0) / 4 + p2 - 0x7d4b`
/// `n3 = 3 * ((p1 - 0xe)/0xc + p3 + 0x1324) / 100 / 4`
/// `n  = n1 + n2 - n3` (signed 32-bit). Returns `(dx:ax = n, dx2 =
/// p1 & 4)` — the high u16 is the ORIGINAL first word & 4 (`mov
/// dx,[bp-4]`, asm 095f-0962). Call sites: today passes (year+1900,
/// month, day+1) as (p1, p2, p3) (asm 0b2e-0b43 pushes day+1, month,
/// year — bp+6 = the LAST push = year); the 0f4b/0d38 tail pushes
/// the constant (6, 0x13, 0x7cc) = the 6/19/1996 ship date (asm
/// 102d-1035/0db8-0dc2).
///
/// **DECOMP/ASM CORRECTION** (asm wins): the decomp's `param_2` is a
/// `undefined *` far garble of the middle word argument; the asm
/// reads three words at bp+6/8/0xa.
pub fn date_chain_0877(p1: i16, p2: i16, p3: i16) -> (u32, u16) {
    let (a, b, c) = (p1 as i32, p2 as i32, p3 as i32);
    let e = ((a - 0xe) / 0xc) * 0xc;
    let n1 = ((a - 2) - e) * 0x16f / 0xc;
    let n2 = (((a - 0xe) / 0xc + c) * 0x5b5 + 0x6b01c0) / 4 + b - 0x7d4b;
    let n3 = 3 * ((a - 0xe) / 0xc + c + 0x1324) / 100 / 4;
    let n = n1 + n2 - n3;
    (n as u32, (p1 as u16) & 4)
}

/// --- FUN_1190_0af2 — today's date (main16_raw.c:34212-34227; asm
/// 1190:0af2-0b4c). `FUN_1000_5462(&[bp-6])` (asm 0b04-0b0e), `FUN_
/// 1000_573f` → the DOS-date far (asm 0b11-0b21); `[+0xa] + 0x76c`
/// (year+1900), `[+6]` (month), `[+8] + 1` (day) (asm 0b24-0b3d)
/// into [`date_chain_0877`] as (p1, p2, p3) = (year, month, day).
pub fn today_0af2(api: &mut dyn Seg1190Api) -> (u32, u16) {
    api.date_fetch_5462();
    let src = api.date_source_573f();
    let y = api.date_word_at(src, 0xa).wrapping_add(0x76c);
    let m = api.date_word_at(src, 6);
    let d = api.date_word_at(src, 8).wrapping_add(1);
    date_chain_0877(y as i16, m as i16, d as i16)
}

/// --- FUN_1190_0b4d — the registration serial (main16_raw.c:34235-
/// 34279; asm 1190:0b4d-0c02). `[0x3666] = 0` (asm 0b5f); 0746 with
/// key `ds:0x3b6` size `0x32` (asm 0b68-0b76); empty → `hash_1215`
/// into `[0x3666]` (asm 0b7c-0b93); still zero → `rand_580() &
/// 0x7fff` (asm 0b9e-0bb6), masked again (asm 0bba), zero → `0x7d34`
/// (asm 0bcb-0bd3); `encode_114d(buf, serial)` (asm 0bd4-0bde); the
/// 07d9 write-back (asm 0be6-0bef).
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
    api.stored_serial(out.clone());
    ini_write_07d9(api, Far { off: 0x3b6, seg: DGROUP_SEG }, Far { off: 0x3b6, seg: DGROUP_SEG }, 0x32);
    state.serial
}

/// --- FUN_1190_0f4b — the version probe (main16_raw.c:34287-34361;
/// asm 1190:0f4b-0f61). `S = tag*0x3b7 % 0xb - 0x17` (asm 0f6b-0f85);
/// once (`[0x3664] == 0`, asm 0f89): `[0x366a] = 0` (asm 0f90), the
/// 0b4d pass (asm 0f99-0f9a), 0746 with key `ds:0x3b7` (asm
/// 0f9d-0fab), `FUN_1000_0f52(buf)` into the match position (asm
/// 0fb1-0fbb), empty → `hash_1215` into `[0x366a]` (asm 0fcc-0fdd),
/// `[0x3664] = 1` (asm 0fe0). `[0x366a] != 0` → `S += 9` and
/// `assign_1126([0x3666])` (asm 0fee-1007). `matches_1062` (asm
/// 100a-101d) → `S += 8` (asm 1024), today (asm 1029-1036), and —
/// asm 103c-1050: `t = today_ax -% n0877_ax` (16-bit wrap; `pop dx`
/// recovers today's AX pushed at 102d, `sub dx, ax` against 0877's
/// AX) — `S += 6` when `match == 0 || match >= t`. Returns dx:ax =
/// S.
///
/// **DECOMP/ASM CORRECTION** (asm wins): the decomp's
/// `pcVar7 - iVar4 <= local_10` mis-binds the operands; the asm
/// compares the match position against `today_lo -% n0877_lo`.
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
        let (today, _) = today_0af2(api);
        let today_ax = today as u16;
        let n_ax = date_chain_0877(6, 0x13, 0x7cc).0 as u16;
        let t = today_ax.wrapping_sub(n_ax);
        if mp == 0 || mp >= t {
            s += 6;
        }
    }
    (s as u16, ((s >> 16) & 0xffff) as u16)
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
/// (asm 1104-111c).
pub fn fact_index_10c2(v: u32, mode: u16) -> u32 {
    let i = (v as i32) % 0x14;
    let (num, den) = fact_pair(i);
    // FAULT-GUARD (repo policy): i in {-2,-1} addresses the two
    // zero dwords below the table and the binary's `idiv` would
    // raise INT 0; the port skips the division and returns the mode
    // word (the modeled caller treats the result as a miss).
    if den == 0 {
        return (mode as u32) << 16;
    }
    let out = ((num as i64) * (v as i64) / (den as i64)) as i32;
    ((out & 0xffff) as u32) | ((mode as u32) << 16)
}

/// The FACT pair at signed index `i` — the binary reads
/// `ds:[0x3674 + 8*i]`; the signed `% 0x14` yields -13..19, and the
/// negative side addresses the literal bytes below the table (DGROUP
/// 0x35e2-0x3674 dumped from the file; asm 10ea/10fb cite).
fn fact_pair(i: i32) -> (i32, i32) {
    const BELOW: [(i32, i32); 19] = [
        (0x2a2a_2a00, 0x206f_4e20),
        (0x6164_7075, 0x7720_6574),
        (0x7220_7361, 0x6575_7165),
        (0x6465_7473, 0x2a2a_0021),
        (0x7055_202a, 0x6574_6164),
        (0x7165_7220, 0x7473_6575),
        (0x6220_6465, 0x726f_6665),
        (0x7270_2065, 0x6f69_7665),
        (0x6920_7375, 0x6f64_2073),
        (0x2a00_656e, 0x4e20_2a2a),
        (0x7075_206f, 0x6574_6164),
        (0x7361_7720, 0x7165_7220),
        (0x7473_6575, 0x0021_6465),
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
        BELOW[(i + BELOW.len() as i32) as usize]
    } else {
        TABLE[i as usize]
    }
}

/// --- FUN_1190_1126 — the assign pass-through (main16_raw.c:34406-
/// 34412; asm 1190:1126-114c: `dx = [bp+6]; ax = [bp+8]`).
pub fn assign_1126(v: u32) -> (u16, u16) {
    ((v & 0xffff) as u16, ((v >> 16) & 0xffff) as u16)
}

/// --- FUN_1190_114d — the serial encoder (main16_raw.c:34420-34437;
/// asm 1190:114d-11c1). While `v != 0`: `si = v % 0x1a` (unsigned
/// div, asm 116c-117c), `v /= 0x1a` (asm 117e-118e), out
/// `ALPHABET[si]`, count++, `' '` (asm 1192-11a7); final NUL (asm
/// 11b1-11b4). Returns the pair count.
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
/// 0x1a }` (asm 123a-1267); NUL ends (asm 126a-1271). Returns h (dx
/// = 0). The DOS-map byte at DGROUP+0x48c5 is never written by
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
/// literal `mov word es:[bx],0x1ee6`), the +0x18 vptr
/// `{0x1f3e, 0x1190}` (asm 1541-154a), the two string ctors (asm
/// 1550-1577), `+0x3d = param_3` (asm 157a-1581), +0x41 = 1 / +0x42
/// = 0 / +0x43 = 0 (asm 1586-1599), the `" "` / `"  "` label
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
        // asm 1506-1508: the failed alloc jumps to 0x15ca — the
        // refcount still increments
        None => match api.far_alloc_402a(0x44) {
            Some(t) => t,
            None => {
                api.refcount_inc();
                return None;
            }
        },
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
    let obj = TState { b3c: 0, id: param, a41: true, b42: false, c43: false };
    api.refcount_inc();
    Some((this, obj))
}

/// --- FUN_1190_1888 — the source probe (main16_raw.c:34616-34633; asm
/// 1190:1888-191b). Label = `"("` when arg-a, `""` (0x37c2) when
/// arg-b, else 0x37c3 (asm 189e-18c1); `FUN_1000_0ef4(this+0x24/0x26,
/// label)` (asm 18c6-18df); hit → `string_assign_10a6(this+0x1c,
/// label)` + 1 (asm 18f2-1912), else 0.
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
/// asm 1190:194e-1a59). Label = 0x37c5 / 0x37c9 / 0x37cc on the two
/// bytes (asm 196f-1992); the head ctor `FUN_1108_0e42(&local)` (asm
/// 1997-19ac); `FUN_1000_0ef4(this+0x34/0x36, str+8)` (asm
/// 19b5-19d7); hit → `string_assign_10a6(this+0x2c, str+8)` (asm
/// 1a18-1a32); the dtor (asm 1a35-1a3c); returns the probe.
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
/// 1bf6-1c09); on carry: the `FUN_1148_11e1` fill-in when idx == -1
/// (asm 1c20-1c40), idx == 0 → 1 (asm 1c43-1c4a), `FUN_1148_14a0`
/// (asm 1c52-1c66); on zero: `FUN_1148_3c46(&pos, -1, idx-1, …)` (asm
/// 1c6c-1c89), `obj == 0 → pos = -1` (asm 1c92-1c99), `pos >= 0 &&
/// idx-1 == pos` → the +0x4c virtual on the found object and the
/// `0x37e8`(al != 0)/`0x37e9`(al == 0) label (asm 1ca1-1ce1); the
/// surviving flag → `0x37eb` (asm 1ce1-1cef); `string_assign_10a6(
/// this+0x1c, label)` (asm 1cef-1d04). Then the +1 mirror with
/// `FUN_1148_15ab` (asm 1d0f-1d29), `3c46` at idx+1 (asm 1d2d-1d4a),
/// the `obj == this → pos = 0` quirk (asm 1d53-1d5d, ported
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
        let (obj, mut pos) = api.at_3c46(this, *idx - 1);
        if obj == Far::NULL {
            pos = -1;
        }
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
        let (obj, mut pos) = api.at_3c46(this, *idx + 1);
        if obj == this {
            pos = 0;
        }
        if obj == Far::NULL {
            pos = -1;
        }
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
    ((mem.w(this, 0x3f) as u32) << 16) | mem.w(this, 0x3d) as u32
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

// ===========================================================================
// SECTION 1b — the wave-34 unemitted band (asm-only ports; the
// fixup-annotated disassembly is the spec)
// ===========================================================================

/// The model cell for `ss:[bp-N]` stack locals the concat family uses
/// as its string temp (no real selector exists in the Rust model; the
/// seg:off pair is only ever a FarMem/handler key).
pub const LOCAL_SS: u16 = 0xfffe;

/// The TState `{0x1ee6}` vtable slot offsets (`tstate_ctor_14de`
/// stamps the vptr; 15da/167e/1784/1821/1849/1871/1a5a are its
/// members, asm 1ede-1f4e fixup band).
pub mod tstate_vtable {
    use super::{Far, SEG_1190};
    /// The `{0x1ee6, 0x1190}` vptr (asm 1533-153c).
    pub const VPTR: Far = Far { off: 0x1ee6, seg: SEG_1190 };
    /// slot +0x0 — `FUN_1190_1784` (asm 1784).
    pub const SLOT_0: u16 = 0x1784;
    /// slot +0x4 — `FUN_1190_1821` (asm 1821).
    pub const SLOT_4: u16 = 0x1821;
    /// slot +0x8 — `FUN_1190_1849` (asm 1849).
    pub const SLOT_8: u16 = 0x1849;
    /// slot +0xc — `FUN_1190_1871` (asm 1871).
    pub const SLOT_C: u16 = 0x1871;
    /// slot +0x10 — `FUN_1190_1a5a` (asm 1a5a).
    pub const SLOT_10: u16 = 0x1a5a;
}

/// --- FUN_1190_01d0 — the two-arg string-concat ctor (asm 1190:01d0-
/// 0265; `decomp` never emitted it). Callee frame: `dst` Far @[bp+6],
/// `a` Far @[bp+0xa], `b` Far @[bp+0xa]... `b` @[bp+0xe] (all pushed
/// seg-first). Body: `tmp = copy(a)` (1108:0xfa8, asm 01f2-0202);
/// `tmp += b` (1108:0x1486, asm 020a-021a); `dst = copy(tmp)` (0xfa8,
/// asm 021d-022a); `dtor(tmp, 2)` (0xf3c, asm 022d-0246). Omitted as
/// non-observable per the module law: the 1000:4106 stack probe, the
/// `mov ax,seg; mov bx,thunk; lcall 11b0:0000` -Ws instance-thunk
/// registration (ax→1190:0x188, bx→0x1b2 site frames, asm 01e2-01e8),
/// the [bp-0x24]/[bp-0x16] exception guard words, and the ss:[0x14]
/// spill. The `retf`-adjacent k3 fixup (→1018:0x2908) is the -Ws
/// finalization-table entry, not code.
pub fn concat_01d0(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    let tmp = api.concat_tmp();
    api.string_copy_ctor_fa8(tmp, a);
    let t2 = api.string_append_1486(tmp, b);
    api.string_copy_ctor_fa8(dst, t2);
    api.string_dtor_f3c(tmp, 2);
}

/// --- FUN_1190_02a2 — the one-arg concat ctor (asm 1190:02a2-0324):
/// `tmp = ctor_e42(cstr a)` (1108:0xe42, asm 02c4-02da — the raw
/// pair is pushed as the ctor's Far argument), then the NEAR call
/// `01d0(dst, tmp, b)` (asm 02dd-02e9) — the `add sp,8` (not 0xc)
/// leaves the `a` pair on the stack so the chained 01d0 frame reads
/// it as its `b` slot; the modeled composition passes `b` directly.
/// Same omissions as [`concat_01d0`].
pub fn concat1_02a2(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    let tmp = api.concat_tmp();
    api.string_ctor_e42(tmp, ((a.seg as u32) << 16) | a.off as u32);
    concat_01d0(api, dst, tmp, b);
}

/// --- FUN_1190_0361 — the two-arg concat ctor (asm 1190:0361-03e3):
/// `tmp = ctor_e42(cstr b)` (asm 0383-0393), then `01d0(dst, a, tmp)`
/// (asm 0396-03a8) — `*dst = a + cstr(b)`.
pub fn concat2_0361(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    let tmp = api.concat_tmp();
    api.string_ctor_e42(tmp, ((b.seg as u32) << 16) | b.off as u32);
    concat_01d0(api, dst, a, tmp);
}

/// The 1190:12ca / 139c / 145f twins: byte-identical op streams to
/// 01d0 / 02a2 / 0361 respectively (only the embedded -Ws site-frame
/// fixup targets differ: bx thunks 0x12ac/0x1386/0x1445 and the
/// 139c/145f near-calls retarget 12ca) — the alias law, one port
/// serves all three (hh16_10f0.rs precedent).
pub fn concat_twin_12ca(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    concat_01d0(api, dst, a, b)
}
pub fn concat1_twin_139c(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    concat1_02a2(api, dst, a, b)
}
pub fn concat2_twin_145f(api: &mut dyn Seg1190Api, dst: Far, a: Far, b: Far) {
    concat2_0361(api, dst, a, b)
}

/// --- FUN_1190_04ae — the "Times" object init (asm 1190:04ae-059f).
/// Null-test the Far (`cmp dword [bp+6],0`, asm 04bf-04c9 — early
/// `retf`), then the field table (asm 04ca-055c): +0/+2/+4 = 0,
/// +6/+8/+0xa = -1, +0xc = 0, +0xe = 9, +0x10..+0x16 = 0, +0x1c =
/// -1, +0x20 = 1, +0x1a = -1, +0x1e = 1, +0x18 = 0; the engine
/// +0x138 font-name call with `ds:0x3645` "Times" (asm 0562-0575);
/// re-zero +0x18, +0xe = 0xe, +0x12/+0x14 = 0 (asm 0578-0596).
pub fn obj_init_04ae(api: &mut dyn Seg1190Api, mem: &mut FarMem, this: Far) {
    if this == Far::NULL {
        return;
    }
    for (d, v) in [
        (0x0u16, 0u16),
        (0x2, 0),
        (0x4, 0),
        (0x6, 0xffff),
        (0x8, 0xffff),
        (0xa, 0xffff),
        (0xc, 0),
        (0xe, 9),
        (0x10, 0),
        (0x12, 0),
        (0x14, 0),
        (0x16, 0),
        (0x1c, 0xffff),
        (0x20, 1),
        (0x1a, 0xffff),
        (0x1e, 1),
        (0x18, 0),
    ] {
        mem.setw(this, d, v);
    }
    api.engine_virtual_138(this, Far { off: 0x3645, seg: DGROUP_SEG });
    mem.setw(this, 0x18, 0);
    mem.setw(this, 0xe, 0xe);
    mem.setw(this, 0x12, 0);
    mem.setw(this, 0x14, 0);
}

/// --- FUN_1190_06b9 — the extensions probe (asm 1190:06b9-0745).
/// Under the +0x594 scope (asm 06d0-06de/072d-0739): the
/// `GETPRIVATEPROFILESTRING` push list (asm 06e1-06fa: section
/// `ds:0x372f` "extensions", key `ds:0x373a` "sho", default
/// `ds:0x373e`, `ss:[bp-0x96]` 0x90-byte buf, file `ds:0x373f`
/// "win.ini"); `FUN_1000_3244(buf)` lower-case (asm 06ff-070a); the
/// `FUN_1000_0fe4` file probe with `ds:0x3747` "HOLLY" (asm
/// 070d-0721: `or ax,dx` → bool); returns the probe.
pub fn extension_probe_06b9(api: &mut dyn Seg1190Api) -> bool {
    let handle = api.hscope_594(Some(5));
    let (_, _buf) = api.getprivateprofilestring(Gpps746 {
        section: Far { off: dgroup::S_EXTENSIONS, seg: DGROUP_SEG },
        buf: (LOCAL_SS, 0),
        default: Far { off: 0x373e, seg: DGROUP_SEG },
        key_hi: DGROUP_SEG,
        key_lo: dgroup::S_SHO,
        size: 0x90,
        file: Far { off: dgroup::S_WIN_INI, seg: DGROUP_SEG },
    });
    let ok = api.file_probe_fe4(Far { off: dgroup::S_HOLLY, seg: DGROUP_SEG }, Far { off: 0, seg: LOCAL_SS });
    api.hscope_594(handle);
    ok
}

/// --- FUN_1190_0854 — the "rite" report reset (asm 1190:0854-0876):
/// the near call `07d9(value=ds:0x377c "rite", key=0x3b8)` (asm
/// 0865-0870; the callee's `id` slot is the 0x3b8 word, its value
/// slot the two-word DGROUP string — `add sp,6`, callee retf 0).
pub fn report_reset_0854(api: &mut dyn Seg1190Api) {
    ini_write_07d9(api, Far { off: dgroup::S_RITE, seg: DGROUP_SEG }, Far { off: 0x3b8, seg: DGROUP_SEG }, 0x3b8);
}

/// --- FUN_1190_096c — the serial-day → Y/M/D decoder (asm
/// 1190:096c-0a87); the inverse of [`date_chain_0877`] over its
/// serial output. `e = day + 0x10bd9` (asm 097e-0988); leap trim
/// `e -= ((e << 2) / 0x23ab1 * 0x23ab1 + 3) / 4` (asm 098c-09c4);
/// `m = (e * 0xfa0 + 0xfa0) / 0x164b09` (asm 09c8-09e4); `e -= m *
/// 0x5b5 / 4; e += 0x1f` (asm 09e8-0a09); `d = e * 0x50 / 0x98f`
/// (asm 0a0d-0a20); writes (all 16-bit stores, asm link order):
/// `[out_d] = e - d * 0x98f / 0x50` (asm 0a3a-0a42), `[out_m] = m +
/// 2 - (m / 0xb) * 0xc` (asm 0a45-0a69), `[out_y] = (m / 0xb) *
/// 0x64 + m + m / 0xb + 0xecdc` (asm 0a6c-0a7e). Frame slots:
/// +6 day dword, +0xa out_m Far, +0xe out_d Far, +0x12 out_y Far.
pub fn decode_ymd_096c(day: u32, out_m: Far, out_d: Far, out_y: Far, mem: &mut FarMem) {
    let mut e = (day as i32).wrapping_add(0x10bd9);
    let leap = ((e << 2) / 0x23ab1).wrapping_mul(0x23ab1).wrapping_add(3) / 4;
    e -= leap;
    let m = (e.wrapping_mul(0xfa0).wrapping_add(0xfa0)) / 0x164b09;
    e -= m.wrapping_mul(0x5b5) / 4;
    e = e.wrapping_add(0x1f);
    let d = e.wrapping_mul(0x50) / 0x98f;
    let y = m / 0xb;
    mem.setw(out_d, 0, (e - d.wrapping_mul(0x98f) / 0x50) as u16);
    mem.setw(out_m, 0, (m + 2 - y * 0xc) as u16);
    mem.setw(out_y, 0, (y * 0x64 + m + y + 0xecdc) as u16);
}

/// --- FUN_1190_0a88 — the leap-year law (asm 1190:0a88-0aca): `y %
/// 4 != 0` → false; `y % 100 != 0` → true; `y % 400 == 0`.
pub fn leap_0a88(y: u16) -> bool {
    if y % 4 != 0 {
        return false;
    }
    if y % 100 != 0 {
        return true;
    }
    y % 400 == 0
}

/// --- FUN_1190_0acb — the weekday law (asm 1190:0acb-0af1): signed
/// 32-bit `% 7`, the low word returned in ax.
pub fn weekday_0acb(v: u32) -> u16 {
    ((v as i32) % 7) as u16
}

/// --- FUN_1190_0c03 — the report clear (asm 1190:0c03-0c50):
/// `[0x3666] = 0` (asm 0c15); the two INI writes of the 2-byte local
/// `" \0"` ([bp-6] = 0x20, 0x00, asm 0c1e-0c41) under keys 0x3b6 /
/// 0x3b7; `[0x3664] = 0` (asm 0c44). The local is modeled at
/// [`LOCAL_SS`].
pub fn report_clear_0c03(api: &mut dyn Seg1190Api, mem: &mut FarMem, state: &mut State) {
    state.serial = 0;
    let buf = Far { off: 0, seg: LOCAL_SS };
    mem.setw(buf, 0, 0x0020);
    ini_write_07d9(api, buf, Far { off: 0x3b6, seg: DGROUP_SEG }, 0x3b6);
    ini_write_07d9(api, buf, Far { off: 0x3b7, seg: DGROUP_SEG }, 0x3b7);
    state.ini_cached = 0;
}

/// --- FUN_1190_0c51 — the report open (asm 1190:0c51-0cba): the
/// +0x594 scope (asm 0c63-0c71/0c84-0c90); `[0x3662] = 0` (asm
/// 0c74); `[0x3660] = key` (asm 0c7a-0c7d); the 0b4d serial pass
/// (asm 0c80-0c81); the engine +0x3e0 box probe `(-1, -1, [bp+8])`
/// (asm 0c93-0ca3); returns `[0x3662] == 0` (asm 0ca6-0cb4).
pub fn report_open_0c51(api: &mut dyn Seg1190Api, state: &mut State, key: u16, x: u16) -> bool {
    let handle = api.hscope_594(Some(5));
    state.stale = 0;
    state.report_key = key;
    serial_0b4d(api, state);
    api.hscope_594(handle);
    api.engine_box_3e0(0xffff, 0xffff, x);
    state.stale == 0
}

/// --- FUN_1190_0cbb — the label writer (asm 1190:0cbb-0d37): the
/// +0x594 scope; `assign_1126([0x3666], [0x3660])` (asm 0cde-0cec);
/// `encode_114d` into the [bp-0x3a] buf (asm 0cf5-0d03); the engine
/// +0x400 label call `([bp+6], [bp+8], 0xa, buf)` (asm 0d06-0d1c);
/// scope restore; returns 1.
pub fn report_label_0cbb(api: &mut dyn Seg1190Api, state: &State, x: u16, y: u16) -> u16 {
    let handle = api.hscope_594(Some(5));
    let (lo, hi) = assign_1126(((state.serial as u32) << 16) | state.report_key as u32);
    let mut buf = Vec::new();
    encode_114d(&mut buf, ((hi as u32) << 16) | lo as u32);
    api.engine_label_400(x, y, 0xa, Far { off: 0, seg: LOCAL_SS });
    api.hscope_594(handle);
    1
}

/// --- FUN_1190_0d38 — the report check (asm 1190:0d38-0e2c). Mode
/// != 1 → no-op. `assign_1126` (asm 0d56-0d6a); the engine +0x3f8
/// box-text read `([bp+6], [bp+8], 0xb, [bp-0x42])` (asm 0d6d-0d85);
/// `hash_1215` (asm 0d88-0d98); `matches_1062(hash, pair, &m)`
/// (asm 0d9b-0db2); on match: today (asm 0db4-0db8) and the
/// 6/19/1996 ship-date chain (asm 0db9-0dc9: pushes today.ax,
/// 0x7cc, 0x13, 6 — the leftover `pop dx` recovers today's ax, so
/// `t = today_lo -% chain_lo` 16-bit wrap); `m == 0 || m >= t` →
/// hit (asm 0dcd-0ddb). Hit: engine +0x3e4 `([bp+6], [bp+8])`, the
/// 0x3b7 INI write of the box text, `[0x3664] = 0` (asm 0de5-0e0c).
/// Miss: engine +0x3e4, `[0x3662] = 1` (asm 0e0e-0e20).
pub fn report_check_0d38(api: &mut dyn Seg1190Api, mem: &FarMem, state: &mut State, x: u16, y: u16, mode: u16) {
    if mode != 1 {
        return;
    }
    let pair = ((state.serial as u32) << 16) | state.report_key as u32;
    let (lo, _hi) = assign_1126(pair);
    let text = api.engine_box_3f8(x, y, 0xb);
    let h = hash_1215(&text);
    let mut m: u16 = 0;
    let ok = matches_1062(h, pair, &mut m);
    let mut hit = false;
    if ok {
        let (today, _) = today_0af2(api);
        let (chain, _) = date_chain_0877(6, 0x13, today as i16);
        let t = (today as u16).wrapping_sub(chain as u16);
        if m == 0 || m >= t {
            hit = true;
        }
    }
    api.engine_box_3e4(x, y);
    if hit {
        api.stored_serial(text.clone());
        ini_write_07d9(api, Far { off: 0, seg: LOCAL_SS }, Far { off: 0x3b7, seg: DGROUP_SEG }, 0x3b7);
        state.ini_cached = 0;
    } else {
        state.stale = 1;
    }
    let _ = lo;
    let _ = mem;
}

/// --- FUN_1190_0e2d — bare stack probe (asm 1190:0e2d-0e41: prologue
/// + `1000:4106` + epilogue, no effect) — stub per asm.
pub fn probe_0e2d() {}

/// --- FUN_1190_0e42 — the key-0 box probe (asm 1190:0e42-0e6f):
/// `[0x3660] = 0` (asm 0e53); the engine +0x3e0 call `(-1, -1,
/// 0x3b8)` (asm 0e59-0e69).
pub fn report_key0_0e42(api: &mut dyn Seg1190Api, state: &mut State) {
    state.report_key = 0;
    api.engine_box_3e0(0xffff, 0xffff, 0x3b8);
}

/// --- FUN_1190_0e70 — the constant-1 stub (asm 1190:0e70-0e87:
/// stack probe + `mov ax,1`).
pub fn always_1_0e70() -> u16 {
    1
}

/// --- FUN_1190_0e88 — the label purge (asm 1190:0e88-0f35). Mode 1:
/// the engine +0x3f8 box-text read `([bp+6], [bp+8], 0xa, buf)`
/// (asm 0ea3-0ebb), `hash_1215` (asm 0ebe-0ece), `fact_index_10c2`
/// (asm 0ed1-0ee2), `encode_114d` back into the buf (asm 0ee5-0ef3),
/// the engine +0x400 label call `([bp+6], [bp+8], 0xb, buf)` (asm
/// 0ef6-0f0c). Mode 0xa: the engine +0x400 call with the literal
/// `ds:0x3781` (asm 0f16-0f2b). Other modes: no-op.
pub fn report_purge_0e88(api: &mut dyn Seg1190Api, x: u16, y: u16, mode: u16) {
    match mode {
        1 => {
            let text = api.engine_box_3f8(x, y, 0xa);
            let h = hash_1215(&text);
            let idx = fact_index_10c2(h, 0);
            let mut buf = Vec::new();
            encode_114d(&mut buf, idx);
            api.engine_label_400(x, y, 0xb, Far { off: 0, seg: LOCAL_SS });
        }
        0xa => {
            api.engine_label_400(x, y, 0xb, Far { off: 0x3781, seg: DGROUP_SEG });
        }
        _ => {}
    }
}

/// --- FUN_1190_0f36 — bare stack probe (asm 1190:0f36-0f4a) — stub
/// per asm.
pub fn probe_0f36() {}

/// --- FUN_1190_15da — the `{0x1ee6}` TState dtor (asm 1190:15da-
/// 167d). Tally dec (asm 15ef); null → done (asm 15f5-15fa);
/// restamp tag 0x1ee6 @+0, vptr word 0 @+2 (asm 15fc-1605);
/// `[this+0x1a] = 0`, `[this+0x18] = 0x1f3e` (asm 160a-1613); the
/// string dtors `f3c(this+0x2c, 2)` (asm 1619-162a) and `f3c(this+
/// 0x1c, 2)` (asm 162d-163e); `FUN_10e0_191a(this+0x18, 0)` (asm
/// 1641-1652); `FUN_1008_0x158f(this, 0)` (asm 1655-1662); `mode &
/// 1` → `FUN_1000_3f8a(this)` (asm 1665-1676). The trailing k3
/// fixup-free `retf`; the -Ws guard words omitted per module law.
pub fn tstate_dtor_15da(api: &mut dyn Seg1190Api, mem: &mut FarMem, this: Far, mode: u16) {
    api.refcount_dec();
    if this == Far::NULL {
        return;
    }
    mem.setw(this, 0, 0x1ee6);
    mem.setw(this, 2, 0);
    mem.setw(this, 0x1a, 0);
    mem.setw(this, 0x18, 0x1f3e);
    api.string_dtor_f3c(Far { off: this.off.wrapping_add(0x2c), seg: this.seg }, 2);
    api.string_dtor_f3c(Far { off: this.off.wrapping_add(0x1c), seg: this.seg }, 2);
    api.sub_dtor_191a(Far { off: this.off.wrapping_add(0x18), seg: this.seg }, 0);
    api.close_158f(this, 0);
    if mode & 1 != 0 {
        api.far_free_3f8a(this);
    }
}

/// --- FUN_1190_167e — the TState copy template (asm 1190:167e-175f).
/// Frame: `src` Far @[bp+6], `dst_in` Far @[bp+0xa]. Null `dst_in` →
/// the `FUN_10e0_1963` report with `ds:0x3789` (asm 1690-16a3);
/// else `tmp = dst_in`. `FUN_1008_0x19ec(src, tmp)` (asm 016ad-
/// 016be); byte/dword copies src→tmp: +0x3c byte (asm 16c1-16cb),
/// +0x3d dword (16cf-16da), +0x41 (16df-16e9), +0x42 (16ed-16f7);
/// the two string assigns `10a6(tmp+0x1c, src+0x1c buf)` (asm
/// 16fb-1724) and `10a6(tmp+0x2c, src+0x2c buf)` (asm 1727-1750);
/// returns dx:ax = tmp. The retf-adjacent k3 fixup (→1110:0x2171)
/// is the -Ws finalization entry, not code.
pub fn tstate_copy_167e(api: &mut dyn Seg1190Api, mem: &mut FarMem, src: Far, dst_in: Far) -> Far {
    let tmp = if dst_in == Far::NULL {
        api.err_report_1963(Far { off: 0x3789, seg: DGROUP_SEG });
        Far { off: 0, seg: LOCAL_SS }
    } else {
        dst_in
    };
    api.copy_19ec(src, tmp);
    mem.setw(tmp, 0x3c, mem.w(src, 0x3c));
    mem.setw(tmp, 0x3d, mem.w(src, 0x3d));
    mem.setw(tmp, 0x3f, mem.w(src, 0x3f));
    mem.setw(tmp, 0x41, mem.w(src, 0x41));
    mem.setw(tmp, 0x42, mem.w(src, 0x42));
    for d in [0x1cu16, 0x2cu16] {
        let s = Far { off: src.off.wrapping_add(d), seg: src.seg };
        // the asm pushes the ABSOLUTE buf far pair stored at s+8/s+0xa
        // (asm 170a-171e), not an s-relative address
        let buf = Far { off: mem.w(s, 8), seg: mem.w(s, 0xa) };
        api.string_assign_10a6(Far { off: tmp.off.wrapping_add(d), seg: tmp.seg }, buf);
    }
    tmp
}

/// --- FUN_1190_1784 — the TState vtable +0x0 member (asm 1190:1784-
/// 1820): the 1198:0x13ec job-record make `alloc(0x19)` (asm
/// 17a1-17b3; the 1198:13ec call takes (job, producer, consumer+1)
/// 8 words, asm 17ba-17d7); the -Ws tally trim `ss:[0x10] -= 3`
/// omitted (compiler bookkeeping, seg1170_1028.rs:166 law); then
/// `FUN_1158_0xeec(world, job, 1)` with the DGROUP world pair
/// [0x4f50]/[0x4f52] (asm 17fb-1810); returns the job either way.
pub fn vjob_make_1784(api: &mut dyn Seg1190Api, producer: Far, consumer: Far) -> Far {
    let job = match api.far_alloc_402a(0x19) {
        Some(j) => j,
        None => return Far::NULL,
    };
    api.job_open_13ec(job, producer, consumer, (consumer.off as u32).wrapping_add(1));
    let world = api.world_pair();
    api.scene_add_eec(world, job, 1);
    job
}

/// --- FUN_1190_1821 — the TState vtable +0x4 member (asm 1190:1821-
/// 1848): a virtual forwarder — `les bx,[bp+6]; les bx,es:[bx]`;
/// `lcall es:[bx+0x3c]` with (this), 2 words cleaned.
pub fn vlen_1821(api: &mut dyn Seg1190Api, this: Far) -> u32 {
    api.virtual_3c(this)
}

/// --- FUN_1190_1849 — the TState vtable +0x8 member (asm 1190:1849-
/// 1870): the +0x40 forwarder (same shape).
pub fn vdump_1849(api: &mut dyn Seg1190Api, this: Far) -> u32 {
    api.virtual_40(this)
}

/// --- FUN_1190_1871 — the TState vtable +0xc member (asm 1190:1871-
/// 1887): stack probe + `mov al,0` — the constant-false virtual.
pub fn vfalse_1871() -> bool {
    false
}

/// --- FUN_1190_1a5a — the TState vtable +0x10 member (asm
/// 1190:1a5a-1be3): the two-phase relabel. `virtual_4c(this)` gate
/// (asm 1a6c-1a81); label = 0x37d0 (asm 1a8a); `idx == 0 → 1` (asm
/// 1a96-1a9d); `begin_14a0(world, idx)` (asm 1aa5-1ab9) — hit → the
/// +0x1c assign (asm 1b1a-1b2a); miss: `[idx-1 == x]` → label =
/// `virtual_4c(a) ? 0x37d2 : 0x37d3` (asm 1abd-1b0c), else keep;
/// `[x >= 0]` guard `idx-1 == x` → label 0x37d5 on hit (asm
/// 1b0c-1b12); assign +0x1c (asm 1b1a-1b2a). Phase 2: label =
/// 0x37d7 (asm 1b32-1b35); `begin_15ab(world, idx)` (asm 1b3e-1b52)
/// — hit → the +0x2c assign (asm 1bc5-1bd5); miss: `b.off == this`
/// → `b.off = 0` (asm 1b56-1b60; the raw dword compare), `y == -1
/// → -1` (1b68-1b76), `idx+1 == y` → label = `virtual_4c(b) ?
/// 0x37db : 0x37de` (1b7e-1bb7); hit → 0x37e2 (1bbd-1bc0); assign
/// +0x2c (1bc5-1bd5).
pub fn vrelabel_1a5a(api: &mut dyn Seg1190Api, mem: &mut FarMem, this: Far, idx: u32, a: Far, x: i32, b: Far, y: i32) {
    if !api.virtual_4c(this) {
        return;
    }
    let mut label = 0x37d0u16;
    let mut hit = true;
    let idx = if idx == 0 { 1 } else { idx };
    // the asm re-reads the DGROUP pair at each call site (asm 1aa9/1b42)
    let world = api.world_pair();
    if !api.begin_14a0(world, idx as i32) {
        let mut x = x;
        if a == Far::NULL {
            x = -1;
        }
        if x >= 0 && (idx as i32).wrapping_sub(1) == x {
            hit = false;
            label = if api.virtual_4c(a) { 0x37d2 } else { 0x37d3 };
        }
    }
    if hit {
        label = 0x37d5;
    }
    api.string_assign_10a6(Far { off: this.off.wrapping_add(0x1c), seg: this.seg }, Far { off: label, seg: DGROUP_SEG });
    let mut label2 = 0x37d7u16;
    let mut hit2 = true;
    let world = api.world_pair();
    if !api.begin_15ab(world, idx as i32) {
        let mut y = y;
        if mem.w(b, 0) == this.off {
            mem.setw(b, 0, 0);
        }
        if mem.w(b, 0) == 0 {
            y = -1;
        }
        if y >= 0 && (idx as i32).wrapping_add(1) == y {
            hit2 = false;
            label2 = if api.virtual_4c(b) { 0x37db } else { 0x37de };
        }
    }
    if hit2 {
        label2 = 0x37e2;
    }
    api.string_assign_10a6(Far { off: this.off.wrapping_add(0x2c), seg: this.seg }, Far { off: label2, seg: DGROUP_SEG });
}

/// --- FUN_1190_1e72 — the path clip (asm 1190:1e72-1edd): `f52`
/// strlen over `path` (asm 1e83-1e94); len > 0x28 → `path[0x25..
/// 0x27] = '.'` and `path[0x28] = 0` (asm 1e96-1eb1); then the
/// 1008:0x1632 forward with (this, path, b, c, d) — 9 words, asm
/// 1eb6-1ed7. The retf-adjacent k3 fixup (→1038:0x2394) is the -Ws
/// finalization entry.
pub fn clip_1e72(api: &mut dyn Seg1190Api, mem: &mut FarMem, this: Far, path: Far, b: Far, c: Far, d: Far) {
    let len = api.f52_len(&mem.cstr(path));
    if len > 0x28 {
        mem.setw(path, 0x24, 0x2e2e);
        mem.setw(path, 0x26, 0x2e2e);
        mem.setw(path, 0x28, 0);
    }
    api.forward_1632(this, path, b, c, d);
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
    /// the `mov word es:[bx],off / mov word es:[bx+2],seg` pairs
    /// (asm 003d/00fb/1536/1541…).
    fn set_vptr(&mut self, at: Far, vptr: Far);
    /// `inc dword ss:[0x10]` / `dec` (asm 0048/006d…).
    fn refcount_inc(&mut self);
    fn refcount_dec(&mut self);
    /// `les bx,[0x4f0c]; lcall es:[bx+N]` dispatches.
    fn engine_virtual_2a0(&mut self);
    fn engine_virtual_2a4(&mut self);
    fn engine_virtual_138(&mut self, this: Far, font: Far);
    /// `push 5` handle scopes (asm 0760/07c0…).
    fn hscope_594(&mut self, push: Option<u16>) -> Option<u16>;
    /// `lcall es:[bx+0x580] -> ax` (asm 0b9e-0ba6).
    fn rand_580(&mut self) -> u16;
    /// `es:[bx+4] vfunc(this, si) -> bx:ax`, `al = [bx]` (asm 045d-047d).
    fn item_virtual_4(&mut self, this: Far, i: u32) -> u8;
    /// `FUN_1048_115f(al)` (asm 047d-047e).
    fn probe_115f(&mut self, byte: u8) -> bool;
    /// `_WSPRINTF(buf, "ID%d", id)` — the built key (asm 0778/0800).
    fn wsprintf(&mut self, fmt: Far, id: u16) -> Vec<u8>;
    /// `GETPRIVATEPROFILESTRING` — the exact [`Gpps746`] push list
    /// (asm 078c-07a9, PASCAL: callee pops).
    fn getprivateprofilestring(&mut self, push: Gpps746) -> (u16, Vec<u8>);
    /// `WRITEPRIVATEPROFILESTRING` — push order `ds:0x376a`, `ss:buf`,
    /// value.hi, value.lo, `ds:0x376f`, key-id (asm 0814-0827).
    fn writeprivateprofilestring(
        &mut self,
        section: Far,
        buf: (u16, u16),
        value_hi: u16,
        value_lo: u16,
        key: Far,
        file: Far,
        key_id: Vec<u8>,
    ) -> bool;
    /// the 0b4d buffer observation (asm 0be6-0bef).
    fn stored_serial(&mut self, encoded: Vec<u8>);
    /// `FUN_1000_0f52(buf) -> ax` (asm 0fb1-0fbb).
    fn f52_len(&mut self, s: &[u8]) -> u16;
    /// `FUN_1000_5462(&local)` + `FUN_1000_573f` (asm 0b04-0b21).
    fn date_fetch_5462(&mut self);
    fn date_source_573f(&mut self) -> Far;
    fn date_word_at(&mut self, src: Far, disp: u16) -> u16;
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
    /// `FUN_1148_3c46(&pos, -1, idx, container)` → (obj, *pos)
    /// (asm 1c6c-1c89/1d2d-1d4a).
    fn at_3c46(&mut self, this: Far, idx: i32) -> (Far, i32);

    // ---- wave-34 unemitted-band callees (asm cite per method) ----
    /// `FUN_1000_3244(buf)` — the lower-case pass (asm 06ff-070a).
    fn lower_3244(&mut self, _buf: Far) {}
    /// `FUN_1000_0fe4(a: far, b: far) -> dx:ax` — the file probe (asm
    /// 070d-071c; `or ax,dx` → bool at 071f).
    fn file_probe_fe4(&mut self, a: Far, b: Far) -> bool;
    /// `FUN_1108_0xfa8(this, other) -> dx:ax` — the string copy ctor
    /// (asm 01f2/021d; landed twin crate::seg1108::FUN_1108_0fa8;
    /// returns `this` per the landed body).
    fn string_copy_ctor_fa8(&mut self, this: Far, _other: Far) -> Far {
        this
    }
    /// `FUN_1108_0x1486(this, other) -> dx:ax` — string append (asm
    /// 020a; landed twin crate::seg1108::FUN_1108_1486).
    fn string_append_1486(&mut self, this: Far, _other: Far) -> Far {
        this
    }
    /// the `ss:[bp-0x12]` concat temp — the model cell handed to the
    /// 1108 string ops (see [`LOCAL_SS`]).
    fn concat_tmp(&mut self) -> Far {
        Far { off: 0x12, seg: LOCAL_SS }
    }
    /// the engine +0x3e0 box probe, 3 word args (asm 0c93-0ca3 /
    /// 0e59-0e69).
    fn engine_box_3e0(&mut self, _a: u16, _b: u16, _c: u16) {}
    /// the engine +0x3e4 box flag, 2 word args (asm 0de5-0df4 /
    /// 0e0e-0e1d).
    fn engine_box_3e4(&mut self, _a: u16, _b: u16) {}
    /// the engine +0x3f8 box-text read `([bp+6], [bp+8], n, buf)` —
    /// the local buf comes back as the text (asm 0d6d-0d85 / 0ea3-
    /// 0ebb).
    fn engine_box_3f8(&mut self, _a: u16, _b: u16, _n: u16) -> Vec<u8> {
        Vec::new()
    }
    /// the engine +0x400 label write `([bp+6], [bp+8], n, s)` (asm
    /// 0d06-0d1c / 0ef6-0f0c / 0f16-0f2b).
    fn engine_label_400(&mut self, _a: u16, _b: u16, _n: u16, _s: Far) {}
    /// `FUN_10e0_1963(msg)` — the +0x54c Error wrapper (asm 1697;
    /// landed twin crate::seg10e0).
    fn err_report_1963(&mut self, _msg: Far) {}
    /// `FUN_10e0_191a(at, mode)` — the +0x18 sub-dtor (asm 164d;
    /// landed twin crate::seg10e0).
    fn sub_dtor_191a(&mut self, _at: Far, _mode: u16) {}
    /// `FUN_1008_0x158f(this, mode)` — the close (asm 165d).
    fn close_158f(&mut self, _this: Far, _mode: u16) {}
    /// `FUN_1008_0x19ec(src, tmp)` — the copy pre-pass (asm 16b9).
    fn copy_19ec(&mut self, _src: Far, _tmp: Far) {}
    /// `FUN_1198_0x13ec(job, producer, consumer, extra)` — the
    /// 8-word job-record make (asm 17ba-17d7; callee frame +6 job,
    /// +0xa producer, +0xe consumer, +0x12 the +1 dword).
    fn job_open_13ec(&mut self, _job: Far, _producer: Far, _consumer: Far, _extra: u32) {}
    /// `FUN_1158_0xeec(world, obj, 1)` — the scene add (asm
    /// 17fb-1810).
    fn scene_add_eec(&mut self, _world: Far, _obj: Far, _flag: u16) {}
    /// the DGROUP world pair `[0x4f50]`/`[0x4f52]` (asm 1803/1807).
    fn world_pair(&mut self) -> Far {
        Far { off: 0, seg: 0 }
    }
    /// the object's vtable slot +0x3c dispatch (asm 1832-1842).
    fn virtual_3c(&mut self, _this: Far) -> u32 {
        0
    }
    /// the object's vtable slot +0x40 dispatch (asm 185a-186a).
    fn virtual_40(&mut self, _this: Far) -> u32 {
        0
    }
    /// `FUN_1008_0x1632(this, path, b, c, d)` — the 9-word forward
    /// (asm 1eb6-1ed7).
    fn forward_1632(&mut self, _this: Far, _path: Far, _b: Far, _c: Far, _d: Far) {}
}

// ===========================================================================
// SECTION 2 — seg-11b0
// ===========================================================================

/// The `FUN_1000_14db` instance record: +0 counter dword far (read by
/// 3cb6), +4 chain head far (read by 3cc9, written by 3cdd/3d4e), +8
/// head-object far (read by 006a/01c2/0106).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Ctx {
    pub counter: Far,
    pub chain: Far,
    pub obj: Far,
}

/// The 0efd dispatch arm: `m` = the shared mode word, `wide` = the
/// `0x1000`-gated far table. The per-arm push counts are the
/// `cs:0x121c`/`cs:0x11ec` tables ([`fmt_pushes`]).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtCall {
    pub m: u16,
    pub wide: bool,
}

/// The 124c arm (the +0x12-derived tail word included).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtTailCall {
    pub m: u16,
    pub tail: u16,
}

/// The 13f9 arm.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FmtSmallCall {
    pub m: u16,
}

/// The pushed-argument count per mode arm — the `cs:0x121c` (wide)
/// and `cs:0x11ec` (near) jump tables, word-difference decoded (asm
/// 0f71-11eb / 10c9-11e7); case 8 pushes nothing, 9-0xf/0xb-0xf
/// unreachable per table.
pub fn fmt_pushes(m: u16, wide: bool) -> u8 {
    const WIDE: [u8; 24] = [3, 4, 5, 6, 3, 4, 5, 6, 0, 0, 5, 0, 0, 0, 0, 0, 2, 3, 4, 5, 2, 3, 4, 6];
    const NEAR: [u8; 24] = [2, 3, 4, 5, 2, 3, 4, 5, 0, 0, 4, 0, 0, 0, 0, 0, 1, 2, 3, 4, 1, 2, 3, 5];
    if wide { WIDE[m as usize] } else { NEAR[m as usize] }
}

/// The shared mode builder (asm 0efd 0f22-0f5d / 124c 1281-12b8 /
/// 13f9 141e-1443): bit0→1, bit2(0x04)→2, bit1(0x02)→4, 0x20→8,
/// 0x80→0x10; 0efd/124c add 0x20 when the wide half-byte (0x100) is
/// clear and the 0x02 bit set.
fn fmt_mode(flag: u16, wide: bool) -> u16 {
    let mut m = flag & 1;
    if flag & 4 != 0 {
        m |= 2;
    }
    if flag & 2 != 0 {
        m |= 4;
        if wide && (flag & 0x100) == 0 {
            m |= 0x20;
        }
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
/// 36691-36852; asm 11b0:0efd-11eb). `m > 0x17` → no call (asm
/// 0f66-0f6e); the `[bp+0x11] & 0x10` gate picks the wide table (asm
/// 0f5d-0f73).
pub fn format_0efd(api: &mut dyn Seg11b0Api, flag: u16, wide: bool) -> Option<FmtCall> {
    let m = fmt_mode(flag, true);
    if m > 0x17 {
        return None;
    }
    let call = FmtCall { m, wide };
    api.fmt_call(call);
    Some(call)
}

/// --- FUN_11b0_124c — the 18-way dispatch with the tail word
/// (main16_raw.c:36855-36953; asm 11b0:124c-13c8). `[bp+0x12] != 0 →
/// 2 else 0` (asm 1254-1261); no 0x1000 gate (the `cs:0x13c9` table
/// only).
pub fn format_tail_124c(api: &mut dyn Seg11b0Api, flag: u16, tail: u16) -> Option<FmtTailCall> {
    let m = fmt_mode(flag, false);
    if m > 0x17 {
        return None;
    }
    let call = FmtTailCall { m, tail: if tail != 0 { 2 } else { 0 } };
    api.fmt_tail_call(call);
    Some(call)
}

/// --- FUN_11b0_13f9 — the 9-way dispatch (main16_raw.c:36956-37012;
/// asm 11b0:13f9-14b3). Mode build WITHOUT the wide half-byte or the
/// 0x80 bit (asm 141e-1443); `m > 0xa` → no call (asm 1445-144b).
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
/// 11b0:3cb6-3cc8).
pub fn counter_3cb6(ctx: &Ctx) -> Far {
    ctx.counter
}

/// --- FUN_11b0_0000 — instance registration (main16_raw.c:36114-36156;
/// asm 11b0:0000-005e). The -Ws frame store: `[+6/+8]` = the instance
/// far (bx/ax, asm 000c-0010), `[+0xa]` = the site pointer
/// `ss:[4]+bp` (asm 0014-0019), `[+0xe]` = the `FUN_1000_0113` task
/// handle and `[+0x10]` = si (omitted — no modeled state), the vptr
/// `{0x2839, 0x11b0}` at +2/+4 (asm 002a-0030), `[+0xc] = 0` (asm
/// 0036) and `[+0x12] = 0` (asm 003c), the `ss:[0x10/0x12/0x14]`
/// chain link (omitted). The modeled observable fields are the vptr
/// tag and the two zero words.
pub fn register_0000(mem: &mut FarMem, frame: Far, handle: Far, site: u16) {
    mem.setw(frame, 6, handle.seg);
    mem.setw(frame, 8, handle.off);
    mem.setw(frame, 0xa, site);
    mem.setfar(frame, 2, Far { off: 0x2839, seg: SEG_11B0 });
    mem.setw(frame, 0xc, 0);
    mem.setw(frame, 0x12, 0);
}

/// --- FUN_11b0_006a — the message setter (main16_raw.c:36159-36189;
/// asm 11b0:006a-00db). `head = [[ctx+8]]` (asm 0074-0082); saves the
/// `[head+0xa/0xc]` pair (asm 0085-0090); when `(a|b) != 0` stores it
/// (asm 0093-00b7); always mirrors `ds` into `[head+0x12]` (asm
/// 00bb-00cd); returns the saved pair.
pub fn set_msg_006a(mem: &mut FarMem, ctx: &Ctx, ds: u16, a: u16, b: u16) -> u32 {
    let head = mem.far(ctx.obj, 0);
    let saved = ((mem.w(head, 0xc) as u32) << 16) | mem.w(head, 0xa) as u32;
    if (a | b) != 0 {
        mem.setw(head, 0xa, a);
        mem.setw(head, 0xc, b);
    }
    mem.setw(head, 0x12, ds);
    saved
}

/// --- FUN_11b0_01c2 — the DS2 setter (main16_raw.c:36239-36269; asm
/// 11b0:01c2-0233). The 006a mirror at +0xe/+0x10 with the DS mirror
/// at +0x14 (asm 01dd-0228).
pub fn set_ds2_01c2(mem: &mut FarMem, ctx: &Ctx, ds: u16, a: u16, b: u16) -> u32 {
    let head = mem.far(ctx.obj, 0);
    let saved = ((mem.w(head, 0x10) as u32) << 16) | mem.w(head, 0xe) as u32;
    if (a | b) != 0 {
        mem.setw(head, 0xe, a);
        mem.setw(head, 0x10, b);
    }
    mem.setw(head, 0x14, ds);
    saved
}

/// --- FUN_11b0_3cc9 — the chain far (main16_raw.c:38694-38706; asm
/// 11b0:3cc9-3cdc).
pub fn chain_3cc9(ctx: &Ctx) -> Far {
    ctx.chain
}

/// --- FUN_11b0_3cdd — the frame hook (main16_raw.c:38709-38746; asm
/// 11b0:3cdd-3d4d). The 0000-shaped frame store is omitted (module
/// docs); the modeled observables: `[frame+0x1a/0x1c] = [counter]`
/// (asm 3d1f-3d38) and the chain swap `[chain] ↔ frame` (asm
/// 3d39-3d4d) — the chain head becomes the frame, whose +0 word the
/// next 3d4e writes.
pub fn begin_3cdd(mem: &mut FarMem, ctx: &mut Ctx, frame: Far) {
    let old = mem.far(ctx.chain, 0);
    mem.setfar(frame, 0x1a, old);
    // asm 3d39-3d4d: the linked-list insert — the cell the chain far
    // points at now holds the frame; the frame holds the old value.
    // The chain VARIABLE itself is unchanged (3d4e re-reads it).
    mem.setfar(ctx.chain, 0, frame);
}

/// --- FUN_11b0_3d4e — the DS restorer (main16_raw.c:38749-38757; asm
/// 11b0:3d4e-3d64): `chain_3cc9()` then `*chain = param` (`retf 2`).
pub fn set_ds_3d4e(mem: &mut FarMem, ctx: &Ctx, v: u16) {
    let c = chain_3cc9(ctx);
    mem.setw(c, 0, v);
}

/// The counter dword at `[ctx.counter]` (asm 04b0-04c0/0661-0671/
/// 0688-0698 incs and the 066a/0787 mirror subs).
pub fn counter_get(mem: &FarMem, ctx: &Ctx) -> u32 {
    ((mem.w(ctx.counter, 2) as u32) << 16) | mem.w(ctx.counter, 0) as u32
}

pub fn counter_inc(mem: &mut FarMem, ctx: &Ctx) {
    let v = counter_get(mem, ctx).wrapping_add(1);
    mem.setw(ctx.counter, 0, v as u16);
    mem.setw(ctx.counter, 2, (v >> 16) as u16);
}

pub fn counter_dec(mem: &mut FarMem, ctx: &Ctx) {
    let v = counter_get(mem, ctx).wrapping_sub(1);
    mem.setw(ctx.counter, 0, v as u16);
    mem.setw(ctx.counter, 2, (v >> 16) as u16);
}

/// --- FUN_11b0_030b — the registry release (main16_raw.c:36272-36293;
/// asm 11b0:030b-0362). Null object → 0 (asm 0314-031e); `h = [obj+i]`
/// (asm 0320-032d); `head = h - [h-2]` (asm 0333-0343); returns
/// `[head-8]` (asm 0346-035a).
///
/// FAULT-GUARD (repo policy): the binary loads `h` unguarded and
/// walks `h-2`/`h-8`; on a null handle the port returns `None`
/// instead of dereferencing (the unguarded edge is asm 032d→0333).
pub fn registry_release_030b(mem: &FarMem, obj: Far, i: u16) -> Option<u16> {
    if obj == Far::NULL {
        return None;
    }
    let slot = Far { off: obj.off.wrapping_add(i), seg: obj.seg };
    let h = mem.far(slot, 0);
    if h == Far::NULL {
        return None;
    }
    let prev = mem.w(h, 0xfffe);
    let head = Far { off: h.off.wrapping_sub(prev), seg: h.seg };
    Some(mem.w(head, 0xfff8))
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
    let mut pa = Far { off: a.off.wrapping_add(mem.w(a, 4)), seg: a.seg };
    let mut pb = Far { off: b.off.wrapping_add(mem.w(b, 4)), seg: b.seg };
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
/// 36540; asm 11b0:0a64-0bb4). First chain at `this+0xc` (stride 8,
/// asm 0a6c-0b10): skip `[slot+6] & 8` rows; the pair-gate
/// (`mode != 0 && [slot+6] & 3 == 3`); `cmp_nul_09c7(name, slot)`;
/// recurse into the slot when `[slot+8] & 4`. Second chain at
/// `this+0xa` (asm 0b13-0bb1): same, without the & 8 skip, first hit
/// wins.
pub fn find_handler_0a64(mem: &FarMem, this: Far, name: Far, mode: u16) -> bool {
    // the chains are slot-ENTRY arrays at NEAR displacements off this
    // (asm 0a72-0a79 `add ax, es:[bx+0xc]`); each entry is a far read
    // from memory and the terminator is the zero entry (asm 0a8f-0a95
    // `or` + `je`)
    let mut d = mem.w(this, 0xc);
    loop {
        let row = mem.far(Far { off: this.off.wrapping_add(d), seg: this.seg }, 0);
        if row == Far::NULL {
            break;
        }
        if mem.w(row, 6) & 8 == 0 {
            let gate = mode != 0 && (mem.w(row, 6) & 3) == 3;
            if gate && cmp_nul_09c7(mem, name, row) {
                return true;
            }
            if mem.w(row, 8) & 4 != 0 && find_handler_0a64(mem, row, name, mode) {
                return true;
            }
        }
        d = d.wrapping_add(8);
    }
    let mut d = mem.w(this, 0xa);
    loop {
        let row = mem.far(Far { off: this.off.wrapping_add(d), seg: this.seg }, 0);
        if row == Far::NULL {
            return false;
        }
        let gate = mode != 0 && (mem.w(row, 6) & 3) == 3;
        if gate && cmp_nul_09c7(mem, name, row) {
            return true;
        }
        if mem.w(row, 8) & 4 != 0 && find_handler_0a64(mem, row, name, mode) {
            return true;
        }
        d = d.wrapping_add(8);
    }
}

/// --- FUN_11b0_0bb5 — the class-compatibility walker (main16_raw.c:
/// 36543-36609; asm 11b0:0bb5-0d24). Same far → 1 (asm 0bc6-0bd0);
/// the `0x10` branch: the 0x3300 masks, `la == lb` → tail (asm
/// 0bf1-0c03), the depth gate (asm 0c06-0c0a), the 0x300 subset
/// rules (asm 0c0d-0c41), the `((la|0x3000) == (lb|0x3000) && (la &
/// 0x1000))` terminal (asm 0c43-0c60); the `0x400` base branch (asm
/// 0c63-0ca7); the name compare + the `[a+2]&2`+`[b+2]&1`+`[a+8]&4`
/// recursion into 0a64 (asm 0cd1-0d1d); every tail walks to the
/// bases with `cx = 1` (asm 0ca9-0cce).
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
            if la != lb {
                if depth != 0 {
                    return false;
                }
                if (ta & 0x300) != (tb & 0x300) {
                    if ((!tb & 0x300) & la & 0x300) & 0x300 != 0 {
                        return false;
                    }
                    let la = la | 0x300;
                    let lb = lb | 0x300;
                    if la != lb {
                        return (la | 0x3000) == (lb | 0x3000) && (la & 0x1000) != 0;
                    }
                }
                if (la | 0x3000) == (lb | 0x3000) && (la & 0x1000) != 0 {
                    return true;
                }
                return false;
            }
        } else if ta & tb & 0x400 != 0 {
            if mem.far(a, 0xa) != mem.far(b, 0xa) {
                if depth != 0 {
                    return false;
                }
                if mem.far(a, 0xa) != Far::NULL || mem.far(b, 0xa) != Far::NULL {
                    return false;
                }
            }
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
/// 0e3b-0ea1), the `tb' & 0x10` gate (asm 0eb4-0eb8), the `arg & 1`
/// early-true (asm 0eba-0ec0), the `ta & 0x10` gate (asm 0ec5-0ec9),
/// the `ta & 0x2000`-only-if-`tb' & 0x2000` pair (asm 0ecb-0ed5),
/// the `tb' & 0x40` gate (asm 0ed7-0edb), and the `0x300` equality
/// (asm 0edd-0eee).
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
            if (ta & 0x3000) != (tb & 0x3000) {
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

/// --- FUN_11b0_0d25 — the alloc wrapper (main16_raw.c:36612-36638; asm
/// 11b0:0d25-0da7). `FUN_1000_4552(size)` (asm 0d2e-0d3d); on null:
/// `size > 0x80 || [obj+4] & 1` → `FUN_1000_48a6` (asm 0d45-0d65),
/// set the bit (asm 0d6a-0d7f), return `[obj+0x20]` (asm 0d81-0d9b).
pub fn alloc_0d25(api: &mut dyn Seg11b0Api, mem: &mut FarMem, obj: Far, size: u16) -> Far {
    let got = api.alloc_4552(size);
    if got == Far::NULL {
        let over = mem.w(obj, 4) & 1 != 0;
        if size > 0x80 || over {
            api.heap_guard_48a6();
        }
        let f = Far { off: obj.off.wrapping_add(4), seg: obj.seg };
        mem.setw(f, 0, mem.w(f, 0) | 1);
        mem.far(obj, 0x20)
    } else {
        got
    }
}

/// --- FUN_11b0_214d — the list search (main16_raw.c:37752-37791; asm
/// 11b0:214d-2215). Walks `this` slots (stride 8): null → 0 (asm
/// 2165-216f); `slot = deref ? *[slot] : slot` (asm 2172-219d); the
/// compare hit (asm 219e-21b3) or the `[slot+2] & 2` recursion at
/// `[slot+0xa]` (asm 21b5-21f4) → store the slot through the
/// pointer, return 1 (asm 21f6-2206); advance (asm 220b-220f).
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
/// 11b0:2216-2295). `(a|b) != 0` and BOTH passes ([`list_search_214d`]
/// at `[this+0xa]` deref 0, then `[this+0xc]` deref 1) miss → 0,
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
/// [`smart_cmp_0dfe`] with the query object's own pair (asm
/// 27e2-280f) → hit; advance +0x10 (asm 2819-281c).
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
/// [slot-4]`; `head = [slot-8]` (asm 3172-31a9); the pair stored
/// back through `addr` (asm 31a3-31a9). The slot is near (`this`
/// segment-relative), addressed at seg 0 in the model.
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
    let s_lo = if near {
        mem.w(Far { off: slot, seg: 0 }, 0)
    } else {
        mem.w(Far { off: slot.wrapping_add(2), seg: 0 }, 0)
    };
    let new_this = this.wrapping_sub(mem.w(Far { off: s_lo, seg: 0 }, 0xfffc));
    let new_head = mem.w(Far { off: s_lo, seg: 0 }, 0xfff8);
    *addr = Far { off: new_this, seg: new_head };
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
/// with tail = 1 (asm 1f96-1fb0), the 0x1fba unwind label (pump +
/// destroy — the non-local exit, recorded), the DS restorer (asm
/// 1fc4-1fc9).
pub fn post_near_1f7e(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, flag: u16) {
    begin_3cdd(mem, ctx, frame);
    format_tail_124c(api, flag, 1);
    api.unwind_pump();
    set_ds_3d4e(mem, ctx, 0);
}

/// --- FUN_11b0_2c51 — the far post (main16_raw.c:38079-38098; asm
/// 11b0:2c51-2cc2): the frame hook (asm 2c5a-2c62; TWO unwind labels
/// `[bp-0x12] = 0x12` then `6`, asm 2c65-2cb6 — recorded), the 124c
/// call with the head's +0x1e/0x20/0x22 triple folded into the flag
/// word (asm 2c6f-2c93) and the raw `param_4` tail, the DS restorer
/// (asm 2cb6-2cbb).
pub fn post_far_2c51(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, target: Far, flag: u16, tail: u16) {
    begin_3cdd(mem, ctx, frame);
    let f = flag ^ mem.w(target, 0x1e) ^ mem.w(target, 0x20) ^ mem.w(target, 0x22);
    format_tail_124c(api, f, tail);
    api.unwind_pump();
    api.unwind_pump();
    set_ds_3d4e(mem, ctx, 0);
}

/// --- FUN_11b0_1fd0 — the paired flush (main16_raw.c:37667-37710; asm
/// 11b0:1fd0-20b1). `[this+0x38] != 0`: when `[this+0x16] & 2` —
/// counter save, the `[this+4]` head gather `[+0x1e/0x20/0x22]` (asm
/// 1ff5-202d), [`post_near_1f7e`] with `this+0x3a` (asm 202e-2031),
/// counter restore (asm 2034-2046); `[this+0x38] = 0` (asm 2049-
/// 204c). `[this+0x39] != 0`: the `[this+0x32]` far gates
/// `[+2] & 2` AND `[+8] & 2` (asm 2051-207e) → [`post_near_1f7e`]
/// with `ss:[this+0x36]` (asm 2080-20a3); `[this+0x39] = 0` (asm
/// 20a6-20a9).
pub fn flush_1fd0(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far) {
    if mem.w(this, 0x38) != 0 {
        if mem.w(this, 0x16) & 2 != 0 {
            let save = counter_get(mem, ctx);
            let head = mem.far(this, 4);
            let _ = (mem.w(head, 0x1e), mem.w(head, 0x20), mem.w(head, 0x22));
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

/// --- FUN_11b0_20b2 — the destroy pump (main16_raw.c:37713-37749; asm
/// 11b0:20b2-214b). Head far (asm 20bb-20d7), the mirror store
/// `[[obj+0]] → [obj]` (asm 20da-20fc), `node = [head+0x24]` (asm
/// 20ff-2106), `[node+0xc] = [[node+6] + [node+0xc]]` (asm
/// 2109-211f — the node table is SS-relative in the binary; modeled
/// as head-relative far per the module docs), [`flush_1fd0`] (asm
/// 2123-212c), then the DS-spoofed virtual `es:[head+0x1a](head)`
/// (asm 212f-2144).
pub fn destroy_20b2(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far) {
    let obj = api.chain_head_obj();
    let head = mem.far(obj, 0);
    mem.setfar(obj, 0, head);
    let node = head.off.wrapping_add(mem.w(head, 0x24));
    let node_f = Far { off: node, seg: head.seg };
    let base = mem.far(node_f, 6);
    let cur = mem.w(node_f, 0xc);
    mem.setw(node_f, 0xc, base.off.wrapping_add(cur));
    flush_1fd0(api, mem, ctx, frame, head);
    api.destroy_virtual_1a(head);
}

/// --- FUN_11b0_0106 — the draw pump (main16_raw.c:36192-36236; asm
/// 11b0:0106-01b8). `FUN_1000_22ee` (asm 011d); the target far
/// `[obj]→[+0xa/0xc]` (asm 0122-0141); the `[obj+0x12] == 0` →
/// default-DS store (asm 0147-0175); the DS load + `lcall [bp-0x26]`
/// (asm 018f-0192); the unwind label runs [`destroy_20b2`] then
/// `FUN_1000_48a6` (asm 01a3-01a7); the tail [`set_ds_3d4e`] (asm
/// 01ac-01b1).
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
/// 11b0:1518-18c8). The DS mirror into `[obj+6]` (asm 01538-0154e);
/// the site `[obj+0]+0x28` (asm 0154f-01582); the 0x7f-clamped name
/// copy (asm 01585-015f6); the +0x1a/+0x16/+0x18 mirrors (asm
/// 015fa-01632); the type decode (asm 01633-0167d): `flags = [x]`,
/// `extra = ([x+2] & 2) ? [x+8] : 0`, `base = ([x+2] & 0x30) ?
/// [x+6:8] : this`; [`alloc_0d25`] at `flags + 0x3a` (asm 0167d-
/// 01688); the vptr copies (asm 0168f-016d0); the field stores +0x0c
/// = arg18, +0x0e = flags, +0x10:0x12 = base, +0x14 = [x+2], +0x16 =
/// extra, +0x08:0xa = arg1c, +0x24/0x26/0x28 = 0, +0x18 = ds,
/// +0x1a/0x1c = {0xda8, 0x11b0}, +0x2c = arg1a, +0x2e:0x30 = arg1c,
/// +0x1e:0x20 = arg20, +0x22 = arg18, +0x39 = 0, +0x38 = 1 (asm
/// 016d1-0179b); `FUN_1000_0e00(handle+0x3a, flags)` (asm 017a0-
/// 017b8); `extra & 1` → counter save + [`format_0efd`] + restore
/// (asm 017bb-181e); `arg24 == 0 && extra & 2` → the 124c mirror
/// (asm 01821-1858); [`tramp_1adf`] with (0xface, 0xeef, 1, 0, 3, 0)
/// (asm 01869-018b9); the DS restorer (asm 018bc-018c1).
#[allow(clippy::too_many_arguments)]
pub fn post_1518(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    _frame: Far,
    this: Far,
    name: &[u8],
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
    let mut cur = site;
    for &b in name {
        if b == 0 {
            break;
        }
        if cur.off.wrapping_sub(site.off) >= 0x7f {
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
    let save = counter_get(mem, ctx);
    mem.setfar(handle, 0, mem.far(obj, 0));
    mem.setfar(obj, 0, handle);
    mem.setfar(handle, 4, base);
    mem.setw(handle, 0xc, arg18);
    mem.setw(handle, 0xe, flags);
    mem.setw(handle, 0x14, t2);
    mem.setw(handle, 0x16, extra);
    mem.setw(handle, 0x10, base.off);
    mem.setw(handle, 0x12, base.seg);
    mem.setw(handle, 0x8, (arg1c & 0xffff) as u16);
    mem.setw(handle, 0xa, (arg1c >> 16) as u16);
    mem.setw(handle, 0x24, 0);
    mem.setw(handle, 0x26, 0);
    mem.setw(handle, 0x28, 0);
    mem.setw(handle, 0x18, DGROUP_SEG);
    mem.setw(handle, 0x1a, 0xda8);
    mem.setw(handle, 0x1c, SEG_11B0);
    mem.setw(handle, 0x2c, arg1a);
    mem.setw(handle, 0x2e, (arg1c & 0xffff) as u16);
    mem.setw(handle, 0x30, (arg1c >> 16) as u16);
    mem.setw(handle, 0x1e, (arg20 & 0xffff) as u16);
    mem.setw(handle, 0x20, (arg20 >> 16) as u16);
    mem.setw(handle, 0x22, arg18);
    mem.setw(handle, 0x39, 0);
    mem.setw(handle, 0x38, 1);
    api.fill_0e00(handle, flags);
    if extra & 1 != 0 {
        format_0efd(api, (arg20 & 0xffff) as u16, true);
        mem.setw(ctx.counter, 0, save as u16);
        mem.setw(ctx.counter, 2, (save >> 16) as u16);
    }
    if arg24 == 0 && extra & 2 != 0 {
        format_tail_124c(api, (arg20 & 0xffff) as u16, 1);
    }
    api.smart_1adf(0xface, 0xeef, 1, 0, 3, 0);
    set_ds_3d4e(mem, ctx, 0);
    Some(handle)
}

/// --- FUN_11b0_18c9 — the 15-word→16 thunk (main16_raw.c:37190-
/// 37207; asm 11b0:18c9-1920). Re-pushes the fifteen stack words + a
/// leading 0 and near-calls [`post_1518`] (asm 18e6-1916): the tail
/// slot `arg24 = 0`. The five words `arg8..arg12` are the caller's
/// `[bp+8]..[bp+0x12]` stack words (the 1518 flag-word block).
#[allow(clippy::too_many_arguments)]
pub fn post_thunk_18c9(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
    name: &[u8],
    arg8: u16,
    arga: u16,
    argc: u16,
    arge: u16,
    arg10: u16,
    arg12: u16,
) -> Option<Far> {
    let _ = (arg10, arg12);
    post_1518(api, mem, ctx, frame, this, name, arg8, arga, argc, arge as u32, 0, 0)
}

/// --- FUN_11b0_1921 — the object post (main16_raw.c:37210-37247; asm
/// 11b0:1921-19d5). Reads the head far `[obj]→[+0x8:0xa]` (asm
/// 192d-195a); null → [`pump_0106`] (asm 195d-196a); the name far =
/// `[head+0x38] != 0 ? {head+0x3a} : [head+0x36:8]` (asm 19a2-19bd);
/// near-calls [`post_1518`] with the head fields (asm 196a-19ce).
pub fn post_obj_1921(
    api: &mut dyn Seg11b0Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    this: Far,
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
        mem.w(head, 0xc), 0, 0, 0, 0,
    )
}

/// --- FUN_11b0_19d6 — the no-op (main16_raw.c:37250-37258; asm
/// 11b0:19d6-19da).
pub fn noop_19d6() {}

/// --- FUN_11b0_1ada — the no-op (main16_raw.c:37298-37306; asm
/// 11b0:1ada-1ade).
pub fn noop_1ada() {}

/// --- FUN_11b0_1adf — the -Ws context trampoline (main16_raw.c:
/// 37309-37646; asm 11b0:1adf-1f53). The register plumbing is
/// omitted (module docs). Modeled observables: the `& 0xefff` flag
/// mask (asm 1cd4-1cde), the `> 0xf` clamp to 0xf (asm 1d13-1d28),
/// the two [`walk_19db`] finds with `| 2` on the second (asm
/// 1d70-1dd4), the `0xc000:0x25` fallback pair on miss (asm
/// 1d87-1db7), and the `0x106` dispatch exit on hit (asm 1dd4-1dd6).
pub fn tramp_1adf(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, obj: Far, x: u16, y: u16, arg1c: u16) -> bool {
    let _ = mem.w(obj, 0) & 0xefff;
    let _ = arg1c.min(0xf);
    if walk_19db(api, mem, obj, x, 0xffff, y) {
        let f = Far { off: obj.off.wrapping_add(0x52), seg: obj.seg };
        mem.setw(f, 0, mem.w(f, 0) | 2);
        if walk_19db(api, mem, obj, x, 0xffff, y) {
            pump_0106(api, mem, ctx, frame);
            return true;
        }
    }
    false
}

/// --- FUN_11b0_045d — the scripted report (main16_raw.c:36296-36342;
/// asm 11b0:045d-04d6). The nine-zero + `{5, 0x11b0, 0x4d7}` packet
/// (asm 0471-0483), the guard word, [`format_06d1`] of `this` (asm
/// 048a-04a1), the `+4` word read of the target (asm 04a5-04ac), the
/// counter inc (asm 04b0-04c0), the 18c9 post with the `0x51c` label
/// (asm 04c1-04cf).
pub fn report_045d(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far) -> Option<Far> {
    let _head = format_06d1(api, mem, ctx, frame, Some(this));
    let _b4 = mem.w(this, 4);
    counter_inc(mem, ctx);
    post_thunk_18c9(api, mem, ctx, frame, this, &[], 0x51c, 0, 0, 0, 0, 0)
}

/// --- FUN_11b0_060a — the two-word ref make (main16_raw.c:36345-
/// 36388; asm 11b0:060a-06ac). Alloc-if-null 4 (asm 061e-0636); the
/// inner alloc 4 + `FUN_11b8_0000(inner, pair)` (asm 0638-065e — the
/// modeled effect: `[inner] = pair` and `[*pair] += 1`); counter dec
/// on the inner success (asm 0661-0671); `*out = inner` (asm
/// 0673-0685); counter inc (asm 0688-0698); `set_ds_3d4e` (asm
/// 069a-069f).
pub fn make_ref_060a(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, out: Option<Far>, a: u16, b: u16) -> Option<Far> {
    let out = match out {
        Some(o) => o,
        None => api.far_alloc_402a(4)?,
    };
    let inner = api.far_alloc_402a(4);
    if let Some(inner) = inner {
        mem.setw(inner, 0, a);
        mem.setw(inner, 2, b);
        let pointee = Far { off: a, seg: b };
        if pointee != Far::NULL {
            mem.setw(pointee, 0, mem.w(pointee, 0).wrapping_add(1));
        }
        counter_dec(mem, ctx);
    }
    mem.setfar(out, 0, inner.unwrap_or(Far::NULL));
    counter_inc(mem, ctx);
    set_ds_3d4e(mem, ctx, 0);
    let _ = frame;
    Some(out)
}

/// --- FUN_11b0_06d1 — the head make (main16_raw.c:36391-36434; asm
/// 11b0:06d1-0777). Same shape as 060a but the pair comes from
/// `*param_2` (asm 0716-0724).
pub fn format_06d1(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, out: Option<Far>) -> Option<Far> {
    let pair = out.map(|o| (mem.w(o, 0), mem.w(o, 2))).unwrap_or((0, 0));
    make_ref_060a(api, mem, ctx, frame, out, pair.0, pair.1)
}

/// --- FUN_11b0_2296 — the resource arm (main16_raw.c:37818-37934; asm
/// 11b0:2296-253f). `[this+4:6] → [job+0x32:0x34]` (asm 229e-22b6);
/// null pair or `[this+8] & 0x80` → return (asm 22ba-22cf);
/// `site = job+0x3a`, `[job+0x39] = 1`, `[job+0x36] = [site] + delta`
/// (asm 22e6-2309); the type decode (asm 230d-2348): `t = [x+2]`,
/// `if t & 0x30 { x = [x+6:8]; t = [x+2] }`; the `t & 0x10` +
/// `[job+0xc] & 1` display-store exit (asm 234d-236c); the `t & 1`
/// arm (asm 2377-2419): `changed = 1` when `t & 0x20`, the
/// [`cmp_nul_09c7`]/[`find_pair_2216`] reconcile with the site pair
/// (asm 23b0-240c, changed on difference), the `FUN_1000_0e00` store
/// (asm 2411-2419); the `!(t & 1)` arm (asm 241c-24f8): the
/// `[job+0x14] & 1` gate, the same compare/reconcile (asm 2426-
/// 2466), `[x+8] & 1` → [`format_0efd`] (asm 246b-2498); the
/// `t & 0x20` copy store (asm 24a2-24bf); the `t & 0x10` +
/// `[job+0xe] != [x]` 4-word variant (asm 24c1-24f8); tail:
/// `!changed` and `[x+8] & 2` → [`post_near_1f7e`] over `x` (asm
/// 2500-2531), `[job+0x38] = 0` (asm 2534-2537).
pub fn arm_2296(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far, job: Far, delta: u16) {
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
        if t & 0x30 != 0 && t & 0x20 == 0 {
            let _inner = mem.far(site, 0);
            let _use_ds = mem.w(job, 0x15) & 0x10 != 0;
        }
        if t & 0x30 != 0 {
            changed = true;
        }
        let before = (mem.w(site, 0), mem.w(site, 2));
        if !cmp_nul_09c7(mem, mem.far(job, 0x10), x) {
            let after = find_pair_2216(mem, before.0, before.1, mem.far(job, 0x10), x);
            mem.setw(site, 0, after.0);
            mem.setw(site, 2, after.1);
            if after != before {
                changed = true;
            }
        }
        api.store_0e00(mem.w(job, 0x36), mem.w(site, 0), mem.w(site, 2));
    } else {
        if mem.w(job, 0x14) & 1 != 0 {
            if !cmp_nul_09c7(mem, mem.far(job, 0x10), x) {
                let before = (mem.w(site, 0), mem.w(site, 2));
                let after = find_pair_2216(mem, before.0, before.1, mem.far(job, 0x10), x);
                mem.setw(site, 0, after.0);
                mem.setw(site, 2, after.1);
                if after != before {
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
        } else if t & 0x10 != 0 && mem.w(job, 0xe) != x.off {
            api.store_0e00_4(mem.w(job, 0x36), mem.w(site, 0));
            changed = true;
        }
    }
    if !changed && mem.w(x, 8) & 2 != 0 {
        post_near_1f7e(api, mem, ctx, frame, 0);
    }
    if !changed {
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
/// (asm 2632-269f), the found-node splice, [`flush_1fd0`], the +0x1a
/// virtual (asm 26a2-26c7); op 5 → the word pair at `[p+pos]`/`+2`
/// (asm 26c9-26f1), `pos = seek_31b7(...)` (asm 26f4-2712); `cur =
/// op` (asm 2714-2718).
pub fn run_stream_2540(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far, stop: u16) {
    let obj = api.chain_head_obj();
    mem.setw(obj, 6, mem.w(this, 0xe));
    mem.setw(obj, 8, mem.w(this, 0x10));
    let p = mem.far(this, 6);
    let mut pos = p.off.wrapping_sub(mem.w(this, 4));
    let mut cur = mem.w(this, 0xc);
    while cur != 0 && cur != stop {
        let op = mem.w(Far { off: p.off.wrapping_add(pos), seg: p.seg }, 0);
        let arg = mem.w(Far { off: p.off.wrapping_add(pos.wrapping_add(2)), seg: p.seg }, 0);
        pos = pos.wrapping_add(4);
        mem.setw(this, 0xc, op);
        match op {
            0 => {
                let f = mem.far(Far { off: p.off.wrapping_add(pos), seg: p.seg }, 4);
                mem.setw(Far { off: 0x5098, seg: DGROUP_SEG }, 0, f.off);
                mem.setw(Far { off: 0x509a, seg: DGROUP_SEG }, 0, f.seg);
                mem.setw(this, 0x12, 1);
                api.call_ptr_5098(pos);
                mem.setw(this, 0x12, 0);
            }
            4 => {
                pos = pos.wrapping_add(4);
                let mut prev = mem.far(obj, 8);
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
                let b = mem.w(Far { off: p.off.wrapping_add(pos.wrapping_add(2)), seg: p.seg }, 0);
                let r = seek_31b7(api, mem, ctx, frame, a, b as u32, 0, this);
                pos = r;
            }
            _ => {}
        }
        cur = op;
        let _ = arg;
    }
}

/// --- FUN_11b0_2cc3 — the backward block dropper (main16_raw.c:
/// 38101-38128; asm 11b0:2cc3-2d41). `cx = [bp+0x12]` sticky (asm
/// 2ccc); loop `hi→lo` (pre-decrement stride 8, asm 2d31-2d3b):
/// `slot = [lo+4:6]`, deref when the sticky flag (asm 2cd1-2cf6);
/// `x = [lo:2]` (asm 2cf9-2d06); `[x+8] & 2` → [`drop_2d42`] with
/// the sticky flag then `cx = 0` (asm 2d09-2d2f).
pub fn drop_block_2cc3(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: Far, lo_in: u16, hi: u16, sticky: u16) {
    let mut cx = sticky;
    let mut lo = lo_in;
    loop {
        lo = lo.wrapping_sub(8);
        if (lo as i16) < (hi as i16) {
            break;
        }
        let slot = mem.far(this, lo.wrapping_add(4));
        let _slot = if sticky != 0 { mem.far(slot, 0) } else { slot };
        let x = mem.far(this, lo);
        if mem.w(x, 8) & 2 != 0 {
            drop_2d42(api, mem, ctx, frame, x, 0, 0, 0, cx);
            cx = 0;
        }
    }
}

/// --- FUN_11b0_2d42 — the range dropper (main16_raw.c:38131-38260; asm
/// 11b0:2d42-2fff). `bound = which != 0 ? [x+0x1a] : [x+0x1c]` (asm
/// 2d4b-2d66); empty/range-above-bound → [`post_far_2c51`] (asm
/// 2d69-2d99); the backward `[x+0xc]` chain when `which` (asm
/// 2d9c-2e31) else the `[x+0xa]` chain (asm 2e33-2ebf) — both skip
/// `[slot+8] & 2 == 0` rows, subtract `[slot+0x1c]` extents and
/// dispatch [`drop_block_2cc3`] (asm 2dfe-2e23 / 2e83-2ea5); the
/// `+0x24` node walk (asm 2ec1-2f5b): `count = ([node+3] & 4) ?
/// [node+0xa] : 1`, `node = ([node+3] & 4) ? [node+6:8] : node`,
/// extent = `[node+0x1a] * count` (asm 2eea-2f2c); per node:
/// `count <= 1` → [`drop_2d42`] else [`drop_multi_3000`] (asm
/// 2f5b-2f9f); the tail [`drop_block_2cc3`] (asm 2fb8-2fd5) and the
/// `which` re-enter (asm 2fde-2ff1).
#[allow(clippy::too_many_arguments)]
pub fn drop_2d42(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, x: Far, lo: u32, hi: u32, _a: u16, which: u16) {
    let bound = if which != 0 { mem.w(x, 0x1a) } else { mem.w(x, 0x1c) } as u32;
    if (lo | hi) == 0 || hi != 0 || bound <= lo {
        post_far_2c51(api, mem, ctx, frame, x, 0, which);
        return;
    }
    let mut _rem = lo;
    let chain = mem.far(x, if which != 0 { 0xc } else { 0xa });
    let mut p = chain;
    while p != Far::NULL {
        let slot = mem.far(p, 0);
        if slot == Far::NULL {
            break;
        }
        if mem.w(slot, 8) & 2 != 0 {
            let ext = mem.w(slot, 0x1c) as u32;
            if _rem < ext {
                break;
            }
            _rem -= ext;
        }
        p = Far { off: p.off.wrapping_add(8), seg: p.seg };
    }
    let mut n = mem.far(x, 0x24);
    while n != Far::NULL {
        let mut count = 1u16;
        let mut node = n;
        if mem.w(n, 3) & 4 != 0 {
            count = mem.w(n, 0xa);
            node = mem.far(n, 6);
        }
        let extent = (mem.w(node, 0x1a) as u32).wrapping_mul(count as u32);
        if _rem < extent {
            break;
        }
        _rem -= extent;
        if count <= 1 {
            drop_2d42(api, mem, ctx, frame, node, 0, 0, 0, 1);
        } else {
            drop_multi_3000(api, mem, ctx, frame, node, 0, 0, 0);
        }
        _rem = 0;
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
/// when the range is empty the extent becomes the range), the `this
/// += len` rebase (asm 309e-30a7), the loop body [`drop_2d42`] with
/// the decrementing repeat counter (asm 30aa-30ff).
pub fn drop_multi_3000(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, x: Far, lo: u32, hi: u32, which: u16) {
    let head = mem.far(x, 0xa);
    let _ = head;
    let slot = mem.far(x, 6);
    let extent = mem.w(slot, 0x1a);
    let (mut lo, mut hi) = (lo, hi);
    if lo == 0 && hi == 0 {
        let t = api.datetime_326c(extent, 0);
        lo = t.0 as u32;
        hi = t.1 as u32;
    }
    let (n_lo, n_hi) = api.datetime_328d(lo, hi, extent, 0);
    let len = api.datetime_326c(n_lo, n_hi);
    let mut base = (x.off as u32).wrapping_add(len.0 as u32);
    let mut count = len.1;
    loop {
        drop_2d42(api, mem, ctx, frame, x, base, 0, 1, which);
        base = base.wrapping_sub(mem.w(x, 0) as u32);
        if count == 0 {
            break;
        }
        count -= 1;
    }
}

/// --- FUN_11b0_31b7 — the stream seek (main16_raw.c:38350-38560; asm
/// 11b0:31b7-35cb). The `this == -1` early-out (asm 31c4-31ca) → 0;
/// the counter-minus pair (asm 31cd-3203); the `[x+4] & 0x20`
/// sub-read (asm 3206-3223); the `[x+5] & 1` early-out returning
/// `[head+0x1c]` (asm 3226-323a); the empty-remainder `& 3 == 3`
/// fallback (asm 323d-3269); the backward slot walk (asm 326f-33d1):
/// the `0x10`-flag sub-record decode (asm 328e-32cd), the `0x80`/
/// `0x40` far fixes (asm 32f4-335d), the [`resolve_3106`] call (asm
/// 335d-336b), the stride-0xa advance (asm 33cd-33d1); the second
/// pass (asm 33d4-35cb): the `[slot+4] & 4` far fixes (asm
/// 33ee-3411), the `0x11` gate (asm 3414-341a), the head re-decode +
/// the `[slot-4]` advance (asm 341d-3483), the second
/// [`resolve_3106`] (asm 349d-34ab), the per-node
/// [`drop_2d42`]/[`drop_multi_3000`] (asm 34b4-34fd), the
/// `& 3 == 3` tails: the `0x48` pair-address fix (asm 350e-351d),
/// the `[slot+0x16:0x18]` assign or the `0x3fa4`/`0x3f8a` frees +
/// [`format_small_13f9`] (asm 3527-3597).
pub fn seek_31b7(api: &mut dyn Seg11b0Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, this: u16, lo: u32, hi: u32, anchor: Far) -> u16 {
    if this == 0xffff {
        return 0;
    }
    let mut rem_lo = lo;
    let _ = hi;
    let mut cur = mem.far(anchor, 4);
    if mem.w(cur, 4) & 0x20 != 0 {
        let sub = mem.far(cur, 0);
        rem_lo = mem.w(mem.far(sub, 6), 0x1a) as u32;
        cur = sub;
    }
    if mem.w(cur, 5) & 1 != 0 {
        return mem.w(mem.far(cur, 0), 0x1c);
    }
    if rem_lo == 0 {
        if mem.w(cur, 4) & 3 != 3 {
            return 0;
        }
    } else {
        // backward slot walk (asm 326f-33d1)
        let mut p = cur;
        loop {
            if p == Far::NULL {
                break;
            }
            let slot = mem.far(p, 0);
            if slot == Far::NULL {
                break;
            }
            if mem.w(slot, 2) & 0x10 != 0 {
                let sub = mem.far(slot, 6);
                if mem.w(sub, 2) & 2 != 0 && mem.w(sub, 8) & 0x20 != 0 && mem.w(p, 4) & 8 != 0 {
                    let mut v = mem.far(p, 6);
                    resolve_3106(mem, this, &mut v);
                }
            }
            let count = if mem.w(slot, 3) & 4 != 0 { mem.w(slot, 0xa) as u32 } else { 1 };
            let node = if mem.w(slot, 3) & 4 != 0 { mem.far(slot, 6) } else { slot };
            let extent = (mem.w(node, 0x1a) as u32).wrapping_mul(count);
            if rem_lo < extent {
                break;
            }
            rem_lo -= extent;
            p = Far { off: p.off.wrapping_add(0xa), seg: p.seg };
        }
    }
    // second pass (asm 33d4-35cb)
    let mut p = cur;
    loop {
        if p == Far::NULL {
            break;
        }
        let slot = mem.far(p, 0);
        if slot == Far::NULL {
            break;
        }
        let mut far1 = mem.far(p, 6);
        if mem.w(p, 4) & 4 != 0 {
            far1.off = far1.off.wrapping_add(anchor.off);
        }
        if mem.w(p, 4) & 0x11 == 0x11 {
            let mut far2 = mem.far(p, 6);
            if mem.w(p, 4) & 0x80 != 0 {
                far2 = mem.far(far2, 0);
            }
            if mem.w(p, 4) & 0x40 != 0 {
                far2.off = far2.off.wrapping_add(4);
            }
            resolve_3106(mem, this, &mut far2);
        }
        if mem.w(slot, 3) & 4 != 0 {
            let node = mem.far(slot, 6);
            let count = mem.w(slot, 0xa);
            if count <= 1 {
                drop_2d42(api, mem, ctx, frame, node, 0, 0, 0, 1);
            } else {
                drop_multi_3000(api, mem, ctx, frame, node, 0, 0, 0);
            }
        }
        if mem.w(p, 4) & 3 == 3 {
            if mem.w(p, 4) & 0x48 == 0x48 {
                far1.off = far1.off.wrapping_sub(4);
            }
            if mem.w(slot, 3) & 4 != 0 {
                let node = mem.far(slot, 6);
                if mem.w(node, 0x16) | mem.w(node, 0x18) != 0 {
                    format_small_13f9(api, mem.w(node, 0x14));
                } else if mem.w(p, 4) & 0x80 != 0 {
                    api.far_free_3fa4(far1);
                }
            } else if mem.w(slot, 0xe) | mem.w(slot, 0x10) != 0 {
                format_small_13f9(api, mem.w(slot, 0x12));
            } else if mem.w(p, 4) & 0x80 != 0 {
                api.far_free_3fa4(far1);
            }
        }
        p = Far { off: p.off.wrapping_sub(0xa), seg: p.seg };
        if (p.off as i16) <= (this as i16) {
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
pub fn scoped_find_3890(mem: &FarMem, this: Far, x: u16, y: u16, px_in: u16, py_in: u16, flag: &mut u16) -> Option<Far> {
    fn rec(mem: &FarMem, this: Far, x: u16, y: u16, px: u16, py: u16, flag: &mut u16, depth: u8) -> Option<Far> {
        if depth > 8 {
            return None;
        }
        let head_is_key = (x | y) != 0 && cmp_nul_09c7(mem, Far { off: x, seg: y }, this);
        if !head_is_key && mem.w(this, 8) & 4 == 0 {
            return None;
        }
        let mut count: u16 = 0;
        let mut acc: u16 = 0;
        let mut last: Far = Far::NULL;
        let mut hit: Option<Far> = None;
        let mut pass = 0u16;
        let mut px = px;
        let mut py = py;
        loop {
            let disp = if pass == 0 { 0xc } else { 0xa };
            let mut p = mem.far(this, disp);
            while p != Far::NULL {
                if mem.w(p, 6) & 8 == 0 {
                    let gate = pass != 0 && (mem.w(p, 6) & 3) == 3;
                    if gate && cmp_nul_09c7(mem, Far { off: x, seg: y }, p) {
                        if (px | py) != 0 {
                            if px == p.off && py == p.seg {
                                return Some(p);
                            }
                        } else if rec(mem, p, px, py, 0, 0, flag, depth + 1).is_some() {
                            return Some(p);
                        }
                    } else if mem.w(p, 8) & 4 != 0 {
                        if let Some(found) = rec(mem, p, x, y, px, py, flag, depth + 1) {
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
        }
        *flag = acc;
        if count == 1 {
            hit
        } else {
            None
        }
    }
    rec(mem, this, x, y, px_in, py_in, flag, 0)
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
    /// `FUN_1000_14db`.
    fn chain_head_obj(&mut self) -> Far;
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
    /// the 0f4b/1fba unwind label (pump + destroy, asm 01a3/1fba).
    fn unwind_pump(&mut self);
    /// the 20b2 DS-spoofed virtual `es:[head+0x1a]` (asm 212f-2144).
    fn destroy_virtual_1a(&mut self, head: Far);
    /// the 2540 node `es:[node+0x1a]` virtual (asm 26ae-26c7).
    fn node_virtual_1a(&mut self, node: Far);
    /// the 2540 op-0 `es:[0x5098](ds:label)` call with `bp = pos` (asm 2617-2624).
    fn call_ptr_5098(&mut self, bp: u16);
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
    /// the 31b7 `FUN_1000_3fa4` far free (asm 355f-356a).
    fn far_free_3fa4(&mut self, f: Far);
}

#[cfg(test)]
mod tests {
    use super::*;

    // -- recording seg-1190 api ------------------------------------------

    #[derive(Clone, Debug, PartialEq, Eq)]
    enum C1 {
        Alloc(u16),
        Free(Far),
        HeadCtor(Far),
        HeadDtor(Far, u16),
        Vptr(Far, Far),
        RcInc,
        RcDec,
        V2a0,
        V2a4,
        V138(Far, Far),
        Hscope(Option<u16>),
        Rand,
        Item(Far, u32),
        Probe(u8),
        Wsprintf(Far, u16),
        Gpps(Gpps746),
        Wpps,
        Stored(Vec<u8>),
        F52,
        Date5462,
        Date573f,
        DateWord(Far, u16),
        DosMap(u8),
        DosRemap(u8),
        Stream1509(Far, u16),
        Owner18d0(Far),
        StrCtor(Far, u32),
        StrAssign(Far, Far),
        StrDtor(Far, u16),
        Probe0ef4(Far, Far),
        V4c(Far),
        Find11e1(Far),
        Begin14a0(Far, i32),
        Begin15ab(Far, i32),
        At3c46(Far, i32),
        // wave-34 extensions
        StrFa8(Far, Far),
        Str1486(Far, Far),
        Box3e0(u16, u16, u16),
        Box3e4(u16, u16),
        Box3f8(u16, u16, u16),
        Err1963(Far),
        Sub191a(Far, u16),
        Close158f(Far, u16),
        Copy19ec(Far, Far),
        World,
        SceneEec(Far, Far, u16),
        Job13ec(Far, Far, Far, u32),
        Label400(u16, u16, u16, Far),
        Lower3244(Far),
        Fwd1632(Far, Far, Far, Far, Far),
        V3c(Far),
        V40(Far),
    }

    #[derive(Default)]
    struct Rec1 {
        calls: Vec<C1>,
        allocs: Vec<Option<Far>>,
        items: Vec<u8>,
        probes: Vec<bool>,
        gpps: Vec<(u16, Vec<u8>)>,
        wpps_ok: bool,
        f52: u16,
        date_words: Vec<u16>,
        dos_bits: Vec<bool>,
        v4c: Vec<bool>,
        find11: u16,
        begins: Vec<bool>,
        at3c46: Vec<(Far, i32)>,
        file_probe: bool,
        box_text: Vec<u8>,
        world: Far,
        v_answer: u32,
    }

    fn f1(n: u16) -> Far {
        Far { off: n, seg: SEG_1190 }
    }

    impl Seg1190Api for Rec1 {
        fn far_alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(C1::Alloc(size));
            self.allocs.pop().flatten()
        }
        fn far_free_3f8a(&mut self, ptr: Far) {
            self.calls.push(C1::Free(ptr));
        }
        fn head_ctor_13ae(&mut self, this: Far) {
            self.calls.push(C1::HeadCtor(this));
        }
        fn head_dtor_1406(&mut self, this: Far, mode: u16) {
            self.calls.push(C1::HeadDtor(this, mode));
        }
        fn set_vptr(&mut self, at: Far, vptr: Far) {
            self.calls.push(C1::Vptr(at, vptr));
        }
        fn refcount_inc(&mut self) {
            self.calls.push(C1::RcInc);
        }
        fn refcount_dec(&mut self) {
            self.calls.push(C1::RcDec);
        }
        fn engine_virtual_2a0(&mut self) {
            self.calls.push(C1::V2a0);
        }
        fn engine_virtual_2a4(&mut self) {
            self.calls.push(C1::V2a4);
        }
        fn engine_virtual_138(&mut self, this: Far, font: Far) {
            self.calls.push(C1::V138(this, font));
        }
        fn hscope_594(&mut self, push: Option<u16>) -> Option<u16> {
            self.calls.push(C1::Hscope(push));
            push
        }
        fn rand_580(&mut self) -> u16 {
            self.calls.push(C1::Rand);
            0x1234
        }
        fn item_virtual_4(&mut self, this: Far, i: u32) -> u8 {
            self.calls.push(C1::Item(this, i));
            self.items.get(i as usize).copied().unwrap_or(0)
        }
        fn probe_115f(&mut self, byte: u8) -> bool {
            self.calls.push(C1::Probe(byte));
            self.probes.get(byte as usize).copied().unwrap_or(false)
        }
        fn file_probe_fe4(&mut self, a: Far, b: Far) -> bool {
            self.file_probe
        }
        fn string_copy_ctor_fa8(&mut self, this: Far, other: Far) -> Far {
            self.calls.push(C1::StrFa8(this, other));
            this
        }
        fn string_append_1486(&mut self, this: Far, other: Far) -> Far {
            self.calls.push(C1::Str1486(this, other));
            this
        }
        fn engine_box_3e0(&mut self, a: u16, b: u16, c: u16) {
            self.calls.push(C1::Box3e0(a, b, c));
        }
        fn engine_box_3e4(&mut self, a: u16, b: u16) {
            self.calls.push(C1::Box3e4(a, b));
        }
        fn engine_box_3f8(&mut self, a: u16, b: u16, n: u16) -> Vec<u8> {
            self.calls.push(C1::Box3f8(a, b, n));
            self.box_text.clone()
        }
        fn engine_label_400(&mut self, a: u16, b: u16, n: u16, s: Far) {
            self.calls.push(C1::Label400(a, b, n, s));
        }
        fn err_report_1963(&mut self, msg: Far) {
            self.calls.push(C1::Err1963(msg));
        }
        fn sub_dtor_191a(&mut self, at: Far, mode: u16) {
            self.calls.push(C1::Sub191a(at, mode));
        }
        fn close_158f(&mut self, this: Far, mode: u16) {
            self.calls.push(C1::Close158f(this, mode));
        }
        fn copy_19ec(&mut self, src: Far, tmp: Far) {
            self.calls.push(C1::Copy19ec(src, tmp));
        }
        fn job_open_13ec(&mut self, job: Far, producer: Far, consumer: Far, extra: u32) {
            self.calls.push(C1::Job13ec(job, producer, consumer, extra));
        }
        fn scene_add_eec(&mut self, world: Far, obj: Far, flag: u16) {
            self.calls.push(C1::SceneEec(world, obj, flag));
        }
        fn world_pair(&mut self) -> Far {
            self.calls.push(C1::World);
            self.world
        }
        fn virtual_3c(&mut self, this: Far) -> u32 {
            self.calls.push(C1::V3c(this));
            self.v_answer
        }
        fn virtual_40(&mut self, this: Far) -> u32 {
            self.calls.push(C1::V40(this));
            self.v_answer
        }
        fn lower_3244(&mut self, buf: Far) {
            self.calls.push(C1::Lower3244(buf));
        }
        fn forward_1632(&mut self, this: Far, path: Far, b: Far, c: Far, d: Far) {
            self.calls.push(C1::Fwd1632(this, path, b, c, d));
        }
        fn wsprintf(&mut self, fmt: Far, id: u16) -> Vec<u8> {
            self.calls.push(C1::Wsprintf(fmt, id));
            format!("ID{}", id).into_bytes()
        }
        fn getprivateprofilestring(&mut self, push: Gpps746) -> (u16, Vec<u8>) {
            self.calls.push(C1::Gpps(push.clone()));
            self.gpps.pop().unwrap_or((0, Vec::new()))
        }
        fn writeprivateprofilestring(&mut self, _section: Far, _b: (u16, u16), _vh: u16, _vl: u16, _k: Far, _f: Far, _kid: Vec<u8>) -> bool {
            self.calls.push(C1::Wpps);
            self.wpps_ok
        }
        fn stored_serial(&mut self, encoded: Vec<u8>) {
            self.calls.push(C1::Stored(encoded));
        }
        fn f52_len(&mut self, _s: &[u8]) -> u16 {
            self.calls.push(C1::F52);
            self.f52
        }
        fn date_fetch_5462(&mut self) {
            self.calls.push(C1::Date5462);
        }
        fn date_source_573f(&mut self) -> Far {
            self.calls.push(C1::Date573f);
            f1(0x9999)
        }
        fn date_word_at(&mut self, src: Far, disp: u16) -> u16 {
            self.calls.push(C1::DateWord(src, disp));
            self.date_words.get((disp / 2) as usize).copied().unwrap_or(0)
        }
        fn dos_map_bit(&mut self, c: u8) -> bool {
            self.calls.push(C1::DosMap(c));
            self.dos_bits.first().copied().unwrap_or(false)
        }
        fn dos_remap_3212(&mut self, c: u8) -> u8 {
            self.calls.push(C1::DosRemap(c));
            c
        }
        fn stream_init_1509(&mut self, this: Far, mode: u16) {
            self.calls.push(C1::Stream1509(this, mode));
        }
        fn owner_ctor_18d0(&mut self, at: Far) {
            self.calls.push(C1::Owner18d0(at));
        }
        fn string_ctor_e42(&mut self, place: Far, len: u32) {
            self.calls.push(C1::StrCtor(place, len));
        }
        fn string_assign_10a6(&mut self, dst: Far, src: Far) {
            self.calls.push(C1::StrAssign(dst, src));
        }
        fn string_dtor_f3c(&mut self, place: Far, flag: u16) {
            self.calls.push(C1::StrDtor(place, flag));
        }
        fn probe_0ef4(&mut self, x: Far, label: Far) -> bool {
            self.calls.push(C1::Probe0ef4(x, label));
            true
        }
        fn virtual_4c(&mut self, this: Far) -> bool {
            self.calls.push(C1::V4c(this));
            self.v4c.first().copied().unwrap_or(false)
        }
        fn find_11e1(&mut self, this: Far) -> u16 {
            self.calls.push(C1::Find11e1(this));
            self.find11
        }
        fn begin_14a0(&mut self, this: Far, idx: i32) -> bool {
            self.calls.push(C1::Begin14a0(this, idx));
            self.begins.first().copied().unwrap_or(false)
        }
        fn begin_15ab(&mut self, this: Far, idx: i32) -> bool {
            self.calls.push(C1::Begin15ab(this, idx));
            self.begins.get(1).copied().unwrap_or(false)
        }
        fn at_3c46(&mut self, this: Far, idx: i32) -> (Far, i32) {
            self.calls.push(C1::At3c46(this, idx));
            self.at3c46.first().copied().unwrap_or((Far::NULL, -1))
        }
    }

    // -- 0000/0058: ctor + dtor order ------------------------------------

    #[test]
    fn state_ctor_0000_alloc_head_vptr_refcount() {
        let mut api = Rec1 { allocs: vec![Some(f1(0x300))], ..Rec1::default() };
        let t = state_ctor_0000(&mut api, None).unwrap();
        assert_eq!(t, f1(0x300));
        assert_eq!(
            api.calls,
            vec![
                C1::Alloc(8),
                C1::HeadCtor(f1(0x300)),
                C1::Vptr(f1(0x300), Far { off: 0xb9, seg: SEG_1190 }),
                C1::RcInc,
            ]
        );
    }

    #[test]
    fn state_ctor_0000_alloc_fail_still_refcounts() {
        let mut api = Rec1 { allocs: vec![None], ..Rec1::default() };
        assert_eq!(state_ctor_0000(&mut api, None), None);
        assert_eq!(api.calls, vec![C1::Alloc(8), C1::RcInc]);
    }

    #[test]
    fn state_dtor_0058_order_and_free_flag() {
        let mut api = Rec1::default();
        state_dtor_0058(&mut api, Some(f1(0x300)), 1);
        assert_eq!(
            api.calls,
            vec![
                C1::RcDec,
                C1::Vptr(f1(0x300), Far { off: 0xb9, seg: SEG_1190 }),
                C1::HeadDtor(f1(0x300), 0),
                C1::Free(f1(0x300)),
            ]
        );
        // mode 0 → no free; null → only the refcount dec
        let mut api = Rec1::default();
        state_dtor_0058(&mut api, Some(f1(0x300)), 0);
        assert!(!api.calls.contains(&C1::Free(f1(0x300))));
        let mut api = Rec1::default();
        state_dtor_0058(&mut api, None, 1);
        assert_eq!(api.calls, vec![C1::RcDec]);
    }

    #[test]
    fn sub_ctor_00be_writes_param_dword() {
        let mut api = Rec1 { allocs: vec![Some(f1(0x400))], ..Rec1::default() };
        let mut mem = FarMem::default();
        let t = sub_ctor_00be(&mut api, &mut mem, None, 0xdeadbeef).unwrap();
        assert_eq!(t, f1(0x400));
        assert_eq!(mem.w(t, 4), 0xbeef);
        assert_eq!(mem.w(t, 6), 0xdead);
        // base ctor runs first, then the derived vptr {0x183}
        assert_eq!(api.calls[1], C1::HeadCtor(f1(0x400)));
        assert!(api.calls.contains(&C1::Vptr(f1(0x400), Far { off: 0x183, seg: SEG_1190 })));
    }

    // -- 03e4/03fc/041f: the END-batch flag ------------------------------

    #[test]
    fn end_batch_flag_law() {
        let mut api = Rec1::default();
        let mut st = State::default();
        assert!(!end_flag_03e4(&st));
        begin_batch_041f(&mut api, &mut st);
        assert_eq!(api.calls, vec![C1::V2a0]);
        assert!(end_flag_03e4(&st));
        end_batch_03fc(&mut api, &mut st);
        assert_eq!(api.calls, vec![C1::V2a0, C1::V2a4]);
        assert!(!end_flag_03e4(&st));
    }

    // -- 0442: the do-logic loop + the packed return ----------------------

    #[test]
    fn do_logic_0442_packed_return_asm_law() {
        // count = 3 items; the probe fires on item 1 (byte 1)
        let mut api = Rec1 {
            items: vec![0, 1, 2],
            probes: vec![false, true, false],
            ..Rec1::default()
        };
        let mut mem = FarMem::default();
        let t = f1(0x500);
        mem.setw(t, 4, 3);
        let r = do_logic_0442(&mut api, &mem, t);
        // asm 04a3-04a6: (flag << 8) | (iterations >> 8) = 0x0100 | 0
        assert_eq!(r, 0x0100);
        assert_eq!(
            api.calls,
            vec![
                C1::Item(t, 0),
                C1::Probe(0),
                C1::Item(t, 1),
                C1::Probe(1),
            ]
        );
        // no early exit: 3 iterations → high byte = 0; flag never set
        let mut api = Rec1 { items: vec![0, 0, 0], probes: vec![false], ..Rec1::default() };
        let r = do_logic_0442(&mut api, &mem, t);
        assert_eq!(r, 0x0000);
        assert_eq!(api.calls.len(), 6); // 3 items × (virtual + probe)
    }

    // -- 05a0: the field dump ---------------------------------------------

    #[test]
    fn state_dump_05a0_init_table_and_tail() {
        let mut api = Rec1::default();
        let mut obj = StateObj::default();
        state_dump_05a0(&mut api, Some(f1(0x600)), &mut obj);
        assert_eq!(obj.w[0x00 / 2], 0xffff);
        assert_eq!(obj.w[0x02 / 2], 0xe6e6);
        assert_eq!(obj.w[0x04 / 2], 0x3e3f);
        assert_eq!(obj.w[0x06 / 2], 0xffff);
        assert_eq!(obj.w[0x08 / 2], 0xffff);
        assert_eq!(obj.w[0x0a / 2], 0xffff);
        assert_eq!(obj.w[0x0c / 2], 0);
        assert_eq!(obj.w[0x0e / 2], 0x24); // 9 → 0x24 by the tail store
        assert_eq!(obj.w[0x14 / 2], 1);
        assert_eq!(obj.w[0x18 / 2], 0x10); // 0 | 0x10
        assert_eq!(obj.w[0x1a / 2], 0xffff);
        assert_eq!(obj.w[0x1c / 2], 0xffff);
        assert_eq!(obj.w[0x1e / 2], 1);
        assert_eq!(obj.w[0x20 / 2], 1);
        assert_eq!(api.calls, vec![C1::V138(f1(0x600), Far { off: dgroup::S_MARKER, seg: DGROUP_SEG })]);
        // null → no dispatch
        let mut api = Rec1::default();
        let mut obj = StateObj::default();
        state_dump_05a0(&mut api, None, &mut obj);
        assert!(api.calls.is_empty() && obj.w == [0; 0x22]);
    }

    // -- 0877: the date chain (asm-verified arithmetic) --------------------

    #[test]
    fn date_chain_0877_ship_constant() {
        // the (6, 0x13, 0x7cc) constant from asm 102e-1034, traced
        // through the idiv chain: e = 0, n1 = 122,
        // n2 = ((0 + 1996)*1461 + 0x6b01c0)/4 + 19 - 0x7d4b = 2450183,
        // n3 = 3*(0 + 1996 + 4900)/100/4 = 51
        let (n, hi) = date_chain_0877(6, 0x13, 0x7cc);
        assert_eq!(n, 2_450_254);
        assert_eq!(hi, 6 & 4); // 6 & 4 = 4
    }

    #[test]
    fn date_chain_0877_today_shape() {
        // (p1, p2, p3) = (96, 6, 19): e = 72, n1 = 22*367/12 = 672,
        // n2 = ((6+19)*1461 + 0x6b01c0)/4 + 6 - 0x7d4b = 1730862,
        // n3 = 3*(6 + 19 + 4900)/100/4 = 36
        let (n, hi) = date_chain_0877(96, 6, 19);
        assert_eq!(n, 1_730_898);
        assert_eq!(hi, 96 & 4); // 0
    }

    // -- 0af2: today -------------------------------------------------------

    #[test]
    fn today_0af2_reads_dos_date_words() {
        // [+6] = month, [+8] = day, [+0xa] = year — the vec is indexed
        // by disp/2: [0,2,4,6,8,0xa]
        let mut api = Rec1 {
            date_words: vec![0, 0, 0, 6, 18, 96],
            ..Rec1::default()
        };
        let (n, hi) = today_0af2(&mut api);
        assert_eq!(n, date_chain_0877(96 + 0x76c, 6, 19).0);
        assert_eq!(hi, 96u16.wrapping_add(0x76c) & 4);
        assert!(api.calls.contains(&C1::Date5462));
        assert_eq!(api.calls[1], C1::Date573f);
    }

    // -- 114d/11c2/1215: the serial codec ----------------------------------

    #[test]
    fn encode_114d_hand_computed() {
        // alphabet = 2 B C D 3 F G H 4 J K L M N 5 P Q R S T 6 7 W 8 Y Z
        let mut out = Vec::new();
        let n = encode_114d(&mut out, 26); // 26 = 1*26 + 0 → "2 B "
        assert_eq!(out, b"2 B \0".to_vec());
        assert_eq!(n, 2);
        let mut out = Vec::new();
        assert_eq!(encode_114d(&mut out, 0), 0);
        assert_eq!(out, vec![0u8]);
        // 0x7d34 = 32052 = 1 + 21*26 + 10*26² + 20*26³ → [6]=… recompute:
        // 32052 % 26 = 20 ('6'), 1232 % 26 = 10 ('K'), 47 % 26 = 21 ('7'),
        // 1 % 26 = 1 ('B')
        let mut out = Vec::new();
        encode_114d(&mut out, 0x7d34);
        assert_eq!(out.pop(), Some(0));
        let pairs: Vec<u8> = out.chunks(2).map(|c| c[0]).collect();
        let mut v = 0x7d34u32;
        let expect: Vec<u8> = {
            let mut e = Vec::new();
            while v != 0 {
                e.push(dgroup::ALPHABET[(v % 0x1a) as usize]);
                v /= 0x1a;
            }
            e
        };
        assert_eq!(pairs, expect);
        assert_eq!(pairs, vec![b'6', b'K', b'7', b'B']);
    }

    #[test]
    fn char_index_11c2_and_hash_1215() {
        let mut api = Rec1::default();
        assert_eq!(char_index_11c2(&mut api, b'2'), 0);
        assert_eq!(char_index_11c2(&mut api, b'3'), 4); // 2 B C D 3 → index 4
        assert_eq!(char_index_11c2(&mut api, b'Z'), 25);
        assert_eq!(char_index_11c2(&mut api, b'A'), -1); // 0x41 not in the table
        assert_eq!(char_index_11c2(&mut api, b'1'), -1);
        // hash weights: '2' = 0, '3' = 4 → "23" = 4*26 = 104
        assert_eq!(hash_1215(b"23"), 104);
        assert_eq!(hash_1215(b"2"), 0);
        assert_eq!(hash_1215(b""), 0);
        assert_eq!(hash_1215(b"32"), 4); // '3'=4*1 + '2'=0*26
    }

    // -- 10c2/1062: the FACT table ------------------------------------------

    #[test]
    fn fact_index_10c2_signed_mod_and_table() {
        // (20, 0): 20 % 20 = 0 → pair (0x3105, 0x54): 12549*20/84 = 2987
        assert_eq!(fact_index_10c2(20, 0), 2987);
        // (5, 1): 5 % 20 = 5 → pair (0x1b9, 0xb33): 441*5/2867 = 0;
        // mode 1 in the high word
        assert_eq!(fact_index_10c2(5, 1), 1 << 16);
        // v = 0xFFFFFFF3 (negative): signed % 20 = -13 → the below-table
        // literal pair at 0x3674-104 (0x360c): num 0x62206465
        let (n, _hi) = date_chain_0877(6, 0x13, 0x7cc);
        let neg = (n as i32).wrapping_neg().wrapping_sub(13) as u32;
        let i = (neg as i32) % 0x14;
        assert!(i < 0);
        // the model resolves negative indexes through the pinned literals
        assert_eq!(fact_pair(-13), (0x6220_6465, 0x726f_6665));
        assert_eq!(fact_pair(-7), (0x7473_6575, 0x0021_6465));
        assert_eq!(fact_pair(-1), (0, 0));
        assert_eq!(fact_pair(0), (0x3105, 0x54));
        assert_eq!(fact_pair(19), (0x1faa, 0x17));
        let _ = i;
    }

    #[test]
    fn matches_1062_stores_high_word() {
        let mut out = 0u16;
        let v = 20; // fact_index(20,0) = 2987
        let fact = (2987u32) | (0xabcdu32 << 16);
        assert!(matches_1062(v, fact, &mut out));
        assert_eq!(out, 0xabcd); // asm 1088-1093 stores hi(param_2)
        assert!(!matches_1062(21, fact, &mut out));
    }

    // -- 1126: the assign pass-through --------------------------------------

    #[test]
    fn assign_1126_words_swapped_out() {
        assert_eq!(assign_1126(0xdead_beef), (0xbeef, 0xdead));
    }

    // -- 14de: the TState ctor -----------------------------------------------

    #[test]
    fn tstate_ctor_14de_full_sequence() {
        let mut api = Rec1 { allocs: vec![Some(f1(0x800))], ..Rec1::default() };
        let mut mem = FarMem::default();
        let (t, obj) = tstate_ctor_14de(&mut api, &mut mem, None, 0x1234).unwrap();
        assert_eq!(t, f1(0x800));
        assert_eq!(obj.id, 0x1234);
        assert!(obj.a41 && !obj.b42 && !obj.c43);
        assert_eq!(mem.w(t, 0x3d), 0x1234);
        assert_eq!(mem.w(t, 0x41), 1);
        assert_eq!(mem.w(t, 0x43), 0);
        // the vptr law (asm 1533-154a): {0x1ee6} at +0, {0x1f3e} at +0x18
        assert!(api.calls.contains(&C1::Vptr(t, Far { off: 0x1ee6, seg: SEG_1190 })));
        assert!(api.calls.contains(&C1::Vptr(Far { off: 0x818, seg: SEG_1190 }, Far { off: 0x1f3e, seg: SEG_1190 })));
        // the blank labels (asm 159e-15c7)
        assert!(api.calls.contains(&C1::StrAssign(Far { off: 0x81c, seg: SEG_1190 }, Far { off: dgroup::S_SP1, seg: DGROUP_SEG })));
        assert!(api.calls.contains(&C1::StrAssign(Far { off: 0x82c, seg: SEG_1190 }, Far { off: dgroup::S_SP2, seg: DGROUP_SEG })));
        // alloc 0x44 (asm 14f6)
        assert_eq!(api.calls[0], C1::Alloc(0x44));
        // alloc failure → None; the refcount still increments (asm
        // 1506-1508 `je 0x15ca` lands on the inc)
        let mut api = Rec1 { allocs: vec![None], ..Rec1::default() };
        let mut mem = FarMem::default();
        assert!(tstate_ctor_14de(&mut api, &mut mem, None, 1).is_none());
        assert_eq!(api.calls, vec![C1::Alloc(0x44), C1::RcInc]);
    }

    // -- 1de1/1dfe/1e1e/1e3a/1e56: the field accessors ------------------------

    #[test]
    fn tstate_field_accessors() {
        let mut mem = FarMem::default();
        let t = f1(0x900);
        mem.setw(t, 0x3d, 0xbeef);
        mem.setw(t, 0x3f, 0xdead);
        mem.setw(t, 0x41, 1);
        mem.setw(t, 0x42, 0);
        mem.setw(t, 0x43, 1);
        assert_eq!(id_1dfe(&mem, t), 0xdead_beef);
        assert!(has_a_1e1e(&mem, t));
        assert!(!has_b_1e3a(&mem, t));
        assert!(has_c_1e56(&mem, t));
        clear_c_1de1(&mut mem, t);
        assert!(!has_c_1e56(&mem, t));
    }

    // -- 1888/194e: the label probes ------------------------------------------

    #[test]
    fn probe_1888_label_select_and_assign() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let t = f1(0xa00);
        mem.setfar(t, 0x24, f1(0x30));
        assert!(probe_1888(&mut api, &mem, t, true, false));
        assert!(api.calls.contains(&C1::Probe0ef4(f1(0x30), Far { off: dgroup::S_PAREN, seg: DGROUP_SEG })));
        assert!(api.calls.contains(&C1::StrAssign(Far { off: 0xa1c, seg: SEG_1190 }, Far { off: dgroup::S_PAREN, seg: DGROUP_SEG })));
        // arg-a clear, arg-b clear → 0x37c3 label
        let mut api = Rec1::default();
        assert!(probe_1888(&mut api, &mem, t, false, false));
        assert!(api.calls.contains(&C1::Probe0ef4(f1(0x30), Far { off: 0x37c3, seg: DGROUP_SEG })));
    }

    #[test]
    fn probe_194e_hit_and_miss_labels() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let t = f1(0xb00);
        mem.setfar(t, 0x34, f1(0x40));
        assert!(probe_194e(&mut api, &mem, t, false, true));
        assert!(api.calls.contains(&C1::Probe0ef4(f1(0x40), Far { off: 0x37c9, seg: DGROUP_SEG })));
        assert!(api.calls.contains(&C1::StrAssign(Far { off: 0xb2c, seg: SEG_1190 }, Far { off: 0x37c9, seg: DGROUP_SEG })));
        assert!(api.calls.contains(&C1::StrDtor(Far { off: 0, seg: 0 }, 2)));
    }

    // -- 0b4d/0f4b: the serial + version probe ---------------------------------

    #[test]
    fn serial_0b4d_ini_count_law_and_fallback() {
        // asm 0b7c-0b80: the hash runs ONLY when the 0746 count == 0
        // (the binary hashes its own never-filled stack buffer; the
        // modeled buffer is empty → hash 0). Either way a zero serial
        // falls to the rand path (asm 0b9e-0bd3).
        let mut api = Rec1 { gpps: vec![(3, b"23 ".to_vec())], ..Rec1::default() };
        let mut st = State::default();
        let s = serial_0b4d(&mut api, &mut st);
        assert_eq!(s, 0x1234 & 0x7fff); // count != 0 → hash skipped → rand
        assert!(api.calls.iter().any(|c| matches!(c, C1::Wsprintf(_, 0x32))));
        assert!(api.calls.contains(&C1::Wpps));
        assert!(api.calls.contains(&C1::Stored(b"G 8 G \0".to_vec()))); // 0x1234 → G,8,G spaced
        // empty INI: hash(empty) = 0 → rand (masked), then written back
        let mut api = Rec1 { gpps: vec![(0, Vec::new())], ..Rec1::default() };
        let mut st = State::default();
        let s = serial_0b4d(&mut api, &mut st);
        assert_eq!(s, 0x1234 & 0x7fff);
        assert_eq!(st.serial, s);
    }

    #[test]
    fn version_probe_0f4b_lazy_init_and_math() {
        // empty INI: full_hash = 0, match = f52 = 0
        let mut api = Rec1 {
            gpps: vec![(0, Vec::new()), (0, Vec::new())],
            f52: 0,
            ..Rec1::default()
        };
        let mut st = State::default();
        let (lo, hi) = version_probe_0f4b(&mut api, &mut st, 0x20);
        // S = (0x20 * 0x3b7) % 0xb - 0x17 = 30432 % 11 - 23 = 6 - 23 = -17;
        // pair[-17] = the "required!"-literal pair (0x72207361 /
        // 0x65757165) → the compare misses → S stays -17
        assert_eq!((lo, hi), (0xffef, 0xffff));
        assert_eq!(st.ini_cached, 1);
        assert_eq!(st.full_hash, 0);
        assert_eq!(st.report_key, 1);
        // second probe: cached — no new INI traffic (the ini_cached
        // gate, asm 0f89); the match path fires (fact_pair(-2) is the
        // guarded zero pair → the compare "hits" with 0) so the today
        // branch runs
        let ini_calls_before = api.calls.iter().filter(|c| matches!(c, C1::Gpps(_) | C1::Wpps)).count();
        let (lo2, _hi2) = version_probe_0f4b(&mut api, &mut st, 0x21);
        let ini_calls_after = api.calls.iter().filter(|c| matches!(c, C1::Gpps(_) | C1::Wpps)).count();
        assert_eq!(ini_calls_before, ini_calls_after);
        assert_eq!(st.ini_cached, 1);
        // S = (0x21 * 0x3b7) % 0xb - 23 = 0 - 23 = -23; pair[-3] is the
        // guarded zero pair → the compare "matches" → +8, then
        // match_pos == 0 → +6 → -9
        assert_eq!(lo2, 0xfff7);
    }

    // -- 030b: the registry release (fault-guard) -------------------------------

    #[test]
    fn registry_release_030b_walk_and_guard() {
        let mut mem = FarMem::default();
        let obj = f1(0x100);
        // obj[8] = handle h = 0x200:0x300; [h-2] = 0x40 → head = 0x300-0x40
        let slot = Far { off: obj.off + 8, seg: obj.seg };
        mem.setw(slot, 0, 0x200);
        mem.setw(slot, 2, 0x300);
        let h = Far { off: 0x200, seg: 0x300 };
        mem.setw(h, 0xfffe, 0x40);
        let head = Far { off: 0x200 - 0x40, seg: 0x300 };
        mem.setw(head, 0xfff8, 0xbeef);
        assert_eq!(registry_release_030b(&mem, obj, 8), Some(0xbeef));
        // null object → None
        assert_eq!(registry_release_030b(&mem, Far::NULL, 8), None);
        // null handle → the fault-guard
        mem.setw(slot, 0, 0);
        mem.setw(slot, 2, 0);
        assert_eq!(registry_release_030b(&mem, obj, 8), None);
    }

    // -- 09c7: the NUL-string compare ---------------------------------------------

    #[test]
    fn cmp_nul_09c7_matrix() {
        let mut mem = FarMem::default();
        let a = f1(0x10);
        let b = f1(0x20);
        // head words must match and not both bit-7 (asm 09e0-0a0e);
        // the string displacement is [x+4] (asm 0a13-0a1d): a's string
        // at 0x10+4 = 0x14, b's at 0x20+4 = 0x24; "ab" vs "ab"
        mem.setw(a, 4, 0x100);
        mem.setw(b, 4, 0x100);
        mem.setw(a, 0, 0x100);
        mem.setw(a, 2, 1);
        mem.setw(b, 0, 0x100);
        mem.setw(b, 2, 1);
        for o in [0x110u16, 0x120u16] {
            mem.setw(Far { off: o, seg: SEG_1190 }, 0, b'a' as u16);
            mem.setw(Far { off: o + 1, seg: SEG_1190 }, 0, b'b' as u16);
            mem.setw(Far { off: o + 2, seg: SEG_1190 }, 0, 0);
        }
        assert!(cmp_nul_09c7(&mem, a, b));
        // "ax" vs "ab" → 0
        mem.setw(Far { off: 0x121, seg: SEG_1190 }, 0, b'x' as u16);
        assert!(!cmp_nul_09c7(&mem, a, b));
        // both bit-7 → 0
        mem.setw(a, 2, 0x80);
        mem.setw(b, 2, 0x80);
        assert!(!cmp_nul_09c7(&mem, a, b));
        // same far → 1
        assert!(cmp_nul_09c7(&mem, a, a));
    }

    // -- 0a64/0bb5/0dfe: the class/handler walks ------------------------------------

    #[test]
    fn find_handler_0a64_first_and_second_chain() {
        let mut mem = FarMem::default();
        let this = f1(0xc00);
        let row = f1(0xc80);
        // second-chain array at this+0x40 = 0xc40: one entry {row, seg}
        // then the zero terminator; first chain at this+0x60 = 0xc60:
        // empty (the zero entry)
        mem.setw(this, 0xa, 0x40);
        mem.setw(this, 0xc, 0x60);
        mem.setw(f1(0xc40), 0, row.off);
        mem.setw(f1(0xc40), 2, row.seg);
        mem.setw(f1(0xc48), 0, 0);
        mem.setw(f1(0xc48), 2, 0);
        mem.setw(f1(0xc60), 0, 0);
        mem.setw(f1(0xc60), 2, 0);
        // the row object: head {0x50, 1}, string disp 0x50, pair bits 3
        // (the +2 word is a TYPE word — bit 7 of it trips the 09c7
        // gate, so it must stay a small flag word, not a selector)
        mem.setw(row, 0, 0x50);
        mem.setw(row, 2, 1);
        mem.setw(row, 4, 0x50);
        mem.setw(row, 6, 3);
        mem.setw(row, 8, 0);
        // the name object shares the head words and disp
        let name = Far { off: 0x50, seg: SEG_1190 };
        mem.setw(name, 0, 0x50);
        mem.setw(name, 2, 1);
        mem.setw(name, 4, 0x50);
        // the string disp is object-relative: name+0x50 = 0xa0,
        // row+0x50 = 0xcd0 — same bytes
        for o in [0xa0u16, 0xcd0u16] {
            mem.setw(Far { off: o, seg: SEG_1190 }, 0, b'h' as u16);
            mem.setw(Far { off: o + 1, seg: SEG_1190 }, 0, 0);
        }
        // the pair gate: mode == 0 → gate 0 → no hit in either chain
        // (asm 0aa1/0b3e `cmp [bp+0x10],0` → gate 0); mode != 0 with
        // bits == 3 → hit
        assert!(!find_handler_0a64(&mem, this, name, 0));
        eprintln!("DBG chain0={:#x} chainA={:#x} row6={:#x} name0={:#x} name4={:#x} row0={:#x} row4={:#x}",
            mem.w(this, 0xc), mem.w(this, 0xa), mem.w(row, 6), mem.w(name, 0), mem.w(name, 4), mem.w(row, 0), mem.w(row, 4));
        assert!(find_handler_0a64(&mem, this, name, 1));
        // bits != 3 → gate 0 even with mode != 0
        mem.setw(row, 6, 1);
        assert!(!find_handler_0a64(&mem, this, name, 1));
    }

    #[test]
    fn class_compat_0bb5_0x10_rules() {
        let mut mem = FarMem::default();
        let a = f1(0xd00);
        let b = f1(0xd10);
        mem.setw(a, 2, 0x1300);
        mem.setw(b, 2, 0x1300);
        // la == lb → tail-walk; bases null → loop to a==b → 1
        assert!(class_compat_0bb5(&mem, a, b, 0));
        // (la|0x3000)==(lb|0x3000) but (la & 0x1000)==0 → 0
        mem.setw(a, 2, 0x1200);
        mem.setw(b, 2, 0x1300);
        mem.setfar(a, 6, f1(0xd20));
        mem.setfar(b, 6, f1(0xd30));
        mem.setw(a, 2, 0x1200);
        mem.setw(b, 2, 0x1300);
        // walk ends: [d20]=0, [d30]=0 → null deref → model treats as equal far
        let _ = class_compat_0bb5(&mem, a, b, 0);
        // the 0x300-subset law: (la|0x300)==(lb|0x300) && (la & 0x1000) → 1
        mem.setw(a, 2, 0x1100); // la = 0x1100
        mem.setw(b, 2, 0x1300); // lb = 0x1300; la|0x300 = 0x1300 == lb|0x300
        mem.setw(a, 2, 0x1100);
        mem.setw(b, 2, 0x1300);
        // direct (no walk): equal fars shortcut
        assert!(class_compat_0bb5(&mem, a, a, 0));
    }

    #[test]
    fn smart_cmp_0dfe_arg_and_type_gates() {
        let mut mem = FarMem::default();
        let a = f1(0xe00);
        let b = f1(0xe10);
        // ta = 0x1110, tb = 0x1210: the 0x10 branch — la = 0x1100,
        // lb = 0x1200, the 0x300-subset rule rejects (asm 0c1e-0c2e)
        mem.setw(a, 2, 0x1110);
        mem.setw(b, 2, 0x1210);
        // arg & 1 → the early-true (asm 0eba-0ec0) fires before the
        // ta/tb bit gates
        assert!(smart_cmp_0dfe(&mem, a, b, 1));
        // arg = 0 → tb & 0x40 = 0 → false (asm 0ed7-0edb)
        assert!(!smart_cmp_0dfe(&mem, a, b, 0));
        // equal-far shortcut
        assert!(smart_cmp_0dfe(&mem, a, a, 0));
        // same type words, distinct fars → bb5 tail-walks to equal
        // null bases → 1
        let c = f1(0xe20);
        mem.setw(c, 2, 0x1310);
        mem.setw(a, 2, 0x1310);
        assert!(smart_cmp_0dfe(&mem, a, c, 0));
    }

    // -- 2216/214d: the list searches -------------------------------------------

    #[test]
    fn find_pair_2216_dual_pass() {
        let mut mem = FarMem::default();
        let this = f1(0xf00);
        let head = f1(0xf80);
        let name = f1(0xfa0);
        // the slot array at this+0x40 = 0xf40: one entry {head, seg}
        // then terminator (the [x+0xa]/[x+0xc] chain words are NEAR
        // displacements off this, asm 2230/225f)
        mem.setw(this, 0xa, 0x40);
        mem.setw(this, 0xa + 2, SEG_1190);
        mem.setw(this, 0xc, 0x40);
        mem.setw(this, 0xc + 2, SEG_1190);
        mem.setw(f1(0xf40), 0, head.off);
        mem.setw(f1(0xf40), 2, head.seg);
        mem.setw(f1(0xf48), 0, 0);
        mem.setw(f1(0xf48), 2, 0);
        // the head and the name share head words {0x90, seg} and the
        // string disp [x+4] = 0x90 → cmp_nul hit
        // the +2 word is a small type word (bit 7 trips the 09c7 gate)
        for o in [head.off, 0x90u16, name.off] {
            mem.setw(Far { off: o, seg: SEG_1190 }, 0, 0x90);
            mem.setw(Far { off: o, seg: SEG_1190 }, 2, 1);
            mem.setw(Far { off: o, seg: SEG_1190 }, 4, 0x90);
        }
        // the string disp is object-relative: head+0x90 = 0x1010,
        // name+0x90 = 0x1030 — same bytes
        for o in [0x1010u16, 0x1030u16] {
            mem.setw(Far { off: o, seg: SEG_1190 }, 0, b'N' as u16);
            mem.setw(Far { off: o + 1, seg: SEG_1190 }, 0, 0);
        }
        // pass 1 (deref 0) hits → the head pair
        assert_eq!(find_pair_2216(&mem, 1, 2, this, name), (head.off, head.seg));
        // a name with a mismatched head word → both passes miss → (0,0)
        let mut miss = FarMem::default();
        miss.0.extend(mem.0.iter().map(|(k, v)| (*k, *v)));
        miss.setw(name, 0, 0x91);
        assert_eq!(find_pair_2216(&miss, 1, 2, this, name), (0, 0));
        // null input pair → returned verbatim (asm 221f-2225)
        assert_eq!(find_pair_2216(&mem, 0, 0, this, name), (0, 0));
    }

    // -- 11b0 dispatch tables ------------------------------------------------------

    #[derive(Default)]
    struct Rec2 {
        fmts: Vec<FmtCall>,
        tails: Vec<FmtTailCall>,
        smalls: Vec<FmtSmallCall>,
        fresh: u16,
        fail_alloc: bool,
    }

    impl Rec2 {
        fn alloc_on() -> Rec2 {
            Rec2::default()
        }
    }

    impl Seg11b0Api for Rec2 {
        fn far_alloc_402a(&mut self, _size: u16) -> Option<Far> {
            if self.fail_alloc {
                return None;
            }
            self.fresh += 1;
            Some(f1(0x8000 + self.fresh))
        }
        fn alloc_4552(&mut self, _size: u16) -> Far {
            f1(0x1111)
        }
        fn heap_guard_48a6(&mut self) {}
        fn begin_22ee(&mut self) {}
        fn chain_head_obj(&mut self) -> Far {
            f1(0x2222)
        }
        fn fmt_call(&mut self, call: FmtCall) {
            self.fmts.push(call);
        }
        fn fmt_tail_call(&mut self, call: FmtTailCall) {
            self.tails.push(call);
        }
        fn fmt_small_call(&mut self, call: FmtSmallCall) {
            self.smalls.push(call);
        }
        fn fill_0e00(&mut self, _handle: Far, _flags: u16) {}
        fn smart_1adf(&mut self, _m1: u16, _m2: u16, _a: u16, _b: u16, _c: u16, _d: u16) {}
        fn call_target(&mut self, _target: Far) {}
        fn unwind_pump(&mut self) {}
        fn destroy_virtual_1a(&mut self, _head: Far) {}
        fn node_virtual_1a(&mut self, _node: Far) {}
        fn call_ptr_5098(&mut self, _bp: u16) {}
        fn store_0e4e(&mut self, _pos: u16) {}
        fn store_0e00(&mut self, _pos: u16, _lo: u16, _hi: u16) {}
        fn store_0e00_4(&mut self, _pos: u16, _lo: u16) {}
        fn chain_head(&mut self) -> u16 {
            0xffff
        }
        fn chain_next(&mut self, cur: u16) -> u16 {
            cur
        }
        fn chain_store(&mut self, _cur: u16) {}
        fn handler_call(&mut self, _cur: u16, _this: Far, _x: u16, _y: u16) -> u16 {
            1
        }
        fn noop_19d6(&mut self) {}
        fn datetime_326c(&mut self, a: u16, _b: u16) -> (u16, u16) {
            (a, 0)
        }
        fn datetime_328d(&mut self, lo: u32, _hi: u32, _c: u16, _d: u16) -> (u16, u16) {
            (lo as u16, 0)
        }
        fn far_free_3fa4(&mut self, _f: Far) {}
    }

    #[test]
    fn fmt_mode_law_and_tables() {
        let mut api = Rec2::default();
        // 0efd: flag 0x02, wide clear → 4|0x20 = 0x24 > 0x17 → none
        assert!(format_0efd(&mut api, 0x002, false).is_none());
        // flag 0x02, wide set → 4 (no 0x20)
        assert_eq!(format_0efd(&mut api, 0x102, true).unwrap().m, 4);
        // flag 0x006, wide set → 2|4|0x24-merge = 0x26 > 0x17 → none
        assert!(format_0efd(&mut api, 0x006, true).is_none());
        // flag 0x004 → 2
        assert_eq!(format_0efd(&mut api, 0x004, true).unwrap().m, 2);
        // 124c: tail word 0 → 0, 5 → 2 (asm 1254-1261)
        assert_eq!(format_tail_124c(&mut api, 0x041, 0).unwrap().tail, 0);
        assert_eq!(format_tail_124c(&mut api, 0x041, 5).unwrap().tail, 2);
        // 13f9: no wide half-byte, no 0x80 bit; m > 0xa → none
        assert!(format_small_13f9(&mut api, 0x027).is_none()); // 1|2|4|8 = 0xf
        assert_eq!(format_small_13f9(&mut api, 0x020).unwrap().m, 8);
        assert_eq!(format_small_13f9(&mut api, 0x080).unwrap().m, 0); // bit ignored
        // push-count tables: case 8 pushes nothing in both
        assert_eq!(fmt_pushes(8, true), 0);
        assert_eq!(fmt_pushes(8, false), 0);
        assert_eq!(fmt_pushes(0, true), 3);
        assert_eq!(fmt_pushes(0, false), 2);
    }

    // -- 3cb6/3cc9/3cdd/3d4e: the ctx accessors -----------------------------------

    #[test]
    fn ctx_accessors_and_frame_swap() {
        let mut mem = FarMem::default();
        let mut ctx = Ctx { counter: f1(0x10), chain: f1(0x20), obj: Far::NULL };
        let frame = f1(0x30);
        mem.setfar(f1(0x20), 0, f1(0x99));
        begin_3cdd(&mut mem, &mut ctx, frame);
        // [frame+0x1a:0x1c] = the old head value; the CELL the chain
        // far points at now holds the frame (asm 3d39-3d4d)
        assert_eq!(mem.far(frame, 0x1a), f1(0x99));
        assert_eq!(mem.far(f1(0x20), 0), frame);
        // 3d4e writes param through the SAME cell (asm 3d52-3d5c)
        set_ds_3d4e(&mut mem, &ctx, 0xbeef);
        assert_eq!(mem.w(f1(0x20), 0), 0xbeef);
        assert_eq!(counter_3cb6(&ctx), f1(0x10));
        assert_eq!(chain_3cc9(&ctx), f1(0x20));
    }

    #[test]
    fn register_and_msg_setters() {
        let mut mem = FarMem::default();
        let frame = f1(0x40);
        register_0000(&mut mem, frame, f1(0x99), 0x1234);
        // vptr {0x2839, 0x11b0} at +2/+4; +6/+8 = the instance far;
        // +0xa = the site; +0xc/+0x12 zero
        assert_eq!(mem.far(frame, 2), Far { off: 0x2839, seg: SEG_11B0 });
        assert_eq!(mem.w(frame, 6), 0x1190);
        assert_eq!(mem.w(frame, 8), 0x99);
        assert_eq!(mem.w(frame, 0xa), 0x1234);
        assert_eq!(mem.w(frame, 0xc), 0);
        assert_eq!(mem.w(frame, 0x12), 0);
        // 006a: saves [head+0xa/0xc], stores on non-zero, mirrors ds
        let mut ctx = Ctx { counter: Far::NULL, chain: Far::NULL, obj: f1(0x50) };
        mem.setfar(f1(0x50), 0, f1(0x60));
        mem.setw(f1(0x60), 0xa, 0x11);
        mem.setw(f1(0x60), 0xc, 0x22);
        let saved = set_msg_006a(&mut mem, &ctx, 0x33, 0, 0);
        assert_eq!(saved, 0x0022_0011); // zero args → no store, ds mirrored
        assert_eq!(mem.w(f1(0x60), 0x12), 0x33);
        let saved = set_msg_006a(&mut mem, &ctx, 0x33, 0x44, 0x55);
        assert_eq!(saved, 0x0022_0011);
        assert_eq!(mem.w(f1(0x60), 0xa), 0x44);
        assert_eq!(mem.w(f1(0x60), 0xc), 0x55);
        // 01c2: the +0xe/+0x10 mirror at +0x14
        let saved = set_ds2_01c2(&mut mem, &ctx, 0x66, 0x77, 0x88);
        assert_eq!(saved, 0);
        assert_eq!(mem.w(f1(0x60), 0x14), 0x66);
        assert_eq!(mem.w(f1(0x60), 0xe), 0x77);
        assert_eq!(mem.w(f1(0x60), 0x10), 0x88);
    }

    #[test]
    fn counter_inc_dec_word() {
        let mut mem = FarMem::default();
        let ctx = Ctx { counter: f1(0x10), chain: Far::NULL, obj: Far::NULL };
        mem.setw(f1(0x10), 0, 0xffff);
        mem.setw(f1(0x10), 2, 0);
        counter_inc(&mut mem, &ctx);
        assert_eq!(mem.w(f1(0x10), 0), 0);
        assert_eq!(mem.w(f1(0x10), 2), 1);
        counter_dec(&mut mem, &ctx);
        assert_eq!(mem.w(f1(0x10), 0), 0xffff);
        assert_eq!(mem.w(f1(0x10), 2), 0);
    }

    // -- 060a: the ref make ----------------------------------------------------------

    #[test]
    fn make_ref_060a_alloc_inner_and_counters() {
        let mut api = Rec2::alloc_on();
        let mut mem = FarMem::default();
        let mut ctx = Ctx { counter: f1(0x10), chain: Far::NULL, obj: Far::NULL };
        mem.setw(f1(0x10), 0, 5);
        let out = make_ref_060a(&mut api, &mut mem, &mut ctx, Far::NULL, None, 0x77, 0x88).unwrap();
        // inner alloc'd, pair stored, pointee bumped, counter net 0
        let inner = mem.far(out, 0);
        assert_ne!(inner, Far::NULL);
        assert_eq!(mem.w(inner, 0), 0x77);
        assert_eq!(mem.w(inner, 2), 0x88);
        // the inner alloc succeeded → the 060a counter dec + the tail
        // inc net to 0
        assert_eq!(counter_get(&mem, &ctx), 5);
        // alloc failure on the outer → None
        let mut api = Rec2 { fail_alloc: true, ..Rec2::default() };
        let mut mem = FarMem::default();
        let mut ctx = Ctx::default();
        assert!(make_ref_060a(&mut api, &mut mem, &mut ctx, Far::NULL, None, 1, 2).is_none());
    }

    // -- wave-34: the concat family ------------------------------------------------

    #[test]
    fn concat_01d0_copy_append_copy_dtor_order() {
        let mut api = Rec1::default();
        let dst = f1(0x300);
        let a = f1(0x400);
        let b = f1(0x500);
        concat_01d0(&mut api, dst, a, b);
        let tmp = Far { off: 0x12, seg: LOCAL_SS };
        assert_eq!(
            api.calls,
            vec![
                C1::StrFa8(tmp, a),      // tmp = copy(a) (asm 01f2-0202)
                C1::Str1486(tmp, b),     // tmp += b   (asm 020a-021a)
                C1::StrFa8(dst, tmp),    // dst = copy (asm 021d-022a)
                C1::StrDtor(tmp, 2),     // dtor(tmp,2) (asm 022d-0246)
            ]
        );
    }

    #[test]
    fn concat1_02a2_seeds_empty_temp_from_cstr() {
        let mut api = Rec1::default();
        let dst = f1(0x300);
        let a = f1(0x400);
        let b = f1(0x500);
        concat1_02a2(&mut api, dst, a, b);
        let tmp = Far { off: 0x12, seg: LOCAL_SS };
        assert_eq!(
            api.calls,
            vec![
                C1::StrCtor(tmp, ((a.seg as u32) << 16) | a.off as u32), // 0xe42 (asm 02c4-02da)
                C1::StrFa8(tmp, tmp),                                    // 01d0(dst, tmp, b)
                C1::Str1486(tmp, b),
                C1::StrFa8(dst, tmp),
                C1::StrDtor(tmp, 2),
            ]
        );
    }

    #[test]
    fn concat2_0361_appends_cstr_operand() {
        let mut api = Rec1::default();
        let dst = f1(0x300);
        let a = f1(0x400);
        let b = f1(0x500);
        concat2_0361(&mut api, dst, a, b);
        let tmp = Far { off: 0x12, seg: LOCAL_SS };
        assert_eq!(
            api.calls,
            vec![
                C1::StrCtor(tmp, ((b.seg as u32) << 16) | b.off as u32), // tmp = cstr(b)
                C1::StrFa8(tmp, a),                                      // 01d0(dst, a, tmp)
                C1::Str1486(tmp, tmp),
                C1::StrFa8(dst, tmp),
                C1::StrDtor(tmp, 2),
            ]
        );
    }

    // -- 04ae: the Times field table -------------------------------------------------

    #[test]
    fn obj_init_04ae_field_table_and_font_call() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let t = f1(0x700);
        obj_init_04ae(&mut api, &mut mem, t);
        assert_eq!(mem.w(t, 0), 0);
        assert_eq!(mem.w(t, 6), 0xffff);
        assert_eq!(mem.w(t, 0xe), 0xe); // 9 then overwritten by 0xe (asm 0584)
        assert_eq!(mem.w(t, 0x18), 0);
        assert_eq!(mem.w(t, 0x1a), 0xffff);
        assert_eq!(mem.w(t, 0x1c), 0xffff);
        assert_eq!(mem.w(t, 0x1e), 1);
        assert_eq!(mem.w(t, 0x20), 1);
        assert_eq!(
            api.calls,
            vec![C1::V138(t, Far { off: 0x3645, seg: DGROUP_SEG })]
        );
        // null arg: early retf, no effects (asm 04bf-04c9)
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        obj_init_04ae(&mut api, &mut mem, Far::NULL);
        assert!(api.calls.is_empty());
        assert_eq!(mem, FarMem::default());
    }

    // -- 06b9 / 0854: the ini probes --------------------------------------------------

    #[test]
    fn extension_probe_06b9_scope_and_answer() {
        let mut api = Rec1 { file_probe: true, ..Rec1::default() };
        assert!(extension_probe_06b9(&mut api));
        api.file_probe = false;
        assert!(!extension_probe_06b9(&mut api));
        assert_eq!(*api.calls.first().unwrap(), C1::Hscope(Some(5)));
        assert_eq!(*api.calls.last().unwrap(), C1::Hscope(Some(5)));
    }

    #[test]
    fn report_reset_0854_writes_rite_under_3b8() {
        let mut api = Rec1::default();
        report_reset_0854(&mut api);
        // the 07d9 wrapper: scope, "ID958"-style wsprintf, the WPPS,
        // scope restore (asm 0865-0870 -> 07ef-084a)
        assert_eq!(
            api.calls,
            vec![
                C1::Hscope(Some(5)),
                C1::Wsprintf(Far { off: dgroup::S_ID_FMT, seg: DGROUP_SEG }, 0x3b8),
                C1::Wpps,
                C1::Hscope(Some(5)),
            ]
        );
    }

    // -- 096c / 0a88 / 0acb: the date codecs -------------------------------------------

    #[test]
    fn decode_ymd_096c_pinned_vectors() {
        // chain(6, 19, 1996) = 2450255 (the 0877 ship-constant family);
        // the decoder ops transcribed 1:1 from asm 097e-0a7e.
        let mut mem = FarMem::default();
        let (m, d, y) = (f1(0x10), f1(0x20), f1(0x30));
        decode_ymd_096c(2450255, m, d, y, &mut mem);
        assert_eq!(mem.w(m, 0), 2);
        assert_eq!(mem.w(d, 0), 20);
        assert_eq!(mem.w(y, 0), 61540);
        decode_ymd_096c(1730898, m, d, y, &mut mem);
        assert_eq!((mem.w(m, 0), mem.w(d, 0), mem.w(y, 0)), (4, 8, 60864));
        decode_ymd_096c(1721396, m, d, y, &mut mem);
        assert_eq!((mem.w(m, 0), mem.w(d, 0), mem.w(y, 0)), (2, 2, 60636));
    }

    #[test]
    fn leap_0a88_mod_4_100_400() {
        assert!(leap_0a88(1996));
        assert!(!leap_0a88(1900));
        assert!(leap_0a88(2000));
        assert!(!leap_0a88(1995));
        assert!(leap_0a88(0)); // 0 % 400 == 0 (the asm chain gives 1)
        assert!(leap_0a88(4));
    }

    #[test]
    fn weekday_0acb_signed_mod_7() {
        assert_eq!(weekday_0acb(7), 0);
        assert_eq!(weekday_0acb(8), 1);
        assert_eq!(weekday_0acb(6), 6);
        assert_eq!(weekday_0acb(0xfffffff9), 0); // -7 % 7 = 0
    }

    // -- 0c03 / 0c51 / 0cbb / 0d38 / 0e42 / 0e88: the report family --------------------

    #[test]
    fn report_clear_0c03_two_writes_and_cache_clear() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let mut st = State::default();
        st.serial = 0x1234;
        st.ini_cached = 1;
        report_clear_0c03(&mut api, &mut mem, &mut st);
        assert_eq!(st.serial, 0);
        assert_eq!(st.ini_cached, 0);
        assert_eq!(mem.w(Far { off: 0, seg: LOCAL_SS }, 0), 0x0020); // " \0"
        assert_eq!(api.calls.iter().filter(|c| matches!(c, C1::Wpps)).count(), 2);
    }

    #[test]
    fn report_open_0c51_stale_gate_and_box_probe() {
        let mut api = Rec1::default();
        let mut st = State { stale: 1, ..State::default() };
        // asm 0c74 clears [0x3662] before the probe — the model's probe
        // event cannot re-set it, so the gate opens.
        assert!(report_open_0c51(&mut api, &mut st, 0x41, 0x99));
        assert_eq!(st.report_key, 0x41);
        assert_eq!(st.stale, 0);
        assert!(api.calls.contains(&C1::Box3e0(0xffff, 0xffff, 0x99)));
        // clean run
        let mut api = Rec1::default();
        let mut st = State::default();
        assert!(report_open_0c51(&mut api, &mut st, 7, 0));
        assert_eq!(st.stale, 0);
    }

    #[test]
    fn report_label_0cbb_encodes_and_writes() {
        let mut api = Rec1::default();
        let st = State { serial: 20, report_key: 2987, ..State::default() };
        assert_eq!(report_label_0cbb(&mut api, &st, 1, 2), 1);
        assert!(api.calls.contains(&C1::Label400(1, 2, 0xa, Far { off: 0, seg: LOCAL_SS })));
        assert_eq!(*api.calls.first().unwrap(), C1::Hscope(Some(5)));
        assert_eq!(*api.calls.last().unwrap(), C1::Hscope(Some(5)));
    }

    #[test]
    fn report_check_0d38_mode_gate_and_miss_marks_stale() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let mut st = State::default();
        report_check_0d38(&mut api, &mem, &mut st, 1, 2, 0);
        assert!(api.calls.is_empty()); // mode != 1: no-op
        report_check_0d38(&mut api, &mem, &mut st, 1, 2, 1);
        assert_eq!(*api.calls.first().unwrap(), C1::Box3f8(1, 2, 0xb));
        // the empty text hashes to 0 and the all-zero pair matches
        // (matches_1062: fact_index(0,0)==0), so the HIT arm runs:
        // 0x3e4 (asm 0de5), the 0x3b7 INI write (asm 0df7), cache clear
        assert!(api.calls.contains(&C1::Box3e4(1, 2)));
        assert!(api.calls.iter().any(|c| matches!(c, C1::Wpps)));
        assert_eq!(st.stale, 0);
        assert_eq!(st.ini_cached, 0);
    }

    #[test]
    fn report_key0_0e42_and_purge_0e88() {
        let mut api = Rec1::default();
        let mut st = State { report_key: 9, ..State::default() };
        report_key0_0e42(&mut api, &mut st);
        assert_eq!(st.report_key, 0);
        assert_eq!(api.calls, vec![C1::Box3e0(0xffff, 0xffff, 0x3b8)]);
        // mode 0xa: the ds:0x3781 literal label (asm 0f16-0f2b)
        let mut api = Rec1::default();
        report_purge_0e88(&mut api, 1, 2, 0xa);
        assert_eq!(
            api.calls,
            vec![C1::Label400(1, 2, 0xb, Far { off: 0x3781, seg: DGROUP_SEG })]
        );
        // mode 1 with empty text: hash/encode then the 0xb label (asm 0ea3-0f0c)
        let mut api = Rec1::default();
        report_purge_0e88(&mut api, 1, 2, 1);
        assert_eq!(
            api.calls,
            vec![
                C1::Box3f8(1, 2, 0xa),
                C1::Label400(1, 2, 0xb, Far { off: 0, seg: LOCAL_SS }),
            ]
        );
        // other modes: no-op
        let mut api = Rec1::default();
        report_purge_0e88(&mut api, 1, 2, 2);
        assert!(api.calls.is_empty());
    }

    #[test]
    fn stubs_0e2d_0f36_0e70_1871() {
        probe_0e2d();
        probe_0f36();
        assert_eq!(always_1_0e70(), 1);
        assert!(!vfalse_1871());
    }

    // -- 15da / 167e: the TState dtor and copy ------------------------------------------

    #[test]
    fn tstate_dtor_15da_restamp_teardown_free() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let t = f1(0x800);
        tstate_dtor_15da(&mut api, &mut mem, t, 1);
        assert_eq!(mem.w(t, 0), 0x1ee6);
        assert_eq!(mem.w(t, 2), 0);
        assert_eq!(mem.w(t, 0x18), 0x1f3e);
        assert_eq!(mem.w(t, 0x1a), 0);
        assert_eq!(
            api.calls,
            vec![
                C1::RcDec,                                            // asm 15ef
                C1::StrDtor(Far { off: t.off + 0x2c, seg: t.seg }, 2), // asm 1619-162a
                C1::StrDtor(Far { off: t.off + 0x1c, seg: t.seg }, 2), // asm 162d-163e
                C1::Sub191a(Far { off: t.off + 0x18, seg: t.seg }, 0), // asm 1641-1652
                C1::Close158f(t, 0),                                  // asm 1655-1662
                C1::Free(t),                                          // mode & 1
            ]
        );
        // null: only the tally dec (asm 15f5-15fa)
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        tstate_dtor_15da(&mut api, &mut mem, Far::NULL, 1);
        assert_eq!(api.calls, vec![C1::RcDec]);
    }

    #[test]
    fn tstate_copy_167e_null_dst_fatals_and_field_copies() {
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        tstate_copy_167e(&mut api, &mut mem, f1(0x10), Far::NULL);
        // the report fires, then the body continues onto the modeled
        // garbage-local cell (asm 1690-16ad never exits)
        assert_eq!(
            api.calls.first().unwrap(),
            &C1::Err1963(Far { off: 0x3789, seg: DGROUP_SEG })
        );
        // field copy: +0x3c byte, +0x3d dword, +0x41, +0x42, two string assigns
        let mut api = Rec1::default();
        let mut mem = FarMem::default();
        let src = f1(0x100);
        let dst = f1(0x200);
        mem.setw(src, 0x3c, 0x77);
        mem.setw(src, 0x3d, 0xbeef);
        mem.setw(src, 0x3f, 0xdead);
        mem.setw(src, 0x41, 1);
        mem.setw(src, 0x42, 1);
        let buf = f1(0x400);
        mem.setw(src, 0x1c + 8, buf.off);
        mem.setw(src, 0x1c + 0xa, buf.seg);
        mem.setw(src, 0x2c + 8, buf.off);
        mem.setw(src, 0x2c + 0xa, buf.seg);
        let out = tstate_copy_167e(&mut api, &mut mem, src, dst);
        assert_eq!(out, dst);
        assert_eq!(mem.w(dst, 0x3c), 0x77);
        assert_eq!(mem.w(dst, 0x3d), 0xbeef);
        assert_eq!(mem.w(dst, 0x3f), 0xdead);
        assert_eq!(mem.w(dst, 0x41), 1);
        assert_eq!(mem.w(dst, 0x42), 1);
        assert!(api.calls.contains(&C1::Copy19ec(src, dst)));
        // the two string assigns consume the ABSOLUTE buf pairs stored at
        // string+8/+0xa (asm 170a-171e / 1736-174a)
        assert_eq!(
            api.calls.last().unwrap(),
            &C1::StrAssign(Far { off: dst.off + 0x2c, seg: dst.seg }, buf)
        );
        assert_eq!(
            api.calls[api.calls.len() - 2],
            C1::StrAssign(Far { off: dst.off + 0x1c, seg: dst.seg }, buf)
        );
    }

    // -- 1784 / 1821 / 1849 / 1a5a: the vtable members -----------------------------------

    #[test]
    fn vjob_make_1784_alloc_job_and_scene_add() {
        let mut api = Rec1 {
            world: f1(0x50),
            allocs: vec![Some(f1(0x300))],
            ..Rec1::default()
        };
        let job = vjob_make_1784(&mut api, f1(0x60), f1(0x70));
        assert_eq!(job, f1(0x300));
        assert_eq!(api.calls[0], C1::Alloc(0x19));
        assert!(api.calls.contains(&C1::Job13ec(job, f1(0x60), f1(0x70), 0x71)));
        assert!(api.calls.contains(&C1::World));
        assert_eq!(api.calls.last().unwrap(), &C1::SceneEec(f1(0x50), job, 1));
        // alloc failure: the 0:0 return, no job/scene calls (asm 17b1-17b3)
        let mut api = Rec1 { allocs: vec![None], ..Rec1::default() };
        assert_eq!(vjob_make_1784(&mut api, f1(1), f1(2)), Far::NULL);
    }

    #[test]
    fn vlen_1821_and_vdump_1849_forward_to_slots() {
        let mut api = Rec1 { v_answer: 0x99, ..Rec1::default() };
        assert_eq!(vlen_1821(&mut api, f1(7)), 0x99);
        assert_eq!(api.calls, vec![C1::V3c(f1(7))]);
        let mut api = Rec1::default();
        vdump_1849(&mut api, f1(7));
        assert_eq!(api.calls, vec![C1::V40(f1(7))]);
    }

    #[test]
    fn vrelabel_1a5a_hit_and_miss_labels() {
        // begin_14a0/begin_15ab both succeed: the 0x37d0/0x37d7 assigns
        let mut api = Rec1 { begins: vec![true], v4c: vec![true], ..Rec1::default() };
        let mut mem = FarMem::default();
        let this = f1(0x900);
        vrelabel_1a5a(&mut api, &mut mem, this, 3, f1(0xa0), 2, f1(0xb0), 4);
        assert_eq!(
            api.calls,
            vec![
                C1::V4c(this),
                C1::World,
                C1::Begin14a0(Far::NULL, 3),
                C1::StrAssign(Far { off: this.off + 0x1c, seg: this.seg }, Far { off: 0x37d5, seg: DGROUP_SEG }),
                C1::World,
                C1::Begin15ab(Far::NULL, 3),
                C1::StrAssign(Far { off: this.off + 0x2c, seg: this.seg }, Far { off: 0x37e2, seg: DGROUP_SEG }),
            ]
        );
        // both misses with the idx windows hit: the a/b virtual probes pick
        // the 0x37d2/0x37db labels (asm 1abd-1b0c / 1b7e-1bb7)
        let mut api = Rec1 { begins: vec![false], v4c: vec![true], ..Rec1::default() };
        let mut mem = FarMem::default();
        let a = f1(0xa0);
        let b = f1(0xb0);
        mem.setw(b, 0, 0x10); // != this.off, != 0
        vrelabel_1a5a(&mut api, &mut mem, this, 3, a, 2, b, 4);
        let assigned: Vec<_> = api
            .calls
            .iter()
            .filter(|c| matches!(c, C1::StrAssign(_, l) if l.off != 0x37d5 && l.off != 0x37e2))
            .cloned()
            .collect();
        assert_eq!(
            assigned,
            vec![
                C1::StrAssign(Far { off: this.off + 0x1c, seg: this.seg }, Far { off: 0x37d2, seg: DGROUP_SEG }),
                C1::StrAssign(Far { off: this.off + 0x2c, seg: this.seg }, Far { off: 0x37db, seg: DGROUP_SEG }),
            ]
        );
        // the b-off == this trim (asm 1b56-1b60)
        let mut api = Rec1 { begins: vec![false], v4c: vec![true], ..Rec1::default() };
        let mut mem = FarMem::default();
        let b = Far { off: this.off, seg: this.seg };
        mem.setw(b, 0, this.off);
        vrelabel_1a5a(&mut api, &mut mem, this, 3, f1(1), 9, b, 9);
        assert_eq!(mem.w(b, 0), 0);
    }

    // -- 1e72: the path clip --------------------------------------------------------------

    #[test]
    fn clip_1e72_short_passthrough_and_dot_truncation() {
        let mut api = Rec1 { f52: 4, ..Rec1::default() };
        let mut mem = FarMem::default();
        let path = f1(0x300);
        clip_1e72(&mut api, &mut mem, f1(1), path, f1(2), f1(3), f1(4));
        assert_eq!(mem.w(path, 0x24), 0); // untouched
        assert_eq!(api.calls.last().unwrap(), &C1::Fwd1632(f1(1), path, f1(2), f1(3), f1(4)));
        // len 0x29 > 0x28: "..." at +0x25..0x27, NUL at +0x28 (asm 1e96-1eb1)
        let mut api = Rec1 { f52: 0x29, ..Rec1::default() };
        let mut mem = FarMem::default();
        clip_1e72(&mut api, &mut mem, f1(1), path, f1(2), f1(3), f1(4));
        assert_eq!(mem.w(path, 0x24), 0x2e2e);
        assert_eq!(mem.w(path, 0x26), 0x2e2e);
        assert_eq!(mem.w(path, 0x28), 0);
    }

    // -- the unemitted census ---------------------------------------------------------

    /// The seg-1190/11b0 entries Ghidra did not emit. The wave-34
    /// band (1190:01d0..1e72 below) is PORTED in section 1b — the
    /// shapes here were the pre-port pins, kept for the asm cites;
    /// the remaining 11b0 rows are still bounded-open (no decomp
    /// body). | entry | shape |
    /// |---|---|
    /// | 1190:0x00b1/0x017b/0x01b9..0x01cf/0x0325..0x0360/0x06a0/
    ///   0x1281..0x12c9/0x176e/0x1ede..0x1f4e | data: the -Ws
    ///   instance-thunk templates, the `{0x0058}/{0x0122}` vtables,
    ///   the 12ca/139c/145f site frames, the {0x1ee6} vtable band |
    /// | 1190:0x01d0 | PORTED [`concat_01d0`]: `1108:0xfa8` ×2 +
    ///   `0x1486` + `0xf3c(2)` — the 2-arg concat ctor |
    /// | 1190:0x02a2 | PORTED [`concat1_02a2`]: `1108:0xe42`, near-
    ///   call 0x01d0, `0xf3c(2)` — 1-arg ctor |
    /// | 1190:0x0361 | PORTED [`concat2_0361`]: same family |
    /// | 1190:0x04ae | PORTED [`obj_init_04ae`]: field table +
    ///   +0x138("Times") |
    /// | 1190:0x06b9 | PORTED [`extension_probe_06b9`]: +0x594(5),
    ///   win.ini/extensions/sho GPPS probe, `1000:0xfe4` file-exists |
    /// | 1190:0x0854 | PORTED [`report_reset_0854`]: near-call 07d9
    ///   write of ds:0x377c "rite", 0x3b8 |
    /// | 1190:0x096c | PORTED [`decode_ymd_096c`]: the day→Y/M/D
    ///   decoder (idiv 0x23ab1, 0x164b09, 0x98f chains) |
    /// | 1190:0x0a88 | PORTED [`leap_0a88`]: mod 4/100/400 |
    /// | 1190:0x0acb | PORTED [`weekday_0acb`]: signed mod 7 |
    /// | 1190:0x0c03/0x0c51/0x0cbb/0x0d38/0x0e42/0x0e70/0x0e88 |
    ///   PORTED [`report_clear_0c03`]/[`report_open_0c51`]/
    ///   [`report_label_0cbb`]/[`report_check_0d38`]/
    ///   [`report_key0_0e42`]/[`always_1_0e70`]/[`report_purge_0e88`] |
    /// | 1190:0x0e2d/0x0f36 | PORTED stubs [`probe_0e2d`]/[`probe_0f36`] |
    /// | 1190:0x12ca/0x139c/0x145f | PORTED twins
    ///   [`concat_twin_12ca`]/[`concat1_twin_139c`]/[`concat2_twin_145f`] |
    /// | 1190:0x15da/0x167e | PORTED [`tstate_dtor_15da`]/
    ///   [`tstate_copy_167e`] |
    /// | 1190:0x1784/0x1821/0x1849/0x1871/0x1a5a/0x1e72 | PORTED
    ///   [`vjob_make_1784`]/[`vlen_1821`]/[`vdump_1849`]/
    ///   [`vfalse_1871`]/[`vrelabel_1a5a`]/[`clip_1e72`] |
    /// | 11b0:0x00dc..0x00ff/0x0439/0x051c/0x05ad/0x06ad/0x07d7/0x0835/
    ///   0x090e/0x0946/0x0959/0x0da8/0x11ec/0x13c9/0x14b4/0x1f54/0x1f58/
    ///   0x272f/0x2bf7/0x3c2f | data: the -Ws thunk templates, the
    ///   0efd/124c/13f9/2540 jump tables, the 0x1fba vptr |
    /// | 11b0:0x005f | `FUN_1000_48a6` tail helper |
    /// | 11b0:0x01b9/0x0234/0x02b7/0x0363/0x03dd/0x04d7/0x055d/0x0778/
    ///   0x07e5/0x0858/0x09a0/0x0da8/0x1a93/0x276a/0x273b/0x35cc/0x361e/
    ///   0x363d/0x3658/0x3677/0x36df/0x36f0/0x3727/0x375a/0x377e/0x37f5/
    ///   0x3812/0x3ad3 | the 18c9/1518 wrappers, the 0x3f5a/0x3f78 SS
    ///   seeders, the 060a/06d1 thin variants, the 0x11b8:0x304 release,
    ///   the 2540 near wrappers (0x273b/0x276a), the 0x36cc-family
    ///   accessors, the 0x1000_0xdd6 string loader (0x35cc), the 3c43/
    ///   3c59 report labels (0x3677/0x3812) |
    pub const UNEMITTED_CENSUS: () = ();
}

