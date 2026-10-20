//! Seg-1058 popup wrappers — the POPUP LAW (target/w60-popup/FINDINGS.md
//! §1-3, re-homed wave-60 — the wave-41 findings doc is lost):
//! the editor→engine popup flow through the MAIN16 api object
//! (DGROUP:0x4f0c, `les bx,[0x4f0c]; lcall es:[bx+N]`).
//!
//! Sites (both read completely before porting — decomp AND raw asm):
//!   * [`popup_show_1c58`] — `FUN_1058_1c58`, decomp
//!     `decomp/main16_raw.c:11725-11781`; asm capstone 16-bit over
//!     `iso_extract/MAIN16.DLL` seg 1058, body 1058:0x1c58-0x1d00
//!     (`retf` 0x1cff).
//!   * [`popup_dispose_1d01`] — `FUN_1058_1d01`, decomp
//!     `main16_raw.c:11766-11801`; asm body 1058:0x1d01-0x1d6f
//!     (`retf` 0x1d6f).
//!   * Second site of the "Can't get popup" anchor — decomp :17862
//!     (`FUN_10d0_1ae2`'s menu flow). Corroboration only: that flow
//!     fetches through slots +0x230/+0x23c and THERE the 0x1000 word is
//!     a real pushed arg (decomp :17863); the two wrappers below never
//!     push it. RESOLVED 2026-10-16: the menu flow is ported as
//!     [`crate::seg1058::popup_commit_1ae2`] over the registry half of
//!     the [`PopupApi`] trait below (+0x230/+0x234/+0x23c/+0x244/+0x250
//!     + the report/fetch callees); the raw asm there pushes NO 0x1000 —
//!     the decomp's `0x1000` word is Ghidra's rendering of the patched
//!     `push 0xffff` pair (relocs 1b3b/1b3e), not a pushed arg.
//!
//! DECODE-vs-DECOMP corrections (the raw asm is the base of truth; the
//! decomp text for this segment is the garbled kind — phantom
//! immediates per the seg1058.rs/maint.rs header notes):
//!   * Slot +0x4 (the popup SHOW, decomp :11749-11752): the decomp's
//!     first arg `(char *)s_..._10a5 + 3` is garble of the literal
//!     `push 1` (asm 1cac `6a 01`). Real pushes, in asm order:
//!     `[bp+0x10]` (param_5), `[bp+0xe]` (param_4), `1` — callee view
//!     `(1, param_4, param_5)`, 6-byte cleanup, dx:ax = the popup far.
//!   * Slot +0x8 (the popup DISPOSE, decomp :11785-11786): the
//!     decomp/FINDINGS `(0x1000, ptr.hi, ptr.lo)` triple is the same
//!     phantom garble. Real pushes (asm 1d34/1d38): `es:[bx+0xa]`
//!     (popup.seg), `es:[bx+8]` (popup.off) — callee view ONE far arg
//!     `(popup)` in the maint.rs Far law (offset word low, segment
//!     high), 4-byte cleanup (`add sp,4`).
//!   * Slot +0x60 (the attach, decomp :11754-11757): pushes this.seg,
//!     this.off, popup.seg, popup.off — callee view `(popup, this)`,
//!     8-byte cleanup. FINDINGS records only +4/+8; the +0x60 sits
//!     between the +4 return and the id store, so the wrapper sequence
//!     below carries it.
//!   * The Borland prologue `FUN_1000_4106` = `__stkchk` (not a trace
//!     call) and the `lcall 0,0xffff` holes are NE relocations.
//!
//! Cross-reference: `crate::seg1058` ports the same two bodies as the
//! element-record lane (`popup_ctor_1c58`/`popup_dtor_1d01` +
//! `api_create_4`/`api_detach_8`/`api_attach_60`), reading the +0x00
//! word as the record class pointer. This module is the POPUP-LAW view:
//! +0x00/+0x02 are the FINDINGS error/help string words (help = 0 at
//! both sites). The raw stored words are identical (`mov word
//! es:[bx+2],0; mov word es:[bx],0x1fc3`, asm 1c9b-1ca1 ctor / 1d26-1d2c
//! dtor); DGROUP:0x1fc3 is a mid-string datum ("p from engine in
//! PopupMenu::set"), so the two readings are not decidable from the
//! binary [INFERENCE] — only the stored words are law.
//!
//! Zero render delta: unwired infrastructure — lib.rs gains one `pub
//! mod` line; nothing consumes it, exactly like [`crate::maint`] /
//! [`crate::seg1058`].

