/*
 * ID049E.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x049e - the text-cache
 * ctor/dtor pair (fns 16-17; decomp-def prologues)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn16 [0x049e,0x0504) 102 B - TextNew(this LONG): null -> FarAlloc
 *   (0x36) seg1:0x402a 0x04b6..0x04bd (je 0x4f4); Init29(seg29:0x18d0)
 *   0x04ca..0x04d5; vt pair {0x642, sel(seg33-self - the SEG fixup
 *   0x21:0x63a + literal 0x642 - ord 33's OWN vt table inside run
 *   [0x063a,0x06da))} 0x04d8..0x04e5; Fill(seg33:0x55d = SELF fn18)
 *   (this) 0x04e6..0x04f1; gInstCount inc 0x04f4. NON-EH.
 *   (decomp FUN_1100_049e.)
 * fn17 [0x0504,0x055d) 89 B - TextFree(this, flag): si=flag;
 *   gInstCount dec 0x0519; null skip (74 32); vt reset {0x642, sel}
 *   0x0526..0x0533; Drop(seg29:0x191a)(this, 0) 0x0534..0x0541 (add
 *   sp,6); test si,1 -> FarFree seg1:0x3f8a 0x054a..0x0555. NON-EH.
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
extern void       far TextFill(void far *p);
                             /* SELF:0x055d (fn18) */

#define gInstCount (*(LONG near *)0x10)
#define TEXT_VT    ((void far *)0x642L)   /* = seg33:0x0642 (SELF) */

void far * far TextNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x36);             /* 0x04b6 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SubInit29(p);                       /* 0x04ca */
    *(void far * far *)p = TEXT_VT;     /* 0x04d8 vt pair */
    TextFill(p);                        /* 0x04e6 */
    gInstCount += 1;                    /* 0x04f4 */
    return p;
}

void far TextFree(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x0519 */
    if (p == (void far *)0L)            /* 0x051f */
        return;
    *(void far * far *)p = TEXT_VT;     /* 0x0526 */
    SubDrop29(p, 0);                    /* 0x0534 */
    if (f & 1)                          /* 0x0544 */
        FarFree(p);                     /* 0x054a */
}
