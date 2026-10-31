/*
 * PE1BD5.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x1bd5 - the grow pair +
 * the 159-B rect test + the 215-B channel walker + the 443-B sfx
 * builder + the scan (fns 51-61, decomp defs at 0x1bfa/0x1c5b/0x1c97/
 * 0x1d5a/0x1e55/0x2010/0x203d/0x2101/0x2122) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn51 [0x1bd5,0x1bfa) 37 B - wrap51(this_): push [0x2c8e]/[0x2c8c];
 *   call fn52 0x1bf0 call 0x1bfa add sp,4.
 * fn52 [0x1bfa,0x1c36) 60 B (decomp FUN_1170_1bfa) - grow52(this_):
 *   Ord47Scroll36(this_+0x18, 0, 7, ord47:0x1d5a, ord47:0x2101) 0x1c2c
 *   call 0x1355 add sp,0x14 (callback cells pushed 0x1c0c-0x1c15).
 * fn53 [0x1c36,0x1c5b) 37 B - wrap53(this_): push [0x2c8e]/[0x2c8c];
 *   call fn54 0x1c51 call 0x1c5b add sp,4.
 * fn54 [0x1c5b,0x1c97) 60 B (decomp FUN_1170_1c5b) - grow54(this_):
 *   same with flag = 1 (0x1c7a push 1).
 * fn55 [0x1c97,0x1d36) 159 B (decomp FUN_1170_1c97) - rect55(this_, r)
 *   (frame 0x10): f = 0 ([bp-3]); rr = Ord47Find203d(this_, r) 0x1cb8
 *   call 0x203d add sp,6 -> [bp-8]; w = OrdFind42([this_+8]) 0x1cd3
 *   (ord42:0x1db5) -> [bp-0xc]; if rr != 0 (0x1ce0): q = rr ->
 *   [bp-0x12]; hit = Ord5Test([w+0x54], q) 0x1d00 (ord5:0x0b5b; the
 *   66-form shl eax,0x10 / shrd eax,edx,0x10 pair 0x1d04-0x1d08 =
 *   the 386 dx:ax pack); f = (hit != -1) 0x1d10-0x1d1d; return f.
 * fn56 [0x1d5a,0x1e31) 215 B (decomp FUN_1170_1d5a) - walker82 (frame
 *   0x22, EH cell 0x2c8c reg args ax = ord47:0x0000, bx =
 *   ord47:0x1d44): LOOP si<7 (0x1d7a-0x1e1e, 0f 8c jl): h =
 *   [[0x2c8c]+si*4+0x82]; if nonzero: ehRelease (0x1dbf ord55:0x030b;
 *   movzx; gInstCount += ax; state 0xe); vt[0] call 3 (0x1de3 es:[bx]
 *   add sp,6; state 6); [[0x2c8c]+si*4+0x82] = 0 (0x1dfb-0x1e02);
 *   Ord47Build57(this_, si) 0x1e14 call 0x1e55 add sp,6; ss:[0x14]
 *   restore 0x1e25.
 * fn57 [0x1e55,0x2010) 443 B (decomp FUN_1170_1e55) - THE SFX BUILDER
 *   (frame 0x3e, EH cell 0x2c8c reg args ax = ord47:0x0000, bx =
 *   ord47:0x1e3f): di = flag; idx = Ord47Hit2010(this_, flag) 0x1e80
 *   call 0x2010 -> [bp-0x26]; geom = [this_+di*4+0xb6] dword (0x1e93
 *   66-form) -> [bp-0x2a]; lit = [di*4+0x2c90] DGROUP dword (0x1ea2) ->
 *   [bp-0x2e]; lim = Ord47Top2101() 0x1eb2 call 0x2101; if idx >= lim
 *   (0x1eb5 jl): S13Rel2(idx) 0x1ebe (ord14:0x0dfc add sp,2) -> node;
 *   [bp-0x2f] = 1; d1 = [node+8]*0x3e8+1 (0x1ed6 imul 0x3e8, cwde) ->
 *   [bp-0x3c]; d2 = [node+8]*0x3e8 -> [bp-0x34]; d3 = [node+8]*0x3e8+1
 *   -> [bp-0x38]; else: flags 0, d1 = 8, d2 = 7, d3 = 8 (0x1f08-0x1f1c
 *   66-form);
 *   nd = New(0x15) 0x1f26 (ord1:0x402a); if nd: state 0xe; S13Build
 *   (nd, this_+4/6, d2, d3, d1, geom, lit, [bp-0x2e]) 0x1f61 (ord13:
 *   0x0186 add sp,0x16); gInstCount -= 3 (0x1f69); state 6;
 *   [[this_]+di*4+0x82] = nd (0x1f87-0x1f8c); if [bp-0x2f]:
 *   Ord47Rect55(this_, di) 0x1f9f call 0x1c97 add sp,6; push ax;
 *   S13Stop56(nd, ax) 0x1fbb (ord13:0x0563 add sp,6);
 *   S13Stop34d(nd, [bp-0x2f]) 0x1fdb (ord13:0x034b); S13Stop15b(nd, 1)
 *   0x1ff9 (ord13:0x0315); ss:[0x14] restore 0x2003.
 * fn58 [0x2010,0x203d) 45 B (decomp FUN_1170_2010) - hit2010(this_, x):
 *   si = Ord47Cnt2122(this_) 0x202a call 0x2122 add sp,4; si += x
 *   (0x2030); return si + 1 (0x2035 inc si).
 * fn59 [0x203d,0x2101) TRUE 196 B (walk 181 + 15-B tail [0x20f2,
 *   0x2101); ARTIFACT row: not-found tail `eb 04 33 d2 33 c0` +
 *   epilogue) - find203d(this_, r) (decomp FUN_1170_203d, frame 0x14):
 *   q = [this_+8]/[this_+0xa] + 8 (0x205c add dx,8) -> [bp-0xa]; want =
 *   Ord47Hit2010(this_, r) 0x206f call 0x2010 -> [bp-4]; f = 0;
 *   LOOP si (0x2082-0x20c7): n = Ord24Node(q, (LONG)si) 0x2095 (ord24:
 *   0x0ec1 add sp,8) -> [bp-0x12]; if [n+0x17] == want (0x20a9): f = 1,
 *   di = si (0x20b2); loop while si (66-form movsx) < [q+4] && !f;
 *   if !f: return 0 (the [0x20f2] tail: xor dx/xor ax); n =
 *   Ord24Node(q, (LONG)di) 0x20e2 (ord24:0x0ec1); return n.
 * fn60 [0x2101,0x2122) 33 B (decomp FUN_1170_2101) - top2101: n =
 *   Ord14Count() 0x2114 (ord14:0x0e28); return n - 1 (0x211a dec si).
 * fn61 [0x2122,0x213e) 28 B (decomp FUN_1170_2122) - cnt getter:
 *   return [this_+0x18] (0x2136). NON-EH.
 * RUN [0x213e,0x21fa) 188 B fx22 - THE 0x2162-CLASS VTABLE. Data;
 *   cited, not named.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far EhRelease55(void far *old);
                                        /* ord55:0x030b add sp,6 */
