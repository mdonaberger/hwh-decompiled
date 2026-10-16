//! hwh-host::seg1118 — the HH16.EXE disk-IO wrapper band (seg 1118, NE
//! entry 36, file 0x64800).
//!
//! The editor-lane vtable audit (.taskloom/tickets/face-asm/FINDINGS.md,
//! "VTABLE AUDIT") ranks vtable **+0x504 = the seg-1118 disk-IO band**.
//! Byte-verified against the builder (`FUN_1078_036d`, hh16_raw.c
//! 15360-15390): the +0x4fc..+0x538 slot block stores the far table
//!
//! | slot    | body  | role |
//! |---------|-------|------|
//! | +0x4f8  | 00d6  | OpenFile 0x4000 probe (landed below; the seg-1110
//! engine's caller-side seam:
//! `crate::hh16_1110::Seg1110Host::rope_render_00d6`) |
//! | +0x4fc  | 0158  | create-probe (`_lcreat`+`_lclose`) |
//! | +0x500  | 01ad  | landed ([`crate::hh16_tails::FUN_1118_01ad`]) |
//! | +0x504  | 01fd  | landed (below, `_lopen` probe) |
//! | +0x508  | 0256  | `_lclose([bp+6])` release |
//! | +0x50c  | 027d  | file size (3× `_llseek`, position preserved) |
//! | +0x510  | 0312  | seek (mode 1/3/else → whence 0/1/2) |
//! | +0x514  | 03a2  | tell (`_llseek(h,0,1)` → *out) |
//! | +0x518  | 03f2  | read-through-cell (KERNEL.349 `_hread`) |
//! | +0x51c  | 0457  | write-through-cell (KERNEL.350 `_hwrite`) |
//! | +0x520  | 009e  | path builder (landed below; the caller-side seams
//! stay: [`Seg1118Host::path_build_1118_009e`] and the hh16_tails twin) |
//! | +0x524  | 0bdd  | save-forwarder (DGROUP {0xffff,0} filter, no ext) |
//! | +0x528  | 0c07  | save-forwarder (NULL ext far) |
//! | +0x52c  | 0809  | open-file driver forwarder (fixed title ds:0x3ae1) |
//! | +0x530  | 0985  | save-file driver forwarder (fixed title ds:0x3b64) |
//! | +0x534  | 0836  | the GetOpenFileName driver |
//! | +0x538  | 09b8  | the GetSaveFileName driver |
//!
//! All 15 new bodies land here. The intra-seg callees 04b0 (the
//! drop-first-char blanking copy) and 050f (the CommDlgExtendedError
//! reporter) are not vtable entries but are ported 1:1 because the
//! drivers reach them through `push cs; call rel16`. The MAIN16 editor
//! sites confirm the arities: +0x4fc main16_raw.c:9219 (far path), +0x508
//! :8684/:9307 (handle word), +0x50c :9356 (handle + out far), +0x51c
//! :9068 (hfile + cell far + buf far), +0x52c :15310 (filt far + rec
//! far), +0x538 :15357 (title/name/ext/rec far quartet).
//!
//! Import ordinals (NE relocs, module 4 = KERNEL, reloc-pinned): 74
//! `OpenFile` (0137), 81
//! `_lclose` (0193, 0271), 83 `_lcreat` (0186), 84 `_llseek` (029e, 02b8,
//! 02d3, 0352, 03c2), 349 `_hread` (0414), 350 `_hwrite` (0479); module
//! COMMDLG: 1 GetOpenFileName (0961), 2 GetSaveFileName (0bb6), 26
//! CommDlgExtendedError (0521); module USER: 1 MessageBox (0919, 0ba4).
//! The Win3.1 KERNEL export table: 81 _lclose, 83 _lcreat, 84 _llseek,
//! 85 _lopen, 349 _hread, 350 _hwrite.
//!
//! Remain (honest): seg 1118 held 00d6/00f0 (the OpenFile band), the
//! 009e path-builder body, the non-vtable rect-helper band
//! 0c32/0c6e/0cc8/0cfe/0d34 (the seg-1078 engine calls them directly;
//! the seg-10c0 caller seams stay as the push-shape models), and the
//! 0de0/0ed5 band (the FUN_10f0_3e52 callee) — all nine now landed
//! below (sizes: 009e 0x38, 00d6 0x82, 0c32 0x3c, 0c6e 0x5a, 0cc8
//! 0x36, 0cfe 0x36, 0d34 0xac, 0de0 0xf5, 0ed5 0x3b bytes). The
//! 0f10+ band is likewise landed below (sizes: 0f10 0x4b, 0f5b 0x74,
//! 0fcf 0x28, 0ff7 0x28, 1082 0x73 bytes) — none of them are
//! engine-api vtable slots (the 1078 builder's seg-1118 block ends at
//! +0x538 = 0x9b8; no `{off,0x1118}` far pair exists anywhere in the
//! image; census in each doc comment). 101f/10f5 (the lerp core +
//! the four-word rect lerp) live in [`crate::hh16_tails`] as
//! `FUN_1118_101f`/`FUN_1118_10f5` (landed + tested there); with the
//! 0f10+ band the segment is fully covered — the last body's retf is
//! at 0x11c7 = the 0x11c8 segment extent.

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

/// DGROUP 0x37bc/0x37be — the null far `{0xffff, 0x0000}` (bytes ff ff 00
/// 00, image 0x70400+0x37bc) used as the default filter source by
/// [`FUN_1118_09b8`]'s ext==NULL branch and by [`FUN_1118_0bdd`].
pub const DG_NULL_FAR_OFF: u16 = 0x37bc;
pub const DG_NULL_FAR_SEG: u16 = 0x37be;

/// DGROUP 0x15cd — the default-extension string: byte-verified NUL
/// (empty), the lpstrDefExt-style far both drivers store at ds:0x8d80.
pub const DG_DEFEXT_STR: u16 = 0x15cd;

/// ds:0x8d58 — the 0x48-byte GetOpen/SaveFileName parameter block both
/// drivers build. Cell map (every store is anchored to the asm):
/// +0x00 dword 0x48; +0x04 word hwnd; +0x08 far filter; +0x14 dword 1
/// (start on filter #1); +0x18 far file buffer; +0x1c dword 0x104; +0x28
/// far defext (ds:0x15cd); +0x2c far initial dir; +0x30 dword flags
/// (open 0x180c / save 0x880e); +0x36 word (dialog-written, the >0xfc
/// too-long test); +0x38 dword (save only: the ext far).
pub const DG_OFN: u16 = 0x8d58;
pub const DG_OFN_HWND: u16 = 0x8d5c;
pub const DG_OFN_FILTER: u16 = 0x8d60;
pub const DG_OFN_FILTERIDX: u16 = 0x8d6c;
pub const DG_OFN_FILE: u16 = 0x8d70;
pub const DG_OFN_MAXFILE: u16 = 0x8d74;
pub const DG_OFN_DEFEXT: u16 = 0x8d80;
pub const DG_OFN_INITDIR: u16 = 0x8d84;
pub const DG_OFN_FLAGS: u16 = 0x8d88;
pub const DG_OFN_FILEEXT: u16 = 0x8d8e;
pub const DG_OFN_CUSTEXT: u16 = 0x8d90;

/// Flag dwords the drivers store at ds:0x8d88 (asm 08e4 open / 0b0c save).
pub const OFN_FLAGS_OPEN: u32 = 0x180c;
pub const OFN_FLAGS_SAVE: u32 = 0x880e;

/// DGROUP 0x37d8 — the `"?"` fallback name for an unmapped commdlg error
/// (pre-set at asm 052c-052f, kept when the 37-entry scan misses).
pub const DG_CDERR_UNKNOWN: u16 = 0x37d8;

/// DGROUP 0x3ac1 — `wsprintf` format `"CommDlgExtendedError = %ld (%s)"`
/// (byte-verified), the 0702-06ff fmt far of [`FUN_1118_050f`].
pub const DG_CDERR_FMT: u16 = 0x3ac1;

/// The 37-entry dispatch of [`FUN_1118_050f`] (asm 054a-0566): the case
/// values are the cs:0x72b dword table (byte-verified: CDERR 0x0000-0xc,
/// PDERR 0x1000-0x100c, CFERR 0x2000-0x2002, FNERR 0x3000-0x3003, FRERR
/// 0x4000-0x4001, CCERR 0x5000, and 0xffff), the offsets are the DGROUP
/// strings each jump handler stores at [bp-0xa] (asm 056a-06f2, all read
/// from the disassembly; the strings themselves byte-verified in the
/// DGROUP image).
pub const CDERR_NAME_TABLE: [(u32, u16); 37] = [
    (0x0000, 0x37ee), // CDERR_GENERALCODES
    (0x0001, 0x3801), // CDERR_STRUCTSIZE
    (0x0002, 0x3812), // CDERR_INITIALIZATION
    (0x0003, 0x3827), // CDERR_NOTEMPLATE
    (0x0004, 0x3838), // CDERR_NOHINSTANCE
    (0x0005, 0x384a), // CDERR_LOADSTRFAILURE
    (0x0006, 0x385f), // CDERR_FINDRESFAILURE
    (0x0007, 0x3874), // CDERR_LOADRESFAILURE
    (0x0008, 0x3889), // CDERR_LOCKRESFAILURE
    (0x0009, 0x389e), // CDERR_MEMALLOCFAILURE
    (0x000a, 0x38b4), // CDERR_MEMLOCKFAILURE
    (0x000b, 0x38c9), // CDERR_NOHOOK
    (0x000c, 0x38d6), // CDERR_REGISTERMSGFAIL
    (0x1000, 0x38ec), // PDERR_PRINTERCODES
    (0x1001, 0x38ff), // PDERR_SETUPFAILURE
    (0x1002, 0x3912), // PDERR_PARSEFAILURE
    (0x1003, 0x3925), // PDERR_RETDEFFAILURE
    (0x1004, 0x3939), // PDERR_LOADDRVFAILURE
    (0x1005, 0x394e), // PDERR_GETDEVMODEFAIL
    (0x1006, 0x3963), // PDERR_INITFAILURE
    (0x1007, 0x3975), // PDERR_NODEVICES
    (0x1008, 0x3985), // PDERR_NODEFAULTPRN
    (0x1009, 0x3998), // PDERR_DNDMMISMATCH
    (0x100a, 0x39ab), // PDERR_CREATEICFAILURE
    (0x100b, 0x39c1), // PDERR_PRINTERNOTFOUND
    (0x100c, 0x39d7), // PDERR_DEFAULTDIFFERENT
    (0x2000, 0x39ee), // CFERR_CHOOSEFONTCODES
    (0x2001, 0x3a04), // CFERR_NOFONTS
    (0x2002, 0x3a12), // CFERR_MAXLESSTHANMIN
    (0x3000, 0x3a27), // FNERR_FILENAMECODES
    (0x3001, 0x3a3b), // FNERR_SUBCLASSFAILURE
    (0x3002, 0x3a51), // FNERR_INVALIDFILENAME
    (0x3003, 0x3a67), // FNERR_BUFFERTOOSMALL
    (0x4000, 0x3a7c), // FRERR_FINDREPLACECODES
    (0x4001, 0x3a93), // FRERR_BUFFERLENGTHZERO
    (0x5000, 0x3aaa), // CCERR_CHOOSECOLORCODES
    (0xffff, 0x37da), // CDERR_DIALOGFAILURE
];

/// The drivers' fixed DGROUP string offsets (all byte-verified in the
/// image): 0x3ae1/0x3b64 = the empty open/save titles, 0x3ae3/0x3b70 =
/// the "file name too long" texts, 0x3b4a = "Open File" and 0x3bb5 =
/// "Save File As..." captions, 0x3b54/0x3bc5 = the "GetOpenFileName" /
/// "GetSaveFileName" report labels, 0x3b66 = " Files" (the filter
/// description suffix), 0x3b6d = "*." (the pattern prefix).
pub const DG_OPEN_TITLE: u16 = 0x3ae1;
pub const DG_OPEN_LONG: u16 = 0x3ae3;
pub const DG_OPEN_CAPTION: u16 = 0x3b4a;
pub const DG_OPEN_LABEL: u16 = 0x3b54;
pub const DG_SAVE_TITLE: u16 = 0x3b64;
pub const DG_SAVE_FILES: u16 = 0x3b66;
pub const DG_DOTSTAR: u16 = 0x3b6d;
pub const DG_SAVE_LONG: u16 = 0x3b70;
pub const DG_SAVE_CAPTION: u16 = 0x3bb5;
pub const DG_SAVE_LABEL: u16 = 0x3bc5;

/// Seg-1118's own selector (`push cs` far partners; pinned: selector base
/// 0x1000 + NE entry 36 − 1, cf. tools/dis_ne.py `_PINNED_BASE`).
pub const SEG1118_CS: u16 = 0x1023;

fn dg(off: u16) -> Far {
    Far {
        off,
        seg: DGROUP_SEG,
    }
}

fn ss(off: u16) -> Far {
    Far {
        off,
        seg: SS_FRAME,
    }
}

/// bp-relative frame slots used by the band (the SS_FRAME slot law:
/// `Far{off: 0 - disp, seg: SS_FRAME}`, cf. the 01fd port below).
const FRM_PATH_102: u16 = 0xfefe; // bp-0x102
const FRM_DIR_202: u16 = 0xfdfe; // bp-0x202
const FRM_FILE_306: u16 = 0xfcfa; // bp-0x306
const FRM_FILT_106: u16 = 0xfefa; // bp-0x106 (save filter build)
const FRM_SAVE_A_30A: u16 = 0xfcf6; // bp-0x30a (save file buffer)
const FRM_SAVE_B_206: u16 = 0xfdfa; // bp-0x206 (save dir buffer)
const FRM_TXT_72: u16 = 0xff8e; // bp-0x72 (050f wsprintf buffer)
const FRM_PATH_104: u16 = 0xfefc; // bp-0x104 (00d6 path buffer)
const FRM_OFS_18C: u16 = 0xfe74; // bp-0x18c (00d6 OFSTRUCT, 0x88 bytes)
const FRM_HFILE_4: u16 = 0xfffc; // bp-4 (00d6 handle slot)

