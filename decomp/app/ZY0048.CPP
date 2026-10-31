/*
 * ZY0048.CPP - MAIN16.DLL gid 0x1138 ord 40 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement in the actor segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord40.bin
 * (9975 B, NE file off 0x5e200, MD5 09a5f3af5d93dc450cddc5279a3bcbd5,
 * 366 fixups), base 0x11380000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c). Head
 * [0x0000,0x0048) 72 B md5 13caeb31; per-fn blocks md5 341d1577.
 * EH DGROUP cell: 0x2958 (the actor TU's cell; each fn lcalls
 * seg55:0x0000 with ax = ord40:0x0000, bx = ord40:0x01c3; state
 * cell [bp-0x24] ladders 6 -> 0xe). EH band (-Vf, no -Vs). Bodies =
 * the PROVEN GA0048 render verbatim.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */

void far * far MenuEntryInitF(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4; state [bp-0x24] 6 -> 0xe */
    register void far *r;

    r = node;
    tally += 4;
    return r;
}

void far * far MenuEntryInitListF(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;
    register void far *r;

    r = node;
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyF(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;
    register void far *r;

    r = node;
    tally += 4;
    return r;
}