use crate::maint::{Far, DGROUP_SEG};

/// +0x00 error word — `mov word es:[bx],0x1fc3` (asm 1ca1 ctor / 1d2c
/// dtor). The FINDINGS "+0 error string ptr" ("Can't get popup from
/// engine in P...", decomp renders the store as
/// `s_Can_t_get_popup_from_engine_in_P_11c0_1fb5 + 0xe`); seg1058.rs
/// reads the same word as the class ptr [`crate::seg1058::POPUP_CLASS`].
pub const POPUP_ERROR: Far = Far {
    off: 0x1fc3,
    seg: DGROUP_SEG,
};

/// +0x02 help word — `mov word es:[bx+2],0` at BOTH sites (asm 1c9b /
/// 1d26): no help string. The segment is the DS the store implies; only
/// the offset word exists in the record.
pub const POPUP_HELP: Far = Far {
    off: 0,
    seg: DGROUP_SEG,
};

/// +0x0c id — `mov word es:[bx+0xc],1` (asm 1ce3; decomp :11757).
pub const POPUP_ID: u16 = 1;

/// +0x0e enabled byte — `mov byte es:[bx+0xe],1` (asm 1cec; decomp
/// :11758).
pub const POPUP_ENABLED: u8 = 1;

/// The api+4 show's literal first pushed word (asm 1cac `push 1`).
pub const SHOW_ARG0: u16 = 1;

/// Heap bytes for the editor-allocated block — `push 0xf` (asm 1c70);
/// 15 = the highest touched offset +0xe plus one.
pub const POPUP_SIZE: u16 = 0xf;

/// Binary offsets in the 0xf-byte editor record (the asm store sites;
/// the +0x04..+0x07 range is never read or written by either body —
/// the `FUN_10a8_0a1c` init call's business, omitted-never-read).
pub mod off {
    /// +0x00 — error word ([`super::POPUP_ERROR`]).
    pub const ERROR: usize = 0x00;
    /// +0x02 — help word ([`super::POPUP_HELP`]).
    pub const HELP: usize = 0x02;
    /// +0x08 — popup far, offset word (asm 1cc0 `mov es:[bx+8],ax`).
    pub const POPUP_OFF: usize = 0x08;
    /// +0x0a — popup far, segment word (asm 1cbc `mov es:[bx+0xa],dx`).
    pub const POPUP_SEG: usize = 0x0a;
    /// +0x0c — id word ([`super::POPUP_ID`]).
    pub const ID: usize = 0x0c;
    /// +0x0e — enabled byte ([`super::POPUP_ENABLED`]).
    pub const ENABLED: usize = 0x0e;
    /// Block size ([`super::POPUP_SIZE`]).
    pub const SIZE: usize = 0xf;
}

/// The 0x0f-byte editor-side popup record (FINDINGS POPUP LAW shape).
/// The +0x00/+0x02 words carry only offset data (DS-implied segment);
/// the +0x08/+0x0a pair is a true far (the api+4 dx:ax).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct PopupRecord {
    /// The block's own far address (0:0 = unallocated — the ctor's
    /// `cmp dword [bp+6],0` entry check, asm 1c69).
    pub base: Far,
    /// +0x00 — [`POPUP_ERROR`].
    pub error: Far,
    /// +0x02 — [`POPUP_HELP`].
    pub help: Far,
    /// +0x08/+0x0a — the engine-returned popup far (the +4 dx:ax,
    /// stored off=ax seg=dx, asm 1cb9-1cc0).
    pub popup: Far,
    /// +0x0c — [`POPUP_ID`].
    pub id: u16,
    /// +0x0e — [`POPUP_ENABLED`].
    pub enabled: u8,
}

impl PopupRecord {
    /// The asm's fresh-block view: every touched field zero.
    pub const NULL: PopupRecord = PopupRecord {
        base: Far::NULL,
        error: Far::NULL,
        help: Far::NULL,
        popup: Far::NULL,
        id: 0,
        enabled: 0,
    };

