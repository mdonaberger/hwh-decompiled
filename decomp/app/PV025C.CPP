/*
 * PV025C.CPP - MAIN16.DLL gid 0x11a0 ord 53 @ 0x025c - the sprite-class
 * family (0x9af/0x94f/0x8ef/0x8df vtables) + the 288-B scene pair + the
 * 493-B string builder + the 289-B world link + the tail TU (fns 3-43,
 * decomp defs at 0x025c/0x047d/0x074b/0x08bf) - EH cells 0x38cc +
 * 0x3cfc (SHARED WITH ORD54)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord53.bin
 * (7383 B, NE file off 0x82a00, MD5 per census6, 402 fixups), base
 * 0x11a00000. CELL-SHARING DATUM: fns 30-43's TU reads EH cell DGROUP
 * 0x3cfc - THE SAME CELL AS ORD54's TUs (one source TU spanning two
 * segments, the roll-6 ord43/44 law repeated).
 *
 * fn0-2 TRIO (cell 0x38cc, args 0x002a/0x0104/0x01c3).
 * fn17-19 TRIO (cell 0x38cc, args ax = ord53:0x09b8, bx = 0x09e2/
 *   0x0abc/0x0b7b). fn31-33 TRIO (cell 0x3cfc, args ax = ord53:0x16ea,
 *   bx = 0x1714/0x17ee/0x18ad).
 * fn3 [0x025c,0x02f0) 148 B (decomp) - ctor (New; Ord52Ctor3 0x0273
 *   (ord52:0x025c); Ord53Vt 0x0281 (ord53:0x09a7); 0x9af vt run
 *   [0x09a7..]; the 0x10/0x12/0x14/0x16/0x19/0x1b fields).
 * fn4 [0x02f0,0x0349) 89 B - dtor (ord53:0x09a7; ord52:0x0325;
 *   Delete1).
 * fn5 [0x0349,0x0469) 288 B - THE SCENE PAIR (the [0x4f4c]/[0x4f4e]/
 *   [0x4f50]/[0x4f52] world): Ord50Cmd 0x035f (ord50:0x1657);
 *   Ord50Cmd2 0x036f (ord50:0x0c38); Ord40Get 0x037f (ord40:0x25e6);
 *   Ord40Get2 0x038d (ord40:0x260d); Ord50Farm fns 0x03a1-0x03bd
 *   (ord50:0x11e5/0x1220/0x125b/0x12a0); Ord10Get 0x03cb (ord10:
 *   0x0895); Ord40Get3 0x03d7 (ord40:0x0cad); Ord50Cmd3 0x03e5
 *   (ord50:0x1419).
 * fn6 [0x047d,0x04d4) 87 B (decomp) - the pure getter.
 * fn7 [0x04e8,0x0572) 138 B - ctor (New; Ord52Ctor3; Ord53Vt2 0x0500
 *   (ord53:0x0947); 0x94f vt); fn8 [0x0572,0x05cb) 89 B - dtor.
 * fn9 [0x05cb,0x05ff) 52 B - the relay (Ord44Vt 0x05dd (ord44:0x2c56);
 *   the [0x4f50]/[0x4f52] pair). fn10 [0x05ff,0x0617) 24 B - CHK.
 * fn11 [0x0617,0x06a2) 139 B - ctor (ord53:0x08e7; 0x8ef vt);
 *   fn12 [0x06a2,0x06fb) 89 B - dtor.
 * fn13 [0x06fb,0x072f) 52 B - relay (ord44:0x2c2b). fn14 [0x072f,
 *   0x074b) 28 B - CHK.
 * fn15 [0x074b,0x081b) 208 B (decomp) - THE BUFFER CTOR (New; ord52:
 *   0x025c; Ord53Vt3 0x0763 (ord53:0x08d7); Concat34; Xfer34; ord1:
 *   0x47c9 fill; the 0x4b/0x22 consts; 0x8df vt run [0x08d7,0x0a00)
 *   297 B c8f296d9 22 fx = THE 0x8df-CLASS VTABLE).
 * fn16 [0x081b,0x0888) 109 B - dtor (ord53:0x08d7; Cmp34; ord52:0x0325;
 *   Delete1). fn16b [0x0888,0x08bf) 55 B - relay (ord44:0x2a92).
 *   fn17b [0x08bf,0x08d7) 24 B (decomp) - CHK.
 * fn20 [0x0c14,0x0cb2) 158 B - ctor (New; Ord53Get13f7 0x0c2c
 *   (ord53:0x13f7); Ord21Find 0x0c3c (ord21:0x1884); Ord53Relay x2
 *   0x0c50/0x0c5c (ord53:0x1676); Assign34; the 0x54/0x56/0x57 fields;
 *   cell 0x167e refs).
 * fn21 [0x0cb2,0x0d2e) 124 B - dtor (Ord53Relay x2; Cmp34; Ord21Rel
 *   0x0cd8 (ord21:0x18fa); Delete1).
 * fn22 [0x0d52,0x0e3c) 234 B - ctor2 (New; Ord21Add 0x0d6e (ord21:
 *   0x1962); Xfer34; the 0x54/0x56/0x57/0x24/0x26/0x28/0x2a/0x2c
 *   field sweep).
 * fn23 [0x0eb8,0x10a5) 493 B - THE STRING BUILDER (Concat34 x2;
 *   Assign34b 0x0ee2 (ord34:0x1486); Cmp34 x3; Ord34Mid 0x0f2a
 *   (ord34:0x11fd); Assign34; the 0x48/0x64/0x70/0x72/0x74/0x76/0x78
 *   offsets; cell 0x3cd5).
 * fn24 [0x110b,0x1175) 106 B - the literal ctor (Ord34Tail 0x1125
 *   (ord34:0x1a28); StrLit1 0x1139 (ord1:0x2bdf); the 0x36/0x38/0x3a/
 *   0x43a consts; cell 0x3cd7).
 * fn25 [0x129f,0x13c0) 289 B - THE WORLD LINK (New x2; Ord52Init
 *   0x12b9 (ord52:0x13ec); Ord44Set 0x12c5 (ord44:0x0eec); New;
 *   Ord44Set 0x12f1; the [0x4f50]/[0x4f52] pair; the 0x54 consts).
 * fn25b [0x13c0,0x13f7) 55 B - relay (ord44:0x2a92; 0x3d const).
 *   fn26 [0x13f7,0x140f) 24 B (decomp) - CHK.
 * fn27 [0x1449,0x151c) 211 B - ctor3 (New; Ord21Find 0x1465; Ord53Relay
 *   x2; Concat34; ord1:0x47c9 fill; StrCtor 0x14e5 (ord1:0x2c65); the
 *   0x3c/0x3e/0x400/0x44a consts; cells 0x38cc/0x3cec).
 * fn34 [0x1946,0x19b9) 115 B - ctor (New; Ord7Base 0x195a (ord7:0x025c);
 *   Ord53Vt4 0x0196c (ord53:0x1cbb); 0x1cc3 vt run).
 * fn35 [0x19b9,0x1a12) 89 B - dtor (ord53:0x1cbb; Ord7Rel 0x0198f
 *   (ord7:0x0303); Delete1).
 * fn36 [0x1a2e,0x1b08) 218 B - THE CELL WRITER (Concat34; Ord42Put
 *   0x1a54 (ord42:0x3df9); Xfer34 x2; the [0x2c8c]/[0x2c8e] singleton
 *   dwords; the 0x24..0x3a offsets).
 * fn37 [0x1b51,0x1b66) 21 B - CHK.
 * fn38 [0x1b8c,0x1cb1) 293 B - THE TAIL ENGINE (Ord7Get 0x01ba4
 *   (ord7:0x0635); Concat34; Ord34Mid 0x01bb8 (ord34:0x1790); Ord7Get2
 *   0x01bcc (ord7:0x06ab); Ord42Put 0x01bdc (ord42:0x3205); Ord43Ping
 *   0x01bea (ord43:0x08ce); Cmp34 x2).
 * RUNS: [0x0469,0x047d) 20 B ea05ca09; [0x04d4,0x04e8) 20 B e26d13a0;
 *   [0x08d7,0x0a00) vt; [0x0a96,0x0ad2)/[0x0b55,0x0b91) BLK60;
 *   [0x0d2e,0x0d52) 36 B d593f239; [0x0e3c,0x0eb8) 124 B bc0affba 11 fx;
 *   [0x10a5,0x110b) 102 B 80357ba0 8 fx; [0x1175,0x129f) 298 B
 *   9226dc18 13 fx; [0x140f,0x1449) 58 B 632f67e1; [0x151c,0x1732)
 *   534 B db15b2d5 43 fx (THE POINTER TABLE); [0x17c8,0x1804)/[0x1887,
 *   0x18c3) BLK60; [0x1a12,0x1a2e) 28 B b6bbde63; [0x1b08,0x1b51) 73 B
 *   4853eb5d; [0x1b66,0x1b8c) 38 B 771808da; [0x1cb1,0x1cd7) 38 B
 *   df6d9a64.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far TrioReg55(void);
extern void  far Ord52Ctor3(void far *p);
extern void  far Ord52Init(void far *p);
extern void  far Ord53Vt(void far *p);  /* ord53:0x09a7 */
extern void  far Ord53Vt2(void far *p); /* ord53:0x0947 */
extern void  far Ord53Vt3(void far *p); /* ord53:0x08d7 */
extern void  far Ord53Vt4(void far *p); /* ord53:0x1cbb */
extern void  far Ord53Relay(void far *p);       /* ord53:0x1676 */
extern void  far Ord50Cmd(void far *p);
extern void far * far Ord40Get(LONG h);
extern void  far Ord10Get(void far *p); /* ord10:0x0895 */
extern void  far Ord44Vt(LONG h);       /* ord44:0x2c56 */
extern void  far Ord44Vt2(LONG h);      /* ord44:0x2c2b */
extern void  far Ord44Vt3(LONG h);      /* ord44:0x2a92 */
extern void  far Ord21Find(void far *p);        /* ord21:0x1884 */
extern void  far Ord21Add(void far *p); /* ord21:0x1962 */
extern void  far Ord21Rel(void far *p); /* ord21:0x18fa */
extern void  far Ord34Mid(void far *p); /* ord34:0x11fd */
extern void  far Ord34Tail(void far *p);        /* ord34:0x1a28 */
extern void  far StrLit1(void far *dst, LONG n, void far *lit);
extern WORD  far StrCtor(void far *dst, void far *out, void far *cell,
                         LONG n);
