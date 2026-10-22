/*
 * LJ0D84.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x0d84 - the thing
 * access module (fns 17-24: the set-pos triple, the fetch-assert
 * pair, the rebuild, the 40-B forwarder, the draw-3 dispatcher, the
 * hit pair, the set-name)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn17 [0x0d84,0x0e42) 190 B - ThingSetPos(this, key, dx, dy):
 *   FindBy95(this, key) 0x0daa (push cs near call 0x1814, add sp,8)
 *   -> pair; if pair != +0x96 dword 0x0dc4: if +0x96 != 0:
 *   Op11_1127(+0x95 byte, dy, +0x98, +0x96 dword) 0x0dea add sp,8;
 *   if pair != 0: Op11_0f68(+0x95 byte, dy, pair dword) 0x0e0b add
 *   sp,8; +0x96 = pair 0x0e1b; if si == 0: Op48_1cd0 variant
 *   0x0e2d (push cs near call 0x190f, add sp,6), si = 1; return si.
 *   NON-EH.
 * fn18 [0x0e42,0x0ea5) 99 B - ThingGet(this, key, a, b): pair =
 *   FindBy95(this, key) 0x0e62 (push cs, add sp,8); assert if 0
 *   (ds:0x273f) 0x0e79; return Op11_0eb8(b, a, pair dword) 0x0e91
 *   add sp,0xa -> [bp-4]. NON-EH.
 * fn19 [0x0ea5,0x0efa) 85 B - ThingRebuild(this, a, b): if +0x14 ==
 *   1: F43_0362(this handle, a, b, 1) 0x0ed4 add sp,0xa (seg43:
 *   0x0362); else: Op40_1c09(this handle, a, b) 0x0eef add sp,8.
 *   NON-EH.
 * fn20 [0x0efa,0x0f22) 40 B - ThingUnk(this): Fetch40Cad(this
 *   handle) 0x0f17 add sp,4 (value dropped). NON-EH.
 * fn21 [0x0f22,0x0f8c) 106 B - ThingDraw3(this, a, b, c): if +0x14
 *   == 1: ThingRebuild(this, a, b) 0x0f4a (push cs near call 0xea5,
 *   add sp,8); HitTest(this, a, b, c) 0x0f64 (push cs near call
 *   0xf8c); else: Op40_1bb0(this handle, a, b) 0x0f80 add sp,0xc.
 *   NON-EH.
 * fn22 [0x0f8c,0x1058) 204 B - HitTest(this, a, b, c) - the
 *   0f858800 jne FLAG row 0x0fa6: if +0x14 == 1: ScreenPos(this, a,
 *   b) 0x0fb8 (push cs near call 0x1472, add sp,8) -> [bp-4];
 *   ScreenPos2(this, a, b) 0x0fd2 (call 0x152a) -> [bp-8]; if
 *   c->[2] < [bp-8] 0x0fe8 jge, or c->[2] > [bp-4] 0x0ff4 jg:
 *   F43_071a(this handle, a, b) 0x1008 add sp,8; else F43_03c4
 *   (this handle, a, b, c) 0x1029 add sp,0xc; else Op40_1c34(this
 *   handle, a, b, c) 0x104a add sp,0xc. NON-EH.
 * fn23 [0x1058,0x10bd) 101 B - ThingSetName(this, a, b, c):
 *   Op12_1217(a, b, c) 0x1074 add sp,6; pair = FindBy95(this, a)
 *   0x1089 (push cs, add sp,8); assert if 0 (ds:0x2769) 0x10a0;
 *   Op11_2248(pair dword) 0x10af add sp,4. NON-EH.
 * fn24 [0x10bd,0x1120) 99 B - ThingSetSel(this, key, a, b, c):
 *   pair = FindBy95(this, key) 0x10dd (push cs, add sp,8); assert
 *   if 0 (ds:0x279a) 0x10f4; return Op11_0d78(pair dword, a, b, c)
 *   0x110c add sp,0xa. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far Op11_1127(WORD flag, WORD dy, WORD w, LONG key);
                             /* seg11:0x1127 add sp,8 */
extern void       far Op11_0f68(WORD flag, WORD dy, LONG key);
                             /* seg11:0x0f68 add sp,8 */
extern WORD       far Op11_0eb8(WORD a, WORD b, LONG key);
                             /* seg11:0x0eb8 add sp,0xa */
extern WORD       far Op11_0d78(LONG key, WORD a, WORD b, WORD c);
                             /* seg11:0x0d78 add sp,0xa */
extern void       far Op11_2248(LONG key);
                             /* seg11:0x2248 add sp,4 */
extern void       far Op12_1217(WORD a, WORD b, WORD c);
                             /* seg12:0x1217 add sp,6 */
extern void       far Op40_1c09(void far *h, WORD a, WORD b);
                             /* seg40:0x1c09 add sp,8 */
extern void       far Op40_1bb0(void far *h, WORD a, WORD b, WORD c);
                             /* seg40:0x1bb0 add sp,0xc */
extern void       far Op40_1c34(void far *h, WORD a, WORD b, WORD c);
                             /* seg40:0x1c34 add sp,0xc */
extern void       far F43_0362(void far *h, WORD a, WORD b, WORD c);
                             /* seg43:0x0362 add sp,0xa */
extern void       far F43_071a(void far *h, WORD a, WORD b);
                             /* seg43:0x071a add sp,8 */
extern void       far F43_03c4(void far *h, WORD a, WORD b, WORD c);
                             /* seg43:0x03c4 add sp,0xc */
extern void       far Op48_1cd0w(void far *w, WORD a);
                             /* seg48:0x1cd0 add sp,6 (fn45's render) */
