/*
 * OY0D16.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x0d16 - the stop pair +
 * move/flag/getter stubs + the measure fn TRUE 103 B (fns 10-16, decomp
 * defs at 0x0d16/0x0e01) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn10 [0x0d16,0x0e01) 235 B (decomp FUN_1170_0d16) - stop13(this_, n):
 *   q = this_+0x4b; APIVTBL es:[bx+0x34] call (0x0d4a les bx,[0x4f0c];
 *   push 0x3b9, [q+8]/[q+0xa]) add sp,6; [q+0xe] = 0 (0x0d54);
 *   Ord12Z(p+0x5a, 1) 0x0d66 (ord12:0x1a58 add sp,6); same p+0x64
 *   0x0d7a, p+0x6e 0x0d8e, p+0x78 0x0da2; LOOP si<6 (0x0da9-0x0dcf):
 *   ord13:0x0315 (add sp,6) on [p+si*4+0x9e]; LOOP si<7 (0x0dd1-0x0df7):
 *   same on [p+si*4+0x82].
 * fn11 [0x0e01,0x0f0b) 266 B (decomp FUN_1170_0e01) - stop11(this_, n):
 *   q = this_+0x4b; APIVTBL es:[bx+0x34] call (0x0e34; push 1) add
 *   sp,6; [q+0xe] = 0 (0x0e3e); Ord12Y2(p+0x5a) 0x0e4e (ord12:0x1b29
 *   add sp,4); same p+0x64 0x0e60, p+0x6e 0x0e72, p+0x78 0x0e84;
 *   LOOP si<6 (0x0e8b-0x0ec5): if [p+si*4+0x9e] nonzero:
 *   ord13:0x040f (add sp,4); LOOP si<7 (0x0ec7-0x0f01): same on
 *   [p+si*4+0x82].
 * fn12 [0x0f0b,0x0f34) 41 B - move(this_, dx, dy): [this_+0x10] += dx
 *   (0x0f22); [this_+0x12] += dy (0x0f2c). NON-EH.
 * fn13 [0x0f34,0x0f4b) 23 B - return-false stub (TWIN =ord28@0x1304
 *   family): mov al,0. NON-EH.
 * fn14 [0x0f4b,0x0f78) 45 B - relgate(this_, a, b): if
 *   [this_+0x14] == 1: Ord21Rel(a, b) 0x0f6d (ord21:0x035f add sp,4).
 * fn15 [0x0f78,0x0f8f) 23 B - return-false stub (TWIN, same family).
 * fn16 [0x0f8f,0x0ff6) TRUE 103 B (walk [0x0f8f,0x0fea) + 12-B tail
 *   [0x0fea,0x0ff6); ARTIFACT row: `e8 ca 08` call operand @0x0fe6
 *   swallowed; linear-decoded clean to the retf @0x0ff5) - measure(this_,
 *   n, di): push di; w = Ord44Get([this_+8]) 0x0fb4 (ord44:0x2a1c add
 *   sp,4); si += Ord47Fit(this_, n, w) 0x0fc4 call 0x105f add sp,8;
 *   si += Ord47Fit2(this_, n, di) 0x0fd5 call 0x18b3 add sp,6;
 *   si += Ord47Fit2(this_, n, di) again 0x0fe6 call 0x18b3 add sp,6;
 *   return si.
 * RUN [0x0b6c,0x0b88) 28 B b6bbde63 =ord26@0x0416 =ord30@0x03dd
 *   =ord34@0x11e1 (the shared 28-B cell class).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord12Z(void far *cell, WORD n);
                                        /* ord12:0x1a58 add sp,6 */
extern void  far Ord12Y2(void far *cell);       /* ord12:0x1b29 add sp,4 */
extern void  far S13Stop15b(void far *h, WORD n);
                                        /* ord13:0x0315 add sp,6 */
extern void  far S13Stop15c(void far *h, WORD n);
                                        /* ord13:0x040f add sp,4 */
extern void  far Ord21Rel(void far *a, void far *b);
                                        /* ord21:0x035f add sp,4 */
extern WORD  far Ord44Get(LONG h);      /* ord44:0x2a1c add sp,4 */
extern WORD  far Ord47Fit(void far *this_, void far *n, WORD w);
                                        /* ord47:0x105f */
