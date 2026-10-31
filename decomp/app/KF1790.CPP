/*
 * KF1790.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1790 - the char
 * replace-all (fn43, 375 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn43 [0x1790,0x1907) 375 B - ReplaceAll(this, c, src LONG) -> WORD
 *   count: CHK(8); n = src->+4 [bp-6] 0x17a3..0x017b0; si = 0;
 *   THREE LITERAL ARMS (the RP0667 no-factoring law):
 *   (n == 0, jne 0x181d): loop j = FindChar(SELF fn38 near via push
 *   cs)(this, c, j) 0x17f2..0x01818 (the 66-pack return); -1 -> done;
 *   CopyMove(seg1:0xf26)(this->+8 + j, this->+8 + j + 1) 0x17c2..
 *   0x17e6 (add sp,8 - the char delete); this->+4-- 0x17e9; si++.
 *   (n == 1, jne 0x1845): FillRepeat(SELF fn33 near)(this, c,
 *   src->+8[0]) 0x1824..0x0183d (add sp,8); si = ax.
 *   (else): loop j = FindChar(..)(this, c, j) 0x18d3..0x018f9; -1 ->
 *   done; Grow34(SELF fn34 near)(this, +4 + n) 0x1850..0x01868; the
 *   MoveRight(seg1:0xfb0)(this->+8 + j + 1, this->+8 + j + n, n-1)
 *   0x186b..0x01899 (add sp,0xa); CopyMove(this->+8 + j, src->+8)
 *   0x189c..0x018bb; +4 += n 0x18be; si++; j += n 0x18cb.
 *   return si. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */
extern void       far MoveRight1(void far *dst, void far *src, WORD n);
                             /* seg1:0x0fb0 (add sp,0xa) */
extern LONG far FindChar(void far *p, BYTE c, LONG i);
                             /* SELF:0x15e2 (fn38, near-called) */
extern void far Grow34(void far *p, LONG n);
                             /* SELF:0x13e5 (fn34, near-called) */
extern void far FillRepeat(void far *p, BYTE c, BYTE r);
                             /* SELF:0x1378 (fn33, near-called) */

WORD far ReplaceAll(void far *p, BYTE c, LONG srcp)
{
    void far *s = *(void far * far *)&srcp;
    LONG n;                             /* [bp-6] */
    LONG j;                             /* [bp-0xa] */
    register WORD si = 0;

    n = *(LONG far *)((char far *)s + 4);         /* 0x17a6 */
    if (n == 0) {                       /* 0x17b1 */
        j = 0;                          /* 0x17b8 */
        while ((j = FindChar(p, c, j)) != -1L) {  /* 0x017f2 */
            Move1((char far *)
                *(void far * far *)((char far *)p + 8) + (WORD)j,
                (char far *)
                *(void far * far *)((char far *)p + 8) + (WORD)j + 1);
                                        /* 0x017d6 */
            *(LONG far *)((char far *)p + 4) -= 1;    /* 0x17e9 */
            si++;
        }
    } else if (n == 1) {                /* 0x01822 */
        FillRepeat(p, c,
            *(BYTE far *)
              *(void far * far *)((char far *)s + 8)); /* 0x1833 */
        si = 1;                         /* 0x1840 */
    } else {
        j = 0;                          /* 0x1845 */
        while ((j = FindChar(p, c, j)) != -1L) {  /* 0x18d3 */
            Grow34(p, *(LONG far *)((char far *)p + 4) + n);
                                        /* 0x01864 */
            MoveRight1((char far *)
                *(void far * far *)((char far *)p + 8) + (WORD)j + 1,
                (char far *)
                *(void far * far *)((char far *)p + 8) + (WORD)j,
                (WORD)(n - 1));         /* 0x0188f */
            Move1((char far *)
                *(void far * far *)((char far *)p + 8) + (WORD)j,
                *(void far * far *)((char far *)s + 8));
                                        /* 0x018b0 */
            *(LONG far *)((char far *)p + 4) += n;    /* 0x18be */
            si++;                       /* 0x18ca */
            j += n;                     /* 0x18cf */
        }
    }
    return si;                          /* 0x18fd */
}
