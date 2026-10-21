/*
 * MM1A68.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuMode @ 10d0:1a68 (FUN_10d0_1a68)
 *
 *   span [0x1a68,0x1ae2)  122 B
 *   pilot:  src/sprite/actor_manager.cpp:1176-1192
 *   decomp: decomp/main16_raw.c:17743-17773 (FUN_10d0_1a68, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1a68..0x1ae1 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * CLEAN: the bytes show the latch logic exactly as the pilot renders it:
 *   - gate: popupId != 0:0, else skip to the mode store.
 *   - if mode != 0 AND node->mode == 0: lcall es:[bx+0x238] (SHOW).
 *   - if node->mode != 0 AND mode == 0: lcall es:[bx+0x23c] (HIDE).
 *   - store mode byte at +0x04.
 * The 0x238 = SHOW, 0x23c = HIDE slots are consistent with PopupCommit
 * (step 5: mode==0 -> 0x23c HIDE). The pilot matches the bytes.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 */
    BYTE mode;       /* +0x04 */
    WORD dataOff;    /* +0x05 */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 */
    BYTE _0d[8];     /* +0x0d..+0x14 — ROUND-1 FIX (appc 2026-10-20):
                         8 bytes sit between count and popupId; the
                         target stores +0x15/+0x21/+0x23/+0x27, all +8
                         over the draft layout (constant displacement
                         deltas in PSR1698/MTL1A18/SC1D7B round 1) */
    LONG popupId;    /* +0x15 (off low, seg high) — ROUND-5 (app-compile3
                         2026-10-20): LONG member — target arms push
                         `les; push [0x17]; push [0x15]`; the round-4
                         pointer-cast render push-dword'ed (86.54%,
                         and BCC also eliminated the else-if's
                         redundant `mode != 0` re-test, which the
                         target keeps at 0x1ab7 — the arms are TWO
                         separate ifs, not else-if). */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* the popup API table pointer: DGROUP:0x4f0c holds a far pointer to
 * the engine's API vtable; the calls dispatch through it
 * (les bx,[0x4f0c]; lcall es:[bx+slot]). ROUND-1 FIX (appc 2026-10-20):
 * the draft's plain extern far calls never matched — the target
 * dispatches through this table.
 * ROUND-4 (seg27-finish 2026-10-20): the id is ONE LONG argument —
 * the target's arg block is ONE les (0x1a94/0x1abd) serving both
 * pushes (seg [0x17] first, off [0x15] second = the dword pushed
 * high-word-first). Prototype (LONG popupId); add sp,4 = 2 words ✓. */
typedef struct {
    BYTE _00[0x238];
    void (far *Show)(LONG popupId);                      /* +0x238 — ROUND-6
                                                 (app-compile3): the target's
                                                 id arg is the C-front-end
                                                 word-pair marshal; C++ spells
                                                 all push-dword. Compile as
                                                 .C. */
    void (far *Hide)(LONG popupId);                      /* +0x23c — ROUND-6: see
                                                 Show */
} APIVTBL;
#define APIV (*(APIVTBL far * near *)0x4f0c)

/* MenuMode @ 10d0:1a68 (FUN_10d0_1a68) — THE LATCH: writes the mode
 * byte +4 and, on the arms, SHOW (+0x238) / HIDE (+0x23c) with the
 * cached id — the only two show/hide slots the whole editor family
 * uses (w60-popup §3.4; the census had no entry; map menu_mode_1a68).
 * ROUND-1 FIX: the target's branch tree is the plain if/else-if form
 * (cmp mode; je else-side; cmp node->mode; jne else-side; SHOW; jmp
 * end; else-side: cmp node->mode; je end; cmp mode; jne end; HIDE)
 * — the draft's `||`/`&&` fusion compiled to a different jump graph.
 *popupId tests/sets now ride the +8-corrected layout.
 * ROUND-4 (seg27-finish 2026-10-20):
 * - the id args ride as ONE LONG (see the APIVTBL note).
 * - NEW-2: the target keeps PER-ARM cleanups (`add sp,4` at 0x1aa8
 *   after Show AND 0x1ad1 after Hide — each statement cleans its own
 *   args); the -O subsumption pass merged them in our module. Also:
 *   the target saves NO si (no `push si` in [0x1a68,0x1ae2)) — if the
 *   window still allocates si for the latch, check the render's
 *   register pressure; nothing in this source names a register var.
 * - the final store `mov al,[bp+0xa]; mov es:[bx+4],al` (0x1ad7-0x1ada)
 *   reads the mode PARAM byte directly — no spilling. */
void far MenuMode(POSENODE node, BYTE mode)
{
    if (node->popupId != 0) {
        if (mode != 0) {
            if (node->mode == 0)
                APIV->Show(node->popupId);
        }
        if (mode == 0) {
            if (node->mode != 0)
                APIV->Hide(node->popupId);
        }
    }
    node->mode = mode;
}
