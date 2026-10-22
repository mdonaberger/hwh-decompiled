/*
 * SCN0035.CPP — HH16.EXE seg 8 (gid 0x1038), the scene-manager stem TU —
 * owner of DGROUP block 2 (the blk2 16-B zero array)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  Atlas of record: work-queue.md rows 111-113 pin gid 0x1038 =
 * scene/scene_manager.cpp for ALL THREE products (HH16/UNLOCK/MAIN16,
 * 8151/8151/9192 B).  Stem open: no HH16 ord-8 fn roll exists (work-queue
 * P2, prose-only) — this TU carries its DGROUP data span; the code side
 * stays census-commented (no bodies authored).
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, slice
 *   [0x11EA,0x11FA) = 00 x16, md5 4ae71336 (matches dgd-author §4).
 *   NOTE: the blocks-2..8 data lives ONLY in the HH16.EXE DGROUP — every
 *   anchor (Main Activity / WINR / Min Memory / Name+Error+prefs msg /
 *   AppEventMessage / Quitting) has ZERO hits in MAIN16.DLL seg 57
 *   (slen 20,886).  The EXE-side DGROUP is the byte source of record.
 * INIT/BSS LAW: 0x11EA < 0x4EB6 (HH16 ord-1 BeginBSS immediate, dgd-author
 *   §2 tool proof) -> _DATA -> explicit {0} initializer REQUIRED (the
 *   dgDdeZero {0} -> _DATA precedent, boot-1/2 MAPs).  The HH16.43 file
 *   image is 36,562 B INCLUDING the BSS as in-file zeros ([0x4EB6,0x8ED2)
 *   verified all-zero), so the file length is not the init boundary; the
 *   BeginBSS immediate is.  No fixup records in [0x11EA,0x11FA) -> pure
 *   zero-init data, no pointer content.
 * U TWIN: 22 B zero run [0x0AD8,0x0AEE) (U +6), md5 db46e816 — the U
 *   render splits (char[22]) at cutover; H shape is the contract here.
 * CONSUMERS (byte-grounded this session; operand-offset convention, the
 *   dgd-author's): the word 0x11EA appears at code 0x0048 / 0x0079 /
 *   0x009c (`1e 68 ea 11` push ds/push imm x3) and 0x00bd (`be ea 11` mov
 *   si,imm) — 4/4 sites, no others (disp search `ea11`: 4 hits).  U twin:
 *   same 4 code offsets, imm 0x0AD8.  Walk-fn containment (H1 census,
 *   census_hh.py): 0x0048 in fn [0x0035,0x0066) 49 B; 0x0079+0x009c in fn
 *   [0x0066,0x00a9) 67 B; 0x00bd in fn [0x00a9,0x00cf) 38 B.  The decomp
 *   groups all four sites under FUN_1038_0035; the walk splits the band
 *   into three H1-prologue fns — the decomp grouping is retained as a
 *   citation, the walk spans as measurement.
 * ORD-8 CENSUS SHAPE (this session, census_hh.py): 69 H1 fns, 7,010 B
 *   spanned of 8,151 seg B (1,141 B OPEN: inter-fn tables/thunks), 235
 *   fixups; U twin: 69 fns with IDENTICAL starts and span total
 *   (masked-unequal from 0x0048 — 44 B — the blk2 immediates themselves).
 *   HH16 EXE entry-form law (new this session): every fn opens
 *   `8c d0 90 45 55 8b ec 1e 8e d8` (mov ax,es; nop; inc bp; push bp;
 *   mov bp,sp; push ds; mov ds,ax) and ends `5d 4d cb` / `ca ww ww` —
 *   the MAIN16 DLL b8/`55 45 8b ec` classes do NOT occur here (0 hits).
 *
 * BYTE ACCOUNTING: declared 16 B = block target 16 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

static char scnBlk2Zero[16] = {0};   /* DGROUP 0x11EA..0x11FA; U twin 22 B @0x0AD8 */
