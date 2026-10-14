//! MAIN16 `ResProxy::load` — the editor resource-shell registry dispatch
//! (`FUN_10c0_0667`, decomp/main16_raw.c:16925-16984; ASM 10c0:0667-0b5b in
//! iso_extract/MAIN16.DLL, seg table entry → file 0x3cc00).
//!
//! # What this function is (and is not)
//!
//! `FUN_10c0_0667` is MAIN16-only (absent from hh16_raw.c; row 51/wave-6).
//! It is the **shell layer** of the resource system: the sole intra-DLL
//! caller is the get-or-load `FUN_10b8_07a5` (decomp :16618-16633 — find a
//! loaded proxy by id via `FUN_10b8_0575`, else construct the 0x1c-byte
//! ResProxy through `FUN_10c0_0331`, then call this). Its fourcc compare
//! chain is DISTINCT from both (a) the 12-fourcc DB type directory built at
//! 10b8:02c0-0460 and (b) the 7-entry per-type cache dispatch `FUN_10f0_025c`
//! (wave-6 census; that is a different function in seg 10f0 and is NOT
//! ported here). It is also NOT movement interpolation (the old
//! scene_composition.cpp guess, dropped 33v).
//!
//! # The registry (row 51 corrected by the wave-7 census)
//!
//! The dispatch key is the dword fourcc at ResProxy+0x14. The compare chain
//! (10c0:069e `mov cx,12; mov bx,0xb5c; cmp cs:[bx],fourcc`) walks TWELVE
//! 4-byte fourccs at 10c0:0b5c — the DB directory minus `Im08` — then
//! selects a handler word: `add cx,cx; add bx,cx; jmp cs:[bx+0x18]` into the
//! word table at 10c0:0b8c. With the match at entry `j` (cx = 12−j, bx =
//! 0xb5c+4j) the jumped-to word is `0xb5c+4j+2(12−j)+0x18` = `0xb8c+2j`.
//! The table holds a 13th word `0xffff` at 10c0:0ba4 as a sentinel; it is
//! unreachable because cx counts 12..1 (the old "13-entry" reading and the
//! 0xb6c base were the SCNE slot mid-table — wave-7 correction, kept here
//! as table data).
//!
//! Each handler (10c0:06be-0a27, ASM-only — Ghidra could not recover the
//! jumptable at 0x10c006ba and folded the twelve bodies into the indirect
//! jump; they are decoded from capstone disassembly) is the SAME 10-instruction
//! shape, differing only in five constants:
//!
//! ```text
//! push <alloc_size> ; lcall FUN_1000_402a (far allocator, dx:ax) ; add sp,2
//! mov [bp-x],dx ; mov [bp-y],ax        ; stash the far handle
//! or ax,dx ; je <store>                ; alloc failed → skip ctor+sub
//!   mov [bp-0x4c],<eh_pre>             ; Borland EH state slot (never read
//!   push dx ; push ax ; lcall <ctor>   ; per-type ctor, ONE far arg
//!   sub dword ss:[0x10],<counter_sub>  ; the ss:0x10 allocation counter
//!   mov [bp-0x4c],<eh_post>
//! store: mov dx,[bp-x] ; mov ax,[bp-y]
//!        les bx,[bp+6]                 ; `this`
//!        mov es:[bx+0x1a],dx           ; ResProxy+0x18/+0x1a = proxy far ptr
//!        mov es:[bx+0x18],ax ; jmp 0xa43 (shared tail)
//! ```
//!
//! | j | fourcc | entry | alloc | counter sub | EH pre/post | ASM range  |
//! |---|--------|-------|-------|-------------|-------------|------------|
//! | 0 | `VOX ` | 0x8bd | 0xb2  | 0x17        | 0x7e / 0x76 | 08bd-0904  |
//! | 1 | `snd ` | 0x9e1 | 0x1e  | 0x07        | 0xbe / 0xb6 | 09e1-0a27  |
//! | 2 | `MOOD` | 0x82b | 0x22  | 0x07        | 0x5e / 0x56 | 082b-0871  |
//! | 3 | `ROLE` | 0x707 | 0x42  | 0x0f        | 0x1e / 0x16 | 0707-074d  |
//! | 4 | `SCNE` | 0x950 | 0x46  | 0x0b        | 0x9e / 0x96 | 0950-0996  |
//! | 5 | `POSE` | 0x7e2 | 0x20  | 0x07        | 0x4e / 0x46 | 07e2-0828  |
//! | 6 | `sndF` | 0x999 | 0x40  | 0x13        | 0xae / 0xa6 | 0999-09df  |
//! | 7 | `ACTN` | 0x799 | 0x3f  | 0x10        | 0x3e / 0x36 | 0799-07df  |
//! | 8 | `EXPR` | 0x874 | 0x28  | 0x07        | 0x6e / 0x66 | 0874-08ba  |
//! | 9 | `ACTR` | 0x6be | 0x60  | 0x19        | 0x0e / 0x06 | 06be-0704  |
//! |10 | `AMBT` | 0x907 | 0x22  | 0x07        | 0x8e / 0x86 | 0907-094d  |
//! |11 | `HBBY` | 0x750 | 0x42  | 0x0f        | 0x2e / 0x26 | 0750-0796  |
//!
//! (alloc sizes cross-checked against the wave-7 census; no handler in this
//! body reads RF record bytes — resource loading lives behind the ctor and
//! the tail's vtable slots, both outside the body.)
//!
//! # The shared tail (10c0:0a43-0b5b)
//!
//! Both handler paths and the error path join at 0xa43. If ResProxy+0x18 is
//! NULL → return it (0xa43→0xb40). Otherwise the just-constructed proxy is
//! *finished* through its own vtable: slot +4 when `mode`(+0x10)==1 —
//! called `(proxy, word@+0x12, fourcc@+0x14 dword, param_2 byte)` (pushes
//! 0xa61-0a7f: `param_2, fourcc, +0x12, +0x1a, +0x18`) — or slot +8 when
//! mode==2, called `(proxy, dword@+0x0c)` (pushes 0xb16-0b22). Then
//! `mode = 0` (0xb37) and the word at +0x18 (ax) returns in dx:ax
//! (0xb40-0xb47). On a re-entrant call `mode` is already 0 (entry check
//! 0x10c0:0689 `cmp word es:[bx+0x10],0; je 0xb40`), so the cached proxy
//! returns untouched — this is the get-or-load cache half.
//!
//! The no-match path (10c0:0a29) reports
//! `s_Bad_proxy_type_in_ResProxy__load_11c0_1d6a` ("Bad proxy type in
//! ResProxy::load") through `FUN_10e0_1a6d` (decomp :18276-18290 — the
//! `Fatal: %s` reporter behind `DAT_11c0_4f0c+0x554`; the ASM pushes ONE
//! far arg `ds:0x1d6a`, which that callee splits into its two word params),
//! zeroes +0x18 and falls into the tail, which returns the NULL proxy and
//! leaves `mode` untouched.
//!
//! # Port notes (ledger discipline)
//!
//! - The per-type ctor callees, the proxy vtable slots +4/+8, the allocator
//!   `FUN_1000_402a` (decomp :3888-3906) and the reporter `FUN_10e0_1a6d`
//!   are outside the body's scope: they hang off the [`ResProxyHost`] trait
//!   with the exact 16-bit call shapes. The ctor target words could not be
//!   resolved from this Borland image (the NE relocation records are not in
//!   the standard post-segment-table layout); the delegation itself is what
//!   the body encodes.
//! - The `ss:[0x10]` dword allocation counter is the DLL global the decomp
//!   renders as `*(long *)0x10` (+1 in the ctors `FUN_10c0_025c`
//!   :16834-16862 / `FUN_10c0_0331` :16892-16922, −1 in the dtor
//!   `FUN_10c0_0e7f` :17054-17080). Only the handler-side `sub`s belong to
//!   THIS body; they are applied to [`ALLOC_COUNTER`].
//! - Omitted as never-read-in-linear-flow Borland EH plumbing: the
//!   `[bp-0x4c]` state slots (values preserved per-handler in
//!   [`HandlerSpec::eh_pre`]/[`HandlerSpec::eh_post`]), the throw-cleanup
//!   block at 0xa97-0xb07 (reachable only via the EH dispatcher; it frees
//!   the proxy through vtable slot 0 with arg 3 and `add`s the freed size
//!   into ss:[0x10]), the prologue stack-probe/EH-context calls
//!   (`FUN_1000_4106`/`FUN_11b0_0000`, present in every function), and the
//!   return-path store `ss:[0x14] = [bp-0x58]` (decomp's
//!   `*(undefined2 *)0x14 = local_5a` — reads a slot written outside the
//!   body).
//! - The decomp's handler-match arm renders as
//!   `uVar5 = (**(code **)(...))(); return uVar5;` because the handler
//!   jump tail-joins the shared epilogue in 0667's own frame; this port
//!   runs the handler body then the tail, which is the same instruction
//!   sequence.
//!
//! Zero render delta: this module is unwired infrastructure — nothing in
//! any playback/render path references it (mirrors the engine's own
//! non-playback status: seven typed accessors wrap the caller 07a5, none of
//! which the golden capture exercises).

