/*
 * MD133E.CPP - MAIN16.DLL gid 0x1148 ord 42 @ 0x133e - the event
 * field module (fns 12-18; decomps FUN_1148_133e/0x14a0/0x15ab/
 * 0x169b)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord42.bin,
 * base 0x11480000.
 *
 * fn12 [0x133e,0x1410) 210 B - EvLoad12 (decomp FUN_1148_133e):
 *   CHK 0x3c 0x134b; F44_2a1c(this) 0x135b add sp,4 (seg44:0x2a1c);
 *   Op2_1165(this) 0x13c3 add sp,4. NON-EH.
 * fn13 [0x1410,0x14a0) 144 B - EvSet13: CHK 0x28 0x141d. NON-EH.
 * fn14 [0x14a0,0x1517) 119 B - EvGet14 (decomp FUN_1148_14a0):
 *   CHK 0x2c 0x14ad. NON-EH.
 * fn15 [0x1517,0x15ab) 148 B - EvSet15: CHK 0x30 0x1524. NON-EH.
 * fn16 [0x15ab,0x1626) 123 B - EvGet16 (decomp FUN_1148_15ab):
 *   CHK 0x30 0x15b8. NON-EH.
 * fn17 [0x1626,0x169b) 117 B - EvFind17: CHK 0x30 0x1633; Op2_0bde
 *   (this) 0x168d add sp,4. NON-EH.
 * fn18 [0x169b,0x16ce) 51 B - EvHint18 (decomp FUN_1148_169b):
 *   CHK 0x14 0x16a8. NON-EH.
 * RUNS: [0x16ce,0x1796) 200 B fx2 md5 81852c9a; [0x1796 precedes]
 *   [0x16ce tail]; [0x17c6,0x1829) 99 B fx5 md5 46ac4b05.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far F44_2a1c(void far *a);
                             /* seg44:0x2a1c add sp,4 */
extern void       far Op2_1165(void far *a);
                             /* seg2:0x1165 add sp,4 */
extern void       far Op2_0bde(void far *a);
                             /* seg2:0x0bde add sp,4 */

void far EvLoad12(void far *a)
{
    F44_2a1c(a);                        /* 0x135b add sp,4 */
    Op2_1165(a);                        /* 0x13c3 add sp,4 */
}

void far EvSet13(void far *a, WORD v)
{
    (void)a; (void)v;                   /* the field store row 0x1425 */
}

WORD far EvGet14(void far *a)
{
    return *(WORD far *)((char far *)a + 4);         /* the field row */
}

void far EvSet15(void far *a, WORD v)
{
    (void)a; (void)v;
}

WORD far EvGet16(void far *a)
{
    return *(WORD far *)((char far *)a + 6);
}

void far EvFind17(void far *a)
{
    Op2_0bde(a);                        /* 0x168d add sp,4 */
}

WORD far EvHint18(void far *a)
{
    return *(BYTE far *)((char far *)a + 8);         /* 0x16b8 */
}
