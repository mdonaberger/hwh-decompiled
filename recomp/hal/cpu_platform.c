/* cpu_platform.c — macOS HAL: CPU state, memory, selectors, dispatch.
 *
 * The lifted code (work/recomp/src/segNNN.c) is portable C that accesses
 * all guest memory through `cpu->mem` (a flat arena) and communicates
 * through `cpu` registers. This file allocates and initializes that
 * state, loads the flat image produced by ne_link, maps the selector
 * table, and provides dispatch_far/dispatch_near (routing guest far
 * calls to their lifted implementations).
 *
 * The dispatch mechanism matches the stock host (pcrecomp
 * runtime/win16/host/main.c:494-510): recomp_dispatch_lookup finds a
 * lifted function by (seg, offset) and calls it as a C function.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "cpu.h"
#include "segments.h"
#include "mem_layout.h"
#include "runtime_api.h"

/* ── The CPU instance ── */
static CPU g_cpu;
CPU *g_cpup = &g_cpu; /* debug: lldb-visible handle */
CPU *g_cpu_ptr = &g_cpu;

/* ── The memory image ── */
static int image_loaded = 0;

int hal_load_image(const char *path) {
    FILE *f = fopen(path, "rb");
    if (!f) { fprintf(stderr, "cannot open image: %s\n", path); return -1; }

    memset(&g_cpu, 0, sizeof g_cpu);

    /* The flat arena: image + 24 MB guest heap (matching the stock host's
     * allocation, main.c:436: total = RECOMP_IMAGE_SIZE + 24 MB). */
    g_cpu.mem_size = RECOMP_IMAGE_SIZE + (24u << 20);
    g_cpu.mem = malloc(g_cpu.mem_size);
    if (!g_cpu.mem) { fclose(f); return -1; }
    memset(g_cpu.mem, 0, g_cpu.mem_size);

    size_t n = fread(g_cpu.mem, 1, RECOMP_IMAGE_SIZE, f);
    fclose(f);
    if (n != RECOMP_IMAGE_SIZE) {
        fprintf(stderr, "short read: %zu of %u\n", n, RECOMP_IMAGE_SIZE);
        return -1;
    }

    /* Selector table — law: pcrecomp runtime/win16/cpu.h:845-860 cpu_alloc_mem.
     * Default every selector to the guard region, map static segments
     * (0..NUM_SEG) to their flat bases; the dynamic heap lives past the
     * loaded image and selectors start well above the NE range (0x4000)
     * to avoid colliding with raw/hardcoded selectors. */
    g_cpu.sel_base = malloc(65536u * sizeof(uint32_t));
    if (!g_cpu.sel_base) return -1;
    for (uint32_t s = 0; s < 65536u; s++)
        g_cpu.sel_base[s] = RECOMP_GUARD_BASE;
    for (int i = 0; i <= RECOMP_NUM_SEG; i++)
        g_cpu.sel_base[i] = SEG_SEGMENT_BASE[i];
    g_cpu.heap_next = (RECOMP_IMAGE_SIZE + 0xFu) & ~0xFu;
    g_cpu.heap_end = g_cpu.mem_size;
    g_cpu.next_sel = 0x4000;
    g_cpu.sel_step = 1;

    image_loaded = 1;
    return 0;
}

/* NOTE: the inter-segment gaps in the flat image are NOT zeroed — the stock
 * host loads the same image with no gap zeroing and the engine works; the
 * DGROUP's legit span is 0x5196 raw + 0x1000 heap = 0x61A0, and nothing
 * legitimately touches beyond it. An earlier gap-zeroing attempt here was
 * based on misread probe args ([VERIFY] before re-introducing). */
