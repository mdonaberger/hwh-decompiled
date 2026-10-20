//! MAIN16 seg 10e0 (raw segment 29) + seg 10e8 (raw segment 30) — the
//! theater-dialog button bank, the class-4 / MOOD-proxy streamable ctor
//! family, the `Error`/`Fatal` reporters, the op-record count/fetch
//! accessors, and the MOOD streamable Read.
//!
//! # Functions ported (decomp `decomp/main16_raw.c`, asm capstone 16-bit
//! over `iso_extract/MAIN16.DLL`; seg-naming law `name = 0x1000 +
//! (raw_seg-1)*8` → 10e0 = raw 29, 10e8 = raw 30)
//!
//! | Function | decomp | asm |
//! |---|---|---|
//! | `FUN_10e0_0951` | :18117-18141 | 29:0x0951-0x0a50 |
//! | `FUN_10e0_0a51` | :18148-18204 | 29:0x0a51-0x0d38 |
//! | `FUN_10e0_18d0` | :18210-18230 | 29:0x18d0-0x1919 |
//! | `FUN_10e0_191a` | :18236-18254 | 29:0x191a-0x1962 |
//! | `FUN_10e0_1963` | :18261-18273 | 29:0x1963-0x198d |
//! | `FUN_10e0_1a6d` | :18279-18290 | 29:0x1a6d-0x1a97 |
//! | `FUN_10e8_0c3a` | :18297-18306 | 30:0x0c3a-0x0c51 |
//! | `FUN_10e8_11aa` | :18312-18340 | 30:0x11aa-0x122b |
//! | `FUN_10e8_16b2` | :18344-18362 | 30:0x16b2-0x16eb |
//! | `FUN_10e8_16ec` | :18367-18376 | 30:0x16ec-0x1703 |
//! | `FUN_10e8_1c3f` | :18383-18416 | 30:0x1c3f-0x1c72 |
//! | `FUN_10e8_1c73` | :18422-18432 | 30:0x1c73-0x1c9e |
//! | `FUN_10e8_1b7f` (MOOD Read — Ghidra did not emit it into
//!   main16_raw.c; ported from asm; db.rs:95 records its byte-level
//!   decode) | — | 30:0x1b7f-0x1c0e |
//!
//! # ASM-vs-decomp corrections (verified byte-level)
//!
//! * `FUN_1000_4106` is the Borland `__stkchk` stack-check prologue call,
//!   not a trace call (maint.rs decode; reloc target 1000:0x4106). Its
//!   garbled "string" args (`s_Click_on_the_Theater_button...+9`, the
//!   `mov ax,2` ids) are dropped everywhere.
//! * The ctor stamps are DWORDS with the high word stored zero, not far
//!   pointers: `18d0`/`191a` store `{0x1ae8, 0}` (asm 0x18ff-0x1905 /
//!   0x193f-0x1945 `mov word es:[bx+2],0 / mov word es:[bx],0x1ae8`), and
//!   `11aa` stores `{0x1806, 0}` @+0 and `{0x1862, 0}` @+0x18 (asm
//!   0x11f8-0x120c). The decomp's `(char *)s_..._11c0_XXXX + N` renders of
//!   these stores are Ghidra immediate garble (its `0x10e8` for 11aa's
//!   +2 slot is wrong — the asm stores 0 there).
//! * `FUN_10e0_18d0` allocates with class id **4** (`push 4`, asm 0x18e8);
//!   `FUN_10e8_11aa` with class id **0x4a** (`push 0x4a`, asm 0x11c2 — the
//!   decomp lost the arg). The allocator is the class-tagged far-heap
//!   `FUN_1000_402a` (db.rs decode; returns dx:ax, NULL test `or ax,dx`).
//! * `FUN_10e0_1963`/`FUN_10e0_1a6d` call the engine-API object
//!   (`les bx,[0x4f0c]`) slot **+0x54c** / **+0x554** with the pushed
//!   frame `(msg_seg, msg_off, ds, fmt_off)` (asm 0x1974-0x1982 /
//!   0x1a7e-0x1a8c, `add sp,8`): callee view `(fmt: Far = ds:0x2046 /
//!   0x2073, msg: Far)`. The DGROUP bytes are `"Error: '%s'\n"` and
//!   `"Fatal: '%s'\n"` (decomp labels `s_Error____s__11c0_2046` /
//!   `s_Fatal____s__11c0_2073`). Callers push ONE far msg arg
//!   (resproxy.rs:87 note) which these bodies split into the two words.
//! * `FUN_10e8_1c3f` pushes `(flag dword 0 [66 6a 00], 9, db seg, db
//!   off)` — 0xa bytes, `add sp,0xa` (asm 0x1c51-0x1c63); `FUN_10e8_1c73`
//!   pushes the same 0xa bytes but with a WORD flag (`6a 00`, asm
//!   0x1c84-0x1c93). Type **9 = MOOD** (db.rs:28-34: count =
//!   `FUN_10b8_0727(DB, 9)`, fetch = `FUN_10b8_07a5(DB, i, 9, 0)`;
//!   DAT_11c0_4f44/4f46 = the DB far pair, file image 0). `1c73` returns
//!   the callee's dx:ax untouched (asm 0x1c98-0x1c9e) — the record far
//!   ptr its callers consume (e.g. FUN_1018_23d0, :7865-7870).
//! * `FUN_10e8_16b2` compares `self+0x44` (dword) against the id arg and
//!   `self+0x48` (word) against `other+8` (asm 0x16c6-0x16e1); both reads
//!   are far memory → host reads (see [`Seg10e0Api`]).
//! * `FUN_10e8_1b7f` (MOOD Read, vtable slot 1 of the class-0x4a stream
//!   vtable at 30:0x1ca7 — slot 2 = 30:0x1c0f is an empty `retf` body,
//!   slot 3 = 30:0x1c24 returns dx:ax = -1): stores the id word at
//!   rec+8, opens the stream, reads the stored-length dword, copies the
//!   counted name sub-block into rec+0xe, then reads the id word → +0x20
//!   and the pad word → +0x1e, and a final discarded read (asm sites
//!   0x1b97, 0x1ba8, 0x1bb6, 0x1bca, 0x1bd8, 0x1bed, 0x1c02). Matches the
//!   db.rs corpus decode (`u16be stored, name, u16be id, u16be 0`).
//!
//! # Omitted-never-read / not-modeled
//!
//! * The class-4 / MOOD-proxy objects are 0x4a+ bytes but the ported
//!   bodies touch only the fields modeled in [`Class4Obj`] /
//!   [`MoodProxyObj`] / [`MoodStreamRec`]; everything else (the stream
//!   handle at +4, cursor at +0xa, `+0x44` id) lives behind the host API.
//! * `DAT_11c0_2c8c` (the speech record, file image 0) is only NULL-tested
//!   and byte-derefed at +0x2f here (asm 0x0cc7-0x0cd8); the far read is
//!   host-side ([`Seg10e0Api::speech_record_byte_2f`]).
//!
//! # Ghidra-unemitted census (same segments) — the wave-34 band is
//! PORTED at the tail of this module (asm-only): 29: 0x198e
//! [`class4_self_ctor_198e`], 0x19e3/0x19fa/0x1a11 [`flag_true_19e3`]
//! family, 0x1a28/0x1a3f/0x1a56 the `mov al,0` thunks
//! [`flag_false_1a28`], 0x1a98 [`dos_error_report_1a98`]; 30: 0x122c
//! [`mood_proxy_dtor_122c`], 0x1c0f [`stream_read_empty_1c0f`] (empty
//! retf stub), 0x1c24 [`stream_size_1c24`] (dx:ax = -1). Still
//! unported: 29: 0x0d39 (`xor ax,ax; retf`) and the segment-tail
//! dword at 0x1ae8 (len 0x1aec, the tag value's namesake data); the
//! 30:0x1ca7 stream vtable (data).
//!
//! Zero render delta: unwired infrastructure — lib.rs gains one `pub mod`
//! line; nothing consumes it.

/// A 16-bit far pointer in the callee-arg order the bodies push it
/// (offset word low, segment word high — asm `push seg; push off`).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL compare (`cmp dword [bp+6],0`, e.g. 0x18e1).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    /// Same-segment address arithmetic (`mov ax,[bp+6]; add ax,N` — e.g.
    /// 0951's `add ax,0x7b` at 0x0975). 16-bit offset wrap, seg kept.
    pub fn disp(self, disp: u16) -> Far {
        Far {
            off: self.off.wrapping_add(disp),
            seg: self.seg,
        }
    }
}

/// MAIN16 DGROUP — the DS every prologue loads (file-image value 0x1000,
/// runtime gid 0x11c0; PLAN.md seg-naming law, raw seg 57).
pub const DGROUP_SEG: u16 = 0x11c0;

