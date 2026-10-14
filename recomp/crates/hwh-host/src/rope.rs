//! hwh-host::rope — the HH16 seg-1068 TEXT PIECE-TREE engine (wave 23).
//!
//! Seg 1068 (decomp `decomp/hh16_raw.c:10870-14501`) is a piece-tree (rope)
//! text engine: content nodes hold text byte-runs (`+0x1d` byte weight,
//! `+0x21` pixel-width weight), split 2-3-4 style on overflow
//! (`FUN_1068_0290`, hh16_raw.c:10924-11049), locate by byte offset
//! (`FUN_1068_14ba`, :11790-11857), split a piece at a byte offset
//! (`FUN_1068_3cdd`, :14044-14325), insert CR-terminated lines with per-line
//! rect allocation (`FUN_1068_2499`, :12193-14043), and map a char index to
//! its layout position (`FUN_1068_4e4e`, :14326-14501). `FUN_1030_0ed2`
//! (:8585-8601) is the seg-1030 absolute-offset getter over the same tree.
//!
//! This is the engine's editor path: nothing in the playback pipeline
//! consumes it (playback never enters these entry points in the binary
//! either). **Status: unwired infrastructure**, ported 1:1 from the decomp
//! as the base of truth.
//!
//! Memory model (heap.rs precedent): far pointers become `u32` handles;
//! `NIL = 0` models the decomp null far pointer `0:0`; arenas are 1-based.
//! Node fields keep the decomp offsets as named consts. The 16-bit `AX`
//! returns of `FUN_1068_138a`/`FUN_1030_0ed2` are modeled as `u16` (low
//! word, wrapping) — the binary's offset math is 16-bit.
//!
//! External-segment calls (seg 1090 spot/measure engine, seg 10a8 text
//! allocator, seg 1120 far copy, seg 1030 list shell, seg 1000 diag/alloc)
//! go through the [`Env`] trait with the exact call shapes observed in the
//! bodies; tests drive a recording fake.
//!
//! Wave 28 appends the segment's six remaining non-tree helpers
//! (`FUN_1068_02d3/085a/0dfc/0e28/10e1/19f3`, `main16_raw.c:12173-12373`):
//! dialog/menu shims over the seg-1020/1030/1108/10b8 record subsystems and
//! the dgroup ref arrays. They read no piece-tree state; their far-memory
//! traffic goes through additional [`Env`] primitives with the exact 16-bit
//! call shapes (`far_alloc`, `load_word`/`load_dword`/`store_word`, …).
//! In this section a `u32` "far32" is a true seg:off pair — low word =
//! offset, high word = segment, exactly the decomp's `CONCAT22(seg, off)`
//! renders; `NIL` (0:0) stays the decomp null.
//!
//! Porting notes (discipline):
//! * fields the seg-1068 bodies never read are omitted and noted at
//!  [`node_ctor`] (the +0x00 class tag `0x1068:0x668c` far-vtable word pair
//!  and the +0x04 zero the ctor writes);
//! * the rect far32 at `+0x31` (a 24-byte block of 6×i32 with `-10000`
//!  sentinels) is modeled as `Node::rects: Option<[i32; 6]>` — `None` is
//!  the null pointer, `Some` the allocated block;
//! * `FUN_1068_2499`/`FUN_1068_3cdd`/`FUN_1068_4e4e` were decompiled with
//!  broken stack frames ("Stack frame is not setup normally"); every tree /
//!  rect / span / flag mutation and every branch condition is ported 1:1,
//!  while the Ghidra register-threading artifacts (`in_EDX`, push-window
//!  renders) are resolved to the reading the consuming arithmetic supports
//!  and marked `decomp-ambiguous` inline.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for ledger cross-reference
// (each has a descriptive alias or doc comment naming the decomp range).

/// Decomp null far pointer (`0:0`).
pub const NIL: u32 = 0;

// ---- Node field offsets (FUN_1068_0000 ctor, hh16_raw.c:10870-10923) ----
/// `+0x08` parent far32.
pub const OFF_PARENT: usize = 0x08;
/// `+0x0c` prev sibling far32.
pub const OFF_PREV: usize = 0x0c;
/// `+0x10` next sibling far32.
pub const OFF_NEXT: usize = 0x10;
/// `+0x14` first child far32.
pub const OFF_FIRST_CHILD: usize = 0x14;
/// `+0x18` synthetic flag (u8): set on nodes created by `FUN_1068_0290`.
pub const OFF_SYNTHETIC: usize = 0x18;
/// `+0x19` child count (i32).
pub const OFF_CHILD_COUNT: usize = 0x19;
/// `+0x1d` weight 1 (i32): byte length of the subtree
/// (`FUN_1068_14ba` locates byte offsets by summing it).
pub const OFF_WEIGHT1: usize = 0x1d;
/// `+0x21` weight 2 (i32): second accumulator — pixel width for text
/// pieces (`FUN_1068_2499` writes measured widths via `FUN_1068_1818`,
/// hh16_raw.c:12944-12953; `FUN_1068_4e4e` accumulates it as x advance,
/// :14441-14444).
pub const OFF_WEIGHT2: usize = 0x21;
/// `+0x25` y (i32) — `FUN_1068_18e0` setter (:12034-12055).
pub const OFF_Y: usize = 0x25;
/// `+0x29` second y (i32) — `FUN_1068_1930` setter (:12056-12077).
pub const OFF_Y2: usize = 0x29;
/// `+0x2d` span-record far32 (per-piece measured-run record; a seg-1030
/// list node: `+8` next, `+0xc` prev, `+0x12` owner far32, `+0x16` offset,
/// `+0x40` width, `+0x2e`/`+0x58` flags — the fields the bodies touch).
pub const OFF_SPAN: usize = 0x2d;
/// `+0x31` per-piece rect override far32 → 24-byte 6×i32 block
/// (`-10000` = unset), consumed by `FUN_1068_1980` (:12118-12139).
pub const OFF_RECTS: usize = 0x31;
/// `+0x35` inline 8-byte measure descriptor (opaque to seg 1068 — passed by
/// address to the seg-1090 measure hooks, e.g. hh16_raw.c:12806-12814).
pub const OFF_MEASURE: usize = 0x35;
/// `+0x3d` flag byte (u8) — cleared by `FUN_1068_2499`/`FUN_1068_3cdd`
/// (:14258-14264, :13801-13803), read by `FUN_1068_4e4e`'s loop guard.
pub const OFF_FLAG3D: usize = 0x3d;
/// `+0x3e` min width (i32) — `FUN_1068_2499` clamps it to the measured min
/// (hh16_raw.c:12879-12882).
pub const OFF_MIN_WIDTH: usize = 0x3e;
/// `+0x42` dirty flag (u8) — latched by `FUN_1068_1878` (:12014-12016) and
/// `FUN_1068_2499` (:12350).
pub const OFF_DIRTY: usize = 0x42;
/// `+0x43` text block far32 (block = `{i32 head; u8 bytes[]}`; the binary
/// addresses piece byte *i* at block+head+i — hh16_raw.c:13007-13014
/// advances via the block's first dword).
pub const OFF_TEXT: usize = 0x43;

/// Node bytes requested from the allocator (`FUN_1000_415e(0x47)`).
pub const NODE_ALLOC: i32 = 0x47;
/// Per-line rect block bytes (`FUN_1000_415e(0x18)` — 6×i32;
/// hh16_raw.c:12342-12347, 14130-14135).
pub const RECT_ALLOC: i32 = 0x18;
/// The `-10000` "unset" rect sentinel (`0xffffd8f0`) — every rect-slot init
/// and `FUN_1068_1980` comparison.
pub const RECT_UNSET: i32 = -10000;
/// Split when `child_count` exceeds 3 (`FUN_1068_0ea7`, hh16_raw.c:11509).
pub const SPLIT_THRESHOLD: i32 = 3;
/// Merge when sibling counts sum below 5 (`FUN_1068_07de`,
/// hh16_raw.c:11151).
pub const MERGE_THRESHOLD: i32 = 5;
/// Measurement chunk: `min(len, 0x100)` (`FUN_1068_2499`,
/// hh16_raw.c:12776-12781).
pub const MEASURE_CHUNK: i32 = 0x100;

// ---- Seg-1030 span-list field offsets (records behind node +0x2d;
//      primitives FUN_1030_084a/08a7/081d, hh16_raw.c:8265-8300) ----
/// `+0x08` next span.
pub const SPAN_NEXT: usize = 0x08;
/// `+0x0c` prev span (far32, words +0x0c/+0x0e).
pub const SPAN_PREV: usize = 0x0c;
/// `+0x10` flag i32 (`FUN_1030_094a` frees an embedded thing when 1,
/// hh16_raw.c:8341-8343).
pub const SPAN_FLAG10: usize = 0x10;
/// `+0x12` owner piece far32.
pub const SPAN_OWNER: usize = 0x12;
/// `+0x16` byte offset of the span start within the owner piece.
pub const SPAN_OFF16: usize = 0x16;
/// `+0x2e` flag i32 (zeroes the measured width when set,
/// hh16_raw.c:12840-12843).
pub const SPAN_FLAG2E: usize = 0x2e;
/// `+0x40` span width i32 (the coverage unit of the reflow walks).
pub const SPAN_WIDTH40: usize = 0x40;
/// `+0x58` flag u8 (latched 0 by the reflow, hh16_raw.c:13209-13211).
pub const SPAN_FLAG58: usize = 0x58;

/// A piece-tree node — exactly the state the seg-1068 bodies read/write.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Node {
    pub parent: u32,
    pub prev: u32,
    pub next: u32,
    pub first_child: u32,
    pub synthetic: bool,
    pub child_count: i32,
    pub weight1: i32,
    pub weight2: i32,
    pub y: i32,
    pub y2: i32,
    pub span: u32,
    pub rects: Option<[i32; 6]>,
    pub measure: [u8; 8],
    pub flag_3d: u8,
    pub min_width: i32,
    pub dirty: bool,
    pub text: u32,
}

impl Default for Node {
    fn default() -> Self {
        Node {
            parent: NIL,
            prev: NIL,
            next: NIL,
            first_child: NIL,
            synthetic: false,
            child_count: 0,
            weight1: 0,
            weight2: 0,
            y: 0,
            y2: 0,
            span: NIL,
            rects: None,
            measure: [0; 8],
            flag_3d: 0,
            min_width: 0,
            dirty: false,
            text: NIL,
        }
    }
}

/// Text block behind `+0x43`: byte *i* of a piece lives at
/// `bytes[head + i]`. Fresh blocks are zero-filled — the reading the
/// NUL-terminator writes require (hh16_raw.c:14110-14113 writes the
/// terminator of a fresh `FUN_10a8_03dd` block at `head + tail_len` and
/// never initializes the head first).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TextRec {
    pub head: i32,
    pub bytes: Vec<u8>,
}

/// Span record behind `+0x2d` (seg-1030 list node).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct SpanRec {
    pub next: u32,
    pub prev: u32,
    pub flag10: i32,
    pub owner: u32,
    pub off16: i32,
    pub flag_2e: i32,
    pub width40: i32,
    pub flag58: u8,
}

/// The piece-tree state: node, span-record and text-block arenas.
/// Handle 0 = [`NIL`]; valid handles are 1-based indices.
#[derive(Clone, Debug, Default)]
pub struct Rope {
    pub nodes: Vec<Option<Node>>,
    pub spans: Vec<Option<SpanRec>>,
    pub texts: Vec<Option<TextRec>>,
}

impl Rope {
    pub fn new() -> Rope {
        Rope::default()
    }

    pub fn node(&self, h: u32) -> Option<&Node> {
        if h == NIL {
            None
        } else {
            self.nodes.get((h - 1) as usize).and_then(|n| n.as_ref())
        }
    }
    fn n(&self, h: u32) -> &Node {
        self.node(h).expect("dangling node handle")
    }
    fn n_mut(&mut self, h: u32) -> &mut Node {
        self.nodes[(h - 1) as usize].as_mut().expect("dangling node handle")
    }
    pub fn span(&self, h: u32) -> Option<&SpanRec> {
        if h == NIL {
            None
        } else {
            self.spans.get((h - 1) as usize).and_then(|s| s.as_ref())
        }
    }
    fn s(&self, h: u32) -> &SpanRec {
        self.span(h).expect("dangling span handle")
    }
    fn s_mut(&mut self, h: u32) -> &mut SpanRec {
        self.spans[(h - 1) as usize].as_mut().expect("dangling span handle")
    }
    fn t(&self, h: u32) -> &TextRec {
        self.texts[(h - 1) as usize].as_ref().expect("dangling text handle")
    }
    fn t_mut(&mut self, h: u32) -> &mut TextRec {
        self.texts[(h - 1) as usize].as_mut().expect("dangling text handle")
    }

    /// Allocate a span record (seg-1030 `FUN_1030_0000`/`007a` family —
    /// 8-byte list cell + payload; the port stores the full record).
    pub fn span_alloc(&mut self, rec: SpanRec) -> u32 {
        self.spans.push(Some(rec));
        self.spans.len() as u32
    }
    /// Allocate a text block (`FUN_10a8_03dd` — zero-filled).
    pub fn text_alloc(&mut self, bytes: i32) -> u32 {
        self.texts.push(Some(TextRec { head: 0, bytes: vec![0; bytes.max(0) as usize] }));
        self.texts.len() as u32
    }

    /// Piece byte *i* (`block + head + i` addressing).
    pub fn text_byte(&self, block: u32, i: i32) -> u8 {
        let t = self.t(block);
        t.bytes[(t.head + i) as usize]
    }
    pub fn set_text_byte(&mut self, block: u32, i: i32, v: u8) {
        let t = self.t_mut(block);
        t.bytes[(t.head + i) as usize] = v;
    }
    /// Piece text as owned bytes (head-relative; test/inspect helper).
    pub fn text_bytes(&self, block: u32, len: i32) -> Vec<u8> {
        let t = self.t(block);
        let base = t.head as usize;
        t.bytes[base..base + len.max(0) as usize].to_vec()
    }
}

// =====================================================================
// Environment hooks — external-segment callees, exact call shapes.
// =====================================================================

/// External-segment callees used by the ported bodies.
pub trait Env {
    /// `FUN_1000_415e(n)` — far alloc (hh16_raw.c:4729-4750; the binary
    /// retries through callbacks, the port surfaces raw failure so each
    /// callee's failure path stays observable).
    fn alloc(&mut self, bytes: i32) -> u32 {
        let _ = bytes;
        NIL
    }
    /// `FUN_10a8_03dd(n)` — text-block alloc (hh16_raw.c:24150-24180).
    fn text_alloc(&mut self, bytes: i32) -> u32 {
        let _ = bytes;
        NIL
    }
    /// `FUN_10a8_03b1(block, n)` — text-block realloc
    /// (hh16_raw.c:24134-24144).
    fn text_realloc(&mut self, block: u32, bytes: i32) -> u32 {
        let _ = (block, bytes);
        NIL
    }
    /// `FUN_1120_103c(dst, src, len)` — far copy.
    fn far_copy(&mut self, dst: (u32, i32), src: (u32, i32), len: i32) {
        let _ = (dst, src, len);
    }
    /// `FUN_1138_030b` + `(**rec)(rec, 3)` — dispose dispatch
    /// (hh16_raw.c:11104-11108, 13082-13090).
    fn dispose(&mut self, handle: u32, kind: i32) {
        let _ = (handle, kind);
    }
    /// `FUN_1030_094a(list)` — span-list teardown (hh16_raw.c:8322-8360).
    fn free_span_list(&mut self, head: u32) {
        let _ = head;
    }
    /// `FUN_1090_0860` — GetSpotList: measure `len` bytes of `text` from
    /// `start`, seeded by the piece's `+0x35` descriptor and the carried
    /// state pair; returns a span-list head (the seg-1090 records are
    /// seg-1030 list nodes — the port's one shared far heap, hence the
    /// `rope` access for record creation).
    fn get_spot_list(
        &mut self,
        rope: &mut Rope,
        piece: u32,
        text: u32,
        start: i32,
        len: i32,
        state: (i32, i32),
    ) -> u32 {
        let _ = (rope, piece, text, start, len, state);
        NIL
    }
    /// `FUN_1090_0d5d` — find the spot at `len` bytes into `list`
    /// (returns AX and the trailing flag word the bodies carry).
    fn find_spot(&mut self, piece: u32, list: u32, len: i32, state: (i32, i32)) -> (i32, i32) {
        let _ = (piece, list, len, state);
        (0, 0)
    }
    /// `FUN_1090_18c2` — measure a run for `FUN_1068_4e4e`; the result
    /// record's `+0x21` is the pixel width (hh16_raw.c:14441-14444).
    fn measure_run(&mut self, rope: &mut Rope, piece: u32, text: u32, start: i32, len: i32) -> u32 {
        let _ = (rope, piece, text, start, len);
        NIL
    }
    /// `FUN_1000_480f` — diagnostic trace (rect pairs / piece pairs);
    /// no engine state.
    fn diag(&mut self, a: i32, b: i32, c: i32, d: i32) {
        let _ = (a, b, c, d);
    }
    /// Reallocate a text block's storage to `bytes` bytes (the port-side
    /// effect of [`Env::text_realloc`]; the fake envs drive it).
    fn grow_text(&mut self, rope: &mut Rope, block: u32, bytes: i32) -> u32 {
        let _ = (rope, block, bytes);
        NIL
    }

