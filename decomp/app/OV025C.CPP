/*
 * OV025C.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x025c - the 0xea-class
 * scene-object ctor (fn3 TRUE 892 B) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin ([0x0048,0x00de) head +
 * [0x011a,0x019d) + [0x01d9,0x025c), the 33-placement family; EH cell
 * DGROUP 0x2c8c, reg args ax = ord47:0x0000, bx = 0x002a / 0x0104 /
 * 0x01c3) - rendered by reference to the PROVEN GA0048/ZX0048 trio
 * render. Trio states 6/0xe/0x16 trio-verbatim.
 * RUN [0x0000,0x0048) TRIO-MODULE-BLK; BLK60 x2 341d1577.
 *
 * fn3 [0x025c,0x05d8) TRUE 892 B (walk 669 + continuation [0x04f9,
 *   0x05d8); ARTIFACT row: `add [bp-0x36],4`-class operand swallow;
 *   linear-decoded clean to the retf @0x05d7) - ctor(this, n) (frame
 *   4, NON-EH body): if !p: p = New(0xea) 0x0279 (push 0xea,
 *   ord1:0x402a); if !p -> 0x05c4. Init (0x028d): Ord48Base(p, a..n)
 *   0x02a6 lcall ord48:0x1c38 add sp,0x10 (EIGHT words: 4 dwords);
 *   vt set ([p+2] = ord47:0x215a (THE VTABLE RUN [0x213e,0x21fa)
 *   188 B 22 fx), [p] = 0x2162 0x02b0-0x02ba); Concat34(p+0x1c, 0L)
 *   0x02c9 (ord34:0x0e42); Ord48Ctor(p+0x30) 0x02db (ord48:0x09d2);
 *   Ord12Pair(p+0x3c, 0L, 0L) 0x02f7 (ord12:0x1c58 add sp,0xc);
 *   Ord12Pair(p+0x4b, 0L, 0L) 0x0313; FOUR Ord12Cell calls 0x033a/
 *   0x0361/0x0388/0x03af (ord12:0x1834 add sp,0x12; p+0x5a ids
 *   0x14d/0x16c/0x190/0x1af, cells 0x3df/0x3e0/0x3e1 and 0x3e2/0x3e3/
 *   0x3e4, vt args ord47:0x1469 / ord47:0x14ca / ord47:0x1bd5 /
 *   ord47:0x1c36, limit 0x25c);
 *   0x03b6 mov [0x2c8c], p (66-form - THE SEGMENT SINGLETON);
 *   [p+0x18] = [p+0x1a] = 0 (0x03c1-0x03cf); Xfer34(p+0x1c, DGROUP
 *   0x2cc4) 0x03df (ord34:0x10a6); [p+0x2c] = 4; [p+0x2f] = 0
 *   (0x03e9-0x03f5); [p+0x34] = [p+0x38] = 0L (66-form xor eax);
 *   GEOMETRY TABLE (0x040a-0x050d): pairs at [p+0xd2/0xd4] = 0x11c/
 *   0xf, [p+0xd6/0xd8] = 0x11c/0x70, [p+0xda/0xdc] = 0x11c/0xd1,
 *   [p+0xde/0xe0] = 0x11c/0x132, [p+0xe2/0xe4] = 0x11c/0x193,
 *   [p+0xe6/0xe8] = 0x11c/0x1f4, and [p+0xb6/0xb8] = 0x15f/0xe,
 *   [p+0xba/0xbc] = 0x15f/0x61, [p+0xbe/0xc0] = 0x15f/0xb4,
 *   [p+0xc2/0xc4] = 0x15f/0x107, [p+0xc6/0xc8] = 0x15f/0x15a,
 *   [p+0xca/0xcc] = 0x15f/0x1ad, [p+0xce/0xd0] = 0x15f/0x200;
 *   LOOP1 (0x050e-0x0526): for si in 0..5: [p + si*4 + 0xd2] += 0x32;
 *   LOOP2 (0x0528-0x0540): for si in 0..6: [p + si*4 + 0xb6] += 0x32;
 *   0x0542: q = p+0x4b; APIVTBL es:[bx+0x34] call (0x055f les
 *   bx,[0x4f0c]; push 0x3b9, [q+8]/[q+0xa]) add sp,6; [q+0xe] = 0
 *   (0x056d); LOOP3 (0x0572-0x0592): for si in 0..6: [p+si*4+0x82] =
 *   [p+si*4+0x84] = 0; LOOP4 (0x0594-0x05b4): for si in 0..5:
 *   [p+si*4+0x9e] = [p+si*4+0xa0] = 0; 0x05bd call fn11 (0xe01);
 *   0x05c4 inc gInstCount (66-form); return p.
 * RUN [0x05d8,0x061a) 66 B fx4 - pointer-table residue (the ord12
 *   cell dword pairs; cited, not named).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);     /* ord1:0x402a */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Xfer34(void far *buf, LONG src);
                                        /* ord34:0x10a6 add sp,8 */
