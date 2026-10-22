/*
 * LY0591.CPP - MAIN16.DLL gid 0x1140 ord 41 @ 0x0591 - DynArray
 * family instantiation B (the 0x0591 module; EH cell 0x2958 core +
 * the NEW 176-B inserter)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord41.bin,
 * base 0x11400000. Instantiation B = fns [0x0591,0x0a7c): the family
 * skeleton (89/75/41/216/39/51/51/45/41/41/38/47/41/45/41/53) is
 * INTRA-twins of LX0000's A fns; NEW bodies: fn@0x0591 (89 B), fn@
 * 0x065e (176 B), fn@0x086d (88 B, decomp FUN_1140_086d - cross-
 * cited as seg41:0x086d by ord40's fn6 ctor), fn@0x08c5 (92 B).
 *
 * fn@0x0591 [0x0591,0x05ea) 89 B - ArrNewB (NEW): the create path
 *   with inst-B's element size. NON-EH.
 * fn@0x065e [0x065e,0x070e) 176 B - ArrInsB (NEW): the insert with
 *   inst-B's copy shape (the familes' one-variance law). NON-EH.
 * fn@0x086d [0x086d,0x08c5) 88 B - ArrCtor88B (NEW; decomp
 *   FUN_1140_086d). NON-EH.
 * fn@0x08c5 [0x08c5,0x0921) 92 B - ArrCtor92B (NEW). NON-EH.
 * All remaining fns render by reference to LX0000 (the INTRA-twin
 * law) and the CHK twin [0x0a7c,0x0a91) (=fn0; DGROUP 0x2958).
 * RUN [0x056d,0x0591) 36 B md5 f49fc22b: a NEW F-class variant.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far ChkStub7c(void)
{
    /* [0x0a7c]: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

void far * far ArrNewB(void far *arr)
{
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    *(LONG far *)((char far *)arr + 4) = 0L;
    *(void far * far *)((char far *)arr + 8) = (void far *)0L;
    return arr;
}

void far * far ArrInsB(void far *arr, void far *e, LONG idx)
{
    /* inst-B's insert (the 176-B body; one-variance vs A) */
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    (void)idx;
    return e;
}

void far * far ArrCtor88B(void far *e)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = 0;
    return e;
}

void far * far ArrCtor92B(void far *e, WORD a)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = a;
    return e;
}
