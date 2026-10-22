/*
 * LH0C34.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x0c34 - the world
 * move (fn16, 336 B; decomp FUN_1120_0c34)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn16 [0x0c34,0x0d84) 336 B - WorldMove(this, dx [bp+0xc], dy
 *   [bp+0xa]) (decomp FUN_1120_0c34): di = dy; [bp-4] = dx; [bp-6]
 *   = di; [bp-8/-a] = this+0x28 (the Rsrc36); RsrcSetRes36(this+
 *   0x28, [+0x28.0xc]+dx, [+0x28.0xe]+dy) 0x0c80 add sp,8 (ord36:
 *   0x0691); apiSlot40(dx, dy, this+0x42 pair) 0x0ca5 add sp,8;
 *   Pair34B3f(dx, dy, this+0x6f) 0x0cbb add sp,8 (seg34:0x0b3f);
 *   Pair34B3f(dx, dy, this+0x49) 0x0cd1 add sp,8; +0x10 += dy
 *   0x0cdb; +0x12 += dx 0x0ce5; the four-corner rec [bp-0x16..]
 *   from +0x12/+0xe/+0x10/+0xc 0x0cec-0x0d1c; si-loop to +0x1c
 *   count 0x0d21-0x0d79: Fetch24(this+0x18, i) 0x0d3a add sp,8;
 *   Op11_0aeb(item, dx, dy) 0x0d52 add sp,8; Op11_2567(item,
 *   ss:&rec) 0x0d65 add sp,8. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far RsrcSetRes36(void far *r, WORD x, WORD y);
                             /* seg36:0x0691 (LD0536) add sp,8 */
extern void       far Pair34B3f(void far *sub, WORD dx, WORD dy);
                             /* seg34:0x0b3f add sp,8 */
extern void       far Op11_0aeb(void far *item, WORD dx, WORD dy);
                             /* seg11:0x0aeb add sp,8 */
extern void       far Op11_2567(void far *item, void far *rec);
                             /* seg11:0x2567 add sp,8 */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */

/* the [0x4f0c] APIVTBL slot */
extern void       far apiSlot40(WORD a, WORD b, void far *pair);
                             /* es:[bx+0x40] add sp,8 */

void far WorldMove(void far *w, WORD dx, WORD dy)
{
    WORD di = dy;                       /* 0x0c48 */
    WORD rec[4];                        /* [bp-0x16] the corner rec */
    LONG i;
    void far *item;
    void far *rsrc;

    *(void far * far *)&rsrc = (char far *)w + 0x28;
                                        /* 0x0c54-0x0c60 */
    RsrcSetRes36(rsrc,
        *(WORD far *)((char far *)rsrc + 0xc) + dx,
        *(WORD far *)((char far *)rsrc + 0xe) + di);
                                        /* 0x0c80 add sp,8 */
    apiSlot40(dx, di, *(void far * far *)((char far *)w + 0x42));
                                        /* 0x0ca5 add sp,8 */
    Pair34B3f((char far *)w + 0x6f, dx, di);
                                        /* 0x0cbb add sp,8 */
    Pair34B3f((char far *)w + 0x49, dx, di);
                                        /* 0x0cd1 add sp,8 */
    *(WORD far *)((char far *)w + 0x10) += di;       /* 0x0cdb */
    *(WORD far *)((char far *)w + 0x12) += dx;       /* 0x0ce5 */
    rec[0] = *(WORD far *)((char far *)w + 0x12);
                                        /* 0x0cf0 [bp-0x16] */
    rec[1] = *(WORD far *)((char far *)w + 0x12) +
             *(WORD far *)((char far *)w + 0xe);
                                        /* 0x0d01 [bp-0x12] */
    rec[2] = *(WORD far *)((char far *)w + 0x10);
                                        /* 0x0d0b [bp-0x14] */
    rec[3] = *(WORD far *)((char far *)w + 0x10) +
             *(WORD far *)((char far *)w + 0xc);
                                        /* 0x0d1c [bp-0x10] */
    for (i = 0; *(LONG far *)((char far *)w + 0x1c) > i; i += 1L) {
                                        /* 0x0d6d-0x0d79 */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x0d3a */
        Op11_0aeb(item, dx, di);        /* 0x0d52 add sp,8 */
        Op11_2567(item, (void far *)rec);
                                        /* 0x0d65 add sp,8 */
    }
}
