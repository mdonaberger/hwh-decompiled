/*
 * ZA0048.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0048 - MenuEntryInit
 * unit 1 (the Z1/Z2 trio)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * BYTE-IDENTITY VERIFIED (the census decode of DRAFT-10b8 slots 0/1/2):
 * the DRAFT-10b8 census folded this unit's 60-B EH blocks into the
 * function spans. The real functions are
 *
 *   MenuEntryInit1     [0x0048,0x00de)  150 B  + block [0x00de,0x011a)
 *   MenuEntryInitList1 [0x011a,0x019d)  131 B  + block [0x019d,0x01d9)
 *   MenuEntryInitKey1  [0x01d9,0x025c)  131 B
 *
 * and all five runs are byte-identical to seg-27's unit 1
 * (/tmp/main16_seg27.bin [0x0048,0x00de)/[0x00de,0x011a)/[0x011a,
 * 0x019d)/[0x019d,0x01d9)/[0x01d9,0x025c) — md5 0ef1655d4d6395803ca6f5
 * abd807b867): the MenuEntry TU compiled into both segments. The bodies
 * below are therefore the PROVEN seg-27 render (GA0048.CPP, the
 * MEI1380 ROUND-6 Z-class verdicts) verbatim — same callees
 * (seg34:0x0fa8 EntryInit10 family; masked in this segment's bytes at
 * 0x0075/0x008d/0x00b9/0x014d/0x0206, same fixup classes), same
 * intra-unit near calls (0x015d/0x021c `0e e8` -> 0x0048).
 *
 * EH: all three register (0x005a/0x012c/0x01eb trios, state disp
 * -0x24, ladders {6,0xe,0x16,0xe}); the two 60-B per-function blocks
 * [0x00de,0x011a)/[0x019d,0x01d9) are byte-identical to seg-27's
 * GA011A/GA01D9 templates and emit from the EH tuple (-Vf, no -Vs).
 * This TU compiles in the EH band.
 *
 * COMPILE-WINDOW ACCEPTANCE: 150/131/131 B modules, frames 0x2e
 * (mov ax,0x2e @ 0x0052/0x0124/0x01e3), registration trios at
 * 0x005a/0x012c/0x01eb, near calls e8 e7 fe / e8 28 fe, lea
 * epilogues 0x00d7/0x0196/0x0255 — all as GA0048.CPP.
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

/* @ 0x0048 - the Z1 twin. State 6 @0x0065 [bp-0x24]; obj =
 * MenuEntry(src) (push [bp+0xc] 0x006a, [bp+0xa] 0x006d, ss 0x0070,
 * lea ax,[bp-0x12] 0x0071, push 0x0074, lcall 0x0075, add sp,8);
 * state 0xe @0x007d; r = EntryQuery(&obj, key) (0x0082-0x0092, result
 * rides dx:ax straight on 0x0095/0x0096); EntryInit10(node, r)
 * (0x0097-0x00a2); r = node (0x00a5/0x00a8); state 0x16 @0x00ab;
 * EntryRelease(&obj, 2) (0x00b0-0x00be, add sp,6 of five words); state
 * 0xe @0x00c1; tally += 4 (word add/adc [bp-0x16]/[bp-0x14] 0x00c6/
 * 0x00ca); park tail mov ax,[bp-0x30] / mov ss:[0x14],ax 0x00ce/0x00d1;
 * pop ax/pop dx 0x00d5/0x00d6; lea tail 0x00d7; retf 0x00dd. */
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

/* @ 0x011a - the Z2 twin (hoisted-key chained expression). Registration
 * 0x012c..0x0136, state 6 @0x0137; TextListInit(&obj, list) with the
 * KEY PAIR HOISTED into the push block (push [bp+0x10] 0x013c, [bp+0xe]
 * 0x013f, [bp+0xc] 0x0142, [bp+0xa] 0x0145, ss:&obj 0x0148-0x014c,
 * lcall 0x014d, add sp,8 0x0152 - cleans the four real words, the key
 * pair remains for the near call); MenuEntryInit1(node, r, key) push
 * dx/ax 0x0155/0x0156, [bp+8] 0x0157, [bp+6] 0x015a, push cs 0x015d,
 * call near 0x015e (e8 e7 fe -> 0x0048), add sp,0xc 0x0161; r = node
 * 0x0164/0x0167; state 0xe @0x016a; EntryRelease(&obj, 2) 0x016f-0x017d;
 * state 6 @0x0180; tally += 4 0x0185/0x0189; park 0x018d/0x0190;
 * pop ax/dx; lea tail 0x0196; retf 0x019c. */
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

/* @ 0x01d9 - the Z2 KEY-ALIAS variant: the list argument and the key
 * are ONE value. TextListInit(&obj, key) is a REAL two-arg call here
 * (push [bp+0x10] 0x01fb, [bp+0xe] 0x01fe, ss:&obj 0x0201-0x0205,
 * lcall 0x0206, add sp,8 0x020b) - the key pair the near call reads at
 * [bp+0xe/0x10] is the CLEANED argument pair, still resident below the
 * stack pointer (the stale-slot passthrough). Near call 0x021c/0x021d
 * (e8 28 fe -> 0x0048), add sp,0xc 0x0220; r = node 0x0223/0x0226;
 * release 0x022e-0x023c; state 6 @0x023f; tally += 4 0x0244/0x0248;
 * park 0x024c/0x024f; lea tail 0x0255; retf 0x025b.
 *
 * FLAG (?-name, byte-pinned, GA0048's): the middle parameter
 * [bp+0x0a/0x0c] is never read - rendered `dead` to hold the slots. */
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
