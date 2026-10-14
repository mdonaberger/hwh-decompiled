//! MAIN16.DLL seg 1120 tails — the curtain/panel stage helpers
//! (`FUN_1120_0ac8` first-open, `FUN_1120_0b79` close, `FUN_1120_0bec`
//! repaint pair, `FUN_1120_0c34` move+redraw, `FUN_1120_1814` slot find
//! by record id, `FUN_1120_1c81` gated open, `FUN_1120_1ccc` composite
//! redraw). Wave-31 tail batch — all seven decomp ids were uncovered.
//!
//! Sources (read completely before porting):
//!   * Decomp: `decomp/main16_raw.c:20857-20965` (0ac8/0b79/0bec/0c34),
//!     `:21010-21096` (1814/1c81/1ccc).
//!   * Asm: capstone CS_MODE_16 over `iso_extract/MAIN16.DLL` seg 1120
//!     (NE table row 41, file 0x58400, len 0x210f; label law
//!     `0x1000 + 8*(row-5)`). Body bounds from the terminating `retf`:
//!     0ac8:0xac8-0xb78 · 0b79:0xb79-0xbeb · 0bec:0xbec-0xc33 ·
//!     0c34:0xc34-0xd83 · 1814:0x1814-0x189a · 1c81:0x1c81-0x1ccb ·
//!     1ccc:0x1ccc-0x1ddd. From 0x2000 the segment is data (jump tables
//!     + strings) — no further bodies.
//!   * NE relocations: count word at the segment end (file 0x5a50f =
//!     308), then 308×8B `<BBHHH>` records `{kind, flags, src, tseg,
//!     toff}` sorted DESCENDING by src; target label = `0x1000 + 8*(tseg-1)`
//!     (calibrated on seg-1018: src 0xf5d → tseg 27 toff 0x1c36 =
//!     10d0:1c36, per the maint.rs cite). Every `lcall 0,0xffff` below
//!     is resolved through src = call offset + 1.
//!
//! Resolved callees (per body):
//!   * 0ac8: 1000:4106 (stkchk, boilerplate) · 10a0:049a ×2 · 10b8:0ec1 ·
//!     1050:1c91 · 1058:1e34.
//!   * 0b79: 10b8:0ec1 · 1050:1d14 · 1058:1ea6.
//!   * 0bec: 10a0:049a ×2.
//!   * 0c34: 1118:0691 · api vtable +0x40 (through `les bx,[0x4f0c]`) ·
//!     1108:0b3f ×2 · 10b8:0ec1 · 1050:0aeb · 1050:2567.
//!   * 1814: 10b8:0f0e.
//!   * 1c81: near `push cs; call 0xac8` (0x1cbe-0x1cbf).
//!   * 1ccc: 1178:1d80 · 10b8:0ec1 · 1050:1fa7 · near 0xb79/0xbec/0xc34 ·
//!     10a0:060a.
//!
//! DECOMP-vs-ASM corrections (asm wins, per house law):
//!   * The `s_Click_on_the_Theater_button...` "string pushes" in every
//!     decomp header are the Borland prologue garble (`mov ax,DGROUP` +
//!     stkchk `mov ax,N; call 1000:4106`) — same artifact class as
//!     maint.rs documented for seg-1018; NOT ported (event-only law).
//!   * FUN_1120_1814's decomp renders the no-match return as the LAST
//!     probed index (`_local_8 = local_c` staging). The asm refutes it:
//!     the 32-bit result slot [bp-6] is written ONLY at init (0x1826,
//!     `mov dword [bp-6],0`) and on match (0x1876) — the loop counter
//!     lives in [bp-0xa] and is staged into [bp-0x12] (the CALL ARG
//!     slot), never into the result. No-match returns dx:ax = 0:0.
//!   * FUN_1120_0c34's decomp drops every call's argument packet
//!     (`FUN_1118_0691(); (**ppcVar1)(); FUN_1108_0b3f();` ×2 with no
//!     args); the asm push shapes are authoritative and are ported
//!     verbatim below (see the trait method docs for each packet).
//!   * FUN_1120_0ac8/0b79's decomp renders the 0x17 loop index as two
//!     words `(i, i >> 0xf)`; the asm pushes ONE sign-extended dword
//!     (`movsx eax,si; push dword`, 0x0b28-0x0b30) — ported as `i32`.
//!
//! Caller census (decomp + asm): 0ac8 ← 1c81 (near, 0x1cbe) only;
//! 0b79/0bec/0c34 ← 1ccc (near 0x1d6a/0x1d83/0x1d94/0x1db5/0x1dc6)
//! only; 1814 ← seg-1120 sweep helpers 0x18f7-area callers
//! (main16_raw.c:20978/21000, other ids); 1c81 ← seg-1188 compositor
//! (main16_raw.c:33743); 1ccc ← seg-1188 compositor (:33755). Zero
//! playback-wired callers — unwired infrastructure, like maint.rs.

/// A 16-bit far pointer in callee-arg order (offset low, segment high;
/// asm `push seg; push off` makes (off, seg) the (first, second) word).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL probe (`cmp dword [bp+0xa],0`, 1814:0x182e).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    /// Same-segment address arithmetic, 16-bit offset wrap
    /// (`mov ax,[bp+6]; add ax,0x49`, 0ac8:0x0aec-0x0aef).
    pub fn disp(self, disp: u16) -> Far {
        Far {
            off: self.off.wrapping_add(disp),
            seg: self.seg,
        }
    }
}

