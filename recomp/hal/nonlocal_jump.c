/* nonlocal_jump.c — the lift's non-local jump (see nonlocal_jump.h). */
#include <dlfcn.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include "nonlocal_jump.h"

int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);   /* _dispatch.c */

/* The caller's context at the call: x19–x28, fp, lr, sp, d8–d15 (21 words).
 * Naked, so x29 and x30 are still the caller's frame pointer and return
 * address, and sp is the caller's own (this ABI keeps the return address
 * in x30, not on the stack): restoring sp and returning lands after the
 * call with the stack as the caller left it. The context is x0, the value
 * x1; a naked function may name registers, nothing else. */
__attribute__((naked)) int recomp_jump_save(recomp_jump_ctx *ctx) {
    __asm__ volatile(
        "mov x16, sp\n"
        "stp x19, x20, [x0, #0]\n"
        "stp x21, x22, [x0, #16]\n"
        "stp x23, x24, [x0, #32]\n"
        "stp x25, x26, [x0, #48]\n"
        "stp x27, x28, [x0, #64]\n"
        "stp x29, x30, [x0, #80]\n"
        "stp d8, d9, [x0, #96]\n"
        "stp d10, d11, [x0, #112]\n"
        "stp d12, d13, [x0, #128]\n"
        "stp d14, d15, [x0, #144]\n"
        "str x16, [x0, #160]\n"
        "mov x0, #0\n"
        "ret\n");
}

__attribute__((naked)) void recomp_jump_restore(recomp_jump_ctx *ctx, int value) {
    __asm__ volatile(
        "ldp x19, x20, [x0, #0]\n"
        "ldp x21, x22, [x0, #16]\n"
        "ldp x23, x24, [x0, #32]\n"
        "ldp x25, x26, [x0, #48]\n"
        "ldp x27, x28, [x0, #64]\n"
        "ldp x29, x30, [x0, #80]\n"
        "ldp d8, d9, [x0, #96]\n"
        "ldp d10, d11, [x0, #112]\n"
        "ldp d12, d13, [x0, #128]\n"
        "ldp d14, d15, [x0, #144]\n"
        "ldr x16, [x0, #160]\n"
        "mov sp, x16\n"
        "mov x0, x1\n"
        "ret\n");
}

/* The engine nests its message loop deeply, and the lift keeps one live
 * point per guest call; a paint loop no longer nests since guest jumps are
 * tail calls (tools/lift/patch_tail_jumps.py). Leftovers of returned
 * excursions pile up under the live points until the table fills and is
 * swept. */
#define RECOMP_JUMP_MAX 65536

/* The jump points, innermost last: the host context saved at the function's
 * entry, the guest stack position at that entry, the function's host frame
 * address, and the token in that frame with the generation it was stamped
 * with.
 *
 * A point is live exactly while the function that took it has not
 * returned, and `here` is the frame address of the function now running
 * (the deepest live one). Neither half of the test is enough alone. The
 * frame chain says which slots are live (every frame on this host keeps
 * its frame pointer, and the chain runs strictly outward), but the engine
 * calls many guest functions from one dispatcher site, so a slot is reused
 * and a dead point in it reads as live. The token says who took a point,
 * but a returned frame is not cleared, so a dead point whose slot nothing
 * has overwritten yet reads as live too. Together: a point is live iff its
 * frame is on the chain above the running function and its token still
 * reads back its generation. Anything deeper than the running function
 * has returned or was abandoned. Generations never repeat, and only the
 * thread whose stack holds a token may read it (another thread's dead
 * frame may be unmapped). */
static struct { recomp_jump_ctx env; uint64_t *tok; uint64_t gen; pthread_t tid; uintptr_t frame; uint16_t ss, sp; } g_pts[RECOMP_JUMP_MAX];
static int g_n;
static uint64_t g_gen;
static uint16_t g_target_cs, g_target_ip;

static unsigned long g_stat_push, g_stat_jump, g_stat_fallback, g_stat_compact;
static int g_stat_full, g_stat_deep, g_stat_depth;   /* the deepest live nesting seen */

/* The live frame addresses at a moment: the chain outward from the frame
 * of the function running, which is the deepest live one. The chain runs
 * strictly outward, so the snapshot is sorted and a point's frame is
 * looked up in it by halves. */