/// `Error: '%s'\n` — fmt far ptr for [`Seg10e0Api::api_error_printf_54c`]
/// (asm 0x197b `push 0x2046`; DGROUP bytes at 11c0:0x2046).
pub const FMT_ERROR: Far = Far {
    off: 0x2046,
    seg: DGROUP_SEG,
};

/// `Fatal: '%s'\n` — fmt far ptr for [`Seg10e0Api::api_fatal_printf_554`]
/// (asm 0x1a85 `push 0x2073`).
pub const FMT_FATAL: Far = Far {
    off: 0x2073,
    seg: DGROUP_SEG,
};

/// Engine-API object slots (`les bx,[0x4f0c]; lcall es:[bx+slot]`):
/// +0x54c = `Error` printf (0x1982), +0x554 = `Fatal` printf (0x1a8c).
pub const API_ERROR_SLOT: u16 = 0x54c;
/// Engine-API +0x554 — the `Fatal: '%s'` slot.
pub const API_FATAL_SLOT: u16 = 0x554;

/// Class-4 object tag dword (high word stored 0; asm 0x18ff/0x1905,
/// 0x193f/0x1945). The segment-tail data dword at 29:0x1ae8 carries the
/// same value; the binary never dereferences it here.
pub const CLASS4_TAG_LO: u16 = 0x1ae8;
/// MOOD-proxy tag dword @+0 (asm 0x11fe).
pub const MOOD_TAG_LO: u16 = 0x1806;
/// MOOD-proxy secondary tag dword @+0x18 (asm 0x120c).
pub const MOOD_MATCH_TAG_LO: u16 = 0x1862;

/// `FUN_1000_402a` class ids: 4 = the class-4 streamable proxy
/// (asm 0x18e8 `push 4`), 0x4a = the MOOD proxy (asm 0x11c2 `push 0x4a`).
pub const CLASS4_ALLOC_ID: u16 = 4;
/// `FUN_1000_402a` class id for [`mood_proxy_ctor_11aa`].
pub const MOOD_PROXY_ALLOC_ID: u16 = 0x4a;

/// The op-record list type: **9 = MOOD** (db.rs:28-34; pushed by both
/// accessors, asm 0x1c54 / 0x1c86).
pub const OP_RECORD_TYPE_MOOD: u16 = 9;

// ── DGROUP offsets (word/dword/byte, DS-relative) ──

/// DGROUP:0x10 — the live-object counter (dword; `inc/dec dword ss:[0x10]`,
/// asm 0x190a / 0x192f / 0x121c / 0x1241). CTOR/Dtor pairs keep it.
pub const DGROUP_LIVE_OBJECTS: u16 = 0x10;
/// DGROUP:0x4f44/0x4f46 — the engine DB far pair (file image 0; read by
/// both accessors, asm 0x1c56-0x1c5a / 0x1c8b-0x1c8f).
pub const DGROUP_DB_PTR: u16 = 0x4f44;
/// DGROUP:0x4f5c — the byte flag gating the +0x8f checkable in mode 2
/// (asm 0x0c2c `cmp byte [0x4f5c],0`).
pub const DGROUP_FLAG_4F5C: u16 = 0x4f5c;
/// DGROUP:0x2c8c/0x2c8e — the speech record far pair (asm 0x0cc7
/// `cmp dword [0x2c8c],0`, 0x0ccf `les bx,[0x2c8c]`).
pub const DGROUP_SPEECH_RECORD: u16 = 0x2c8c;

// ── Theater-dialog offsets (interior control records at stride 0xa) ──

/// dialog+0x14 — the mode word (`FUN_1178_1d80` stores it, prev → +0x16;
/// read back by every 0a51 branch, asm `cmp word es:[bx+0x14],N`).
pub const DIALOG_MODE: u16 = 0x14;
/// dialog+0x16 — previous mode (the `1d80` shift target, decomp :33568).
pub const DIALOG_PREV_MODE: u16 = 0x16;
/// dialog+0x27/+0x39/+0x4b — the three popup controls handed to
/// `FUN_1118_0788` in the !=3 branch (asm 0x0a80-0x0ab3).
pub const DIALOG_POPUPS: [u16; 3] = [0x27, 0x39, 0x4b];
/// The ten button records the 0a51 enable/check bank walks, in asm order
/// (bases at dialog+off; each record's +4/+6/+8 are the 1058 control
/// fields). The 0951 disable bank adds +0x85 (the 11th record).
pub const DIALOG_BUTTONS: [u16; 10] = [
    0x5d, 0x67, 0x71, 0x7b, 0x8f, 0x99, 0xa3, 0xad, 0xb7, 0xc1,
];
/// dialog+0x85 — the extra control only 0951's mode-3 bank disables
/// (asm 0x0a02 `add ax,0x85`).
pub const DIALOG_BUTTON_85: u16 = 0x85;

/// The 0951 mode-3 disable order (asm 0x0972-0x0a11): nine adds before
/// the +0x5d/+0x67 tail.
pub const MODE3_DISABLE_ORDER: [u16; 9] = [
    0x7b, 0x71, 0x8f, 0x99, 0xa3, 0xad, 0xb7, 0xc1, 0x85,
];

// ── MOOD streamable record offsets (FUN_10e8_1b7f / 16b2 / 11aa) ──

/// rec+8 — the record id word stored first by the Read (asm 0x1b97).
pub const MOOD_REC_ID8: u16 = 8;
/// rec+0xe — the counted name sub-block destination base (asm 0x1bc0-0x1bc9).
pub const MOOD_REC_NAME: u16 = 0xe;
/// rec+0x1e — the u16be pad word (asm 0x1bf8; db.rs: "u16be pad → +0x1e").
pub const MOOD_REC_PAD: u16 = 0x1e;
/// rec+0x20 — the u16be id word (asm 0x1be3; db.rs: "u16be id → +0x20").
pub const MOOD_REC_ID20: u16 = 0x20;
/// rec+0x44 — the dword id `FUN_10e8_16b2` compares (asm 0x16c6).
pub const MOOD_REC_MATCH_ID: u16 = 0x44;
/// rec+0x48 — the word `FUN_10e8_16b2` compares against other+8
/// (asm 0x16d4); written from the ctor's third arg (asm 0x1215-0x1218).
pub const MOOD_REC_W48: u16 = 0x48;

/// DGROUP scalars the ported bodies read or maintain directly
/// (maint.rs law: DGROUP-resident scalars = local state; far memory =
/// host trait).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct DgroupState {
    /// DS:0x10 dword — live streamable objects ([`DGROUP_LIVE_OBJECTS`]).
    /// Wrapping u32: the asm is a bare `inc/dec dword`.
    pub live_objects: u32,
    /// DS:0x4f44/0x4f46 — the DB far pointer pair ([`DGROUP_DB_PTR`]).
    pub db: Far,
    /// DS:0x4f5c byte ([`DGROUP_FLAG_4F5C`]).
    pub flag_4f5c: u8,
    /// DS:0x2c8c/0x2c8e — the speech record far pair
    /// ([`DGROUP_SPEECH_RECORD`]).
    pub speech_record: Far,
}

/// The theater dialog (`this` @ [bp+6:bp+8] of 0951/0a51) — only the
/// fields the two bodies read or that `FUN_1178_1d80` maintains. The
/// eleven interior control records are addressed, never dereferenced,
/// by these bodies (the 1058 callees own their bytes).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct TheaterDialog {
    /// The dialog's far base.
    pub base: Far,
    /// +0x14 mode word ([`DIALOG_MODE`]).
    pub mode: u16,
    /// +0x16 previous mode ([`DIALOG_PREV_MODE`]).
    pub prev_mode: u16,
}

/// The class-4 streamable object's touched words: the tag dword at +0
/// (high word zero — see the ASM correction note). Returned by
/// [`class4_ctor_18d0`] / [`class4_dtor_191a`] as the stamp content.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Class4Obj {
    /// word @+0 — [`CLASS4_TAG_LO`].
    pub tag_lo: u16,
    /// word @+2 — always 0 (asm `mov word es:[bx+2],0`).
    pub tag_hi: u16,
}

/// The MOOD-proxy object's words written by [`mood_proxy_ctor_11aa`]
/// (asm 0x11f8-0x1218). The +0x44 match id is NOT stamped here — it is
/// far memory the stream loader fills; [`mood_proxy_matches_16b2`] reads
/// it through the host.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct MoodProxyObj {
    /// word @+0 — [`MOOD_TAG_LO`].
    pub tag_lo: u16,
    /// word @+2 — always 0.
    pub tag_hi: u16,
    /// word @+0x18 — [`MOOD_MATCH_TAG_LO`].
    pub match_lo: u16,
    /// word @+0x1a — always 0.
    pub match_hi: u16,
    /// word @+0x48 — the ctor's word arg ([`MOOD_REC_W48`]).
    pub w48: u16,
}

