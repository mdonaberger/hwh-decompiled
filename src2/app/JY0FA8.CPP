/*
 * JY0FA8.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0fa8 - EntryInit10
 * (fn27, 178 B - THE cell every Z-trio placement calls as
 * seg34:0x0fa8)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn27 [0x0fa8,0x105a) 178 B - EntryInit10(this LONG, src LONG):
 *   null -> FarAlloc(0x10) seg1:0x402a 0x0fc0..0x0fc7 (je 0x104a);
 *   Init(seg51:0x0) 0x0fd4..0x0fdf; vt pair {0x1de3, sel}
 *   0x0fe2..0x0fef; n = src->+4 0x0ff0..0x0ffa -> this->+4; +0xc =
 *   n+1 0x1000..0x0a11; h = HAlloc(seg1:0x4080)(+0xc) 0x015..0x021
 *   -> +8; Copy(seg1:0xf26)(h, src->+8 pair) 0x102c..0x1047 (add
 *   sp,8); gInstCount inc 0x104a. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void far Move1(void far *dst, void far *src);
                             /* seg1:0x0f26 */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */

#define gInstCount (*(LONG near *)0x10)
#define TXT_VT     ((void far *)0x1de3L)  /* = seg34:0x1de3 (SELF) */

void far * far EntryInit10(LONG thisp, LONG src)
{
    void far *p = *(void far * far *)&thisp;
    void far *s = *(void far * far *)&src;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x0fc0 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x0fd4 */
    *(void far * far *)p = TXT_VT;      /* 0x0fe2 vt pair */
    *(LONG far *)((char far *)p + 4) =
        *(LONG far *)((char far *)s + 4);         /* 0x0ff0 */
    *(LONG far *)((char far *)p + 0xc) =
        *(LONG far *)((char far *)p + 4) + 1;     /* 0x1003 */
    *(void far * far *)((char far *)p + 8) =
        HAlloc1((WORD)*(LONG far *)((char far *)p + 0xc));
                                        /* 0x1015 */
    Move1(*(void far * far *)((char far *)p + 8),
        *(void far * far *)((char far *)s + 8));  /* 0x103c */
    gInstCount += 1;                    /* 0x104a */
    return p;
}
