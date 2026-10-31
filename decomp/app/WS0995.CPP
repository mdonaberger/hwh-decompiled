/*
 * WS0995.CPP - MAIN16.DLL gid 0x10f0 ord 31 @ 0x0995 - the world
 * catalog builder (EH)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord31.bin
 * (3763 B, MD5 d756d71ec357785f155247785b597978), capstone CS_MODE_16,
 * base 0x10f00000. Bytes [0x0995,0x0e8b) 1270 B. NOT in the decomp -
 * byte-walked. EH BAND (-Vf, no -Vs): registration trio 0x09a7-0x09b1,
 * state cell [bp-0x30]; EH table = run216b [0x08bd,0x0995) (type-desc
 * cells 8720 + ladder 6/5/0..0x66) + the type-name tail tail40
 * [0x0e8b,0x0eb3) = "DynRefArray<ResPathEntry *> *" (desc header
 * 04 00 90 20 0a 00 + name + NUL).
 *
 * CHK(0x3a) 0x099f. PHASE 1 - the 7 object creates (arm 0 shown,
 * i = 0..6; locals [bp-6/-0xa/.../-0x1e] dwords, states 0xe/6,
 * 0x1e/0x16, 0x2e/0x26, 0x3e/0x36, 0x4e/0x46, 0x5e/0x56, 0x6e/0x66):
 *   obj = FarAlloc(0x10)  0x09b2-0x09bb (push 0x10; lcall; add sp,2)
 *   if (obj)              0x09c2-0x09c4 (or ax,dx; je)
 *     ARM 0xe             0x09c6
 *     reg(obj)            0x09cb-0x09d6 (push hi,lo; lcall; add sp,4)
 *     tally -= 6          0x09d9 (66 36 83 2e 10 00 06)
 *     DISARM 6            0x09e0
 *   g[i] = obj            0x09e7-0x09f1 (66 89 16/a3 to 0x5068 etc.)
 *
 * PHASE 2 - the catalog: a long run of push-cs near calls to 0x025c
 * ('snd ' / 'ROLE' / 'HBBY' / 'SCNE' / 'ACTR' with word args incl.
 * ds:0x21xx far-string pairs), 0x03b7 (the 6-tag invoker, add sp,0xa)
 * and 0x04c1 (add sp,0xa). Sites (call -> args):
 *   0x0b92 'snd ' (0x64, MK_FP(ds,0x212d), 0x257, 0x64)   [p2..p5;
 *          the (off,seg) marshal: push ds THEN 0x212d]
 *   0x0bac 'snd ' (0x259, MK_FP(ds,0x2134), 0x36b, 0x259)
 *   0x0bc6 'snd ' (0x385, MK_FP(ds,0x213b), 0x3f9, 0x385)
 *   0x0be0 'snd ' (0x3fa, MK_FP(ds,0x2142), 0x46a, 0x3fa)
 *   0x0bfa 'snd ' (0x46b, MK_FP(ds,0x2149), 0x5b9, 0x46b)
 *   0x0c10 'ACTR' (0, 0L, 0, 0) - the 66 6a 00 dword-0 push (marshal
 *          law) at 0x0c02 takes the middle slots
 *   0x0c21 0x03b7 (1, 0xb, 5, MK_FP(ds,0x2150)) add sp,0xa
 *   0x0c3b 'snd ' (0x2af8, MK_FP(ds,0x2158), 0x3e7f, 0x2af8)
 *   0x0c4c 0x03b7 (0x10, 6, 8, MK_FP(ds,0x2160))
 *   0x0c66 'snd ' (0x3e80, MK_FP(ds,0x2168), 0x4a37, 0x3e80)
 *   0x0c77 0x03b7 (0x13, 9, 0xc, MK_FP(ds,0x2170))
 *   0x0c91 'snd ' (0x4a38, MK_FP(ds,0x2178), 0x59d7, 0x4a38)
 *   0x0ca7 'SCNE' (9, 9, 0, 9)
 *   0x0cb8 0x04c1 (0x23, 0xb, 0x1c, MK_FP(ds,0x2180))
 *   0x0cd2 'snd ' (0x5ff, MK_FP(ds,0x2188), 0x610, 0x5ff)
 *   0x0ce3 0x04c1 (0x35, 0x1d, 0x2a, MK_FP(ds,0x2190))
 *   0x0cfd 'snd ' (0x611, MK_FP(ds,0x2198), 0x61e, 0x611)
 *   0x0d13 'ROLE' (1, 0x1b, 0L, 1) - 66 6a 00 at 0x0d05
 *   0x0d29 'HBBY' (1, 0x1d, 0L, 1) - 66 6a 00 at 0x0d1b
 * VERSION GATE 0x0d2f-0x0d4c: w = lcall(0x27e) packed dx:ax (shl/shrd
 * 66-form pack 0x0d3a-0x0d42, add sp,4); if (w != 0xd776) BRANCH A:
 *   [0x2106] = 0x2c (dword store 0x0d4e)
 *   0x0d62 0x04c1 (0x1e, 0x2b, 0x2f, MK_FP(ds,0x21a0))
 *   0x0d7c 'snd ' (0x5fa, MK_FP(ds,0x21a8), 0x5fe, 0x5fa)
 *   0x0d91 'sndF' (0, 0xd, 0L, 0) - THE SHARED TAIL: pushes then
 *          jmp 0x0e76 INTO branch B's push-cs/call triple (the BCC
 *          duplicate-sequence share - FLAG row, the NEW-2/MEI1380
 *          ROUND-6 shared-tail generation class; the render writes
 *          both calls in full and eats the byte delta at 0x0e76).
 *   else BRANCH B (0x0d94):
 *   [0x2106] = 0x3f (0x0d94)
 *   0x0da8 0x03b7 (1, 0xd, 0x16, MK_FP(ds,0x21b0))
 *   0x0dc2 'snd ' (0x59d8, MK_FP(ds,0x21b8), 0x5dbf, 0x59d8)
 *   0x0ddc 'snd ' (0x7d0, MK_FP(ds,0x21c0), 0x2af7, 0x7d0)
 *   0x0ded 0x04c1 (0xb, 0x2b, 0x3d, MK_FP(ds,0x21c8))
 *   0x0e07 'snd ' (0x5e7, MK_FP(ds,0x21d0), 0x5f9, 0x5e7)
 *   0x0e18 0x04c1 (0x1e, 0x3e, 0x42, MK_FP(ds,0x21d8))
 *   0x0e32 'snd ' (0x5fa, MK_FP(ds,0x21e0), 0x5fe, 0x5fa)
 *   0x0e49 'sndF' (0, 0xd, MK_FP(ds,0x21e8), 0)
 *   0x0e60 'ROLE' (0x1c, 0x30, MK_FP(ds,0x21f0), 0x1c)
 *   0x0e77 'HBBY' (0x1e, 0x37, MK_FP(ds,0x21f8), 0x1e)
 * Tail: park [bp-0x3c] -> ss:[0x14] 0x0e7d-0x0e83, lea epilogue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#endif

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far regObj(void far *obj);
                             /* the (obj) add sp,4 lcall per create arm
                              * 0x09cb-0x09d6 (?-name, masked) */