/// `far + disp` on the offset half only (the asm `les bx,[p]` +
/// `es:[bx+d]` law; wraps at 0x10000).
fn at(p: Far, disp: u16) -> Far {
    Far {
        off: p.off.wrapping_add(disp),
        seg: p.seg,
    }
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

/// Exact-push-shape host surface for the seg-1118 band
/// (house seam law, cf. [`crate::hh16_tails::Hh16TailsHost`]). Every
///KERNEL/COMMDLG/USER ordinal = the reloc-pinned import; the cs-cite
/// helpers (1000:/1050:/10a0:/10c0:) = the cite-pinned lcall targets.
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
    /// KERNEL!ord0x53 = `_lcreat(path: far, attrib: word) -> ax` (asm
    /// 017e-018a, reloc operand 0x187; callee pops 6 bytes). 0xffff =
    /// failure.
    fn lcreat_kernel_83(&mut self, path: Far, attrib: u16) -> u16;
    /// KERNEL!ord0x51 = `_lclose(handle: word)` (asm 0192-0197 / 0270-0275,
    /// reloc operands 0x194/0x272; callee pops 2 bytes).
    fn lclose_kernel_81(&mut self, handle: u16);
    /// KERNEL!ord0x54 = `_llseek(handle: word, off: dword, whence: word)
    /// -> dx:ax` (reloc operands 0x29f/0x2b9/0x2d4/0x353/0x3c3; callee
    /// pops 8 bytes). 0xffffffff = failure.
    fn llseek_kernel_84(&mut self, handle: u16, off: u32, whence: u16) -> u32;
    /// KERNEL!ord0x15d(349) = `_hread(handle: word, buf: far, count:
    /// dword) -> dx:ax` bytes read (asm 0414, reloc operand 0x415).
    fn hread_kernel_349(&mut self, handle: u16, buf: Far, count: u32) -> u32;
    /// KERNEL!ord0x15e(350) = `_hwrite(handle: word, buf: far, count:
    /// dword) -> dx:ax` bytes written (asm 0479, reloc operand 0x47a).
    fn hwrite_kernel_350(&mut self, handle: u16, buf: Far, count: u32) -> u32;
    /// `lcall 10c0:0e35` (asm 0859/09d7) — `FUN_10c0_0e35(src: far,
    /// dst: far) -> far`, the counted→NUL copy (ported as
    /// [`crate::hh16_1128_10c0::Seg10c0::FUN_10c0_0e35`]; both drivers
    /// discard the returned far).
    fn counted_to_nul_10c0_0e35(&mut self, _src: Far, _dst: Far) -> Far {
        Far::default()
    }
    /// `lcall 10c0:0ede` (asm 094c/0b58) — `FUN_10c0_0ede(dst: far, src:
    /// far) -> far`, the NUL→counted copy (count byte at dst[0], body
    /// 10c0:0ede-0f31; the returned far is discarded at both sites).
    fn nul_to_counted_10c0_0ede(&mut self, _dst: Far, _src: Far) -> Far {
        Far::default()
    }
    /// `lcall 1000:1410` (asm 087c/0a9c) — `memset(dst: far, val: word,
    /// len: word)`, callee pops 8 bytes (the same-shape seam as
    /// [`crate::hh16_tails::Hh16TailsHost::memset_1000_1410`]).
    fn memset_1000_1410(&mut self, _dst: Far, _val: u16, _len: u16) {}
    /// `lcall 1000:15dc` (asm 08af/08fc/0a28/0acf) — `strlen(s: far) ->
    /// ax` with the {0,0}→0 NULL guard (body 1000:15dc-15fe).
    fn str_len_1000_15dc(&mut self, s: Far) -> u16;
    /// `lcall 1000:156c` (asm 0a08/0a46/0b8c) — `strcpy(dst: far, src:
    /// far)` copying through the NUL (body 1000:156c-1596).
    fn str_copy_1000_156c(&mut self, _dst: Far, _src: Far) {}
    /// `lcall 1000:14b6` (asm 0a1a/0a5a) — `strcat(dst: far, src: far)`
    /// appending through the NUL (body 1000:14b6-14f6).
    fn str_cat_1000_14b6(&mut self, _dst: Far, _src: Far) {}
    /// `lcall 10a0:1241` (asm 088d/0909/0aad/0b94) — the owner-window
    /// fetch feeding the OFN hwnd word and the MessageBox hwnd (ported
    /// body: [`crate::seg10a0::hh16_1241`]).
    fn hwnd_10a0_1241(&mut self) -> u16 {
        0
    }
    /// USER!ord0x1 = `MessageBox(hwnd, text: far, caption: far, ty: word)`
    /// (asm 0919/0ba4, reloc operands 0x91a/0ba5; callee pops 16 bytes;
    /// the return is discarded at both sites). Same-shape seam as
    /// [`crate::hh16_10a8::PopupApi::user_message_box`].
    fn msgbox_user_1(&mut self, _hwnd: u16, _text: Far, _caption: Far, _ty: u16) {}
    /// COMMDLG!ord0x1 = `GetOpenFileName(ofn: far) -> ax` (asm 0961, reloc
    /// operand 0x962; callee pops 4 bytes).
    fn get_open_file_name_commdlg_1(&mut self, ofn: Far) -> u16;
    /// COMMDLG!ord0x2 = `GetSaveFileName(ofn: far) -> ax` (asm 0bb6, reloc
    /// operand 0x0bb7; callee pops 4 bytes).
    fn get_save_file_name_commdlg_2(&mut self, ofn: Far) -> u16;
    /// COMMDLG!ord0x1a(26) = `CommDlgExtendedError() -> dx:ax` (asm 0521,
    /// reloc operand 0x522; no args). 0 = "no error" (silent return).
    fn commdlg_ext_error_26(&mut self) -> u32;
    /// `lcall 1000:32f7` (asm 0707) — the vararg `wsprintf`: pushes
    /// `(name far, code dword, fmt far, dst far)` right-to-left into
    /// `wsprintf(dst, fmt, code: %ld, name: %s)` (ported body:
    /// [`crate::hh16_1000::FUN_1000_32f7`]; the `add sp,0x10` cleanup).
    fn wsprintf_ld_s_1000_32f7(&mut self, _dst: Far, _fmt: Far, _code: u32, _name: Far) {}
    /// `lcall 1050:19ba` (asm 071c) — the report sink
    /// `fn_1050_19ba(w: word, f1: far, text: far)` (pushes 0, label, buf;
    /// `add sp,0xa`; same-shape seams:
    /// [`crate::hh16_10a8::PopupApi::fn_1050_19ba`],
    /// [`crate::hh16_1128_10c0`]'s `fatal_1050_19ba`).
    fn report_1050_19ba(&mut self, _w: u16, _f1: Far, _text: Far) {}
    /// `push cs; call 0x0` (asm 00cb-00ce of [`FUN_1118_009e`], `add
    /// sp,0x12`) — FUN_1118_0000, the name resolver (ported body:
    /// [`crate::seg_final::FUN_1118_0000`]); the args are the exact
    /// 009e push shape: `a = {0,0}` (the `66 6a 00` dword pushes at
    /// 00b5/00c8), `w = *(u16*)rec` (asm 00c2-00c6), `c = rec+6`,
    /// `d = {0,0}`, `b = buf` (pushed first = the last cdecl param).
    fn name_resolve_1118_0000(&mut self, _a: Far, _w: u16, _c: Far, _d: Far, _b: Far) {}
    /// `lcall 10c0:0d2e` (asm 010d of [`FUN_1118_00d6`]; reloc operand
    /// 0x10e, `add sp,8`) — the counted-string body copy
    /// `FUN_10c0_0d2e(dst: far, src: far) -> far` (count byte at
    /// `src[0]`, body lands at `dst+1`; ported body:
    /// [`crate::hh16_1128_10c0::Seg10c0::FUN_10c0_0d2e`]; the returned
    /// far is discarded here).
    fn counted_body_copy_10c0_0d2e(&mut self, _dst: Far, _src: Far) -> Far {
        Far::default()
    }
    /// KERNEL!ord0x4a(74) = `OpenFile(name: far, ofs: far OFSTRUCT,
    /// style: word) -> ax` (asm 0137 of [`FUN_1118_00d6`]; reloc operand
    /// 0x138; callee pops 10 bytes). 0xffff = HFILE_ERROR.
    fn open_file_kernel_74(&mut self, name: Far, ofs: Far, style: u16) -> u16;
}

/// `FUN_1118_0158(a, b)` (raw ASM `1118:0158-01ac`; vtable +0x4fc; the
/// MAIN16 site main16_raw.c:9219 passes the far path) — build the
/// candidate path from the `{off=a, seg=b}` far source into the
/// 0x102-byte ss:bp-0x102 buffer via the 009e builder, `_lcreat` it with
/// attribute 0, and map failure: handle 0xffff → 0xffd5 (−43); otherwise
/// `_lclose` the created handle (the file stays on disk — the probe) and
/// return 0.
pub fn FUN_1118_0158(h: &mut dyn Seg1118Host, m: &mut FarMem, a: u16, b: u16) -> u16 {
    h.stack_check_1000_41cb(0x100); // asm 0162-0168
    let _ = m; // the body never touches memory (asm 0162-01ac)
    let path = ss(FRM_PATH_102); // asm 016b-0170: push ss; lea ax,[bp-0x102]
    h.path_build_1118_009e(Far { off: a, seg: b }, path); // asm 0171-017b
    let handle = h.lcreat_kernel_83(path, 0); // asm 017e-018a (attrib = push 0)
    if handle == 0xffff {
        // asm 018d-0190 je → 01a2
        return 0xffd5; // asm 01a2
    }
    h.lclose_kernel_81(handle); // asm 0192-0197
    0 // asm 0198 xor ax,ax
}

/// `FUN_1118_0256(handle)` (raw ASM `1118:0256-027c`; vtable +0x508; the
/// MAIN16 sites main16_raw.c:8684/:9307 release the [`FUN_1118_01fd`]
/// handle) — `_lclose([bp+6])` when the handle is not −1; always
/// returns 0.
pub fn FUN_1118_0256(h: &mut dyn Seg1118Host, m: &mut FarMem, handle: u16) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0260-0266: xor ax,ax + lcall 41cb
    let _ = m;
    if handle != 0xffff {
        // asm 026b-026e jne
        h.lclose_kernel_81(handle); // asm 0270-0275
    }
    0 // asm 0276
}

/// `FUN_1118_027d(handle, out)` (raw ASM `1118:027d-0311`; vtable +0x50c;
/// MAIN16 site main16_raw.c:9356) — the file-size probe: 0xffda (−38) for
/// a bad handle; else `_llseek(h,0,SEEK_CUR)` saves the position,
/// `_llseek(h,0,SEEK_END)` reads the size, `_llseek(h,pos,SEEK_SET)`
/// restores (any 0xffffffff → 0xffdc (−36), the size store skipped on
/// restore failure); on success `*out = size` (dword) and 0.
pub fn FUN_1118_027d(h: &mut dyn Seg1118Host, m: &mut FarMem, handle: u16, out: Far) -> u16 {
    h.stack_check_1000_41cb(8); // asm 0287-028d
    if handle == 0xffff {
        return 0xffda; // asm 0293-0296 → 0307
    }
    let pos = h.llseek_kernel_84(handle, 0, 1); // asm 0298-02a1
    if pos == 0xffff_ffff {
        return 0xffdc; // asm 02a9-02b0 → 02e7
    }
    let size = h.llseek_kernel_84(handle, 0, 2); // asm 02b2-02bc
    if size == 0xffff_ffff {
        return 0xffdc; // asm 02c3-02ca → 02e7
    }
    let restored = h.llseek_kernel_84(handle, pos, 0); // asm 02cc-02d6
    if restored == 0xffff_ffff {
        return 0xffdc; // asm 02d8-02e5 → 02e7
    }
    m.set_d(out, size); // asm 02f2-02f9
    0 // asm 02fd
}

/// `FUN_1118_0312(handle, mode, off)` (raw ASM `1118:0312-03a1`; vtable
/// +0x510) — the seek: 0xffda for a bad handle; mode word 1 → whence
/// FILE_BEGIN(0), 3 → FILE_CURRENT(1), anything else → FILE_END(2) (asm
/// 0331-0344); a failed `_llseek` maps to 0xffd9 (−39) only when whence
/// is END and the signed dword offset is > 0 (seek past EOF), else
/// 0xffd8 (−40); success → 0.
pub fn FUN_1118_0312(h: &mut dyn Seg1118Host, m: &mut FarMem, handle: u16, mode: u16, off: u32) -> u16 {
    h.stack_check_1000_41cb(2); // asm 031c-0322
    let _ = m;
    if handle == 0xffff {
        return 0xffda; // asm 032c-032f → 0396
    }
    let whence = match mode {
        1 => 0u16,        // asm 0331-0338
        3 => 1,           // asm 033a-0342
        _ => 2,           // asm 0344
    };
    let r = h.llseek_kernel_84(handle, off, whence); // asm 034a-0356
    if r == 0xffff_ffff {
        // asm 0360-0364
        if whence == 2 && (off as i32) > 0 {
            // asm 0366-0371 (cmp …,0 / jle — signed dword)
            return 0xffd9; // asm 0373
        }
        return 0xffd8; // asm 037f
    }
    0 // asm 038b
}

/// `FUN_1118_03a2(handle, out)` (raw ASM `1118:03a2-03f1`; vtable +0x514)
/// — the tell: 0xffda for a bad handle; else `_llseek(h,0,SEEK_CUR)` and
/// `*out = pos` (dword, stored BEFORE the failure test — asm 03c7-03d8);
/// 0xffdc when the seek returned −1, else 0.
pub fn FUN_1118_03a2(h: &mut dyn Seg1118Host, m: &mut FarMem, handle: u16, out: Far) -> u16 {
    h.stack_check_1000_41cb(0); // asm 03ac-03b2
    if handle == 0xffff {
        return 0xffda; // asm 03b7-03ba → 03ea
    }
    let pos = h.llseek_kernel_84(handle, 0, 1); // asm 03bc-03c6
    m.set_d(out, pos); // asm 03c7-03ce
    if pos == 0xffff_ffff {
        0xffdc // asm 03d4-03db
    } else {
        0 // asm 03e3
    }
}

/// `FUN_1118_03f2(hfile, cell, buf)` (raw ASM `1118:03f2-0456`; vtable
/// +0x518; MAIN16 site main16_raw.c:9068 feeds it the read-count cell) —
/// read through the count cell: `count = *cell` (dword), `got =
/// _hread(hfile, buf, count)`; 0xffdc when got is 0xffffffff; otherwise
/// the status is 0 (full) / 0xffd9 (−39, short); the cell ALWAYS receives
/// `got` (asm 0442-0449), and the saved status is returned (asm 044d).
pub fn FUN_1118_03f2(h: &mut dyn Seg1118Host, m: &mut FarMem, hfile: u16, cell: Far, buf: Far) -> u16 {
    h.stack_check_1000_41cb(6); // asm 03fc-0402
    let count = m.d(cell); // asm 040d-0413: push dword es:[bx]
    let got = h.hread_kernel_349(hfile, buf, count); // asm 0414-0418
    // asm 041f-043d: both failure paths fall into the shared tail at
    // 043f — the cell ALWAYS receives got (asm 0442-0449), even on −1.
    let status = if got == 0xffff_ffff {
        0xffdc
    } else if count != got {
        0xffd9
    } else {
        0
    };
    m.set_d(cell, got); // asm 0442-0449
    status // asm 044d
}

/// `FUN_1118_0457(hfile, cell, buf)` (raw ASM `1118:0457-04af`; vtable
/// +0x51c; MAIN16 site main16_raw.c:9068's neighbour for writes) — write
/// through the count cell: `count = *cell`, `put = _hwrite(hfile, buf,
/// count)`; the status is 0 only when `*cell == put` (the compare runs
/// against the UNTOUCHED cell — asm 0484-048f), else 0xffdc (−36; there
/// is no separate short-write code here); the cell then ALWAYS receives
/// `put` (asm 049b-04a2).
pub fn FUN_1118_0457(h: &mut dyn Seg1118Host, m: &mut FarMem, hfile: u16, cell: Far, buf: Far) -> u16 {
    h.stack_check_1000_41cb(6); // asm 0461-0467
    let count = m.d(cell); // asm 0472-0478
    let put = h.hwrite_kernel_350(hfile, buf, count); // asm 0479-047e
    let status = if count != put { 0xffdc } else { 0 }; // asm 0484-0496
    m.set_d(cell, put); // asm 049b-04a2
    status // asm 04a6
}

/// `FUN_1118_04b0(src, dst)` (raw ASM `1118:04b0-050e`; not a vtable
/// entry — the drivers reach it through `push cs; call 0x4b0` at 086e and
/// 0a8e) — the drop-first-char blanking copy: `first = *src`; the loop
/// walks `src+1..` and for each non-NUL `c` stores `if c == first {0}
/// else {c}` into dst (asm 04d5-04f1), then terminates dst with a NUL
/// (asm 0501). The first character itself is never copied — it keys the
/// blanking. An empty source stores a single NUL (the loop's first test
/// reads src+1, which the {0xffff,0} null-far callers plant as 0).
pub fn FUN_1118_04b0(h: &mut dyn Seg1118Host, m: &mut FarMem, src: Far, dst: Far) {
    h.stack_check_1000_41cb(4); // asm 04ba-04c0
    let first = m.b(src); // asm 04c8 (dl — read through the PRE-increment far)
    let mut sp = Far {
        off: src.off.wrapping_add(1), // asm 04c5: inc word ptr [bp+6]
        seg: src.seg,
    };
    let mut dp = dst; // asm 04cb-04cf
    loop {
        let c = m.b(sp); // asm 04f8-04fb (the loop test leads)
        if c == 0 {
            break;
        }
        m.set_b(dp, if c == first { 0 } else { c }); // asm 04d5-04f1
        dp.off = dp.off.wrapping_add(1); // asm 04f2
        sp.off = sp.off.wrapping_add(1); // asm 04f5
    }
    m.set_b(dp, 0); // asm 0501-0504
}

/// `FUN_1118_050f(label)` (raw ASM `1118:050f-072a`; not a vtable entry —
/// the drivers reach it through `push cs; call 0x50f` at 0978/0bcf with
/// the cs:0x3b54/cs:0x3bc5 label far) — the CommDlgExtendedError
/// reporter: `code = CommDlgExtendedError()`; 0 → silent return (asm
/// 0534-0541); otherwise scan the 37-entry cs:0x72b case table (the
/// `loop cx=0x25` at 054a-055f; the Borland cswitch dispatch at
/// 0562-0566 selects one of the 37 handlers at 056a-06f2), each storing
/// its name offset (unknown codes keep the ds:0x37d8 `"?"` preset), then
/// `wsprintf(ss:bp-0x72, "CommDlgExtendedError = %ld (%s)", code, name)`
/// (asm 06f4-070f) and the report sink `fn_1050_19ba(0, label, buf)` (asm
/// 070f-0721).
pub fn FUN_1118_050f(h: &mut dyn Seg1118Host, m: &mut FarMem, label: Far) {
    h.stack_check_1000_41cb(0x70); // asm 0519-051f
    let code = h.commdlg_ext_error_26(); // asm 0521-0529
    if code == 0 {
        return; // asm 0534-0541 (silent)
    }
    let mut name = DG_CDERR_UNKNOWN; // asm 052c-052f preset
    for (c, off) in CDERR_NAME_TABLE {
        // asm 054a-055f
        if c == code {
            name = off;
            break;
        }
    }
    let buf = ss(FRM_TXT_72); // asm 0703-0706: lea ax,[bp-0x72]
    h.wsprintf_ld_s_1000_32f7(
        buf,
        dg(DG_CDERR_FMT),
        code,
        dg(name),
    ); // asm 06f4-070f (name seg = ds at 056a.. per handler)
    h.report_1050_19ba(0, label, buf); // asm 070f-0721
    let _ = m;
}

