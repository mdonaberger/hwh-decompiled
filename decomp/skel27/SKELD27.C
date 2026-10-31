/* SKELD27.C - DLL entry stub for the seg-27 gate link.
 * Content = src2/skel/SKELD.C verbatim (proven phase-C shape), copied
 * here so skel27 is self-contained against skel/ drift.
 * SCAFFOLD: retired module-by-module in Phase D.
 * WEP is NOT defined here: BC45's DLL startup (C0DL + CRTLDLL.LIB) ships
 * WEP; TLINK auto-exports it for /Twd links (phase-C verdict).
 */
#include <windows.h>

/* SCAFFOLD: c0d.asm references __LockDLL; absent from all shipped libs
 * (CWL/CRTLDLL/MATHWL/IMPORT - phase-C scan). This definition closes
 * the documented "Undefined symbol: __LockDLL" class for this link. */
void far __LockDLL(void) { }

/* 002-wire-compose LibMain retirement (2026-10-23, org 20261023-2124):
 * the C LibMain scaffold is DELETED. Its BCC pascal-convention render
 * publicized LIBMAIN in SEG53C (MAP 0035:066C, SKELD53C.OBJ); the real
 * body lands seg2 0x1daa in S2TAIL.ASM (PUBLIC LIBMAIN, FUN_1008_1daa
 * UNLOCKSEGMENT(0x1000,0xffff) wrapper) with the 12 S2*.OBJ RSP insert.
 * Atomic: duplicate-public fatal otherwise (the 003-s1-exit-time
 * __errorBox law). The C0D @@Main `call LIBMAIN` demand re-binds to
 * S2TAIL's body at link and renders the target form 9a ff ff 00 00 +
 * st3 -> (2,0x1daa) - the C0DG lane-1 debt self-heal. Link B (SKELD16,
 * the pre-band evidence link) loses the scaffold too; its LIBMAIN
 * demand pulls the CWL libmain.c member, its documented pre-band
 * design.  The rtlvar EXIT.C precedent (001-ord1-parity): scaffold C
 * bodies retire when the real provider lands. */
