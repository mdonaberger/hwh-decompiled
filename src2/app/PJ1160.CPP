/*
 * PJ1160.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x1160 - the trio-3 of
 * the 0x2cfa TU + the 0x77-class dtor + the scene-script loader fn31
 * TRUE 1218 B (fns 25-35, decomp def at 0x156c) - EH cell DGROUP
 * 0x2cfa
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000.
 *
 * BYTE-IDENTITY: fns 25-27 + 29 are the Z-trio twin (cell DGROUP
 * 0x2cfa, reg args ax = ord48:0x1118, bx = 0x1142 / 0x121c / 0x12db /
 * 0x145c; spans [0x1160,0x11f6) head + [0x1232,0x12b5) +
 * [0x12f1,0x1374) + [0x147a,0x14fd)) - by reference to the PROVEN
 * GA0048/ZX0048 render. fn30 [0x14fd,0x1512) 21 B CHK stub.
 * fn28 [0x1374,0x1432) 190 B - dtor of the 0x77 class: vt reset
 *   ([p+2] = ord48:0x1bc0 (the vt run [0x1ba4,0x1c38) 148 B 28 fx
 *   =ord28@0x1330, [p] = 0x1bc8 0x139b-0x13a5); vt2 set ([p+0x1a] =
 *   0x1bc0, [p+0x18] = 0x1c28 0x13a9-0x13b3); Ord41Init(p+0x67) 0x13c6
 *   (es:[bx]+4 far call via [p+0x67]); Ord41Cmp2(p+0x67, 2) 0x13da
 *   (ord41:0x104b add sp,6); Cmp18(p+0x57, 2) 0x13ee (ord18:0x0039);
 *   Cmp34(p+0x47, 2) 0x1402 (ord34:0x0f3c); Ord28Rel(p, 0L) 0x1412
 *   (ord28:0x100c add sp,6); if flags&1: Delete1 0x1426.
 * fn31 [0x156c,0x1a2e) TRUE 1218 B (walk [0x156c,0x179f) + run
 *   [0x179f,0x1a2e) wholly continuation; ARTIFACT row; 59 fx) - THE
 *   SCENE-SCRIPT LOADER (this, rec) (frame 0x184, EH cell 0x2cfa reg
 *   args ax = ord48:0x1118, bx = ord48:0x1546):
 *   if !p: p = New(0x77) 0x1595 (push 0x77); if !p -> 0x1a12;
 *   Ord28Init(p, 2L, 8) 0x15b8 (ord28:0x0f96 add sp,0xa);
 *   vt set ([p+2] = 0x1bc0, [p] = 0x1bc8; [p+0x1a] = 0x1bc0,
 *   [p+0x18] = 0x1c28 0x15c2-0x15da); Concat34(p+0x47, 0L) 0x15ea
 *   (ord34:0x0e42); Init18(p+0x57) 0x15fc (ord18:0x0315 add sp,4);
 *   Ord41Init(p+0x67) 0x160e (ord41:0x1309 add sp,4);
 *   0x1615-0x1626: fill [bp-0x186] with 0x100 bytes (ord1:0x47c9,
 *   cx = 0x100, DGROUP 0x2cfa);
 *   rec dword = [rec+8] (0x162a-0x162f 66-form) -> [bp-0x60];
 *   StrCtor(p+0x44, &[bp-0x5c], DGROUP 0x2dfb, recdword) 0x1658
 *   (ord1:0x2c65 add sp,0x18 - TWELVE words); si = ax; if si != 4
 *   (0x1661): THROW (ErrFill 0x167e ord54:0x0eeb add sp,4 ord8:0x1a05;
 *   Throw55 0x1691 ord55:0x18c9 add sp,0x1a ord8:0x19d1);
 *   [p+0x46] = ([bp-0x5c] == 1) byte (0x1698-0x16ac);
 *   state 6; Concat34(&b1, &[bp-0x186]) 0x16c1 (ord34:0x0e42) ->
 *   [bp-0x66]; Xfer34(p+0x47, [b1+8]) 0x16e4 (ord34:0x10a6);
 *   Cmp34(&b1, 2) 0x16f3 (ord34:0x0f3c); r2 = Ord34Tail(p+0x47) 0x1705
 *   (ord34:0x1c0f) -> [bp-0x6a];
 *   [bp-0x60] += [p+0x4b]+0xa (0x1715-0x171d add ax,0xa);
 *   StrCtor(&[bp-0x56], DGROUP 0x2e0e, recptr) 0x1730 (ord1:0x2c65
 *   add sp,0xc); if si != 1: THROW (0x1756/0x1769 same cells);
 *   [bp-0x70] = [bp-0x6a] (0x1770 66-form); Xfer34(p+0x47, [bp-0x70])
 *   0x178e (ord34:0x10a6); [bp-0x36] = [bp-0x6a] (0x1795 66-form);
 *   if [bp-0x36] != 0 (0x179d): ehRelease (0x17ad ord55:0x030b; movzx;
 *   gInstCount += ax; state 0x16); vt[0] call 3 (0x17d1 es:[bx] add
 *   sp,6; state 0xe);
 *   [bp-0x60] += 3 (0x17de add word,3); state 0x1e (0x17e2);
 *   Ord41Init(&[bp-0x12]) 0x17ed (ord41:0x1309); Init18(&[bp-0x22])
 *   0x17fa (ord18:0x0315);
 *   LOOP di < [bp-0x56] (0x19bf 0f 8c jl):
 *   nd = New(4) 0x1809 (ord1:0x402a) -> [bp-0x74];
 *   StrCtor(&[bp-0x58], DGROUP 0x2e14, recptr) 0x1826 (ord1:0x2c65);
 *   if si != 1: THROW (0x184c/0x185f);
 *   SKIP-SPACES loops (0x1868-0x1886: while [recptr] == 0x20: inc;
 *   cwde/cmp ax,0x20);
 *   StrCtor(nd+2, DGROUP 0x2e19, recptr) 0x189d; if si != 1: THROW
 *   (0x18c3/0x18d6); SKIP-SPACES (0x18df-0x18fd);
 *   StrCtor(nd, DGROUP 0x2e1e, recptr) 0x1910; if si != 1: THROW
 *   (0x1936/0x1949); SKIP-SPACES (0x1952-0x1970);
 *   w = Ord12Get([bp-0x58]) 0x1976 (ord12:0x0641 add sp,2) ->
 *   [bp-0x7e]; Ord5Set([bp-0x7e], &[bp-0x22]) 0x1999 (ord5:0x095b add
 *   sp,8); Ord5Set([bp-0x74] dword, &[bp-0x12]) 0x19b7 (ord5:0x095b);
 *   di++ (0x19be);
 *   Ord18Add(p+0x57, &[bp-0x22]) 0x19d6 (ord18:0x01b6 add sp,8);
 *   Ord41Set(p+0x67, &[bp-0x12]) 0x19ed (ord41:0x1177 add sp,8);
 *   Cmp18(&[bp-0x22], 2) 0x19fc (ord18:0x0039 add sp,6);
 *   Ord41Cmp2(p+0x67, &[bp-0x12], 2) 0x1a0b (ord41:0x104b add sp,6);
 *   0x1a12 inc gInstCount (66-form); return p (ss:[0x14] restore
 *   0x1a1b).
 * fn32 [0x1a2e,0x1a73) 69 B - level28(this, n): r = Ord48Level(this, 0)
 *   0x1a49 (ord48:0x1b53 add sp,4); r2 = Ord48Rel23(r) 0x1a52 (ord48:
 *   0x105f add sp,4) -> [bp-6]; return [r2+0x28] (0x1a62).
 * fn33 [0x1a73,0x1a88) 21 B - CHK stub.
 * fn34 [0x1ad0,0x1b53) 131 B - trio body variant (0x0e42 0L + 0x0fa8;
 *   cell 0x2cfa args 0x1118/0x1ab2).
 * fn35 [0x1b53,0x1ba4) 81 B - THE BUILD-TAG GATE (this): if
 *   [0x2106] == 0x2c (0x1b64 cmp dword,0x2c - THE BUILD-TAG CELL):
 *   n = [p+0x44]; if 0x1e <= n <= 0x22 (0x1b6f/0x1b79): return n+0xd
 *   (0x1b87 add ax,0xd); else return 0; else return [p+0x44]+0x20
 *   (0x1b99 add ax,0x20). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);
extern void  far Delete1(void far *p);
extern void  far TrioReg55(void);
extern void  far EhRelease55(void far *old);
extern void  far Cmp18(void far *buf, WORD mode);
extern void  far Init18(void far *buf); /* ord18:0x0315 add sp,4 */
extern void  far Ord41Init(void far *p);        /* ord41:0x1309 add sp,4 */
extern void  far Ord41Cmp2(void far *p, WORD n);
                                        /* ord41:0x104b add sp,6 */