    // ---- wave-28 helpers (FUN_1068_02d3/085a/0dfc/0e28/10e1/19f3) ----

    /// `FUN_1000_402a(bytes)` — far alloc returning the dx:ax far32 handle
    /// (main16_raw.c:3888-3906); 0 = failure ((off|seg) == 0 test).
    fn far_alloc(&mut self, bytes: u16) -> u32 {
        let _ = bytes;
        NIL
    }
    /// `FUN_1020_06cc(rec)` — seg-1020 list-record shell ctor
    /// (main16_raw.c:8009-8038); the render's second word (`param_1._2_2_`,
    /// the caller's own segment) is the far-call artifact.
    fn list_record_init(&mut self, rec: u32) {
        let _ = rec;
    }
    /// `FUN_1030_025c(rec, p2, p3, p4, p5)` — seg-1030 ctrl-record shell
    /// ctor (main16_raw.c:9398-9430): tags the record and stores the four
    /// words at +4..+0xf.
    fn ctrl_record_init(&mut self, rec: u32, p2: u16, p3: u16, p4: u16, p5: u16) {
        let _ = (rec, p2, p3, p4, p5);
    }
    /// `FUN_1108_0e42(rec, text)` — seg-1108 string-record ctor
    /// (main16_raw.c:20050-20092); `text` is a far32 char* or [`NIL`] for
    /// the empty-string arm.
    fn string_ctor(&mut self, rec: u32, text: u32) {
        let _ = (rec, text);
    }
    /// `FUN_1108_10a6(rec, text)` — seg-1108 string assign
    /// (main16_raw.c:20186-20233).
    fn string_assign(&mut self, rec: u32, text: u32) {
        let _ = (rec, text);
    }
    /// `FUN_10b8_07a5(menu_off, menu_seg, id, p4, flag)` — menu command
    /// dispatch (main16_raw.c:16618-16630): `FUN_10b8_0575` then
    /// `FUN_10c0_0667(flag)`.
    fn menu_command(&mut self, menu_off: u16, menu_seg: u16, id: u16, p4: u16, flag: u8) {
        let _ = (menu_off, menu_seg, id, p4, flag);
    }
    /// `FUN_10b8_0727(menu_off, menu_seg, zero, item_off, item_seg) -> u16`
    /// — per-item lookup/measure through the api-object slot `+0x4c4`
    /// (main16_raw.c:16599-16616).
    fn menu_item_measure(
        &mut self,
        menu_off: u16,
        menu_seg: u16,
        zero: u16,
        item_off: u16,
        item_seg: u16,
    ) -> u16 {
        let _ = (menu_off, menu_seg, zero, item_off, item_seg);
        0
    }
    /// `FUN_10b8_0ec1(arr, index)` — RefArrayBase element load
    /// (main16_raw.c:16788-16812): `*(far32*)(*(u32*)(arr+8) + index*4)`;
    /// the DX half is threaded back by the callers, so the port returns the
    /// full far32 element.
    fn ref_array_get(&mut self, arr: u32, index: u32) -> u32 {
        let _ = (arr, index);
        NIL
    }
    /// `FUN_1020_0b5b(list_off, list_seg, key1, key2) -> index | -1` —
    /// linear scan of a ref array for the far32 element `{key1, key2}`
    /// (main16_raw.c:8235-8262; the render's two `int` compares are the
    /// element's offset and segment words).
    fn find_key_pair(&mut self, list_off: u16, list_seg: u16, key1: i32, key2: i32) -> i32 {
        let _ = (list_off, list_seg, key1, key2);
        -1
    }
    /// Far word load `*(u16*)at` (the bodies read the ref-array count and
    /// the src string record's buffer words this way).
    fn load_word(&mut self, at: u32) -> u16 {
        let _ = at;
        0
    }
    /// Far dword load `*(u32*)at` (loop-bound guards, element id compares).
    fn load_dword(&mut self, at: u32) -> u32 {
        let _ = at;
        0
    }
    /// Far word store `*(u16*)at = v` (the bodies' direct record tag/id
    /// writes — far-heap memory owned by the host).
    fn store_word(&mut self, at: u32, v: u16) {
        let _ = (at, v);
    }
    /// `FUN_10e0_1a6d(err, caller)` — the `Fatal: %s` reporter behind the
    /// api-object slot `+0x554` (main16_raw.c:18276-18290; resproxy.rs
    /// precedent).
    fn fatal_report(&mut self, err: u16, caller: u32) {
        let _ = (err, caller);
    }
    /// The `ss:[0x10]` dword allocation counter bump (+1 in every record
    /// ctor tail; resproxy.rs `ALLOC_COUNTER` precedent).
    fn ctor_count_bump(&mut self) {}
}

/// `FUN_1000_415e` + `FUN_1068_0000` ctor pair (hh16_raw.c:10870-10923):
/// alloc `0x47` bytes, zero every declared field. The ctor's class tag
/// (`0x1068:0x668c` far-vtable word pair at +0x00) and the +0x04 zero are
/// never read by any seg-1068 body — omitted per the ledger discipline.
/// On allocation failure the binary proceeds to fault on the unconditional
/// field writes; the port returns [`NIL`] (noted divergence, the only one
/// on this path).
pub fn node_ctor(rope: &mut Rope, env: &mut dyn Env) -> u32 {
    if env.alloc(NODE_ALLOC) == NIL {
        return NIL;
    }
    rope.nodes.push(Some(Node::default()));
    rope.nodes.len() as u32
}

/// `FUN_10a8_03dd` + the port's arena push: the hook models the binary's
/// call (and its failure), the arena push models the resulting block.
fn text_block_alloc(rope: &mut Rope, env: &mut dyn Env, bytes: i32) -> u32 {
    if env.text_alloc(bytes) == NIL {
        return NIL;
    }
    rope.text_alloc(bytes)
}

// =====================================================================
// Weight plumbing — FUN_1068_17b8 / 1818 / 1878 / 18e0 / 1930
// (hh16_raw.c:11954-12077)
// =====================================================================

/// `FUN_1068_17b8(node, v)`: set `+0x1d` to `v`, propagate the delta up the
/// parent chain; early-out when the delta is 0 (hh16_raw.c:11963-11972).
pub fn weight1_set(rope: &mut Rope, node: u32, v: i32) {
    let delta = v - rope.n(node).weight1;
    if delta == 0 {
        return;
    }
    let mut cur = node;
    while cur != NIL {
        rope.n_mut(cur).weight1 += delta;
        cur = rope.n(cur).parent;
    }
}

/// `FUN_1068_1818(node, v)`: same for `+0x21` (hh16_raw.c:11989-11998).
pub fn weight2_set(rope: &mut Rope, node: u32, v: i32) {
    let delta = v - rope.n(node).weight2;
    if delta == 0 {
        return;
    }
    let mut cur = node;
    while cur != NIL {
        rope.n_mut(cur).weight2 += delta;
        cur = rope.n(cur).parent;
    }
}

/// `FUN_1068_1878(node, v)`: `weight2_set` after latching the `+0x42` dirty
/// flag on the target node (hh16_raw.c:12014-12024).
pub fn weight2_set_dirty(rope: &mut Rope, node: u32, v: i32) {
    let delta = v - rope.n(node).weight2;
    if delta == 0 {
        return;
    }
    rope.n_mut(node).dirty = true;
    let mut cur = node;
    while cur != NIL {
        rope.n_mut(cur).weight2 += delta;
        cur = rope.n(cur).parent;
    }
}

/// `FUN_1068_18e0(node, y)`: store `+0x25 = y`, then
/// `FUN_1068_1818(node, +0x21 + (y - old))` — the height accumulator moves
/// with the y delta (hh16_raw.c:12040-12047).
pub fn y_set(rope: &mut Rope, node: u32, y: i32) {
    let old = rope.n(node).y;
    rope.n_mut(node).y = y;
    let w2 = rope.n(node).weight2;
    weight2_set(rope, node, w2 + (y - old));
}

/// `FUN_1068_1930(node, y)`: same shape for `+0x29`
/// (hh16_raw.c:12062-12069).
pub fn y2_set(rope: &mut Rope, node: u32, y: i32) {
    let old = rope.n(node).y2;
    rope.n_mut(node).y2 = y;
    let w2 = rope.n(node).weight2;
    weight2_set(rope, node, w2 + (y - old));
}

// =====================================================================
// Sibling/child insertion — FUN_1068_0f9a / 0ea7 / 10a6 / 1180
// (hh16_raw.c:11518-11648, 11467-11517)
// =====================================================================

/// `FUN_1068_0f9a(node, new)`: link `new` as node's right sibling
/// (prev/next words, hh16_raw.c:11530-11537); fold `new`'s weights into the
/// parent via the `17b8`/`1818` setters (:11540-11543); bump the parent
/// count and split it on overflow (:11548-11552).
pub fn insert_after(rope: &mut Rope, env: &mut dyn Env, node: u32, new: u32) {
    let parent = rope.n(node).parent;
    rope.n_mut(new).parent = parent;
    rope.n_mut(new).prev = node;
    let nn = rope.n(node).next;
    if nn != NIL {
        rope.n_mut(nn).prev = new;
        rope.n_mut(new).next = nn;
    }
    rope.n_mut(node).next = new;
    if parent != NIL {
        let pw1 = rope.n(parent).weight1;
        let nw1 = rope.n(new).weight1;
        weight1_set(rope, parent, pw1 + nw1);
        let pw2 = rope.n(parent).weight2;
        let nw2 = rope.n(new).weight2;
        weight2_set(rope, parent, pw2 + nw2);
        rope.n_mut(parent).child_count += 1;
        if rope.n(parent).child_count > SPLIT_THRESHOLD {
            FUN_1068_0290(rope, env, parent);
        }
    }
}

/// `FUN_1068_0ea7(node)` → new: allocate a node and [`insert_after`] it.
/// A fresh node weighs 0, so no weight fold is observable — matching the
/// decomp, which runs the same link/count/overflow sequence
/// (hh16_raw.c:11475-11513). NOTE: the ledger gloss says "insert-before
/// (left child)"; the body sets `new.prev = node` and threads `node.next`
/// — it inserts the new node as the RIGHT sibling (:11487-11496). The body
/// is the base of truth.
pub fn FUN_1068_0ea7(rope: &mut Rope, env: &mut dyn Env, node: u32) -> u32 {
    if env.alloc(NODE_ALLOC) == NIL {
        return NIL; // binary faults on the unconditional writes; port returns NIL (noted)
    }
    rope.nodes.push(Some(Node::default()));
    let new = rope.nodes.len() as u32;
    insert_after(rope, env, node, new);
    new
}

/// `FUN_1068_10a6(node)` → new: allocate a node and link it as node's FIRST
/// child; no weight fold (fresh node weighs 0); bump count; split on
/// overflow (hh16_raw.c:11574-11606).
pub fn FUN_1068_10a6(rope: &mut Rope, env: &mut dyn Env, node: u32) -> u32 {
    if env.alloc(NODE_ALLOC) == NIL {
        return NIL;
    }
    rope.nodes.push(Some(Node::default()));
    let new = rope.nodes.len() as u32;
    insert_first(rope, env, node, new);
    new
}

/// `FUN_1068_1180(node, new)`: link `new` as node's first child, fold its
/// weights into `node` (`17b8`/`1818`, hh16_raw.c:11626-11631), bump count,
/// split on overflow (:11636-11640).
pub fn insert_first(rope: &mut Rope, env: &mut dyn Env, node: u32, new: u32) {
    rope.n_mut(new).parent = node;
    let fc = rope.n(node).first_child;
    rope.n_mut(new).next = fc;
    if fc != NIL {
        rope.n_mut(fc).prev = new;
    }
    rope.n_mut(node).first_child = new;
    let w1 = rope.n(node).weight1;
    let nw1 = rope.n(new).weight1;
    weight1_set(rope, node, w1 + nw1);
    let w2 = rope.n(node).weight2;
    let nw2 = rope.n(new).weight2;
    weight2_set(rope, node, w2 + nw2);
    rope.n_mut(node).child_count += 1;
    if rope.n(node).child_count > SPLIT_THRESHOLD {
        FUN_1068_0290(rope, env, node);
    }
}

// =====================================================================
// FUN_1068_0290 — split/rebalance (hh16_raw.c:10924-11049)
// =====================================================================

/// `FUN_1068_0290(n)`: 2-3-4 overflow split (runs when a parent's count
/// exceeds [`SPLIT_THRESHOLD`]).
///
/// * `n.+0x18 == 0` (first split of a content node, :10946-10998): fresh
///   synthetic children `a`,`b` under `n`; children 0..1 → `a`, children
///   2.. → `b`; `n.first_child = a`, `a.next = b`, `b.prev = a`;
///   `a.count = 2`, `b.count = n.count − 2`, `n.count = 2`. `n`'s own
///   `+0x1d/+0x21` are NOT rewritten (they still equal the children's sum,
///   so nothing propagates). This branch SEVERS the left link
///   (`prev.next = 0`, `n.prev = 0`, :10989-10993) — ported verbatim; the
///   asymmetry vs the synthetic branch is the binary's, not the port's.
/// * `n.+0x18 != 0` (already synthetic, :11000-11048): fresh synthetic
///   sibling `a`; children 2.. move to `a` (re-parented, their weights
///   moved) after the child-list sever (:11018-11024 — child 1's next and
///   the tail head's prev are zeroed, cutting the moved tail from n's
///   retained list); `n.count = 2`; `17b8/1818(n, remaining)` propagate
///   the shrink upward; `FUN_1068_0f9a(n, a)` links `a` after `n` and
///   re-adds `a`'s weights at the parent — net zero above `n` — then
///   overflow-checks the parent.
pub fn FUN_1068_0290(rope: &mut Rope, env: &mut dyn Env, n: u32) {
    if !rope.n(n).synthetic {
        // ---- content branch, hh16_raw.c:10946-10998 ----
        let a = node_ctor(rope, env);
        let b = node_ctor(rope, env);
        if a == NIL || b == NIL {
            return; // allocation-failure: binary faults later; port stops (noted)
        }
        rope.n_mut(a).synthetic = true; // :10955-10956
        rope.n_mut(b).synthetic = true;
        rope.n_mut(a).parent = n; // :10957-10958
        rope.n_mut(b).parent = n;
        let mut fc = rope.n(n).first_child; // :10959
        rope.n_mut(a).first_child = fc; // :10960
        rope.n_mut(n).first_child = a; // :10961
        rope.n_mut(a).next = b; // :10962
        rope.n_mut(b).prev = a; // :10963
        rope.n_mut(a).child_count = 2; // :10964
        let ncount = rope.n(n).child_count;
        rope.n_mut(b).child_count = ncount - 2; // :10965
        rope.n_mut(n).child_count = 2; // :10966
        for _ in 0..2 {
            // :10967-10972
            let c = fc;
            rope.n_mut(c).parent = a;
            rope.n_mut(a).weight1 += rope.n(c).weight1;
            rope.n_mut(a).weight2 += rope.n(c).weight2;
            fc = rope.n(c).next;
        }
        // Sever the left link (:10989-10993).
        let p = rope.n(n).prev;
        if p != NIL {
            rope.n_mut(p).next = NIL;
        }
        rope.n_mut(n).prev = NIL;
        rope.n_mut(b).first_child = fc; // :10994
        while fc != NIL {
            // :10995-11001
            rope.n_mut(fc).parent = b;
            rope.n_mut(b).weight1 += rope.n(fc).weight1;
            rope.n_mut(b).weight2 += rope.n(fc).weight2;
            fc = rope.n(fc).next;
        }
    } else {
        // ---- synthetic branch, hh16_raw.c:11000-11048 ----
        let a = node_ctor(rope, env);
        if a == NIL {
            return;
        }
        rope.n_mut(a).synthetic = true; // :11009
        let mut fc = rope.n(n).first_child;
        for _ in 0..2 {
            fc = rope.n(fc).next; // :11012-11015: skip the first two children
        }
        let ncount = rope.n(n).child_count;
        rope.n_mut(a).child_count = ncount - 2; // :11016
        rope.n_mut(n).child_count = 2; // :11017
        // Child-list sever (:11018-11024): the skip-2 loop exits with the
        // tail head in hand; tail_head.prev.next = 0 cuts n's retained
        // list after child 1, tail_head.prev = 0 clears the tail head's
        // back-link. Guarded form (count > 3 guarantees the prev exists;
        // the binary writes unconditionally).
        let tail_prev = rope.n(fc).prev;
        if tail_prev != NIL {
            rope.n_mut(tail_prev).next = NIL;
        }
        rope.n_mut(fc).prev = NIL;
        let mut w1 = rope.n(n).weight1; // :11025-11026
        let mut w2 = rope.n(n).weight2; // :11027
        rope.n_mut(a).first_child = fc; // :11028
        while fc != NIL {
            // :11033-11040
            w1 -= rope.n(fc).weight1;
            rope.n_mut(a).weight1 += rope.n(fc).weight1;
            w2 -= rope.n(fc).weight2;
            rope.n_mut(a).weight2 += rope.n(fc).weight2;
            rope.n_mut(fc).parent = a;
            fc = rope.n(fc).next;
        }
        weight1_set(rope, n, w1); // :11041 FUN_1068_17b8
        weight2_set(rope, n, w2); // :11042 FUN_1068_1818
        insert_after(rope, env, n, a); // :11043 FUN_1068_0f9a
    }
}

