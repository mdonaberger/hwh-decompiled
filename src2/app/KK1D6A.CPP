/*
 * KK1D6A.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1d6a - the clip
 * builder wrapper (fn48, 91 B - the segment's last function)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn48 [0x1d6a,0x1dc5) 91 B - ClipWrap(this, a, b, c LONG, d LONG):
 *   CHK(0x1e); EH ON (cell [bp-0x14], state 6; the ax=seg34/bx=
 *   0x1d5c pair + lcall seg55:0 0x1d7c..0x0186); ClipSet
 *   (seg33:0x12a8 = ord33 fn42)(this, c, d, a, b) 0x1d87..0x01da5
 *   (add sp,0x10); ladder [bp-6] += 4 0x1dae; return this. EH band.
 * RUN [0x1dc5,0x1deb) 38 B fx4 cc66b18e = the tail data block (4
 * fixups, NEW md5 - the vt-adjacent cells).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ClipSet33(void far *p, LONG r, LONG lo,
                                LONG hi);
                             /* seg33:0x12a8 (ord33 fn42) */

void far * far ClipWrap(void far *thisp, WORD a, WORD b, LONG c,
                        LONG d)
{
    LONG tally;                         /* [bp-0x14]/[bp-6] */

    ClipSet33(thisp, c, d, (LONG)(int)a);         /* 0x019a0 */
    tally += 4;                         /* 0x1dae */
    return thisp;
}
