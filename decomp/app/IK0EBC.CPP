/*
 * IK0EBC.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0ebc - the position
 * record trio (fns 36-38)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn36 [0x0ebc,0x0f29) 109 B - PosNew(this LONG): null -> FarAlloc
 *   (0xa) seg1:0x402a 0x0ed4..0x0edb (je 0xf19); Init29(seg29:0x18d0)
 *   0x0ee8..0x0ef3; vt pair {0x1008, sel(seg33-self - SEG fixup
 *   0x21:0x1000 + literal 0x1008)} 0x0ef6..0x0f03; this->+4 = 0xffff
 *   (word) 0x0f04..0x0f0c; this->+6 = 0 dword 0x0f0d..0x0f18;
 *   gInstCount inc 0x0f19. NON-EH.
 * fn37 [0x0f29,0x0f82) 89 B - PosFree(this, flag): si=flag;
 *   gInstCount dec 0x0f3e; null skip (74 32); vt reset {0x1008, sel}
 *   0x0f4b..0x0f58; Drop(seg29:0x191a)(this, 0) 0x0f59..0x0f66 (add
 *   sp,6); test si,1 -> FarFree seg1:0x3f8a 0x06f..0x07a. NON-EH.
 * fn38 [0x0f82,0x1000) 126 B - PosLoad(this, x WORD): CHK(0); null ->
 *   FarAlloc(0xa) 0x0f9a..0x0fa1 (je 0xff0); Init29 0x0fae..0x0fb9;
 *   vt pair {0x1008, sel} 0x0fbc..0x0fc9; this->+4 = x 0x0fca..0x0fd3;
 *   q = Fetch(seg48:0x105f)(x, 0) 0x0fd4..0x0fe2 (add sp,4) ->
 *   this->+6 dword 0x0fe5..0x0fec; gInstCount inc 0x0ff0. NON-EH.
 *   (decomp FUN_1100_0f82.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far SubInit29(void far *p);
                             /* seg29:0x18d0 */
extern void       far SubDrop29(void far *p, WORD flag);
                             /* seg29:0x191a */
extern LONG       far Fetch48(WORD x, WORD flag);
                             /* seg48:0x105f */

#define gInstCount (*(LONG near *)0x10)
#define POS_VT     ((void far *)0x1008L)  /* = seg33:0x1008 (SELF) */

void far * far PosNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0xa);              /* 0x0ed4 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SubInit29(p);                       /* 0x0ee8 */
    *(void far * far *)p = POS_VT;      /* 0x0ef6 vt pair */
    *(WORD far *)((char far *)p + 4) = 0xffff;    /* 0x0f04 */
    *(LONG far *)((char far *)p + 6) = 0;         /* 0x0f0d */
    gInstCount += 1;                    /* 0x0f19 */
    return p;
}

void far PosFree(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x0f3e */
    if (p == (void far *)0L)            /* 0x0f44 */
        return;
    *(void far * far *)p = POS_VT;      /* 0x0f4b */
    SubDrop29(p, 0);                    /* 0x0f59 */
    if (f & 1)                          /* 0x0f69 */
        FarFree(p);                     /* 0x06f */
}

void far * far PosLoad(LONG thisp, WORD x)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0xa);              /* 0x0f9a */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SubInit29(p);                       /* 0x0fae */
    *(void far * far *)p = POS_VT;      /* 0x0fbc vt pair */
    *(WORD far *)((char far *)p + 4) = x;         /* 0x0fca */
    *(LONG far *)((char far *)p + 6) = Fetch48(x, 0);  /* 0x0fd4 */
    gInstCount += 1;                    /* 0x0ff0 */
    return p;
}
