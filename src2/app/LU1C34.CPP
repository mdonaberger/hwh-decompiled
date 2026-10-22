/*
 * LU1C34.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x1c34 - the color
 * and channel module (fns 25-31; fn29 = fn28's INTRA-twin)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000.
 *
 * fn25 [0x1c09,0x1c34) 43 B - Prep42(this): F42_22ee(this) 0x1c29
 *   add sp,4 (value dropped). NON-EH.
 * fn26 [0x1c34,0x1cf9) 197 B - DoColors(this): ScreenPos pair via
 *   F37_1472(this) 0x1c61 (seg37:0x1472) + F37_152a(this) 0x1c90
 *   (seg37:0x152a); F42_2944(this) 0x1ccf add sp,4; F42_2675(this)
 *   0x1ceb add sp,4. NON-EH.
 * fn27 [0x1cf9,0x1d50) 87 B - Chan7(this): F12_07e7(this) 0x1d17
 *   add sp,4; F43_091e(this) 0x1d2d add sp,4; F50_14c8(this) 0x1d45
 *   add sp,4 (seg50:0x14c8). NON-EH.
 * fn28 [0x1d50,0x1da6) 86 B - Chan8(this): F12_0874(this) 0x1d6b;
 *   F12_069c(this) 0x1d83; F50_1f0b(this) 0x1d9b add sp,4. NON-EH.
 * fn29 [0x1da6,0x1dfc) 86 B - Chan9(this) = fn28's INTRA-twin with
 *   F12_08ad/F12_06dc/F50_1fb0 0x1dc1/0x1dd9/0x1df1 (the literal
 *   sibling law - one slot row per copy, NO factoring). NON-EH.
 * fn30 [0x1dfc,0x1e2a) 46 B - ChanA(this): F12_08e6(this) 0x1e17
 *   add sp,4. NON-EH.
 * fn31 [0x1e2a,0x1e74) 74 B - ChanB(this, a): GetFlag82(this) 0x1e42
 *   (near call 0xc1b); F44_2f79(a) 0x1e60 add sp,4 (seg44:0x2f79).
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far F42_22ee(void far *a);
                             /* seg42:0x22ee add sp,4 */
extern void       far F37_1472(void far *a);
                             /* seg37:0x1472 (LL1472) */
extern void       far F37_152a(void far *a);
                             /* seg37:0x152a (LL1472) */
extern void       far F42_2944(void far *a);
                             /* seg42:0x2944 add sp,4 */
extern void       far F42_2675(void far *a);
                             /* seg42:0x2675 add sp,4 */
extern void       far F12_07e7(void far *a);
                             /* seg12:0x07e7 add sp,4 */
extern void       far F43_091e(void far *a);
                             /* seg43:0x091e add sp,4 */
extern void       far F50_14c8(void far *a);
                             /* seg50:0x14c8 add sp,4 */
extern void       far F12_0874(void far *a);
                             /* seg12:0x0874 add sp,4 */
extern void       far F12_069c(void far *a);
                             /* seg12:0x069c add sp,4 */
extern void       far F50_1f0b(void far *a);
                             /* seg50:0x1f0b add sp,4 */
extern void       far F12_08ad(void far *a);
                             /* seg12:0x08ad add sp,4 */
extern void       far F12_06dc(void far *a);
                             /* seg12:0x06dc add sp,4 */
extern void       far F50_1fb0(void far *a);
                             /* seg50:0x1fb0 add sp,4 */
extern void       far F12_08e6(void far *a);
                             /* seg12:0x08e6 add sp,4 */
extern BYTE       far GetFlag82(void far *a);
                             /* fn14 (LR0A6F) */
extern void       far F44_2f79(void far *a);
                             /* seg44:0x2f79 add sp,4 */

void far Prep42(void far *a)
{
    F42_22ee(a);                        /* 0x1c29 add sp,4 */
}

void far DoColors(void far *a)
{
    F37_1472(a);                        /* 0x1c61 */
    F37_152a(a);                        /* 0x1c90 */
    F42_2944(a);                        /* 0x1ccf add sp,4 */
    F42_2675(a);                        /* 0x1ceb add sp,4 */
}

void far Chan7(void far *a)
{
    F12_07e7(a);                        /* 0x1d17 add sp,4 */
    F43_091e(a);                        /* 0x1d2d add sp,4 */
    F50_14c8(a);                        /* 0x1d45 add sp,4 */
}

void far Chan8(void far *a)
{
    F12_0874(a);                        /* 0x1d6b */
    F12_069c(a);                        /* 0x1d83 */
    F50_1f0b(a);                        /* 0x1d9b add sp,4 */
}

void far Chan9(void far *a)
{
    F12_08ad(a);                        /* 0x1dc1 */
    F12_06dc(a);                        /* 0x1dd9 */
    F50_1fb0(a);                        /* 0x1df1 add sp,4 */
}

void far ChanA(void far *a)
{
    F12_08e6(a);                        /* 0x1e17 add sp,4 */
}

void far ChanB(void far *a, WORD w)
{
    GetFlag82(a);                       /* 0x1e42 near call 0xc1b */
    F44_2f79((void far *)(unsigned)w);  /* 0x1e60 add sp,4 */
}
