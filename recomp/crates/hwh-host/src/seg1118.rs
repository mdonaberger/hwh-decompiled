//! hwh-host::seg1118 — the HH16.EXE disk-IO wrapper band (seg 1118, NE
//! entry 36, file 0x64800).
//!
//! The editor-lane vtable audit (.taskloom/tickets/face-asm/FINDINGS.md,
//! "VTABLE AUDIT") ranks vtable **+0x504 = the seg-1118 disk-IO band**.
//! Byte-verified against the builder (`FUN_1078_036d`, HH16 seg 1078):
//! the `mov word ptr es:[bx+0x504], 0xffff` store at 1078:0x179c carries
//! the NE reloc → **1118:01fd** (its neighbors: +0x500 → 1118:01ad, landed
//! in [`crate::hh16_tails::FUN_1118_01ad`]; +0x508 → 1118:0256, unported).
//!
//! 01fd is the third member of the `FUN_1118_00d6/01ad` family
//! (hh16_raw.c:38999/39040): build a candidate game-file path with the
//! 1118:009e path builder, then `_lopen`-probe it and hand the handle to
//! the caller. Family import ordinals (NE relocs, module 4 = KERNEL):
//! 01ad@0x1e2 → ord 0x4a = OpenFile(path, ofstruct, 0x200); 01fd@0x235 →
//! **ord 0x55 = _lopen(path, mode)** (3-word push = far path + mode word,
//! handle in ax with 0xffff = failure — the Win3.1 KERNEL export table:
//! 81 _lclose, 83 _lcreat, 84 _llseek, 85 _lopen; 0158's create-probe
//! pair ord 0x53/0x51 and 0256's `_lclose` at 0x272 cohere with the same
//! shapes). The +0x508 follower (`1118:0256` = `_lclose([bp+6])` when !=
//! -1) closes exactly the handle 01fd stores — MAIN16's chain at
//! main16_raw.c:9302-9306 runs "if the +0x504 probe returned 0, call
//! +0x508".
//!
//! Consumers (MAIN16 editor, `(**(DAT_11c0_4f0c + 0x504))`):
//! main16_raw.c:8586 (mode index 3 → table word 0x0012), :8601 (index 1 →
//! 0x0020), :9302 (+ the 0x508 release). The engine-side caller is the
//! seg-1080 rope walk — [`crate::hh16_1080::fun_1080_0c11`] asm
//! 0x0c60-0x0c76 pushes `(c, d, 1, e, f)` and cleans 0xa bytes, modeled
//! by the [`crate::hh16_1080::Seg1080Host::rope_resolve_01fd`] seam.
//!
//! Remain (honest): only the +0x504 entry is ported here. Still
//! unported in seg 1118: 00d6 (OpenFile 0x4000 probe — a seam at
//! [`crate::hh16_1110::Seg1110Host::rope_render_00d6`]), 00f0/0158/0256/
//! 027d (the rest of the disk-IO band), and the 009e path builder body
//! (kept as the exact-shape seam [`Seg1118Host::path_build_1118_009e`],
//! same as its landed call sites in [`crate::hh16_tails`]; its own body
//! is a 9-word relay into the landed [`crate::seg_final::FUN_1118_0000`]
//! name resolver).

#![allow(non_snake_case)]

use crate::hh16_1000::DGROUP_SEG;
use crate::hh16_tails::{FarMem, SS_FRAME};
use crate::maint::Far;

/// DGROUP 0x37b2 — the `_lopen` mode-word table FUN_1118_01fd indexes with
/// `2 * (i8)c` (asm 0x228-0x230: `mov al,[bp+0xa]; cwde; add ax,ax; mov
/// bx,ax; push word ptr [bx+0x37b2]`). Byte-verified against the HH16.EXE
/// DGROUP image (NE entry 43, file 0x70400): 0x37b2=0x0000 (OF_READ),
/// 0x37b4=0x0020 (OF_SHARE_DENY_WRITE), 0x37b6=0x0011
/// (OF_READ|OF_SHARE_EXCLUSIVE), 0x37b8=0x0012
/// (OF_WRITE|OF_SHARE_EXCLUSIVE), 0x37ba=0x0042. The next DGROUP word
/// (0x37bc=0xffff) sits adjacent; the observed index range is c ∈ 0..4
/// (MAIN16 pushes 3 and 1; the 1080 walk pushes 1).
pub const LOPEN_MODE_TABLE: [u16; 5] = [0x0000, 0x0020, 0x0011, 0x0012, 0x0042];

/// The table's DGROUP base (the `disp16` in `push word ptr [bx+0x37b2]`).
pub const LOPEN_MODE_TABLE_DGROUP: u16 = 0x37b2;