// =====================================================================
// FUN_1068_123d — detach (hh16_raw.c:11649-11711)
// FUN_1068_07de — merge with next (hh16_raw.c:11116-11231)
// FUN_1068_0623 — underflow (hh16_raw.c:11050-11115)
// =====================================================================

/// `FUN_1068_123d(node)`: unlink `node` from its parent's child list; fix
/// the parent's first-child pointer and count (:11663-11675); subtract the
/// node's weights from every ancestor starting at the parent (:11677-11686);
/// relink the siblings (:11698-11711); trigger the underflow merge when the
/// parent is synthetic and below 3 children (:11717-11722); clear the
/// node's own links (:11724-11729). The subtree below `node` stays attached
/// — callers re-insert it (that is `FUN_1068_0a46`'s job).
pub fn detach(rope: &mut Rope, env: &mut dyn Env, node: u32) {
    // FUN_1030_0000(node) at :11660 — seg-1030 list-cell base teardown;
    // tag scrub only, no field the ported bodies read.
    let parent = rope.n(node).parent;
    if parent != NIL {
        if rope.n(parent).first_child == node {
            rope.n_mut(parent).first_child = rope.n(node).next; // :11668-11670
        }
        rope.n_mut(parent).child_count -= 1; // :11672-11674
    }
    let (w1, w2) = (rope.n(node).weight1, rope.n(node).weight2);
    let mut anc = parent;
    while anc != NIL {
        // :11677-11686
        rope.n_mut(anc).weight1 -= w1;
        rope.n_mut(anc).weight2 -= w2;
        anc = rope.n(anc).parent;
    }
    let (p, nx) = (rope.n(node).prev, rope.n(node).next);
    if nx != NIL {
        rope.n_mut(nx).prev = p; // :11698-11704
    }
    if p != NIL {
        rope.n_mut(p).next = nx; // :11705-11711
    }
    if parent != NIL && rope.n(parent).synthetic && rope.n(parent).child_count < 3 {
        FUN_1068_0623(rope, env, parent); // :11717-11722
    }
    rope.n_mut(node).next = NIL; // :11724-11729
    rope.n_mut(node).prev = NIL;
    rope.n_mut(node).parent = NIL;
}

/// `FUN_1068_07de(node)` → merged?: merge `node` with its NEXT sibling when
/// either side has no children, or the counts sum below [`MERGE_THRESHOLD`]
/// with matching synthetic flags on both first children
/// (hh16_raw.c:11131-11153). On merge: weights and counts fold into `node`
/// (:11155-11162), `next`'s child list is appended after `node`'s last
/// child and re-parented (:11163-11184), `next` is unlinked, zeroed and
/// disposed (:11185-11220), the parent count drops (:11221-11223).
pub fn FUN_1068_07de(rope: &mut Rope, env: &mut dyn Env, node: u32) -> bool {
    let next = rope.n(node).next;
    if next == NIL {
        return false;
    }
    let fc = rope.n(node).first_child;
    let nfc = rope.n(next).first_child;
    let mergeable = fc == NIL
        || nfc == NIL
        || (rope.n(node).child_count + rope.n(next).child_count < MERGE_THRESHOLD
            && rope.n(fc).synthetic == rope.n(nfc).synthetic);
    if !mergeable {
        return false;
    }
    rope.n_mut(node).weight1 += rope.n(next).weight1; // :11155-11158
    rope.n_mut(node).weight2 += rope.n(next).weight2; // :11159-11162
    rope.n_mut(node).child_count += rope.n(next).child_count; // :11163
    let mut tail;
    if fc == NIL {
        rope.n_mut(node).first_child = nfc; // :11165-11169
        tail = nfc;
    } else {
        tail = fc;
        while rope.n(tail).next != NIL {
            tail = rope.n(tail).next; // :11171-11173: last child of node
        }
        rope.n_mut(tail).next = nfc; // :11174-11176
        if nfc != NIL {
            rope.n_mut(nfc).prev = tail; // :11177-11181
        }
        tail = nfc;
    }
    while tail != NIL {
        // :11182-11184
        rope.n_mut(tail).parent = node;
        tail = rope.n(tail).next;
    }
    // Unlink + zero + dispose `next` (:11185-11220).
    let old = next;
    let nn = rope.n(old).next;
    rope.n_mut(node).next = nn;
    if nn != NIL {
        rope.n_mut(nn).prev = node;
    }
    rope.n_mut(old).prev = NIL;
    rope.n_mut(old).next = NIL;
    rope.n_mut(old).parent = NIL;
    rope.n_mut(old).first_child = NIL;
    rope.n_mut(old).weight2 = 0;
    rope.n_mut(old).weight1 = 0;
    dispose_node(rope, env, old); // :11212-11220
    let parent = rope.n(node).parent;
    if parent != NIL {
        rope.n_mut(parent).child_count -= 1; // :11221-11223
    }
    true
}

/// `FUN_1068_0623(node)`: underflow repair — merge `node` with its next,
/// then its prev (the prev survives only when that merge fired,
/// :11058-11069); recurse into a synthetic parent below 3 children
/// (:11072-11077); when the working node's parent is down to one child,
/// collapse: the grandparent adopts the child list and the spent node is
/// disposed (:11079-11109).
pub fn FUN_1068_0623(rope: &mut Rope, env: &mut dyn Env, node: u32) {
    FUN_1068_07de(rope, env, node); // :11057
    let prev = rope.n(node).prev;
    let m = if prev != NIL && FUN_1068_07de(rope, env, prev) {
        prev // :11059-11064
    } else {
        node // :11066-11067
    };
    let parent = rope.n(m).parent;
    if parent != NIL && rope.n(parent).synthetic && rope.n(parent).child_count < 3 {
        FUN_1068_0623(rope, env, parent); // :11072-11077
    }
    let parent = rope.n(m).parent;
    if parent != NIL && rope.n(parent).child_count == 1 {
        // :11079-11109
        let fc = rope.n(m).first_child;
        rope.n_mut(parent).first_child = fc;
        rope.n_mut(parent).child_count = rope.n(m).child_count;
        let mut c = fc;
        while c != NIL {
            rope.n_mut(c).parent = parent;
            c = rope.n(c).next;
        }
        rope.n_mut(m).prev = NIL;
        rope.n_mut(m).next = NIL;
        rope.n_mut(m).parent = NIL;
        rope.n_mut(m).first_child = NIL;
        rope.n_mut(m).weight2 = 0;
        rope.n_mut(m).weight1 = 0;
        dispose_node(rope, env, m); // :11098-11108
    }
}

/// `FUN_1138_030b(0)` + `(**rec)(rec, 3)`: tombstone the arena slot and
/// report the dispose to the env (the dtor dispatch target lives outside
/// this segment).
fn dispose_node(rope: &mut Rope, env: &mut dyn Env, node: u32) {
    env.dispose(node, 3);
    rope.nodes[(node - 1) as usize] = None;
}

// =====================================================================
// Walkers — FUN_1068_0b6d/0bad/0c92/0d30/0bf7 (hh16_raw.c:11232-11389)
// =====================================================================

/// `FUN_1068_0b6d(node)`: climb to the root (hh16_raw.c:11241-11247).
pub fn root_of(rope: &Rope, node: u32) -> u32 {
    let mut cur = node;
    while rope.n(cur).parent != NIL {
        cur = rope.n(cur).parent;
    }
    cur
}

/// `FUN_1068_0bad(node)`: nearest non-synthetic ancestor, scanning starts
/// at the parent and climbs while the current node is synthetic
/// (hh16_raw.c:11333-11340).
pub fn nearest_content_ancestor(rope: &Rope, node: u32) -> u32 {
    let mut cur = rope.n(node).parent;
    while cur != NIL && rope.n(cur).synthetic {
        cur = rope.n(cur).parent;
    }
    cur
}

/// `FUN_1068_0c92(node)`: next content (non-synthetic) leaf in order —
/// descend the right sibling's leftmost spine, else climb through synthetic
/// parents only (hh16_raw.c:11398-11424).
pub fn next_leaf(rope: &Rope, node: u32) -> u32 {
    let mut cur = node;
    loop {
        let nx = rope.n(cur).next;
        if nx != NIL {
            let mut c = nx;
            loop {
                if !rope.n(c).synthetic {
                    return c;
                }
                let fc = rope.n(c).first_child;
                if fc == NIL {
                    return NIL;
                }
                c = fc;
            }
        }
        let parent = rope.n(cur).parent;
        if parent == NIL || !rope.n(parent).synthetic {
            return NIL;
        }
        cur = parent;
    }
}

/// `FUN_1068_0d30(node)`: previous content leaf — mirror of [`next_leaf`],
/// descending to the LAST child at each synthetic level
/// (hh16_raw.c:11435-11463).
pub fn prev_leaf(rope: &Rope, node: u32) -> u32 {
    let mut cur = node;
    loop {
        let p = rope.n(cur).prev;
        if p != NIL {
            let mut c = p;
            loop {
                if !rope.n(c).synthetic {
                    return c;
                }
                let fc = rope.n(c).first_child;
                if fc == NIL {
                    return NIL;
                }
                c = fc;
                while rope.n(c).next != NIL {
                    c = rope.n(c).next;
                }
            }
        }
        let parent = rope.n(cur).parent;
        if parent == NIL || !rope.n(parent).synthetic {
            return NIL;
        }
        cur = parent;
    }
}

/// `FUN_1068_0bf7(node)`: advance-scan for the first content leaf past
/// `count` content boundaries — descends right-sibling first-child spines
/// (a content hit at count 0 returns; otherwise the count decrements and
/// the descent continues; a spine without children aborts with 0), climbs
/// incrementing the count on content ancestors
/// (hh16_raw.c:11354-11385; the `FUN_1068_4e4e` stepping primitive).
pub fn advance_content_leaf(rope: &Rope, node: u32) -> u32 {
    let mut count: i32 = 0;
    let mut cur = node;
    loop {
        let nx = rope.n(cur).next;
        if nx != NIL {
            let mut c = nx;
            loop {
                if !rope.n(c).synthetic {
                    if count == 0 {
                        return c;
                    }
                    count -= 1;
                }
                let fc = rope.n(c).first_child;
                if fc == NIL {
                    return NIL;
                }
                c = fc;
            }
        }
        let parent = rope.n(cur).parent;
        if parent == NIL {
            return NIL;
        }
        cur = parent;
        if !rope.n(cur).synthetic {
            count += 1;
        }
    }
}

// =====================================================================
// Offset math — FUN_1068_138a (hh16_raw.c:11712-11750) and
// FUN_1030_0ed2 (hh16_raw.c:8585-8601)
// =====================================================================

/// `FUN_1068_138a(node)` → u16: byte offset of `node` within its subtree
/// root — recurse on the parent, then sum `+0x1d` over the preceding
/// siblings from the parent's first child up to (excluding) `node`
/// (hh16_raw.c:11727-11744). The accumulator is 32-bit but the binary
/// returns AX: the result is the low 16 bits.
pub fn FUN_1068_138a(rope: &Rope, node: u32) -> u16 {
    let parent = rope.n(node).parent;
    let mut acc: u32 = if parent == NIL { 0 } else { FUN_1068_138a(rope, parent) as u32 };
    if parent != NIL {
        let mut cur = rope.n(parent).first_child;
        while cur != node {
            acc = acc.wrapping_add(rope.n(cur).weight1 as u32);
            cur = rope.n(cur).next;
        }
    }
    acc as u16
}

/// `FUN_1030_0ed2(node, off)` → u16: absolute document byte offset of the
/// position `{node, off}` — null node short-circuits to 0, else
/// `FUN_1068_138a(node) + off` (hh16_raw.c:8592-8600). 16-bit wrapping sum.
pub fn FUN_1030_0ed2(rope: &Rope, node: u32, off: i32) -> u16 {
    if node == NIL {
        return 0;
    }
    FUN_1068_138a(rope, node).wrapping_add(off as u16)
}

// =====================================================================
// Locator — FUN_1068_14ba (hh16_raw.c:11790-11857)
// =====================================================================

/// `FUN_1068_14ba(node, off, in_off, exact)` → leaf containing byte `off`.
/// Descends while `acc + child.+0x1d < off`; on an exact boundary with
/// `exact == false` the position resolves to the START of the next child
/// (the sibling, else `FUN_1068_0c92`'s next leaf) with the boundary
/// child's weight folded into the accumulated prefix
/// (hh16_raw.c:11820-11845). When the boundary resolution runs out, the
/// decomp recurses on the null pointer (the binary would deref it); the
/// port's recursion guard returns [`NIL`] — noted at the guard.
/// `*in_off` receives the offset within the returned leaf (:11810-11813).
pub fn FUN_1068_14ba(
    rope: &Rope,
    node: u32,
    off: i32,
    out_in_off: Option<&mut i32>,
    exact: bool,
) -> u32 {
    if node == NIL {
        return NIL; // guard for the decomp's null recursion target (noted)
    }
    if rope.n(node).weight1 < off {
        return NIL; // :11803-11805
    }
    let fc = rope.n(node).first_child;
    if fc == NIL {
        if let Some(o) = out_in_off {
            *o = off; // :11808-11812
        }
        return node;
    }
    let mut c = fc;
    let mut acc: i32 = 0;
    while c != NIL && acc + rope.n(c).weight1 < off {
        acc += rope.n(c).weight1;
        c = rope.n(c).next;
    }
    if !exact && c != NIL && acc + rope.n(c).weight1 == off {
        // :11820-11845 — boundary → start of the next child/leaf.
        let nxt = if rope.n(c).next == NIL { next_leaf(rope, c) } else { rope.n(c).next };
        if nxt != NIL {
            acc += rope.n(c).weight1;
            c = nxt;
        } else {
            return FUN_1068_14ba(rope, NIL, off - acc, out_in_off, exact);
        }
    }
    FUN_1068_14ba(rope, c, off - acc, out_in_off, exact)
}

// =====================================================================
// Layout compose — FUN_1068_1980 (hh16_raw.c:12078-12140)
// =====================================================================

/// The `0x1000:0x6144` default-rect template copied by `FUN_1068_1980`'s
/// root path (hh16_raw.c:12101-12110). VERIFIED `-10000×6`: the row-26
/// init-table decode (PROGRESS row FUN_1000_011e) resolves the DGROUP
/// static `0x6144..0x6158` as six i32 `-10000` words initialized pre-WinMain
/// (init entry seg14:0x65c7) — the template starts all-unset, matching the
/// sentinel protocol.
pub const DEFAULT_RECT: [i32; 6] = [RECT_UNSET; 6];

/// `FUN_1068_1980(node, out6, inherit)`: compose the 6×i32 rect for `node`
/// — inherit from the nearest non-synthetic ancestor (recursively) unless
/// `inherit == false` or there is no parent (the root path copies
/// [`DEFAULT_RECT`]), then apply the node's own `+0x31` overrides
/// slot-wise, skipping `-10000` slots (hh16_raw.c:12086-12139).
pub fn FUN_1068_1980(rope: &Rope, node: u32, out: &mut [i32; 6], inherit: bool) {
    let parent = rope.n(node).parent;
    if !inherit || parent == NIL {
        *out = DEFAULT_RECT; // :12101-12110
    } else {
        let anc = nearest_content_ancestor(rope, node);
        FUN_1068_1980(rope, anc, out, inherit); // :12096-12099
    }
    if let Some(rects) = rope.n(node).rects {
        for i in 0..6 {
            // :12118-12139
            if rects[i] != RECT_UNSET {
                out[i] = rects[i];
            }
        }
    }
}

// =====================================================================
// Word-wrap scan — FUN_1068_232f (hh16_raw.c:12141-12190)
// =====================================================================

/// `FUN_1068_232f(text, limit, pos)` → wrap position. When `text[pos-1]` is
/// `' '`/`'\t'`/`'\r'`, skip FORWARD over the whitespace run (bounded by
/// `limit`); otherwise walk BACK to the previous break — whitespace, or the
/// `0xFA` spot-separator byte, which stops the backward scan when the
/// position starts at/after byte 0 (hh16_raw.c:12150-12188).
pub fn FUN_1068_232f(rope: &Rope, text: u32, limit: i32, mut pos: i32) -> i32 {
    fn is_ws(c: u8) -> bool {
        c == b' ' || c == b'\t' || c == b'\r'
    }
    if 0 < pos && is_ws(rope.text_byte(text, pos - 1)) {
        while pos < limit {
            // :12160-12168
            if !is_ws(rope.text_byte(text, pos)) {
                break;
            }
            pos += 1;
        }
        return pos;
    }
    if pos < 1 || rope.text_byte(text, pos) != 0xFA {
        // :12171-12186
        while 0 < pos && rope.text_byte(text, pos - 1) != 0xFA {
            if is_ws(rope.text_byte(text, pos - 1)) {
                break;
            }
            pos -= 1;
        }
    }
    pos
}