static void zero_bss_gaps_unused(void) {
    CPU *c = &g_cpu;
    for (int mi = 0; mi < RECOMP_NUM_MODULES; mi++) {
        const RecompModule *m = &RECOMP_MODULES[mi];
        char npath[320];
        FILE *f = fopen(m->file, "rb");
        if (!f) {
            snprintf(npath, sizeof npath, "iso_extract/%s", m->file);
            f = fopen(npath, "rb");
        }
        if (!f) { fprintf(stderr, "[bss] cannot open %s\n", m->file); continue; }
        unsigned char hdr[64];
        if (fread(hdr, 1, sizeof hdr, f) != sizeof hdr) { fclose(f); continue; }
        unsigned mz = hdr[0] | (hdr[1] << 8);
        if (mz != 0x5A4D) { fclose(f); continue; }
        uint32_t ne_off = 0;
        { unsigned char b4[4]; fseek(f, 0x3C, SEEK_SET);
          if (fread(b4, 1, 4, f) != 4) { fclose(f); continue; }
          ne_off = b4[0] | (b4[1] << 8) | (b4[2] << 16) | (b4[3] << 24); }
        unsigned char neh[64];
        fseek(f, (long)ne_off, SEEK_SET);
        if (fread(neh, 1, sizeof neh, f) != sizeof neh) { fclose(f); continue; }
        if (neh[0] != 'N' || neh[1] != 'E') { fclose(f); continue; }
        unsigned segcnt = neh[0x1c] | (neh[0x1d] << 8);
        unsigned segtab = neh[0x22] | (neh[0x23] << 8);
        unsigned align = neh[0x32] ? neh[0x32] : 9;
        int prev_lifted = -1;
        uint32_t prev_raw_end = 0;
        for (unsigned n = 0; n < segcnt; n++) {
            unsigned char se[8];
            fseek(f, (long)(ne_off + segtab + n * 8), SEEK_SET);
            if (fread(se, 1, 8, f) != 8) break;
            /* the length field is in BYTES; only the offset is in
             * alignment units (verified: MAIN16 NE57 len 0x5196 = the
             * dgroup's raw size, and the C0's BSS refs reach 0xFFCF) */
            uint32_t raw = (unsigned)se[2] | ((unsigned)se[3] << 8);
            uint32_t minz = ((unsigned)se[6] | ((unsigned)se[7] << 8));
            int lifted = m->first_seg + (int)n;   /* NE seg 1 → first_seg */
            if (lifted > RECOMP_NUM_SEG) break;
            uint32_t base = SEG_SEGMENT_BASE[lifted];
            uint32_t next = (lifted + 1 <= RECOMP_NUM_SEG)
                ? SEG_SEGMENT_BASE[lifted + 1] : base + raw;
            /* the whole [base+raw, next) region is the segment's BSS —
             * Windows zeroes it; our flat image has the NEXT segment's
             * data there (dgroup:0xFEC9 read HH16 code bytes) */
            uint32_t gap_end = next;
            uint32_t zero_from = base + raw;
            (void)minz;
            if (zero_from < gap_end && gap_end <= c->mem_size) {
                memset(c->mem + zero_from, 0, gap_end - zero_from);
                fprintf(stderr, "[bss] seg%d (%s NE%u) zero [%#x..%#x)\n",
                        lifted, m->name, n + 1, zero_from, gap_end);
            } else {
                fprintf(stderr, "[bss] seg%d (%s NE%u) no gap (raw %#x min %#x next %#x)\n",
                        lifted, m->name, n + 1, raw, minz, next);
            }
            prev_lifted = lifted;
            prev_raw_end = next;
        }
        fclose(f);
    }
}

/* ── Module boot (law: pcrecomp runtime/win16/host/main.c:471-510) ──
 * Phase 1: each DLL's LibMain in load order, the way the Win16 loader ran
 * them. Entry contract: DS = DGROUP, DI = hInstance (the DGROUP selector),
 * CX = the local heap size from the NE header, ES:SI = command line (SI 0).
 * CX left at 0 makes Borland's startup take its `jcxz` path and skip
 * LocalInit, so the DLL runs with no local heap at all.
 * Phase 2: the host EXE's startup (Borland C0 -> InitTask -> WinMain). */
/* Zero the guest stack working area below SP. The C0 reads stack words as
 * its LibMain args (the register contract's prologue is unlifted), and any
 * residue from an earlier module's shim pushes becomes garbage arguments —
 * MAIN16's C0 then aborts ("cannot be run with multiple processes" /
 * "Program Aborted"). The stock's image ships a zeroed stack; this build's
 * stack carries residue, so scrub it the way the loader would have. */
