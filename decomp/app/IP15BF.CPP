/*
 * IP15BF.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x15bf - the ordered
 * comparator trio (fns 50-52; the 80-B law, THREE literal bodies with
 * the jge/jg/jle test as the only variance)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn50 [0x15bf,0x160f) 80 B - MatchLt(this, w, t) -> WORD: the fn48
 *   shape (far-ptr build + this->+4); CmpBlock1(seg1:0xf76)
 *   0x15d0..0x015fd; ax < 0 (jge skip 0x1602) -> 1 else 0. NON-EH.
 * fn51 [0x160f,0x165f) 80 B - MatchLe: same body; ax <= 0 (jg skip
 *   0x1652) -> 1 else 0. NON-EH.
 * fn52 [0x165f,0x16af) 80 B - MatchGt: same body; ax > 0 (jle skip
 *   0x16a2) -> 1 else 0. NON-EH.
 * (The three-way comparator law: ONE block-cmp call + one signed
 * test each, rendered as THREE LITERAL COPIES - BCC 4.52 emits no
 * cross-branch factoring, the RP0667 lesson.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#endif

extern WORD far CmpBlock1(void far *d, void far *a, void far *b,
                          WORD n);
                             /* seg1:0x0f76 (add sp,0xa) */

WORD far MatchLt(void far *thisp, void far *w, void far *t)
{
    void far *lst;                      /* this->+8 */

    lst = *(void far * far *)((char far *)thisp + 8);
    if (CmpBlock1(
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        w, t,
        *(WORD far *)((char far *)thisp + 4)) < 0)    /* 0x1600 */
        return 1;
    return 0;
}

WORD far MatchLe(void far *thisp, void far *w, void far *t)
{
    void far *lst;                      /* this->+8 */

    lst = *(void far * far *)((char far *)thisp + 8);
    if (CmpBlock1(
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        w, t,
        *(WORD far *)((char far *)thisp + 4)) <= 0)   /* 0x1650 */
        return 1;
    return 0;
}

WORD far MatchGt(void far *thisp, void far *w, void far *t)
{
    void far *lst;                      /* this->+8 */

    lst = *(void far * far *)((char far *)thisp + 8);
    if (CmpBlock1(
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        w, t,
        *(WORD far *)((char far *)thisp + 4)) > 0)    /* 0x16a0 */
        return 1;
    return 0;
}