static uintptr_t g_chain[RECOMP_JUMP_MAX];
static int g_chain_n;

static void chain_from(uintptr_t here) {
    /* The walk stops where the chain stops being a chain of frames: past
     * the last frame a frame pointer leads into whatever words follow. A
     * frame pointer on this ABI is 16 bytes aligned, and each frame is at
     * least that large. */
    int n = 0;
    uintptr_t prev = here;
    for (void **f = *(void ***)here; (uintptr_t)f > prev && ((uintptr_t)f & 15) == 0 && n < RECOMP_JUMP_MAX;
         f = *(void ***)f) {
        g_chain[n++] = prev = (uintptr_t)f;
    }
    g_chain_n = n;
}

static int on_chain(uintptr_t frame) {
    int lo = 0, hi = g_chain_n;
    while (lo < hi) {
        int mid = (lo + hi) / 2;
        if (g_chain[mid] < frame) lo = mid + 1; else hi = mid;
    }
    return lo < g_chain_n && g_chain[lo] == frame;
}

/* Is the point live, with the chain snapshot taken from `here`? */
static int live(int i, uintptr_t here) {
    uintptr_t frame = g_pts[i].frame;
    return frame > here && on_chain(frame) &&
           g_pts[i].tid == pthread_self() && *g_pts[i].tok == g_pts[i].gen;
}

/* Keeps the live points, in order, and returns how many there are. */
static int compact(uintptr_t here) {
    chain_from(here);
    int k = 0;
    for (int j = 0; j < g_n; j++)
        if (live(j, here)) g_pts[k++] = g_pts[j];
    return k;
}

/* The point handed on by the last tail jump: the frame its function gave
 * up and the guest stack position that point was entered at. */
static uintptr_t g_handoff_frame;
static uint16_t g_handoff_sp;
static int g_handoff_pending;

/* Our caller is the function transferring: its own point is the live one
 * taken in its frame. */
void recomp_jump_handoff(void) {
    uintptr_t mine = (uintptr_t)__builtin_frame_address(1);
    g_handoff_pending = 0;
    for (int t = g_n - 1; t >= 0 && t >= g_n - 256; t--) {
        if (g_pts[t].frame > mine) break;
        if (g_pts[t].frame == mine && g_pts[t].tid == pthread_self() && *g_pts[t].tok == g_pts[t].gen) {
            g_handoff_frame = mine;
            g_handoff_sp = g_pts[t].sp;
            g_handoff_pending = 1;
            break;
        }
    }
}

static int cmp_addr(const void *a, const void *b) {
    uintptr_t x = *(const uintptr_t *)a, y = *(const uintptr_t *)b;
    return x < y ? -1 : x > y ? 1 : 0;
}

/* The symbol a return address lies in, without Mach-O's leading mark. */
static const char *fn_name(uintptr_t ra) {
    Dl_info di;
    if (dladdr((void *)ra, &di) && di.dli_sname && *di.dli_sname)
        return *di.dli_sname == '_' ? di.dli_sname + 1 : di.dli_sname;
    return "?";
}

struct ranked { int count, idx; };
static int cmp_ranked(const void *a, const void *b) {
    const struct ranked *x = a, *y = b;
    return x->count != y->count ? y->count - x->count : x->idx - y->idx;
}

/* The name of the function a frame's return address lies in. */
static const char *name_of(uintptr_t ra, const uintptr_t *uniq, const char **names, int nu) {
    const uintptr_t *p = bsearch(&ra, uniq, (size_t)nu, sizeof *uniq, cmp_addr);
    return p ? names[p - uniq] : "?";
}

/* Name the nesting: the host frame chain from here outward, counted by
 * function, with both ends of it and the stack it holds. Run once when the
 * table is first full of live points, or when RECOMP_JUMP_REPORT_AT says so;
 * a chain of 2^18 frames at most. */