void hal_zero_stack(void) {
    uint32_t base = g_cpu.sel_base[g_cpu.ss];
    uint32_t sp = g_cpu.sp;
    if (base == 0 || base >= g_cpu.mem_size) return;
    uint32_t span = 0x2000u;                       /* the working window */
    if (sp < span) span = sp;
    if (base + sp - span < g_cpu.mem_size)
        memset(g_cpu.mem + base + sp - span, 0, span);
}

int hal_boot_modules(void) {
    if (!image_loaded) return -1;

    /* Phase 1: DLLs */
    for (int mi = 0; mi < RECOMP_NUM_MODULES; mi++) {
        const RecompModule *mod = &RECOMP_MODULES[mi];
        if (!mod->is_dll || !mod->cs) continue;

        g_cpu.cs = mod->cs;
        g_cpu.ip = mod->ip;
        g_cpu.ds = mod->dgroup;
        g_cpu.es = mod->dgroup;
        g_cpu.ss = RECOMP_STACK_SEG;
        g_cpu.sp = RECOMP_STACK_SP ? RECOMP_STACK_SP : 0xFFFE;
        g_cpu.di = mod->dgroup;    /* hInstance == DGROUP selector */
        g_cpu.cx = mod->heap;      /* NE local heap size (stock main.c:477) */
        g_cpu.si = 0;              /* ES:SI = command line (empty) */
        hal_zero_stack();          /* the C0 reads stack words as args */

        fprintf(stderr, "[boot] module %d/%d %s cs=%u dgroup=%u heap=%04X\n",
                mi + 1, RECOMP_NUM_MODULES, mod->name, mod->cs,
                mod->dgroup, mod->heap);
        fflush(stderr);
        if (!recomp_dispatch_lookup(&g_cpu, mod->cs, mod->ip)) {
            fprintf(stderr, "%s: LibMain seg%u:%04X was never lifted\n",
                    mod->name, mod->cs, mod->ip);
            return -1;
        }
        fprintf(stderr, "%s init returned (ax=%04X)\n", mod->name, g_cpu.ax);
        /* MAIN16's multi-instance check raises during the LibMain walk
         * (the classlib exception-object is not yet created), and the
         * handler formats the error text into the DGROUP message buffer
         * ds:[0x8B4E] + the pending flag ds:[0x3420]. The walk recovers
         * (the longjmp frame works), but the error state persists in
         * those globals. Later, the scene-load's name resolver
         * (seg095_0A75) checks the pending flag, finds it set, and uses
         * the error text as the request name — which then fails the
         * RF-open and aborts the boot. Clear both after LibMain so the
         * scene-load starts with a clean error state.
         * law: the boot trace — MAIN16 init returns ax=0001 (success),
         * the walk's 37EA = the check's FFFF (the mutex not found =
         * passing), and the subsequent scene-load should not see the
         * check's error-text residue. [INFERENCE: the original's classlib
         * clears these as part of the EH recovery; the lift's recovery
         * path (seg004_0153/015A = the walk executor's longjmp return)
         * does not include this cleanup.] */
        if (strcmp(mod->name, "MAIN16") == 0) {
            uint32_t dbase = g_cpu.sel_base[mod->dgroup];
            memset(&g_cpu.mem[dbase + 0x3420], 0, 2);
            memset(&g_cpu.mem[dbase + 0x8B4E], 0, 0x54);
            fprintf(stderr, "[boot] MAIN16 error-pending state cleared\n");
        }
    }

    /* Phase 2: the host EXE's startup runs from main_arm64.c (it needs the
     * returned cpu state for the message loop), so nothing more here. */
    return 0;
}

/* ── Dispatch (the guest call mechanism) ──
 * The lifted code is compiled C: each lifted function is a void fn(CPU*).
 * recomp_dispatch_lookup (generated in _dispatch.c) finds the function
 * by (seg, offset) and calls it. The caller sets cpu->cs/ip/sp before
 * the dispatch, and the lifted function manages its own frame. */
