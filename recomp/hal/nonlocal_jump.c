/* nonlocal_jump.c — the lift's non-local jump (see nonlocal_jump.h). */
#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#else
#include <dlfcn.h>
#endif
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include "nonlocal_jump.h"

int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);   /* _dispatch.c */

/* The caller's context at the call. Naked, so frame pointer, return address
 * and stack pointer are still the caller's own; restoring sp and returning
 * lands after the call with the stack as the caller left it. */
#if defined(__aarch64__)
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
#define RECOMP_FP_ALIGN_MASK 15u
#elif defined(__x86_64__) && defined(_WIN32)
/* Windows x64 ABI: ctx in %rcx, value in %edx; callee-saved are rbx, rbp, rdi,
 * rsi, r12-r15 and xmm6-xmm15; caller's rsp is rsp+8, ret addr at (%rsp). */
__attribute__((naked)) int recomp_jump_save(recomp_jump_ctx *ctx) {
    __asm__ volatile(
        "movq %rbx, 0(%rcx)\n"
        "movq %rbp, 8(%rcx)\n"
        "movq %rdi, 16(%rcx)\n"
        "movq %rsi, 24(%rcx)\n"
        "movq %r12, 32(%rcx)\n"
        "movq %r13, 40(%rcx)\n"
        "movq %r14, 48(%rcx)\n"
        "movq %r15, 56(%rcx)\n"
        "leaq 8(%rsp), %rax\n"
        "movq %rax, 64(%rcx)\n"
        "movq (%rsp), %rax\n"
        "movq %rax, 72(%rcx)\n"
        "movdqu %xmm6, 80(%rcx)\n"
        "movdqu %xmm7, 96(%rcx)\n"
        "movdqu %xmm8, 112(%rcx)\n"
        "movdqu %xmm9, 128(%rcx)\n"
        "movdqu %xmm10, 144(%rcx)\n"
        "movdqu %xmm11, 160(%rcx)\n"
        "movdqu %xmm12, 176(%rcx)\n"
        "movdqu %xmm13, 192(%rcx)\n"
        "movdqu %xmm14, 208(%rcx)\n"
        "movdqu %xmm15, 224(%rcx)\n"
        "xorl %eax, %eax\n"
        "retq\n");
}

__attribute__((naked)) void recomp_jump_restore(recomp_jump_ctx *ctx, int value) {
    __asm__ volatile(
        "movq 0(%rcx), %rbx\n"
        "movq 8(%rcx), %rbp\n"
        "movq 16(%rcx), %rdi\n"
        "movq 24(%rcx), %rsi\n"
        "movq 32(%rcx), %r12\n"
        "movq 40(%rcx), %r13\n"
        "movq 48(%rcx), %r14\n"
        "movq 56(%rcx), %r15\n"
        "movdqu 80(%rcx), %xmm6\n"
        "movdqu 96(%rcx), %xmm7\n"
        "movdqu 112(%rcx), %xmm8\n"
        "movdqu 128(%rcx), %xmm9\n"
        "movdqu 144(%rcx), %xmm10\n"
        "movdqu 160(%rcx), %xmm11\n"
        "movdqu 176(%rcx), %xmm12\n"
        "movdqu 192(%rcx), %xmm13\n"
        "movdqu 208(%rcx), %xmm14\n"
        "movdqu 224(%rcx), %xmm15\n"
        "movq 64(%rcx), %rsp\n"
        "movq 72(%rcx), %r8\n"
        "movl %edx, %eax\n"
        "jmpq *%r8\n");
}
#define RECOMP_FP_ALIGN_MASK 7u
#elif defined(__x86_64__)
/* SysV AMD64 ABI: callee-saved are rbx, rbp, r12-r15; caller's rsp is rsp+8
 * (return address sits at (%rsp)). All XMM registers are caller-saved. */