/// The MOOD record fields [`mood_read_1b7f`] itself writes. The name
/// destination at +0xe is address-only here: the payload reader call
/// fills it host-side.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct MoodStreamRec {
    /// +8 — the id word stored before the stream walk ([`MOOD_REC_ID8`]).
    pub id8: u16,
    /// +0x20 — the u16be id word ([`MOOD_REC_ID20`]).
    pub id20: u16,
    /// +0x1e — the u16be pad word ([`MOOD_REC_PAD`]).
    pub pad1e: u16,
}

/// Every external effect of the ported bodies, one method per callee,
/// exact pushed-argument shapes (callee view: [bp+6] = last push).
/// Unwired by design; the tests drive a recording impl.
pub trait Seg10e0Api {
    /// `FUN_1000_402a(class: word) -> dx:ax` — the class-tagged far-heap
    /// allocator (decomp :3888-3906; db.rs decode). NULL ⇔ `or ax,dx == 0`
    /// (asm 0x18f8).
    fn alloc_class_402a(&mut self, class: u16) -> Option<Far>;

    /// `FUN_1000_3f8a(ptr: far)` — far free (decomp :3832-3835; asm
    /// 0x1950-0x195b, 4-byte cleanup).
    fn free_far_3f8a(&mut self, ptr: Far);

    /// `FUN_1058_1b29(ctrl: far)` — disable a theater control: clears
    /// ctrl+8 and notifies api+0x36c when it was set (decomp :11651-11676;
    /// 4-byte cleanup at 0x0981).
    fn disable_control_1b29(&mut self, ctrl: Far);

    /// `FUN_1058_1a58(ctrl: far, on: byte)` — set enabled: 0 → `1b29`
    /// (disable), 1 → `1ac4` (enable, notifies +0x36c AND +0x368)
    /// (decomp :11584-11598; 6-byte cleanups, `push 1` sites 0x0ab6+).
    fn set_control_enabled_1a58(&mut self, ctrl: Far, on: u8);

    /// `FUN_1058_1a8e(ctrl: far, on: byte)` — set checked: 0 → `1bb9`,
    /// 1 → `1b6f` (decomp :11604-11618; 6-byte cleanups).
    fn set_control_checked_1a8e(&mut self, ctrl: Far, on: u8);

    /// `FUN_1118_0788(ctrl: far)` — normalize a popup control's show
    /// state to 1 via `FUN_1118_0638` (decomp :20838-20856; 4-byte
    /// cleanups at 0x0a8f).
    fn show_control_0788(&mut self, ctrl: Far);

    /// `FUN_1178_1d80(dialog: far, mode: word)` — the mode shift:
    /// `dialog+0x16 = dialog+0x14; dialog+0x14 = mode` (decomp
    /// :33564-33574; 6-byte cleanup at 0x0a71). The ported caller mirrors
    /// those two stores into its local [`TheaterDialog`] view.
    fn set_dialog_mode_1d80(&mut self, dialog: Far, mode: u16);

    /// `FUN_1040_09ac(obj: far, arg: far, w: word, l: dword) -> far` —
    /// the streamable base build (decomp :9999-10002). 14-byte frame
    /// (asm 0x11df-0x11f2 `add sp,0xe`); the word/dword 2 pair comes
    /// from `cwde`'d `FUN_10e8_16ec` (= 2). Return (dx:ax) ignored by
    /// the call site.
    fn streamable_build_09ac(&mut self, obj: Far, arg: Far, w: u16, l: u32) -> Far;

    /// `FUN_10b8_0727(db: far, type: word, flag: dword) -> ax` — the DB
    /// count accessor (decomp :16599-16615: resolves the type label at
    /// db+0x12 and asks api slot +0x4c4). The caller's frame is 0xa bytes
    /// with a DWORD flag (asm 0x1c51-0x1c63).
    fn db_count_0727(&mut self, db: Far, type_: u16, flag: u32) -> u16;

    /// `FUN_10b8_07a5(db: far, id: word, type: word, flag: word)` — the
    /// DB create-or-fetch (decomp :16618-16631: `FUN_10b8_0575` then
    /// `FUN_10c0_0667(flag)`). 0xa-byte frame, WORD flag (asm
    /// 0x1c84-0x1c98). dx:ax (the record far ptr) threads back untouched
    /// through `FUN_10e8_1c73`'s `retf` (asm 0x1c98-0x1c9e).
    fn db_fetch_07a5(&mut self, db: Far, id: u16, type_: u16, flag: u16) -> Far;

    /// Engine-API slot +0x54c — `(fmt: far, msg: far)`; the binary pushes
    /// `(msg_seg, msg_off, ds, 0x2046)` (asm 0x1974-0x1986).
    fn api_error_printf_54c(&mut self, fmt: Far, msg: Far);

    /// Engine-API slot +0x554 — `(fmt: far, msg: far)` with fmt
    /// 11c0:0x2073 (asm 0x1a7e-0x1a90).
    fn api_fatal_printf_554(&mut self, fmt: Far, msg: Far);

    /// The far deref behind 0a51's +0xb7 guard: `byte es:[bx+0x2f]` of the
    /// speech record (asm 0x0cd3-0x0cd8). Called only when
    /// [`DgroupState::speech_record`] is non-NULL.
    fn speech_record_byte_2f(&mut self, rec: Far) -> u8;

    /// 16b2 far reads (asm 0x16c6 / 0x16d4 / 0x16db): the proxy's +0x44
    /// dword, the proxy's +0x48 word, the other record's +8 word.
    fn proxy_dword_44(&mut self, rec: Far) -> u32;
    /// See [`proxy_dword_44`](Seg10e0Api::proxy_dword_44).
    fn proxy_word_48(&mut self, rec: Far) -> u16;
    /// See [`proxy_dword_44`](Seg10e0Api::proxy_dword_44).
    fn other_word_8(&mut self, rec: Far) -> u16;

    /// `FUN_1030_0dcf(rec: far, id: word, stream: far, extra: word)` —
    /// open the record's stream: api+0x4bc(id, stream), handle → rec+4
    /// (asm 1030:0x0dcf-0x0dfd; db.rs "opening the stream via
    /// FUN_1030_0dcf → api+0x4bc(4cc, id)"). 12-byte frame (0x1bad).
    fn stream_open_0dcf(&mut self, rec: Far, id: u16, stream: Far, extra: u16);

    /// call @0x1bb6 `(rec) -> dx:ax` — the stored-length read whose dword
    /// result the payload reader consumes (asm 0x1bb0-0x1bbf). [INFERENCE:
    /// candidate FUN_1030_0f37, the counted sub-block reader family; the
    /// NE fixup pairing for this site did not decode conclusively.]
    fn stream_len_read(&mut self, rec: Far) -> (u16, u16);

    /// call @0x1bca `(len: dword (dx:ax), dst: far = rec+0xe)` — copies
    /// the counted name sub-block (length includes itself, payload =
    /// len−2 per db.rs) into dst (asm 0x1bbe-0x1bcf, 8-byte frame).
    /// [INFERENCE: candidate the FUN_1030:0x0ea1-family reader.]
    fn stream_payload_read(&mut self, dst: Far, len: u32);

    /// calls @0x1bd8/0x1bed `(rec) -> ax` — u16be at the stream cursor,
    /// cursor += 2 (`FUN_1030_0e5e`, asm 1030:0x0e5e-0x0ea0: byteswap of
    /// `word es:[cursor]`). The first result → rec+0x20, second → +0x1e.
    fn stream_u16be_0e5e(&mut self, rec: Far) -> u16;

    /// call @0x1c02 `(rec) -> ax` — the final read, result discarded
    /// (asm 0x1bfc-0x1c07). [INFERENCE: candidate FUN_1030_0da3 (the
    /// close/handle path) or the 1030:0x2106-region reader.]
    fn stream_tail_read(&mut self, rec: Far) -> u16;

    // ---- wave-34 unemitted-band callees (asm cite per method) ----
    /// `FUN_1000_0x2bdf(buf: far, fmt: far, code: word, a: far)` — the
    /// DOS-error formatter (asm 0x1ac3; the 1a98 local buffer).
    fn fmt_1000_2bdf(&mut self, _buf: Far, _fmt: Far, _code: u16, _a: Far) {}
    /// `FUN_1040_0xa50(obj: far, 0)` — the MOOD-proxy member teardown
    /// (asm 0x1273).
    fn member_teardown_1040_a50(&mut self, _obj: Far, _mode: u16) {}
}

