/*
 * JD05FE.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0667 - the stage-prop
 * bitmap loader (fn12, 322 B) + the region setter (fn13, 250 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * NOTE: fn12 belongs to JA025C's TU (the near-call from 0x031c);
 * both bodies live here per the file split.
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn12 [0x0667,0x07a9) 322 B - PropLoad(this): CHK(0x22); EH ON
 *   (cell [bp-0x18], states 6/0xe; ax=seg34/bx=0x651 pair + lcall
 *   seg55:0 0x0679..0x0683); vcall [0x4f0c]+0x148 (this->+0x16,
 *   +0x10, +0x0e, 0, ds:0x2396) 0x0684..0x06a9 (add sp,0xe) ->
 *   this->+0xc 0x06ac; vcall +0x4 (+0xc, +0x12, +0x14) 0x06b6..
 *   0x06d0 (add sp,6) -> this->+8/+0xa pair 0x06d3..0x06dd;
 *   h = FarAlloc(0x14) seg1:0x402a 0x06de..0x06e5 -> [bp-6]; ladder
 *   0xe: BlockCopy(seg22:0x3c3)(this->+8, h) 0x06f7..0x070d (add
 *   sp,8); gInstCount dec 0x0710; ladder 6; this->+0x19/+0x1b = h
 *   0x0723..0x072d; [+0x18] = 1 0x072e..0x0735; fetch this->+0x19->
 *   +4/+6 pair -> this->+8/+0xa 0x0736..0x074f; vcall +0x60 (this,
 *   this->+8 pair) 0x0750..0x0769 (add sp,8); this->+0xc = +0x19->+8
 *   0x076c..0x077c; [+0x1d] -> Release2(seg2:0xab9) 0x077e..0x0798.
 * fn13 [0x07a9,0x08a3) 250 B - PropRegion(this, r LONG): CHK(8);
 *   the four corner fetches (+0x14, +0x14++0x10, +0x12, +0x12++0x0e)
 *   -> [bp-0xa]/[bp-6]/[bp-8]/[bp-4] 0x07bb..0x07f0; this->+0x19 = r
 *   0x07f1..0x07fc; RectCopy(seg1:0x47eb)(ss:&[bp-0xa], 8) 0x07fd..
 *   0x080a (the ss: source form); ClipApply(seg22:0x548)(this->+0x19,
 *   rect, rect) 0x080a..0x081a (add sp,0xc); [+0x18] = 0 0x081d..
 *   0x0824; +0x19->+4/+6 -> +8/+0xa 0x0825..0x083e; vcall +0x60
 *   (this, +8 pair) 0x083f..0x0858; +0xc = +0x19->+8 0x085b..0x086c;
 *   [+0x1d] -> Release2(seg2:0xab9) 0x0877..0x0887 else
 *   Release2(seg2:0xa43) 0x0889..0x0894. NON-EH body (fn12 carries
 *   the TU's ladder).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern void       far BlockCopy22(void far *a, void far *b);
                             /* seg22:0x03c3 */
extern void       far ClipApply22(void far *h, void far *r1,
                                  void far *r2);
                             /* seg22:0x0548 (add sp,0xc) */
extern void       far RectCopy1(void far *src, WORD n);
                             /* seg1:0x47eb (ss: source) */
extern void       far ReleaseShow2(void far *h);
                             /* seg2:0x0ab9 */
extern void       far ReleaseHide2(void far *h);
                             /* seg2:0x0a43 */
#define DG_2396 ((void far *)0x2396L)  /* ds:0x2396 */
#define gInstCount (*(LONG near *)0x10)

void far PropLoad(void far *p)
{
    void far *h;                        /* [bp-6] */
    LONG tally;                         /* [bp-0x18] */

    *(WORD far *)((char far *)p + 0xc)
        = (WORD)(unsigned long)
        ((void far * far(*)(WORD, WORD, WORD, LONG, void far *))
         *(void far * far *)((char far *)ApiVtbl() + 0x148))(
            *(WORD far *)((char far *)p + 0x16),
            *(WORD far *)((char far *)p + 0x10),
            *(WORD far *)((char far *)p + 0x0e),
            0L, DG_2396);               /* 0x069c */
    h = FarAlloc(0x14);                 /* 0x06de */
    if (h != (void far *)0L) {
        BlockCopy22(*(void far * far *)((char far *)p + 8), h);
                                        /* 0x0702 */
        gInstCount -= 1;          /* 0x0710 */
    }
    *(void far * far *)((char far *)p + 0x19) = h;    /* 0x0723 */
    *(BYTE far *)((char far *)p + 0x18) = 1;          /* 0x072e */
    *(void far * far *)((char far *)p + 8) =
        *(void far * far *)
        ((char far *)*(void far * far *)((char far *)p + 0x19) + 4);
                                        /* 0x0736 */
    ((void far * far(*)(void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x60))(
        p, *(void far * far *)((char far *)p + 8));   /* 0x0761 */
    *(WORD far *)((char far *)p + 0xc)
        = *(WORD far *)
        ((char far *)*(void far * far *)((char far *)p + 0x19) + 8);
    if (*(BYTE far *)((char far *)p + 0x1d))      /* 0x0781 */
        ReleaseShow2(*(void far * far *)((char far *)p + 0x19));
}

void far PropRegion(void far *p, void far *r)
{
    WORD x1;                            /* [bp-0xa] */
    WORD x2;                            /* [bp-6] */
    WORD y1;                            /* [bp-8] */
    WORD y2;                            /* [bp-4] */

    x1 = *(WORD far *)((char far *)p + 0x14);     /* 0x07be */
    x2 = *(WORD far *)((char far *)p + 0x14)
       + *(WORD far *)((char far *)p + 0x10);     /* 0x07c8 */
    y1 = *(WORD far *)((char far *)p + 0x12);     /* 0x07d9 */
    y2 = *(WORD far *)((char far *)p + 0x12)
       + *(WORD far *)((char far *)p + 0x0e);     /* 0x07e3 */
    *(void far * far *)((char far *)p + 0x19) = r;    /* 0x07f4 */
    RectCopy1((void far *)&x1, 8);      /* 0x0802 ss: source */
    ClipApply22(*(void far * far *)((char far *)p + 0x19),
        (void far *)&x1, (void far *)&x1);        /* 0x0811 */
    *(BYTE far *)((char far *)p + 0x18) = 0;      /* 0x0820 */
    *(void far * far *)((char far *)p + 8) =
        *(void far * far *)
        ((char far *)*(void far * far *)((char far *)p + 0x19) + 4);
                                        /* 0x0828 */
    ((void far * far(*)(void far *, void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x60))(
        p, *(void far * far *)((char far *)p + 8));   /* 0x0850 */
    *(WORD far *)((char far *)p + 0xc)
        = *(WORD far *)
        ((char far *)*(void far * far *)((char far *)p + 0x19) + 8);
    if (*(BYTE far *)((char far *)p + 0x1d))      /* 0x0870 */
        ReleaseShow2(*(void far * far *)((char far *)p + 0x19));
    else
        ReleaseHide2(*(void far * far *)((char far *)p + 0x19));
}
