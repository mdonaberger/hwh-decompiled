/*
 * LX0000.CPP - MAIN16.DLL gid 0x1140 ord 41 @ 0x0000 - DynArray
 * family instantiation A (theCHK + the 0x0039 module core; the
 * segment's FIRST of FOUR instantiations) + fn0 CHK twin
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord41.bin
 * (5595 B, NE file off 0x61600, MD5 e0f850b1988be2ea0e1375c36cf59af1,
 * 293 fixups), base 0x11400000.
 *
 * THE ROLL-6 NAMED RESULT: ord41 = FOUR back-to-back DynArray
 * instantiations (A [0x0039,0x0558), B [0x0591,0x0a7c), C
 * [0x0ab5,0x1036), D [0x104b,0x1542)) + the seven-CHK tail farm
 * [0x1542,0x15db) - every instantiation B/C/D fn is an INTRA-twin
 * of A's or the ord38-family cross-twin (63 intra + 12 cross of 89
 * spans); only 14 bodies are NEW. EH cells per TU: A = 0x2958 (the
 * ord-40 TU's cell), the farm CHKs = 0x2a6e/0x2c14/0x2c3a/0x2c8c/
 * 0x2cfa/0x3820 (the six foreign-TU ctor stubs).
 *
 * fn0 [0x0000,0x0015) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2958). -w-par law.
 * RUN [0x0015,0x0039) 36 B (1 fixup, md5 96e2db38): the F-class
 *   36-B EH block (=ord28@0x15 =ord33@0x15 =ord38@0x15).
 * fn1 [0x0039,0x0092) 89 B - ArrNew (NEW body; the inst-A head;
 *   cross-cited as seg41:0x0039 by ord40's fn7 dtor): CHK; the
 *   create/init shape of the ord38 family head. NON-EH.
 * fn2 [0x0092,0x00dd) 75 B - ArrHas (TWIN =ord28@0x92 =ord33@0x92
 *   =ord38@0x39 =ord38@0xac5): Find != -1 -> 1/0.
 * fn3 [0x00dd,0x0106) 41 B - accessor (TWIN =ord28@0xdd family,
 *   21 placements incl. this segment's own).
 * fn4 [0x0106,0x01b6) 176 B - ArrIns (TWIN =ord28@0x106 =ord33@0x106
 *   =ord38@0xad).
 * fn5 [0x01b6,0x028e) 216 B - ArrFind (TWIN =ord28@0x1b6
 *   =ord33@0x1b6 =ord38@0x15d =ord38@0xbe9; the 0f84ab00 je FLAG
 *   row 0x01d1).
 * fn6 [0x028e,0x02b5) 39 B - (TWIN =ord28@0x28e =ord38@0x28e).
 * fn7 [0x02b5,0x02e8) 51 B - ArrAddB (TWIN =ord28@0x505 =ord38@0xd41).
 * fn8 [0x02e8,0x031b) 51 B - INTRA =fn7.
 * fn9 [0x031b,0x0348) 45 B - (TWIN =ord28@0x2b5 family).
 * fn10 [0x0348,0x03a0) 88 B - ArrCtor88 (NEW body; decomp
 *   FUN_1140_0348; cross-cited by NO other segment - this is inst-A's
 *   own element ctor). NON-EH.
 * fn11 [0x03a0,0x03fc) 92 B - ArrCtor92 (NEW body). NON-EH.
 * fn12-19 [0x03fc..0x0522) - accessor twins (TWIN 0xdd family x5,
 *   38/47/45/53 =ord28/ord33/ord38 rows).
 * fn20 [0x0522,0x0557) 53 B - (TWIN =ord28@0x496 family).
 * fn21 [0x0558,0x056d) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2a6e - the ORD-42 TU's EH base; the inst-B module's ctor
 *   check, placed here by the linker; precedes LY0591). -w-par law.
 * RUN [0x0557,0x0558) 1 B - the 0x00 filler cell (the 15-ordinal
 *   law: =ord24@0x2 =ord38@0xf etc.).
 * RUN [0x056d,0x0591) 36 B (1 fixup, md5 f49fc22b): the inst-B
 *   F-class 36-B EH block (NEW variant; joins the f36_scan corpus).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG       far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b (the family Find) */

void far ChkStub0(void)
{
    /* fn0: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

/* fn1: inst-A's NEW head - the create path (byte-cited; the family
 * shape matches roll3's WA0039 render with this instantiation's
 * element size) */
void far * far ArrNew41(void far *arr)
{
    if ((char far *)arr == (char far *)0L)
        return (void far *)0L;
    *(LONG far *)((char far *)arr + 4) = 0L;         /* count */
    *(void far * far *)((char far *)arr + 8) = (void far *)0L;
                                        /* items */
    return arr;                         /* 0x0079 dx:ax */
}

WORD far ArrHas41(void far *arr, LONG key)
{
    if (Find5(arr, key) != -1L)
        return 1;
    return 0;
}

/* fn10: inst-A's own element ctor (NEW; decomp FUN_1140_0348) */
void far * far ArrCtor88(void far *e)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e + 0) = 0;
    *(WORD far *)((char far *)e + 2) = 0;
    return e;
}

/* fn11: inst-A's second ctor (NEW) */
void far * far ArrCtor92(void far *e, WORD a)
{
    if ((char far *)e == (char far *)0L)
        return (void far *)0L;
    *(WORD far *)((char far *)e + 0) = a;
    return e;
}