    /// The 15-byte memory image the asm writes: offset words LE at
    /// [`off`] (+0x00 error, +0x02 help, +0x08/+0x0a popup far,
    /// +0x0c id, +0x0e enabled); +0x04..+0x07 stay zero (never touched).
    /// The error/help segments are DS-implied and NOT stored.
    pub fn to_bytes(&self) -> [u8; off::SIZE] {
        let mut b = [0u8; off::SIZE];
        b[off::ERROR..off::ERROR + 2].copy_from_slice(&self.error.off.to_le_bytes());
        b[off::HELP..off::HELP + 2].copy_from_slice(&self.help.off.to_le_bytes());
        b[off::POPUP_OFF..off::POPUP_OFF + 2].copy_from_slice(&self.popup.off.to_le_bytes());
        b[off::POPUP_SEG..off::POPUP_SEG + 2].copy_from_slice(&self.popup.seg.to_le_bytes());
        b[off::ID..off::ID + 2].copy_from_slice(&self.id.to_le_bytes());
        b[off::ENABLED] = self.enabled;
        b
    }
}

/// Every external effect of the two wrapper bodies, one method per
/// callee shape (callee view: bp+6 = last push). Unwired by design; the
/// tests drive a recording impl (the [`crate::maint::MaintApi`] law).
/// Slot twins in the element-record lane: `Seg1058Api::api_create_4` /
/// `api_detach_8` / `api_attach_60`.
pub trait PopupApi {
    /// `FUN_1000_402a(0xf)` — far-heap alloc for the fresh block
    /// (asm 1c70-1c77: `push 0xf; lcall; add sp,2`), dx:ax out; `None`
    /// models the 0:0 return (the ctor's `or ax,dx; je 0x1cf1` fail
    /// path, asm 1c80).
    fn alloc_402a(&mut self, size: u16) -> Option<Far>;

    /// `FUN_10a8_0a1c(this, p2, p3)` — the 10a8 init (asm 1c84-1c95:
    /// pushes p3, p2, this.seg, this.off — callee view
    /// `(this, wa=p2, wc=p3)`; 8-byte cleanup; decomp :11746).
    fn popup_init_0a1c(&mut self, this: Far, wa: u16, wc: u16);

    /// API slot +0x4 — the popup SHOW (FINDINGS +4). Asm 1ca6-1cb6:
    /// pushes `[bp+0x10]` (param_5), `[bp+0xe]` (param_4), `1` —
    /// callee view `(arg0, param_4, param_5)`; 6-byte cleanup; returns
    /// dx:ax = the popup far (decomp :11749-11752). The body always
    /// passes [`SHOW_ARG0`] for arg0.
    fn popup_show_4(&mut self, arg0: u16, param_4: u16, param_5: u16) -> Far;

    /// API slot +0x60 — the attach. Asm 1cc4-1cdd: pushes this.seg,
    /// this.off, popup.seg, popup.off — callee view `(popup, this)`;
    /// 8-byte cleanup (decomp :11754-11757).
    fn api_attach_60(&mut self, popup: Far, this: Far);

    /// API slot +0x8 — the popup DISPOSE (FINDINGS +8). Asm 1d31-1d44:
    /// pushes popup.seg, popup.off — callee view ONE far arg `(popup)`
    /// (offset word low, segment high); 4-byte cleanup (decomp
    /// :11785-11786). The decomp's `(0x1000, hi, lo)` is phantom — see
    /// the module header.
    fn popup_dispose_8(&mut self, popup: Far);

    /// `FUN_10a8_0a80(this, 0)` — the 10a8 teardown (asm 1d47-1d54:
    /// pushes 0, this.seg, this.off — callee view `(this, 0)`;
    /// 6-byte cleanup; decomp :11787).
    fn popup_fini_0a80(&mut self, this: Far, zero: u16);

    /// `FUN_1000_3f8a(this)` — far-heap free, the `mode & 1` tail
    /// (asm 1d5d-1d68; decomp :11789).
    fn free_3f8a(&mut self, this: Far);

    /// `inc dword ss:[0x10]` — the DGROUP ctor/dtor counter (asm 1cf1;
    /// decomp :11760).
    fn counter_inc(&mut self);
    /// `dec dword ss:[0x10]` (asm 1d16; decomp :11779) — runs BEFORE
    /// the dispose body's null check.
    fn counter_dec(&mut self);

