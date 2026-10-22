/*
 * OX0A60.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x0a60 - the re-route +
 * world-pair + scene-assign trio (fns 7-9, decomp defs at 0x0a60/
 * 0x0b88) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn7 [0x0a60,0x0a91) 49 B (decomp FUN_1170_0a60) - re-route(this_, n,
 *   mode): if mode == 1: return (0x0a77 je 0xa8d); else Sel11(this_, n)
 *   0x0a85 call 0xe01 add sp,4.
 * fn8 [0x0a91,0x0b6c) 219 B - worldpair(this_, n) (frame 8): r1 =
 *   OrdFind42(0L) 0x0aaf (ord42:0x1db5, push 0 + [0x4f52]/[0x4f50]
 *   dword) -> [bp-6]; r2 = Ord40Get([0x4f50]) 0x0ac5 (ord40:0x0cad
 *   add sp,4) -> [bp-0xa]; Sel11b(this_, n) 0x0ada call 0x1113;
 *   r3 = Ord40Get([0x4f50]) 0x0ae9 (ord40:0x0cff); if r3 == r1
 *   (0x0af0/0x0af5 cmp pair): Ord43Ping([0x4f50]) 0x0b03 (ord43:0x0994
 *   add sp,4); if [this_+0x2f] == 0 (0x0b0d): Ord42Relay(r2, [this_+0x2c],
 *   this_+0x1c, [0x4f50]) 0x0b34 (ord42:0x2023 add sp,0xe - SEVEN
 *   words); if [this_+0x2f] != 0 (0x0b3e): Ord42Extents([0x4f50],
 *   [this_+0x34], [this_+0x38]) 0x0b5d (ord42:0x3b9d add sp,0xc).
 * fn9 [0x0b88,0x0d16) 398 B (decomp FUN_1170_0b88) - sceneassign(this_,
 *   sel, n) (frame 0x3a, EH cell 0x2c8c reg args ax = ord47:0x0000,
 *   bx = ord47:0x0b7a): Init18(&b1) 0x0bb0 (ord18:0x0315 add sp,4);
 *   Ord48Put(this_, sel, n) 0x0bc1 (ord48:0x1d80 add sp,6); keep =
 *   OrdFind42(0L) 0x0bd4 (ord42:0x1db5) -> [bp-0x34]; if
 *   [this_+0x14] == 1 (0x0be4): r = Ord40Get([0x4f50]) 0x0bf9
 *   (ord40:0x0cff); if r == keep: [this_+0x2f] = 0 (0x0c0d);
 *   if [this_+0x2f] == 0 (0x0c15): Ord42Set([0x4f50], [0x2106] (THE
 *   BUILD-TAG CELL read - == 0x2c), &b1) 0x0c2d (ord42:0x1e81 add
 *   sp,0xa); if [this_+0x2f] != 0 (0x0c38): r = Ord40Get again 0x0c49;
 *   if r == keep: Ord42Sync([0x4f50], 0L, 0L) 0x0cc9 (ord42:0x3b9d;
 *   the 0x0c5b 66-form push 0/push 0 pair); else Ord42Extents([0x4f50],
 *   this_+0x34, this_+0x38) 0x0c80 (ord42:0x3be5 add sp,0xc) ->
 *   [bp-0x3c]/[bp-0x38]; Ord42Extents2([0x4f50], &[bp-0x38],
 *   &[bp-0x3c]) 0x0c9a (ord42:0x3be5) -> [bp-0x3c] pair; then
 *   Ord42Move3([0x4f50], [bp-0x38] dword, 0x12, &[bp-0x3c]) 0x0cb6
 *   (ord42:0x3c46 add sp,0x10); [bp-0x3c] += 1L (66-form inc 0x0cbd);
 *   Ord42Sync([0x4f50], [bp-0x3c] dword, same) 0x0cd2 (ord42:0x3b9d);
 *   Sel11b(this_, n) 0x0ce1 call 0x1087; Sel13(this_, n) 0x0cef call
 *   0x0d16; 0x0cf9 Cmp18(&b1, 2) 0x0d00 (ord18:0x0039 add sp,6);
 *   ss:[0x14] restore 0x0d0b.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far Cmp18(void far *buf, WORD mode);
                                        /* ord18:0x0039 add sp,6 */
extern void  far Init18(void far *buf); /* ord18:0x0315 add sp,4 */
extern void far * far OrdFind42(LONG zero);
                                        /* ord42:0x1db5 add sp,8 */
extern void far * far Ord40Get(LONG h); /* ord40:0x0cad add sp,4 */
extern void far * far Ord40Get2(LONG h);/* ord40:0x0cff add sp,4 */
extern void  far Ord43Ping(LONG h);     /* ord43:0x0994 add sp,4 */
extern void  far Ord42Relay(LONG h, WORD c, void far *dst, LONG w);
                                        /* ord42:0x2023 add sp,0xe */
extern void  far Ord42Extents(LONG h, void far *a, void far *b);
                                        /* ord42:0x3b9d add sp,0xc */
extern void  far Ord42Extents2(LONG h, void far *a, void far *b);
                                        /* ord42:0x3be5 add sp,0xc */
