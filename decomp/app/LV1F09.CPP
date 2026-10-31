/*
 * LV1F09.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x1f09 - the tag and
 * toggle module (fns 32-35; decomp FUN_1138_1f09)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000.
 *
 * fn32 [0x1f09,0x1ff8) 239 B - SetTags(this, on [bp+a]) (decomp
 *   FUN_1138_1f09): Op2_0b88 x4 0x1f4a/0x1f5f/0x1f8d/0x1fa2 (the
 *   quad arm); F42_3b9d(this, 0, 0) 0x1f6f/0x1fb2 add sp,0xc;
 *   F45_025c(this) 0x1fcc add sp,4 (seg45:0x025c); F44_2daa(this)
 *   0x1fed add sp,4. NON-EH.
 * fn33 [0x1ff8,0x204a) 82 B - Sync52(this): F52_1147(this) 0x2013/
 *   0x2028 add sp,4 (seg52:0x1147 x2 - the twin-sub-list pair);
 *   F50_1550(this) 0x203e add sp,4. NON-EH.
 * fn34 [0x204a,0x2111) 199 B - Sel31(this): GetSel28 pair 0x206e
 *   (near call 0xcad); F12_07c7(this) 0x208d add sp,4; F49_0ffc
 *   (this) 0x20a1 add sp,4 (seg49:0x0ffc); apiSlot324(this) 0x20c6
 *   (lcall es:[bx+0x324]); F29_1a98(this) 0x20d6 add sp,4 (seg29:
 *   0x1a98); apiSlot328(this) 0x20e8; F29_1a98 again 0x20f8.
 *   NON-EH.
 * fn35 [0x2111,0x213b) 42 B - Test82Ret(this): GetFlag82(this)
 *   0x212a (near call 0xc1b); if 0 return (0x2132 jne). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far Op2_0b88(void far *a);
                             /* seg2:0x0b88 add sp,4 */
extern void       far F42_3b9d(void far *a, LONG x, LONG y);
                             /* seg42:0x3b9d add sp,0xc */
extern void       far F45_025c(void far *a);
                             /* seg45:0x025c add sp,4 */
extern void       far F44_2daa(void far *a);
                             /* seg44:0x2daa add sp,4 */
extern void       far F52_1147(void far *a);
                             /* seg52:0x1147 add sp,4 */
extern void       far F50_1550(void far *a);
                             /* seg50:0x1550 add sp,4 */
extern void far * far GetSel28(void far *a);
                             /* fn17 (LR0A6F) */
extern void       far F12_07c7(void far *a);
                             /* seg12:0x07c7 add sp,4 */
extern void       far F49_0ffc(void far *a);
                             /* seg49:0x0ffc add sp,4 */
extern void       far F29_1a98(void far *a);
                             /* seg29:0x1a98 add sp,4 */
extern BYTE       far GetFlag82(void far *a);
                             /* fn14 (LR0A6F) */

/* the [0x4f0c] APIVTBL slots */
extern void       far apiSlot324(void far *a);
                             /* es:[bx+0x324] */
extern void       far apiSlot328(void far *a);
                             /* es:[bx+0x328] */

void far SetTags(void far *a, WORD on)
{
    Op2_0b88(a);                        /* 0x1f4a */
    Op2_0b88(a);                        /* 0x1f5f */
    F42_3b9d(a, 0L, 0L);                /* 0x1f6f add sp,0xc */
    Op2_0b88(a);                        /* 0x1f8d */
    Op2_0b88(a);                        /* 0x1fa2 */
    F42_3b9d(a, 0L, 0L);                /* 0x1fb2 add sp,0xc */
    F45_025c(a);                        /* 0x1fcc add sp,4 */
    F44_2daa(a);                        /* 0x1fed add sp,4 */
    (void)on;
}

void far Sync52(void far *a)
{
    F52_1147(a);                        /* 0x2013 add sp,4 */
    F52_1147(a);                        /* 0x2028 add sp,4 */
    F50_1550(a);                        /* 0x203e add sp,4 */
}

void far Sel31(void far *a)
{
    GetSel28(a);                        /* 0x206e near call 0xcad */
    F12_07c7(a);                        /* 0x208d add sp,4 */
    F49_0ffc(a);                        /* 0x20a1 add sp,4 */
    apiSlot324(a);                      /* 0x20c6 */
    F29_1a98(a);                        /* 0x20d6 add sp,4 */
    apiSlot328(a);                      /* 0x20e8 */
    F29_1a98(a);                        /* 0x20f8 add sp,4 */
}

void far Test82Ret(void far *a)
{
    if (GetFlag82(a) == 0)              /* 0x2130 */
        return;                         /* 0x2134 */
}
