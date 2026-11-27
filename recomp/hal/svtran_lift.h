/* svtran_lift.h — svtran.dll lifted beside the game (tools/svtran_lift.sh).
 *
 * The app's own lift numbers its segments 1..103 and cannot be regenerated
 * without losing the probes its tree carries, so the SoftVoice translator is
 * lifted on its own and rebased onto selectors of its own
 * (tools/svtran_rebase.py): its image, sources (svt_segNNN_XXXX) and runtime
 * headers live in work/svtran_lift, which the arm64 build compiles.
 *
 * SVTRAN_SEL_BASE is that rebase; the generated mem_layout.h carries the same
 * number as RECOMP_SEL_BASE and svtran_lift.c refuses to build on a mismatch. */
#ifndef RECOMP_SVTRAN_LIFT_H
#define RECOMP_SVTRAN_LIFT_H
#include <stdint.h>
#include "cpu.h"

#ifndef SVTRAN_SEL_BASE
#define SVTRAN_SEL_BASE 0x2000
#endif

/* svtran.dll has 31 segments; the lifted code resolves its own indirect
 * calls through its own dispatch table (_dispatch.c). */
#define SVTRAN_NUM_SEG 31
int svtran_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);

/* SVTextToPhon@24: a movable entry of segment 1 (NE entry table). */
#define SVTRAN_TEXT_TO_PHON 0x1B30

/* Load the translator's image into the runtime heap, on its selectors, and
 * run its entry point as hal_boot_modules runs a DLL's. 0 once it is up
 * (the call is then a no-op), -1 if the image does not fit or its init
 * answers 0. */
int svtran_boot(void);

/* The translator's local heap — the heap+stack tail of its auto data
 * segment: 1 and the range in ds when ds is its DGROUP, else 0. */
int svtran_local_heap(uint16_t ds, uint16_t *lo, uint16_t *hi);

/* SVTextToPhon(DWORD handle, DWORD language, LPSTR buf, DWORD size, LPSTR
 * text) on the frame the guest built at SS:SP (the far return at SP, the
 * arguments above it). The lifted function answers in AX (DX) and writes
 * buf, as the DLL does; the guest's frame is left for the caller to pop.
 * -1 before svtran_boot() has run. */
int svtran_text_to_phon(CPU *cpu);

#endif /* RECOMP_SVTRAN_LIFT_H */
