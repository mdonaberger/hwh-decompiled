/*
 * JB043F.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x043f - the prop vcall
 * wrappers (fns 5-6; the APIVTBL +0x178/+0x180/+0x17c law)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn05 [0x043f,0x0491) 82 B - PropBoundsApply(this, a, b): h =
 *   vcall [0x4f0c]+0x178 (this->+0xc) 0x0454..0x0461 (add sp,2 ->
 *   [bp-6]); then vcall +0x180 (b, a, h, 0, this->+0xc) 0x046a..
 *   0x0487 (add sp,0xe - the 7-word ABI). NON-EH.
 * fn06 [0x0491,0x04d3) 66 B - PropBoundsGet(this, a, b, c LONG) ->
 *   dx:ax: vcall [0x4f0c]+0x17c (c, b, a, this->+0xc) 0x04a3..0x04bd
 *   (add sp,0xa) -> [bp-6]; return the pair. NON-EH.
 * (fn05/fn06's +0x178 vcall = the cell JA025C's fn04 used with the
 * different +0x8 slot - the per-slot law continues.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */

void far PropBoundsApply(void far *p, WORD a, WORD b)
{
    void far *h;                        /* [bp-6] */

    h = ((void far * far(*)(void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x178))(
        *(void far * far *)((char far *)p + 0xc));    /* 0x0454 */
    ((void far * far(*)(WORD, WORD, void far *, LONG, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x180))(
        b, a, h, 0L,
        *(void far * far *)((char far *)p + 0xc));    /* 0x047e */
}

void far * far PropBoundsGet(void far *p, WORD a, WORD b, LONG c)
{
    void far *h;                        /* [bp-6] */

    h = ((void far * far(*)(LONG, WORD, WORD, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x17c))(
        c, b, a,
        *(void far * far *)((char far *)p + 0xc));    /* 0x04b4 */
    return h;
}
