/*
 * JW0E42.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0e42 - TextListInit
 * (fn25, 250 B; decomp-def prologue - THE cell the Z-trio's
 * MenuEntryInitList/Key arms call as seg34:0x0e42)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn25 [0x0e42,0x0f3c) 250 B - TextListInit(this LONG, src LONG):
 *   null -> FarAlloc(0x10) seg1:0x402a 0x0e5a..0x0e61 (je 0xf2c -
 *   0f 84 bc 00, 386-branch); Init(seg51:0x0) 0x0e70..0x0e7b; vt
 *   pair {0x1de3, sel(seg34-self - SEG fixup 0x22:0x1ddb + literal
 *   0x1de3)} 0x0e7e..0x08eb; src == 0 (je 0xef4): +4 = 0, +0xc = 1,
 *   h = HAlloc(seg1:0x4080)(1) 0x0f0c..0x0f13 -> +8, *h = 0 (the
 *   NUL) 0x0f24..0x0f2b; else: n = Len(seg1:0xf52)(src)
 *   0x0e93..0x0e9e (movzx); +4 = n; +0xc = n+1; h = HAlloc(+0xc)
 *   0x0ebf..0x0ecb -> +8; Copy(seg1:0xf26)(h, src) 0x0ed9..0x0eef
 *   (add sp,8); gInstCount inc 0x0f2c. NON-EH.
 *   (decomp FUN_1108_0e42.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */
extern void far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */

#define gInstCount (*(LONG near *)0x10)
#define TXT_VT     ((void far *)0x1de3L)  /* = seg34:0x1de3 (SELF) */

void far * far TextListInit(LONG thisp, LONG src)
{
    void far *p = *(void far * far *)&thisp;
    void far *s = *(void far * far *)&src;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x0e5a */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x0e70 */
    *(void far * far *)p = TXT_VT;      /* 0x0e7e vt pair */
    if (s == (void far *)0L) {          /* 0x0e8c */
        *(LONG far *)((char far *)p + 4) = 0;     /* 0x0ef4 */
        *(LONG far *)((char far *)p + 0xc) = 1;   /* 0x0f00 */
        *(void far * far *)((char far *)p + 8) = HAlloc1(1);
        *(BYTE far *)
          *(void far * far *)((char far *)p + 8) = 0; /* 0x0f28 */
    } else {
        *(LONG far *)((char far *)p + 4) = (LONG)(WORD)Len1(s);
        *(LONG far *)((char far *)p + 0xc) =
            *(LONG far *)((char far *)p + 4) + 1;     /* 0x0eb0 */
        *(void far * far *)((char far *)p + 8) =
            HAlloc1((WORD)*(LONG far *)((char far *)p + 0xc));
                                        /* 0x0ec2 */
        Move1(*(void far * far *)((char far *)p + 8), s);
                                        /* 0x0ee6 */
    }
    gInstCount += 1;                    /* 0x0f2c */
    return p;
}
