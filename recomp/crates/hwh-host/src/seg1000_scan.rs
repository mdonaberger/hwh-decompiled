//! hwh-host::seg1000_scan — HH16.EXE seg-1000 `1000:1f52`: the `%`-family
//! scanf engine, the wave-58 REMAIN seam ("FUN_1000_1f52 scan engine,
//! 0x518B, the shape-documented seam" — 0x518 BYTES, PROGRESS.md:534; the
//! shape note is the [`crate::hh16_1000::Seg1000ExeHost::
//! scan_engine_1000_1f52`] doc, hh16_1000.rs:452-475).
//!
//! ## Identity and the Ghidra mis-recovery
//!
//! The body is HH16.EXE NE row 1 (seg-1000, file 0xa00, len 0x5376) bytes
//! `0x1f52..0x2469` inclusive = 0x518 bytes; every cite below is from a
//! fresh `tools/dis_ne.py iso_extract/HH16.EXE 1000:<off>` dump (row law
//! `_PINNED_BASE["HH16.exe"] = 1`, tools/dis_ne.py:34). The decomp is
//! MANGLED here and the asm wins: `hh16_raw.c:2447-2451` (unlock twin
//! `unlock_raw.c:2443-2451`) renders
//! `void FUN_1000_1f52(void) { FUN_1000_1f81(); }` — a mis-read of the
//! prologue's `jmp 0x1f81` (asm 1f64) as a tail-call. The asm truth:
//!
//! ```text
//! 1000:1f52  55          push bp            ; the engine's own entry
//! 1000:1f55  83ec2a      sub sp,0x2a        ; 42-byte frame (bitmap at bp-0x2a)
//! 1000:1f5a  c746fc0000  mov [bp-4],0       ; assignments = 0
//! 1000:1f5f  c746fa0000  mov [bp-6],0       ; consumed     = 0
//! 1000:1f64  eb1b        jmp 0x1f81         ; into the shared format walk
//! ```
//!
//! `1f81..0x2469` is the format walker SHARED with the printf entries
//! (0x246a/0x24ce, already landed in [`crate::hh16_1000`]); Ghidra attached
//! the walker to the printf side and dropped the scan half. This module
//! ports the scan semantics of the whole 0x518-byte span; the printf-side
//! bodies (246a+) stay where they are landed.
//!
//! ## Frame contract (the near-callee shape every caller pushes)
//!
//! Eight/ten words of args, `call near 0x1f52`, `add sp,0x10` at the
//! driver (FUN_1000_337d asm 337d-33a3, landed hh16_1000.rs:3373-3402):
//! `[bp+4]` get callback (near code offset; the driver pushes the literal
//! 0x3344 at asm 3396), `[bp+6]` unget callback (0x336e at asm 3393),
//! `[bp+8..0xb]` cur = far pointer to the caller's cursor VARIABLE (a
//! `{off, seg}` pair the callbacks advance in place: FUN_1000_3344 does
//! `les bx,[bp+4]` + `inc word es:[bx]` at asm 3349-3353, FUN_1000_336e
//! `les bx,[bp+6]` + `dec word es:[bx]` at asm 3373-3376),
//! `[bp+0xc..0xf]` fmt far, `[bp+0x10..0x13]` va = far pointer to the
//! first vararg slot (advanced IN PLACE, +2 near / +4 far per fetch —
//! asm 1f72/1f7c). Locals: `[bp-4]` assignments, `[bp-6]` chars consumed,
//! `[bp-8]` status gate, `[bp-0xa]` width (0xffff = unset),
//! `[bp-1]` flags, `[bp-0x2a..-0xa]` the 256-bit scanset bitmap.
//!
//! Returns ax = the assignment count (asm 238c), with the exit-EOF law
//! `cmp [bp-4],1; sbb [bp-4],0` (asm 2383-2387): an exit through 0x2375
//! with ZERO completed conversions returns 0xffff (EOF), any other exit
//! returns the raw count. The indirect `call word [bp+4]`/`[bp+6]` sites
//! (asm 1f9e/1fdd and twins) are modeled through the landed
//! [`crate::hh16_1000::Seg1000ExeHost::cb_getc`]/`cb_ungetc` trait slots —
//! the same convention the landed FUN_1000_3b69/FUN_1000_042c ports use.
//!
//! ## Flags byte `[bp-1]` (init 0x20 = FAR, asm 200a)
//!
//! 0x01 `*` suppress (class 4 → asm 2035) · 0x02 `h` accepted-ignored (no
//! reader — 16-bit is already the default store) · 0x04 `l`, plus set
//! directly for uppercase D/O/U directives (asm 208c-2097) · 0x08 `L` ·
//! 0x10 `^` scanset negate (asm 2292, cleared on set entry 228a) · 0x20
//! `F` far / cleared by `N` (asm 2061/2067): far vararg slots (+4 fetch),
//! far pointer/real stores.
//!
//! ## Dispatch (the two tables, both dumped this wave)
//!
//! * Directive class table `ds:0x4670` (byte per char, indexed by the raw
//!   char): 1 = whitespace {09,0a,0b,0c,0d,20}, 2 = literal, 3 = `%`, 4 =
//!   `*`, 5 = digit, 6 = `c`, 7 = d/D, 8 = u/U, 9 = i/I, 10 = e/E/f/F/g/G,
//!   11 = `L`, 12 = `h`, 13 = `l`, 14 = o/O, 15 = `s`, 16 = `[`/`]`, 17 =
//!   `n`, 18 = x/X, 19 = `p`, 20 = `N`, 21 = `F`.
//! * Jump table `cs:0x2426` (22 word entries, asm 2027-2029
//!   `jmp word ptr cs:[bx+0x2426]`): 0/1/2→238b (fail), 3→202e (%%),
//!   4→2035, 5→203b, 6→2236, 7/8→2080, 9→208a, 10→215f, 11→204f, 12→205b,
//!   13→2055, 14→207b, 15→21d1, 16→2279, 17→206d, 18→2085, 19→20e5,
//!   20→2061, 21→2067.
//!
//! No NE imports inside 0x1f52..0x2469 (the row-1 relocs in that span are
//! internal 1000:3530-only; the 0x324d/0x3253 import sites sit outside —
//! seam note hh16_1000.rs:471-474, law tools/ne_relocs.py:21-29).
//!
//! ## Helper reuse (all landed, all called through their real thunks)
//!
//! * integer conversions (`d D u U i I o O x X`) call the landed
//!   [`crate::hh16_1000::FUN_1000_3b69`] at asm 20b9 — its 10-word push
//!   (ss:&gate, ss:&consumed, width&0x7fff, base, cur far, unget, get,
//!   asm 209b-20b9) folds into the Rust `(value, count, status)` tuple;
//!   the asm out-writes (`add es:[di],count` asm 3ce7, `mov es:[di],status`
//!   asm 3cf0) become `consumed += count; gate = status` here.
//! * real conversions (e E f F g G) call the landed
//!   [`crate::hh16_1000::thunk_FUN_1000_042c`] at asm 217c (the
//!   `jmp [ds:0x4e5c]` DGROUP vector, asm 3e2a), store through
//!   [`crate::hh16_1000::thunk_FUN_1000_074f`] at asm 21ba (the
//!   `jmp [ds:0x4e5e]` vector, asm 3e2e; flags word = the engine's size
//!   ax: 0 float / 4 double / 8 tbyte), and discard through
//!   [`crate::hh16_1000::thunk_FUN_1000_0747`] at asm 21c3/21c9 (the
//!   `jmp [ds:0x4e60]` vector, asm 3e32 — the x87 drop; the asm's
//!   ax-preservation across it is the local `gate` here).
//! * `%n` / `%c` / `%s` / `%[` / `%p` stores are plain ES:DI far writes
//!   (stosw/stosb) at the fetched out pointer.
//!
//! ## Residual notes (documented, not papered over)
//!
//! * The landed FUN_1000_3b69 EOF return skips the asm's internal
//!   unget+count-dec (asm 3c11-3c1e): its EOF `count` is +1 versus the
//!   asm's `add es:[di]` and the cursor sits one past instead of on the
//!   sentinel. Observationally equivalent through THIS engine — an EOF
//!   status bails through 2375 (whose own `unget(cur,0xffff)` asm 2375-2380
//!   rewinds) before `%n` could ever read `[bp-6]`.
//! * The 2392 whitespace skip and the 21d1/20e5/2124/2100 `call next;
//!   jmp away` pairs are the Borland computed-return trick (`pop cx; add
//!   cx,3; jmp cx`, asm 23b2-23b6); ported as ordinary returns — the
//!   +3 skips the 3-byte `jmp`, so each pair's successor address is the
//!   natural continuation.
//! * The `FUN_1000_3b69` doc line "the printf emit engine"
//!   (hh16_1000.rs:3739) is a label slip — the body and the seam note
//!   (hh16_1000.rs:470) agree it is the integer reader; not this file's
//!   to rename.

