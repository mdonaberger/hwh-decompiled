/*
 * FH06E3.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x06e3 - the menu
 * band enablers (fns 6-8)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn06 [0x06e3,0x07cc) 233 B - MenuBaseArm(this, a LONG): CHK(0);
 *   EH OFF; the UNROLLED field sweep: three MenuField2 lcall
 *   seg24:0x71c (RF0575-band cell; +0x27, +0x39, +0x4b) then NINE
 *   MenuField1 lcall seg12:0x1bb9 (+0x5d, +0x67, +0x71, +0x7b,
 *   +0x8f, +0x85, +0x99, +0xa3, +0xad, +0xb7, +0xc1 - the literal
 *   unrolled copies the ord-31 fn06/fn07 law predicts to HOLD
 *   size) 0x0724..0x07b7; MenuBaseRefresh(this) lcall
 *   seg48:0x1d4a 0x07ba..0x07c5 (add sp,4). NON-EH.
 * fn07 [0x07cc,0x08dd) 273 B - MenuBaseArm2(this, a LONG): CHK(0);
 *   EH OFF; three MenuField2 seg24:0x71c (+0x27/+0x39/+0x4b) then
 *   ELEVEN MenuField1b lcall seg12:0x1b29 (the +0x5d..+0xc1 sweep,
 *   one per field) 0x0813..0x08d6. NON-EH.
 * fn08 [0x08dd,0x0928)  75 B - MenuBaseGray(this, a LONG): CHK(0);
 *   EH OFF; three MenuField2b lcall seg24:0x788 (+0x27/+0x39/+0x4b)
 *   0x08ee..0x0924. NON-EH.
 *
 * The three are the literal-unrolled family (byte-cited arm rows:
 * 0x27/0x39/0x4b = the +0x14-mode triple; 0x5d..0xc1 = the 11
 * field cells at 0x0a/0x14 stride). The 24:0x71c/0x788 cells =
 * the ord-24 band (roll2's RF0575..RG0F0E family).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far MenuField2(void far *fld);
                             /* seg24:0x071c (FUN_10b8_071c) - ONE far
                              * arg (the push blocks are mov ax,[bp+6];
                              * add ax,OFF; push [bp+8]; push ax;
                              * lcall; add sp,4 = 18 B per site; the
                              * mb pair the R1 draft pushed is NOT in
                              * the target ABI - the +168 over-render) */
extern void       far MenuField1(void far *fld);
                             /* seg12:0x1bb9 (FUN_1058_1bb9); 1-arg */
extern void       far MenuField1b(void far *fld);
                             /* seg12:0x1b29 (FUN_1058_1b29); 1-arg */
extern void       far MenuField2b(void far *fld);
                             /* seg24:0x0788 (FUN_10b8_0788); 1-arg */
extern void       far MenuBaseRefresh(void far *mb);
                             /* seg48:0x1d4a (FUN_1178_1d4a cell);
                              * 1-arg (push [bp+8]; push [bp+6];
                              * add sp,4 at 0x07ba) */

#define FLD(base, off) ((char far *)(base) + (off))

void far MenuBaseArm(void far *mb, LONG a)
{
    (void)a;
    /* fn06's TRUE offset row (0x06f4..0x07b7): 0x67, 0x5d, 0x71,
     * 0x7b, 0x8f, 0x85, 0x99, 0xa3, 0xad, 0xb7, 0xc1 - ELEVEN sites;
     * the R1 draft had fn07's 0x27/0x39/0x4b head here by mistake */
    MenuField1(FLD(mb, 0x67));
    MenuField1(FLD(mb, 0x5d));
    MenuField1(FLD(mb, 0x71));
    MenuField1(FLD(mb, 0x7b));
    MenuField1(FLD(mb, 0x8f));
    MenuField1(FLD(mb, 0x85));
    MenuField1(FLD(mb, 0x99));
    MenuField1(FLD(mb, 0xa3));
    MenuField1(FLD(mb, 0xad));
    MenuField1(FLD(mb, 0xb7));
    MenuField1(FLD(mb, 0xc1));
    MenuBaseRefresh(mb);                /* 0x07ba */
}

void far MenuBaseArm2(void far *mb, LONG a)
{
    (void)a;
    /* fn07 = 0x27, 0x39, 0x4b, then the eleven 0x67..0xc1
     * (0x07dd..0x08d6) - FOURTEEN 1-arg sites */
    MenuField2(FLD(mb, 0x27));          /* 0x07dd */
    MenuField2(FLD(mb, 0x39));
    MenuField2(FLD(mb, 0x4b));
    MenuField1b(FLD(mb, 0x67));         /* 0x0813 */
    MenuField1b(FLD(mb, 0x5d));
    MenuField1b(FLD(mb, 0x71));
    MenuField1b(FLD(mb, 0x7b));
    MenuField1b(FLD(mb, 0x8f));
    MenuField1b(FLD(mb, 0x85));
    MenuField1b(FLD(mb, 0x99));
    MenuField1b(FLD(mb, 0xa3));
    MenuField1b(FLD(mb, 0xad));
    MenuField1b(FLD(mb, 0xb7));
    MenuField1b(FLD(mb, 0xc1));         /* 0x08c7 */
}

void far MenuBaseGray(void far *mb, LONG a)
{
    (void)a;
    MenuField2b(FLD(mb, 0x27));         /* 0x08ee */
    MenuField2b(FLD(mb, 0x39));
    MenuField2b(FLD(mb, 0x4b));
}
