/*
 * ZS0CA8.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0ca8 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 2 of THREE in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0ca8,0x0dfd) (placement 2;
 * placement 1 = ZR06DA.CPP, placement 3 = ZT1094.CPP). Per-fn blocks
 * [0x0d3e,0x0d7a)/[0x0dfd,0x0e39) md5 341d1577. EH DGROUP cell
 * 0x22bc. EH band (-Vf, no -Vs). Bodies = the PROVEN GA0048 render
 * verbatim.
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

void far * far MenuEntryInitB(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitListB(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKeyB(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInitB(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0d26 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitListB(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0de5 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitB(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKeyB(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0e9f */
    MenuEntry obj;
    register void far *r;

    MenuEntryInitB(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
