/*
 * FI0928.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x0928 - the menu
 * delta adder + the mode enabler (fns 9-10)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn09 [0x0928,0x0951) 41 B - MenuBaseDelta(mb, dy LONG, dx WORD):
 *   les bx,[bp+6]; +0x10 += [bp+a] word; +0x12 += [bp+c] word
 *   0x0939..0x094c. NON-EH. (The position-delta accumulator.)
 * fn10 [0x0951,0x0a51) 256 B - MenuBaseMode(mb, mode WORD) (decomp
 *   FUN_10e0_0951): CHK(0); si=mode; the dup cmp si,3 at 0x0966/
 *   0x096b then jne 0xa14 (0f 85 a2 00 at 0x096e - the 386-branch
 *   row); mode==3 -> the EIGHT-field sweep MenuField1b
 *   seg12:0x1b29 (+0x7b, +0x71, +0x8f, +0x99, +0xa3, +0xad,
 *   +0xb7, +0xc1, +0x85) 0x0972..0x0a11; fall: mode==2 skip the
 *   +0x5d arm (je 0xa2b) 0x0a14; MenuField1b(+0x5d) 0x0a19..;
 *   mode==1 skip the +0x67 arm (je 0xa42) 0x0a2b; MenuField1b
 *   (+0x67) 0x0a30..; then the dup `cmp word es:[bx+0x14], 3` at
 *   0x0a45/0x0a48 (jne 0xa4c - the zero-disp jcc pair the walk
 *   counts) 0x0a42..0x0a4c; return.
 *
 * FLAG: fn10's `jne 0x96b`-style ZERO-DISPLACEMENT jump pairs
 * (75 00 at 0x0969/0x0a4a) = the compiler's compare-collapse
 * artifact - the 66-form/386-branch class's sibling (the byte-
 * right source shape rides the same open cell as TT025C).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far MenuField1b(void far *fld, void far *mb);
                             /* seg12:0x1b29 (FUN_1058_1b29) */

#define FLD(base, off) ((char far *)(base) + (off))

void far MenuBaseDelta(void far *mb, LONG dy, WORD dx)
{
    *(WORD far *)((char far *)mb + 0x10) += (WORD)dy;  /* 0x093f */
    *(WORD far *)((char far *)mb + 0x12) += dx;        /* 0x0949 */
}

void far MenuBaseMode(void far *mb, WORD mode)
{
    register WORD m = mode;             /* si 0x0963 */

    if (m == 3) {                       /* 0x096e (0f 85 a2 00) */
        MenuField1b(FLD(mb, 0x7b), mb); /* 0x0972 */
        MenuField1b(FLD(mb, 0x71), mb);
        MenuField1b(FLD(mb, 0x8f), mb);
        MenuField1b(FLD(mb, 0x99), mb);
        MenuField1b(FLD(mb, 0xa3), mb);
        MenuField1b(FLD(mb, 0xad), mb);
        MenuField1b(FLD(mb, 0xb7), mb);
        MenuField1b(FLD(mb, 0xc1), mb);
        MenuField1b(FLD(mb, 0x85), mb); /* 0x0a02 */
    }
    if (m != 2)                         /* 0x0a17 je 0xa2b */
        MenuField1b(FLD(mb, 0x5d), mb); /* 0x0a19 */
    if (m != 1)                         /* 0x0a2e je 0xa42 */
        MenuField1b(FLD(mb, 0x67), mb); /* 0x0a30 */
    /* 0x0a45: the dup cmp [bx+0x14],3 tail (zero-disp jcc pair) */
}