/// A 16-bit far pointer (segment:offset pair), the move-semantic currency of
/// the whole body: `this` ([bp+6]), the allocated proxy handle, the fatal
/// message pointer, and the proxy slots pushed to the vtable calls.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct FarPtr {
    pub seg: u16,
    pub off: u16,
}

impl FarPtr {
    /// The dword NULL the ASM tests (`or ax,dx / je`, `cmp dword es:[bx+0x18],0`).
    pub const NULL: FarPtr = FarPtr { seg: 0, off: 0 };

    pub fn is_null(self) -> bool {
        self.seg == 0 && self.off == 0
    }
}

/// The engine's ss:[0x10] dword allocation counter (see module header).
/// The ctors/dtors that balance it (+1/−1) are other functions; this body
/// only subtracts per-handler constants.
pub static ALLOC_COUNTER: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

/// `s_Bad_proxy_type_in_ResProxy__load_11c0_1d6a` — the no-match fatal
/// string, "Bad proxy type in ResProxy::load".
pub const S_BAD_PROXY_TYPE_IN_LOAD: FarPtr = FarPtr { seg: 0x11c0, off: 0x1d6a };

/// The ResProxy shell object the caller (`FUN_10b8_07a5` via
/// `FUN_10c0_0331`, decomp :16892-16922, base ctor `FUN_10c0_025c`
/// :16834-16862) constructs — 0x1c bytes. Field offsets are the ASM
/// displacements used by this body; the constructor-established values are
/// noted per field.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ResProxy {
    /// +0x00 word — class vtable (0331: `s_Attempt_to_open_locked_file…+0x24`).
    pub vtable: u16,
    /// +0x02 word — shared base-class slot (025c/0331 both store
    /// `s_New_menu_item_doesn_t_work…+0x1b`).
    pub base_word: u16,
    /// +0x04 dword — zeroed by 025c and again by 0331.
    pub field_04: u32,
    /// +0x08 dword — zeroed by 025c and again by 0331.
    pub field_08: u32,
    /// +0x0c dword — 0xffffffff from base ctor 025c; the mode-2 load key.
    pub field_0c: u32,
    /// +0x10 word — 1 from ctor 0331 (needs load); 0 once loaded/cached.
    /// The dispatcher's entry gate and the tail's slot selector.
    pub mode: u16,
    /// +0x12 word — 0331 param_2; pushed to the mode-1 vtable slot.
    pub name_word: u16,
    /// +0x14 dword — 0331 param_3; THE dispatch fourcc (`cmp [bx+0x14]`).
    pub fourcc: u32,
    /// +0x18 dword (offset +0x18, segment +0x1a) — the loaded per-type
    /// proxy; NULL from 0331. Its low word is the function's return value.
    pub proxy: FarPtr,
}