#![allow(non_snake_case)] // asm-native symbol names (FUN_1000_1f52 et al.)

use crate::hh16_1000::{
    thunk_FUN_1000_042c, thunk_FUN_1000_0747, thunk_FUN_1000_074f, DGROUP_SEG, ScanIo,
    Seg1000ExeHost, FUN_1000_3b69,
};
use crate::maint::Far;
use crate::seg1000::Tbyte;

// =====================================================================
// Named hex law (w60-review N8): every bare-hex value the body uses,
// named once from the module header's asm evidence — the cites live on
// the consts, the full law in the header tables above. Naming only.
// =====================================================================

/// The engine's flags byte `[bp-1]`, init = [`FLG_FAR`] (asm 200a); the
/// bit law is the header's "Flags byte" section.
/// 0x01 — `*` suppress (class 4, asm 2035): consume, store nothing, take
/// no vararg slot.
const FLG_SUPPRESS: u8 = 0x01;
/// 0x02 — `h` accepted-ignored (no reader; 16-bit is the default store).
const FLG_H: u8 = 0x02;
/// 0x04 — `l` (asm 2055); also set directly for uppercase D/O/U (asm
/// 208c-2097) — the 32-bit store bit.
const FLG_LONG: u8 = 0x04;
/// 0x08 — `L` (asm 204f) — the long-double/tbyte store bit (size 8 in
/// the 21ba store law).
const FLG_LONG_DOUBLE: u8 = 0x08;
/// 0x10 — `^` scanset negate (asm 2292; cleared on set entry, asm 228a).
const FLG_NEGATE: u8 = 0x10;
/// 0x20 — `F` far (asm 2067), cleared by `N` (asm 2061); the init state
/// (asm 200a). Far vararg slots (+4 fetch) and far pointer stores.
const FLG_FAR: u8 = 0x20;

/// The directive class table base `ds:0x4670` — byte per char, indexed
/// by the raw char (header "Dispatch"; the bytes are the tests'
/// `CLASS_TABLE`, dumped from iso_extract/HH16.EXE).
const CLASS_TABLE_BASE: u16 = 0x4670;
/// The class bound (asm 2019-2024): the `cs:0x2426` jump table holds 22
/// word entries, classes 0..=0x15; above it exits EOF-style (0x2375).
const CLASS_MAX: u8 = 0x15;

/// `[bp-0xa]` width sentinel — 0xffff = unset (header frame contract;
/// set at asm 2002).
const WIDTH_UNSET: u16 = 0xffff;
/// The width sign bit doubles as the unset marker; every real use strips
/// it (`& 0x7fff`: asm 20b9 push, 20fb, 21e3, 22e1, 3ba2).
const WIDTH_MASK: u16 = 0x7fff;

/// The byte sign bit — the asm's high-byte law: a directive char >= 0x80
/// bails (asm 2015 `cbw` + `js`), and input/fmt bytes >= 0x80 skip the
/// class-table lookup entirely (asm 1fad/1fb9, 2206, 23a7).
const CHAR_HIGH_BIT: u8 = 0x80;

/// The ASCII case bit IN A DIRECTIVE CHAR (not a flags bit): asm
/// 208c-2097 `test di,0x20` — only an uppercase non-X directive takes
/// the 32-bit store (D/O/U; X stays 16-bit).
const ASCII_CASE_BIT: u8 = 0x20;

/// The shared EOF exit's unget char arg (asm 2375-2380): 0xffff is the
/// -1 dummy — 0x336e only decs the cursor's off word.
const UNGET_DUMMY_ARG: u16 = 0xffff;
/// The engine's EOF return (asm 2383-2387 cmp/sbb: zero assignments ->
/// 0xffff) — the header's exit-EOF law.
const EOF_RETURN: u16 = 0xffff;

/// The outcome of a walk stage that re-enters the format loop.
enum Step {
    /// `jmp 0x1f83` / `jmp 0x1f86` — keep walking (si reloaded from
    /// [bp+0xc] or carried; both re-enter the same lodsb loop).
    Walk,
    /// `jmp 0x238b` — leave with ax = assignments (no rewind).
    Fail,
    /// `jmp 0x2375` — the EOF exit: `unget(cur,0xffff)` (asm 2375-2380)
    /// then the cmp/sbb law (asm 2383-2387).
    Eof,
}

