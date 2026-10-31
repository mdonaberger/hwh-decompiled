/*
 * ZM0048.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 1 of FOUR in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin
 * (7351 B, NE file off 0x48e00, MD5 573da7af315231748d5fd070225afaed,
 * 460 fixups), base 0x10e80000.
 *
 * BYTE-IDENTITY: the Z-trio bytes at [0x0048,0x025c) (placement 1),
 * [0x05e4,0x07f8) (placement 2 = ZN05E4.CPP), [0x0f96,0x11aa)
 * (placement 3 = ZO0F96.CPP), [0x18ba,0x1ace) (placement 4 =
 * ZP18BA.CPP) - the MenuEntry TU's densest placement (4 in one
 * segment; the FIFTH+ELEVENTH+... slots across the image). Head
 * [0x0000,0x0048) 72 B = the trio module EH block; per-fn blocks
 * [0x00de,0x011a)/[0x019d,0x01d9), [0x067a,0x06b6)/[0x0739,0x0775),
 * [0x102c,0x1068)/[0x10eb,0x1127), [0x1950,0x198c)/[0x1a0f,0x1a4b)
 * all md5 341d1577; the three extra 72-B module blocks at
 * [0x0580,0x05e4)/[0x14fa,0x1542) + this head. EH DGROUP cells:
 * 0x2090 (this TU), 0x20b2, 0x20e0, 0x2106. EH band (-Vf, no -Vs).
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
                             /* seg34:0x0fa8; fixes 0x0115? see walk:
                              * 0x00ad-era cells; placement-1 rows */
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
