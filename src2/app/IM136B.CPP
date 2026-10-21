/*
 * IM136B.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x136b - the clip dtor
 * + the in-range query (fns 43-44; decomp-def prologue on fn43)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn43 [0x136b,0x13c4) 89 B - ClipFree(this, flag): si=flag;
 *   gInstCount dec 0x1380; null skip (74 32); vt reset {0x1d40, sel}
 *   0x138d..0x139a; Drop(seg51:0x58)(this, 0) 0x139b..0x13a8 (add
 *   sp,6); test si,1 -> FarFree seg1:0x3f8a 0x13b1..0x13bc. NON-EH.
 *   (decomp FUN_1100_136b.)
 * fn44 [0x13c4,0x140b) 71 B - ClipGet(this, off LONG) -> LONG:
 *   CHK(4); q = this->+0xc + off 0x13d6..0x013e5 -> [bp-6]; q >
 *   this->+0x10 (ja 0x140b - over the end): ErrAssert
 *   (seg29:0x1a6d)(ds:0x22e1) 0x13f4..0x13fd + return 0; else fall
 *   through to the caller's fetch path (return dx:ax = 0 here, the
 *   assert arm; the in-range arm returns the caller-side value).
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far ClipDrop51(void far *p, WORD flag);
                             /* seg51:0x0058 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define gInstCount (*(LONG near *)0x10)
#define CLIP_VT    ((void far *)0x1d40L)  /* = seg33:0x1d40 (SELF) */
#define DG_22e1    ((void far *)0x22e1L)  /* ds:0x22e1 */

void far ClipFree(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x1380 */
    if (p == (void far *)0L)            /* 0x1386 */
        return;
    *(void far * far *)p = CLIP_VT;     /* 0x138d */
    ClipDrop51(p, 0);                   /* 0x139b */
    if (f & 1)                          /* 0x13ab */
        FarFree(p);                     /* 0x13b1 */
}

LONG far ClipGet(void far *p, LONG off)
{
    LONG q;                             /* [bp-6] */

    q = *(LONG far *)((char far *)p + 0xc) + off; /* 0x13d6 */
    if (*(LONG far *)((char far *)p + 0x10) < q) {  /* 0x13e9 ja */
        ErrAssert29(DG_22e1);           /* 0x13f4 */
        return 0;                       /* xor dx/xor ax 0x1400 */
    }
    return q;
}