/// `FUN_10e0_0951` — theater dialog: disable the button bank per mode
/// (main16_raw.c:18117-18141; asm 29:0x0951-0x0a50).
///
/// * mode == 3 → disable the nine [`MODE3_DISABLE_ORDER`] records, then
///   falls through both tails (asm 0x0966-0x0a11).
/// * mode != 2 → disable +0x5d (asm 0x0a14-0x0a2a).
/// * mode != 1 → disable +0x67 (asm 0x0a2b+).
///
/// Every call is one far arg (`add sp,4`); the control bases are
/// interior displacements of `dlg` ([`Far::disp`]).
pub fn theater_disable_0951(api: &mut dyn Seg10e0Api, dlg: Far, mode: u16) {
    if mode == 3 {
        for off in MODE3_DISABLE_ORDER {
            api.disable_control_1b29(dlg.disp(off));
        }
    }
    if mode != 2 {
        api.disable_control_1b29(dlg.disp(0x5d));
    }
    if mode != 1 {
        api.disable_control_1b29(dlg.disp(0x67));
    }
}

/// `FUN_10e0_0a51` — theater dialog: rebuild the button bank for the new
/// mode (main16_raw.c:18148-18204; asm 29:0x0a51-0x0d38).
///
/// 1. `FUN_1178_1d80(dialog, mode)` — mode shift (asm 0x0a63-0x0a71); the
///    local [`TheaterDialog`] mirrors the callee's two stores (prev ←
///    mode, mode ← arg) so the subsequent `es:[bx+0x14]` re-reads observe
///    the new value exactly as the binary does.
/// 2. mode != 3 → show the three popups, then enable eight buttons with
///    literal 1 (asm 0x0a74-0x0b53).
/// 3. mode == 2 → enable +0x5d; mode == 1 → enable +0x67 (0x0b56-0x0b8f).
/// 4. The checked-state bank (asm 0x0b92-0x0d25): +0x5d/+0x7b/+0x99/
///    +0xa3/+0xad/+0xc1 checked ⇔ mode == 2; +0x67 checked ⇔ mode == 1;
///    +0x71 checked ⇔ mode != 3; +0x8f checked ⇔ mode == 2 AND
///    `DS:[0x4f5c] != 0`; +0xb7 checked ⇔ (mode == 1 AND speech record
///    non-NULL AND its +0x2f byte == 0) OR mode == 2 (asm 0x0cb9-0x0cee —
///    the byte is taken from AL; AH is scratch the callee ignores).
pub fn theater_update_0a51(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    dlg: &mut TheaterDialog,
    mode: u16,
) {
    // asm 0x0a63-0x0a71: push [bp+0xa]; push [bp+8]; push [bp+6].
    api.set_dialog_mode_1d80(dlg.base, mode);
    // FUN_1178_1d80's documented stores (decomp :33567-33571), mirrored:
    dlg.prev_mode = dlg.mode;
    dlg.mode = mode;
    let m = dlg.mode; // every later branch re-reads es:[bx+0x14]

    if m != 3 {
        for off in DIALOG_POPUPS {
            api.show_control_0788(dlg.base.disp(off));
        }
        for off in [0x7b, 0x71, 0x8f, 0x99, 0xa3, 0xad, 0xb7, 0xc1] {
            api.set_control_enabled_1a58(dlg.base.disp(off), 1);
        }
    }
    if m == 2 {
        api.set_control_enabled_1a58(dlg.base.disp(0x5d), 1);
    }
    if m == 1 {
        api.set_control_enabled_1a58(dlg.base.disp(0x67), 1);
    }

    api.set_control_checked_1a8e(dlg.base.disp(0x5d), u8::from(m == 2));
    api.set_control_checked_1a8e(dlg.base.disp(0x67), u8::from(m == 1));
    api.set_control_checked_1a8e(dlg.base.disp(0x7b), u8::from(m == 2));
    api.set_control_checked_1a8e(dlg.base.disp(0x71), u8::from(m != 3));

    // asm 0x0c2a-0x0c38: mode==2 && byte [0x4f5c] != 0.
    let flag_8f = m == 2 && state.flag_4f5c != 0;
    api.set_control_checked_1a8e(dlg.base.disp(0x8f), u8::from(flag_8f));
    api.set_control_checked_1a8e(dlg.base.disp(0x99), u8::from(m == 2));
    api.set_control_checked_1a8e(dlg.base.disp(0xa3), u8::from(m == 2));
    api.set_control_checked_1a8e(dlg.base.disp(0xad), u8::from(m == 2));

    // asm 0x0cb9-0x0cee: b7 = (mode==1 && speech!=NULL && [rec+0x2f]==0)
    //                     || mode==2.
    let mut b7 = false;
    if m == 1 {
        if state.speech_record != Far::NULL
            && api.speech_record_byte_2f(state.speech_record) == 0
        {
            b7 = true;
        }
    } else if m == 2 {
        b7 = true;
    }
    api.set_control_checked_1a8e(dlg.base.disp(0xb7), u8::from(b7));
    api.set_control_checked_1a8e(dlg.base.disp(0xc1), u8::from(m == 2));
}

/// `FUN_10e0_18d0` — class-4 streamable constructor
/// (main16_raw.c:18210-18230; asm 29:0x18d0-0x1919).
///
/// NULL in → `FUN_1000_402a(4)`; NULL out skips the stamp but STILL
/// increments the live-object counter (asm 0x18fa `je 0x3a` lands on the
/// `inc dword ss:[0x10]`). Returns the object far ptr and the stamped
/// words when the object exists (the caller owns the memory in the
/// recomp model).
pub fn class4_ctor_18d0(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    obj: Far,
) -> (Far, Option<Class4Obj>) {
    let mut obj = obj;
    if obj == Far::NULL {
        obj = api.alloc_class_402a(CLASS4_ALLOC_ID).unwrap_or(Far::NULL);
    }
    let stamped = if obj != Far::NULL {
        // asm 0x18fc-0x1905: {+2: 0, +0: 0x1ae8}.
        Some(Class4Obj {
            tag_lo: CLASS4_TAG_LO,
            tag_hi: 0,
        })
    } else {
        None
    };
    state.live_objects = state.live_objects.wrapping_add(1);
    (obj, stamped)
}

/// `FUN_10e0_191a` — class-4 streamable destructor
/// (main16_raw.c:18236-18254; asm 29:0x191a-0x1962).
///
/// The counter decrements BEFORE the NULL test (asm 0x192f). A non-NULL
/// object is re-stamped; `flags & 1` then frees it via `FUN_1000_3f8a`
/// (asm 0x194a-0x195b). Returns the restamped words when an object was
/// present.
pub fn class4_dtor_191a(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    obj: Far,
    flags: u16,
) -> Option<Class4Obj> {
    state.live_objects = state.live_objects.wrapping_sub(1);
    if obj == Far::NULL {
        return None;
    }
    let stamped = Class4Obj {
        tag_lo: CLASS4_TAG_LO,
        tag_hi: 0,
    };
    if flags & 1 != 0 {
        api.free_far_3f8a(obj);
    }
    Some(stamped)
}

/// `FUN_10e0_1963` — `Error: '%s'` reporter
/// (main16_raw.c:18261-18273; asm 29:0x1963-0x198d): engine-API slot
/// +0x54c with fmt [`FMT_ERROR`] and the caller's far msg.
pub fn error_1963(api: &mut dyn Seg10e0Api, msg: Far) {
    api.api_error_printf_54c(FMT_ERROR, msg);
}

/// `FUN_10e0_1a6d` — `Fatal: '%s'` reporter
/// (main16_raw.c:18279-18290; asm 29:0x1a6d-0x1a97): engine-API slot
/// +0x554 with fmt [`FMT_FATAL`]. The binary's app-exit lives behind the
/// api slot (resproxy.rs:289 note), outside this body.
pub fn fatal_1a6d(api: &mut dyn Seg10e0Api, msg: Far) {
    api.api_fatal_printf_554(FMT_FATAL, msg);
}

/// `FUN_10e8_0c3a` — class version getter, constant 2
/// (main16_raw.c:18297-18306; asm 30:0x0c3a-0x0c51 `mov ax,2; retf`).
pub fn class_version_0c3a() -> u16 {
    2
}

/// `FUN_10e8_16ec` — class version getter, constant 2
/// (main16_raw.c:18367-18376; asm 30:0x16ec-0x1703). Consumed by
/// [`mood_proxy_ctor_11aa`] (cwde → the dword version arg).
pub fn class_version_16ec() -> u16 {
    2
}

