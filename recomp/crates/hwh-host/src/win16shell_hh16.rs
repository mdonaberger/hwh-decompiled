//! hwh-host::win16shell_hh16 — the HH16 seg-1030 span-list shell
//! (wave 26 ShellRowsA: ledger rows 27/29/30).
//!
//! **Ledger-label correction.** Rows 27/29/30 label `FUN_1030_0be4`
//! "main window class `blt_db_window_class`", `FUN_1030_1378` "WndProc"
//! and `FUN_1098_1fa3` "message pump". The bodies are the base of truth
//! (standing directive: ASM/decomp only, never fit) and none of the three
//! matches its label: the `s_blt_db_window_class_1150_330a` literal lives
//! at `decomp/hh16_raw.c:13823`, `:21528` and `:35999`, inside other
//! functions entirely, and none of the three bodies references
//! RegisterClass/CreateWindow/GetMessage/DispatchMessage/DefWindowProc.
//! What the bodies actually are:
//!
//! * `FUN_1030_0be4(head, amount)` (`:8428-8580`) — split the first
//!   `amount` width units off a span list head into a fresh record
//!   linked at the list front, re-homed onto the seg-1068 piece
//!   containing document offset `FUN_1030_0ed2(head) + amount`
//!   (the double-buffer ticket's "gFinal/gDressed" gloss in ticket 010
//!   belongs to `FUN_1030_0ed2`-adjacent code, not here).
//! * `FUN_1030_1378(target, budget, run, extra)` (`:8724-8943`) — splice
//!   the `run` list into the `target` list at `budget` units in,
//!   cloning at partial-width boundaries, re-homing owners/offsets and
//!   `+0x2d` piece backlinks, then folding the consumed prefix with
//!   `FUN_1030_0f3e` until the `+0x40` width budget is met.
//! * `FUN_1030_0f3e(head)` (`:8605-8722`) — merge `head` with its next
//!   record when the guard allows (neither side drawn into, no CR flag,
//!   matching attrs): absorb the width, sync attrs, unlink, dispose.
//! * `FUN_1098_1fa3` (`:20483-20498`) — a one-line tail-call thunk to
//!   `FUN_1098_25f4` (`:20841-20858`, seg 1098).
//!
//! The seg-1068 half of the engine (pieces, `FUN_1068_0b6d` root walk
//! `:11305-11318`, `FUN_1068_0bf7` content-leaf step `:11346-11386`,
//! `FUN_1068_14ba` locator `:11790-11857`, `FUN_1068_138a` subtree
//! offset `:11712-11750`, `FUN_1030_0ed2` absolute offset `:8582-8603`)
//! is the existing [`crate::rope`] port and is reused verbatim. The
//! seg-1030 record state is modeled here because `rope.rs`'s `SpanRec`
//! carries only the fields its bodies touch; `FUN_1030_0f3e` additionally
//! compares the `+0x1a..+0x3b` attribute run word-by-word, so the run is
//! modeled as state.
//!
//! Memory model (heap.rs/rope.rs precedent): far pointers become `u32`
//! handles; `NIL = 0` models the decomp null far pointer. One deviation
//! policy for this module (rope.rs `node_ctor` precedent): where an
//! allocation fails, the binary walks on into the unconditional field
//! writes and faults; the port returns [`NIL`] and stops. Where a walk
//! dereferences a null far pointer the binary faults; the port breaks
//! the walk. Both are marked `fault-guard` inline.
//!
//! `FUN_1000_41cb` (trace) / `FUN_1138_0000` (integrity init) prologue
//! stubs and `FUN_1030_1f4f` (`:8996-9002`, an empty body) leave no
//! modeled state and are omitted per the rope.rs precedent.
//!
//! **Status: unwired infrastructure** — ported 1:1 from the decomp as
//! the base of truth; zero render delta (nothing consumes it yet).

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for ledger cross-reference.

use crate::rope::{advance_content_leaf, root_of, Env, NIL, Rope, FUN_1030_0ed2, FUN_1068_14ba};

/// Record bytes requested from the allocator: `FUN_1000_415e(0x59)` is
/// rendered with the size at `:8151` (`FUN_1030_03cb`), `:8209`
/// (`FUN_1030_0557`) and `:8750`/`:8824`/`:8844` (`FUN_1030_1378`); the
/// `FUN_1030_0be4` render loses the argument to the push window
/// (`:8438-8440`) — all five sites allocate the same record.
pub const SPAN_ALLOC: i32 = 0x59;

/// The seg-1030 attribute run: 17 words at byte offsets `+0x1a..+0x3b`,
/// copied by `FUN_1030_0557`'s `FUN_1000_480f` (`:8212-8213`) and
/// compared word-wise by `FUN_1030_0f3e`'s guard chain (`:8620-8666`).
pub const ATTR_WORDS: usize = 17;
/// Byte offset of the first attribute word.
pub const ATTR_BASE: usize = 0x1a;
/// Attribute byte offsets in `FUN_1030_0f3e`'s compare order
/// (`:8620-8666`); the tail runs `+0x36, +0x3a, +0x34, +0x38, +0x32` —
/// order preserved verbatim (the boolean result is order-independent,
/// but the transcription keeps the decomp's sequence).
pub const ATTR_COMPARE_ORDER: [usize; ATTR_WORDS] = [
    0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24, 0x26, 0x28, 0x2a, 0x2c, 0x2e, 0x30, 0x36, 0x3a, 0x34,
    0x38, 0x32,
];

fn attr(slot: &ShellRec, byte_off: usize) -> u16 {
    slot.attrs[(byte_off - ATTR_BASE) / 2]
}

/// A seg-1030 shell record (the `0x59`-byte allocation) — both the list
/// heads the three functions operate on and the records they splice.
/// Field offsets match the decomp; omitted fields are listed at the end.
///
/// Omitted per the rope.rs ledger discipline (written, never read by any
/// ported body): the class tag words `+0x00 = 0x1fc9 / +0x02 = 0x1030`
/// (`FUN_1030_0557` `:8210-8211`), `+0x04` (the `FUN_1030_007a` base
/// ctor zeroes it, `:8122`), the dword `+0x3c` (`:8214`) and the dwords
/// `+0x44/+0x48/+0x4c` (`:8226-8228`). The tail bytes `+0x50..+0x57`
/// receive `FUN_1030_0be4`'s `FUN_1000_480f` DGROUP-template copy
/// (`:8465-8469`) — logged through [`Win16Helpers::diag`], not stored.
/// The attr word at `+0x2e` is `attrs[11]` here; rope.rs models the same
/// offset as its `SpanRec::flag_2e` for the seg-1068 bodies.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShellRec {
    /// `+0x08` next record.
    pub next: u32,
    /// `+0x0c` prev record (the head record itself acts as the list's
    /// front sentinel: a front-inserted record's `prev` is the head).
    pub prev: u32,
    /// `+0x10` flag dword (word-copied by `FUN_1030_0557` `:8220`;
    /// `== 1` is the CR/terminated state `FUN_1030_0f3e` tests).
    pub flag10: i32,
    /// `+0x12` owner piece far32 (seg-1068 node handle).
    pub owner: u32,
    /// `+0x16` byte offset of the record's start within the owner piece.
    pub off16: i32,
    /// `+0x1a..+0x3b` attribute run.
    pub attrs: [u16; ATTR_WORDS],
    /// `+0x40` width (the coverage unit every walk budgets with).
    pub width40: i32,
    /// `+0x58` flag byte (latched 0 by the reflow paths).
    pub flag58: u8,
}