/// `FUN_1000_1f52` @1000:1f52 — the `%`-family scanf engine (asm
/// 1f52-2469, 0x518 bytes). Args are the pushed frame verbatim: `get`/
/// `unget` near callback offsets, `cur` far pointer to the caller's cursor
/// variable, `fmt` far, `va` far pointer to the first vararg slot. See the
/// module header for the full contract; per-stage asm cites inline.
pub fn FUN_1000_1f52(
    env: &mut dyn Seg1000ExeHost,
    get: u16,
    unget: u16,
    cur: Far,
    fmt: Far,
    mut va: Far,
) -> u16 {
    let mut assignments: u16 = 0; // [bp-4]  (asm 1f5a)
    let mut consumed: u16 = 0; // [bp-6]  (asm 1f5f)
    let mut width: u16; // [bp-0xa]
    let mut flags: u8; // [bp-1]
    // es:si = fmt (asm 1f83/1f86); [bp+0xc] refreshes only at the
    // directive resume points (asm 2011/22de).
    let mut fmt_pos = fmt;
    let mut fmt_resume = fmt;

    'walk: loop {
        // ---- 1f89: lodsb (walk head) ----
        let c = next_fmt_byte(env, &mut fmt_pos);
        // 1f8b: NUL -> 1fff -> 238b (normal end, ax = assignments)
        if c == 0 {
            return assignments;
        }
        if c != b'%' {
            // ---- 1f93-1ffd: the literal path ----
            match literal_1f93(env, get, unget, cur, c as i8 as i16 as u16, &mut consumed) {
                Step::Walk => continue 'walk, // 1f86 / 1fe6
                Step::Fail => return assignments, // 1fe8-1ff9 -> 238b
                Step::Eof => return exit_eof_2375(env, unget, cur, assignments), // 1fd3
            }
        }

        // ---- 2002-2032: the `%` directive parse ----
        // 2002: width = none; 200a: flags = 0x20 (FAR default)
        width = WIDTH_UNSET;
        flags = FLG_FAR;
        let mut cls: u8;
        let conv_dc: u8; // the conversion's directive char (asm di)
        loop {
            // 200e: lodsb; 2011: [bp+0xc] = si (the post-directive resume)
            let dc = next_fmt_byte(env, &mut fmt_pos);
            fmt_resume.off = fmt_pos.off;
            // 2015: cbw + `or di,di; js` — chars >= 0x80 bail (2032 -> 238b)
            if dc >= CHAR_HIGH_BIT {
                return assignments;
            }
            // 2019-201f: class table read + the >0x15 bound
            cls = env.dgroup_byte(CLASS_TABLE_BASE + dc as u16);
            if cls > CLASS_MAX {
                // 2024: jmp 0x2375 — the EOF-style exit (rewind + sbb law)
                return exit_eof_2375(env, unget, cur, assignments);
            }
            match cls {
                // jump-table rows 0/1/2 -> 238b (fail)
                0 | 1 | 2 => return assignments,
                // 3 -> 202e: `%%` — literal-match '%' through the 1f93 path
                3 => {
                    match literal_1f93(env, get, unget, cur, b'%' as u16, &mut consumed) {
                        Step::Walk => continue 'walk,
                        Step::Fail => return assignments,
                        Step::Eof => return exit_eof_2375(env, unget, cur, assignments),
                    }
                }
                // 4 -> 2035: '*' suppress
                4 => flags |= FLG_SUPPRESS,
                // 5 -> 203b: width digit (16-bit wrap: `mul` + `add`)
                5 => {
                    let d = (dc - b'0') as u16;
                    let old = width;
                    width = d; // xchg [bp-0xa],di
                    if (old as i16) >= 0 {
                        // jl not taken: width = d + 10*old (asm 2045-204a)
                        width = d.wrapping_add(old.wrapping_mul(10));
                    }
                }
                11 => flags |= FLG_LONG_DOUBLE, // 'L' -> 204f
                12 => flags |= FLG_H,   // 'h' -> 205b
                13 => flags |= FLG_LONG, // 'l' -> 2055
                20 => flags &= !FLG_FAR, // 'N' -> 2061 (clears the FAR bit)
                21 => flags |= FLG_FAR, // 'F' -> 2067
                // conversion classes leave the parse loop
                6 | 7 | 8 | 9 | 10 | 14 | 15 | 16 | 17 | 18 | 19 => {
                    conv_dc = dc;
                    break;
                }
                _ => unreachable!("cls <= 0x15"),
            }
        }

        // ---- the conversion handlers (each ends `jmp 0x1f83` or exits) ----
        match cls {
            // 6 -> 2236: %c (width chars, default 1, exact count)
            6 => {
                // 223c: the out pointer exists iff the suppress bit is clear
                // (have_out used to mirror `flags & FLG_SUPPRESS == 0` in parallel —
                // one source of truth now).
                let mut out = if flags & FLG_SUPPRESS == 0 {
                    Some(va_fetch_1f66(env, &mut va, flags))
                } else {
                    None
                };
                // 223f-2249: n = width (0xffff -> 1); n == 0 skips the loop
                let mut n: u16 = if (width as i16) < 0 { 1 } else { width };
                if n != 0 {
                    loop {
                        consumed = consumed.wrapping_add(1); // 224b
                        let g = env.cb_getc(get, cur); // 2255
                        if (g as i16) < 0 {
                            // 225e -> 2276 -> 2375 (the shared exit rewinds)
                            return exit_eof_2375(env, unget, cur, assignments);
                        }
                        if let Some(p) = out.as_mut() {
                            env.far_set_byte(*p, 0, g as u8); // 2266 stosb
                            p.off = p.off.wrapping_add(1);
                        }
                        n = n.wrapping_sub(1); // 2267 dec si
                        if (n as i16) <= 0 {
                            break;
                        }
                    }
                }
                if flags & FLG_SUPPRESS == 0 {
                    assignments = assignments.wrapping_add(1); // 2270
                }
            }
            // 7/8/9/14/18 -> 207b-20b9: integer conversions through 3b69
            7 | 8 | 9 | 14 | 18 => {
                let base: u32 = match cls {
                    7 | 8 => 10,  // 2080
                    9 => 0,       // 208a: auto (3b69's 0/0x law)
                    14 => 8,      // 207b
                    18 => 16,     // 2085
                    _ => unreachable!(),
                };
                // 208c-2097: `test di,0x20` / `cmp di,0x58` / `or [bp-1],4`
                // — only an UPPERCASE non-X directive takes the 32-bit
                // store (%D/%O/%U; %X stays 16-bit, lowercase skips).
                if (conv_dc & ASCII_CASE_BIT) == 0 && conv_dc != b'X' {
                    flags |= FLG_LONG;
                }
                let io = ScanIo { getc: get, ungetc: unget, data: cur };
                // The gate probe reads the cursor BEFORE the reader runs
                // (the asm decides the gate inside 3b69 on the first
                // candidate; after the call the cursor has moved).
                let probe = (
                    env.far_word(cur, 0).unwrap_or(0),
                    env.far_word(cur, 2).unwrap_or(0),
                );
                let w = width & WIDTH_MASK;
                // 20b9: call 0x3b69; the asm writes consumed += count
                // (asm 3ce1-3ce7) and gate = status (asm 3cea-3cf0).
                let (mut v, mut count, mut status) = FUN_1000_3b69(env, &io, base, w as i32);
                // The gate word (see int_gate_1): EOF keeps 0xffff, the
                // overflow latch keeps 2, and the landed body's ambiguous
                // 0 resolves through the asm's own first-candidate law.
                let (cand_ok, saw_0x) = int_gate_1(env, probe, base, width);
                // (A) auto-base fixup: the asm consumes the 0x/0X prefix
                // (asm 3c4c-3c59) but the landed body re-validates the x as
                // a digit, breaks, and ungets it — detect the ungot prefix
                // and re-drive one hex read from it (the decomp's 3c72 loop
                // then parses the rest at base 16).
                if base == 0 && saw_0x && status == 0 {
                    env.cb_getc(get, cur); // consume the prefix x/X
                    let (v2, count2, status2) = FUN_1000_3b69(env, &io, 16, w as i32);
                    count += 1 + count2;
                    if (status2 as i16) < 0 {
                        // "0x" at EOF: the asm's loop fetch-then-ungets the
                        // terminator (asm 3cc1); the landed EOF path skips
                        // its unget, so restore the cursor here.
                        env.cb_ungetc(unget, 0, cur);
                        count -= 1;
                        status = 1;
                    } else {
                        v = v2;
                        status = status2;
                    }
                }
                // (B) width-break fixup: the asm's width-exhaust exit goes
                // straight to the writes (asm 3c75 `jl 3cd1`), but the
                // landed shared tail ungets the LAST ACCUMULATED digit and
                // rolls count back. count == w identifies exactly that
                // break; one re-get restores the asm cursor (the asm's
                // count law already equals the landed count here).
                if status == 0 && w > 0 && count == w as i32 {
                    env.cb_getc(get, cur);
                }
                consumed = consumed.wrapping_add(count as u16);
                let gate: i16 = match status {
                    s if (s as i16) < 0 => -1,
                    2 => 2,
                    _ => {
                        if cand_ok {
                            1
                        } else {
                            0
                        }
                    }
                };
                // 20bf: cmp [bp-8],0 / jle
                if gate <= 0 {
                    if gate < 0 {
                        return exit_eof_2375(env, unget, cur, assignments); // 20dd jl -> 2375
                    }
                    return assignments; // 20df -> 238b (matching failure)
                }
                if flags & FLG_SUPPRESS == 0 {
                    assignments = assignments.wrapping_add(1); // 20cb
                    let out = va_fetch_1f66(env, &mut va, flags); // 20ce
                    env.far_set_word(out, 0, v as u16); // 20d1 stosw (ax = lo)
                    if flags & FLG_LONG != 0 {
                        // 20d2-20d9: hi word (dx) for the long forms
                        env.far_set_word(out, 2, (v >> 16) as u16);
                    }
                }
            }
            // 10 -> 215f: the real conversions through 042c + 074f
            10 => {
                let io = ScanIo { getc: get, ungetc: unget, data: cur };
                // 217c: call 0x3e2a (jmp [ds:0x4e5c]) -> FUN_1000_042c;
                // consumed += .consumed, gate = .status (the 042c out law).
                let r = thunk_FUN_1000_042c(env, &io, (width & WIDTH_MASK) as i32);
                consumed = consumed.wrapping_add(r.consumed as u16);
                let gate = r.status as i16;
                if gate <= 0 {
                    // 21c9: call 0x3e32 (x87 drop; the asm's ax survives as
                    // `gate` here); < 0 -> 2375, else 238b.
                    thunk_FUN_1000_0747(env);
                    if gate < 0 {
                        return exit_eof_2375(env, unget, cur, assignments);
                    }
                    return assignments;
                }
                if flags & FLG_SUPPRESS != 0 {
                    // 21c3: suppressed — drop the parked value, no store
                    thunk_FUN_1000_0747(env);
                } else {
                    assignments = assignments.wrapping_add(1); // 2193
                    let out = va_fetch_1f66(env, &mut va, flags); // 2190
                    // 2196-21ae: size = l ? 4 : L ? 8 : 0 (float/double/tbyte)
                    let size: u16 = if flags & FLG_LONG != 0 {
                        4
                    } else if flags & FLG_LONG_DOUBLE != 0 {
                        8
                    } else {
                        0
                    };
                    // 21ba: call 0x3e2e -> FUN_1000_074f(out, size, st0)
                    thunk_FUN_1000_074f(env, out, size, Tbyte::from_f64(r.real));
                }
            }
            // 15 -> 21d1 -> 2392: %s (ws skip, then the width-limited copy)
            15 => {
                // 21d1: call 21d4 -> 2392; the ret-trick lands at 21d7.
                let mut pend = match ws_skip_2392(env, get, cur, &mut consumed) {
                    Some(c) => c,
                    None => return exit_eof_2375(env, unget, cur, assignments), // 23ba
                };
                let mut out = Far::NULL;
                if flags & FLG_SUPPRESS == 0 {
                    out = va_fetch_1f66(env, &mut va, flags); // 21dd
                    assignments = assignments.wrapping_add(1); // 21e0
                }
                // 21e3: width &= WIDTH_MASK; zero -> straight to the finisher
                let mut w = width & WIDTH_MASK;
                if w != 0 {
                    loop {
                        // 21ea: store the pending char (al from the skip/get)
                        if flags & FLG_SUPPRESS == 0 {
                            env.far_set_byte(out, 0, pend as u8);
                            out.off = out.off.wrapping_add(1);
                        }
                        consumed = consumed.wrapping_add(1); // 21f1
                        let c = env.cb_getc(get, cur); // 21f4-21fb
                        pend = c;
                        // 2204: jle 2218 — NUL/EOF finish (pend rides in ax)
                        if (pend as i16) <= 0 {
                            break;
                        }
                        // 2206-2211: class <= 1 (ws) finishes too
                        if (pend as u32) < CHAR_HIGH_BIT as u32
                            && env.dgroup_byte(CLASS_TABLE_BASE + (pend as u8) as u16) <= 1
                        {
                            break;
                        }
                        w = w.wrapping_sub(1); // 2213
                        if (w as i16) <= 0 {
                            break; // 2216 jg fall
                        }
                    }
                }
                // 2218: unget the terminator (asm pushes ax = pend), roll
                // the consumed++ back, NUL-terminate unless suppressed.
                env.cb_ungetc(unget, pend as u16, cur); // 221f
                consumed = consumed.wrapping_sub(1); // 2227
                if flags & FLG_SUPPRESS == 0 {
                    env.far_set_byte(out, 0, 0); // 2230-2232
                }
            }
            // 16 -> 2279: the scanset %[ (and the harmless %])
            16 => {
                let mut bmp = [0u8; 32]; // 227d-2285 ([bp-0x2a], 0x10 words)
                flags &= !FLG_NEGATE; // 228a: clear the negate bit
                let mut dc = next_fmt_byte(env, &mut fmt_pos); // 2288 lodsb
                if dc == b'^' {
                    flags |= FLG_NEGATE; // 2292
                    dc = next_fmt_byte(env, &mut fmt_pos); // 2296
                }
                loop {
                    // 2298-22aa: set bit dc in the bitmap
                    bmp[(dc >> 3) as usize] |= 1 << (dc & 7);
                    let c = next_fmt_byte(env, &mut fmt_pos); // 22ac
                    if c == 0 {
                        return assignments; // 22ae/22db -> 238b (unterminated)
                    }
                    if c == b']' {
                        break; // 22b2/22de
                    }
                    if c == b'-' {
                        // 22ba: peek (do not consume) the char after '-'
                        let nx = env.far_byte(fmt_pos, 0).unwrap_or(0);
                        // 22ba `cmp dl,[es:si]; ja` / 22bf `cmp ...,0x5d; je`:
                        // lo > hi, or the next char is ']' -> '-' is an
                        // ordinary member (229a with al = '-')
                        if dc > nx || nx == b']' {
                            dc = b'-';
                            continue;
                        }
                        // 22c5: consume hi; 22c7/22c9: lo == hi adds nothing
                        let hi = next_fmt_byte(env, &mut fmt_pos);
                        if hi != dc {
                            // 22cb-22d7: the sequential-bit fill sets
                            // lo+1 ..= hi (rol ch,1 / adc di,0 walk)
                            let mut v = dc.wrapping_add(1);
                            loop {
                                bmp[(v >> 3) as usize] |= 1 << (v & 7);
                                if v == hi {
                                    break;
                                }
                                v = v.wrapping_add(1);
                            }
                        }
                        continue; // 22d9 -> 22ac
                    }
                    dc = c;
                }
                // 22de: [bp+0xc] = si (resume AFTER the ']')
                fmt_resume.off = fmt_pos.off;
                width &= WIDTH_MASK; // 22e1
                let mut n = width; // 22e6
                let mut out = Far::NULL;
                if flags & FLG_SUPPRESS == 0 {
                    out = va_fetch_1f66(env, &mut va, flags); // 22ef
                }
                loop {
                    n = n.wrapping_sub(1);
                    if (n as i16) < 0 {
                        break; // 22f3 jl 234e: width chars stored
                    }
                    consumed = consumed.wrapping_add(1); // 22f5
                    let c = env.cb_getc(get, cur); // 22ff
                    if (c as i16) < 0 {
                        // 2308 -> 2363: EOF path
                        n = n.wrapping_add(1); // 2363 inc si
                        if n >= width {
                            // 2367 jge 2375: EOF on the FIRST char — no
                            // assignment, no NUL
                            return exit_eof_2375(env, unget, cur, assignments);
                        }
                        if flags & FLG_SUPPRESS == 0 {
                            env.far_set_byte(out, 0, 0); // 236f NUL
                            assignments = assignments.wrapping_add(1); // 2372
                        }
                        return exit_eof_2375(env, unget, cur, assignments);
                    }
                    // 230a-2318: bitmap test
                    let hit = (bmp[(c as u8 >> 3) as usize] >> (c as u8 & 7)) & 1 == 1;
                    let accept = if flags & FLG_NEGATE != 0 { !hit } else { hit };
                    if !accept {
                        // 2336-2345: unget + roll the consumed++ back
                        env.cb_ungetc(unget, c as u16, cur);
                        consumed = consumed.wrapping_sub(1);
                        n = n.wrapping_add(1); // 2348 inc si
                        if n >= width {
                            // 234c jge 2357: reject on the FIRST char —
                            // no assignment, but the NUL still lands
                            if flags & FLG_SUPPRESS == 0 {
                                env.far_set_byte(out, 0, 0); // 235d
                            }
                            fmt_pos = fmt_resume; // 2360 -> 1f83
                            continue 'walk;
                        }
                        break; // 234e: assignment + NUL + resume
                    }
                    if flags & FLG_SUPPRESS == 0 {
                        env.far_set_byte(out, 0, c as u8); // 2333 stosb
                        out.off = out.off.wrapping_add(1);
                    }
                }
                // 234e-235f: assignments++ (unless suppressed) + NUL store,
                // then the shared `jmp 0x1f83` resume at the arm's end.
                if flags & FLG_SUPPRESS == 0 {
                    assignments = assignments.wrapping_add(1); // 2354
                    env.far_set_byte(out, 0, 0); // 235d
                }
            }
            // 17 -> 206d: %n — stores [bp-6] (the consumed counter),
            // NEVER counts as an assignment (asm has no inc [bp-4]).
            17 => {
                let val = consumed; // 206d mov ax,[bp-6]
                if flags & FLG_SUPPRESS == 0 {
                    // 2076 je / 2078: suppressed -> straight to 1f83
                    let out = va_fetch_1f66(env, &mut va, flags); // 20ce
                    env.far_set_word(out, 0, val); // 20d1 stosw
                    if flags & FLG_LONG != 0 {
                        env.far_set_word(out, 2, 0); // 20d2-20d9 (dx = 0)
                    }
                }
            }
            // 19 -> 20e5: %p — ws skip, then <= 4 hex digits; ':' runs a
            // second parse (the far "1234:5678" form). DS fills the seg
            // for the plain form (asm 2120 mov bx,ds; the port's DS law
            // is DGROUP_SEG, hh16_1000.rs:248).
            19 => {
                let c0 = match ws_skip_2392(env, get, cur, &mut consumed) {
                    Some(c) => c,
                    None => return exit_eof_2375(env, unget, cur, assignments),
                };
                env.cb_ungetc(unget, c0 as u16, cur); // 20eb
                consumed = consumed.wrapping_sub(1); // 20f8
                width &= WIDTH_MASK; // 20fb
                let (off1, stop) = match hex4_23bd(env, get, cur, &mut width, &mut consumed) {
                    Some(r) => r,
                    None => return exit_eof_2375(env, unget, cur, assignments), // 241e
                };
                let (offset, seg_word) = if stop == b':' as i32 {
                    // 2124: second parse; 212a pop bx = the first parse
                    let (off2, stop2) = match hex4_23bd(env, get, cur, &mut width, &mut consumed) {
                        Some(r) => r,
                        None => return exit_eof_2375(env, unget, cur, assignments),
                    };
                    if stop2 > 0 {
                        env.cb_ungetc(unget, stop2 as u16, cur); // 2131-2138
                        consumed = consumed.wrapping_sub(1); // 213e
                    }
                    (off2, off1)
                } else {
                    if stop > 0 {
                        env.cb_ungetc(unget, stop as u16, cur); // 210f-2116
                        consumed = consumed.wrapping_sub(1); // 211c
                    }
                    (off1, DGROUP_SEG) // 211f pop dx; 2120 mov bx,ds
                };
                if flags & FLG_SUPPRESS == 0 {
                    let out = va_fetch_1f66(env, &mut va, flags); // 2149
                    assignments = assignments.wrapping_add(1); // 214c
                    env.far_set_word(out, 0, offset); // 214f-2150
                    if flags & FLG_FAR != 0 {
                        env.far_set_word(out, 2, seg_word); // 2151-2158
                    }
                }
            }
            _ => unreachable!("conversion classes only"),
        }
        // every handler's tail is `jmp 0x1f83`: si reloads from [bp+0xc]
        fmt_pos = fmt_resume;
    }
}

