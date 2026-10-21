/*
 * MCI0CC2.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — ColorIndex @ 10d0:0cc2 (FUN_10d0_0cc2)
 *
 *   span [0x0cc2,0x0cda)  24 B
 *   pilot:  src/sprite/actor_manager.cpp:1046-1051
 *   decomp: decomp/main16_raw.c:17477-17487 (FUN_10d0_0cc2, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x0cc2..0x0cd9 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG: return type. The pilot says `WORD far ColorIndex(void)`. The
 * decomp says `undefined2 __cdecl16far FUN_10d0_0cc2(void)`. The bytes
 * at 0x0cc2 are just `mov ax, 2; retf` — no widening. The CALLER (the
 * EntryBaseCtor's colorIdx arg at 10d0:06d8) does `lcall; cwde` — so the
 * callee's return is sign-extended by the CALLER. The callee itself
 * returns a 16-bit value. So the source should declare `WORD far`.
 * The pilot's WORD is correct. The decomp's undefined2 is a Ghidra
 * artifact (it can't tell the declared type). CLEAN.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* ColorIndex @ 10d0:0cc2 (FUN_10d0_0cc2) — returns 2. (the census's
 * "get character by index" label was wrong; map color_index_0cc2.)
 * The bytes are `mov ax, 2; retf` — a 16-bit return. The callers
 * (06d8/075a) sign-extend via cwde after the lcall. */
WORD far ColorIndex(void)
{
    return 2;
}