extern WORD far ThingDispatch(LONG tag, WORD p2, WORD p3, WORD p4,
                              WORD p5, WORD p6);
                             /* 0x025c; callee pops 0xe */
extern void far MakeDefaultThings(WORD a, WORD b, WORD c, WORD d,
                                  WORD e);
                             /* 0x03b7 (SD03B7.CPP); add sp,0xa - the
                              * far-string arg rides as the (d,e) =
                              * (off,seg) WORD pair (pushes ds, 0x2150,
                              * 5, 1, 0xb at 0x0c16-0x0c20) */
extern void far MakeSceneThings(int a, int b, int c, int d, int e);
                             /* 0x04c1 (SI04C1.CPP); add sp,0xa - same
                              * (off,seg) tail (0x0cad-0x0ce0) */
/* the masked-seg helper: the DS word of the ds:xxxx string pair is a
 * fixup cell in the target; the render passes 0 in its slot */
#define DSSEG 0
extern WORD far versionWordQuery(WORD ofs);
                             /* 0x0d35 lcall with the single word 0x27e;
                              * add sp,4; result packed dx:ax (?-name) */

#define gInstCount (*(LONG near *)0x10)
#define gCatalogOfs (*(LONG near *)0x2106)

/* the 7 thing globals */
#define G0 (*(void far * far *)0x5068)
#define G1 (*(void far * far *)0x506c)
#define G2 (*(void far * far *)0x5070)
#define G3 (*(void far * far *)0x5074)
#define G4 (*(void far * far *)0x5078)
#define G5 (*(void far * far *)0x507c)
#define G6 (*(void far * far *)0x5080)