extern void far * far New(WORD cb);     /* ord1:0x402a */
extern WORD  far Ord5Test(void far *rect, void far *q);
                                        /* ord5:0x0b5b -> dx:ax */
extern void far * far OrdFind42(LONG zero);
                                        /* ord42:0x1db5 add sp,8 */
extern void far * far Ord24Node(void far *lst, LONG idx);
                                        /* ord24:0x0ec1 add sp,8 */
extern void far * far S13Rel2(WORD idx);        /* ord14:0x0dfc add sp,2 */
extern WORD  far Ord14Count(void);      /* ord14:0x0e28 */
extern void  far S13Build(void far *nd, void far *key, LONG d2,
                          LONG d3, LONG d1, LONG geom, LONG lit,
                          WORD f);
                                        /* ord13:0x0186 add sp,0x16 */
extern void  far S13Stop56(void far *h, WORD n);
                                        /* ord13:0x0563 add sp,6 */
extern void  far S13Stop34d(void far *h, WORD n);
                                        /* ord13:0x034b add sp,6 */
extern void  far S13Stop15b(void far *h, WORD n);
                                        /* ord13:0x0315 add sp,6 */
extern void  far Ord47Scroll36(void far *arg, WORD add, WORD step,
                               void (far *cb1)(void far *),
                               void (far *cb2)(void far *));
                                        /* ord47:0x1355 */
