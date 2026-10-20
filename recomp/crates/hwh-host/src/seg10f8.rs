//! hwh-host::seg10f8 — MAIN16.DLL seg-10f8 (NE table entry 36): the
//! scene-template object family's array/ctor helpers — the five-list
//! visibility poll, the 16-byte-element list field getter, and the two
//! sub-object constructors that stamp the seg-10f8 vtables.
//!
//! # Provenance (MAIN16.DLL only — no cross-binary twin)
//!
//! MAIN16 seg = NE table entry 36, file `0x4ce00`, len `0x1bd4` (dis_ne
//! `--base 5`, cite 10f8 = `0x1000 + 8*(36−1)`; MAIN16's DGROUP is cite
//! 0x11c0, maint.rs's [`crate::maint::DGROUP_SEG`]). MAIN16.DLL shares
//! NO segment content with HH16.EXE/UNLOCK.EXE seg-10f8: this segment's
//! 12 decomp ids (`025c 064a 06e2 07bc 07d1 0a4d 0b16 0d7b 1736 17ce
//! 1aab 1aed`) overlap the HH16/UNLOCK set (`0000 0021 02b6 0324 035c
//! 0371 03f4 048c 0521 0553 05e4 0695 1555 1888`) in name only — the
//! prologue variant here is the MAIN16 `mov ax,0xffff` / DGROUP-form
//! (kind-2 fixup → 11c0) versus the HH16 `mov ax,ss; nop` form, and
//! every body differs.
//!
//! # Fixup law (270 records)
//!
//! Same `<BBHHH>` record law as hh16_10f8.rs: kind 3 far call/ptr (src
//! = call+1), kind 5 immediate offset word (src = the imm address),
//! kind 2 immediate selector word (src = the imm address; every MAIN16
//! seg-10f8 kind-2 carries toff=0x2200, the linker's DGROUP dummy), tf=4
//! on the vtable/self-selector variants. The prologue's `mov ax,0xffff`
//! is patched to the DGROUP runtime selector (kind-2 → 11c0, e.g. src
//! 0x06e3); the stkchk target is 1000:4106 (MAIN16's variant, not
//! HH16's 41cb).
//!
//! # Census — decomp-defined FUN_10f8_* bodies (12,
//! main16_raw.c:18498-19394)
//!
//! * SKIPPED, already referenced in-repo (8): `FUN_10f8_025c`
//!   (scene-element ctor — seam `Seg1028Api::elem_ctor_10f8_025c`,
//!   seg1170_1028.rs:212), `FUN_10f8_064a` (fade.rs:24-26 /
//!   player.rs:389 clears +0x14 scene-wide), `FUN_10f8_07bc` (element
//!   arm — seg1170_1028.rs:257), `FUN_10f8_07d1` (element find —
//!   seg1170_1028.rs:223-227), `FUN_10f8_0a4d` (list add —
//!   seg1170_1028.rs:230-233), `FUN_10f8_0d7b` (element save —
//!   seg1170_1028.rs:260-265), `FUN_10f8_1736` (scene sweep —
//!   seg1170_1028.rs:265), `FUN_10f8_1aab` (Array index law —
//!   fade.rs:26 cite; seam [`Seg10f8Api::index_10f8_1aab`] below).
//! * PORTED here (4, from decomp + raw asm): `FUN_10f8_06e2
//!   FUN_10f8_0b16 FUN_10f8_17ce FUN_10f8_1aed`.
//!
//! # Census — Ghidra-unemitted bodies (18 prologue starts, classified
//! from raw asm, NOT ported here — no decomp body; 30 total prologues)
//!
//! * `0048 011a 01d9` (template/record builders: 1018:2908/294a far
//!   calls + `10f8:0000` cell-selector stores — the Array-class
//!   registration family), `02f0` (1108:0e42/0f3c/0fa8/1486 reader),
//!   `03cc 03fd 044d` (1028:0602/06c4 + 1038:1b7b/1c29 + 1018:2908 —
//!   show/scene glue), `078e` (1028:0e3e + DGROUP 0x4f48/0x4f4a pair
//!   push), `08b6` (11b0:18c9 + 11a8:0e5b + 1098:1ce5 + 10b8:0ec1
//!   sweeps), `0978` (10b8:0f0e), `0b56` (`0bbb/0bad/0b9f` vtable
//!   stores 1018:2908), `0be7` (10c0:0dd0/10c0:1510 + 1020:095b
//!   + 1000:402a — the load/dispose glue the decomp's 0b16 caller
//!   lives in), `126d 14bb` (1020:09c9/0aa1 + 10b8:0ec1 + 11b0:0000 —
//!   the show/save sweep pair), `183e 1897 19ac 1a09` (10e0:18d0/191a/
//!   1963 + 1000:402a/3f8a + 1028:1b9f + 1100:0039/0106 — the ctor
//!   family behind 17ce/1aed).
//! * The vtable/blob band `0x1970-0x19ab` (between the 1897 and 19ac
//!   prologues): far-entry tables whose selector words are the tf=4
//!   kind-2 records (targets 10f8:1970/197c/1988) and whose offset
//!   words are the kind-3 records at 0x1990-0x19a8 (1090:162a/167c/
//!   1777/1795, 1028:198d/1b47, 1100:0039, in-segment 02f0/183e/1920/
//!   1a09/044d/0be7). [`sub_ctor_17ce`] and [`thing_ctor_1aed`] stamp
//!   vtable bases {0x1984} / {0x1978} into this band.
//!
//! # Laws (asm wins; the decomp renders are Ghidra artifacts)
//!
//! * Every body opens `mov ax,0xffff(→DGROUP); inc bp; push bp; mov
//!   bp,sp; push ds; mov ds,ax` + the `FUN_1000_4106` `__stkchk`
//!   prologue with the Borland trace-tag pushes Ghidra folds into its
//!   args (`s_Click_on_the_Theater…_11c0_11b7+9`, `unaff_BP+1`) —
//!   dropped everywhere per the hh16_10a8.rs/hh16_10d0.rs law.
//! * [`thing_ctor_1aed`]'s `push 0 / push 0xffff` arg pair is the far
//!   constant 1040:0348 (kind-2 tf=4 src 0x1b6c patches the selector,
//!   kind-5 src 0x1b6f patches the offset 0x0348) — the decomp's
//!   `FUN_1000_3cc8(0x348, s_You_can_view…, 0x10, param_2, 0x215)`
//!   render garbles the far template argument; raw immediates win.
//! * The `mov word [bp-0x18], 0xe/6` try-flag writes and the
//!   `mov ss:[0x14], [bp-0x24]` epilogue (local never written) are
//!   never-initialized Borland exception-state plumbing — not modeled,
//!   per the hh16_1080.rs:80-82 / seg1070.rs:54 laws. The
//!   `inc dword ss:[0x10]` allocation tally IS modeled
//!   ([`Seg10f8Api::counter_add`]; seg1170_1028.rs:166 law).
//! * [`visible_06e2`]'s compares: the outer list index is signed
//!   (`cmp di,5 / jl`), the inner item index is `movsx`-extended then
//!   compared UNSIGNED (`cmp eax, es:[bx+4] / jb`).
//! * [`field_0b16`] loads the full dword (`mov eax, es:[bx+4]`) but
//!   only ax is the return contract (the decomp's `undefined2`; dx
//!   still carries the list segment — not part of the contract).
//!
//! **Status: unwired infrastructure** — zero render delta (nothing
//! outside this module's tests consumes it;
//! `Seg1128Host::query_10f8_06e2` in seg1098_1128.rs:277-279 is the
//! pre-existing caller seam this body's law satisfies).

use crate::maint::{Far, DGROUP_SEG};

/// Runtime selector of the seg-10f8 NE entry (cite label; the value the
/// tf=4 kind-2 fixups store into the vtable seg words at load).
pub const SEL_10F8: u16 = 0x10f8;

/// Runtime selector of the seg-1040 NE entry (cite label; the far
/// template constant 1040:0348 pushed to [`Seg10f8Api::fill_1000_3cc8`]).
pub const SEL_1040: u16 = 0x1040;

/// DGROUP offset of the out-of-memory message the 1aed guard raises
/// (the decomp's `s_Out_of_memory__11c0_2285`, main16_raw.c:19379).
pub const OUT_OF_MEMORY_MSG: u16 = 0x2285;

/// The vtable base [`sub_ctor_17ce`] stamps (raw asm immediate,
/// `26 c7 07 84 19` @0x1811; a blob in the 0x1970-0x19ab band).
pub const VTBL_SUB_1984: u16 = 0x1984;

/// The vtable base [`thing_ctor_1aed`] stamps (raw asm immediate,
/// `26 c7 07 78 19` @0x1b45).
pub const VTBL_THING_1978: u16 = 0x1978;

/// Host seam for the ported bodies: far memory plus the exact
/// pushed-arg shapes the bodies call out to (one method per frame).
pub trait Seg10f8Api {
    // ── far memory (fault-guarded; `None` = the binary faults) ──
    fn far_byte_read(&mut self, at: Far) -> Option<u8>;
    fn far_word_read(&mut self, at: Far) -> Option<u16>;
    fn far_dword_read(&mut self, at: Far) -> Option<u32>;
    fn far_word_write(&mut self, at: Far, v: u16);
    fn far_dword_write(&mut self, at: Far, v: u32);
    fn far_byte_write(&mut self, at: Far, v: u8);

    // ── the landed 10f8 Array-index law (main16_raw.c:19335-19353) ──
    /// `FUN_10f8_1aab(arr: far, i: dword) -> dx:ax` — Array::index:
    /// raises (`FUN_10e0_1a6d`) when the dword at arr+4 <= i, else the
    /// element far `(dword at arr+8) + i*0x10` (16-byte elements).
    fn index_10f8_1aab(&mut self, arr: Far, i: u32) -> Far;
    /// `FUN_10b8_0ec1(list: far, i: dword) -> dx:ax` — item fetch from
    /// a things-list record; 0:0 = the null item.
    fn item_10b8_0ec1(&mut self, list: Far, i: u32) -> Far;