/// The integer-conversion probe, reconstructed where the landed
/// [`FUN_1000_3b69`] tuple is lossy. The asm 3b69 writes the engine's
/// `[bp-8]` gate word itself: 1 inited at entry (asm 3b7a), 0 on the
/// first-candidate-is-not-a-digit exit (asm 3c0c), 2 on the overflow
/// latch (asm 3d04), 0xffff on EOF (asm 3c05). The landed Rust body
/// returns status in {0, 2, 0xffff} — its 0 conflates the asm's success-1
/// and no-digit-0 (both `%d` on "12" and `%d` on " x" return status 0) —
/// so this helper replays the asm's own decision procedure (asm
/// 3ba7-3c59) as a PURE PEEK over the pre-call cursor snapshot: the ws
/// run costs no width (asm 3b7f-3b9f), the unconditional width dec
/// happens once (asm 3ba2), the sign and the base-0 `0`/`0x` prefix laws
/// follow asm 3ba7-3c59, and the char is validated against the base
/// exactly like the 3b3a digit helper. Returns (gate-ok, saw-0x-prefix);
/// the second flag drives the [`FUN_1000_1f52`] auto-base fixup. The
/// `hh16_1000.rs` body is not this wave's file; if it later emits the asm
/// gate word directly, this helper becomes a one-line passthrough.
fn int_gate_1(env: &mut dyn Seg1000ExeHost, probe: (u16, u16), base: u32, width: u16) -> (bool, bool) {
    // the probed {cursor off, cursor seg} snapshot (pre-call position)
    let at = |env: &mut dyn Seg1000ExeHost, o: u16| -> u8 {
        env.far_byte(Far { off: o, seg: probe.1 }, 0).unwrap_or(0)
    };
    let mut o = probe.0;
    let mut c = at(env, o);
    // 3b7f-3b9f: whitespace run (the engine's own ds:0x4670 class-1 law),
    // no width cost
    while c != 0 && c < CHAR_HIGH_BIT && env.dgroup_byte(CLASS_TABLE_BASE.wrapping_add(c as u16)) == 1 {
        o = o.wrapping_add(1);
        c = at(env, o);
    }
    if c == 0 || c >= CHAR_HIGH_BIT {
        return (false, false); // NUL/EOF/high byte: never a digit
    }
    // 3ba2: the unconditional width dec (width 0 fails the gate, asm 3ba5)
    let w = (width & WIDTH_MASK).wrapping_sub(1);
    if width & WIDTH_MASK == 0 {
        return (false, false);
    }
    // 3ba7-3bb0: optional sign, each arm width-gated (the landed body's
    // `width < 1` / `width - 1 < 1` laws)
    if c == b'+' || c == b'-' {
        if c == b'-' && w < 1 {
            return (false, false);
        }
        o = o.wrapping_add(1);
        c = at(env, o);
        if c == 0 || c >= CHAR_HIGH_BIT {
            return (false, false);
        }
    }
    // 3c2a-3c59: the base select + first-candidate validity
    let d = match c {
        b'0'..=b'9' => (c - b'0') as u32,
        b'a'..=b'z' => (c - b'a' + 10) as u32,
        b'A'..=b'Z' => (c - b'A' + 10) as u32,
        _ => return (false, false),
    };
    if base == 0 {
        // auto: '0' always converts (bare "0" -> octal 0, "0x.." -> hex);
        // any other char must be a decimal digit. The x/X after the '0'
        // is the consumed prefix (asm 3c4c-3c59).
        if c == b'0' {
            let nx = at(env, o.wrapping_add(1));
            return (true, nx == b'x' || nx == b'X');
        }
        (d < 10, false)
    } else {
        (d < base, false)
    }
}

