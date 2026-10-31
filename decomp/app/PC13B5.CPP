/*
 * PC13B5.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x13b5 - the select
 * engine + the fn36 wrapper pair + the [0x2c8c] walker + the 494-B
 * node builder (fns 37-43, decomp defs at 0x154f/0x164a) - EH cell
 * DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn37 [0x13b5,0x1469) 180 B - select37(this_, flag) (frame 2): di =
 *   flag 0x13c9; idx = Ord47Hit38(this_, flag) 0x13d5 call 0x1838 ->
 *   [bp-4]; if idx == -1 (0x13de): return; LOOP si<6 (0x13e4-0x142a):
 *   S13Busy([p+si*4+0x9e]) 0x13fd (ord13:0x05f0 add sp,4); if al:
 *   S13Stop56([p+si*4+0x9e], 0) 0x141f (ord13:0x0563 add sp,6);
 *   S13Stop56([p+di*4+0x9e], 1) 0x1443 (add sp,6); Ord43Route([this_+8],
 *   idx) 0x1459 (ord43:0x0611 add sp,6).
 * fn38 [0x1469,0x148e) 37 B - wrap38(this_): push [0x2c8e]/[0x2c8c];
 *   call fn39 0x1484 call 0x148e add sp,4.
 * fn39 [0x148e,0x14ca) 60 B - scroll39(this_) (frame 0): Ord47Scroll36
 *   (this_, this_+0x1a, 0, 6, ord47:0x154f, ord47:0x1876) 0x14c0 call
 *   0x1355 add sp,0x14 (the callback cells are ord47:0x154f and
 *   ord47:0x1876 far pointers pushed 0x14a0-0x14a9).
 * fn40 [0x14ca,0x14ef) 37 B - wrap40(this_): push [0x2c8e]/[0x2c8c];
 *   call fn41 0x14e5 call 0x14ef add sp,4.
 * fn41 [0x14ef,0x152b) 60 B - scroll41(this_): same as fn39 with
 *   flag = 1 (0x150e push 1).
 * fn42 [0x154f,0x1626) 215 B (decomp FUN_1170_154f) - walker15 (frame
 *   0x22, EH cell 0x2c8c reg args ax = ord47:0x0000, bx =
 *   ord47:0x1539): LOOP si<6 (0x156d-0x1613, 0f 8c jl): h =
 *   [[0x2c8c]+si*4+0x9e] (0x157d les bx,[0x2c8c]); if nonzero:
 *   ehRelease (0x15b4 ord55:0x030b add sp,6; movzx; gInstCount += ax;
 *   state 0xe); vt[0] call 3 (0x15d8 es:[bx] add sp,6; state 6);
 *   [[0x2c8c]+si*4+0x9e] = 0 (0x15f0-0x15f7); Ord47Build43(this_, si)
 *   0x1609 call 0x164a add sp,6; ss:[0x14] restore 0x161a.
 * fn43 [0x164a,0x1838) 494 B (decomp FUN_1170_164a) - THE NODE BUILDER
 *   (frame 0x42, EH cell 0x2c8c reg args ax = ord47:0x0000, bx =
 *   ord47:0x1634): di = flag; idx = Ord47Hit38(this_, flag) 0x1675
 *   call 0x1838 -> [bp-0x26]; geom = [this_+di*4+0xd2] dword (0x1688
 *   66-form) -> [bp-0x2a]; lit = [di*4+0x2cac] DGROUP dword (0x1697
 *   bx = di*4; mov ax,[bx+0x2cae]; mov dx,[bx+0x2cac]) -> [bp-0x2e];
 *   if idx != -1 (0x16a9 0f 84 je): S13Rel(idx, 0) 0x16b3 (ord48:0x105f
 *   add sp,4) -> [bp-0x40]; r = OrdFind42([this_+8]) 0x16cf (ord42:
 *   0x1db5) -> [bp-0x44]; [bp-0x2f] = 1; match = ([r->[0x64]]->[+4]
 *   == idx) 0x16e3-0x16f7; d1 = [node+8]*0xa+3 (0x16fa-0x1709 cwde
 *   66-form) -> [bp-0x3c]; d2 = [node+8]*0xa+2 (0x1710) -> [bp-0x34];
 *   d3 = [node+8]*0xa+3 (0x1720) -> [bp-0x38]; else (0x1737): flags 0,
 *   d1 = 5, d2 = 5, d3 = 6; nd = New(0x15) 0x175a (ord1:0x402a) ->
 *   [bp-6]; if nd: state 0xe; S13Build(nd, this_+4/6, d2, d3, d1,
 *   geom, lit, [bp-0x2e]) 0x1795 (ord13:0x0186 add sp,0x16 - ELEVEN
 *   words); gInstCount -= 3 (0x179c 66-form); state 6;
 *   [[this_]+di*4+0x9e] = nd (0x17b0-0x17bf); if [bp-0x2f]:
 *   S13Stop56(nd, match) 0x17e3 (ord13:0x0563 add sp,6);
 *   S13Stop34d(nd, [bp-0x2f]) 0x1803 (ord13:0x034b add sp,6);
 *   S13Stop15b(nd, 1) 0x1821 (ord13:0x0315 add sp,6); ss:[0x14]
 *   restore 0x182b.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far EhRelease55(void far *old);
                                        /* ord55:0x030b add sp,6 */
