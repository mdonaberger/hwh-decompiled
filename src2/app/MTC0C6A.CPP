/*
 * MTC0C6A.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 *
 * LANDED-BY-TASM (session 13): retired from the band link by
 * src2/skel27/MTC0C6AT.ASM (88 B; predictor 0 hard diffs, 3/3 record
 * sites). Classes closed: the fused-dword push (66 26 ff 77 44 -> two
 * word pushes) and the lea-sp,[bp-2] epilogue. See
 * src2/target/ord27-residuals-2026-10-22.md.
 * Phase-D draft — EntryMatches @ 10d0:0c6a (FUN_10d0_0c6a)
 *
 *   span [0x0c6a,0x0cc2)  88 B   (retf at 0x0cc1)
 *   pilot:  src/sprite/actor_manager.cpp:1030-1044
 *   decomp: decomp/main16_raw.c:17450-17473 (FUN_10d0_0c6a, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x0c6a..0x0cc1 (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG (bytes win, 0bb1 arg count): the call at 0x0c7f-0x0c8a pushes
 * THREE words before the lcall, in order (first pushed = deepest =
 * last arg):
 *   push es:[bx+0x48]   (the node's w48 word)
 *   push es:[bx+0x46]   (the thing segment)
 *   push es:[bx+0x44]   (the thing offset, top of stack = first arg)
 * i.e. arg order (first->last): thingOff, thingSeg, w48. The decomp
 * (17465) underreports the call as `FUN_1058_0bb1(thingOff, thingSeg)`
 * (2 words) — it DROPS the w48 third arg. The pilot's
 * `EntryBoundedGet(..., w)` uses w (param_2) as the index; the bytes
 * show the index is node->w48, NOT the param_2 w. THE BYTES WIN: the
 * 0bb1 call is a 3-word call (thingOff, thingSeg, node->w48), and the
 * comparison is against the 0bb1 return (a dword, per the decomp's
 * `CONCAT22(in_DX, uVar1)` and the bytes' `cmp eax, [bp-6]` where
 * [bp-6] is the full 0bb1 return).
 *
 * The comparison shape (bytes at 0x0c9f-0x0cb2):
 *   mov eax, es:[bx+0x44]     (the thing far, as a dword)
 *   cmp eax, [bp+0xe]         (param_3 = the expected thing dword)
 *   jne -> 0
 *   mov eax, [bp+0xa]         (param_2 = the expected index dword)
 *   cmp eax, [bp-6]           (the 0bb1 return, as a dword)
 *   jne -> 0
 * i.e. `thing == param_3 AND index == 0bb1return`, both as dword
 * compares. The pilot's `w == got` (word compare) is the clean render;
 * the bytes compare the full dword. FLAG: word vs dword compare —
 * the pilot's word form is the canonical render; the bytes show a
 * dword compare (the high word is the 0bb1 return's segment).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

typedef struct {
    WORD tag;        /* +0x00 */
    WORD methodOff;  /* +0x02 */
    BYTE _04[0x14];
    WORD tag2;       /* +0x18 */
    WORD methodOff2; /* +0x1a */
    BYTE _1c[0x28];
    LONG thing;      /* +0x44 (off low, seg high) — ROUND-5 (app-compile3
                         2026-10-20): the field is a LONG member, not a
                         word pair. The target's call block is
                         les; push [0x48]; les; push [0x46]; push [0x44]
                         — TWO les + three WORD pushes. The round-4
                         pointer-cast render `*(long far *)&node->thingOff`
                         compiled to ONE les + a 386 `66 ff 77 44`
                         push-dword (84 B module, 81.94%) — the cast form
                         is the wrong spelling. A plain LONG member read
                         re-les per argument (BCC does not common es:bx
                         across arguments), which is exactly the target
                         shape. */
    WORD w48;        /* +0x48 */
} MenuEntryNode;
typedef MenuEntryNode far *ENTRYNODE;