// =====================================================================
// Span-list primitives (seg 1030) — FUN_1030_081d/084a/08a7
// (hh16_raw.c:8237-8300)
// =====================================================================

/// `FUN_1030_081d(rec, owner, off)`: `rec.+0x12 = owner; rec.+0x16 = off` —
/// re-own a span record (hh16_raw.c:8245-8248).
pub fn span_set_owner(rope: &mut Rope, rec: u32, owner: u32, off: i32) {
    rope.s_mut(rec).owner = owner;
    rope.s_mut(rec).off16 = off;
}

/// `FUN_1030_084a(after, new)`: insert `new` after `after`
/// (hh16_raw.c:8265-8285).
pub fn span_insert_after(rope: &mut Rope, after: u32, new: u32) {
    let a_next = rope.s(after).next;
    rope.s_mut(new).next = a_next;
    if a_next != NIL {
        rope.s_mut(a_next).prev = new;
    }
    rope.s_mut(new).prev = after;
    rope.s_mut(after).next = new;
}

/// `FUN_1030_08a7(rec)`: unlink `rec` (hh16_raw.c:8287-8300).
pub fn span_unlink(rope: &mut Rope, rec: u32) {
    let (p, nx) = (rope.s(rec).prev, rope.s(rec).next);
    if p != NIL {
        rope.s_mut(p).next = nx;
    }
    if nx != NIL {
        rope.s_mut(nx).prev = p;
    }
    rope.s_mut(rec).next = NIL;
    rope.s_mut(rec).prev = NIL;
}

// =====================================================================
// FUN_1068_3cdd — split a piece at a byte offset (hh16_raw.c:14044-14325)
// =====================================================================

/// `FUN_1068_3cdd(piece, off)` → new piece: split `piece` at byte `off`.
///
/// 1. `FUN_1068_0ea7(piece)` — fresh piece inserted after `piece`
///    (:14072-14078).
/// 2. `FUN_10a8_03dd(len − off + 1)` — tail block with NUL room
///    (:14080-14090); `newpiece.+0x43 = block`.
/// 3. `len − off > 0` → `FUN_1120_103c` copies bytes `[off..len]`
///    (source address = block head + off, :14092-14106).
/// 4. NUL terminator at tail byte `len − off` (:14110-14113).
/// 5. `FUN_1068_17b8(new, len − off)` then `FUN_1068_17b8(piece, off)` —
///    the byte weights re-split and propagate (:14116-14128).
/// 6. When `piece.+0x31 != 0`: per-line rect alloc for the new piece —
///    `FUN_1000_415e(0x18)` (the decomp retries once through a second local
///    on failure, :14142-14152), the 6×`-10000` fill (:14153-14160), the
///    block stored at `newpiece.+0x31` (:14164-14169), and the
///    `FUN_1000_480f` diagnostic over both nodes' first slots
///    (:14170-14176).
/// 7. `off == 0` line-record fixup: when `piece`'s span record is owned by
///    `piece` and has a prev, `piece` inherits the prev (:14192-14205).
/// 8. Span-coverage walk: `span_base = span.+0x40 − abs_split` where
///    `abs_split` is the split point's absolute document offset — built
///    from `FUN_1068_138a` over the synthesized
///    `{parent, in-parent-offset}` position record consumed by
///    `FUN_1030_0ed2` (:14230-14256; the Ghidra stack render mangles the
///    record construction — this is the reading the consuming arithmetic
///    `span.+0x40 − abs` supports, `decomp-ambiguous`). `piece.+0x3d = 0`
///    when the piece cannot absorb the tail (:14258-14264). The
///    `while (span.+8 != 0 && span_base <= total)` walk advances the span
///    (:14266-14272), the result lands on `newpiece.+0x2d` (:14274), the
///    empty-tail span inheritance applies (:14276-14290), and line records
///    still owned by `piece` past the split re-base onto the new piece via
///    `FUN_1030_081d` (:14298-14318).
pub fn FUN_1068_3cdd(rope: &mut Rope, env: &mut dyn Env, piece: u32, off: i32) -> u32 {
    let newp = FUN_1068_0ea7(rope, env, piece);
    if newp == NIL {
        return NIL;
    }
    let plen = rope.n(piece).weight1;
    let tail_len = plen - off;
    let blk = text_block_alloc(rope, env, tail_len + 1); // :14080-14090
    rope.n_mut(newp).text = blk;
    if blk != NIL && 0 < tail_len {
        let src_head = rope.t(rope.n(piece).text).head;
        env.far_copy((blk, 0), (rope.n(piece).text, src_head + off), tail_len); // :14092-14106
        for i in 0..tail_len {
            let b = rope.text_byte(rope.n(piece).text, off + i);
            rope.set_text_byte(blk, i, b);
        }
    }
    if blk != NIL {
        rope.set_text_byte(blk, tail_len, 0); // :14110-14113
    }
    weight1_set(rope, newp, tail_len); // :14116-14124
    weight1_set(rope, piece, off); // :14126-14128
    if rope.n(piece).rects.is_some() {
        // :14130-14176 — per-line rect alloc + diagnostic.
        let mut blk1 = env.alloc(RECT_ALLOC);
        if blk1 == NIL {
            blk1 = env.alloc(RECT_ALLOC); // :14142-14152 retry local
        }
        if blk1 != NIL {
            rope.n_mut(newp).rects = Some([RECT_UNSET; 6]); // :14153-14160
        }
        let (a, b) = match (rope.n(piece).rects, rope.n(newp).rects) {
            (Some(x), Some(y)) => (x[0], y[0]),
            (Some(x), None) => (x[0], RECT_UNSET),
            _ => (RECT_UNSET, RECT_UNSET),
        };
        env.diag(a, b, 0x18, 0x1000); // :14170-14176 FUN_1000_480f
    }
    if off == 0 {
        // :14192-14205
        let line = rope.n(piece).span;
        if line != NIL {
            let owner = rope.s(line).owner;
            let prev = rope.s(line).prev;
            if owner == piece && prev != NIL {
                rope.n_mut(piece).span = prev;
            }
        }
    }
    // :14230-14256 — span coverage walk.
    let parent = rope.n(piece).parent;
    let abs_split = FUN_1030_0ed2(rope, parent, FUN_1068_138a(rope, piece) as i32) as i32;
    let mut span_total = plen; // -0x32
    let mut line = rope.n(piece).span; // -0x36
    let mut span_base = if line != NIL { rope.s(line).width40 } else { 0 } - abs_split; // -0x3a
    if plen < span_base && 0 < rope.n(newp).weight1 {
        rope.n_mut(piece).flag_3d = 0; // :14258-14264
    }
    while line != NIL && span_base <= span_total {
        // :14266-14272
        span_total -= span_base;
        line = rope.s(line).next;
        span_base = if line != NIL { rope.s(line).width40 } else { 0 };
    }
    if line != NIL {
        rope.n_mut(newp).span = line; // :14274
    }
    let newp_empty = rope.n(newp).weight1 == 0;
    let piece_line = rope.n(piece).span;
    if newp_empty
        && span_total == 0
        && line != NIL
        && piece_line != NIL
        && line != piece_line
        && (rope.s(line).prev != NIL || rope.s(line).next != NIL)
    {
        // :14276-14290 — empty-tail span inheritance.
        rope.n_mut(newp).span = rope.s(line).prev;
    }
    // :14298-14318 — re-base line records still owned by `piece`.
    let mut rec = if line != NIL { rope.s(line).next } else { NIL };
    while rec != NIL && rope.s(rec).owner == piece {
        let moved = rope.s(rec).off16 - off;
        span_set_owner(rope, rec, newp, moved);
        rec = rope.s(rec).next;
    }
    newp
}

// =====================================================================
// FUN_1068_0a46 — move node under an anchor (hh16_raw.c:11232-11321)
// =====================================================================

/// `FUN_1068_0a46(node, anchor, flag)`: re-home `node` (and, unless `flag`,
/// its deepest last descendant first) under `anchor` — detach each source
/// via `FUN_1068_123d`, then `FUN_1068_1180(anchor, node)` when the anchor
/// has no children else `FUN_1068_0f9a` after the anchor
/// (hh16_raw.c:11240-11320; the branch selector renders as register
/// garbage in the decomp — `anchor.first_child == 0` is the reading the
/// two callees support, `decomp-ambiguous`).
pub fn FUN_1068_0a46(rope: &mut Rope, env: &mut dyn Env, mut node: u32, anchor: u32, flag: bool) {
    if !flag {
        let fc = rope.n(node).first_child;
        if fc != NIL {
            // :11247-11260 — descend to the deepest last child.
            let mut c = fc;
            loop {
                while rope.n(c).next != NIL {
                    c = rope.n(c).next;
                }
                let cfc = rope.n(c).first_child;
                if cfc == NIL {
                    break;
                }
                c = cfc;
            }
            node = c;
        }
    }
    while node != NIL {
        // :11262-11320
        let nx = if rope.n(node).next == NIL { next_leaf(rope, node) } else { rope.n(node).next };
        detach(rope, env, node);
        if rope.n(anchor).first_child == NIL {
            insert_first(rope, env, anchor, node); // FUN_1068_1180
        } else {
            insert_after(rope, env, anchor, node); // FUN_1068_0f9a
        }
        node = nx;
    }
}

// =====================================================================
// FUN_1068_2499 — CR-terminated line insert + per-line rect alloc
// (hh16_raw.c:12193-14043)
// =====================================================================

/// Arguments of `FUN_1068_2499`, recovered from the callee's stack reads
/// (the decomp lost the frame — every slot below is read by the body):
/// `+0x04/+0x06` far32 `piece` (insertion subtree root, :12244),
/// `+0x08` i32 `len` (in/out cursor — rewritten at :13196-13197),
/// `+0x0c/+0x0e` far32 `text` (in/out text cursor, :12270-12271),
/// `+0x10` i32 `off` (document offset, :12224/:12244),
/// `+0x14/+0x16` far32 `spot` (in/out spot-list cursor, :12700-12706,
/// :13990-13996), `+0x18/+0x1a` far32 `extent` (record whose `+4`/`+0xc`
/// longs the prologue subtracts, :12218-12224).
#[derive(Debug, Clone)]
pub struct InsertArgs {
    pub piece: u32,
    pub len: i32,
    /// Text cursor block; the current position within it is [`InsertArgs::text_off`]
    /// (the binary's far32 cursor — the port splits the block handle from the
    /// byte offset).
    pub text: u32,
    pub text_off: i32,
    pub off: i32,
    pub spot: u32,
    /// The extent record's `{+4, +0xc}` long pair.
    pub extent: (i32, i32),
}

