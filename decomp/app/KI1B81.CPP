/*
 * KI1B81.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1b81 - the char
 * appender (fn46, 106 B; fn45/fn47's target)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn46 [0x1b81,0x1beb) 106 B - AppendChar(this, c): CHK(0); Grow34
 *   (SELF fn34 near via push cs)(this, +4 + 1) 0x1b92..0x01ba8 (add
 *   sp,8); buf = this->+8 (the es-save les) 0x1bae..0x01bc2;
 *   buf[+4] = c 0x1bb6..0x01bc2; +4 += 1 0x1bc3..0x01bca; buf[+4] =
 *   0 (the new NUL) 0x1bce..0x01bdf; return this. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far Grow34(void far *p, LONG n);
                             /* SELF:0x13e5 (fn34, near-called) */

void far * far AppendChar(void far *thisp, BYTE c)
{
    void far *buf;                      /* this->+8 */

    Grow34(thisp,
        *(LONG far *)((char far *)thisp + 4) + 1);    /* 0x019a4 */
    buf = *(void far * far *)((char far *)thisp + 8);
    *(BYTE far *)((char far *)buf
        + *(WORD far *)((char far *)thisp + 4)) = c;  /* 0x1bc0 */
    *(LONG far *)((char far *)thisp + 4) += 1;        /* 0x1bc6 */
    *(BYTE far *)((char far *)buf
        + *(WORD far *)((char far *)thisp + 4)) = 0;  /* 0x1bdd */
    return thisp;
}
