/*
 * PM0280.CPP - MAIN16.DLL gid 0x1180 ord 49 @ 0x0280 - the world-info
 * class + the two cell-pair families + the 465-B builder + the 1311-B
 * loader (fns 3-16, decomp defs at 0x0786/0x0f9c) - EH cells DGROUP
 * 0x2e24 (trio 1) + 0x2e48 (trio 2)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord49.bin
 * (6810 B, NE file off 0x78400, 344 fixups), base 0x11800000.
 *
 * R2 2026-10-22 (cmpwin4 collapse pass): fn8/fn9/fn10 now render the
 * full literal bodies per the fndump rows -
 *   fn8 [0x0786,0x0957) 465 B: the null->New(0xb2) arm, Ord7Add, the
 *     vt set ([0]=0x103c, [2]=0 - the ord49:0x1034 vtable ref), the
 *     FOUR TextListInit34 inits (p+0x22/0x46/0x6a/0x8e with 0L), the
 *     11 word clears [0x32..0x44] and the 16 dword stores ([0x56]/
 *     [0x5a]/[0x7a]/[0x7e]/[0x9e]/[0xa2] = -1L; the rest 0L; [0x1e]
 *     = 0L), gInstCount++.
 *   fn9 [0x0957,0x0a4d) 246 B: gInstCount--, the vt reset, the
 *     freshobj triple Delete1 (freshobj->[0], freshobj->[4],
 *     freshobj itself), the FOUR EntryRelease34(p+0x22/0x46/0x6a/
 *     0x8e, 2), Ord7Rel(p, 0L), the flags&1 Delete1(p).
 *   fn10 [0x0a4d,0x0f6c) 1311 B - THE LOADER: si = a -> p->[8];
 *     Ord7Load(p, a, rec, 0); the Xfer34 chain (p+0xe, p+0x22,
 *     p+0x46, p+0x6a, p+0x8e from Ord7Pair); the Ord7Get word chain
 *     ([0x32..0x3c], [0x3e..0x44]); the Ord7Pair2 chain ([0x56]/
 *     [0x5a] pairs, [0x5e]/[0x62]/[0x66] LONGs, [0x7a]/[0x7e] pairs,
 *     [0x82]/[0x86]/[0x8a] LONGs, [0x9e]/[0xa2] pairs, [0xa6]/[0xaa]/
 *     [0xae] LONGs - the shl/shrd pack sites are the LONG-return
 *     reads); fresh = FarAlloc(0x2e) -> p->[0x1e]; the two AllocCopy
 *     rows ([bp-6] = p->[0x12] / p->[0x26], AllocCopy4080(lo+1) into
 *     freshobj->[0]/[+4], CopyMem1 from p->[0x16] / p->[0x2a]); the
 *     freshobj dword clears ([8]/[0xc]/[0x18]) and the field-copy
 *     block ([0x14] = movsx p->[0x32], [0x1c..0x20], [0x10] = movsx
 *     p->[0x3a], [0x22..0x2c] from p->[8]/[0x3e..0x44]); Ord7Tail.
 *
 * BYTE-IDENTITY (unchanged): fns 0-2 trio twin (cell DGROUP 0x2e24,
 * args ax = ord49:0x0000, bx = 0x002a/0x0104/0x01c3) - by reference.
 * fn11 [0x0572] trio head TWIN (cell 0x2e48); fn12 [0x0644] + fn13
 * [0x0703] trio bodies TWIN. fn4 [0x041c,0x0446) 42 B - CHK. fn5
 * [0x0446,0x047b) 53 B - forwarder. fn6 [0x047b,0x04e6) 107 B - the
 * 0x69-0x6c slot setter farm. fn7 [0x04e6,0x052a) 68 B - the 0x65-0x68
 * slot setter farm.
 *
 * fn3 [0x0280,0x03cf) 335 B - ctor(this, n) (EH cell 0x2e24, frame
 *   0x18): p = New(0x14) 0x0293; Ord2Pair 0x02b5 (ord2:0x03c3); vt
 *   set via DGROUP cells 0x2e24/0x2e25/0x2e31; Ord2Relay x2
 *   (0x02d1/0x02e1); Ord2Tail 0x02f5; [p+0x26..0x2e] clears.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far TrioReg55(void);
extern void far * far New(WORD cb);     /* ord1:0x402a add sp,2 */
extern void far * far AllocCopy4080(WORD cb);
                             /* ord1:0x4080 add sp,2 -> dx:ax */
