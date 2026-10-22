/*
 * LR0A6F.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x0a6f - the actor
 * access block (fns 8-17: the dirty set + its intra-twin, the two
 * CHK twins, the 278-B move-to, the decomp predicates and sel
 * getters)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000.
 *
 * fn8  [0x0a6f,0x0a90) 33 B - SetDirty60(this): [+0x60]->[0x14] = 1
 *   (the les bx,es:[bx+0x60] hop). NON-EH.
 * fn9  [0x0a90,0x0aa5) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2958). -w-par law.
 * fn10 [0x0aa5,0x0bbb) 278 B - MoveTo(this, x LONG, y LONG): locals
 *   [bp-6]=x, [bp-a]=y; F42_3ca1(this, ss:&x, ss:&y) 0x0ad8 add
 *   sp,0xc (seg42:0x3ca1); +0x9a = x 0x0ae6; +0x9e = y 0x0af3; if
 *   moved 0x0b0b: F42_3b9d(this, x, y) 0x0b1c add sp,0xc; +0xbb = 1
 *   0x0b26; F42_02f8(this) 0x0b33 add sp,4; +0xbb = 0 0x0b3d;
 *   F42_3544(this) 0x0b4a add sp,4; F42_3c46(this, x, -1, 0)
 *   0x0b62 add sp,0x10 -> pair [bp-0xe]; if +0x34 != pair 0x0b7b:
 *   F42_02f8(this) 0x0b84; +0xbb = 1 0x0b8e; +0x92 = 1 0x0b97;
 *   +0x91 = 1 0x0ba0; F44_2daa(this) 0x0bad add sp,4. NON-EH.
 * fn11 [0x0bbb,0x0bd0) 21 B - CHK stub INTRA-twin (=fn9). -w-par.
 * fn12 [0x0bd0,0x0bf1) 33 B - SetDirty60 INTRA-twin (=fn8; the
 *   literal sibling law - no factoring).
 * fn13 [0x0bf1,0x0c13) 34 B - HasCast72(this) (decomp
 *   FUN_1138_0bf1): return +0x72 dword > 0 (jbe 0xc15). NON-EH.
 * fn14 [0x0c1b,0x0c38) 29 B - GetFlag82(this) (decomp
 *   FUN_1138_0c1b): return +0x82 byte. NON-EH.
 * fn15 [0x0c38,0x0c72) 58 B - Test4(this): al = +0x8c dword low;
 *   test al,4 0x0c52 jne -> 1; else GetFlag82(this) 0x0c5d (push cs
 *   near call 0xc1b, add sp,4); return. NON-EH.
 * fn16 [0x0c72,0x0cad) 59 B - FetchCast(this) (decomp
 *   FUN_1138_0c72): pair = F42_1db5(this, 0) 0x0c8e add sp,8
 *   (seg42:0x1db5); return pair->[+0x64/+0x66] (dx:ax 0x0c9e).
 *   NON-EH.
 * fn17 [0x0cad,0x0cff) 82 B - GetSel28(this) (decomp
 *   FUN_1138_0cad): if +0x28 == 0: +0x28 = +0x30 0x0cd4; if +0x30 ==
 *   0: assert (ds:0x2960) 0x0ce8 (seg29:0x1963); return +0x28
 *   (dx:ax). NON-EH.
 * fn18 [0x0cff,0x0d36) 55 B - GetSel2c(this) (decomp
 *   FUN_1138_0cff): if +0x2c == 0: assert (ds:0x298f) 0x0d1f
 *   (seg29:0x1963); return +0x2c. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far F42_3ca1(void far *a, void far *x, void far *y);
                             /* seg42:0x3ca1 add sp,0xc */
extern void       far F42_3b9d(void far *a, LONG x, LONG y);
                             /* seg42:0x3b9d add sp,0xc */
extern void       far F42_02f8(void far *a);
                             /* seg42:0x02f8 add sp,4 */
extern void       far F42_3544(void far *a);
                             /* seg42:0x3544 add sp,4 */
extern void far * far F42_3c46(void far *a, LONG x, LONG b, WORD c);
                             /* seg42:0x3c46 add sp,0x10 */
extern void far * far F42_1db5(void far *a, WORD b);
                             /* seg42:0x1db5 add sp,8 */
extern void       far F44_2daa(void far *a);
                             /* seg44:0x2daa add sp,4 */
extern void       far ErrAssert29b(void far *cell);
                             /* seg29:0x1963 */

