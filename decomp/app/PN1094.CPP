/*
 * PN1094.CPP - MAIN16.DLL gid 0x1180 ord 49 @ 0x1094 - the trio-3 +
 * the 0x48-class scene-node family + the 487-B setter + the throw
 * wrapper + the ord44/45 relays + the 269-B loader (fns 18-32,
 * decomp def none in this band) - EH cells 0x2e48 (trios)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord49.bin
 * (6810 B, NE file off 0x78400, MD5 per census6, 344 fixups), base
 * 0x11800000.
 *
 * BYTE-IDENTITY: fns 18-20 + 22 are the Z-trio twin AGAIN (cell
 * DGROUP 0x2e48, reg args ax = ord49:0x104c, bx = 0x1076 / 0x1150 /
 * 0x120f / 0x13a0 / 0x14dc / 0x1733; spans [0x1094,0x112a) head +
 * [0x1166,0x11e9) + [0x1225,0x12a8) + [0x13b6,0x146e) + [0x150a,0x16f1)
 * + [0x1751,0x183b)) - by reference to the PROVEN render. Trio states
 * 6/0xe/0x16; the ord34 trio calls.
 * fn23 [0x12a8,0x132a) 130 B - node ctor (frame 0x18): p = New(0x18)
 *   0x12bc (ord1:0x402a); Ord49Vt16f1 0x12c8 (ord49:0x16f1); Ord9Init
 *   0x12d6 (ord9:0x09ac); Ord49Relay1a26 x2 (0x12e2/0x12ee).
 * fn24 [0x132a,0x1392) 104 B - node dtor: Ord49Relay x2 (0x1338/0x1344
 *   ord49:0x1a26); Ord9Rel 0x1352 (ord9:0x0a50); Delete1 0x1360
 *   (ord1:0x3f8a).
 * fn25 [0x16f1,0x1709) 24 B - CHK (TWIN =ord27@0x0cc2 family).
 * fn26 [0x1751,0x183b) 234 B - THE THROW WRAPPER (EH cell 0x2e48):
 *   StrLit(&big, [arg+0x44], 5, DGROUP 0x2e6e) 0x1775 (ord1:0x2bdf
 *   add sp,0xc); h = ax; if h == -1: THROW PATH (ord54:0x0f2e 0x179c;
 *   ord8:0x1bf3 cells; Throw55 0x17b1 ord55:0x18c9 ord8:0x1bbf);
 *   Concat34/Assign34/Cmp34 chain (0x17c5-0x1838 ord34).
 * fn27 [0x183b,0x188f) 84 B - the ord45 relay: Ord45GetA([0x4f50])
 *   0x1851 (ord45:0x0a40); Ord45GetB 0x1869 (ord45:0x0a1d); the
 *   [p+0x44]/[p+0x46]/[p+0x48] stores.
 * fn28 [0x188f,0x1919) 138 B - the double relay: Ord45GetA + Ord44Vt
 *   0x189f (ord44:0x2cb2); Ord45GetB + Ord44Vt2 0x18d5 (ord44:0x2c81);
 *   the [p+0x44/0x46/0x48] stores.
 * fn29 [0x1919,0x1a26) TRUE 269 B (walk 46 + 223-B continuation
 *   [0x1947,0x1a26); ARTIFACT row; 116-B pointer-table residue
 *   [0x1a26,0x1a9a)) - loader (frame 0xc): p = New(0x49); Ord9Pair
 *   0x1931 (ord9:0x0ab8); Ord49Relay1a26 x2; StrCtor(..., DGROUP cell,
 *   [arg+8]) 0x1969 (ord1:0x2c65); if != 1: THROW (ord54:0x0eeb +
 *   ord55:0x18c9, ord8:0x1a05/0x19d1 cells); Ord12Get 0x19c3
 *   (ord12:0x0641).
 * RUN [0x025c,0x0280) 36 B d593f239 F-class (known shared);
 *   [0x03cf,0x041c) 77 B 57e50c4a data; [0x1034,0x1094) 96 B
 *   d6395b0e =ord33@0x0c48 vtable; [0x146e,0x150a) 156 B 436967f4
 *   14 fx data; [0x1a26,0x1a9a) 116 B 15d662ad 35 fx table.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far TrioReg55(void);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far Ord9Init(void far *p); /* ord9:0x09ac */