/// Exact-push-shape host surface for [`FUN_1118_01fd`]'s externals
/// (house seam law, cf. [`crate::hh16_tails::Hh16TailsHost`]).
pub trait Seg1118Host {
    /// `mov ax,0x100` + `lcall 1000:41cb` (asm 0x207-0x20a; reloc operand
    /// 0x20b → cite 1000:41cb) — the Borland stack-check prologue
    /// (event-only).
    fn stack_check_1000_41cb(&mut self, _n: u16) {}
    /// `push cs; call 0x9e` (asm 0x21b-0x21f, `add sp,8`) — the path
    /// builder body (FUN_1118_009e): callee args
    /// `src={off=[x+6],seg=[x+8]}, dst far` — the same-shape seam as
    /// [`crate::hh16_tails::Hh16TailsHost::path_build_1118_009e`]
    /// (1118:01ad@01c4-01cc, 1050:136f@139b-13a3).
    fn path_build_1118_009e(&mut self, _src: Far, _dst: Far) {}
    /// `lcall 0,0xffff` (asm 0x234; reloc operand 0x235 → KERNEL!ord0x55
    /// = `_lopen(path: far, mode: word) -> ax`, 0xffff = failure) — the
    /// callee pops its 6 argument bytes.
    fn lopen_kernel_85(&mut self, path: Far, mode: u16) -> u16;
}

