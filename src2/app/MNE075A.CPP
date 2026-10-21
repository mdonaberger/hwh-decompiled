/*
 * MNE075A.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuEntryFromItem @ 10d0:075a (FUN_10d0_075a)
 *
 *   span [0x075a,0x07e5)  139 B  (retf at 0x07e4; 0x07e5..0x0c6a is the
 *                                unnamed MenuEntryDtor family code)
 *   pilot:  src/sprite/actor_manager.cpp:1008-1028
 *   decomp: decomp/main16_raw.c:17413-17446 (FUN_10d0_075a, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x075a..0x07e4 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 */

#include <stddef.h>                     /* NULL */
#include <dos.h>                        /* FP_OFF, FP_SEG */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The menu-entry node, 0x4a bytes — layout pinned by the decoded laws
 * (seg10d0.rs; the pilot's ActorToken-family evidence). Guarded so the
 * merged TU (GA04C4.CPP includes this file AFTER its folded
 * MenuEntryCtor) keeps exactly one definition while this file still
 * compiles standalone (cutover-prep 2026-10-21). */
#ifndef MENU_ENTRY_NODE_DEFINED
#define MENU_ENTRY_NODE_DEFINED
typedef struct {
    WORD tag;        /* +0x00 = 0xddc */
    WORD methodOff;  /* +0x02 FP_OFF of the menu method table (10d0:0dd4) */
    BYTE _04[0x14];  /* +0x04..+0x17 base-ctor business */
    WORD tag2;       /* +0x18 = 0xe38 */
    WORD methodOff2; /* +0x1a same method table */
    BYTE _1c[0x28];  /* +0x1c..+0x43 */
    WORD thingOff;   /* +0x44 the thing far pointer (EntryBaseCtor stores it) */
    WORD thingSeg;   /* +0x46 */
    WORD w48;        /* +0x48 the extra word */
} MenuEntryNode;
typedef MenuEntryNode far *ENTRYNODE;
#endif                              /* MENU_ENTRY_NODE_DEFINED */

#define MENU_ENTRY_SIZE 0x4a
#define MENU_ENTRY_TAG  0xddc
#define MENU_ENTRY_TAG2 0xe38

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far * far FarAlloc(WORD cb);                 /* FUN_1000_402a */
extern void far EntryBaseCtor(WORD nodeOff, WORD nodeSeg,
                              WORD thingOff, WORD thingSeg,
                              WORD what, LONG colorIdx); /* FUN_1040_09ac */
extern int  far ColorIndex(void);                        /* FUN_10d0_0cc2,
                             same segment but called FAR (push cs; call),
                             SIGNED int (the (long) widening is a cwde) */
extern WORD far MenuMethods[];                           /* 10d0:0x0dd4 */

/* MenuEntryFromItem @ 10d0:075a (FUN_10d0_075a) — menu-entry node from
 * an existing item: the thing far comes from item+0x44/+0x46 (the bytes
 * push es:[item+0x46] then es:[item+0x44] into EntryBaseCtor's 3/4th
 * args) and +0x48 from item+0x48. (the census's "load sprite resource"
 * label was wrong.) The tag/method stores are written in BYTE order
 * (method word first, tag second) — 0x07ad method -> 0x07b3 tag,
 * 0x07bb method2 -> 0x07c1 tag2. */
ENTRYNODE far MenuEntryFromItem(ENTRYNODE node, ENTRYNODE item)
{
    if (node == NULL) {
        if ((node = (ENTRYNODE)FarAlloc(MENU_ENTRY_SIZE)) == NULL)
            goto done;                    /* the failed-alloc arm */
    }
    EntryBaseCtor(FP_OFF(node), FP_SEG(node),
                  item->thingOff, item->thingSeg, 4, (LONG)ColorIndex());
    node->methodOff  = FP_OFF(MenuMethods);
    node->tag        = MENU_ENTRY_TAG;
    node->methodOff2 = FP_OFF(MenuMethods);
    node->tag2       = MENU_ENTRY_TAG2;
    node->w48        = item->w48;
done:
    (*(long near *)0x10) += 1;            /* the module live-object count
                                             at DGROUP:0x10 — near-cast,
                                             hard offset, ss-relative */
    return node;
}