/// asm 1f66-1f80 — the va fetch: far slots hold a far (ES:DI = the far at
/// the slot, +4, asm 1f6f-1f76); near slots hold a DS-offset word (ES
/// reloaded from ds via `push ds; pop es`, asm 1f77-1f80).
fn va_fetch_1f66(env: &mut dyn Seg1000ExeHost, va: &mut Far, flags: u8) -> Far {
    if flags & FLG_FAR != 0 {
        let off = env.far_word(*va, 0).unwrap_or(0);
        let seg = env.far_word(*va, 2).unwrap_or(0);
        va.off = va.off.wrapping_add(4);
        Far { off, seg }
    } else {
        let off = env.far_word(*va, 0).unwrap_or(0);
        va.off = va.off.wrapping_add(2);
        Far { off, seg: DGROUP_SEG }
    }
}

/// asm 2375-2387 — the shared EOF exit: `unget(cur, 0xffff)` (the -1 is
/// the dummy char arg; 0x336e only decs the cursor's off word), then
/// `cmp [bp-4],1; sbb [bp-4],0` — zero assignments become 0xffff.
fn exit_eof_2375(env: &mut dyn Seg1000ExeHost, unget: u16, cur: Far, assignments: u16) -> u16 {
    env.cb_ungetc(unget, UNGET_DUMMY_ARG, cur);
    if assignments == 0 {
        EOF_RETURN
    } else {
        assignments
    }
}

