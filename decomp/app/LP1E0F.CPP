/*
 * LP1E0F.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1e0f - the aggregate
 * module (fns 57-59: the two si-summing walkers and the assert-first
 * measure)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn57 [0x1e0f,0x1ebc) 173 B - SumSelAll(this, w, dy): di = w;
 *   Fetch40Cad(this handle) 0x1e35 add sp,4 -> pair; Unk17(this,
 *   pair, dy, w) 0x1e45 (push cs near call 0xd84, add sp,0xa);
 *   si += ax; i-loop to +0x1c count 0x1ea3-0x1eaf: item = Fetch24
 *   (this+0x18, i) 0x1e6d add sp,8; [bp-0x12] = item->[+0x95 dword]
 *   0x1e84; Op11_098f(item, [bp-0x12], w, dy) 0x1e95 add sp,0xa;
 *   si += ax; return si. NON-EH.
 * fn58 [0x1ebc,0x1f74) 184 B - SumSelList(this, lst, w, dy): di =
 *   dy; Fetch40Cad(this handle) 0x1ee2 add sp,4; Unk17 0x1ef2 (push
 *   cs, add sp,0xa); i-loop over lst->[+4] count 0x1f5b-0x1f67:
 *   item = ListAddRaw24(lst, i) 0x1f17 add sp,8 (seg24:0x0f0e);
 *   pair = FindBy95(this, item) 0x1f27 (push cs near call 0x1814,
 *   add sp,8); [bp-0x12] = pair->[+0x95 dword] 0x1f3c; Op11_098f
 *   (pair, [bp-0x12], w, dy) 0x1f4d add sp,0xa; si += ax; return
 *   si. NON-EH.
 * fn59 [0x1f74,0x2000) 140 B - SumKeyed(this, key, w, dy): pair =
 *   FindBy95(this, key) 0x1f9a (push cs, add sp,8); assert if 0
 *   (ds:0x28d0) 0x1fb1; Fetch40Cad(this handle) 0x1fc6 add sp,4;
 *   Unk17 0x1fd6 (push cs, add sp,0xa); si += ax; Op11_098f(pair,
 *   pair->[+0x95 dword], w, dy) 0x1feb add sp,0xa; si += ax;
 *   return si. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */
extern void far * far Fetch24x(void far *arr, LONG idx);
                             /* seg24:0x0f0e (RG0F0E) add sp,8 */
extern void far * far Fetch40Cad(void far *handle);
                             /* seg40:0x0cad add sp,4 */
extern WORD       far Op11_098f(void far *a, void far *item, LONG idx,
                                WORD w);
                             /* seg11:0x098f add sp,0xa */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_28d0 ((void far *)0x28d0L)  /* ds:0x28d0 */

extern void      far ThingSetPos(void far *w, LONG key, WORD dx,
                                 WORD dy);
                             /* fn@0x0d84 (LJ0D84) - the landed spelling
                              * of the old "Unk17" target */
extern void far * far FindBy95(void far *w, LONG key);
                             /* fn42 (LM1814) - the landed spelling */

WORD far SumSelAll(void far *w, WORD a, WORD dy)
{
    WORD si = 0;                        /* 0x1e26 */
    LONG i;
    void far *pair, *item;

    pair = Fetch40Cad(*(void far * far *)((char far *)w + 8));
                                        /* 0x1e35 add sp,4 */
    ThingSetPos(w, *(LONG far *)&pair, dy, a);
                                        /* 0x1e45 push cs, add sp,0xa
                                         * (the definer is void - priced) */
    for (i = 0; *(LONG far *)((char far *)w + 0x1c) > i; i += 1L) {
                                        /* 0x1ea3-0x1eaf */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x1e6d */
        si += Op11_098f(item,
                        (void far *)(unsigned)
                        *(LONG far *)((char far *)item + 0x95),
                        a, dy);         /* 0x1e95 add sp,0xa */
    }
    return si;                          /* 0x1eb1 */
}

WORD far SumSelList(void far *w, void far *lst, WORD a, WORD dy)
{
    WORD si = 0;                        /* 0x1ed3 */
    LONG i = 0;
    void far *pair, *item;

    pair = Fetch40Cad(*(void far * far *)((char far *)w + 8));
                                        /* 0x1ee2 add sp,4 */
    ThingSetPos(w, *(LONG far *)&pair, dy, a);
                                        /* 0x1ef2 push cs, add sp,0xa */
    while (*(LONG far *)((char far *)lst + 4) > i) { /* 0x1f5b-0x1f67 */
        item = Fetch24x(lst, i);        /* 0x1f17 add sp,8 */
        pair = (void far *)FindBy95(w, (LONG)item);  /* 0x1f27 */
        si += Op11_098f(pair,
                        (void far *)(unsigned)
                        *(LONG far *)((char far *)pair + 0x95),
                        a, dy);         /* 0x1f4d add sp,0xa */
        i += 1L;                        /* 0x1f57 */
    }
    return si;                          /* 0x1f69 */
}

WORD far SumKeyed(void far *w, LONG key, WORD a, WORD dy)
{
    WORD si = 0;                        /* 0x1f8b */
    void far *pair, *cad;

    pair = (void far *)FindBy95(w, key);             /* 0x1f9a */
    if (pair == (void far *)0L)         /* 0x1fa6 */
        ErrAssert29(DG_28d0);           /* 0x1fb1 */
    cad = Fetch40Cad(*(void far * far *)((char far *)w + 8));
                                        /* 0x1fc6 add sp,4 */
    ThingSetPos(w, *(LONG far *)&cad, dy, a);
                                        /* 0x1fd6 push cs, add sp,0xa */
    si += Op11_098f(pair,
                    (void far *)(unsigned)
                    *(LONG far *)((char far *)pair + 0x95),
                    a, dy);             /* 0x1feb add sp,0xa */
    return si;                          /* 0x1ff5 */
}