/// `FUN_1118_01fd(a, b, c, out)` (raw ASM `1118:01fd-0255`; Ghidra
/// never emitted it — vtable +0x504) — build the candidate path from the
/// `{off=a, seg=b}` far source into the 0x102-byte ss:bp-0x102 buffer via
/// the 009e builder, `_lopen` it with the mode word
/// `DGROUP[0x37b2 + 2*(i8)c]`, store the handle through the `out` far and
/// map failure: `ax == 0xffff` → 0xffd5 (−43), else 0.
///
/// Push shape (5 words, `add sp,0xa` at the callers): `a=[bp+6]` (src
/// off), `b=[bp+8]` (src seg), `c=[bp+0xa]` (mode index, read as a BYTE),
/// `out=[bp+0xc]/[bp+0xe]` (the far cell receiving the handle).
pub fn FUN_1118_01fd(
    h: &mut dyn Seg1118Host,
    m: &mut FarMem,
    a: u16,
    b: u16,
    c: u16,
    out: Far,
) -> u16 {
    h.stack_check_1000_41cb(0x100); // asm 0x207-0x20a
    // asm 0x20f-0x21f: push ss; lea ax,[bp-0x102]; push ax; push [bp+8];
    // push [bp+6]; push cs; call 0x9e — callee src = Far{off=a, seg=b}
    let path = Far {
        off: 0u16.wrapping_sub(0x102), // 0xfefe, the SS_FRAME slot law
        seg: SS_FRAME,
    };
    h.path_build_1118_009e(Far { off: a, seg: b }, path);
    // asm 0x228-0x230: mov al,[bp+0xa] (byte read — the word arg's low
    // byte); cwde; add ax,ax; mov bx,ax; push word ptr [bx+0x37b2]
    let mode = m.w(Far {
        off: LOPEN_MODE_TABLE_DGROUP
            .wrapping_add((c as i8 as i16 as u16).wrapping_mul(2)),
        seg: DGROUP_SEG,
    });
    // asm 0x222-0x234: push ss; push ax(path); push mode; lcall KERNEL!85
    let handle = h.lopen_kernel_85(path, mode);
    // asm 0x239-0x23c: les bx,[bp+0xc]; mov es:[bx],ax — the handle is
    // ALWAYS stored through the caller's far cell
    m.set_w(out, handle);
    // asm 0x23f-0x24d: les bx,[bp+0xc]; cmp word es:[bx],-1 → 0xffd5 : 0
    if handle == 0xffff {
        0xffd5
    } else {
        0
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Records the exact-call shape and answers _lopen from a script.
    struct Host {
        events: Vec<String>,
        lopen_rv: std::collections::VecDeque<u16>,
    }

    impl Host {
        fn new() -> Self {
            Self {
                events: Vec::new(),
                lopen_rv: std::collections::VecDeque::new(),
            }
        }
    }

    impl Seg1118Host for Host {
        fn stack_check_1000_41cb(&mut self, n: u16) {
            self.events.push(format!("stkchk({n:#x})"));
        }
        fn path_build_1118_009e(&mut self, src: Far, dst: Far) {
            self.events.push(format!(
                "009e(src={:#x}:{:#x}, dst={:#x}:{:#x})",
                src.seg, src.off, dst.seg, dst.off
            ));
        }
        fn lopen_kernel_85(&mut self, path: Far, mode: u16) -> u16 {
            self.events.push(format!(
                "lopen({:#x}:{:#x}, mode={:#06x})",
                path.seg, path.off, mode
            ));
            self.lopen_rv.pop_front().unwrap_or(0xffff)
        }
    }

    /// Plant the byte-verified DGROUP image around the mode table.
    fn plant_dgroup(m: &mut FarMem) {
        let base = LOPEN_MODE_TABLE_DGROUP;
        for (i, w) in LOPEN_MODE_TABLE.iter().enumerate() {
            m.set_w(
                Far {
                    off: base + 2 * i as u16,
                    seg: DGROUP_SEG,
                },
                *w,
            );
        }
    }

    const OUT: Far = Far {
        off: 0x1234,
        seg: 0x3000,
    };

    /// asm 0x207-0x24d with c=1 (the 1080 walk's push): probe 0x100, the
    /// 009e src/det shapes, mode = DGROUP[0x37b4] = 0x0020, handle 3 →
    /// *out = 3, return 0.
    #[test]
    fn happy_path_mode_index_one() {
        let mut h = Host::new();
        h.lopen_rv.push_back(3);
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        let r = FUN_1118_01fd(&mut h, &mut m, 0xaaa, 0xbbb, 1, OUT);
        assert_eq!(r, 0);
        assert_eq!(m.w(OUT), 3);
        assert_eq!(
            h.events,
            vec![
                "stkchk(0x100)".to_string(),
                "009e(src=0xbbb:0xaaa, dst=0xfffe:0xfefe)".to_string(),
                "lopen(0xfffe:0xfefe, mode=0x0020)".to_string(),
            ]
        );
    }

    /// Every observed table index: c=0/1/2/3/4 → the five byte-verified
    /// words (asm 0x228-0x230 doubling law).
    #[test]
    fn mode_table_indexes() {
        for (c, mode) in [
            (0u16, 0x0000u16),
            (1, 0x0020),
            (2, 0x0011),
            (3, 0x0012),
            (4, 0x0042),
        ] {
            let mut h = Host::new();
            let mut m = FarMem::default();
            plant_dgroup(&mut m);
            let _ = FUN_1118_01fd(&mut h, &mut m, 0, 0, c, OUT);
            assert!(
                h.events.last().unwrap().ends_with(&format!("mode={mode:#06x})")),
                "c={c}"
            );
        }
    }

    /// MAIN16 pushes mode index 3 (main16_raw.c:8586) → 0x0012
    /// (OF_WRITE|OF_SHARE_EXCLUSIVE).
    #[test]
    fn editor_mode_index_three() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        let _ = FUN_1118_01fd(&mut h, &mut m, 0, 0, 3, OUT);
        assert!(h.events.last().unwrap().ends_with("mode=0x0012)"));
    }

    /// asm `mov al,[bp+0xa]` — only the LOW byte of the word arg feeds
    /// the index: c=0x101 behaves exactly like c=1.
    #[test]
    fn mode_index_is_byte_read() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        let _ = FUN_1118_01fd(&mut h, &mut m, 0, 0, 0x101, OUT);
        assert!(h.events.last().unwrap().ends_with("mode=0x0020)"));
    }

    /// The doubling is SIGNED (cwde before `add ax,ax`): c=0xff (i8 −1)
    /// → bx=0xfffe → the read lands at 0x37b2+0xfffe = 0x37b0, below the
    /// table — no bounds check exists in the asm.
    #[test]
    fn negative_index_wraps_below_the_table() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        m.set_w(
            Far {
                off: 0x37b0,
                seg: DGROUP_SEG,
            },
            0x1234,
        );
        let _ = FUN_1118_01fd(&mut h, &mut m, 0, 0, 0xff, OUT);
        assert!(h.events.last().unwrap().ends_with("mode=0x1234)"));
    }

    /// asm 0x23f-0x24d: handle 0xffff → *out = 0xffff and 0xffd5 (−43).
    #[test]
    fn open_failure_maps_to_ffd5() {
        let mut h = Host::new();
        h.lopen_rv.push_back(0xffff);
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        let r = FUN_1118_01fd(&mut h, &mut m, 0, 0, 1, OUT);
        assert_eq!(r, 0xffd5);
        assert_eq!(m.w(OUT), 0xffff);
    }

    /// The handle is stored through `out` even when non-negative, and
    /// `out` is the caller's far cell (5th/6th push words, [bp+0xc]).
    #[test]
    fn handle_stored_through_caller_far() {
        let mut h = Host::new();
        h.lopen_rv.push_back(0x17);
        let mut m = FarMem::default();
        plant_dgroup(&mut m);
        let r = FUN_1118_01fd(&mut h, &mut m, 0x10, 0x11, 2, OUT);
        assert_eq!(r, 0);
        assert_eq!(m.w(OUT), 0x17);
    }
}