/// The shared ds:0x8d58 parameter-block init of the open driver (asm
/// 0874-08e4).
fn ofn_init_open(h: &mut dyn Seg1118Host, m: &mut FarMem, dir: Far, file: Far, filtbuf: Far) {
    h.memset_1000_1410(dg(DG_OFN), 0, 0x48); // asm 0874-0881
    m.set_d(dg(DG_OFN), 0x48); // asm 0884
    m.set_w(dg(DG_OFN_HWND), h.hwnd_10a0_1241()); // asm 088d-0892
    m.set_w(dg(DG_OFN_FILTER), filtbuf.off); // asm 0895-089d
    m.set_w(dg(DG_OFN_FILTER + 2), SS_FRAME);
    m.set_d(dg(DG_OFN_FILTERIDX), 1); // asm 08a0
    if h.str_len_1000_15dc(dir) > 0 {
        // asm 08a9-08b9
        m.set_w(dg(DG_OFN_INITDIR), dir.off); // asm 08bb-08c3
        m.set_w(dg(DG_OFN_INITDIR + 2), SS_FRAME);
    }
    m.set_w(dg(DG_OFN_FILE), file.off); // asm 08c6-08ce
    m.set_w(dg(DG_OFN_FILE + 2), SS_FRAME);
    m.set_d(dg(DG_OFN_MAXFILE), 0x104); // asm 08d1
    m.set_w(dg(DG_OFN_DEFEXT), DG_DEFEXT_STR); // asm 08da-08e2
    m.set_w(dg(DG_OFN_DEFEXT + 2), DGROUP_SEG);
    m.set_d(dg(DG_OFN_FLAGS), OFN_FLAGS_OPEN); // asm 08e4
}

/// `FUN_1118_0836(dir_src, filt, rec)` (raw ASM `1118:0836-0984`; vtable
/// +0x534) — the GetOpenFileName driver. `dir_src` (the 0809 forwarder
/// pins it to ds:0x3ae1 = "") is counted→NUL copied into ss:bp-0x202; the
/// `filt` far is blanking-copied (04b0) into ss:bp-0x102; the ds:0x8d58
/// block is built (flags 0x180c, file buffer ss:bp-0x306, its first byte
/// pre-NULled at 0848); then the loop: `rec[0] != 0` → done;
/// `GetOpenFileName(ds:0x8d58)` FALSE → report path; TRUE →
/// `strlen(file) > 0xff` → the "too long" MessageBox and another dialog,
/// else the record fill (`rec[0]=1`, `rec+1 word = 1`, `rec+3 dword = 0`,
/// `10c0:0ede(rec+7, file)` = the NUL→counted path at rec+7). A FALSE
/// exit with `rec[0]==0` reports through [`FUN_1118_050f`] with the
/// cs:0x3b54 label.
pub fn FUN_1118_0836(
    h: &mut dyn Seg1118Host,
    m: &mut FarMem,
    dir_src: Far,
    filt: Far,
    rec: Far,
) {
    h.stack_check_1000_41cb(0x304); // asm 0840-0846
    let file = ss(FRM_FILE_306);
    let dir = ss(FRM_DIR_202);
    let filtbuf = ss(FRM_PATH_102);
    m.set_b(file, 0); // asm 0848
    let _ = h.counted_to_nul_10c0_0e35(dir_src, dir); // asm 084d-085d
    FUN_1118_04b0(h, m, filt, filtbuf); // asm 0861-0871 (push cs; call 0x4b0)
    ofn_init_open(h, m, dir, file, filtbuf);
    m.set_b(rec, 0); // asm 08ed-08f0
    // asm 0954 loop head (entered by the 08f4 jmp)
    loop {
        if m.b(rec) != 0 {
            break; // asm 0954-095b → 096a (done)
        }
        if h.get_open_file_name_commdlg_1(dg(DG_OFN)) != 0 {
            // asm 095d-0968 → 08f6
            let n = h.str_len_1000_15dc(file); // asm 08f6-0901
            if n > 0xff {
                // asm 0904 (cmp ax,0xff; jbe → fill)
                let hwnd = h.hwnd_10a0_1241(); // asm 0909
                h.msgbox_user_1(hwnd, dg(DG_OPEN_LONG), dg(DG_OPEN_CAPTION), 0x10); // asm 0909-0919
                continue; // asm 091e → 0954
            }
            m.set_b(rec, 1); // asm 0920-0923
            m.set_w(
                Far {
                    off: rec.off.wrapping_add(1),
                    seg: rec.seg,
                },
                1,
            ); // asm 0927-092a
            m.set_d(
                Far {
                    off: rec.off.wrapping_add(3),
                    seg: rec.seg,
                },
                0,
            ); // asm 0930-0933
            let _ = h.nul_to_counted_10c0_0ede(
                Far {
                    off: rec.off.wrapping_add(7), // asm 093c-093f: ax = rec+7
                    seg: rec.seg,
                },
                file,
            ); // asm 0946-0951
            break; // → 0954 → done
        }
        break; // asm 0966-0968: dialog FALSE → 096a
    }
    if m.b(rec) == 0 {
        // asm 096a-0971
        FUN_1118_050f(h, m, Far {
            off: DG_OPEN_LABEL,
            seg: SEG1118_CS,
        }); // asm 0973-097b
    }
}

/// `FUN_1118_0809(filt, rec)` (raw ASM `1118:0809-0835`; vtable +0x52c;
/// the MAIN16 site main16_raw.c:15310 pushes the filter far and the
/// ss-local record far) — the open-driver forwarder: `push
/// [bp+0xc],[bp+0xa],[bp+8],[bp+6], ds, 0x3ae1; push cs; call 0x836; add
/// sp,0xc` — i.e. [`FUN_1118_0836`] with the fixed empty title source
/// ds:0x3ae1, `filt` as the filter source and `rec` as the record.
pub fn FUN_1118_0809(h: &mut dyn Seg1118Host, m: &mut FarMem, filt: Far, rec: Far) {
    h.stack_check_1000_41cb(0); // asm 0813-0819
    FUN_1118_0836(h, m, dg(DG_OPEN_TITLE), filt, rec); // asm 081a-082f
}

/// `FUN_1118_09b8(title, name, ext, rec)` (raw ASM `1118:09b8-0bdc`;
/// vtable +0x538; the MAIN16 site main16_raw.c:15357 pushes all four
/// fars) — the GetSaveFileName driver. `title` (the 0985 forwarder pins
/// it to ds:0x3b64 = "") and `name` are counted→NUL copied into
/// ss:bp-0x206 / ss:bp-0x30a. If the `ext` far is non-NULL (the dword
/// test at 09f3) the ss:bp-0x106 filter is built as `<ext> Files\0*. <ext>\0`
/// (str_copy ext, strcat " Files", `ptr = bp-0x105 + strlen`, str_copy
/// "*." at ptr, strcat ext — asm 09fc-0a70); otherwise 04b0 blank-copies
/// the DGROUP null far (asm 0a7f-0a91). The ds:0x8d58 block gets flags
/// 0x880e, the filter/file/dirs fars, the defext ds:0x15cd and the ext
/// far dword at +0x38 (asm 0a94-0b13). Loop: `rec[0]=0` first; each pass
/// NULs file[0xff] (asm 0b1f); when the dialog-written word ds:0x8d8e is
/// > 0xfc the too-long fixup runs (zero the defext far, ensure a dot at
/// file[0xfb] when file[0xfa] isn't one, append the ext at file[0xfb/0xfc],
/// the "name too long" MessageBox — asm 0b24-0ba4); else the record fill
/// through 10c0:0ede(rec+7, file) (asm 0b2c-0b58). `GetSaveFileName`
/// FALSE with `rec[0]==0` reports through [`FUN_1118_050f`] with the
/// cs:0x3bc5 label (asm 0bca-0bd2).
pub fn FUN_1118_09b8(
    h: &mut dyn Seg1118Host,
    m: &mut FarMem,
    title: Far,
    name: Far,
    ext: Far,
    rec: Far,
) {
    h.stack_check_1000_41cb(0x308); // asm 09c2-09c8
    let file_a = ss(FRM_SAVE_A_30A);
    let dir_b = ss(FRM_SAVE_B_206);
    let filt_c = ss(FRM_FILT_106);
    let _ = h.counted_to_nul_10c0_0e35(name, file_a); // asm 09cb-09db
    let _ = h.counted_to_nul_10c0_0e35(title, dir_b); // asm 09df-09ef
    // asm 09f3-09f8: the dword test is on the PUSHED FAR VALUE
    // (cmp dword [bp+0xe], 0), not on the memory it points to.
    let ext_val = (ext.seg as u32) << 16 | ext.off as u32;
    if ext_val != 0 {
        h.str_copy_1000_156c(filt_c, ext); // asm 09fc-0a08
        h.str_cat_1000_14b6(filt_c, dg(DG_SAVE_FILES)); // asm 0a10-0a1a
        let n = h.str_len_1000_15dc(filt_c); // asm 0a22-0a2d
        let ptr = Far {
            off: (0u16.wrapping_sub(0x105)).wrapping_add(n), // asm 0a30-0a34: lea dx,[bp-0x105]; add ax,dx
            seg: SS_FRAME,                                   // asm 0a36
        };
        h.str_copy_1000_156c(ptr, dg(DG_DOTSTAR)); // asm 0a3c-0a46
        h.str_cat_1000_14b6(ptr, ext); // asm 0a4e-0a58
    } else {
        // asm 0a7f-0a91: 04b0(dst = ss:bp-0x106, src = DGROUP:{0xffff,0})
        FUN_1118_04b0(
            h,
            m,
            Far {
                off: m.w(dg(DG_NULL_FAR_OFF)),
                seg: m.w(dg(DG_NULL_FAR_SEG)),
            },
            filt_c,
        );
    }
    // asm 0a94-0b13: the save OFN init
    h.memset_1000_1410(dg(DG_OFN), 0, 0x48); // asm 0a94-0aa1
    m.set_d(dg(DG_OFN), 0x48); // asm 0aa4
    m.set_w(dg(DG_OFN_HWND), h.hwnd_10a0_1241()); // asm 0aad-0ab2
    m.set_w(dg(DG_OFN_FILTER), filt_c.off); // asm 0ab5-0abd
    m.set_w(dg(DG_OFN_FILTER + 2), SS_FRAME);
    m.set_d(dg(DG_OFN_FILTERIDX), 1); // asm 0ac0
    if h.str_len_1000_15dc(dir_b) > 0 {
        // asm 0ac9-0ad9
        m.set_w(dg(DG_OFN_INITDIR), dir_b.off); // asm 0adb-0ae3
        m.set_w(dg(DG_OFN_INITDIR + 2), SS_FRAME);
    }
    m.set_w(dg(DG_OFN_FILE), file_a.off); // asm 0ae6-0aee
    m.set_w(dg(DG_OFN_FILE + 2), SS_FRAME);
    m.set_d(dg(DG_OFN_MAXFILE), 0x104); // asm 0af1
    m.set_d(dg(DG_OFN_CUSTEXT), ext_val); // asm 0afa-0b00 (mov eax,[bp+0xe])
    m.set_w(dg(DG_OFN_DEFEXT), DG_DEFEXT_STR); // asm 0b02-0b0a
    m.set_w(dg(DG_OFN_DEFEXT + 2), DGROUP_SEG);
    m.set_d(dg(DG_OFN_FLAGS), OFN_FLAGS_SAVE); // asm 0b0c
    m.set_b(rec, 0); // asm 0b15-0b18
    // asm 0b1c: jmp 0xba9 — the FIRST entry is the check; the 0b1f body
    // runs only after a successful dialog (the 0bbd jne 0xb1f back-edge).
    loop {
        if m.b(rec) != 0 {
            break; // asm 0ba9-0bb0 → 0bc1 (done)
        }
        if h.get_save_file_name_commdlg_2(dg(DG_OFN)) == 0 {
            break; // asm 0bb2-0bbd: FALSE → 0bc1
        }
        // asm 0b1f: the post-dialog pass
        m.set_b(
            Far {
                off: file_a.off.wrapping_add(0xff), // asm 0b1f: byte [bp-0x20b]
                seg: SS_FRAME,
            },
            0,
        );
        if m.w(dg(DG_OFN_FILEEXT)) > 0xfc {
            // asm 0b24-0b2a → fixup 0b62
            m.set_d(dg(DG_OFN_DEFEXT), 0); // asm 0b62 (dword store zeroes off+seg)
            let mut si: u16 = 0xfb; // asm 0b6b
            let dot_check = Far {
                off: file_a.off.wrapping_add(0xfa), // asm 0b6e: [bp+si-0x30b]
                seg: SS_FRAME,
            };
            if m.b(dot_check) != b'.' {
                // asm 0b73-0b76
                let dot_at = Far {
                    off: file_a.off.wrapping_add(0xfb), // asm 0b78: [bp+si-0x30a]
                    seg: SS_FRAME,
                };
                m.set_b(dot_at, b'.');
                si = 0xfc; // asm 0b7d: inc si
            }
            h.str_copy_1000_156c(
                Far {
                    off: file_a.off.wrapping_add(si), // asm 0b89: lea ax,[bp-0x30a]; add ax,si
                    seg: SS_FRAME,
                },
                ext,
            ); // asm 0b7e-0b8c
            let hwnd = h.hwnd_10a0_1241(); // asm 0b94
            h.msgbox_user_1(hwnd, dg(DG_SAVE_LONG), dg(DG_SAVE_CAPTION), 0x10); // asm 0b94-0ba4
            continue; // asm 0ba4 falls into 0ba9 (rec still 0 → another dialog)
        }
        // asm 0b2c-0b58: the record fill
        m.set_b(rec, 1);
        m.set_w(
            Far {
                off: rec.off.wrapping_add(1),
                seg: rec.seg,
            },
            1,
        );
        m.set_d(
            Far {
                off: rec.off.wrapping_add(3),
                seg: rec.seg,
            },
            0,
        );
        let _ = h.nul_to_counted_10c0_0ede(
            Far {
                off: rec.off.wrapping_add(7),
                seg: rec.seg,
            },
            file_a,
        );
        // asm 0ba9: rec[0] != 0 now → the next check breaks
    }
    if m.b(rec) == 0 {
        // asm 0bc1-0bc8
        FUN_1118_050f(h, m, Far {
            off: DG_SAVE_LABEL,
            seg: SEG1118_CS,
        }); // asm 0bca-0bd2
    }
}

/// `FUN_1118_0985(name, ext, rec)` (raw ASM `1118:0985-09b7`; vtable
/// +0x530) — the save-driver forwarder: pushes the six arg words plus
/// `ds:0x3b64` and `push cs; call 0x9b8; add sp,0x10` — i.e.
/// [`FUN_1118_09b8`] with the fixed empty title ds:0x3b64.
pub fn FUN_1118_0985(h: &mut dyn Seg1118Host, m: &mut FarMem, name: Far, ext: Far, rec: Far) {
    h.stack_check_1000_41cb(0); // asm 098f-0995
    FUN_1118_09b8(h, m, dg(DG_SAVE_TITLE), name, ext, rec); // asm 0996-09b1
}

/// `FUN_1118_0bdd(rec)` (raw ASM `1118:0bdd-0c06`; vtable +0x524) — the
/// no-extension save forwarder: `push [bp+0x12],[bp+0x10],[0x37be],
/// [0x37bc]; push cs; call 0x809; add sp,8` — [`FUN_1118_0809`] with the
/// filter source read from the DGROUP null far `{off=[0x37bc],
/// seg=[0x37be]}` (byte-verified {0xffff, 0}) and the record far taken
/// from arg slots [bp+0x10]/[bp+0x12] (the body reads no lower slots).
pub fn FUN_1118_0bdd(h: &mut dyn Seg1118Host, m: &mut FarMem, rec: Far) {
    h.stack_check_1000_41cb(0); // asm 0be7-0bed
    let filt = Far {
        off: m.w(dg(DG_NULL_FAR_OFF)),
        seg: m.w(dg(DG_NULL_FAR_SEG)),
    };
    FUN_1118_0809(h, m, filt, rec); // asm 0bee-0c00
}

/// `FUN_1118_0c07(f1, f2)` (raw ASM `1118:0c07-0c31`; vtable +0x528) —
/// the NULL-extension save forwarder: `push [bp+0x10],[bp+0xe], dword 0,
/// [bp+0xc],[bp+0xa]; push cs; call 0x985; add sp,0xc` — [`FUN_1118_0985`]
/// with `name = {off=[bp+0xa], seg=[bp+0xc]}`, `ext = {0,0}` (the o32
/// `push 0` at 0c1e) and `rec = {off=[bp+0xe], seg=[bp+0x10]}`.
pub fn FUN_1118_0c07(h: &mut dyn Seg1118Host, m: &mut FarMem, f1: Far, f2: Far) {
    h.stack_check_1000_41cb(0); // asm 0c11-0c17
    let _ = m;
    FUN_1118_0985(h, m, f1, Far::default(), f2); // asm 0c18-0c2b
}