/// MAIN16 DGROUP — the DS the prologues load (reloc src = prologue+1 →
/// 11c0:26f0; e.g. 0ac8 src 0x0ac9).
pub const DGROUP_SEG: u16 = 0x11c0;

// ── Panel-object offsets (only fields the seven bodies touch) ──

/// obj+0x0c/0x0e — extent words folded into the 0c34 redraw rect
/// (asm 0x0d18-0x0d01: `add ax,es:[bx+0xc]` / `add ax,es:[bx+0xe]`).
pub const EXTENT_W: u16 = 0x0c;
/// obj+0x0e — see [`EXTENT_W`].
pub const EXTENT_H: u16 = 0x0e;
/// obj+0x10/0x12 — position words: 0c34 adds the deltas in place
/// (asm 0x0cd8-0x0ce8 `add word es:[bx+0x10],di` / `+0x12`).
pub const POS_X: u16 = 0x10;
/// obj+0x12 — see [`POS_X`].
pub const POS_Y: u16 = 0x12;
/// obj+0x14 — the 1ccc mode word (1/2/3 switch, asm 0x1d3b-0x1d4c).
pub const MODE14: u16 = 0x14;
/// obj+0x16 — the 1ccc secondary mode word (`cmp …,3` 0x1d73).
pub const MODE16: u16 = 0x16;
/// obj+0x18 — the far-pointer FIELD whose TARGET is the slot container
/// passed to 10b8:0ec1/0f0e (asm `mov ax,[bp+6]; add ax,0x18; push;
/// push [bp+8]` — the pointer pushed is obj+0x18 ITSELF (the container
/// is the interior list head at +0x18), 0x0b34-0x0b3d).
pub const SLOT_LIST: u16 = 0x18;
/// obj+0x1c — dword slot count, loop bound of 0c34/1ccc/1814
/// (asm 0x0d74 `cmp eax,dword es:[bx+0x1c]` unsigned `jb`).
pub const SLOT_COUNT: u16 = 0x1c;
/// obj+0x28 — interior sub-container base for the 1118:0691 call
/// (asm 0x0c57-0x0c5a `add dx,0x28`; target fields read at +0x34/+0x36).
pub const SUB28: u16 = 0x28;
/// obj+0x2c/0x2e — dword stored through by nothing here; NOT touched.
/// obj+0x34/0x36 — the sub-container's seed words added to the 0691
/// coords (asm 0x0c66-0x0c78: `es:[bx+0xc]`/`es:[bx+0xe]` over bx=obj+0x28).
pub const SUB_W34: u16 = 0x34;
/// obj+0x36 — see [`SUB_W34`].
pub const SUB_W36: u16 = 0x36;
/// obj+0x3a — container passed to 1058:1e34/1ea6 (asm 0x0b56-0x0b5f).
pub const CONTAINER3A: u16 = 0x3a;
/// obj+0x42/0x44 — word pair pushed to the api +0x40 (DeltaMove) call
/// (asm 0x0c99-0x0c9d).
pub const API_W42: u16 = 0x42;
/// obj+0x44 — see [`API_W42`].
pub const API_W44: u16 = 0x44;
/// obj+0x49 — first painter container (asm 0x0aef `add ax,0x49`).
pub const PAINT49: u16 = 0x49;
/// obj+0x6f — second painter container (asm 0x0b01 `add ax,0x6f`).
pub const PAINT6F: u16 = 0x6f;
/// obj+0x95 inside a SLOT record — the dword id 1814 matches against
/// (asm 0x1866 `mov eax,dword es:[bx+0x95]`).
pub const REC_ID95: u16 = 0x95;
/// obj+0x9c — the "built" latch byte: 0ac8 sets 1 after the build loop
/// (0x0b6b), 0b79 clears it after the teardown loop (0x0bde).
pub const LATCH9C: u16 = 0x9c;
/// obj+0x9d — the "painted" latch byte: 0ac8/0bec set 1 (0x0b13/0x0c2a).
pub const LATCH9D: u16 = 0x9d;

/// The 0c34 loop rect built at [bp-0x16..bp-0x10] — four WORDS in this
/// order (asm 0x0ce9-0x0d1d, all read AFTER the +0x10/+0x12 delta add):
/// w0 = obj+0x12, w1 = obj+0x10, w2 = obj+0x12 + obj+0x0e, w3 = obj+0x10
/// + obj+0x0c.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct MoveRect {
    pub w0: u16,
    pub w1: u16,
    pub w2: u16,
    pub w3: u16,
}

/// The panel-object state touched by the seven bodies, named by binary
/// offset (consts above carry the asm cites). The `Far` base is the
/// identity every far-arg computation displaces.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct CurtainPanel {
    pub base: Far,
    pub pos_x: u16,
    pub pos_y: u16,
    pub extent_w: u16,
    pub extent_h: u16,
    pub mode14: u16,
    pub mode16: u16,
    pub slot_count: u32,
    pub sub_w34: u16,
    pub sub_w36: u16,
    pub api_w42: u16,
    pub api_w44: u16,
    /// obj+0x9c latch (byte).
    pub latch9c: u8,
    /// obj+0x9d latch (byte).
    pub latch9d: u8,
}

impl CurtainPanel {
    pub fn new(base: Far) -> Self {
        CurtainPanel {
            base,
            pos_x: 0,
            pos_y: 0,
            extent_w: 0,
            extent_h: 0,
            mode14: 0,
            mode16: 0,
            slot_count: 0,
            sub_w34: 0,
            sub_w36: 0,
            api_w42: 0,
            api_w44: 0,
            latch9c: 0,
            latch9d: 0,
        }
    }
}

