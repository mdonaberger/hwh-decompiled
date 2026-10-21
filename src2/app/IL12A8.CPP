/*
 * IL12A8.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x12a8 - the range-set
 * clip (fn42, 195 B; decomp-def prologue)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn42 [0x12a8,0x136b) 195 B - ClipSet(this, r LONG, lo LONG,
 *   hi LONG): null -> FarAlloc(0x14) seg1:0x402a 0x12c0..0x12c7 (je
 *   0x135b - 0f 84 85 00, the 386-branch row); Init(seg51:0x0)
 *   0x12d6..0x12e1; vt pair {0x1d40, sel(seg33-self - SEG fixup
 *   0x21:0x1d38 + literal 0x1d40)} 0x12e4..0x12f1; RANGE GUARD:
 *   hi < 0 (jl 0x1311 - the 7c 18 form) || r->+4 < hi (jb) ||
 *   lo < hi? no: hi >= lo fails (jge 0x131f) -> ErrAssert
 *   (seg29:0x1a6d)(ds:0x22bc) 0x1311..0x131a + exit; store:
 *   this->+8 = r 0x131f..0x132a; this->+0xc = lo 0x132b..0x0136;
 *   this->+0x10 = hi 0x0137..0x0142; this->+4 = hi - lo (the 66
 *   sub form) 0x1343..0x0135a; gInstCount inc 0x135b. NON-EH.
 *   (decomp FUN_1100_12a8.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define gInstCount (*(LONG near *)0x10)
#define CLIP_VT    ((void far *)0x1d40L)  /* = seg33:0x1d40 (SELF) */
#define DG_22bc    ((void far *)0x22bcL)  /* ds:0x22bc */

void far * far ClipSet(LONG thisp, LONG r, LONG lo, LONG hi)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x14);             /* 0x12c0 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x12d6 */
    *(void far * far *)p = CLIP_VT;     /* 0x12e4 vt pair */
    if (hi < 0                          /* 0x12f2 jl */
        || *(LONG far *)((char far *)&r + 4) < hi    /* 0x12f9 jb */
        || hi < lo) {                   /* 0x1307 jge-fail */
        ErrAssert29(DG_22bc);           /* 0x1311 */
        return p;
    }
    *(LONG far *)((char far *)p + 0x08) = r;      /* 0x131f */
    *(LONG far *)((char far *)p + 0x0c) = lo;     /* 0x132b */
    *(LONG far *)((char far *)p + 0x10) = hi;     /* 0x0137 */
    *(LONG far *)((char far *)p + 0x04) = hi - lo;  /* 0x1343 */
    gInstCount += 1;                    /* 0x135b */
    return p;
}