impl Default for ShellRec {
    fn default() -> Self {
        ShellRec {
            next: NIL,
            prev: NIL,
            flag10: 0,
            owner: NIL,
            off16: 0,
            attrs: [0; ATTR_WORDS],
            width40: 0,
            flag58: 0,
        }
    }
}

/// The seg-1030 shell state: the record arena plus the seg-1068 piece
/// tree (`rope::Rope`) the records re-home onto.
#[derive(Clone, Debug, Default)]
pub struct Shell {
    /// Piece-tree arena (node handles live here).
    pub rope: Rope,
    /// Seg-1030 record arena; handle 0 = [`NIL`], valid handles 1-based.
    pub spans: Vec<Option<ShellRec>>,
}

impl Shell {
    pub fn new() -> Shell {
        Shell::default()
    }

    pub fn rec(&self, h: u32) -> Option<&ShellRec> {
        if h == NIL {
            None
        } else {
            self.spans.get(h as usize - 1).and_then(|s| s.as_ref())
        }
    }

    fn r(&self, h: u32) -> &ShellRec {
        self.rec(h).expect("dangling span-shell record handle")
    }

    fn r_mut(&mut self, h: u32) -> &mut ShellRec {
        self.spans[h as usize - 1].as_mut().expect("dangling span-shell record handle")
    }

    fn push_rec(&mut self, rec: ShellRec) -> u32 {
        self.spans.push(Some(rec));
        self.spans.len() as u32
    }
}

// Piece-tree field accessors — the decomp's raw far-pointer derefs
// (`*(long *)(piece + 0x1d)` etc.) with the null-deref fault guards
// noted at the walk sites.
fn piece_w(shell: &Shell, piece: u32) -> i32 {
    shell.rope.node(piece).map(|n| n.weight1).unwrap_or(0)
}

fn piece_span(shell: &Shell, piece: u32) -> u32 {
    shell.rope.node(piece).map(|n| n.span).unwrap_or(NIL)
}

fn set_piece_span(shell: &mut Shell, piece: u32, v: u32) {
    if piece != NIL {
        if let Some(n) = shell.rope.nodes.get_mut(piece as usize - 1).and_then(|s| s.as_mut()) {
            n.span = v;
        }
    }
}

fn clear_piece_flag3d(shell: &mut Shell, piece: u32) {
    if piece != NIL {
        if let Some(n) = shell.rope.nodes.get_mut(piece as usize - 1).and_then(|s| s.as_mut()) {
            n.flag_3d = 0;
        }
    }
}

// =====================================================================
// Environment hooks — external-segment callees, exact call shapes.
// =====================================================================

/// External callees of the ported bodies. The seg-1000/1138 hooks
/// (`FUN_1000_415e` alloc `:4729-4750`, `FUN_1000_480f` far copy
/// `:5296-5332`, `FUN_1138_030b` dispose) come from [`crate::rope::Env`]
/// — the bodies call no USER/KERNEL/GDI exports, so no Win16 surface is
/// needed (the ticket's `GetDC`/`RegisterClass`/`GetMessage` list does
/// not appear in any of the three bodies). The one extra hook models the
/// seg-1098 dispatch behind the `FUN_1098_1fa3` thunk.
pub trait Win16Helpers: Env {
    /// `FUN_1098_25f4(record, p2, p3)` — hh16_raw.c:20841-20858. The body
    /// reads the record's `+0x02`, `+0x06`, `+0x08` and `+0x10` words and
    /// tail-calls `FUN_1098_3390(w02, w06, w08, w10, p2, p3)`
    /// (`:20854-20857`); the dispatch target lives outside this slice,
    /// so the hook models the call. Default: no-op returning 0.
    fn fun_1098_25f4(&mut self, record: u32, p2: u16, p3: u16) -> u16 {
        let _ = (record, p2, p3);
        0
    }
}

/// `FUN_1098_1fa3(record, p2, p3)` — hh16_raw.c:20483-20498: prologue,
/// then `uVar1 = FUN_1098_25f4(param_1, param_2, param_3); return uVar1;`
/// (`:20493-20496`) — a pure tail call. The decomp declares the callee
/// `void` while the thunk returns `undefined2` (AX passthrough); the
/// port gives the hook the `u16` return.
pub fn FUN_1098_1fa3(env: &mut dyn Win16Helpers, record: u32, p2: u16, p3: u16) -> u16 {
    env.fun_1098_25f4(record, p2, p3)
}

// =====================================================================
// FUN_1030_0557 — clone constructor (hh16_raw.c:8198-8236)
// =====================================================================

/// `FUN_1030_0557(rec, src)` → rec: construct the `0x59`-byte record at
/// `rec` (allocating via `FUN_1000_415e(0x59)` when `rec` is [`NIL`],
/// `:8200-8204`; [`NIL`] return on failure, `LAB_1030_063d` `:8229`).
///
/// * The `FUN_1030_007a` base-ctor call (`:8210`) sets the 8-byte cell
///   tag `0x1fd5/0x1030` and zeroes `+0x04` (`:8109-8126`); the tag word
///   is immediately overwritten by the `0x1fc9/0x1030` class tag
///   (`:8210-8211`) and `+0x04` is never read in this slice — no modeled
///   state (see [`ShellRec`] omitted fields).
/// * `FUN_1000_480f(src+0x1a → rec+0x1a)` (`:8212-8213`) copies the
///   attribute run; the count travels in CX and is not rendered, so the
///   port copies the full modeled run (the 17 words `FUN_1030_0f3e`
///   compares) — `decomp-ambiguous` beyond that. Storage is modeled, so
///   no `diag` hook is logged here.
/// * `+0x40 = src.+0x40` (`:8215`); `+0x0c/+0x08/+0x12/+0x16` zeroed
///   (`:8216-8219`); word `+0x10 = src` word `+0x10` (`:8220`); byte
///   `+0x58 = 0` (`:8229`).
pub fn FUN_1030_0557(shell: &mut Shell, env: &mut dyn Win16Helpers, rec: u32, src: u32) -> u32 {
    let mut rec = rec;
    if rec == NIL {
        // :8200-8204 — the hook models the binary's call (and its
        // failure); the arena push is the port's allocation and the
        // handle is the arena index, never the env token
        // (rope.rs `node_ctor` split).
        if env.alloc(SPAN_ALLOC) == NIL {
            return NIL; // LAB_1030_063d :8229-8230
        }
        rec = shell.push_rec(ShellRec::default());
    }
    let (attrs, width40, flag10_lo) = {
        let s = shell.r(src);
        (s.attrs, s.width40, (s.flag10 & 0xffff) as u16) // word copy :8220
    };
    let r = shell.r_mut(rec);
    r.attrs = attrs; // FUN_1000_480f :8212-8213
    r.width40 = width40; // :8215
    r.prev = NIL; // +6 words :8216
    r.next = NIL; // +4 words :8217
    r.owner = NIL; // +9 words :8218
    r.off16 = 0; // +0xb words :8219
    r.flag10 = i32::from(flag10_lo);
    r.flag58 = 0; // byte +0x58 :8229
    rec
}

