/*
 * KG1907.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1907 - the text
 * splice (fn44, 253 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn44 [0x1907,0x1a04) 253 B - Splice(this, at LONG, src LONG):
 *   CHK(0xe); n = src->+4 [bp-6] 0x191a..0x01925; m = this->+4
 *   [bp-0xa] 0x1926..0x01931; n == 0 (0f 86 c1 00 jbe 0x19fc) ->
 *   return; Grow34(SELF fn34 near)(this, +4 + n) 0x193b..0x01953;
 *   k = m [bp-0xe]; hit [bp-0xf] = 0; the SHIFT loop: while k >= at
 *   (jb 0x19a4) && !hit (je): buf[+8 + k + n] = buf[+8 + k]
 *   (the es-save byte move 0x1964..0x01982); k == 0 -> hit = 1
 *   0x1985..0x0198f; k-- 0x1990; the COPY loop: k = 0; while k < n
 *   (jb 0x19d3): buf[+8 + k + at] = src->+8[k] 0x19ae..0x019cc;
 *   k++; +4 = Len(seg1:0xf52)(buf) 0x19dd..0x019f7 (movzx). NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */
extern void far Grow34(void far *p, LONG n);
                             /* SELF:0x13e5 (fn34, near-called) */

void far Splice(void far *p, LONG at, LONG srcp)
{
    void far *s = *(void far * far *)&srcp;
    void far *buf;                      /* this->+8 */
    LONG n;                             /* [bp-6] */
    LONG m;                             /* [bp-0xa] */
    LONG k;                             /* [bp-0xe] */
    BYTE hit;                           /* [bp-0xf] */

    n = *(LONG far *)((char far *)s + 4);         /* 0x191d */
    m = *(LONG far *)((char far *)p + 4);         /* 0x01929 */
    if (n == 0)                         /* 0x01932 jbe */
        return;
    Grow34(p, m + n);                   /* 0x0194f near */
    buf = *(void far * far *)((char far *)p + 8);
    k = m;                              /* 0x01956 */
    hit = 0;                            /* 0x0195e */
    while (k >= at && !hit) {           /* 0x1994/0x199e */
        *(BYTE far *)((char far *)buf + (WORD)(k + n)) =
            *(BYTE far *)((char far *)buf + (WORD)k); /* 0x01977 */
        if (k == 0)                     /* 0x1985 */
            hit = 1;                    /* 0x0198c */
        k--;                            /* 0x1990 */
    }
    k = 0;                              /* 0x19a4 */
    while (k < n) {                     /* 0x19d3 */
        *(BYTE far *)((char far *)buf + (WORD)(k + at)) =
            *(BYTE far *)
              ((char far *)*(void far * far *)((char far *)s + 8)
               + (WORD)k);              /* 0x019be */
        k++;                            /* 0x19cf */
    }
    *(LONG far *)((char far *)p + 4)
        = (LONG)(WORD)Len1(buf);        /* 0x019e8 */
}