/// Every external effect of the seven bodies, one method per exact
/// pushed-argument shape (callee view: the FIRST arg is the LAST push).
/// Unwired by design; the tests drive a recording impl.
pub trait Seg1120Api {
    /// `FUN_10a0_049a(container: far)` — the show-painter. 2 words pushed
    /// (`push [bp+8]; push ax`, 0ac8:0x0af2-0x0af5 / 0x0b04-0x0b07,
    /// 0bec:0x0c09-0x0c0c / 0x0c1b-0x0c1e); callers clean 4.
    /// Sites: 0ac8 (obj+0x49, obj+0x6f), 0bec (obj+0x49, obj+0x6f).
    fn paint_049a(&mut self, container: Far);

    /// `FUN_10b8_0ec1(container: far, index: i32) -> Far` — slot record
    /// load; returns dx:ax. 6 bytes pushed (dword + far), callers clean 8
    /// (0ac8:0x0b30-0x0b3e, 0b79:0x0ba3-0x0bb1, 0c34:0x0d2b-0x0d39,
    /// 1ccc:0x1cfe-0x1d0c). Index is the SIGN-EXTENDED loop word.
    fn slot_load_0ec1(&mut self, container: Far, index: i32) -> Far;

    /// `FUN_10b8_0f0e(container: far, index: i32) -> Far` — slot record
    /// probe (same shape, different callee; 1814:0x1847-0x1855).
    fn slot_probe_0f0e(&mut self, container: Far, index: i32) -> Far;

    /// The dword load at rec+0x95 the 1814 compare consumes
    /// (`mov eax,dword es:[bx+0x95]`, 1814:0x1863-0x1869). The record
    /// body is engine-side; THIS body's only field read is surfaced as
    /// its own trait method so the port stays 1:1 without a global
    /// memory model.
    fn rec_id_95(&mut self, rec: Far) -> u32;

    /// `FUN_1050_1c91(rec: far)` — draw slot record. 2 words (0ac8:0x0b46-0x0b48).
    fn draw_1c91(&mut self, rec: Far);

    /// `FUN_1050_1d14(rec: far)` — erase slot record. 2 words (0b79:0x0bb9-0x0bbb).
    fn erase_1d14(&mut self, rec: Far);

    /// `FUN_1050_0aeb(rec: far, dx: word, dy: word)` — draw at +delta.
    /// 4 words (0c34:0x0d47-0x0d51), clean 8.
    fn draw_at_0aeb(&mut self, rec: Far, dx: u16, dy: u16);

    /// `FUN_1050_2567(rec: far, rect: far)` — draw clipped to the rect
    /// record. Raw push: `push ss; push lea ax,[bp-0x16]` then the far
    /// rec (0c34:0x0d59-0x0d64), clean 8 — the callee receives a POINTER
    /// to the four-word [bp-0x16] block; per the popup_apply_0d71
    /// precedent (maint.rs) the pointed-to record rides BY VALUE here.
    fn draw_rect_2567(&mut self, rec: Far, rect: MoveRect);

    /// `FUN_1058_1e34(container: far)` — 2 words (0ac8:0x0b5c-0x0b5f).
    fn stage_1e34(&mut self, container: Far);

    /// `FUN_1058_1ea6(container: far)` — 2 words (0b79:0x0bcf-0x0bd3).
    fn stage_1ea6(&mut self, container: Far);

    /// `FUN_1118_0691(container: far, x: word, y: word)` — scaled draw
    /// into the obj+0x28 sub-container with PRE-ADDED seeds
    /// x = obj+0x36 + dx, y = obj+0x34 + dy (asm 0x0c63-0x0c80:
    /// `es:[bx+0xe]+[bp-6]` pushed before `es:[bx+0xc]+[bp-4]`, then the
    /// far base — arg order (base, x, y)). 6 bytes, clean 8.
    fn scaled_draw_0691(&mut self, container: Far, x: u16, y: u16);

    /// Engine-api vtable slot +0x40 (`les bx,[0x4f0c]; lcall es:[bx+0x40]`,
    /// 0c34:0x0ca1-0x0ca5) — the DeltaMove verb per the MAIN16 api table
    /// (PROGRESS FUN_1078_036d row: +0x40 DeltaMove). Pushes (obj+0x42,
    /// obj+0x44, dx, dy) in arg order — asm 0x0c90-0x0c9d push sequence
    /// p4,p3,w44,w42 → first arg = w42. 4 words, clean 8.
    fn api_delta_move_40(&mut self, w42: u16, w44: u16, dx: u16, dy: u16);

    /// `FUN_1108_0b3f(container: far, dx: word, dy: word)` — the painter
    /// pair: 0c34 calls it TWICE, on obj+0x6f (0x0cb0-0x0cba) then
    /// obj+0x49 (0x0cc6-0x0cd0). 6 bytes, clean 8. (The decomp renders
    /// both as `FUN_1108_0b3f()` — one id, two containers.)
    fn painter_0b3f(&mut self, container: Far, dx: u16, dy: u16);

    /// `FUN_1178_1d80(obj: far, w: word)` — compositor-record hook
    /// (1ccc:0x1ce3-0x1cea). 6 bytes, clean 6.
    fn composite_1d80(&mut self, obj: Far, w: u16);

    /// `FUN_1050_1fa7(rec: far, w: word)` — redraw slot record with the
    /// 1ccc word (0x1d1a-0x1d21). 6 bytes, clean 6.
    fn redraw_1fa7(&mut self, rec: Far, w: u16);

    /// `FUN_10a0_060a()` — no-arg sync (1ccc:0x1dcc).
    fn sync_060a(&mut self);
}