    // ------------------------------------------------------------------
    // The game-popup registry (FINDINGS POPUP TEMPLATE LAW): the api
    // slots +0x230..+0x250 the MENU flow (FUN_10d0_1ae2,
    // [`crate::seg1058::popup_commit_1ae2`]) fetches through. Callee
    // views; the caller cleans each packet exactly (`add sp,N`).
    // ------------------------------------------------------------------

    /// API slot +0x230 — the game-popup CREATE. Asm 1b31-1b54 pushes
    /// the 22-byte packet, in PUSH order: dword style 4 (`66 6a 04`),
    /// rec seg, rec off, template off 0x1338 (PTR32 reloc 1b3b →
    /// 10d0:0x1338), template seg (BASE reloc 1b3e → the 10d0
    /// selector — the seg1070 `FILL_TEMPLATE` word-pair law; note
    /// this pair sits seg-low/off-high, the one reversed pair in the
    /// packet), DGROUP seg, help off 0x1fb4, word 0, items seg, items
    /// off — callee view `(items, zero, help, template, rec, style)`,
    /// 22-byte cleanup (`add sp,0x16`); returns dx:ax = the popup id
    /// (stored off=ax seg=dx, asm 1b5c-1b63).
    fn popup_create_230(
        &mut self,
        items: Far,
        zero: u16,
        help: Far,
        template: Far,
        rec: Far,
        style: u32,
    ) -> Far;

    /// API slot +0x234 — the game-popup DISPOSE (FINDINGS +0x234; the
    /// cached-id drop). Asm 1b1a-1b2e pushes id.seg, id.off — callee
    /// view ONE far arg; 4-byte cleanup.
    fn popup_dispose_234(&mut self, popup: Far);

    /// API slot +0x23c — the game-popup HIDE (FINDINGS +0x23c; the
    /// FUN_10d0_1a68 mode-1 twin). Asm 1b96-1baa pushes id.seg, id.off
    /// — callee view ONE far arg; 4-byte cleanup.
    fn popup_hide_23c(&mut self, popup: Far);

    /// API slot +0x244 — ADD ITEM (FINDINGS: the {pose id, word} pair).
    /// Asm 1bde-1bf5 pushes entry+0xa, entry+8, id.seg, id.off —
    /// callee view `(popup, pose_id, word)` where the pose_id/word
    /// words are the entry's +8/+0xa READS (asm 1bde/1be2); 8-byte
    /// cleanup.
    fn popup_add_item_244(&mut self, popup: Far, pose_id: u16, word: u16);

    /// API slot +0x250 — the count commit (FINDINGS +0x250). Asm
    /// 1c12-1c27 pushes rec+0x21 + 1 (`inc ax`, 16-bit wrap), id.seg,
    /// id.off — callee view `(popup, count)`; 6-byte cleanup.
    fn popup_count_commit_250(&mut self, popup: Far, count: u16);

    /// `lcall 10e0:0x1963` (reloc 1b77) — the report path, reached
    /// when the +0x230 create returns 0:0 (asm 1b72-1b7b: `push ds;
    /// push 0x1fb5; lcall; add sp,4`). Same shape as seg1070's fatal
    /// reporter (`push ds; push 0x855; lcall 10e0:1a6d`).
    fn popup_report_1963(&mut self, msg: Far);

    /// `lcall 10b8:0x0ec1` (reloc 1bce) — the pose-entry fetch (the
    /// law's "the reloc lcall"). Asm 1bbf-1bd1 pushes the index dword
    /// then list.seg, list.off — callee view `(list, index) -> dx:ax`;
    /// 8-byte cleanup. `list` = the address of the record's +0x05 head
    /// ({far data, dword count} — the shape 18b2's `FUN_1020_095b(rec+5,…)`
    /// insert and 1968's `FUN_1020_0aa1(rec+5,…)` drain share, the
    /// PROGRESS pose-list row). The returned entry's +8/+0xa words are
    /// read unconditionally (asm 1bde/1be2) and carried in
    /// [`PoseEntry`].
    fn pose_entry_0ec1(&mut self, list: Far, index: u32) -> PoseEntry;
}