/// `FUN_1118_009e(rec, buf)` (raw ASM `1118:009e-00d5`; vtable +0x520;
/// the body behind the `push cs; call 0x9e` seams at 0122/0178/01cc) —
/// forward the name record to FUN_1118_0000, the name resolver: 18
/// argument bytes (`add sp,0x12` at 00cf) pushed right-to-left — `b =
/// buf` (asm 00af-00b2, the destination path buffer), `d = {0,0}` and
/// `a = {0,0}` (the two `66 6a 00` dword pushes at 00b5/00c8), `c =
/// rec+6` (asm 00b8-00c1, the path-byte window), `w = *(u16*)rec` (asm
/// 00c2-00c6) — then `push cs; call 0x0` (asm 00cb-00ce, the far-call
/// pair into the resident body, ported
/// [`crate::seg_final::FUN_1118_0000`]).
///
/// Push shape (4 words, `add sp,8` at the callers): `rec =
/// {off=[bp+6], seg=[bp+8]}`, `buf = {off=[bp+0xa], seg=[bp+0xc]}`.
pub fn FUN_1118_009e(h: &mut dyn Seg1118Host, m: &mut FarMem, rec: Far, buf: Far) {
    h.stack_check_1000_41cb(0); // asm 00a8-00ae: xor ax,ax + lcall 41cb
    h.name_resolve_1118_0000(
        Far::default(),                        // asm 00b5/00c8: the two dword 0 pushes
        m.w(rec),                              // asm 00c2-00c6: push word es:[bx]
        at(rec, 6),                            // asm 00b8-00c1: rec off + 6
        Far::default(),
        buf,                                   // asm 00af-00b2: pushed first = last param
    ); // asm 00af-00ce
}

/// `FUN_1118_00d6(a, b, b_far, rec)` (raw ASM `1118:00d6-0157`; vtable
/// +0x4f8; the OpenFile 0x4000 probe — the seg-1110 engine calls it as
/// `crate::hh16_1110::Seg1110Host::rope_render_00d6`) — seed the name
/// record (`*(u16*)rec = a` at asm 00e8-00f0, `*(u32*)(rec+2) = b` at
/// 00f1-00fc), copy the counted string at `b_far` into the record's +6
/// window via 10c0:0d2e (asm 00fd-0112, args (rec+6, b_far) — the far
/// is discarded), build the path into the 0x104-byte ss:bp-0x104 buffer
/// via the landed [`FUN_1118_009e`] (asm 0115-0125), then
/// `OpenFile(path, ofs = ss:bp-0x18c, 0x4000)` (asm 0128-013b;
/// KERNEL!ord0x4a) — `ax == 0xffff` → 0xffd5 (−43, asm 013f-014e), else
/// 0 (asm 014f-0157).
pub fn FUN_1118_00d6(
    h: &mut dyn Seg1118Host,
    m: &mut FarMem,
    a: u16,
    b: u32,
    b_far: Far,
    rec: Far,
) -> u16 {
    h.stack_check_1000_41cb(0x18a); // asm 00e0-00e7
    m.set_w(rec, a); // asm 00e8-00f0
    m.set_d(at(rec, 2), b); // asm 00f1-00fc (the 66-prefixed dword store)
    h.counted_body_copy_10c0_0d2e(at(rec, 6), b_far); // asm 00fd-0112
    let path = ss(FRM_PATH_104); // asm 0115-011a: push ss; lea ax,[bp-0x104]
    FUN_1118_009e(h, m, rec, path); // asm 011b-0125: push cs; call 0x9e
    let handle = h.open_file_kernel_74(path, ss(FRM_OFS_18C), 0x4000); // asm 0128-013b
    m.set_w(ss(FRM_HFILE_4), handle); // asm 013c: mov [bp-4],ax
    if handle == 0xffff {
        // asm 013f-0143 jne 0x14f
        0xffd5 // asm 0145
    } else {
        0 // asm 014f
    }
}

/// `FUN_1118_0c32(rect, w_a, w_b, w_c, w_d)` (raw ASM `1118:0c32-0c6d`)
/// — the four-word rect set (12 argument bytes: rect far + 4 words).
/// Store map in asm order: `rect[+2] = w_a` (0c43-0c4c), `rect[+6] =
/// w_c` (0c4d-0c56), `rect[+0] = w_b` (0c57-0c5f), `rect[+4] = w_d`
/// (0c60-0c69). RECTL gloss: top=w_a, bottom=w_c, left=w_b, right=w_d
/// (the caller permutes; the seg-10c0 sites push their 4th/3rd/2nd/1st
/// words through this order).
pub fn FUN_1118_0c32(
    h: &mut dyn Seg1118Host,
    m: &mut FarMem,
    rect: Far,
    w_a: u16,
    w_b: u16,
    w_c: u16,
    w_d: u16,
) {
    h.stack_check_1000_41cb(0); // asm 0c3c-0c42
    m.set_w(at(rect, 2), w_a); // asm 0c43-0c4c
    m.set_w(at(rect, 6), w_c); // asm 0c4d-0c56
    m.set_w(rect, w_b); // asm 0c57-0c5f
    m.set_w(at(rect, 4), w_d); // asm 0c60-0c69
}

/// `FUN_1118_0c6e(a, b) -> ax` (raw ASM `1118:0c6e-0cc7`) — the rect
/// equality probe: `a[+2]==b[+2] && a[+6]==b[+6] && a[+0]==b[+0] &&
/// a[+4]==b[+4]` (asm compare order 0c7f-0cbb; the first mismatch
/// short-circuits to 0xcc2) → 1 / 0 (full ax: `mov ax,1` / `xor
/// ax,ax`).
pub fn FUN_1118_0c6e(h: &mut dyn Seg1118Host, m: &mut FarMem, a: Far, b: Far) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0c78-0c7e
    if m.w(at(a, 2)) == m.w(at(b, 2)) // asm 0c7f-0c8d
        && m.w(at(a, 6)) == m.w(at(b, 6)) // asm 0c8f-0c9d
        && m.w(a) == m.w(b) // asm 0c9f-0cab
        && m.w(at(a, 4)) == m.w(at(b, 4))
    {
        // asm 0cad-0cbb
        1 // asm 0cbd-0cc0
    } else {
        0 // asm 0cc2
    }
}

/// `FUN_1118_0cc8(rect, da, db)` (raw ASM `1118:0cc8-0cfd`) — the rect
/// inset: `rect[+2] += da; rect[+6] -= da; rect[+0] += db; rect[+4] -=
/// db` (asm 0cd9-0cf9; wrapping 16-bit adds/subs — top moves down,
/// bottom up, left right, right left for positive deltas).
pub fn FUN_1118_0cc8(h: &mut dyn Seg1118Host, m: &mut FarMem, rect: Far, da: u16, db: u16) {
    h.stack_check_1000_41cb(0); // asm 0cd2-0cd8
    m.set_w(at(rect, 2), m.w(at(rect, 2)).wrapping_add(da)); // asm 0cdf-0ce5
    m.set_w(at(rect, 6), m.w(at(rect, 6)).wrapping_sub(da)); // asm 0ce6-0cec
    m.set_w(rect, m.w(rect).wrapping_add(db)); // asm 0ced-0cf2
    m.set_w(at(rect, 4), m.w(at(rect, 4)).wrapping_sub(db)); // asm 0cf3-0cf9
}

/// `FUN_1118_0cfe(rect, dx, dy)` (raw ASM `1118:0cfe-0d33`) — the rect
/// offset/move: `rect[+2] += dx; rect[+6] += dx; rect[+0] += dy;
/// rect[+4] += dy` (asm 0d0f-0d2f; wrapping 16-bit adds).
pub fn FUN_1118_0cfe(h: &mut dyn Seg1118Host, m: &mut FarMem, rect: Far, dx: u16, dy: u16) {
    h.stack_check_1000_41cb(0); // asm 0d08-0d0e
    m.set_w(at(rect, 2), m.w(at(rect, 2)).wrapping_add(dx)); // asm 0d15-0d1b
    m.set_w(at(rect, 6), m.w(at(rect, 6)).wrapping_add(dx)); // asm 0d1c-0d22
    m.set_w(rect, m.w(rect).wrapping_add(dy)); // asm 0d23-0d28
    m.set_w(at(rect, 4), m.w(at(rect, 4)).wrapping_add(dy)); // asm 0d29-0d2f
}

/// `FUN_1118_0d34(a, b, out)` (raw ASM `1118:0d34-0ddf`) — the rect
/// union (bounding box; no return): `out[+1] = min` (signed, asm
/// 0d45-0d6b), `out[+3] = max` (0d6c-0d92), `out[+0] = min`
/// (0d93-0db4), `out[+2] = max` (0db5-0ddb). RECTL gloss: `out = {left
/// = min, top = min, right = max, bottom = max}`.
pub fn FUN_1118_0d34(h: &mut dyn Seg1118Host, m: &mut FarMem, a: Far, b: Far, out: Far) {
    h.stack_check_1000_41cb(0); // asm 0d3e-0d44
    m.set_w(
        at(out, 2),
        i16::min(m.w(at(a, 2)) as i16, m.w(at(b, 2)) as i16) as u16,
    ); // asm 0d45-0d6b
    m.set_w(
        at(out, 6),
        i16::max(m.w(at(a, 6)) as i16, m.w(at(b, 6)) as i16) as u16,
    ); // asm 0d6c-0d92
    m.set_w(out, i16::min(m.w(a) as i16, m.w(b) as i16) as u16); // asm 0d93-0db4
    m.set_w(
        at(out, 4),
        i16::max(m.w(at(a, 4)) as i16, m.w(at(b, 4)) as i16) as u16,
    ); // asm 0db5-0ddb
}

/// `FUN_1118_0de0(a, b, out) -> al` (raw ASM `1118:0de0-0ed4`; the
/// FUN_10f0_3e52 callee) — the rect intersect: `out[+1] = max` (asm
/// 0df2-0e18), `out[+3] = min` (0e19-0e3f), `out[+0] = max`
/// (0e40-0e61), `out[+2] = min` (0e62-0e88) — all signed compares;
/// non-empty iff `out[+3] > out[+1] && out[+2] > out[+0]` (asm
/// 0e89-0ea6, the jle at 0e97 / jg at 0ea6) → `al = 1`; the empty path
/// zeroes all four words (asm 0ea8-0ec6, store order +0/+4/+6/+2 — the
/// push es/les si word store at 0eb1 first) → `al = 0`.
pub fn FUN_1118_0de0(h: &mut dyn Seg1118Host, m: &mut FarMem, a: Far, b: Far, out: Far) -> u8 {
    h.stack_check_1000_41cb(0); // asm 0dea-0df0
    m.set_w(
        at(out, 2),
        i16::max(m.w(at(a, 2)) as i16, m.w(at(b, 2)) as i16) as u16,
    ); // asm 0df2-0e18
    m.set_w(
        at(out, 6),
        i16::min(m.w(at(a, 6)) as i16, m.w(at(b, 6)) as i16) as u16,
    ); // asm 0e19-0e3f
    m.set_w(out, i16::max(m.w(a) as i16, m.w(b) as i16) as u16); // asm 0e40-0e61
    m.set_w(
        at(out, 4),
        i16::min(m.w(at(a, 4)) as i16, m.w(at(b, 4)) as i16) as u16,
    ); // asm 0e62-0e88
    let non_empty = (m.w(at(out, 6)) as i16) > (m.w(at(out, 2)) as i16) // asm 0e89-0e97
        && (m.w(at(out, 4)) as i16) > (m.w(out) as i16); // asm 0e99-0ea6
    if non_empty {
        1 // asm 0ece: mov al,1
    } else {
        // asm 0ea8-0ec7: the empty path, store order +0/+4/+6/+2
        m.set_w(out, 0); // asm 0eb1
        m.set_w(at(out, 4), 0); // asm 0eb5
        m.set_w(at(out, 6), 0); // asm 0ebc
        m.set_w(at(out, 2), 0); // asm 0ec3
        0 // asm 0ec7: mov al,0
    }
}

/// `FUN_1118_0ed5(r) -> ax` (raw ASM `1118:0ed5-0f0f`) — the empty-rect
/// probe (the inverse of [`FUN_1118_0de0`]'s final test): 1 iff `r[+3]
/// <= r[+1] || r[+2] <= r[+0]` (signed; asm 0ee6-0f03 — the jle at
/// 0ef4 and the jg at 0f03), else 0 (full ax).
pub fn FUN_1118_0ed5(h: &mut dyn Seg1118Host, m: &mut FarMem, r: Far) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0edf-0ee5
    if (m.w(at(r, 6)) as i16) <= (m.w(at(r, 2)) as i16) // asm 0ee6-0ef4
        || (m.w(at(r, 4)) as i16) <= (m.w(r) as i16)
    {
        // asm 0ef6-0f03
        1 // asm 0f05
    } else {
        0 // asm 0f0a
    }
}

// ---------------------------------------------------------------------------
// the 0f10+ helper band (raw ASM `1118:0f10-0x11c8` end of segment;
// Ghidra emitted only 101f/10f5 of it — the rest is asm-ported here).
// Vtable census: NONE of these are engine-api slots. The seg-1078
// builder (`FUN_1078_036d`) stores its seg-1118 far block at vtable
// +0x4f8..+0x538 with bodies 00d6..09b8 only (hh16_raw.c 15360-15390);
// its 0b8b-0d40 stretch is the {0xffff,0} null-slot filler at
// +0x1f0..+0x2a4; a whole-file scan finds zero `{off,0x1118}` far
// pairs for any 0f10+ body and zero band-offset words anywhere in
// seg 1078. Callers are plain cross-seg lcalls (NE reloc operands):
// 0f10 ×13 — 1020:0x16c, 1058:{0x54a,0x5dd,0x7a7,0x99e,0xbaa,0xc23},
// 1088:{0x187,0xb39,0xb84,0xbf5}, 10c0:0x63f, 10f0:0x3d60, 1128:0x5b0
// (the 10c0/1128/10f0 ports now route directly through the local
// `rect_probe_0f10` helpers; the other segments remain unmodeled);
// 0f5b ×2 — 1058:{0x11c6,0x133f}; 0ff7 ×1 — 1058:0x9d4; 0fcf
// and 1082 — no callers found (linker-kept helpers). 101f is reached
// only by the six intra-seg `push cs; call 0x101f` sites inside
// 1082/10f5, 10f5 by 1098:0x368f.
//
// Frame law (byte-verified against the 1058 sites): a pushed dword
// lands with its LOW word at [bp+6]; the last-pushed word is arg slot
// [bp+6]. 0f10/0fcf/0ff7 take the packed point/delta dword at
// [bp+6..9] (lo → x/rect[+0], hi → y/rect[+2]) and the rect far at
// [bp+0xa..0xc]; 0f5b is mirrored (rect far at [bp+6], point dword at
// [bp+0xa..0xd]).
// ---------------------------------------------------------------------------

/// `FUN_1118_0f10(x, y, rect) -> ax` (raw ASM `1118:0f10-0f5a`, 0x4b
/// bytes) — the point-in-rect probe: 1 iff `rect[+2] <= y` (signed, asm
/// 0f24-0f2b jg), `rect[+6] >= y` (0f30-0f37 jl), `rect[+0] <= x`
/// (0f3c-0f42 jg), `rect[+4] >= x` (0f47-0f4e jl) — all four inclusive
/// — else 0 (`mov ax,1` at 0f50 / `xor ax,ax` at 0f55; full ax, the
/// callers test al). `x`/`y` arrive as one pushed dword at [bp+6..9]
/// (lo = x, hi = y — the 10c0:063e/1128:05af sites 66-push the point);
/// the rect far sits at [bp+0xa..0xc].
pub fn FUN_1118_0f10(h: &mut dyn Seg1118Host, m: &mut FarMem, x: u16, y: u16, rect: Far) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0f1a-0f20
    if (m.w(at(rect, 2)) as i16) <= (y as i16) // asm 0f21-0f2b
        && (m.w(at(rect, 6)) as i16) >= (y as i16) // asm 0f2d-0f37
        && (m.w(rect) as i16) <= (x as i16) // asm 0f39-0f42
        && (m.w(at(rect, 4)) as i16) >= (x as i16)
    {
        // asm 0f44-0f4e
        1 // asm 0f50-0f53
    } else {
        0 // asm 0f55
    }
}