    // ── seg-1000 RTL ──
    /// `FUN_1000_402a(bytes) -> dx:ax` — far-heap alloc (seg1170_1028
    /// law); `None` = the 0:0 failure return.
    fn alloc_402a(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_4080(bytes) -> dx:ax` — far-heap alloc, 4080 variant
    /// (asm 0x1b51); `None` = the 0:0 failure return.
    fn alloc_4080(&mut self, size: u16) -> Option<Far>;
    /// `FUN_1000_3cc8(h: far, 0x10, n: dword, 0x215, tmpl: far)` — the
    /// 5-arg fill (asm 0x1b6b-0x1b88, 0x10-byte cleanup).
    fn fill_1000_3cc8(&mut self, h: Far, w: u16, n: u32, tag: u16, tmpl: Far);

    // ── cross-segment calls ──
    /// `FUN_10e0_18d0(p: far)` — the sub-object init (asm 0x1800).
    fn init_10e0_18d0(&mut self, p: Far);
    /// `FUN_1190_00be(p: far, v: dword)` — the thing registry init
    /// (asm 0x1b31).
    fn registry_1190_00be(&mut self, p: Far, v: u32);
    /// `FUN_11b0_0000(ax=module selector, bx=descriptor)` — the Borland
    /// instance-table registration (seg1170_1028.rs:176 law; asm
    /// 0x1aff-0x1b09 with ax=SEL_10F8, bx=0x19cf).
    fn registry_11b0_0000(&mut self, ax: u16, bx: u16);
    /// `FUN_10e0_1a6d(msg: far)` — the guard raise (seg1170_1028.rs:205
    /// law; asm 0x1bae-0x1bb7).
    fn raise_10e0_1a6d(&mut self, msg: Far);

    // ── the ss:0x10 allocation tally (seg1170_1028.rs:166 law) ──
    fn counter_add(&mut self, delta: i32);

    // ── wave-34 unemitted-band callees (asm cite per method) ──
    /// `FUN_1108_0xe42(place, cstr: far)` — the from-NUL-string ctor
    /// (asm 0x014d/0x0206/0x0c52/0x0ce2; landed twin
    /// crate::seg1108::FUN_1108_0e42 — its second arg is the far
    /// text pushed as a raw pair).
    fn string_ctor_e42_1108(&mut self, _place: Far, _cstr: Far) {}
    /// `FUN_1108_0xfa8(this, other) -> dx:ax` — the copy ctor (asm
    /// 0x0075/0x009d; landed twin crate::seg1108::FUN_1108_0fa8).
    fn string_copy_fa8_1108(&mut self, this: Far, _other: Far) -> Far {
        this
    }
    /// `FUN_1108_0x1486(this, other) -> dx:ax` — append (asm
    /// 0x008d/0x0c69/0x0cb9/0x0cf9; landed twin).
    fn string_append_1486_1108(&mut self, this: Far, _other: Far) -> Far {
        this
    }
    /// `FUN_1108_0x10a6(dst, src)` — assign (asm 0x0c14; landed twin).
    fn string_assign_10a6_1108(&mut self, _dst: Far, _src: Far) {}
    /// `FUN_1108_0xf3c(this, mode)` — dtor, mode 2 (asm 0x00b9/0x0178/
    /// 0x0237/0x05e5/0x0ccc/0x0d08; landed twin).
    fn string_dtor_f3c_1108(&mut self, _this: Far, _mode: u16) {}
    /// `FUN_1108_0x15e2(buf, cap: dword, pos: dword) -> dx:ax` — the
    /// bounded char fetch (asm 0x0482/0x04a7/0x04c9/0x04eb/0x05bb/
    /// 0x0614).
    fn str_at_15e2_1108(&mut self, _buf: Far, _cap: u32, _pos: u32) -> u32 {
        0
    }
    /// `FUN_1108_0x1d6a(dst, src, from: dword, to: dword)` — the
    /// substring copy (asm 0x0536).
    fn substr_1d6a_1108(&mut self, _dst: Far, _src: Far, _from: u32, _to: u32) {}
    /// `FUN_1108_0x14fa(dst, src)` — the string copy ctor variant
    /// (asm 0x0547).
    fn string_copy_14fa_1108(&mut self, _dst: Far, _src: Far) {}
    /// `FUN_10c0_0x163a(name: far) -> dx:ax` — the prefs-engine
    /// record find (asm 0x0554).
    fn find_10c0_163a(&mut self, _name: Far) -> Far {
        Far::NULL
    }
    /// `FUN_1020_0x95b(elem, rec)` — the two-arg bind (asm 0x0599/
    /// 0x147a/0x16ce).
    fn bind_1020_95b(&mut self, _elem: Far, _rec: Far) {}
    /// `FUN_1020_0x9c9(list, item, idx: dword)` — the insert-at (asm
    /// 0x1438/0x16fe).
    fn insert_1020_9c9(&mut self, _list: Far, _item: Far, _idx: u32) {}
    /// `FUN_1020_0xaa1(list, idx: dword) -> dx:ax` — the remove-at
    /// (asm 0x1327/0x13ad/0x1698).
    fn remove_1020_aa1(&mut self, _list: Far, _idx: u32) -> Far {
        Far::NULL
    }
    /// `FUN_1100_0x39(at, 2)` — the array dispose (asm 0x0383).
    fn dispose_1100_39(&mut self, _at: Far, _mode: u16) {}
    /// `FUN_1100_0x136b(at, 2)` — the array dispose variant (asm
    /// 0x05f4).
    fn dispose_1100_136b(&mut self, _at: Far, _mode: u16) {}
    /// `FUN_1090_0x1596(this, 0)` — the scene drop (asm 0x03a7).
    fn scene_drop_1090_1596(&mut self, _this: Far, _mode: u16) {}
    /// the element virtual dtor `lcall es:[bx+4]` on the deref'd
    /// vptr (asm 0x0352/0x0370).
    fn vfree_4(&mut self, _obj: Far) {}
    /// the `[0x4f48]`/`[0x4f4a]` DGROUP record-DB far pair (asm
    /// 0x03e4/0x0413/0x07a8).
    fn db_pair(&mut self) -> Far {
        Far::NULL
    }
    /// `FUN_1028_0x602(db, kind: dword) -> ax` — the count (asm
    /// 0x03e8).
    fn db_query_1028_602(&mut self, _db: Far, _kind: u16) -> u16 {
        0
    }
    /// `FUN_1028_0x6c4(db, x, kind: dword)` — the fetch (asm 0x041b).
    fn db_fetch_1028_6c4(&mut self, _db: Far, _x: u16, _kind: u16) {}
    /// `FUN_1028_0xe3e(db, w, kind: dword)` — the scene glue (asm
    /// 0x07b0).
    fn db_scene_1028_e3e(&mut self, _db: Far, _w: u16, _kind: u16) {}
    /// `FUN_10b8_0xf0e(list, i: dword) -> dx:ax` — the 0x27-list
    /// record fetch (asm 0x09ba).
    fn list_fetch_10b8_f0e(&mut self, _list: Far, _i: u32) -> Far {
        Far::NULL
    }
    /// the engine +0x54c `Error: '%s'` slot, no varargs (asm
    /// 0x098e/0x0960-vari/0x0a13).
    fn error_54c_0(&mut self, _fmt: Far) {}
    /// the +0x54c slot with two word varargs (asm 0x0936-0x0945:
    /// callee +0xa = di, +0xc = si).
    fn error_54c_2(&mut self, _fmt: Far, _a: u16, _b: u16) {}
    /// the +0x54c slot with four dword varargs (asm 0x09cb-0x09fd:
    /// callee +0xa i, +0xe [rec+8], +0x12 [rec+8]+[rec+4]-1, +0x16
    /// [rec+4]).
    fn error_54c_4d(&mut self, _fmt: Far, _i: u32, _w: u32, _sum: u32, _len: u32) {}
    /// `FUN_1000_3f8a(ptr)` — the far free (asm 0x03bb/0x188a/0x1a94).
    fn far_free_3f8a(&mut self, _p: Far) {}
    /// `FUN_10c0_0x1510(dst, rec)` — the prefs-engine name fetch into
    /// the local (asm 0x0ca7).
    fn find_name_10c0_1510(&mut self, _dst: Far, _rec: Far) {}
    /// `FUN_11b0_0x30b(rec, 0) -> ax` — the registry release; the
    /// returned count feeds the tally (asm 0x1352-0x135e).
    fn release_11b0_30b(&mut self, _rec: Far, _arg: u16) -> u16 {
        0
    }
    /// the record virtual dtor `lcall es:[bx]` with mode 3 (asm
    /// 0x1369-0x137a).
    fn vdtor_0(&mut self, _rec: Far, _mode: u16) {}
    /// `FUN_1000_0x3bea(tmpl: far, a: 0x1d, b: 0, c: 0x10, h: dword)`
    /// — the thing-buffer release (asm 0x1a56-0x1a70; the k2 tf=4
    /// pair carries the 1040:0x235 template).
    fn release_1000_3bea(&mut self, _tmpl: Far, _a: u16, _b: u16, _c: u16, _h: u32) {}
    /// `FUN_1190_0122(p, 0)` — the streamable base dtor (asm 0x1a80;
    /// landed twin crate::seg1190_11b0::sub_dtor_0122).
    fn base_dtor_1190_0122(&mut self, _p: Far, _mode: u16) {}
    /// `FUN_10e0_191a(at, 0)` — the +0x18 sub-dtor (asm 0x1876;
    /// landed twin crate::seg10e0).
    fn sub_dtor_10e0_191a(&mut self, _at: Far, _mode: u16) {}
}

// ── helpers ──

/// Same-segment 16-bit offset add (the `add ax,N` never carries into
/// the segment).
fn plus(f: Far, delta: u16) -> Far {
    Far { off: f.off.wrapping_add(delta), seg: f.seg }
}

/// `FUN_10f8_06e2` — poll the five things-lists for any visible item
/// (main16_raw.c:18610-18660; asm 0x06e2-0x078d): the caller-seam shape
/// is `(far p)` (seg1098_1128.rs:274 pushes `es:[bx+0xc]`/`es:[bx+0xa]`
/// then lcalls 10f8:06e2). For each list index di in 0..5 (signed):
/// list = index_10f8_1aab({p+0x17, p.seg}, di) (asm 0x06fe-0x0713);
/// for each item index si while `movsx(si) <u dword[list+4]`:
/// obj = item_10b8_0ec1(list, si) (asm 0x0728-0x0737); when non-null,
/// v = (dword[obj+0x16] != 0) ? byte[far[obj+0x16] + 0x14] : 0
/// (asm 0x0747-0x075f); the first non-zero v returns 1 (asm 0x0765).
/// Returns 0 after all five lists (asm 0x0782).
pub fn visible_06e2(api: &mut dyn Seg10f8Api, p: Far) -> u8 {
    let arr = Far { off: p.off.wrapping_add(0x17), seg: p.seg };
    let mut found = 0u8; // mov byte [bp-3], 0 (asm 0x06f6)
    let mut di: u16 = 0; // xor di,di (asm 0x06fa)
    while di < 5 {
        // cmp di,5 / jl (asm 0x077b-0x077e)
        let list = api.index_10f8_1aab(arr, di as i16 as i32 as u32); // asm 0x06fe-0x0716
        let mut si: u16 = 0; // xor si,si (asm 0x071c)
        loop {
            let sx = si as i16 as i32; // movsx eax, si (asm 0x0720/0x076c)
            let bound = match api.far_dword_read(plus(list, 4)) {
                Some(v) => v,  // cmp eax, dword es:[bx+4] (asm 0x076c-0x0773)
                None => break, // fault-guard: the binary faults on the deref
            };
            if (sx as u32) >= bound {
                break; // jb fails -> fall to 0x77a (asm 0x0778)
            }
            let obj = api.item_10b8_0ec1(list, sx as u32); // asm 0x0720-0x073d
            if (obj.off | obj.seg) != 0 {
                // cmp dword [bp-0xc],0 / je 0x76b (asm 0x0740-0x0745)
                let v = if api.far_dword_read(plus(obj, 0x16)).unwrap_or(0) == 0 {
                    0u8 // je 0x75f -> mov al,0 (asm 0x074a-0x075f)
                } else {
                    // les bx, es:[bx+0x16] (asm 0x0755): the stored far pair
                    let sub = Far {
                        off: api.far_word_read(plus(obj, 0x16)).unwrap_or(0),
                        seg: api.far_word_read(plus(obj, 0x18)).unwrap_or(0),
                    };
                    // mov al, es:[bx+0x14] (asm 0x0759); fault-guard -> 0
                    api.far_byte_read(plus(sub, 0x14)).unwrap_or(0)
                };
                if v != 0 {
                    // mov byte [bp-3],1 / jmp 0x77a (asm 0x0765-0x0769):
                    // the flag latches and the scan CONTINUES through the
                    // remaining lists — the asm never early-returns.
                    found = 1;
                    break;
                }
            }
            si = si.wrapping_add(1); // inc si (asm 0x076b)
        }
        di = di.wrapping_add(1); // 0x77a: inc di
    }
    found // mov al,[bp-3] (asm 0x0782)
}

/// `FUN_10f8_0b16` — the 16-byte-element list field getter
/// (main16_raw.c:18831-18846; asm 0x0b16-0x0b55): list =
/// index_10f8_1aab({p+0x17, p.seg}, movsx(i)) (asm 0x0b28-0x0b3e),
/// then the LOW WORD of the dword at list+4 (asm 0x0b47-0x0b4f loads
/// the full dword into eax; only ax is the return contract).
pub fn field_0b16(api: &mut dyn Seg10f8Api, p: Far, i: u16) -> u16 {
    let arr = Far { off: p.off.wrapping_add(0x17), seg: p.seg };
    let list = api.index_10f8_1aab(arr, i as i16 as i32 as u32); // asm 0x0b28-0x0b44
    match api.far_dword_read(plus(list, 4)) {
        Some(v) => v as u16, // mov eax, dword es:[bx+4] (asm 0x0b4a)
        None => 0,           // fault-guard: the binary faults on the deref
    }
}

/// `FUN_10f8_17ce` — make/initialize the 12-byte sub-object
/// (main16_raw.c:19306-19333; asm 0x17ce-0x183d): when the far arg is
/// 0:0, replace it with alloc_402a(0xc) (asm 0x17e6-0x17f8); a failed
/// alloc returns 0:0 (the tally still increments — 0x182e is the join
/// point). Otherwise init_10e0_18d0(p) (asm 0x1800), stamp the vtable
/// far {VTBL_SUB_1984, SEL_10F8} at +0/+2 (asm 0x180b-0x1815, the seg
/// word is the tf=4 kind-2 record src 0x180f), +4 = a, +8 = b (asm
/// 0x1819-0x182c), counter_add(1) (asm 0x182e), return p.
pub fn sub_ctor_17ce(api: &mut dyn Seg10f8Api, p: Far, a: u32, b: u32) -> Far {
    let mut p = p;
    if (p.off | p.seg) == 0 {
        // cmp dword [bp+6],0 / jne 0x17fa (asm 0x17df-0x17e4)
        match api.alloc_402a(0xc) {
            // push 0xc; lcall 402a (asm 0x17e6-0x17ee)
            Some(q) => p = q,
            None => {
                api.counter_add(1); // inc dword ss:[0x10] (asm 0x182e)
                return Far::NULL;
            }
        }
    }
    api.init_10e0_18d0(p); // asm 0x17fa-0x1807
    api.far_word_write(plus(p, 2), SEL_10F8); // mov word es:[bx+2] (asm 0x180b)
    api.far_word_write(p, VTBL_SUB_1984); // mov word es:[bx], 0x1984 (asm 0x1811)
    api.far_dword_write(plus(p, 4), a); // mov dword es:[bx+4], eax (asm 0x1819)
    api.far_dword_write(plus(p, 8), b); // mov dword es:[bx+8], eax (asm 0x1825)
    api.counter_add(1); // asm 0x182e
    p // mov dx,[bp+8]; mov ax,[bp+6] (asm 0x1834-0x1839)
}

/// `FUN_10f8_1aed` — make/initialize the thing record
/// (main16_raw.c:19355-19394; asm 0x1aed-0x1bd3): registry_11b0_0000
/// (SEL_10F8, 0x19cf) (asm 0x1aff-0x1b09); when the far arg is 0:0,
/// replace it with alloc_402a(0xc) (asm 0x1b11-0x1b25); a failed alloc
/// still tallies and returns 0:0 (0x1bba join). Otherwise
/// registry_1190_00be(p, v) (asm 0x1b27-0x1b38), stamp the vtable far
/// {VTBL_THING_1978, SEL_10F8} at +0/+2 (asm 0x1b39-0x1b48, seg word =
/// tf=4 kind-2 src 0x1b40), alloc_4080(v.lo*16+4) (16-bit shl/add, asm
/// 0x1b47-0x1b58); on success fill_1000_3cc8(h, 0x10, v, 0x215,
/// {0x348, SEL_1040}) (asm 0x1b6b-0x1b88), else h stays 0:0; store h
/// at +8/+0xa (asm 0x1b98-0x1ba2), raise DGROUP:0x2285 when h == 0
/// (asm 0x1ba3-0x1bb7), counter_add(1) (asm 0x1bba), return p.
pub fn thing_ctor_1aed(api: &mut dyn Seg10f8Api, p: Far, v: u32) -> Far {
    let mut p = p;
    api.registry_11b0_0000(SEL_10F8, 0x19cf); // asm 0x1aff-0x1b09
    if (p.off | p.seg) == 0 {
        // cmp dword [bp+6],0 / jne 0x1b27 (asm 0x1b0a-0x1b0f)
        match api.alloc_402a(0xc) {
            // push 0xc; lcall 402a (asm 0x1b11-0x1b19)
            Some(q) => p = q,
            None => {
                api.counter_add(1); // inc dword ss:[0x10] (asm 0x1bba)
                return Far::NULL;
            }
        }
    }
    let vlo = v as u16; // mov ax,[bp+0xa] (asm 0x1b47)
    api.registry_1190_00be(p, v); // asm 0x1b27-0x1b38
    api.far_word_write(plus(p, 2), SEL_10F8); // mov word es:[bx+2] (asm 0x1b3c)
    api.far_word_write(p, VTBL_THING_1978); // mov word es:[bx], 0x1978 (asm 0x1b42)
    let size = vlo.wrapping_shl(4).wrapping_add(4); // shl ax,4; add ax,4 (asm 0x1b4a-0x1b4d)
    let h = api.alloc_4080(size).unwrap_or(Far::NULL); // push ax; lcall 4080 (asm 0x1b50-0x1b58)
    if h != Far::NULL {
        // cmp dword [bp-6],0 / je 0x1b92 (asm 0x1b5f-0x1b64)
        api.fill_1000_3cc8(h, 0x10, v, 0x215, Far { off: 0x348, seg: SEL_1040 });
    }
    api.far_word_write(plus(p, 0xa), h.seg); // mov word es:[bx+0xa], dx (asm 0x1b9b)
    api.far_word_write(plus(p, 8), h.off); // mov word es:[bx+8], ax (asm 0x1b9f)
    if h == Far::NULL {
        // cmp dword es:[bx+8],0 / jne 0x1bba (asm 0x1ba3-0x1bac)
        api.raise_10e0_1a6d(Far { off: OUT_OF_MEMORY_MSG, seg: DGROUP_SEG });
    }
    api.counter_add(1); // asm 0x1bba
    p // mov dx,[bp+8]; mov ax,[bp+6] (asm 0x1bc7-0x1bcc)
}

// ===========================================================================
// Wave-34 unemitted band — 18 asm-only bodies (the fixup-annotated
// disassembly is the spec; the decomp never emitted these). All are
// the scene-template object family's ctor/dtor/sweep mechanics; the
// -Ws instance-thunk registrations (`mov ax,SEL; mov bx,site; lcall
// 11b0:0000`, asm 0x0060/0x0132/0x01f1/0x0465/0x0c01/0x1285/0x14d3/
// 0x1a25/0x1b05), the 1000:4106 stack probes, the [bp-0x24]-family
// exception guard words and the ss:[0x14] spills are omitted per the
// module laws. The retf-adjacent k3 fixups (→1018:0x2908, 1038:0x1b7b,
// 1038:0x1c29, 10f8:0x18c0, 10f8:0x18d1) are -Ws finalization-table
// entries, not code.
// ===========================================================================

/// `FUN_10f8_0048` — the two-arg string-concat ctor (asm 0x0048-
/// 0x00dd; the 1190:01d0 template with the 10f8:0x2a site frame):
/// `tmp = copy(a)` (0xfa8, asm 0x006a-0x007a), `tmp += b` (0x1486,
/// asm 0x0082-0x0092), `dst = copy(tmp)` (0xfa8, asm 0x0095-0x00a2),
/// `dtor(tmp, 2)` (0xf3c, asm 0x00a5-0x00be).
pub fn concat_0048(api: &mut dyn Seg10f8Api, dst: Far, a: Far, b: Far) {
    let tmp = Far { off: 0x12, seg: DGROUP_SEG }; // ss:[bp-0x12] model cell
    let t1 = api.string_copy_fa8_1108(tmp, a);
    let _ = t1;
    let t2 = api.string_append_1486_1108(tmp, b);
    api.string_copy_fa8_1108(dst, t2);
    api.string_dtor_f3c_1108(tmp, 2);
}

/// `FUN_10f8_011a` — the one-arg concat ctor (asm 0x011a-0x019c): `tmp
/// = ctor_e42(cstr a)` (0xe42, asm 0x013c-0x0152), then the NEAR call
/// `0048(dst, tmp, b)` (asm 0x0155-0x0161; the `add sp,8` leaves the
/// `a` pair for the chained frame, modeled as the direct `b` pass).
pub fn concat1_011a(api: &mut dyn Seg10f8Api, dst: Far, a: Far, b: Far) {
    let tmp = Far { off: 0x12, seg: DGROUP_SEG };
    api.string_ctor_e42_1108(tmp, a);
    concat_0048(api, dst, tmp, b);
}

/// `FUN_10f8_01d9` — the two-arg concat ctor (asm 0x01d9-0x025b): `tmp
/// = ctor_e42(cstr b)` (asm 0x01fb-0x020b), then `0048(dst, a, tmp)`
/// (asm 0x020e-0x0220).
pub fn concat2_01d9(api: &mut dyn Seg10f8Api, dst: Far, a: Far, b: Far) {
    let tmp = Far { off: 0x12, seg: DGROUP_SEG };
    api.string_ctor_e42_1108(tmp, b);
    concat_0048(api, dst, a, tmp);
}

/// `FUN_10f8_02f0` — the scene disposer (asm 0x02f0-0x03cb). Tally
/// dec (asm 0x0307); null → done (asm 0x030d-0x0312). Restamp vptr
/// word 0 @+2, tag 0x1990 @+0 (asm 0x0316-0x031f). For di in 0..5
/// (signed, asm 0x0324-0x035d): elem = index_10f8_1aab(p+0x17, di)
/// (asm 0x0328-0x033d), the element virtual dtor `lcall es:[bx+4]`
/// (asm 0x0346-0x0356). Then the virtual dtor on p+0x27 (asm
/// 0x035f-0x0374), `FUN_1100_0x39(p+0x27, 2)` (asm 0x0377-0x0388),
/// `FUN_10f8_1a09(p+0x17, 2)` (asm 0x038b-0x039c), `FUN_1090_0x1596
/// (p, 0)` (asm 0x039f-0x03ac); `mode & 1` → free_3f8a (asm
/// 0x03af-0x03c0).
pub fn scene_dtor_02f0(api: &mut dyn Seg10f8Api, p: Far, mode: u16) {
    api.counter_add(-1);
    if (p.off | p.seg) == 0 {
        return;
    }
    api.far_word_write(plus(p, 2), 0);
    api.far_word_write(p, 0x1990);
    let arr = plus(p, 0x17);
    let mut di: u16 = 0;
    while di < 5 {
        let elem = api.index_10f8_1aab(arr, di as i16 as i32 as u32);
        api.vfree_4(elem);
        di += 1;
    }
    api.vfree_4(plus(p, 0x27));
    api.dispose_1100_39(plus(p, 0x27), 2);
    scene_array_dtor_1a09(api, arr, 2);
    api.scene_drop_1090_1596(p, 0);
    if mode & 1 != 0 {
        api.far_free_3f8a(p);
    }
}

/// `FUN_10f8_03cc` — the DB count (asm 0x03cc-0x03fb): `FUN_1028_0x602
/// (db=[0x4f48]/[0x4f4a], 4) -> ax` (asm 0x03de-0x03ed); returns ax.
pub fn db_count_03cc(api: &mut dyn Seg10f8Api) -> u16 {
    let db = api.db_pair();
    api.db_query_1028_602(db, 4)
}

/// `FUN_10f8_03fd` — the DB fetch (asm 0x03fd-0x0426): `FUN_1028_0x6c4
/// (db, [bp+6], 4)` (asm 0x040e-0x0420).
pub fn db_fetch_03fd(api: &mut dyn Seg10f8Api, x: u16) {
    let db = api.db_pair();
    api.db_fetch_1028_6c4(db, x, 4)
}

/// `FUN_10f8_044d` — the show-script token scanner (asm 0x044d-0x0649).
/// `pos = 0` (asm 0x046a); `r = str_at_15e2(p+4, 0x3c, pos)` (asm
/// 0x0472-0x0487). Loop while `dword[p+8] >u pos` (asm 0x062c-0x0638):
/// r2 = 15e2(p+4, 0x3c, pos+1) (asm 0x0493-0x04ac); r3 = 15e2(p+4,
/// 0x3e, pos+1) (asm 0x04b5-0x04ce); r4 = 15e2(p+4, 0x3e, r3+1) (asm
/// 0x04d7-0x04f0). Paired token (pos+1 == r2 && r3+1 == r4, asm
/// 0x04f9-0x0511): substr_1d6a(&t1, p+4, r2+1, r3) (asm 0x051a-0x053b),
/// string_copy_14fa(&t2, &t1) (asm 0x053e-0x054c), rec =
/// find_10c0_163a(&t2) (asm 0x054f-0x055f), elem = index_10f8_1aab
/// (p+0x17, movsx word[rec+0x14]) (asm 0x0562-0x057c), bind_1020_95b
/// (elem, rec) (asm 0x058d-0x059e), pos = r4+1 (asm 0x05a1-0x05a7),
/// r = 15e2(p+4, 0x3c, pos) (asm 0x05ab-0x05c6); `r == -1` → pos =
/// dword[p+8] + 1 (asm 0x05c9-0x05dc); dispose t2 (0xf3c, asm
/// 0x05de-0x05ea) and t1 (1100:0x136b, asm 0x05ed-0x05f9). Mismatch
/// arm (asm 0x0600-0x0622): r = 15e2(p+4, 0x3c, r3+1). Unpaired arm
/// (asm 0x0624-0x0628): pos = r2. Returns void.
pub fn token_scan_044d(api: &mut dyn Seg10f8Api, p: Far) {
    let s = plus(p, 4);
    let mut pos: u32 = 0;
    let mut r = api.str_at_15e2_1108(s, 0x3c, pos);
    loop {
        let bound = api.far_dword_read(plus(p, 8)).unwrap_or(0);
        if bound <= pos {
            break;
        }
        let r2 = api.str_at_15e2_1108(s, 0x3c, pos.wrapping_add(1));
        let r3 = api.str_at_15e2_1108(s, 0x3e, pos.wrapping_add(1));
        let r4 = api.str_at_15e2_1108(s, 0x3e, r3.wrapping_add(1));
        if pos.wrapping_add(1) == r2 && r3.wrapping_add(1) == r4 {
            let t1 = Far { off: 0x16, seg: DGROUP_SEG }; // ss:[bp-0x16] model cell
            let t2 = Far { off: 0x26, seg: DGROUP_SEG }; // ss:[bp-0x26]
            api.substr_1d6a_1108(t1, s, r2.wrapping_add(1), r3);
            api.string_copy_14fa_1108(t2, t1);
            let rec = api.find_10c0_163a(t2);
            let which = api.far_word_read(plus(rec, 0x14)).unwrap_or(0) as i16 as i32 as u32;
            let elem = api.index_10f8_1aab(plus(p, 0x17), which);
            api.bind_1020_95b(elem, rec);
            pos = r4.wrapping_add(1);
            r = api.str_at_15e2_1108(s, 0x3c, pos);
            if r == 0xffff_ffff {
                pos = bound.wrapping_add(1);
            }
            api.string_dtor_f3c_1108(t2, 2);
            api.dispose_1100_136b(t1, 2);
        } else if r3.wrapping_add(1) != r4 {
            r = api.str_at_15e2_1108(s, 0x3c, r3.wrapping_add(1));
            pos = r;
        } else {
            pos = r2;
        }
        let _ = r;
    }
}

/// `FUN_10f8_064a` — SEPARATELY PORTED (fade.rs:24-26 cites the landed
/// seam; the wave-34 re-disassembly confirms it: the five-list sweep
/// clearing the `+0x14` visible flags, asm 0x064a-0x06e1).
///
/// `FUN_10f8_078e` — the scene DB glue (asm 0x078e-0x07bb): `FUN_1028_
/// 0xe3e(db, word[p+0x15], 4)` (asm 0x079f-0x07b5).
pub fn db_scene_078e(api: &mut dyn Seg10f8Api, p: Far) {
    let db = api.db_pair();
    let w = api.far_word_read(plus(p, 0x15)).unwrap_or(0);
    api.db_scene_1028_e3e(db, w, 4)
}

/// `FUN_10f8_08b6` — the visible-flag error sweep (asm 0x08b6-0x0977).
/// For di in 0..5 (asm 0x08ca-0x095b): list = index_10f8_1aab(p+0x17,
/// di) (asm 0x08cf-0x08e4); for si <u dword[list+4] (asm 0x0949-0x0955):
/// rec = item_10b8_0ec1(list, si) (asm 0x08f1-0x0908); when rec != 0
/// and dword[rec+0x16] != 0 (asm 0x0911-0x0921): flag =
/// byte[far[rec+0x16] + 0x14] else 0 (asm 0x0923-0x0932); flag != 0 →
/// the +0x54c error print (fmt DGROUP:0x2200, di, si — asm 0x0936-
/// 0x0945). After all lists: the +0x54c print of DGROUP:0x221d (asm
/// 0x095f-0x096c).
pub fn flag_error_sweep_08b6(api: &mut dyn Seg10f8Api, p: Far) {
    let arr = plus(p, 0x17);
    let mut di: u16 = 0;
    while di < 5 {
        let list = api.index_10f8_1aab(arr, di as i16 as i32 as u32);
        let mut si: u16 = 0;
        loop {
            let sx = si as i16 as i32;
            let bound = api.far_dword_read(plus(list, 4)).unwrap_or(0);
            if (sx as u32) >= bound {
                break;
            }
            let rec = api.item_10b8_0ec1(list, sx as u32);
            if (rec.off | rec.seg) != 0 && api.far_dword_read(plus(rec, 0x16)).unwrap_or(0) != 0 {
                let sub = Far {
                    off: api.far_word_read(plus(rec, 0x16)).unwrap_or(0),
                    seg: api.far_word_read(plus(rec, 0x18)).unwrap_or(0),
                };
                let flag = api.far_byte_read(plus(sub, 0x14)).unwrap_or(0);
                if flag != 0 {
                    api.error_54c_2(Far { off: 0x2200, seg: DGROUP_SEG }, di, si);
                }
            }
            si += 1;
        }
        di += 1;
    }
    api.error_54c_0(Far { off: 0x221d, seg: DGROUP_SEG });
}

/// `FUN_10f8_0978` — the 0x27-list report (asm 0x0978-0x0a28): the
/// +0x54c header print DGROUP:0x2220 (asm 0x098a-0x0997); for i <u
/// dword[p+0x2b] (asm 0x0a04-0x0a10): rec = list_fetch_10b8_f0e(p+
/// 0x27, i) (asm 0x09a4-0x09bf); the +0x54c row print DGROUP:0x2229
/// with (i, dword[rec+8], dword[rec+8]+dword[rec+4]-1, dword[rec+4])
/// (asm 0x09c8-0x09fd). Tail print DGROUP:0x2252 (asm 0x0a12-0x0a1f).
pub fn list_report_0978(api: &mut dyn Seg10f8Api, p: Far) {
    api.error_54c_0(Far { off: 0x2220, seg: DGROUP_SEG });
    let list = plus(p, 0x27);
    let mut i: u32 = 0;
    loop {
        let bound = api.far_dword_read(plus(p, 0x2b)).unwrap_or(0);
        if bound <= i {
            break;
        }
        let rec = api.list_fetch_10b8_f0e(list, i);
        let len = api.far_dword_read(plus(rec, 4)).unwrap_or(0);
        let start = api.far_dword_read(plus(rec, 8)).unwrap_or(0);
        api.error_54c_4d(
            Far { off: 0x2229, seg: DGROUP_SEG },
            i,
            start,
            start.wrapping_add(len).wrapping_sub(1),
            len,
        );
        i += 1;
    }
    api.error_54c_0(Far { off: 0x2252, seg: DGROUP_SEG });
}

/// `FUN_10f8_0b56` — the +0x1e timeline patch (asm 0x0b56-0x0b9e): `r
/// = FUN_10f8_126d(a, dword[b+0x1a])` (asm 0x0b68-0x0b7b); `dword[b+
/// 0x1e] = r` (asm 0x0b84-0x0b93); returns dx:ax = r.
pub fn timeline_patch_0b56(api: &mut dyn Seg10f8Api, a: Far, b: Far) -> u32 {
    let dt = api.far_dword_read(plus(b, 0x1a)).unwrap_or(0);
    let r = timeline_adjust_126d(api, a, dt);
    api.far_dword_write(plus(b, 0x1e), r);
    r
}

/// `FUN_10f8_0be7` — the load glue (asm 0x0be7-0x0d38): `10a6(p+4,
/// DGROUP:0x2254)` (asm 0x0c06-0x0c19); for di in 0..5: list =
/// index_10f8_1aab(p+0x17, di) (asm 0x0c21-0x0c36); for si <u
/// dword[list+4] (asm 0x0d11-0x0d1d): t1 = ctor_e42(DGROUP:0x225c)
/// (asm 0x0c49-0x0c57), append p+4 (0x1486, asm 0x0c5a-0x0c6e), dtor
/// t1 (0xf3c, asm 0x0c71-0x0c7d); rec = item_10b8_0ec1(list, si) (asm
/// 0x0c86-0x0c9d); t2 = `FUN_10c0_0x1510(rec)` (asm 0x0ca0-0x0cac —
/// the prefs-engine name fetch into the local), append p+4 (asm
/// 0x0caf-0x0cc2), dtor t2 (asm 0x0cc5-0x0cd1); t3 = ctor_e42
/// (DGROUP:0x225f) (asm 0x0cd9-0x0ce7), append p+4 (asm 0x0cea-0x0cfe),
/// dtor t3 (asm 0x0d01-0x0d0d).
pub fn load_glue_0be7(api: &mut dyn Seg10f8Api, p: Far) {
    api.string_assign_10a6_1108(plus(p, 4), Far { off: 0x2254, seg: DGROUP_SEG });
    let arr = plus(p, 0x17);
    let mut di: u16 = 0;
    while di < 5 {
        let list = api.index_10f8_1aab(arr, di as i16 as i32 as u32);
        let mut si: u16 = 0;
        loop {
            let bound = api.far_dword_read(plus(list, 4)).unwrap_or(0);
            if (si as i16 as i32 as u32) >= bound {
                break;
            }
            for lit in [0x225cu16, 0u16, 0x225f] {
                let t = Far { off: 0x12 + lit % 0x20, seg: DGROUP_SEG };
                if lit != 0 {
                    api.string_ctor_e42_1108(t, Far { off: lit, seg: DGROUP_SEG });
                } else {
                    // the middle pass: rec = fetch; t2 = 10c0:0x1510(rec)
                    let rec = api.item_10b8_0ec1(list, si as i16 as i32 as u32);
                    api.find_name_10c0_1510(t, rec);
                }
                api.string_append_1486_1108(plus(p, 4), t);
                api.string_dtor_f3c_1108(t, 2);
            }
            si += 1;
        }
        di += 1;
    }
}

/// `FUN_10f8_126d` — the timeline adjuster on the p+0x27 list (asm
/// 0x126d-0x1496). i = 0 (asm 0x128a); scan rec = item_10b8_0ec1
/// (p+0x27, i) while `dword[p+0x2b] >u i` until `dword[rec+4] >= dt`
/// (asm 0x1294-0x12c8, 0x12cc-0x12d8). Exhausted (`i >= count`, asm
/// 0x12da-0x12e6): out = dword[p+0x23], `dword[p+0x23] += dt` (asm
/// 0x12e8-0x12fb). Else `dword[rec+4] == dt` (asm 0x1303-0x130f):
/// remove_1020_aa1(p+0x27, i) (asm 0x1311-0x132c), out = dword[rec+8]
/// (asm 0x132f-0x1337); rec != 0 → the 11b0:0x30b release (tally += ax,
/// asm 0x134a-0x135e) and the virtual dtor `lcall es:[bx]` with (rec,
/// 3) (asm 0x1369-0x137a). Else `dword[rec+4] > dt` (asm 0x1387-0x1393):
/// remove at i (asm 0x1397-0x13b2), out = dword[rec+8], `rec+8 += dt`,
/// `rec+4 -= dt` (asm 0x13b5-0x13d4), then re-insert: for j < count,
/// r2 = fetch(j); `r2+4 > rec+4` → insert_1020_9c9(p+0x27, rec, j) and
/// stop (asm 0x13e3-0x143d); scan exhaustion → bind_1020_95b(p+0x27,
/// rec) append (asm 0x1462-0x147a). Returns dx:ax = out.
pub fn timeline_adjust_126d(api: &mut dyn Seg10f8Api, p: Far, dt: u32) -> u32 {
    let list = plus(p, 0x27);
    let count = api.far_dword_read(plus(p, 0x2b)).unwrap_or(0);
    let mut i: u32 = 0;
    let mut rec = Far::NULL;
    while count > i {
        rec = api.item_10b8_0ec1(list, i);
        let start = api.far_dword_read(plus(rec, 4)).unwrap_or(0);
        if start >= dt {
            break;
        }
        i += 1;
    }
    if count <= i {
        let out = api.far_dword_read(plus(p, 0x23)).unwrap_or(0);
        api.far_dword_write(plus(p, 0x23), out.wrapping_add(dt));
        return out;
    }
    let start = api.far_dword_read(plus(rec, 4)).unwrap_or(0);
    let _ = api.remove_1020_aa1(list, i);
    if start == dt {
        let out = api.far_dword_read(plus(rec, 8)).unwrap_or(0);
        if (rec.off | rec.seg) != 0 {
            let n = api.release_11b0_30b(rec, 0);
            api.counter_add(n as i32); // movzx; add ss:[0x10] (asm 135a-135e)
            api.vdtor_0(rec, 3);
        }
        out
    } else if start > dt {
        let out = api.far_dword_read(plus(rec, 8)).unwrap_or(0);
        api.far_dword_write(plus(rec, 8), out.wrapping_add(dt));
        api.far_dword_write(plus(rec, 4), start.wrapping_sub(dt));
        let mut j: u32 = 0;
        loop {
            if count <= j {
                api.bind_1020_95b(list, rec);
                break;
            }
            let r2 = api.item_10b8_0ec1(list, j);
            let s2 = api.far_dword_read(plus(r2, 4)).unwrap_or(0);
            if s2 > api.far_dword_read(plus(rec, 4)).unwrap_or(0) {
                api.insert_1020_9c9(list, rec, j);
                break;
            }
            j += 1;
        }
        out
    } else {
        api.bind_1020_95b(list, rec);
        api.far_dword_read(plus(rec, 8)).unwrap_or(0)
    }
}

/// `FUN_10f8_14bb` — the range merge/split (asm 0x14bb-0x1735). `b+0x1e
/// == -1` → done (asm 0x14d8-0x14e1). Phase A — find the touching
/// record: for i < count, rec = item_10b8_0ec1(p+0x27, i) (asm
/// 0x14f4-0x150f): `end = rec+8+rec+4`, `bstart = [b+0x1e]`, `bend =
/// bstart + [b+0x1a]` (asm 0x1518-0x1554); `end == bstart` (asm
/// 0x1558-0x1562) or `rec+8 == bend` (asm 0x1564-0x156c) → merge:
/// `rec+8 == bend` → `rec+8 -= [b+0x1a]` (asm 0x156e-0x1579);
/// `rec+4 += [b+0x1a]` (asm 0x157e-0x1589); flag = 1, stop (asm
/// 0x158e-0x1592). No touch (asm 0x15ae-0x15c0): new = alloc_402a(0xc)
/// (asm 0x15ae-0x15be); ok → thing_ctor_17ce(new, [b+0x1e], [b+0x1a])
/// (asm 0x15c7-0x15e2, `ss:[0x10] -= 2` tally trim omitted);
/// bind_1020_95b(p+0x27, new) (asm 0x1607-0x161c). Phase B — the
/// adjacent insertion sort (asm 0x161f-0x1718): for i < count-1:
/// r1 = fetch(i), r2 = fetch(i+1) (asm 0x162a-0x1670); `r1+4 > r2+4`
/// (asm 0x1677-0x167e): removed = remove_1020_aa1(list, i) (asm
/// 0x1682-0x169d); `i+1 >= count` → bind append (asm 0x16b6-0x16d3)
/// else insert at i+1 (asm 0x16d8-0x16fe). Finally `[b+0x1e] = -1`
/// (asm 0x171c-0x1723).
pub fn range_merge_14bb(api: &mut dyn Seg10f8Api, p: Far, b: Far) {
    let list = plus(p, 0x27);
    let count = api.far_dword_read(plus(p, 0x2b)).unwrap_or(0);
    let bstart = api.far_dword_read(plus(b, 0x1e)).unwrap_or(0);
    if bstart == 0xffff_ffff {
        return;
    }
    let blen = api.far_dword_read(plus(b, 0x1a)).unwrap_or(0);
    let bend = bstart.wrapping_add(blen);
    let mut merged = false;
    let mut i: u32 = 0;
    while count > i {
        let rec = api.item_10b8_0ec1(list, i);
        let start = api.far_dword_read(plus(rec, 8)).unwrap_or(0);
        let len = api.far_dword_read(plus(rec, 4)).unwrap_or(0);
        let end = start.wrapping_add(len);
        if end == bstart || start == bend {
            if start == bend {
                api.far_dword_write(plus(rec, 8), start.wrapping_sub(blen));
            }
            api.far_dword_write(plus(rec, 4), len.wrapping_add(blen));
            merged = true;
            break;
        }
        i += 1;
    }
    if !merged {
        if let Some(new) = api.alloc_402a(0xc) {
            let nb = sub_ctor_17ce(api, new, bstart, blen);
            api.bind_1020_95b(list, nb);
        }
    }
    // Phase B — the adjacent insertion sort
    if count >= 2 {
        let mut i: u32 = 0;
        while count.wrapping_sub(1) > i {
            let r1 = api.item_10b8_0ec1(list, i);
            let r2 = api.item_10b8_0ec1(list, i + 1);
            let k1 = api.far_dword_read(plus(r1, 4)).unwrap_or(0);
            let k2 = api.far_dword_read(plus(r2, 4)).unwrap_or(0);
            if k1 > k2 {
                let removed = api.remove_1020_aa1(list, i);
                if i + 1 >= count {
                    api.bind_1020_95b(list, removed);
                } else {
                    api.insert_1020_9c9(list, removed, i + 1);
                }
            }
            i += 1;
        }
    }
    api.far_dword_write(plus(b, 0x1e), 0xffff_ffff);
}

/// `FUN_10f8_183e` — the 0x1984 sub-object dtor (asm 0x183e-0x1896):
/// tally dec (asm 0x1853); null → done (asm 0x1859-0x185e); restamp
/// vptr word 0 @+2, tag 0x1984 @+0 (asm 0x1860-0x1869);
/// `FUN_10e0_191a(p, 0)` (asm 0x186e-0x187b); `mode & 1` → free_3f8a
/// (asm 0x187e-0x188f).
pub fn sub_dtor_183e(api: &mut dyn Seg10f8Api, p: Far, mode: u16) {
    api.counter_add(-1);
    if (p.off | p.seg) == 0 {
        return;
    }
    api.far_word_write(plus(p, 2), 0);
    api.far_word_write(p, VTBL_SUB_1984);
    api.sub_dtor_10e0_191a(p, 0);
    if mode & 1 != 0 {
        api.far_free_3f8a(p);
    }
}

/// `FUN_10f8_1897` — the +1 word copy (asm 0x1897-0x18bf): `word[b+1]
/// = word[a+1]`... the raw reads: `ax = word[b+1]` ([bp+0xa] is b),
/// `word[a+1] = ax`; returns dx:ax = a.
pub fn word1_copy_1897(api: &mut dyn Seg10f8Api, a: Far, b: Far) -> Far {
    let v = api.far_word_read(plus(b, 1)).unwrap_or(0);
    api.far_word_write(plus(a, 1), v);
    a
}

/// `FUN_10f8_19ac` — bare stack probe (asm 0x19ac-0x19c0) — stub per
/// asm.
pub fn probe_19ac() {}

/// `FUN_10f8_1a09` — the 0x1978 thing-array dtor (asm 0x1a09-0x1aaa):
/// the 11b0:0000 registration with the 10f8:0x19ac site (omitted per
/// module law, asm 0x1a1f-0x1a25); tally dec (asm 0x1a2a); null →
/// done (asm 0x1a30-0x1a35); restamp vptr word 0 @+2, tag 0x1978 @+0
/// (asm 0x1a37-0x1a40); `h = dword[p+8]` (asm 0x1a45-0x1a4d); the
/// 1000:0x3bea release `(0x1040:0x235 far const, 0x1d, 0, 0x10, h)`
/// (asm 0x1a56-0x1a70 — 9 words, the k2 tf=4 pair carries the
/// 1040:0x235 template); the base dtor `FUN_1190_0122(p, 0)` (asm
/// 0x1a78-0x1a85; landed twin crate::seg1190_11b0::sub_dtor_0122);
/// `mode & 1` → free_3f8a (asm 0x1a88-0x1a99).
pub fn scene_array_dtor_1a09(api: &mut dyn Seg10f8Api, p: Far, mode: u16) {
    api.counter_add(-1);
    if (p.off | p.seg) == 0 {
        return;
    }
    api.far_word_write(plus(p, 2), 0);
    api.far_word_write(p, 0x1978);
    let h = api.far_dword_read(plus(p, 8)).unwrap_or(0);
    api.release_1000_3bea(Far { off: 0x235, seg: SEL_1040 }, 0x1d, 0, 0x10, h);
    api.base_dtor_1190_0122(p, 0);
    if mode & 1 != 0 {
        api.far_free_3f8a(p);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;

    /// Byte-granular far memory + recording seams.
    struct Host {
        mem: HashMap<(u16, u16), u8>,
        calls: Vec<String>,
        lists: HashMap<u16, Far>,
        items: HashMap<(u16, u16, u32), Far>,
        next_cell: u16,
        counter: i32,
        // wave-34 scripting
        str_at: Vec<u32>,
        find_answer: Far,
        remove_answer: Far,
        db_answer: u16,
    }
    impl Host {
        fn new() -> Self {
            Self {
                mem: HashMap::new(),
                calls: Vec::new(),
                lists: HashMap::new(),
                items: HashMap::new(),
                next_cell: 0x9000,
                counter: 0,
                str_at: Vec::new(),
                find_answer: Far::NULL,
                remove_answer: Far::NULL,
                db_answer: 0,
            }
        }
        fn dw(&mut self, p: Far, v: u32) {
            self.seed(p, &v.to_le_bytes());
        }
        fn seed(&mut self, p: Far, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.mem.insert((p.seg, p.off + i as u16), b);
            }
        }
        fn read(&self, p: Far, n: usize) -> Vec<u8> {
            (0..n).map(|i| self.mem[&(p.seg, p.off + i as u16)]).collect()
        }
    }
    impl Seg10f8Api for Host {
        fn far_byte_read(&mut self, at: Far) -> Option<u8> {
            self.mem.get(&(at.seg, at.off)).copied()
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            let lo = self.far_byte_read(at)?;
            let hi = self.far_byte_read(plus(at, 1))?;
            Some(u16::from_le_bytes([lo, hi]))
        }
        fn far_dword_read(&mut self, at: Far) -> Option<u32> {
            let lo = self.far_word_read(at)?;
            let hi = self.far_word_read(plus(at, 2))?;
            Some(lo as u32 | ((hi as u32) << 16))
        }
        fn far_word_write(&mut self, at: Far, v: u16) {
            self.seed(at, &v.to_le_bytes());
        }
        fn far_dword_write(&mut self, at: Far, v: u32) {
            self.seed(at, &v.to_le_bytes());
        }
        fn far_byte_write(&mut self, at: Far, v: u8) {
            self.seed(at, &[v]);
        }
        fn index_10f8_1aab(&mut self, arr: Far, i: u32) -> Far {
            let aoff = arr.off;
            self.calls.push(format!("1aab({aoff:#x}, {i:#x})"));
            let bound = self.far_dword_read(plus(arr, 4)).unwrap_or(0);
            if bound <= i {
                self.calls.push("raise(index)".into());
                return Far::NULL;
            }
            let base = self.far_dword_read(plus(arr, 8)).unwrap_or(0);
            Far {
                off: (base as u16).wrapping_add((i.wrapping_mul(0x10)) as u16),
                seg: (base >> 16) as u16,
            }
        }
        fn item_10b8_0ec1(&mut self, list: Far, i: u32) -> Far {
            let loff = list.off;
            self.calls.push(format!("0ec1({loff:#x}, {i:#x})"));
            *self
                .items
                .get(&(list.seg, list.off, i))
                .unwrap_or(&Far::NULL)
        }
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(format!("402a({size:#x})"));
            let f = Far { off: self.next_cell, seg: 0x5 };
            self.next_cell += size;
            Some(f)
        }
        fn alloc_4080(&mut self, size: u16) -> Option<Far> {
            self.calls.push(format!("4080({size:#x})"));
            let f = Far { off: self.next_cell, seg: 0x6 };
            self.next_cell += size;
            Some(f)
        }
        fn fill_1000_3cc8(&mut self, h: Far, w: u16, n: u32, tag: u16, tmpl: Far) {
            let hoff = h.off;
            let tseg = tmpl.seg;
            let toff = tmpl.off;
            self.calls
                .push(format!("3cc8({hoff:#x},{w:#x},{n:#x},{tag:#x},{tseg:#x}:{toff:#x})"));
        }
        fn init_10e0_18d0(&mut self, p: Far) {
            let off = p.off;
            self.calls.push(format!("18d0({off:#x})"));
        }
        fn registry_1190_00be(&mut self, p: Far, v: u32) {
            let off = p.off;
            self.calls.push(format!("00be({off:#x}, {v:#x})"));
        }
        fn registry_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.calls.push(format!("11b0({ax:#06x}, {bx:#x})"));
        }
        fn raise_10e0_1a6d(&mut self, msg: Far) {
            self.calls.push(format!("1a6d({:04x}:{:04x})", msg.seg, msg.off));
        }
        fn counter_add(&mut self, delta: i32) {
            self.counter += delta;
        }
        // ---- wave-34 seams (recording) ----
        fn string_ctor_e42_1108(&mut self, place: Far, cstr: Far) {
            self.calls.push(format!("e42({:#x}, {:04x}:{:04x})", place.off, cstr.seg, cstr.off));
        }
        fn string_copy_fa8_1108(&mut self, this: Far, other: Far) -> Far {
            self.calls.push(format!("fa8({:#x}, {:#x})", this.off, other.off));
            this
        }
        fn string_append_1486_1108(&mut self, this: Far, other: Far) -> Far {
            self.calls.push(format!("1486({:#x}, {:#x})", this.off, other.off));
            this
        }
        fn string_assign_10a6_1108(&mut self, dst: Far, src: Far) {
            self.calls.push(format!("10a6({:#x}, {:04x}:{:04x})", dst.off, src.seg, src.off));
        }
        fn string_dtor_f3c_1108(&mut self, this: Far, mode: u16) {
            self.calls.push(format!("f3c({:#x}, {mode})", this.off));
        }
        fn str_at_15e2_1108(&mut self, _buf: Far, cap: u32, pos: u32) -> u32 {
            let r = self.str_at.remove(0);
            self.calls.push(format!("15e2({cap:#x}, {pos:#x}) -> {r:#x}"));
            r
        }
        fn substr_1d6a_1108(&mut self, dst: Far, src: Far, from: u32, to: u32) {
            self.calls.push(format!("1d6a({:#x}, {:#x}, {from:#x}, {to:#x})", dst.off, src.off));
        }
        fn string_copy_14fa_1108(&mut self, dst: Far, src: Far) {
            self.calls.push(format!("14fa({:#x}, {:#x})", dst.off, src.off));
        }
        fn find_10c0_163a(&mut self, name: Far) -> Far {
            let r = self.find_answer;
            self.calls.push(format!("163a({:#x}) -> {:#x}", name.off, r.off));
            r
        }
        fn find_name_10c0_1510(&mut self, dst: Far, rec: Far) {
            self.calls.push(format!("1510({:#x}, {:#x})", dst.off, rec.off));
        }
        fn bind_1020_95b(&mut self, elem: Far, rec: Far) {
            self.calls.push(format!("095b({:#x}, {:#x})", elem.off, rec.off));
        }
        fn insert_1020_9c9(&mut self, list: Far, item: Far, idx: u32) {
            self.calls.push(format!("09c9({:#x}, {:#x}, {idx})", list.off, item.off));
        }
        fn remove_1020_aa1(&mut self, list: Far, idx: u32) -> Far {
            self.calls.push(format!("0aa1({:#x}, {idx})", list.off));
            self.remove_answer
        }
        fn dispose_1100_39(&mut self, at: Far, mode: u16) {
            self.calls.push(format!("1100_39({:#x}, {mode})", at.off));
        }
        fn dispose_1100_136b(&mut self, at: Far, mode: u16) {
            self.calls.push(format!("1100_136b({:#x}, {mode})", at.off));
        }
        fn scene_drop_1090_1596(&mut self, this: Far, mode: u16) {
            self.calls.push(format!("1596({:#x}, {mode})", this.off));
        }
        fn vfree_4(&mut self, obj: Far) {
            self.calls.push(format!("vfree4({:#x})", obj.off));
        }
        fn db_pair(&mut self) -> Far {
            Far { off: 0x4f48, seg: DGROUP_SEG }
        }
        fn db_query_1028_602(&mut self, db: Far, kind: u16) -> u16 {
            self.calls.push(format!("0602({:#x}, {kind})", db.off));
            self.db_answer
        }
        fn db_fetch_1028_6c4(&mut self, db: Far, x: u16, kind: u16) {
            self.calls.push(format!("06c4({:#x}, {x}, {kind})", db.off));
        }
        fn db_scene_1028_e3e(&mut self, db: Far, w: u16, kind: u16) {
            self.calls.push(format!("0e3e({:#x}, {w}, {kind})", db.off));
        }
        fn list_fetch_10b8_f0e(&mut self, list: Far, i: u32) -> Far {
            self.calls.push(format!("0f0e({:#x}, {i})", list.off));
            self.items.get(&(list.seg, list.off, i)).copied().unwrap_or(Far::NULL)
        }
        fn error_54c_0(&mut self, fmt: Far) {
            self.calls.push(format!("54c({:04x})", fmt.off));
        }
        fn error_54c_2(&mut self, fmt: Far, a: u16, b: u16) {
            self.calls.push(format!("54c({:04x}, {a}, {b})", fmt.off));
        }
        fn error_54c_4d(&mut self, fmt: Far, i: u32, w: u32, sum: u32, len: u32) {
            self.calls.push(format!("54c({:04x}, {i}, {w}, {sum}, {len})", fmt.off));
        }
        fn far_free_3f8a(&mut self, p: Far) {
            self.calls.push(format!("3f8a({:#x})", p.off));
        }
        fn release_11b0_30b(&mut self, rec: Far, arg: u16) -> u16 {
            self.calls.push(format!("030b({:#x}, {arg})", rec.off));
            1
        }
        fn vdtor_0(&mut self, rec: Far, mode: u16) {
            self.calls.push(format!("vdtor0({:#x}, {mode})", rec.off));
        }
        fn release_1000_3bea(&mut self, tmpl: Far, a: u16, b: u16, c: u16, h: u32) {
            self.calls.push(format!("3bea({:04x}, {a}, {b}, {c}, {h:#x})", tmpl.off));
        }
        fn base_dtor_1190_0122(&mut self, p: Far, mode: u16) {
            self.calls.push(format!("0122({:#x}, {mode})", p.off));
        }
        fn sub_dtor_10e0_191a(&mut self, at: Far, mode: u16) {
            self.calls.push(format!("191a({:#x}, {mode})", at.off));
        }
    }

