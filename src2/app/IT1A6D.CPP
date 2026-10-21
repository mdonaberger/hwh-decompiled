/*
 * IT1A6D.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x1a6d - the ordered
 * ahead-oracle + the key test (fns 64-66; decomp-def prologues on
 * fns 64/66)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn64 [0x1a6d,0x1abd) 80 B - OrAhead(this, w) -> WORD: the fn48
 *   shape; CmpBlock1(seg1:0xf76) 0x1a7e..0x01aa6; ax >= 0 (jl skip
 *   0x1ab0) -> 1 else 0 (returns the "not before" oracle). NON-EH.
 *   (decomp FUN_1100_1a6d - the ErrAssert29 extern target of
 *   HY1AAB/HZ1AED/HR0BE7/IK0EBC/IL12A8/IM136B/IN1424/IU1B5D.)
 * fn65 [0x1abd,0x1aeb) 46 B - KeyTestFwd(this, w): the FAR-call
 *   forwarder (push pair + this; lcall SELF:0x1aeb fn66)
 *   0x1ace..0x01ae4 (add sp,8). NON-EH.
 * fn66 [0x1aeb,0x1b1e) 51 B - KeyTest(this, buf) -> BYTE: n =
 *   Len(seg1:0xf52)(buf) 0x1afc..0x01b07 (add sp,4, movzx dword);
 *   n == this->+4 -> return 0 else al=0 (the je 0x1b1e skip: equal
 *   -> al untouched; the b000 literal 0x1b18). NON-EH.
 *   (decomp FUN_1100_1aeb.)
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
extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */

WORD far OrAhead(void far *thisp, void far *w)
{
    void far *lst;                      /* this->+8 */

    lst = *(void far * far *)((char far *)thisp + 8);
    if (CmpBlock1(
        MK_FP(*(WORD far *)((char far *)lst + 0xa),
              *(WORD far *)((char far *)lst + 8)
                + *(WORD far *)((char far *)thisp + 0xc)),
        w, (void far *)0,
        *(WORD far *)((char far *)thisp + 4)) >= 0)   /* 0x1aae jl */
        return 1;
    return 0;
}

extern void far KeyTest66(void far *thisp, void far *buf);
                             /* SELF:0x1aeb (fn66) */

void far KeyTestFwd(void far *thisp, void far *w)
{
    KeyTest66(thisp, w);                /* 0x1ace far call */
}

BYTE far KeyTest(void far *thisp, void far *buf)
{
    BYTE al;    /* the equal-arm passthrough */

    if ((LONG)(WORD)Len1(buf)
        == *(LONG far *)((char far *)thisp + 4))
        return al;                      /* 0x1b16 je: al untouched */
    return 0;                           /* b000 0x1b18 */
}
