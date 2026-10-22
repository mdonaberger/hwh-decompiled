/*
 * PQ0E6E.CPP - MAIN16.DLL gid 0x1188 ord 50 @ 0x0e6e - THE COMMAND
 * FARM: ~35 literal-sibling handlers (0x0d9c..0x1d87) + the top relays
 * (fns 8-39, decomp defs at 0x0e6e/0x1941) - EH cell DGROUP 0x2e8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord50.bin
 * (9128 B, NE file off 0x7aa00, 356 fixups), base 0x11880000.
 *
 * R2 2026-10-22 (cmpwin4 collapse pass): the ONE shared 163-B body is
 * REPLACED by the ~31 literal per-fn handlers per the fndump rows (the
 * RP0667 no-factoring law - the census keeps 133-263 B siblings, so
 * the render must keep 31 distinct bodies; a #define expands textually
 * so each expansion is its own body, NOT shared code):
 *   fn8  0x0e6e 403 B  the 13-slot register sweep (o48:1d80 head, the
 *        o16/o37/o4/o29/o47/o54 slot ladder x2, the [0x16]==1 sync,
 *        o40:1f09 tail)
 *   fn9  0x1001 139 B  the Ord40Get/Ord12/Ord49 chain + APIV 0x338 +
 *        the 0x2f52 stamp
 *   fn10 0x108c 135 B  the o17:0785/08af/09d3 3-way dispatch (mode
 *        0/1/2) + o10:12cd
 *   fn11 0x1113 210 B  cell 0x2f6a/0x2f97 + o37:10bd + o40 compare +
 *        o4:130d
 *   fn12/13   59 B  the bare o37:1348/13a1 one-lcalls (NO cell ops)
 *   fn14/15   69 B  the o51:03fc/041f probe + si==-1 guard +
 *        o37:13fa/1436
 *   fn16 0x12e5 163 B  0x2fb4/0x2fe1 + o37:098c + o4:0daa
 *   fn17 0x1388 145 B  the DEC-counter form (cell--, the <0 dtor
 *        0x2ffe + o40:1e2a)
 *   fn18 0x1419 175 B  0x302d/0x305a + o37:0d84 + o4:0f2b (the LONG
 *        arg rides as WORD HALVES - the owner-shapes class-4 law)
 *   fn19 0x14c8 136 B  0x3077/0x30a4 + o4:1274
 *   fn20 0x1550 263 B  the o29:1a6d guard + Ord40Get/Ord12/Ord49 +
 *        APIV 0x324/0x328 + the 0x310a/0x312a stamps + cell=1 + the
 *        0x313d tail
 *   fn21 0x1657 208 B  0x315a/0x3187 + o29:10ec + o54:0ab9 + o4:196a
 *        (the BYTE arg rides push ax)
 *   fn22-27 133-148 B  the o37 one-lcall family (0x31a4..0x3343
 *        cells; fn27 the 18-B o37:1254; fn28 the bare o37:1058)
 *   fn29 0x1a8e 205 B  0x3360/0x338d + o37:12bd + o40 compare +
 *        o4:166e
 *   fn30-33 136-142 B  the o37:11f1/1194/1137/1ace family
 *        (0x33aa..0x34b5 cells)
 *   fn34 0x1d87 179 B  the reset (o48:1dad x5, o37:1ba1, o54:0c0d,
 *        the 0x40-cell clear loop)
 *   fn35 0x1e3a/0x1e68 46 B pair  the o37:1996 / o54:0c9d relays
 *   fn35c 0x1e96 46 B  the cs-forward to fn29
 *   fn41 0x1ec4 71 B  the flag cs-select fn32/fn31
 *   fn36/37 165 B  0x34d2/0x34ff + 0x351c/0x3549 + o40 compare +
 *        o4:17bc/16b2
 *   fn38 0x2055 208 B  0x3566/0x3593 + o37:1ebc + o47:0f8f + o4:187e
 *   fn39 0x2125 175 B  0x35b0/0x35dd + o37:1f74 + o4:190b
 * ALL bodies re-les this per access (the -Z- form); every cell access
 * is this->[si*2+0x34]; every call result rides += ax.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord29StrDtor(void far *cell);  /* ord29:0x1963 add sp,4 */
