/*
 * ZZ0048.CPP - MAIN16.DLL gid 0x1148 ord 42 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement in the event segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord42.bin
 * (16078 B, NE file off 0x63600, MD5 62447501f0557f7e607cf599e60804f1,
 * 441 fixups), base 0x11480000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c). Head 72 B md5
 * 13caeb31; per-fn blocks md5 341d1577. EH DGROUP cell: 0x2a6e (the
 * event TU's cell; each fn lcalls seg55:0x0000 with ax = ord42:
 * 0x0000, bx = the fn's own EH block: 0x002a/0x0104/0x01c3). EH band
 * (-Vf, no -Vs). Bodies = the PROVEN GA0048 render verbatim. NOTE:
 * this trio's fn0 calls EntryInit10/EntryQuery/EntryInit10 (the
 * 0x0075/0x008d/0x009e rows) + EntryRelease 0x00ba - the trio law's
 * arg-order variance (the ZW0048 render's sibling).
 * RUN [0x025c,0x02f8) 156 B (10 fixups, md5 ef897fe1): NEW EH block
 * band (the four fn-EH cells 0x002a/0x0104/0x01c3/0x02a2 live here).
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
    LONG tally;
    register void far *r;

    EntryInit10(node, EntryQuery(node, key));
    r = node;
    EntryRelease(node, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitListF(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;
    register void far *r;

    MenuEntryInitF(node, TextListInit(node, list), key);
    r = node;
    EntryRelease(node, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyF(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;
    register void far *r;

    MenuEntryInitF(node, TextListInit(node, key), key);
    r = node;
    EntryRelease(node, 2);
    tally += 4;
    return r;
}
