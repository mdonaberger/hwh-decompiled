/*
 * G27B06D8.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the G27B module
 * Hollywood High (1996) by Theatrix Interactive
 *
 * T1 render (eh-td-decision 2026-10-21 §5 G1-1; eh-mach2 §5 ticket 1;
 * t1-t4-staging-2026-10-22): the census zone [0x06d8,0x075a) — the
 * menu-entry node ctor as its OWN TU at the pinned RSP position
 * (between GA04C4.OBJ and GB07E5.OBJ — the target's module order:
 *   GA04C4 chunk-1 [047c,06d8) | THIS [06d8,075a) | MNE075A [075a,07e5)
 *   | GB07E5 [07e5,084d) | GA04C4 chunk-2 [084d,0be1)  ).
 *
 * Provenance: the phase-3 viability probe src2/viab/ACTR10D0.CPP's body
 * (133-B render, 94.44% hard, public @MenuEntryCtor$qn13MenuEntryNodeususus
 * proven) — un-folded from GA04C4.CPP (cutover-prep's fold held it
 * between the Z-triple and the MNE075A include) per the eh-td G1 recipe.
 *
 * THREE source corrections vs the probe body, each a landed law:
 *   1. the two tag/method-table store PAIRS via the address-constant
 *      far*-store idiom (GB07E5's landed [2]/[25] spellings, ext27a-
 *      decision §7 row 2; the ZUM proof cand 0x1033-0x1041): renders
 *        les bx,[bp+6]
 *        mov es:[bx+2], 0000   ; + ADDITIVE OFFSET record -> &table
 *        mov es:[bx],   <lit>  ; = FP_OFF(&MenuEntryMethods[k])
 *      i.e. the target bytes 0x0723-0x0730 / 0x0731-0x073f verbatim
 *      (3 les, method word first) AND the 2 additive (0x04) OFFSET
 *      records at the 0x072a/0x0738-class sites (ext27a §7 row 4:
 *      target cells 0x0dd4 x2, image 0000). The tag values ride the
 *      index: with `void far * far MenuEntryMethods[]' (4-B elements)
 *      [2] = base+8 = 0x0ddc (tag) and [25] = base+100 = 0x0e38 (tag2)
 *      at target placement.
 *   2. the live-object count via `long __ss *' (converge-loop §72:
 *      emits the target's 66 36 ss:-override) — 66 36 ff 06 10 00.
 *   3. declaration shapes verbatim from the probe (the mangled public,
 *      the cwde widening `66 98' of (LONG)ColorIndex(), the dword null
 *      test, the FarAlloc/EntryBaseCtor push blocks).
 *
 * Residual -2 B (named, not source-fixable): the 1-word cdecl cleanup
 * `59' pop cx vs the target's `83 c4 02' add sp,2 — a BCC 4.52-vs-1995
 * codegen class, 11 mirrored sites band-wide (0x06f7 here; closes at
 * B3/BC5 per eh-td §1.4, or a tuple -O A/B if M1 finds it).
 *
 * Predicted render (t1-t4-staging-2026-10-22 §2): 128 B SEG27 content,
 * frame 0 (xor ax,ax), records: 1 OFFSET DGROUP (b8 imm) + 1 POINTER
 * CRT (chkstk) + 1 POINTER seg1 (FarAlloc) + 1 POINTER seg1/9-class
 * (EntryBaseCtor) + 2 OFFSET SELF additive (the stamps). ColorIndex's
 * lcall resolves same-segment at link (90 0e e8 rel16 rewrite, 5 B,
 * record dropped — the standing masked class, REBUILD session-5).
 * TU: unarmed (no trio, no EH block in the target zone — verified:
 * the 130-B walk has no b8ffff/bbffff/9a registration).
 */


#include <stddef.h>                     /* NULL */
#include <dos.h>                        /* FP_OFF, FP_SEG */
/* host-parse spellings (GA04C4.CPP precedent, eh-mach 2026-10-21):
   BCC keeps its FP_OFF/FP_SEG macros — the guard makes these visible
   to the mandated g++ host parse only. */
#if !defined(__BORLANDC__)
#define FP_OFF(fp) ((unsigned)(unsigned long)(fp))
#define FP_SEG(fp) ((unsigned)(((unsigned long)(fp) >> 16) & 0xffff))
#endif


typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The menu-entry node, 0x4a bytes — layout pinned by the decoded laws
 * (seg10d0.rs; the pilot's ActorToken-family evidence). Guard-defined:
 * GA04C4.CPP / MNE075A.CPP carry the same guard; this TU is standalone
 * (the un-fold leaves exactly one definition per TU in the link). */
#ifndef MENU_ENTRY_NODE_DEFINED
#define MENU_ENTRY_NODE_DEFINED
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
#endif                              /* MENU_ENTRY_NODE_DEFINED */

#define MENU_ENTRY_SIZE 0x4a

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far * far FarAlloc(WORD cb);                 /* FUN_1000_402a */
extern void far EntryBaseCtor(WORD nodeOff, WORD nodeSeg,
                              WORD thingOff, WORD thingSeg,
                              WORD what, LONG colorIdx); /* FUN_1040_09ac */
extern int  far ColorIndex(void);                        /* FUN_10d0_0cc2,
                             same segment but called FAR; SIGNED int
                             (the (long) widening is a cwde) */
extern void far * far MenuEntryMethods[];                /* 10d0:0x0dd4 —
                             DT27's _MenuEntryMethods public; 4-B
                             elements so [2]/[25] carry the tags */

/* MenuEntryCtor @ 10d0:06d8 (FUN_10d0_06d8) — menu-entry node ctor
 * (0x4a, tags 0x0ddc/0x0e38): FarAlloc when null, EntryBaseCtor (stores
 * the thing far at +0x44), then the tag/method-table words and the
 * +0x48 extra word. Every arm bumps the module live-object count.
 *
 * ADAPTATION LEDGER (vs the probe body, this render):
 *   A1 the two FP_OFF(MenuEntryMethods) statement pairs -> the two
 *      far*-store address-constant statements below (law 1). The tag
 *      constants MENU_ENTRY_TAG/TAG2 retire: they ride [2]/[25]. The
 *      store ORDER stays method-word-first (the idiom emits [bx+2]
 *      before [bx] — the decomp statement order, preserved).
 *   A2 the counter cast near -> __ss (law 2). */
ENTRYNODE far MenuEntryCtor(ENTRYNODE node, WORD thingOff, WORD thingSeg,
                            WORD extra)
{
    if (node == NULL) {
        if ((node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE)) == NULL)
            goto done;                    /* the failed-alloc arm */
    }
    EntryBaseCtor(FP_OFF(node), FP_SEG(node), thingOff, thingSeg, 4,
                  (LONG)ColorIndex());
    *(void far * far *)node =
        (void far *)&MenuEntryMethods[2];
                             /* target 0x0723-0x0730: les; [bx+2]<-0
                              * +ADDITIVE OFFSET(&table); [bx]<-lit
                              * (tag 0x0ddc at target placement) */
    *(void far * far *)((char far *)node + 0x18) =
        (void far *)&MenuEntryMethods[25];
                             /* target 0x0731-0x073f: the +0x18 pair
                              * (tag2 0x0e38 at target placement) */
    node->w48 = extra;                   /* target 0x0740-0x0749 */
done:
    (*(long __ss *)0x10) += 1;           /* 66 36 ff 06 10 00 @0x074a —
                                            the module live-object count
                                            at DGROUP:0x10, ss-relative */
    return node;
}

/* COMPILE-WINDOW ACCEPTANCE (S27CA.RSP app tuple -Vs):
 * - SEG27 content 128 B (130 target - 2 pop-cx class); frame 0.
 * - head b8/45/55 8b ec/1e 8e d8/33 c0/9a(chkstk) = 0x06d8-0x06e9-class.
 * - the FarAlloc block: 6a 4a, 9a, 59 (pop cx — the named residual),
 *   89 56 08, 89 46 06, 0b c2, 74 (je done).
 * - (LONG)ColorIndex(): 66 98 66 50 after the (same-seg-rewritten) call.
 * - THREE les total for the three store pairs (the -6 B vs the probe's
 *   five-les FP_OFF form).
 * - the two additive (0x04) OFFSET records to &_MenuEntryMethods,
 *   image 0000, method-word-first; NO literal 0x0d2x-class immediate
 *   at those cells (ext27a §7 site-level acceptance).
 * - counter 66 36 ff 06 10 00 (the __ss law).
 */
