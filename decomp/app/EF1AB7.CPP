/*
 * EF1AB7.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1ab7 - the field
 * copy trio (fns 22-24)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn22 [0x1ab7,0x1b0e)  87 B - FieldCopy(dst, src LONG) (decomp
 *   FUN_10c8_1ab7, the segment's only def): CHK(0x1e) 0x01ac1; EH
 *   ON (cell [bp-0x14], ladder 6); EntryQuery(src+0x54, [bp+c])
 *   lcall seg34:0xfa8 0x01ad9..0x01aee; tally [bp-6] += 4 0x01af7;
 *   return dx:ax = src.
 * fn23 [0x1b0e,0x1b66)  88 B - KeyClass(c BYTE) -> BYTE: CHK(2);
 *   ok=1 [bp-3] 0x01b20; if (!IsAlpha(c) lcall seg10:0x11a9
 *   FUN_1048_11a9 0x01b28..0x01b2d) && (!IsDigit(c) lcall
 *   seg10:0x11e8 FUN_1048_11e8 0x01b38..0x01b3d) && (c != '.') &&
 *   (c != '-') -> ok=0 0x01b4b..0x01b56; return ok 0x01b5a.
 * fn24 [0x1b66,0x1bd8) 114 B - KeyScan(dst LONG, src LONG, s
 *   char far *): CHK(0xa); *dst = -1; *src = -1 (dword stores,
 *   66 c7 07 ffffffff forms 0x01b78..0x01b8d); i=0, bad=0 [bp-0xb]
 *   0x01b8e..0x01b96; loop: bad |= !KeyClass(s[i]) (push cs; call
 *   0x1b0e - SAME-TU near) 0x01b9c..0x01bb5; i++ while s[i] &&
 *   !bad 0x01bb9..0x01bc9; return if bad 0x01bcb..0x01bcf (the
 *   early-out tail; the value stores ride in the callers).
 *
 * DATA [0x1bd8,0x1ca2) 202 B (8 fixups, md5 512157cd): the ctype
 * bit tables serving fn23/fn24 (the seg10 alpha/digit cells' local
 * mirror + the fn24 terminator words). The 28-B run [0x1a9b,0x1ab7)
 * (md5 944a4b9c, 2 fixups) = fn22's 2-slot far table.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern BYTE far IsAlpha(BYTE c);
                             /* seg10:0x11a9 (FUN_1048_11a9) */
extern BYTE far IsDigit(BYTE c);
                             /* seg10:0x11e8 (FUN_1048_11e8) */

LONG far FieldCopy(void far *dst, LONG src)
{
    LONG tally;                         /* [bp-6] */

    EntryQuery((char far *)src + 0x54, (void far *)&dst);
    tally += 4;                         /* 0x01af7 */
    return src;
}

BYTE far KeyClass(BYTE c)
{
    BYTE ok = 1;                        /* [bp-3] 0x01b20 */

    if (!IsAlpha(c) && !IsDigit(c) && c != '.' && c != '-')
        ok = 0;                         /* 0x01b56 */
    return ok;
}

void far KeyScan(LONG *dst, LONG *src, BYTE far *s)
{
    register WORD i;
    BYTE bad = 0;                       /* [bp-0xb] */

    *dst = -1L;                         /* 0x01b78 */
    *src = -1L;                         /* 0x01b83 */
    i = 0;
    bad = 0;
    for (;;) {
        if (!KeyClass(s[i]))            /* 0x01ba6 push cs; call */
            bad = 1;                    /* 0x01bb1 */
        i++;
        if (s[i] == 0 || bad)           /* 0x01bbf/0x01bc5 */
            break;
    }
    if (bad)
        return;                         /* 0x01bcb */
}
