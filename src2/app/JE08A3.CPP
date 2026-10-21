/*
 * JE08A3.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x08a3 - the polygon
 * set + the 0x22-B struct fetch (fns 14-15)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn14 [0x08a3,0x0917) 116 B - PropPoly(this, a, b): CHK(0x18); the
 *   SIX 0xffffd8f0 dword literals ([bp-0x16]/[bp-0x1a]/[bp-0xe]/
 *   [bp-0x12]/[bp-0xa]/[bp-6] - the off-screen init constant)
 *   0x08b5..0x08e0; [bp-0x12] = (LONG)a (movsx) 0x08e1..0x08e9;
 *   [bp-0xe] = (LONG)b 0x08ea..0x08f2; Poly(seg22:0xe2f)(this->+0x19,
 *   ss:&[bp-0x1a], 1, 0) 0x08f3..0x090d (add sp,0xe). NON-EH.
 * fn15 [0x0917,0x0964) 77 B - PropStructGet(this, q) -> this:
 *   vcall [0x4f0c]+0x168 (&[bp-0x24], q->+0xc) 0x092b..0x0940 (add
 *   sp,6); the rep movsw COPY (si = &[bp-0x24], di = this, cx = 0x11
 *   words = 34 B, ds=ss cld) 0x0943..0x0953 - the inline-block-copy
 *   row; return this. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern void       far Poly22(void far *h, void far *pts, WORD n,
                             LONG flag);
                             /* seg22:0x0e2f (add sp,0xe) */

#define POLY_OFF 0xffffd8f0L            /* the off-screen constant */

void far PropPoly(void far *p, WORD a, WORD b)
{
    LONG pts[6];                        /* [bp-0x1a..] */

    pts[0] = POLY_OFF;                  /* [bp-0x1a] 0x08bb */
    pts[1] = POLY_OFF;                  /* [bp-0x16] 0x08b5 */
    pts[2] = POLY_OFF;                  /* [bp-0xe] 0x08c3 */
    pts[3] = POLY_OFF;                  /* [bp-0xa] 0x08d1 */
    pts[4] = POLY_OFF;                  /* [bp-6] 0x08d9 */
    pts[3] = (LONG)(int)a;              /* [bp-0x12] 0x08e1 */
    pts[2] = (LONG)(int)b;              /* [bp-0xe] 0x08ea */
    Poly22(*(void far * far *)((char far *)p + 0x19),
        (void far *)&pts[1], 1, 0L);    /* 0x0902 */
}

void far * far PropStructGet(void far *p, void far *q)
{
    BYTE buf[0x22];                     /* [bp-0x24] */

    ((void far * far(*)(void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x168))(
        buf, *(void far * far *)((char far *)q + 0xc));  /* 0x093b */
    {
        WORD i;                         /* the rep movsw cx=0x11 */
        for (i = 0; i < 0x11; i++)
            *(WORD far *)((char far *)p + i * 2) =
                *(WORD far *)(buf + i * 2);           /* 0x0952 */
    }
    return p;                           /* 0x0955 */
}