/// `FUN_1068_2499(args)`: insert the `(text, len)` run at `off`, re-wrap
/// the touched lines, allocate per-line rect blocks.
///
/// Shape (all cites hh16_raw.c):
/// * **Prologue** :12206-12241 — `FUN_1068_14ba(piece, off)` locates the
///   containing leaf (`cur`, in-node offset `in_off`); extent delta =
///   `extent.1 − extent.0`; six `-10000` rect locals; `remaining = off −
///   in_off`; `len = 0` when the text cursor is null (:12238-12240).
/// * **Exact-end probe** :12244-12277 — when `piece.+0x1d == off`, resolve
///   the insertion anchor: `piece.next`, else `FUN_1068_0c92(piece)`, else
///   `FUN_1068_0bad(piece)`'s sibling/`0c92`; the probe feeds the CR
///   path's `FUN_1068_0ea7` argument window (pre-pushed args).
/// * **CR path** `LAB_1068_25b6` :12278-12620 — when `len != 0 &&
///   text[len−1] == '\r'`: `FUN_1068_0ea7` fresh piece; `cur.+0x42 = 1`
///   (:12350); per-line rect alloc for the fresh piece (:12342-12408);
///   `FUN_1068_3cdd(cur, in_off)` split (:12426-12433); empty-tail repair
///   via `0c92`/`0bad`/`FUN_1068_10a6` (:12434-12456); `FUN_1068_0a46`
///   move (:12466-12472); rect alloc + `FUN_1000_480f` (:12474-12510);
///   `FUN_1068_1980` compose with `FUN_1068_18e0`/`FUN_1068_1930` for
///   non-sentinel slots (:12475-12510); `FUN_1068_138a`+`FUN_1030_0ed2`
///   absolute offsets (:12572-12590); then the RECURSIVE
///   `FUN_1068_2499` for the post-CR remainder (:12592-12602, the
///   five-zeroed longs are the fresh-record slots the recursion reads)
///   and `goto LAB_1068_2839` (:12605).
/// * **Mid split** :12624-12631 — otherwise `len != 0` splits `cur` at
///   `in_off`.
/// * **`LAB_1068_2839` head** :12634-12653 — step `cur` to the previous
///   piece (`FUN_1068_0d30` when the prev sibling slot is empty) and
///   subtract its length from `remaining`.
/// * **Reflow loop** :12655-14042 — per piece: next-leaf walk
///   (:12714-12729), span record `+0x2d` (:12732), absolute offset
///   (`138a`+`0ed2`, :12737-12764), span coverage (`span.+0x40 − abs`),
///   `FUN_1068_1980` compose (:12766-12798), `min(len, 0x100)` chunked
///   `FUN_1090_0860` measurement folded into `+0x21` via `FUN_1068_1818`
///   (:12944-12953) with the `+0x3e` min-width clamp (:12879-12882) and
///   the `span.+0x2e` width-zero gate (:12840-12843), the wrap scan
///   `FUN_1068_232f` + `FUN_1068_3cdd` split + `FUN_1068_1878` dirty
///   width set (:12878-12910), span re-owning via `FUN_1030_081d`
///   (:13316-13345), text-block extension via `FUN_10a8_03b1`/`03dd` +
///   `FUN_1120_103c` (:13161-13205), the `+0x58`/`+0x42` flag latches
///   (:13209-13211, :13801-13803), the `FUN_1030_094a` spot-list flush on
///   exit (:12700-12712), and the `spot`/extent cursor updates
///   (:13990-14042).
pub fn FUN_1068_2499(rope: &mut Rope, env: &mut dyn Env, args: InsertArgs) {
    let InsertArgs { piece, mut len, text, text_off: mut cursor, off, mut spot, extent } = args;

    // ---- Prologue :12206-12241 ----
    let mut in_off: i32 = 0;
    let mut cur = FUN_1068_14ba(rope, piece, off, Some(&mut in_off), false);
    let extent_delta: i32 = extent.1 - extent.0;
    let mut rect6: [i32; 6] = [RECT_UNSET; 6];
    let mut remaining: i32 = off - in_off;
    if text == NIL {
        len = 0; // :12238-12240
    }

    // ---- Exact-end probe :12244-12277 ----
    let mut anchor = NIL;
    if rope.n(piece).weight1 == off {
        let probe = if rope.n(piece).next != NIL {
            rope.n(piece).next
        } else {
            next_leaf(rope, piece)
        };
        anchor = probe;
        if probe == NIL {
            let anc = nearest_content_ancestor(rope, piece);
            if anc != NIL {
                anchor = if rope.n(anc).next != NIL { rope.n(anc).next } else { next_leaf(rope, anc) };
            }
        }
    }

    // ---- CR path :12278-12620 ----
    if len != 0 && rope.text_byte(text, cursor + len - 1) == b'\r' {
        // The 0ea7 argument window is the +0x04/+0x06 far32 — the `piece`
        // arg — pre-advanced by the exact-end probe's anchor pushes
        // (:12283-12287 push the piece; :12291 pushes the probe result).
        let target = if anchor != NIL { anchor } else { piece };
        let fresh = FUN_1068_0ea7(rope, env, target);
        if fresh != NIL {
            rope.n_mut(cur).dirty = true; // :12350
            // :12342-12408 — per-line rect alloc for the fresh piece.
            let mut rb = env.alloc(RECT_ALLOC);
            if rb == NIL {
                rb = env.alloc(RECT_ALLOC); // :12362-12372 retry local
            }
            if rb != NIL {
                rope.n_mut(fresh).rects = Some([RECT_UNSET; 6]);
            }
            let (da, db) = match (rope.n(cur).rects, rope.n(fresh).rects) {
                (Some(x), Some(y)) => (x[0], y[0]),
                (Some(x), None) => (x[0], RECT_UNSET),
                _ => (RECT_UNSET, RECT_UNSET),
            };
            env.diag(da, db, 0x18, 0x1000); // :12400-12408
            // :12426-12433 — split cur at the located in-node offset.
            let newcur = FUN_1068_3cdd(rope, env, cur, in_off);
            // :12434-12456 — empty-tail repair.
            if newcur != NIL && rope.n(newcur).next == NIL && next_leaf(rope, newcur) == NIL {
                let anc = nearest_content_ancestor(rope, piece);
                if anc != NIL {
                    let mut tmp: i32 = 0;
                    let host = FUN_1068_14ba(rope, anc, off, Some(&mut tmp), false);
                    if host != NIL {
                        let empty = FUN_1068_10a6(rope, env, host);
                        if empty != NIL {
                            let mut rb2 = env.alloc(RECT_ALLOC);
                            if rb2 == NIL {
                                rb2 = env.alloc(RECT_ALLOC);
                            }
                            if rb2 != NIL {
                                rope.n_mut(empty).rects = Some([RECT_UNSET; 6]);
                            }
                            let (ea, eb) = match (rope.n(host).rects, rope.n(empty).rects) {
                                (Some(x), Some(y)) => (x[0], y[0]),
                                (Some(x), None) => (x[0], RECT_UNSET),
                                _ => (RECT_UNSET, RECT_UNSET),
                            };
                            env.diag(ea, eb, 0x18, 0x1000);
                            FUN_1068_0a46(rope, env, empty, host, true); // :12466-12472
                            rope.n_mut(fresh).span = rope.n(empty).span;
                            // :12475-12510 — compose + y sets for set slots.
                            FUN_1068_1980(rope, host, &mut rect6, true);
                            if rect6[1] != RECT_UNSET {
                                y_set(rope, fresh, rect6[1]);
                            }
                            if rect6[2] != RECT_UNSET {
                                y2_set(rope, fresh, rect6[2]);
                            }
                            // :12572-12590 — absolute offset of the fresh piece.
                            let parent = rope.n(fresh).parent;
                            let abs =
                                FUN_1030_0ed2(rope, parent, FUN_1068_138a(rope, fresh) as i32) as i32;
                            let span_w = match rope.n(fresh).span {
                                NIL => 0,
                                s => rope.s(s).width40,
                            };
                            let _ = (abs, span_w); // span bookkeeping carried to the recursion
                        }
                    }
                }
            }
            // :12592-12602 — the recursive `FUN_1068_2499` re-entry. The
            // pushed argument window is the five-zeroed longs plus the
            // carried `spot`/`extent` slots (:12592-12601); the decomp's
            // register threading for the text cursor is unrecoverable, so
            // the port takes the zeroed-slot reading: a state re-entry over
            // the fresh piece (locate + reflow, no byte copy — the run's
            // bytes were consumed by the split boundary), marked
            // `decomp-ambiguous`.
            {
                let sub = InsertArgs {
                    piece: fresh,
                    len: 0,
                    text: NIL,
                    text_off: 0,
                    off: rope.n(fresh).weight1,
                    spot,
                    extent,
                };
                FUN_1068_2499(rope, env, sub);
                spot = NIL;
            }
        }
        // :12605 — goto LAB_1068_2839: the CR path JOINS the prev-step and
        // the reflow loop below (no early return in the binary).
    } else if len != 0 {
        // :12624-12631 — plain mid-piece split (runs for every non-CR
        // insert with bytes remaining, exact-end included; the exact-end
        // split yields an empty tail, matching :14080 with tail_len 0).
        let _newcur = FUN_1068_3cdd(rope, env, cur, in_off);
    }

    // ---- LAB_1068_2839 head :12634-12653 ----
    if cur != NIL {
        let prev = if rope.n(cur).prev == NIL {
            prev_leaf(rope, cur) // :12638-12646
        } else {
            rope.n(cur).prev // :12653-12656
        };
        if prev != NIL {
            remaining -= rope.n(prev).weight1; // :12657-12659
            cur = prev;
        }
    }

    // ---- Reflow loop :12655-14042 ----
    loop {
        if cur == NIL {
            // :12700-12712 — flush the carried spot list and return.
            if spot != NIL {
                env.free_span_list(spot);
            }
            return;
        }
        // :12714-12729 — next-leaf walk.
        let next = if rope.n(cur).next == NIL { next_leaf(rope, cur) } else { rope.n(cur).next };
        // :12730-12764 — span record + absolute offsets.
        let span = rope.n(cur).span;
        let parent = rope.n(cur).parent;
        let abs = FUN_1030_0ed2(rope, parent, FUN_1068_138a(rope, cur) as i32) as i32;
        let span_base: i32 = match span {
            NIL => 0,
            s => rope.s(s).width40 - abs,
        };
        // :12766-12798 — compose feeding the width budget.
        FUN_1068_1980(rope, cur, &mut rect6, true);
        let budget: i32 = extent_delta
            + if rect6[4] != RECT_UNSET { rect6[4] } else { 0 }
            + if rect6[3] != RECT_UNSET { rect6[3] } else { 0 };
        // :12770-12953 — chunked measurement into `+0x21`.
        let chunk = if rope.n(cur).weight1 < MEASURE_CHUNK {
            rope.n(cur).weight1
        } else {
            MEASURE_CHUNK
        };
        let text_blk = rope.n(cur).text;
        if text_blk != NIL {
            let state = (remaining, span_base);
            let list = env.get_spot_list(rope, cur, text_blk, 0, chunk, state);
            let w = match span {
                s if s != NIL && rope.s(s).flag_2e != 0 => 0, // :12840-12843
                _ => span_list_width(rope, list),
            };
            let w2 = rope.n(cur).weight2;
            weight2_set(rope, cur, w2 + w); // :12944-12953
            if rope.n(cur).min_width > w {
                rope.n_mut(cur).min_width = w; // :12879-12882
            }
            if list != NIL {
                spot = list;
            }
        }
        // :12878-12910 — wrap at the measured break when the piece overflows
        // the budget; the scan runs over the piece's OWN text.
        let mut wrapped = false;
        if budget > 0 && rope.n(cur).weight1 > chunk && rope.n(cur).text != NIL {
            let measured = env.find_spot(cur, spot, chunk, (0x1090, 0));
            let wrap_at = FUN_1068_232f(rope, rope.n(cur).text, rope.n(cur).weight1, measured.0);
            if wrap_at != 0 && wrap_at < rope.n(cur).weight1 {
                let _wrap = FUN_1068_3cdd(rope, env, cur, wrap_at);
                let w2 = rope.n(cur).weight2;
                weight2_set_dirty(rope, cur, w2); // :12906-12910 FUN_1068_1878
                wrapped = true;
            }
        }
        // :13161-13240 — no wrap: extend `cur` with the run bytes at its END
        // (the split above guarantees the insertion point sits at a piece
        // end; the write address is `block head + weight1`, :13193-13199).
        // Fires when the walk's start position `remaining` satisfies
        // `remaining + weight1 == off` — the piece ENDING at the insertion
        // offset (position bookkeeping per :12657-12659's subtraction; the
        // sign choreography of the binary's `-0x52` walk is
        // `decomp-ambiguous`, this is the equivalent gate).
        if !wrapped && len > 0 && remaining + rope.n(cur).weight1 == off {
            let n = chunk.min(len);
            let blk = rope.n(cur).text;
            if blk == NIL {
                let nb = text_block_alloc(rope, env, n + 1); // :13161-13171
                rope.n_mut(cur).text = nb;
            } else {
                env.text_realloc(blk, rope.n(cur).weight1 + n + 1); // :13173-13184
            }
            let blk2 = rope.n(cur).text;
            if blk2 != NIL {
                env.grow_text(rope, blk2, rope.n(cur).weight1 + n + 1);
                let w1 = rope.n(cur).weight1;
                let head = rope.t(blk2).head;
                env.far_copy((blk2, head + w1), (text, cursor), n); // :13193-13203
                for i in 0..n {
                    let b = rope.text_byte(text, cursor + i);
                    rope.set_text_byte(blk2, w1 + i, b);
                }
                rope.set_text_byte(blk2, w1 + n, 0); // :13222-13223
                weight1_set(rope, cur, w1 + n); // :13207-13220 FUN_1068_17b8
            }
            // :13209-13211 — span re-own flag latch.
            if let Some(rec) = rope.span(span) {
                if rec.owner != cur {
                    rope.s_mut(span).flag58 = 0;
                }
            }
            len -= n;
            cursor += n;
        }
        // :13196-13202, :13209-13211 — flag latches + cursor advance.
        rope.n_mut(cur).flag_3d = 0;
        remaining += rope.n(cur).weight1;
        cur = next;
    }
}

/// Sum of a spot list's `+0x40` widths (the measured-run total folded into
/// `+0x21`; the seg-1090 records are seg-1030 list nodes in the span arena).
fn span_list_width(rope: &Rope, mut list: u32) -> i32 {
    let mut total = 0;
    while list != NIL {
        total += rope.s(list).width40;
        list = rope.s(list).next;
    }
    total
}

// =====================================================================
// FUN_1068_4e4e — char index → (x, y, line-height) layout mapper
// (hh16_raw.c:14326-14501)
// =====================================================================

/// `FUN_1068_4e4e(pos_node, pos_off, x_base, y_base, limit, right)` →
/// caret x. Walks pieces from the position record
/// (`FUN_1030_0ed2` gives the absolute index, :14368-14371), composes each
/// piece's rect via `FUN_1068_1980` with the `-10000` slots skipped
/// (:14385-14394, :14445-14450), accumulates `x` through the rect slots and
/// the seg-1090 measured widths (the result record's `+0x21`,
/// :14441-14444), stepping pieces via `FUN_1068_0bf7`
/// (:14464-14466), until the `limit` budget is exhausted
/// (:14380-14382) or the walk dries up; returns `x − last measured width`
/// (:14496). The Ghidra render interleaves the position record and node
/// pointers in one register pool (`in_EDX`/`uStack_a` artifacts); the port
/// keeps the two spaces explicit — every recoverable statement and the
/// loop shape are 1:1, and the return's `iVar6` (rendered as a raw record
/// handle at :14496) is resolved to the last measured width, the reading
/// the ledger's "char-index → (x, y, line-height)" consumes
/// (`decomp-ambiguous`).
pub fn FUN_1068_4e4e(
    rope: &mut Rope,
    env: &mut dyn Env,
    pos_node: u32,
    pos_off: i32,
    mut x: i32,
    y_base: i32,
    limit: i32,
    right: i32,
) -> i32 {
    let mut rect6: [i32; 6] = [RECT_UNSET; 6];
    let mut last_width: i32 = 0;
    let _index = FUN_1030_0ed2(rope, pos_node, pos_off) as i32; // :14368-14371
    let mut piece = advance_content_leaf(rope, pos_node); // :14464-14466 seed
    loop {
        if piece == NIL {
            break;
        }
        // :14385-14394 — rect-driven seeds.
        FUN_1068_1980(rope, piece, &mut rect6, true);
        if rect6[0] != RECT_UNSET && rope.n(piece).prev == NIL && prev_leaf(rope, piece) == NIL {
            x += rect6[0]; // line-start margin slot
        }
        let y = if rect6[2] != RECT_UNSET { rect6[2] } else { 0 } + y_base; // :14402-14411
        let line_right = right - if rect6[3] != RECT_UNSET { rect6[3] } else { 0 }; // :14413-14419
        // :14420-14444 — measure the piece's run; the result's +0x21 is the
        // pixel width accumulated into x.
        let text_blk = rope.n(piece).text;
        let piece_len = rope.n(piece).weight1;
        let m = if text_blk != NIL {
            env.measure_run(rope, piece, text_blk, 0, piece_len)
        } else {
            NIL
        };
        let m_w = match rope.node(m) {
            Some(rec) => rec.weight2,
            None => 0,
        };
        last_width = m_w;
        x += m_w;
        // x-only return contract: the decomp's far return is the single int
        // `param_4 - iVar6` (:14501); the y/line_right rect reads exist to
        // feed the limit check and the seg-1090 measure args, not the
        // return.
        let _ = (y, line_right);
        // :14380-14382 — stop when the budget is exhausted.
        if limit - x < rope.n(piece).weight2 {
            break;
        }
        // :14445-14450 — end-of-line margin slot via the next-leaf probe.
        if rope.n(piece).next == NIL && next_leaf(rope, piece) == NIL && rect6[5] != RECT_UNSET {
            x += rect6[5];
        }
        // :14464-14496 — advance via 0bf7; the loop tail re-composes and
        // folds the next piece's rect slot 0 into x.
        let nxt = advance_content_leaf(rope, piece);
        if nxt != NIL {
            FUN_1068_1980(rope, nxt, &mut rect6, true);
            if rect6[0] != RECT_UNSET {
                x += rect6[0];
            }
        }
        piece = nxt;
    }
    x - last_width // :14496
}

// =====================================================================
// Wave 28 — the segment's remaining non-tree helpers
// (main16_raw.c:12173-12373). Dialog/menu shims; they read no piece-tree
// state. Far32 values below are seg:off pairs (low word = offset).
// =====================================================================

/// Far32 offset-word add (`rec + 0x16` in the renders). The deltas these
/// bodies use never carry into the segment word, so plain u32 addition on
/// the `CONCAT22(seg, off)` form is exact.
fn far_add(p: u32, d: u32) -> u32 {
    p.wrapping_add(d)
}

/// `FUN_1000_402a(0x10)` bytes — the `FUN_1068_02d3` help-header record
/// (main16_raw.c:12182).
pub const HELP_REC_ALLOC: u16 = 0x10;
/// `FUN_1000_402a(0x26)` bytes — the `FUN_1068_085a` dialog record:
/// 0x16-byte seg-1030 shell + 0x10-byte embedded string record
/// (main16_raw.c:12232).
pub const DIALOG_ALLOC: u16 = 0x26;
/// `+0x00` class tag word the `FUN_1068_085a` body writes after the
/// seg-1030 shell init (main16_raw.c:12261).
pub const DIALOG_CLASS_TAG: u16 = 0x9ca;
/// `+0x02` id word of the `FUN_1068_085a` record — far string ref
/// `11c0:102e + 0x3a` (main16_raw.c:12260).
pub const DIALOG_ID: u16 = 0x1068;
/// `+0x00` tag word the `FUN_1068_02d3` body writes — far string ref
/// `11c0:12a8 + 0x12` (`"Header: %hd %ld %ld ..."`, main16_raw.c:12192).
pub const HELP_REC_TAG: u16 = 0x12ba;
/// `+0x02` id word the `FUN_1068_02d3` body writes — far string ref
/// `11c0:102e + 0x32` (main16_raw.c:12191).
pub const HELP_REC_ID: u16 = 0x1060;
/// `+0x16` — embedded string member inside the 0x26-byte dialog record
/// (`FUN_1068_085a`; 0x26 = 0x16 shell + 0x10 string record).
pub const DIALOG_STRING_MEMBER: u32 = 0x16;
/// `FUN_1030_025c` param_5 pushed by `FUN_1068_085a` (main16_raw.c:12250).
pub const DIALOG_SHELL_P5: u16 = 0xffff;
/// `+0x04` — dgroup ref-array count dword read per iteration by
/// `FUN_1068_0e28` (main16_raw.c:12311).
pub const REFARRAY_COUNT: u32 = 0x04;
/// `+0x54` — list count dword guarding `FUN_1068_10e1`'s scan
/// (main16_raw.c:12343).
pub const LIST_COUNT_54: u32 = 0x54;
/// `+0x1e` — element id dword `FUN_1068_10e1` matches against
/// (main16_raw.c:12351).
pub const ELEM_ID_1E: u32 = 0x1e;
/// `+0x08`/`+0x0a` — the src string record's buffer far32 words read by
/// `FUN_1068_085a` for the assign (main16_raw.c:12272-12273).
pub const SRC_BUF_OFF: u32 = 0x08;
/// `+0x0a` — segment half of the src buffer far32 (see [`SRC_BUF_OFF`]).
pub const SRC_BUF_SEG: u32 = 0x0a;
/// `FUN_10e0_1a6d` error id pushed by `FUN_1068_10e1` on scan exhaustion
/// (main16_raw.c:12347).
pub const FATAL_BAD_LIST_INDEX: u16 = 0x7b6;
/// `FUN_10e0_1a6d` caller word: `s_..._11c0_11b7 + 9` = far32 `11c0:11c0`
/// (main16_raw.c:12347-12348).
pub const FATAL_CALLER_SITE: u32 = 0x11c0_11c0;

/// `FUN_1068_02d3(rec)` → far32 (main16_raw.c:12173-12197) — help-header
/// record ctor over the seg-1020 list shell. `rec` [`NIL`] ⇒
/// `FUN_1000_402a(0x10)`; alloc failure jumps the common tail (counter
/// bump, return the null far32). Otherwise: `FUN_1020_06cc(rec)` shell
/// init, then the body's own tag/id word overrides (`11c0:12ba` at +0x00,
/// `11c0:1060` at +0x02 — the decomp's near-char* render puts both in word
/// slots), then the ctor-counter bump; returns the record far32.
pub fn FUN_1068_02d3(env: &mut dyn Env, rec: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        // :12181-12187 — alloc; `(off | seg) == 0` → failure tail.
        rec = env.far_alloc(HELP_REC_ALLOC);
        if rec == NIL {
            env.ctor_count_bump(); // LAB_1068_031b
            return rec;
        }
    }
    // :12189 — FUN_1020_06cc(rec, seg-of-rec); the second word is the
    // far-call segment artifact (the callee declares one far32 param).
    env.list_record_init(rec);
    // :12190-12192 — the body's tag/id overrides.
    env.store_word(far_add(rec, 2), HELP_REC_ID);
    env.store_word(rec, HELP_REC_TAG);
    // :12194-12195 — `*(long *)0x10 += 1` ctor tail.
    env.ctor_count_bump();
    rec
}

