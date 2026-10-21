/*
 * ZI1124.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1124 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement B of two in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin
 * (8191 B, MD5 7242b0ab9ae193dfa5e61911fa7ec514), base 0x10c80000.
 *
 * BYTE-IDENTITY: fns [0x1124,0x11ba) / [0x11f6,0x1279) /
 * [0x12b5,0x1338) == the Z-trio bytes again (twin walk hits ord24/
 * 25/27/31/38/39 + this segment's placement A at 0x0048). The EH
 * module block for THIS TU = [0x16be,0x1706) 72 B (md5 13caeb31, the
 * trio module block byte-equal) sitting right after fn16; per-fn
 * blocks [0x11ba,0x11f6) / [0x1279,0x12b5) md5 341d1577. This TU's
 * DGROUP EH cell = 0x1e00; its module block carries the state
 * ladders at self offsets 0x10dc/0x1106/0x129f/0x1346/0x15a5/0x16e8/
 * 0x17d6/0x1aa9/0x1c6c (the fn13-fn25 band registers against it).
 *
 * EH band (-Vf, no -Vs). Bodies = the PROVEN GA0048.CPP render
 * verbatim. See ZH0048.CPP for the shared extern crosswalk.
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
                             /* seg34:0x0fa8; fixes 0x1151, 0x1179 */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486; fix 0x1169 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; fix 0x1195 - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; fixes 0x1229, 0x12e2 */

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x11a2 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));   /* 0x1171..0x117e */
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x1261 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, list), key); /* 0x1218..0x123d */
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x1320 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key); /* 0x12d7..0x12fc */
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
