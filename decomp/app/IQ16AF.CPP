/*
 * IQ16AF.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x16af - the comparator
 * forwarder trio (fns 53-55; the 45-B near-call forwarder law)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn53 [0x16af,0x16dc) 45 B - LtFwd(this, w): push es:[w+8]/[w+0xa]
 *   pair + this; push cs; call SELF:0x15bf (fn50) 0x16c0..0x016d5
 *   (add sp,8). NON-EH.
 * fn54 [0x16dc,0x1709) 45 B - LeFwd: call SELF:0x160f (fn51)
 *   0x16ed..0x01702. NON-EH.
 * fn55 [0x1709,0x1736) 45 B - GtFwd: call SELF:0x165f (fn52)
 *   0x171a..0x0172f. NON-EH.
 * (The shared-tail/forwarder class - fn46's SeekFwd/fn49's MatchFwd
 * siblings.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far MatchLt(void far *thisp, void far *w);
                             /* SELF:0x15bf (fn50, near-called) */
extern WORD far MatchLe(void far *thisp, void far *w);
                             /* SELF:0x160f (fn51, near-called) */
extern WORD far MatchGt(void far *thisp, void far *w);
                             /* SELF:0x165f (fn52, near-called) */

WORD far LtFwd(void far *thisp, void far *w)
{
    return MatchLt(thisp, w);           /* 0x16c0 near call */
}

WORD far LeFwd(void far *thisp, void far *w)
{
    return MatchLe(thisp, w);           /* 0x16ed near call */
}

WORD far GtFwd(void far *thisp, void far *w)
{
    return MatchGt(thisp, w);           /* 0x171a near call */
}
