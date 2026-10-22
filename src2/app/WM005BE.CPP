/*
 * WM005BE.CPP — HH16.EXE seg 35 (gid 0x1110), the WinMain segment,
 * fns 05be/05ae's TU — owner of DGROUP block 7 (Name / Error / prefs msg)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPAN-SHAPED TU (tu-author-2026-10-21; supersedes the dgd-author skeleton
 * prep).  The FUN_1110_05be (H) / FUN_1110_05ae (U twin, variant render —
 * pushes UnMain where H pushes Name/Error) renders are a later link's
 * work — data span landed, code stays census-commented.
 *
 * BYTE SOURCE (tool-verified, verify_blocks.py [B] 10/10 byte-exact):
 *   iso_extract/HH16.EXE ord 43 (DGROUP) @ file 0x70400, block
 *   [0x35B5,0x368C) = 215 B (the dgroup-link §3 "214 B" span was off by
 *   one; the dgd-author correction stands):
 *     "Name\0"    5 B  [0x35B5,0x35BA)  md5 34152dad
 *     "Error\0"   6 B  [0x35BA,0x35C0)  md5 536d4732
 *     prefs msg 204 B [0x35C0,0x368C)  md5 59c9af18
 *       = 203 text chars + NUL; the NUL is the block's LAST byte
 *       @0x368B (the dgd-author §5 prose "NUL @0x368C" is off by one —
 *       0x368C is the first byte of the NEXT owner's shared run,
 *       " is unable to access...").  Block length 215 and the byte
 *       table 5+6+204 are exact either way.
 *   Blocks-2..8 live ONLY in the EXE DGROUP (see SCN0035.CPP header law).
 * INIT/BSS LAW: 0x35B5 < 0x4EB6 (HH16 ord-1 BeginBSS) -> _DATA -> string
 *   initializers.  No fixup records in [0x35B5,0x368C).  The msg gate:
 *   char[204] with a 203-char literal (a longer initializer is a C++
 *   ERROR — this file IS the msg-length parse gate).
 * U TWIN: "UnMain\0" @0x2E96, md5 6560f846; the same shared
 *   " is unable to ac..." tail follows the U block too.
 * CONSUMERS (byte-grounded this session): `1e 68 b5 35` push ds/0x35B5
 *   at code 0x0686 (operand @0x0688) and `1e 68 ba 35` push ds/0x35BA at
 *   code 0x069b (operand @0x069d) — each UNIQUE in seg 35.  BOTH sit in
 *   the bp-framed code region [0x05f6,0x0774) which carries NO H1
 *   prologue: the walk-fn [0x05be,0x05f6) 56 B ends retf-imm16
 *   (`ca 0a 00`), and no `4d cb`/`4d ca` candidate exists in
 *   [0x05be,0x0774) — so the sites' owning fn boundary is OPEN
 *   (shared-tail / alternate-entry form; the decomp groups them under
 *   FUN_1110_05be).  Reported as measured; not forced into a boundary.
 * ORD-35 CENSUS SHAPE: see WM0041B.CPP header (53 H1 fns / 4,404 B /
 *   2,886 B OPEN / 250 fixups / artifacts resolved).
 *
 * BYTE ACCOUNTING: declared 5 + 6 + 204 = 215 B = block target 215 B,
 * delta 0.  Block map sum check: blocks 2-8 declare 290 B vs 290 B.
 */

static char wmPrefsName[] = "Name";    /* DGROUP 0x35B5..0x35BA */
static char wmPrefsError[] = "Error";  /* DGROUP 0x35BA..0x35C0 */

static char wmPrefsMsg[204] =
    "this application could not find the \"prefs.ini\" file, or the \"Name\" "
    "entry in the \"prefs.ini\" file is missing.  Please make sure the CD is "
    "in the CD-ROM drive or correct the \"prefs.ini\" file if necessary.";
                                       /* DGROUP 0x35C0..0x368C: 203 chars + NUL */