__attribute__((naked)) int recomp_jump_save(recomp_jump_ctx *ctx) {
    __asm__ volatile(
        "movq %rbx, 0(%rdi)\n"
        "movq %rbp, 8(%rdi)\n"
        "movq %r12, 16(%rdi)\n"
        "movq %r13, 24(%rdi)\n"
        "movq %r14, 32(%rdi)\n"
        "movq %r15, 40(%rdi)\n"
        "leaq 8(%rsp), %rcx\n"
        "movq %rcx, 48(%rdi)\n"
        "movq (%rsp), %rdx\n"
        "movq %rdx, 56(%rdi)\n"
        "xorl %eax, %eax\n"
        "retq\n");
}

__attribute__((naked)) void recomp_jump_restore(recomp_jump_ctx *ctx, int value) {
    __asm__ volatile(
        "movq 0(%rdi), %rbx\n"
        "movq 8(%rdi), %rbp\n"
        "movq 16(%rdi), %r12\n"
        "movq 24(%rdi), %r13\n"
        "movq 32(%rdi), %r14\n"
        "movq 40(%rdi), %r15\n"
        "movq 48(%rdi), %rsp\n"
        "movq 56(%rdi), %rdx\n"
        "movl %esi, %eax\n"
        "jmpq *%rdx\n");
}
#define RECOMP_FP_ALIGN_MASK 7u
#else
#error "nonlocal_jump.c: unsupported CPU architecture"
#endif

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
#ifdef _WIN32
static struct { recomp_jump_ctx env; uint64_t *tok; uint64_t gen; pthread_t tid; uintptr_t frame; uintptr_t fn_ip; uint16_t ss, sp; } g_pts[RECOMP_JUMP_MAX];
#else
static struct { recomp_jump_ctx env; uint64_t *tok; uint64_t gen; pthread_t tid; uintptr_t frame; uint16_t ss, sp; } g_pts[RECOMP_JUMP_MAX];
#endif
static int g_n;
static uint64_t g_gen;
static uint16_t g_target_cs, g_target_ip;

static unsigned long g_stat_push, g_stat_jump, g_stat_fallback, g_stat_compact;
static int g_stat_full, g_stat_deep, g_stat_depth;   /* the deepest live nesting seen */

/* The live frame addresses at a moment: the chain outward from the frame
 * of the function running, which is the deepest live one. The chain runs
 * strictly outward, so the snapshot is sorted and a point's frame is
 * looked up in it by halves. */
#ifdef _WIN32
/* Windows x64 ABI does not maintain a linked RBP frame-pointer chain (Clang
 * points RBP into locals, and CRT/kernel32 omit RBP). Instead, every function
 * has exact .pdata unwind tables: we cache each callsite's constant
 * (caller_rsp - ret_addr_slot) in a 65536-entry direct-mapped table on first
 * encounter (O(1) hot path, zero unwinds after warmup) so sibling calls share
 * the exact same `frame == caller_rsp` just like macOS/Linux frame pointers. */
struct win_frame { uintptr_t lo, hi, fn_begin; };
static struct win_frame g_wchain[RECOMP_JUMP_MAX];
static int g_wchain_n;

#define WIN_DELTA_BITS 16
#define WIN_DELTA_MASK ((1u << WIN_DELTA_BITS) - 1u)
static struct { uintptr_t ip; uintptr_t delta; } g_wdelta[1u << WIN_DELTA_BITS];

static uintptr_t win_fn_begin(uintptr_t ip) {
    DWORD64 base = 0;
    PRUNTIME_FUNCTION rf = RtlLookupFunctionEntry((DWORD64)ip, &base, NULL);
    return rf ? (uintptr_t)(base + rf->BeginAddress) : 0;
}

