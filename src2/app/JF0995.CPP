/*
 * JF0995.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0964 - the +0x150
 * query wrapper + its two callers (fns 16-18)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn16 [0x0964,0x0995) 49 B - PropQuery16(this, a, b, c): vcall
 *   [0x4f0c]+0x150 (c, b, a, this->+0xc) 0x0975..0x098e (add sp,8).
 *   NON-EH. (fn09's near-call target; fn17/fn18's push-cs target.)
 * fn17 [0x0995,0x09d9) 68 B - PropPick(this, a, b): CHK(0x22);
 *   vcall +0x138 (&[bp-0x24], a, b) 0x09a7..0x09bb (add sp,8);
 *   then PropQuery16 near via push cs (this, this->+8 pair arg 4)
 *   0x09be..0x09cf (add sp,0xa). NON-EH.
 * fn18 [0x09d9,0x0a18) 63 B - PropPut(this, a, b, c): CHK(0x22);
 *   the THREE word stores into [bp-0x24]/[bp-0x22]/[bp-0x20]
 *   0x09eb..0x09fc; PropQuery16 near (this, &[bp-0x24], 1)
 *   0x09fd..0x0a0e (add sp,0xa). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern void far PropQuery16(void far *p, void far *a, WORD b,
                            void far *c);
                             /* SELF:0x0964 (fn16, near-called) */

void far PropQuery16(void far *p, void far *a, WORD b, void far *c)
{
    ((void far * far(*)(void far *, WORD, void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x150))(
        c, b, a,
        *(void far * far *)((char far *)p + 0xc));    /* 0x0985 */
}

void far PropPick(void far *p, WORD a, WORD b)
{
    BYTE buf[0x22];                     /* [bp-0x24] */

    ((void far * far(*)(void far *, WORD, WORD))
        *(void far * far *)((char far *)ApiVtbl() + 0x138))(
        buf, a, b);                     /* 0x09b2 */
    PropQuery16(p,
        *(void far * far *)((char far *)p + 8), 4, buf);
                                        /* 0x09cb near */
}

void far PropPut(void far *p, WORD a, WORD b, WORD c)
{
    BYTE buf[6];                        /* [bp-0x24] */

    *(WORD far *)(buf + 0) = a;         /* 0x09eb */
    *(WORD far *)(buf + 2) = b;         /* 0x09f1 */
    *(WORD far *)(buf + 4) = c;         /* 0x09f7 */
    PropQuery16(p, buf, 1, (void far *)0);        /* 0x0a0a near */
}