int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);  /* _dispatch.c */

/* ── Interrupt-time tick (RECOMP_IRQ) ──
 * The lifted code ticks at function entries and loop back-edges. When the
 * budget drains, recomp_tick runs the timer/scheduler work that real
 * hardware would deliver as an interrupt: the multimedia-timer callbacks
 * and the guest's pending WM_TIMER work. cpu.h documents the mechanism
 * ("a wait for a timer-driven counter then waits forever" without it). */
int g_recomp_tick_budget = 1 << 20;   /* ~1M function entries per tick */

/* Tripwire: the budget drained without a dispatch — a loop is spinning.
 * Dump the registers once (bring-up evidence), then keep going. */
void recomp_tick(CPU *cpu) {
    g_recomp_tick_budget = 1 << 20;
    static int shown;
    if (shown++ < 40)
        fprintf(stderr,
            "[tick %d] cs=%u ip=%04X ax=%04X bx=%04X cx=%04X dx=%04X "
            "si=%04X di=%04X es=%04X ds=%04X\n",
            shown, cpu->cs, cpu->ip, cpu->ax, cpu->bx, cpu->cx, cpu->dx,
            cpu->si, cpu->di, cpu->es, cpu->ds);
    if (shown == 3) dump_fn_ring(32);   /* the cycling functions */
}

/* RECOMP_TRACE=1 gates a per-call trace (bring-up only). */
static int g_trace = -1;
static unsigned g_calls;
static void trace_call(CPU *cpu, char kind, uint16_t seg, uint16_t off) {
    if (g_trace < 0) g_trace = getenv("RECOMP_TRACE") ? 1 : 0;
    if (++g_calls % 100000 == 0)
        fprintf(stderr, "[trace] %u calls so far (last %c seg%u:%04X)\n",
                g_calls, kind, seg, off);
    if (g_trace)
        fprintf(stderr,
            "[trace] %c seg%u:%04X ax=%04X bx=%04X cx=%04X dx=%04X "
            "si=%04X di=%04X es=%04X ds=%04X\n",
            kind, seg, off, cpu->ax, cpu->bx, cpu->cx, cpu->dx,
            cpu->si, cpu->di, cpu->es, cpu->ds);
}

int dispatch_kernel_export(CPU *cpu, uint16_t off);  /* kernel16_mac.c: FFF0:NN */

/* bring-up: dump MAIN16's discard table (ds:0x4EB2..0x4EE8) on the walk's
 * first entry — 9 entries of marker/size/offset/segment. */
void dump_walk_table(CPU *cpu) {
    static int shown;
    if (shown++) return;
    fprintf(stderr, "[walk] seg4:0x117 table dump (ds=%04X):\n", cpu->ds);
    for (int e = 0; e < 9; e++) {
        uint16_t base = (uint16_t)(0x4EB2 + e * 6);
        fprintf(stderr, "  [%d] @%04X: marker=%02X size=%02X cb=%04X:%04X\n",
                e, base,
                mem_read8(cpu, cpu->ds, base),
                mem_read8(cpu, cpu->ds, (uint16_t)(base + 1)),
                mem_read16(cpu, cpu->ds, (uint16_t)(base + 2)),
                mem_read16(cpu, cpu->ds, (uint16_t)(base + 4)));
    }
}