__attribute__((noinline))
static uintptr_t win_measure_delta(uintptr_t fn_ip, uintptr_t ret_slot) {
    CONTEXT ctx;
    RtlCaptureContext(&ctx);
    for (int step = 0; step < 8; step++) {
        DWORD64 base = 0;
        PRUNTIME_FUNCTION rf = RtlLookupFunctionEntry(ctx.Rip, &base, NULL);
        if (!rf) break;
        void *hd = NULL;
        DWORD64 est = 0;
        RtlVirtualUnwind(UNW_FLAG_NHANDLER, base, ctx.Rip, rf, &ctx, &hd, &est, NULL);
        if ((uintptr_t)ctx.Rip == fn_ip) {
            rf = RtlLookupFunctionEntry(ctx.Rip, &base, NULL);
            if (!rf) break;
            RtlVirtualUnwind(UNW_FLAG_NHANDLER, base, ctx.Rip, rf, &ctx, &hd, &est, NULL);
            if ((uintptr_t)ctx.Rsp > ret_slot && (uintptr_t)ctx.Rsp - ret_slot < (1u << 20))
                return (uintptr_t)ctx.Rsp - ret_slot;
            break;
        }
    }
    return 0;
}

static inline uintptr_t win_caller_rsp(uintptr_t fn_ip, uintptr_t fp0, uintptr_t fallback) {
    unsigned idx = (unsigned)((fn_ip ^ (fn_ip >> 12)) & WIN_DELTA_MASK);
    if (g_wdelta[idx].ip == fn_ip)
        return g_wdelta[idx].delta ? (fp0 + g_wdelta[idx].delta) : fallback;
    uintptr_t d = win_measure_delta(fn_ip, fp0);
    g_wdelta[idx].ip = fn_ip;
    g_wdelta[idx].delta = d;
    return d ? (fp0 + d) : fallback;
}

static void chain_from(uintptr_t here) {
    (void)here;
    CONTEXT ctx;
    RtlCaptureContext(&ctx);
    int n = 0;
    while (n < RECOMP_JUMP_MAX) {
        DWORD64 base = 0;
        PRUNTIME_FUNCTION rf = RtlLookupFunctionEntry(ctx.Rip, &base, NULL);
        if (!rf) break;
        uintptr_t lo = (uintptr_t)ctx.Rsp;
        uintptr_t fn_begin = (uintptr_t)(base + rf->BeginAddress);
        void *handler_data = NULL;
        DWORD64 establisher = 0;
        RtlVirtualUnwind(UNW_FLAG_NHANDLER, base, ctx.Rip, rf, &ctx,
                         &handler_data, &establisher, NULL);
        uintptr_t hi = (uintptr_t)ctx.Rsp;
        if (hi <= lo || !ctx.Rip) break;
        g_wchain[n].lo = lo;
        g_wchain[n].hi = hi;
        g_wchain[n].fn_begin = fn_begin;
        n++;
    }
    g_wchain_n = n;
}

static int live(int i, uintptr_t here) {
    uintptr_t frame = g_pts[i].frame;
    if (frame <= here || !pthread_equal(g_pts[i].tid, pthread_self()) || *g_pts[i].tok != g_pts[i].gen)
        return 0;
    uintptr_t tok_addr = (uintptr_t)g_pts[i].tok;
    int lo = 0, hi = g_wchain_n;
    while (lo < hi) {
        int mid = (lo + hi) / 2;
        if (g_wchain[mid].hi <= tok_addr) lo = mid + 1;
        else hi = mid;
    }
    if (lo >= g_wchain_n || tok_addr < g_wchain[lo].lo || tok_addr >= g_wchain[lo].hi)
        return 0;
    uintptr_t fb = win_fn_begin(g_pts[i].fn_ip);
    return fb != 0 && fb == g_wchain[lo].fn_begin;
}

static int compact(uintptr_t here) {
    chain_from(here);
    int k = 0;
    for (int j = 0; j < g_n; j++)
        if (live(j, here)) g_pts[k++] = g_pts[j];
    return k;
}

static uintptr_t g_handoff_frame;
static uint16_t g_handoff_sp;
static int g_handoff_pending;

