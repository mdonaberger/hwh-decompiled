/*
 * GD0E90.CPP — MAIN16.DLL seg 27 (gid 0x10d0), gap-run G27D unit 3 —
 * the THIRD MenuEntryInit unit (the [0x0e90,0x10a4) Z-triple)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21. THREE functions, one TU (near-call evidence:
 * GD0F62/GD1021 reach GD0E90 with `push cs; call near`, 0x0fa6/0x1065
 * `0e e8`):
 *
 *   GD0E90 MenuEntryInit3     @ 10d0:0e90  150 B  [0x0e90,0x0f26)
 *   GD0F62 MenuEntryInitList3 @ 10d0:0f62  131 B  [0x0f62,0x0fe5)
 *   GD1021 MenuEntryInitKey3  @ 10d0:1021  131 B  [0x1021,0x10a4)
 *
 * decomp: no FUN_10d0_ bodies — capstone byte-walk.
 *
 * EH: all three register (0x0ea2/0x0ea5/0x0ea8, 0x0f74/0x0f77/0x0f7a,
 * 0x1033/0x1036/0x1039) on the UNIT-3 module block s27:0x0e48 — which
 * sits INSIDE the menu-table run: [0x0e44,0x0e90) = a far-pointer cell
 * (fix 0x0e38 FAR -> s27:0x0e3c) + the 72-B template. THIS is why the
 * DT27 ledger row (+16) and the [0x0dd4,0x0e90) span split the way the
 * gap report describes: the last 76 B of that run are THIS TU's EH
 * block and emit from this module, not from DT27. Per-function blocks:
 * [0x0f26,0x0f62) GD0F62, [0x0fe5,0x1021) GD1021 (60-B templates).
 *
 * The trio is byte-identical to GA0048/GA011A/GA01D9 except the
 * registration cells and DGROUP imms (s57+1f94) — verified by listing
 * diff this session. Walk cites: GA0048.CPP (ladder 0x0ead, calls
 * 0x0ebd/0x0ed5/0x0ee5/0x0f01, park 0x0f16, retf 0x0f25-class).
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
    ~MenuEntry();                            /* arms the EH tracking */
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 (fixes 0x0ebe, 0x0ee6) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 (fix 0x0ed6) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c (fix 0x0f02) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 (fixes 0x0f96, 0x104f) */

void far * far MenuEntryInit3(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList3(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey3(void far *node, void far *dead,
                                 void far *key);

/* GD0E90 @ 10d0:0e90 — the Z1 twin, unit 3. Byte walk (deltas from
 * GA0048 only; full cites there):
 *   registration 0x0ea2-0x0eac (block s27:0x0e48, SEL -> s27:0x0e72)
 *   state 6 @0x0ead; obj ctor 0x0eb2-0x0ec2 (add sp,8)
 *   state 0xe @0x0ec5; query 0x0eca-0x0eda; r pushed 0x0edd/0x0ede
 *   EntryInit10(node, r) 0x0edf-0x0eea; r = node 0x0eed/0x0ef0
 *   state 0x16 @0x0ef3; release 0x0ef8-0x0f06 (add sp,6)
 *   state 0xe @0x0f09; tally += 4 0x0f0e/0x0f12 (add/adc word pair)
 *   park 0x0f16/0x0f19 ([bp-0x30] -> ss:[0x14]); pop ax/dx 0x0f1d/0x0f1e
 *   lea tail 0x0f1f; retf 0x0f25
 */
void far * far MenuEntryInit3(void far *node, void far *src,
                              void far *key)
{
    LONG tally;
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GD0F62 @ 10d0:0f62 — the Z2 twin (hoisted key). Deltas from GA011A:
 * registration 0x0f74-0x0f7e (block s27:0x0e48, SEL -> s27:0x0f4c);
 * near call 0x0fa6 `e8 e7 fe` -> 0x0e90; add sp,0xc 0x0fa9; the rest
 * byte-identical (TextListInit push block 0x0f84-0x0f94, release
 * 0x0fb7-0x0fc5, state 6 @0x0fc8, tally 0x0fcd/0x0fd1, park 0x0fd5,
 * lea tail 0x0fde, retf 0x0fe4).
 */
void far * far MenuEntryInitList3(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInit3(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GD1021 @ 10d0:1021 — the Z2 key-alias twin. Deltas from GA01D9:
 * registration 0x1033-0x103d (block s27:0x0e48, SEL -> s27:0x100b);
 * near call 0x1065 `e8 28 fe` -> 0x0e90; add sp,0xc 0x1068; the rest
 * byte-identical (the dead middle param FLAG carries; TextListInit
 * real-two-arg call 0x1043-0x1053, release 0x1076-0x1084, state 6
 * @0x1087, tally 0x108c/0x1090, park 0x1094, lea tail 0x109d, retf
 * 0x10a3).
 */
void far * far MenuEntryInitKey3(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInit3(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 150/131/131 B; frames 0x2e; registrations ax = s27:0x0e48 (fixes
 *   0x0ea3, 0x0f75, 0x1034).
 * - near calls e8 e7 fe @0x0fa6, e8 28 fe @0x1065 -> 0x0e90.
 * - lea epilogues 0x0f1f/0x0fde/0x109d.
 * TU NOTE: the module's EH emission covers [0x0e44,0x0e90) (module
 * block) + [0x0f26,0x0f62) + [0x0fe5,0x1021); the G27D stub shrinks by
 * those spans + the three function spans when this OBJ lands.
 */