impl ResProxy {
    /// The post-`FUN_10c0_0331` state (fields as the ctor sets them; the
    /// ctor itself is a separate function, cited in the module header).
    pub fn new(name_word: u16, fourcc: u32) -> ResProxy {
        ResProxy {
            vtable: 0,
            base_word: 0,
            field_04: 0,
            field_08: 0,
            field_0c: 0xffff_ffff,
            mode: 1,
            name_word,
            fourcc,
            proxy: FarPtr::NULL,
        }
    }
}

/// Fourcc compare-chain table @ 10c0:0b5c — 12 little-endian dwords, walked
/// `cx=12..1` against ResProxy+0x14 (the DB type directory minus `Im08`).
pub const FOURCC_TABLE: [u32; 12] = [
    u32::from_le_bytes(*b"VOX "), // 0  10c0:0b5c
    u32::from_le_bytes(*b"snd "), // 1  10c0:0b60
    u32::from_le_bytes(*b"MOOD"), // 2  10c0:0b64
    u32::from_le_bytes(*b"ROLE"), // 3  10c0:0b68
    u32::from_le_bytes(*b"SCNE"), // 4  10c0:0b6c
    u32::from_le_bytes(*b"POSE"), // 5  10c0:0b70
    u32::from_le_bytes(*b"sndF"), // 6  10c0:0b74
    u32::from_le_bytes(*b"ACTN"), // 7  10c0:0b78
    u32::from_le_bytes(*b"EXPR"), // 8  10c0:0b7c
    u32::from_le_bytes(*b"ACTR"), // 9  10c0:0b80
    u32::from_le_bytes(*b"AMBT"), // 10 10c0:0b84
    u32::from_le_bytes(*b"HBBY"), // 11 10c0:0b88
];

