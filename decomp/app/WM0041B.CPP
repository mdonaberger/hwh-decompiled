/*
 * WM0041B.CPP — HH16.EXE seg 35 (gid 0x1110), the WinMain segment,
 * fn 041b's TU — owner of DGROUP block 6 (the memory-error format)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  Stem open: the FUN_1110_041b render is a later link's work —
 * data span landed, code stays census-commented.  Seg 35 splits into
 * THREE owner TUs by fn band (dgd-author §5): 041b's (this file),
 * 05be/05ae's (WM005BE.CPP), 1479/187d's (WM01479.CPP).
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, slice
 *   [0x34F5,0x3500) = "Min Memory\0" 11 B, md5 22daa46c (matches
 *   dgd-author §4).  Flanked by "...ane display driver.\0" (ends 0x34F5)
 *   and " can only run with \0" (0x3500).  Blocks-2..8 live ONLY in the
 *   EXE DGROUP (see SCN0035.CPP header law).
 * INIT/BSS LAW: 0x34F5 < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA -> string
 *   initializer.  No fixup records in [0x34F5,0x3500).
 * U TWIN: "%ld\0" 4 B @0x2DDD, md5 5ddaf9a6 — the TRUE twin fn (same
 *   decomp name FUN_1110_041b, same code offset class): H prints the
 *   literal, U formats a number.  Render splits per product; H shape is
 *   the contract here.
 * CONSUMER (byte-grounded this session): `1e 68 f5 34` push ds/0x34F5 at
 *   code 0x0440 (operand @0x0442) — UNIQUE in seg 35, inside walk-fn
 *   [0x041b,0x04a7) 140 B; entry prologue-verified
 *   `8c d0 90 45 55 8b ec 1e 8e d8` @0x041b (FUN_1110_041b).
 * ORD-35 CENSUS SHAPE (this session, census_hh.py): 53 H1 fns, 4,404 B
 *   spanned of 7,290 (2,886 B OPEN: the [0x05f6,0x0774) bp-framed region
 *   with WM005BE's consumer sites, the [0x0c3e,0x139c) 1,934-B table
 *   band, [0x18e5,0x1938) etc.), 250 fixups.  Artifacts resolved
 *   host-side: [0x013f,0x017f) and [0x05be,0x05f6) end `ca 1c 00` /
 *   `ca 0a 00` (real retf-imm16 terminators, not operand cb); two true
 *   §0 artifacts resolved by linear decode: [0x0c19,0x0c3e -> 0x0c63)
 *   and [0x1bc3,0x1be3 -> 0x1c0d).  U twin: 53 fns, starts differ
 *   (re-laid-out; 4,571 B masked-diverge from 0x0014).
 *
 * BYTE ACCOUNTING: declared 11 B = block target 11 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

static char wmMinMemory[] = "Min Memory";  /* DGROUP 0x34F5..0x3500; U "%ld" @0x2DDD */
