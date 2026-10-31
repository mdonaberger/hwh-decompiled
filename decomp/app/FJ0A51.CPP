/*
 * FJ0A51.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x0a51 - the menu
 * base apply (fn11, 744 B - decomp FUN_10e0_0a51)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn11 [0x0a51,0x0d39) 744 B - MenuBaseApply(mb, a WORD):
 *   CHK(2) 0x0a5b; EH OFF; MenuBaseTick(mb, [bp+a]) lcall
 *   seg48:0x1d80 (FUN_1178_1d80 cell) 0x0a63..0x0a71 (add sp,6);
 *   `cmp word es:[bx+0x14], 3` je 0xb56 (0f 84 d6 00 at 0x0a7c);
 *   the three MenuField2b seg24:0x788 (+0x27/+0x39/+0x4b)
 *   0x0a80..0x0ab3; then the EIGHT MenuSetCell seg12:0x1a58 (1,
 *   +0x7b/+0x71/+0x8f/+0x99/+0xa3/+0xad/+0xb7/+0xc1) 6-byte forms
 *   0x0ab6..0x0b53; mode==2 -> MenuSetCell(1, +0x5d) 0x0b60..0x0b71;
 *   mode==1 -> MenuSetCell(1, +0x67) 0x0b7e..0x0b8f; then the
 *   bool-compute sweep: MenuSetCell((mode==2), +0x5d), ((mode==1),
 *   +0x67), ((mode==2), +0x7b), ((mode!=3), +0x71), ((mode==2 &&
 *   byte [0x4f5c]), +0x8f), ((mode==2), +0x99), ((mode==2), +0xa3),
 *   ((mode==2), +0xad) - the per-cell ENABLE compute with the
 *   [0x4f5c] DGROUP flag gate at 0x0c2c 0x0b92..0x0cb6; the
 *   [bp-3] = (mode==1 && dword [0x2c8c] && [0x2c8c]->+0x2f == 0)
 *   gate 0x0cb9..0x0cee; MenuSetCell([bp-3], +0xb7) 0x0cee..0x0d01;
 *   MenuSetCell((mode==2), +0xc1) 0x0d04..0x0d25; the dup cmp
 *   [bx+0x14],3 tail (jne 0xd32) 0x0d28..0x0d32; return.
 *
 * The [0x2c8c]/[0x2c8e] far pair = the stage-state pointer (DGROUP
 * cells), [0x4f5c] = the demo-flag byte - all three join the
 * DGROUP-immediate class (phase-4 source-derivation notes).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far MenuBaseTick(void far *mb, WORD a);
                             /* seg48:0x1d80 (FUN_1178_1d80 cell) */
extern void       far MenuField2b(void far *fld, void far *mb);
                             /* seg24:0x0788 */
extern void       far MenuSetCell(void far *fld, void far *mb,
                                  WORD en);
                             /* seg12:0x1a58 (FUN_1058_1a58) */

#define FLD(base, off) ((char far *)(base) + (off))
#define StagePtr  (*(void far * near *)0x2c8c)
#define DemoFlag  (*(BYTE near *)0x4f5c)

void far MenuBaseApply(void far *mb, WORD a)
{
    WORD mode = a;                      /* [bp+a] */
    BYTE gr;                            /* [bp-3] */

    MenuBaseTick(mb, a);                /* 0x0a63 */
    if (*(WORD far *)((char far *)mb + 0x14) == 3)   /* 0x0a7c */
        goto fields;                    /* je 0xb56 */
    MenuField2b(FLD(mb, 0x27), mb);     /* 0x0a8a */
    MenuField2b(FLD(mb, 0x39), mb);
    MenuField2b(FLD(mb, 0x4b), mb);
    MenuSetCell(FLD(mb, 0x7b), mb, 1);  /* 0x0ab6 */
    MenuSetCell(FLD(mb, 0x71), mb, 1);
    MenuSetCell(FLD(mb, 0x8f), mb, 1);
    MenuSetCell(FLD(mb, 0x99), mb, 1);
    MenuSetCell(FLD(mb, 0xa3), mb, 1);
    MenuSetCell(FLD(mb, 0xad), mb, 1);
    MenuSetCell(FLD(mb, 0xb7), mb, 1);
    MenuSetCell(FLD(mb, 0xc1), mb, 1);  /* 0x0b42 */
fields:
    if (mode == 2)                      /* 0x0b59 */
        MenuSetCell(FLD(mb, 0x5d), mb, 1);
    if (mode == 1)                      /* 0x0b77 */
        MenuSetCell(FLD(mb, 0x67), mb, 1);
    MenuSetCell(FLD(mb, 0x5d), mb, (WORD)(mode == 2));  /* 0x0b92 */
    MenuSetCell(FLD(mb, 0x67), mb, (WORD)(mode == 1));
    MenuSetCell(FLD(mb, 0x7b), mb, (WORD)(mode == 2));
    MenuSetCell(FLD(mb, 0x71), mb, (WORD)(mode != 3));
    MenuSetCell(FLD(mb, 0x8f), mb,
                (WORD)(mode == 2 && DemoFlag != 0));    /* 0x0c2c */
    MenuSetCell(FLD(mb, 0x99), mb, (WORD)(mode == 2));
    MenuSetCell(FLD(mb, 0xa3), mb, (WORD)(mode == 2));
    MenuSetCell(FLD(mb, 0xad), mb, (WORD)(mode == 2));
    gr = 0;                             /* 0x0cb9 */
    if (mode == 1) {                    /* 0x0cbd */
        if (StagePtr != (void far *)0L &&
            *(BYTE far *)((char far *)StagePtr + 0x2f) == 0)
            gr = 1;                     /* 0x0cda */
    } else if (mode == 2) {
        gr = 1;                         /* 0x0cea */
    }
    MenuSetCell(FLD(mb, 0xb7), mb, (WORD)gr);           /* 0x0cee */
    MenuSetCell(FLD(mb, 0xc1), mb, (WORD)(mode == 2));  /* 0x0d04 */
    /* 0x0d28: the dup cmp tail */
}
