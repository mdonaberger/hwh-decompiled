/*
 * LANDED-BY-TASM (2026-10-22, session 11): this fn's production path
 * is src2/skel27/GB0C18T.ASM (the -3 codegen classes authored).
 * This file stays as the derivation record ONLY; it retired from
 * the S27CA compile tuple. See ladder-cells-4-7-2026-10-22.md.
 * GB0C18.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the popup remove+hide pair
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — menu method-table entry [0x0e18] cell points
 * HERE (fixup 0x0e18 FAR -> s27:0x0c18).
 *
 *   span [0x0c18,0x0c6a)   82 B  (retf at 0x0c69)
 *   decomp: no FUN_10d0_ body — capstone byte-walk.
 *   EH: NONE — frame 0.
 *
 * The first dispatch block is byte-identical to GB0BE1's (0x0c29-0x0c48
 * = 0x0bf2-0x0c11); the second re-pushes the thing pair (NOT w48) for a
 * second far call seg44:0x2b79 (add sp,8 = 4 words: vtbl far + thing
 * far). seg44 = ord 44; seg45 = ord 45 — adjacent helper segments.
 *
 * CALLEES: seg45:0x09a8 PopupRemove45 (0x0c44); seg44:0x2b79
 * PopupHideThing44 (0x0c5f).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

typedef struct {
    BYTE _00[0x44];
    LONG thing;        /* +0x44 */
    WORD w48;          /* +0x48 */
} MENUENTRYNODE;
typedef MENUENTRYNODE far *ENTRYNODE;

extern void far PopupRemove45(void far *vtbl, LONG thing, WORD w48);
                             /* seg45:0x09a8 (fix 0x0c44) */
extern void far PopupHideThing44(void far *vtbl, LONG thing);
                             /* seg44:0x2b79 (fix 0x0c5f) */

#define VTB2  (*(void far * near *)0x4f50)   /* DGROUP:0x4f50 */

/* GB0C18 @ 10d0:0c18 — the two-dispatch sequence. Byte walk:
 *   dispatch 1 (identical to GB0BE1): pushes w48 0x0c2c, thing.seg
 *        0x0c33, thing.off 0x0c37, [0x4f52] 0x0c3b, [0x4f50] 0x0c3f;
 *        lcall seg45:0x9a8 0x0c43; add sp,0xa 0x0c48
 *   dispatch 2: les [bp+6] 0x0c4b, push es:[bx+0x46] 0x0c4e, push
 *        es:[bx+0x44] 0x0c52 (the thing pair — NO w48), push [0x4f52]
 *        0x0c56, push [0x4f50] 0x0c5a; lcall seg44:0x2b79 0x0c5e; add
 *        sp,8 0x0c63
 *   pop ds / pop bp / dec bp / retf 0x0c66-0x0c69
 */
void far MenuEntryUnlinkHide(ENTRYNODE node)
{
    PopupRemove45(VTB2, node->thing, node->w48);
    PopupHideThing44(VTB2, node->thing);
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 82 B; the second block pushes exactly FOUR words (0x0c4e..0x0c5a,
 *   no +0x48 push) and cleans add sp,8 @0x0c63.
 */
