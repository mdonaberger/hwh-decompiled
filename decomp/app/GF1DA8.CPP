/*
 * GF1DA8.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the commit forwarder
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — the G27F tail run's first function.
 *
 *   span [0x1da8,0x1dcb)   35 B  (retf at 0x1dca)
 *   decomp: no FUN_10d0_ body — capstone byte-walk.
 *   EH: NONE — frame 0.
 *   TU: SEPARATE from GF1DCB — the call at 0x0dbf is a `9a` far call
 *   (fix 0x1dc0 -> s27:0x1dcb), the explicit-segment form; a same-TU
 *   sibling would be 0e e8 near (the MEI1380 law). Two 35/84-B modules.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned short WORD;

void far CommitDispatch(void far *node);
                             /* GF1DCB @ 10d0:0x1dcb — the forward target
                              * (fix 0x1dc0 FAR -> s27:0x1dcb). ABI SYNC
                              * (cutover-boot 2026-10-21): BandFixes'
                              * tail-view render takes the far pointer
                              * whole (CBNODE view, reads +0x15/+0x17
                              * itself); the far-arg render emits the same
                              * two pushes (seg [bp+0xc] then off [bp+0xa])
                              * as the old (WORD,WORD) spelling. */

/* GF1DA8 @ 10d0:1da8 — the two-word forwarder. Byte walk:
 *   mov ax,DGROUP (fix 0x1da9) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x1db5)
 *   push [bp+0xc] 0x1db9; push [bp+0xa] 0x1dbc (the dword param 2)
 *   lcall seg27:0x1dcb 0x1dbf (9a, fix 0x1dc0); add sp,4 0x1dc4
 *   pop ds / pop bp / dec bp / retf 0x1dc7-0x1dca
 * (node arrives in the param DWORD at [bp+0xa/0xc]? — the forwarder
 * passes ONLY [bp+0xa/0xc] and drops [bp+6/8]; reading: the wrapper's
 * own first arg is unused, the dispatch target takes the second far
 * (?-semantic, byte-pinned: the 4-word clean leaves nothing else).)
 */
void far CommitForward(void far *unused, void far *arg)
{
    CommitDispatch(arg);
                             /* far call 0x1dbf; the far-arg render pushes
                              * seg [bp+0xc] then off [bp+0xa] — the same
                              * two WORD pushes, no 66 form (ABI-synced to
                              * GF1DCB's tail view, cutover-boot). */
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 35 B; the pushes at 0x1db9/0x1dbc (two WORD pushes, no 66 form);
 *   the far call fix 0x1dc0; add sp,4 @0x1dc4.
 */
