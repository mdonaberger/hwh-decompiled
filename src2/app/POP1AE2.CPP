/*
 * POP1AE2.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — PopupCommit @ 10d0:1ae2 (FUN_10d0_1ae2)
 *
 *   span [0x1ae2,0x1c36)  340 B  (retf at 0x1c35; early-exit retfs at
 *                                0x1b0e and 0x1b84 are the step-4 arm)
 *   pilot:  src/sprite/actor_manager.cpp:1194-1241
 *   decomp: decomp/main16_raw.c:17775-17927 (FUN_10d0_1ae2, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x1ae2..0x1c35 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG (open question, create packet): the bytes push 10 words for the
 * +0x230 CREATE call:
 *   push 4            (style)
 *   push nodeSeg      node off
 *   push 0xffff       0xffff      (the template pointer — both words are
 *                                 NE reloc placeholders, patched at load)
 *   push 0            0x1fb4 (ds) (the DGROUP help string, 11c0:0x1fb4)
 *   push nodeSeg  nodeOff+0x19   (items = the label block)
 * The decomp (17842-17846) confirms the 0xffff:0xffff template pair as
 * a REAL pushed argument (the "phantom 0x1000 word" the pilot notes).
 * The pilot's 6-arg form collapses it:
 *   ApiPopupCreate(items, 0, help, template, node, 4l)
 * where the `0` is the template SEGMENT (the pilot names the template
 * as 10d0:0x1338 via SEG10D0) and the 0xffff:0xffff reloc pair is
 * rendered as the (seg,off) = (0, 0x1338) pair. THE BYTES WIN on the
 * push shape (5 far-ptr pairs + style = 10 words + 4). The pilot's
 * source form is the canonical render; the template's REAL segment is
 * the NE-patched 0xffff (resolves to the module's own segment 10d0,
 * per the pilot's 10d0:0x1338 cite). The decomp's `1000h` at 17850 is
 * the low word of the 0xffff reloc pair shown as a fixup-masked
 * immediate.
 *
 * Step 4's ReportError string: the bytes push ds (DGROUP) then 0x1fb5
 * (11c0:0x1fb5). The decomp's 17862-17863 confirms the same string
 * ("Can't get popup from engine in PopupMenu::set"). The pilot's 11c0:0x1fb5
 * cite is correct.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
typedef unsigned long  DWORD;

/* the module's own segment number (the create template's NE reloc
 * pair resolves here per the pilot's 10d0:0x1338 cite) */
#define SEG10D0 0x10d0
/* the DGROUP segment number (the help string's segment) */
#define DGROUP_SEG 0x11c0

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
                         2026-10-20): LONG MEMBER. Three round-4 defects
                         fall out of this one spelling: (1) the four
                         APIV arg blocks push `les; push [0x17];
                         push [0x15]` in the target, while the
                         pointer-cast render 386-push-dword'ed; (2) the
                         `register void far *popupId` NEW-4 render SPILLED
                         anyway (+4 B chkstk 0x10 vs 0xc, stores via
                         reload with two extra les) — the straight store
                         of the LONG Create return into the LONG member
                         is the real dx:ax form (les; mov [0x17],dx;
                         mov [0x15],ax, one les, no spill); (3) the loop
                         slots realign (the target's i at [bp-6],
                         ix copy [bp-0xa], e [bp-0xc/-0xe] — the spill
                         slot had shifted them all by one). */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* the popup API table pointer: DGROUP:0x4f0c holds a far pointer to
 * the engine's API vtable; every popup call dispatches through it
 * (les bx,[0x4f0c]; lcall es:[bx+slot]). ROUND-1 FIX (appc 2026-10-20):
 * the draft's plain extern far calls never matched — the target
 * dispatches through this table. Slot offsets are the decoded laws
 * (w60-popup §3.3): CREATE +0x230, DISPOSE +0x234, HIDE +0x23c,
 * ADD ITEM +0x244, COUNT COMMIT +0x250. */