extern void  far Ord9Rel(void far *p);  /* ord9:0x0a50 */
extern void  far Ord9Pair(void far *p); /* ord9:0x0ab8 */
extern void  far Ord49Relay(void far *p);       /* ord49:0x16f1 */
extern void  far Ord49Relay2(void far *p);      /* ord49:0x1a26 */
extern void  far StrLit1(void far *dst, LONG n, void far *lit);
extern void  far ErrFill54(void far *err, LONG a, LONG b, LONG c,
                           WORD d, LONG e, LONG f);
extern void  far Throw55(void far *err, LONG id);
extern WORD  far StrCtor(void far *dst, void far *out, void far *cell,
                         LONG n);
extern WORD  far Ord12Get(void far *cell);      /* ord12:0x0641 */
extern void far * far Ord45GetA(LONG h);        /* ord45:0x0a40 */
extern void far * far Ord45GetB(LONG h);        /* ord45:0x0a1d */
extern void  far Ord44Vt(LONG h);       /* ord44:0x2cb2 */
extern void  far Ord44Vt2(LONG h);      /* ord44:0x2c81 */

void far * far Ord49NodeCtor23(void far *p)
{
    p = New(0x18);                          /* 0x12bc */
    Ord49Relay(p);                          /* 0x12c8 */
    Ord9Init(p);                            /* 0x12d6 */
    Ord49Relay2(p);                         /* 0x12e2 */
    Ord49Relay2(p);                         /* 0x12ee */
    return p;
}

void far Ord49NodeDtor24(void far *p)
{
    Ord49Relay2(p);                         /* 0x1338 */
    Ord49Relay2(p);                         /* 0x1344 */
    Ord9Rel(p);                             /* 0x1352 */
    Delete1(p);                             /* 0x1360 add sp,4 */
}

void far Ord49Throw26(void far *this_, void far *dst, void far *src)
{
    WORD h;

    TrioReg55();                            /* 0x175d cell 0x2e48 */
    StrLit1((void far *)0, 5L, (void far *)0x2e6e);
                                            /* 0x1775 add sp,0xc */
    h = 0;                                  /* shape (ax) */
    if (h == (WORD)-1) {                    /* 0x1779 cmp -1 */
        ErrFill54((void far *)0, 0L, 0L, 0L, 5, -1L, 0L);
                                            /* 0x179c ord54:0x0f2e */
        Throw55((void far *)0, (LONG)(WORD)0x1bbf);
                                            /* 0x17b1 ord55:0x18c9 */
    }
    /* 0x17c5-0x1838: Concat34/Assign34/Cmp34 chain on the trio bufs */
}

void far Ord49Relay27(void far *p)
{
    Ord45GetA(((LONG)0x4f52 << 16) | 0x4f50);       /* 0x1851 */
    Ord45GetB(((LONG)0x4f52 << 16) | 0x4f50);       /* 0x1869 */
    /* 0x1872-0x188e: the [p+0x44]/[p+0x46]/[p+0x48] stores */
}

void far Ord49Relay28(void far *p)
{
    Ord45GetA(((LONG)0x4f52 << 16) | 0x4f50);
    Ord44Vt(((LONG)0x4f52 << 16) | 0x4f50); /* 0x189f ord44:0x2cb2 */
    Ord45GetB(((LONG)0x4f52 << 16) | 0x4f50);
    Ord44Vt2(((LONG)0x4f52 << 16) | 0x4f50);        /* 0x18d5 ord44:0x2c81 */
}

void far * far Ord49Load29(void far *p, void far *rec)
{
    WORD si;

    p = New(0x49);                          /* 0x1927 */
    Ord9Pair(p);                            /* 0x1931 */
    Ord49Relay2(p);                         /* 0x193d */
    Ord49Relay2(p);                         /* 0x1949 */
    StrCtor((void far *)0, (void far *)0, (void far *)0,
        *(LONG far *)((char far *)rec + 8));        /* 0x1969 */
    if (si != 1) {                          /* 0x196d cmp si,1 */
        ErrFill54((void far *)0, 0L, 0L, 0L, 5, -1L, 0L);
        Throw55((void far *)0, (LONG)(WORD)0x19d1);
    }
    Ord12Get((void far *)0);                /* 0x19c3 ord12:0x0641 */
    return p;
}