extern void  far Ord41Set(void far *p, void far *b);
                                        /* ord41:0x1177 add sp,8 */
extern void  far Ord18Add(void far *p, void far *b);
                                        /* ord18:0x01b6 add sp,8 */
extern void  far Ord28Init(void far *p, LONG a, WORD b);
                                        /* ord28:0x0f96 add sp,0xa */
extern void  far Ord28Rel(void far *p, LONG n);
                                        /* ord28:0x100c add sp,6 */
extern void  far Ord34Tail(void far *p);        /* ord34:0x1c0f -> dx:ax */
extern void  far Concat34(void far *buf, LONG src);
extern void  far Cmp34(void far *buf, WORD mode);
extern void  far Xfer34(void far *buf, LONG src);
extern WORD  far StrCtor(void far *dst, void far *out, void far *cell,
                         LONG n);       /* ord1:0x2c65 */
extern void  far ErrFill54b(void far *err, LONG a, LONG b, LONG c,
                            WORD d, LONG e, LONG f);
extern void  far Throw55(void far *err, LONG id);
extern WORD  far Ord12Get(void far *cell);      /* ord12:0x0641 */
extern void  far Ord5Set(void far *a, void far *b);
                                        /* ord5:0x095b add sp,8 */
extern void far * far Ord48Level(void far *p, WORD n);
                                        /* ord48:0x1b53 */
