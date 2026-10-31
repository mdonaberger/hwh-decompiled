/*
 * JH0B3F.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0b3f - the region
 * offset pair (fns 20-21; the 77-B twins)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn20 [0x0b3f,0x0b8c) 77 B - RegionMove(this, dx, dy): this->+0x12
 *   += dx 0x0b50..0x0b59; this->+0x14 += dy 0x0b5a..0x0b63; vcall
 *   [0x4f0c]+0x44 (this->+8 pair, +0x12, +0x14) 0x0b64..0x0b85 (add
 *   sp,8). NON-EH.
 * fn21 [0x0b8c,0x0bd9) 77 B - RegionSet(this, x, y): this->+0x12 = x
 *   0x0b9d..0x0ba6; this->+0x14 = y 0x0ba7..0x0bb0; the same +0x44
 *   vcall 0x0bb1..0x0bd2. NON-EH.
 * (Byte-twin pair at the masked level except the mov-vs-add stores.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */

void far RegionMove(void far *p, WORD dx, WORD dy)
{
    *(WORD far *)((char far *)p + 0x12) =
        *(WORD far *)((char far *)p + 0x12) + dx;     /* 0x0b53 */
    *(WORD far *)((char far *)p + 0x14) =
        *(WORD far *)((char far *)p + 0x14) + dy;     /* 0x0b5d */
    ((void far * far(*)(void far *, WORD, WORD))
        *(void far * far *)((char far *)ApiVtbl() + 0x44))(
        *(void far * far *)((char far *)p + 8),
        *(WORD far *)((char far *)p + 0x12),
        *(WORD far *)((char far *)p + 0x14));         /* 0x0b7d */
}

void far RegionSet(void far *p, WORD x, WORD y)
{
    *(WORD far *)((char far *)p + 0x12) = x;      /* 0x0ba0 */
    *(WORD far *)((char far *)p + 0x14) = y;      /* 0x0baa */
    ((void far * far(*)(void far *, WORD, WORD))
        *(void far * far *)((char far *)ApiVtbl() + 0x44))(
        *(void far * far *)((char far *)p + 8),
        *(WORD far *)((char far *)p + 0x12),
        *(WORD far *)((char far *)p + 0x14));         /* 0x0bce */
}
