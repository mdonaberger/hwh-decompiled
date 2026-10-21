/*
 * IU1B5D.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x1b5d - the scroll
 * position setter + end test + text pair (fns 67-70; decomp-def
 * prologues on fns 67/70)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn67 [0x1b5d,0x1bf2) 149 B - SetPos(this, d LONG): CHK(0);
 *   q = this->+0x10 + d 0x1b6e..0x01b79; q > list->+4 (ja 0x1be2) or
 *   q <= 0 (jbe) -> ErrAssert (seg29:0x1a6d)(ds:0x235d) 0x1be2..
 *   0x1beb + return; store: this->+0x10 += d 0x1b9a..0x01ba5; clamp:
 *   this->+0x10 >= this->+0xc (jae skip) -> this->+0x10 = this->+0xc
 *   0x1bb8..0x01bc7; this->+4 = this->+0x10 - this->+0xc (the 66
 *   sub form) 0x1bc8..0x01bdf. NON-EH. (decomp FUN_1100_1b5d.)
 * fn68 [0x1bf2,0x1c24) 50 B - IsEnd(this, d LONG) -> WORD: CHK(0);
 *   this->+0xc + d == this->+0x10 -> 1 else 0 (jne 0x1c1e)
 *   0x1c03..0x01c1c. NON-EH.
 * fn69 [0x1c24,0x1ca0) 124 B - TextDupN(this) -> dx:ax: CHK(4);
 *   h = HAlloc(seg1:0x4080)(this->+4 + 1) 0x1c36..0x01c46 -> [bp-6];
 *   Copy(seg1:0xfb0)(h, list->+8 + this->+0xc : pair, this->+4)
 *   0x1c4d..0x01c7a (add sp,0xa); es:[h + this->+4] = 0 (the NUL
 *   byte, es-save form 0x1c7d..0x01c92); return h. NON-EH.
 * fn70 [0x1ca0,0x1d38) 152 B - ClipDup(this, src) -> dst: null ->
 *   FarAlloc(0x14) seg1:0x402a 0x1cb8..0x1cbf (je 0x1d28); Init
 *   (seg51:0x0) 0x1ccc..0x1cd7; vt pair {0x1d40, sel} 0x1cda..
 *   0x1ce7; the FOUR dword copy sweep (+4, +8, +0xc, +0x10)
 *   0x1ce8..0x01d27; gInstCount inc 0x1d28. NON-EH.
 *   (decomp FUN_1100_1ca0.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void       far Copy1(void far *dst, void far *src, WORD n);
                             /* seg1:0x0fb0 (add sp,0xa) */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define gInstCount (*(LONG near *)0x10)
#define CLIP_VT    ((void far *)0x1d40L)  /* = seg33:0x1d40 (SELF) */
#define DG_235d    ((void far *)0x235dL)  /* ds:0x235d */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#endif

void far SetPos(void far *thisp, LONG d)
{
    LONG q;                             /* [bp-6-ish reg] */
    void far *lst;

    lst = *(void far * far *)((char far *)thisp + 8);
    q = *(LONG far *)((char far *)thisp + 0x10) + d;  /* 0x1b6e */
    if (q > *(LONG far *)((char far *)lst + 4) || q <= 0) {
        ErrAssert29(DG_235d);           /* 0x1be2 */
        return;
    }
    *(LONG far *)((char far *)thisp + 0x10) += d;     /* 0x1b9a */
    if (*(LONG far *)((char far *)thisp + 0x10)
        < *(LONG far *)((char far *)thisp + 0xc))     /* 0x1bae */
        *(LONG far *)((char far *)thisp + 0x10) =
            *(LONG far *)((char far *)thisp + 0xc);   /* 0x1bb8 */
    *(LONG far *)((char far *)thisp + 4) =
        *(LONG far *)((char far *)thisp + 0x10)
        - *(LONG far *)((char far *)thisp + 0xc);     /* 0x1bc8 */
}

WORD far IsEnd(void far *thisp, LONG d)
{
    if (*(LONG far *)((char far *)thisp + 0xc) + d
        == *(LONG far *)((char far *)thisp + 0x10))
        return 1;                       /* 0x1c17 jne skip */
    return 0;
}

void far * far TextDupN(void far *thisp)
{
    void far *lst;
    void far *h;                        /* [bp-6] */

    lst = *(void far * far *)((char far *)thisp + 8);
    h = HAlloc1((WORD)(*(LONG far *)((char far *)thisp + 4) + 1));
                                        /* 0x1c36 */
    Copy1(h,
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        (WORD)*(LONG far *)((char far *)thisp + 4));  /* 0x1c4d */
    *(BYTE far *)((char far *)h
        + *(WORD far *)((char far *)thisp + 4)) = 0;  /* 0x1c7d */
    return h;
}

void far * far ClipDup(LONG thisp, void far *src)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x14);             /* 0x1cb8 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x1ccc */
    *(void far * far *)p = CLIP_VT;     /* 0x1cda vt pair */
    *(LONG far *)((char far *)p + 0x04) =
        *(LONG far *)((char far *)src + 0x04);    /* 0x1ce8 */
    *(LONG far *)((char far *)p + 0x08) =
        *(LONG far *)((char far *)src + 0x08);    /* 0x1cf8 */
    *(LONG far *)((char far *)p + 0x0c) =
        *(LONG far *)((char far *)src + 0x0c);    /* 0x1d08 */
    *(LONG far *)((char far *)p + 0x10) =
        *(LONG far *)((char far *)src + 0x10);    /* 0x1d18 */
    gInstCount += 1;                    /* 0x1d28 */
    return p;
}