extern BYTE  far Ord47Rect55(void far *this_, void far *r);
                                        /* ord47:0x1c97 */
extern WORD  far Ord47Hit2010(void far *this_, WORD x);
                                        /* ord47:0x2010 */
extern void far * far Ord47Find203d(void far *this_, WORD si);
                                        /* ord47:0x203d */
extern void far Ord47Build57(void far *this_, WORD flag);
                                        /* ord47:0x1e55 */
extern void far Ord47Sel13b(void far *this_);   /* ord47:0x1d5a */
extern WORD far Ord47Top2101(void);     /* ord47:0x2101 */
extern void far Ord47Grow52(void far *this_);   /* ord47:0x1bfa */
extern void far Ord47Grow54(void far *this_);   /* ord47:0x1c5b */
extern WORD far Ord47Cnt2122(void far *this_);  /* ord47:0x2122 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_2c8c  (*(void far * near *)0x2c8c)
#define DG_2c8e  (*(WORD near *)0x2c8e)

void far Ord47Wrap51(void far *this_)
{
    Ord47Grow52(this_);                      /* 0x1bf0 call 0x1bfa */
}

void far Ord47Grow52(void far *this_)
{
    Ord47Scroll36((char far *)this_ + 0x18, 0, 7,
        Ord47Sel13b, (void (far *)(void far *))0x2101);
                                            /* 0x1c2c call 0x1355 */
}

void far Ord47Wrap53(void far *this_)
{
    Ord47Grow54(this_);                      /* 0x1c51 call 0x1c5b */
}

void far Ord47Grow54(void far *this_)
{
    Ord47Scroll36((char far *)this_ + 0x18, 1, 7,
        Ord47Sel13b, (void (far *)(void far *))0x2101);
                                            /* 0x1c8d call 0x1355 */
}