void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off) {
    trace_call(cpu, 'f', seg, off);
    uint16_t sp0 = cpu->sp;
    static int log_disp = -1;
    if (log_disp < 0) log_disp = getenv("RECOMP_LOG_DISPATCH") ? 1 : 0;
    if (log_disp)
        fprintf(stderr, "[disp] far %04X:%04X (entry)\n", seg, off);
    /* bring-up probes at ENTRY (the aborting calls never return) */
    if (seg == 4 && off == 0x4C33)
        fprintf(stderr, "[type-state] set idx=%04X val=%04X:%04X\n",
                mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + 2)),
                mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + 8)),
                mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + 6)));
    if (seg == 4 && off == 0x4BE6)
        fprintf(stderr, "[type-scan] want=%04X (entry)\n",
                mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4)));
    if (seg == 0x1A && off == 0x301)
        fprintf(stderr, "[cmd26] cmd=%04X (entry)\n",
                mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4)));
    /* ds:[0x50B8/BA] is MAIN16's FATAL-HANDLER slot (seg006_3FBE = set/swap;
     * seg006_01BE installs {seg6:0x0000} = the "Out of memory." + dispose +
     * abort routine, alongside the exception handler {6:1F} and the abort
     * handler {6:49}). It is the RTL error machinery, NOT a task queue:
     * dispatching its content shows the fatal box and aborts. Do not pump
     * it. The runners 4050/40BA/40BE are the RTL's error/exit drivers. */
    if (seg == 0x4D && (off == 0x0DE4 || off == 0x0DE8))
        fprintf(stderr, "[snd] seg77:%04X dispatched (entry)\n", off);
    if (seg == 0x60 && off == 0x0201) {
        uint16_t roff = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4));
        uint16_t rseg = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 6));
        unsigned len = mem_read8(cpu, rseg, roff) | (mem_read8(cpu, rseg, (uint16_t)(roff+1)) << 8);
        char nm[33]; int nn = 0;
        for (int i = 0; i < 32; i++) {
            char c = (char)mem_read8(cpu, rseg, (uint16_t)(roff + 6 + i));
            if (!c) break; nm[nn++] = c;
        }
        nm[nn] = 0;
        fprintf(stderr, "[rfopen] rec=%04X:%04X len=%u name6=\"%s\"\n",
                rseg, roff, len, nm);
    }
    if (seg == 0x60 && off == 0x00DA) {
        /* seg096_00DA stamps the request record {len, id, name@6}; the
         * path builder 009E copies len chars from rec+6 — len==0 leaves
         * the stale formatter text in the path buffer (the advisory) */
        unsigned len = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4));
        uint16_t roff = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 14));
        uint16_t rseg = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 16));
        char hdr[33]; int k = 0;
        for (int i = 0; i < 16; i++) {
            unsigned char c = mem_read8(cpu, rseg, (uint16_t)(roff + i));
            hdr[k++] = (c >= 0x20 && c < 0x7F) ? c : '.';
            hdr[k++] = 0;
            k--;   /* keep packing; use the hex pair instead */
            hdr[k++] = 0; k--;
            hdr[k] = (char)c; k++;
        }
        hdr[k] = 0;
        char nm[49]; int nn = 0;
        for (int i = 0; i < 48; i++) {
            char c = (char)mem_read8(cpu, rseg, (uint16_t)(roff + 6 + i));
            if (!c) break; nm[nn++] = c;
        }
        nm[nn] = 0;
        fprintf(stderr, "[00DA] len=%u rec=%04X:%04X rec16=%s name6=\"%s\"\n",
                len, rseg, roff, hdr, nm);
    }
    if (seg == 0x60 && off == 0x01FD) {
        uint16_t roff = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4));
        uint16_t rseg = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 6));
        uint16_t cmd = mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 8));
        unsigned len = mem_read16(cpu, rseg, roff);
        unsigned idw = mem_read16(cpu, rseg, (uint16_t)(roff + 2));
        char nm[49]; int nn = 0;
        for (int i = 0; i < 48; i++) {
            char c = (char)mem_read8(cpu, rseg, (uint16_t)(roff + 6 + i));
            if (!c) break; nm[nn++] = c;
        }
        nm[nn] = 0;
        fprintf(stderr, "[rfopen-fail] cmd=%04X rec=%04X:%04X len=%u id=%04X name6=\"%s\"\n",
                cmd, rseg, roff, len, idw, nm);
        /* the request descriptor the record was filled from (seg026_066D
         * copies it into 003C:4F5D via seg023_12C9) */
        {
            uint16_t pseg = mem_read16(cpu, 60, 0x1BB8);
            uint16_t poff = mem_read16(cpu, 60, 0x1BB6);
            fprintf(stderr, "[rfopen-fail] desc ds:[0x1BB6]={%04X:%04X} bytes=",
                    pseg, poff);
            for (int i = 0; i < 12; i++)
                fprintf(stderr, " %02X", mem_read8(cpu, pseg, (uint16_t)(poff + i)));
            fprintf(stderr, "\n");
        }
    }
    /* classlib EH probes. seg058_0000 (the try install) links the frame
     * at ss:[0x14]; seg058_2839 (the raise) walks that chain. The frame
     * layout (seg058_0026): +0 = next, +2/+4 = handler {58,2839},
     * +6/+8 = the catch descriptor {seg,off}, +0xE = the saved ds. */
    if (seg == 0x3A && off == 0x0000) {
        uint16_t dseg = cpu->es, doff = cpu->bx;
        fprintf(stderr, "[eh] install desc=%04X:%04X frame_off=%04X head(pre)=%04X\n",
                dseg, doff,
                mem_read16(cpu, dseg, (uint16_t)(doff + 4)),
                mem_read16(cpu, cpu->ss, 0x14));
    }
    if (seg == 0x3A && off == 0x2839) {
        uint16_t sseg = cpu->ss;
        uint16_t head = mem_read16(cpu, sseg, 0x14);
        fprintf(stderr, "[eh] raise ss=%04X sp=%04X head=%04X args=%04X %04X %04X %04X\n",
                sseg, cpu->sp, head,
                mem_read16(cpu, sseg, (uint16_t)(cpu->sp + 4)),
                mem_read16(cpu, sseg, (uint16_t)(cpu->sp + 6)),
                mem_read16(cpu, sseg, (uint16_t)(cpu->sp + 8)),
                mem_read16(cpu, sseg, (uint16_t)(cpu->sp + 10)));
        for (int i = 0; i < 8 && head; i++) {
            uint16_t hoff = mem_read16(cpu, sseg, (uint16_t)(head + 2));
            uint16_t hseg = mem_read16(cpu, sseg, (uint16_t)(head + 4));
            uint16_t cseg = mem_read16(cpu, sseg, (uint16_t)(head + 6));
            uint16_t coff = mem_read16(cpu, sseg, (uint16_t)(head + 8));
            fprintf(stderr, "[eh]   frame%d @%04X handler=%04X:%04X catch=%04X:%04X\n",
                    i, head, hseg, hoff, cseg, coff);
            uint16_t next = mem_read16(cpu, sseg, head);
            if (next == head) { fprintf(stderr, "[eh]   (self-loop)\n"); break; }
            head = next;
        }
    }
    int hit = (seg == 0xFFF0)
        ? dispatch_kernel_export(cpu, off)
        : recomp_dispatch_lookup(cpu, seg, off);
    if (log_disp)
        fprintf(stderr, "[disp] far %04X:%04X -> ax=%04X%s\n",
                seg, off, cpu->ax, hit ? "" : " MISS");
    /* bring-up: the seg26 animation dispatcher's command code (the caller
     * pushes the command last; at entry it sits at ss:sp+4) */
    /* bring-up: MAIN16's C0 init-table callbacks — which step fails?
     * the walk dispatches these seven far and aborts when one is nonzero. */
    if (seg == 4) {
        static const uint16_t cbs[] = { 0x376C, 0x37EA, 0x3FEC, 0x4A40,
                                        0x4A9A, 0x4AE8, 0x5D1C };
        for (unsigned k = 0; k < sizeof cbs / sizeof cbs[0]; k++)
            if (off == cbs[k])
                fprintf(stderr, "[walk-cb] seg4:%04X -> ax=%04X\n", off, cpu->ax);
    }
    uint16_t delta = (uint16_t)(sp0 - cpu->sp);
    static int far_dbg;
    if (far_dbg++ < 24)
        fprintf(stderr, "[sp] far %04X:%04X sp %04X->%04X delta %d%s\n",
                seg, off, sp0, cpu->sp, (int)delta, hit ? "" : " MISS");
    if (!hit) {
        fprintf(stderr, "[dispatch] far MISS seg=%u off=%04X (caller ret %p)\n",
                seg, off, __builtin_return_address(0));
        cpu->sp = (uint16_t)(cpu->sp + 4);  /* pop the far retaddr */
    }
}

