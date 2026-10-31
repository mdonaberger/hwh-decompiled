/*
 * ZJ05A6.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x05a6 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement A of two in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * BYTE-IDENTITY: fns [0x05a6,0x063c) / [0x0678,0x06fb) /
 * [0x0737,0x07ba) == the Z-trio bytes (twin walk: ord24/25/26 x2/
 * 27 x6/31/38 x2/39). The EH module block = [0x055e,0x05a6) 72 B
 * (md5 13caeb31); per-fn blocks [0x063c,0x0678) / [0x06fb,0x0737)
 * md5 341d1577. This TU's DGROUP EH cell = 0x1fe4; module block
 * state ladders at self offsets 0x55e/0x588/0x662/0x721/0x8ac/
 * 0x998/0xac6. EH band (-Vf, no -Vs). Bodies = the PROVEN GA0048
 * render verbatim (this segment's SECOND trio is ZK0D82.CPP).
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
                             /* seg34:0x0fa8; fixes 0x05d3, 0x05fb */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486; fix 0x05eb */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; fix 0x0617 - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; fixes 0x06ab, 0x0764 */

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0624 */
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
    LONG tally;   /* [bp-0x16] += 4 at 0x06e3 */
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
    LONG tally;   /* [bp-0x16] += 4 at 0x07a2 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