    #[test]
    fn visible_06e2_finds_visible_item() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 0x2 };
        // The array at p+0x17: bound 5, base far 0x0002:0x6000 →
        // list_i = 2:(0x6000 + i*0x10).
        h.seed(plus(p, 0x17), &{
            let mut b = vec![0u8; 16];
            b[4..8].copy_from_slice(&5u32.to_le_bytes());
            b[8..12].copy_from_slice(&0x0002_6000u32.to_le_bytes());
            b
        });
        // List 1: bound dword at +4 (asm cmp eax, es:[bx+4]); item 1 = obj.
        let list1 = Far { off: 0x6010, seg: 0x2 };
        h.lists.insert(1, list1);
        h.seed(plus(list1, 4), &2u32.to_le_bytes());
        let obj = Far { off: 0x7000, seg: 0x3 };
        h.items.insert((0x2, 0x6010, 1), obj);
        // obj+0x16 -> sub far 0x8000:0x4; sub+0x14 = 1 (visible).
        h.seed(plus(obj, 0x16), &[0x04, 0x80, 0x04, 0x00]); // far {0x8004, 0x4}
        h.seed(Far { off: 0x8018, seg: 0x4 }, &[1]);
        assert_eq!(visible_06e2(&mut h, p), 1);
        // list 0 scanned first (0 items), then list 1 item 1.
        assert_eq!(h.calls[0], "1aab(0x1017, 0x0)");
        assert_eq!(h.calls[1], "1aab(0x1017, 0x1)");
        assert!(h.calls.contains(&"0ec1(0x6010, 0x1)".to_string()));
    }

    #[test]
    fn visible_06e2_all_hidden_returns_zero() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 0x2 };
        h.seed(plus(p, 0x17), &{
            let mut b = vec![0u8; 16];
            b[4..8].copy_from_slice(&5u32.to_le_bytes());
            b[8..12].copy_from_slice(&0x6000u32.to_le_bytes());
            b
        });
        let list0 = Far { off: 0x6000, seg: 0x2 };
        h.seed(list0, &1u32.to_le_bytes());
        let obj = Far { off: 0x7000, seg: 0x3 };
        h.items.insert((0x2, 0x6000, 0), obj);
        // sub+0x14 = 0 (hidden).
        h.seed(plus(obj, 0x16), &[0x04, 0x80, 0x04, 0x00]); // far {0x8004, 0x4}
        h.seed(Far { off: 0x8018, seg: 0x4 }, &[0]);
        assert_eq!(visible_06e2(&mut h, p), 0);
    }

    #[test]
    fn field_0b16_returns_low_word() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 0x2 };
        h.seed(plus(p, 0x17), &{
            let mut b = vec![0u8; 16];
            b[4..8].copy_from_slice(&1u32.to_le_bytes());
            // base far = 0x0002:0x5000 → list0 (2:0x5000)
            b[8..12].copy_from_slice(&0x0002_5000u32.to_le_bytes());
            b
        });
        let list0 = Far { off: 0x5000, seg: 0x2 };
        h.seed(plus(list0, 4), &0x12345678u32.to_le_bytes());
        assert_eq!(field_0b16(&mut h, p, 0), 0x5678);
        assert_eq!(h.calls, vec!["1aab(0x1017, 0x0)"]);
    }

    #[test]
    fn sub_ctor_17ce_stamps_vtable_and_fields() {
        let mut h = Host::new();
        let p = Far { off: 0x2000, seg: 0x2 };
        let ret = sub_ctor_17ce(&mut h, p, 0xdead_beef, 0x11223344);
        assert_eq!(ret, p);
        assert_eq!(h.calls, vec!["18d0(0x2000)"]);
        assert_eq!(h.read(p, 2), VTBL_SUB_1984.to_le_bytes());
        assert_eq!(h.read(plus(p, 2), 2), SEL_10F8.to_le_bytes());
        assert_eq!(h.read(plus(p, 4), 4), 0xdead_beefu32.to_le_bytes());
        assert_eq!(h.read(plus(p, 8), 4), 0x11223344u32.to_le_bytes());
        assert_eq!(h.counter, 1);
    }

    #[test]
    fn sub_ctor_17ce_allocates_when_null() {
        let mut h = Host::new();
        let ret = sub_ctor_17ce(&mut h, Far::NULL, 7, 9);
        assert_eq!(h.calls, vec!["402a(0xc)", "18d0(0x9000)"]);
        assert_eq!(ret, Far { off: 0x9000, seg: 0x5 });
        assert_eq!(h.counter, 1);
    }

    #[test]
    fn thing_ctor_1aed_full_flow() {
        let mut h = Host::new();
        let p = Far { off: 0x2000, seg: 0x2 };
        let ret = thing_ctor_1aed(&mut h, p, 3);
        assert_eq!(ret, p);
        assert_eq!(
            h.calls,
            vec![
                "11b0(0x10f8, 0x19cf)".to_string(),
                "00be(0x2000, 0x3)".to_string(),
                "4080(0x34)".to_string(), // 3*16+4
                "3cc8(0x9000,0x10,0x3,0x215,0x1040:0x348)".to_string(),
            ]
        );
        assert_eq!(h.read(p, 2), VTBL_THING_1978.to_le_bytes());
        assert_eq!(h.read(plus(p, 2), 2), SEL_10F8.to_le_bytes());
        // +8 = the h far pair (0x9000, seg 0x6).
        assert_eq!(h.read(plus(p, 8), 4), {
            let mut b = 0x9000u16.to_le_bytes().to_vec();
            b.extend_from_slice(&0x6u16.to_le_bytes());
            b
        });
        assert_eq!(h.counter, 1);
    }

    #[test]
    fn thing_ctor_1aed_null_fill_raises() {
        let mut h2 = Fail4080 { inner: Host::new() };
        let p = Far { off: 0x2000, seg: 0x2 };
        let ret = thing_ctor_1aed(&mut h2, p, 2);
        assert_eq!(ret, p);
        assert_eq!(h2.inner.read(plus(p, 8), 4), 0u32.to_le_bytes());
        assert_eq!(h2.inner.calls.last(), Some(&"1a6d(11c0:2285)".to_string()));
        // No 3cc8 on the failed fill.
        assert!(!h2.inner.calls.iter().any(|c| c.starts_with("3cc8(")));
        assert_eq!(h2.inner.counter, 1);
    }

    struct Fail4080 {
        inner: Host,
    }
    impl Seg10f8Api for Fail4080 {
        fn far_byte_read(&mut self, at: Far) -> Option<u8> {
            self.inner.far_byte_read(at)
        }
        fn far_word_read(&mut self, at: Far) -> Option<u16> {
            self.inner.far_word_read(at)
        }
        fn far_dword_read(&mut self, at: Far) -> Option<u32> {
            self.inner.far_dword_read(at)
        }
        fn far_word_write(&mut self, at: Far, v: u16) {
            self.inner.far_word_write(at, v)
        }
        fn far_dword_write(&mut self, at: Far, v: u32) {
            self.inner.far_dword_write(at, v)
        }
        fn far_byte_write(&mut self, at: Far, v: u8) {
            self.inner.far_byte_write(at, v)
        }
        fn index_10f8_1aab(&mut self, arr: Far, i: u32) -> Far {
            self.inner.index_10f8_1aab(arr, i)
        }
        fn item_10b8_0ec1(&mut self, list: Far, i: u32) -> Far {
            self.inner.item_10b8_0ec1(list, i)
        }
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.inner.alloc_402a(size)
        }
        fn alloc_4080(&mut self, _size: u16) -> Option<Far> {
            self.inner.calls.push("4080(fail)".into());
            None
        }
        fn fill_1000_3cc8(&mut self, h: Far, w: u16, n: u32, tag: u16, tmpl: Far) {
            self.inner.fill_1000_3cc8(h, w, n, tag, tmpl)
        }
        fn init_10e0_18d0(&mut self, p: Far) {
            self.inner.init_10e0_18d0(p)
        }
        fn registry_1190_00be(&mut self, p: Far, v: u32) {
            self.inner.registry_1190_00be(p, v)
        }
        fn registry_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.inner.registry_11b0_0000(ax, bx)
        }
        fn raise_10e0_1a6d(&mut self, msg: Far) {
            self.inner.raise_10e0_1a6d(msg)
        }
        fn counter_add(&mut self, delta: i32) {
            self.inner.counter_add(delta)
        }
    }

    // ===========================================================================
    // Wave-34 unemitted-band tests
    // ===========================================================================

    #[test]
    fn concat_0048_copy_append_copy_dtor_order() {
        let mut h = Host::new();
        concat_0048(&mut h, Far { off: 0x100, seg: 2 }, Far { off: 0x200, seg: 2 }, Far { off: 0x300, seg: 2 });
        // tmp = the model cell 0x12 (ss:[bp-0x12] law)
        assert_eq!(
            h.calls,
            vec!["fa8(0x12, 0x200)", "1486(0x12, 0x300)", "fa8(0x100, 0x12)", "f3c(0x12, 2)"]
        );
    }

    #[test]
    fn concat1_011a_and_concat2_01d9_seed_the_temp() {
        let mut h = Host::new();
        concat1_011a(&mut h, Far { off: 1, seg: 2 }, Far { off: 5, seg: 6 }, Far { off: 7, seg: 8 });
        assert_eq!(h.calls[0], "e42(0x12, 0006:0005)");
        assert_eq!(h.calls.len(), 5); // e42 + the 0048 family
        let mut h = Host::new();
        concat2_01d9(&mut h, Far { off: 1, seg: 2 }, Far { off: 5, seg: 6 }, Far { off: 7, seg: 8 });
        assert_eq!(h.calls[0], "e42(0x12, 0008:0007)");
        // 0048(dst, a, tmp): the FIRST fa8 copies a
        assert_eq!(h.calls[1], "fa8(0x12, 0x5)");
    }

    #[test]
    fn scene_dtor_02f0_restamps_sweeps_and_frees() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        // the p+0x17 array: bound 2, elements resolve through items
        h.dw(plus(p, 0x17), 0); // +0 tag
        h.dw(plus(p, 0x1b), 2); // +4 bound
        h.dw(plus(p, 0x1f), 0x6000); // +8 base.lo
        h.counter = 5;
        scene_dtor_02f0(&mut h, p, 1);
        // two decs: the 02f0 prologue (asm 0307) AND the 1a09 tail it
        // calls (asm 1a2a)
        assert_eq!(h.counter, 3);
        assert_eq!(h.read(p, 2), vec![0x90, 0x19]); // tag 0x1990 @+0
        assert_eq!(h.read(plus(p, 2), 2), vec![0, 0]); // vptr word 0 @+2
        // five per-di virtual arms (the raised ones pass NULL) + the p+0x27 arm
        assert_eq!(h.calls.iter().filter(|c| c.starts_with("vfree4")).count(), 6);
        assert!(h.calls.contains(&"1100_39(0x1027, 2)".to_string())); // the p+0x27 dispose
        assert!(h.calls.contains(&"1596(0x1000, 0)".to_string()));
        assert!(h.calls.contains(&"3f8a(0x1000)".to_string())); // mode & 1
        // null: tally only
        let mut h = Host::new();
        h.counter = 9;
        scene_dtor_02f0(&mut h, Far::NULL, 1);
        assert_eq!(h.counter, 8);
        assert!(h.calls.is_empty());
    }

    #[test]
    fn db_wrappers_03cc_03fd_078e() {
        let mut h = Host::new();
        h.db_answer = 20;
        assert_eq!(db_count_03cc(&mut h), 20);
        assert_eq!(h.calls, vec!["0602(0x4f48, 4)"]);
        let mut h = Host::new();
        db_fetch_03fd(&mut h, 0x77);
        assert_eq!(h.calls, vec!["06c4(0x4f48, 119, 4)"]);
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.seed(plus(p, 0x15), &[0x42, 0]);
        db_scene_078e(&mut h, p);
        assert_eq!(h.calls, vec!["0e3e(0x4f48, 66, 4)"]);
    }

    #[test]
    fn token_scan_044d_paired_token_pipeline() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 4), 0); // the script string (only addressed)
        h.dw(plus(p, 8), 1); // one pass: dword[p+8] = 1
        h.dw(plus(p, 0x17), 0);
        h.dw(plus(p, 0x1b), 5);
        h.dw(plus(p, 0x1f), 0x6000);
        // the 15e2 script: initial r, r2, r3, r4, the post-bind r (-1 ends it)
        h.str_at = vec![0, 1, 5, 6, 0xffff_ffff]; // r, r2=pos+1, r3, r4=r3+1, the post-bind r
        let rec = Far { off: 0x7000, seg: 2 };
        h.find_answer = rec;
        h.seed(plus(rec, 0x14), &[9, 0]); // the rec+0x14 word
        token_scan_044d(&mut h, p);
        let joined = h.calls.join(";");
        for probe in ["1d6a(", "14fa(", "163a(", "1aab(", "095b(", "f3c(", "1100_136b("] {
            assert!(joined.contains(probe), "missing {probe} in {joined}");
        }
        // empty script: the initial fetch runs (asm 0472), the loop never does
        let mut h = Host::new();
        h.dw(plus(p, 8), 0);
        h.str_at = vec![0];
        token_scan_044d(&mut h, p);
        assert_eq!(h.calls.len(), 1);
    }

    #[test]
    fn flag_error_sweep_08b6_reports_and_closes() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x17), 0);
        h.dw(plus(p, 0x1b), 1);
        h.dw(plus(p, 0x1f), 0x6000);
        let list = Far { off: 0x6000, seg: 0 }; // elem = base.lo + i*0x10
        h.dw(plus(list, 4), 1); // the list's own bound
        h.items.insert((list.seg, list.off, 0), Far { off: 0x7000, seg: 2 });
        let rec = Far { off: 0x7000, seg: 2 };
        h.dw(plus(rec, 0x16), 0x8000); // rec+0x16 -> the sub far
        h.seed(Far { off: 0x8014, seg: 0 }, &[1]); // the flag byte (sub = {0x8000, 0})
        println!("ITEMS={:?} key={:?}", h.items, h.items.keys().collect::<Vec<_>>());
        flag_error_sweep_08b6(&mut h, p);
        assert!(h.calls.contains(&"54c(2200, 0, 0)".to_string()), "calls={:?}", h.calls);
        assert_eq!(h.calls.last().unwrap(), "54c(221d)");
    }

    #[test]
    fn list_report_0978_rows_and_tail() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 1);
        let rec = Far { off: 0x7000, seg: 2 };
        h.items.insert((p.seg, p.off + 0x27, 0), rec);
        h.dw(plus(rec, 4), 5); // len
        h.dw(plus(rec, 8), 10); // start
        list_report_0978(&mut h, p);
        // row: (fmt, i=0, w=10, sum=10+5-1=14, len=5) then the tail print
        assert!(h.calls.contains(&"54c(2229, 0, 10, 14, 5)".to_string()));
        assert_eq!(h.calls.first().unwrap(), "54c(2220)");
        assert_eq!(h.calls.last().unwrap(), "54c(2252)");
    }

    #[test]
    fn timeline_adjust_126d_arms() {
        // (a) exhausted scan: out = [p+0x23], p+0x23 += dt
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 0);
        h.dw(plus(p, 0x23), 100);
        assert_eq!(timeline_adjust_126d(&mut h, p, 7), 100);
        assert_eq!(h.read(plus(p, 0x23), 4), 107u32.to_le_bytes().to_vec());
        // (b) rec+4 == dt: remove + release + vdtor(mode 3), out = rec+8
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 1);
        let rec = Far { off: 0x7000, seg: 2 };
        h.items.insert((p.seg, p.off + 0x27, 0), rec);
        h.dw(plus(rec, 4), 42);
        h.dw(plus(rec, 8), 0x99);
        assert_eq!(timeline_adjust_126d(&mut h, p, 42), 0x99);
        assert!(h.calls.contains(&"0aa1(0x1027, 0)".to_string()));
        assert!(h.calls.contains(&"030b(0x7000, 0)".to_string()));
        assert!(h.calls.contains(&"vdtor0(0x7000, 3)".to_string()));
        assert_eq!(h.counter, 1); // the 030b answer feeds the tally
        // (c) rec+4 > dt: split + reinsert before the later rec
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 2);
        let rec = Far { off: 0x7000, seg: 2 };
        let rec2 = Far { off: 0x7100, seg: 2 };
        h.items.insert((p.seg, p.off + 0x27, 0), rec);
        h.items.insert((p.seg, p.off + 0x27, 1), rec2);
        h.dw(plus(rec, 4), 50);
        h.dw(plus(rec, 8), 60);
        h.dw(plus(rec2, 4), 30);
        assert_eq!(timeline_adjust_126d(&mut h, p, 10), 60);
        assert_eq!(h.read(plus(rec, 8), 4), 70u32.to_le_bytes().to_vec()); // rec+8 += dt
        assert_eq!(h.read(plus(rec, 4), 4), 40u32.to_le_bytes().to_vec()); // rec+4 -= dt
        // j=0: rec2+4 (30) !> rec+4 (40); j=1: rec2+4 (30)... the scan
        // re-fetches index 1 = rec2 again (the model's list is virtual) —
        // 30 > 40 is false, so the scan exhausts into the 095b append
        assert!(h.calls.contains(&"0aa1(0x1027, 0)".to_string()));
        assert!(h.calls.iter().any(|c| c.starts_with("095b(")));
    }

    #[test]
    fn timeline_patch_0b56_stores_the_answer() {
        let mut h = Host::new();
        let a = Far { off: 0x1000, seg: 2 };
        let b = Far { off: 0x2000, seg: 2 };
        h.dw(plus(a, 0x2b), 0);
        h.dw(plus(a, 0x23), 55);
        h.dw(plus(b, 0x1a), 7);
        assert_eq!(timeline_patch_0b56(&mut h, a, b), 55);
        assert_eq!(h.read(plus(b, 0x1e), 4), 55u32.to_le_bytes().to_vec());
    }

    #[test]
    fn range_merge_14bb_touching_end_appends_length() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 1);
        let rec = Far { off: 0x7000, seg: 2 };
        h.items.insert((p.seg, p.off + 0x27, 0), rec);
        h.dw(plus(rec, 4), 10); // len
        h.dw(plus(rec, 8), 5); // start; end = 15
        let b = Far { off: 0x2000, seg: 2 };
        h.dw(plus(b, 0x1a), 4); // blen
        h.dw(plus(b, 0x1e), 15); // bstart == end -> merge
        range_merge_14bb(&mut h, p, b);
        assert_eq!(h.read(plus(rec, 4), 4), 14u32.to_le_bytes().to_vec()); // len += blen
        assert_eq!(h.read(plus(b, 0x1e), 4), 0xffff_ffffu32.to_le_bytes().to_vec());
        // non-touching: the 0xc alloc + 17ce + bind arm
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.dw(plus(p, 0x2b), 1);
        let rec = Far { off: 0x7000, seg: 2 };
        h.items.insert((p.seg, p.off + 0x27, 0), rec);
        h.dw(plus(rec, 4), 10);
        h.dw(plus(rec, 8), 100);
        let b = Far { off: 0x2000, seg: 2 };
        h.dw(plus(b, 0x1a), 4);
        h.dw(plus(b, 0x1e), 15);
        range_merge_14bb(&mut h, p, b);
        assert!(h.calls.contains(&"402a(0xc)".to_string()));
        assert!(h.calls.contains(&"18d0(0x9000)".to_string()));
        assert!(h.calls.iter().any(|c| c.starts_with("095b(")));
    }

    #[test]
    fn load_glue_0be7_literal_head_and_light_lists() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        for d in [0x17u16, 0x1b, 0x1f] {
            h.dw(plus(p, d), 0);
        }
        load_glue_0be7(&mut h, p);
        // head: 10a6(p+4, ds:0x2254); the five empty lists raise their
        // index probes but never reach the string ops
        assert_eq!(h.calls.first().unwrap(), "10a6(0x1004, 11c0:2254)");
        assert!(h.calls.iter().all(|c| c.starts_with("10a6(") || c.starts_with("1aab") || c.starts_with("raise")));
    }

    #[test]
    fn sub_dtor_183e_word1_copy_and_array_dtor_1a09() {
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.counter = 2;
        sub_dtor_183e(&mut h, p, 1);
        assert_eq!(h.counter, 1);
        assert_eq!(h.read(p, 2), vec![0x84, 0x19]); // tag 0x1984
        assert!(h.calls.contains(&"191a(0x1000, 0)".to_string()));
        assert!(h.calls.contains(&"3f8a(0x1000)".to_string()));
        // 1897: the +1 word copy b->a, returns a
        let mut h = Host::new();
        let a = Far { off: 0x1000, seg: 2 };
        let b = Far { off: 0x2000, seg: 2 };
        h.seed(plus(b, 1), &[0x5a, 0]);
        assert_eq!(word1_copy_1897(&mut h, a, b), a);
        assert_eq!(h.read(plus(a, 1), 1), vec![0x5a]);
        // 1a09: the 0x1978 restamp + the 3bea release + the base dtor
        let mut h = Host::new();
        let p = Far { off: 0x1000, seg: 2 };
        h.counter = 1;
        h.dw(plus(p, 8), 0x9000);
        scene_array_dtor_1a09(&mut h, p, 0);
        assert_eq!(h.read(p, 2), vec![0x78, 0x19]); // tag 0x1978
        assert!(h.calls.contains(&"3bea(0235, 29, 0, 16, 0x9000)".to_string()));
        assert!(h.calls.contains(&"0122(0x1000, 0)".to_string()));
        assert_eq!(h.counter, 0);
    }

    #[test]
    fn stub_19ac_is_a_stack_probe() {
        probe_19ac();
    }
}
