/*
 * KB12CC.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x12cc - the text
 * allocator (fn32, 172 B) + the query wrapper (fn31, 85 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn31 [0x1277,0x12cc) 85 B - TextQuery2(this, a, b): CHK(0x100);
 *   buf [bp-0x102] (the 256-B local); vcall [0x4f0c]+0x560 (&buf, a,
 *   b) 0x1289..0x0129e (add sp,8) - the APIVTBL +0x560 text slot;
 *   r = Match(seg1:0xef4)(this->+8, &buf) 0x12a1..0x012b7 (add
 *   sp,8); r != 0 -> 0 else 1 (jne 0x12c3) 0x12ba..0x012c4. NON-EH.
 *   (KA11FD's near-callee... no - fn45/fn31's shared cell.)
 * fn32 [0x12cc,0x1378) 172 B - TextAlloc2(this LONG, n LONG):
 *   null -> FarAlloc(0x10) seg1:0x402a 0x12e4..0x012eb (je 0x1368);
 *   Init(seg51:0x0) 0x12f8..0x01303; vt pair {0x1de3, sel}
 *   0x1306..0x01313; +4 = 0; n > 0 (jle 0x1337): +0xc = n+1 else
 *   +0xc = 1 0x1320..0x01342; h = HAlloc(seg1:0x4080)(+0xc)
 *   0x1343..0x0134f -> +8; *h = 0 0x135d..0x01367; gInstCount inc
 *   0x1368. NON-EH. (fn45/fn47's near-call target.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern WORD far Match1(void far *a, void far *b);
                             /* seg1:0x0ef4 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void far * far HAlloc1(WORD cb);
                             /* seg1:0x4080 */
extern void       far ClipInit51(void far *p);
                             /* seg51:0x0000 */

#define gInstCount (*(LONG near *)0x10)
#define TXT_VT     ((void far *)0x1de3L)  /* = seg34:0x1de3 (SELF) */

WORD far TextQuery2(void far *thisp, WORD a, WORD b)
{
    BYTE buf[0x100];                    /* [bp-0x102] */

    ((void far * far(*)(void far *, WORD, WORD))
        *(void far * far *)((char far *)ApiVtbl() + 0x560))(
        buf, a, b);                     /* 0x1295 */
    if (Match1(*(void far * far *)((char far *)thisp + 8), buf)
        != 0)                           /* 0x12b2 */
        return 0;
    return 1;
}

void far * far TextAlloc2(LONG thisp, LONG n)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x10);             /* 0x12e4 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    ClipInit51(p);                      /* 0x12f8 */
    *(void far * far *)p = TXT_VT;      /* 0x1306 vt pair */
    *(LONG far *)((char far *)p + 4) = 0;         /* 0x1314 */
    if (n > 0)                          /* 0x1320 jle */
        *(LONG far *)((char far *)p + 0xc) = n + 1;
    else
        *(LONG far *)((char far *)p + 0xc) = 1;   /* 0x1337 */
    *(void far * far *)((char far *)p + 8) =
        HAlloc1((WORD)*(LONG far *)((char far *)p + 0xc));
                                        /* 0x1346 */
    *(BYTE far *)
      *(void far * far *)((char far *)p + 8) = 0; /* 0x1364 */
    gInstCount += 1;                    /* 0x1368 */
    return p;
}