/// `FUN_10e8_11aa` — MOOD-proxy constructor
/// (main16_raw.c:18312-18340; asm 30:0x11aa-0x122b).
///
/// NULL in → `FUN_1000_402a(0x4a)`; NULL out skips everything except the
/// live-object increment (asm 0x11d4 `je 0x72` → 0x121c). Otherwise:
/// version = `FUN_10e8_16ec()` (= 2), `FUN_1040_09ac(obj, arg, 2, 2L)`
/// (14-byte frame), then the stamp `{+0: 0x1806, +2: 0; +0x18: 0x1862,
/// +0x1a: 0; +0x48: w}` (asm 0x11f8-0x1218) — note +2/+0x1a store ZERO,
/// not the decomp's garbled string immediates.
pub fn mood_proxy_ctor_11aa(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    obj: Far,
    arg: Far,
    w: u16,
) -> (Far, Option<MoodProxyObj>) {
    let mut obj = obj;
    if obj == Far::NULL {
        obj = api
            .alloc_class_402a(MOOD_PROXY_ALLOC_ID)
            .unwrap_or(Far::NULL);
    }
    let stamped = if obj != Far::NULL {
        let version = class_version_16ec() as u32; // cwde (asm 0x11db-0x11dd)
        api.streamable_build_09ac(obj, arg, 2, version);
        Some(MoodProxyObj {
            tag_lo: MOOD_TAG_LO,
            tag_hi: 0,
            match_lo: MOOD_MATCH_TAG_LO,
            match_hi: 0,
            w48: w,
        })
    } else {
        None
    };
    state.live_objects = state.live_objects.wrapping_add(1);
    (obj, stamped)
}

/// `FUN_10e8_16b2` — MOOD-proxy match predicate
/// (main_raw.c:18344-18362; asm 30:0x16b2-0x16eb): 1 iff `self+0x44`
/// (dword) == `id` AND `self+0x48` (word) == `other+8` (word); else 0.
/// Reads execute in asm order (0x44 dword first).
pub fn mood_proxy_matches_16b2(
    api: &mut dyn Seg10e0Api,
    self_: Far,
    other: Far,
    id: u32,
) -> u16 {
    if api.proxy_dword_44(self_) != id {
        return 0;
    }
    let w48 = api.proxy_word_48(self_);
    let w8 = api.other_word_8(other);
    u16::from(w48 == w8)
}

/// `FUN_10e8_1c3f` — op-record count (main16_raw.c:18383-18416; asm
/// 30:0x1c3f-0x1c72): `FUN_10b8_0727(state.db, 9, 0)` with the DWORD
/// flag push (66 6a 00); returns ax only.
pub fn op_record_count_1c3f(api: &mut dyn Seg10e0Api, state: &DgroupState) -> u16 {
    api.db_count_0727(state.db, OP_RECORD_TYPE_MOOD, 0)
}

/// `FUN_10e8_1c73` — op-record 1-based fetch (main16_raw.c:18422-18432;
/// asm 30:0x1c73-0x1c9e): `FUN_10b8_07a5(state.db, id, 9, 0)` with the
/// WORD flag push; returns the callee's dx:ax (the record far ptr) with
/// no intervening register writes.
pub fn op_record_fetch_1c73(
    api: &mut dyn Seg10e0Api,
    state: &DgroupState,
    id: u16,
) -> Far {
    api.db_fetch_07a5(state.db, id, OP_RECORD_TYPE_MOOD, 0)
}

/// `FUN_10e8_1b7f` — the MOOD streamable Read (Ghidra-unemitted; asm
/// 30:0x1b7f-0x1c0e; vtable slot 1 at 30:0x1ca7).
///
/// Byte-level walk (db.rs decode cross-checked):
/// 1. rec+8 = id (asm 0x1b97).
/// 2. `FUN_1030_0dcf(rec, id, stream, 0)` — open, handle → rec+4.
/// 3. stored-length read (dx:ax) (asm 0x1bb0-0x1bbf).
/// 4. payload reader fills rec+0xe with the counted name sub-block
///    (asm 0x1bbe-0x1bcf).
/// 5. u16be → rec+0x20 (the id), u16be → rec+0x1e (the pad) (asm
///    0x1bd8-0x1bf8), final read discarded (asm 0x1bfc-0x1c07).
pub fn mood_read_1b7f(
    api: &mut dyn Seg10e0Api,
    rec: Far,
    out: &mut MoodStreamRec,
    id: u16,
    stream: Far,
) {
    out.id8 = id;
    api.stream_open_0dcf(rec, id, stream, 0);
    let (dx, ax) = api.stream_len_read(rec);
    api.stream_payload_read(rec.disp(MOOD_REC_NAME), (u32::from(dx) << 16) | u32::from(ax));
    out.id20 = api.stream_u16be_0e5e(rec);
    out.pad1e = api.stream_u16be_0e5e(rec);
    let _ = api.stream_tail_read(rec);
}

// ===========================================================================
// Wave-34 unemitted band — seg-10e0/10e8 asm-only bodies (the
// fixup-annotated disassembly is the spec). Stack probes, the -Ws
// guard words and the retf-adjacent k3 finalization entries (→
// 1018:0x2c69, 1038:0x1a81) are omitted per module law.
// ===========================================================================

/// The model cell for the 1a98 `ss:[bp-0x82]` format buffer (0x80
/// bytes; no real selector in the Rust model).
pub const LOCAL_SS: u16 = 0xfffe;

/// `FUN_10e0_198e` — the class-4 self-allocating ctor (asm
/// 29:0x198e-0x19e2). NULL in → `FUN_1000_402a(4)` (asm 0x19a6-
/// 0x19b8; NULL out skips everything but the tally). A live object
/// is stamped `{+2: 0, +0: 0x1ae8}` (asm 0x19ba-0x19c7) and THEN
/// unconditionally reported through [`error_1963`] with the fmt
/// `ds:0x2053` (asm 0x19c8-0x19d0 — the binary errors on every
/// construction); tally inc (asm 0x19d3); returns dx:ax = obj.
pub fn class4_self_ctor_198e(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    obj: Far,
) -> (Far, Option<Class4Obj>) {
    let mut obj = obj;
    if obj == Far::NULL {
        obj = api.alloc_class_402a(CLASS4_ALLOC_ID).unwrap_or(Far::NULL);
    }
    let stamped = if obj != Far::NULL {
        api.api_error_printf_54c(FMT_ERROR, Far { off: 0x2053, seg: DGROUP_SEG });
        Some(Class4Obj { tag_lo: CLASS4_TAG_LO, tag_hi: 0 })
    } else {
        None
    };
    state.live_objects = state.live_objects.wrapping_add(1);
    (obj, stamped)
}

/// `FUN_10e0_19e3` — stack probe + `mov al,1` (asm 29:0x19e3-0x19f9).
pub fn flag_true_19e3() -> bool {
    true
}

/// `FUN_10e0_19fa` — the identical sibling thunk (asm 29:0x19fa-
/// 0x1a10).
pub fn flag_true_19fa() -> bool {
    true
}

/// `FUN_10e0_1a11` — stack probe + `mov al,1` (asm 29:0x1a11-0x1a27).
pub fn flag_true_1a11() -> bool {
    true
}

/// `FUN_10e0_1a28` — stack probe + `mov al,0` (asm 29:0x1a28-0x1a3e).
pub fn flag_false_1a28() -> bool {
    false
}

/// `FUN_10e0_1a3f` — stack probe + `mov al,0` (asm 29:0x1a3f-0x1a55).
pub fn flag_false_1a3f() -> bool {
    false
}

/// `FUN_10e0_1a56` — stack probe + `mov al,0` (asm 29:0x1a56-0x1a67).
pub fn flag_false_1a56() -> bool {
    false
}

/// `FUN_10e0_1a98` — the DOS-error reporter (asm 29:0x1a98-0x1adf):
/// `code == 0` → no-op (asm 0x1aae-0x1ab0). Else the 1000:0x2bdf
/// format `ss:[bp-0x82] = fmt(ds:0x2080, code, arg)` (asm 0x1ab2-
/// 0x1ac8 — 7 words: buf pair, fmt pair, code, arg pair), then
/// [`error_1963`] with the formatted buffer (asm 0x1acb-0x1ad5).
pub fn dos_error_report_1a98(api: &mut dyn Seg10e0Api, code: u16, a: Far) {
    if code == 0 {
        return;
    }
    let buf = Far { off: 0, seg: LOCAL_SS };
    api.fmt_1000_2bdf(buf, Far { off: 0x2080, seg: DGROUP_SEG }, code, a);
    api.api_error_printf_54c(FMT_ERROR, buf);
}

