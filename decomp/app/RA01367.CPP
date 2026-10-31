/*
 * RA01367.CPP — HH16.EXE seg 24 (gid 0x10b8), the RefArray module —
 * owner of DGROUP block 4 (the single ref-count dword)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  Ghidra defined NO bodies in either decomp (no FUN_10b8 defs) —
 * the module's code render waits on a raw-capstone pass; the dword shape
 * is closed by the immediate census.  Data span landed; code stays
 * census-commented (nothing to comment beyond the walk totals yet).
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, slice
 *   [0x1BC4,0x1BC8) = 00 x4, md5 f1d3ff84 (matches dgd-author §4).
 *   Blocks-2..8 live ONLY in the EXE DGROUP (see SCN0035.CPP header law).
 * BOUNDARY (dgd-author correction honored): ONE dword; 0x1BC3 belongs to
 *   the preceding "...script.  Quitting.\0" tail zero run — the ticket's
 *   original 5-vs-4 split set the boundary one byte early.
 * INIT/BSS LAW: 0x1BC4 < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA ->
 *   explicit = 0 REQUIRED.  No fixup records in [0x1BC4,0x1BC8) both
 *   twins -> pure data, no pointer content.
 * U TWIN: ONE dword [0x14B0,0x14B4), md5 f1d3ff84 — byte-identical
 *   render (only the offset shifts).
 * CONSUMER (byte-grounded this session): `66 a1 c4 1b` mov eax,[0x1BC4]
 *   at code 0x1365 (operand @0x1367) — UNIQUE in seg 24 (1 hit), inside
 *   walk-fn [0x1353,0x13d4) 129 B.  U: `66 a1 b0 14` @ord24 0x1367 — the
 *   byte-identical site (same code offsets, shifted disp).
 * ORD-24 CENSUS SHAPE (this session, census_hh.py): 36 H1 fns, 5,923 B
 *   spanned of 8,103 (2,180 B OPEN: tables + the 0x056c..0x0833 gap),
 *   165 fixups; seg also carries `c8` (enter) frame forms (3 hits) — the
 *   only owner segment with them.  One roll-6 §0 artifact resolved
 *   host-side: walk span [0x03c4,0x056c) linear-decodes to TRUE retf end
 *   0x0833 (1,135 B, terminator `5d 4d cb` @0x0831 — one candidate, the
 *   §0 law).  U twin: 36 fns with IDENTICAL starts (488 B masked-diverge
 *   from 0x006e — variant interiors, same fn skeleton).
 *
 * BYTE ACCOUNTING: declared 4 B = block target 4 B, delta 0.
 * Block map sum check: blocks 2-8 declare 290 B vs target 290 B.
 */

static unsigned long raRefDword = 0;   /* DGROUP 0x1BC4..0x1BC8; U @0x14B0 */