/// One pose-list entry as the FUN_10d0_1ae2 loop consumes it: the
/// fetched far (the dx:ax of [`PopupApi::pose_entry_0ec1`]) plus the
/// +8/+0xa word pair the body reads unconditionally (asm 1bde/1be2)
/// and pushes to the +0x244 slot (the {pose id, word} pair — the
/// PROGRESS pose-list row's per-entry shape).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PoseEntry {
    /// The entry's own far address (the fetch's dx:ax).
    pub base: Far,
    /// entry+0x08 — the pose id word.
    pub pose_id: u16,
    /// entry+0x0a — the word (the handler's {pose id, word} second
    /// half).
    pub word: u16,
}

/// `FUN_1058_1c58` — the popup SHOW wrapper (asm 1058:0x1c58-0x1d00;
/// decomp :11725-11781). Returns the record far (dx:ax, asm 1cf7-1cfa).
///
/// Body 1:1: `base == 0:0` → the 0xf alloc (a failed alloc still takes
/// the counter inc and returns 0:0, asm 1c80 `je 0x1cf1`); then 0a1c
/// init, the error/help words, the +4 show (far stored off=ax seg=dx),
/// the +0x60 attach, id/enabled, counter inc.
pub fn popup_show_1c58(
    api: &mut dyn PopupApi,
    rec: &mut PopupRecord,
    p2: u16,
    p3: u16,
    p4: u16,
    p5: u16,
) -> Far {
    if rec.base == Far::NULL {
        match api.alloc_402a(POPUP_SIZE) {
            Some(b) => rec.base = b, // asm 1c7a-1c7d store
            None => {
                // asm 1c80 `or ax,dx; je 0x1cf1`: straight to the
                // counter inc, the rest of the body skipped.
                api.counter_inc();
                return rec.base;
            }
        }
    }
    api.popup_init_0a1c(rec.base, p2, p3); // asm 1c84-1c95
    rec.help = POPUP_HELP; // asm 1c9b (+2, 0)
    rec.error = POPUP_ERROR; // asm 1ca1 (+0, 0x1fc3)
    rec.popup = api.popup_show_4(SHOW_ARG0, p4, p5); // asm 1ca6-1cc0
    api.api_attach_60(rec.popup, rec.base); // asm 1cc4-1cdd
    rec.id = POPUP_ID; // asm 1ce3
    rec.enabled = POPUP_ENABLED; // asm 1cec
    api.counter_inc(); // asm 1cf1
    rec.base
}

