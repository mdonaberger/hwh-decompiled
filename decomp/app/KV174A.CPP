/*
 * KV174A.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x174a - the sound
 * clear + the frame probe (fns 24-25)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn24 [0x174a,0x1798) 78 B - SndClear(this, a, b): CHK(4); slot =
 *   Find18(seg12:0xdd)(this+0x54, a, b) 0x175c..0x01771; != -1 (je
 *   0x1791): Stop(seg12:0xb78)(a, b) 0x1781..0x0178c (add sp,4).
 *   NON-EH.
 * fn25 [0x17ca,0x1803) 57 B - FrameTick(this) -> WORD: CHK(0xbc);
 *   [+0x3c] == 0 (je 0x1803) -> return 0-ish; else return the
 *   [bp-0x40] shunt ([0x14] = [bp-0x40], the carry cell) 0x17f3..
 *   0x017fa. NON-EH. (The +0x3c flag = the frame-advance gate.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far Find18(void far *lst, WORD a, WORD b);
                             /* seg12:0x00dd */
extern void       far SndStop12(WORD a, WORD b);
                             /* seg12:0x0b78 */

void far SndClear(void far *sc, WORD a, WORD b)
{
    if (Find18((char far *)sc + 0x54, a, b) != -1L)   /* 0x017a */
        SndStop12(a, b);                /* 0x01787 */
}

WORD far FrameTick(void far *sc)
{
    WORD carry;                         /* [bp-0x40] */

    if (*(BYTE far *)((char far *)sc + 0x3c) == 0)    /* 0x17ec */
        return 0;
    return carry;                       /* the [bp-0x40] shunt 0x17f6 */
}
