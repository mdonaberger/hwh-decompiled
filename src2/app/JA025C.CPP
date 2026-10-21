/*
 * JA025C.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x025c - the stage-
 * prop object ctor/dtor (fns 3-4)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn03 [0x025c,0x0332) 214 B - PropNew(this LONG, a, b, c, d, e):
 *   null -> FarAlloc(0x1e) seg1:0x402a 0x0274..0x027b (je 0x322 -
 *   0f 84 98 00, 386-branch); Ops(seg22:0xa1c)(this, a, b) 0x028a..
 *   0x029b (add sp,8); vt pair {0xbe1, sel(seg34-self - SEG fixup
 *   0x22:0xbd9 + literal 0xbe1)} 0x029e..0x02ab; the FOUR word
 *   stores +0x0e/+0x10/+0x12/+0x14 <- args 0x02ac..0x02d3;
 *   [+0x16] = 0xb 0x02d4..0x02dc; +8 = 0, [+0xc] = 0xffff,
 *   [+0x18] = 0, [+0x1d] = 0, +0x19 = 0 0x02dd..0x030d;
 *   [bp+0x16] != 0 -> Load(SELF fn12 near via nop+push cs) (this)
 *   0x0314..0x031f (add sp,4); gInstCount inc 0x0322. NON-EH.
 * fn04 [0x0356,0x043f) 233 B - PropFree(this, flag): si=flag; EH ON
 *   (cell [bp-0x18], states 6/0xe; the ax=seg34/bx=0x340 pair +
 *   lcall seg55:0 0x036c..0x0376); gInstCount dec 0x0377; null skip
 *   (0f 84 aa 00); vt reset {0xbe1, sel} 0x0386..0x0393; [+0x18]
 *   bitmap-live? (je 0x40c): vcall [0x4f0c]+0x8 (es:[bx+8]/[bx+0xa]
 *   args) 0x039e..0x03b1 (add sp,4); +0x19 list live (je 0x40c):
 *   PushFree(seg55:0x30b)(+0x19, 0) 0x03d2..0x03df (add sp,6);
 *   gInstCount += ax; ladder 0xe: vcall es:[bx+0] arg 3 0x03f1..
 *   0x0402; ladder 6; Drop(seg22:0xa80)(this, 0) 0x040c..0x0419
 *   (add sp,6); test si,1 -> FarFree seg1:0x3f8a 0x0422..0x042d.
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far PropOps22(void far *p, void far *a, void far *b);
                             /* seg22:0x0a1c */
extern void       far PropDrop22(void far *p, WORD flag);
                             /* seg22:0x0a80 */
extern WORD far PushFree55(void far *p, WORD flag);
                             /* seg55:0x030b (add sp,6) */
extern void far PropLoad(void far *p);
                             /* SELF:0x0667 (fn12, near-called) */
extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */

#define gInstCount (*(LONG near *)0x10)
#define PROP_VT    ((void far *)0xbe1L)   /* = seg34:0x0be1 (SELF) */

void far * far PropNew(LONG thisp, WORD a, WORD b, WORD c, WORD d,
                       WORD e)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x1e);             /* 0x0274 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    PropOps22(p, (void far *)&a, (void far *)&b); /* 0x028a */
    *(void far * far *)p = PROP_VT;     /* 0x029e vt pair */
    *(WORD far *)((char far *)p + 0x0e) = a;      /* 0x02ac */
    *(WORD far *)((char far *)p + 0x10) = b;      /* 0x02b6 */
    *(WORD far *)((char far *)p + 0x12) = c;      /* 0x02c0 */
    *(WORD far *)((char far *)p + 0x14) = d;      /* 0x02ca */
    *(WORD far *)((char far *)p + 0x16) = 0xb;    /* 0x02d4 */
    *(LONG far *)((char far *)p + 8) = 0;         /* 0x02e0 */
    *(WORD far *)((char far *)p + 0xc) = 0xffff;  /* 0x02ec */
    *(BYTE far *)((char far *)p + 0x18) = 0;      /* 0x02f8 */
    *(BYTE far *)((char far *)p + 0x1d) = 0;      /* 0x02fd */
    *(LONG far *)((char far *)p + 0x19) = 0;      /* 0x0305 */
    if (e)                              /* 0x030e */
        PropLoad(p);                    /* 0x0314 near */
    gInstCount += 1;                    /* 0x0322 */
    return p;
}

void far PropFree(void far *p, WORD flag)
{
    void far *ent;                      /* [bp-6] */
    LONG tally;                         /* [bp-0x18] */
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x0377 */
    if (p == (void far *)0L)            /* 0x0382 (0f 84) */
        return;
    *(void far * far *)p = PROP_VT;     /* 0x0386 */
    if (*(BYTE far *)((char far *)p + 0x18)) {    /* 0x0397 */
        ((void(far *)(void far *))
            *(void far * far *)((char far *)ApiVtbl() + 8))
            (*(void far * far *)((char far *)p + 8)); /* 0x03a9 */
    }
    if (*(LONG far *)((char far *)p + 0x19) != 0L) {  /* 0x03b7 */
        ent = *(void far * far *)((char far *)p + 0x19);
        gInstCount += (LONG)(WORD)PushFree55(ent, 0); /* 0x03d2 */
        ((void(far *)(WORD))
            *(void far * far *)*(void far * far *)ent)(3);
    }
    PropDrop22(p, 0);                   /* 0x040c */
    if (f & 1)                          /* 0x041c */
        FarFree(p);                     /* 0x0422 */
}
