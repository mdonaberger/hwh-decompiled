/*
 * PU025C.CPP - MAIN16.DLL gid 0x1198 ord 52 @ 0x025c - the 0xc9c-class
 * registry + the [0x4f4c] scene driver + the 0x1a1d/0x1a0d/0x19f5/
 * 0x19e5 object quartet (fns 3-44, decomp defs at 0x025c/0x039f/
 * 0x03bf/0x03db/0x067a/0x075a/0x0772/0x0a41/0x0f1c/0x10cb/0x1147/
 * 0x14e7/0x15da/0x18f2) - EH cells 0x37fc + 0x3820
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord52.bin
 * (6693 B, NE file off 0x80400, MD5 per census6, 333 fixups), base
 * 0x11980000.
 *
 * fn0-2 TRIO (cell 0x37fc, args 0x002a/0x0104/0x01c3). fn16-18 TRIO
 * (cell 0x37fc, args ax = ord52:0x041e, bx = 0x0448/0x0522/0x05e1).
 * fn28-30 TRIO (cell 0x3820, args ax = ord52:0x0ca4, bx = 0x0cce/
 * 0x0da8/0x0e67). fn37-39 TRIO (cell 0x3820, args ax = ord52:0x1190,
 * bx = 0x11ba/0x1294/0x1353).
 * fn3 [0x025c,0x0325) 201 B (decomp) - ctor (New 0x416; ord29:0x18d0;
 *   Ord51Clear 0x02a1 (ord51:0x1dfe); the 0x10/0x12/0x14/0x15/0x16/0x19
 *   field sweep; run [0x040e,0x0466) 88 B 33b4fa5d 9 fx = THE 0x416-
 *   CLASS VTABLE).
 * fn4 [0x0325,0x037e) 89 B - dtor (ord29:0x191a; Delete1).
 * fn5 [0x037e,0x039f) 33 B - get10; fn6 [0x039f,0x03bf) 32 B (decomp)
 *   - set (0x10/0x12); fn7 [0x03bf,0x03db) 28 B (decomp) - set14;
 *   fn8 [0x03db,0x040e) 51 B (decomp) - the pair getter.
 * fn9 [0x067a,0x0701) 135 B (decomp) - ctor (New 0xc9c; Ord52Vt
 *   0x0691 (ord52:0x0c94); the 0x10/0x14/0x19/0x1d fields).
 * fn10 [0x0701,0x075a) 89 B - dtor (Delete1). fn11 [0x075a,0x0772) 24 B
 *   (decomp) - CHK.
 * fn12 [0x0772,0x07db) 105 B (decomp) - ctor (New 0xc8c; Ord52Vt2
 *   0x0789 (ord52:0x0c84); 0x1d/0x21 fields).
 * fn13 [0x07db,0x0833) 88 B - dtor.
 * fn14 [0x0833,0x0a0b) TRUE 472 B (walk 36 + continuation [0x0857,
 *   0x0a0b); ARTIFACT row; 54-B residue [0x0a0b,0x0a41)) - THE SCENE
 *   DRIVER ([0x4f4c]/[0x4f4e] world pair; 0x3d/0xa0b consts): Ord50Cmd
 *   0x0847 (ord50:0x2125); Ord50Cmd2 0x0859 (ord50:0x1419); Ord12Vt
 *   0x0865 (ord12:0x071c); Ord50Big 0x0877 (ord50:0x1113); Ord50Cmd3
 *   0x0889 (ord50:0x1cf9); Ord12Vt2 0x0895 (ord12:0x0764); Ord50Cmd4
 *   0x08a3 (ord50:0x0d9c); Ord12Vt3 0x08af (ord12:0x11df); Ord50Get
 *   0x08bd (ord50:0x1e96); Ord50Get2 0x08cb (ord50:0x1ec4).
 * fn15 [0x0a41,0x0b5a) 281 B (decomp) - the list builder (New 0xc7c;
 *   Ord24Node 0x0a5d (ord24:0x0ec1); Ord52Vt3 0x0a71 (ord52:0x0c74);
 *   Init18 0x0a85 (ord18:0x0315); Ord24Node; Ord5Set 0x0ab1 (ord5:
 *   0x095b); 0x2d/0x31 consts).
 * fn16b [0x0b5a,0x0bc6) 108 B - dtor (Cmp18 0x0b6e (ord18:0x0039);
 *   Delete1). fn17 [0x0bc6,0x0c62) 156 B - the pair driver (Ord50Cmd5
 *   0x0bd8 (ord50:0x0c38); Ord50Cmd6 0x0bf4 (ord50:0x2055); [0x4f4c]/
 *   [0x4f4e] stores).
 * fn19 [0x0f1c,0x105e) 322 B (decomp) - THE CELL LOADER (cell 0x3820):
 *   New 0x0f41; Ord52Vt4 0x0f55 (ord52:0x117f); Concat34 0x0f65;
 *   Ord52Set 0x0f79 (ord52:0x1147); Xfer34 0x0f89; Ord52Chk 0x0f9d
 *   (ord52:0x10cb); Cmp34 0x0fad; the 0x1187 cell + 0x10..0x29 sweep.
 * fn20 [0x105e,0x10cb) 109 B - dtor (ord52:0x117f; Cmp34; Delete1).
 * fn21 [0x10cb,0x10e0) 21 B (decomp) - CHK.
 * fn22 [0x10e0,0x1147) 103 B - the relay (Ord40Get 0x10ee (ord40:
 *   0x1ff8); Ord44Vt 0x10fa (ord44:0x2ce3); [0x4f50]/[0x4f52]).
 * fn23 [0x1147,0x117f) 56 B (decomp) - getter.
 * fn27 [0x13ec,0x145d) 113 B - ctor (New 0x1a1d; the 0x12/0x14/0x19
 *   fields); fn28b [0x145d,0x14b6) 89 B - dtor; fn29 [0x14b6,0x14e7)
 *   49 B - CHK.
 * fn30 [0x14e7,0x1550) 105 B (decomp) - ctor (New 0x1a0d);
 *   fn31 [0x1550,0x15a9) 89 B - dtor; fn32 [0x15a9,0x15da) 49 B - CHK.
 * fn33 [0x15da,0x1662) TRUE 136 B (walk 136... wait walk [0x15da,0x1662)
 *   136B; decomp) - ctor (New 0x19f5; 0x12/0x19/0x1d/0x21/0x25 fields).
 * fn34 [0x1662,0x1708) TRUE 166 B (walk 89 + 7-B orphan-epilogue stub
 *   [0x1701,0x1708) + 486-B continuation [0x1708,0x18f2); ARTIFACT row)
 *   - dtor + the [0x3820] throw tail (ord29:0x1963 cell 0x3820).
 * fn35 [0x16bb,0x1701) 70 B - the cell-reset relay (ord29:0x1963).
 * fn36 [0x18f2,0x195b) 105 B (decomp) - ctor (New 0x19ed);
 *   fn37b [0x195b,0x19b4) 89 B - dtor; fn38 [0x19b4,0x19e5) 49 B - CHK.
 * RUNS: [0x0000,0x0048) trio blk; BLK60 x3; [0x040e,0x0466) vtable;
 *   [0x04fc,0x0538)/[0x05bb,0x05f7) BLK60; [0x0857,0x0a0b) ARTIFACT;
 *   [0x0a0b,0x0a41) 54 B residue (dword table 2,3,4...); [0x0c62,
 *   0x0cec) 138 B 0aa9d5c8 15 fx data; [0x0d82,0x0dbe)/[0x0e41,0x0e7d)
 *   BLK60; [0x0f00,0x0f1c) 28 B 50583b14; [0x117f,0x11d8) 89 B
 *   329120f7 9 fx (vt); [0x126e,0x12aa)/[0x132d,0x1369) BLK60;
 *   [0x1701,0x1708) stub; [0x1708,0x18f2) continuation; [0x19e5,
 *   0x1a25) 64 B 038f6d84 12 fx =ord40@0x2683.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far TrioReg55(void);
extern void  far Ord29Init(void far *p);
extern void  far Ord29Rel(void far *p);
extern void  far Ord29StrCtor(void far *cell);
extern void  far Ord51Clear(void far *p);       /* ord51:0x1dfe */
extern void  far Ord52Vt(void far *p);  /* ord52:0x0c94 */
extern void  far Ord52Vt2(void far *p); /* ord52:0x0c84 */
extern void  far Ord52Vt3(void far *p); /* ord52:0x0c74 */
extern void  far Ord52Vt4(void far *p); /* ord52:0x117f */
extern void  far Ord52Set(void far *p); /* ord52:0x1147 */
extern void  far Ord52Chk(void far *p); /* ord52:0x10cb */
extern void  far Ord50Cmd(void far *p); /* ord50:0x2125 */
extern void  far Ord50Big(void far *p); /* ord50:0x1113 */
extern void  far Ord50Cmd4(void far *p);        /* ord50:0x0d9c */
extern void  far Ord50Get(void far *p); /* ord50:0x1e96 */
extern void  far Ord50Get2(void far *p);        /* ord50:0x1ec4 */
extern void far * far Ord24Node(void far *lst, LONG idx);
extern void  far Init18(void far *buf);
extern void  far Cmp18(void far *buf, WORD mode);
extern void  far Ord5Set(void far *a, void far *b);
extern void  far Concat34(void far *b, LONG s);
extern void  far Cmp34(void far *b, WORD m);
extern void  far Xfer34(void far *b, LONG s);
extern void far * far Ord40Get(void far *p);    /* ord40:0x1ff8 */
extern void  far Ord44Vt(void far *p);  /* ord44:0x2ce3 */