/// `FUN_1120_0ac8` (asm 0xac8-0xb78, retf 0xb78; decomp main16_raw.c
/// :20860-20888) — first-open: paint the two painter containers once
/// (latch +0x9d), then build+draw all 23 slots once (latch +0x9c).
pub fn fun_1120_0ac8(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel, flag: u16) {
    // asm 0x0adb-0x0adf: `cmp byte [bp+0xa],0; je 0xb19` — flag gate.
    if flag != 0 {
        // asm 0x0ae1-0x0aea: `cmp byte es:[bx+0x9d],0; jne 0xb19`.
        if obj.latch9d == 0 {
            // asm 0x0aec-0x0af5 / 0x0afe-0x0b07: painters on +0x49, +0x6f.
            api.paint_049a(obj.base.disp(PAINT49));
            api.paint_049a(obj.base.disp(PAINT6F));
            // asm 0x0b10-0x0b13: `mov byte es:[bx+0x9d],1`.
            obj.latch9d = 1;
        }
    }
    // asm 0x0b19-0x0b22: `cmp byte es:[bx+0x9c],0; jne 0xb71`.
    if obj.latch9c == 0 {
        // asm 0x0b24-0x0b54: si = 0..0x17 (signed `jl`), body at 0xb28.
        let mut i: u16 = 0;
        while (i as i16) < 0x17 {
            // asm 0x0b28-0x0b3e: movsx eax,si; push dword; push obj+0x18 far.
            let rec = api.slot_load_0ec1(obj.base.disp(SLOT_LIST), i as i16 as i32);
            // asm 0x0b46-0x0b48: push dx; push ax → far rec.
            api.draw_1c91(rec);
            i += 1;
        }
        // asm 0x0b56-0x0b60: push obj+0x3a far; lcall 1058:1e34.
        api.stage_1e34(obj.base.disp(CONTAINER3A));
        // asm 0x0b68-0x0b6b: `mov byte es:[bx+0x9c],1`.
        obj.latch9c = 1;
    }
}

/// `FUN_1120_0b79` (asm 0xb79-0xbeb, retf 0xbeb; decomp :20894-20918) —
/// close: erase all 23 slots and restage, clear the +0x9c latch.
pub fn fun_1120_0b79(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel) {
    // asm 0x0b8c-0x0b95: `cmp byte es:[bx+0x9c],0; je 0xbe4`.
    if obj.latch9c != 0 {
        // asm 0x0b97-0x0bc7: same 0x17 loop with the erase callee.
        let mut i: u16 = 0;
        while (i as i16) < 0x17 {
            let rec = api.slot_load_0ec1(obj.base.disp(SLOT_LIST), i as i16 as i32);
            api.erase_1d14(rec);
            i += 1;
        }
        // asm 0x0bc9-0x0bd3: 1058:1ea6 on obj+0x3a.
        api.stage_1ea6(obj.base.disp(CONTAINER3A));
        // asm 0x0bdb-0x0bde: latch +0x9c = 0.
        obj.latch9c = 0;
    }
}

/// `FUN_1120_0bec` (asm 0xbec-0xc33, retf 0xc33; decomp :20923-20936) —
/// flag-gated repaint of the two painter containers (+0x9d latch).
pub fn fun_1120_0bec(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel, flag: u16) {
    // asm 0x0bfd-0x0c01: `cmp byte [bp+0xa],0; je 0xc30`.
    if flag != 0 {
        // asm 0x0c03-0x0c24: painters on +0x49, +0x6f; 0x0c27-0x0c2a latch.
        api.paint_049a(obj.base.disp(PAINT49));
        api.paint_049a(obj.base.disp(PAINT6F));
        obj.latch9d = 1;
    }
}

/// `FUN_1120_0c34` (asm 0xc34-0xd83, retf 0xd83; decomp :20942-20964) —
/// move the panel by (dx,dy): scaled draw into the +0x28 sub-container,
/// api DeltaMove, the two painter containers, in-place += , then redraw
/// every slot at the delta clipped to the updated bounds rect.
pub fn fun_1120_0c34(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel, dx: u16, dy: u16) {
    // asm 0x0c48-0x0c62: stage dy→[bp-4], dx→[bp-6], far28 = obj+0x28.
    let far28 = obj.base.disp(SUB28);
    // asm 0x0c63-0x0c80: x = es:[far28+0xe] (= obj+0x36) + dx,
    // y = es:[far28+0xc] (= obj+0x34) + dy; lcall 1118:0691.
    api.scaled_draw_0691(far28, obj.sub_w36.wrapping_add(dx), obj.sub_w34.wrapping_add(dy));
    // asm 0x0c87-0x0ca9: api +0x40 with (obj+0x42, obj+0x44, dx, dy).
    api.api_delta_move_40(obj.api_w42, obj.api_w44, dx, dy);
    // asm 0x0cac-0x0cbf: 1108:0b3f on obj+0x6f; 0x0cc2-0x0cd5: on obj+0x49.
    api.painter_0b3f(obj.base.disp(PAINT6F), dx, dy);
    api.painter_0b3f(obj.base.disp(PAINT49), dx, dy);
    // asm 0x0cd8-0x0ce8: obj+0x10 += dx; obj+0x12 += dy (16-bit wrap).
    obj.pos_x = obj.pos_x.wrapping_add(dx);
    obj.pos_y = obj.pos_y.wrapping_add(dy);
    // asm 0x0ce9-0x0d1d: rect = {obj+0x12, obj+0x10, obj+0x12+obj+0xe,
    // obj+0x10+obj+0xc} — read AFTER the += (16-bit adds).
    let rect = MoveRect {
        w0: obj.pos_y,
        w1: obj.pos_x,
        w2: obj.pos_y.wrapping_add(obj.extent_h),
        w3: obj.pos_x.wrapping_add(obj.extent_w),
    };
    // asm 0x0d1f-0x0d79: si = 0..dword[obj+0x1c] (unsigned `jb`).
    let mut i: u32 = 0;
    while i < obj.slot_count {
        // asm 0x0d23-0x0d39: movsx eax,si; 10b8:0ec1 on obj+0x18.
        let rec = api.slot_load_0ec1(obj.base.disp(SLOT_LIST), i as i16 as i32);
        // asm 0x0d41-0x0d56: 1050:0aeb(rec, dx, dy).
        api.draw_at_0aeb(rec, dx, dy);
        // asm 0x0d59-0x0d69: 1050:2567(rec, ss:&rect).
        api.draw_rect_2567(rec, rect);
        i += 1;
    }
}

