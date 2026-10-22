/*
 * LO1ACE.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1ace - the walk
 * module (fns 50-56: the assert+call, the +0x28 flush, the
 * show-all walk, the slot-70 finisher, the decomp state fns, the
 * world push)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn50 [0x1ace,0x1b30) 98 B - ThingCall(this, key, a, b, c): pair =
 *   FindBy95 0x1aed (push cs, add sp,8); assert if 0 (ds:0x28a4)
 *   0x1b04; return Op11_0bca(pair dword, a, b, c) 0x1b1c add sp,0xa.
 *   NON-EH.
 * fn51 [0x1b30,0x1ba1) 113 B - WalkAll(this): if +0x9a != 1
 *   0x1b45: RsrcReload36(this+0x28, 1) 0x1b5a; apiSlot34(this+0x3a
 *   handle, 1) 0x1b81 add sp,6; +0x3a->[0xe] = 0 0x1b8b; +0x9a = 1
 *   0x1b93. (fn11's push-cs 0x1b30 target.) NON-EH.
 * fn52 [0x1ba1,0x1c56) 181 B - ShowAll(this, w): Pair3443f(this+
 *   0x6f, ds:0x28ce) 0x1bc3 add sp,8 (the far DGROUP arg class);
 *   Pair3443f(this+0x49, ds:0x28cf) 0x1bd9 add sp,8; ArmTl(this, 1)
 *   0x1be9 (push cs near call 0xbec, add sp,6); si-loop to +0x1c
 *   count 0x1bef-0x1c3e: Fetch24(this+0x18, i) 0x1c0a add sp,8; if
 *   item->[+0x95 dword] != 0 0x1c21: Op11_1ea4(item) 0x1c2a add
 *   sp,4; finish: Slot70(this) 0x1c48 (push cs near call 0x1c56,
 *   add sp,4). NON-EH.
 * fn53 [0x1c56,0x1c81) 43 B - Slot70(this): apiSlot70(this+0x42
 *   pair) 0x1c76 add sp,4. NON-EH.
 * fn54 [0x1c81,0x1ccc) 75 B - SetState(this, s [bp+a]) (decomp
 *   FUN_1120_1c81): si = s; if si in {1,2,3} return (0x1c9b/0x1ca0/
 *   0x1ca5 je 0x1ca9); if si != 3: ShowTl(this, 1) else ShowTl(this,
 *   0) 0x1cbf (push cs near call 0xac8, add sp,6). NON-EH.
 * fn55 [0x1ccc,0x1dde) 274 B - DoMode(this, s [bp+a]) (decomp
 *   FUN_1120_1ccc): di = s; Op48_1d80(this, di) 0x1ceb add sp,6;
 *   si-loop to +0x1c: Fetch24 0x1d0d add sp,8; Op11_1fa7(item, di)
 *   0x1d22 add sp,6; mode dispatch on +0x14: 1/2 -> 0x1d51, 3 ->
 *   0x1d9c: arm 1/2: HideTl(this, +0x14==3) 0x1d6a (push cs near
 *   call 0xb79, add sp,6); if +0x16 == 3 0x1d78: ArmTl(this, 1)
 *   0x1d83 (call 0xbec, add sp,6); WorldMove(this, -0x3b, -0x10)
 *   0x1d94 (call 0xc34, add sp,8); arm 3: HideTl(this, +0x14==3)
 *   0x1db5; WorldMove(this, 0x3b, 0x10) 0x1dc6; Op21_060a() 0x1dcc.
 *   NON-EH.
 * fn56 [0x1dde,0x1e0f) 49 B - PushWorld(this): apiSlot14([0x5084]
 *   dword [the gWorld cell], 0, this) 0x1e04 add sp,0xa (the
 *   les bx,[0x5084]; les bx,es:[bx] vt hop - the DGROUP handle/cell
 *   law's reader).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD       far Op11_0bca(LONG key, WORD a, WORD b, WORD c);
                             /* seg11:0x0bca add sp,0xa */
extern void       far Op11_1ea4(void far *item);
                             /* seg11:0x1ea4 add sp,4 */
extern void       far Op11_1fa7(void far *item, WORD mode);
                             /* seg11:0x1fa7 add sp,6 */
extern void       far Op48_1d80(void far *w, WORD mode);
                             /* seg48:0x1d80 add sp,6 */
extern void       far Pair3443fS(void far *sub, void far *str);
                             /* seg34:0x043f add sp,8 (string-arg
                              * form) */
extern void       far RsrcReload36(void far *r, WORD mode);
                             /* seg36:0x0638 (LD0536) add sp,6 */
extern void       far WorldMove(void far *w, WORD dx, WORD dy);
                             /* LH0C34 fn16 */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */
extern void       far Op21_060a(void);
                             /* seg21:0x060a no-arg lcall */
extern void       far ShowTl(void far *w, WORD on);
                             /* fn13 (LG0A16) */
extern void       far HideTl(void far *w, WORD on);
                             /* fn14 (LG0A16; fn55's push-cs form
                              * passes the arm word) */
extern void       far ArmTl(void far *w, WORD on);
                             /* fn15 (LG0A16) */
extern void far * far FindBy95(void far *w, LONG key);
                             /* fn42 (LM1814) */