/// `FUN_1118_0f5b(rect, x, y) -> dx:ax` (raw ASM `1118:0f5b-0fce`, 0x74
/// bytes) — clamp the point into the rect, in edges: `if rect[+2] > y →
/// y = rect[+2]` (asm 0f6c-0f7f), `if rect[+6] <= y → y = rect[+6] − 1`
/// (0f82-0f96, the dec), then mirrored for x (0f99-0fc1). Returns ax =
/// the clamped y and dx = `cdq(y) | x` (asm 0fc4-0fc8: the sign word of
/// y OR'd with x — the Borland dword return whose high word is only
/// meaningful in its low bits). The 1058:0x11c6 consumer repacks
/// `{lo = ax, hi = dx}`.
pub fn FUN_1118_0f5b(h: &mut dyn Seg1118Host, m: &mut FarMem, rect: Far, x: u16, y: u16) -> u32 {
    h.stack_check_1000_41cb(0); // asm 0f65-0f6b
    let mut x = x;
    let mut y = y;
    if (m.w(at(rect, 2)) as i16) > (y as i16) {
        // asm 0f6f-0f7f
        y = m.w(at(rect, 2));
    }
    if (m.w(at(rect, 6)) as i16) <= (y as i16) {
        // asm 0f85-0f96
        y = m.w(at(rect, 6)).wrapping_sub(1);
    }
    if (m.w(rect) as i16) > (x as i16) {
        // asm 0f9f-0faa
        x = m.w(rect);
    }
    if (m.w(at(rect, 4)) as i16) <= (x as i16) {
        // asm 0fb0-0fc1
        x = m.w(at(rect, 4)).wrapping_sub(1);
    }
    // asm 0fc4-0fc8: mov ax,[bp+0xc]; cdq; or dx,[bp+0xa]
    let dx = (((y as i16 as i32) >> 16) as u16) | x;
    ((dx as u32) << 16) | y as u32
}

/// `FUN_1118_0fcf(rect, delta)` (raw ASM `1118:0fcf-0ff6`, 0x28 bytes)
/// — the rect-origin shift by a packed dword delta: `rect[+2] +=
/// delta.hi` (asm 0fe0-0fe6, y) and `rect[+0] += delta.lo` (0fea-0ff0,
/// x), wrapping 16-bit — the +4/+6 words are NOT touched (unlike
/// [`FUN_1118_0cfe`]'s full move). No callers found in the reloc census
/// (linker-kept twin of [`FUN_1118_0ff7`]). Frame: delta dword at
/// [bp+6..9], rect far at [bp+0xa..0xc].
pub fn FUN_1118_0fcf(h: &mut dyn Seg1118Host, m: &mut FarMem, rect: Far, delta: u32) {
    h.stack_check_1000_41cb(0); // asm 0fd9-0fdf
    m.set_w(
        at(rect, 2),
        m.w(at(rect, 2)).wrapping_add((delta >> 16) as u16),
    ); // asm 0fe0-0fe6 (hi → y)
    m.set_w(rect, m.w(rect).wrapping_add(delta as u16)); // asm 0fea-0ff0 (lo → x)
}

/// `FUN_1118_0ff7(rect, delta)` (raw ASM `1118:0ff7-101e`, 0x28 bytes)
/// — the negative twin: `rect[+2] -= delta.hi; rect[+0] -= delta.lo`
/// (asm 1008-1018), +4/+6 untouched. Caller 1058:0x9d4 pushes the delta
/// dword from the record's +0x14 field and the rect far (ss local)
/// last.
pub fn FUN_1118_0ff7(h: &mut dyn Seg1118Host, m: &mut FarMem, rect: Far, delta: u32) {
    h.stack_check_1000_41cb(0); // asm 0ffd-0x1003
    m.set_w(
        at(rect, 2),
        m.w(at(rect, 2)).wrapping_sub((delta >> 16) as u16),
    ); // asm 0x1008-0x100e (hi → y)
    m.set_w(rect, m.w(rect).wrapping_sub(delta as u16)); // asm 0x1012-0x1018 (lo → x)
}