extern WORD  far Ord47Fit2(void far *this_, void far *n, WORD w);
                                        /* ord47:0x18b3 */

#define DG_4f0c  (*(void far * near *)0x4f0c)   /* the APIVTBL */

void far Ord47Stop13(void far *this_, void far *n)
{
    WORD si;
    void far *q = (char far *)this_ + 0x4b; /* 0x0d2f add dx,0x4b */

    /* 0x0d38-0x0d4e: push 0x3b9; push [q+0xa]; push [q+8];
     * es:[bx+0x34] far call via [0x4f0c]; add sp,6 */
    *(BYTE far *)((char far *)q + 0xe) = 0; /* 0x0d54 */
    Ord12Z((char far *)this_ + 0x5a, 1);    /* 0x0d66 add sp,6 */
    Ord12Z((char far *)this_ + 0x64, 1);    /* 0x0d7a add sp,6 */
    Ord12Z((char far *)this_ + 0x6e, 1);    /* 0x0d8e add sp,6 */
    Ord12Z((char far *)this_ + 0x78, 1);    /* 0x0da2 add sp,6 */
    for (si = 0; si < 6; si++)              /* 0x0da9-0x0dcf */
        S13Stop15b(*(void far * far *)
            ((char far *)this_ + 0x9e + si * 4), 1);
    for (si = 0; si < 7; si++)              /* 0x0dd1-0x0df7 */
        S13Stop15b(*(void far * far *)
            ((char far *)this_ + 0x82 + si * 4), 1);
}

void far Ord47Stop11(void far *this_, void far *n)
{
    WORD si;
    void far *q = (char far *)this_ + 0x4b;

    /* 0x0e23-0x0e38: push 1; es:[bx+0x34] far call; add sp,6 */
    *(BYTE far *)((char far *)q + 0xe) = 0; /* 0x0e3e */
    Ord12Y2((char far *)this_ + 0x5a);      /* 0x0e4e add sp,4 */
    Ord12Y2((char far *)this_ + 0x64);      /* 0x0e60 add sp,4 */
    Ord12Y2((char far *)this_ + 0x6e);      /* 0x0e72 add sp,4 */
    Ord12Y2((char far *)this_ + 0x78);      /* 0x0e84 add sp,4 */
    for (si = 0; si < 6; si++) {            /* 0x0e8b-0x0ec5 */
        void far *h = *(void far * far *)
            ((char far *)this_ + 0x9e + si * 4);
        if (h != (void far *)0L)            /* 0x0e99 or ax,je */
            S13Stop15c(h, 0);               /* 0x0eba add sp,4 */
    }
    for (si = 0; si < 7; si++) {            /* 0x0ec7-0x0f01 */
        void far *h = *(void far * far *)
            ((char far *)this_ + 0x82 + si * 4);
        if (h != (void far *)0L)
            S13Stop15c(h, 0);               /* 0x0ef6 add sp,4 */
    }
}

void far Ord47Move12(void far *this_, WORD dx, WORD dy)
{
    *(WORD far *)((char far *)this_ + 0x10) += dx;  /* 0x0f22 */
    *(WORD far *)((char far *)this_ + 0x12) += dy;  /* 0x0f2c */
}

BYTE far Ord47False13(void)
{
    return 0;                               /* 0x0f45 mov al,0 */
}

void far Ord47RelGate14(void far *this_, void far *a, void far *b)
{
    if (*(WORD far *)((char far *)this_ + 0x14) == 1)
        Ord21Rel(a, b);                     /* 0x0f6d add sp,4 */
}

BYTE far Ord47False15(void)
{
    return 0;                               /* 0x0f89 mov al,0 */
}

WORD far Ord47Measure16(void far *this_, void far *n, WORD di)
{
    WORD w = di;                            /* 0x0fa2 */
    WORD si = 0;                            /* 0x0fa5 */

    w = Ord44Get(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x0fb4 add sp,4 */
    si += Ord47Fit(this_, n, w);             /* 0x0fc4 call 0x105f */
    si += Ord47Fit2(this_, n, di);           /* 0x0fd5 call 0x18b3 */
    si += Ord47Fit2(this_, n, di);           /* 0x0fe6 call 0x18b3 */
    return si;                              /* 0x0fe9-0x0ff5 */
}
