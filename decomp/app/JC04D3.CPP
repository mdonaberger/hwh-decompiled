/*
 * JC04D3.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x04d3 - the +0x180/
 * +0x184 wrapper family (fns 7-11)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn07 [0x04d3,0x0509) 54 B - PropPlace(this, a, b, c LONG, d LONG):
 *   vcall [0x4f0c]+0x180 (c, b, a, d, this->+0xc) 0x04e4..0x0502
 *   (add sp,0xe). NON-EH.
 * fn08 [0x0509,0x057d) 116 B - PropRectPair(this, a, b): vcall
 *   +0x184 (&[bp-0xa], &[bp-6], this->+0xc) 0x051b..0x0535 (add
 *   sp,0xa); vcall +0x180 (b, a, [bp-0xa], [bp-6], this->+0xc)
 *   0x0538..0x0556 (add sp,0xe); vcall +0x34 (this->+0xc, this->+8/
 *   +0xa pair) 0x055c..0x0573 (add sp,6). NON-EH.
 * fn09 [0x057d,0x05b9) 60 B - PropBoundsRead(this, p) -> BYTE:
 *   fl = this->+0x16 | 0x10 0x058f..0x0599 -> [bp-0xc]; Query(SELF
 *   fn16 near via nop+push cs) (this, p, 0x200, &[bp-0x24])
 *   0x059c..0x05af (add sp,0xa). NON-EH.
 * fn10 [0x05b9,0x05fe) 69 B - PropShow(this): [+0x1d] != 0 skip
 *   (75 26); +0x19 live -> Release2(seg2:0xab9)(+0x19) 0x05df..
 *   0x05ef (add sp,4); [+0x1d] = 1 0x05f2..0x05f9. NON-EH.
 * fn11 [0x05fe,0x0643) 69 B - PropHide(this): [+0x1d] == 0 skip
 *   (74 26); +0x19 live -> Release2(seg2:0xa43)(+0x19) 0x0624..
 *   0x0634; [+0x1d] = 0 0x0637..0x063e. NON-EH.
 * (seg2's 0xab9/0xa43 pair = the two release cells - the ord-2
 * library row.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern void       far ReleaseShow2(void far *h);
                             /* seg2:0x0ab9 */
extern void       far ReleaseHide2(void far *h);
                             /* seg2:0x0a43 */

void far PropPlace(void far *p, WORD a, WORD b, LONG c, LONG d)
{
    ((void far * far(*)(LONG, WORD, WORD, LONG, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x180))(
        c, b, a, d,
        *(void far * far *)((char far *)p + 0xc));    /* 0x04ed */
}

void far PropRectPair(void far *p, WORD a, WORD b)
{
    void far *r1;                       /* [bp-0xa] */
    void far *r2;                       /* [bp-6] */

    ((void far * far(*)(void far *, void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x184))(
        &r2, &r1,
        *(void far * far *)((char far *)p + 0xc));    /* 0x052c */
    ((void far * far(*)(WORD, WORD, void far *, void far *,
        void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x180))(
        b, a, r2, r1,
        *(void far * far *)((char far *)p + 0xc));    /* 0x054d */
    ((void far * far(*)(void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x34))(
        *(void far * far *)((char far *)p + 0xc),
        *(void far * far *)((char far *)p + 8));      /* 0x056f */
}

BYTE far PropBoundsRead(void far *p, void far *q)
{
    BYTE buf[0x24];                     /* [bp-0x24] (the +0x16 word
                                           lives at buf+0x18 = [bp-0xc]) */
    extern void far PropQuery16(void far *p, void far *q, WORD n,
                               void far *buf);
    *(WORD far *)(buf + 0x18)
        = *(WORD far *)((char far *)p + 0x16) | 0x10; /* 0x0592 */
    PropQuery16(p, q, 0x200, buf);      /* 0x05ac near */
    return 0;
}

void far PropShow(void far *p)
{
    if (*(BYTE far *)((char far *)p + 0x1d))      /* 0x05cd */
        return;
    if (*(LONG far *)((char far *)p + 0x19) != 0L)
        ReleaseShow2(*(void far * far *)((char far *)p + 0x19));
                                        /* 0x05ea */
    *(BYTE far *)((char far *)p + 0x1d) = 1;      /* 0x05f5 */
}

void far PropHide(void far *p)
{
    if (!*(BYTE far *)((char far *)p + 0x1d))     /* 0x0612 */
        return;
    if (*(LONG far *)((char far *)p + 0x19) != 0L)
        ReleaseHide2(*(void far * far *)((char far *)p + 0x19));
                                        /* 0x062f */
    *(BYTE far *)((char far *)p + 0x1d) = 0;      /* 0x063a */
}