extern void far * far Ord48Rel23(void far *p);  /* ord48:0x105f */
extern void  far Ord47Fill(void far *buf, WORD cell, WORD n);
                                        /* ord1:0x47c9 (cx = n) */
extern void far * far Ord48Ctor31(void far *p, void far *rec);
                                        /* ord48:0x156c (self) */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_2106  (*(LONG near *)0x2106)     /* THE BUILD-TAG CELL */

void far Ord48Dtor28(void far *p, WORD flags)
{
    WORD si = flags;
    gInstCount -= 1L;                       /* 0x1389 66-form dec */
    if (p == (void far *)0L)                /* 0x138f */
        return;                             /* 0x1394 0f 84 je 0x142d */
    /* 0x1398-0x13b3: vt reset + vt2 set */
    Ord41Init((char far *)p + 0x67);        /* 0x13c6 es:[bx]+4 call */
    Ord41Cmp2((char far *)p + 0x67, 2);     /* 0x13da add sp,6 */
    Cmp18((char far *)p + 0x57, 2);         /* 0x13ee add sp,6 */
    Cmp34((char far *)p + 0x47, 2);         /* 0x1402 add sp,6 */
    Ord28Rel(p, 0L);                        /* 0x1412 add sp,6 */
    if (si & 1)
        Delete1(p);                         /* 0x1426 add sp,4 */
}

