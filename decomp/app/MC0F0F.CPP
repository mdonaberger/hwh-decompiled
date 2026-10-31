/*
 * MC0F0F.CPP - MAIN16.DLL gid 0x1148 ord 42 @ 0x0f0f - the dispatch
 * register module (fns 9-11; decomp FUN_1148_11e1)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord42.bin,
 * base 0x11480000.
 *
 * fn9  [0x0f0f,0x104b) 316 B - RegGet9 - EH (CHK 0x54; EH reg 0x0f28
 *   bx = ord42:0x0ef9): Op2_119e 0x0f41; assert (ds:0x1963 cell via
 *   seg29:0x1963) 0x0fde; EhTally55 0x0ffd. NON-EH TAIL.
 * fn10 [0x106f,0x11bd) 334 B - RegGet10 - EH (CHK 0x56; EH reg
 *   0x1088 bx = ord42:0x1059): Op2_119e 0x10a1; assert (seg29:
 *   0x1963) 0x1150; EhTally55 0x116f. NON-EH TAIL.
 * fn11 [0x11e1,0x133e) 349 B - RegSet11 (decomp FUN_1148_11e1) -
 *   EH (CHK 0x52; EH reg 0x11fa bx = ord42:0x11cb): Op2_119e 0x1213;
 *   assert (seg29:0x1963) 0x12c9; EhTally55 0x12f0. NON-EH TAIL.
 * RUN [0x104b,0x106f) 36 B (2 fixups, md5 5a3003d8) = the shared
 *   36-B block (=ord25@0xba4 =ord27@0x1944 =ord32@0x1249);
 * RUN [0x11bd,0x11e1) same md5 5a3003d8 (the second placement).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far EhTally55(void far *obj, WORD a);
                             /* seg55:0x030b add sp,6 */
extern void       far Op2_119e(void far *sel);
                             /* seg2:0x119e add sp,4 */
extern void       far ErrAssert29b(void far *cell);
                             /* seg29:0x1963 */

void far RegGet9(void far *a)
{
    EhInit55();                         /* 0x0f28 */
    Op2_119e(a);                        /* 0x0f41 add sp,4 */
    ErrAssert29b((void far *)0L);       /* 0x0fde */
    EhTally55(a, 0);                    /* 0x0ffd add sp,6 */
}

void far RegGet10(void far *a)
{
    EhInit55();                         /* 0x1088 */
    Op2_119e(a);                        /* 0x10a1 add sp,4 */
    ErrAssert29b((void far *)0L);       /* 0x1150 */
    EhTally55(a, 0);                    /* 0x116f add sp,6 */
}

void far RegSet11(void far *a)
{
    EhInit55();                         /* 0x11fa */
    Op2_119e(a);                        /* 0x1213 add sp,4 */
    ErrAssert29b((void far *)0L);       /* 0x12c9 */
    EhTally55(a, 0);                    /* 0x12f0 add sp,6 */
}
