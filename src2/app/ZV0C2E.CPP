/*
 * ZV0C2E.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x0c2e - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 2 of TWO in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0c2e,0x0d83) (placement 2;
 * placement 1 = ZU0048.CPP). Per-fn blocks [0x0cc4,0x0d00)/
 * [0x0d83,0x0dbf) md5 341d1577. EH DGROUP cell 0x2398 (the SECOND
 * trio TU - distinct from placement 1's 0x2396). EH band (-Vf,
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
                             /* seg34:0x0fa8 - SELF fn27 (JY0FA8) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 - SELF fn35 (KC13E5) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c - SELF fn26 (JX0F3C) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 - SELF fn25 (JW0E42) */

void far * far MenuEntryInitE(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitListE(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKeyE(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInitE(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0cac */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitListE(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0d6b */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitE(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyE(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0e2a */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitE(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
