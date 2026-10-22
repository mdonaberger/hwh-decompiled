/*
 * LS0DB2.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x0db2 - the cast
 * builder module (fns 19-21; TRUE spans after the artifact fixes;
 * decomp FUN_1138_0db2/0x111d)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin,
 * base 0x11380000. fn19's walk end 0x0ddb was the disp8 of
 * `89 46 ca` (true end 0x111d, 875 B; one 5d 4d cb candidate);
 * fn21's walk end 0x12f3 was the disp8 of `ff 76 ca` (true end
 * 0x1395, 386 B).
 *
 * fn19 [0x0db2,0x111d) 875 B - BuildCast(this) (decomp
 *   FUN_1138_0db2) - EH (CHK 0x4c; ladder [bp-0x24]:
 *   6/0xe/0x12/0x1a/0x22/0x2a/0x32): EH reg 0x0dcd (bx = ord40:
 *   0x0d78); n = F12_066b() 0x0dd2 (seg12:0x066b); loop i < n
 *   0x0e95-0x0e9e: F12_0641(i) 0x0ded add sp,2 -> key; OrdPut5
 *   (this+8, key) 0x0e13 add sp,8; e = FarAlloc(0x36) 0x0e1d;
 *   F33_049e(e) 0x0e3a add sp,4 + gInstCount -= 2 0x0e41; OrdPut5
 *   (this+0x18, e) 0x0e74; the abort arm: state 0xe +
 *   F55_20b2() 0x0e8d (seg55:0x20b2 - the EH machinery direct
 *   call!), state 0; count = this->[+0xc] 0x0eaa; n2 = F14_0e28()
 *   0x0eae (seg14:0x0e28); phase loop v = 1..n2 0x0fe8-0x0fee:
 *   scan this+8 items for [+0x17] == v 0x0ee1-0x0f0e; if none:
 *   e2 = FarAlloc(0x59) 0x0f1b; F12_025c(v, e2) 0x0f3b add sp,6 +
 *   gInstCount -= 0xb 0x0f42; OrdPut5(this+8, e2) 0x0f75;
 *   e2->[0x14] = 1 0x0f7f; e3 = FarAlloc(0x36) 0x0f87; F33_049e(e3)
 *   0x0fa4 + gInstCount -= 2; OrdPut5(this+0x18, e3) 0x0fde;
 *   Op8_1998(this->+0x66 pair) 0x0ffe add sp,4; n3 = Op8_193d()
 *   0x1006; loop i < n3 0x104c-0x1055: Op8_196e(i) 0x101b add sp,2;
 *   OrdPut5(this+0x50, item) 0x1041; Op8_196e(0) 0x105a; +0x60 =
 *   dx:ax 0x1064; F43_091e(this) 0x1073 add sp,4; F12_0641(0)
 *   0x107d; +0x30 = dx:ax 0x1087; assert if 0 (ds:0x29bf) 0x109e
 *   (seg29:0x1963); +0x83 = 0 0x10a9; F42_3b9d(this, 0, 0) 0x10bc
 *   add sp,0xc; +0xb2/+0xb6 = -1 0x10cc/0x10d5; +0x91 = 0 0x10de;
 *   +0xbb = 0 0x10e7; +0x92 = 1 0x10f0; +0x95 = 1 0x10f9;
 *   F44_2daa(this) 0x1106 add sp,4. NON-EH TAIL.
 * fn20 [0x111d,0x11d9) 188 B - PurgeLists(this) (decomp
 *   FUN_1138_111d): i-loop over this+8 to +0xc count: item =
 *   Fetch24(this+8, i) 0x1158 add sp,8; F12_1148(item) 0x1162 add
 *   sp,4; Op8_1998(this->+0x66 pair) 0x1187; i-loop over this+0x50
 *   to +0x54 count: item = Fetch24 0x11af; Op8_190f(item) 0x11b9
 *   add sp,4. NON-EH.
 * fn21 [0x1213,0x1395) 386 B - RebuildAll(this) (decomp
 *   FUN_1138_1213) - EH (CHK 0x42; ladder [bp-0x28] 6/0xe/0x16):
 *   EH reg 0x122e (bx = ord40:0x11f5); n = F12_066b() 0x1233;
 *   si-loop i < n 0x12c7-0x12c9: F12_0641(i) 0x1240; OrdPut5
 *   (this+8, key) 0x125e; e = FarAlloc(0x36) 0x1268; F33_049e(e)
 *   0x1285 + gInstCount -= 2; OrdPut5(this+0x18, e) 0x12bf;
 *   Op8_196e(0) 0x12d0; +0x60 = dx:ax 0x12da; OrdPut5(this+0x50,
 *   +0x60) 0x12ff; arm 0x16 0x1306; F18_0315(local) 0x1311;
 *   F43_091e(this) 0x131f; F12_0641(0) 0x1329; +0x30 = dx:ax;
 *   assert if 0 (ds:0x29df) 0x134b; +0x91 = 0 0x1355; +0xbb = 0
 *   0x135e; +0x92 = 1 0x1367; +0x91 = 0 0x1370; F18_0039(local, 2)
 *   0x137e add sp,6.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far EhInit55(void);
                             /* seg55:0x0000 register-arg EH law */