/// asm 1f93-1ffc — the literal stage for fmt char `fc` (sign-extended):
/// consumed++, get; EOF -> Eof (1fa4 -> 1fd3). Whitespace in the fmt
/// munches greedily (1fad-1fd1); any other char must match exactly,
/// else unget + consumed-- + Fail (1fe8-1ff9).
fn literal_1f93(
    env: &mut dyn Seg1000ExeHost,
    get: u16,
    unget: u16,
    cur: Far,
    fc: u16,
    consumed: &mut u16,
) -> Step {
    *consumed = consumed.wrapping_add(1); // 1f95
    let mut c = env.cb_getc(get, cur); // 1f98-1f9e
    if (c as i16) < 0 {
        return Step::Eof; // 1fa4 jl 1fd3
    }
    // 1fa9/1fad: the munch loop only for a < 0x80 whitespace fmt char
    if fc < CHAR_HIGH_BIT as u16 && env.dgroup_byte(CLASS_TABLE_BASE + fc as u16) == 1 {
        loop {
            let cc = c;
            // 1fb5/1fb9: input >= 0x80 or class != 1 -> unget and move on
            if cc >= CHAR_HIGH_BIT as i32
                || env.dgroup_byte(CLASS_TABLE_BASE.wrapping_add(cc as u16)) != 1
            {
                env.cb_ungetc(unget, cc as u16, cur); // 1fd6-1fdd
                *consumed = consumed.wrapping_sub(1); // 1fe3
                return Step::Walk; // 1fe6 -> 1f86
            }
            *consumed = consumed.wrapping_add(1); // 1fc0
            c = env.cb_getc(get, cur); // 1fc3-1fc9
            if c <= 0 {
                return Step::Eof; // 1fcf jg fall -> 1fd3 (NUL too, asm-truth)
            }
        }
    }
    if (c as i16) == (fc as i16) {
        Step::Walk // 1fea je 1f86
    } else {
        env.cb_ungetc(unget, c as u16, cur); // 1fec-1ff3
        *consumed = consumed.wrapping_sub(1); // 1fe3's twin at the mismatch
        Step::Fail // 1ffc -> 238b
    }
}

/// asm 2392-23bb — the whitespace skip ahead of %s/%p (entered through the
/// `call next; jmp 2392` pairs; `pop cx; add cx,3; jmp cx` at 23b2-23b6 is
/// the computed return). Returns the first non-ws char (ax at the return),
/// 0 for a NUL byte, None on EOF (23ba -> 2375). Each get counts into
/// `consumed` (asm 2392 inc happens BEFORE the get).
fn ws_skip_2392(env: &mut dyn Seg1000ExeHost, get: u16, cur: Far, consumed: &mut u16) -> Option<i32> {
    loop {
        *consumed = consumed.wrapping_add(1);
        let c = env.cb_getc(get, cur); // 2395-239b
        if c <= 0 {
            // 23b8: je 23b2 — ax == 0 rides to the continuation; < 0 EOF
            return if c == 0 { Some(0) } else { None };
        }
        if c >= CHAR_HIGH_BIT as i32 {
            return Some(c); // 23a7 js 23b2
        }
        if env.dgroup_byte(CLASS_TABLE_BASE.wrapping_add(c as u16)) != 1 {
            return Some(c); // 23aa/23b0: non-ws -> done
        }
    }
}

/// asm 23bd-241e — the %p nibble reader: at most 4 hex digits (cx = 4,
/// `dec cl; jl 2413` at 23de), width-gated per char (`dec [bp-0xa]` at
/// 23c2), nibble law `shl dx,1` x4 + `add dl,digit` (2405-240d), digit
/// classes 0-9 (23e2-23ec), A-F (23ee-2402 via -0x11), a-f (23f8 via
/// -0x20). Returns (accumulated, stop char in ax) — the stop char is the
/// invalid/terminating byte (or 0 when the width ran out, asm 2411 `sub
/// ax,ax`). Zero digits consumed -> None (2413 `cmp cl,4; je 241e` ->
/// 2375, the EOF-style exit).
fn hex4_23bd(
    env: &mut dyn Seg1000ExeHost,
    get: u16,
    cur: Far,
    width: &mut u16,
    consumed: &mut u16,
) -> Option<(u16, i32)> {
    let mut dx: u16 = 0;
    let mut count: i32 = 4;
    loop {
        *width = width.wrapping_sub(1); // 23c2 dec [bp-0xa]
        let mut stop = 0i32;
        if (*width as i16) < 0 {
            // 2411: sub ax,ax -> 2413
            return if count == 4 { None } else { Some((dx, stop)) };
        }
        *consumed = consumed.wrapping_add(1); // 23c9
        let c = env.cb_getc(get, cur); // 23cc-23d2
        stop = c;
        if c <= 0 {
            // 23da jle 2413
            return if count == 4 { None } else { Some((dx, stop)) };
        }
        count -= 1; // 23de dec cl
        if count < 0 {
            // 23e0 jl 2413: a 5th digit char ends the parse (ax = the char)
            return Some((dx, stop));
        }
        // 23e2-2402: the hex digit law (invalid -> 2413 with ax = char):
        // '0' base, then 'A' and 'a' deltas (the asm's -0x11 / -0x20)
        let d = (c as u8) as i16 - b'0' as i16;
        let nib: u16 = if d >= 0 && d < 10 {
            d as u16
        } else {
            let e = d - (b'A' - b'0') as i16;
            if e >= 0 && e < 6 {
                (e + 10) as u16
            } else {
                let f = e - (b'a' - b'A') as i16;
                if f >= 0 && f < 6 {
                    (f + 10) as u16
                } else {
                    return Some((dx, stop)); // 2413
                }
            }
        };
        // 2405-240d: dx = dx*16 + nibble (four shl 1 + add dl) — the add
        // is dl-only, so only the low byte of the nibble lands (nib <= 15).
        dx = dx.wrapping_shl(4).wrapping_add(nib & 0xff);
    }
}

/// One fmt byte + advance — the lodsb idiom, one home for all of it (the
/// 1f89 walk head, the 200e directive parse, and 2288/2296/22ac in the set
/// walk).
fn next_fmt_byte(env: &mut dyn Seg1000ExeHost, fmt: &mut Far) -> u8 {
    let b = env.far_byte(*fmt, 0).unwrap_or(0);
    fmt.off = fmt.off.wrapping_add(1);
    b
}

