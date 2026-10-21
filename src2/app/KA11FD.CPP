/*
 * KA11FD.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x11fd - the char-to-
 * text builder (fn30; the walk's span [0x11fd,0x1242) is TRUNCATED
 * by the 0xCC-operand artifact of push word ptr [bp-0x34] at 0x1240
 * - the TRUE span is [0x11fd,0x1277) = 122 B, whose tail is the
 * census's run [0x1242,0x1277) 53 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn30 [0x11fd,0x1277) 122 B - CharToStr(this, c): CHK(0x34); EH ON
 *   (the ax=seg34/bx=0x11ef pair + lcall seg55:0 0x120f..0x1219; NO
 *   ladder arms); [bp-0x32] = c; [bp-0x31] = 0 0x121a..0x01223; c =
 *   TextListInit(SELF fn25 near via push cs) ([bp-0x32], [bp-0x12])
 *   0x1224..0x01237 (add sp,8) -> [bp-0x36]; [tail:] EntryQuery
 *   (SELF fn35) family + Release(SELF fn26, 2) + the [0x14] store.
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TextListInit(void far *buf, void far *src);
                             /* SELF:0x0e42 (fn25, near-called) */

void far * far CharToStr(void far *thisp, BYTE c)
{
    BYTE buf2[2];                       /* [bp-0x32] */
    void far *m1;                       /* [bp-0x12] */
    void far *t;                        /* [bp-0x36] */

    buf2[0] = c;                        /* 0x121a */
    buf2[1] = 0;                        /* 0x1220 */
    t = TextListInit(&m1, buf2);        /* 0x1233 near */
    return t;                           /* tail 0x1258 */
}