/// `FUN_1000_415e(0x59)` + `FUN_1030_0557(new, src)` at the
/// `FUN_1030_0be4`/`FUN_1030_1378` call sites (`:8438-8448`,
/// `:8749-8757`, `:8822-8835`, `:8838-8855`). The Ghidra render threads
/// the argument push window through the result registers (the source
/// far32 is re-assigned to the result words before the CONCAT, e.g.
/// `:8449-8452`); the consuming list-linkage arithmetic requires the
/// fresh record, so the port uses the `FUN_1030_0557` return
/// (`decomp-ambiguous`). On allocation failure the binary walks into the
/// unconditional field writes and faults; the port returns [`NIL`]
/// (module divergence policy).
fn alloc_and_ctor(shell: &mut Shell, env: &mut dyn Win16Helpers, src: u32) -> u32 {
    if env.alloc(SPAN_ALLOC) == NIL {
        return NIL;
    }
    // The arena push is the port's allocation (see FUN_1030_0557); the
    // env token is null-check only.
    let new = shell.push_rec(ShellRec::default());
    FUN_1030_0557(shell, env, new, src)
}

// =====================================================================
// FUN_1030_0be4 — split the head width into a front record
// (hh16_raw.c:8428-8580)
// =====================================================================

/// `FUN_1030_0be4(head, amount)` → new: carve a fresh record for the
/// width `head.+0x40 − amount` and link it at the front of `head`'s
/// list, then re-home it onto the piece containing document offset
/// `FUN_1030_0ed2(head) + amount`.
///
/// Shape (all cites hh16_raw.c):
/// * alloc + clone-ctor from `head` (`:8438-8448`); `+0x10` word zeroed
///   (`:8456`); `FUN_1030_1f4f` trace stubs at entry/exit have no
///   modeled state (`:8453-8455`, `:8542-8544`).
/// * link as list front: `new.prev = head`, `new.next = old first`,
///   `head.next = new`, old first's `prev = new` (`:8457-8463`).
/// * `amount == 0` → `FUN_1000_480f(DGROUP 0x1000:0xccb → head+0x50)`
///   and `head.+0x58 = 0`; else `head.+0x40 != amount` →
///   `head.+0x58 = 0` (`:8464-8471`). The template copy targets the
///   unmodeled `+0x50..+0x57` tail — logged via `env.diag`
///   `(dst head, src DGROUP offset 0xccb, 8 bytes, seg 0x1000)`.
/// * width carve `new.+0x40 = head.+0x40 − amount; head.+0x40 = amount`
///   (`:8472-8473`).
/// * absolute target = `FUN_1030_0ed2(head) + amount`
///   (`:8474-8481`); when positive it is decremented and `step = 1`
///   remembered (`:8479-8483`) — the probe-at-last-byte trick below
///   needs the index form.
/// * `root = FUN_1068_0b6d(head.+0x12)` (`:8487-8493`; `fault-guard`
///   on a null owner), `piece = FUN_1068_14ba(root, target, &off36)`
///   (`:8490-8497`). `exact = true`: the explicit boundary probe that
///   follows (`:8498-8509`) expects the callee NOT to resolve
///   boundaries itself — with `exact = false` the ported probe would
///   double-resolve (`decomp-ambiguous`; the flag rides an unrendered
///   stack slot).
/// * boundary probe (`:8498-8509`): when `off36 + step` lands on the
///   piece weight, step to the next content leaf at offset 0; else
///   `off36 += step`.
/// * `new.+0x12 = piece; new.+0x16 = off36` (`LAB_1030_0db9`,
///   `:8511-8513`); `off36 > 0` → `piece.+0x3d = 0` (`:8514-8517`);
///   `off36 == 0` → `piece.+0x2d = new` (`:8518-8520`).
/// * coverage walk (`:8521-8528`): `budget = head.+0x40 − (piece weight
///   − off36)`; while positive, advance the piece and mark its `+0x2d`
///   backlink with `new`.
/// * `budget == 0` tail walk (`:8529-8541`): advance once, then while
///   pieces still backlink the head, re-point them to `new`.
pub fn FUN_1030_0be4(shell: &mut Shell, env: &mut dyn Win16Helpers, head: u32, amount: i32) -> u32 {
    let new = alloc_and_ctor(shell, env, head); // :8438-8448
    if new == NIL {
        return NIL; // fault-guard
    }
    shell.r_mut(new).flag10 = 0; // word +0x10 = 0 :8456
    let old_first = shell.r(head).next; // :8457
    if old_first != NIL {
        shell.r_mut(old_first).prev = new; // :8458-8460
    }
    shell.r_mut(new).next = old_first; // :8461
    shell.r_mut(head).next = new; // :8462
    shell.r_mut(new).prev = head; // :8463
    if amount == 0 {
        // FUN_1000_480f(DGROUP 0x1000:0xccb → head+0x50) :8465-8469
        env.diag(head as i32, 0xccb, 8, 0x1000);
        shell.r_mut(head).flag58 = 0; // :8470
    } else if shell.r(head).width40 != amount {
        shell.r_mut(head).flag58 = 0; // :8471-8472
    }
    let new_width = shell.r(head).width40 - amount; // :8473
    shell.r_mut(new).width40 = new_width;
    shell.r_mut(head).width40 = amount; // :8474

    let (owner, off16) = (shell.r(head).owner, shell.r(head).off16);
    // FUN_1030_0ed2(head) :8475-8477 — the rope.rs model returns AX (u16);
    // this site consumes DX:AX, exact for the engine's document sizes
    // (decomp-ambiguous past 16 bits).
    let abs = i32::from(FUN_1030_0ed2(&shell.rope, owner, off16));
    let mut target = abs.wrapping_add(amount); // :8478
    let step: i32 = if target > 0 {
        target -= 1; // :8480-8482
        1
    } else {
        0
    };
    let root = if owner == NIL {
        NIL // fault-guard: FUN_1068_0b6d derefs +0x08 of its arg (:11305-11318)
    } else {
        root_of(&shell.rope, owner) // :8487-8492
    };
    let mut off36: i32 = 0;
    let mut piece = FUN_1068_14ba(&shell.rope, root, target, Some(&mut off36), true); // :8490-8497
    let resolved_next = if piece != NIL && off36 + step == piece_w(shell, piece) {
        // :8498-8502
        let next_leaf = advance_content_leaf(&shell.rope, piece); // :8501
        if next_leaf != NIL {
            piece = next_leaf;
            off36 = 0;
            true
        } else {
            false
        }
    } else {
        false
    };
    if !resolved_next {
        off36 += step; // :8509
    }
    shell.r_mut(new).owner = piece; // LAB_1030_0db9 :8511-8512
    shell.r_mut(new).off16 = off36; // :8513
    if off36 > 0 {
        clear_piece_flag3d(shell, piece); // :8515-8517
    }
    if off36 == 0 {
        set_piece_span(shell, piece, new); // :8518-8520
    }
    let remain = piece_w(shell, piece) - off36; // :8521
    let mut budget = shell.r(head).width40 - remain; // :8522
    while budget > 0 {
        // :8522-8528
        piece = advance_content_leaf(&shell.rope, piece); // :8525
        if piece == NIL {
            break; // fault-guard: the binary marks *(NIL + 0x2d)
        }
        set_piece_span(shell, piece, new); // :8526
        budget -= piece_w(shell, piece); // :8527
    }
    if budget == 0 {
        // :8529-8541
        let mut cur = if piece != NIL {
            advance_content_leaf(&shell.rope, piece) // :8530
        } else {
            NIL // fault-guard
        };
        while cur != NIL {
            if piece_span(shell, cur) != head {
                break; // :8534
            }
            set_piece_span(shell, cur, new); // :8535
            cur = advance_content_leaf(&shell.rope, cur); // :8537-8538
        }
    }
    new
}