extern void       far F55_20b2(void);
                             /* seg55:0x20b2 - the EH machinery
                              * direct-call arm */
extern WORD       far F12_066b(void);
                             /* seg12:0x066b */
extern void far * far F12_0641(WORD i);
                             /* seg12:0x0641 add sp,2 */
extern LONG       far OrdPut5(void far *lst, void far *key);
                             /* seg5:0x095b add sp,8 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */
extern void       far F33_049e(void far *e);
                             /* seg33:0x049e add sp,4 */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */
extern WORD       far F12_025c(WORD v, void far *e);
                             /* seg12:0x025c add sp,6 */
extern WORD       far F14_0e28(void);
                             /* seg14:0x0e28 */
extern void       far Op8_1998(void far *pair);
                             /* seg8:0x1998 add sp,4 */
extern WORD       far Op8_193d(void);
                             /* seg8:0x193d */
extern void far * far Op8_196e(WORD i);
                             /* seg8:0x196e add sp,2 */
extern void       far Op8_190f(void far *item);
                             /* seg8:0x190f add sp,4 */
extern void       far F12_1148(void far *item);
                             /* seg12:0x1148 add sp,4 */
extern void       far F43_091e(void far *a);
                             /* seg43:0x091e add sp,4 */
extern void       far F42_3b9d(void far *a, LONG x, LONG y);
                             /* seg42:0x3b9d add sp,0xc */
extern void       far F44_2daa(void far *a);
                             /* seg44:0x2daa add sp,4 */
extern void       far F18_0315(void far *a);
                             /* seg18:0x0315 add sp,4 */
extern void       far F18_0039(void far *a, WORD flag);
                             /* seg18:0x0039 add sp,6 */
extern void       far ErrAssert29b(void far *cell);
                             /* seg29:0x1963 */

#define DG_29bf ((void far *)0x29bfL)  /* ds:0x29bf */
#define DG_29df ((void far *)0x29dfL)  /* ds:0x29df */
#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

void far BuildCast(void far *a)
{
    WORD n, n2, v;                      /* [bp-0x36]/[bp-0x38]/[bp-0x3c] */
    LONG i;                             /* [bp-0x34] */
    void far *key, *e, *e2, *e3;

    EhInit55();                         /* 0x0dcd */
    n = F12_066b();                     /* 0x0dd2 */
    for (i = 0; (LONG)n > i; i += 1L) { /* 0x0e95-0x0e9e */
        key = F12_0641((WORD)i);        /* 0x0ded add sp,2 */
        OrdPut5((char far *)a + 8, key);             /* 0x0e13 */
        e = FarAlloc(0x36);             /* 0x0e1d */
        if ((char far *)e != (char far *)0L) {       /* 0x0e2a */
            F33_049e(e);                /* 0x0e3a add sp,4 */
            gInstCount -= 2L;           /* 0x0e41 */
        }
        OrdPut5((char far *)a + 0x18, e);            /* 0x0e74 */
    }
    n = *(WORD far *)((char far *)a + 0xc);          /* 0x0eaa */
    n2 = F14_0e28();                    /* 0x0eae */
    for (v = 1; v < n2; v += 1) {       /* 0x0fe8-0x0fee */
        BYTE found = 0;                 /* [bp-0x3d] */
        for (i = 0; (LONG)n > i; i += 1L) {          /* 0x0f05 */
            key = Fetch24((char far *)a + 8, i);     /* 0x0ee1 */
            if (*(WORD far *)((char far *)key + 0x17) == v) {
                                        /* 0x0ef6 */
                found = 1;              /* 0x0efb */
                break;                  /* 0x0eff */
            }
        }
        if (found != 0)                 /* 0x0f14 FLAG */
            continue;
        e2 = FarAlloc(0x59);            /* 0x0f1b */
        if ((char far *)e2 != (char far *)0L) {      /* 0x0f2a */
            F12_025c(v, e2);            /* 0x0f3b add sp,6 */
            gInstCount -= 0xbL;         /* 0x0f42 */
        }
        OrdPut5((char far *)a + 8, e2); /* 0x0f75 */
        *(BYTE far *)((char far *)e2 + 0x14) = 1;    /* 0x0f7f */
        e3 = FarAlloc(0x36);            /* 0x0f87 */
        if ((char far *)e3 != (char far *)0L) {      /* 0x0f96 */
            F33_049e(e3);               /* 0x0fa4 */
            gInstCount -= 2L;           /* 0x0fab */
        }
        OrdPut5((char far *)a + 0x18, e3);           /* 0x0fde */
    }
    Op8_1998(*(void far * far *)((char far *)a + 0x66));
                                        /* 0x0ffe add sp,4 */
    n2 = Op8_193d();                    /* 0x1006 */
    for (i = 0; (LONG)n2 > i; i += 1L) {/* 0x104c-0x1055 */
        key = Op8_196e((WORD)i);        /* 0x101b add sp,2 */
        OrdPut5((char far *)a + 0x50, key);          /* 0x1041 */
    }
    key = Op8_196e(0);                  /* 0x105a */
    *(void far * far *)((char far *)a + 0x60) = key;/* 0x1064 */
    F43_091e(a);                        /* 0x1073 add sp,4 */
    key = F12_0641(0);                  /* 0x107d */
    *(void far * far *)((char far *)a + 0x30) = key; /* 0x1087 */
    if (key == (void far *)0L)          /* 0x1092 */
        ErrAssert29b(DG_29bf);          /* 0x109e */
    *(BYTE far *)((char far *)a + 0x83) = 0;         /* 0x10a9 */
    F42_3b9d(a, 0L, 0L);                /* 0x10bc add sp,0xc */
    *(LONG far *)((char far *)a + 0xb6) = -1L;       /* 0x10cc */
    *(LONG far *)((char far *)a + 0xb2) = -1L;       /* 0x10d5 */
    *(BYTE far *)((char far *)a + 0x91) = 0;         /* 0x10de */
    *(BYTE far *)((char far *)a + 0xbb) = 0;         /* 0x10e7 */
    *(BYTE far *)((char far *)a + 0x92) = 1;         /* 0x10f0 */
    *(BYTE far *)((char far *)a + 0x95) = 1;         /* 0x10f9 */
    F44_2daa(a);                        /* 0x1106 add sp,4 */
}

