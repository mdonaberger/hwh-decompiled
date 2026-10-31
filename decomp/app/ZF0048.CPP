/*
 * ZF0048.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord31.bin (3763 B, NE file off 0x4ba00, shift 9, MD5
 * d756d71ec357785f155247785b597978), capstone CS_MODE_16, base
 * 0x10f00000.
 *
 * BYTE-IDENTITY VERIFIED (host cmp): ord31 [0x0000,0x25c) == seg-27's
 * unit-1 block (604 B, md5 of the seg-27 trio 0ef1655d's head region)
 * AND == ord-25's [0x0000,0x25c) AND == ord-24/ord-31's runs:
 *   MenuEntryInit1     [0x0048,0x00de) 150 B + block [0x00de,0x011a)
 *   MenuEntryInitList1 [0x011a,0x019d) 131 B + block [0x019d,0x01d9)
 *   MenuEntryInitKey1  [0x01d9,0x025c) 131 B
 * plus the 72-B module EH block [0x0000,0x0048). The MenuEntry TU
 * compiled into seg-27, ord 24, ord 25, ord 31 AND ord 39 - five
 * placements of the same unit (byte-verified each). The bodies below are
 * the PROVEN GA0048.CPP render verbatim (the MEI1380 ROUND-6 Z-class).
 *
 * EH: all three register (disp -0x24, ladders {6,0xe,0x16,0xe}); EH
 * band (-Vf, no -Vs). Acceptance = GA0048.CPP's (150/131/131 B,
 * frames 0x2e, near calls e8 e7 fe / e8 28 fe, lea epilogues
 * 0x00d7/0x0196/0x0255).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline */
    ~MenuEntry();                            /* arms the EH tracking */
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8; fixes 0x0076, 0x009e */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486; fix 0x008e */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; fix 0x00ba - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; fixes 0x014e, 0x0207 */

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

/* FLAG (GA0048's, byte-pinned): the middle parameter is never read -
 * rendered `dead` to hold the frame slots. */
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
