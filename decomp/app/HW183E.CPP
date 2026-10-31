/*
 * HW183E.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x183e - the sub-record
 * ctor / dtor / 41-B copy (fns 23-25)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn23 [0x17ce,0x183e) 112 B - SubNew(this LONG, a, b LONG):
 *   CHK(0); null -> FarAlloc(0xc) seg1:0x402a 0x17e6..0x17ed (je
 *   0x182e); Init29(seg29:0x18d0)(this) 0x17fa..0x1805; vt pair
 *   {0x1984, sel(seg32-self)} 0x1808..0x1815 (the SEG fixup
 *   0x20:0x197c + literal 0x1984); this->+4 = a dword 0x1816..0x1821;
 *   this->+8 = b dword 0x1822..0x182d; gInstCount inc 0x182e.
 *   NON-EH. (HS0D7B/HU14BB's SubFill23 near-call target.)
 * fn24 [0x183e,0x1897) 89 B - SubFree(this, flag): si=flag;
 *   gInstCount dec 0x1853; null skip (74 32); vt reset {0x1984, sel}
 *   0x1860..0x186d; Drop(seg29:0x191a)(this, 0) 0x186e..0x187b (add
 *   sp,6); test si,1 -> FarFree seg1:0x3f8a 0x1884..0x188f. NON-EH.
 * fn25 [0x1897,0x18c0) 41 B - KeyCopy(dst, src): ax = es:[bx+1]
 *   (the src's +1 word); [bp+6]->+1 = ax 0x18a8..0x18b5; return
 *   dst dx:ax. NON-EH. (HM07D1's CELL_LIT far-arg target
 *   seg32:0x1897.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far       FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void far       SubInit29(void far *p);
                             /* seg29:0x18d0 */
extern void far       SubDrop29(void far *p, WORD flag);
                             /* seg29:0x191a */

#define gInstCount (*(LONG near *)0x10)
#define SUB_VT     ((void far *)0x1984L)  /* = seg32:0x1984 (SELF) */

void far * far SubNew(LONG thisp, LONG a, LONG b)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0xc);              /* 0x17e6 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SubInit29(p);                       /* 0x17fa */
    *(void far * far *)p = SUB_VT;      /* 0x1808 vt pair */
    *(LONG far *)((char far *)p + 4) = a;         /* 0x1816 */
    *(LONG far *)((char far *)p + 8) = b;         /* 0x1822 */
    gInstCount += 1;                    /* 0x182e */
    return p;
}

void far SubFree(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x1853 */
    if (p == (void far *)0L)            /* 0x1859 */
        return;
    *(void far * far *)p = SUB_VT;      /* 0x1860 */
    SubDrop29(p, 0);                    /* 0x186e */
    if (f & 1)                          /* 0x187e */
        FarFree(p);                     /* 0x1884 */
}

void far * far KeyCopy(void far *dst, void far *src)
{
    *(WORD far *)((char far *)dst + 1) =
        *(WORD far *)((char far *)src + 1);       /* 0x18a8 */
    return dst;                         /* 0x18b6 */
}
