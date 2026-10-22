/*
 * OZ0FF6.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x0ff6 - the ord50
 * setter farm + the vt2 reset + the small getters (fns 17-22, decomp
 * def at 0x1087) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn17 [0x0ff6,0x1021) 43 B - set50(this_, n): push n; push [this_+6];
 *   push [this_+4] (the this_ handle dword); Ord50Set 0x1016 lcall
 *   ord50:0x1388 add sp,6 (the world-handle segment - the ord44 farm
 *   forward target). NON-EH.
 * fn18 [0x021,0x105f) 62 B - apivtbl2c(this_, n): w = n -> [bp-4];
 *   push w; push ord12:0x1dab (the 0xffff/0xffff cell); push
 *   [this_+0x46]; push [this_+0x44]; APIVTBL es:[bx+0x2c] call (0x1051
 *   les bx,[0x4f0c]) add sp,0xa (FIVE words). NON-EH.
 * fn19 [0x105f,0x1087) 40 B - fit(this_, n, w): push w; push this_;
 *   call fn18 0x107a call 0x1021 add sp,6; return ax = 1 (0x1080).
 * fn20 [0x1087,0x10ee) 103 B (decomp FUN_1170_1087) - reset18(this_, n)
 *   (frame 4): [this_+0x18] = [this_+0x1a] = 0 (0x109c-0x10ab); r =
 *   OrdFind42(0L) 0x10ba (ord42:0x1db5, push 0 + [this_+8]/[this_+0xa])
 *   -> [bp-6]; Xfer34(this_+0x1c, DGROUP 0x2cc6) 0x10d6 (ord34:0x10a6);
 *   Sel13b(this_) 0x10df call 0x1d5a; Sel15(this_) 0x10e4 call 0x154f.
 * fn21 [0x10ee,0x1113) 37 B - forward21(this_, n, w): push w; push n;
 *   push this_; call fn17 0x1109 call 0x0ff6 add sp,6. NON-EH.
 * fn22 [0x1113,0x114c) 57 B - ping43(this_, n): push [this_+0x2c];
 *   push this_+0x1c; push [this_+8]/[this_+0xa]; Ord43Ping2 0x1141 lcall
 *   ord43:0x08ce add sp,0xa (FIVE words). NON-EH.
 * RUN [0x0fea,0x0ff6) 12 B = fn16 tail (ARTIFACT continuation).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord50Set(WORD h, void far *item, WORD n);
                                        /* ord50:0x1388 add sp,6 */
extern void  far Api2c(WORD w, LONG cell, WORD lo, WORD hi);
                                        /* APIVTBL es:[bx+0x2c] call */
extern void  far Ord12Cell2(WORD celllo, WORD cellhi);
                                        /* ord12:0x1dab dword cell */
extern void far * far OrdFind42(LONG zero);
                                        /* ord42:0x1db5 add sp,8 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void  far Ord47Sel13b(void far *this_);  /* ord47:0x1d5a */
extern void  far Ord47Sel15(void far *this_);   /* ord47:0x154f */
extern void  far Ord43Ping2(void far *key, void far *dst, WORD c);
                                        /* ord43:0x08ce add sp,0xa */

void far Ord47Set50(void far *this_, void far *n)
{
    Ord50Set(*(WORD far *)((char far *)this_ + 4), n,
        *(WORD far *)((char far *)this_ + 6));
                                            /* 0x1016 add sp,6 */
}

void far Ord47Api2c18(void far *this_, WORD n)
{
    Ord12Cell2(0xffff, 0xffff);             /* 0x103d ord12:0x1dab */
    /* 0x1045-0x1055: push n; push [this_+0x46]/[this_+0x44];
     * es:[bx+0x2c] far call via [0x4f0c]; add sp,0xa */
}

WORD far Ord47Fit(void far *this_, void far *n, WORD w)
{
    Ord47Api2c18(this_, w);                  /* 0x107a call 0x1021 */
    return 1;                               /* 0x1080 mov ax,1 */
}

void far Ord47Reset18(void far *this_, void far *n)
{
    void far *r;                            /* [bp-6] */

    *(WORD far *)((char far *)this_ + 0x18) = 0;    /* 0x109c */
    *(WORD far *)((char far *)this_ + 0x1a) = 0;    /* 0x10a5 */
    r = OrdFind42(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x10ba add sp,8 */
    Xfer34((char far *)this_ + 0x1c, (LONG)(WORD)0x2cc6);
                                            /* 0x10d6 add sp,8 */
    Ord47Sel13b(this_);                      /* 0x10df call 0x1d5a */
    Ord47Sel15(this_);                       /* 0x10e4 call 0x154f */
}

void far Ord47Forward21(void far *this_, void far *n, WORD w)
{
    Ord47Set50(this_, n);                    /* 0x1109 call 0x0ff6 */
}

void far Ord47Ping43(void far *this_, void far *n)
{
    Ord43Ping2(*(void far * far *)((char far *)this_ + 8),
        (char far *)this_ + 0x1c,
        *(WORD far *)((char far *)this_ + 0x2c));
                                            /* 0x1141 add sp,0xa */
}