typedef struct {
    BYTE _00[0x230];
    LONG (far *Create)(WORD itemsOff, WORD itemsSeg, WORD extra,
                       char far *help, char far *tpl,
                       WORD nodeOff, WORD nodeSeg, LONG style);
                             /* +0x230 — the 22-byte packet (10 words +
                              dword style): items, WORD 0, help (ds),
                              template (NE reloc pair), node, style.
                              ROUND-4: the word-pair form is byte-safe
                              here (the packet matched r2); the OTHER
                              slots take the id as ONE LONG argument —
                              the target's single-les pair pushes
                              (dword arg, high word first) are the
                              seg27-finish decode (0x1b1d-0x1b29,
                              0x1b99-0x1ba5, 0x1bdb-0x1bf1,
                              0x1c0f-0x1c27) */
    void (far *Dispose)(LONG popupId);
                             /* +0x234 — ROUND-6 (app-compile3 2026-10-20):
                              * the target's id arg = `les; push [0x17];
                              * push [0x15]` — the C-front-end word-pair
                              * marshal; every C++ spelling tried
                              * (prototyped/cast/member/()/...) emits the
                              * 386 push-dword. Compile as .C. */
    BYTE _238[4];
    void (far *Hide)(LONG popupId);
                             /* +0x23c — ROUND-6: see Dispose; .C */
    BYTE _240[4];
    void (far *AddItem)(LONG popupId, WORD itemOff, WORD itemSeg);
                             /* +0x244 — ROUND-6: C-front-end marshal (the
                              * two entry words share ONE les in the
                              * target 0x1bdb-0x1be5); C++ re-les'd under
                              * per-arg casts. .C */
    BYTE _248[8];
    void (far *CountCommit)(LONG popupId, WORD count);
                             /* +0x250 — ROUND-6: C-front-end marshal; .C */
    WORD (far *CommitQuery)(LONG popupId);
                             /* +0x254 — the commit/callback dispatch slot
                              * (cutover-prep 2026-10-21, ticket 3;
                              * GF1DCB 0x1deb: `26 ff 9f 54 02` lcall
                              * es:[bx+0x254]). One LONG in (the popupId,
                              * seg-first word-pair marshal — the ROUND-6
                              * Dispose/Hide/AddItem/CountCommit law),
                              * WORD out = the selection count
                              * (node->selection = count−1, GF1DCB's
                              * `dec ax; mov es:[bx+0x21],ax` at
                              * 0x1df3/0x1df7). GF1DCB.CPP carries the
                              * matching tail-view struct and is the only
                              * caller. */
} APIVTBL;
#define APIV (*(APIVTBL far * near *)0x4f0c)

/* DGROUP strings: the target pushes `ds` then a DGROUP-offset
 * immediate (reloc-masked on the target side), so the help/error
 * strings are near (DGROUP) arrays cast far. ROUND-1 FIX: the draft's
 * (DGROUP_SEG=0x11c0, off) word pairs push an immediate segment —
 * never `push ds`. The template is an extern far object: BOTH words
 * of its address carry NE relocs in the target (0xffff:0xffff
 * placeholders at 0x1b3a/0x1b3d) — the draft's literal 0x1338/0x10d0
 * were plain immediates, a real byte error. */
#ifndef __BORLANDC__
/* host-parse spellings: pointer->unsigned long is a legal conversion;
 * the direct pointer->unsigned cast is not, on the host toolchain */
#define FP_OFF(fp)     ((unsigned)(unsigned long)(fp))
#define FP_SEG(fp)     ((unsigned)(((unsigned long)(fp) >> 16) & 0xffff))
#endif
static char sHelp[] = "";
static char sErr[] = "Can't get popup from engine in PopupMenu::set";
extern char far _ZUMEND[];
                             /* ZUM27's end label = band 0x1338: the
                              * template constant pair home (the
                              * DT27 stand-in retired with this
                              * re-home, cutover-prep sec.6.7); the
                              * TASM public carries the mangled
                              * __ZUMEND spelling this extern emits */

extern void  far   ReportError(char far *msg);
                             /* FUN_1000_4106 — the target pushes ds then
                              * a DGROUP-offset immediate (0x1fb5) */
extern void  far * far RefArrayFetch(void far *list, LONG idx);
                             /* FUN_10b8_0ec1 — ROUND-3 STAGED (appc
                              * 2026-10-20, unverified): far-pointer
                              * arg form (compute-then-push interleave,
                              * same evidence as MF1CE0 0x1d07) */

/* the fetched entry, viewed at its field granularity — ROUND-5
 * (app-compile3 2026-10-20): the target's AddItem block reads the two
 * entry fields with ONE les (0x1bdb les [bp-0xe]; push es:[bx+0xa];
 * push es:[bx+8]) — named member reads of one base; the round-4
 * per-arg `(char far *)e + 8` casts forced a re-les each (two les). */
typedef struct {
    BYTE _00[8];     /* +0x00..+0x07 */
    WORD f8;         /* +0x08 — the entry label word */
    WORD fa;         /* +0x0a */
} FetchedEntry;
typedef FetchedEntry far *FETCED;

