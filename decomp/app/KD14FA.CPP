/*
 * KD14FA.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x14fa - the text-of
 * builder + the dup + the char find (fns 36-38)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn36 [0x14fa,0x1595) 155 B - TextOf(this LONG, src LONG): null ->
 *   FarAlloc(0x10) seg1:0x402a 0x1512..0x01519 (je 0x1585); Init
 *   (seg51:0x0) 0x1526..0x01531; vt pair {0x1de3, sel} 0x1534..
 *   0x01541; +4 = src->+0x10 - src->+0xc (the 66 sub form - the
 *   clip-range length) 0x1542..0x01559; +0xc = +4 + 1 0x055a..
 *   0x0156b; h = TextDupN(seg33:0x1c24 = SELF-33 fn69)
 *   0x056c..0x01577 -> +8; gInstCount inc 0x1585. NON-EH.
 * fn37 [0x1595,0x15e2) 77 B - TextDup2(this) -> dx:ax: CHK(4);
 *   h = HAlloc(seg1:0x4080)(this->+0xc) 0x15a7..0x015b3 -> [bp-6];
 *   Copy(seg1:0xf26)(h, this->+8) 0x15bc..0x015d2 (add sp,8);
 *   return h. NON-EH.
 * fn38 [0x15e2,0x161d) 59 B - FindChar(this, c, i LONG) -> LONG:
 *   CHK(4); cl = c; j = i [bp-6]; loop: es:[this->+8 + j] == cl ->
 *   return j (dx:ax = [bp-4]/[bp-6] pair shunt 0x1610); jne 0x161d
 *   -> return. NON-EH. (fn43/fn44's push-cs target.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */
extern void far * far TextDupN(void far *thisp);
                             /* seg33:0x1c24 (ord33 fn69) */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void       far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */

#define gInstCount (*(LONG near *)0x10)
#define TXT_VT     ((void far *)0x1de3L)  /* = seg34:0x1de3 (SELF) */

void far * far TextOf(LONG thisp, LONG src)
{
    void far *p = *(void far * far *)&thisp;
    void far *s = *(void far * far *)&src;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x1512 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x1526 */
    *(void far * far *)p = TXT_VT;      /* 0x1534 vt pair */
    *(LONG far *)((char far *)p + 4) =
        *(LONG far *)((char far *)s + 0x10)
        - *(LONG far *)((char far *)s + 0xc);     /* 0x1542 */
    *(LONG far *)((char far *)p + 0xc) =
        *(LONG far *)((char far *)p + 4) + 1;     /* 0x155a */
    *(void far * far *)((char far *)p + 8) = TextDupN(s);
                                        /* 0x156e */
    gInstCount += 1;                    /* 0x1585 */
    return p;
}

void far * far TextDup2(void far *thisp)
{
    void far *h;                        /* [bp-6] */

    h = HAlloc1((WORD)*(LONG far *)((char far *)thisp + 0xc));
                                        /* 0x15aa */
    Move1(h, *(void far * far *)((char far *)thisp + 8));
                                        /* 0x15c9 */
    return h;
}

LONG far FindChar(void far *thisp, BYTE c, LONG i)
{
    register BYTE cl = c;
    LONG j;                             /* [bp-6] */

    j = i;                              /* 0x15f7 */
    for (;;) {
        if (*(BYTE far *)
            ((char far *)*(void far * far *)((char far *)thisp + 8)
             + (WORD)j) == cl)          /* 0x160b */
            return j;
        return -1L;                     /* the jne 0x161d arm */
    }
}