void dispatch_near(CPU *cpu, uint16_t seg, uint16_t off) {
    trace_call(cpu, 'n', seg, off);
    uint16_t sp0 = cpu->sp;
    static int log_disp = -1;
    if (log_disp < 0) log_disp = getenv("RECOMP_LOG_DISPATCH") ? 1 : 0;
    if (log_disp)
        fprintf(stderr, "[disp] near %04X:%04X (entry)\n", seg, off);
    int hit = recomp_dispatch_lookup(cpu, seg, off);
    if (log_disp)
        fprintf(stderr, "[disp] near %04X:%04X -> ax=%04X%s\n",
                seg, off, cpu->ax, hit ? "" : " MISS");
    uint16_t delta = (uint16_t)(sp0 - cpu->sp);
    static int near_dbg;
    if (near_dbg++ < 24)
        fprintf(stderr, "[sp] near %04X:%04X sp %04X->%04X delta %d%s\n",
                seg, off, sp0, cpu->sp, (int)delta, hit ? "" : " MISS");
    if (!hit) {
        fprintf(stderr, "[dispatch] near MISS seg=%u off=%04X\n", seg, off);
        cpu->sp = (uint16_t)(cpu->sp + 2);  /* pop the near retaddr */
    }
}

/* ── Public accessors ── */
CPU *hal_cpu(void) { return &g_cpu; }

