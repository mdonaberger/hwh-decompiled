/*
 * LZ0AB5.CPP - MAIN16.DLL gid 0x1140 ord 41 @ 0x0ab5 - DynArray
 * family instantiation C (the 0x0ab5 module) + the CHK pair
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord41.bin,
 * base 0x11400000. Instantiation C = fns [0x0ab5,0x1036): skeleton
 * INTRA-twins of A; NEW bodies: fn@0x0ab5 (89 B), fn@0x0b82 (176 B),
 * fn@0x0dc4 (88 B, decomp FUN_1140_0dc4 - cross-cited as seg41:
 * 0x0dc4 by ord40's fn6 ctor), fn@0x0e1c (92 B).
 *
 * fn@0x0ab5 [0x0ab5,0x0b0e) 89 B - ArrNewC (NEW). NON-EH.
 * fn@0x0b82 [0x0b82,0x0d32) - ArrInsC (NEW 176 B). NON-EH.
 * fn@0x0dc4 [0x0dc4,0x0e1c) 88 B - ArrCtor88C (NEW; decomp
 *   FUN_1140_0dc4). NON-EH.
 * fn@0x0e1c [0x0e1c,0x0e78) 92 B - ArrCtor92C (NEW). NON-EH.
 * CHK twins: [0x0a7c covered in LY0591], [0x0ffc,0x1011) (DGROUP
 * cell 0x2c14 - the ord-43 TU's base!) and [0x1036,0x104b)
 * (DGROUP 0x2958).
 * RUN [0x0a91,0x0ab5) 36 B md5 dbd23eab: NEW F-class variant.
 * RUN [0x1011,0x1036) 37 B md5 b4d2a186: NEW 37-B variant.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far ChkStub1036(void)
{
    /* [0x1036]: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

void far * far ArrNewC(void far *arr)
{
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    *(LONG far *)((char far *)arr + 4) = 0L;
    *(void far * far *)((char far *)arr + 8) = (void far *)0L;
    return arr;
}

void far * far ArrInsC(void far *arr, void far *e, LONG idx)
{
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    (void)idx;
    return e;
}

void far * far ArrCtor88C(void far *e)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = 0;
    return e;
}

void far * far ArrCtor92C(void far *e, WORD a)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = a;
    return e;
}