/// `FUN_1120_1814` (asm 0x1814-0x189a, retf 0x189a; decomp :21013-21043)
/// — find the slot whose record's dword id (+0x95) equals `id`; returns
/// the record far ptr, or Far::NULL when id==0 or no record matches.
pub fn fun_1120_1814(api: &mut dyn Seg1120Api, obj: &CurtainPanel, id: u32) -> Far {
    // asm 0x1826: result dword = 0. 0x182e-0x1833: id==0 → return 0:0.
    let mut result = Far::NULL;
    if id != 0 {
        // asm 0x1835-0x188c: i = 0..dword[obj+0x1c] (unsigned `ja`).
        let mut i: u32 = 0;
        while i < obj.slot_count {
            // asm 0x183f-0x185a: 10b8:0f0e on obj+0x18.
            let rec = api.slot_probe_0f0e(obj.base.disp(SLOT_LIST), i as i16 as i32);
            // asm 0x1863-0x186e: `cmp dword es:[bx+0x95],[bp+0xa]`.
            if api.rec_id_95(rec) == id {
                // asm 0x1872-0x187a: result = rec (32-bit off|seg<<16).
                result = rec;
                break;
            }
            i += 1;
        }
    }
    // asm 0x188e-0x1891: dx = [bp-4]; ax = [bp-6] (the packed far pair).
    result
}

/// `FUN_1120_1c81` (asm 0x1c81-0x1ccb, retf 0x1ccb; decomp :21048-21060)
/// — gate: modes 1/2/3 do nothing; anything else calls 0ac8 with the
/// flag the asm computes at 0x1cab-0x1cb7 (`(mode==3)?0:1` — dead 0-arm,
/// unreachable because mode==3 returned; the port keeps the exact branch).
pub fn fun_1120_1c81(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel, mode: u16) {
    // asm 0x1c96-0x1ca9: mode∈{1,2,3} → jmp 0x1cc7 (return).
    if mode != 1 && mode != 2 && mode != 3 {
        // asm 0x1cab-0x1cb7: ax = (si==3)?0:1.
        let flag: u16 = if mode == 3 { 0 } else { 1 };
        // asm 0x1cb7-0x1cbf: push ax; push obj far; push cs; call 0xac8.
        fun_1120_0ac8(api, obj, flag);
    }
}

/// `FUN_1120_1ccc` (asm 0x1ccc-0x1ddd, retf 0x1ddd; decomp :21065-21095)
/// — composite redraw: hook + per-slot redraw, then the mode-1/2 vs
/// mode-3 teardown legs with the fixed deltas (-0x3b,-0x10) / (+0x3b,+0x10).
pub fn fun_1120_1ccc(api: &mut dyn Seg1120Api, obj: &mut CurtainPanel, w: u16) {
    // asm 0x1ce0-0x1cef: push w; push obj far; lcall 1178:1d80.
    api.composite_1d80(obj.base, w);
    // asm 0x1cf2-0x1d36: i = 0..dword[obj+0x1c]; 1050:1fa7(rec, w).
    let mut i: u32 = 0;
    while i < obj.slot_count {
        let rec = api.slot_load_0ec1(obj.base.disp(SLOT_LIST), i as i16 as i32);
        api.redraw_1fa7(rec, w);
        i += 1;
    }
    // asm 0x1d38-0x1d4e: k = word[obj+0x14]; 1/2 → 0x1d51, 3 → 0x1d9c,
    // else → 0x1dd3 (return).
    let k = obj.mode14;
    if k == 1 || k == 2 {
        // asm 0x1d51-0x1d6a: flag = (word[obj+0x14]==3)?1:0 — computed
        // and PUSHED as 0xb79's third stack word. The callee reads only
        // the far obj (its frame touches [bp+6]/[bp+8]); the flag word
        // is unread and the caller's `add sp,6` heals it, so the port
        // passes only the args the callee reads (always 0 on this leg).
        fun_1120_0b79(api, obj);
        // asm 0x1d70-0x1d78: word[obj+0x16]==3 → 0x1d7a..0x1d97.
        if obj.mode16 == 3 {
            // asm 0x1d7a-0x1d83: push 1; call 0xbec.
            fun_1120_0bec(api, obj, 1);
            // asm 0x1d89-0x1d94: push -0x10; push -0x3b; call 0xc34
            // (arg order (-0x3b, -0x10) = decomp 0xffc5/0xfff0).
            fun_1120_0c34(api, obj, 0xffc5, 0xfff0);
        }
    } else if k == 3 {
        // asm 0x1d9c-0x1db5: flag = (word[obj+0x14]==3)?1:0 = 1 here,
        // pushed as 0xb79's unread third word (same contract as above).
        fun_1120_0b79(api, obj);
        // asm 0x1dbb-0x1dc6: push 0x10; push 0x3b; call 0xc34.
        fun_1120_0c34(api, obj, 0x3b, 0x10);
        // asm 0x1dcc: lcall 10a0:060a (fixup src 0x1dcd).
        api.sync_060a();
    }
}

