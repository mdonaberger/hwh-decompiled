/*
 * WM01479.CPP — HH16.EXE seg 35 (gid 0x1110), the WinMain segment,
 * the 1479/187d band's TU — owner of DGROUP block 8 (the four-dword
 * Theatrix DDE vector cluster)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  The FUN_1110_1479 / FUN_1110_187d renders are a later link's
 * work — data span landed, code stays census-commented.
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, slice
 *   [0x377E,0x378E) = 00 x16 = FOUR dwords, md5 4ae71336 (matches
 *   dgd-author §4).  Flanked by "oryManager\0Quitting\0" (ends 0x377D)
 *   and "stopMask not imple..." @0x378E (the 2030/2031 shared-run
 *   anchors; FUN_1110_07ed pushes 0x3775, FUN_1110_1607 pushes 0x378E).
 *   Blocks-2..8 live ONLY in the EXE DGROUP (see SCN0035.CPP law).
 * INIT/BSS LAW: 0x377E < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA ->
 *   explicit {0,0,0,0}.  No fixup records in [0x377E,0x378E) -> pure
 *   zero-init data, no static pointer content; the call-far through
 *   0x377E is RUNTIME-filled (a far vector, see consumer below).
 * U TWIN: 1 lead byte + the four dwords, 17 B [0x2F8F,0x2FA0), md5
 *   f3c8bdb6 — dwords @0x2F90/0x2F94/0x2F98/0x2F9C.  The U render
 *   carries the lead byte; H does not.  H shape is the contract here.
 * CONSUMERS (byte-grounded this session, disp-word search in seg 35):
 *   0x377E: operand @0x148d, @0x1499 (walk-fn [0x1479,0x14a8) 47 B,
 *     FUN_1110_1479, prologue-verified @0x1479) and @0x14ea, @0x14f6
 *     (walk-fn [0x14a8,0x151a) 114 B — the band's second walk-fn),
 *     including `ff 1e 7e 37` call-far [0x377E] @0x14f4 — UNIQUE (1 hit).
 *   0x3786: @0x1896, @0x18a2;  0x3782: @0x18c7, @0x18dc;  0x378A:
 *     @0x18b0, @0x18b4, @0x18d5 — ALL inside walk-fn [0x187d,0x18e5)
 *     104 B (FUN_1110_187d, prologue-verified @0x187d; the dgd-author's
 *     "@187d 0x1896..0x18dc" band confirmed exactly).
 *   66-form dword ops throughout (the four cells are dword-touched).
 * ORD-35 CENSUS SHAPE: see WM0041B.CPP header (53 H1 fns / 4,404 B /
 *   2,886 B OPEN / 250 fixups / artifacts resolved).
 *
 * BYTE ACCOUNTING: declared 16 B = block target 16 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

static unsigned long wmDdeVectors[4] = {0, 0, 0, 0};
                                       /* DGROUP 0x377E..0x378E; U 17 B @0x2F8F */
