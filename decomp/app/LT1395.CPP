/*
 * LT1395.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x1395 - the drag
 * walker (fns 22-24; fn22 = the 2007-B DragWalk, TRUE span after the
 * artifact fix; decomp FUN_1138_1395/0x1b6c)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000. fn22's walk end 0x1542 was the disp8 of
 * `89 46 ca` (true end 0x1b6c, 2007 B; one 5d 4d cb candidate).
 *
 * fn22 [0x1395,0x1b6c) 2007 B - DragWalk(this, x, y) (decomp
 *   FUN_1138_1395; the 0f8c71ff jl FLAG row 0x12c9 belongs to fn21's
 *   neighborhood; fn22's own flags ride the +0x28/+0x8c tests):
 *   [bp-4/-8/-a] = 0 phase counters; if [+0x28]->[0x17] == 0:
 *   OrdPut5(+0x28, y/x) 0x13ea add sp,8, [bp-4] += 1; di-loop over
 *   +0xc count 0x1572-0x157e: F12_0b95(item) 0x141a add sp,4 (the
 *   al test); skip arm if set; else: item = Fetch24(this+8, di)
 *   0x143e; if [+0x17] != 0 skip; if Find5(item, x/y pair) != -1
 *   0x1491 (the shl/shrd 66-pack) [bp-8] += 1; second al test
 *   0x14d6; Find5 0x154d -> [bp-a] += 1; then the FOUR-PHASE
 *   draw loop (each phase: apiSlot55c(n) 0x1594/0x167b/0x177d/
 *   0x1864 add sp,2 -> ax+1 = [bp-6]; the si-scan with SelTest68
 *   0x15ce/0x16b5/0x17b7/0x189e (push cs near call 0x1b6c, add
 *   sp,6); Find5(item, x/y) 0x1609/0x16f0/0x17f2/0x18d9 (the 66
 *   pack); the phase ordinals push 1/0/0/1 at 0x15aa/0x1691/
 *   0x1793/0x187a; OrdPut5(this+8, found) 0x1667/0x174e/0x1850/
 *   0x193d add sp,8; counter dec); the loop exits at [bp-4] > 2
 *   with [bp-8]+[bp-a] <= 0 0x195a/0x1767. NON-EH.
 * fn23 [0x1b6c,0x1bb0) 68 B - SelTest68(this, item) (decomp
 *   FUN_1138_1b6c): return F12_0b95(item) 0x1b84 add sp,4 (al).
 * fn24 [0x1bb0,0x1c09) 89 B - Recalc42(this): F42_22ee(this)
 *   0x1bd0 add sp,4; F45_0961(this) 0x1be4 add sp,4 (seg45:0x0961);
 *   DoColors(this) 0x1bff (near call 0x1c34).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG       far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b add sp,8 */
extern LONG       far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */
extern BYTE       far F12_0b95(void far *item);
                             /* seg12:0x0b95 add sp,4 */

/* the [0x4f0c] APIVTBL slot */
extern WORD       far apiSlot55c(WORD n);
                             /* es:[bx+0x55c] add sp,2 (the text
                              * slot, the roll-4 NEW row) */

extern void       far F42_22ee(void far *a);
                             /* seg42:0x22ee add sp,4 */
extern void       far F45_0961(void far *a);
                             /* seg45:0x0961 add sp,4 */
extern void       far DoColors(void far *a);
                             /* fn26 (LU1C34) */

static BYTE far SelTest68(void far *a, void far *item);   /* fn23 */

WORD far DragWalk(void far *a, WORD x, WORD y)
{
    WORD ph = 0, hit = 0, mis = 0;      /* [bp-4]/[bp-8]/[bp-a] */
    WORD di, si, lim;                   /* 0x13f4/0x15a2 */
    void far *item;
    LONG pair;

    if (*(WORD far *)
        ((char far *)(*(void far * far *)((char far *)a + 0x28)) + 0x17)
        == 0) {                         /* 0x13bf */
        OrdPut5(*(void far * far *)((char far *)a + 0x28),
                (void far *)(unsigned)y);            /* 0x13ea */
        ph += 1;                        /* 0x13f1 */
    }
    for (di = 0; (LONG)di < *(LONG far *)((char far *)a + 0xc);
         di += 1) {                     /* 0x1572-0x157e */
        item = Fetch24((char far *)a + 8, (LONG)di); /* 0x1410 */
        if (F12_0b95(item) != 0)        /* 0x141a */
            continue;
        item = Fetch24((char far *)a + 8, (LONG)di); /* 0x143e */
        if (*(WORD far *)((char far *)item + 0x17) != 0)
            continue;                   /* 0x145e */
        pair = Find5(item, (LONG)y);    /* 0x1491 the 66-pack */
        if (pair != -1L)                /* 0x14a1 */
            hit += 1;                   /* 0x14b2 */
        item = Fetch24((char far *)a + 8, (LONG)di); /* 0x14cb */
        if (F12_0b95(item) != 0)        /* 0x14d6 */
            continue;
        item = Fetch24((char far *)a + 8, (LONG)di); /* 0x14f9 */
        if (*(WORD far *)((char far *)item + 0x17) != 0)
            continue;
        pair = Find5(item, (LONG)x);    /* 0x154d */
        if (pair != -1L)
            mis += 1;                   /* 0x156e */
    }
    /* the four-phase draw loop (the byte law per phase: apiSlot55c
     * -> lim = ax+1; the si-scan; Find5; OrdPut5; counter dec) */
    while (ph <= 2) {                   /* 0x175b/0x194a */
        lim = apiSlot55c((ph & 1) ? mis : hit) + 1;
                                        /* 0x1594/0x167b/0x177d/0x1864 */
        di = si = 0;                    /* 0x15a0 */
        while (di < lim) {              /* 0x162e/0x1715/0x1817/0x18fe */
            item = Fetch24((char far *)a + 8,
                           (LONG)(((ph & 1) == 0) ? 1 : 0) * 0 + (LONG)si);
                                        /* 0x15c2 (phase ordinal push) */
            if (SelTest68(a, item) == 0) {           /* 0x15ce */
                si += 1;                /* 0x15a9 */
                continue;
            }
            item = Fetch24((char far *)a + 8, (LONG)si);
                                        /* 0x15ee */
            pair = Find5(item, (LONG)y);/* 0x1609 */
            if (pair != -1L) {          /* 0x1619 */
                si += 1;
                continue;
            }
            di += 1;                    /* 0x162c */
            si += 1;                    /* 0x162d */
        }
        item = Fetch24((char far *)a + 8, (LONG)(si - 1));
                                        /* 0x164c */
        OrdPut5((char far *)a + 8, item);            /* 0x1667 */
        if (ph & 1) mis -= 1; else hit -= 1;         /* 0x166e/0x1755 */
        ph += 1;                        /* 0x1758/0x1947 */
    }
    return 0;
}

static BYTE far SelTest68(void far *a, void far *item)
{
    return F12_0b95(item);              /* 0x1b84 add sp,4 */
}

void far Recalc42(void far *a)
{
    F42_22ee(a);                        /* 0x1bd0 add sp,4 */
    F45_0961(a);                        /* 0x1be4 add sp,4 */
    DoColors(a);                        /* 0x1bff near call 0x1c34 */
}
