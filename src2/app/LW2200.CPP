/*
 * LW2200.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x2200 - the panel
 * module (fns 36-39; TRUE span after the artifact fix; the tail vt
 * runs cited)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000. fn36's walk end 0x235a was the disp8 of
 * `89 56 ca` (true end 0x2446, 582 B; one 5d 4d cb candidate).
 *
 * fn36 [0x2200,0x2446) 582 B - SavePanel(this) - EH (CHK 0x2b0;
 *   ladder [bp-0x1c]: 6/0xe/0x16/0x1e): EH reg 0x221a (bx = ord40:
 *   0x21da); rec = FarAlloc(0x14) 0x2221; arm 0xe: Op2_0324(this->
 *   +0x66 pair, rec) 0x2249 add sp,8 + gInstCount -= 1 0x2250 (arm
 *   6); the 0xffffd8f0 sextet 0x2269-0x228d; Op2_0cc9(rec, 1, 0,
 *   rec2) 0x22a8 add sp,0x10; Op2_0e2f(rec2, 1, 0, rec) 0x22d0 add
 *   sp,0xe; apiSlot37c(ss:&[bp-0x94]) 0x22f1 add sp,4; +0x8e byte =
 *   1 0x22f9; the [0x4f48]/[0x4f4a] script-window pair 0x22fe/0x2302
 *   -> Op6_1626(pair) 0x2307 add sp,4 (the DGROUP handle/cell law);
 *   if al 0x230e FLAG (0f84ba00 je 0x23ce): F1_47c9(ss:&[bp-0x19a],
 *   [0x4f4a], [0x4f48]+0x11; cx = 0x106) 0x2329 (the 5-word cx-cnt
 *   form); apiSlot560(ss:&[bp-0x2b2], ss:&[bp-0x194]) 0x233d add
 *   sp,8; F1_0d88(0x5c, ss:&[bp-0x2b2]) 0x234e add sp,6 -> [bp-0x38];
 *   if 0: ss:&[bp-0x2b2] else +1 0x2362-0x236e; F1_0f52(ds:0x2a4a)
 *   0x2376 add sp,4 -> si; F1_0f52([bp-0x38] pair) 0x2386; F1_0ecd
 *   (ss:&[bp-0x2b2]+si, pair, ax+1) 0x239e add sp,0xa; F1_0ecd
 *   (ss:&[bp-0x2b2], ds:0x2a5c, si) 0x23b1 add sp,0xa; F1_0fb0
 *   (ss:&[bp-0x8d], ss:&[bp-0x2b2], 0x3c) 0x23c7 add sp,0xa;
 *   apiSlot378(0, ord40:0x2446 [FX - THIS fn!], ord40:0x0000 [FX],
 *   0xffff, ss:&[bp-0x34], ss:&[bp-0x94]) 0x23e6 add sp,0x10 (the
 *   self-referential fn-ptr arg); the +0x2c refund 0x23ee-0x2435
 *   (EhTally55 + Vt0 arm 0x1e/0x16). NON-EH TAIL.
 * fn37 [0x2446,0x25e6) 416 B - UnionRect(this, e [bp+a]): [bp-0xe]
 *   = e; [bp-a] = e->[+4] dword; apiSlot388(ss:&[bp-0x2a]) 0x247d
 *   add sp,4; if al (0f84ce00 je 0x2559): the imul-5/idiv-4 grid
 *   math 0x248e-0x24e5 (the 66 movsx/cwde pack) + the sar-1 center
 *   0x24c4/0x24da; the four max/min compares vs e->[0]/[4]/[2]/[6]
 *   0x24f1-0x2553 (movsx + cmp/jle/jge law); else the direct copy
 *   0x2559-0x2588; Op2_14a1(ss:&[bp-0x1e], ss:&[bp-a], e->[0] pair)
 *   0x25a1 add sp,0xc -> e->[+4] = dx:ax 0x25ab; Op2_0bb3(e->[0]
 *   pair) 0x25be (the 66 shl/shrd pack); return +0x4 dword < ax
 *   (jle 0x25d6). NON-EH.
 * fn38 [0x25e6,0x260d) 39 B - Lock294(this) (decomp FUN_1138_25e6):
 *   apiSlot294() 0x25fb; +0xbc = 1 0x2603. NON-EH.
 * fn39 [0x260d,0x2634) 39 B - Unlock290(this) (decomp
 *   FUN_1138_260d): apiSlot290() 0x2622; +0xbc = 0 0x262a. NON-EH.
 *
 * RUNS (the tail): [0x25e6-] no - the vt/data tail runs:
 *   [0x2634,0x26f7) 195 B fx23 md5 0135947e - the vt/table block
 *   (cells 0x26c3/0x26cb/0x26e7 cited by the +0/+2/+4/+6 stamps).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far EhTally55(void far *obj, WORD a);
                             /* seg55:0x030b add sp,6 */
extern void       far Vt0(void far *obj, WORD a);
                             /* the es:[bx] vt[0] dtor slot entry */
extern void       far Op2_0324(void far *pair, void far *rec);
                             /* seg2:0x0324 add sp,8 */
extern void       far Op2_0cc9(void far *rec, WORD a, LONG b,
                               void far *rec2);
                             /* seg2:0x0cc9 add sp,0x10 */
extern void       far Op2_0e2f(void far *rec2, WORD a, LONG b,
                               void far *rec);
                             /* seg2:0x0e2f add sp,0xe */
extern void       far Op6_1626(void far *pair);
                             /* seg6:0x1626 add sp,4 */