/// `FUN_1068_085a(rec, param_2, src)` → far32 (main16_raw.c:12200-12283) —
/// dialog record ctor: optional `FUN_1000_402a(0x26)` alloc, seg-1030
/// shell init `(param_2, 1, 1, 0xffff)`, class/id overrides (`0x9ca` /
/// `11c0:1068`), then the embedded string member at `rec+0x16`: a
/// `FUN_1108_0e42` ctor followed by a `FUN_1108_10a6` assign of the src
/// string record's buffer (`*(u16*)(src+8)`/`*(u16*)(src+10)`). Alloc
/// failure jumps the common tail (counter bump, null return).
///
/// `decomp-ambiguous`: both call sites render as mangled push windows
/// ("Stack frame is not setup normally"). The window words resolve as
/// follows — the leading `0x1000` word of the `FUN_1030_025c` window is the
/// far-return segment slot and the remaining six words are exactly that
/// callee's (far32, u16 ×4) params; in the `FUN_1108_0e42` window the
/// surviving param words are the long `0` (empty-string arm), the target
/// pointer `rec+0x16` is threaded through registers (the dword
/// `off + 0x16` stores), and the `11c0:1030` string words land in the
/// clobbered target slot — the sizing (0x26 = 0x16 + 0x10) and the callee
/// semantics (its param_1 receives class-tag writes) force the `rec+0x16`
/// reading. `FUN_1068_085a`'s AX return is the offset word; the port
/// returns the full far32 handle (DX carries the segment).
pub fn FUN_1068_085a(env: &mut dyn Env, rec: u32, param_2: u16, src: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        // :12229-12241 — FUN_1000_402a(0x26); failure → LAB_1068_08e6.
        rec = env.far_alloc(DIALOG_ALLOC);
        if rec == NIL {
            env.ctor_count_bump();
            return rec;
        }
    }
    // :12244-12258 — FUN_1030_025c(rec, param_2, 1, 1, 0xffff).
    env.ctrl_record_init(rec, param_2, 1, 1, DIALOG_SHELL_P5);
    // :12259-12261 — class tag / id overrides.
    env.store_word(far_add(rec, 2), DIALOG_ID);
    env.store_word(rec, DIALOG_CLASS_TAG);
    // :12262-12280 — embedded string member at rec+0x16: ctor (empty-text
    // arm — the window's surviving long param is 0) then assign of the
    // src record's buffer far32.
    let member = far_add(rec, DIALOG_STRING_MEMBER);
    env.string_ctor(member, NIL);
    let src_buf = ((env.load_word(far_add(src, SRC_BUF_SEG)) as u32) << 16)
        | env.load_word(far_add(src, SRC_BUF_OFF)) as u32;
    env.string_assign(member, src_buf);
    // :12284-12285 — ctor-counter tail; return the record (AX:DX far32).
    env.ctor_count_bump();
    rec
}

/// `FUN_1068_0dfc(id)` (main16_raw.c:12285-12297) — menu command dispatch
/// on the dgroup menu pair: `FUN_10b8_07a5(DAT_11c0_4f44, DAT_11c0_4f46,
/// id, 0, 0)`. The DAT_ globals are the menu far32 (offset, segment), read
/// by the body and passed as parameters here. Caller :33245 renders the
/// arg-carrying form (`FUN_1068_0dfc(iVar3)`); caller :10935's zero-arg
/// render is register-garbled.
pub fn FUN_1068_0dfc(env: &mut dyn Env, menu_off: u16, menu_seg: u16, id: u16) {
    env.menu_command(menu_off, menu_seg, id, 0, 0);
}

/// `FUN_1068_0e28(list, menu)` → i32 (main16_raw.c:12300-12325) — sum of
/// `FUN_10b8_0727(menu, 0, item)` over every far32 element of the dgroup
/// ref array `list` (`DAT_11c0_5068`; count re-read from `list+0x04` on
/// each loop test, exactly as the render guards the loop). Elements come
/// from `FUN_10b8_0ec1` and are split back into (offset, segment) words
/// for the per-item call; the `u16` results zero-extend into the i32 sum.
pub fn FUN_1068_0e28(env: &mut dyn Env, list: u32, menu_off: u16, menu_seg: u16) -> i32 {
    let mut total = 0i32;
    let mut i = 0i32;
    // :12309-12320 — while ((u64)(i64)i < *(u64*)(list + 4)).
    while (i as i64) < env.load_dword(far_add(list, REFARRAY_COUNT)) as i64 {
        let elem = env.ref_array_get(list, i as u32);
        total += env.menu_item_measure(
            menu_off,
            menu_seg,
            0,
            (elem & 0xffff) as u16,
            (elem >> 16) as u16,
        ) as i32;
        i += 1;
    }
    total
}

/// `FUN_1068_10e1(list, id)` → far32 (main16_raw.c:12327-12357) — find the
/// element of ref array `list` whose `+0x1e` id dword equals `id`, scanning
/// under the `list+0x54` count. Exhausted ⇒ `FUN_10e0_1a6d(0x7b6,
/// 11c0:11c0)` and return the null far32. Caller :11350 passes the list as
/// two words (`+0x41` offset, `+0x43` segment) that merge into `list`; the
/// render's param_2 is that segment half. The decomp re-renders
/// `FUN_10b8_0ec1` after the break (:12353-12355) — register-tail artifact;
/// the matched element is what returns.
pub fn FUN_1068_10e1(env: &mut dyn Env, list: u32, id: u16) -> u32 {
    let mut i = 0u32;
    let mut elem;
    loop {
        // :12342-12345 — count guard (u32 compare).
        if env.load_dword(far_add(list, LIST_COUNT_54)) <= i {
            // :12346-12349 — fatal report, null return.
            env.fatal_report(FATAL_BAD_LIST_INDEX, FATAL_CALLER_SITE);
            return NIL;
        }
        elem = env.ref_array_get(list, i);
        // :12350-12352 — match *(i32*)(elem + 0x1e) == id.
        if env.load_dword(far_add(elem, ELEM_ID_1E)) as i32 == id as i32 {
            break;
        }
        i = i.wrapping_add(1);
    }
    elem
}

/// `FUN_1068_19f3(list_off, list_seg, key1, key2)` → i32
/// (main16_raw.c:12359-12373) — one-word thunk into the seg-1020 ref-array
/// key lookup `FUN_1020_0b5b(far32{list_off, list_seg}, key1, key2)`
/// (callee main16_raw.c:8235-8262, linear scan, −1 on miss). Callers
/// :20554/:20702 render two-arg forms of the same four-word push.
pub fn FUN_1068_19f3(env: &mut dyn Env, list_off: u16, list_seg: u16, key1: u16, key2: u16) -> i32 {
    env.find_key_pair(list_off, list_seg, key1 as i32, key2 as i32)
}