extern void  far Ord29Stamp(void far *cell, WORD v);
                             /* ord29:0x1a98 add sp,6 */
extern void  far Ord29Guard(void far *cell);    /* ord29:0x1a6d add sp,4 */
extern void far * far Ord40Get2(void far *h);   /* ord40:0x0cad add sp,4 */
extern void  far Ord40Rel(void far *h, LONG i); /* ord40:0x1e2a add sp,8 */
extern void  far Ord42Sync2(void far *h);       /* ord42:0x3502 add sp,4 */
extern void  far Ord40Tail(void far *h);        /* ord40:0x1f09 add sp,4 */
extern void  far Ord48SwapW(void far *p, WORD a, WORD b);
                             /* ord48:0x1d80 add sp,6 */
extern void  far O16_08b1(void far *t, WORD w); /* ord16:0x08b1 add sp,6 */
extern void  far O16_08e1(void far *t, WORD w); /* ord16:0x08e1 add sp,6 */
extern WORD  far O16_063d(void far *t, WORD a, WORD b, WORD c);
                             /* ord16:0x063d add sp,0xa */
extern void  far O37_1c81(void far *t, WORD w); /* ord37:0x1c81 add sp,6 */
extern void  far O4_2790(void far *t, WORD w);  /* ord4:0x2790 add sp,6 */
extern void  far O29_0951(void far *t, WORD w); /* ord29:0x0951 add sp,6 */
extern void  far O47_0a60(void far *t, WORD w); /* ord47:0x0a60 add sp,6 */
extern void  far O54_0c38(void far *t, WORD w); /* ord54:0x0c38 add sp,6 */
extern void  far O37_1ccc(void far *t, WORD w); /* ord37:0x1ccc add sp,6 */
extern void  far O4_27c0(void far *t, WORD w);  /* ord4:0x27c0 add sp,6 */
extern void  far O29_0a51(void far *t, WORD w); /* ord29:0x0a51 add sp,6 */
extern void  far O47_0b88(void far *t, WORD w); /* ord47:0x0b88 add sp,6 */
extern void  far O54_0c60(void far *t, WORD w); /* ord54:0x0c60 add sp,6 */
extern void far * far Ord12Q(void far *p);      /* ord12:0x07c7 add sp,4 */
extern void far * far Ord49Q(void far *p);      /* ord49:0x0ffc add sp,4 */
extern WORD  far O17_0785(void far *t, WORD a, WORD b);
                             /* ord17:0x0785 add sp,8 */
extern WORD  far O17_08af(void far *t, WORD a, WORD b);
                             /* ord17:0x08af add sp,8 */
extern WORD  far O17_09d3(void far *t, WORD a, WORD b);
                             /* ord17:0x09d3 add sp,8 */
extern void  far O10_12cd(WORD a, WORD b);      /* ord10:0x12cd add sp,4 */
extern void  far O51_03fc(void);                /* ord51:0x03fc */
extern void  far O51_041f(void);                /* ord51:0x041f */
extern WORD  far O37_10bd(void far *t, WORD a, WORD b, WORD c, WORD d);
                             /* ord37:0x10bd add sp,0xe */