/// Handler word table @ 10c0:0b8c — 12 near entries + the unreachable
/// `0xffff` sentinel at 10c0:0ba4 (slot 12; the chain counts cx=12..1).
pub const HANDLER_TABLE: [u16; 13] = [
    0x08bd, // 0  VOX  → 10c0:08bd
    0x09e1, // 1  snd  → 10c0:09e1
    0x082b, // 2  MOOD → 10c0:082b
    0x0707, // 3  ROLE → 10c0:0707
    0x0950, // 4  SCNE → 10c0:0950
    0x07e2, // 5  POSE → 10c0:07e2
    0x0999, // 6  sndF → 10c0:0999
    0x0799, // 7  ACTN → 10c0:0799
    0x0874, // 8  EXPR → 10c0:0874
    0x06be, // 9  ACTR → 10c0:06be
    0x0907, // 10 AMBT → 10c0:0907
    0x0750, // 11 HBBY → 10c0:0750
    0xffff, // 12 sentinel (unreachable)
];

/// Address of the fourcc table within seg 10c0 (`mov bx,0xb5c`).
pub const FOURCC_TABLE_OFF: usize = 0x0b5c;
/// Address of the handler word table (`jmp cs:[bx+0x18]` lands here + 2j).
pub const HANDLER_TABLE_OFF: usize = 0x0b8c;

/// One handler's five constants (module header table), in dispatch order.
/// The twelve bodies are otherwise byte-identical.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct HandlerSpec {
    /// Handler word in [`HANDLER_TABLE`] (= the handler's entry offset).
    pub entry: u16,
    /// The fourcc this handler serves (same table index).
    pub fourcc: [u8; 4],
    /// `push <imm>` before the allocator call (`FUN_1000_402a` size).
    pub alloc_size: u16,
    /// `sub dword ss:[0x10],<imm>` after the ctor call.
    pub counter_sub: u16,
    /// `[bp-0x4c]` EH state written before the ctor call (never read in the
    /// linear flow; preserved as data).
    pub eh_pre: u16,
    /// `[bp-0x4c]` EH state written after the ctor call.
    pub eh_post: u16,
}

/// The twelve handler specs, index-aligned with [`FOURCC_TABLE`] and
/// [`HANDLER_TABLE`] (j = dispatch slot; handler word = 0xb8c + 2j).
pub const HANDLER_SPECS: [HandlerSpec; 12] = [
    HandlerSpec { entry: 0x08bd, fourcc: *b"VOX ", alloc_size: 0xb2, counter_sub: 0x17, eh_pre: 0x7e, eh_post: 0x76 }, // 0
    HandlerSpec { entry: 0x09e1, fourcc: *b"snd ", alloc_size: 0x1e, counter_sub: 0x07, eh_pre: 0xbe, eh_post: 0xb6 }, // 1
    HandlerSpec { entry: 0x082b, fourcc: *b"MOOD", alloc_size: 0x22, counter_sub: 0x07, eh_pre: 0x5e, eh_post: 0x56 }, // 2
    HandlerSpec { entry: 0x0707, fourcc: *b"ROLE", alloc_size: 0x42, counter_sub: 0x0f, eh_pre: 0x1e, eh_post: 0x16 }, // 3
    HandlerSpec { entry: 0x0950, fourcc: *b"SCNE", alloc_size: 0x46, counter_sub: 0x0b, eh_pre: 0x9e, eh_post: 0x96 }, // 4
    HandlerSpec { entry: 0x07e2, fourcc: *b"POSE", alloc_size: 0x20, counter_sub: 0x07, eh_pre: 0x4e, eh_post: 0x46 }, // 5
    HandlerSpec { entry: 0x0999, fourcc: *b"sndF", alloc_size: 0x40, counter_sub: 0x13, eh_pre: 0xae, eh_post: 0xa6 }, // 6
    HandlerSpec { entry: 0x0799, fourcc: *b"ACTN", alloc_size: 0x3f, counter_sub: 0x10, eh_pre: 0x3e, eh_post: 0x36 }, // 7
    HandlerSpec { entry: 0x0874, fourcc: *b"EXPR", alloc_size: 0x28, counter_sub: 0x07, eh_pre: 0x6e, eh_post: 0x66 }, // 8
    HandlerSpec { entry: 0x06be, fourcc: *b"ACTR", alloc_size: 0x60, counter_sub: 0x19, eh_pre: 0x0e, eh_post: 0x06 }, // 9
    HandlerSpec { entry: 0x0907, fourcc: *b"AMBT", alloc_size: 0x22, counter_sub: 0x07, eh_pre: 0x8e, eh_post: 0x86 }, // 10
    HandlerSpec { entry: 0x0750, fourcc: *b"HBBY", alloc_size: 0x42, counter_sub: 0x0f, eh_pre: 0x2e, eh_post: 0x26 }, // 11
];