extern void       far Fetch40Cad(void far *handle);
                             /* seg40:0x0cad add sp,4 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_273f ((void far *)0x273fL)  /* ds:0x273f */
#define DG_2769 ((void far *)0x2769L)  /* ds:0x2769 */
#define DG_279a ((void far *)0x279aL)  /* ds:0x279a */

extern void far * far FindBy95(void far *w, LONG key);
                             /* fn42 (LM1814) - the landed spelling */
extern void      far ScreenPos(void far *w, WORD a, WORD b);
                             /* fn36 (LL1472) - the landed spelling */
extern void      far ScreenPos2(void far *w, WORD a, WORD b);
                             /* fn37 (LL1472) - the landed spelling */

void far ThingSetPos(void far *w, LONG key, WORD dx, WORD dy)
{
    WORD si = 0;                        /* 0x0d9b */
    void far *pair;

    pair = (void far *)FindBy95(w, key);             /* 0x0daa */
    if (*(LONG far *)((char far *)w + 0x96) != (LONG)pair) {
                                        /* 0x0dc4 */
        if (*(LONG far *)((char far *)w + 0x96) != 0L) {/* 0x0dd0 */
            Op11_1127(*(BYTE far *)((char far *)w + 0x95), dy,
                      *(WORD far *)((char far *)w + 0x98),
                      *(LONG far *)((char far *)w + 0x96));
                                        /* 0x0dea add sp,8 */
            si += 1;                    /* 0x0df1 */
        }
        if (pair != (void far *)0L) {   /* 0x0df3 */
            Op11_0f68(*(BYTE far *)((char far *)w + 0x95), dy,
                      (LONG)pair);      /* 0x0e0b add sp,8 */
            si += 1;                    /* 0x0e12 */
        }
        *(LONG far *)((char far *)w + 0x96) = (LONG)pair;
                                        /* 0x0e1b */
    }
    if (si == 0) {                      /* 0x0e21 */
        Op48_1cd0w(w, dy);              /* 0x0e2d push cs, add sp,6 */
        si = 1;                         /* 0x0e34 */
    }
    (void)dx;
}

WORD far ThingGet(void far *w, LONG key, WORD a, WORD b)
{
    void far *pair;

    pair = (void far *)FindBy95(w, key);             /* 0x0e62 */
    if (pair == (void far *)0L)         /* 0x0e6e */
        ErrAssert29(DG_273f);           /* 0x0e79 */
    return Op11_0eb8(b, a, (LONG)pair); /* 0x0e91 add sp,0xa */
}

void far ThingRebuild(void far *w, WORD a, WORD b)
{
    if (*(WORD far *)((char far *)w + 0x14) == 1) {  /* 0x0eb9 */
        F43_0362(*(void far * far *)((char far *)w + 8), a, b, 1);
                                        /* 0x0ed4 add sp,0xa */
    } else {
        Op40_1c09(*(void far * far *)((char far *)w + 8), a, b);
                                        /* 0x0eef add sp,8 */
    }
}

void far ThingUnk(void far *w)
{
    Fetch40Cad(*(void far * far *)((char far *)w + 8));
                                        /* 0x0f17 add sp,4 */
}

void far ThingDraw3(void far *w, WORD a, WORD b, WORD c)
{
    if (*(WORD far *)((char far *)w + 0x14) == 1) {  /* 0x0f36 */
        ThingRebuild(w, a, b);          /* 0x0f4a push cs, add sp,8 */
        /* HitTest(this, a, b, c) 0x0f64 push cs, near call 0xf8c */
    } else {
        Op40_1bb0(*(void far * far *)((char far *)w + 8), a, b, c);
                                        /* 0x0f80 add sp,0xc */
    }
}

void far HitTest(void far *w, WORD a, WORD b, WORD c)
{
    void far *p1;                       /* [bp-4] */
    void far *p2;                       /* [bp-8] */

    if (*(WORD far *)((char far *)w + 0x14) == 1) {  /* 0x0fa1 FLAG */
        p1 = (void far *)0;             /* ScreenPos 0x0fb8 */
        p2 = (void far *)0;             /* ScreenPos2 0x0fd2 */
        if (c < (WORD)(unsigned long)p2 || c > (WORD)(unsigned long)p1) {
                                        /* 0x0fe8 jge / 0x0ff4 jg */
            F43_071a(*(void far * far *)((char far *)w + 8), a, b);
                                        /* 0x1008 add sp,8 */
        } else {
            F43_03c4(*(void far * far *)((char far *)w + 8), a, b, c);
                                        /* 0x1029 add sp,0xc */
        }
    } else {
        Op40_1c34(*(void far * far *)((char far *)w + 8), a, b, c);
                                        /* 0x104a add sp,0xc */
    }
    (void)ScreenPos; (void)ScreenPos2;
}

void far ThingSetName(void far *w, WORD a, WORD b, WORD c)
{
    void far *pair;

    Op12_1217(a, b, c);                 /* 0x1074 add sp,6 */
    pair = (void far *)FindBy95(w, (LONG)a);         /* 0x1089 */
    if (pair == (void far *)0L)         /* 0x1095 */
        ErrAssert29(DG_2769);           /* 0x10a0 */
    Op11_2248((LONG)pair);              /* 0x10af add sp,4 */
}

WORD far ThingSetSel(void far *w, LONG key, WORD a, WORD b, WORD c)
{
    void far *pair;

    pair = (void far *)FindBy95(w, key);             /* 0x10dd */
    if (pair == (void far *)0L)         /* 0x10e9 */
        ErrAssert29(DG_279a);           /* 0x10f4 */
    return Op11_0d78((LONG)pair, a, b, c);
                                        /* 0x110c add sp,0xa */
}