/* the create call: 22-byte packet, style dword 4; items = the label
 * block (+0x19); help = sHelp; template = PopupTemplate; node.
 *
 * ROUND-4 (seg27-finish 2026-10-20):
 * - TEMPLATE VERDICT (the ticket's 0x1338 question): POP1AE2 carries
 *   NO EH machinery — no registration trio (no `lcall ___InitExceptBlock`
 *   anywhere in [0x1ae2,0x1c36)), no {6,14} state stores, no park tail.
 *   The pair at 0x1b3a/0x1b3d are `push imm16` into the CREATE packet;
 *   the fixup at 0x1b3b is OFFSET-class (f0=0x02, value 0x1338) and the
 *   one at 0x1b3e is SELECTOR-class (f0=0x05, target seg27 — the same
 *   class as the registration tables' chain words) — together they form
 *   the FAR POINTER seg27:0x1338, i.e. the create template IS the
 *   module's shared EH-context block address (the MA18B2 registration
 *   passes the same 0x1338 as its `mov ax` argument). So: template
 *   argument, NOT a registration — the value just happens to be the
 *   shared block. The round-1 extern-far-object render (both words
 *   NE-relocated) stays byte-correct.
 * - NEW-4 LANDED (render below): the create return is stored STRAIGHT
 *   from dx:ax (0x1b5c-0x1b63: les bx,[bp+6]; mov es:[bx+0x17],dx;
 *   mov es:[bx+0x15],ax) — no spill, no reload. The refuted
 *   `register LONG id;` cost +47 B because BCC assigns register LONGs
 *   to SI:DI (the call-clobbered pair -> save storms). A REGISTER FAR
 *   POINTER lives in dx:ax — the value COMES FROM the call, so nothing
 *   is saved, and FP_SEG/FP_OFF expand to bare dx/ax reads (both are
 *   inline, no calls between the stores). Render: `register void far
 *   *popupId`, store popupSeg then popupId (the target's order).
 * - NEW-2: the target INLINES the epilogue at all FOUR returns
 *   (0x1b08, 0x1b7e, 0x1b85, 0x1c2f — each `lea sp,[bp-2]; pop ds;
 *   pop bp; dec bp; retf`); the -O epilogue-subsumption pass merges
 *   them in our tuple (our 356 B module shares one tail). No source
 *   lever exists for the guard returns — the shared-vs-inline split is
 *   the compiler pass, recorded as the seg-finish NEW-2 root cause
 *   (12 B of locals puts this function in lea mode regardless). */
void far PopupCommit(POSENODE node)
{
    LONG i;
    LONG ix;
    FETCED ent;

    /* ROUND-5: the gate wraps the WHOLE body — the target's second
     * test is `jne` INTO the body (0x1b06), not a second je-to-return;
     * and the early return's epilogue is INLINE (NEW-2, no lever). */
    if (node->labels[2] != 0 && node->labels[3] != 0) {
        if (node->popupId != 0)                            /* 2 */
            APIV->Dispose(node->popupId);
        node->popupId = APIV->Create(                      /* 3 — NEW-4:
                            the LONG member takes the dx:ax return
                            straight (les; mov [0x17],dx; mov
                            [0x15],ax) — the register-far render
                            spilled to a 5th/6th slot instead */
            FP_OFF((char far *)node + 0x19), FP_SEG(node), /* items */
            0,                                             /* extra word */
            (char far *)sHelp,                             /* help (ds) */
            (char far *)_ZUMEND,                           /* template */
            FP_OFF(node), FP_SEG(node), 4);                /* node, style */
        if (node->popupId == 0) {                          /* 4 */
            ReportError((char far *)sErr);
            return;
        }
        if (node->mode == 0)                               /* 5 */
            APIV->Hide(node->popupId);
        for (i = 0; (DWORD)node->count > (DWORD)i; i++) {  /* 6 */
            ix = i;
            ent = (FETCED)RefArrayFetch((char far *)node + 5, ix);
            APIV->AddItem(node->popupId, ent->f8, ent->fa);
        }
        APIV->CountCommit(node->popupId,                   /* 7 */
                          (WORD)(node->selection + 1));
    }
}

/* PopupCommit @ 10d0:1ae2 — the seven steps are rendered above, in
 * the ROUND-1 shapes decoded from 0x1ae2..0x1c35 (see DRAFT-10d0.md
 * for the step list).
 *
 * R4 DISPOSITION (owner-shapes 2026-10-21): the realized module is
 * 317 B vs the 340-B span (-23), decomposed EXACTLY against the
 * SKEL27 OBJ — every remaining cell is TUPLE/STAGING-level, not
 * source-level:
 *   +12  the four APIV id args push `66 26 ff 77 15` dword-pairs where
 *        the target pushes the `les; push [0x17]; push [0x15]` word
 *        pairs — the ROUND-6 .C-marshal verdict (compile this TU as
 *        .C; every C++ spelling emits the 386 dword);
 *   +3   the AddItem entry reads re-les per arg (`les [bp-0xe]` twice
 *        @ obj+0xe5/0xec) where the target reads both members off ONE
 *        les (0x1bdb) — the .C front-end caches es:bx across the arg
 *        list; the ROUND-5 named-member render did NOT fix it in C++
 *        (verified against the realized OBJ this round);
 *   +8   NEW-2 (standing): the target INLINES the epilogue at the
 *        early returns (0x1b08/0x1b7e/0x1b85 — the 1b85 block is a
 *        third, unreferenced copy) keeping the gate branches SHORT
 *        (`74 0a` @ 0x1afc/0x1b06) where our -O merges one tail and
 *        the gate branches go LONG (`0f 84`); no source lever.
 *   (the sHelp/sErr DGROUP offsets 0x0000/0x0001 vs the target's
 *   0x1fb4/0x1fb5 are a DGROUP-layout parity cell, byte divs only.)
 * No source edit changes the -23 this round; the lever is the S27APP
 * staging line (POP1AE2.CPP → .C) + the standing NEW-2 note. */
