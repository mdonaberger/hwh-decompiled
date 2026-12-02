/* nonlocal_jump.h — the lift's non-local jump.
 *
 * Borland C++'s exception runtime transfers control into a catch block
 * with a stack switch followed by a far return: it restores the catcher's
 * SP and BP from the frame it found, pushes the catch block's address and
 * executes RETF. In a lifted function that RETF can only be a C `return`,
 * so the jump target was lost and control fell back into the thrower — the
 * runtime then took the exception as uncaught and aborted ("Program
 * Aborted" on every version-100 play: its file factory throws on purpose,
 * and "Whoops! This show was created using the orig..." is what the stock
 * shows once the throw reaches its catch frame).
 *
 * The mechanism: every lifted function takes a host jump point at entry
 * (RECOMP_JUMP_POINT, written after RECOMP_ENTER by
 * tools/lift/patch_nonlocal_jump.py). A non-local jump finds the innermost
 * live point of a function entered above the switched frame's base — the
 * function that owns the catch block — returns to it, and from there runs
 * the catch block's own lifted entry. When that entry returns, the owning
 * function returns, exactly as it would have after the catch block ran its
 * course. Every lifted frame between the thrower and that function is
 * abandoned on the host, as the stack switch abandons the guest frames;
 * all guest state lives in the CPU, which the runtime has already switched
 * over.
 *
 * A point is live exactly while the function that took it has not
 * returned. That is read, not inferred: the function keeps a token in its
 * own frame stamped with the point's generation, and a point whose token
 * no longer reads back its generation is a leftover. (Frame addresses
 * cannot decide it: the engine calls many guest functions from one
 * dispatcher site, so a dead point in a reused slot reads as live.)
 *
 * The saved host contexts live in this unit's table, not on the C stack
 * (the lift recurses deep), and they are taken by a leaf routine in
 * assembly: a C setjmp makes the compiler mark the function as returning
 * twice and spill every callee-saved register, which grew each of the
 * engine's lifted frames by a hundred bytes and overflowed the host
 * stack. */
#ifndef HWH_NONLOCAL_JUMP_H
#define HWH_NONLOCAL_JUMP_H

#include <stdint.h>
#include "cpu.h"

#ifdef _WIN32
typedef struct { uint64_t r[32]; } recomp_jump_ctx;
#else
typedef struct { uint64_t r[21]; } recomp_jump_ctx;
#endif

/* Takes the point for the function entering, with `tok` a variable in that
 * function's frame: the token is the function's own and outlives the call.
 * Returns the point's generation for the function to store in its token,
 * or 0 when the table is full and no point was taken. The caller then
 * stores the generation and calls recomp_jump_save on the context
 * recomp_jump_env() returns. */
uint64_t recomp_jump_push(CPU *cpu, uint64_t *tok);
recomp_jump_ctx *recomp_jump_env(void);

/* Saves the caller's registers, return address and stack position in the
 * context and returns 0. recomp_jump_restore returns to that point with
 * every register as it was, and returns the value given (never 0). */
int  recomp_jump_save(recomp_jump_ctx *ctx);
void recomp_jump_restore(recomp_jump_ctx *ctx, int value);

/* Called by a lifted function just before it transfers to another by a
 * guest jump, as a tail call: the function is giving up its frame to the
 * block it jumps to. The point it took is passed on, so that the block
 * entered still counts as entered where this function was and goes on
 * owning the same try frame. (tools/lift/patch_tail_jumps.py writes these
 * calls: the lift runs each guest basic block as a host call, and only a
 * real tail call keeps a guest loop from nesting on the host stack.) */
void recomp_jump_handoff(void);

/* Arrived here by a jump: run the catch block's lifted entry in this
 * function's frame. The caller then returns from its function. */
void recomp_jump_resume(CPU *cpu);

/* The RETF at the end of a lifted stack switch: pops the target from the
 * (already switched) guest stack and transfers to it. */
void recomp_nonlocal_jump(CPU *cpu);

/* The token is a local of the function taking the point. Its address is
 * passed out, so the compiler keeps it in the frame for good. */
#define RECOMP_JUMP_POINT(cpu) \
    uint64_t hwh_jump_token_ = 0, *hwh_jump_token_p_ = &hwh_jump_token_; \
    if ((*hwh_jump_token_p_ = recomp_jump_push((cpu), hwh_jump_token_p_)) == 0) { } \
    else if (recomp_jump_save(recomp_jump_env())) { recomp_jump_resume(cpu); return; }

#endif
