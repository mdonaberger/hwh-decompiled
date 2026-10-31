/*
 * ZW0048.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 1 of ONE in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin
 * (8886 B, NE file off 0x54600, MD5 ddea04e355d36d9b049708aed91ad18d,
 * 432 fixups), base 0x11100000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c). Head
 * [0x0000,0x0048) 72 B md5 13caeb31; per-fn blocks [0x00de,0x011a)/
 * [0x019d,0x01d9) md5 341d1577. EH DGROUP cell: 0x23f8 (the
 * segment's single TU). EH band (-Vf, no -Vs). Bodies = the PROVEN
 * GA0048 render verbatim.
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
                             /* seg34:0x0fa8 */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */

void far * far MenuEntryInitF(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitListF(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKeyF(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInitF(void far *node, void far *src,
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

void far * far MenuEntryInitListF(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0185 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitF(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyF(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0244 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitF(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
