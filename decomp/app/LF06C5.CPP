/*
 * LF06C5.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x06c5 - the band
 * module (fns 8-10: the sum, the palette-band switch, the triple
 * measure)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn8 [0x06c5,0x07bf) 250 B - SumRanges(this, lst, w, h): asserts
 *   lst->count <= this->count (ds:0x270d cell 0x06f1); two si-loops
 *   (66 movsx law): Fetch24(this+0x18, i) 0x0714/0x0782 add sp,8;
 *   Op11_098f(a, item, i or 0, w) 0x0751/0x079c add sp,0xa; di += ax;
 *   return di. NON-EH.
 * fn9 [0x07bf,0x098c) 461 B - SetBand(this, e [bp+a]) - the palette
 *   switch (the 0f843101 je FLAG row 0x084c): [bp-4] = 0; if e == 0:
 *   if +0x9a != 1: RsrcReload36(this+0x28, 1) 0x07f6 (ord36:0x0638);
 *   apiSlot34(this+0x3a handle, 1) 0x081d add sp,6; +0x3a->[0xe] = 0
 *   0x0827; +0x9a = 1 0x082f. else: if +0x9a == e->[0x2a] return
 *   [bp-4] 0x084c FLAG; apiSlot100(0, e->[0x2a]) 0x0861 add sp,4;
 *   apiSlot100(0, e->[0x2c]) 0x087a add sp,4; apiSlot100(2, +0x9a)
 *   0x0890 add sp,4; +0x9a = e->[0x2a] 0x08a6; RsrcReload36(this+
 *   0x28, +0x9a) 0x08be; apiSlot78(this+0x42 pair, 2) 0x08d6 add
 *   sp,4; ax -> apiSlotFc(ax) 0x08e2 add sp,4; apiSlot78 again
 *   0x08fb; ax -> apiSlot100(ax) 0x0907; si = e->[0x2c] 0x0916;
 *   apiSlotFc(0, si) 0x0921; apiSlotF0(si) 0x092e add sp,2;
 *   apiSlotF4(si) 0x093b add sp,2; [bp-a] = e->[0x2c] 0x094e;
 *   apiSlot34(this+0x3a handle, [bp-a], 0) 0x0972 add sp,6;
 *   +0x3a->[0xe] = 0 0x097c; return [bp-4]. NON-EH.
 * fn10 [0x098c,0x0a16) 138 B - Measure3(this, w, h, flag): si = 0;
 *   Fetch40C72(this handle) 0x09b1 add sp,4 -> pair; SumBands(this,
 *   pair, w, h) 0x09c1 (push cs near call 0x7bf, add sp,0xa); si +=
 *   ax; Fetch40C72(this->[+8]+8 pair... the +8/+a handle) 0x09d9;
 *   SumBands again 0x09e0 (call 0x6c5); Fetch40Cad(this handle)
 *   0x09f5 add sp,4; Unk17(this, pair, w, h) 0x0a06 (push cs near
 *   call 0xd84, add sp,0xa); si += ax; return si. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */
extern WORD       far Op11_098f(void far *a, void far *item, LONG idx,
                                WORD w);
                             /* seg11:0x098f add sp,0xa */
extern void       far RsrcReload36(void far *r, WORD mode);
                             /* seg36:0x0638 (LD0536) add sp,6 */

/* the [0x4f0c] APIVTBL slots (the RR0727 law) */
extern void       far apiSlot34(void far *handle, WORD a, WORD b);
                             /* es:[bx+0x34] add sp,6 */
extern void       far apiSlot78(void far *pair, WORD a);
                             /* es:[bx+0x78] add sp,4 */
extern void       far apiSlotF0(WORD a);
                             /* es:[bx+0xf0] add sp,2 */
extern void       far apiSlotF4(WORD a);
                             /* es:[bx+0xf4] add sp,2 */
extern void       far apiSlotFc(WORD a);
                             /* es:[bx+0xfc] add sp,4 */
extern void       far apiSlot100(WORD a, WORD b);
                             /* es:[bx+0x100] add sp,4 */

extern void far * far Fetch40C72(void far *handle);
                             /* seg40:0x0c72 add sp,4 */
extern void far * far Fetch40Cad(void far *handle);
                             /* seg40:0x0cad add sp,4 */

#define CS_GID   ((WORD)0x1120)      /* the push-cs VALUE (ord37 gid) */
extern void      far ThingSetPos(void far *w, LONG key, WORD dx,
                                 WORD dy);
                             /* fn@0x0d84 (LJ0D84) - the landed spelling
                              * of the old "Unk17" target */

WORD far SetBand(void far *w, void far *e, WORD cs);

#define DG_270d ((void far *)0x270dL)  /* ds:0x270d */

