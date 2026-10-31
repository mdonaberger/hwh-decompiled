/*
 * HZ1AED.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x1aed - the sub-cell
 * ctor (fn29, 231 B; the segment's last function)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn29 [0x1aed,0x1bd4) 231 B - SubCellNew(this LONG, n WORD):
 *   CHK(0x22); EH ON (cell [bp-0x18], states 6/0xe; the ax=seg32:
 *   0x19ac/bx=0x19cf pair + lcall seg55:0 0x1aff..0x1b09); null ->
 *   FarAlloc(0xc) seg1:0x402a 0x1b11..0x1b18 (je 0x1bba); Init
 *   (seg33:0xbe)(this, n LONG) 0x1b27..0x1b36 (add sp,8); vt pair
 *   {0x1978, sel(seg32-self)} 0x1b39..0x1b46; cb = n*16+4
 *   (shl ax,4; add 4 0x1b47..0x1b50); h = HAlloc(seg1:0x4080)(cb)
 *   0x1b50..0x1b56 -> [bp-6]; ladder 0xe: hinit(seg1:0x3cc8)(h,
 *   0x10, n, 0x215, seg9:0x348) 0x1b6b..0x1b88 (add sp,0x10); ladder
 *   6; this->+8 = h 0x1b98..0x1ba2; h == 0 -> ErrAssert
 *   (seg29:0x1a6d)(ds:0x2285) 0x1bae..0x1bb7; gInstCount inc
 *   0x1bba; return this.
 * EH band. (fn03's CastSubNew target.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far ListInit33(void far *p, LONG n);
                             /* seg33:0x00be */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void       far HInit1(void far *h, WORD a, WORD b, WORD c,
                             void far *lit);
                             /* seg1:0x3cc8 (add sp,0x10) */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define gInstCount (*(LONG near *)0x10)
#define CELL_VT    ((void far *)0x1978L)  /* = seg32:0x1978 (SELF) */
#define LIT_9348   ((void far *)0x348L)   /* = seg9:0x0348 */
#define DG_2285    ((void far *)0x2285L)  /* ds:0x2285 */

void far * far SubCellNew(LONG thisp, WORD n)
{
    void far *p = *(void far * far *)&thisp;
    void far *h;                        /* [bp-6] */

    if (p == (void far *)0L) {
        p = FarAlloc(0xc);              /* 0x1b11 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ListInit33(p, (LONG)n);             /* 0x1b27 */
    *(void far * far *)p = CELL_VT;     /* 0x1b39 vt pair */
    h = HAlloc1(((WORD)n << 4) + 4);    /* 0x1b50 */
    if (h != (void far *)0L)
        HInit1(h, 0x10, n, 0x215, LIT_9348);      /* 0x1b6b */
    *(void far * far *)((char far *)p + 8) = h;   /* 0x1b98 */
    if (h == (void far *)0L)            /* 0x1ba3 */
        ErrAssert29(DG_2285);           /* 0x1bae */
    gInstCount += 1;                    /* 0x1bba */
    return p;
}