extern void  far Ord47Fill(void far *buf, WORD cell, WORD n);
extern void  far Concat34(void far *b, LONG s);
extern void  far Assign34(void far *b, LONG s);
extern void  far Assign34b(void far *b, LONG s);
extern void  far Cmp34(void far *b, WORD m);
extern void  far Xfer34(void far *b, LONG s);
extern void  far Ord7Base(void far *p, void far *a);
extern void  far Ord7Rel(void far *p);
extern WORD  far Ord7Get(void far *p);  /* ord7:0x0635 */
extern WORD  far Ord7Get2(void far *p); /* ord7:0x06ab */
extern void  far Ord42Put(void far *p); /* ord42:0x3df9 */
extern void  far Ord42Put2(void far *p);        /* ord42:0x3205 */
extern void  far Ord43Ping(void far *p);        /* ord43:0x08ce */

void far * far Ord53Ctor3(void far *p)
{
    p = New(0x9af);                         /* 0x026f shape */
    Ord52Ctor3(p);                          /* 0x0273 ord52:0x025c */
    Ord53Vt(p);                             /* 0x0281 ord53:0x09a7 */
    return p;
}

void far Ord53Scene5(void far *this_)
{
    Ord50Cmd(this_);                        /* 0x035f ord50:0x1657 */
    Ord40Get(((LONG)0x4f52 << 16) | 0x4f50);        /* 0x037f */
    Ord10Get(this_);                        /* 0x03cb ord10:0x0895 */
    Ord40Get(((LONG)0x4f52 << 16) | 0x4f50);        /* 0x03d7 */
}

void far Ord53Relay9(void far *this_)
{
    Ord44Vt(((LONG)0x4f52 << 16) | 0x4f50); /* 0x05dd ord44:0x2c56 */
}

void far * far Ord53Ctor20(void far *p)
{
    p = New(0x54);                          /* 0x0c24 shape */
    Ord53Relay(p);                          /* 0x0c2c ord53:0x13f7 */
    Ord21Find(p);                           /* 0x0c3c ord21:0x1884 */
    Ord53Relay(p);                          /* 0x0c50 ord53:0x1676 */
    Ord53Relay(p);                          /* 0x0c5c */
    Assign34((void far *)0L, 0L);           /* 0x0c6c ord34:0x0fa8 */
    return p;
}

void far Ord53Cell36(void far *this_)
{
    TrioReg55();                            /* 0x1a44 cell 0x3cfc */
    Concat34((void far *)0L, 0L);           /* 0x1a4c */
    Ord42Put(this_);                        /* 0x1a54 ord42:0x3df9 */
    Xfer34((void far *)0L, 0L);             /* 0x1a60 */
    Xfer34((void far *)0L, 0L);             /* 0x1a6e */
    /* the [0x2c8c]/[0x2c8e] singleton dword stores */
}
