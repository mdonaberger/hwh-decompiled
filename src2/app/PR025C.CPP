/*
 * PR025C.CPP - MAIN16.DLL gid 0x1190 ord 51 @ 0x0000 - THE KERNEL/USER
 * IMPORT TU (0x3660 cell) + the 0x3644 trio + the odd-set TUs (fns
 * 0-30, decomp defs at 0x0000/0x0058/0x00be/0x0122/0x03e4/0x03fc/
 * 0x041f/0x0442/0x05a0/0x06a4/0x0746/0x07d9) - THE DYNAMIC LOADER
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord51.bin
 * (8014 B, NE file off 0x7da00, MD5 per census6, 306 fixups), base
 * 0x11900000. THE IMPORT SEGMENT: FIVE ord45-class imports (b1 = 0x01,
 * w4 = (modref<<1)|1, w6 = ordinal): KERNEL 128 x2 (sites 0x06fb/
 * 0x07a7), KERNEL 129 (0x0828), USER 420 x2 (0x0785/0x080d) - the
 * KERNEL 128/129 + USER 420 calls are the DYNAMIC LOADER's
 * GetProcAddress/LoadLibrary-class calls [INFERENCE: names shape-cited
 * only]; fn12/13/14 (0x06ba/0x0746/0x07d9) are the three loader fns.
 *
 * fn0 [0x0000,0x0058) 88 B (decomp) - ctor (frame at 0; cell 0x3644):
 *   p = New(0xb9) 0x0011 (ord1:0x402a); Ord7Base 0x001f (ord7:0x13ae);
 *   Ord51Relay 0x0031 (ord51:0x00b1).
 * fn1 [0x0058,0x00b1) 89 B (decomp) - dtor: Ord51Relay 0x006a (ord7:
 *   0x1406); Delete1 0x0078 (ord1:0x3f8a).
 * fn2 [0x00be,0x0122) 100 B (decomp) - ctor2 (0x183 size).
 * fn3 [0x0122,0x017b) 89 B (decomp) - dtor2.
 * fn4-6 [0x01d0/0x02a2/0x0361] TRIO (cell DGROUP 0x3644, args ax =
 *   ord51:0x0188, bx = 0x01b2/0x028c/0x034b) - by reference.
 * fn7-9 [0x03e4/0x03fc/0x041f] 24/35/35 B - CHK trio (0x3644).
 * fn10 [0x0442,0x05a0) TRUE 350 B (walk 108 + continuation [0x04ca,
 *   0x05a0); ARTIFACT row; decomp) - THE FIELD INIT (cell 0x3644):
 *   Ord10Init 0x0462 (ord10:0x115f); the 0x10..0x20 field sweep +
 *   [0x3645] byte stores.
 * fn11 [0x04ae,0x04ca) 28 B - CHK.
 * fn12 [0x05a0,0x06a0) 256 B (decomp) - THE NAME-TABLE BUILDER (the
 *   0x10..0x24 cell sweep).
 * fn13 [0x06a4,0x06b9) 21 B - CHK.
 * fn14 [0x06ba,0x0746) 140 B - LOADER-1 (cell 0x3660): KERNEL-128
 *   import call at 0x06fb (push 0x90/0x94 words; DGROUP cells 0x372f/
 *   0x373a/0x373e/0x373f/0x3747); Ord1Pair 0x070d (ord1:0x3244);
 *   Ord1Get 0x0721 (ord1:0x0fe4).
 * fn15 [0x0746,0x07d9) 147 B (decomp) - LOADER-2: KERNEL-128 (0x07a7)
 *   + USER-420 (0x0785) import calls (DGROUP cells 0x374d/0x3752/
 *   0x3757/0x3758); the 0x1c/0x16 constants.
 * fn16 [0x07d9,0x0854) 123 B (decomp) - LOADER-3: KERNEL-129 (0x0828)
 *   + USER-420 (0x080d) (cells 0x3765/0x376a/0x376f).
 * fn17 [0x0854,0x0877) 35 B (decomp); fn18 [0x0877,0x096c) 245 B
 *   (decomp); fn19 [0x096c,0x0a88) 284 B (decomp); fn20 [0x0a88,0x0acb)
 *   67 B (decomp); fn21 [0x0acb,0x0af2) 39 B (decomp); fn22 [0x0af2,
 *   0x0b4d) 91 B; fn23 [0x0b4d,0x0b70) 35 B; fn24 [0x0c03,0x0c51) 78 B;
 *   fn25 [0x0c51,0x0cbb) 106 B; fn26 [0x0cbb,0x0d38) 125 B; fn27
 *   [0x0d38,0x0e2d) 245 B (0f 85 jne 386 form); fn28 [0x0e42,0x0e70)
 *   46 B; fn29 [0x0e70,0x0e88) 24 B CHK (0x3660); fn30 [0x0e88,0x0f36)
 *   174 B (cells 0x3781); fn31 [0x0f36,0x0f4b) 21 B CHK; fn32 [0x0f4b,
 *   0x1062) 279 B (decomp; ord1:0x0f52 + cells 0x3660/0x3664/0x3666/
 *   0x366a/0x366c; the 0x3b7/0x40 constants); fn33 [0x1062,0x10c2) TRUE
 *   96 B (ARTIFACT; decomp); fn34 [0x10c2,0x1126) TRUE 100 B (ARTIFACT;
 *   decomp; cell 0x3674); fn35 [0x1126,0x114d) 39 B (decomp);
 *   fn36 [0x114d,0x11c2) 117 B (decomp; 0x1a/0x20; cell 0x3714);
 *   fn37 [0x11c2,0x1215) 83 B (decomp; ord1:0x3212; 0x48c5 const);
 *   fn38 [0x1215,0x1281) 108 B (decomp).
 * fn39-41 [0x12ca/0x139c/0x145b] TRIO (cell DGROUP 0x3784, args ax =
 *   ord51:0x1282, bx = 0x12ac/0x1386/0x1445).
 * fn42 [0x14de,0x15da) 252 B (decomp) - ctor (cell 0x3784): New;
 *   Ord2Init 0x1509 (ord2:0x1509); Ord29Init 0x151d (ord29:0x18d0);
 *   Ord51Relay3 x2 (0x1529/0x1535 ord51:0x1ede); Concat34 x2; Xfer34
 *   x2; the 0x3d/0x41/0x42/0x43/0x44 constants.
 * fn43 [0x15da,0x167e) 164 B - dtor (Ord51Relay3 x2; Cmp34 x2;
 *   Ord29Rel 0x162d (ord29:0x191a); Ord2Rel 0x163b (ord2:0x158f);
 *   Delete1 0x1649).
 * fn44 [0x167e,0x1760) 226 B - set (Ord29StrCtor 0x1694 (ord29:0x1963);
 *   Ord2Set 0x16a8 (ord2:0x19ec); Xfer34 x2; cells 0x3789/0x3c/0x3d).
 * fn45 [0x1784,0x1821) 157 B - the world link (cell 0x3784): New;
 *   Ord51Relay4 0x179a (ord51:0x176e); Ord52Init 0x17a6 (ord52:0x13ec);
 *   Ord44Set 0x17b2 (ord44:0x0eec); the [0x4f50]/[0x4f52] dwords.
 * fn46-48 [0x1821/0x1849/0x1871] 40/40/23 B - CHK trio (0x3784).
 * fn49 [0x1888,0x191c) 148 B (decomp; ord1:0x0ef4; Xfer34; cells
 *   0x37c0/0x37c2/0x37c3).
 * fn50 [0x194e,0x1a5a) 268 B (decomp; cell 0x3784; Ord51Relay4; ord1:
 *   0x0ef4; the 0x34..0x4c constant sweep).
 * fn51 [0x1a5a,0x1be4) TRUE 394 B (ARTIFACT; cell 0x3784): Ord42Get
 *   0x1a72 (ord42:0x14a0); Xfer34 0x1a7e; Ord42Get2 0x1a8a (ord42:
 *   0x15ab); Xfer34 0x1a96; cells 0x37d0..0x37d7.
 * fn52 [0x1be4,0x1de1) TRUE 509 B (ARTIFACT; decomp): Ord42Pair
 *   0x1bfc (ord42:0x11e1); Ord42Get 0x1c08; Ord42Move3 0x1c14 (ord42:
 *   0x3c46); Xfer34; Ord42Get2 0x1c20; Ord42Move3 0x1c2c; Xfer34;
 *   cells 0x37e6..0x37f1.
 * fn53-57 [0x1de1/0x1dfe/0x1e1e/0x1e3a/0x1e56] 29/32/28/28/28 B
 *   (decomp; the 0x43/0x3d/0x3f/0x41/0x42/0x43 constant getters).
 * fn58 [0x1e72,0x1ede) 108 B - tail (ord1:0x0f52; ord2:0x1632).
 * RUN [0x00b1,0x00be) 13 B 6dcab1c8 =ord24@0x08dd; [0x017b,0x01d0) 85 B
 *   a4c7b84e =ord34@0x0bd9; BLK60 x6; [0x04ca...] ARTIFACT-covered;
 *   [0x06a0,0x06a4) 4 B 01b82b16; [0x06b9,0x06ba) 1 B 93b885ad (the
 *   1-B filler); [0x0b70,0x0c03) 147 B 68c3eac2; [0x10b9,0x10c2) 9 B
 *   + [0x10e7,0x1126) 63 B d94c9c83 (ARTIFACT tails); [0x1281,0x12ca)
 *   73 B 34f956a8 =ord26@0x10db; [0x1760,0x1784) 36 B d593f239;
 *   [0x191c,0x194e) 50 B 34f7a4df; [0x1a8a...] ARTIFACT; [0x1ede,
 *   0x1f4e) 112 B 21d9b43d 24 fx (the pointer table).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far TrioReg55(void);
extern void  far Assign34(void far *b, LONG s);
extern void  far Concat34(void far *b, LONG s);
extern void  far Cmp34(void far *b, WORD m);
extern void  far Xfer34(void far *b, LONG s);
extern void  far Ord7Base(void far *p, void far *a);
extern void  far Ord7Relay(void far *p);
extern void  far Ord10Init(void far *p);        /* ord10:0x115f */
extern WORD  far Ord1Pair(void far *p); /* ord1:0x3244 */
extern WORD  far Ord1Get(void far *p);  /* ord1:0x0fe4 */
extern void  far Ord2Init(void far *p); /* ord2:0x1509 */
extern void  far Ord2Rel(void far *p);  /* ord2:0x158f */
extern void  far Ord2Set(void far *p);  /* ord2:0x19ec */
extern void  far Ord29Init(void far *p);        /* ord29:0x18d0 */
extern void  far Ord29Rel(void far *p); /* ord29:0x191a */
extern void  far Ord29StrCtor(void far *cell);  /* ord29:0x1963 */
extern void  far Ord42Get(void far *p); /* ord42:0x14a0 */
extern void  far Ord42Get2(void far *p);        /* ord42:0x15ab */
extern void  far Ord42Pair(void far *p);        /* ord42:0x11e1 */
extern void  far Ord42Move3(void far *p);       /* ord42:0x3c46 */
extern void  far Ord52Init(void far *p);        /* ord52:0x13ec */
extern void  far Ord44Set(void far *p); /* ord44:0x0eec */
extern WORD  far K128(void far *a, void far *b);
                                        /* KERNEL ordinal 128 import */
