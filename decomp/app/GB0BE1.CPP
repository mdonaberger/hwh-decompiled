/*
 * LANDED-BY-TASM (2026-10-22, session 11): this fn's production path
 * is src2/skel27/GB0BE1T.ASM (the -3 codegen classes authored).
 * This file stays as the derivation record ONLY; it retired from
 * the S27CA compile tuple. See ladder-cells-4-7-2026-10-22.md.
 * GB0BE1.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the popup remove dispatch
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — menu method-table entry [0x0e1c] cell points
 * HERE (fixup 0x0e1c FAR -> s27:0x0be1).
 *
 *   span [0x0be1,0x0c18)   55 B  (retf at 0x0c17)
 *   decomp: no FUN_10d0_ body — capstone byte-walk.
 *   EH: NONE — frame 0, no registration.
 *   APIV: reads the DGROUP vtable pair ds:[0x4f50]/[0x4f52] (NOT the
 *   [0x4f0c] APIVTBL — a SECOND table pointer; near-abs cells, zero
 *   fixups) and calls seg45:0x09a8 DIRECTLY (far call with a fixup, not
 *   a vtbl-slot dispatch — the slot is a plain cross-module call).
 *
 * CALLEES: seg45:0x09a8 PopupRemove45 (0x0c0d, add sp,0xa = 5 words:
 * vtbl far (2) + thing far (2) + w48 (1)).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* the node surface (the MenuEntryNode +0x44/+0x46/+0x48 fields — the
 * MTC0C6A.CPP ROUND-5 layout: thing as a LONG member, w48 word) */
typedef struct {
    BYTE _00[0x44];
    LONG thing;        /* +0x44 (off low, seg high) */
    WORD w48;          /* +0x48 */
} MENUENTRYNODE;
typedef MENUENTRYNODE far *ENTRYNODE;

extern void far PopupRemove45(void far *vtbl, LONG thing, WORD w48);
                             /* seg45:0x09a8 (fix 0x0c0d) */

/* the second vtable pointer — DGROUP:0x4f50 (dword). Rendered as the
 * near-abs idiom (zero fixups), the APIV precedent (POP1AE2.CPP). */
#define VTB2  (*(void far * near *)0x4f50)

/* GB0BE1 @ 10d0:0be1 — the single dispatch. Byte walk:
 *   mov ax,DGROUP (fix 0x0be2) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x0bee)
 *   push es:[bx+0x48] 0x0bf5 (les [bp+6] 0x0bf2)   — w48 (first pushed)
 *   push es:[bx+0x46] 0x0bfc (les [bp+6] 0x0bf9)   — thing seg
 *   push es:[bx+0x44] 0x0c00                        — thing off (top)
 *   push word [0x4f52] 0x0c04                       — vtbl seg
 *   push word [0x4f50] 0x0c08                       — vtbl off (top)
 *   lcall seg45:0x9a8 0x0c0d; add sp,0xa 0x0c11
 *   pop ds / pop bp / dec bp / retf 0x0c14-0x0c17
 * (arg order: (vtbl, thing, w48) — vtbl LAST-pushed = FIRST arg)
 */
void far MenuEntryUnlink(ENTRYNODE node)
{
    PopupRemove45(VTB2, node->thing, node->w48);
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 55 B; the five-push block order w48, thing.seg, thing.off, vtbl.seg,
 *   vtbl.off (0x0bf5..0x0c08); add sp,0xa @0x0c11; the [0x4f50/0x4f52]
 *   cells carry NO fixups (near-abs ds).
 */