extern void  far Delete1(void far *p);  /* ord1:0x3f8a add sp,4 */
extern void  far CopyMem1(void far *dst, void far *src);
                             /* ord1:0x0f26 add sp,8 */
extern void  far TextListInit34(void far *dst, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void  far EntryRelease34(void far *obj, WORD flag);
                             /* ord34:0x0f3c add sp,6 */
extern void  far Xfer34(void far *dst, void far *src);
                             /* ord34:0x10a6 add sp,8 */
extern void  far Ord2Pair(void far *p, void far *a);
                                        /* ord2:0x03c3 */
extern void  far Ord2Relay(void far *p);        /* ord2:0x0d71 */
extern void  far Ord2Tail(void far *p); /* ord2:0x0ef8 */
extern void  far Ord7Add(void far *p);  /* ord7:0x0ca8 add sp,4 */
extern void  far Ord7Rel(void far *p, LONG n);
                             /* ord7:0x0d36 add sp,6 */
extern void  far Ord7Load(void far *p, WORD a, void far *rec, WORD z);
                             /* ord7:0x0dcf add sp,0xc (the 0x0a6a block:
                              * 7 words pushed, 6 cleaned - the staged
                              * 0 word is the TokenMenu FLAG-b family) */
extern WORD  far Ord7Get(void far *p);  /* ord7:0x0e5e add sp,4 -> ax */
extern void far * far Ord7Pair(void far *p);
                             /* ord7:0x0f37 add sp,4 -> dx:ax */
extern void far * far Ord7Pair2(void far *p);
                             /* ord7:0x0ea1 add sp,4 -> dx:ax (the
                              * shl/shrd LONG-pack reads) */
extern void  far Ord7Tail(void far *p); /* ord7:0x0da3 add sp,4 */
extern void  far Ord24Ins(WORD a, WORD b, void far *item);
                             /* ord24:0x07a5 add sp,0xa */
extern WORD  far Ord24Find(WORD a, WORD b);
                             /* ord24:0x0727 add sp,0xa */

#define gInstCount (*(LONG near *)0x10)
#define DG_4f44   (*(WORD near *)0x4f44)
#define DG_4f46   (*(WORD near *)0x4f46)

void far * far Ord49Ctor3(void far *p, void far *n)
{
    TrioReg55();
    p = New(0x14);                          /* 0x0293 */
    Ord2Pair(p, n);                         /* 0x02b5 */
    Ord2Relay(p);                           /* 0x02d1 */
    Ord2Relay(p);                           /* 0x02e1 */
    Ord2Tail(p);                            /* 0x02f5 */
    return p;
}

void far * far Ord49Build8(void far *p)
{
    if (p == (void far *)0L) {              /* 0x0797 */
        p = New(0xb2);                      /* 0x07a1 add sp,2 */
        if (p == (void far *)0L)
            goto tail;                      /* 0x07b1 je 0x947 */
    }
    Ord7Add(p);                             /* 0x07bb add sp,4 */
    *(WORD far *)((char far *)p + 2) = 0;   /* 0x07c6 fx ord49:0x1034 */
    *(WORD far *)((char far *)p + 0) = 0x103c;
                                        /* 0x07cc the vt set */
    TextListInit34((char far *)p + 0x22, (void far *)0L);
                                        /* 0x07de add sp,8 */
    TextListInit34((char far *)p + 0x46, (void far *)0L);
                                        /* 0x07f4 */
    TextListInit34((char far *)p + 0x6a, (void far *)0L);
                                        /* 0x0809 */
    TextListInit34((char far *)p + 0x8e, (void far *)0L);
                                        /* 0x081e */
    *(WORD far *)((char far *)p + 0x32) = 0;    /* 0x0828 */
    *(WORD far *)((char far *)p + 0x34) = 0;    /* 0x0831 */
    *(WORD far *)((char far *)p + 0x36) = 0;    /* 0x083a */
    *(WORD far *)((char far *)p + 0x38) = 0;    /* 0x0843 */
    *(WORD far *)((char far *)p + 0x3a) = 0;    /* 0x084c */
    *(WORD far *)((char far *)p + 0x3c) = 0;    /* 0x0855 */
    *(WORD far *)((char far *)p + 0x3e) = 0;    /* 0x085e */
    *(WORD far *)((char far *)p + 0x40) = 0;    /* 0x0867 */
    *(WORD far *)((char far *)p + 0x42) = 0;    /* 0x0870 */
    *(WORD far *)((char far *)p + 0x44) = 0;    /* 0x0879 */
    *(LONG far *)((char far *)p + 0x56) = -1L;  /* 0x0882 */
    *(LONG far *)((char far *)p + 0x5a) = -1L;  /* 0x088e */
    *(LONG far *)((char far *)p + 0x5e) = 0L;   /* 0x089a */
    *(LONG far *)((char far *)p + 0x62) = 0L;   /* 0x08a6 */
    *(LONG far *)((char far *)p + 0x66) = 0L;   /* 0x08b2 */
    *(LONG far *)((char far *)p + 0x7a) = -1L;  /* 0x08be */
    *(LONG far *)((char far *)p + 0x7e) = -1L;  /* 0x08ca */
    *(LONG far *)((char far *)p + 0x82) = 0L;   /* 0x08d6 */
    *(LONG far *)((char far *)p + 0x86) = 0L;   /* 0x08e0 */
    *(LONG far *)((char far *)p + 0x8a) = 0L;   /* 0x08ed */
    *(LONG far *)((char far *)p + 0x9e) = -1L;  /* 0x08fd */
    *(LONG far *)((char far *)p + 0xa2) = -1L;  /* 0x090a */
    *(LONG far *)((char far *)p + 0xa6) = 0L;   /* 0x0917 */
    *(LONG far *)((char far *)p + 0xaa) = 0L;   /* 0x0924 */
    *(LONG far *)((char far *)p + 0xae) = 0L;   /* 0x0931 */
    *(LONG far *)((char far *)p + 0x1e) = 0L;   /* 0x093e */
tail:
    gInstCount += 1L;                       /* 0x0947 inc ss:[0x10] */
    return p;                               /* 0x094d dx:ax */
}

void far Ord49Dtor9(void far *p, WORD flags)
{
    WORD si = flags;

    gInstCount -= 1L;                       /* 0x096c */
    if (p == (void far *)0L)                /* 0x0972 */
        return;                             /* 0x0977 je 0xa48 */
    *(WORD far *)((char far *)p + 2) = 0;   /* 0x097e fx ord49:0x1034 */
    *(WORD far *)((char far *)p + 0) = 0x103c;
                                        /* 0x0984 the vt reset */
    if (*(void far * far *)((char far *)p + 0x1e) != (void far *)0L) {
                                        /* 0x098c */
        void far *fo = *(void far * far *)((char far *)p + 0x1e);
        Delete1(*(void far * far *)((char far *)fo + 0));
                                        /* 0x09a2 add sp,4 */
        Delete1(*(void far * far *)((char far *)fo + 4));
                                        /* 0x09b9 */
        Delete1(fo);                    /* 0x09cc the p->[0x1e] pair */
    }
    EntryRelease34((char far *)p + 0x8e, 2);  /* 0x09e0 add sp,6 */
    EntryRelease34((char far *)p + 0x6a, 2);  /* 0x09f4 */
    EntryRelease34((char far *)p + 0x46, 2);  /* 0x0a08 */
    EntryRelease34((char far *)p + 0x22, 2);  /* 0x0a1c */
    Ord7Rel(p, 0L);                         /* 0x0a2c add sp,6 */
    if (si & 1)                             /* 0x0a34 */
        Delete1(p);                         /* 0x0a40 add sp,4 */
}

void far Ord49Load10(void far *p, WORD a, void far *rec)
{
    WORD si = a;                            /* 0x0a60 */
    void far *fo;                           /* the freshobj view */
    LONG tmp6;                              /* [bp-6] */
    void far *copy;

    *(WORD far *)((char far *)p + 8) = si;  /* 0x0a66 */
    Ord7Load(p, si, rec, 0);                /* 0x0a77 add sp,0xc */
    Xfer34((char far *)p + 0xe, Ord7Pair(p));
                                        /* 0x0a99 add sp,8 */
    Xfer34((char far *)p + 0x22, Ord7Pair(p));
                                        /* 0x0abb */
    *(WORD far *)((char far *)p + 0x32) = Ord7Get(p);
                                        /* 0x0ac9 add sp,4 */
    *(WORD far *)((char far *)p + 0x34) = Ord7Get(p);
                                        /* 0x0ade */
    *(WORD far *)((char far *)p + 0x36) = Ord7Get(p);
                                        /* 0x0af3 */
    *(WORD far *)((char far *)p + 0x38) = Ord7Get(p);
                                        /* 0x0b08 */
    *(WORD far *)((char far *)p + 0x3a) = Ord7Get(p);
                                        /* 0x0b1d */
    *(WORD far *)((char far *)p + 0x3c) = Ord7Get(p);
                                        /* 0x0b32 */
    Xfer34((char far *)p + 0x46, Ord7Pair(p));
                                        /* 0x0b5b */
    *(void far * far *)((char far *)p + 0x56) = Ord7Pair2(p);
                                        /* 0x0b69 add sp,4 */
    *(void far * far *)((char far *)p + 0x5a) = Ord7Pair2(p);
                                        /* 0x0b82 */
    *(LONG far *)((char far *)p + 0x5e) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0b9b the shl/shrd */
    *(LONG far *)((char far *)p + 0x62) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0bbb */
    *(LONG far *)((char far *)p + 0x66) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0bda */
    Xfer34((char far *)p + 0x6a, Ord7Pair(p));
                                        /* 0x0c0c */
    *(void far * far *)((char far *)p + 0x7a) = Ord7Pair2(p);
                                        /* 0x0c1a */
    *(void far * far *)((char far *)p + 0x7e) = Ord7Pair2(p);
                                        /* 0x0c33 */
    *(LONG far *)((char far *)p + 0x82) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0c4d */
    *(LONG far *)((char far *)p + 0x86) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0c6d */
    *(LONG far *)((char far *)p + 0x8a) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0c8d */
    Xfer34((char far *)p + 0x8e, Ord7Pair(p));
                                        /* 0x0cc1 */
    *(void far * far *)((char far *)p + 0x9e) = Ord7Pair2(p);
                                        /* 0x0ccf */
    *(void far * far *)((char far *)p + 0xa2) = Ord7Pair2(p);
                                        /* 0x0cea */
    *(LONG far *)((char far *)p + 0xa6) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0d05 */
    *(LONG far *)((char far *)p + 0xaa) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0d25 */
    *(LONG far *)((char far *)p + 0xae) =
        (LONG)(unsigned long)Ord7Pair2(p);  /* 0x0d45 */
    *(WORD far *)((char far *)p + 0x3e) = Ord7Get(p);
                                        /* 0x0d65 */
    *(WORD far *)((char far *)p + 0x40) = Ord7Get(p);
                                        /* 0x0d7a */
    *(WORD far *)((char far *)p + 0x42) = Ord7Get(p);
                                        /* 0x0d8f */
    *(WORD far *)((char far *)p + 0x44) = Ord7Get(p);
                                        /* 0x0da4 */
    *(void far * far *)((char far *)p + 0x1e) = New(0x2e);
                                        /* 0x0db5 add sp,2 */
    tmp6 = *(LONG far *)((char far *)p + 0x12);
                                        /* 0x0dcb */
    copy = AllocCopy4080((WORD)(tmp6 + 1)); /* 0x0dd9 add sp,2 */
    fo = *(void far * far *)((char far *)p + 0x1e);
    *(void far * far *)((char far *)fo + 0) = copy;
                                        /* 0x0de8/0x0dec */
    CopyMem1(copy,
        *(void far * far *)((char far *)p + 0x16));
                                        /* 0x0e08 add sp,8 */
    tmp6 = *(LONG far *)((char far *)p + 0x26);
                                        /* 0x0e13 */
    copy = AllocCopy4080((WORD)(tmp6 + 1)); /* 0x0e21 */
    *(void far * far *)((char far *)fo + 4) = copy;
                                        /* 0x0e30/0x0e34 */
    CopyMem1(copy,
        *(void far * far *)((char far *)p + 0x2a));
                                        /* 0x0e52 add sp,8 */
    *(LONG far *)((char far *)fo + 8) = 0L;     /* 0x0e61 */
    *(LONG far *)((char far *)fo + 0xc) = 0L;   /* 0x0e71 */
    *(LONG far *)((char far *)fo + 0x18) = 0L;  /* 0x0e81 */
    *(LONG far *)((char far *)fo + 0x14) =
        (LONG)(int)*(WORD far *)((char far *)p + 0x32);
                                        /* 0x0e9a the movsx */
    *(WORD far *)((char far *)fo + 0x1c) =
        *(WORD far *)((char far *)p + 0x34);      /* 0x0ead */
    *(WORD far *)((char far *)fo + 0x1e) =
        *(WORD far *)((char far *)p + 0x36);      /* 0x0ebf */
    *(WORD far *)((char far *)fo + 0x20) =
        *(WORD far *)((char far *)p + 0x38);      /* 0x0ed1 */
    *(LONG far *)((char far *)fo + 0x10) =
        (LONG)(int)*(WORD far *)((char far *)p + 0x3a);
                                        /* 0x0ee5 */
    *(WORD far *)((char far *)fo + 0x22) =
        *(WORD far *)((char far *)p + 0x3c);      /* 0x0ef8 */
    *(WORD far *)((char far *)fo + 0x24) =
        *(WORD far *)((char far *)p + 8);         /* 0x0f0a */
    *(WORD far *)((char far *)fo + 0x26) =
        *(WORD far *)((char far *)p + 0x3e);      /* 0x0f1c */
    *(WORD far *)((char far *)fo + 0x28) =
        *(WORD far *)((char far *)p + 0x40);      /* 0x0f2e */
    *(WORD far *)((char far *)fo + 0x2a) =
        *(WORD far *)((char far *)p + 0x42);      /* 0x0f40 */
    *(WORD far *)((char far *)fo + 0x2c) =
        *(WORD far *)((char far *)p + 0x44);      /* 0x0f52 */
    Ord7Tail(p);                            /* 0x0f5c add sp,4 */
}

void far Ord49Rel14(void far *p)
{
    Ord24Ins(0xc, 0, p);                    /* 0x0fb0 add sp,0xa */
}

WORD far Ord49Find15(void far *p)
{
    return Ord24Find(0xc, *(WORD far *)&p); /* 0x0fdd add sp,0xa */
}