extern void  far Ord42Move3(LONG h, LONG a, WORD n, void far *b);
                                        /* ord42:0x3c46 add sp,0x10 */
extern void  far Ord42Set(LONG h, WORD tag, void far *buf);
                                        /* ord42:0x1e81 add sp,0xa */
extern void  far Ord48Put(void far *p, void far *sel, void far *n);
                                        /* ord48:0x1d80 add sp,6 */
extern void  far Ord47Sel11b(void far *this_, void far *n);
                                        /* ord47:0x1087 */
extern void  far Ord47Sel13(void far *this_, void far *n);
                                        /* ord47:0x0d16 */
extern void  far Ord47Sel11c(void far *this_, void far *n);
                                        /* ord47:0x1113 */

#define DG_4f50   (*(WORD near *)0x4f50)
#define DG_4f52   (*(WORD near *)0x4f52)
#define DG_2106   (*(WORD near *)0x2106)    /* THE BUILD-TAG CELL */

void far Ord47Reroute7(void far *this_, void far *n, WORD mode)
{
    if (mode != 1)                          /* 0x0a74 cmp ax,1 */
        Ord47Sel11c(this_, n);               /* 0x0a85 call 0xe01 */
}

void far Ord47WorldPair8(void far *this_, void far *n)
{
    void far *r1;                           /* [bp-6] */
    void far *r2;                           /* [bp-0xa] */

    r1 = OrdFind42(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0aaf add sp,8 */
    r2 = Ord40Get(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0ac5 add sp,4 */
    Ord47Sel11c(this_, n);                   /* 0x0ada call 0x1113 */
    if (Ord40Get2(((LONG)DG_4f52 << 16) | DG_4f50) == r1)
        Ord43Ping(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0b03 add sp,4 */
    if (*(BYTE far *)((char far *)this_ + 0x2f) == 0) {
        Ord42Relay(((LONG)DG_4f52 << 16) | DG_4f50,
            *(WORD far *)((char far *)this_ + 0x2c),
            (char far *)this_ + 0x1c,
            ((LONG)DG_4f52 << 16) | DG_4f50);       /* 0x0b34 */
    }
    if (*(BYTE far *)((char far *)this_ + 0x2f) != 0) {
        Ord42Extents(((LONG)DG_4f52 << 16) | DG_4f50,
            *(void far * far *)((char far *)this_ + 0x34),
            *(void far * far *)((char far *)this_ + 0x38));
                                            /* 0x0b5d add sp,0xc */
    }
}

void far Ord47SceneAssign9(void far *this_, void far *sel, void far *n)
{
    char b1[0x12];                          /* [bp-0x12] */
    void far *keep;                         /* [bp-0x34] */
    void far *r;                            /* [bp-0x40] */
    LONG e1, e2, e3;                        /* [bp-0x3c]/-0x38/-0x34 */

    TrioReg55();                            /* 0x0ba1 ord55:0x0000 */
    Init18(b1);                             /* 0x0bb0 add sp,4 */
    Ord48Put(this_, sel, n);                 /* 0x0bc1 add sp,6 */
    keep = OrdFind42(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0bd4 add sp,8 */
    if (*(WORD far *)((char far *)this_ + 0x14) == 1) {
        r = Ord40Get2(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0bf9 add sp,4 */
        if (r == keep)
            *(BYTE far *)((char far *)this_ + 0x2f) = 0;
                                            /* 0x0c0d */
        if (*(BYTE far *)((char far *)this_ + 0x2f) == 0)
            Ord42Set(((LONG)DG_4f52 << 16) | DG_4f50, DG_2106, b1);
                                            /* 0x0c2d add sp,0xa */
        if (*(BYTE far *)((char far *)this_ + 0x2f) != 0) {
            r = Ord40Get2(((LONG)DG_4f52 << 16) | DG_4f50);
                                            /* 0x0c4a add sp,4 */
            if (r == keep) {
                Ord42Extents(((LONG)DG_4f52 << 16) | DG_4f50,
                    (void far *)0L, (void far *)0L);
                                            /* 0x0cd2 add sp,0xc */
            } else {
                Ord42Extents(((LONG)DG_4f52 << 16) | DG_4f50,
                    (char far *)this_ + 0x34,
                    (char far *)this_ + 0x38);      /* 0x0c80 */
                Ord42Extents2(((LONG)DG_4f52 << 16) | DG_4f50,
                    &e2, &e1);              /* 0x0c9a add sp,0xc */
                Ord42Move3(((LONG)DG_4f52 << 16) | DG_4f50,
                    e2, 0x12, &e1);         /* 0x0cb6 add sp,0x10 */
                e1 += 1L;                   /* 0x0cbd 66-form inc */
                Ord42Extents(((LONG)DG_4f52 << 16) | DG_4f50,
                    (void far *)e1, (void far *)e1);
                                            /* 0x0cd2 add sp,0xc */
            }
        }
        Ord47Sel11b(this_, n);               /* 0x0ce1 call 0x1087 */
        Ord47Sel13(this_, n);                /* 0x0cef call 0x0d16 */
    }
    Cmp18(b1, 2);                           /* 0x0d00 add sp,6 */
}
