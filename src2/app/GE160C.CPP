/*
 * GE160C.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose factory that
 * opens G27E ([0x160c,0x1698))
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21. decomp: no FUN_10d0_ body — capstone
 * byte-walk. EH: NONE — xor ax,ax chkstk (frame 0), no registration.
 *
 * TU: standalone. BOTH sibling calls are FAR (lcall seg27:0x1698 at
 * 0x166c and lcall seg27:0x17c7 at 0x1680 — explicit-segment far calls,
 * NOT the 0e e8 near form): PoseReset (PSR1698) and MenuAppendAll
 * (MAA17C7's Y1) live in OTHER TUs even though they sit in this
 * segment. That is the positive same-TU evidence inverted — this file
 * is its own TU and needs no merge.
 *
 * CALLEES: seg1:0x402a FarAlloc (0x1626); seg29:0x18d0 BaseInit
 * (0x163e — the prep §4 @BaseInit home, seg 10e0:0x18d0 ✓ ord 29 =
 * gid 0x10e0); seg28:0x02e2 ListOpen28 (0x165e, 1 word, node+5);
 * seg27:0x1698 PoseReset (0x166c, far); seg27:0x17c7 MenuAppendAll
 * (0x1680, far, (node, [bp+0xa], [bp+0xc]) — 4 words add sp,8).
 *
 * DATA lands: the pose method-table stamp (0x1e37, seg27:0x1e2f — the
 * 12-B tail table; see the gap report §data).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void far * far FarAlloc(WORD size);     /* seg1:0x402a */
extern void  far BaseInit(void far *node);     /* seg29:0x18d0 */
extern void  far ListOpen28(void far *field);  /* seg28:0x02e2 */
extern void  far PoseReset(void far *node);    /* 10d0:0x1698 (PSR1698) */
extern void  far MenuAppendAll(void far *node, WORD a, WORD b);
extern void far * far PoseMethods[];
                             /* the G27FT pose method table (band tail;
                              * the stamp anchors its base, entry [2] =
                              * PoseReset's slot) */
                             /* 10d0:0x17c7 (MAA17C7 Y1) */

/* GE160C @ 10d0:160c — PoseCreate (the G27E factory). Byte walk:
 *   xor ax,ax chkstk 0x1616-0x161c
 *   if (!node) { node = FarAlloc(0x2b) 0x1624-0x162e; if (!node) goto
 *        done 0x1636 (je 0x1688 -> the tally) }
 *   BaseInit(node) 0x1638-0x1643 (push [bp+8],[bp+6]; add sp,4)
 *   node->classPtr = seg27:0x1e37: les [bp+6] 0x1646, mov es:[bx+2],0
 *        <OFF fix 0x164d> 0x1649, mov es:[bx],0x1e37 0x164f — the POSE
 *        table stamp ([0x1e2f,0x1e3b) = {s4:0x2b91, NULL, s27:0x1706};
 *        the stamped cell 0x1e37 = entry[2] = PoseReset's slot)
 *   ListOpen28(node+5): mov ax,[bp+6]; add ax,5 0x1654/0x1657, push
 *        [bp+8] 0x165a, push ax 0x165d, lcall 0x165e, add sp,4 0x1663
 *   PoseReset(node) 0x1666-0x0171 (far call; add sp,4)
 *   MenuAppendAll(node, [bp+0xa], [bp+0xc]) 0x0174-0x0185 (push
 *        [bp+0xc],[bp+0xa],[bp+8],[bp+6]; add sp,8)
 *   done: inc dword ss:[0x10] 0x1688 (66 36 ff 06)
 *   return node: mov dx,[bp+8] 0x168e / mov ax,[bp+6] 0x1691;
 *   pop ds / pop bp / dec bp / retf 0x1697
 */
void far * far PoseCreateE(void far *node, WORD a, WORD b)
{
    if (node == NULL) {
        node = FarAlloc(0x2b);
        if (node == NULL)
            goto done;
    }
    BaseInit(node);
    *(void far * far *)node =
        (void far *)&PoseMethods[2];
                             /* the pose method cell (target 0x1e37 =
                              * _PoseMethods base + 8): the far-static
                              * address renders the additive pair (imm +
                              * SEGMENT fix 0x164d, the GA025C law) */
    ListOpen28((char far *)node + 5);
    PoseReset(node);
    MenuAppendAll(node, a, b);
done:
    (*(long near *)0x10) += 1;     /* 66 36 ff 06 10 00 @0x1688 */
    return node;
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 140 B; the stamp pair (0x1e37 @0x164f, OFF fix 0x164d).
 * - the two far calls carry explicit-segment fixups (0x166d -> s27:
 *   0x1698, 0x1681 -> s27:0x17c7) — NOT 0e e8 forms.
 * - ListOpen28's node+5 offset (add ax,5 @0x1657).
 * - tally 66 36 ff 06 @0x1688; je-to-tally NULL path 0x1636.
 */