static void nesting_report(void) {
    enum { MAX_RA = 1 << 18 };
    uintptr_t *order = malloc(MAX_RA * sizeof *order), *uniq = malloc(MAX_RA * sizeof *uniq);
    const char **names = malloc(MAX_RA * sizeof *names);
    struct ranked *ranked = malloc(MAX_RA * sizeof *ranked);
    if (!order || !uniq || !names || !ranked) {
        fputs("[jump] nesting report: no memory for it\n", stderr);
        goto out;
    }
    int n = 0;
    uint64_t *inner = __builtin_frame_address(0), *fp = inner, *outer = fp;
    for (; fp && n < MAX_RA; fp = (uint64_t *)fp[0]) {
        if (fp[0] <= (uint64_t)fp || (fp[0] & 15)) break;   /* outward and aligned, or the chain ends */
        order[n++] = (uintptr_t)fp[1];
        outer = fp;
    }
    uintptr_t span = (uintptr_t)outer - (uintptr_t)inner;
    fprintf(stderr, "[jump] nesting report: %d host frames from here outward, %lu bytes of stack (%lu a frame)%s\n", n,
            (unsigned long)span, n ? (unsigned long)(span / (unsigned)n) : 0,
            n == MAX_RA ? " (or more: the walk stopped at the cap)" : "");
    memcpy(uniq, order, (size_t)n * sizeof *uniq);
    qsort(uniq, (size_t)n, sizeof *uniq, cmp_addr);
    int nu = 0;                                        /* unique addresses, each with its count and name */
    for (int i = 0; i < n; i++) {
        if (nu && uniq[i] == uniq[nu - 1]) ranked[nu - 1].count++;
        else { uniq[nu] = uniq[i]; ranked[nu].count = 1; ranked[nu].idx = nu; names[nu] = fn_name(uniq[i]); nu++; }
    }
    qsort(ranked, (size_t)nu, sizeof *ranked, cmp_ranked);
    fputs("[jump]   by function:", stderr);
    for (int i = 0; i < nu && i < 16; i++) fprintf(stderr, " %s x%d", names[ranked[i].idx], ranked[i].count);
    fputc('\n', stderr);
    fputs("[jump]   innermost:", stderr);
    for (int i = 0; i < n && i < 24; i++) fprintf(stderr, " %s", name_of(order[i], uniq, names, nu));
    fputc('\n', stderr);
    fputs("[jump]   outermost:", stderr);
    for (int i = n - 40; i < n; i++) if (i >= 0) fprintf(stderr, " %s", name_of(order[i], uniq, names, nu));
    fputc('\n', stderr);
    /* runs of one name tell the recursion's shape and its period */
    fputs("[jump]   innermost 400, runs:", stderr);
    for (int i = 0; i < n && i < 400; ) {
        const char *a = name_of(order[i], uniq, names, nu);
        int j = i + 1;
        while (j < n && j < 400 && !strcmp(a, name_of(order[j], uniq, names, nu))) j++;
        fprintf(stderr, " %s", a);
        if (j - i > 1) fprintf(stderr, "x%d", j - i);
        i = j;
    }
    fputc('\n', stderr);
out:
    free(order); free(uniq); free(names); free(ranked);
}