/* the [0x4f0c] APIVTBL slots (the RR0727 law) */
extern void       far apiSlot34(void far *handle, WORD a, WORD b);
                             /* es:[bx+0x34] add sp,6 */
extern void       far apiSlot70(void far *pair);
                             /* es:[bx+0x70] add sp,4 */
extern void       far apiSlot14(void far *w, WORD zero, void far *arg);
                             /* es:[bx+0x14] add sp,0xa */

#define DG_28a4 ((void far *)0x28a4L)  /* ds:0x28a4 */
#define DG_28ce ((void far *)0x28ceL)  /* ds:0x28ce */
#define DG_28cf ((void far *)0x28cfL)  /* ds:0x28cf */
#define gWorld    (*(void far * near *)0x5084)  /* [0x5084] dword */

WORD far ThingCall(void far *w, LONG key, WORD a, WORD b, WORD c)
{
    void far *pair = (void far *)FindBy95(w, key);   /* 0x1aed */

    if (pair == (void far *)0L)         /* 0x1af9 */
        ErrAssert29(DG_28a4);           /* 0x1b04 */
    return Op11_0bca((LONG)pair, a, b, c);
                                        /* 0x1b1c add sp,0xa */
}

static void far WalkAll(void far *w)
{
    void far *rsrc;

    if (*(WORD far *)((char far *)w + 0x9a) != 1) {  /* 0x1b45 */
        RsrcReload36((char far *)w + 0x28, 1);       /* 0x1b5a */
        *(void far * far *)&rsrc = (char far *)w + 0x3a;
                                        /* 0x1b61-0x1b6d */
        apiSlot34(*(void far * far *)((char far *)rsrc + 8), 1, 0);
                                        /* 0x1b81 add sp,6 */
        *(BYTE far *)((char far *)rsrc + 0xe) = 0;   /* 0x1b8b */
        *(WORD far *)((char far *)w + 0x9a) = 1;     /* 0x1b93 */
    }
}

/* FindBy95 (fn42, LM1814) declared with the canonical form at the
 * top of this TU. */

void far ShowAll(void far *w, WORD a)
{
    LONG i;
    void far *item;

    Pair3443fS((char far *)w + 0x6f, DG_28ce);
                                        /* 0x1bc3 add sp,8 */
    Pair3443fS((char far *)w + 0x49, DG_28cf);
                                        /* 0x1bd9 add sp,8 */
    ArmTl(w, 1);                        /* 0x1be9 push cs, add sp,6 */
    for (i = 0; *(LONG far *)((char far *)w + 0x1c) > i; i += 1L) {
                                        /* 0x1c32-0x1c3e */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x1c0a */
        if (*(LONG far *)((char far *)item + 0x95) != 0L) {
                                        /* 0x1c21 */
            Op11_1ea4(item);            /* 0x1c2a add sp,4 */
        }
    }
    apiSlot70(*(void far * far *)((char far *)w + 0x42));
                                        /* 0x1c48 push cs, add sp,4 */
    (void)a;
}

void far Slot70(void far *w)
{
    apiSlot70(*(void far * far *)((char far *)w + 0x42));
                                        /* 0x1c76 add sp,4 */
}

void far SetState(void far *w, WORD s)
{
    WORD si = s;                        /* 0x1c93 */

    if (si == 1 || si == 2 || si == 3)  /* 0x1c98/0x1c9d/0x1ca2 */
        return;                         /* 0x1ca9 */
    ShowTl(w, (WORD)(si != 3));         /* 0x1cbf push cs, add sp,6 */
}

void far DoMode(void far *w, WORD s)
{
    WORD di = s;                        /* 0x1ce0 */
    WORD si;
    void far *item;

    Op48_1d80(w, di);                   /* 0x1ceb add sp,6 */
    for (si = 0; *(LONG far *)((char far *)w + 0x1c) > (LONG)si;
         si += 1) {                     /* 0x1d2a-0x1d36 */
        item = Fetch24((char far *)w + 0x18, (LONG)si);
                                        /* 0x1d0d add sp,8 */
        Op11_1fa7(item, di);            /* 0x1d22 add sp,6 */
    }
    if (*(WORD far *)((char far *)w + 0x14) == 1 ||
        *(WORD far *)((char far *)w + 0x14) == 2) {  /* 0x1d3f/0x1d44 */
        HideTl(w, (WORD)(*(WORD far *)((char far *)w + 0x14) != 3));
                                        /* 0x1d6a push cs, add sp,6 */
        if (*(WORD far *)((char far *)w + 0x16) == 3) {/* 0x1d78 */
            ArmTl(w, 1);                /* 0x1d83 push cs, add sp,6 */
            WorldMove(w, (WORD)-0x3b, (WORD)-0x10);
                                        /* 0x1d94 push cs, add sp,8 */
        }
    } else if (*(WORD far *)((char far *)w + 0x14) == 3) {/* 0x1d4c */
        HideTl(w, (WORD)(*(WORD far *)((char far *)w + 0x14) != 3));
                                        /* 0x1db5 push cs, add sp,6 */
        WorldMove(w, 0x3b, 0x10);       /* 0x1dc6 push cs, add sp,8 */
        Op21_060a();                    /* 0x1dcc */
    }
}

void far PushWorld(void far *w)
{
    apiSlot14(gWorld, 0, w);            /* 0x1e04 add sp,0xa */
}