extern void far * far New(WORD cb);     /* ord1:0x402a */
extern WORD  far S13Busy(void far *h);  /* ord13:0x05f0 add sp,4 */
extern void  far S13Stop56(void far *h, WORD n);
                                        /* ord13:0x0563 add sp,6 */
extern void  far S13Stop34d(void far *h, WORD n);
                                        /* ord13:0x034b add sp,6 */
extern void  far S13Stop15b(void far *h, WORD n);
                                        /* ord13:0x0315 add sp,6 */
extern void far * far S13Rel(WORD idx, WORD n); /* ord48:0x105f add sp,4 */
extern void far * far OrdFind42(LONG zero);
                                        /* ord42:0x1db5 add sp,8 */
extern void  far S13Build(void far *nd, void far *key, LONG d2,
                          LONG d3, LONG d1, LONG geom, LONG lit,
                          WORD f);
                                        /* ord13:0x0186 add sp,0x16 */
extern void  far Ord43Route(void far *key, WORD idx);
                                        /* ord43:0x0611 add sp,6 */
extern WORD  far Ord47Hit38(void far *this_, WORD flag);
                                        /* ord47:0x1838 */
extern void  far Ord47Scroll36(void far *arg, WORD add, WORD step,
                               void (far *cb1)(void far *),
                               void (far *cb2)(void far *));
                                        /* ord47:0x1355 */
extern void  far Ord47Build43(void far *this_, WORD flag);
                                        /* ord47:0x164a */
extern void  far Ord47Sel15(void far *this_);   /* ord47:0x154f */
extern void  far Ord47Scroll39(void far *this_);        /* ord47:0x148e */
extern void  far Ord47Scroll41(void far *this_);        /* ord47:0x14ef */
extern void  far Ord47Walker15(void);                   /* ord47:0x154f */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_2c8c  (*(void far * near *)0x2c8c)
#define DG_2c8e  (*(WORD near *)0x2c8e)

void far Ord47Select37(void far *this_, WORD flag)
{
    WORD si;
    WORD idx = Ord47Hit38(this_, flag);      /* 0x13d5 call 0x1838 */

    if (idx == (WORD)-1)                    /* 0x13de cmp -1 */
        return;                             /* 0x13e2 je 0x1460 */
    for (si = 0; si < 6; si++) {            /* 0x13e4-0x142a */
        void far *h = *(void far * far *)
            ((char far *)this_ + 0x9e + si * 4);
        if (S13Busy(h))                     /* 0x13fd add sp,4 */
            S13Stop56(h, 0);                /* 0x141f add sp,6 */
    }
    S13Stop56(*(void far * far *)
        ((char far *)this_ + 0x9e + flag * 4), 1);
                                            /* 0x1443 add sp,6 */
    Ord43Route(*(void far * far *)((char far *)this_ + 8), idx);
                                            /* 0x1459 add sp,6 */
}

void far Ord47Wrap38(void far *this_)
{
    Ord47Scroll39(this_);                    /* 0x1484 call 0x148e */
}