uint64_t recomp_jump_push(CPU *cpu, uint64_t *tok) {
    /* the frame of the function entering: the deepest live one */
    uintptr_t here = (uintptr_t)__builtin_frame_address(1);
    if (!here) return 0;
    /* The top is dead once what it took the point in has returned or was
     * abandoned. Decided without the chain where it can be: a point deeper
     * than the function entering is dead outright, one whose token is gone
     * is dead, and one in the frame of the entering function's direct
     * caller is the live caller. Only the rest needs the chain. */
    while (g_n > 0) {
        int t = g_n - 1;
        if (g_pts[t].frame < here || g_pts[t].tid != pthread_self() || *g_pts[t].tok != g_pts[t].gen) { g_n--; continue; }
        if (g_pts[t].frame == *(uintptr_t *)here) break;
        chain_from(here);
        if (!live(t, here)) { g_n--; continue; }
        break;
    }
    if (g_n >= RECOMP_JUMP_MAX) {
        /* full of leftovers buried under the outer frames */
        g_n = compact(here);
        g_stat_compact++;
        if (g_n >= RECOMP_JUMP_MAX) {
            if (!g_stat_full) {
                g_stat_full = 1;
                fprintf(stderr, "[jump] the jump-point table is full (%d): deeper functions take no jump point\n",
                        RECOMP_JUMP_MAX);
                nesting_report();
            }
            g_handoff_pending = 0;
            return 0;
        }
    }
    g_stat_push++;
    /* Entered through a tail jump: the frame is the one the transferring
     * function gave up (a callee's frame pointer is its caller's stack
     * position less the saved pair, the same for both), so this function
     * was entered, for the runtime's purposes, where that one was. */
    uint16_t sp = cpu->sp;
    if (g_handoff_pending && g_handoff_frame == here) {
        if (g_handoff_sp > sp) sp = g_handoff_sp;
        g_handoff_pending = 0;
    }
    g_pts[g_n].tok = tok;
    g_pts[g_n].gen = ++g_gen;
    g_pts[g_n].tid = pthread_self();
    g_pts[g_n].frame = here;
    g_pts[g_n].ss = cpu->ss;
    g_pts[g_n].sp = sp;
    /* RECOMP_JUMP_REPORT_AT=<depth>: name the nesting once when the live
     * points first reach that depth. A session's own deepest loop nests
     * about forty thousand; the first-full report waits for all 65,536. */
    static int at = -1;
    if (at < 0) { const char *e = getenv("RECOMP_JUMP_REPORT_AT"); at = e ? atoi(e) : 0; }
    if (at && g_n + 1 >= at && !g_stat_deep) {
        g_stat_deep = 1;
        fprintf(stderr, "[jump] live points reach %d: the nesting is named once\n", g_n + 1);
        nesting_report();
    }
    if (g_n + 1 > g_stat_depth) g_stat_depth = g_n + 1;
    return g_pts[g_n++].gen;
}

recomp_jump_ctx *recomp_jump_env(void) {
    return &g_pts[g_n - 1].env;
}

void recomp_jump_resume(CPU *cpu) {
    uint16_t cs = g_target_cs, ip = g_target_ip;
    if (!recomp_dispatch_lookup(cpu, cs, ip)) {
        fprintf(stderr, "[jump] the catch block %04X:%04X was never lifted; the function returns instead\n",
                cs, ip);
    }
}

void recomp_nonlocal_jump(CPU *cpu) {
    uint16_t ip = mem_read16(cpu, cpu->ss, cpu->sp);
    uint16_t cs = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 2));
    cpu->sp = (uint16_t)(cpu->sp + 4);        /* the RETF's own pop */
    g_stat_jump++;

    /* The innermost live point entered above the switched frame's base:
     * the runtime switched to SP below and BP at the base of the frame
     * whose function owns the catch block (a function is entered with its
     * return address two bytes above that base), and the catch block runs
     * in that function, not in a helper the frame called meanwhile. */
    uintptr_t here = (uintptr_t)__builtin_frame_address(0);
    chain_from(here);
    int i = g_n - 1;
    while (i >= 0 && !(g_pts[i].ss == cpu->ss && g_pts[i].sp > cpu->bp && live(i, here))) i--;
    if (i < 0) {
        /* No lifted frame owns the target (an unlifted caller, or a point
         * the full table refused): run the catch block where we stand. Its
         * return then falls back into the thrower, which is what the old
         * lift did for every jump. */
        g_stat_fallback++;
        fprintf(stderr, "[jump] no live frame owns %04X:%04X (sp %04X bp %04X, %d points): running it in place\n",
                cs, ip, cpu->sp, cpu->bp, g_n);
        recomp_dispatch_lookup(cpu, cs, ip);
        return;
    }
    if (g_stat_jump <= 12 && getenv("RECOMP_JUMP_STATS"))
        fprintf(stderr, "[jump] #%lu to %04X:%04X at sp %04X bp %04X: the frame entered at sp %04X (point %d of %d)\n",
                g_stat_jump, cs, ip, cpu->sp, cpu->bp, g_pts[i].sp, i + 1, g_n);
    g_target_cs = cs;
    g_target_ip = ip;
    g_n = i + 1;                              /* the frames inside are abandoned */
    recomp_jump_ctx env = g_pts[i].env;
    recomp_jump_restore(&env, 1);
}

__attribute__((destructor)) static void jump_report(void) {
    if (getenv("RECOMP_JUMP_STATS"))
        fprintf(stderr, "[jump] %lu entries, %lu jumps, %lu without an owning frame, %lu compactions, deepest nesting %d\n",
                g_stat_push, g_stat_jump, g_stat_fallback, g_stat_compact, g_stat_depth);
}