// =====================================================================
// Tests — every expectation hand-computed against the asm stages above.
// The host seeds the REAL class table (DGROUP:0x4670, dumped from
// iso_extract/HH16.EXE this wave) and models the 0x3344/0x336e callbacks
// through the landed FUN_1000_3344/FUN_1000_336e bodies (the asm law:
// les through the slot far, inc/dec the variable's off word in place).
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use crate::hh16_1000::{FUN_1000_3344, FUN_1000_336e};
    use std::collections::BTreeMap;

    /// DGROUP:0x4670, 0x100 bytes, read straight from the binary
    /// (HH16.EXE seg-1000 file base 0xa00 + 0x4670; rows: chars 0x00-0x0f,
    /// then 0x10-0x1f all literal, then 0x20.. — space/tab-class 1,
    /// '%'=3 '*'=4 digits=5, c=6 d=7 u=8 i=9 efFg=A L=B h=C o=E s=F
    /// ["] =10 n=11 x=12 p=13 N=14 F=15, all other ASCII 2).
    const CLASS_TABLE: [u8; 0x100] = {
        let mut t = [0x02u8; 0x100];
        t[0x00] = 0x00;
        t[0x09] = 0x01;
        t[0x0a] = 0x01;
        t[0x0b] = 0x01;
        t[0x0c] = 0x01;
        t[0x0d] = 0x01;
        t[0x20] = 0x01; // space
        t[b'%' as usize] = 0x03;
        t[b'*' as usize] = 0x04;
        let mut i = 0;
        while i < 10 {
            t[b'0' as usize + i] = 0x05;
            i += 1;
        }
        t[b'c' as usize] = 0x06;
        t[b'd' as usize] = 0x07;
        t[b'D' as usize] = 0x07;
        t[b'u' as usize] = 0x08;
        t[b'U' as usize] = 0x08;
        t[b'i' as usize] = 0x09;
        t[b'I' as usize] = 0x09;
        t[b'e' as usize] = 0x0a;
        t[b'E' as usize] = 0x0a;
        t[b'f' as usize] = 0x0a;
        t[b'F' as usize] = 0x0a;
        t[b'g' as usize] = 0x0a;
        t[b'G' as usize] = 0x0a;
        t[b'L' as usize] = 0x0b;
        t[b'h' as usize] = 0x0c;
        t[b'l' as usize] = 0x0d;
        t[b'o' as usize] = 0x0e;
        t[b'O' as usize] = 0x0e;
        t[b's' as usize] = 0x0f;
        t[b'[' as usize] = 0x10;
        t[b']' as usize] = 0x10;
        t[b'n' as usize] = 0x11;
        t[b'x' as usize] = 0x12;
        t[b'X' as usize] = 0x12;
        t[b'p' as usize] = 0x13;
        t[b'N' as usize] = 0x14;
        t
    };

    const SEG_IN: u16 = 0x2000; // the input/fmt/outs bank
    const SEG_SS: u16 = 0x3000; // the "stack" bank (cursor variable, va slots)

    struct ScanHost {
        dg: Vec<u8>,
        mem: BTreeMap<(u16, u16), u8>,
    }

    impl ScanHost {
        fn new() -> Self {
            let mut t = ScanHost { dg: vec![0; 0x5000], mem: BTreeMap::new() };
            t.dg[CLASS_TABLE_BASE as usize..CLASS_TABLE_BASE as usize + CLASS_TABLE.len()]
                .copy_from_slice(&CLASS_TABLE);
            t.dg[0x4a36] = b'.'; // FUN_1000_042c's decimal point (asm 0436-law)
            t
        }
        /// fmt at 0x2000:0, input at 0x2000:0x100; cursor var at
        /// 0x3000:0x7e00; three far out slots at 0x3000:0x8000 (+4 each),
        /// out buffers at 0x2000:0x1000/1100/1200. Returns the engine args.
        fn setup(&mut self, fmt: &str, input: &str) -> (u16, u16, Far, Far, Far) {
            for (i, &b) in fmt.as_bytes().iter().enumerate() {
                self.mem.insert((SEG_IN, i as u16), b);
            }
            self.mem.insert((SEG_IN, fmt.len() as u16), 0);
            for (i, &b) in input.as_bytes().iter().enumerate() {
                self.mem.insert((SEG_IN, 0x100 + i as u16), b);
            }
            self.mem.insert((SEG_IN, 0x100 + input.len() as u16), 0);
            // the cursor variable: {off, seg} of the input start
            self.sw(Far { off: 0x7e00, seg: SEG_SS }, 0, 0x100);
            self.sw(Far { off: 0x7e00, seg: SEG_SS }, 2, SEG_IN);
            // the three far va slots
            for (i, off) in [0x1000u16, 0x1100, 0x1200].into_iter().enumerate() {
                self.sw(Far { off: 0x8000 + i as u16 * 4, seg: SEG_SS }, 0, off);
                self.sw(Far { off: 0x8000 + i as u16 * 4, seg: SEG_SS }, 2, SEG_IN);
            }
            let cur = Far { off: 0x7e00, seg: SEG_SS };
            let va = Far { off: 0x8000, seg: SEG_SS };
            (0x3344, 0x336e, cur, Far { off: 0, seg: SEG_IN }, va)
        }
        fn fb(&self, at: Far, d: u16) -> Option<u8> {
            if at.seg == DGROUP_SEG {
                return self.dg.get(at.off.wrapping_add(d) as usize).copied();
            }
            self.mem.get(&(at.seg, at.off.wrapping_add(d))).copied()
        }
        fn sb(&mut self, at: Far, d: u16, v: u8) {
            if at.seg == DGROUP_SEG {
                let o = at.off.wrapping_add(d) as usize;
                if o < self.dg.len() {
                    self.dg[o] = v;
                }
                return;
            }
            self.mem.insert((at.seg, at.off.wrapping_add(d)), v);
        }
        fn fw(&self, at: Far, d: u16) -> Option<u16> {
            let lo = self.fb(at, d)?;
            let hi = self.fb(at, d.wrapping_add(1))?;
            Some(lo as u16 | ((hi as u16) << 8))
        }
        fn sw(&mut self, at: Far, d: u16, v: u16) {
            self.sb(at, d, (v & 0xff) as u8);
            self.sb(at, d.wrapping_add(1), (v >> 8) as u8);
        }
        /// The cursor variable's current off (where the scan stopped).
        fn cur_off(&self, cur: Far) -> u16 {
            self.fw(cur, 0).unwrap_or(0)
        }
        /// Out slot i's far + its stored bytes.
        fn out_far(&self, i: u16) -> Far {
            Far { off: self.fw(Far { off: 0x8000 + i * 4, seg: SEG_SS }, 0).unwrap_or(0), seg: SEG_IN }
        }
        fn out_bytes(&self, i: u16, n: usize) -> Vec<u8> {
            let at = self.out_far(i);
            (0..n).map(|k| self.fb(at, k as u16).unwrap_or(0)).collect()
        }
    }

    impl Seg1000ExeHost for ScanHost {
        fn dgroup_byte(&mut self, disp: u16) -> u8 {
            self.dg.get(disp as usize).copied().unwrap_or(0)
        }
        fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
            ScanHost::fb(self, at, disp)
        }
        fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
            ScanHost::sb(self, at, disp, v)
        }
        /// asm 3344-336d: les through the slot far, read the byte at the
        /// old {off,seg}, advance the variable's off word. Delegates to the
        /// landed FUN_1000_3344 body with the slot deref done here.
        fn cb_getc(&mut self, target: u16, data: Far) -> i32 {
            assert_eq!(target, 0x3344, "the engine pushes the 0x3344 literal");
            let mut c = Far {
                off: self.fw(data, 0).unwrap_or(0),
                seg: self.fw(data, 2).unwrap_or(0),
            };
            let r = FUN_1000_3344(self, &mut c);
            self.sw(data, 0, c.off);
            r as i16 as i32
        }
        /// asm 336e-337c: dec the variable's off word through the slot.
        fn cb_ungetc(&mut self, target: u16, _c: u16, mut data: Far) -> i32 {
            assert_eq!(target, 0x336e, "the engine pushes the 0x336e literal");
            FUN_1000_336e(self, &mut data);
            0
        }
    }

    fn run(t: &mut ScanHost, fmt: &str, input: &str) -> u16 {
        let (get, unget, cur, fmt_far, va) = t.setup(fmt, input);
        FUN_1000_1f52(t, get, unget, cur, fmt_far, va)
    }

    /// Leading whitespace: the fmt's own ws literal munches greedily
    /// (asm 1fb4-1fd1) and %s ws-skips via 2392 before copying.
    #[test]
    fn whitespace_munch_and_string_skip() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%d %s", "  42   hello");
        assert_eq!(r, 2);
        assert_eq!(t.out_bytes(0, 2), vec![42, 0]);
        assert_eq!(t.out_bytes(1, 6), vec![b'h', b'e', b'l', b'l', b'o', 0]);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x10c);
    }

    /// The AudioPort driver shape (FUN_1000_337d's consumer):
    /// "%hd,%hd,%hd" over "12,-34,7" -> 12 / -34 / 7, return 3, cursor
    /// parked at the NUL. Hand-trace: conv1 eats "12" (the ',' is fetched
    /// then pushed back), the literal ',' matches, conv2 parses -34 (the
    /// 0x20-flag far fetch takes the 4-byte slots), conv3 parses 7 and the
    /// trailing NUL get is ungot — cursor = 0x100+8.
    #[test]
    fn audioport_hd_hd_hd() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%hd,%hd,%hd", "12,-34,7");
        assert_eq!(r, 3);
        let o0 = t.out_bytes(0, 2);
        let o1 = t.out_bytes(1, 2);
        let o2 = t.out_bytes(2, 2);
        assert_eq!(u16::from_le_bytes([o0[0], o0[1]]), 12);
        assert_eq!(u16::from_le_bytes([o1[0], o1[1]]), (-34i16) as u16);
        assert_eq!(u16::from_le_bytes([o2[0], o2[1]]), 7);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x108);
    }

    /// The exit laws: EOF with zero assignments -> 0xffff (2375 cmp/sbb);
    /// a matching failure (no digits) -> 0 (238b raw); a literal
    /// mismatch mid-walk -> 0 with the mismatching char pushed back.
    #[test]
    fn exit_laws_eof_vs_fail() {
        let mut t = ScanHost::new();
        assert_eq!(run(&mut t, "%d", ""), 0xffff);
        // (a2) no digits at all -> matching failure, ax = 0, cursor reset
        let mut t = ScanHost::new();
        assert_eq!(run(&mut t, "%d", "x"), 0);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x100);
        // (a3) literal mismatch: 'a' matches, 'b' vs 'x' -> unget + fail
        let mut t = ScanHost::new();
        assert_eq!(run(&mut t, "ab%d", "ax9"), 0);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x101);
    }

    /// `%*d,%d` over "77,88": the suppressed conversion consumes and
    /// stores nothing AND takes no vararg slot (asm 20c5 skips the 1f66
    /// fetch), so the second conversion stores into the FIRST slot; the
    /// second slot stays sentinel.
    #[test]
    fn suppression_stops_the_store_but_not_the_scan() {
        let mut t = ScanHost::new();
        // sentinel so an unsuppressed slot-1 store would be visible
        t.mem.insert((SEG_IN, 0x1100), 0xa5);
        t.mem.insert((SEG_IN, 0x1101), 0x5a);
        let r = run(&mut t, "%*d,%d", "77,88");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 2), vec![88, 0]);
        assert_eq!(t.out_bytes(1, 2), vec![0xa5, 0x5a]);
    }

    /// `%3d%d` over "12345": the width caps conversion one at 123 (the
    /// '4' is never fetched), conversion two reads "45" -> 45, ax = 2.
    #[test]
    fn width_caps_then_the_next_conversion_continues() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%3d%d", "12345");
        assert_eq!(r, 2);
        assert_eq!(t.out_bytes(0, 2), vec![123, 0]);
        assert_eq!(t.out_bytes(1, 2), vec![45, 0]);
    }

    /// Bases: %i auto-detects the 0x prefix (the x is consumed as the
    /// prefix), %x reads hex, %o octal. "0x10,ff,17" -> 16 / 255 / 15.
    #[test]
    fn base_auto_hex_octal() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%i,%x,%o", "0x10,ff,17");
        assert_eq!(r, 3);
        assert_eq!(t.out_bytes(0, 2), vec![16, 0]);
        assert_eq!(t.out_bytes(1, 2), vec![255, 0]);
        assert_eq!(t.out_bytes(2, 2), vec![15, 0]);
    }

    /// `%ld` over "70000": the l-flag doubles the store (lo at +0,
    /// hi at +2). 70000 = 0x00011170.
    #[test]
    fn long_store_is_two_words() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%ld", "70000");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 4), vec![0x70, 0x11, 0x01, 0x00]);
    }

    /// `%4s|` over "abcdef|x": exactly four chars stored + the NUL, the
    /// 'e' is pushed back, the literal '|' then mismatches -> the failure
    /// exit returns the ONE completed assignment (ax = 1, not 0).
    #[test]
    fn string_width_unget_and_late_literal_mismatch() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%4s|", "abcdef|x");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 5), vec![b'a', b'b', b'c', b'd', 0]);
        // the fetched terminator 'e' is ungot back: cursor rests ON 'e'
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x104);
    }

    /// `%3c` over "xyz!": exactly three bytes, no terminator, ax = 1,
    /// cursor left at '!'.
    #[test]
    fn char_conversion_is_exact_and_unterminated() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%3c", "xyz!");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 4), vec![b'x', b'y', b'z', 0]);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x103);
    }

    /// Scansets: `%[a-f]` stops at the out-of-set char (pushed back,
    /// NUL-terminated, ax = 1); `%[^,]` negation stops at the comma.
    #[test]
    fn scanset_ranges_and_negation() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%[a-f]", "cabbage");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 6), vec![b'c', b'a', b'b', b'b', b'a', 0]);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x105);
        let mut t = ScanHost::new();
        let r = run(&mut t, "%[^,]", "ab,cd");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 3), vec![b'a', b'b', 0]);
        assert_eq!(t.cur_off(Far { off: 0x7e00, seg: SEG_SS }), 0x102);
    }

    /// `%d%n`: the %n store is the consumed-counter (4) and — the asm has
    /// no `inc [bp-4]` in the 206d band — does NOT raise the assignment
    /// count (ax = 1).
    #[test]
    fn n_conversion_stores_consumed_without_counting() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%d%n", "1234x");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 2), vec![0xd2, 0x04]); // 1234
        assert_eq!(t.out_bytes(1, 2), vec![4, 0]);
    }

    /// `%p`: the plain form parses 4 hex digits and — the 0x20 FAR flag
    /// is ON by default (asm 200a) — stores offset + DGROUP_SEG. The
    /// "1234:5678" form re-parses after the ':' (asm 2124) and stores
    /// 0x5678 with seg 0x1234 (asm 2157 stosw of bx).
    #[test]
    fn pointer_forms_near_default_far_and_seg_colon_offset() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%p;", "1f40;");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 4), vec![0x40, 0x1f, 0x50, 0x11]);
        let mut t = ScanHost::new();
        let r = run(&mut t, "%p", "1234:5678;");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 4), vec![0x78, 0x56, 0x34, 0x12]);
    }

    /// `%f` through the landed FUN_1000_042c: "2.5" parses as a float
    /// class (status 2), the size-0 (float) store writes the f32 bits
    /// 0x40200000 little-endian, ax = 1.
    #[test]
    fn real_conversion_stores_f32_bits() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "%f", "2.5z");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 4), vec![0x00, 0x00, 0x20, 0x40]);
    }

    /// `%%` is a literal-percent match (jump-table class 3 -> 202e -> the
    /// 1f93 path), then %d parses on. "100%%%d" over "100%7" -> 7, ax = 1.
    #[test]
    fn percent_percent_is_a_literal_match() {
        let mut t = ScanHost::new();
        let r = run(&mut t, "100%%%d", "100%7");
        assert_eq!(r, 1);
        assert_eq!(t.out_bytes(0, 2), vec![7, 0]);
    }
}
