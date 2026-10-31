/*
 * ZQ0048.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 1 of ONE in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin
 * (7124 B, NE file off 0x4ce00, MD5 82698bdc39420a84cf068d6ae0824ade,
 * 270 fixups), base 0x10f80000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c) - the MenuEntry
 * TU's TWELFTH placement (after ords 24/25/26x2/27x3/28x2/29/30x4/31).
 * Head [0x0000,0x0048) 72 B = the trio module EH block (md5 13caeb31);
 * per-fn blocks [0x00de,0x011a)/[0x019d,0x01d9) md5 341d1577. EH
 * DGROUP cell: 0x2200 (this TU's band block 0x2200..). EH band (-Vf,
 * no -Vs). Bodies = the PROVEN GA0048 render verbatim.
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

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInit1(void far *node, void far *src,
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

void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0185 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0244 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
