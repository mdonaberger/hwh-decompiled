/*
 * ZB0048.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * BYTE-IDENTITY VERIFIED: all five runs of this unit are byte-identical
 * to seg-27's (and to ord-24's ZA0048.CPP copies):
 *   MenuEntryInit1     [0x0048,0x00de) 150 B + block [0x00de,0x011a)
 *   MenuEntryInitList1 [0x011a,0x019d) 131 B + block [0x019d,0x01d9)
 *   MenuEntryInitKey1  [0x01d9,0x025c) 131 B
 * plus the 72-B module block [0x0000,0x0048) - ALL byte-identical to
 * /tmp/main16_seg27.bin's unit 1 (md5 0ef1655d...): the MenuEntry TU
 * compiled into seg-27, ord 24 AND ord 25. The bodies below are the
 * PROVEN GA0048.CPP render verbatim (the MEI1380 ROUND-6 Z-class).
 *
 * EH: all three register (0x005a/0x012c/0x01eb, disp -0x24, ladders
 * {6,0xe,0x16,0xe}); EH band (-Vf, no -Vs). Acceptance = GA0048.CPP's
 * (150/131/131 B, frames 0x2e, near calls e8 e7 fe / e8 28 fe, lea
 * epilogues 0x00d7/0x0196/0x0255).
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
