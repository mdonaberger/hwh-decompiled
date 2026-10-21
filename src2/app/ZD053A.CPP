/*
 * ZD053A.CPP - MAIN16.DLL gid 0x1128 ord 38 @ 0x053a - MenuEntryInit
 * unit 1, copy 1 of 2 in this segment (the Z1/Z2 trio)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord38.bin
 * (6947 B, MD5 ff3d367806f36c7f49224855847bdc6c), capstone CS_MODE_16,
 * base 0x11280000.
 *
 * BYTE-IDENTITY VERIFIED (host cmp): fn18 [0x053a,0x05d0) ==
 * ord-31's [0x0048,0x00de); fn19 [0x060c,0x068f) == ord-31's
 * [0x011a,0x019d); fn20 [0x06cb,0x074e) == ord-31's [0x01d9,0x025c);
 * the 60-B per-fn EH blocks [0x05d0,0x060c)/[0x068f,0x06cb) are md5
 * 341d1577 (the shared trio blocks); the 72-B module EH block at
 * [0x04f2,0x053a) == ord-31's head (the [0x04f1] 0x00 byte is
 * fn17's tail pad). The MenuEntry TU compiled here as copy 1 of 2
 * (copy 2 = ZE0FF8.CPP at 0x0ff8). Bodies = the PROVEN GA0048.CPP
 * render verbatim. EH band (-Vf, no -Vs).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);
    MenuEntry() {}
    ~MenuEntry();
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
extern void  far * far EntryQuery(void far *obj, void far *key);
extern void  far EntryRelease(void far *obj, WORD flag);
extern void  far * far TextListInit(void far *buf, void far *src);

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x05b8 */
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
    LONG tally;   /* [bp-0x16] += 4 at 0x0677 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* FLAG (GA0048's, byte-pinned): the middle parameter is never read. */
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0736 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