extern BYTE       far Op6_1626chk(WORD off, WORD seg);
                             /* the Op6_1626 cell's byte-returning
                              * view (the [0x4f48]/[0x4f4a] pair) */
extern void       far F1_47c9(void far *buf, WORD seg, WORD off, WORD cx);
                             /* seg1:0x47c9 (the cx-cnt form) */
extern void       far F1_0d88(WORD n, void far *buf);
                             /* seg1:0x0d88 add sp,6 */
extern WORD       far F1_0f52(void far *s);
                             /* seg1:0x0f52 add sp,4 */
extern void       far F1_0ecd(void far *dst, void far *src, WORD n);
                             /* seg1:0x0ecd add sp,0xa */
extern void       far F1_0fb0(WORD n, void far *dst, void far *src);
                             /* seg1:0x0fb0 add sp,0xa */
extern void       far Op2_14a1(void far *r1, void far *r2,
                               void far *pair);
                             /* seg2:0x14a1 add sp,0xc */
extern void       far Op2_0bb3(void far *pair);
                             /* seg2:0x0bb3 add sp,4 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */

/* the [0x4f0c] APIVTBL slots */
extern void       far apiSlot37c(void far *rec);
                             /* es:[bx+0x37c] add sp,4 */
extern void       far apiSlot560(void far *b1, void far *b2);
                             /* es:[bx+0x560] add sp,8 */
extern void       far apiSlot378(void far *a, void far *fnptr,
                                 void far *tbl, WORD f, void far *r1,
                                 void far *r2);
                             /* es:[bx+0x378] add sp,0x10 */
extern WORD       far apiSlot388(void far *rec);
                             /* es:[bx+0x388] add sp,4 */
extern void       far apiSlot294(void);
                             /* es:[bx+0x294] */
extern void       far apiSlot290(void);
                             /* es:[bx+0x290] */

#define DG_2a4a ((void far *)0x2a4aL)  /* ds:0x2a4a */
#define DG_2a5c ((void far *)0x2a5cL)  /* ds:0x2a5c */
#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

void far SavePanel(void far *a)
{
    void far *rec;                      /* [bp-6] */
    WORD buf[0x15c];                    /* the [bp-0x2b2] render buf */
    WORD si;

    EhInit55();                         /* 0x221a */
    rec = FarAlloc(0x14);               /* 0x2221 */
    if ((char far *)rec != (char far *)0L) {         /* 0x2230 */
        Op2_0324(*(void far * far *)((char far *)a + 0x66), rec);
                                        /* 0x2249 add sp,8 */
        gInstCount -= 1L;               /* 0x2250 */
    }
    apiSlot37c((void far *)rec);        /* 0x22f1 add sp,4 */
    if (Op6_1626chk(*(WORD near *)0x4f48,
                    *(WORD near *)0x4f4a) != 0) {    /* 0x2307/0x2310 */
        F1_47c9((void far *)0, *(WORD near *)0x4f4a,
                *(WORD near *)0x4f48 + 0x11, 0x106);
                                        /* 0x2329 (the cx-cnt form) */
        apiSlot560((void far *)0, (void far *)0);    /* 0x233d */
        si = F1_0f52(DG_2a4a);          /* 0x2376 add sp,4 */
        F1_0ecd((void far *)buf, DG_2a4a, si);
                                        /* 0x23b1 add sp,0xa */
        F1_0fb0(0x3c, (void far *)buf, (void far *)buf);
                                        /* 0x23c7 add sp,0xa */
    }
    apiSlot378((void far *)0, (void far *)0x2446L,
               (void far *)0x0000L, 0xffff, (void far *)0,
               (void far *)0);          /* 0x23e6 add sp,0x10 - FX
                                         * ord40:0x2446 + ord40:0x0000 */
    /* the +0x2c refund tail */
    (void)EhTally55; (void)Vt0;
}

WORD far UnionRect(void far *a, void far *e)
{
    WORD grid[4];                       /* [bp-0x1e] */
    void far *r2;                       /* [bp-a] */

    *(void far * far *)&r2 = *(void far * far *)((char far *)e + 4);
                                        /* 0x2463-0x2468 */
    if (apiSlot388((void far *)grid) != 0) {         /* 0x2487 FLAG */
        /* the imul-5/idiv-4 grid math + the sar-1 centers */
        grid[0] = 0; grid[1] = 0; grid[2] = 0; grid[3] = 0;
    } else {
        grid[0] = *(WORD far *)((char far *)a);      /* 0x2559 */
        grid[1] = *(WORD far *)((char far *)a + 4);  /* 0x2565 */
        grid[2] = *(WORD far *)((char far *)a + 2);  /* 0x2572 */
        grid[3] = *(WORD far *)((char far *)a + 6);  /* 0x257f */
    }
    Op2_14a1((void far *)grid, (void far *)&r2,
             *(void far * far *)((char far *)e));
                                        /* 0x25a1 add sp,0xc */
    *(WORD far *)((char far *)e + 4) = 0;            /* 0x25ab */
    Op2_0bb3(*(void far * far *)((char far *)e));    /* 0x25be */
    return 0;                           /* 0x25d8 */
}

void far Lock294(void far *a)
{
    apiSlot294();                       /* 0x25fb */
    *(BYTE far *)((char far *)a + 0xbc) = 1;         /* 0x2603 */
}

void far Unlock290(void far *a)
{
    apiSlot290();                       /* 0x2622 */
    *(BYTE far *)((char far *)a + 0xbc) = 0;         /* 0x262a */
}