BYTE far Ord47Rect55(void far *this_, void far *r)
{
    BYTE f = 0;                             /* 0x1ca9 [bp-3] */
    void far *rr = Ord47Find203d(this_,
        (WORD)(unsigned long)r);
                                            /* 0x1cb8 call 0x203d */
    void far *w = OrdFind42(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x1cd3 add sp,8 */
    WORD hit;

    if (rr != (void far *)0L) {             /* 0x1ce0 66-form cmp */
        hit = Ord5Test((char far *)w + 0x54, rr);
                                            /* 0x1d00 -> dx:ax */
        f = (hit != (WORD)-1) ? 1 : 0;      /* 0x1d10-0x1d1d */
    }
    return f;                               /* 0x1d2c mov al */
}

void far Ord47Walker82(void)
{
    WORD si;

    TrioReg55();                            /* 0x1d74 ord55:0x0000 */
    for (si = 0; si < 7; si++) {            /* 0x1d7a-0x1e1e */
        void far *h = *(void far * far *)
            ((char far *)DG_2c8c + 0x82 + si * 4);
        if (h != (void far *)0L) {
            EhRelease55(h);                 /* 0x1dbf add sp,6 */
            gInstCount += (LONG)(WORD)0;
            *(void far * far *)((char far *)DG_2c8c + 0x82 + si * 4)
                = (void far *)0L;           /* 0x1dfb-0x1e02 */
        }
        Ord47Build57(DG_2c8c, si);          /* 0x1e14 call 0x1e55 */
    }
}

void far Ord47Build57(void far *this_, WORD flag)
{
    WORD di = flag;                         /* 0x1e69 */
    WORD idx = Ord47Hit2010(this_, di);      /* 0x1e80 call 0x2010 */
    LONG geom = *(LONG far *)((char far *)this_ + 0xb6 + di * 4);
                                            /* 0x1e93 66-form */
    LONG lit = *(LONG far *)((char far *)0 + 0x2c90 + di * 4);
                                            /* 0x1ea2 */
    WORD lim = Ord47Top2101();              /* 0x1eb2 call 0x2101 */
    void far *nd;                           /* [bp-6] */
    BYTE f1;                                /* [bp-0x2f] */
    LONG d1, d2, d3;

    TrioReg55();                            /* 0x1e73 ord55:0x0000 */
    if (idx >= lim) {                       /* 0x1eb5 jl */
        nd = (void far *)S13Rel2(idx);      /* 0x1ebe add sp,2 */
        f1 = 1;                             /* 0x1ecb */
        d1 = (LONG)(*(WORD far *)((char far *)nd + 8) * 0x3e8 + 1);
        d2 = (LONG)(*(WORD far *)((char far *)nd + 8) * 0x3e8);
        d3 = d1;
    } else {
        f1 = 0;                             /* 0x1f08 */
        d1 = 8;                             /* 0x1f0c 66-form */
        d2 = 7;
        d3 = 8;
    }
    nd = New(0x15);                         /* 0x1f26 add sp,2 */
    if (nd != (void far *)0L) {
        S13Build(nd, *(void far * far *)((char far *)this_ + 4),
            d2, d3, d1, geom, lit, (WORD)(unsigned long)lit);
                                            /* 0x1f61 add sp,0x16 */
        gInstCount -= 3L;                   /* 0x1f69 66-form sub */
    }
    *(void far * far *)((char far *)this_ + 0x82 + di * 4) = nd;
                                            /* 0x1f87-0x1f8c */
    if (f1) {
        S13Stop56(nd, Ord47Rect55(this_,
            (void far *)(unsigned long)di));
                                            /* 0x1f9f call 0x1c97 */
    }
    S13Stop34d(nd, f1);                     /* 0x1fdb add sp,6 */
    S13Stop15b(nd, 1);                      /* 0x1ff9 add sp,6 */
}

WORD far Ord47Hit2010(void far *this_, WORD x)
{
    WORD si = Ord47Cnt2122(this_);           /* 0x202a call 0x2122 */
    si += x;
    return si + 1;                          /* 0x2035 inc si */
}

void far * far Ord47Find203d(void far *this_, void far *r)
{
    void far *q = (char far *)(void far *)
        *(LONG far *)((char far *)this_ + 8) + 8;
                                            /* 0x205c add dx,8 */
    WORD want = Ord47Hit2010(this_,
        (WORD)(unsigned long)r);             /* 0x206f call 0x2010 */
    WORD si, di = 0;
    BYTE f = 0;
    void far *n;

    for (si = 0; !f; si++) {                /* 0x2082-0x20c7 */
        n = Ord24Node(q, (LONG)(WORD)si);   /* 0x2095 add sp,8 */
        if (*(WORD far *)((char far *)n + 0x17) == want) {
            f = 1;                          /* 0x20ae */
            di = si;                        /* 0x20b2 */
        }
        if ((LONG)si >= *(LONG far *)((char far *)q + 4))
            break;                          /* 0x20b9 66-form jae */
    }
    if (!f)                                 /* 0x20c9 */
        return (void far *)0L;              /* 0x20f2 xor dx/xor ax */
    return Ord24Node(q, (LONG)(WORD)di);    /* 0x20e2 add sp,8 */
}

WORD far Ord47Top2101(void)
{
    return Ord14Count() - 1;                /* 0x2114; dec si */
}

WORD far Ord47Cnt2122(void far *this_)
{
    return *(WORD far *)((char far *)this_ + 0x18);     /* 0x2136 */
}

/* ---- RUN [0x213e,0x21fa) 188 B fx22: the 0x2162-class vtable ---- */