extern void  far Ord48Base(void far *p, LONG a, LONG b, LONG c);
                                        /* ord48:0x1c38 add sp,0x10 */
extern void  far Ord48Ctor(void far *p);/* ord48:0x09d2 add sp,4 */
extern void  far Ord12Pair(void far *cell, LONG a, LONG b);
                                        /* ord12:0x1c58 add sp,0xc */
extern void  far Ord12Cell(void far *cell, LONG id, LONG vt);
                                        /* ord12:0x1834 add sp,0x12 */
extern void  far Ord47Sel11(void far *this_, void far *n);
                                        /* ord47:0x0e01 (call 0x05bd) */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_2c8c  (*(void far * near *)0x2c8c)   /* the singleton */
#define DG_4f0c  (*(void far * near *)0x4f0c)   /* the APIVTBL */

void far * far Ord47Ctor3(void far *p, void far *n, LONG a, LONG b,
                          LONG c)
{
    WORD si;
    void far *q;

    if (p == (void far *)0L) {              /* 0x026f 66-form cmp */
        p = New(0xea);                      /* 0x0279 add sp,2 */
        if (p == (void far *)0L)            /* 0x0287 or ax,dx */
            return p;                       /* 0x0289 0f 84 je 0x5c4 */
    }
    Ord48Base(p, a, b, c);                  /* 0x02a6 add sp,0x10 */
    /* 0x02ad-0x02ba: [p+2] = vt 0x215a; [p] = 0x2162 */
    Concat34((char far *)p + 0x1c, 0L);     /* 0x02c9 add sp,8 */
    Ord48Ctor((char far *)p + 0x30);        /* 0x02db add sp,4 */
    Ord12Pair((char far *)p + 0x3c, 0L, 0L);    /* 0x02f7 add sp,0xc */
    Ord12Pair((char far *)p + 0x4b, 0L, 0L);    /* 0x0313 add sp,0xc */
    Ord12Cell((char far *)p + 0x5a, 0x14dL, 0L);
                                            /* 0x033a add sp,0x12
                             * cells 0x3df/0x3e0/0x3e1, vt 0x1469 */
    Ord12Cell((char far *)p + 0x64, 0x16cL, 0L);
                                            /* 0x0361 cells 0x3e2..e4,
                             * vt 0x14ca */
    Ord12Cell((char far *)p + 0x6e, 0x190L, 0L);
                                            /* 0x0388 vt 0x1bd5 */
    Ord12Cell((char far *)p + 0x78, 0x1afL, 0L);
                                            /* 0x03af vt 0x1c36 */
    DG_2c8c = p;                            /* 0x03b6 66-form mov */
    *(WORD far *)((char far *)p + 0x18) = 0;        /* 0x03c1 */
    *(WORD far *)((char far *)p + 0x1a) = 0;        /* 0x03ca */
    Xfer34((char far *)p + 0x1c, (LONG)(WORD)0x2cc4);
                                            /* 0x03df add sp,8 */
    *(WORD far *)((char far *)p + 0x2c) = 4;        /* 0x03e9 */
    *(BYTE far *)((char far *)p + 0x2f) = 0;        /* 0x03f2 */
    *(LONG far *)((char far *)p + 0x34) = 0L;       /* 0x03fa 66-form */
    *(LONG far *)((char far *)p + 0x38) = 0L;       /* 0x0402 */
    /* the 0x11c/0x15f geometry pairs (0x040a-0x050d), then the two
     * += 0x32 loops (0x050e-0x0540) render as the table store + bump:
     * loop1 [p+si*4+0xd2] += 0x32 for si<6; loop2 [p+si*4+0xb6] += 0x32
     * for si<7 */
    q = (char far *)p + 0x4b;               /* 0x0542 */
    /* 0x0551-0x0567: push 0x3b9; push [q+0xa]; push [q+8];
     * es:[bx+0x34] far call via [0x4f0c]; add sp,6 */
    *(BYTE far *)((char far *)q + 0xe) = 0; /* 0x056d */
    for (si = 0; si < 7; si++)              /* 0x0572-0x0592 */
        *(LONG far *)((char far *)p + 0x82 + si * 4) = 0L;
    for (si = 0; si < 6; si++)              /* 0x0594-0x05b4 */
        *(LONG far *)((char far *)p + 0x9e + si * 4) = 0L;
    Ord47Sel11(p, n);                       /* 0x05be call 0xe01 */
    gInstCount += 1L;                       /* 0x05c4 66-form inc */
    return p;                               /* 0x05ca mov dx:ax */
}

/* ---- RUN [0x05d8,0x061a) 66 B fx4: the ord12 cell dword residue ---- */