/// `FUN_1118_1082(dst, a, b)` (raw ASM `1118:1082-10f4`, 0x73 bytes) —
/// the corner lerp: `dst[+2] = 101f(dst[+2], a[+2], a[+6], b[+2],
/// b[+6])` (asm call 0x10b7) then `dst[+0] = 101f(dst[+0], a[+0],
/// a[+4], b[+0], b[+4])` (0x10e5) — the +4/+6 words are untouched (the
/// linker-kept twin of [`crate::hh16_tails::FUN_1118_10f5`], which
/// lerps all four; no callers found in the reloc/e8 census). The lerp
/// core is the landed, tested [`crate::hh16_tails::FUN_1118_101f`].
pub fn FUN_1118_1082(h: &mut dyn Seg1118Host, m: &mut FarMem, dst: Far, a: Far, b: Far) {
    h.stack_check_1000_41cb(0); // asm 0x108c-0x1092
    m.set_w(
        at(dst, 2),
        crate::hh16_tails::FUN_1118_101f(
            m.w(at(dst, 2)) as i16,
            m.w(at(a, 2)) as i16,
            m.w(at(a, 6)) as i16,
            m.w(at(b, 2)) as i16,
            m.w(at(b, 6)) as i16,
        ),
    ); // asm 0x1093-0x10c2 (call 0x10b7, add sp,0xa, store +2)
    m.set_w(
        dst,
        crate::hh16_tails::FUN_1118_101f(
            m.w(dst) as i16,
            m.w(a) as i16,
            m.w(at(a, 4)) as i16,
            m.w(b) as i16,
            m.w(at(b, 4)) as i16,
        ),
    ); // asm 0x10c4-0x10f2 (call 0x10e5, store +0)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::VecDeque;

    /// Records the exact-call shape and scripts the externals.
    struct Host {
        events: Vec<String>,
        lopen_rv: VecDeque<u16>,
        lcreat_rv: VecDeque<u16>,
        llseek_rv: VecDeque<u32>,
        hread_rv: VecDeque<u32>,
        hwrite_rv: VecDeque<u32>,
        strlen_rv: VecDeque<u16>,
        openfile_rv: VecDeque<u16>,
        /// GetOpen/SaveFileName scripts. Each entry = one dialog run: it
        /// may write a file name through the block's file-cell far (the
        /// real COMMDLG side), may set the dialog-written word, and
        /// returns ax. The writes are stashed here and drained against
        /// the FarMem by [`Host::drain_dialog_writes`].
        dialog: VecDeque<Dialog>,
        pending: VecDeque<(Far, Option<&'static str>, Option<u16>)>,
        ext_err: VecDeque<u32>,
    }

    struct Dialog {
        file: Option<&'static str>,
        fileext: Option<u16>,
        ret: u16,
    }

    impl Dialog {
        fn ok(file: &'static str) -> Self {
            Self {
                file: Some(file),
                fileext: None,
                ret: 1,
            }
        }
        /// A successful dialog with no observable side-effect writes
        /// (plant any FILEEXT value in the test prelude instead — the
        /// drain lands after the body returns).
        fn ok_only() -> Self {
            Self {
                file: None,
                fileext: None,
                ret: 1,
            }
        }
        fn fail() -> Self {
            Self {
                file: None,
                fileext: None,
                ret: 0,
            }
        }
    }

    impl Host {
        fn new() -> Self {
            Self {
                events: Vec::new(),
                lopen_rv: VecDeque::new(),
                lcreat_rv: VecDeque::new(),
                llseek_rv: VecDeque::new(),
                hread_rv: VecDeque::new(),
                hwrite_rv: VecDeque::new(),
                strlen_rv: VecDeque::new(),
                openfile_rv: VecDeque::new(),
                dialog: VecDeque::new(),
                pending: VecDeque::new(),
                ext_err: VecDeque::new(),
            }
        }

        /// The dialog body (the real COMMDLG side, scripted): write the
        /// picked name through the block's file-cell far, set the
        /// dialog-written word, return ax. The trait method has no
        /// &mut FarMem, so the writes are stashed; the test drains them.
        fn run_dialog(&mut self, ofn: Far) -> u16 {
            let d = self.dialog.pop_front().unwrap_or(Dialog::fail());
            self.pending
                .push_back((ofn, d.file, d.fileext));
            d.ret
        }

        fn drain_dialog_writes(&mut self, m: &mut FarMem) {
            while let Some((_, file, fileext)) = self.pending.pop_front() {
                if let Some(text) = file {
                    let cell = m.w(dg(DG_OFN_FILE));
                    let seg = m.w(dg(DG_OFN_FILE + 2));
                    let mut p = Far { off: cell, seg };
                    for b in text.bytes() {
                        m.set_b(p, b);
                        p.off = p.off.wrapping_add(1);
                    }
                    m.set_b(p, 0);
                }
                if let Some(w) = fileext {
                    m.set_w(dg(DG_OFN_FILEEXT), w);
                }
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
        fn lcreat_kernel_83(&mut self, path: Far, attrib: u16) -> u16 {
            self.events.push(format!(
                "lcreat({:#x}:{:#x}, attrib={:#x})",
                path.seg, path.off, attrib
            ));
            self.lcreat_rv.pop_front().unwrap_or(0xffff)
        }
        fn lclose_kernel_81(&mut self, handle: u16) {
            self.events.push(format!("lclose({:#x})", handle));
        }
        fn llseek_kernel_84(&mut self, handle: u16, off: u32, whence: u16) -> u32 {
            self.events.push(format!(
                "llseek({:#x}, off={:#x}, whence={})",
                handle, off, whence
            ));
            self.llseek_rv.pop_front().unwrap_or(0xffff_ffff)
        }
        fn hread_kernel_349(&mut self, handle: u16, buf: Far, count: u32) -> u32 {
            self.events.push(format!(
                "hread({:#x}, buf={:#x}:{:#x}, count={:#x})",
                handle, buf.seg, buf.off, count
            ));
            self.hread_rv.pop_front().unwrap_or(0xffff_ffff)
        }
        fn hwrite_kernel_350(&mut self, handle: u16, buf: Far, count: u32) -> u32 {
            self.events.push(format!(
                "hwrite({:#x}, buf={:#x}:{:#x}, count={:#x})",
                handle, buf.seg, buf.off, count
            ));
            self.hwrite_rv.pop_front().unwrap_or(0xffff_ffff)
        }
        fn str_len_1000_15dc(&mut self, s: Far) -> u16 {
            let n = self.strlen_rv.pop_front().unwrap_or(0);
            self.events
                .push(format!("strlen({:#x}:{:#x})={}", s.seg, s.off, n));
            n
        }
        fn str_copy_1000_156c(&mut self, dst: Far, src: Far) {
            self.events.push(format!(
                "strcpy({:#x}:{:#x} <- {:#x}:{:#x})",
                dst.seg, dst.off, src.seg, src.off
            ));
        }
        fn str_cat_1000_14b6(&mut self, dst: Far, src: Far) {
            self.events.push(format!(
                "strcat({:#x}:{:#x} <- {:#x}:{:#x})",
                dst.seg, dst.off, src.seg, src.off
            ));
        }
        fn hwnd_10a0_1241(&mut self) -> u16 {
            self.events.push("hwnd".to_string());
            0xbeef
        }
        fn msgbox_user_1(&mut self, hwnd: u16, text: Far, caption: Far, ty: u16) {
            self.events.push(format!(
                "msgbox({:#x}, {:#x}:{:#x}, {:#x}:{:#x}, {:#x})",
                hwnd, text.seg, text.off, caption.seg, caption.off, ty
            ));
        }
        fn memset_1000_1410(&mut self, dst: Far, val: u16, len: u16) {
            self.events
                .push(format!("memset({:#x}:{:#x}, {}, {:#x})", dst.seg, dst.off, val, len));
        }
        fn counted_to_nul_10c0_0e35(&mut self, src: Far, dst: Far) -> Far {
            self.events.push(format!(
                "0e35(src={:#x}:{:#x}, dst={:#x}:{:#x})",
                src.seg, src.off, dst.seg, dst.off
            ));
            dst
        }
        fn nul_to_counted_10c0_0ede(&mut self, dst: Far, src: Far) -> Far {
            self.events.push(format!(
                "0ede(dst={:#x}:{:#x}, src={:#x}:{:#x})",
                dst.seg, dst.off, src.seg, src.off
            ));
            dst
        }
        fn get_open_file_name_commdlg_1(&mut self, ofn: Far) -> u16 {
            self.events.push(format!("getopen({:#x}:{:#x})", ofn.seg, ofn.off));
            self.run_dialog(ofn)
        }
        fn get_save_file_name_commdlg_2(&mut self, ofn: Far) -> u16 {
            self.events.push(format!("getsave({:#x}:{:#x})", ofn.seg, ofn.off));
            self.run_dialog(ofn)
        }
        fn commdlg_ext_error_26(&mut self) -> u32 {
            let c = self.ext_err.pop_front().unwrap_or(0);
            self.events.push(format!("exterr({:#x})", c));
            c
        }
        fn wsprintf_ld_s_1000_32f7(&mut self, dst: Far, fmt: Far, code: u32, name: Far) {
            self.events.push(format!(
                "wsprintf({:#x}:{:#x}, {:#x}:{:#x}, {:#x}, {:#x}:{:#x})",
                dst.seg, dst.off, fmt.seg, fmt.off, code, name.seg, name.off
            ));
        }
        fn report_1050_19ba(&mut self, w: u16, f1: Far, text: Far) {
            self.events.push(format!(
                "report({}, {:#x}:{:#x}, {:#x}:{:#x})",
                w, f1.seg, f1.off, text.seg, text.off
            ));
        }
        fn name_resolve_1118_0000(&mut self, a: Far, w: u16, c: Far, d: Far, b: Far) {
            self.events.push(format!(
                "0000(a={:#x}:{:#x}, w={:#x}, c={:#x}:{:#x}, d={:#x}:{:#x}, b={:#x}:{:#x})",
                a.seg, a.off, w, c.seg, c.off, d.seg, d.off, b.seg, b.off
            ));
        }
        fn counted_body_copy_10c0_0d2e(&mut self, dst: Far, src: Far) -> Far {
            self.events.push(format!(
                "0d2e(dst={:#x}:{:#x}, src={:#x}:{:#x})",
                dst.seg, dst.off, src.seg, src.off
            ));
            dst
        }
        fn open_file_kernel_74(&mut self, name: Far, ofs: Far, style: u16) -> u16 {
            self.events.push(format!(
                "openfile({:#x}:{:#x}, ofs={:#x}:{:#x}, style={:#x})",
                name.seg, name.off, ofs.seg, ofs.off, style
            ));
            self.openfile_rv.pop_front().unwrap_or(0xffff)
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

    // ---- the landed 01fd suite (unchanged) ----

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

    // ---- 0158 ----

    /// asm 0162-01a1: probe 0x100, the 009e path build into ss:bp-0x102,
    /// _lcreat(path, 0) → 0x17 → _lclose(0x17) → 0.
    #[test]
    fn create_probe_ok_closes_and_returns_zero() {
        let mut h = Host::new();
        h.lcreat_rv.push_back(0x17);
        let mut m = FarMem::default();
        let r = FUN_1118_0158(&mut h, &mut m, 0xaaa, 0xbbb);
        assert_eq!(r, 0);
        assert_eq!(
            h.events,
            vec![
                "stkchk(0x100)".to_string(),
                "009e(src=0xbbb:0xaaa, dst=0xfffe:0xfefe)".to_string(),
                "lcreat(0xfffe:0xfefe, attrib=0x0)".to_string(),
                "lclose(0x17)".to_string(),
            ]
        );
    }

    /// asm 018d-01ac: _lcreat 0xffff → 0xffd5 (−43), NO _lclose.
    #[test]
    fn create_probe_failure_maps_ffd5() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = FUN_1118_0158(&mut h, &mut m, 0, 0);
        assert_eq!(r, 0xffd5);
        assert!(h.events.iter().all(|e| !e.starts_with("lclose")));
    }

    // ---- 0256 ----

    /// asm 0260-027c: stack check n=0; handle 5 → _lclose(5); return 0.
    #[test]
    fn close_release_valid_handle() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = FUN_1118_0256(&mut h, &mut m, 5);
        assert_eq!(r, 0);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string(), "lclose(0x5)".to_string()]);
    }

    /// asm 026b-026e: handle −1 skips the close; still 0.
    #[test]
    fn close_minus_one_is_noop() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = FUN_1118_0256(&mut h, &mut m, 0xffff);
        assert_eq!(r, 0);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
    }

    // ---- 027d ----

    /// asm 0287-0306: (h,0,1)→0x40, (h,0,2)→0x400, (h,0x40,0)→0x40 →
    /// *out = 0x400, return 0. The restore carries the SAVED position.
    #[test]
    fn size_ok_restores_position() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0x40);
        h.llseek_rv.push_back(0x400);
        h.llseek_rv.push_back(0x40);
        let mut m = FarMem::default();
        let r = FUN_1118_027d(&mut h, &mut m, 7, OUT);
        assert_eq!(r, 0);
        assert_eq!(m.d(OUT), 0x400);
        assert_eq!(
            h.events,
            vec![
                "stkchk(0x8)".to_string(),
                "llseek(0x7, off=0x0, whence=1)".to_string(),
                "llseek(0x7, off=0x0, whence=2)".to_string(),
                "llseek(0x7, off=0x40, whence=0)".to_string(),
            ]
        );
    }

    /// asm 0293-0296 → 0307: handle −1 → 0xffda, no seeks, no write.
    #[test]
    fn size_bad_handle_ffda() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        m.set_d(OUT, 0xdead);
        let r = FUN_1118_027d(&mut h, &mut m, 0xffff, OUT);
        assert_eq!(r, 0xffda);
        assert_eq!(m.d(OUT), 0xdead);
        assert_eq!(h.events, vec!["stkchk(0x8)".to_string()]);
    }

    /// asm 02a9-02b0: the first probe fails → 0xffdc, no further seeks.
    #[test]
    fn size_first_probe_fail_ffdc() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        m.set_d(OUT, 1);
        let r = FUN_1118_027d(&mut h, &mut m, 7, OUT);
        assert_eq!(r, 0xffdc);
        assert_eq!(m.d(OUT), 1); // the size store never ran
        assert_eq!(h.events.len(), 2); // stkchk + exactly one seek
    }

    /// asm 02d8-02e5: the restore fails → 0xffdc, *out untouched.
    #[test]
    fn size_restore_fail_ffdc() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0x40);
        h.llseek_rv.push_back(0x400);
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        m.set_d(OUT, 0x11);
        let r = FUN_1118_027d(&mut h, &mut m, 7, OUT);
        assert_eq!(r, 0xffdc);
        assert_eq!(m.d(OUT), 0x11);
    }

    // ---- 0312 ----

    /// asm 0331-0344: mode 1→whence 0, 3→whence 1, 2→whence 2, 7→whence 2
    /// (the catch-all else).
    #[test]
    fn seek_mode_map() {
        for (mode, whence) in [(1u16, 0u16), (3, 1), (2, 2), (7, 2)] {
            let mut h = Host::new();
            h.llseek_rv.push_back(0);
            let mut m = FarMem::default();
            let r = FUN_1118_0312(&mut h, &mut m, 7, mode, 0x10);
            assert_eq!(r, 0);
            assert!(
                h.events.last().unwrap()
                    == &format!("llseek(0x7, off=0x10, whence={whence})"),
                "mode={mode}"
            );
        }
    }

    /// asm 0366-0373: whence==2 (mode 2) and signed off 0x10 > 0 → 0xffd9.
    #[test]
    fn seek_end_past_ffd9() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        let r = FUN_1118_0312(&mut h, &mut m, 7, 2, 0x10);
        assert_eq!(r, 0xffd9);
    }

    /// asm 036a-037f: whence==2 but off 0 (jle) → 0xffd8.
    #[test]
    fn seek_end_zero_off_ffd8() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        let r = FUN_1118_0312(&mut h, &mut m, 7, 2, 0);
        assert_eq!(r, 0xffd8);
    }

    /// asm 0366-037f: whence==0 (mode 1) failure → 0xffd8 (no 0xffd9 law).
    #[test]
    fn seek_begin_fail_ffd8() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        let r = FUN_1118_0312(&mut h, &mut m, 7, 1, 0x10);
        assert_eq!(r, 0xffd8);
    }

    /// asm 032c-032f → 0396: bad handle → 0xffda, no seek.
    #[test]
    fn seek_bad_handle_ffda() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = FUN_1118_0312(&mut h, &mut m, 0xffff, 1, 0);
        assert_eq!(r, 0xffda);
        assert_eq!(h.events, vec!["stkchk(0x2)".to_string()]);
    }

    // ---- 03a2 ----

    /// asm 03ac-03e9: (h,0,1) → 0x87654321 → *out, return 0.
    #[test]
    fn pos_ok() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0x8765_4321);
        let mut m = FarMem::default();
        let r = FUN_1118_03a2(&mut h, &mut m, 7, OUT);
        assert_eq!(r, 0);
        assert_eq!(m.d(OUT), 0x8765_4321);
    }

    /// asm 03c7-03db: the store runs BEFORE the −1 test — *out = 0xffffffff
    /// AND 0xffdc.
    #[test]
    fn pos_fail_still_writes_ffdc() {
        let mut h = Host::new();
        h.llseek_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        m.set_d(OUT, 9);
        let r = FUN_1118_03a2(&mut h, &mut m, 7, OUT);
        assert_eq!(r, 0xffdc);
        assert_eq!(m.d(OUT), 0xffff_ffff);
    }

    /// asm 03b7-03ba → 03ea: bad handle → 0xffda, *out untouched.
    #[test]
    fn pos_bad_handle_no_write() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        m.set_d(OUT, 0x77);
        let r = FUN_1118_03a2(&mut h, &mut m, 0xffff, OUT);
        assert_eq!(r, 0xffda);
        assert_eq!(m.d(OUT), 0x77);
    }

    // ---- 03f2 / 0457 ----

    const CELL: Far = Far {
        off: 0x2000,
        seg: 0x4000,
    };
    const BUF: Far = Far {
        off: 0x5000,
        seg: 0x6000,
    };

    /// asm 03fc-044d: count=*cell=0x100, _hread(h,BUF,0x100)→0x100 → 0.
    #[test]
    fn hread_full() {
        let mut h = Host::new();
        h.hread_rv.push_back(0x100);
        let mut m = FarMem::default();
        m.set_d(CELL, 0x100);
        let r = FUN_1118_03f2(&mut h, &mut m, 9, CELL, BUF);
        assert_eq!(r, 0);
        assert_eq!(m.d(CELL), 0x100);
        assert_eq!(
            h.events.last().unwrap(),
            "hread(0x9, buf=0x6000:0x5000, count=0x100)"
        );
    }

    /// asm 042b-043d: short read → 0xffd9; the cell receives the SHORT
    /// count (asm 0442-0449).
    #[test]
    fn hread_short_ffd9() {
        let mut h = Host::new();
        h.hread_rv.push_back(0x80);
        let mut m = FarMem::default();
        m.set_d(CELL, 0x100);
        let r = FUN_1118_03f2(&mut h, &mut m, 9, CELL, BUF);
        assert_eq!(r, 0xffd9);
        assert_eq!(m.d(CELL), 0x80);
    }

    /// asm 041f-0426: _hread −1 → 0xffdc; the cell still receives −1.
    #[test]
    fn hread_error_ffdc() {
        let mut h = Host::new();
        h.hread_rv.push_back(0xffff_ffff);
        let mut m = FarMem::default();
        m.set_d(CELL, 0x100);
        let r = FUN_1118_03f2(&mut h, &mut m, 9, CELL, BUF);
        assert_eq!(r, 0xffdc);
        assert_eq!(m.d(CELL), 0xffff_ffff);
    }

    /// asm 040d-0413: the count pushed to KERNEL.349 comes FROM the cell,
    /// not from an argument.
    #[test]
    fn hread_count_comes_from_the_cell() {
        let mut h = Host::new();
        h.hread_rv.push_back(7);
        let mut m = FarMem::default();
        m.set_d(CELL, 0x1234);
        let _ = FUN_1118_03f2(&mut h, &mut m, 9, CELL, BUF);
        assert!(h.events.last().unwrap().ends_with("count=0x1234)"));
    }

    /// asm 0457-04a9: count=*cell=0x40, _hwrite→0x40 → 0; cell unchanged.
    #[test]
    fn hwrite_full() {
        let mut h = Host::new();
        h.hwrite_rv.push_back(0x40);
        let mut m = FarMem::default();
        m.set_d(CELL, 0x40);
        let r = FUN_1118_0457(&mut h, &mut m, 9, CELL, BUF);
        assert_eq!(r, 0);
        assert_eq!(m.d(CELL), 0x40);
    }

    /// asm 0484-04a2: mismatch (incl. −1) → 0xffdc — NO separate
    /// short-write code; the cell receives what _hwrite returned.
    #[test]
    fn hwrite_mismatch_ffdc() {
        for put in [0xffff_ffffu32, 0x20] {
            let mut h = Host::new();
            h.hwrite_rv.push_back(put);
            let mut m = FarMem::default();
            m.set_d(CELL, 0x40);
            let r = FUN_1118_0457(&mut h, &mut m, 9, CELL, BUF);
            assert_eq!(r, 0xffdc);
            assert_eq!(m.d(CELL), put);
        }
    }

    // ---- 04b0 ----

    /// asm 04c2-0504 hand-computed on src "aXaY\0": first='a'; the copy
    /// walks src+1 → dst = 'X', 0, 'Y', then the final NUL.
    #[test]
    fn blanking_copy_law() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let src = Far {
            off: 0x100,
            seg: 0x10,
        };
        for (i, b) in b"aXaY\0".iter().enumerate() {
            m.set_b(
                Far {
                    off: src.off + i as u16,
                    seg: src.seg,
                },
                *b,
            );
        }
        let dst = Far {
            off: 0x200,
            seg: 0x10,
        };
        FUN_1118_04b0(&mut h, &mut m, src, dst);
        let got: Vec<u8> = (0..4)
            .map(|i| m.b(Far { off: dst.off + i, seg: dst.seg }))
            .collect();
        assert_eq!(got, vec![b'X', 0, b'Y', 0]);
        assert_eq!(h.events, vec!["stkchk(0x4)".to_string()]);
    }

    /// No duplicate of the first char → the plain tail copy: "abc\0" →
    /// "bc\0" (the first char is never copied).
    #[test]
    fn blanking_copy_plain() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let src = Far {
            off: 0x100,
            seg: 0x10,
        };
        for (i, b) in b"abc\0".iter().enumerate() {
            m.set_b(
                Far {
                    off: src.off + i as u16,
                    seg: src.seg,
                },
                *b,
            );
        }
        let dst = Far {
            off: 0x200,
            seg: 0x10,
        };
        FUN_1118_04b0(&mut h, &mut m, src, dst);
        let got: Vec<u8> = (0..3)
            .map(|i| m.b(Far { off: dst.off + i, seg: dst.seg }))
            .collect();
        assert_eq!(got, vec![b'b', b'c', 0]);
    }

    /// asm 04f8-0504: src[0]=0 and src[1]=0 → the loop never stores; dst[0]
    /// = the final NUL only. (The {0xffff,0} null-far callers read 0s.)
    #[test]
    fn blanking_copy_empty() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let src = Far {
            off: 0x100,
            seg: 0x10,
        };
        let dst = Far {
            off: 0x200,
            seg: 0x10,
        };
        m.set_b(
            Far {
                off: 0x101,
                seg: 0x10,
            },
            0,
        ); // unplanted reads 0 anyway
        FUN_1118_04b0(&mut h, &mut m, src, dst);
        assert_eq!(m.b(dst), 0);
    }

    // ---- 050f ----

    const LABEL: Far = Far {
        off: DG_OPEN_LABEL,
        seg: SEG1118_CS,
    };

    /// asm 0521-0541: CommDlgExtendedError 0 → the silent retf (stkchk
    /// 0x70 only, no wsprintf/report).
    #[test]
    fn zero_error_silent() {
        let mut h = Host::new();
        h.ext_err.push_back(0);
        let mut m = FarMem::default();
        FUN_1118_050f(&mut h, &mut m, LABEL);
        assert_eq!(h.events, vec!["stkchk(0x70)".to_string(), "exterr(0x0)".to_string()]);
    }

    /// The byte-verified dispatch minus the dead 0x0000 slot: a zero
    /// CommDlgExtendedError short-circuits at asm 0534-0541 BEFORE the
    /// table scan, so the linker's 0x0000→0x37ee case is unreachable
    /// (covered by `zero_error_silent`).
    #[test]
    fn all_37_names_dispatch() {
        for (code, name) in CDERR_NAME_TABLE {
            if code == 0x0000 {
                continue;
            }
            let mut h = Host::new();
            h.ext_err.push_back(code);
            let mut m = FarMem::default();
            FUN_1118_050f(&mut h, &mut m, LABEL);
            assert_eq!(
                h.events,
                vec![
                    "stkchk(0x70)".to_string(),
                    format!("exterr({code:#x})"),
                    format!(
                        "wsprintf(0xfffe:0xff8e, 0x1150:0x3ac1, {code:#x}, 0x1150:{name:#x})"
                    ),
                    format!("report(0, 0x1023:0x3b54, 0xfffe:0xff8e)"),
                ]
            );
        }
    }

    /// An unmapped code keeps the ds:0x37d8 "?" preset (asm 052c-052f,
    /// the 055f no-match jmp).
    #[test]
    fn unknown_code_falls_back_to_question_mark() {
        let mut h = Host::new();
        h.ext_err.push_back(0x7fff);
        let mut m = FarMem::default();
        FUN_1118_050f(&mut h, &mut m, LABEL);
        assert!(h.events[2].ends_with("0x1150:0x37d8)"));
    }

    // ---- 0809 / 0836 (the open driver) ----

    /// asm 0874-0980: the dialog fails with rec[0]==0 → the 050f report
    /// runs (here with CDERR 0x3002 → the FNERR_INVALIDFILENAME wsprintf
    /// + the cs:0x3b54-labeled report).
    #[test]
    fn open_driver_fails_reports() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // dir ("" via the fixed title) → no initdir
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0x3002);
        let mut m = FarMem::default();
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        let filt = Far {
            off: 0x777,
            seg: 0x1000,
        };
        FUN_1118_0809(&mut h, &mut m, filt, rec);
        h.drain_dialog_writes(&mut m);
        // block init (the memset, the 0x48 size, the hwnd, filter #1)
        assert_eq!(m.d(dg(DG_OFN)), 0x48);
        assert_eq!(m.w(dg(DG_OFN_HWND)), 0xbeef);
        assert_eq!(m.w(dg(DG_OFN_FILTER)), FRM_PATH_102);
        assert_eq!(m.w(dg(DG_OFN_FILTER + 2)), SS_FRAME);
        assert_eq!(m.d(dg(DG_OFN_FILTERIDX)), 1);
        assert_eq!(m.w(dg(DG_OFN_FILE)), FRM_FILE_306);
        assert_eq!(m.d(dg(DG_OFN_MAXFILE)), 0x104);
        assert_eq!(m.w(dg(DG_OFN_DEFEXT)), DG_DEFEXT_STR);
        assert_eq!(m.d(dg(DG_OFN_FLAGS)), OFN_FLAGS_OPEN);
        assert_eq!(m.w(dg(DG_OFN_INITDIR)), 0); // strlen(dir)=0 → unset
        // the record stayed empty and the report ran with the cs label
        assert_eq!(m.b(rec), 0);
        assert!(h.events.contains(&"report(0, 0x1023:0x3b54, 0xfffe:0xff8e)".to_string()));
        assert!(h.events.contains(&"getopen(0x1150:0x8d58)".to_string()));
        // the fixed title fed the dir copy; the filter fed the blanking copy
        assert!(h.events.contains(&"0e35(src=0x1150:0x3ae1, dst=0xfffe:0xfdfe)".to_string()));
    }

    /// asm 0874-0951 happy path: the dialog writes "x.hhi" (strlen 5 ≤
    /// 0xff) → the record fill {flag 1, word 1, dword 0, 10c0:0ede(rec+7,
    /// file)}; no report.
    #[test]
    fn open_driver_happy_path() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // dir
        h.strlen_rv.push_back(5); // file after the dialog wrote it
        h.dialog.push_back(Dialog::ok("x.hhi"));
        let mut m = FarMem::default();
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0836(
            &mut h,
            &mut m,
            dg(DG_OPEN_TITLE),
            Far {
                off: 0x777,
                seg: 0x1000,
            },
            rec,
        );
        h.drain_dialog_writes(&mut m);
        assert_eq!(m.b(rec), 1);
        assert_eq!(
            m.w(Far {
                off: rec.off + 1,
                seg: rec.seg
            }),
            1
        );
        assert_eq!(
            m.d(Far {
                off: rec.off + 3,
                seg: rec.seg
            }),
            0
        );
        assert!(h.events.contains(&"0ede(dst=0x9000:0x8007, src=0xfffe:0xfcfa)".to_string()));
        assert!(!h.events.iter().any(|e| e.starts_with("report")));
        assert_eq!(h.events.iter().filter(|e| e.starts_with("getopen")).count(), 1);
    }

    /// asm 0904-091e: strlen(file) 0x120 > 0xff → the MessageBox(hwnd,
    /// ds:0x3ae3, ds:0x3b4a, 0x10) and ANOTHER dialog; the second pass
    /// writes a short name → the fill; one msgbox, two getopen calls.
    #[test]
    fn open_driver_too_long_reprompts() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // dir
        h.strlen_rv.push_back(0x120); // first file (too long)
        h.strlen_rv.push_back(6); // second file
        h.dialog.push_back(Dialog::ok("longname.bin"));
        h.dialog.push_back(Dialog::ok("ok.hhi"));
        let mut m = FarMem::default();
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0836(&mut h, &mut m, dg(DG_OPEN_TITLE), Far { off: 0, seg: 0 }, rec);
        h.drain_dialog_writes(&mut m);
        assert_eq!(m.b(rec), 1);
        assert!(h.events.contains(&"msgbox(0xbeef, 0x1150:0x3ae3, 0x1150:0x3b4a, 0x10)".to_string()));
        assert_eq!(h.events.iter().filter(|e| e.starts_with("getopen")).count(), 2);
        assert_eq!(h.events.iter().filter(|e| e.starts_with("msgbox")).count(), 1);
        assert!(!h.events.iter().any(|e| e.starts_with("report")));
    }

    /// asm 08a9-08c3: strlen(dir) > 0 → the initial-dir far is planted.
    #[test]
    fn open_driver_initdir_when_dir_nonempty() {
        let mut h = Host::new();
        h.strlen_rv.push_back(3); // dir non-empty this time
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0);
        let mut m = FarMem::default();
        FUN_1118_0836(
            &mut h,
            &mut m,
            dg(DG_OPEN_TITLE),
            Far { off: 0, seg: 0 },
            Far {
                off: 0x8000,
                seg: 0x9000,
            },
        );
        h.drain_dialog_writes(&mut m);
        assert_eq!(m.w(dg(DG_OFN_INITDIR)), FRM_DIR_202);
        assert_eq!(m.w(dg(DG_OFN_INITDIR + 2)), SS_FRAME);
    }

    /// The +0x52c forwarder shape: the title source is the fixed
    /// ds:0x3ae1 (asserted in open_driver_fails_reports via the 0e35
    /// event) — here the +0x524 forwarder: the filter source comes from
    /// the DGROUP null far and 04b0 really runs (empty copy).
    #[test]
    fn bdd_forwards_dgroup_null_far_to_809() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // dir
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0);
        let mut m = FarMem::default();
        m.set_w(dg(DG_NULL_FAR_OFF), 0xffff); // byte-verified image bytes
        m.set_w(dg(DG_NULL_FAR_SEG), 0x0000);
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0bdd(&mut h, &mut m, rec);
        h.drain_dialog_writes(&mut m);
        // the blanking copy really stored the empty filter
        assert_eq!(m.b(ss(FRM_PATH_102)), 0);
        assert!(h.events.contains(&"getopen(0x1150:0x8d58)".to_string()));
    }

    // ---- 0985 / 09b8 (the save driver) ----

    /// asm 09f3-0a70 with ext "hhi" at 0x1000:0x4000 and strlen(C) = 9
    /// ("hhi Files"): ptr = (0x10000-0x105) + 9 = 0xff04 — the "*." +
    /// ext lands exactly there; the block gets flags 0x880e and the ext
    /// far at +0x38; the dialog success fills the record.
    #[test]
    fn save_driver_with_ext_builds_filter() {
        let mut h = Host::new();
        h.strlen_rv.push_back(9); // strlen(C) after the strcat
        h.strlen_rv.push_back(0); // strlen(B) (empty title) → no initdir
        h.dialog.push_back(Dialog::ok_only());
        let mut m = FarMem::default();
        m.set_w(dg(DG_OFN_FILEEXT), 0x50); // the dialog's ≤0xfc word
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0985(
            &mut h,
            &mut m,
            Far {
                off: 0x1541,
                seg: 0x1000,
            }, // the MAIN16 :15357 name far
            Far {
                off: 0x4000,
                seg: 0x1000,
            },
            rec,
        );
        h.drain_dialog_writes(&mut m);
        // the filter build push shapes (hand-computed pointers):
        assert!(h.events.contains(&"strcpy(0xfffe:0xfefa <- 0x1000:0x4000)".to_string()));
        assert!(h.events.contains(&"strcat(0xfffe:0xfefa <- 0x1150:0x3b66)".to_string()));
        assert!(h.events.contains(&"strcpy(0xfffe:0xff04 <- 0x1150:0x3b6d)".to_string()));
        assert!(h.events.contains(&"strcat(0xfffe:0xff04 <- 0x1000:0x4000)".to_string()));
        // the block: save flags, the ext far at +0x38, the filter far
        assert_eq!(m.d(dg(DG_OFN_FLAGS)), OFN_FLAGS_SAVE);
        assert_eq!(m.d(dg(DG_OFN_CUSTEXT)), 0x1000_4000);
        assert_eq!(m.w(dg(DG_OFN_FILTER)), FRM_FILT_106);
        assert_eq!(m.w(dg(DG_OFN_FILE)), FRM_SAVE_A_30A);
        assert_eq!(m.w(dg(DG_OFN_INITDIR)), 0);
        // the record fill through rec+7
        assert_eq!(m.b(rec), 1);
        assert!(h.events.contains(&"0ede(dst=0x9000:0x8007, src=0xfffe:0xfcf6)".to_string()));
        assert_eq!(h.events.iter().filter(|e| e.starts_with("getsave")).count(), 1);
        assert!(!h.events.iter().any(|e| e.starts_with("report")));
    }

    /// asm 09f8/0a7f-0a91: ext == {0,0} → no filter build calls; 04b0
    /// really blank-copies the DGROUP null far into ss:bp-0x106 (stores a
    /// single NUL); the +0x38 ext far stores 0.
    #[test]
    fn save_driver_ext_null_uses_empty_filter() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // strlen(B)
        h.dialog.push_back(Dialog::ok_only());
        let mut m = FarMem::default();
        m.set_w(dg(DG_NULL_FAR_OFF), 0xffff);
        m.set_w(dg(DG_NULL_FAR_SEG), 0x0000);
        m.set_w(dg(DG_OFN_FILEEXT), 0x10);
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0985(&mut h, &mut m, Far { off: 0x222, seg: 0x1000 }, Far::default(), rec);
        h.drain_dialog_writes(&mut m);
        assert!(!h.events.iter().any(|e| e.starts_with("strcpy") || e.starts_with("strcat")));
        assert_eq!(m.b(ss(FRM_FILT_106)), 0);
        assert_eq!(m.d(dg(DG_OFN_CUSTEXT)), 0);
        assert_eq!(m.b(rec), 1);
    }

    /// asm 0b24-0ba4 with the dialog-written word 0x102 > 0xfc and
    /// file[0xfa] != '.': the defext far zeroes, file[0xfb] gets the dot,
    /// the ext copies to file+0xfc, the "Save File As..." MessageBox
    /// fires, and the loop re-opens the dialog (the second script pass
    /// fails → the report path with a silent commdlg error).
    #[test]
    fn save_driver_too_long_fixup() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // strlen(B)
        h.dialog.push_back(Dialog::ok_only());
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0);
        let mut m = FarMem::default();
        // file[0xfa] = 'Q' (not a dot); the dialog's >0xfc word
        m.set_b(
            Far {
                off: FRM_SAVE_A_30A + 0xfa,
                seg: SS_FRAME,
            },
            b'Q',
        );
        m.set_w(dg(DG_OFN_FILEEXT), 0x102);
        let rec = Far {
            off: 0x8000,
            seg: 0x9000,
        };
        FUN_1118_0985(&mut h, &mut m, Far { off: 0, seg: 0 }, Far::default(), rec);
        h.drain_dialog_writes(&mut m);
        // the fixup writes
        assert_eq!(m.d(dg(DG_OFN_DEFEXT)), 0);
        assert_eq!(
            m.b(Far {
                off: FRM_SAVE_A_30A + 0xfb,
                seg: SS_FRAME
            }),
            b'.'
        );
        assert!(h.events.contains(&"strcpy(0xfffe:0xfdf2 <- 0x0:0x0)".to_string())); // A+0xfc
        assert!(h.events.contains(&"msgbox(0xbeef, 0x1150:0x3b70, 0x1150:0x3bb5, 0x10)".to_string()));
        assert_eq!(h.events.iter().filter(|e| e.starts_with("getsave")).count(), 2);
        assert_eq!(m.b(rec), 0); // the second dialog failed → no fill
    }

    /// The dot-present variant: file[0xfa] == '.' → no dot write and the
    /// ext lands at file+0xfb directly (si stays 0xfb).
    #[test]
    fn save_driver_fixup_dot_present() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0);
        h.dialog.push_back(Dialog::ok_only());
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0);
        let mut m = FarMem::default();
        m.set_b(
            Far {
                off: FRM_SAVE_A_30A + 0xfa,
                seg: SS_FRAME,
            },
            b'.',
        );
        m.set_w(dg(DG_OFN_FILEEXT), 0x102);
        FUN_1118_0985(&mut h, &mut m, Far { off: 0, seg: 0 }, Far::default(), Far {
            off: 0x8000,
            seg: 0x9000,
        });
        h.drain_dialog_writes(&mut m);
        assert!(h.events.contains(&"strcpy(0xfffe:0xfdf1 <- 0x0:0x0)".to_string())); // A+0xfb
        assert_eq!(
            m.b(Far {
                off: FRM_SAVE_A_30A + 0xfb,
                seg: SS_FRAME
            }),
            0 // the fixup never wrote the dot
        );
        assert!(h.events.iter().filter(|e| e.starts_with("msgbox")).count() == 1);
    }

    /// asm 0bc1-0bd2: the dialog fails with rec[0]==0 → the report runs
    /// with the cs:0x3bc5 label.
    #[test]
    fn save_driver_fail_reports() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // strlen(B)
        h.dialog.push_back(Dialog::fail());
        h.ext_err.push_back(0x3002);
        let mut m = FarMem::default();
        FUN_1118_0985(&mut h, &mut m, Far { off: 0, seg: 0 }, Far::default(), Far {
            off: 0x8000,
            seg: 0x9000,
        });
        h.drain_dialog_writes(&mut m);
        assert!(h.events.contains(&"exterr(0x3002)".to_string()));
        assert!(h.events.contains(&"wsprintf(0xfffe:0xff8e, 0x1150:0x3ac1, 0x3002, 0x1150:0x3a51)".to_string()));
        assert!(h.events.contains(&"report(0, 0x1023:0x3bc5, 0xfffe:0xff8e)".to_string()));
    }

    /// The +0x528 forwarder: 0c07(f1, f2) saves with the NULL ext far (the
    /// o32 `push 0` at 0c1e) — the custext cell stores 0 and the filter
    /// goes down the empty-copy branch.
    #[test]
    fn c07_saves_with_null_ext() {
        let mut h = Host::new();
        h.strlen_rv.push_back(0); // strlen(B)
        h.dialog.push_back(Dialog::ok_only());
        let mut m = FarMem::default();
        m.set_w(dg(DG_NULL_FAR_OFF), 0xffff);
        m.set_w(dg(DG_NULL_FAR_SEG), 0x0000);
        m.set_w(dg(DG_OFN_FILEEXT), 0x10);
        FUN_1118_0c07(
            &mut h,
            &mut m,
            Far {
                off: 0x222,
                seg: 0x1000,
            },
            Far {
                off: 0x8000,
                seg: 0x9000,
            },
        );
        h.drain_dialog_writes(&mut m);
        assert_eq!(m.d(dg(DG_OFN_CUSTEXT)), 0);
        assert_eq!(m.w(dg(DG_OFN_FILE)), FRM_SAVE_A_30A);
        assert!(h.events.contains(&"0e35(src=0x1000:0x222, dst=0xfffe:0xfcf6)".to_string()));
        assert_eq!(m.b(Far {
            off: 0x8000,
            seg: 0x9000
        }), 1);
    }

    // ---- 009e (the path-builder body) ----

    const REC: Far = Far {
        off: 0x1111,
        seg: 0x3000,
    };
    const BFAR: Far = Far {
        off: 0x6000,
        seg: 0x5000,
    };

    /// asm 00a8-00d5: probe 0, then the 18-byte right-to-left push into
    /// FUN_1118_0000 — a/d = the two dword-0 pushes, w = *(u16*)rec,
    /// c = rec+6 (0x1111+6 = 0x1117), b = buf (pushed first) — then
    /// `add sp,0x12`.
    #[test]
    fn path_builder_forwards_the_exact_0000_shape() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        m.set_w(REC, 0x4242);
        FUN_1118_009e(&mut h, &mut m, REC, ss(FRM_PATH_104));
        assert_eq!(
            h.events,
            vec![
                "stkchk(0x0)".to_string(),
                "0000(a=0x0:0x0, w=0x4242, c=0x3000:0x1117, d=0x0:0x0, b=0xfffe:0xfefc)"
                    .to_string(),
            ]
        );
    }

    /// asm 00c2-00c6 reads the record word at call time: *rec = 0 →
    /// w = 0 (the byte-verified empty-record arm of the resolver).
    #[test]
    fn path_builder_w_reads_the_current_record_word() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        m.set_w(REC, 0);
        FUN_1118_009e(&mut h, &mut m, REC, ss(FRM_PATH_104));
        assert_eq!(
            h.events[1],
            "0000(a=0x0:0x0, w=0x0, c=0x3000:0x1117, d=0x0:0x0, b=0xfffe:0xfefc)".to_string()
        );
    }

    // ---- 00d6 (the OpenFile 0x4000 probe) ----

    /// asm 00e0-0157 with OpenFile = 5: seed *rec = {w0=0x1234,
    /// d+2=0x56789abc}, the 0d2e counted copy (dst = rec+6 = 0x1117),
    /// the 009e build (w = *rec = 0x1234 AFTER the seed), OpenFile(path
    /// ss:bp-0x104, ofs ss:bp-0x18c, 0x4000) → 0; the handle lands in
    /// the [bp-4] slot (asm 013c).
    #[test]
    fn openfile_probe_happy_path() {
        let mut h = Host::new();
        h.openfile_rv.push_back(5);
        let mut m = FarMem::default();
        let r = FUN_1118_00d6(&mut h, &mut m, 0x1234, 0x5678_9abc, BFAR, REC);
        assert_eq!(r, 0);
        assert_eq!(m.w(REC), 0x1234);
        assert_eq!(m.d(at(REC, 2)), 0x5678_9abc);
        assert_eq!(m.w(ss(FRM_HFILE_4)), 5);
        assert_eq!(
            h.events,
            vec![
                "stkchk(0x18a)".to_string(),
                "0d2e(dst=0x3000:0x1117, src=0x5000:0x6000)".to_string(),
                "stkchk(0x0)".to_string(),
                "0000(a=0x0:0x0, w=0x1234, c=0x3000:0x1117, d=0x0:0x0, b=0xfffe:0xfefc)"
                    .to_string(),
                "openfile(0xfffe:0xfefc, ofs=0xfffe:0xfe74, style=0x4000)".to_string(),
            ]
        );
    }

    /// asm 013f-014e: HFILE_ERROR (−1) → 0xffd5 (−43).
    #[test]
    fn openfile_probe_failure_maps_to_ffd5() {
        let mut h = Host::new();
        h.openfile_rv.push_back(0xffff);
        let mut m = FarMem::default();
        let r = FUN_1118_00d6(&mut h, &mut m, 0x1234, 0, BFAR, REC);
        assert_eq!(r, 0xffd5);
        assert_eq!(m.w(ss(FRM_HFILE_4)), 0xffff);
    }

    /// asm 011b-0125: the rec far goes into 009e as param1 (off first),
    /// the path buffer as param2 — verified through the resolver's b/c.
    #[test]
    fn openfile_probe_feeds_the_builder_the_seeded_record() {
        let mut h = Host::new();
        h.openfile_rv.push_back(0);
        let mut m = FarMem::default();
        m.set_w(REC, 0x00ff);
        let _ = FUN_1118_00d6(&mut h, &mut m, 0x00ff, 0, BFAR, REC);
        assert!(h.events[3].contains("w=0xff, c=0x3000:0x1117"));
    }

    // ---- 0c32 (the four-word rect set) ----

    /// asm 0c43-0c69 store map: +2=w_a, +6=w_c, +0=w_b, +4=w_d (the
    /// pre-seeded words prove all four cells are overwritten).
    #[test]
    fn rect_set_store_map() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        m.set_w(r, 0x0101);
        m.set_w(at(r, 2), 0x0202);
        m.set_w(at(r, 4), 0x0303);
        m.set_w(at(r, 6), 0x0404);
        FUN_1118_0c32(&mut h, &mut m, r, 0x0a0a, 0x0b0b, 0x0c0c, 0x0d0d);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
        assert_eq!(m.w(r), 0x0b0b);
        assert_eq!(m.w(at(r, 2)), 0x0a0a);
        assert_eq!(m.w(at(r, 4)), 0x0d0d);
        assert_eq!(m.w(at(r, 6)), 0x0c0c);
    }

    /// The seg-10c0 init call shape: four literal zeros → a zero rect.
    #[test]
    fn rect_set_zero_init() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        m.set_w(r, 0xffff);
        m.set_w(at(r, 2), 0xffff);
        m.set_w(at(r, 4), 0xffff);
        m.set_w(at(r, 6), 0xffff);
        FUN_1118_0c32(&mut h, &mut m, r, 0, 0, 0, 0);
        assert_eq!(m.d(r), 0);
        assert_eq!(m.d(at(r, 4)), 0);
    }

    // ---- 0c6e (the rect equality probe) ----

    /// Plant {left,top,right,bottom} = (10,20,30,40) at both; equal → 1.
    /// Then a +2-only / +6-only / +0-only / +4-only mismatch → 0 each
    /// (the asm compare order 0c7f-0cbb short-circuits, but the result
    /// is order-independent).
    #[test]
    fn rect_equal_all_four_words() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 10u16),
            (at(a, 2), 20),
            (at(a, 4), 30),
            (at(a, 6), 40),
            (b, 10),
            (at(b, 2), 20),
            (at(b, 4), 30),
            (at(b, 6), 40),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 1);
        m.set_w(at(b, 2), 21);
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 0);
        m.set_w(at(b, 2), 20);
        m.set_w(at(b, 6), 41);
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 0);
        m.set_w(at(b, 6), 40);
        m.set_w(b, 11);
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 0);
        m.set_w(b, 10);
        m.set_w(at(b, 4), 31);
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 0);
    }

    /// Bit patterns compare equal as raw words: 0x8000 == 0x8000 → 1
    /// (the asm uses `cmp`/`jne`, no signedness on equality).
    #[test]
    fn rect_equal_is_raw_word_compare() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        m.set_w(at(a, 2), 0x8000);
        m.set_w(at(b, 2), 0x8000);
        assert_eq!(FUN_1118_0c6e(&mut h, &mut m, a, b), 1);
    }

    // ---- 0cc8 (the rect inset) ----

    /// asm 0cd9-0cf9: rect {10,20,100,200}, da=3 (the +2/+6 pair), db=2
    /// (the +0/+4 pair) → {12,23,98,197}. Negative deltas wrap: da=−3,
    /// db=−2 → {8,17,102,203} (the asm adds/subs wrap at 16 bits).
    #[test]
    fn rect_inset_positive_and_negative() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        for (p, v) in [
            (r, 10u16),
            (at(r, 2), 20),
            (at(r, 4), 100),
            (at(r, 6), 200),
        ] {
            m.set_w(p, v);
        }
        FUN_1118_0cc8(&mut h, &mut m, r, 3, 2);
        assert_eq!(m.w(r), 12);
        assert_eq!(m.w(at(r, 2)), 23);
        assert_eq!(m.w(at(r, 4)), 98);
        assert_eq!(m.w(at(r, 6)), 197);
        FUN_1118_0cc8(&mut h, &mut m, r, 0xfffd, 0xfffe);
        assert_eq!(m.w(r), 10);
        assert_eq!(m.w(at(r, 2)), 20);
        assert_eq!(m.w(at(r, 4)), 100);
        assert_eq!(m.w(at(r, 6)), 200);
    }

    // ---- 0cfe (the rect offset) ----

    /// asm 0d0f-0d2f: all four edges move — dx on the +2/+6 pair, dy on
    /// the +0/+4 pair: {10,20,100,200}, dx=5, dy=3 → {13,25,103,205}.
    #[test]
    fn rect_offset_moves_every_edge() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        for (p, v) in [
            (r, 10u16),
            (at(r, 2), 20),
            (at(r, 4), 100),
            (at(r, 6), 200),
        ] {
            m.set_w(p, v);
        }
        FUN_1118_0cfe(&mut h, &mut m, r, 5, 3);
        assert_eq!(m.w(r), 13);
        assert_eq!(m.w(at(r, 2)), 25);
        assert_eq!(m.w(at(r, 4)), 103);
        assert_eq!(m.w(at(r, 6)), 205);
    }

    // ---- 0d34 (the rect union) ----

    /// asm 0d45-0ddb: a={10,20,100,200}, b={5,25,90,300} →
    /// out={5,20,100,300} (per-edge min/max).
    #[test]
    fn rect_union_bounding_box() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 10u16),
            (at(a, 2), 20),
            (at(a, 4), 100),
            (at(a, 6), 200),
            (b, 5),
            (at(b, 2), 25),
            (at(b, 4), 90),
            (at(b, 6), 300),
        ] {
            m.set_w(p, v);
        }
        FUN_1118_0d34(&mut h, &mut m, a, b, out);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
        assert_eq!(m.w(out), 5);
        assert_eq!(m.w(at(out, 2)), 20);
        assert_eq!(m.w(at(out, 4)), 100);
        assert_eq!(m.w(at(out, 6)), 300);
    }

    /// The compares are SIGNED (jge/jle): left −16 (0xfff0) vs 5 →
    /// min = 0xfff0; an unsigned min would pick 5.
    #[test]
    fn rect_union_compares_are_signed() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        m.set_w(a, 0xfff0); // −16
        m.set_w(b, 5);
        FUN_1118_0d34(&mut h, &mut m, a, b, out);
        assert_eq!(m.w(out), 0xfff0);
    }

    // ---- 0de0 (the rect intersect) ----

    /// asm 0df2-0ea6: a={0,0,100,100}, b={50,60,200,80} →
    /// out={50,60,100,80} (per-edge max/min), non-empty (bottom 80 >
    /// top 60, right 100 > left 50) → al = 1.
    #[test]
    fn rect_intersect_nonempty() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 0u16),
            (at(a, 2), 0),
            (at(a, 4), 100),
            (at(a, 6), 100),
            (b, 50),
            (at(b, 2), 60),
            (at(b, 4), 200),
            (at(b, 6), 80),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0de0(&mut h, &mut m, a, b, out), 1);
        assert_eq!(m.w(out), 50);
        assert_eq!(m.w(at(out, 2)), 60);
        assert_eq!(m.w(at(out, 4)), 100);
        assert_eq!(m.w(at(out, 6)), 80);
    }

    /// Disjoint rects: the intersect collapses {20,20,10,10} → right <=
    /// left → the empty path zeroes ALL FOUR words (asm 0ea8-0ec6) and
    /// al = 0.
    #[test]
    fn rect_intersect_empty_zeroes_out() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 0u16),
            (at(a, 2), 0),
            (at(a, 4), 10),
            (at(a, 6), 10),
            (b, 20),
            (at(b, 2), 20),
            (at(b, 4), 30),
            (at(b, 6), 30),
            (out, 0x5a5a),
            (at(out, 2), 0x5a5a),
            (at(out, 4), 0x5a5a),
            (at(out, 6), 0x5a5a),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0de0(&mut h, &mut m, a, b, out), 0);
        assert_eq!(m.d(out), 0);
        assert_eq!(m.d(at(out, 4)), 0);
    }

    /// Edge-touching rects are EMPTY: {0,0,10,10} ∩ {10,0,20,10} →
    /// out.left = 10, out.right = 10 → `out.right > out.left` is false
    /// (the asm jg at 0ea6 is strict) → zeroed, al = 0.
    #[test]
    fn rect_intersect_edge_touch_is_empty() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 0u16),
            (at(a, 2), 0),
            (at(a, 4), 10),
            (at(a, 6), 10),
            (b, 10),
            (at(b, 2), 0),
            (at(b, 4), 20),
            (at(b, 6), 10),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0de0(&mut h, &mut m, a, b, out), 0);
        assert_eq!(m.d(out), 0);
        assert_eq!(m.d(at(out, 4)), 0);
    }

    /// The intersect compares are SIGNED: left 0x8000 (−32768) vs
    /// right 0x7fff (32767) keeps the rect non-empty → al = 1 (an
    /// unsigned compare would call it empty).
    #[test]
    fn rect_intersect_compares_are_signed() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let a = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let out = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        for (p, v) in [
            (a, 0x8000u16),
            (at(a, 2), 0),
            (at(a, 4), 0x7fff),
            (at(a, 6), 10),
            (b, 0x8000),
            (at(b, 2), 0),
            (at(b, 4), 0x7fff),
            (at(b, 6), 10),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0de0(&mut h, &mut m, a, b, out), 1);
    }

    // ---- 0ed5 (the empty-rect probe) ----

    /// asm 0ee6-0f03: {10,20,5,30} — bottom 30 > top 20 passes, right 5
    /// <= left 10 fails → 1 (empty). {0,0,10,10} → 0 (non-empty).
    #[test]
    fn empty_probe_both_edges() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        for (p, v) in [
            (r, 10u16),
            (at(r, 2), 20),
            (at(r, 4), 5),
            (at(r, 6), 30),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0ed5(&mut h, &mut m, r), 1);
        for (p, v) in [
            (r, 0u16),
            (at(r, 2), 0),
            (at(r, 4), 10),
            (at(r, 6), 10),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0ed5(&mut h, &mut m, r), 0);
    }

    /// The vertical arm fires alone: top 10, bottom 5 → 1 (the jle at
    /// 0ef4 short-circuits before the right/left test).
    #[test]
    fn empty_probe_vertical_arm_alone() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        for (p, v) in [
            (r, 0u16),
            (at(r, 2), 10),
            (at(r, 4), 10),
            (at(r, 6), 5),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0ed5(&mut h, &mut m, r), 1);
    }

    /// SIGNED again: left 0x8000 (−32768), right 0x7fff (32767) →
    /// non-empty → 0; the unsigned reading of the same words would
    /// return 1.
    #[test]
    fn empty_probe_compares_are_signed() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        for (p, v) in [
            (r, 0x8000u16),
            (at(r, 2), 0),
            (at(r, 4), 0x7fff),
            (at(r, 6), 10),
        ] {
            m.set_w(p, v);
        }
        assert_eq!(FUN_1118_0ed5(&mut h, &mut m, r), 0);
    }

    // ---- 0f10 (the point-in-rect probe) ----

    fn plant_rect(m: &mut FarMem, r: Far, l: u16, t: u16, rt: u16, b: u16) {
        m.set_w(r, l);
        m.set_w(at(r, 2), t);
        m.set_w(at(r, 4), rt);
        m.set_w(at(r, 6), b);
    }

    /// asm 0f21-0f53 with rect (10,20,110,60): every interior and
    /// boundary point → 1.
    #[test]
    fn point_hit_interior_and_edges() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        for (x, y) in [(50u16, 40u16), (10, 20), (110, 20), (10, 60), (110, 60), (50, 20), (50, 60), (10, 40), (110, 40)] {
            assert_eq!(FUN_1118_0f10(&mut h, &mut m, x, y, r), 1, "hit ({x},{y})");
        }
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string(); 9]);
    }

    /// Each edge rejects one step out, per arm: top (0f28 jg), bottom
    /// (0f34 jl), left (0f3f jg), right (0f4b jl).
    #[test]
    fn point_miss_each_arm() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 50, 19, r), 0); // y < top
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 50, 61, r), 0); // y > bottom
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 9, 40, r), 0); // x < left
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 111, 40, r), 0); // x > right
    }

    /// SIGNED: rect (−10,−20,10,20) wraps to 0xfff6/0xffec/0x000a/
    /// 0x0014; the origin hits (1) and −32768 misses (0) — an unsigned
    /// compare would flip both.
    #[test]
    fn point_hit_compares_are_signed() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 0xfff6, 0xffec, 0x000a, 0x0014);
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 0, 0, r), 1);
        assert_eq!(FUN_1118_0f10(&mut h, &mut m, 0x8000, 0, r), 0);
    }

    // ---- 0f5b (the clamp-into-rect) ----

    /// asm 0f6c-0fc8 with the point already inside: no clamp; the
    /// return packs dx = 0|50 = 50, ax = 40 → 0x0032_0028.
    #[test]
    fn clamp_inside_untouched() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 50, 40), 0x0032_0028);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
    }

    /// Both coords clamp up to the left/top edges: (5,2) → (10,20) →
    /// 0x000a_0014. The y arm (0f6f-0f7f) runs before the x arm
    /// (0f9f-0faa) — same result here either way.
    #[test]
    fn clamp_up_to_top_left() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 5, 2), 0x000a_0014);
    }

    /// Both coords clamp down to right−1/bottom−1 (the dec law at
    /// 0f95/0fc0): (200,100) → (109,59) → 0x006d_003b; the exact bottom
    /// edge y=60 already decs (60 <= 60) → (50,59) → 0x0032_003b, while
    /// the exact top y=20 stays (20 > 20 is false) → 0x0032_0014.
    #[test]
    fn clamp_down_minus_one_and_edges() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 200, 100), 0x006d_003b);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 50, 60), 0x0032_003b);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 50, 20), 0x0032_0014);
    }

    /// SIGNED + the cdq pollution: negative rect, point (−11,−21)
    /// clamps to (−10,−20) = (0xfff6, 0xffec); cdq(0xffec) = 0xffff and
    /// `or 0xfff6` keeps 0xffff → the dword 0xffff_ffec.
    #[test]
    fn clamp_signed_and_cdq_high_word() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 0xfff6, 0xffec, 0x000a, 0x0014);
        assert_eq!(FUN_1118_0f5b(&mut h, &mut m, r, 0xfff5, 0xffeb), 0xffff_ffec);
    }

    // ---- 0fcf / 0ff7 (the packed-delta rect shifts) ----

    /// asm 0fe0-0ff0: delta {lo=5 → x, hi=7 → y} on (10,20,110,60) →
    /// (15,27,110,60) — the ORIGIN moves, +4/+6 stay (the asm has no
    /// +4/+6 stores); the negative twin 1008-1018 → (5,13,110,60).
    #[test]
    fn rect_shift_by_packed_delta() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 10, 20, 110, 60);
        FUN_1118_0fcf(&mut h, &mut m, r, 0x0007_0005);
        assert_eq!(m.w(r), 15);
        assert_eq!(m.w(at(r, 2)), 27);
        assert_eq!(m.w(at(r, 4)), 110);
        assert_eq!(m.w(at(r, 6)), 60);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
        plant_rect(&mut m, r, 10, 20, 110, 60);
        FUN_1118_0ff7(&mut h, &mut m, r, 0x0007_0005);
        assert_eq!(m.w(r), 5);
        assert_eq!(m.w(at(r, 2)), 13);
        assert_eq!(m.w(at(r, 4)), 110);
        assert_eq!(m.w(at(r, 6)), 60);
    }

    /// Wrapping 16-bit: 0fcf with lo = 0xffff (−1) on x = 0 → 0xffff;
    /// 0ff7 with hi = 0x8000 on y = 0x0005 → 0x8005 (the asm add/sub
    /// carry is discarded).
    #[test]
    fn rect_shift_wraps() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let r = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        plant_rect(&mut m, r, 0, 5, 0, 5);
        FUN_1118_0fcf(&mut h, &mut m, r, 0x0000_ffff);
        assert_eq!(m.w(r), 0xffff);
        plant_rect(&mut m, r, 0, 5, 0, 5);
        FUN_1118_0ff7(&mut h, &mut m, r, 0x8000_0000);
        assert_eq!(m.w(at(r, 2)), 0x8005);
    }

    // ---- 1082 (the corner lerp) ----

    /// asm 0x1093-0x10f2: dst +2 and +0 lerp from a to b (the corner
    /// pair), +4/+6 keep their planted sentinels. dst=(0,0), a=(0,0)->
    /// (10,10), b=(20,20)->(40,40): 101f(0, 0, 10, 20, 40) = 20 for
    /// both lanes → dst (20,20,0xbeef,0xbeef).
    #[test]
    fn corner_lerp_writes_only_plus0_plus2() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let dst = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let a = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        plant_rect(&mut m, dst, 0, 0, 0xbeef, 0xbeef);
        plant_rect(&mut m, a, 0, 0, 10, 10);
        plant_rect(&mut m, b, 20, 20, 40, 40);
        FUN_1118_1082(&mut h, &mut m, dst, a, b);
        assert_eq!(h.events, vec!["stkchk(0x0)".to_string()]);
        assert_eq!(m.w(dst), 20);
        assert_eq!(m.w(at(dst, 2)), 20);
        assert_eq!(m.w(at(dst, 4)), 0xbeef);
        assert_eq!(m.w(at(dst, 6)), 0xbeef);
    }

    /// Hand-computed mid-lerp: dst=(5,7), a=(0,2)->(10,12), b=(20,22)->
    /// (40,42). Lane +0: num = (5−0)·(20−40) = −100, den = (0−10) =
    /// −10, q = 10, +20 → 30. Lane +2: num = (7−2)·(22−42) = −100, den
    /// = (2−12) = −10, q = 10, +22 → 32.
    #[test]
    fn corner_lerp_midpoint_hand_computed() {
        let mut h = Host::new();
        let mut m = FarMem::default();
        let dst = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let a = Far {
            off: 0x2100,
            seg: 0x3000,
        };
        let b = Far {
            off: 0x2200,
            seg: 0x3000,
        };
        plant_rect(&mut m, dst, 5, 7, 0, 0);
        plant_rect(&mut m, a, 0, 2, 10, 12);
        plant_rect(&mut m, b, 20, 22, 40, 42);
        FUN_1118_1082(&mut h, &mut m, dst, a, b);
        assert_eq!(m.w(dst), 30);
        assert_eq!(m.w(at(dst, 2)), 32);
    }
}