/// The callees outside the body's scope, with the exact 16-bit call shapes
/// (cdecl16far: far args are seg-then-off pushes; the leftmost push is the
/// last C argument). All marks live in the module header.
pub trait ResProxyHost {
    /// `FUN_1000_402a(size)` (decomp :3888-3906) — far allocator, returns
    /// dx:ax (NULL possible; the body tests `or ax,dx`).
    fn alloc(&mut self, size: u16) -> FarPtr;
    /// The handler's per-type ctor `lcall` (second lcall in every handler).
    /// One far arg (the fresh proxy), return ignored. Callee unresolved —
    /// see module header.
    fn proxy_ctor(&mut self, proxy: FarPtr);
    /// `FUN_10e0_1a6d` (decomp :18276-18290) — the `Fatal: %s` reporter;
    /// receives the message as one far pointer (its own two word params
    /// are the split seg:off). Returns in the decomp; any app-exit lives
    /// behind `DAT_11c0_4f0c+0x554`, outside this body.
    fn fatal(&mut self, msg: FarPtr);
    /// Proxy vtable slot +4 (tail, mode==1): args
    /// `(proxy, name_word@+0x12, fourcc@+0x14, param_2)` — pushes 0xa61-0a7f.
    fn proxy_load_by_name(&mut self, proxy: FarPtr, name_word: u16, fourcc: u32, param_2: u8);
    /// Proxy vtable slot +8 (tail, mode==2): args
    /// `(proxy, dword@ResProxy+0x0c)` — pushes 0xb16-0b22.
    fn proxy_load_by_key(&mut self, proxy: FarPtr, key: u32);
}

/// `FUN_10c0_0667` — `undefined2 __cdecl16far (this:far, param_2:byte)`
/// (decomp :16928-16984). Returns the low word of ResProxy+0x18 (the
/// proxy's near offset; the ASM also carries the segment in dx — the full
/// far result is `this.proxy`).
pub fn load<H: ResProxyHost>(host: &mut H, this: &mut ResProxy, param_2: u8) -> u16 {
    // 10c0:0689 cmp word es:[bx+0x10],0 / je 0xb40 — already-loaded cache
    // hit returns the stored proxy untouched (decomp :16944-16945 gate).
    if this.mode != 0 {
        // The compare chain (10c0:069e-06b1; decomp :16946-16955): cx counts
        // 12..1 while bx steps the fourcc dwords; on a match cx holds 12−j.
        let key = this.fourcc;
        let mut cx: u16 = 0xc;
        let mut bx: usize = FOURCC_TABLE_OFF;
        let slot = loop {
            // mov eax, cs:[bx]; cmp eax, [bp-0x5c]; je match
            if FOURCC_TABLE[(bx - FOURCC_TABLE_OFF) / 4] == key {
                // add cx,cx; add bx,cx; jmp cs:[bx+0x18] — the handler word
                // for match index j is at 0xb5c+4j+2(12−j)+0x18 = 0xb8c+2j.
                let target = bx + 2 * cx as usize + 0x18;
                break Some((target - HANDLER_TABLE_OFF) / 2);
            }
            bx += 4;
            cx -= 1;
            if cx == 0 {
                break None; // loop exhausts → 10c0:06b3 jmp 0xa29
            }
        };
        match slot {
            Some(slot) => {
                // The 0xffff sentinel (slot 12) is unreachable: at a match
                // cx ∈ 1..=12, so target ≤ 0xb88+2+0x18 = 0xba2 (slot 11).
                let entry = HANDLER_TABLE[slot];
                debug_assert_ne!(entry, 0xffff, "sentinel slot 12 is unreachable");
                run_handler(host, this, &HANDLER_SPECS[slot], entry);
            }
            None => {
                // 10c0:0a29-0a41 (decomp :16956-16958): report + zero proxy.
                host.fatal(S_BAD_PROXY_TYPE_IN_LOAD);
                this.proxy = FarPtr::NULL;
            }
        }
    }
    tail(host, this, param_2)
}

