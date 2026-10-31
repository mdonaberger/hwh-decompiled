/*
 * MID12DA.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-D draft — MenuId @ 10d0:12da (FUN_10d0_12da)
 *
 *   span [0x12da,0x131f)  69 B  (retf at 0x131e; 0x131f..0x1594 unnamed)
 *   pilot:  src/sprite/actor_manager.cpp:1053-1060
 *   decomp: decomp/main16_raw.c:17491-17503 (FUN_10d0_12da, __cdecl16far)
 *   bytes:  /tmp/main16_seg27.bin 0x12da..0x131e (prologue..retf)
 *
 * One function + its extern surface. Every adaptation vs the pilot is
 * evidence-cited (see DRAFT-10d0.md). -D_WINDOWS stays in the tuple for
 * provenance; minimal local typedefs instead of windows.h.
 *
 * FLAG (bytes win, signedness): the bytes at 0x12ef-0x12f7 show
 *   mov ax, es:[bx+8]     (16-bit load at +8)
 *   mov bx, 0x64          (100)
 *   cdq                   (sign-extend ax to dx:ax)
 *   idiv bx               (SIGNED 16-bit div by 100)
 * i.e. the +8 value is a SIGNED 16-bit int. The decomp (17502) writes
 * `*(int *)((int)param_1 + 8) / 100` — a 32-bit load, which is Ghidra
 * over-representing the 16-bit load. The pilot's `*(int far *)` is
 * also a 32-bit render; the bytes prove 16-bit. THE BYTES WIN: the
 * first term is a SIGNED 16-bit load (SHORT).
 *
 * The second term (0x1306-0x130a): `mov dx, es:[bx+0x1e]` (16-bit load
 * at +0x1e) then `imul dx, dx, 0x64` (UNSIGNED 16-bit multiply by 100).
 * The decomp writes `*(int *)((int)param_1 + 0x1e) * 100` — again a
 * 32-bit load; the bytes prove 16-bit. THE BYTES WIN: the second term
 * is an UNSIGNED 16-bit load (WORD).
 *
 * The formula: (signed-word@+8 / 100) * 1000 + (word@+0x1e) * 100 + 6.
 * The *1000 is `imul ax, ax, 0x3e8` (16-bit). The final +6 is a 16-bit
 * add. The return is a WORD (the decomp's `int` is the Ghidra
 * over-representation). The pilot's `int far` is a discrepancy — the
 * bytes win on both the word width and the signedness.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
typedef short          SHORT;          /* signed 16-bit */

typedef struct {
    WORD tag;        /* +0x00 */
    WORD methodOff;  /* +0x02 */
    BYTE _04[0x14];
    WORD tag2;       /* +0x18 */
    WORD methodOff2; /* +0x1a */
    BYTE _1c[0x28];
    WORD thingOff;   /* +0x44 */
    WORD thingSeg;   /* +0x46 */
    WORD w48;        /* +0x48 */
} MenuEntryNode;
typedef MenuEntryNode far *ENTRYNODE;

/* MenuId @ 10d0:12da (FUN_10d0_12da) — the menu id formula:
 *   (signed-word@+8 / 100) * 1000 + (word@+0x1e) * 100 + 6.
 * The signed div (cdq; idiv) and the 16-bit loads are proven by the
 * bytes. ROUND-1 FIX (appc 2026-10-20): the target spills the quotient
 * and the result through TWO word locals ([bp-4], [bp-6]; locals=4,
 * lea sp,[bp-2] epilogue) — render the intermediates as locals.
 *
 * ROUND-4 (seg27-finish 2026-10-20), NEW-1 ROOT CAUSE: BCC 4.52's
 * frame-release form is a TU-GLOBAL mode. `lea sp,[bp-2]` +
 * per-return inline epilogues is the mode once ANY function of the
 * translation unit has >8 B of locals or stack drift (corpus law: 4 B
 * solo -> pop cx;pop cx [this file's 68 B module], 12/16 B -> lea
 * [POP1AE2/MF1CE0]; MID12DA itself has 4 B locals and ZERO drift
 * possible — its 90.32% module is byte-identical except the epilogue —
 * so the target's `mov ax,[bp-6]; lea sp,[bp-2]` (0x1315-0x131a) can
 * ONLY be TU inheritance). The target's unit = {MID12DA, Z1, Z2, Z3}:
 * MenuId's retf is IMMEDIATELY followed by the unit's module-level EH
 * block [0x131f,0x1380) and MenuEntryInit (0x1380, frame 0x2e); Z2/Z3
 * near-call Z1 (0x1495/0x1554). LANDED: this file is now #included by
 * src2/app/MEI1380.CPP (the zone-A TU draft) — compile MenuId's score
 * from the MEI1380 module. */
WORD far MenuId(ENTRYNODE node)
{
    SHORT div;
    SHORT id;

    div = *(SHORT far *)((char far *)node + 8) / 100;
    id = (SHORT)(div * 1000
                 + (*(WORD far *)((char far *)node + 0x1e)) * 100 + 6);
    return id;
}