// ── tests ──

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Clone, Copy, Debug, PartialEq, Eq)]
    enum Call {
        Paint049a { c: Far },
        Load0ec1 { c: Far, i: i32 },
        Probe0f0e { c: Far, i: i32 },
        RecId95 { r: Far, id: u32 },
        Draw1c91 { r: Far },
        Erase1d14 { r: Far },
        DrawAt0aeb { r: Far, dx: u16, dy: u16 },
        DrawRect2567 { r: Far, rect: MoveRect },
        Stage1e34 { c: Far },
        Stage1ea6 { c: Far },
        Scaled0691 { c: Far, x: u16, y: u16 },
        ApiDm40 { w42: u16, w44: u16, dx: u16, dy: u16 },
        Painter0b3f { c: Far, dx: u16, dy: u16 },
        Comp1d80 { o: Far, w: u16 },
        Redraw1fa7 { r: Far, w: u16 },
        Sync060a,
    }

    /// nth load/probe returns (0x100+n / 0x200+n, seg 0x10b8); the probe
    /// records' +0x95 ids come from `probe_ids` in probe order.
    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        probe_ids: Vec<u32>,
    }

    impl Rec {
        fn count(&self, pat: fn(&Call) -> bool) -> usize {
            self.calls.iter().filter(|c| pat(c)).count()
        }
    }

    impl Seg1120Api for Rec {
        fn paint_049a(&mut self, c: Far) {
            self.calls.push(Call::Paint049a { c });
        }
        fn slot_load_0ec1(&mut self, c: Far, i: i32) -> Far {
            let n = self.count(|c| matches!(c, Call::Load0ec1 { .. })) as u16;
            self.calls.push(Call::Load0ec1 { c, i });
            Far { off: 0x100 + n, seg: 0x10b8 }
        }
        fn slot_probe_0f0e(&mut self, c: Far, i: i32) -> Far {
            let n = self.count(|c| matches!(c, Call::Probe0f0e { .. })) as u16;
            self.calls.push(Call::Probe0f0e { c, i });
            Far { off: 0x200 + n, seg: 0x10b8 }
        }
        fn rec_id_95(&mut self, r: Far) -> u32 {
            let n = (r.off - 0x200) as usize;
            let id = self.probe_ids.get(n).copied().unwrap_or(0);
            self.calls.push(Call::RecId95 { r, id });
            id
        }
        fn draw_1c91(&mut self, r: Far) {
            self.calls.push(Call::Draw1c91 { r });
        }
        fn erase_1d14(&mut self, r: Far) {
            self.calls.push(Call::Erase1d14 { r });
        }
        fn draw_at_0aeb(&mut self, r: Far, dx: u16, dy: u16) {
            self.calls.push(Call::DrawAt0aeb { r, dx, dy });
        }
        fn draw_rect_2567(&mut self, r: Far, rect: MoveRect) {
            self.calls.push(Call::DrawRect2567 { r, rect });
        }
        fn stage_1e34(&mut self, c: Far) {
            self.calls.push(Call::Stage1e34 { c });
        }
        fn stage_1ea6(&mut self, c: Far) {
            self.calls.push(Call::Stage1ea6 { c });
        }
        fn scaled_draw_0691(&mut self, c: Far, x: u16, y: u16) {
            self.calls.push(Call::Scaled0691 { c, x, y });
        }
        fn api_delta_move_40(&mut self, w42: u16, w44: u16, dx: u16, dy: u16) {
            self.calls.push(Call::ApiDm40 { w42, w44, dx, dy });
        }
        fn painter_0b3f(&mut self, c: Far, dx: u16, dy: u16) {
            self.calls.push(Call::Painter0b3f { c, dx, dy });
        }
        fn composite_1d80(&mut self, o: Far, w: u16) {
            self.calls.push(Call::Comp1d80 { o, w });
        }
        fn redraw_1fa7(&mut self, r: Far, w: u16) {
            self.calls.push(Call::Redraw1fa7 { r, w });
        }
        fn sync_060a(&mut self) {
            self.calls.push(Call::Sync060a);
        }
    }

    fn panel() -> CurtainPanel {
        let mut p = CurtainPanel::new(Far { off: 0x8000, seg: 0x2244 });
        p.slot_count = 2;
        p.pos_x = 0x0010;
        p.pos_y = 0x0020;
        p.extent_w = 0x0300;
        p.extent_h = 0x0400;
        p.sub_w34 = 0x1111;
        p.sub_w36 = 0x2222;
        p.api_w42 = 0x4242;
        p.api_w44 = 0x4444;
        p
    }

    /// 0ac8: flag=1 first call paints ×2, loads+draws 23 (loop bound
    /// 0x17, asm 0x0b51 `cmp si,0x17; jl`), stages, latches both.
    #[test]
    fn ac8_first_open_paints_and_builds_23_slots() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1120_0ac8(&mut api, &mut p, 1);
        assert_eq!(
            api.calls[0],
            Call::Paint049a { c: Far { off: 0x8049, seg: 0x2244 } }
        );
        assert_eq!(
            api.calls[1],
            Call::Paint049a { c: Far { off: 0x806f, seg: 0x2244 } }
        );
        assert_eq!(p.latch9d, 1);
        let loads: Vec<_> = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::Load0ec1 { .. }))
            .collect();
        assert_eq!(loads.len(), 23);
        assert_eq!(
            loads[0],
            &Call::Load0ec1 { c: Far { off: 0x8018, seg: 0x2244 }, i: 0 }
        );
        assert_eq!(
            loads[22],
            &Call::Load0ec1 { c: Far { off: 0x8018, seg: 0x2244 }, i: 22 }
        );
        assert_eq!(
            api.calls.last(),
            Some(&Call::Stage1e34 { c: Far { off: 0x803a, seg: 0x2244 } })
        );
        assert_eq!(p.latch9c, 1);
        // Second call with flag=1: both latches set → NO further calls.
        let mut api2 = Rec::default();
        fun_1120_0ac8(&mut api2, &mut p, 1);
        assert!(api2.calls.is_empty());
    }

    /// 0ac8 with flag=0 skips the painters but still builds (asm 0x0adf
    /// `je 0xb19` jumps past only the +0x9d leg).
    #[test]
    fn ac8_flag0_skips_painters_only() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1120_0ac8(&mut api, &mut p, 0);
        assert!(!api
            .calls
            .iter()
            .any(|c| matches!(c, Call::Paint049a { .. })));
        assert_eq!(p.latch9d, 0);
        assert_eq!(p.latch9c, 1);
    }

    /// 0b79: latch-gated teardown; clears +0x9c; no-op when clear.
    #[test]
    fn b79_closes_and_clears_latch() {
        let mut api = Rec::default();
        let mut p = panel();
        p.latch9c = 1;
        fun_1120_0b79(&mut api, &mut p);
        let erases = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::Erase1d14 { .. }))
            .count();
        assert_eq!(erases, 23);
        assert_eq!(
            api.calls.last(),
            Some(&Call::Stage1ea6 { c: Far { off: 0x803a, seg: 0x2244 } })
        );
        assert_eq!(p.latch9c, 0);
        let mut api2 = Rec::default();
        fun_1120_0b79(&mut api2, &mut p);
        assert!(api2.calls.is_empty());
    }

    /// 0bec: flag gates the paint pair + +0x9d latch (asm 0x0bfd).
    #[test]
    fn bec_flag_gates_paint_pair() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1120_0bec(&mut api, &mut p, 1);
        assert_eq!(api.calls.len(), 2);
        assert_eq!(p.latch9d, 1);
        let mut api2 = Rec::default();
        let mut p2 = panel();
        fun_1120_0bec(&mut api2, &mut p2, 0);
        assert!(api2.calls.is_empty());
        assert_eq!(p2.latch9d, 0);
    }

    /// 0c34: full packet order — 0691 with pre-added seeds, api+0x40,
    /// two painters, in-place +=, rect from UPDATED pos, per-slot
    /// (0ec1, 0aeb, 2567) until the dword count (2 here).
    #[test]
    fn c34_moves_and_redraws_with_updated_rect() {
        let mut api = Rec::default();
        let mut p = panel();
        fun_1120_0c34(&mut api, &mut p, 0x0007, 0x0003);
        assert_eq!(
            api.calls[0],
            Call::Scaled0691 {
                c: Far { off: 0x8028, seg: 0x2244 },
                x: 0x2229, // 0x2222 + 7
                y: 0x1114, // 0x1111 + 3
            }
        );
        assert_eq!(
            api.calls[1],
            Call::ApiDm40 { w42: 0x4242, w44: 0x4444, dx: 7, dy: 3 }
        );
        assert_eq!(
            api.calls[2],
            Call::Painter0b3f { c: Far { off: 0x806f, seg: 0x2244 }, dx: 7, dy: 3 }
        );
        assert_eq!(
            api.calls[3],
            Call::Painter0b3f { c: Far { off: 0x8049, seg: 0x2244 }, dx: 7, dy: 3 }
        );
        assert_eq!(p.pos_x, 0x0017);
        assert_eq!(p.pos_y, 0x0023);
        // rect built AFTER the += : w0=pos_y=0x23, w1=pos_x=0x17,
        // w2=pos_y+extent_h=0x423, w3=pos_x+extent_w=0x317.
        let rects: Vec<_> = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::DrawRect2567 { .. }))
            .collect();
        assert_eq!(rects.len(), 2);
        assert_eq!(
            rects[0],
            &Call::DrawRect2567 {
                r: Far { off: 0x100, seg: 0x10b8 },
                rect: MoveRect { w0: 0x0023, w1: 0x0017, w2: 0x0423, w3: 0x0317 },
            }
        );
        let draws: Vec<_> = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::DrawAt0aeb { .. }))
            .collect();
        assert_eq!(
            draws[0],
            &Call::DrawAt0aeb { r: Far { off: 0x100, seg: 0x10b8 }, dx: 7, dy: 3 }
        );
        // 16-bit wrap law: pos_x + extent_w wraps at the word.
        let mut p2 = panel();
        p2.pos_x = 0xfff0;
        p2.extent_w = 0x20;
        p2.slot_count = 0;
        let mut api2 = Rec::default();
        fun_1120_0c34(&mut api2, &mut p2, 0x20, 0);
        assert_eq!(p2.pos_x, 0x10); // 0xfff0+0x20 wraps to 0x10
    }

    /// 1814: id==0 → NULL without probing; a +0x95 match returns that
    /// record; no match returns NULL (the decomp's last-index render is
    /// refuted by the asm — see the module-header correction).
    #[test]
    fn fn1814_finds_slot_by_id95() {
        let mut api = Rec::default();
        api.probe_ids = vec![0x0a1, 0x0b2, 0x0c3];
        let mut p = panel();
        p.slot_count = 3;
        assert_eq!(fun_1120_1814(&mut api, &p, 0), Far::NULL);
        assert!(api.calls.is_empty()); // no probes on the id==0 short-circuit
        assert_eq!(
            fun_1120_1814(&mut api, &p, 0x0b2),
            Far { off: 0x201, seg: 0x10b8 } // second record matches
        );
        assert_eq!(api.count(|c| matches!(c, Call::RecId95 { .. })), 2); // stopped at 2
        let mut api2 = Rec::default();
        api2.probe_ids = vec![0x0a1, 0x0b2];
        assert_eq!(fun_1120_1814(&mut api2, &p, 0xdead), Far::NULL);
        assert_eq!(api2.count(|c| matches!(c, Call::Probe0f0e { .. })), 3); // all 3 probed
    }

    /// 1c81: modes 1/2/3 are no-ops; other modes call 0ac8 with flag=1
    /// (the asm's `mode==3 → 0` arm is unreachable past the guard).
    #[test]
    fn c81_gates_modes_1_2_3() {
        for m in [1u16, 2, 3] {
            let mut api = Rec::default();
            let mut p = panel();
            fun_1120_1c81(&mut api, &mut p, m);
            assert!(api.calls.is_empty(), "mode {m} must be a no-op");
            assert_eq!(p.latch9c, 0);
        }
        let mut api = Rec::default();
        let mut p = panel();
        fun_1120_1c81(&mut api, &mut p, 4);
        assert!(matches!(api.calls[0], Call::Paint049a { .. }));
        assert_eq!(p.latch9c, 1); // 0ac8 ran to completion
    }

    /// 1ccc: hook + per-slot redraw, then the mode legs: 1/2 → close
    /// (flag 0) + (+0x16==3 → repaint + move by (-0x3b,-0x10)); 3 →
    /// close + move (+0x3b,+0x10) + sync; else nothing.
    #[test]
    fn cccc_mode_legs() {
        // mode 1, +0x16 != 3 (latch9c set so the close leg fires).
        let mut api = Rec::default();
        let mut p = panel();
        p.mode14 = 1;
        p.mode16 = 0;
        p.latch9c = 1;
        fun_1120_1ccc(&mut api, &mut p, 0xbeef);
        assert_eq!(
            api.calls[0],
            Call::Comp1d80 { o: Far { off: 0x8000, seg: 0x2244 }, w: 0xbeef }
        );
        let redraws = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::Redraw1fa7 { .. }))
            .count();
        assert_eq!(redraws, 2);
        // The close leg fired: 23 erases ending in the 0xb79 tail call
        // (1058:1ea6 on obj+0x3a — the loop's LAST erase precedes it).
        assert_eq!(api.count(|c| matches!(c, Call::Erase1d14 { .. })), 23);
        assert_eq!(
            api.calls.last(),
            Some(&Call::Stage1ea6 { c: Far { off: 0x803a, seg: 0x2244 } })
        );
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Sync060a)));
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Paint049a { .. })));
        // mode 2, +0x16 == 3 → close, repaint, move (-0x3b,-0x10).
        let mut api = Rec::default();
        let mut p = panel();
        p.mode14 = 2;
        p.mode16 = 3;
        p.latch9c = 1;
        let x0 = p.pos_x;
        let y0 = p.pos_y;
        fun_1120_1ccc(&mut api, &mut p, 1);
        assert!(api
            .calls
            .iter()
            .any(|c| matches!(c, Call::Paint049a { .. }))); // via 0bec(1)
        // The move leg's LAST call is the last slot's 2567 (loop order
        // 0ec1→0aeb→2567); rect reflects the WRAPPED pos after +=.
        let last = api.calls.last().unwrap();
        assert_eq!(
            last,
            &Call::DrawRect2567 {
                r: Far { off: 0x11a, seg: 0x10b8 }, // 2 redraws + 23 erases + slot 1
                rect: MoveRect { w0: 0x0010, w1: 0xffd5, w2: 0x0410, w3: 0x02d5 },
            }
        );
        assert_eq!(p.pos_x, x0.wrapping_add(0xffc5));
        assert_eq!(p.pos_y, y0.wrapping_add(0xfff0));
        // mode 3 → close, move (+0x3b,+0x10), sync.
        let mut api = Rec::default();
        let mut p = panel();
        p.mode14 = 3;
        p.latch9c = 1;
        fun_1120_1ccc(&mut api, &mut p, 2);
        assert_eq!(api.calls.last(), Some(&Call::Sync060a));
        let moves = api
            .calls
            .iter()
            .filter(|c| matches!(c, Call::DrawAt0aeb { dx: 0x3b, dy: 0x10, .. }))
            .count();
        // 0c34 draws once per slot (loop bound = dword[obj+0x1c] = 2,
        // asm 0x0d74); both slots get the same (0x3b, 0x10) delta.
        assert_eq!(moves, 2);
        // mode 0 → hook + redraws only.
        let mut api = Rec::default();
        let mut p = panel();
        p.mode14 = 0;
        fun_1120_1ccc(&mut api, &mut p, 3);
        assert!(!api.calls.iter().any(|c| matches!(c, Call::Erase1d14 { .. })));
        assert_eq!(api.calls.first(), Some(&Call::Comp1d80 { o: p.base, w: 3 }));
    }
}
