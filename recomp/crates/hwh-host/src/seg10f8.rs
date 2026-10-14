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
            }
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
}
