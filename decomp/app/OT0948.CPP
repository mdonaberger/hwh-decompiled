/*
 * OT0948.CPP - MAIN16.DLL gid 0x1168 ord 46 @ 0x0948 - the SECOND
 * trio (fns 11-12 pair + 13) - EH cell DGROUP 0x2c88 (trio 2 TU)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord46.bin
 * (3371 B, NE file off 0x71400, MD5 per census6, 213 fixups), base
 * 0x11680000.
 *
 * BYTE-IDENTITY: fns 11-13 are the Z-trio twin AGAIN (the ord45/46
 * two-trio law - ord45's second trio at 0x0aac, ord46's at 0x0948):
 * [0x0948,0x09de) head TWIN = the trio family head (150 B; EH cell
 * DGROUP 0x2c88, reg args ax = ord46:0x0900, bx = ord46:0x092a),
 * [0x0a1a,0x0a9d) + [0x0ad9,0x0b5c) bodies TWIN of the 0x011a/
 * 0x01d9 forms with cell 0x2c88 and bx args 0x0a04 / 0x0ac3.
 * Trio states 6/0xe/0x16; the ord34 trio calls (0x0fa8/0x1486/
 * 0x0e42/0x0f3c) are trio-verbatim; the inner `push cs; call` farm
 * targets 0x0948 (the trio-2 head, not trio-1's 0x0048).
 * RUN [0x09de,0x0a1a) / [0x0a9d,0x0ad9) BLK60 x2 341d1577.
 *
 * Render = the PROVEN GA0048/ZX0048 trio render with THIS cell and
 * register args (the roll-6 by-reference law); bodies kept explicit
 * here because the trio-2 head is a walk start of its own TU.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);      /* ord1:0x4106 */
extern void  far TrioReg55(void);       /* ord55:0x0000 */
extern void  far Assign34(void far *buf, LONG src);
                                        /* ord34:0x0fa8 add sp,8 */
extern void  far Concat34(void far *buf, LONG src);
                                        /* ord34:0x0e42 add sp,8 */
extern void  far Cmp34(void far *buf, WORD mode);
                                        /* ord34:0x0f3c add sp,6 */
extern void  far Assign34b(void far *buf, LONG src);
                                        /* ord34:0x1486 add sp,8 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */

void far Ord46Trio2Head(void far *a, WORD m, void far *b)
{
    char t[0x12];                           /* [bp-0x12] */

    Chkstk1(0x2e);                          /* 0x0955 */
    TrioReg55();                            /* 0x0961 ord55:0x0000 */
    Assign34(t, 0L);                        /* 0x0976 add sp,8 */
    Assign34b(t, 0L);                       /* 0x098e add sp,8 */
    Assign34(b, 0L);                        /* 0x099e add sp,8 */
    Cmp34(t, 2);                            /* 0x09ba add sp,6 */
    /* 0x09c6-0x09dd: += 4 tail; ss:[0x14] restore; retf */
}

void far Ord46Trio2Body1(void far *a, void far *b, LONG c, LONG d)
{
    char t[0x12];                           /* [bp-0x12] */

    Chkstk1(0x2e);                          /* 0x0a27 */
    TrioReg55();                            /* 0x0a33 ord55:0x0000 */
    Concat34(t, c);                         /* 0x0a4e add sp,8 */
    Assign34(b, (LONG)a);                   /* 0x0a4e-0x0a5d shape
                             * (push dx/ax pair + call 0x0948) */
    Cmp34(t, 2);                            /* 0x0a79 add sp,6 */
    /* 0x0a80-0x0a9c: += 4 tail; ss:[0x14]; retf */
}

void far Ord46Trio2Body2(void far *a, LONG b, LONG c, LONG d)
{
    char t[0x12];                           /* [bp-0x12] */

    Chkstk1(0x2e);                          /* 0x0ae6 */
    TrioReg55();                            /* 0x0af2 ord55:0x0000 */
    Concat34(t, b);                         /* 0x0b07 add sp,8 */
    Assign34((void far *)c, (LONG)a);       /* 0x0b1d call 0x0948 */
    Cmp34(t, 2);                            /* 0x0b38 add sp,6 */
    /* 0x0b3f-0x0b5b: += 4 tail; ss:[0x14]; retf */
}