#define DS 0   /* the DS base is fixup-masked; MK_FP(DS, 0x21xx) */
#ifdef FP_OFF
#undef FP_OFF
#endif
/* host-parse form: the far pointer's offset word without a narrowing
 * diagnostic (the BCC target takes the low word of the far value) */
#define FP_OFF(fp) ((WORD)(unsigned long)(void *)(fp))

/* the far-string 4-word marshal: (a, b, name, c) pushes as
 * c, name-off, name-seg, b (byte-cited 0x0b80-0x0b91) */
#define SND4(a, b, name, c) \
    ThingDispatch(0x20646e73L, (a), (b), FP_OFF(name), 0, (c))

void far BuildWorldCatalog(void)
{
    void far *o0, *o1, *o2, *o3, *o4, *o5, *o6;
    WORD state;               /* [bp-0x30] */
    WORD ver;

    /* CHK(0x3a) @ 0x099f */
    o0 = FarAlloc(0x10);                                   /* 0x09b2 */
    if (o0 != (void far *)0L) {                            /* 0x09c2 */
        state = 0xe;
        regObj(o0);                                        /* 0x09cb */
        gInstCount -= 6;                                   /* 0x09d9 */
        state = 6;
    }
    G0 = o0;                                               /* 0x09e7 */
    o1 = FarAlloc(0x10);                                   /* 0x09f4 */
    if (o1 != (void far *)0L) {
        state = 0x1e;
        regObj(o1);                                        /* 0x0a0d */
        gInstCount -= 6;
        state = 0x16;
    }
    G1 = o1;                                               /* 0x0a29 */
    o2 = FarAlloc(0x10);                                   /* 0x0a36 */
    if (o2 != (void far *)0L) {
        state = 0x2e;
        regObj(o2);                                        /* 0x0a4f */
        gInstCount -= 6;
        state = 0x26;
    }
    G2 = o2;                                               /* 0x0a6b */
    o3 = FarAlloc(0x10);                                   /* 0x0a78 */
    if (o3 != (void far *)0L) {
        state = 0x3e;
        regObj(o3);                                        /* 0x0a8c */
        gInstCount -= 6;
        state = 0x36;
    }
    G3 = o3;                                               /* 0x0aad */
    o4 = FarAlloc(0x10);                                   /* 0x0aba */
    if (o4 != (void far *)0L) {
        state = 0x4e;
        regObj(o4);                                        /* 0x0ace */
        gInstCount -= 6;
        state = 0x46;
    }
    G4 = o4;                                               /* 0x0aef */
    o5 = FarAlloc(0x10);                                   /* 0x0afc */
    if (o5 != (void far *)0L) {
        state = 0x5e;
        regObj(o5);                                        /* 0x0b10 */
        gInstCount -= 6;
        state = 0x56;
    }
    G5 = o5;                                               /* 0x0b31 */
    o6 = FarAlloc(0x10);                                   /* 0x0b3e */
    if (o6 != (void far *)0L) {
        state = 0x6e;
        regObj(o6);                                        /* 0x0b52 */
        gInstCount -= 6;
        state = 0x66;
    }
    G6 = o6;                                               /* 0x0b73 */
    (void)o1; (void)o2; (void)o3; (void)o4; (void)o5; (void)o6;

    SND4(0x64,   0x257,  MK_FP(DS, 0x212d), 0x64);         /* 0x0b92 */
    SND4(0x259,  0x36b,  MK_FP(DS, 0x2134), 0x259);        /* 0x0bac */
    SND4(0x385,  0x3f9,  MK_FP(DS, 0x213b), 0x385);        /* 0x0bc6 */
    SND4(0x3fa,  0x46a,  MK_FP(DS, 0x2142), 0x3fa);        /* 0x0be0 */
    SND4(0x46b,  0x5b9,  MK_FP(DS, 0x2149), 0x46b);        /* 0x0bfa */
    ThingDispatch(0x52544341L, 0, 0L, 0, 0, 0);            /* 'ACTR'
                        the 66 6a 00 dword-0 at 0x0c02 takes p5/p4 */
    MakeDefaultThings(1, 0xb, 5, FP_OFF(MK_FP(DS, 0x2150)), DSSEG);  /* 0x0c21 */
    SND4(0x2af8, 0x3e7f, MK_FP(DS, 0x2158), 0x2af8);       /* 0x0c3b */
    MakeDefaultThings(0x10, 6, 8, FP_OFF(MK_FP(DS, 0x2160)), DSSEG); /* 0x0c4c */
    SND4(0x3e80, 0x4a37, MK_FP(DS, 0x2168), 0x3e80);       /* 0x0c66 */
    MakeDefaultThings(0x13, 9, 0xc, FP_OFF(MK_FP(DS, 0x2170)), DSSEG); /* 0x0c77 */
    SND4(0x4a38, 0x59d7, MK_FP(DS, 0x2178), 0x4a38);       /* 0x0c91 */
    ThingDispatch(0x454e4353L, 9, 9, 0L, 9, 9);             /* 'SCNE'
                        the 66 6a 00 dword-0 at 0x0c99 takes p4/p5 */
    MakeSceneThings(0x23, 0xb, 0x1c, FP_OFF(MK_FP(DS, 0x2180)), DSSEG); /* 0x0cb8 */
    SND4(0x5ff,  0x610,  MK_FP(DS, 0x2188), 0x5ff);        /* 0x0cd2 */
    MakeSceneThings(0x35, 0x1d, 0x2a, FP_OFF(MK_FP(DS, 0x2190)), DSSEG); /* 0x0ce3 */
    SND4(0x611,  0x61e,  MK_FP(DS, 0x2198), 0x611);        /* 0x0cfd */
    ThingDispatch(0x454c4f52L, 1, 0x1b, 0L, 1, 1);          /* 'ROLE'
                        66 6a 00 at 0x0d05 takes p4/p5 */
    ThingDispatch(0x59424248L, 1, 0x1d, 0L, 1, 1);          /* 'HBBY'
                        66 6a 00 at 0x0d1b takes p4/p5 */

    ver = versionWordQuery(0x27e);                         /* 0x0d2f */
    if (ver != 0xd776) {                                   /* 0x0d46 */
        gCatalogOfs = 0x2c;                                /* 0x0d4e */
        MakeSceneThings(0x1e, 0x2b, 0x2f, FP_OFF(MK_FP(DS, 0x21a0)), DSSEG);  /* 0x0d62 */
        SND4(0x5fa, 0x5fe, MK_FP(DS, 0x21a8), 0x5fa);      /* 0x0d7c */
        ThingDispatch(0x46646e73L, 0, 0xd, 0L, 0, 0);      /* 'sndF'
                        66 6a 00 at 0x0d84; shared-tail FLAG (0x0d91
                        jmp into branch B's push-cs/call triple) */
    } else {
        gCatalogOfs = 0x3f;                                /* 0x0d94 */
        MakeDefaultThings(1, 0xd, 0x16, FP_OFF(MK_FP(DS, 0x21b0)), DSSEG); /* 0x0da8 */
        SND4(0x59d8, 0x5dbf, MK_FP(DS, 0x21b8), 0x59d8);   /* 0x0dc2 */
        SND4(0x7d0, 0x2af7, MK_FP(DS, 0x21c0), 0x7d0);     /* 0x0ddc */
        MakeSceneThings(0xb, 0x2b, 0x3d, FP_OFF(MK_FP(DS, 0x21c8)), DSSEG); /* 0x0ded */
        SND4(0x5e7, 0x5f9, MK_FP(DS, 0x21d0), 0x5e7);      /* 0x0e07 */
        MakeSceneThings(0x1e, 0x3e, 0x42, FP_OFF(MK_FP(DS, 0x21d8)), DSSEG); /* 0x0e18 */
        SND4(0x5fa, 0x5fe, MK_FP(DS, 0x21e0), 0x5fa);      /* 0x0e32 */
        ThingDispatch(0x46646e73L, 0, 0xd, FP_OFF(MK_FP(DS, 0x21e8)), 0,
                      0);                        /* 0x0e49 */
        ThingDispatch(0x454c4f52L, 0x1c, 0x30, FP_OFF(MK_FP(DS, 0x21f0)), 0,
                      0x1c);                   /* 0x0e60 */
        ThingDispatch(0x59424248L, 0x1e, 0x37, FP_OFF(MK_FP(DS, 0x21f8)), 0,
                      0x1e);                   /* 0x0e77 */
    }
}