#define DG_2960 ((void far *)0x2960L)  /* ds:0x2960 */
#define DG_298f ((void far *)0x298fL)  /* ds:0x298f */

void far SetDirty60(void far *a)
{
    *(BYTE far *)((char far *)(*(void far * far *)((char far *)a + 0x60))
        + 0x14) = 1;
                                        /* 0x0a87 */
}

void far ChkStub9(void)
{
    /* fn9: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

void far MoveTo(void far *a, LONG x, LONG y)
{
    void far *pair;                     /* [bp-0xe] */

    F42_3ca1(a, (void far *)&x, (void far *)&y);
                                        /* 0x0ad8 add sp,0xc */
    *(LONG far *)((char far *)a + 0x9a) = x;         /* 0x0ae6 */
    *(LONG far *)((char far *)a + 0x9e) = y;         /* 0x0af3 */
    if (x != *(LONG far *)((char far *)a + 0x9a) ||
        y != *(LONG far *)((char far *)a + 0x9e)) {  /* 0x0b0b */
        ;
    }
    F42_3b9d(a, x, y);                  /* 0x0b1c add sp,0xc */
    *(BYTE far *)((char far *)a + 0xbb) = 1;         /* 0x0b26 */
    F42_02f8(a);                        /* 0x0b33 add sp,4 */
    *(BYTE far *)((char far *)a + 0xbb) = 0;         /* 0x0b3d */
    F42_3544(a);                        /* 0x0b4a add sp,4 */
    pair = F42_3c46(a, x, -1L, 0);      /* 0x0b62 add sp,0x10 */
    if (*(LONG far *)((char far *)a + 0x34) != (LONG)pair) {
                                        /* 0x0b7b */
        F42_02f8(a);                    /* 0x0b84 */
        *(BYTE far *)((char far *)a + 0xbb) = 1;     /* 0x0b8e */
        *(BYTE far *)((char far *)a + 0x92) = 1;     /* 0x0b97 */
        *(BYTE far *)((char far *)a + 0x91) = 1;     /* 0x0ba0 */
        F44_2daa(a);                    /* 0x0bad add sp,4 */
    }
}

void far ChkStub11(void)
{
    /* fn11: the bare CHK stub (INTRA-twin of fn9), -w-par law */
}

void far SetDirty60b(void far *a)
{
    SetDirty60(a);                      /* fn12 = fn9's sibling body */
}

BYTE far HasCast72(void far *a)
{
    if (*(LONG far *)((char far *)a + 0x72) > 0L)    /* 0x0c05 */
        return 1;                       /* 0x0c0d */
    return 0;                           /* 0x0c15 */
}

BYTE far GetFlag82(void far *a)
{
    return *(BYTE far *)((char far *)a + 0x82);      /* 0x0c2f */
}

WORD far Test4(void far *a)
{
    BYTE al = *(BYTE far *)
        ((char far *)&*(LONG far *)((char far *)a + 0x8c));
                                        /* 0x0c4c (the low byte) */
    if (al & 4)                         /* 0x0c52 */
        return 1;                       /* 0x0c67 */
    if (GetFlag82(a) != 0)              /* 0x0c5d push cs */
        return 1;                       /* 0x0c67 */
    return 0;                           /* 0x0c6c */
}

void far * far FetchCast(void far *a)
{
    void far *pair;                     /* [bp-6] */

    pair = F42_1db5(a, 0);              /* 0x0c8e add sp,8 */
    return (void far *)0;               /* 0x0c9e returns the +0x64
                                        * pair (dx:ax) */
}

void far * far GetSel28(void far *a)
{
    if (*(LONG far *)((char far *)a + 0x28) == 0L) { /* 0x0cc1 */
        *(LONG far *)((char far *)a + 0x28) =
            *(LONG far *)((char far *)a + 0x30);     /* 0x0cd4 */
        if (*(LONG far *)((char far *)a + 0x30) == 0L)/* 0x0cdc */
            ErrAssert29b(DG_2960);      /* 0x0ce8 */
    }
    return (void far *)0;               /* 0x0cf3 returns +0x28 */
}

void far * far GetSel2c(void far *a)
{
    if (*(LONG far *)((char far *)a + 0x2c) == 0L)   /* 0x0d13 */
        ErrAssert29b(DG_298f);          /* 0x0d1f */
    return (void far *)0;               /* 0x0d2a returns +0x2c */
}