void far * far Ord48Ctor31(void far *p, void far *rec)
{
    WORD si, di;
    BYTE f;
    char buf[0x100];                        /* [bp-0x186] */

    TrioReg55();                            /* 0x1587 ord55:0x0000 */
    if (p == (void far *)0L) {              /* 0x158b 66-form cmp */
        p = New(0x77);                      /* 0x1595 add sp,2 */
        if (p == (void far *)0L)            /* 0x15a2 */
            return (void far *)0L;          /* 0x15a4 0f 84 je 0x1a12 */
    }
    Ord28Init(p, 2L, 8);                    /* 0x15b8 add sp,0xa */
    /* 0x15bf-0x15da: vt 0x1bc0/0x1bc8 + vt2 0x1c28 */
    Concat34((char far *)p + 0x47, 0L);     /* 0x15ea add sp,8 */
    Init18((char far *)p + 0x57);           /* 0x15fc add sp,4 */
    Ord41Init((char far *)p + 0x67);        /* 0x160e add sp,4 */
    Ord47Fill(buf, 0x2cfa, 0x100);          /* 0x1623 (cx = 0x100) */
    /* 0x1627-0x165c: StrCtor(p+0x44, &out1, DGROUP 0x2dfb, [rec+8]) */
    if (si != 4) {                          /* 0x1661 */
        ErrFill54b((void far *)0, 0L, 0L, 0L, 5, -1L, 0L);
        Throw55((void far *)0, (LONG)(WORD)0x19d1);
    }
    /* 0x1698-0x16ac: [p+0x46] = (out1 word == 1) */
    /* 0x16b0-0x170f: state 6; Concat34; Xfer34(p+0x47, b1); Cmp34;
     * Ord34Tail(p+0x47) -> r2 */
    /* 0x1712-0x173c: [bp-0x60] += [p+0x4b]+0xa; StrCtor(&out2,
     * DGROUP 0x2e0e, recptr); if si != 1: THROW */
    /* 0x1770-0x17dc: Xfer34(p+0x47, r2); if r2: ehRelease + vt[0]
     * call 3 (states 0x16/0xe) */
    /* 0x17de: recptr += 3; state 0x1e; Ord41Init(&b2); Init18(&b3) */
    for (di = 0; di < f; di++) {            /* 0x19bf 0f 8c jl */
        /* New(4); StrCtor(&cell, DGROUP 0x2e14); skip-spaces x3;
         * StrCtor(nd+2, 0x2e19); StrCtor(nd, 0x2e1e);
         * Ord5Set(Ord12Get(&cell), &b3); Ord5Set(nd, &b2) */
    }
    Ord18Add((char far *)p + 0x57, (void far *)0L); /* 0x19d6 add sp,8 */
    Ord41Set((char far *)p + 0x67, (void far *)0L); /* 0x19ed add sp,8 */
    Cmp18((void far *)0L, 2);               /* 0x19fc add sp,6 */
    Ord41Cmp2((char far *)p + 0x67, 2);     /* 0x1a0b add sp,6 */
    gInstCount += 1L;                       /* 0x1a12 66-form inc */
    return p;
}

WORD far Ord48Level28(void far *p, WORD n)
{
    void far *r = Ord48Level(p, 0);         /* 0x1a49 add sp,4 */
    void far *r2 = Ord48Rel23(r);           /* 0x1a52 add sp,4 */
    return *(WORD far *)((char far *)r2 + 0x28);    /* 0x1a62 */
}

WORD far Ord48TagGate35(void far *p)
{
    WORD dx;
    if (DG_2106 == 0x2cL) {                 /* 0x1b64 cmp 0x2c */
        WORD n = *(WORD far *)((char far *)p + 0x44);
        if (n >= 0x1e && n <= 0x22)         /* 0x1b6f/0x1b79 */
            dx = n + 0xd;                   /* 0x1b87 add ax,0xd */
        else
            dx = 0;                         /* 0x1b8e xor dx,dx */
    } else {
        dx = *(WORD far *)((char far *)p + 0x44) + 0x20;
                                            /* 0x1b99 add ax,0x20 */
    }
    return dx;                              /* 0x1b9e mov ax,dx */
}
