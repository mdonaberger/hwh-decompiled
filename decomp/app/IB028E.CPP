/*
 * IB028E.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x028e - the DynArray
 * ctor pair (fns 6-7; both decomp-def prologues)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn06 [0x028e,0x02e6) 88 B - DANew(this LONG): null -> FarAlloc
 *   (0x10) seg1:0x402a 0x02a6..0x02ad (je 0x2d6); Init(seg5:0x6cc)
 *   (this) 0x02ba..0x02c5; vt pair {0x1968, sel(seg32:0x1960)}
 *   0x02c8..0x02d5; gInstCount inc 0x02d6. NON-EH.
 *   (decomp FUN_1100_028e.)
 * fn07 [0x02e6,0x0342) 92 B - DANewK(this LONG, key LONG): null ->
 *   FarAlloc(0x10) 0x02fe..0x0305 (je 0x332); InitK(seg5:0x75a)
 *   (this, key) 0x0312..0x0321 (add sp,8); vt pair {0x1968, sel}
 *   0x0324..0x0331; gInstCount inc 0x0332. NON-EH.
 *   (decomp FUN_1100_02e6-family; ord32 HH025C's ListNew33 target.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far DAInit5(void far *lst);
                             /* seg5:0x06cc */
extern void       far DAInitK5(void far *lst, LONG key);
                             /* seg5:0x075a */

#define gInstCount (*(LONG near *)0x10)
#define DA_VT      ((void far *)0x1968L)  /* = seg32:0x1968 (SELF pair) */

void far * far DANew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x02a6 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    DAInit5(p);                         /* 0x02ba */
    *(void far * far *)p = DA_VT;       /* 0x02c8 vt pair */
    gInstCount += 1;                    /* 0x02d6 */
    return p;
}

void far * far DANewK(LONG thisp, LONG key)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x02fe */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    DAInitK5(p, key);                   /* 0x0312 */
    *(void far * far *)p = DA_VT;       /* 0x0324 vt pair */
    gInstCount += 1;                    /* 0x0332 */
    return p;
}