/* the 0bb1 bounded get — ROUND-4 FIX (seg27-finish 2026-10-20): the
 * bytes at 0x0c74-0x0c93 push SIX words in the order idx, then the
 * thing PAIR as one dword (high word [+0x46] first, low [+0x44]
 * second), with ONE les for the dword read (0x0c7c les serves both
 * pushes at 0x0c83/0x0c8a). That is a (LONG thing, WORD idx) call —
 * the dword argument evaluates `*(long far *)&node->thingOff` in one
 * expression. The old 3-word render pushed three separate words with a
 * les each (the round-1 "extra-les" div). add sp,6 = 3 words ✓. The
 * decomp's `FUN_1058_0bb1(thingOff, thingSeg)` dropped the idx word
 * entirely (the round-1 FLAG below). The return is a dword
 * (offset:segment, CONCAT22 per the decomp). */
extern LONG far EntryBoundedGet(LONG thing, WORD idx);
                             /* FUN_1058_0bb1 — ROUND-6 (app-compile3 2026-10-20): the
                              * target's call block `les; push [0x48]; les; push
                              * [0x46]; push [0x44]` (two les + WORD pushes) is the
                              * C-FRONT-END marshal. BCC 4.52 C++ (-xc/.CPP) pushes
                              * the long arg as a 386 `66 ff 77 44` push-dword with
                              * ONE commoned les in EVERY spelling tried: prototyped
                              * (W1), pointer-cast (r4), LONG member (W2), unprototyped
                              * () (W3: C++ rejects extra args) and (...) (W4:
                              * byte-identical to prototyped). The .CPP-vs-.C split
                              * (compile this file as C: 84 B -> 88 B expected) is the
                              * recorded next-window lever; W5's C-mode boot errored
                              * on (...) before the marshal could be measured.) */
                             /* FUN_1058_0bb1 — ROUND-6 (app-compile3 W3):
                              * UNPROTOTYPED (K&R) declaration. The
                              * target's call block is `les; push [0x48];
                              * les; push [0x46]; push [0x44]` — TWO les
                              * + word pushes: the old-ABI marshal (longs
                              * as two word pushes, one les per argument,
                              * no cross-argument CSE). The prototyped
                              * (LONG, WORD) marshal emits one commoned
                              * les + a 386 push-dword (W1/W2: 84 B,
                              * 81.94%). add sp,6 = 3 words unchanged. */

/* EntryMatches @ 10d0:0c6a (FUN_10d0_0c6a) — entry matches: fetch
 * through the node's thing far (the 0bb1 call takes the thing PAIR as
 * ONE LONG expression + node->w48 as the index) and compare both the
 * thing (as a dword) and the fetched index.
 *
 * ROUND-4 (seg27-finish 2026-10-20), NEW-1: the target's epilogue is
 * `lea sp,[bp-2]` (0x0cbb) — the TU-global frame-release mode (lea
 * + per-return inline epilogues), not reachable in this file's solo TU
 * (4 B of locals compiles to pop cx;pop cx). The target's TU-mates are
 * the [0x0cda,0x12da) run — ?fn0cda (frame 0xc, drift, lea tail at
 * 0x0dcd) and the frame-0x2e fns 0x0e90/0x0f62/0x1021 — the eventual
 * TU file for that run must #include this one (or define it) to land
 * the mode. NOT paired into MEI1380.CPP: the target link order puts
 * MCI0CC2..?fn12ae between MTC0C6A and MID12DA, so sharing MID12DA's
 * new unit would misplace the module.
 *
 * The merged-return tail itself (mov ax,1 / jmp / xor ax,ax / shared
 * release, 0x0cb4-0x0cbd) is the NATURAL if/else join — the target
 * keeps it (this is not a NEW-2 subsumption cell). */
WORD far EntryMatches(ENTRYNODE node, LONG index, LONG thing)
{
    LONG got;

    got = EntryBoundedGet(node->thing, node->w48);
    if (node->thing == thing && index == got)
        return 1;
    return 0;
}