// =====================================================================
// FUN_1030_0f3e — merge head with next (hh16_raw.c:8605-8722)
// =====================================================================

/// `FUN_1030_0f3e(head)` → merged: merge `head` with its next record.
/// The caller (`FUN_1030_1378` `:8940-8944`) reads only AL: `0` → the
/// head is terminal (advance past it), nonzero → it merged (re-loop on
/// the grown width). Both decomp returns are deterministic in AL: the
/// no-merge path returns `uVar1 & 0xff00` (AL = 0, `:8619-8670`), the
/// merge path returns `…| 1` (`:8716-8717`) — hence the `bool`.
///
/// Guard (`:8619-8670`), with `N = head.+0x08`:
/// `N == 0 || (L2 && L3)` refuses, where
/// `L2 = head.+0x40 != 0 || N == 0 || N.+0x10 == 1` (the inner `N == 0`
/// is dead after the outer test) and `L3 = head.+0x10 == 1 || N.+0x10 == 1
/// || attrs differ`. I.e. a merge needs the head undrawn (`+0x40 == 0`)
/// or both sides unflagged, AND no CR flag on either side unless the
/// attributes match.
///
/// Merge body: `coverage = N.+0x40` (`:8672`); `head.+0x12 == N.+0x12`
/// → `head.+0x58 = 0` (`:8673-8675`); owner differs or `head.+0x16 == 0`
/// → `owner piece.+0x3d = 0` (`:8676-8679`, `fault-guard` on a null
/// owner); `N.+0x16 != 0` → `coverage -= piece weight − N.+0x16` and the
/// walk cursor skips the partially covered owner (`:8680-8686`); while
/// coverage is positive mark `piece.+0x2d = head` and advance
/// (`:8687-8694`); while coverage is exactly zero, keep marking
/// zero-weight pieces (`:8695-8703`); `head.+0x40 == 0` →
/// `FUN_1000_480f(N+0x1a → head+0x1a)` — modeled as the attrs sync (the
/// comparison guard makes this state-visible) plus `env.diag`
/// `(dst head, src next, 0x22 bytes, dst field 0x1a)` (`:8706-8708`);
/// `head.+0x40 += N.+0x40` (`:8709`); unlink via `FUN_1030_08a7`
/// (`:8710`) and dispose via `FUN_1138_030b(0)` (`:8711-8714`).
pub fn FUN_1030_0f3e(shell: &mut Shell, env: &mut dyn Win16Helpers, head: u32) -> bool {
    let next = shell.r(head).next; // :8618
    if next == NIL {
        return false; // AL = 0 (:8619/8670)
    }
    let h40 = shell.r(head).width40;
    let h10 = shell.r(head).flag10;
    let (n10, attrs_differ) = {
        let n = shell.r(next);
        let differ = ATTR_COMPARE_ORDER.iter().any(|&off| attr(shell.r(head), off) != attr(n, off));
        (n.flag10, differ)
    };
    // :8619-8670 — see doc; the dead `N == 0` term is dropped.
    if (h40 != 0 || n10 == 1) && (h10 == 1 || n10 == 1 || attrs_differ) {
        return false; // AL = 0
    }
    let n_owner = shell.r(next).owner; // :8672
    let mut coverage = shell.r(next).width40; // :8672
    if shell.r(head).owner == n_owner {
        shell.r_mut(head).flag58 = 0; // :8673-8675
    }
    if shell.r(head).owner != n_owner || shell.r(head).off16 == 0 {
        clear_piece_flag3d(shell, n_owner); // :8676-8679 (fault-guard on NIL)
    }
    let mut cur = n_owner;
    if shell.r(next).off16 != 0 {
        // :8680-8686
        coverage -= piece_w(shell, n_owner) - shell.r(next).off16;
        cur = advance_content_leaf(&shell.rope, n_owner); // skip the partial owner
    }
    while 0 < coverage {
        // :8687-8694
        if cur == NIL {
            break; // fault-guard: the binary marks *(NIL + 0x2d)
        }
        set_piece_span(shell, cur, head);
        coverage -= piece_w(shell, cur);
        cur = advance_content_leaf(&shell.rope, cur);
    }
    while coverage == 0 && cur != NIL {
        // :8695-8703
        if piece_w(shell, cur) != 0 {
            break; // :8698
        }
        set_piece_span(shell, cur, head);
        cur = advance_content_leaf(&shell.rope, cur);
    }
    if shell.r(head).width40 == 0 {
        // FUN_1000_480f(N+0x1a → head+0x1a) :8706-8708 — state-visible.
        let src_attrs = shell.r(next).attrs;
        shell.r_mut(head).attrs = src_attrs;
        env.diag(head as i32, next as i32, 0x22, 0x1a);
    }
    shell.r_mut(head).width40 += shell.r(next).width40; // :8709
    span_unlink(shell, next); // FUN_1030_08a7 :8710
    env.dispose(next, 0); // FUN_1138_030b(0) :8711-8714
    true // :8716-8717
}

/// `FUN_1030_08a7(rec)` — hh16_raw.c:8288-8300, the same unlink body
/// rope.rs models for its SpanRec arena: fix both neighbours, clear the
/// record's own links. The `FUN_1030_0000` call at `:8296` is the
/// seg-1030 list-cell base teardown (Ghidra-broken frame, `:8069-8106`);
/// as in rope.rs, the observable port effect is the relink + clear.
pub fn span_unlink(shell: &mut Shell, rec: u32) {
    let (prev, next) = (shell.r(rec).prev, shell.r(rec).next);
    if prev != NIL {
        shell.r_mut(prev).next = next;
    }
    if next != NIL {
        shell.r_mut(next).prev = prev;
    }
    shell.r_mut(rec).next = NIL;
    shell.r_mut(rec).prev = NIL;
}

// =====================================================================
// FUN_1030_1378 — splice a run into a list at a width budget
// (hh16_raw.c:8724-8943)
// =====================================================================