void hal_cleanup(void) {
    free(g_cpu.sel_base);
    free(g_cpu.mem);
}

/* ── Runtime symbols that cpu.h declares as extern ── */
const char *g_fn_ring[4096];
unsigned g_fn_ring_pos = 0;
int g_fncount = 0;
int g_watch_ds = 0;
uint16_t g_wsel = 0;
void dump_fn_ring(int n) {
    unsigned total = g_fn_ring_pos;
    unsigned start = total > (unsigned)n ? total - (unsigned)n : 0;
    fprintf(stderr, "[fn-ring] %u entries, last %u:\n", total, total - start);
    for (unsigned i = start; i < total; i++)
        fprintf(stderr, "  %s\n", g_fn_ring[i & 4095]);
}
void recomp_sp_check(const char *nm) { (void)nm; }
void recomp_unreachable(const char *seg, unsigned off) {
    fprintf(stderr, "[UNLIFTED] branch into seg%s:%04X\n", seg, off);
}
void recomp_div0(const char *op) {
    fprintf(stderr, "[DIV0] %s\n", op);
}

/* ── The framebuffer (shared with the Metal presenter) ── */
uint8_t g_idx[640 * 455];
uint8_t g_pal[256 * 4];

void recomp_fn_hit(const char *nm) { (void)nm; }
void recomp_sel_write(uint16_t seg, uint16_t off, uint16_t val) { (void)seg; (void)off; (void)val; }

/* ── INT dispatch (from _win16_stubs.c's references) ── */
void win16_int_default(CPU *cpu, int vec) { (void)cpu; (void)vec; }

/* ── Host thunk table (matching stock host main.c:600-610) ── */
#define RECOMP_HOST_SEG 0xFFF0u
static struct { void (*fn)(CPU *, uint16_t); uint16_t arg; } g_thunks[256];
static int g_nthunks;

uint32_t recomp_host_thunk(void (*fn)(CPU *cpu, uint16_t arg), uint16_t arg) {
    for (int i = 0; i < g_nthunks; i++)
        if (g_thunks[i].fn == fn && g_thunks[i].arg == arg)
            return (RECOMP_HOST_SEG << 16) | (uint32_t)i;
    if (g_nthunks == 256) return 0;
    g_thunks[g_nthunks].fn = fn;
    g_thunks[g_nthunks].arg = arg;
    return (RECOMP_HOST_SEG << 16) | (uint32_t)g_nthunks++;
}

/* ── INT handler (referenced by _win16_stubs.c and the lifted code) ── */
void int_handler(CPU *cpu, int vec) { (void)cpu; (void)vec; }
void bios_int10(CPU *cpu) { int_handler(cpu, 0x10); }
void bios_int16(CPU *cpu) { int_handler(cpu, 0x16); }
