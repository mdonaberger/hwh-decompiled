/*
 * PM0280.CPP - MAIN16.DLL gid 0x1180 ord 49 @ 0x0280 - the world-info
 * class + the two cell-pair families + the 465-B builder + the 1311-B
 * loader (fns 3-16, decomp defs at 0x0786/0x0f9c) - EH cells DGROUP
 * 0x2e24 (trio 1) + 0x2e48 (trio 2)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord49.bin
 * (6810 B, NE file off 0x78400, MD5 per census6, 344 fixups), base
 * 0x11800000.
 *
 * BYTE-IDENTITY: fns 0-2 trio twin (cell DGROUP 0x2e24, args ax =
 * ord49:0x0000, bx = 0x002a/0x0104/0x01c3) - by reference. fn11 [0x0572]
 * trio head TWIN (cell 0x2e48, args ax = ord49:0x052a, bx = 0x0554);
 * fn12 [0x0644] + fn13 [0x0703] trio bodies TWIN (bx = 0x062e / 0x06ed).
 * fn4 [0x041c,0x0446) 42 B - CHK (ax=0x12 chkstk). fn5 [0x0446,0x047b)
 * 53 B - forwarder (TrioReg cell 0x2e24 args 0x041c). fn6 [0x047b,
 * 0x04e6) 107 B - the 0x69-0x6c slot setter farm (DGROUP cells
 * 0x2e3e..0x2e43, 0xc8-limit). fn7 [0x04e6,0x052a) 68 B - the 0x65-0x68
 * slot setter farm (cells 0x2e43..).
 *
 * fn3 [0x0280,0x03cf) 335 B - ctor(this, n) (EH cell 0x2e24, frame
 *   0x18): p = New(0x14) 0x0293 (ord1:0x402a); Ord2Pair 0x02b5
 *   (ord2:0x03c3); vt set ([p] = 0x1034 id via DGROUP cells 0x2e24/
 *   0x2e25/0x2e31 refs); Ord2Relay x2 (0x02d1/0x02e1 ord2:0x0d71);
 *   Ord2Tail 0x02f5 (ord2:0x0ef8); [p+0x26/0x28/0x2a/0x2c/0x2e] clears.
 * fn8 [0x0786,0x0957) 465 B (decomp FUN_1180_0786) - builder(this, n)
 *   (EH cell 0x2e48): p = New(0x32) 0x07a2; Ord7Add(p) 0x07ba (ord7:
 *   0x0ca8); vt 0x1034 (run [0x1034,0x1094) 96 B d6395b0e =ord33@0x0c48
 *   - THE 0x1034-CLASS VTABLE); [p+0x1e..0x40] dword clears; Concat34
 *   x4 (0x07e0-0x0850 ord34:0x0e42 on p+0x14/0x1a/0x20/0x26); the
 *   0x3c/0x3e/0x40 pairs (cells 0x103c reads).
 * fn9 [0x0957,0x0a4d) 246 B - dtor(this, flags): dec gInstCount; vt
 *   reset (0x0982-0x098c); Delete1 x3 on the [p+0x1e..] dwords (0x09a0-
 *   0x09bc ord1:0x3f8a); Cmp34 x4 (ord34:0x0f3c p+0x14/0x1a/0x20/0x26);
 *   Ord7Rel(p, 0L) 0x09ee (ord7:0x0d36); if flags&1: Delete1(p)
 *   0x0a3e.
 * fn10 [0x0a4d,0x0f6c) 1311 B - THE LOADER (this, rec): Ord7Load
 *   0x0a71 (ord7:0x0dcf); Ord7Pair 0x0a8b (ord7:0x0f37); Xfer34
 *   0x0a9f (ord34:0x10a6); the 0x10/0x12/0x14/0x16/0x18/0x1c..0x40
 *   field chain via Ord7Get (ord7:0x0e5e) and Ord7Pair; 0x0f6c CHK;
 *   0x0f81 -1L getter (TWIN =ord27@0x1221 family).
 * fn14 [0x0f9c,0x0fc8) 44 B (decomp FUN_1180_0f9c) - rel(this): push 0;
 *   push 0xc; push [0x4f46]/[0x4f44]; Ord24Ins 0x0fb0 (ord24:0x07a5
 *   add sp,0xa). NON-EH.
 * fn15 [0x0fc8,0x0ffc) 52 B - find(this, n): Ord24Find 0x0fdd (ord24:
 *   0x0727) -> [bp-4] -> ax. NON-EH.
 * fn16 [0x0ffc,0x101c) 32 B - the 0x1e/0x20 dword getter pair.
 * fn17 [0x101c,0x1034) 24 B - CHK.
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
extern void  far Ord2Pair(void far *p, void far *a);
                                        /* ord2:0x03c3 */
extern void  far Ord2Relay(void far *p);        /* ord2:0x0d71 */
extern void  far Ord2Tail(void far *p); /* ord2:0x0ef8 */
extern void  far Ord7Add(void far *p);
extern void  far Ord7Rel(void far *p, LONG n);
extern void  far Ord7Load(void far *p, LONG rec, WORD n, BYTE f);
extern WORD  far Ord7Get(void far *p);
extern LONG  far Ord7Pair(void far *p);
extern void  far Ord24Ins(WORD a, WORD b, void far *item);
extern WORD  far Ord24Find(WORD a, WORD b);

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

void far * far Ord49Build8(void far *p, void far *n)
{
    TrioReg55();                            /* 0x07a0 cell 0x2e48 */
    p = New(0x32);                          /* 0x07a2 */
    Ord7Add(p);                             /* 0x07ba */
    /* 0x07c2-0x0850: vt 0x1034 + the dword clears + Concat34 x4 */
    return p;
}

void far Ord49Dtor9(void far *p, WORD flags)
{
    WORD si = flags;
    /* 0x095f dec gInstCount; vt reset 0x0982; Delete1 x3; Cmp34 x4;
     * Ord7Rel(p, 0L) 0x09ee; if flags&1: Delete1(p) 0x0a3e */
    (void)si;
}

void far Ord49Load10(void far *p, void far *rec)
{
    /* 0x0a71 Ord7Load; the 0x10..0x40 field chain via Ord7Get/Ord7Pair
     * + Xfer34 - the 1311-B record decoder (see header) */
}

void far Ord49Rel14(void far *p)
{
    Ord24Ins(0xc, 0, p);                    /* 0x0fb0 add sp,0xa */
}

WORD far Ord49Find15(void far *p)
{
    return Ord24Find(0xc, *(WORD far *)&p); /* 0x0fdd add sp,0xa */
}
