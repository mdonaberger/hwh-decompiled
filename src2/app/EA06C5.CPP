/*
 * EA06C5.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x06c5 - the key
 * string builder (fn08, 89 B) + its 1010-B data run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn08 [0x06c5,0x071e) 89 B - ThingStrBuild(dst LONG, key LONG):
 *   CHK(0x82) 0x06cf; EH OFF; ax=seg bx=0x6af, lcall seg55:0
 *   0x06d7..0x06e1 (module-block entry); dword [bp-0x2c] = 0
 *   0x06e2 (the 66 c7 46 d4 00000000 8-byte zero form); strlen(key)
 *   lcall seg2:0xb88 (FUN_1008_0b88 - the resource-side string
 *   length) 0x06ea..0x06f5 (add sp,4) -> [bp-0x30]; eax =
 *   [bp-0x30] - [bp-0x2c] -> [bp-0x34] (66 sub) 0x06fe..0x0706;
 *   push ax+0xa; lcall seg1:0x4080 (FUN_1000_4080 - the second far
 *   allocator) 0x070a..0x0716 (add sp,2) -> [bp-0x36] pair (body
 *   census ends at the retf 0x071e; the fn continues into the
 *   copy loop under the NEXT census view - the span ends here).
 *
 * DATA [0x071e,0x0b10) 1010 B, 30 fixups (md5 08d7ca38): the
 * DynRefArray<Thing> type tables + the fn09 string-pool constants
 * (type-name cells 0x7710-masked at the desc headers + the fn09
 * 0x4f5x DGROUP cells' initializers). Zero code bytes.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far strlen2(const char far *s);
                             /* seg2:0x0b88 (FUN_1008_0b88) - the
                              * resource-segment string length */
extern void far * far FarAllocW(WORD cb);
                             /* seg1:0x4080 (FUN_1000_4080) - the
                              * second far allocator (returns dx:ax) */

void far * far ThingStrBuild(LONG dst, LONG key)
{
    LONG klen;                          /* [bp-0x30] */
    LONG base;                          /* [bp-0x2c] = 0 */
    LONG n;                             /* [bp-0x34] */
    void far *buf;                      /* [bp-0x36] */

    base = 0;                           /* 0x06e2 */
    klen = strlen2((char far *)key);    /* 0x06ea..0x06f5 */
    n = klen - base;                    /* 0x06fe */
    buf = FarAllocW((WORD)n + 0xa);     /* 0x070a..0x0716 */
    return buf;
}
