/*
 * MEI1380B.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the Z trio
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPLIT (zum-ticket-2026-10-21, applied by CutoverBoot): this file is
 * the [0x1338,0x1594) half of the former MEI1380.CPP — the module-head
 * shared EH block + Z1/Z2/Z3. ZUM27.OBJ owns [0x1320,0x1338);
 * MEI1380A.CPP renders the seven + MenuId above it. The monolith's
 * trio->seven->MenuId order is thereby corrected to the target's
 * seven->MenuId->table->trio. The R4/ROUND-5/ROUND-6 derivation notes
 * live in src2/app/MEI1380.CPP (census record) — the render rules
 * below are unchanged from it.
 *
 * LANDED-BY-TASM (2026-10-22, session 10): this zone's production
 * path is src2/skel27/MEI1380T.ASM — the GA48T twin (byte-identical
 * internal layout). This file stays as the derivation record ONLY;
 * the last -Vs tuple (S27EHVS) retired with the landing. Boot: band
 * 7,640→7,682; zone raw-exact mod 3 DGROUP loader cells. See
 * ladder-cells-2-3-2026-10-22.md.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* MenuEntry — the EH-carrying class (NEW-3 shape, see MA18B2.CPP).
 * The DTOR DECLARATION STAYS — it is what arms BCC 4.52's EH tracking
 * (the MA18B2 INSERT1 proof); a dtor-less view emits NO machinery at
 * all (no registration, no tables, chkstk 0x18 vs 0x2e). The declared
 * dtor's known cost: scope-exit dtor calls the target does not show
 * (the decoder prices them per function). */
class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline (Z2) */
    ~MenuEntry();                            /* arms the tracking */
private:
    BYTE _body[0x10];
};

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* FUN_1108_0fa8 — the MenuEntry ctor
                              * (fixups 0x13ae, 0x13d6 -> seg34:0xfa8) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* FUN_1108_1486 — (this, key) -> far result
                              * (fixup 0x13c6 -> seg34:0x1486) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* FUN_1108_0f3c — (this, flag) TWO args
                              * (add sp,6 = 3 words); the node is NOT a
                              * parameter — the dx:ax pair the old render
                              * pushed was the register-far return value
                              * being preserved across the call */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* FUN_1108_0e42 — the 0x1de3-tag family
                              * factory (fixup 0x1485 -> seg34:0xe42) */

void far * far MenuEntryInit(void far *node, void far *src,
                              void far *key);

/* the Z-unit method table — ZUM27.OBJ defines it IN-BAND at 0x131f
 * (zum-ticket disposition; the EXT27 data stub retires). */
extern void far * far ZUnitMethods[6];

/* MenuEntryInit @ 10d0:1380 (FUN_10d0_1380, Z1) — construct the entry
 * record AT node from a scratch MenuEntry built off src and queried
 * with key:
 *   obj  = MenuEntry(src);                    0x13ad (bump 0xe @0x13b5)
 *   EntryInit10(node, EntryQuery(&obj, key)); 0x13c5/0x13d5
 *   r    = node;                              0x13dd-0x13e0 (dx:ax)
 *   EntryRelease(&obj, 2);                    0x13e8-0x13f1 (r
 *                                             preserved across the
 *                                             call; bump 0x16 @0x13e3)
 *   tally += 4;                               0x13fe-0x1405 ([bp-0x16])
 *   return r;                                 pop ax/pop dx 0x140d-0e
 *
 * FLAG (open cell): the target's state ladder {6,0xe,0x16,0xe} at
 * [bp-0x24] — the 0x16 bump and 0xe drop are tracked-construction
 * bookkeeping; this render emits the {6,0xe} pair only.
 */
void far * far MenuEntryInit(void far *node, void far *src,
                             void far *key)
{
    LONG tally;   /* [bp-0x16]: add word [bp-0x16],4 / adc [bp-0x14],0 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* MenuEntryInitList @ 10d0:1452 (FUN_10d0_1452, Z2) — the LIST
 * wrapper. ONE chained expression; obj is the raw 0x10-byte block
 * TextListInit constructs (empty-inline default ctor = no construction
 * call, untracked). State ladder {6,0xe,6} is the tracked-near-call
 * bookkeeping (open cell, as in Z1). */
void far * far MenuEntryInitList(void far *node, void far *list,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x14bd */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* MenuEntryInitWrap @ 10d0:1511 (FUN_10d0_1511, Z3) — the MEMBER
 * wrapper: obj = MenuEntry(key) (ctor call 0x153e, tracked bump open
 * cell); MenuEntryInit(node, list, &obj) NEAR with &obj taken from the
 * ctor's dx:ax return (0x1546-0x1547); no release of obj here (its
 * obligation is retired through the callee — the wrap's address
 * arrived as MenuEntryInit's `key`). */
void far * far MenuEntryInitWrap(void far *node, void far *list,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x157c */
    MenuEntry obj(key);
    register void far *r;

    MenuEntryInit(node, list, &obj);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* COMPILE-WINDOW ACCEPTANCE (unchanged from the monolith):
 * - EVERY function opens mov ax,DGROUP / 45 55 8b ec / 1e / 8e d8 /
 *   mov ax,0x2e / lcall F_CHKSTK, then the registration trio.
 * - Z1: ctor block push src / push ss / lea ax / push / lcall
 *   (add sp,8), bump cell, query block, EntryInit10 block (add sp,8),
 *   r = node load, release block (dx/ax + 2 + ss:&obj, add sp,6,
 *   pop ax, pop dx), tally += 4, park restore `8b 46 d0 / 36 a3 14 00`,
 *   `8d 66 fe / 1f / 5d / 4d / cb`.
 * - Z2/Z3: `0e e8` near calls to Z1 (same-TU law — Z1 first, matching
 *   the target emission order), 6-word blocks closed by add sp,0xc.
 * - OPEN CELLS: the four ladder stores, Z3's &obj-from-ctor-return
 *   commoning, the EH-tail/park class shared with MA18B2.
 */
