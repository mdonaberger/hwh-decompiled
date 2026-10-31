/*
 * ZN05E4.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x05e4 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement 2 of FOUR in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000. BYTE-IDENTITY: the Z-trio bytes; module block
 * [0x0580,0x05e4) 100 B (12 fixups, md5 3cc2b0d7 - this TU's
 * block+vt region); per-fn blocks [0x067a,0x06b6)/[0x0739,0x0775)
 * md5 341d1577. DGROUP EH cell 0x20b2. EH band (-Vf, no -Vs).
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
                             /* seg34:0x0fa8; fixes 0x0611, 0x0639 */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486; fix 0x0629 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; fix 0x0655 - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; fixes 0x06e9, 0x07a2 */

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0662 */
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
    LONG tally;   /* [bp-0x16] += 4 at 0x0721 */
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
    LONG tally;   /* [bp-0x16] += 4 at 0x07e0 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
