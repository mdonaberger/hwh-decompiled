/*
 * IO1515.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x1515 - the match
 * forwarder + the ordered-match query (fns 47-49)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn47 [0x1515,0x1542) 45 B - SeekFwd(this, w): the near-call
 *   FORWARDER (push es:[w+8]/[w+0xa] pair + this; push cs; call
 *   SELF:0x1469 fn46) 0x1526..0x0153b (add sp,8) - the
 *   shared-tail/forwarder class. NON-EH.
 * fn48 [0x1542,0x1592) 80 B - MatchEq(this, w, t) -> WORD: CHK(0);
 *   push this->+4 (word); push w; push t; build the far ptr
 *   (es:bx saved; ax = lst->+8; ax += this->+0xc; the far pair =
 *   lst->+0xa : ax) 0x1553..0x0157a; lcall seg1:0xf76 (the 5-word
 *   block cmp, add sp,0xa) 0x157b..0x01580; ax != 0 -> 1 else 0
 *   (je 0x158c). NON-EH.
 * fn49 [0x1592,0x15bf) 45 B - MatchFwd(this, w): forwarder to fn48
 *   (push cs; call 0x1542) 0x15a3..0x15b8 (add sp,8). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#endif

extern void far ScrollSeek(void far *thisp, void far *pos);
                             /* SELF:0x1469 (fn46, near-called) */
extern WORD far MatchEq(void far *thisp, void far *w, void far *t);
                             /* SELF:0x1542 (fn48, near-called) */
extern WORD far CmpBlock1(void far *d, void far *a, void far *b,
                          WORD n);
                             /* seg1:0x0f76 (add sp,0xa) */

void far SeekFwd(void far *thisp, void far *w)
{
    ScrollSeek(thisp, w);               /* 0x1526 near call */
}

WORD far MatchEq(void far *thisp, void far *w, void far *t)
{
    void far *lst;                      /* this->+8 */

    lst = *(void far * far *)((char far *)thisp + 8);
    return (WORD)(CmpBlock1(
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        w, t,
        *(WORD far *)((char far *)thisp + 4)) != 0);  /* 0x157b */
}

void far MatchFwd(void far *thisp, void far *w)
{
    MatchEq(thisp, w, (void far *)0);   /* 0x15a3 near call (the
                                           third arg passes through
                                           in the forwarder) */
}
