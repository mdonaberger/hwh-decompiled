/*
 * RU00ABE.CPP — HH16.EXE seg 23 (gid 0x10b0), the registration module —
 * owner of DGROUP block 3 (the window-class name)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  Atlas: unlock_launcher/module_utility.  Stem open: no HH16
 * ord-23 fn roll exists — data span landed, code stays census-commented.
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, slice
 *   [0x1B8D,0x1B9B) = "Main Activity\0" 14 B, md5 e9310937 (matches
 *   dgd-author §4).  Blocks-2..8 live ONLY in the EXE DGROUP: zero
 *   anchor hits in MAIN16.DLL seg 57 (see SCN0035.CPP header law).
 * INIT/BSS LAW: 0x1B8D < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA -> string
 *   initializer.  No fixup records in [0x1B8D,0x1B9B).
 * LINKAGE: PUBLIC (non-static) — the U twin's symbol has FOUR cross-TU
 *   consumers (FUN_1018_1429 / FUN_1078_036d / FUN_10b0_0abe /
 *   FUN_10f8_1555 per dgroup-link §3); H carries the same public shape
 *   (twin law).  Named-open (dgroup-link §8.3): consumer != owner is not
 *   host-side disambiguatable; the first full link settles the OBJ.
 * U TWIN: "UnMain\0" 7 B @0x1481, md5 6560f846 — U render splits
 *   (shorter literal); H shape is the contract here.
 * CONSUMERS (byte-grounded this session): `1e 68 8d 1b` push ds/0x1B8D at
 *   code 0x0add (operand word @0x0adf) — UNIQUE in seg 23 (1 hit), inside
 *   walk-fn [0x0abe,0x0b00) 66 B (FUN_10b0_0abe, entry prologue-verified
 *   `8c d0 90 45 55 8b ec 1e 8e d8` @0x0abe).  The dgd-author's rejected
 *   ord8 straddle is re-confirmed byte-side: the pair `68 8d 1b` has ZERO
 *   hits in seg 8 — no second H consumer exists.
 * ORD-23 CENSUS SHAPE (this session, census_hh.py): 45 H1 fns, 3,620 B
 *   spanned of 4,315 (695 B OPEN), 150 fixups.  One roll-6 §0 artifact
 *   resolved host-side: walk span [0x01ad,0x0289) linear-decodes to the
 *   TRUE retf end 0x0321 (372 B, terminator `5d 4d cb` @0x031f — exactly
 *   one `4d cb` candidate in the span, the §0 law).  U twin: 45 fns,
 *   starts differ (REBUILD twin class: same code, re-laid-out; 1,333 B
 *   masked-diverge from 0x0013).
 *
 * BYTE ACCOUNTING: declared 14 B = block target 14 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

char ruMainClass[] = "Main Activity";  /* DGROUP 0x1B8D..0x1B9B; U "UnMain" @0x1481 */