void far PurgeLists(void far *a)
{
    LONG i = 0;                         /* [bp-6] */
    void far *item;

    while (*(LONG far *)((char far *)a + 0xc) > i) { /* 0x116d-0x1179 */
        item = Fetch24((char far *)a + 8, i);        /* 0x1158 */
        F12_1148(item);                 /* 0x1162 add sp,4 */
        i += 1L;                        /* 0x1169 */
    }
    Op8_1998(*(void far * far *)((char far *)a + 0x66));
                                        /* 0x1187 add sp,4 */
    i = 0;                              /* 0x118e */
    while (*(LONG far *)((char far *)a + 0x54) > i) {/* 0x11c4-0x11d0 */
        item = Fetch24((char far *)a + 0x50, i);     /* 0x11af */
        Op8_190f(item);                 /* 0x11b9 add sp,4 */
        i += 1L;                        /* 0x11c0 */
    }
}

void far RebuildAll(void far *a)
{
    WORD n;                             /* di */
    WORD si;                            /* 0x1239 */
    void far *key, *e, *local;

    EhInit55();                         /* 0x122e */
    n = F12_066b();                     /* 0x1233 */
    for (si = 0; si < n; si += 1) {     /* 0x12c7-0x12c9 */
        key = F12_0641(si);             /* 0x1240 add sp,2 */
        OrdPut5((char far *)a + 8, key);             /* 0x125e */
        e = FarAlloc(0x36);             /* 0x1268 */
        if ((char far *)e != (char far *)0L) {       /* 0x1277 */
            F33_049e(e);                /* 0x1285 */
            gInstCount -= 2L;           /* 0x128c */
        }
        OrdPut5((char far *)a + 0x18, e);            /* 0x12bf */
    }
    key = Op8_196e(0);                  /* 0x12d0 */
    *(void far * far *)((char far *)a + 0x60) = key; /* 0x12da */
    OrdPut5((char far *)a + 0x50, key); /* 0x12ff */
    F18_0315((void far *)key);          /* 0x1311 (the local [bp-0x12]) */
    F43_091e(a);                        /* 0x131f add sp,4 */
    key = F12_0641(0);                  /* 0x1329 */
    *(void far * far *)((char far *)a + 0x30) = key; /* 0x1333 */
    if (key == (void far *)0L)          /* 0x133e */
        ErrAssert29b(DG_29df);          /* 0x134b */
    *(BYTE far *)((char far *)a + 0x91) = 0;         /* 0x1355 */
    *(BYTE far *)((char far *)a + 0xbb) = 0;         /* 0x135e */
    *(BYTE far *)((char far *)a + 0x92) = 1;         /* 0x1367 */
    *(BYTE far *)((char far *)a + 0x91) = 0;         /* 0x1370 */
    F18_0039((void far *)key, 2);       /* 0x137e add sp,6 */
}
