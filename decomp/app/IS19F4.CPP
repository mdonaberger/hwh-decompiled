/*
 * IS19F4.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x19f4 - the field
 * copier + the far forwarder (fns 62-63)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn62 [0x19f4,0x1a3f) 75 B - RangeCopy(dst, src) -> dst: the THREE
 *   dword copy sweep (+8, +0xc, +0x10) 0x1a05..0x01a34; return dst
 *   dx:ax 0x1a35. NON-EH.
 * fn63 [0x1a3f,0x1a6d) 46 B - OrAheadFwd(this, w): the FAR-call
 *   forwarder (push es:[w+8]/[w+0xa] pair + this; lcall
 *   SELF:0x1a6d fn64) 0x1a50..0x01a66 (add sp,8) - the FAR
 *   forwarder variant of the 45-B near law. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far OrAhead(void far *thisp, void far *w);
                             /* SELF:0x1a6d (fn64, far-called) */

void far * far RangeCopy(void far *dst, void far *src)
{
    *(LONG far *)((char far *)dst + 0x08) =
        *(LONG far *)((char far *)src + 0x08);    /* 0x1a05 */
    *(LONG far *)((char far *)dst + 0x0c) =
        *(LONG far *)((char far *)src + 0x0c);    /* 0x1a15 */
    *(LONG far *)((char far *)dst + 0x10) =
        *(LONG far *)((char far *)src + 0x10);    /* 0x1a25 */
    return dst;                         /* 0x1a35 */
}

void far OrAheadFwd(void far *thisp, void far *w)
{
    OrAhead(thisp, w);                  /* 0x1a50 far call */
}