extern WORD  far O37_1348(void far *t, WORD w); /* add sp,6 */
extern WORD  far O37_13a1(void far *t, WORD w); /* add sp,6 */
extern WORD  far O37_13fa(void far *t, WORD w); /* add sp,6 */
extern WORD  far O37_1436(void far *t, WORD w); /* add sp,6 */
extern WORD  far O37_098c(void far *t, WORD w); /* add sp,6 */
extern WORD  far O4_0daa(void far *t, WORD w);  /* add sp,6 */
extern WORD  far O37_0d84(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O4_0f2b(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O4_1274(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O29_10ec(void far *t, BYTE b, WORD c);
                             /* ord29:0x10ec add sp,8 */
extern WORD  far O54_0ab9(void far *t, BYTE b, WORD c);
                             /* ord54:0x0ab9 add sp,8 */
extern WORD  far O4_196a(void far *t, BYTE b, WORD c);
                             /* ord4:0x196a add sp,8 */
extern WORD  far O37_189b(void far *t, WORD a, WORD b);
                             /* add sp,8 */
extern WORD  far O37_194d(void far *t, WORD a, WORD b);
                             /* add sp,8 */
extern WORD  far O54_0a20(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_19c6(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_1254(void far *t, WORD a, WORD b, WORD c, WORD d,
                          WORD e);
                             /* add sp,0x12 */
extern WORD  far O37_1058(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_12bd(void far *t, WORD a, WORD b, WORD c, WORD d);
                             /* add sp,0xc */
extern WORD  far O4_166e(void far *t, WORD a, WORD b);
                             /* add sp,8 */
extern WORD  far O37_11f1(void far *t, WORD a, WORD b, WORD c, WORD d);
                             /* add sp,0xe */
extern WORD  far O37_1194(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_1137(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_1ace(void far *t, WORD a, WORD b, WORD c, WORD d);
                             /* add sp,0xe */
extern void  far O48_1dad(void far *t);         /* ord48:0x1dad add sp,4 */
extern WORD  far O37_1ba1(void far *t);         /* ord37:0x1ba1 add sp,4 */
extern void  far O54_0c0d(void far *t);         /* ord54:0x0c0d add sp,4 */
extern WORD  far O37_1996(void far *t, WORD a, WORD b);  /* add sp,8 */
extern WORD  far O54_0c9d(void far *t, WORD a, WORD b);  /* add sp,8 */
extern WORD  far O4_130d(void far *t, WORD a, WORD b, WORD c);
                             /* ord4:0x130d add sp,0xa */
extern WORD  far O4_17bc(void far *t, WORD a, WORD b, WORD c);
                             /* ord4:0x17bc add sp,0xa */
extern WORD  far O4_16b2(void far *t, WORD a, WORD b, WORD c);
                             /* ord4:0x16b2 add sp,0xa */
extern WORD  far O37_1ebc(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O47_0f8f(void far *t, WORD w); /* add sp,6 */
extern WORD  far O4_187e(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O37_1f74(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */
extern WORD  far O4_190b(void far *t, WORD a, WORD b, WORD c);
                             /* add sp,0xa */

/* the APIV table ([0x4f0c]) slot views (es:[bx+N] fn ptrs): */
typedef struct { BYTE p0[0x324];
    WORD (far *s324)(LONG h, void far *q, WORD v);
    WORD (far *s328)(WORD v, void far *q);
    BYTE p3[0xc];
    WORD (far *s338)(WORD v, void far *q);
} APIVF;

/* the farm idioms (each expansion is a LITERAL body - no factoring):
 * this->[si*2+0x34] re-les this per access (the -Z- form). */
#define FARMCELL(this_, si) \
    (*(WORD far *)((char far *)(this_) + (WORD)(si) * 2 + 0x34))
#define FARMCHK(this_, si, hcell) \
    if (FARMCELL(this_, si) != 0) { \
        Ord29StrDtor((void far *)(hcell)); \
        FARMCELL(this_, si) = 0; \
    }
#define FARMTAIL(this_, si, tcell) \
    if (FARMCELL(this_, si) == 0) \
        Ord29StrDtor((void far *)(tcell));
#define TBL(this_, off) (*(void far * far *)((char far *)(this_) + (off)))

/* ---- fn8 0x0e6e 403 B: the 13-slot register sweep ---- */
void far Ord50Register8(void far *this_, WORD a, WORD b)
{
    Ord48SwapW((char far *)this_ + 8, a, b);
                                        /* 0x0e88 add sp,6 */
    O51_03fc();                         /* 0x0e90 */
    O16_08b1(TBL(this_, 0x18),
        *(WORD far *)((char far *)this_ + 0x14));
                                        /* 0x0ea7 add sp,6 */
    O37_1c81(TBL(this_, 0x1c),
        *(WORD far *)((char far *)this_ + 0x14));
                                        /* 0x0ec1 */
    O4_2790(TBL(this_, 0x20),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0edb */
    O29_0951(TBL(this_, 0x28),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0ef5 */
    O47_0a60(TBL(this_, 0x2c),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f0f */
    O54_0c38(TBL(this_, 0x30),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f29 */
    O16_08e1(TBL(this_, 0x18),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f43 */
    O37_1ccc(TBL(this_, 0x1c),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f5d */
    O4_27c0(TBL(this_, 0x20),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f77 */
    O29_0a51(TBL(this_, 0x28),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0f91 */
    O47_0b88(TBL(this_, 0x2c),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0fab */
    O54_0c60(TBL(this_, 0x30),
        *(WORD far *)((char far *)this_ + 0x14)); /* 0x0fc5 */
    if (*(WORD far *)((char far *)this_ + 0x16) == 1)
        Ord42Sync2(TBL(this_, 8));      /* 0x0fe2 add sp,4 */
    Ord40Tail(TBL(this_, 8));           /* 0x0ff5 add sp,4 */
}

/* ---- fn9 0x1001 139 B ---- */
void far Ord50Watch9(void far *this_)
{
    void far *r;                        /* [bp-8] */
    void far *q;                        /* [-0xc] */
    void far *w;                        /* [-0x10] */
    WORD v;                             /* [-0x12] */
    WORD res;                           /* [-4] */

    r = Ord40Get2(TBL(this_, 8));       /* 0x101e add sp,4 */
    q = Ord12Q(r);                      /* 0x1032 add sp,4 */
    w = Ord49Q(q);                      /* 0x1046 add sp,4 */
    v = *(WORD far *)((char far *)r + 0x15);
                                        /* 0x1057 */
    res = ((APIVF far *)*(void far * near *)0x4f0c)->s338(
        v, w);                          /* 0x106b add sp,6 */
    Ord29Stamp((void far *)0x2f52L, res);         /* 0x107d add sp,6 */
}

/* ---- fn10 0x108c 135 B: the 3-way o17 dispatch ---- */
void far Ord50View10(void far *this_, WORD a, WORD b, WORD mode)
{
    if (mode == 0)                      /* 0x109d */
        O17_0785(TBL(this_, 0x24), b, a);         /* 0x10c1 add sp,8 */
    else if (mode == 1)
        O17_08af(TBL(this_, 0x24), b, a);         /* 0x10dd */
    else if (mode == 2)
        O17_09d3(TBL(this_, 0x24), b, a);         /* 0x10f8 */
    O10_12cd(b, a);                     /* 0x1108 add sp,4 */
}

/* ---- fn11 0x1113 210 B ---- */
void far Ord50Cmd11(void far *this_, LONG a, LONG b, WORD mode)
{
    WORD si = mode;
    void far *r;

    FARMCHK(this_, si, 0x2f6a);
    FARMCELL(this_, si) +=
        O37_10bd(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1],
            *(WORD far *)&b, si);       /* 0x116b add sp,0xe */
    r = Ord40Get2(TBL(this_, 8));       /* 0x118b add sp,4 */
    if (r == (void far *)(unsigned long)b) {      /* 0x1193/0x1198 */
        FARMCELL(this_, si) +=
            O4_130d(TBL(this_, 0x20),
                *(WORD far *)&b, ((WORD far *)&b)[1],
                si);                    /* 0x11af add sp,0xa */
    }
    FARMTAIL(this_, si, 0x2f97);
}

/* ---- fn12 0x11e5 / fn13 0x1220 59 B ---- */
void far Ord50Bare12(void far *this_, WORD mode)
{
    WORD si = mode;
    FARMCELL(this_, si) += O37_1348(TBL(this_, 0x1c), si);
                                        /* 0x1206 add sp,6 */
}
void far Ord50Bare13(void far *this_, WORD mode)
{
    WORD si = mode;
    FARMCELL(this_, si) += O37_13a1(TBL(this_, 0x1c), si);
                                        /* 0x1241 */
}

/* ---- fn14 0x125b / fn15 0x12a0 69 B ---- */
void far Ord50Pick14(void far *this_, WORD mode)
{
    WORD si = mode;
    O51_03fc();                         /* 0x1270 */
    if (si != (WORD)-1) {               /* 0x1275 */
        FARMCELL(this_, si) += O37_13fa(TBL(this_, 0x1c), si);
                                        /* 0x1286 add sp,6 */
    }
}
void far Ord50Pick15(void far *this_, WORD mode)
{
    WORD si = mode;
    O51_041f();                         /* 0x12b5 */
    if (si != (WORD)-1) {
        FARMCELL(this_, si) += O37_1436(TBL(this_, 0x1c), si);
                                        /* 0x12cc */
    }
}

/* ---- fn16 0x12e5 163 B ---- */
void far Ord50Cmd16(void far *this_, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x2fb4);
    FARMCELL(this_, si) += O37_098c(TBL(this_, 0x1c), si);
                                        /* 0x1331 add sp,6 */
    FARMCELL(this_, si) += O4_0daa(TBL(this_, 0x20), si);
                                        /* 0x1352 add sp,6 */
    FARMTAIL(this_, si, 0x2fe1);
}

/* ---- fn17 0x1388 145 B: the DEC-counter form ---- */
void far Ord50Drop17(void far *this_, WORD mode)
{
    WORD si = mode;
    FARMCELL(this_, si) -= 1;           /* 0x13a6 dec */
    if (FARMCELL(this_, si) > 0)        /* 0x13b3 jg */
        return;                         /* 0x1414 */
    if (FARMCELL(this_, si) < 0) {      /* 0x13c8 jge */
        if (TBL(this_, 8) != (void far *)0L)      /* 0x13d3 */
            Ord29StrDtor((void far *)0x2ffeL);
        FARMCELL(this_, si) = 0;        /* 0x13ea */
    }
    if (TBL(this_, 8) != (void far *)0L)          /* 0x13f9 */
        Ord40Rel(TBL(this_, 8), (LONG)(int)si);   /* 0x140c add sp,8 */
}

/* ---- fn18 0x1419 175 B ---- */
void far Ord50Cmd18(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x302d);
    FARMCELL(this_, si) +=
        O37_0d84(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x146b add sp,0xa */
    FARMCELL(this_, si) +=
        O4_0f2b(TBL(this_, 0x20),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1492 */
    FARMTAIL(this_, si, 0x305a);
}

/* ---- fn19 0x14c8 136 B ---- */
void far Ord50Cmd19(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3077);
    FARMCELL(this_, si) +=
        O4_1274(TBL(this_, 0x20),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x151a add sp,0xa */
    FARMTAIL(this_, si, 0x30a4);
}

/* ---- fn20 0x1550 263 B: the APIV double-query form ---- */
void far Ord50Qry20(void far *this_, void far *obj, WORD mode)
{
    WORD di = mode;
    void far *r;                        /* [bp-6] */
    LONG h;                             /* [-0xa] */
    void far *q;                        /* [-0xe] */
    void far *w;                        /* [-0x10] */
    WORD v;                             /* [-0x14] */
    WORD s1, s2;
    APIVF far *apiv = (APIVF far *)*(void far * near *)0x4f0c;

    if (*(LONG far *)((char far *)obj + 4) <= 0L) /* 0x156a */
        Ord29Guard((void far *)0x30c1L);          /* 0x1576 add sp,4 */
    r = Ord40Get2(TBL(this_, 8));       /* 0x1589 */
    h = *(LONG far *)((char far *)obj + 8);       /* 0x159a */
    q = Ord12Q(r);                      /* 0x15a9 */
    w = Ord49Q(q);                      /* 0x15bd */
    v = *(WORD far *)((char far *)obj + 0x15);    /* 0x15ce */
    s1 = apiv->s324(h, w, v);           /* 0x15e8 add sp,0xa */
    Ord29Stamp((void far *)0x310aL, s1);          /* 0x15f7 add sp,6 */
    s2 = apiv->s328(v, w);              /* 0x160c add sp,6 */
    Ord29Stamp((void far *)0x312aL, s2);          /* 0x161b */
    FARMCELL(this_, di) = 1;            /* 0x162c */
    if (FARMCELL(this_, di) == 0)       /* 0x163b (the dead test) */
        Ord29StrDtor((void far *)0x313dL);
}

/* ---- fn21 0x1657 208 B ---- */
void far Ord50Cmd21(void far *this_, BYTE b, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x315a);
    FARMCELL(this_, si) += O29_10ec(TBL(this_, 0x28), b, si);
                                        /* 0x16a7 add sp,8 */
    FARMCELL(this_, si) += O54_0ab9(TBL(this_, 0x30), b, si);
                                        /* 0x16cc */
    FARMCELL(this_, si) += O4_196a(TBL(this_, 0x20), b, si);
                                        /* 0x16f1 */
    FARMTAIL(this_, si, 0x3187);
}

/* ---- fn22-27 the o37 one-lcall family ---- */
void far Ord50Cmd22(void far *this_, WORD a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x31a4);
    FARMCELL(this_, si) += O37_189b(TBL(this_, 0x1c), a, si);
                                        /* 0x1776 add sp,8 */
    FARMTAIL(this_, si, 0x31d1);
}
void far Ord50Cmd23(void far *this_, WORD a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x31ee);
    FARMCELL(this_, si) += O37_194d(TBL(this_, 0x1c), a, si);
                                        /* 0x17fb */
    FARMTAIL(this_, si, 0x321b);
}
void far Ord50Cmd24(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3238);
    FARMCELL(this_, si) +=
        O54_0a20(TBL(this_, 0x30),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1883 add sp,0xa */
    FARMTAIL(this_, si, 0x3265);
}
void far Ord50Cmd25(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3282);
    FARMCELL(this_, si) +=
        O37_19c6(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x190b */
    FARMTAIL(this_, si, 0x32af);
}
void far Ord50Cmd26(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x32cc);
    FARMCELL(this_, si) +=
        O16_063d(TBL(this_, 0x18),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1993 */
    FARMTAIL(this_, si, 0x32f9);
}
void far Ord50Cmd27(void far *this_, LONG a, LONG b, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3316);
    FARMCELL(this_, si) +=
        O37_1254(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1],
            *(WORD far *)&b, ((WORD far *)&b)[1], si);
                                        /* 0x1a27 add sp,0x12 */
    FARMTAIL(this_, si, 0x3343);
}

/* ---- fn28 0x1a5d 49 B: the bare lcall ---- */
void far Ord50Bare28(void far *this_, LONG a, WORD b)
{
    O37_1058(TBL(this_, 0x1c),
        *(WORD far *)&a, ((WORD far *)&a)[1], b);
                                        /* 0x1a82 add sp,0xa */
}

/* ---- fn29 0x1a8e 205 B ---- */
void far Ord50Cmd29(void far *this_, LONG a, WORD b, WORD mode)
{
    WORD si = mode;
    WORD di = b;
    void far *r;

    FARMCHK(this_, si, 0x3360);
    FARMCELL(this_, si) +=
        O37_12bd(TBL(this_, 0x1c),
            *(WORD far *)&a, *(WORD far *)((char far *)&a + 0),
            di, si);                    /* 0x1ae5 add sp,0xc */
    r = Ord40Get2(TBL(this_, 8));       /* 0x1b05 */
    if (r == (void far *)(unsigned long)a) {      /* 0x1b0d/0x1b12 */
        FARMCELL(this_, si) += O4_166e(TBL(this_, 0x20), di, si);
                                        /* 0x1b24 add sp,8 */
    }
    FARMTAIL(this_, si, 0x338d);
}

/* ---- fn30-33 the o37:11f1/1194/1137/1ace family ---- */
void far Ord50Cmd30(void far *this_, LONG a, LONG b, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x33aa);
    FARMCELL(this_, si) +=
        O37_11f1(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1],
            *(WORD far *)&b, si);       /* 0x1bb3 add sp,0xe */
    FARMTAIL(this_, si, 0x33d7);
}
void far Ord50Cmd31(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x33f4);
    FARMCELL(this_, si) +=
        O37_1194(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1c3b add sp,0xa */
    FARMTAIL(this_, si, 0x3421);
}
void far Ord50Cmd32(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x343e);
    FARMCELL(this_, si) +=
        O37_1137(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1cc3 */
    FARMTAIL(this_, si, 0x346b);
}
void far Ord50Cmd33(void far *this_, LONG a, LONG b, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3488);
    FARMCELL(this_, si) +=
        O37_1ace(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1],
            *(WORD far *)&b, si);       /* 0x1d51 add sp,0xe */
    FARMTAIL(this_, si, 0x34b5);
}

/* ---- fn34 0x1d87 179 B: the reset ---- */
void far Ord50Reset34(void far *this_)
{
    WORD dx;
    O48_1dad(TBL(this_, 0x18));         /* 0x1da3 add sp,4 */
    O37_1ba1(TBL(this_, 0x1c));         /* 0x1db6 */
    O48_1dad(TBL(this_, 0x20));         /* 0x1dc9 */
    O48_1dad(TBL(this_, 0x24));         /* 0x1ddc */
    O48_1dad(TBL(this_, 0x28));         /* 0x1def */
    O48_1dad(TBL(this_, 0x2c));         /* 0x1e02 */
    O54_0c0d(TBL(this_, 0x30));         /* 0x1e15 */
    for (dx = 0; dx < 0x40; dx++)       /* 0x1e31 head */
        FARMCELL(this_, dx) = 0;        /* 0x1e2a */
}

/* ---- fn35 0x1e3a/0x1e68 46 B relays + the cs-forward ---- */
WORD far Ord50Rel35a(void far *this_, WORD a, WORD b)
{
    return O37_1996(TBL(this_, 0x1c), a, b);
                                        /* 0x1e5c add sp,8 */
}
WORD far Ord50Rel35b(void far *this_, WORD a, WORD b)
{
    return O54_0c9d(TBL(this_, 0x30), a, b);
                                        /* 0x1e8a */
}
void far Ord50Fwd35(void far *this_, LONG a, WORD b, WORD mode)
{
    Ord50Cmd29(this_, a, b, mode);      /* 0x1eba the cs-forward */
}

/* ---- fn41 0x1ec4 71 B: the flag select ---- */
void far Ord50Sel41(void far *this_, LONG a, WORD flag, WORD mode)
{
    if (flag != 0)                      /* 0x1ed9 */
        Ord50Cmd32(this_, a, mode);     /* 0x1eed cs -> 0x1c71 */
    else
        Ord50Cmd31(this_, a, mode);     /* 0x1f00 cs -> 0x1be9 */
}

/* ---- fn36/37 165 B + fn38 208 B + fn39 175 B ---- */
void far Ord50Cmd36(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    void far *r;
    FARMCHK(this_, si, 0x34d2);
    r = Ord40Get2(TBL(this_, 8));       /* 0x1f56 */
    if (r == (void far *)(unsigned long)a) {      /* 0x1f5e/0x1f63 */
        FARMCELL(this_, si) +=
            O4_17bc(TBL(this_, 0x20),
                *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x1f7a add sp,0xa */
    }
    FARMTAIL(this_, si, 0x34ff);
}
void far Ord50Cmd37(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    void far *r;
    FARMCHK(this_, si, 0x351c);
    r = Ord40Get2(TBL(this_, 8));       /* 0x1ffb */
    if (r == (void far *)(unsigned long)a) {
        FARMCELL(this_, si) +=
            O4_16b2(TBL(this_, 0x20),
                *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x201f */
    }
    FARMTAIL(this_, si, 0x3549);
}
void far Ord50Cmd38(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x3566);
    FARMCELL(this_, si) +=
        O37_1ebc(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x20a7 add sp,0xa */
    FARMCELL(this_, si) += O47_0f8f(TBL(this_, 0x2c), si);
                                        /* 0x20c8 add sp,6 */
    FARMCELL(this_, si) +=
        O4_187e(TBL(this_, 0x20),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x20ec */
    FARMTAIL(this_, si, 0x3593);
}
void far Ord50Cmd39(void far *this_, LONG a, WORD mode)
{
    WORD si = mode;
    FARMCHK(this_, si, 0x35b0);
    FARMCELL(this_, si) +=
        O37_1f74(TBL(this_, 0x1c),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x2118 */
    FARMCELL(this_, si) +=
        O4_190b(TBL(this_, 0x20),
            *(WORD far *)&a, ((WORD far *)&a)[1], si);
                                        /* 0x213d */
    FARMTAIL(this_, si, 0x35dd);
}