/// `FUN_1030_1378(target, budget, run, extra)` → last spliced record:
/// splice the `run` list into `target`'s list `budget` width units in,
/// consuming `extra` units of coverage, then fold the target prefix
/// with [`FUN_1030_0f3e`] until the final width budget is met.
///
/// Shape (all cites hh16_raw.c):
/// * walk 1 (`:8735-8743`): advance `cur` along `+0x08` while `budget`
///   exceeds the record width, subtracting (`fault-guard` when the chain
///   runs out).
/// * `budget == 0 && cur.prev != 0` → step back (`right = cur; cur =
///   cur.prev`, `:8744-8748`); `budget < cur.+0x40` → clone-split `cur`
///   (`right` = fresh record cloned from `target` — the head is the
///   attribute source, `:8749-8770`); else `right = target.+0x08`
///   (`:8771-8773`, verbatim even when the walk moved).
/// * position record (`:8775-8779`): `piece = cur.+0x12`,
///   `final_width = cur.+0x40 + extra`, `left_tail = cur`,
///   `off = cur.+0x16 + cur.+0x40`.
/// * walk 2 (`:8781-8793`): resolve `piece` to the leaf containing
///   `off`, exact boundaries rolling to the next piece when one exists
///   (`fault-guard` on null pieces).
/// * consume loop (`:8795-8893`), while `extra >= 1` (signed exit):
///   width `−1` → clone the run node and give the clone the whole
///   remaining `extra` (`:8821-8836`); `extra < width` → clone and
///   shrink the run node (`:8837-8856`); else consume the run node
///   whole, advancing (`:8857-8865` — when the run dries up the last
///   node absorbs the remaining `extra` as its width). Every produced
///   record re-homes to `(piece, off)` (`:8867-8869`), takes the
///   `+0x2d` backlink when it starts a piece after a spent record
///   (`:8870-8874`), advances `off` and the piece cursor
///   (`:8875-8884`), and splices between `left_tail` and `right`
///   (`:8885-8893`).
/// * right side fix-up (`:8895-8934`): with no `right`, walk pieces
///   forward re-pointing `+0x2d` from `target` to the last spliced
///   record; else resolve `right`'s `(owner, off16)` to the position
///   after the spliced run (exact piece boundary → next piece at 0) and
///   re-point stale `target` backlinks to `right`.
/// * exit cut (`:8935-8938`): while the run cursor remains, the last
///   consumed record's `prev` is zeroed — the consumed-run boundary.
/// * tail walk (`:8939-8946`): while `cur` remains and
///   `final_width > cur.+0x40`, [`FUN_1030_0f3e`] folds the record; a
///   fold re-loops on the grown width, a refusal accounts the width and
///   advances.
pub fn FUN_1030_1378(
    shell: &mut Shell,
    env: &mut dyn Win16Helpers,
    target: u32,
    budget: i32,
    run: u32,
    extra: i32,
) -> u32 {
    let mut budget = budget;
    let mut extra = extra;
    let mut run = run;

    // walk 1 :8735-8743
    let mut cur = target;
    loop {
        if budget <= shell.r(cur).width40 {
            break;
        }
        budget -= shell.r(cur).width40;
        let next = shell.r(cur).next;
        if next == NIL {
            break; // fault-guard: the binary derefs *(NIL + 0x40)
        }
        cur = next;
    }

    // back-step / split :8744-8773
    let right;
    if budget == 0 && shell.r(cur).prev != NIL {
        right = cur; // :8746
        cur = shell.r(cur).prev; // :8747
    } else if budget < shell.r(cur).width40 {
        let new = alloc_and_ctor(shell, env, target); // :8749-8757 (clone from TARGET)
        if new == NIL {
            return NIL; // fault-guard
        }
        let cur_next = shell.r(cur).next; // :8758
        shell.r_mut(new).next = cur_next;
        if cur_next != NIL {
            shell.r_mut(cur_next).prev = new; // :8759-8763
        }
        shell.r_mut(cur).next = new; // :8764
        shell.r_mut(new).prev = cur; // :8765
        shell.r_mut(new).width40 = shell.r(cur).width40 - budget; // :8766
        shell.r_mut(cur).width40 = budget; // :8767
        shell.r_mut(cur).flag58 = 0; // :8768
        right = new;
    } else {
        right = shell.r(target).next; // :8771-8773 (verbatim: target's first)
    }

    // position record :8775-8779
    let mut piece = shell.r(cur).owner;
    let mut final_width = shell.r(cur).width40 + extra;
    let mut left_tail = cur;
    let mut off = shell.r(cur).off16 + shell.r(cur).width40;

    // walk 2 :8781-8793
    loop {
        if piece == NIL {
            break; // fault-guard: the binary reads *(NIL + 0x1d)
        }
        let w = piece_w(shell, piece);
        if off <= w && (advance_content_leaf(&shell.rope, piece) == NIL || w != off) {
            break;
        }
        off -= w;
        piece = advance_content_leaf(&shell.rope, piece);
        if piece == NIL {
            break; // fault-guard
        }
    }

    // consume loop :8795-8893
    let mut result = run; // iVar4 at the loop-top break check
    while extra >= 1 {
        // `param_4 < 1` → break (signed) :8817-8820
        result = run;
        let rnode = run;
        let new: u32;
        if shell.r(rnode).width40 == -1 {
            // :8821-8836
            let n = alloc_and_ctor(shell, env, rnode);
            if n == NIL {
                return NIL; // fault-guard
            }
            shell.r_mut(n).width40 = extra; // :8834
            new = n;
            extra = 0; // LAB_1030_1652 :8836
        } else if extra < shell.r(rnode).width40 {
            // :8837-8856
            let n = alloc_and_ctor(shell, env, rnode);
            if n == NIL {
                return NIL; // fault-guard
            }
            shell.r_mut(n).width40 = extra; // :8852
            shell.r_mut(rnode).width40 -= extra; // :8853
            new = n;
            extra = 0; // LAB_1030_1652 :8855
        } else {
            // :8857-8865
            new = rnode;
            run = shell.r(rnode).next;
            if run == NIL {
                shell.r_mut(rnode).width40 = extra; // :8861-8863
            }
            extra -= shell.r(rnode).width40; // :8864 (post-update width)
        }
        // splice :8867-8893
        shell.r_mut(new).owner = piece; // +0x12 :8868
        shell.r_mut(new).off16 = off; // +0x16 :8869
        if off == 0 && (left_tail == NIL || shell.r(left_tail).width40 != 0) {
            set_piece_span(shell, piece, new); // :8870-8874 (fault-guard on NIL piece)
        }
        off += shell.r(new).width40; // :8875
        while piece != NIL {
            // :8876-8884
            if off <= piece_w(shell, piece) {
                break;
            }
            off -= piece_w(shell, piece);
            piece = advance_content_leaf(&shell.rope, piece);
            if piece == NIL {
                break; // fault-guard: the binary marks *(NIL + 0x2d)
            }
            set_piece_span(shell, piece, new);
        }
        shell.r_mut(new).next = right; // :8885-8886
        shell.r_mut(new).prev = left_tail; // :8886
        if left_tail != NIL {
            shell.r_mut(left_tail).next = new; // :8887-8889
        }
        left_tail = new; // :8890
        if right != NIL {
            shell.r_mut(right).prev = new; // :8891-8893
        }
    }

    // right-side fix-up :8895-8934
    if right == NIL {
        // :8895-8910
        if 0 < off && piece != NIL {
            piece = advance_content_leaf(&shell.rope, piece); // fault-guard on NIL
        }
        while piece != NIL {
            if piece_span(shell, piece) != target {
                break;
            }
            set_piece_span(shell, piece, result);
            piece = advance_content_leaf(&shell.rope, piece);
        }
    } else {
        // :8911-8934
        let boundary = piece != NIL && piece_w(shell, piece) == off; // :8911-8912
        let mut advanced = NIL;
        if boundary {
            advanced = advance_content_leaf(&shell.rope, piece); // :8913
        }
        if boundary && advanced != NIL {
            // :8916-8920
            shell.r_mut(right).owner = advanced;
            shell.r_mut(right).off16 = 0;
        } else {
            // LAB_1030_178e :8922-8925
            shell.r_mut(right).owner = piece;
            shell.r_mut(right).off16 = off;
        }
        if 0 < off && piece != NIL {
            piece = advance_content_leaf(&shell.rope, piece); // :8926-8929 fault-guard on NIL
        }
        while piece != NIL {
            // :8930-8934
            if piece_span(shell, piece) != target {
                break;
            }
            set_piece_span(shell, piece, right);
            piece = advance_content_leaf(&shell.rope, piece);
        }
    }

    // LAB_1030_185c :8935-8938 — consumed-run boundary cut
    if run != NIL {
        shell.r_mut(result).prev = NIL;
    }

    // tail walk :8939-8946 — a fold re-loops on the grown width; a
    // refusal accounts the width and advances (AL = 0)
    while cur != NIL {
        if final_width <= shell.r(cur).width40 {
            break;
        }
        if !FUN_1030_0f3e(shell, env, cur) {
            final_width -= shell.r(cur).width40;
            cur = shell.r(cur).next;
        }
    }
    result
}

