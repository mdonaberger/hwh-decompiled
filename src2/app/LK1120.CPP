/*
 * LK1120.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1120 - the accessor
 * swarm (fns 25-35: the TRUE twin, the 93/93 99/105/96 query family,
 * the 43-B forwarder twin, the 89/89 sel-flag pair, the 60/60
 * disable pair)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000. The assert cells climb the ds:0x27xx band
 * (0x27c4/0x27f2/0x2820/0x284e/0x2879 - the ord-29 assert family's
 * ord-37 rows).
 *
 * fn25 [0x1120,0x1137) 23 B - True1(): return 1 (TWIN
 *   =ord29@0x19e3 =ord29@0x19fa =ord29@0x1a11 - the three type-name
 *   pair stubs). NON-EH.
 * fn26 [0x1137,0x1194) 93 B - ThingGetW1(this, key, a): pair =
 *   FindBy95 0x1157 (push cs, add sp,8); assert (ds:0x27c4) 0x116e;
 *   return Op11_161d(pair dword, a) 0x1180 add sp,6. NON-EH.
 * fn27 [0x1194,0x11f1) 93 B - ThingGetW2: identical shape, cell
 *   ds:0x27f2 0x11cb, call Op11_15c0 0x11dd add sp,6. NON-EH.
 * fn28 [0x11f1,0x1254) 99 B - ThingGetW3: cell ds:0x2820 0x1228;
 *   return Op11_121b(pair dword, a, b) 0x1240 add sp,0xa. NON-EH.
 * fn29 [0x1254,0x12bd) 105 B - ThingGetW4: cell ds:0x284e 0x128b;
 *   return Op11_13db(pair dword, a, b, c, d) 0x12a9 add sp,0xe
 *   (the 7-word form). NON-EH.
 * fn30 [0x12bd,0x131d) 96 B - ThingGetW5: cell ds:0x2879 0x12f4;
 *   return Op11_14f3(pair dword, a, b) 0x1309 add sp,8. NON-EH.
 * fn31 [0x131d,0x1348) 43 B - Fwd50(this, a): Op50_1388(this->[+4]
 *   dword, a) 0x133d add sp,6 (TWIN =ord29@0x105e). NON-EH.
 * fn32 [0x1348,0x13a1) 89 B - Sel95Clr(this, key): di = key;
 *   +0x95 = 0 0x1363; Op11_1127(1, di, +0x98, +0x96 dword) 0x137a
 *   add sp,8; si += ax; if si == 0: Op48_1cd0w(this, di) 0x1390
 *   (push cs, add sp,6), si = 1; return si. NON-EH.
 * fn33 [0x13a1,0x13fa) 89 B - Sel95Set: identical shape with +0x95
 *   = 1 0x13bc and Op11_0f68 0x13d3. NON-EH.
 * fn34 [0x13fa,0x1436) 60 B - Dis95a(this, key): si = 0; +0x95 = 0
 *   0x1411; if si == 0: Op48_1cd0w(this, key) 0x1426 (push cs, add
 *   sp,6), si = 1; return si. NON-EH.
 * fn35 [0x1436,0x1472) 60 B - Dis95b: identical shape (the literal
 *   sibling pair; one-flag variance, NO factoring - the RP0667
 *   law). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD       far Op11_161d(LONG key, WORD a);
                             /* seg11:0x161d add sp,6 */
extern WORD       far Op11_15c0(LONG key, WORD a);
                             /* seg11:0x15c0 add sp,6 */
extern WORD       far Op11_121b(LONG key, WORD a, WORD b);
                             /* seg11:0x121b add sp,0xa */
extern WORD       far Op11_13db(LONG key, WORD a, WORD b, WORD c,
                                WORD d);
                             /* seg11:0x13db add sp,0xe */
extern WORD       far Op11_14f3(LONG key, WORD a, WORD b);
                             /* seg11:0x14f3 add sp,8 */
extern void       far Op11_1127(WORD flag, WORD dy, WORD w, LONG key);
                             /* seg11:0x1127 add sp,8 */
extern void       far Op11_0f68(WORD flag, WORD dy, LONG key);
                             /* seg11:0x0f68 add sp,8 */
extern void       far Op50_1388(LONG key, WORD a);
                             /* seg50:0x1388 add sp,6 */
extern void       far Op48_1cd0w(void far *w, WORD a);
                             /* seg48:0x1cd0 add sp,6 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_27c4 ((void far *)0x27c4L)  /* ds:0x27c4 */