// =====================================================================
// Tests — hand-computed fixtures derived from the decomp logic.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Recording env: hook calls land in `calls`, disposes/copies/list
    /// frees are logged, spot/measure records are created in the shared
    /// arenas (width = 10 per measured byte). The wave-28 hooks add a
    /// sparse far-memory model (`mem`, keyed by far32 address; dwords are
    /// lo/hi word pairs) plus queued per-item measure results.
    struct FakeEnv {
        fail_alloc: bool,
        calls: Vec<&'static str>,
        disposed: Vec<(u32, i32)>,
        copies: Vec<((u32, i32), (u32, i32), i32)>,
        freed_lists: Vec<u32>,
        fail_far_alloc: bool,
        far_next: u32,
        mem: BTreeMap<u32, u16>,
        item_measures: Vec<u16>,
        find_key_result: i32,
        far_calls: Vec<String>,
    }

    impl FakeEnv {
        fn new() -> FakeEnv {
            FakeEnv {
                fail_alloc: false,
                calls: Vec::new(),
                disposed: Vec::new(),
                copies: Vec::new(),
                freed_lists: Vec::new(),
                fail_far_alloc: false,
                far_next: 0x3000,
                mem: BTreeMap::new(),
                item_measures: Vec::new(),
                find_key_result: -1,
                far_calls: Vec::new(),
            }
        }
        /// Store a far32 value as lo/hi word pairs (fixture helper).
        fn put_far32(&mut self, at: u32, v: u32) {
            self.mem.insert(at, (v & 0xffff) as u16);
            self.mem.insert(at.wrapping_add(2), (v >> 16) as u16);
        }
    }

    impl Env for FakeEnv {
        fn alloc(&mut self, _bytes: i32) -> u32 {
            if self.fail_alloc {
                return NIL;
            }
            self.calls.push("alloc");
            0x1000
        }
        fn text_alloc(&mut self, _bytes: i32) -> u32 {
            if self.fail_alloc {
                return NIL;
            }
            self.calls.push("text_alloc");
            0x2000
        }
        fn text_realloc(&mut self, _block: u32, _bytes: i32) -> u32 {
            self.calls.push("text_realloc");
            0x2100
        }
        fn far_copy(&mut self, dst: (u32, i32), src: (u32, i32), len: i32) {
            self.calls.push("far_copy");
            self.copies.push((dst, src, len));
        }
        fn dispose(&mut self, handle: u32, kind: i32) {
            self.disposed.push((handle, kind));
        }
        fn free_span_list(&mut self, head: u32) {
            self.freed_lists.push(head);
        }
        fn get_spot_list(
            &mut self,
            rope: &mut Rope,
            piece: u32,
            _text: u32,
            _start: i32,
            len: i32,
            _state: (i32, i32),
        ) -> u32 {
            self.calls.push("get_spot_list");
            let rec = SpanRec { width40: len * 10, owner: piece, ..SpanRec::default() };
            rope.span_alloc(rec)
        }
        fn measure_run(
            &mut self,
            rope: &mut Rope,
            _piece: u32,
            _text: u32,
            _start: i32,
            len: i32,
        ) -> u32 {
            self.calls.push("measure_run");
            // The measure record's +0x21 (Node::weight2) is the pixel width.
            let rec = Node { weight2: len * 10, ..Node::default() };
            rope.nodes.push(Some(rec));
            rope.nodes.len() as u32
        }
        fn grow_text(&mut self, rope: &mut Rope, block: u32, bytes: i32) -> u32 {
            let t = rope.t_mut(block);
            t.bytes.resize(bytes.max(0) as usize, 0);
            block
        }
        fn far_alloc(&mut self, bytes: u16) -> u32 {
            self.far_calls.push(format!("far_alloc {:#x}", bytes));
            if self.fail_far_alloc {
                return NIL;
            }
            let h = self.far_next;
            self.far_next += 0x10;
            h
        }
        fn list_record_init(&mut self, rec: u32) {
            self.far_calls.push(format!("list_record_init {:#x}", rec));
        }
        fn ctrl_record_init(&mut self, rec: u32, p2: u16, p3: u16, p4: u16, p5: u16) {
            self.far_calls.push(format!(
                "ctrl_record_init {:#x} {:#x} {:#x} {:#x} {:#x}",
                rec, p2, p3, p4, p5
            ));
        }
        fn string_ctor(&mut self, rec: u32, text: u32) {
            self.far_calls.push(format!("string_ctor {:#x} {:#x}", rec, text));
        }
        fn string_assign(&mut self, rec: u32, text: u32) {
            self.far_calls.push(format!("string_assign {:#x} {:#x}", rec, text));
        }
        fn menu_command(&mut self, menu_off: u16, menu_seg: u16, id: u16, p4: u16, flag: u8) {
            self.far_calls.push(format!(
                "menu_command {:#x}:{:#x} id={:#x} p4={:#x} flag={:#x}",
                menu_off, menu_seg, id, p4, flag
            ));
        }
        fn menu_item_measure(
            &mut self,
            menu_off: u16,
            menu_seg: u16,
            zero: u16,
            item_off: u16,
            item_seg: u16,
        ) -> u16 {
            self.far_calls.push(format!(
                "menu_item_measure {:#x}:{:#x} z={:#x} item {:#x}:{:#x}",
                menu_off, menu_seg, zero, item_off, item_seg
            ));
            self.item_measures.remove(0)
        }
        fn ref_array_get(&mut self, arr: u32, index: u32) -> u32 {
            // FUN_10b8_0ec1 model: base far32 at arr+8, elements at
            // base + index*4.
            let base = self.load_dword(arr.wrapping_add(8));
            let at = base.wrapping_add(index.wrapping_mul(4));
            let lo = self.load_word(at) as u32;
            let hi = self.load_word(at.wrapping_add(2)) as u32;
            self.far_calls.push(format!("ref_array_get {:#x}[{}] = {:#x}", arr, index, (hi << 16) | lo));
            (hi << 16) | lo
        }
        fn find_key_pair(&mut self, list_off: u16, list_seg: u16, key1: i32, key2: i32) -> i32 {
            self.far_calls.push(format!(
                "find_key_pair {:#x}:{:#x} ({:#x},{:#x})",
                list_off, list_seg, key1, key2
            ));
            self.find_key_result
        }
        fn load_word(&mut self, at: u32) -> u16 {
            *self.mem.get(&at).unwrap_or(&0)
        }
        fn load_dword(&mut self, at: u32) -> u32 {
            let lo = *self.mem.get(&at).unwrap_or(&0) as u32;
            let hi = *self.mem.get(&at.wrapping_add(2)).unwrap_or(&0) as u32;
            (hi << 16) | lo
        }
        fn store_word(&mut self, at: u32, v: u16) {
            self.far_calls.push(format!("store_word {:#x} = {:#x}", at, v));
            self.mem.insert(at, v);
        }
        fn fatal_report(&mut self, err: u16, caller: u32) {
            self.far_calls.push(format!("fatal_report {:#x} {:#x}", err, caller));
        }
        fn ctor_count_bump(&mut self) {
            self.far_calls.push("ctor_count_bump".to_string());
        }
    }

    /// Push a node with the given weights/flags (manual tree construction —
    /// the ctor'd zero state plus explicit fields).
    fn mk(rope: &mut Rope, synthetic: bool, weight1: i32, weight2: i32) -> u32 {
        rope.nodes.push(Some(Node { synthetic, weight1, weight2, ..Node::default() }));
        rope.nodes.len() as u32
    }

    /// Link `kids` under `parent` as the child list, folding the weights and
    /// count (the invariant the insert helpers maintain).
    fn link_children(rope: &mut Rope, parent: u32, kids: &[u32]) {
        rope.n_mut(parent).first_child = kids[0];
        rope.n_mut(parent).child_count = kids.len() as i32;
        let mut prev = NIL;
        for (i, k) in kids.iter().enumerate() {
            let k = *k;
            rope.n_mut(k).parent = parent;
            rope.n_mut(k).prev = prev;
            if i + 1 < kids.len() {
                rope.n_mut(k).next = kids[i + 1];
            }
            prev = k;
        }
        rope.n_mut(parent).weight1 = kids.iter().map(|k| rope.n(*k).weight1).sum();
        rope.n_mut(parent).weight2 = kids.iter().map(|k| rope.n(*k).weight2).sum();
    }

    #[test]
    fn ctor_zeroes_every_declared_field() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let n = node_ctor(&mut rope, &mut env);
        assert_ne!(n, NIL);
        let node = rope.n(n);
        assert_eq!(node.parent, NIL);
        assert_eq!(node.prev, NIL);
        assert_eq!(node.next, NIL);
        assert_eq!(node.first_child, NIL);
        assert!(!node.synthetic);
        assert_eq!(node.child_count, 0);
        assert_eq!(node.weight1, 0);
        assert_eq!(node.weight2, 0);
        assert_eq!(node.y, 0);
        assert_eq!(node.y2, 0);
        assert_eq!(node.span, NIL);
        assert_eq!(node.rects, None);
        assert_eq!(node.flag_3d, 0);
        assert_eq!(node.min_width, 0);
        assert!(!node.dirty);
        assert_eq!(node.text, NIL);
        assert_eq!(env.calls, vec!["alloc"]); // FUN_1000_415e(0x47)
    }

    #[test]
    fn weight1_delta_propagates_up_the_parent_chain_17b8() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 0, 0);
        let mid = mk(&mut rope, true, 0, 0);
        let leaf = mk(&mut rope, false, 4, 0);
        link_children(&mut rope, mid, &[leaf]);
        link_children(&mut rope, root, &[mid]);
        rope.n_mut(mid).weight1 = 10; // explicit tree state (link_children folded 4)
        rope.n_mut(root).weight1 = 100;
        weight1_set(&mut rope, leaf, 9);
        assert_eq!(rope.n(leaf).weight1, 9);
        assert_eq!(rope.n(mid).weight1, 15); // 10 + 5
        assert_eq!(rope.n(root).weight1, 105); // 100 + 5
        // Zero-delta early-out (hh16_raw.c:11963-11966).
        weight1_set(&mut rope, leaf, 9);
        assert_eq!(rope.n(root).weight1, 105);
    }

    #[test]
    fn weight2_set_dirty_latches_only_the_target_1878() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 0, 0);
        let a = mk(&mut rope, false, 0, 10);
        let b = mk(&mut rope, false, 0, 20);
        link_children(&mut rope, root, &[a, b]);
        rope.n_mut(root).weight2 = 50; // explicit tree state
        weight2_set_dirty(&mut rope, a, 12);
        assert!(rope.n(a).dirty);
        assert!(!rope.n(b).dirty);
        assert_eq!(rope.n(a).weight2, 12);
        assert_eq!(rope.n(root).weight2, 52);
    }

    #[test]
    fn y_set_moves_the_height_accumulator_with_y_18e0() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 0, 0);
        let n = mk(&mut rope, false, 0, 50);
        link_children(&mut rope, root, &[n]);
        rope.n_mut(n).y = 10;
        y_set(&mut rope, n, 13);
        assert_eq!(rope.n(n).y, 13);
        assert_eq!(rope.n(n).weight2, 53); // 50 + (13 - 10)
        assert_eq!(rope.n(root).weight2, 53);
    }

    #[test]
    fn split_content_0290_two_new_synthetic_children_and_left_sever() {
        let mut rope = Rope::new();
        let p = mk(&mut rope, false, 99, 0); // a left sibling of n
        let n = mk(&mut rope, false, 10, 100);
        let c1 = mk(&mut rope, false, 1, 10);
        let c2 = mk(&mut rope, false, 2, 20);
        let c3 = mk(&mut rope, false, 3, 30);
        let c4 = mk(&mut rope, false, 4, 40);
        link_children(&mut rope, n, &[c1, c2, c3, c4]);
        rope.n_mut(p).next = n;
        rope.n_mut(n).prev = p;
        let mut env = FakeEnv::new();
        FUN_1068_0290(&mut rope, &mut env, n);
        // n keeps two synthetic children; :10946-10998.
        assert_eq!(rope.n(n).child_count, 2);
        let a = rope.n(n).first_child;
        let b = rope.n(a).next;
        assert_ne!(a, NIL);
        assert_ne!(b, NIL);
        assert!(rope.n(a).synthetic && rope.n(b).synthetic);
        assert_eq!(rope.n(a).parent, n);
        assert_eq!(rope.n(b).parent, n);
        assert_eq!(rope.n(a).prev, NIL);
        assert_eq!(rope.n(b).prev, a);
        assert_eq!(rope.n(a).child_count, 2);
        assert_eq!(rope.n(b).child_count, 2);
        assert_eq!(rope.n(a).weight1, 3); // c1 + c2
        assert_eq!(rope.n(a).weight2, 30);
        assert_eq!(rope.n(b).weight1, 7); // c3 + c4
        assert_eq!(rope.n(b).weight2, 70);
        assert_eq!(rope.n(n).weight1, 10); // NOT rewritten in this branch
        assert_eq!(rope.n(n).weight2, 100);
        assert_eq!(rope.n(c1).parent, a);
        assert_eq!(rope.n(c2).parent, a);
        assert_eq!(rope.n(c3).parent, b);
        assert_eq!(rope.n(c4).parent, b);
        // The left-link sever (:10989-10993).
        assert_eq!(rope.n(p).next, NIL);
        assert_eq!(rope.n(n).prev, NIL);
    }

    #[test]
    fn split_synthetic_0290_sheds_tail_to_a_new_sibling() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 15, 0);
        let n = mk(&mut rope, true, 15, 0);
        let kids: Vec<u32> = (1..=5).map(|w| mk(&mut rope, false, w, 0)).collect();
        link_children(&mut rope, n, &kids);
        link_children(&mut rope, root, &[n]);
        let mut env = FakeEnv::new();
        FUN_1068_0290(&mut rope, &mut env, n);
        assert_eq!(rope.n(n).child_count, 2);
        assert_eq!(rope.n(n).weight1, 3); // 1 + 2, propagated via 17b8
        // Child-list sever (:11018-11024): n's retained list ends at
        // child 1; the moved tail's head has no back-link.
        assert_eq!(rope.n(kids[1]).next, NIL);
        assert_eq!(rope.n(kids[2]).prev, NIL);
        let a = rope.n(n).next;
        assert_ne!(a, NIL);
        assert_eq!(rope.n(a).prev, n);
        assert_eq!(rope.n(a).parent, root); // 0f9a
        assert_eq!(rope.n(a).child_count, 3);
        assert_eq!(rope.n(a).weight1, 12); // 3 + 4 + 5
        assert_eq!(rope.n(a).first_child, kids[2]);
        assert_eq!(rope.n(kids[4]).parent, a);
        assert_eq!(rope.n(root).child_count, 2);
        assert_eq!(rope.n(root).weight1, 15); // net zero above n
    }

    #[test]
    fn insert_after_0ea7_splits_the_overflowed_parent() {
        let mut rope = Rope::new();
        // FUN_1068_0ea7(node) bumps NODE'S PARENT's count and splits it on
        // overflow (:11501-11512) — so the grandparent must be at 3.
        let grand = mk(&mut rope, false, 3, 0);
        let k1 = mk(&mut rope, false, 1, 0);
        let k2 = mk(&mut rope, false, 1, 0);
        let p = mk(&mut rope, false, 1, 0);
        link_children(&mut rope, grand, &[k1, k2, p]);
        let mut env = FakeEnv::new();
        let r = FUN_1068_0ea7(&mut rope, &mut env, p);
        assert_ne!(r, NIL);
        assert_eq!(rope.n(r).prev, p);
        assert_eq!(rope.n(p).next, r);
        // grand hit count 4 → content split (:10946-10998).
        assert_eq!(rope.n(grand).child_count, 2);
        let a = rope.n(grand).first_child;
        let b = rope.n(a).next;
        assert!(rope.n(a).synthetic && rope.n(b).synthetic);
        assert_eq!(rope.n(a).child_count, 2);
        assert_eq!(rope.n(a).weight1, 2); // k1 + k2
        assert_eq!(rope.n(b).first_child, p);
        assert_eq!(rope.n(p).parent, b);
        assert_eq!(rope.n(r).parent, b);
        assert_eq!(rope.n(grand).weight1, 3); // unchanged (still the children's sum)
    }

    #[test]
    fn insert_first_10a6_no_fold_and_1180_folds_weights() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 3, 0);
        let k1 = mk(&mut rope, false, 1, 0);
        let k2 = mk(&mut rope, false, 2, 0);
        link_children(&mut rope, root, &[k1, k2]);
        let mut env = FakeEnv::new();
        let n1 = FUN_1068_10a6(&mut rope, &mut env, root);
        assert_eq!(rope.n(root).first_child, n1);
        assert_eq!(rope.n(n1).next, k1);
        assert_eq!(rope.n(k1).prev, n1);
        assert_eq!(rope.n(root).child_count, 3);
        assert_eq!(rope.n(root).weight1, 3); // fresh node weighs 0 — no fold
        // FUN_1068_1180 with a weighted node → fold + overflow split.
        let m = mk(&mut rope, false, 7, 0);
        insert_first(&mut rope, &mut env, root, m);
        assert_eq!(rope.n(root).child_count, 2); // split 4 → 2
        let a = rope.n(root).first_child;
        assert!(rope.n(a).synthetic);
        // Split children 0..1 = [m(7), n1(0)] → a.
        assert_eq!(rope.n(a).first_child, m);
        assert_eq!(rope.n(a).weight1, 7);
    }

    #[test]
    fn detach_123d_collapses_a_solo_synthetic_parent_via_0623() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 12, 0);
        let s = mk(&mut rope, true, 12, 0);
        let a = mk(&mut rope, false, 3, 0);
        let b = mk(&mut rope, false, 4, 0);
        let c = mk(&mut rope, false, 5, 0);
        link_children(&mut rope, s, &[a, b, c]);
        link_children(&mut rope, root, &[s]);
        let mut env = FakeEnv::new();
        detach(&mut rope, &mut env, b);
        // Ancestor weight walk (:11677-11686) — visible on the surviving root.
        assert_eq!(rope.n(root).weight1, 8); // 12 - 4
        // Sibling relink.
        assert_eq!(rope.n(a).next, c);
        assert_eq!(rope.n(c).prev, a);
        // Underflow: s (synthetic, count 2 < 3) → 0623 → collapse under root.
        assert!(rope.node(s).is_none()); // disposed
        assert_eq!(env.disposed, vec![(s, 3)]);
        assert_eq!(rope.n(root).child_count, 2);
        assert_eq!(rope.n(root).first_child, a);
        assert_eq!(rope.n(a).parent, root);
        assert_eq!(rope.n(c).parent, root);
    }

    #[test]
    fn merge_with_next_07de_folds_weights_counts_and_children() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 10, 0);
        let s1 = mk(&mut rope, true, 3, 0);
        let s2 = mk(&mut rope, true, 7, 0);
        let c1 = mk(&mut rope, false, 1, 0);
        let c2 = mk(&mut rope, false, 2, 0);
        let c3 = mk(&mut rope, false, 3, 0);
        let c4 = mk(&mut rope, false, 4, 0);
        link_children(&mut rope, s1, &[c1, c2]);
        link_children(&mut rope, s2, &[c3, c4]);
        link_children(&mut rope, root, &[s1, s2]);
        let mut env = FakeEnv::new();
        assert!(FUN_1068_07de(&mut rope, &mut env, s1));
        assert_eq!(rope.n(s1).child_count, 4);
        assert_eq!(rope.n(s1).weight1, 10);
        assert_eq!(rope.n(c2).next, c3);
        assert_eq!(rope.n(c3).prev, c2);
        assert_eq!(rope.n(c3).parent, s1);
        assert_eq!(rope.n(c4).parent, s1);
        assert!(rope.node(s2).is_none());
        assert_eq!(rope.n(root).child_count, 1);
        // Refusal: counts 3 + 3 = 6 ≥ 5 with matching flags.
        let r2 = mk(&mut rope, false, 0, 0);
        let t1 = mk(&mut rope, true, 0, 0);
        let t2 = mk(&mut rope, true, 0, 0);
        let k: Vec<u32> = (0..3).map(|_| mk(&mut rope, false, 1, 0)).collect();
        let k2: Vec<u32> = (0..3).map(|_| mk(&mut rope, false, 1, 0)).collect();
        link_children(&mut rope, t1, &k);
        link_children(&mut rope, t2, &k2);
        link_children(&mut rope, r2, &[t1, t2]);
        assert!(!FUN_1068_07de(&mut rope, &mut env, t1));
        assert!(rope.node(t2).is_some());
    }

    #[test]
    fn node_offset_138a_prefix_sum_and_16bit_wrap() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 9, 0);
        let m = mk(&mut rope, false, 2, 0);
        let n = mk(&mut rope, true, 7, 0);
        let p = mk(&mut rope, false, 3, 0);
        let q = mk(&mut rope, false, 4, 0);
        link_children(&mut rope, n, &[p, q]);
        link_children(&mut rope, root, &[m, n]);
        assert_eq!(FUN_1068_138a(&rope, m), 0);
        assert_eq!(FUN_1068_138a(&rope, n), 2);
        assert_eq!(FUN_1068_138a(&rope, q), 5); // 2 (n's prefix) + 3 (p)
        // 16-bit AX truncation: prefix 40000 + 30000 = 70000 → 70000 & 0xffff.
        let root2 = mk(&mut rope, false, 0, 0);
        let x = mk(&mut rope, false, 40000, 0);
        let y = mk(&mut rope, false, 30000, 0);
        let z = mk(&mut rope, false, 1, 0);
        link_children(&mut rope, root2, &[x, y, z]);
        assert_eq!(FUN_1068_138a(&rope, y), 40000); // no wrap yet
        assert_eq!(FUN_1068_138a(&rope, z), 4464);
    }

    #[test]
    fn spot_offset_1030_0ed2() {
        let mut rope = Rope::new();
        assert_eq!(FUN_1030_0ed2(&rope, NIL, 100), 0); // :8592-8594
        let root = mk(&mut rope, false, 9, 0);
        let m = mk(&mut rope, false, 2, 0);
        let n = mk(&mut rope, true, 7, 0);
        let p = mk(&mut rope, false, 3, 0);
        let q = mk(&mut rope, false, 4, 0);
        link_children(&mut rope, n, &[p, q]);
        link_children(&mut rope, root, &[m, n]);
        assert_eq!(FUN_1030_0ed2(&rope, q, 0), 5);
        assert_eq!(FUN_1030_0ed2(&rope, n, 10), 12);
    }

    #[test]
    fn locate_byte_14ba_boundaries_and_exact_flag() {
        let mut rope = Rope::new();
        let root = mk(&mut rope, false, 10, 0);
        let c1 = mk(&mut rope, false, 5, 0);
        let c2 = mk(&mut rope, false, 3, 0);
        let c3 = mk(&mut rope, false, 2, 0);
        link_children(&mut rope, root, &[c1, c2, c3]);
        let mut io;
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 0, Some(&mut io), false), c1);
        assert_eq!(io, 0);
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 4, Some(&mut io), false), c1);
        assert_eq!(io, 4);
        // Exact boundary, exact==false → the NEXT child at 0 (:11820-11845).
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 5, Some(&mut io), false), c2);
        assert_eq!(io, 0);
        io = 999;
        // exact==true keeps the boundary INSIDE the current child (the walk
        // exits at c1 with acc 0; no next-child resolution).
        assert_eq!(FUN_1068_14ba(&rope, root, 5, Some(&mut io), true), c1);
        assert_eq!(io, 5);
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 7, Some(&mut io), false), c2);
        assert_eq!(io, 2);
        // Boundary at 8 → c3 @0.
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 8, Some(&mut io), false), c3);
        assert_eq!(io, 0);
        // off == total: no next leaf → NIL (!exact) / last leaf @2 (exact).
        assert_eq!(FUN_1068_14ba(&rope, root, 10, Some(&mut io), false), NIL);
        io = 999;
        assert_eq!(FUN_1068_14ba(&rope, root, 10, Some(&mut io), true), c3);
        assert_eq!(io, 2);
        // Beyond the subtree.
        assert_eq!(FUN_1068_14ba(&rope, root, 11, Some(&mut io), false), NIL);
    }

    #[test]
    fn compose_rect_1980_ancestor_hop_skips_synthetic_layers() {
        let mut rope = Rope::new();
        let a = mk(&mut rope, false, 0, 0);
        rope.n_mut(a).rects = Some([1, 2, 3, 4, 5, 6]);
        let s = mk(&mut rope, true, 0, 0);
        rope.n_mut(s).rects = Some([RECT_UNSET, 20, RECT_UNSET, RECT_UNSET, RECT_UNSET, RECT_UNSET]);
        let l = mk(&mut rope, false, 0, 0);
        link_children(&mut rope, a, &[s]); // a not really content-shaped; parent chain is what matters
        rope.n_mut(s).parent = a;
        rope.n_mut(l).parent = s;
        let mut out = [RECT_UNSET; 6];
        FUN_1068_1980(&rope, l, &mut out, true);
        // 0bad(l) = a (s is synthetic, skipped) → a's overrides, s's never apply.
        assert_eq!(out, [1, 2, 3, 4, 5, 6]);
        // Own overrides merge slot-wise over the inherited rect.
        let l2 = mk(&mut rope, false, 0, 0);
        rope.n_mut(l2).parent = s;
        rope.n_mut(l2).rects = Some([RECT_UNSET, RECT_UNSET, 33, RECT_UNSET, RECT_UNSET, RECT_UNSET]);
        FUN_1068_1980(&rope, l2, &mut out, true);
        assert_eq!(out, [1, 2, 33, 4, 5, 6]);
        // inherit=false → the root path (DEFAULT_RECT) + own overrides.
        let mut out2 = [RECT_UNSET; 6];
        FUN_1068_1980(&rope, l2, &mut out2, false);
        assert_eq!(out2, [RECT_UNSET, RECT_UNSET, 33, RECT_UNSET, RECT_UNSET, RECT_UNSET]);
    }

    #[test]
    fn wrap_scan_232f_forward_skip_and_backward_break() {
        let mut rope = Rope::new();
        let t1 = rope.text_alloc(16);
        for (i, b) in b"ab   cd".iter().enumerate() {
            rope.set_text_byte(t1, i as i32, *b);
        }
        // text[3] == ' ' → forward skip to the non-ws byte (hh16_raw.c:12160-12168).
        assert_eq!(FUN_1068_232f(&rope, t1, 7, 4), 5);
        let t2 = rope.text_alloc(16);
        for (i, b) in b"one\xFAtwo".iter().enumerate() {
            rope.set_text_byte(t2, i as i32, *b);
        }
        // Backward walk stops at the 0xFA spot byte (:12171-12186).
        assert_eq!(FUN_1068_232f(&rope, t2, 7, 6), 4);
        // pos AT the 0xFA byte: the pre-check short-circuits the backward scan.
        assert_eq!(FUN_1068_232f(&rope, t2, 7, 3), 3);
        let t3 = rope.text_alloc(16);
        for (i, b) in b"one two".iter().enumerate() {
            rope.set_text_byte(t3, i as i32, *b);
        }
        // Backward to position 0.
        assert_eq!(FUN_1068_232f(&rope, t3, 7, 3), 0);
    }

    #[test]
    fn split_piece_3cdd_moves_tail_bytes_and_resplits_weight1() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let root = mk(&mut rope, false, 10, 0);
        let p = mk(&mut rope, false, 10, 0);
        rope.n_mut(p).rects = Some([RECT_UNSET; 6]);
        let blk = rope.text_alloc(11);
        for (i, b) in b"0123456789".iter().enumerate() {
            rope.set_text_byte(blk, i as i32, *b);
        }
        rope.n_mut(p).text = blk;
        link_children(&mut rope, root, &[p]);
        let newp = FUN_1068_3cdd(&mut rope, &mut env, p, 4);
        assert_ne!(newp, NIL);
        assert_eq!(rope.n(p).next, newp);
        assert_eq!(rope.n(newp).prev, p);
        assert_eq!(rope.n(newp).parent, root);
        assert_eq!(rope.n(p).weight1, 4); // :14126-14128
        assert_eq!(rope.n(newp).weight1, 6); // :14116-14124
        assert_eq!(rope.n(root).weight1, 10); // net zero at the parent
        assert_eq!(rope.text_bytes(rope.n(newp).text, 7), b"456789\0");
        assert_eq!(rope.text_bytes(rope.n(p).text, 4), b"0123");
        // Per-line rect alloc for the new piece (:14130-14176).
        assert_eq!(rope.n(newp).rects, Some([RECT_UNSET; 6]));
        assert!(env.calls.contains(&"alloc"));
        assert!(env.calls.contains(&"text_alloc"));
        // far_copy recorded the tail move.
        assert!(env.copies.iter().any(|(dst, src, len)| *len == 6
            && dst.0 == rope.n(newp).text
            && src.0 == rope.n(p).text));
    }

    #[test]
    fn insert_line_2499_midpiece_no_cr_extends_at_the_split_point() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let root = mk(&mut rope, false, 4, 0);
        let h = mk(&mut rope, false, 4, 0);
        let blk = rope.text_alloc(8);
        for (i, b) in b"abcd".iter().enumerate() {
            rope.set_text_byte(blk, i as i32, *b);
        }
        rope.n_mut(h).text = blk;
        link_children(&mut rope, root, &[h]);
        // Insert "XY" at offset 2.
        let run = rope.text_alloc(8);
        for (i, b) in b"XY".iter().enumerate() {
            rope.set_text_byte(run, i as i32, *b);
        }
        FUN_1068_2499(
            &mut rope,
            &mut env,
            InsertArgs { piece: root, len: 2, text: run, text_off: 0, off: 2, spot: NIL, extent: (0, 100) },
        );
        // The split produced head "ab" + tail "cd" (:12624-12631 → 3cdd).
        assert_eq!(rope.n(root).child_count, 2);
        let h2 = rope.n(h).next;
        assert_ne!(h2, NIL);
        assert_eq!(rope.text_bytes(rope.n(h).text, 5), b"abXY\0"); // extension :13161-13240
        assert_eq!(rope.text_bytes(rope.n(h2).text, 3), b"cd\0");
        assert_eq!(rope.n(h).weight1, 4);
        assert_eq!(rope.n(h2).weight1, 2);
        assert_eq!(rope.n(root).weight1, 6);
        // Reflow measured the head's pre-extension chunk into weight2.
        assert_eq!(rope.n(h).weight2, 20);
        // free_span_list flushed the carried spot list on exit (:12700-12712).
        assert_eq!(env.freed_lists.len(), 1);
    }

    #[test]
    fn insert_line_2499_cr_path_fresh_piece_dirty_flag_and_rect_block() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let root = mk(&mut rope, false, 3, 0);
        let p = mk(&mut rope, false, 3, 0);
        let blk = rope.text_alloc(8);
        for (i, b) in b"abc".iter().enumerate() {
            rope.set_text_byte(blk, i as i32, *b);
        }
        rope.n_mut(p).text = blk;
        link_children(&mut rope, root, &[p]);
        let run = rope.text_alloc(8);
        for (i, b) in b"Z\r".iter().enumerate() {
            rope.set_text_byte(run, i as i32, *b);
        }
        FUN_1068_2499(
            &mut rope,
            &mut env,
            InsertArgs { piece: root, len: 2, text: run, text_off: 0, off: 2, spot: NIL, extent: (0, 100) },
        );
        // CR detected (:12278-12280) → fresh piece via 0ea7(piece): a
        // top-level sibling AFTER `root` (root has no parent).
        let f = rope.n(root).next;
        assert_ne!(f, NIL);
        assert_eq!(rope.n(f).prev, root);
        // The located piece latches the dirty flag (:12350).
        assert!(rope.n(p).dirty);
        // Per-line rect block on the fresh piece (:12342-12408).
        assert_eq!(rope.n(f).rects, Some([RECT_UNSET; 6]));
        // 3cdd split of the located piece at the in-node offset (:12426-12433).
        assert_eq!(rope.n(root).child_count, 2);
        let p2 = rope.n(p).next;
        assert_ne!(p2, NIL);
        assert_eq!(rope.n(p).weight1, 4); // 2 (head) + 2 (the run appended at the split point)
        assert_eq!(rope.text_bytes(rope.n(p).text, 4), b"abZ\r"); // extension at the split point
        assert_eq!(rope.n(p2).weight1, 1);
        assert_eq!(rope.text_bytes(rope.n(p2).text, 2), b"c\0");
        assert_eq!(rope.n(root).weight1, 5); // 2 + 1 + 2 (the run joined the head)
        assert_eq!(rope.n(p).weight2, 20); // reflow measured the head (2 bytes pre-extension)
        assert_eq!(rope.n(p2).weight2, 10);
        assert_eq!(env.freed_lists.len(), 1); // spot-list flush on exit
    }

    #[test]
    fn layout_mapper_4e4e_accumulates_widths_and_returns_within_line_x() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let root = mk(&mut rope, false, 15, 0);
        let a = mk(&mut rope, false, 5, 30);
        let b = mk(&mut rope, false, 3, 40);
        let c = mk(&mut rope, false, 7, 70);
        for k in [a, b, c] {
            let t = rope.text_alloc(8);
            rope.n_mut(k).text = t;
        }
        link_children(&mut rope, root, &[a, b, c]);
        // Position in A → the walk covers B then C; measure = 10 px/byte.
        let x = FUN_1068_4e4e(&mut rope, &mut env, a, 0, 0, 0, 10000, 100);
        assert_eq!(x, 30); // (30 + 70) - 70 :14496
        // Tight limit stops inside B → caret at the start of the run.
        let x2 = FUN_1068_4e4e(&mut rope, &mut env, a, 0, 0, 0, 50, 100);
        assert_eq!(x2, 0);
        // Position in the last piece → the walk dries up immediately.
        let x3 = FUN_1068_4e4e(&mut rope, &mut env, c, 0, 0, 0, 10000, 100);
        assert_eq!(x3, 0);
    }

    #[test]
    fn move_0a46_rehomes_under_the_anchor() {
        let mut rope = Rope::new();
        let mut env = FakeEnv::new();
        let root = mk(&mut rope, false, 0, 0);
        let anchor = mk(&mut rope, false, 0, 0);
        let a1 = mk(&mut rope, false, 1, 0);
        link_children(&mut rope, anchor, &[a1]);
        let src_parent = mk(&mut rope, false, 0, 0);
        let x = mk(&mut rope, false, 4, 0);
        let x1 = mk(&mut rope, false, 2, 0);
        link_children(&mut rope, x, &[x1]);
        link_children(&mut rope, src_parent, &[x]);
        link_children(&mut rope, root, &[anchor, src_parent]);
        FUN_1068_0a46(&mut rope, &mut env, x, anchor, true);
        // Detached from src_parent and inserted after the anchor (0f9a arm).
        assert_eq!(rope.n(anchor).next, x);
        assert_eq!(rope.n(x).parent, root);
        assert!(rope.n(src_parent).first_child == NIL && rope.n(src_parent).child_count == 0);
        // Childless anchor takes the node as its first child (1180 arm).
        let anchor2 = mk(&mut rope, false, 0, 0);
        let y = mk(&mut rope, false, 3, 0);
        rope.n_mut(y).parent = root;
        FUN_1068_0a46(&mut rope, &mut env, y, anchor2, true);
        assert_eq!(rope.n(anchor2).first_child, y);
        assert_eq!(rope.n(y).parent, anchor2);
        assert_eq!(rope.n(anchor2).weight1, 3); // folded by 1180
    }

    #[test]
    fn span_list_primitives_1030() {
        let mut rope = Rope::new();
        let r1 = rope.span_alloc(SpanRec { width40: 10, ..SpanRec::default() });
        let r2 = rope.span_alloc(SpanRec { width40: 20, ..SpanRec::default() });
        span_insert_after(&mut rope, r1, r2);
        assert_eq!(rope.s(r1).next, r2);
        assert_eq!(rope.s(r2).prev, r1);
        span_set_owner(&mut rope, r2, 77, 9); // FUN_1030_081d
        assert_eq!(rope.s(r2).owner, 77);
        assert_eq!(rope.s(r2).off16, 9);
        span_unlink(&mut rope, r2); // FUN_1030_08a7
        assert_eq!(rope.s(r1).next, NIL);
        assert_eq!(rope.s(r2).prev, NIL);
    }

    // ---- wave 28: FUN_1068_02d3/085a/0dfc/0e28/10e1/19f3 ----

    #[test]
    fn help_header_ctor_overrides_tags_and_failure_tail_02d3() {
        // Existing record → shell init + the two word overrides + bump.
        let mut env = FakeEnv::new();
        let rec = 0x4200u32;
        assert_eq!(FUN_1068_02d3(&mut env, rec), rec);
        assert_eq!(
            env.far_calls,
            vec![
                "list_record_init 0x4200".to_string(),
                format!("store_word {:#x} = {:#x}", 0x4202, HELP_REC_ID),
                format!("store_word {:#x} = {:#x}", 0x4200, HELP_REC_TAG),
                "ctor_count_bump".to_string(),
            ]
        );

        // NIL record → alloc 0x10, then the same tail.
        let mut env = FakeEnv::new();
        assert_eq!(FUN_1068_02d3(&mut env, NIL), 0x3000);
        assert_eq!(env.far_calls[0], "far_alloc 0x10");
        assert_eq!(env.far_calls.len(), 5);
        assert!(env.far_calls[1].starts_with("list_record_init 0x3000"));

        // Alloc failure → LAB_1068_031b: counter bump only, null return.
        let mut env = FakeEnv::new();
        env.fail_far_alloc = true;
        assert_eq!(FUN_1068_02d3(&mut env, NIL), NIL);
        assert_eq!(env.far_calls, vec!["far_alloc 0x10", "ctor_count_bump"]);
    }

    #[test]
    fn dialog_ctor_shell_tags_string_member_and_failure_tail_085a() {
        // Src string record: buffer far32 {seg 0x11c0, off 0x1234} at +8/+a.
        let mut env = FakeEnv::new();
        let src = 0x5000u32;
        env.mem.insert(src + SRC_BUF_OFF, 0x1234);
        env.mem.insert(src + SRC_BUF_SEG, 0x11c0);

        // Existing record → full sequence, record returned.
        let rec = 0x6000u32;
        assert_eq!(FUN_1068_085a(&mut env, rec, 0x82, src), rec);
        assert_eq!(
            env.far_calls,
            vec![
                format!(
                    "ctrl_record_init {:#x} {:#x} {:#x} {:#x} {:#x}",
                    rec, 0x82, 1, 1, DIALOG_SHELL_P5
                ),
                format!("store_word {:#x} = {:#x}", rec + 2, DIALOG_ID),
                format!("store_word {:#x} = {:#x}", rec, DIALOG_CLASS_TAG),
                format!("string_ctor {:#x} {:#x}", rec + DIALOG_STRING_MEMBER, NIL),
                format!("string_assign {:#x} {:#x}", rec + DIALOG_STRING_MEMBER, 0x11c0_1234),
                "ctor_count_bump".to_string(),
            ]
        );

        // NIL record → alloc 0x26 then the same sequence.
        let mut env = FakeEnv::new();
        env.mem.insert(src + SRC_BUF_OFF, 0x1234);
        env.mem.insert(src + SRC_BUF_SEG, 0x11c0);
        assert_eq!(FUN_1068_085a(&mut env, NIL, 0x82, src), 0x3000);
        assert_eq!(env.far_calls[0], "far_alloc 0x26");
        assert_eq!(env.far_calls.len(), 7);

        // Alloc failure → LAB_1068_08e6: bump only, null return.
        let mut env = FakeEnv::new();
        env.fail_far_alloc = true;
        assert_eq!(FUN_1068_085a(&mut env, NIL, 0x82, src), NIL);
        assert_eq!(env.far_calls, vec!["far_alloc 0x26", "ctor_count_bump"]);
    }

    #[test]
    fn menu_command_dispatch_zero_tail_args_0dfc() {
        let mut env = FakeEnv::new();
        FUN_1068_0dfc(&mut env, 0x4f44, 0x11c0, 0x2a);
        assert_eq!(
            env.far_calls,
            vec!["menu_command 0x4f44:0x11c0 id=0x2a p4=0x0 flag=0x0".to_string()]
        );
    }

    #[test]
    fn menu_measure_sums_every_ref_array_element_0e28() {
        let mut env = FakeEnv::new();
        let list = 0x7000u32;
        // count = 3 at list+4; element data base far32 0x0011:8000 at list+8.
        env.mem.insert(list + REFARRAY_COUNT, 3);
        env.put_far32(list + 8, 0x0011_8000);
        // Elements (far32 items) at base + i*4.
        env.put_far32(0x0011_8000, 0x11c0_1111);
        env.put_far32(0x0011_8004, 0x11c0_2222);
        env.put_far32(0x0011_8008, 0x11c0_3333);
        env.item_measures = vec![0x14, 0x32, 0xffff]; // 20 + 50 + 65535
        assert_eq!(FUN_1068_0e28(&mut env, list, 0x4f44, 0x11c0), 65_605);
        assert_eq!(
            env.far_calls,
            vec![
                "ref_array_get 0x7000[0] = 0x11c01111".to_string(),
                "menu_item_measure 0x4f44:0x11c0 z=0x0 item 0x1111:0x11c0".to_string(),
                "ref_array_get 0x7000[1] = 0x11c02222".to_string(),
                "menu_item_measure 0x4f44:0x11c0 z=0x0 item 0x2222:0x11c0".to_string(),
                "ref_array_get 0x7000[2] = 0x11c03333".to_string(),
                "menu_item_measure 0x4f44:0x11c0 z=0x0 item 0x3333:0x11c0".to_string(),
            ]
        );

        // Empty array: the guard re-reads list+4 before the first iteration.
        let mut env = FakeEnv::new();
        env.mem.insert(list + REFARRAY_COUNT, 0);
        assert_eq!(FUN_1068_0e28(&mut env, list, 0x4f44, 0x11c0), 0);
        assert!(env.far_calls.is_empty());
    }

    #[test]
    fn find_by_id_scans_to_match_else_fatal_10e1() {
        let mut env = FakeEnv::new();
        let list = 0x7000u32;
        // count = 4 at list+0x54; data base far32 0x0011:8000 at list+8.
        env.mem.insert(list + LIST_COUNT_54, 4);
        env.put_far32(list + 8, 0x0011_8000);
        // Elements: far32 records {0x8100/0x8110/0x8120/0x8130 : 0x21}.
        env.put_far32(0x0011_8000, 0x0021_8100);
        env.put_far32(0x0011_8004, 0x0021_8110);
        env.put_far32(0x0011_8008, 0x0021_8120);
        env.put_far32(0x0011_800c, 0x0021_8130);
        // Id dwords at elem+0x1e (far32 keys: seg 0x21, offsets 0x811e+).
        env.mem.insert(0x0021_811e, 10);
        env.mem.insert(0x0021_812e, 20);
        env.mem.insert(0x0021_813e, 30);
        env.mem.insert(0x0021_814e, 40);

        // id 30 lives in the third element (index 2).
        assert_eq!(FUN_1068_10e1(&mut env, list, 30), 0x0021_8120);
        // Three element loads (the count/id loads aren't logged), no fatal.
        assert_eq!(
            env.far_calls,
            vec![
                "ref_array_get 0x7000[0] = 0x218100".to_string(),
                "ref_array_get 0x7000[1] = 0x218110".to_string(),
                "ref_array_get 0x7000[2] = 0x218120".to_string(),
            ]
        );

        // Miss → fatal 0x7b6 at the caller site, null return, full scan.
        let mut env = FakeEnv::new();
        env.mem.insert(list + LIST_COUNT_54, 4);
        env.put_far32(list + 8, 0x0011_8000);
        env.put_far32(0x0011_8000, 0x0021_8100);
        env.mem.insert(0x0021_811e, 10);
        assert_eq!(FUN_1068_10e1(&mut env, list, 99), NIL);
        assert_eq!(
            env.far_calls.last().unwrap(),
            &format!("fatal_report {:#x} {:#x}", FATAL_BAD_LIST_INDEX, FATAL_CALLER_SITE)
        );

        // Count 0 → fatal before the first element load.
        let mut env = FakeEnv::new();
        env.mem.insert(list + LIST_COUNT_54, 0);
        assert_eq!(FUN_1068_10e1(&mut env, list, 1), NIL);
        assert_eq!(env.far_calls, vec![format!("fatal_report {:#x} {:#x}", FATAL_BAD_LIST_INDEX, FATAL_CALLER_SITE)]);
    }

    #[test]
    fn key_pair_lookup_passthrough_19f3() {
        let mut env = FakeEnv::new();
        assert_eq!(FUN_1068_19f3(&mut env, 0x1234, 0x11c0, 0xaa, 0xbb), -1);
        assert_eq!(
            env.far_calls,
            vec!["find_key_pair 0x1234:0x11c0 (0xaa,0xbb)".to_string()]
        );
        env.find_key_result = 5;
        assert_eq!(FUN_1068_19f3(&mut env, 0x1234, 0x11c0, 0xaa, 0xbb), 5);
    }
}