// =====================================================================
// Tests — hand-computed fixtures derived from the decomp logic.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use crate::rope::Node;

    /// Recording env: allocs are counted (null-check token only), the
    /// `FUN_1000_480f`/dispose hooks log, and the `FUN_1098_25f4`
    /// dispatch records its arguments and returns a sentinel.
    struct FakeShellEnv {
        fail_alloc: bool,
        allocs: usize,
        disposes: Vec<(u32, i32)>,
        diags: Vec<(i32, i32, i32, i32)>,
        thunks: Vec<(u32, u16, u16)>,
        thunk_return: u16,
    }

    impl FakeShellEnv {
        fn new() -> FakeShellEnv {
            FakeShellEnv {
                fail_alloc: false,
                allocs: 0,
                disposes: Vec::new(),
                diags: Vec::new(),
                thunks: Vec::new(),
                thunk_return: 0,
            }
        }
    }

    impl Env for FakeShellEnv {
        fn alloc(&mut self, _bytes: i32) -> u32 {
            if self.fail_alloc {
                return NIL;
            }
            self.allocs += 1;
            0x1000 // null-check token; the port's handle comes from the arena
        }
        fn diag(&mut self, a: i32, b: i32, c: i32, d: i32) {
            self.diags.push((a, b, c, d));
        }
        fn dispose(&mut self, handle: u32, kind: i32) {
            self.disposes.push((handle, kind));
        }
    }

    impl Win16Helpers for FakeShellEnv {
        fn fun_1098_25f4(&mut self, record: u32, p2: u16, p3: u16) -> u16 {
            self.thunks.push((record, p2, p3));
            self.thunk_return
        }
    }

    /// Push a piece node (manual tree construction — the ctor'd zero
    /// state plus explicit fields).
    fn mk_piece(shell: &mut Shell, parent: u32, prev: u32, next: u32, weight1: i32, synthetic: bool) -> u32 {
        shell.rope.nodes.push(Some(Node { parent, prev, next, weight1, synthetic, ..Node::default() }));
        shell.rope.nodes.len() as u32
    }

    fn set_next(shell: &mut Shell, node: u32, next: u32) {
        shell.rope.nodes[node as usize - 1].as_mut().unwrap().next = next;
    }

    /// Set a piece's `+0x14` first child (the locator descends via it).
    fn set_first_child(shell: &mut Shell, node: u32, fc: u32) {
        shell.rope.nodes[node as usize - 1].as_mut().unwrap().first_child = fc;
    }

    /// Link two records (`+0x08`) in the shell arena.
    fn set_rec_next(shell: &mut Shell, rec: u32, next: u32) {
        shell.spans[rec as usize - 1].as_mut().unwrap().next = next;
    }

    /// Push a shell record with the given mutation applied.
    fn mk_rec(shell: &mut Shell, f: impl FnOnce(&mut ShellRec)) -> u32 {
        let mut r = ShellRec::default();
        f(&mut r);
        shell.push_rec(r)
    }

    /// Flat two-leaf tree: root -> P1(10) <-> P2(10).
    fn tree2(shell: &mut Shell) -> (u32, u32, u32) {
        let root = mk_piece(shell, NIL, NIL, NIL, 20, true);
        let p1 = mk_piece(shell, root, NIL, NIL, 10, false);
        let p2 = mk_piece(shell, root, p1, NIL, 10, false);
        set_next(shell, p1, p2);
        set_first_child(shell, root, p1);
        (root, p1, p2)
    }

    #[test]
    fn fun_1030_0be4_splits_head_and_rehomes_to_offset_piece() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let (_root, p1, p2) = tree2(&mut shell);
        // head covers P1[3..10] (7 units): absolute start = 138a(P1)+3 = 3.
        let head = mk_rec(&mut shell, |r| {
            r.owner = p1;
            r.off16 = 3;
            r.width40 = 7;
            r.attrs = [7; ATTR_WORDS];
        });

        let new = FUN_1030_0be4(&mut shell, &mut env, head, 4);

        // target = 3+4 = 7 → probe 6 (+step 1): P1 holds byte 6, 6+1 != 10
        // → off36 = 7. remain = 10-7 = 3; budget = 4-3 = 1 → P2 marked.
        let n = shell.rec(new).unwrap();
        assert_eq!(n.prev, head);
        assert_eq!(n.next, NIL);
        assert_eq!(n.width40, 3);
        assert_eq!(n.owner, p1);
        assert_eq!(n.off16, 7);
        assert_eq!(n.flag10, 0);
        assert_eq!(n.attrs, [7; ATTR_WORDS]); // cloned from head
        assert_eq!(n.flag58, 0);
        let h = shell.rec(head).unwrap();
        assert_eq!(h.next, new);
        assert_eq!(h.width40, 4);
        assert_eq!(h.flag58, 0);
        assert_eq!(shell.rope.node(p1).unwrap().flag_3d, 0); // off36 > 0
        assert_eq!(shell.rope.node(p1).unwrap().span, NIL);
        assert_eq!(shell.rope.node(p2).unwrap().span, new); // coverage walk
        assert!(env.disposes.is_empty());
        assert!(env.diags.is_empty());
    }

    #[test]
    fn fun_1030_0be4_exact_boundary_rolls_to_next_piece() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let (_root, p1, p2) = tree2(&mut shell);
        let head = mk_rec(&mut shell, |r| {
            r.owner = p1;
            r.off16 = 0;
            r.width40 = 10;
        });

        let new = FUN_1030_0be4(&mut shell, &mut env, head, 10);

        // abs = 0, target = 10 → probe 9 (+step 1): 9+1 == 10 (P1 weight)
        // → next leaf P2 at offset 0. remain = 10; budget = 10-10 = 0 →
        // tail walk: advance(P2) = NIL → nothing.
        let n = shell.rec(new).unwrap();
        assert_eq!(n.owner, p2);
        assert_eq!(n.off16, 0);
        assert_eq!(n.width40, 0); // head.+0x40(10) − amount(10)
        assert_eq!(shell.rec(head).unwrap().width40, 10);
        assert_eq!(shell.rope.node(p2).unwrap().span, new); // off36 == 0 backlink
        assert_eq!(shell.rope.node(p1).unwrap().span, NIL);
        // off36 == 0 → no flag3d write
        assert_eq!(shell.rope.node(p1).unwrap().flag_3d, 0);
    }

    #[test]
    fn fun_1030_0be4_zero_amount_logs_template_diag() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let (_root, p1, _p2) = tree2(&mut shell);
        let head = mk_rec(&mut shell, |r| {
            r.owner = p1;
            r.off16 = 0;
            r.width40 = 8;
            r.flag58 = 9;
        });

        let new = FUN_1030_0be4(&mut shell, &mut env, head, 0);

        // amount == 0 → the DGROUP-template 480f lands on head+0x50 and
        // head.+0x58 = 0; target = 0 → step 0; 14ba(root, 0) → P1 @0 →
        // P1.+0x2d = new.
        assert_eq!(env.diags, vec![(head as i32, 0xccb, 8, 0x1000)]);
        assert_eq!(shell.rec(head).unwrap().flag58, 0);
        assert_eq!(shell.rec(head).unwrap().width40, 0);
        let n = shell.rec(new).unwrap();
        assert_eq!(n.width40, 8);
        assert_eq!(n.owner, p1);
        assert_eq!(n.off16, 0);
        assert_eq!(n.prev, head);
        assert_eq!(shell.rope.node(p1).unwrap().span, new);
    }

    #[test]
    fn fun_1030_0be4_alloc_failure_returns_nil() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        env.fail_alloc = true;
        let (_root, p1, _p2) = tree2(&mut shell);
        let head = mk_rec(&mut shell, |r| {
            r.owner = p1;
            r.width40 = 7;
        });
        // Binary faults on the unconditional field writes; port returns NIL.
        assert_eq!(FUN_1030_0be4(&mut shell, &mut env, head, 4), NIL);
    }

    #[test]
    fn fun_1030_1378_splices_run_carves_boundary_and_folds() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let root = mk_piece(&mut shell, NIL, NIL, NIL, 20, true);
        let px = mk_piece(&mut shell, root, NIL, NIL, 20, false);
        set_first_child(&mut shell, root, px);
        // target list: H2(owner P3, off 1, w 10) -> B(owner P3, off 5, w 5)
        let h2 = mk_rec(&mut shell, |r| {
            r.owner = px;
            r.off16 = 1;
            r.width40 = 10;
            r.attrs = [1; ATTR_WORDS];
        });
        let b = mk_rec(&mut shell, |r| {
            r.owner = px;
            r.off16 = 5;
            r.width40 = 5;
            r.prev = h2;
            r.attrs = [1; ATTR_WORDS];
        });
        set_rec_next(&mut shell, h2, b);
        // run list: r1(w 3) -> r2(w 2), matching attrs for the fold.
        let r1 = mk_rec(&mut shell, |r| {
            r.width40 = 3;
            r.attrs = [9; ATTR_WORDS];
        });
        let r2 = mk_rec(&mut shell, |r| {
            r.width40 = 2;
            r.prev = r1;
            r.attrs = [9; ATTR_WORDS];
        });
        set_rec_next(&mut shell, r1, r2);

        let ret = FUN_1030_1378(&mut shell, &mut env, h2, 6, r1, 4);

        // walk 1: 6 <= 10 → cur = H2; split: S(w 4) between H2 and B,
        // H2.w = 6. piece = P3, off = 1+6 = 7, final = 6+4 = 10.
        // it1: r1 consumed whole (4 >= 3 → else): extra = 1, spliced at
        // off 7. it2: 1 < 2 → clone C of r2 (w 1), r2.w = 1, spliced at
        // off 10. S fix-up: 20 != 11 → S.(owner, off16) = (P3, 11).
        // exit cut: r2.prev = 0. tail: H2 (4 > 6? no — 10 > 6 yes) →
        // 0f3e(H2): attrs [1] vs [9] differ, H2.w=6 != 0 → refuse →
        // final = 4, cur = r1. 0f3e(r1): r1.w=3 != 0 → L2, attrs equal,
        // flags 0 → merge: r1.w = 4, C unlinked + disposed.
        // 4 <= 4 → break.
        assert_eq!(ret, r2);
        let h = shell.rec(h2).unwrap();
        assert_eq!(h.width40, 6);
        assert_eq!(h.next, r1);
        assert_eq!(h.flag58, 0);
        assert_eq!(shell.rec(r1).unwrap().prev, h2);
        assert_eq!(shell.rec(r1).unwrap().width40, 4); // 3 + merged C
        assert_eq!(shell.rec(r1).unwrap().owner, px);
        assert_eq!(shell.rec(r1).unwrap().off16, 7);
        // S = the walk-1 clone (5th record pushed); owner/off16 from the
        // right-side fix-up.
        let s = h2 + 4; // H2=1, B=2, r1=3, r2=4, S=5
        assert_eq!(shell.rec(s).unwrap().prev, r1);
        assert_eq!(shell.rec(s).unwrap().next, b);
        assert_eq!(shell.rec(s).unwrap().width40, 4);
        assert_eq!(shell.rec(s).unwrap().owner, px);
        assert_eq!(shell.rec(s).unwrap().off16, 11);
        assert_eq!(shell.rec(b).unwrap().prev, s);
        // C = the it2 clone (6th record): merged into r1 → disposed.
        let c = s + 1;
        assert_eq!(env.disposes, vec![(c, 0)]);
        assert_eq!(shell.rec(r1).unwrap().next, s); // C unlinked
        // r2 kept its remainder; the exit cut zeroed its prev.
        let rr = shell.rec(r2).unwrap();
        assert_eq!(rr.width40, 1);
        assert_eq!(rr.prev, NIL);
    }

    #[test]
    fn fun_1030_1378_unsplit_width_minus_one_clones_whole_extra() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let root = mk_piece(&mut shell, NIL, NIL, NIL, 10, true);
        let px = mk_piece(&mut shell, root, NIL, NIL, 10, false);
        set_first_child(&mut shell, root, px);
        let h3 = mk_rec(&mut shell, |r| {
            r.owner = px;
            r.off16 = 0;
            r.width40 = 5;
            r.attrs = [3; ATTR_WORDS];
        });
        let a = mk_rec(&mut shell, |r| {
            r.owner = px;
            r.off16 = 0;
            r.width40 = 5;
            r.prev = h3;
            r.attrs = [5; ATTR_WORDS];
        });
        set_rec_next(&mut shell, h3, a);
        let marker = mk_rec(&mut shell, |_| {});
        let r1 = mk_rec(&mut shell, |r| {
            r.width40 = -1; // unsplit marker
            r.prev = marker;
            r.attrs = [8; ATTR_WORDS];
        });
        set_rec_next(&mut shell, marker, r1);

        let ret = FUN_1030_1378(&mut shell, &mut env, h3, 5, r1, 2);

        // budget == width → right = H3.next = A. r1.w == -1 → clone S
        // with w = extra = 2, spliced at off 5; a.(owner, off16) =
        // (P3, 7) via the fix-up; exit cut zeroes r1.prev; tail refuses
        // at H3 (attrs differ) and stops at S (2 <= 2).
        // The decomp returns iVar4 — the run cursor at the last loop-top
        // check — and case 1 never advances the cursor: the return is
        // r1 itself, not the clone.
        let s = r1 + 1; // H3=1, A=2, marker=3, r1=4, S=5
        assert_eq!(ret, r1);
        let sn = shell.rec(s).unwrap();
        assert_eq!(sn.width40, 2);
        assert_eq!(sn.owner, px);
        assert_eq!(sn.off16, 5);
        assert_eq!(sn.prev, h3);
        assert_eq!(sn.attrs, [8; ATTR_WORDS]); // cloned from r1
        assert_eq!(shell.rec(a).unwrap().prev, s);
        assert_eq!(shell.rec(a).unwrap().owner, px);
        assert_eq!(shell.rec(a).unwrap().off16, 7);
        assert_eq!(shell.rec(r1).unwrap().prev, NIL); // exit cut
        assert!(env.disposes.is_empty());
    }

    #[test]
    fn fun_1030_1378_zero_extra_consumes_nothing() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let root = mk_piece(&mut shell, NIL, NIL, NIL, 10, true);
        let px = mk_piece(&mut shell, root, NIL, NIL, 10, false);
        set_first_child(&mut shell, root, px);
        let h4 = mk_rec(&mut shell, |r| {
            r.owner = px;
            r.off16 = 0;
            r.width40 = 5;
        });
        let a2 = mk_rec(&mut shell, |r| {
            r.width40 = 5;
            r.prev = h4;
        });
        set_rec_next(&mut shell, h4, a2);
        let marker = mk_rec(&mut shell, |_| {});
        let r1 = mk_rec(&mut shell, |r| {
            r.width40 = 3;
            r.prev = marker;
        });
        set_rec_next(&mut shell, marker, r1);

        let ret = FUN_1030_1378(&mut shell, &mut env, h4, 5, r1, 0);

        // extra = 0 → consume loop never runs (result = run); right-side
        // fix-up still rewrites A2.(owner, off16) = (P3, 5); exit cut
        // zeroes r1.prev; tail: 5 <= 5 → break. No allocations.
        assert_eq!(ret, r1);
        assert_eq!(shell.rec(r1).unwrap().prev, NIL);
        assert_eq!(shell.rec(h4).unwrap().width40, 5);
        assert_eq!(shell.rec(a2).unwrap().owner, px);
        assert_eq!(shell.rec(a2).unwrap().off16, 5);
        assert_eq!(env.allocs, 0);
        assert!(env.disposes.is_empty());
    }

    #[test]
    fn fun_1030_0f3e_merges_next_syncs_attrs_and_disposes() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let root = mk_piece(&mut shell, NIL, NIL, NIL, 8, true);
        let p = mk_piece(&mut shell, root, NIL, NIL, 8, false);
        set_first_child(&mut shell, root, p);
        // head undrawn (w 0) with the CR flag set — L2 false wins, merge
        // proceeds and the attrs sync is state-visible.
        let h = mk_rec(&mut shell, |r| {
            r.owner = p;
            r.off16 = 2;
            r.width40 = 0;
            r.flag10 = 1;
            r.attrs = [1; ATTR_WORDS];
            r.flag58 = 5;
        });
        let nx = mk_rec(&mut shell, |r| {
            r.owner = p;
            r.off16 = 0;
            r.width40 = 5;
            r.prev = h;
            r.attrs = [9; ATTR_WORDS];
        });
        set_rec_next(&mut shell, h, nx);

        assert!(FUN_1030_0f3e(&mut shell, &mut env, h));

        let hh = shell.rec(h).unwrap();
        assert_eq!(hh.width40, 5);
        assert_eq!(hh.attrs, [9; ATTR_WORDS]); // synced (head.+0x40 == 0)
        assert_eq!(hh.flag58, 0); // same owner
        assert_eq!(hh.next, NIL); // next unlinked
        assert_eq!(shell.rec(nx).unwrap().next, NIL);
        assert_eq!(shell.rope.node(p).unwrap().span, h); // coverage walk
        assert_eq!(env.disposes, vec![(nx, 0)]);
        assert_eq!(env.diags, vec![(h as i32, nx as i32, 0x22, 0x1a)]);
    }

    #[test]
    fn fun_1030_0f3e_refuses_on_cr_flag_with_drawn_head() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let h = mk_rec(&mut shell, |r| {
            r.width40 = 3;
            r.attrs = [1; ATTR_WORDS];
        });
        let nx = mk_rec(&mut shell, |r| {
            r.width40 = 5;
            r.flag10 = 1; // CR-terminated next
            r.prev = h;
            r.attrs = [1; ATTR_WORDS]; // attrs equal — L3 fires on the flag
        });
        set_rec_next(&mut shell, h, nx);

        // L2 (head.+0x40 != 0) && L3 (N.+0x10 == 1) → refuse; AL = 0.
        assert!(!FUN_1030_0f3e(&mut shell, &mut env, h));
        assert_eq!(shell.rec(h).unwrap().width40, 3);
        assert_eq!(shell.rec(h).unwrap().next, nx); // still linked
        assert!(env.disposes.is_empty());
        assert!(env.diags.is_empty());
    }

    #[test]
    fn fun_1030_0f3e_refuses_on_attr_mismatch_with_drawn_head() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let h = mk_rec(&mut shell, |r| {
            r.width40 = 4;
            r.attrs = [1; ATTR_WORDS];
        });
        let nx = mk_rec(&mut shell, |r| {
            r.width40 = 5;
            r.prev = h;
            r.attrs = {
                let mut a = [1; ATTR_WORDS];
                a[3] = 2; // +0x20 differs
                a
            };
        });
        set_rec_next(&mut shell, h, nx);

        assert!(!FUN_1030_0f3e(&mut shell, &mut env, h));
        assert_eq!(shell.rec(h).unwrap().width40, 4);
        assert!(env.disposes.is_empty());
    }

    #[test]
    fn fun_1030_0f3e_without_next_refuses() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let h = mk_rec(&mut shell, |_| {});
        assert!(!FUN_1030_0f3e(&mut shell, &mut env, h));
        assert!(env.disposes.is_empty());
    }

    #[test]
    fn fun_1030_0557_clones_attr_run_and_width() {
        let mut shell = Shell::new();
        let mut env = FakeShellEnv::new();
        let src = mk_rec(&mut shell, |r| {
            r.attrs = [5; ATTR_WORDS];
            r.width40 = 33;
            r.flag10 = 0x1_0002; // low word 2 is what the word copy takes
            r.next = 77;
            r.prev = 88;
            r.owner = 99;
            r.off16 = 9;
            r.flag58 = 3;
        });

        let rec = FUN_1030_0557(&mut shell, &mut env, NIL, src);

        let r = shell.rec(rec).unwrap();
        assert_eq!(r.attrs, [5; ATTR_WORDS]);
        assert_eq!(r.width40, 33);
        assert_eq!(r.flag10, 2); // word +0x10 = src word +0x10
        assert_eq!(r.next, NIL); // +0x08 zeroed
        assert_eq!(r.prev, NIL); // +0x0c zeroed
        assert_eq!(r.owner, NIL); // +0x12 zeroed
        assert_eq!(r.off16, 0); // +0x16 zeroed
        assert_eq!(r.flag58, 0); // +0x58 zeroed
        assert_eq!(env.allocs, 1); // NIL rec → FUN_1000_415e(0x59)
    }

    #[test]
    fn fun_1098_1fa3_forwards_record_and_args_to_the_25f4_hook() {
        let mut env = FakeShellEnv::new();
        env.thunk_return = 0xbeef;
        let ret = FUN_1098_1fa3(&mut env, 0x1234, 7, 9);
        assert_eq!(ret, 0xbeef); // AX passthrough
        assert_eq!(env.thunks, vec![(0x1234, 7, 9)]);
    }
}