#define DG_27f2 ((void far *)0x27f2L)  /* ds:0x27f2 */
#define DG_2820 ((void far *)0x2820L)  /* ds:0x2820 */
#define DG_284e ((void far *)0x284eL)  /* ds:0x284e */
#define DG_2879 ((void far *)0x2879L)  /* ds:0x2879 */

extern void far * far FindBy95(void far *w, LONG key);
                             /* fn42 (LM1814) - the landed spelling */

WORD far True1(void)
{
    return 1;                           /* 0x1131 mov al,1 */
}

WORD far ThingGetW1(void far *w, LONG key, WORD a)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x1157 */

    if (pair == (void far *)0L)         /* 0x1163 */
        ErrAssert29(DG_27c4);           /* 0x116e */
    return Op11_161d((LONG)pair, a);    /* 0x1180 add sp,6 */
}

WORD far ThingGetW2(void far *w, LONG key, WORD a)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x11b4 */

    if (pair == (void far *)0L)         /* 0x11c0 */
        ErrAssert29(DG_27f2);           /* 0x11cb */
    return Op11_15c0((LONG)pair, a);    /* 0x11dd add sp,6 */
}

WORD far ThingGetW3(void far *w, LONG key, WORD a, WORD b)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x1211 */

    if (pair == (void far *)0L)         /* 0x121d */
        ErrAssert29(DG_2820);           /* 0x1228 */
    return Op11_121b((LONG)pair, a, b); /* 0x1240 add sp,0xa */
}

WORD far ThingGetW4(void far *w, LONG key, WORD a, WORD b, WORD c,
                    WORD d)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x1274 */

    if (pair == (void far *)0L)         /* 0x1280 */
        ErrAssert29(DG_284e);           /* 0x128b */
    return Op11_13db((LONG)pair, a, b, c, d);
                                        /* 0x12a9 add sp,0xe */
}

WORD far ThingGetW5(void far *w, LONG key, WORD a, WORD b)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x12dd */

    if (pair == (void far *)0L)         /* 0x12e9 */
        ErrAssert29(DG_2879);           /* 0x12f4 */
    return Op11_14f3((LONG)pair, a, b); /* 0x1309 add sp,8 */
}

void far Fwd50(void far *w, WORD a)
{
    Op50_1388(*(LONG far *)((char far *)w + 4), a);
                                        /* 0x133d add sp,6 */
}

WORD far Sel95Clr(void far *w, LONG key)
{
    WORD di = (WORD)key;                /* 0x135b */
    WORD si = 0;

    *(BYTE far *)((char far *)w + 0x95) = 0;         /* 0x1363 */
    Op11_1127(1, di, *(WORD far *)((char far *)w + 0x98),
              *(LONG far *)((char far *)w + 0x96));
                                        /* 0x137a add sp,8 */
    si += 1;                            /* 0x1381 */
    if (si == 0) {                      /* 0x1385 */
        Op48_1cd0w(w, di);              /* 0x1390 push cs, add sp,6 */
        si = 1;                         /* 0x1396 */
    }
    return si;                          /* 0x1399 */
}

WORD far Sel95Set(void far *w, LONG key)
{
    WORD di = (WORD)key;                /* 0x13b4 */
    WORD si = 0;

    *(BYTE far *)((char far *)w + 0x95) = 1;         /* 0x13bc */
    Op11_0f68(1, di, *(LONG far *)((char far *)w + 0x96));
                                        /* 0x13d3 add sp,8 */
    si += 1;                            /* 0x13da */
    if (si == 0) {                      /* 0x13de */
        Op48_1cd0w(w, di);              /* 0x13e9 push cs, add sp,6 */
        si = 1;                         /* 0x13ef */
    }
    return si;                          /* 0x13f2 */
}

WORD far Dis95a(void far *w, LONG key)
{
    WORD si = 0;

    *(BYTE far *)((char far *)w + 0x95) = 0;         /* 0x1411 */
    if (si == 0) {                      /* 0x1419 */
        Op48_1cd0w(w, (WORD)key);       /* 0x1426 push cs, add sp,6 */
        si = 1;                         /* 0x142c */
    }
    return si;                          /* 0x142f */
}

WORD far Dis95b(void far *w, LONG key)
{
    WORD si = 0;

    *(BYTE far *)((char far *)w + 0x95) = 0;         /* 0x144d */
    if (si == 0) {                      /* 0x1455 */
        Op48_1cd0w(w, (WORD)key);       /* 0x1462 push cs, add sp,6 */
        si = 1;                         /* 0x1468 */
    }
    return si;                          /* 0x146b */
}
