/*
 * GB07E5.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the MenuEntry destructor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — menu method-table entry [2] (the table's
 * 0x0ddc cell points HERE: fixup 0x0ddc FAR -> s27:0x07e5).
 *
 *   span [0x07e5,0x084d)  104 B  (retf at 0x084c)
 *   decomp: no FUN_10d0_ body (Ghidra-skipped) — capstone byte-walk.
 *   EH: NONE — xor ax,ax chkstk (frame 0), no registration trio.
 *   TU: standalone (all callees far; the menu-table stamp targets the
 *   DT27 data, not a code sibling). If the window finds it rides the
 *   unit-2 OBJ, the include of this file into GA04C4.CPP is the only
 *   change — no byte consequence (no near calls either way).
 *
 * CALLEES: seg9:0x0a50 MenuCleanup9 (0x082d, (node, 0) add sp,6);
 * seg1:0x3f8a FarFree (0x0841, (node) add sp,4).
 *
 * DATA lands: the stamps reference the MENU method table s27:0x0dd4 —
 * the table is DT27's span (see gap-tickets report §data); this file
 * only carries the immediates.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void  far MenuCleanup9(void far *node, WORD flag);
                             /* seg9:0x0a50 (fix 0x082d) */
extern void  far FarFree(void far *p);
                             /* seg1:0x3f8a (fix 0x0841) */
extern void far * far MenuEntryMethods[];
                             /* the DT27 menu method table (band data;
                              * the stamps anchor its base, entries [2]
                              * / [25] = the dtor / popup cells) */

/* GB07E5 @ 10d0:07e5 — MenuEntryDtor. Byte walk:
 *   mov ax,DGROUP (fix 0x07e6) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x07f2) / push si 0x07f6 / si = [bp+0xa] 0x07f7
 *   dec dword ss:[0x10] 0x07fa (66 36 ff 0e — tally FIRST, like the
 *        pose dtor twin GA036C)
 *   if (!node) goto out 0x0805 (je 0x848)
 *   node->[0] = 0xddc, node->[2] = seg27:0x0dd4 (the MENU method table,
 *        entry [2] cell): les bx,[bp+6] 0x0807, mov es:[bx+2],0 <OFF fix
 *        0x080e> 0x080a, mov es:[bx],0xddc 0x0810 — the kill-stamp
 *   node->[0x18] = 0xe38, node->[0x1a] = seg27:0x0dd4: les [bp+6]
 *        0x0815, mov es:[bx+0x1a],0 <OFF fix 0x081c> 0x0818, mov
 *        es:[bx+0x18],0xe38 0x081e — the second stamped pair (the
 *        popup-side pointer; the target's create stores the same pair —
 *        GC0CDA 0x0d21-0x0d3d — the stamp class of the family)
 *   MenuCleanup9(node, 0): push 0 0x0824, push [bp+8] 0x0826, push
 *        [bp+6] 0x0829, lcall 0x082c, add sp,6 0x0831
 *   if (si & 1) FarFree(node) 0x0834-0x0845 (test si,1 0x0834; push
 *        [bp+8]/[bp+6] 0x083a/0x083d; add sp,4 0x0845)
 *   out: pop si 0x0848 / pop ds / pop bp / dec bp / retf 0x084c
 */
void far MenuEntryDtor(void far *node, WORD flags)
{
    (*(long near *)0x10) -= 1;     /* 66 36 ff 0e 10 00 @0x07fa */
    if (node) {
        *(void far * far *)node =
            (void far *)&MenuEntryMethods[2];
                             /* the DT27 table entry [2] (0x0ddc): the
                              * far-static address renders the additive
                              * pair (imm + SEGMENT fixup @0x080e, the
                              * GA025C PoseClassMethods law) */
        *(void far * far *)((char far *)node + 0x18) =
            (void far *)&MenuEntryMethods[25];
                             /* the popup cell = tail slot [25] (0xe38),
                              * fix @0x081c — same law */
        MenuCleanup9(node, 0);
        if (flags & 1)
            FarFree(node);
    }
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 104 B; frame 0 (xor ax,ax 0x07ef); no EH machinery.
 * - the two stamp pairs: (0xddc, fix@0x080e) and (0xe38, fix@0x081c) —
 *   the tag literals DT27.ASM's header names.
 * - tally 66 36 ff 0e 10 00 @0x07fa; flag test si,1 @0x0834.
 */