WORD far SumRanges(void far *w, void far *lst, WORD w2, WORD h)
{
    WORD di = 0;                        /* 0x06d9 */
    LONG i;
    void far *item;

    if (*(LONG far *)((char far *)lst + 4) >
        *(LONG far *)((char far *)w + 0x1c))         /* 0x06e6 */
        ErrAssert29(DG_270d);           /* 0x06f1 */
    for (i = 0; (LONG)*(WORD far *)((char far *)lst + 4) > i; i += 1L) {
                                        /* 0x075b-0x0767 */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x0714 */
        di += Op11_098f((void far *)w2, item, i, h);
                                        /* 0x0751 add sp,0xa */
    }
    for (i = 0; *(LONG far *)((char far *)w + 0x1c) > i; i += 1L) {
                                        /* 0x07a6-0x07b2 */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x0782 */
        di += Op11_098f((void far *)h, item, 0L, w2);
                                        /* 0x079c add sp,0xa */
    }
    return di;                          /* 0x07b4 */
}

WORD far SetBand(void far *w, void far *e, WORD cs)
{
    WORD r = 0;                         /* [bp-4] */
    (void)cs;                           /* [bp+0xe] the pushed-cs word */
    void far *rsrc;                     /* [bp-8] = this+0x3a */

    if ((char far *)e == (char far *)0L) {           /* 0x07d7 */
        if (*(WORD far *)((char far *)w + 0x9a) != 1) {/* 0x07e1 */
            RsrcReload36((char far *)w + 0x28, 1);   /* 0x07f6 */
            *(void far * far *)&rsrc = (char far *)w + 0x3a;
                                        /* 0x07fd-0x0809 */
            apiSlot34(*(void far * far *)((char far *)rsrc + 8), 1, 0);
                                        /* 0x081d add sp,6 */
            *(BYTE far *)((char far *)rsrc + 0xe) = 0;/* 0x0827 */
            *(WORD far *)((char far *)w + 0x9a) = 1; /* 0x082f */
        }
        return r;                       /* 0x0836 */
    }
    if (*(WORD far *)((char far *)w + 0x9a) ==
        *(WORD far *)((char far *)(*(void far * far *)((char far *)e + 6)) + 0x2a))
        return r;                       /* 0x084c FLAG je 0x981 */
    apiSlot100(0, *(WORD far *)
        ((char far *)(*(void far * far *)((char far *)e + 6)) + 0x2a));
                                        /* 0x0861 add sp,4 */
    apiSlot100(0, *(WORD far *)
        ((char far *)(*(void far * far *)((char far *)e + 6)) + 0x2c));
                                        /* 0x087a add sp,4 */
    apiSlot100(2, *(WORD far *)((char far *)w + 0x9a));
                                        /* 0x0890 add sp,4 */
    *(WORD far *)((char far *)w + 0x9a) =
        *(WORD far *)((char far *)(*(void far * far *)((char far *)e + 6)) + 0x2a);
                                        /* 0x08a6 */
    RsrcReload36((char far *)w + 0x28,
                 *(WORD far *)((char far *)w + 0x9a));/* 0x08be */
    apiSlot78(*(void far * far *)((char far *)w + 0x42), 2);
                                        /* 0x08d6 add sp,4 */
    apiSlotFc(0);                       /* 0x08e2 add sp,4 */
    apiSlot78(*(void far * far *)((char far *)w + 0x42), 2);
                                        /* 0x08fb add sp,4 */
    apiSlot100(0, 0);                   /* 0x0907 add sp,4 */
    {
        WORD si = *(WORD far *)
            ((char far *)(*(void far * far *)((char far *)e + 6)) + 0x2c);
        apiSlotFc(0);                   /* 0x0921 add sp,4 */
        apiSlotF0(si);                  /* 0x092e add sp,2 */
        apiSlotF4(si);                  /* 0x093b add sp,2 */
        r = si;                         /* 0x094e [bp-a] */
    }
    apiSlot34(*(void far * far *)((char far *)w + 0x3a + 8), r, 0);
                                        /* 0x0972 add sp,6 */
    *(BYTE far *)((char far *)w + 0x3a + 0xe) = 0;   /* 0x097c */
    return r;                           /* 0x0981 */
}

WORD far Measure3(void far *w, WORD w2, WORD h, WORD flag)
{
    WORD si = 0;                        /* 0x09a2 */
    void far *pair;

    pair = Fetch40C72(*(void far * far *)((char far *)w + 8));
                                        /* 0x09b1 add sp,4 */
    si += SetBand(w, pair, CS_GID);     /* 0x09c1 push cs, add sp,0xa */
    pair = Fetch40C72(*(void far * far *)((char far *)w + 8));
                                        /* 0x09d9 (the +8/+a handle) */
    si += SetBand(w, pair, CS_GID);     /* 0x09e0 push cs, add sp,0xa */
    pair = Fetch40Cad(*(void far * far *)((char far *)w + 8));
                                        /* 0x09f5 add sp,4 */
    ThingSetPos(w, *(LONG far *)&pair, w2, h);
                                        /* 0x0a06 push cs, add sp,0xa
                                         * (the definer is void; the
                                         * census si+=ax rides its ax
                                         * residue - priced) */
    return si;                          /* 0x0a0e */
}
