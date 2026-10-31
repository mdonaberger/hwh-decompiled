/*
 * KC13E5.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x13e5 - the text
 * growth pair (fns 34-35; fn35 = EntryQuery, THE cell every Z-trio
 * placement calls as seg34:0x1486)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn34 [0x13e5,0x1486) 161 B - Grow34(this, n LONG): CHK(4); n <=
 *   this->+0xc (0f 87 7a 00 ja 0x147f - in-capacity skip); +0xc = n+1
 *   0x1405..0x01412; h = HAlloc(seg1:0x4080)(+0xc) 0x1413..0x0141f
 *   -> [bp-6]; Copy(seg1:0xf26)(h, this->+8) 0x1428..0x0143e (add
 *   sp,8); Free1(seg1:0x3fa4)(this->+8) 0x1441..0x01451; this->+8 =
 *   h 0x1454..0x0145f; +4 = Len(seg1:0xf52)(h) 0x1463..0x01479
 *   (movzx). NON-EH. (fn35/fn43/fn44's push-cs target.)
 * fn35 [0x1486,0x14fa) 116 B - EntryQuery(this, src LONG) -> this:
 *   Grow34 near via push cs (this, this->+4 + src->+4) 0x1497..
 *   0x014b3 (add sp,8); Copy(seg1:0xf26)(this->+8 + this->+4,
 *   src->+8 pair) 0x14b6..0x014dd (add sp,8); this->+4 += src->+4
 *   0x14e0..0x014ef; return this. NON-EH. (decomp FUN_1108_1486.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void       far Free1(void far *p);
                             /* seg1:0x3fa4 */
extern void       far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */
extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */

void far Grow34(void far *p, LONG n)
{
    void far *h;                        /* [bp-6] */

    if (n > *(LONG far *)((char far *)p + 0xc)) {  /* 0x13ff ja */
        *(LONG far *)((char far *)p + 0xc) = n + 1;   /* 0x140b */
        h = HAlloc1((WORD)*(LONG far *)((char far *)p + 0xc));
                                        /* 0x1416 */
        Move1(h, *(void far * far *)((char far *)p + 8));
                                        /* 0x1433 */
        Free1(*(void far * far *)((char far *)p + 8)); /* 0x01448 */
        *(void far * far *)((char far *)p + 8) = h;   /* 0x1457 */
        *(LONG far *)((char far *)p + 4)
            = (LONG)(WORD)Len1(h);      /* 0x1467 */
    }
}

void far * far EntryQuery(void far *p, LONG src)
{
    void far *s = *(void far * far *)&src;

    Grow34(p, *(LONG far *)((char far *)p + 4)
        + *(LONG far *)((char far *)s + 4));      /* 0x014af near */
    Move1((char far *)
        *(void far * far *)((char far *)p + 8)
        + *(WORD far *)((char far *)p + 4),
        *(void far * far *)((char far *)s + 8));  /* 0x014d4 */
    *(LONG far *)((char far *)p + 4) +=
        *(LONG far *)((char far *)s + 4);         /* 0x14e8 */
    return p;
}