void far Ord47Scroll39(void far *this_)
{
    Ord47Scroll36((char far *)this_ + 0x1a, 0, 6,
        Ord47Sel15, (void (far *)(void far *))0x1876);
                                            /* 0x14c0 call 0x1355
                             * callbacks ord47:0x154f / ord47:0x1876 */
}

void far Ord47Wrap40(void far *this_)
{
    Ord47Scroll41(this_);                    /* 0x14e5 call 0x14ef */
}

void far Ord47Scroll41(void far *this_)
{
    Ord47Scroll36((char far *)this_ + 0x1a, 1, 6,
        Ord47Sel15, (void (far *)(void far *))0x1876);
                                            /* 0x1521 call 0x1355 */
}

void far Ord47Walker15(void)
{
    WORD si;

    TrioReg55();                            /* 0x1569 ord55:0x0000 */
    for (si = 0; si < 6; si++) {            /* 0x156d-0x1613 */
        void far *h = *(void far * far *)
            ((char far *)DG_2c8c + 0x9e + si * 4);
        if (h != (void far *)0L) {
            EhRelease55(h);                 /* 0x15b4 add sp,6 */
            gInstCount += (LONG)(WORD)0;    /* 0x15bb movzx add */
            /* 0x15c5 state 0xe; vt[0] call 3; 0x15de state 6 */
            *(void far * far *)((char far *)DG_2c8c + 0x9e + si * 4)
                = (void far *)0L;           /* 0x15f0-0x15f7 */
        }
        Ord47Build43(DG_2c8c, si);          /* 0x1609 call 0x164a */
    }
}

void far Ord47Build43(void far *this_, WORD flag)
{
    WORD di = flag;                         /* 0x165e */
    WORD idx = Ord47Hit38(this_, di);        /* 0x1675 call 0x1838 */
    LONG geom = *(LONG far *)((char far *)this_ + 0xd2 + di * 4);
                                            /* 0x1688 66-form */
    LONG lit = *(LONG far *)((char far *)0 + 0x2cac + di * 4);
                                            /* 0x1697 DGROUP table */
    void far *r;                            /* [bp-0x44] */
    BYTE f1, f2;                            /* [bp-0x2f]/[bp-0x30] */
    LONG d1, d2, d3;                        /* [bp-0x3c]/-0x38/-0x34 */
    void far *nd;                           /* [bp-6] */

    TrioReg55();                            /* 0x1668 ord55:0x0000 */
    if (idx != (WORD)-1) {                  /* 0x16a9 0f 84 je */
        nd = (void far *)S13Rel(idx, 0);    /* 0x16b3 add sp,4 */
        r = OrdFind42(*(LONG far *)((char far *)this_ + 8));
                                            /* 0x16cf add sp,8 */
        f1 = 1;                             /* 0x16dc */
        f2 = (*(WORD far *)
              (*(LONG far *)((char far *)r + 0x64) + 4) == idx)
            ? 1 : 0;                        /* 0x16e3-0x16f7 */
        d1 = (LONG)(*(WORD far *)((char far *)nd + 8) * 0xa + 3);
                                            /* 0x1701-0x1709 cwde */
        d2 = (LONG)(*(WORD far *)((char far *)nd + 8) * 0xa + 2);
                                            /* 0x1714-0x171c */
        d3 = d1;                            /* 0x1720-0x172f */
    } else {
        f1 = 0;                             /* 0x1737 */
        f2 = 0;
        d1 = 5;                             /* 0x173f 66-form */
        d2 = 5;
        d3 = 6;
    }
    nd = New(0x15);                         /* 0x175a add sp,2 */
    if (nd != (void far *)0L) {             /* 0x1767 or ax,dx */
        S13Build(nd, *(void far * far *)((char far *)this_ + 4),
            d2, d3, d1, geom, lit, (WORD)(unsigned long)lit);
                                            /* 0x1795 add sp,0x16 */
        gInstCount -= 3L;                   /* 0x179c 66-form sub */
    }
    *(void far * far *)((char far *)this_ + 0x9e + di * 4) = nd;
                                            /* 0x17ba-0x17bf */
    if (f1)
        S13Stop56(nd, f2);                  /* 0x17e3 add sp,6 */
    S13Stop34d(nd, f1);                     /* 0x1803 add sp,6 */
    S13Stop15b(nd, 1);                      /* 0x1821 add sp,6 */
}