/// `FUN_10e8_122c` — the MOOD-proxy destructor (asm 30:0x122c-0x1293).
/// Counter dec BEFORE the NULL test (asm 0x1241); non-NULL: restamp
/// `{+2: 0, +0: 0x1806}` (asm 0x124e-0x1257), `[this+0x1a] = 0` and
/// `[this+0x18] = 0x1862` (asm 0x125c-0x1265), the `FUN_1040_0xa50
/// (this, 0)` member teardown (asm 0x126b-0x1278); `flags & 1` →
/// free (asm 0x127b-0x128c).
pub fn mood_proxy_dtor_122c(
    api: &mut dyn Seg10e0Api,
    state: &mut DgroupState,
    obj: Far,
    flags: u16,
) -> Option<MoodProxyObj> {
    state.live_objects = state.live_objects.wrapping_sub(1);
    if obj == Far::NULL {
        return None;
    }
    api.member_teardown_1040_a50(obj, 0);
    if flags & 1 != 0 {
        api.free_far_3f8a(obj);
    }
    Some(MoodProxyObj {
        tag_lo: MOOD_TAG_LO,
        tag_hi: 0,
        match_lo: MOOD_MATCH_TAG_LO,
        match_hi: 0,
        w48: MOOD_REC_W48,
    })
}

/// `FUN_10e8_1c0f` — the empty streamable Read (asm 30:0x1c0f-0x1c23:
/// stack probe + `retf`, no effect) — stub per asm (vtable slot 2 of
/// the 30:0x1ca7 stream vtable).
pub fn stream_read_empty_1c0f() {}

