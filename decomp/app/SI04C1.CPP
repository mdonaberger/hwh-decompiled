/*
 * SI04C1.CPP - MAIN16.DLL gid 0x10f0 ord 31 @ 0x04c1 - the 2-tag
 * invoker (decomp FUN_10f0_04c1)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord31.bin
 * (3763 B, MD5 d756d71ec357785f155247785b597978), capstone CS_MODE_16,
 * base 0x10f00000. Bytes [0x04c1,0x0521) 96 B, decomp FUN_10f0_04c1
 * (main16_raw.c:18485) - the body below follows the decomp verbatim;
 * the disasm matches line-for-line.
 *
 * Params (5 words): a=[bp+6], b=[bp+8], c=[bp+0xa], d=[bp+0xc],
 * e=[bp+0xe]; si=a 0x04d4, di=b 0x04d7. Zero-locals CHK 0x04cb.
 * App band, NON-EH.
 *
 * TWO push-cs near calls to 0x025c, each add sp,0xe:
 *   0x04e5 'SCNE' (0x454e4353): (b, c, d, e, a)   0x04da-0x04ef
 *   0x050e 'Im08' (0x38306d49): (b*10, c*10+9, d, e, a*10)
 *                                 0x04f2-0x0513 (imul 0xa / +9)
 * (void) return; pop di/si epilogue 0x051b-0x0520.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far ThingDispatch(LONG tag, WORD p2, WORD p3, WORD p4,
                              WORD p5, WORD p6);
                             /* FUN_10f0_025c (decomp) - same-segment
                              * push-cs near call; callee pops 0xe */

void far MakeSceneThings(int a, int b, int c, int d, int e)
{
    register WORD si = (WORD)a;   /* 0x04d4 */
    register WORD di = (WORD)b;   /* 0x04d7 */

    (void)si; (void)di;
    /* CHK(0): xor ax,ax @ 0x04cb */
    ThingDispatch(0x454e4353L, di, (WORD)c, (WORD)d, (WORD)e, si);
                                                 /* 'SCNE' */
    ThingDispatch(0x38306d49L, di * 10, (WORD)(c * 10 + 9),
                  (WORD)d, (WORD)e, si * 10);    /* 'Im08' */
}
