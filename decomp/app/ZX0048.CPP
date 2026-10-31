/*
 * ZX0048.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement in the world segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin
 * (8463 B, NE file off 0x58400, MD5 6adcd4586f0a2a24b5253ec25410c987,
 * 308 fixups), base 0x11200000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c). Head
 * [0x0000,0x0048) 72 B md5 13caeb31; per-fn blocks [0x00de,0x011a)/
 * [0x019d,0x01d9) md5 341d1577. EH DGROUP cell: 0x26f0 (the world
 * TU's cell; fn0/fn1/fn2 each lcall seg55:0x0000 - the EH
 * registration - with ax = ord37:0x0000 and bx = ord37:0x01c3
 * register args, then the state cell [bp-0x24] ladders 6 -> 0xe).
 * EH band (-Vf, no -Vs). Bodies = the PROVEN GA0048 render verbatim.
 * RUN [0x025c,0x0280) 36 B (2 fixups, md5 f63a0aee): NEW F-class
 * 36-B EH-block variant (joins the f36_scan corpus).
 */

#include <stddef.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The MenuEntry frame class (the GA0048 render verbatim — the trio's
 * 0x10-B ss-frame object; ctor = EntryInit10, dtor = EntryRelease). */
class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline */
    ~MenuEntry();                            /* arms the EH tracking */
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

/* ord37:0x0048 — the Z1 twin (GA0048 render verbatim; EH cell 0x26f0,
 * registration args ax = ord37:0x0000, bx = ord37:0x01c3). */
void far * far MenuEntryInitF(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4; state cell [bp-0x24] 6 -> 0xe */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord37:0x011a — the Z2 twin (hoisted-key chained expression). */
void far * far MenuEntryInitListF(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitF(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord37:0x01d9 — the Z2 KEY-ALIAS variant (dead middle arg holds the
 * frame slots; the GA01D9 FLAG row). */
void far * far MenuEntryInitKeyF(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitF(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
