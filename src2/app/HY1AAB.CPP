/*
 * HY1AAB.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x1aab - the cell
 * fetch (fn28, 66 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn28 [0x1aab,0x1aed) 66 B - CellFetch(tbl, idx) -> void far *:
 *   CHK(0); es:[bx+4] > idx (the 66 ja form, 0x1ac4..0x1ac8) ->
 *   ErrAssert(seg29:0x1a6d)(ds:0x2294) 0x1aca..0x1ad3 (add sp,4);
 *   return dx:ax = tbl->+8 word pair + idx*16 (shl bx,4; add 0x1ae1
 *   ..0x1ae7 - the para-scaled byte fetch). NON-EH.
 * (The walk's most-called cell: SELF callers fns 4/7/8/9/12/13/15/
 * 16/18/19/22 x15 + cross-segment ord34/35 rows.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_2294 ((void far *)0x2294L)  /* ds:0x2294 */

void far * far CellFetch(void far *tbl, WORD idx)
{
    if (*(LONG far *)((char far *)tbl + 4) > (LONG)idx)
        ErrAssert29(DG_2294);           /* 0x1aca */
    return (void far *)((char far *)
        *(void far * far *)((char far *)tbl + 8)
        + ((WORD)idx << 4));            /* 0x1ad6 shl bx,4 */
}
