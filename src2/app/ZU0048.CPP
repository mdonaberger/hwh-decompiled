/*
 * ZU0048.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 1 of TWO in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin
 * (7659 B, NE file off 0x51e00, MD5 c0cfcdfd1814d7f22e10398efc2b0c8f,
 * 287 fixups), base 0x11080000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c) (placement 1)
 * and [0x0c2e,0x0d83) (placement 2 = ZV0C2E.CPP). Head
 * [0x0000,0x0048) 72 B md5 13caeb31; per-fn blocks [0x00de,0x011a)/
 * [0x019d,0x01d9) + [0x0cc4,0x0d00)/[0x0d83,0x0dbf) md5 341d1577.
 * EH DGROUP cells: 0x2396 (this trio TU), 0x2398 (the second trio
 * TU - TWO distinct trio TUs in one segment). EH band (-Vf, no -Vs).
 * Bodies = the PROVEN GA0048 render verbatim.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}
    ~MenuEntry();
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 - SELF fn27 (JY0FA8) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 - SELF fn35 (KC13E5) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c - SELF fn26 (JX0F3C) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 - SELF fn25 (JW0E42) */

void far * far MenuEntryInitD(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitListD(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKeyD(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInitD(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x00c6 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitListD(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0185 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitD(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyD(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0244 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitD(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