extern WORD  far K128b(void far *a);    /* KERNEL 128, 1-arg form */
extern WORD  far K129(void far *a);     /* KERNEL ordinal 129 import */
extern WORD  far U420(void far *a);     /* USER ordinal 420 import */
extern void  far Ord1Pair2(void far *p);        /* ord1:0x0ef4 */
extern void  far Ord1Tail(void far *p); /* ord1:0x0f52 */
extern void  far Ord2Tail(void far *p); /* ord2:0x1632 */
extern void  far Ord51Relay3(void far *p);      /* ord51:0x1ede */
extern void  far Ord51Relay4(void far *p);      /* ord51:0x176e */

void far * far Ord51Ctor0(void far *p, void far *a)
{
    p = New(0xb9);                          /* 0x0011 */
    Ord7Base(p, a);                         /* 0x001f ord7:0x13ae */
    Ord7Relay(p);                           /* 0x0031 ord51:0x00b1 */
    return p;
}

void far Ord51Loader14(void far *p)
{
    /* 0x06ea-0x0709: the KERNEL-128 import call (DGROUP name cells
     * 0x372f/0x373a/0x373e/0x373f/0x3747) */
    K128((void far *)0x372f, (void far *)0x373a);
    Ord1Pair(p);                            /* 0x070d ord1:0x3244 */
    Ord1Get(p);                             /* 0x0721 ord1:0x0fe4 */
}

void far Ord51Loader15(void far *p)
{
    U420((void far *)0x374d);               /* 0x0785 USER 420 */
    K128b((void far *)0x3752);              /* 0x07a7 KERNEL 128 */
}

void far Ord51Loader16(void far *p)
{
    U420((void far *)0x3765);               /* 0x080d USER 420 */
    K129((void far *)0x376a);               /* 0x0828 KERNEL 129 */
}

void far * far Ord51Ctor42(void far *p)
{
    TrioReg55();                            /* 0x1500 cell 0x3784 */
    p = New(0x3d);                          /* 0x1512 */
    Ord2Init(p);                            /* 0x1509 */
    Ord29Init(p);                           /* 0x151d */
    Ord51Relay3(p);                         /* 0x1529 */
    Ord51Relay3(p);                         /* 0x1535 */
    return p;
}

void far Ord51Link45(void far *p)
{
    TrioReg55();
    Ord51Relay4(p);                         /* 0x179a */
    Ord52Init(p);                           /* 0x17a6 ord52:0x13ec */
    Ord44Set(p);                            /* 0x17b2 ord44:0x0eec */
}
