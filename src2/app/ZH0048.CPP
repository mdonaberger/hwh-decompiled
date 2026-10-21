/*
 * ZH0048.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio), placement A of two in this segment
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin
 * (8191 B, NE file off 0x3f000, MD5 7242b0ab9ae193dfa5e61911fa7ec514,
 * 380 fixups), capstone CS_MODE_16, base 0x10c80000.
 *
 * BYTE-IDENTITY (census4.py twin walk): fns [0x0048,0x00de) /
 * [0x011a,0x019d) / [0x01d9,0x025c) are byte-equal to the Z-trio in
 * ord 24/25/27/31/38/39 (the MenuEntry TU's SEVENTH/EIGHTH/NINTH
 * placements across the image; this segment carries it TWICE - the
 * second placement is ZI1124.CPP @ 0x1124). Head [0x0000,0x0048)
 * 72 B = the trio module EH block (6 fixups: type-desc ptr32 ->
 * seg4:0x2908/0x294a x2 + self off16 0x00/0x0e/0x1c ladders + DGROUP
 * base seg fixup); per-fn 60-B blocks [0x00de,0x011a) and
 * [0x019d,0x01d9) md5 341d1577 (the shared trio blocks). EH
 * DGROUP cell = 0x1dde here.
 *
 * EH: all three register (disp -0x24, ladders {6,0xe,0x16,0xe});
 * EH band (-Vf, no -Vs). Acceptance = GA0048.CPP's (150/131/131 B,
 * frames 0x2e, near calls e8 e7 fe / e8 28 fe).
 *
 * Bodies = the PROVEN GA0048.CPP render verbatim (same as ZC0048/
 * ZD053A/ZE0FF8/ZF0048/ZB0048/ZA0048 before this file).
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

    EntryInit10(node, EntryQuery(&obj, key));   /* 0x0095..0x00a2 */
    r = node;                                   /* 0x00a5 */
    EntryRelease(&obj, 2);                      /* 0x00b0..0x00be */
    tally += 4;                                 /* 0x00c6 */
    return r;
}

void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0185 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, list), key); /* 0x013c..0x0161 */
    r = node;
    EntryRelease(&obj, 2);                      /* 0x016f..0x017d */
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

    MenuEntryInit1(node, TextListInit(&obj, key), key); /* 0x01fb..0x0220 */
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}