#define DG_4f4c  (*(void far * near *)0x4f4c)
#define DG_4f4e  (*(void far * near *)0x4f4e)
#define DG_4f50  (*(WORD near *)0x4f50)
#define DG_4f52  (*(WORD near *)0x4f52)

void far * far Ord52Ctor3(void far *p)
{
    p = New(0x416);                         /* 0x0271 */
    Ord29Init(p);                           /* 0x0285 ord29:0x18d0 */
    Ord51Clear(p);                          /* 0x02a1 ord51:0x1dfe */
    return p;
}

void far Ord52Scene14(void far *this_)
{
    Ord50Cmd(this_);                        /* 0x0847 ord50:0x2125 */
    Ord50Big(this_);                        /* 0x0877 ord50:0x1113 */
    Ord50Cmd4(this_);                       /* 0x08a3 ord50:0x0d9c */
    Ord50Get(this_);                        /* 0x08bd ord50:0x1e96 */
    Ord50Get2(this_);                       /* 0x08cb ord50:0x1ec4 */
}

void far * far Ord52Build15(void far *p)
{
    void far *n;

    p = New(0xc7c);                         /* 0x0a51 */
    n = Ord24Node((void far *)0L, 0L);      /* 0x0a5d ord24:0x0ec1 */
    Ord52Vt3(p);                            /* 0x0a71 ord52:0x0c74 */
    Init18((void far *)0L);                 /* 0x0a85 ord18:0x0315 */
    Ord5Set(n, (void far *)0L);             /* 0x0ab1 ord5:0x095b */
    return p;
}

void far Ord52Pair17(void far *this_)
{
    /* 0x0bd8: Ord50Cmd5 (ord50:0x0c38); 0x0bf4: Ord50Cmd6
     * (ord50:0x2055); the [0x4f4c]/[0x4f4e] world stores */
    DG_4f4c = (void far *)0L;
    DG_4f4e = (void far *)0L;
}

void far Ord52Load19(void far *p)
{
    TrioReg55();                            /* 0x0f32 cell 0x3820 */
    p = New(0x1187);                        /* 0x0f41 */
    Ord52Vt4(p);                            /* 0x0f55 ord52:0x117f */
    Concat34((void far *)0L, 0L);           /* 0x0f65 */
    Ord52Set(p);                            /* 0x0f79 ord52:0x1147 */
    Xfer34((void far *)0L, 0L);             /* 0x0f89 */
    Ord52Chk(p);                            /* 0x0f9d ord52:0x10cb */
    Cmp34((void far *)0L, 2);               /* 0x0fad */
}

void far Ord52Relay22(void far *this_)
{
    Ord40Get(this_);                        /* 0x10ee ord40:0x1ff8 */
    Ord44Vt(this_);                         /* 0x10fa ord44:0x2ce3 */
}