/// `FUN_10e8_1c24` — the streamable Size (asm 30:0x1c24-0x1c3e):
/// stack probe + `mov dx,0xffff; mov ax,0xffff` — dx:ax = -1 (vtable
/// slot 3).
pub fn stream_size_1c24() -> u32 {
    0xffff_ffff
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Every engine call the ports can make, recorded shape-exactly.
    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Alloc { class: u16, ret: Option<Far> },
        Free { ptr: Far },
        Disable1b29 { ctrl: Far },
        Enabled1a58 { ctrl: Far, on: u8 },
        Checked1a8e { ctrl: Far, on: u8 },
        Show788 { ctrl: Far },
        Mode1d80 { dialog: Far, mode: u16 },
        Build09ac { obj: Far, arg: Far, w: u16, l: u32, ret: Far },
        Count0727 { db: Far, type_: u16, flag: u32, ret: u16 },
        Fetch07a5 { db: Far, id: u16, type_: u16, flag: u16, ret: Far },
        Err54c { fmt: Far, msg: Far },
        Fatal554 { fmt: Far, msg: Far },
        Speech2f { rec: Far, ret: u8 },
        Dword44 { rec: Far, ret: u32 },
        Word48 { rec: Far, ret: u16 },
        Other8 { rec: Far, ret: u16 },
        Open0dcf { rec: Far, id: u16, stream: Far, extra: u16 },
        LenRead { rec: Far, ret: (u16, u16) },
        Payload { dst: Far, len: u32 },
        U16be { rec: Far, ret: u16 },
        TailRead { rec: Far, ret: u16 },
        Fmt2bdf { buf: Far, fmt: Far, code: u16, a: Far },
        TeardownA50 { obj: Far, mode: u16 },
    }

    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        /// When true, allocs fail (NULL).
        alloc_fails: bool,
        speech2f: u8,
        proxy44: u32,
        proxy48: u16,
        other8: u16,
        len: (u16, u16),
        words: Vec<u16>,
    }

    impl Rec {
        fn base() -> Far {
            Far { off: 0x1000, seg: 0x29 }
        }
    }

    impl Seg10e0Api for Rec {
        fn alloc_class_402a(&mut self, class: u16) -> Option<Far> {
            let ret = if self.alloc_fails {
                None
            } else {
                Some(Far { off: 0x8000, seg: 0x2a })
            };
            self.calls.push(Call::Alloc { class, ret });
            ret
        }
        fn free_far_3f8a(&mut self, ptr: Far) {
            self.calls.push(Call::Free { ptr });
        }
        fn disable_control_1b29(&mut self, ctrl: Far) {
            self.calls.push(Call::Disable1b29 { ctrl });
        }
        fn set_control_enabled_1a58(&mut self, ctrl: Far, on: u8) {
            self.calls.push(Call::Enabled1a58 { ctrl, on });
        }
        fn set_control_checked_1a8e(&mut self, ctrl: Far, on: u8) {
            self.calls.push(Call::Checked1a8e { ctrl, on });
        }
        fn show_control_0788(&mut self, ctrl: Far) {
            self.calls.push(Call::Show788 { ctrl });
        }
        fn set_dialog_mode_1d80(&mut self, dialog: Far, mode: u16) {
            self.calls.push(Call::Mode1d80 { dialog, mode });
        }
        fn streamable_build_09ac(&mut self, obj: Far, arg: Far, w: u16, l: u32) -> Far {
            let ret = obj;
            self.calls.push(Call::Build09ac { obj, arg, w, l, ret });
            ret
        }
        fn db_count_0727(&mut self, db: Far, type_: u16, flag: u32) -> u16 {
            let ret = 20; // MAIN.RF MOOD census (db.rs: 20 records)
            self.calls.push(Call::Count0727 { db, type_, flag, ret });
            ret
        }
        fn db_fetch_07a5(&mut self, db: Far, id: u16, type_: u16, flag: u16) -> Far {
            let ret = Far { off: 0x4000 + u16::from(id), seg: 0x2b };
            self.calls.push(Call::Fetch07a5 { db, id, type_, flag, ret });
            ret
        }
        fn api_error_printf_54c(&mut self, fmt: Far, msg: Far) {
            self.calls.push(Call::Err54c { fmt, msg });
        }
        fn api_fatal_printf_554(&mut self, fmt: Far, msg: Far) {
            self.calls.push(Call::Fatal554 { fmt, msg });
        }
        fn speech_record_byte_2f(&mut self, rec: Far) -> u8 {
            self.calls.push(Call::Speech2f { rec, ret: self.speech2f });
            self.speech2f
        }
        fn proxy_dword_44(&mut self, rec: Far) -> u32 {
            self.calls.push(Call::Dword44 { rec, ret: self.proxy44 });
            self.proxy44
        }
        fn proxy_word_48(&mut self, rec: Far) -> u16 {
            self.calls.push(Call::Word48 { rec, ret: self.proxy48 });
            self.proxy48
        }
        fn other_word_8(&mut self, rec: Far) -> u16 {
            self.calls.push(Call::Other8 { rec, ret: self.other8 });
            self.other8
        }
        fn stream_open_0dcf(&mut self, rec: Far, id: u16, stream: Far, extra: u16) {
            self.calls.push(Call::Open0dcf { rec, id, stream, extra });
        }
        fn stream_len_read(&mut self, rec: Far) -> (u16, u16) {
            self.calls.push(Call::LenRead { rec, ret: self.len });
            self.len
        }
        fn stream_payload_read(&mut self, dst: Far, len: u32) {
            self.calls.push(Call::Payload { dst, len });
        }
        fn stream_u16be_0e5e(&mut self, rec: Far) -> u16 {
            let ret = self.words.remove(0);
            self.calls.push(Call::U16be { rec, ret });
            ret
        }
        fn stream_tail_read(&mut self, rec: Far) -> u16 {
            self.calls.push(Call::TailRead { rec, ret: 0 });
            0
        }
        fn fmt_1000_2bdf(&mut self, buf: Far, fmt: Far, code: u16, a: Far) {
            self.calls.push(Call::Fmt2bdf { buf, fmt, code, a });
        }
        fn member_teardown_1040_a50(&mut self, obj: Far, mode: u16) {
            self.calls.push(Call::TeardownA50 { obj, mode });
        }
    }

    fn enabled_offsets(rec: &Rec) -> Vec<(u16, u8)> {
        let base = Rec::base().off;
        rec.calls
            .iter()
            .filter_map(|c| match c {
                Call::Enabled1a58 { ctrl, on } => Some((ctrl.off.wrapping_sub(base), *on)),
                _ => None,
            })
            .collect()
    }

    fn checked_offsets(rec: &Rec) -> Vec<(u16, u8)> {
        let base = Rec::base().off;
        rec.calls
            .iter()
            .filter_map(|c| match c {
                Call::Checked1a8e { ctrl, on } => Some((ctrl.off.wrapping_sub(base), *on)),
                _ => None,
            })
            .collect()
    }

    /// 0951: mode 3 disables nine + the two tails, in asm order.
    #[test]
    fn theater_disable_0951_mode3() {
        let mut api = Rec::default();
        let dlg = Rec::base();
        theater_disable_0951(&mut api, dlg, 3);
        let offs: Vec<u16> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Disable1b29 { ctrl } => Some(ctrl.off.wrapping_sub(dlg.off)),
                _ => None,
            })
            .collect();
        // MODE3_DISABLE_ORDER then the !=2 (+0x5d) and !=1 (+0x67) tails.
        assert_eq!(
            offs,
            vec![0x7b, 0x71, 0x8f, 0x99, 0xa3, 0xad, 0xb7, 0xc1, 0x85, 0x5d, 0x67]
        );
        // All same-segment displacements of the dialog base.
        assert!(api
            .calls
            .iter()
            .all(|c| matches!(c, Call::Disable1b29 { ctrl } if ctrl.seg == dlg.seg)));
    }

    /// 0951: modes 1/2 each skip exactly one tail control.
    #[test]
    fn theater_disable_0951_tail_skip() {
        let mut api = Rec::default();
        let dlg = Rec::base();
        theater_disable_0951(&mut api, dlg, 2);
        let offs: Vec<u16> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Disable1b29 { ctrl } => Some(ctrl.off.wrapping_sub(dlg.off)),
                _ => None,
            })
            .collect();
        // mode != 3 → nothing; != 2 → skip +0x5d; != 1 → +0x67.
        assert_eq!(offs, vec![0x67]);

        api.calls.clear();
        theater_disable_0951(&mut api, dlg, 1);
        let offs: Vec<u16> = api
            .calls
            .iter()
            .filter_map(|c| match c {
                Call::Disable1b29 { ctrl } => Some(ctrl.off.wrapping_sub(dlg.off)),
                _ => None,
            })
            .collect();
        assert_eq!(offs, vec![0x5d]);
    }

    /// 0a51 mode 2, flag set, speech record says unmuted: full bank.
    #[test]
    fn theater_update_0a51_mode2() {
        let mut api = Rec::default();
        let mut state = DgroupState {
            flag_4f5c: 1,
            speech_record: Far { off: 0x2c00, seg: DGROUP_SEG },
            ..DgroupState::default()
        };
        let mut dlg = TheaterDialog { base: Rec::base(), mode: 3, prev_mode: 1 };
        theater_update_0a51(&mut api, &mut state, &mut dlg, 2);

        // 1d80 got (base, 2) and the mirror shifted 3 → prev.
        assert_eq!(api.calls[0], Call::Mode1d80 { dialog: dlg.base, mode: 2 });
        assert_eq!((dlg.mode, dlg.prev_mode), (2, 3));

        // mode != 3: three popups + eight literal enables.
        assert_eq!(
            api.calls[1..4],
            [
                Call::Show788 { ctrl: dlg.base.disp(0x27) },
                Call::Show788 { ctrl: dlg.base.disp(0x39) },
                Call::Show788 { ctrl: dlg.base.disp(0x4b) },
            ]
        );
        assert_eq!(
            enabled_offsets(&api),
            vec![
                (0x7b, 1),
                (0x71, 1),
                (0x8f, 1),
                (0x99, 1),
                (0xa3, 1),
                (0xad, 1),
                (0xb7, 1),
                (0xc1, 1),
                (0x5d, 1), // mode == 2
            ]
        );

        // Checked bank for mode 2: everything on except +0x67; +0x8f on
        // (flag set); +0xb7 on (mode 2); speech deref NOT made.
        assert_eq!(
            checked_offsets(&api),
            vec![
                (0x5d, 1),
                (0x67, 0),
                (0x7b, 1),
                (0x71, 1),
                (0x8f, 1),
                (0x99, 1),
                (0xa3, 1),
                (0xad, 1),
                (0xb7, 1),
                (0xc1, 1),
            ]
        );
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Speech2f { .. })));
    }

    /// 0a51 mode 1: the +0xb7 guard walks the speech record.
    #[test]
    fn theater_update_0a51_mode1_speech_guard() {
        let mut api = Rec::default();
        let mut state = DgroupState {
            speech_record: Far { off: 0x2c00, seg: DGROUP_SEG },
            ..DgroupState::default()
        };
        let mut dlg = TheaterDialog { base: Rec::base(), ..TheaterDialog::default() };

        // Muted byte at +0x2f: b7 stays 0 and the deref happened once.
        api.speech2f = 1;
        theater_update_0a51(&mut api, &mut state, &mut dlg, 1);
        assert_eq!(
            api.calls
                .iter()
                .filter(|c| matches!(c, Call::Speech2f { .. }))
                .count(),
            1
        );
        assert_eq!(checked_offsets(&api).iter().find(|(o, _)| *o == 0xb7), Some(&(0xb7, 0)));

        // Unmuted byte: b7 = 1 (mode 1 && byte == 0).
        let mut api = Rec::default();
        api.speech2f = 0;
        theater_update_0a51(&mut api, &mut state, &mut dlg, 1);
        assert_eq!(checked_offsets(&api).iter().find(|(o, _)| *o == 0xb7), Some(&(0xb7, 1)));

        // flag_4f5c clear → +0x8f stays 0 even in mode 2.
        let mut api = Rec::default();
        state.flag_4f5c = 0;
        theater_update_0a51(&mut api, &mut state, &mut dlg, 2);
        assert_eq!(checked_offsets(&api).iter().find(|(o, _)| *o == 0x8f), Some(&(0x8f, 0)));
    }

    /// 18d0/191a: alloc, stamp, NULL-skip, counter, conditional free.
    #[test]
    fn class4_ctor_dtor() {
        let mut api = Rec::default();
        let mut state = DgroupState::default();

        // Fresh alloc stamps {0x1ae8, 0} and counts.
        let (obj, stamped) = class4_ctor_18d0(&mut api, &mut state, Far::NULL);
        assert_eq!(obj, Far { off: 0x8000, seg: 0x2a });
        assert_eq!(stamped, Some(Class4Obj { tag_lo: 0x1ae8, tag_hi: 0 }));
        assert_eq!(state.live_objects, 1);
        assert_eq!(api.calls, vec![Call::Alloc { class: 4, ret: Some(obj) }]);

        // Pre-allocated object: no alloc call, still re-stamped + counted.
        api.calls.clear();
        let (obj2, stamped2) = class4_ctor_18d0(&mut api, &mut state, obj);
        assert_eq!(obj2, obj);
        assert_eq!(stamped2, Some(Class4Obj { tag_lo: 0x1ae8, tag_hi: 0 }));
        assert_eq!(state.live_objects, 2);
        assert!(api.calls.is_empty());

        // Alloc failure: NULL out, NO stamp, counter STILL increments
        // (asm 0x18fa je → the inc at 0x190a).
        api.calls.clear();
        api.alloc_fails = true;
        let (obj3, stamped3) = class4_ctor_18d0(&mut api, &mut state, Far::NULL);
        assert_eq!(obj3, Far::NULL);
        assert_eq!(stamped3, None);
        assert_eq!(state.live_objects, 3);

        // Dtor flags&1: free + count; NULL obj still counts down first.
        api.calls.clear();
        api.alloc_fails = false;
        let restamped = class4_dtor_191a(&mut api, &mut state, obj, 1);
        assert_eq!(restamped, Some(Class4Obj { tag_lo: 0x1ae8, tag_hi: 0 }));
        assert_eq!(state.live_objects, 2);
        assert_eq!(api.calls, vec![Call::Free { ptr: obj }]);

        api.calls.clear();
        let restamped = class4_dtor_191a(&mut api, &mut state, Far::NULL, 0);
        assert_eq!(restamped, None);
        assert_eq!(state.live_objects, 1);
        assert!(api.calls.is_empty(), "flags&1 == 0 frees nothing");
    }

    /// 1963/1a6d: exact fmt far ptrs and the slot split.
    #[test]
    fn error_and_fatal_reporters() {
        let mut api = Rec::default();
        let msg = Far { off: 0x1d6a, seg: DGROUP_SEG };
        error_1963(&mut api, msg);
        assert_eq!(
            api.calls,
            vec![Call::Err54c { fmt: FMT_ERROR, msg }]
        );
        assert_eq!(FMT_ERROR, Far { off: 0x2046, seg: DGROUP_SEG });

        api.calls.clear();
        fatal_1a6d(&mut api, msg);
        assert_eq!(
            api.calls,
            vec![Call::Fatal554 { fmt: FMT_FATAL, msg }]
        );
        assert_eq!(FMT_FATAL, Far { off: 0x2073, seg: DGROUP_SEG });
    }

    /// 11aa: class 0x4a, build(obj, arg, 2, 2L), the corrected stamps.
    #[test]
    fn mood_proxy_ctor() {
        let mut api = Rec::default();
        let mut state = DgroupState::default();
        let arg = Far { off: 0x1234, seg: 0x56 };

        let (obj, stamped) = mood_proxy_ctor_11aa(&mut api, &mut state, Far::NULL, arg, 0x0bb8);
        assert_eq!(obj, Far { off: 0x8000, seg: 0x2a });
        assert_eq!(
            stamped,
            Some(MoodProxyObj {
                tag_lo: 0x1806,
                tag_hi: 0,
                match_lo: 0x1862,
                match_hi: 0,
                w48: 0x0bb8,
            })
        );
        assert_eq!(state.live_objects, 1);
        // Build consumed version 2 as the dword (cwde of 16ec's ax=2).
        assert_eq!(
            api.calls,
            vec![
                Call::Alloc { class: 0x4a, ret: Some(obj) },
                Call::Build09ac { obj, arg, w: 2, l: 2, ret: obj },
            ]
        );

        // Alloc failure: count still ticks, nothing else happens.
        api.calls.clear();
        api.alloc_fails = true;
        let (obj2, stamped2) = mood_proxy_ctor_11aa(&mut api, &mut state, Far::NULL, arg, 7);
        assert_eq!(obj2, Far::NULL);
        assert_eq!(stamped2, None);
        assert_eq!(state.live_objects, 2);
        assert_eq!(api.calls, vec![Call::Alloc { class: 0x4a, ret: None }]);
    }

    /// 16b2: hand-computed matches — id dword first, then +0x48 vs other+8.
    #[test]
    fn mood_proxy_matches_16b2_fixture() {
        let mut api = Rec::default();
        let proxy = Far { off: 0x9000, seg: 0x2b };
        let other = Far { off: 0x9100, seg: 0x2b };
        api.proxy44 = 0x0012_3456;
        api.proxy48 = 0x0bb8;
        api.other8 = 0x0bb8;

        assert_eq!(mood_proxy_matches_16b2(&mut api, proxy, other, 0x0012_3456), 1);
        assert_eq!(
            api.calls,
            vec![
                Call::Dword44 { rec: proxy, ret: 0x0012_3456 },
                Call::Word48 { rec: proxy, ret: 0x0bb8 },
                Call::Other8 { rec: other, ret: 0x0bb8 },
            ]
        );

        // id mismatch short-circuits: the +0x48/other+8 reads never run.
        api.calls.clear();
        assert_eq!(mood_proxy_matches_16b2(&mut api, proxy, other, 0xdead_beef), 0);
        assert_eq!(api.calls, vec![Call::Dword44 { rec: proxy, ret: 0x0012_3456 }]);

        // word mismatch → 0 after all three reads.
        api.calls.clear();
        api.other8 = 0x0001;
        assert_eq!(mood_proxy_matches_16b2(&mut api, proxy, other, 0x0012_3456), 0);
        assert_eq!(api.calls.len(), 3);
    }

    /// 1c3f/1c73: type 9, the db pair from DGROUP, flags dword vs word.
    #[test]
    fn op_record_accessors() {
        let mut api = Rec::default();
        let state = DgroupState {
            db: Far { off: 0x4f44, seg: 0x57 },
            ..DgroupState::default()
        };

        assert_eq!(op_record_count_1c3f(&mut api, &state), 20);
        assert_eq!(
            api.calls,
            vec![Call::Count0727 { db: state.db, type_: 9, flag: 0, ret: 20 }]
        );

        api.calls.clear();
        let rec = op_record_fetch_1c73(&mut api, &state, 7);
        assert_eq!(rec, Far { off: 0x4007, seg: 0x2b });
        assert_eq!(
            api.calls,
            vec![Call::Fetch07a5 { db: state.db, id: 7, type_: 9, flag: 0, ret: rec }]
        );
    }

    /// 1b7f: byte-walk order, name dst = rec+0xe, id → +0x20, pad → +0x1e.
    #[test]
    fn mood_read_1b7f_fixture() {
        let mut api = Rec::default();
        let rec = Far { off: 0xa000, seg: 0x2b };
        let stream = Far { off: 0x0004, seg: 0x2c };
        // stored-length dword (dx=high, ax=low) as the binary threads it.
        api.len = (0x0000, 0x0009);
        // u16be reads: id 4 then pad 0 (the 'content' alias row shape).
        api.words = vec![4, 0];

        let mut out = MoodStreamRec::default();
        mood_read_1b7f(&mut api, rec, &mut out, 4, stream);

        assert_eq!(
            api.calls,
            vec![
                Call::Open0dcf { rec, id: 4, stream, extra: 0 },
                Call::LenRead { rec, ret: (0x0000, 0x0009) },
                Call::Payload { dst: rec.disp(0xe), len: 0x0000_0009 },
                Call::U16be { rec, ret: 4 },
                Call::U16be { rec, ret: 0 },
                Call::TailRead { rec, ret: 0 },
            ]
        );
        assert_eq!(
            out,
            MoodStreamRec { id8: 4, id20: 4, pad1e: 0 }
        );
    }

    /// 0c3a/16ec: the constant-2 version getters.
    #[test]
    fn class_versions() {
        assert_eq!(class_version_0c3a(), 2);
        assert_eq!(class_version_16ec(), 2);
    }

    // -- wave-34: the unemitted band ----------------------------------------------

    #[test]
    fn class4_self_ctor_198e_stamps_reports_tallies() {
        let mut api = Rec::default();
        let mut state = DgroupState::default();
        let (obj, stamped) = class4_self_ctor_198e(&mut api, &mut state, Far::NULL);
        assert_ne!(obj, Far::NULL);
        assert_eq!(stamped, Some(Class4Obj { tag_lo: CLASS4_TAG_LO, tag_hi: 0 }));
        // the unconditional fmt ds:0x2053 report (asm 19c8-19d0)
        assert_eq!(
            api.calls,
            vec![
                Call::Alloc { class: CLASS4_ALLOC_ID, ret: Some(obj) },
                Call::Err54c { fmt: FMT_ERROR, msg: Far { off: 0x2053, seg: DGROUP_SEG } },
            ]
        );
        assert_eq!(state.live_objects, 1);
        // alloc failure: NULL out, no report, tally still bumps (asm 19b8/19d3)
        let mut api = Rec { alloc_fails: true, ..Rec::default() };
        let mut state = DgroupState::default();
        let (obj, stamped) = class4_self_ctor_198e(&mut api, &mut state, Far::NULL);
        assert_eq!(obj, Far::NULL);
        assert_eq!(stamped, None);
        assert!(api.calls.iter().all(|c| !matches!(c, Call::Err54c { .. })));
        assert_eq!(state.live_objects, 1);
    }

    #[test]
    fn flag_thunks_19e3_1a56() {
        assert!(flag_true_19e3());
        assert!(flag_true_19fa());
        assert!(flag_true_1a11());
        assert!(!flag_false_1a28());
        assert!(!flag_false_1a3f());
        assert!(!flag_false_1a56());
    }

    #[test]
    fn dos_error_report_1a98_gate_and_format() {
        let mut api = Rec::default();
        dos_error_report_1a98(&mut api, 0, Far { off: 1, seg: 2 });
        assert!(api.calls.is_empty()); // code == 0: no-op (asm 1aae)
        let a = Far { off: 0x40, seg: 0x41 };
        dos_error_report_1a98(&mut api, 0x1c, a);
        let buf = Far { off: 0, seg: LOCAL_SS };
        assert_eq!(
            api.calls,
            vec![
                Call::Fmt2bdf { buf, fmt: Far { off: 0x2080, seg: DGROUP_SEG }, code: 0x1c, a },
                Call::Err54c { fmt: FMT_ERROR, msg: buf },
            ]
        );
    }

    #[test]
    fn mood_proxy_dtor_122c_restamp_teardown_free() {
        let mut api = Rec::default();
        let mut state = DgroupState::default();
        let obj = Far { off: 0x9000, seg: 0x2b };
        assert!(mood_proxy_dtor_122c(&mut api, &mut state, obj, 1).is_some());
        assert_eq!(state.live_objects, u32::MAX);
        assert!(api.calls.contains(&Call::TeardownA50 { obj, mode: 0 }));
        assert!(api.calls.contains(&Call::Free { ptr: obj }));
        // NULL: only the counter dec (asm 1247-124c)
        let mut api = Rec::default();
        let mut state = DgroupState::default();
        assert!(mood_proxy_dtor_122c(&mut api, &mut state, Far::NULL, 1).is_none());
        assert_eq!(state.live_objects, u32::MAX);
        assert!(api.calls.is_empty());
    }

    #[test]
    fn stream_stubs_1c0f_1c24() {
        stream_read_empty_1c0f();
        assert_eq!(stream_size_1c24(), 0xffff_ffff);
    }
}