/// `FUN_1058_1d01` — the popup DISPOSE wrapper (asm
/// 1058:0x1d01-0x1d6f; decomp :11766-11801). `mode & 1` selects the
/// far-heap free of the block itself (asm 1d57 `test si,1`).
///
/// Body 1:1: counter dec FIRST (asm 1d16, before the null check), then
/// on a non-0:0 record: the error/help words RE-STORED (asm 1d26/1d2c),
/// the +8 dispose with the single far arg, the 10a8 teardown with the
/// literal 0, the optional free.
pub fn popup_dispose_1d01(api: &mut dyn PopupApi, rec: &mut PopupRecord, mode: u16) {
    api.counter_dec(); // asm 1d16 — unconditional
    if rec.base == Far::NULL {
        return; // asm 1d1c `je 0x1d6b`
    }
    rec.help = POPUP_HELP; // asm 1d26
    rec.error = POPUP_ERROR; // asm 1d2c
    api.popup_dispose_8(rec.popup); // asm 1d31-1d44
    api.popup_fini_0a80(rec.base, 0); // asm 1d47-1d54
    if mode & 1 != 0 {
        api.free_3f8a(rec.base); // asm 1d5d-1d68
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::VecDeque;

    /// The exact external effect of each ported call, recorded verbatim.
    #[derive(Clone, Debug, PartialEq, Eq)]
    enum Call {
        Alloc402a { size: u16 },
        Init0a1c { this: Far, wa: u16, wc: u16 },
        /// Callee view of the +4 pushes: (arg0, param_4, param_5).
        Show4 { args: [u16; 3] },
        Attach60 { popup: Far, this: Far },
        Dispose8 { popup: Far },
        Fini0a80 { this: Far, zero: u16 },
        Free3f8a { this: Far },
        CounterInc,
        CounterDec,
        /// The 22-byte +0x230 packet verbatim, push order.
        Create230 { words: [u16; 11] },
        Dispose234 { popup: Far },
        Hide23c { popup: Far },
        AddItem244 { popup: Far, pose_id: u16, word: u16 },
        Commit250 { popup: Far, count: u16 },
        Report1963 { msg: Far },
        Entry0ec1 { list: Far, index: u32 },
    }

    #[derive(Default)]
    struct Rec {
        calls: Vec<Call>,
        /// alloc_402a answer (None = the 0:0 fail path).
        alloc: Option<Far>,
        /// popup_show_4 answer (the dx:ax).
        show: Far,
        /// popup_create_230 answer (the dx:ax; NULL = the report path).
        create: Far,
        /// pose_entry_0ec1 answers, front-popped per fetch.
        entries: VecDeque<PoseEntry>,
    }

    impl PopupApi for Rec {
        fn alloc_402a(&mut self, size: u16) -> Option<Far> {
            self.calls.push(Call::Alloc402a { size });
            self.alloc
        }
        fn popup_init_0a1c(&mut self, this: Far, wa: u16, wc: u16) {
            self.calls.push(Call::Init0a1c { this, wa, wc });
        }
        fn popup_show_4(&mut self, arg0: u16, param_4: u16, param_5: u16) -> Far {
            self.calls.push(Call::Show4 { args: [arg0, param_4, param_5] });
            self.show
        }
        fn api_attach_60(&mut self, popup: Far, this: Far) {
            self.calls.push(Call::Attach60 { popup, this });
        }
        fn popup_dispose_8(&mut self, popup: Far) {
            self.calls.push(Call::Dispose8 { popup });
        }
        fn popup_fini_0a80(&mut self, this: Far, zero: u16) {
            self.calls.push(Call::Fini0a80 { this, zero });
        }
        fn free_3f8a(&mut self, this: Far) {
            self.calls.push(Call::Free3f8a { this });
        }
        fn counter_inc(&mut self) {
            self.calls.push(Call::CounterInc);
        }
        fn counter_dec(&mut self) {
            self.calls.push(Call::CounterDec);
        }
        fn popup_create_230(
            &mut self,
            items: Far,
            zero: u16,
            help: Far,
            template: Far,
            rec: Far,
            style: u32,
        ) -> Far {
            // The verbatim 22-byte packet, push order (the template
            // pair sits seg-low/off-high — the asm 1b3a/1b3d patches).
            let words = [
                style as u16,
                (style >> 16) as u16,
                rec.seg,
                rec.off,
                template.off,
                template.seg,
                help.seg,
                help.off,
                zero,
                items.seg,
                items.off,
            ];
            self.calls.push(Call::Create230 { words });
            self.create
        }
        fn popup_dispose_234(&mut self, popup: Far) {
            self.calls.push(Call::Dispose234 { popup });
        }
        fn popup_hide_23c(&mut self, popup: Far) {
            self.calls.push(Call::Hide23c { popup });
        }
        fn popup_add_item_244(&mut self, popup: Far, pose_id: u16, word: u16) {
            self.calls.push(Call::AddItem244 { popup, pose_id, word });
        }
        fn popup_count_commit_250(&mut self, popup: Far, count: u16) {
            self.calls.push(Call::Commit250 { popup, count });
        }
        fn popup_report_1963(&mut self, msg: Far) {
            self.calls.push(Call::Report1963 { msg });
        }
        fn pose_entry_0ec1(&mut self, list: Far, index: u32) -> PoseEntry {
            self.calls.push(Call::Entry0ec1 { list, index });
            self.entries.pop_front().unwrap_or(PoseEntry {
                base: Far::NULL,
                pose_id: 0,
                word: 0,
            })
        }
    }

    const ALLOC: Far = Far {
        off: 0x8000,
        seg: DGROUP_SEG,
    };
    const SHOW_RET: Far = Far {
        off: 0x1234,
        seg: 0x1058,
    };

    fn api() -> Rec {
        Rec {
            alloc: Some(ALLOC),
            show: SHOW_RET,
            ..Rec::default()
        }
    }

    #[test]
    fn record_layout_matches_the_asm_offsets() {
        // The memory image the asm writes (asm 1c9b/1ca1 strings,
        // 1cb9-1cc0 far store, 1ce3 id, 1cec enabled byte).
        let rec = PopupRecord {
            base: ALLOC,
            error: POPUP_ERROR,
            help: POPUP_HELP,
            popup: SHOW_RET,
            id: POPUP_ID,
            enabled: POPUP_ENABLED,
        };
        let img = rec.to_bytes();
        assert_eq!(img.len(), 0xf, "push 0xf alloc size (asm 1c70)");
        assert_eq!(&img[off::ERROR..off::ERROR + 2], &0x1fc3u16.to_le_bytes());
        assert_eq!(&img[off::HELP..off::HELP + 2], &0u16.to_le_bytes());
        assert_eq!(&img[0x04..0x08], &[0; 4], "+4..+7 never touched (omitted-never-read)");
        assert_eq!(&img[off::POPUP_OFF..off::POPUP_OFF + 2], &0x1234u16.to_le_bytes());
        assert_eq!(&img[off::POPUP_SEG..off::POPUP_SEG + 2], &0x1058u16.to_le_bytes());
        assert_eq!(&img[off::ID..off::ID + 2], &1u16.to_le_bytes());
        assert_eq!(img[off::ENABLED], 1);
        // The law constants themselves.
        assert_eq!(POPUP_ERROR, Far { off: 0x1fc3, seg: DGROUP_SEG });
        assert_eq!(POPUP_HELP, Far { off: 0, seg: DGROUP_SEG });
        assert_eq!(POPUP_ID, 1);
        assert_eq!(POPUP_ENABLED, 1);
        assert_eq!(SHOW_ARG0, 1);
        // A fresh block reads zero everywhere (the ctor's entry state).
        assert_eq!(PopupRecord::NULL, PopupRecord::default());
        assert_eq!(PopupRecord::NULL.to_bytes(), [0u8; 15]);
    }

    #[test]
    fn show_wrapper_fresh_record_full_sequence() {
        // Hand-computed from asm 1c69-1cfa / decomp :11733-11760: the
        // 0:0 entry takes the alloc, then init → strings → +4 → +0x60 →
        // id/enabled → counter.
        let mut r = api();
        let mut rec = PopupRecord::NULL;
        let got = popup_show_1c58(&mut r, &mut rec, 0xAA, 0xBB, 0xCC, 0xDD);
        assert_eq!(got, ALLOC, "returns the block far (asm 1cf7-1cfa)");
        assert_eq!(
            r.calls,
            vec![
                Call::Alloc402a { size: 0xf }, // asm 1c70-1c72
                Call::Init0a1c { this: ALLOC, wa: 0xAA, wc: 0xBB }, // asm 1c84-1c95 (:11746)
                // callee view (1, param_4, param_5): the literal 1 of
                // asm 1cac, p4=[bp+0xe], p5=[bp+0x10] (:11749-11752).
                Call::Show4 { args: [1, 0xCC, 0xDD] },
                Call::Attach60 { popup: SHOW_RET, this: ALLOC }, // asm 1cc4-1cdd (:11754-11757)
                Call::CounterInc, // asm 1cf1 (:11760)
            ]
        );
        // Record state after the body.
        assert_eq!(rec.base, ALLOC);
        assert_eq!(rec.error, POPUP_ERROR);
        assert_eq!(rec.help, POPUP_HELP);
        assert_eq!(rec.popup, SHOW_RET, "the +4 dx:ax stored off=ax seg=dx (asm 1cb9-1cc0)");
        assert_eq!(rec.id, POPUP_ID);
        assert_eq!(rec.enabled, POPUP_ENABLED);
    }

    #[test]
    fn show_wrapper_preallocated_record_skips_the_alloc() {
        // asm 1c69 `cmp dword [bp+6],0; jne 0x1c84`: a non-0:0 entry
        // keeps its block and base.
        let mut r = api();
        let mut rec = PopupRecord { base: ALLOC, ..PopupRecord::NULL };
        let got = popup_show_1c58(&mut r, &mut rec, 1, 2, 3, 4);
        assert_eq!(got, ALLOC);
        assert_eq!(
            r.calls,
            vec![
                Call::Init0a1c { this: ALLOC, wa: 1, wc: 2 },
                Call::Show4 { args: [1, 3, 4] },
                Call::Attach60 { popup: SHOW_RET, this: ALLOC },
                Call::CounterInc,
            ]
        );
    }

    #[test]
    fn show_wrapper_alloc_fail_returns_null_after_counter() {
        // asm 1c80 `or ax,dx; je 0x1cf1`: the fail path jumps straight
        // to the counter inc — no init, no strings, no vtable calls —
        // and returns the 0:0 base.
        let mut r = api();
        r.alloc = None;
        let mut rec = PopupRecord::NULL;
        let got = popup_show_1c58(&mut r, &mut rec, 0xAA, 0xBB, 0xCC, 0xDD);
        assert_eq!(got, Far::NULL);
        assert_eq!(r.calls, vec![Call::Alloc402a { size: 0xf }, Call::CounterInc]);
        assert_eq!(rec, PopupRecord::NULL, "no field stores on the fail path");
    }

    #[test]
    fn dispose_wrapper_full_sequence_with_free() {
        // Hand-computed from asm 1d01-1d6f / decomp :11766-11801:
        // counter dec BEFORE the null check (:11779), strings re-stored
        // (:11783-11784), +8 with ONE far arg (:11785-11786 — the
        // decomp's "(0x1000, hi, lo)" is the phantom garble), 0a80
        // teardown with the literal 0 (:11787), then the mode&1 free
        // (:11789).
        let mut r = api();
        let mut rec = PopupRecord {
            base: ALLOC,
            error: Far { off: 0xdead, seg: DGROUP_SEG },
            help: Far { off: 0xbeef, seg: DGROUP_SEG },
            popup: SHOW_RET,
            id: POPUP_ID,
            enabled: POPUP_ENABLED,
        };
        popup_dispose_1d01(&mut r, &mut rec, 1);
        assert_eq!(
            r.calls,
            vec![
                Call::CounterDec, // asm 1d16
                Call::Dispose8 { popup: SHOW_RET }, // asm 1d31-1d44: push seg, push off
                Call::Fini0a80 { this: ALLOC, zero: 0 }, // asm 1d47-1d54
                Call::Free3f8a { this: ALLOC }, // asm 1d5d-1d68 (mode&1)
            ]
        );
        // The strings are RE-STORED before the dispose (asm 1d26/1d2c).
        assert_eq!(rec.error, POPUP_ERROR);
        assert_eq!(rec.help, POPUP_HELP);
        // The popup far and block base are the body's own reads — the
        // dispose went out with the +8/+0xa words, not the record's.
        assert_eq!(rec.popup, SHOW_RET);
    }

    #[test]
    fn dispose_wrapper_mode0_keeps_the_block() {
        // asm 1d57 `test si,1; je 0x1d6b`: no free when the flag is
        // clear; dispose + teardown still run.
        let mut r = api();
        let mut rec = PopupRecord { base: ALLOC, popup: SHOW_RET, ..PopupRecord::NULL };
        popup_dispose_1d01(&mut r, &mut rec, 0);
        assert_eq!(
            r.calls,
            vec![
                Call::CounterDec,
                Call::Dispose8 { popup: SHOW_RET },
                Call::Fini0a80 { this: ALLOC, zero: 0 },
            ]
        );
    }

    #[test]
    fn dispose_wrapper_null_record_only_decrements() {
        // asm 1d1c `je 0x1d6b`: the 0:0 record skips everything after
        // the counter dec.
        let mut r = api();
        let mut rec = PopupRecord::NULL;
        popup_dispose_1d01(&mut r, &mut rec, 1);
        assert_eq!(r.calls, vec![Call::CounterDec]);
        assert_eq!(rec, PopupRecord::NULL);
    }

    #[test]
    fn dispose_wrapper_even_mode_still_frees_on_flag_bit() {
        // The gate is `mode & 1`, not `mode == 1` (asm 1d57 test si,1):
        // any odd mode frees.
        let mut r = api();
        let mut rec = PopupRecord { base: ALLOC, popup: SHOW_RET, ..PopupRecord::NULL };
        popup_dispose_1d01(&mut r, &mut rec, 0x1001);
        assert!(r.calls.contains(&Call::Free3f8a { this: ALLOC }));
    }
}
