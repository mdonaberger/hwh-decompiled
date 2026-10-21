/*
 * ACTR10D0.CPP — MAIN16.DLL seg 10d0, the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 viability probe — ONE function (src2/target/TICKET-phase3-viability.md):
 *
 *   MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8) — menu-entry node ctor,
 *   130 B (0x06d8..0x0759 incl.). Body 1:1 from
 *   decomp/main16_raw.c:17380-17412; authored form from the wave-65
 *   pilot src/sprite/actor_manager.cpp.
 *
 * Everything else is extern surface, declared to the shapes the binary
 * shows. The adaptation ledger (store order, near gLiveObjects, signed
 * ColorIndex, FP_OFF method words) and the flag-variant plan
 * (V1 tuple / V2 +N / V3 +N+3) live in
 * src2/target/phase3-viability-prep.md.
 */

#include <stddef.h>                     /* NULL */
#include <dos.h>                        /* FP_OFF, FP_SEG */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The menu-entry node, 0x4a bytes — layout pinned by the decoded laws
 * (seg10d0.rs; the pilot's ActorToken-family evidence). */
typedef struct {
    WORD tag;        /* +0x00 = 0x0ddc */
    WORD methodOff;  /* +0x02 FP_OFF of the menu method table (10d0:0dd4) */
    BYTE _04[0x14];  /* +0x04..+0x17 base-ctor business */
    WORD tag2;       /* +0x18 = 0x0e38 */
    WORD methodOff2; /* +0x1a same method table */
    BYTE _1c[0x28];  /* +0x1c..+0x43 */
    WORD thingOff;   /* +0x44 the thing far pointer (EntryBaseCtor) */
    WORD thingSeg;   /* +0x46 */
    WORD w48;        /* +0x48 the extra word */
} MenuEntryNode;
typedef MenuEntryNode far *ENTRYNODE;

#define MENU_ENTRY_SIZE 0x4a
#define MENU_ENTRY_TAG  0xddc
#define MENU_ENTRY_TAG2 0xe38

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far * far FarAlloc(WORD cb);                 /* FUN_1000_402a */
extern void far EntryBaseCtor(WORD nodeOff, WORD nodeSeg,
                              WORD thingOff, WORD thingSeg,
                              WORD what, LONG colorIdx); /* FUN_1040_09ac */
extern int  far ColorIndex(void);                        /* FUN_10d0_0cc2,
                             same segment but called FAR; SIGNED int
                             (the (long) widening is a cwde) */
extern WORD far MenuEntryMethods[];                      /* 10d0:0x0dd4 */

/* MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8) — menu-entry node ctor
 * (0x4a, tags 0xddc/0xe38): FarAlloc when null, EntryBaseCtor (stores
 * the thing far at +0x44), then the tag/method-table words and the
 * +0x48 extra word. Every arm bumps the module live-object count.
 * The tag/method stores are written in BYTE order (method word first,
 * tag second) — the decomp statement order; see adaptation 1.
 *
 * NUDGE LEDGER (gen-bake closing iteration, 2026-10-21; base = refined
 * app-band tuple with -Z-):
 *   N1 comma-join (+2 methodOff, +0 tag) into one expression — goal: kill
 *      the extra `les bx,[bp+6]` G6 emits between the pair (target holds
 *      bx across exactly this pair; separate statements reload under -Z-).
 *      Result: NO EFFECT — HJK5 (nudged) _TEXT is byte-identical to GEN6:
 *      still 5 les (extra one between +2/+0). Under -Z-, BCC reloads the
 *      far pointer per store-through regardless of statement grouping.
 *      Target's 4-les shape implies -Z ON with the cache dying at each
 *      FP_OFF evaluation — not reachable by source grouping. */
ENTRYNODE far MenuEntryCtor(ENTRYNODE node, WORD thingOff, WORD thingSeg,
                            WORD extra)
{
    if (node == NULL) {
        if ((node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE)) == NULL)
            goto done;                    /* the failed-alloc arm */
    }
    EntryBaseCtor(FP_OFF(node), FP_SEG(node), thingOff, thingSeg, 4,
                  (LONG)ColorIndex());
    node->methodOff  = FP_OFF(MenuEntryMethods),
    node->tag        = MENU_ENTRY_TAG;    /* NUDGE 1 (2026-10-21, gen-bake):
                        comma-joined so the +2/+0 pair is ONE expression —
                        under -Z- the reload-elimination pass is off and the
                        separate statements made BCC emit an EXTRA
                        `les bx,[bp+6]` between the pair (target holds bx
                        across exactly this pair); one statement may let
                        codegen chain the two es: stores. */
    node->methodOff2 = FP_OFF(MenuEntryMethods);
    node->tag2       = MENU_ENTRY_TAG2;
    node->w48        = extra;
done:
    (*(long near *)0x10) += 1;            /* the module live-object count
                                             at DGROUP:0x10 — near-cast,
                                             hard offset, ss-relative */
    return node;
}
