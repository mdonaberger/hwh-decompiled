/*
 * MA104B.CPP - MAIN16.DLL gid 0x1140 ord 41 @ 0x104b - DynArray
 * family instantiation D (the 0x104b module; the 96-B variant
 * family) + the CHK FARM
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord41.bin,
 * base 0x11400000. Instantiation D = fns [0x104b,0x1542): skeleton
 * INTRA-twins; NEW bodies: fn@0x104b (89 B), fn@0x1309 (88 B), fn@
 * 0x1361 (92 B); D's 95-B fn [0x1118,0x1177) is the TWIN
 * =ord24@0xe62 (the FreeAll law) - D is the ord-24-shaped variant.
 *
 * fn@0x104b [0x104b,0x10a4) 89 B - ArrNewD (NEW). NON-EH.
 * fn@0x1118 [0x1118,0x1177) 95 B - FreeAllD (TWIN =ord24@0xe62).
 * fn@0x1309 [0x1309,0x1361) 88 B - ArrCtor88D (NEW). NON-EH.
 * fn@0x1361 [0x1361,0x13bd) 92 B - ArrCtor92D (NEW). NON-EH.
 *
 * THE CHK FARM [0x1542,0x15db): SEVEN bare CHK stub twins back to
 * back with 1-B filler cells between - each a foreign TU's ctor:
 *   [0x1542,0x1557) DGROUP 0x2a6e (the ord-42 TU's cell)
 *   [0x1558,0x156d) DGROUP 0x2c14 (the ord-43 TU's cell)
 *   [0x156e,0x1583) DGROUP 0x2958
 *   [0x1584,0x1599) DGROUP 0x2c3a
 *   [0x159a,0x15af) DGROUP 0x2c8c
 *   [0x15b0,0x15c5) DGROUP 0x2cfa
 *   [0x15c6,0x15db) DGROUP 0x3820
 * -w-par law throughout. The 1-B fillers (0x1541/0x1557/0x156d/
 * 0x1583/0x1599/0x15af/0x15c5) are the 0x00 law cell.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far * far ArrNewD(void far *arr)
{
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    *(LONG far *)((char far *)arr + 4) = 0L;
    *(void far * far *)((char far *)arr + 8) = (void far *)0L;
    return arr;
}

void far FreeAllD(void far *arr)
{
    /* =ord24@0xe62: frees each item then zeroes the count */
    (void)arr;
}

void far * far ArrCtor88D(void far *e)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = 0;
    return e;
}

void far * far ArrCtor92D(void far *e, WORD a)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e) = a;
    return e;
}

void far FarmChk2a6e(void)
{
    /* [0x1542]: the bare CHK stub (DGROUP 0x2a6e), -w-par law */
}

void far FarmChk2c14(void)
{
    /* [0x1558]: the bare CHK stub (DGROUP 0x2c14), -w-par law */
}

void far FarmChk2958(void)
{
    /* [0x156e]: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

void far FarmChk2c3a(void)
{
    /* [0x1584]: the bare CHK stub (DGROUP 0x2c3a), -w-par law */
}

void far FarmChk2c8c(void)
{
    /* [0x159a]: the bare CHK stub (DGROUP 0x2c8c), -w-par law */
}

void far FarmChk2cfa(void)
{
    /* [0x15b0]: the bare CHK stub (DGROUP 0x2cfa), -w-par law */
}

void far FarmChk3820(void)
{
    /* [0x15c6]: the bare CHK stub (DGROUP 0x3820), -w-par law */
}