void recomp_jump_handoff(void) {
    uintptr_t fn_ip = (uintptr_t)__builtin_return_address(0);
    uintptr_t fp0 = (uintptr_t)__builtin_frame_address(0);
    uintptr_t mine = win_caller_rsp(fn_ip, fp0, fp0);
    for (int t = g_n - 1; t >= 0 && t >= g_n - 256; t--) {
        if (g_pts[t].frame > mine) break;
        if (g_pts[t].frame == mine && pthread_equal(g_pts[t].tid, self_tid()) && *g_pts[t].tok == g_pts[t].gen) {
            g_handoff_frame = mine;
            g_handoff_sp = g_pts[t].sp;
            g_handoff_pending = 1;
            break;
        }
    }
}
#else
/* The calling thread's id, read once per thread. Every lifted function's
 * jump point asks which thread it is, and pthread_self() is not free on this
 * system: at the clock's x8 it was a sixteenth of the engine's thread. */
static _Thread_local pthread_t g_self_tid;
static _Thread_local int g_self_set;
static pthread_t self_tid(void) {
    if (!g_self_set) { g_self_tid = pthread_self(); g_self_set = 1; }
    return g_self_tid;
}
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
    for (void **f = *(void ***)here; (uintptr_t)f > prev && ((uintptr_t)f & RECOMP_FP_ALIGN_MASK) == 0 && n < RECOMP_JUMP_MAX;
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
           pthread_equal(g_pts[i].tid, self_tid()) && *g_pts[i].tok == g_pts[i].gen;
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
        if (g_pts[t].frame == mine && pthread_equal(g_pts[t].tid, self_tid()) && *g_pts[t].tok == g_pts[t].gen) {
            g_handoff_frame = mine;
            g_handoff_sp = g_pts[t].sp;
            g_handoff_pending = 1;
            break;
        }
    }
}
#endif

static int cmp_addr(const void *a, const void *b) {
    uintptr_t x = *(const uintptr_t *)a, y = *(const uintptr_t *)b;
    return x < y ? -1 : x > y ? 1 : 0;
}

/* The symbol a return address lies in, without Mach-O's leading mark. */
static const char *fn_name(uintptr_t ra) {
#ifdef _WIN32
    (void)ra;
    return "?";
#else
    Dl_info di;
    if (dladdr((void *)ra, &di) && di.dli_sname && *di.dli_sname) {
#ifdef __APPLE__
        return *di.dli_sname == '_' ? di.dli_sname + 1 : di.dli_sname;
#else
        return di.dli_sname;
#endif
    }
    return "?";
#endif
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
#ifdef _WIN32
    fprintf(stderr, "[jump] nesting report: %d live points (deepest %d)\n", g_n, g_stat_depth);
    return;
#else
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
        if (fp[0] <= (uint64_t)fp || (fp[0] & RECOMP_FP_ALIGN_MASK)) break;   /* outward and aligned, or the chain ends */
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
#endif
}

uint64_t recomp_jump_push(CPU *cpu, uint64_t *tok) {
#ifdef _WIN32
    uintptr_t fn_ip = (uintptr_t)__builtin_return_address(0);
    uintptr_t fp0 = (uintptr_t)__builtin_frame_address(0);
    uintptr_t here = win_caller_rsp(fn_ip, fp0, (uintptr_t)tok);
    while (g_n > 0) {
        int t = g_n - 1;
        if (g_pts[t].frame <= here || !pthread_equal(g_pts[t].tid, self_tid()) || *g_pts[t].tok != g_pts[t].gen) {
            g_n--;
            continue;
        }
        break;
    }
#else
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
        if (g_pts[t].frame < here || !pthread_equal(g_pts[t].tid, self_tid()) || *g_pts[t].tok != g_pts[t].gen) { g_n--; continue; }
        if (g_pts[t].frame == *(uintptr_t *)here) break;
        chain_from(here);
        if (!live(t, here)) { g_n--; continue; }
        break;
    }
#endif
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
#ifdef _WIN32
    g_pts[g_n].fn_ip = (uintptr_t)__builtin_return_address(0);
#endif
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
#ifdef _WIN32
    volatile uint64_t anchor = 0;
    uintptr_t here = (uintptr_t)&anchor;
#else
    uintptr_t here = (uintptr_t)__builtin_frame_address(0);
#endif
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
