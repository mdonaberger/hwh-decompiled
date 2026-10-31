/*
 * WN00BCC.CPP — HH16.EXE seg 33 (gid 0x1100), fns 0bcc/0d1c — owner of
 * DGROUP block 5 (the WINR record cluster)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  Atlas candidates: sprite_renderer / scene_manager /
 * actor_manager (unresolved).  Stem open: no HH16 ord-33 fn roll exists —
 * data span landed, code stays census-commented.
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400:
 *     "WINR\0"           [0x32FC,0x3301)  5 B  md5 4bcbbba7
 *     record [9]="WINR"  [0x3301,0x330A)  9 B  md5 954d27be
 *     (= "WINR\0" + 4 zero bytes; one char[9]="WINR" initializer renders
 *      the record exactly — C pads the literal to the bound with zeros).
 *     Flanked by "Log Movie Playback\0" (ends 0x32FC) and
 *     "blt db window class\0" (0x330B).  Both md5s match dgd-author §4.
 *   Blocks-2..8 live ONLY in the EXE DGROUP (see SCN0035.CPP header law).
 * INIT/BSS LAW: 0x32FC < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA ->
 *   explicit initializers.  No fixup records in [0x32FC,0x330A).
 * U TWIN: "WINR\0" [0x2BE8,0x2BED) md5 4bcbbba7 + 5 pure zero bytes
 *   [0x2BED,0x2BF2) md5 ca9c491a (U -4: the record carries no second
 *   WINR) — U render: char[5] record.  H shape is the contract here.
 * CONSUMERS (byte-grounded this session):
 *   `1e 68 fc 32` push ds/0x32FC at code 0x0c73 (operand @0x0c75) —
 *     UNIQUE in seg 33, inside walk-fn [0x0c50,0x0d12) 194 B (NOT inside
 *     the 0bcc walk-fn [0x0bcc,0x0c27) — the decomp's FUN_1100_0bcc
 *     grouping spans walk-fn boundaries; walk spans are measurement,
 *     decomp names citation).
 *   `1e 68 01 33` push ds/0x3301 at code 0x0e1e (operand @0x0e20) —
 *     UNIQUE, inside walk-fn [0x0e1d,0x0eae) 145 B (FUN_1100_0d1c's
 *     band; entry `8c d0 90 45 ...` @0x0d1c is its own walk-fn).
 *   member walks: the direct displacements 0x3302/0x3307 have ZERO
 *     byte-hits as disp words in seg 33 (searched `0233`/`0733`: the 4
 *     raw hits decode as opcode straddles, not displacements) — the
 *     dgd-author's "+1 (0x3302 x3) and +6 (0x3307) walks" ride indirect
 *     (bx/di) forms; H-side encoding OPEN.  U twin: FUN_1100_0c50 +1
 *     walk @0x2bee (dgd citation).
 * ORD-33 CENSUS SHAPE (this session, census_hh.py): 37 H1 fns, 3,650 B
 *   spanned of 3,660 — only 10 B OPEN, the best-covered owner segment;
 *   104 fixups.  U twin: 37 fns, starts differ (re-laid-out; only 28 B
 *   masked-diverge from 0x0c75 — the variant band).
 *
 * BYTE ACCOUNTING: declared 5 + 9 = 14 B = block target 14 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

static char wnWinr[] = "WINR";         /* DGROUP 0x32FC..0x3301; U @0x2BE8 */
static char wnWinrRec[9] = "WINR";     /* DGROUP 0x3301..0x330A = "WINR\0"+4 zeros; U 5 zeros @0x2BED */
