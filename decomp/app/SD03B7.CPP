/*
 * SD03B7.CPP - MAIN16.DLL gid 0x10f0 ord 31 @ 0x03b7 - the 6-tag
 * default-thing invoker (sibling of decomp FUN_10f0_04c1)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord31.bin
 * (3763 B, MD5 d756d71ec357785f155247785b597978), capstone CS_MODE_16,
 * base 0x10f00000. Bytes [0x03b7,0x04c1) 266 B. NOT in the decomp
 * (main16_raw.c has only FUN_10f0_025c/04c1 for this gid) - byte-
 * walked; every call's push sequence cited below.
 *
 * Params (5 words): a=[bp+6], b=[bp+8], c=[bp+0xa], d=[bp+0xc],
 * e=[bp+0xe]; si=a cached 0x03ca, di=b cached 0x03cd. Zero-locals CHK
 * (xor ax,ax 0x03c1). App band, NON-EH.
 *
 * SIX push-cs near calls to 0x025c (ThingDispatch), each add sp,0xe
 * (the LONG tag + 5 words = 14 B cleanup - the callee-pops marshal of
 * the SC025C extern). Push order per call = p6 first, cs last:
 *   0x03da 'ACTR' (0x52544341): (a, b, c, d, e)   0x03d0-0x03e5
 *   0x0404 'ACTN' (0x4e544341): (b*100, c*100+0x63, d, e, a*100)
 *                                 0x03e8-0x0403 (imul 0x64 / +0x63)
 *   0x042d 'EXPR' (0x52505845): (b*100, c*100+0x63, d, e, a*100)
 *                                 0x0411-0x042c (SAME shape as ACTN)
 *   0x0456 'POSE' (0x45534f50): (b*100, c*100+0x63, d, e, a*100)
 *                                 0x043a-0x0455
 *   0x0482 'Im08' (0x38306d49): (b*1000, c*1000+0x3e7, d, e, a*1000)
 *                                 0x0463-0x0481 (imul 0x3e8 / +0x3e7)
 *   0x04ae 'STR#' (0x23525453): (b*10+0x1388, c*10+0x1391, 0L, e? no -
 *                                 the 66 6a 00 dword-0 push takes the
 *                                 d/e slots (marshal law: one 66 6a 00
 *                                 = one LONG 0 arg), a*10+0x1388)
 *                                 0x048f-0x04b3
 * (void) return; pop di/si epilogue 0x04bb-0x04c0.
 *
 * The 0x100-scale ('ACTN'/'EXPR'/'POSE'), 0x3e8-scale ('Im08') and
 * 0x1388-base ('STR#') arithmetic are the byte-real per-tag scalings.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far ThingDispatch(LONG tag, WORD p2, WORD p3, WORD p4,
                              WORD p5, WORD p6);
                             /* FUN_10f0_025c (decomp) - same-segment
                              * push-cs near call; callee pops 0xe */

void far MakeDefaultThings(WORD a, WORD b, WORD c, WORD d, WORD e)
{
    register WORD si = a;    /* 0x03ca */
    register WORD di = b;    /* 0x03cd */

    (void)si; (void)di;
    /* CHK(0): xor ax,ax @ 0x03c1 */
    ThingDispatch(0x52544341L, di, c, d, e, si);        /* 'ACTR' */
    ThingDispatch(0x4e544341L, di * 100, c * 100 + 0x63,
                  d, e, si * 100);                      /* 'ACTN' */
    ThingDispatch(0x52505845L, di * 100, c * 100 + 0x63,
                  d, e, si * 100);                      /* 'EXPR' */
    ThingDispatch(0x45534f50L, di * 100, c * 100 + 0x63,
                  d, e, si * 100);                      /* 'POSE' */
    ThingDispatch(0x38306d49L, di * 1000, c * 1000 + 0x3e7,
                  d, e, si * 1000);                     /* 'Im08' */
    ThingDispatch(0x23525453L, di * 10 + 0x1388,
                  c * 10 + 0x1391, 0L, 0, si * 10 + 0x1388);
                                                 /* 'STR#' */
}