/// One handler body (shape identical across the twelve; `spec` carries the
/// per-type constants; `entry` cross-checked against the dispatch word).
/// ASM: e.g. ACTR 10c0:06be-0704.
fn run_handler<H: ResProxyHost>(host: &mut H, this: &mut ResProxy, spec: &HandlerSpec, entry: u16) {
    debug_assert_eq!(entry, spec.entry, "dispatch word must equal the spec entry");
    // push <alloc_size>; lcall FUN_1000_402a; add sp,2 → dx:ax in [bp-x]/[bp-y].
    let allocated = host.alloc(spec.alloc_size);
    if !allocated.is_null() {
        // or ax,dx; je <store> — non-NULL only: ctor + counter sub + EH slots.
        host.proxy_ctor(allocated);
        // sub dword ptr ss:[0x10], <counter_sub>
        use std::sync::atomic::Ordering::Relaxed;
        ALLOC_COUNTER.fetch_sub(i32::from(spec.counter_sub), Relaxed);
    }
    // mov es:[bx+0x1a],dx ; mov es:[bx+0x18],ax — stored unconditionally
    // (a NULL allocation stores NULL); then jmp 0xa43.
    this.proxy = allocated;
}

/// The shared tail 10c0:0a43-0b5b (decomp :16959-16982): finish the fresh
/// proxy through its vtable per `mode`, clear `mode`, return +0x18 low.
fn tail<H: ResProxyHost>(host: &mut H, this: &mut ResProxy, param_2: u8) -> u16 {
    // cmp dword es:[bx+0x18],0 / je 0xb40
    if !this.proxy.is_null() {
        if this.mode == 1 {
            // 0xa5c-0xa8f: EH slot 0xc6; vtable+4(proxy, +0x12, +0x14, param_2);
            // EH slot 0 (decomp :16960-16969).
            host.proxy_load_by_name(this.proxy, this.name_word, this.fourcc, param_2);
        } else if this.mode == 2 {
            // 0xb09-0xb34: vtable+8(proxy, dword@+0x0c) (decomp :16970-16974).
            host.proxy_load_by_key(this.proxy, this.field_0c);
        }
        // 0xb37: mov word es:[bx+0x10],0
        this.mode = 0;
    }
    // 0xb40: dx=+0x1a, ax=+0x18; the ss:[0x14] EH-context store is omitted
    // (module header). Return ax (decomp :16979-16982).
    this.proxy.off
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Serializes every test that moves [`ALLOC_COUNTER`] (a process global,
    /// exactly like the engine's ss:[0x10]).
    static COUNTER_LOCK: parking_lot::Mutex<()> = parking_lot::Mutex::new(());

    /// Records every cross-boundary call with its exact arguments.
    struct RecordingHost {
        next_alloc: FarPtr,
        alloc_sizes: Vec<u16>,
        ctors: Vec<FarPtr>,
        fatals: Vec<FarPtr>,
        by_name: Vec<(FarPtr, u16, u32, u8)>,
        by_key: Vec<(FarPtr, u32)>,
    }

    impl RecordingHost {
        fn granting(handle: FarPtr) -> RecordingHost {
            RecordingHost {
                next_alloc: handle,
                alloc_sizes: Vec::new(),
                ctors: Vec::new(),
                fatals: Vec::new(),
                by_name: Vec::new(),
                by_key: Vec::new(),
            }
        }
        fn failing() -> RecordingHost {
            RecordingHost::granting(FarPtr::NULL)
        }
    }

    impl ResProxyHost for RecordingHost {
        fn alloc(&mut self, size: u16) -> FarPtr {
            self.alloc_sizes.push(size);
            self.next_alloc
        }
        fn proxy_ctor(&mut self, proxy: FarPtr) {
            self.ctors.push(proxy);
        }
        fn fatal(&mut self, msg: FarPtr) {
            self.fatals.push(msg);
        }
        fn proxy_load_by_name(&mut self, proxy: FarPtr, name_word: u16, fourcc: u32, param_2: u8) {
            self.by_name.push((proxy, name_word, fourcc, param_2));
        }
        fn proxy_load_by_key(&mut self, proxy: FarPtr, key: u32) {
            self.by_key.push((proxy, key));
        }
    }

    fn handle(j: usize) -> FarPtr {
        FarPtr { seg: 0x2f4c, off: 0x1000 + j as u16 }
    }

    /// Every handler is reachable and runs its exact constants: one positive
    /// load per handled type (all 12), mode 1 → vtable+4 finish, mode → 0,
    /// the proxy stored and its offset returned.
    #[test]
    fn dispatch_reaches_every_handler_with_exact_constants() {
        for j in 0..12 {
            let _guard = COUNTER_LOCK.lock();
            let spec = &HANDLER_SPECS[j];
            // Registry consistency: three parallel tables agree, and the ASM
            // address formula (0xb5c+4j + 2(12−j) + 0x18) picks slot j.
            assert_eq!(u32::from_le_bytes(spec.fourcc), FOURCC_TABLE[j]);
            assert_eq!(spec.entry, HANDLER_TABLE[j]);
            let target = FOURCC_TABLE_OFF + 4 * j + 2 * (12 - j) + 0x18;
            assert_eq!((target - HANDLER_TABLE_OFF) / 2, j, "slot formula for j={j}");

            let mut host = RecordingHost::granting(handle(j));
            let mut this = ResProxy::new(0x1234, FOURCC_TABLE[j]);
            this.field_0c = 0xdead_beef;
            let before = ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed);

            let ret = load(&mut host, &mut this, 0x5a);

            assert_eq!(host.alloc_sizes, vec![spec.alloc_size], "j={j} alloc size");
            assert_eq!(host.ctors, vec![handle(j)], "j={j} ctor called once");
            assert_eq!(host.fatals, vec![], "j={j} no error");
            assert_eq!(
                host.by_name,
                vec![(handle(j), 0x1234, FOURCC_TABLE[j], 0x5a)],
                "j={j} vtable+4 finish args (mode 1)"
            );
            assert_eq!(host.by_key, vec![], "j={j} mode-2 slot not used");
            assert_eq!(this.proxy, handle(j), "j={j} proxy stored");
            assert_eq!(this.mode, 0, "j={j} mode cleared by the tail");
            assert_eq!(ret, handle(j).off, "j={j} returns +0x18 low word");
            let after = ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed);
            assert_eq!(after - before, -i32::from(spec.counter_sub), "j={j} counter sub");
        }
    }

    /// The no-match path: `Im08` sits in the DB type directory but not in
    /// the 12-fourcc chain → "Bad proxy type in ResProxy::load" fatal, NULL
    /// proxy, no allocation, mode NOT cleared (tail's `je 0xb40` skips it).
    #[test]
    fn bad_proxy_type_error_path() {
        let _guard = COUNTER_LOCK.lock();
        let mut host = RecordingHost::granting(handle(0));
        let mut this = ResProxy::new(0x77, u32::from_le_bytes(*b"Im08"));
        let before = ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed);

        let ret = load(&mut host, &mut this, 0);

        assert_eq!(host.fatals, vec![S_BAD_PROXY_TYPE_IN_LOAD], "exact fatal string pointer");
        assert_eq!(host.alloc_sizes, vec![]);
        assert_eq!(host.ctors, vec![]);
        assert_eq!(host.by_name, vec![]);
        assert_eq!(host.by_key, vec![]);
        assert_eq!(this.proxy, FarPtr::NULL, "error path zeroes +0x18");
        assert_eq!(this.mode, 1, "mode untouched when the tail sees NULL");
        assert_eq!(ret, 0);
        assert_eq!(
            ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed) - before,
            0,
            "no handler ran"
        );
        assert_eq!(S_BAD_PROXY_TYPE_IN_LOAD, FarPtr { seg: 0x11c0, off: 0x1d6a });
    }

    /// Unhandled-but-allocated words also miss: the sentinel `HBBY` slot 12
    /// stays unreachable and every directory fourcc outside the 12 falls
    /// into the error path (spot-check `Im08` plus a junk word).
    #[test]
    fn unmatched_fourccs_exhaust_the_chain() {
        let _guard = COUNTER_LOCK.lock();
        for key in [u32::from_le_bytes(*b"Im08"), u32::from_le_bytes(*b"JUNK"), 0] {
            let mut host = RecordingHost::granting(handle(0));
            let mut this = ResProxy::new(0, key);
            let ret = load(&mut host, &mut this, 0);
            assert_eq!(host.fatals.len(), 1, "key {key:#010x} must report");
            assert_eq!(ret, 0);
        }
        assert_eq!(HANDLER_TABLE[12], 0xffff, "sentinel word present but unreachable");
    }

    /// Entry with mode 0 is the cache hit: straight to `return +0x18`
    /// (10c0:0689 je 0xb40), zero side effects.
    #[test]
    fn mode_zero_returns_cached_proxy() {
        let _guard = COUNTER_LOCK.lock();
        let mut host = RecordingHost::granting(handle(3));
        let mut this = ResProxy::new(0x1234, FOURCC_TABLE[9]);
        this.mode = 0;
        this.proxy = handle(3);
        let before = ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed);

        let ret = load(&mut host, &mut this, 0x21);

        assert_eq!(ret, handle(3).off);
        assert_eq!(this.mode, 0);
        assert_eq!(host.alloc_sizes, vec![]);
        assert_eq!(host.by_name, vec![]);
        assert_eq!(host.by_key, vec![]);
        assert_eq!(ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed) - before, 0);
    }

    /// Mode 2 selects the vtable+8 slot keyed by the +0x0c dword
    /// (0xb09-0xb34) and never the mode-1 slot.
    #[test]
    fn mode_two_finishes_through_key_slot() {
        let _guard = COUNTER_LOCK.lock();
        let mut host = RecordingHost::granting(handle(4));
        let mut this = ResProxy::new(0x1234, FOURCC_TABLE[4]); // SCNE
        this.mode = 2;
        this.field_0c = 0x0bad_f00d;

        let ret = load(&mut host, &mut this, 0x99);

        assert_eq!(host.alloc_sizes, vec![0x46], "SCNE handler ran first");
        assert_eq!(host.ctors, vec![handle(4)]);
        assert_eq!(host.by_name, vec![], "mode-1 slot must NOT fire");
        assert_eq!(host.by_key, vec![(handle(4), 0x0bad_f00d)]);
        assert_eq!(this.mode, 0);
        assert_eq!(ret, handle(4).off);
    }

    /// Allocation failure (`or ax,dx` → je): ctor skipped, counter sub
    /// skipped, NULL stored, tail's NULL branch leaves mode alone.
    #[test]
    fn alloc_failure_skips_ctor_and_sub() {
        let _guard = COUNTER_LOCK.lock();
        for j in 0..12 {
            let mut host = RecordingHost::failing();
            let mut this = ResProxy::new(1, FOURCC_TABLE[j]);
            let before = ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed);

            let ret = load(&mut host, &mut this, 0);

            assert_eq!(host.alloc_sizes, vec![HANDLER_SPECS[j].alloc_size], "j={j}");
            assert_eq!(host.ctors, vec![], "j={j} ctor skipped on NULL");
            assert_eq!(this.proxy, FarPtr::NULL, "j={j} NULL stored");
            assert_eq!(this.mode, 1, "j={j} mode preserved");
            assert_eq!(ret, 0);
            assert_eq!(
                ALLOC_COUNTER.load(std::sync::atomic::Ordering::Relaxed) - before,
                0,
                "j={j} counter untouched"
            );
        }
    }

    /// The dispatch formula never addresses the sentinel: for every
    /// matchable slot the computed target stays within slots 0..=11.
    #[test]
    fn sentinel_slot_is_unreachable_by_construction() {
        for j in 0..12 {
            let target = FOURCC_TABLE_OFF + 4 * j + 2 * (12 - j) + 0x18;
            let slot = (target - HANDLER_TABLE_OFF) / 2;
            assert!(slot < 12, "j={j} → slot {slot}");
            assert_eq!(target % 2, HANDLER_TABLE_OFF % 2, "word-aligned");
        }
    }
}
