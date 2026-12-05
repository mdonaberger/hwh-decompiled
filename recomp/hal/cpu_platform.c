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
#ifndef _WIN32
#include <dlfcn.h>
#endif

#include "cpu.h"
#include "segments.h"
#include "mem_layout.h"
#include "win16.h"
#include "runtime_api.h"
#include "svtran_lift.h"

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

/* ── Module boot ──
 * HH16.EXE imports only system modules (COMMDLG, DDEML, GDI, KERNEL,
 * MMSYSTEM, USER, WIN87EM). It loads MAIN16.DLL and UNMAIN16.DLL itself at
 * run time with LoadLibrary, so the Win16 loader never ran their LibMain
 * before the program's own start-up — and that order is load-bearing: the
 * Borland runtimes keep their exception lists at the base of the stack, and
 * a module initialised before the host's runtime has marked that stack
 * (ss:[0x1A] = 0xFEED) builds a private list that its throw never leaves.
 * With the DLLs initialised first, a version-100 play's deliberate throw
 * inside the file factory ("Uncaught exception when opening a dragon
 * file") reached none of its catch frames and ended in the runtime's
 * "Program Aborted". So nothing is initialised at boot; KERNEL_LOADLIBRARY
 * runs a lifted DLL's LibMain once, when the program asks for it.
 * Entry contract: DS = ES = DGROUP, DI = hInstance (the DGROUP selector),
 * CX = the local heap size from the NE header, ES:SI = command line (SI 0).
 * CX left at 0 makes Borland's startup take its `jcxz` path and skip
 * LocalInit, so the DLL runs with no local heap at all. */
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

static uint8_t g_mod_inited[RECOMP_NUM_MODULES];

int hal_module_inited(int mi) {
    return mi >= 0 && mi < RECOMP_NUM_MODULES && g_mod_inited[mi];
}

/* Run a lifted DLL's LibMain once, on the stack as it stands — the loader's
 * call, made from inside the guest's LoadLibrary. SS and SP are the caller's;
 * every other register is the entry contract's and stays changed (the caller
 * saves and restores its own CPU). 0 once the module is up, -1 if its entry
 * was never lifted or says it failed (AX = 0). */
int hal_module_init(int mi) {
    if (!image_loaded || mi < 0 || mi >= RECOMP_NUM_MODULES) return -1;
    const RecompModule *mod = &RECOMP_MODULES[mi];
    if (g_mod_inited[mi]) return 0;

    g_cpu.cs = mod->cs;
    g_cpu.ip = mod->ip;
    g_cpu.ds = mod->dgroup;
    g_cpu.es = mod->dgroup;
    g_cpu.di = mod->dgroup;    /* hInstance == DGROUP selector */
    g_cpu.cx = mod->heap;      /* NE local heap size */
    g_cpu.si = 0;              /* ES:SI = command line (empty) */
    hal_zero_stack();          /* the C0 reads stack words as args */

    fprintf(stderr, "[boot] %s: LibMain cs=%u dgroup=%u heap=%04X ss=%04X sp=%04X\n",
            mod->name, mod->cs, mod->dgroup, mod->heap, g_cpu.ss, g_cpu.sp);
    fflush(stderr);
    if (!recomp_dispatch_lookup(&g_cpu, mod->cs, mod->ip)) {
        fprintf(stderr, "%s: LibMain seg%u:%04X was never lifted\n",
                mod->name, mod->cs, mod->ip);
        return -1;
    }
    fprintf(stderr, "[boot] %s init returned (ax=%04X)\n", mod->name, g_cpu.ax);
    if (g_cpu.ax == 0) return -1;
    g_mod_inited[mi] = 1;
    return 0;
}

/* ── Dispatch (the guest call mechanism) ──
 * The lifted code is compiled C: each lifted function is a void fn(CPU*).
 * recomp_dispatch_lookup (generated in _dispatch.c) finds the function
 * by (seg, offset) and calls it. The caller sets cpu->cs/ip/sp before
 * the dispatch, and the lifted function manages its own frame. */
int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);  /* _dispatch.c */

/* A lifted call: the translator's lift keeps a table of its own for the
 * selectors it was rebased onto (svtran_lift.h); everything else is the
 * app's lift. */
static int lifted_lookup(CPU *cpu, uint16_t seg, uint16_t off) {
    return seg > SVTRAN_SEL_BASE && seg <= SVTRAN_SEL_BASE + SVTRAN_NUM_SEG
        ? svtran_dispatch_lookup(cpu, seg, off)
        : recomp_dispatch_lookup(cpu, seg, off);
}

/* ── Interrupt-time tick (RECOMP_IRQ) ──
 * The lifted code ticks at function entries and loop back-edges. When the
 * budget drains, recomp_tick resets the budget and prints the registers
 * for the first 40 trips (bring-up evidence). It does NOT deliver timers
 * or run scheduler work — the guest's WM_TIMER callbacks are posted by
 * hal_pump_timers() inside hwh_host_frame_pump (app_shell.mm), not here. */
int g_recomp_tick_budget = 1 << 20;   /* ~1M function entries per tick */

/* Tripwire: the budget drained without a dispatch — a loop is spinning.
 * Dump the registers once (bring-up evidence), then keep going. */
/* RECOMP_EXIT_AFTER_MS=<ms>: exit(0) once the run has been that long —
 * a CLEAN exit so the exit dumps ([exitdump], the scene layers, the [rle]
 * census report) and every atexit hook run. `timeout`'s SIGTERM skips all
 * of them. Polled from the guest's tick and from the frame presenter: with
 * a dialog up the engine parks in the message pump and no tick runs. */
void recomp_exit_after_poll(void) {
    static uint32_t exit_after; static uint32_t t0;
    if (!exit_after) {
        const char *e = getenv("RECOMP_EXIT_AFTER_MS");
        t0 = hal_timegettime_ms();
        if (e) exit_after = (uint32_t)strtoul(e, NULL, 10);
    }
    if (exit_after && hal_timegettime_ms() - t0 >= exit_after) {
        fprintf(stderr, "[exitafter] clean exit at %u ms\n", hal_timegettime_ms() - t0);
        exit(0);
    }
}
void recomp_tick(CPU *cpu) {
    g_recomp_tick_budget = 1 << 20;
    recomp_exit_after_poll();
    { /* THE REFILL WATCHER (RECOMP_WATCH_BUF=seg): the scene's decode
       * buffer (411A, 0x1100 bytes) is consumed once and never refilled,
       * stalling the composition. Poll the block's head each tick burst;
       * on change, log the burst with the fn-ring tail (the filler). */
      static const char *bseg_env; static uint16_t bseg; static uint32_t bnext;
      static uint8_t prevh[64];
      if (!bseg_env) { bseg_env = getenv("RECOMP_WATCH_BUF");
          if (bseg_env) bseg = (uint16_t)strtoul(bseg_env, NULL, 16); }
      if (bseg && cpu->sel_base[bseg] && (int32_t)(hal_timegettime_ms() - bnext) >= 0) {
          bnext = hal_timegettime_ms() + 200;
          const uint8_t *cur = cpu->mem + cpu->sel_base[bseg];
          if (memcmp(prevh, cur, sizeof prevh) != 0) {
              static uint32_t blast;
              if (hal_timegettime_ms() - blast > 1000) {
                  blast = hal_timegettime_ms();
                  fprintf(stderr, "[bufw] %04X head: %02X%02X%02X%02X%02X%02X%02X%02X ring:",
                          bseg, cur[0], cur[1], cur[2], cur[3],
                          cur[4], cur[5], cur[6], cur[7]);
                  for (int k = 8; k > 0; k--) {
                      const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)k) & 4095];
                      fprintf(stderr, " %s", nm ? nm + 3 : "?");
                  }
                  fprintf(stderr, "\n");
              }
              memcpy(prevh, cur, sizeof prevh);
          }
      }
    }
    static int shown;
    if (shown++ < 40)
        fprintf(stderr,
            "[tick %d] cs=%u ip=%04X ax=%04X bx=%04X cx=%04X dx=%04X "
            "si=%04X di=%04X es=%04X ds=%04X\n",
            shown, cpu->cs, cpu->ip, cpu->ax, cpu->bx, cpu->cx, cpu->dx,
            cpu->si, cpu->di, cpu->es, cpu->ds);
    if (shown == 3) dump_fn_ring(200);  /* the cycling functions */
    if (shown == 20) {
        /* Histogram the last 4096 fn entries BY NAME — a real
         * 4096-sample window, no address mapping needed. */
        struct { const char *name; unsigned n; } h[64] = {{0}};
        int hn = 0;
        unsigned total = g_fn_ring_pos < 4096u ? g_fn_ring_pos : 4096u;
        for (unsigned i = 0; i < total; i++) {
            const char *nm = g_fn_ring[(g_fn_ring_pos - 1 - i) & 4095];
            int hit = -1;
            for (int k = 0; k < hn; k++)
                if (h[k].name == nm) { hit = k; break; }
            if (hit < 0 && hn < 64) { h[hn].name = nm; hit = hn++; }
            if (hit >= 0) h[hit].n++;
        }
        fprintf(stderr, "[hist] %u entries, top by name:\n", total);
        for (int r = 0; r < 14; r++) {
            int best = -1;
            for (int k = 0; k < hn; k++)
                if (h[k].n && (best < 0 || h[k].n > h[best].n)) best = k;
            if (best < 0 || !h[best].n) break;
            fprintf(stderr, "  %5u x %s\n", h[best].n, h[best].name);
            h[best].n = 0;
        }
    }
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

/* ds:[0x50B8/BA] is MAIN16's FATAL-HANDLER slot (seg006_3FBE = set/swap;
 * seg006_01BE installs {seg6:0x0000} = the "Out of memory." + dispose +
 * abort routine). It is the RTL error machinery, NOT a task queue:
 * dispatching its content shows the fatal box and aborts. Do not pump
 * it. The runners 4050/40BA/40BE are the RTL's error/exit drivers. */
void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off) {
    trace_call(cpu, 'f', seg, off);
    if (seg == 0x59) { static unsigned m59n; if ((m59n++ % 20) == 0) fprintf(stderr, "[mov59] dispatch %04X:%04X n=%u\n", seg, off, m59n); }
    if (seg == 0x54) { static unsigned m54n; if ((m54n++ % 50) == 1) fprintf(stderr, "[dec54] dispatch %04X:%04X n=%u\n", seg, off, m54n); }
    if (seg == 0x44) { static unsigned m44n; if ((m44n++ % 10) == 1) fprintf(stderr, "[cmd44] dispatch %04X:%04X n=%u\n", seg, off, m44n); }
    { /* [VERIFY] first-tick object dump: the object whose method is called
       * through the vector at es:[bx+0x20] (seg072_0243's tick), so its
       * fields are visible at tick #1 (400C:00D2 +0x20 held 004E:04CE in
       * the working boot). */
      static int dumped;
      if (!dumped && seg == mem_read16(cpu, cpu->es, (uint16_t)(cpu->bx + 0x22))
          && off == mem_read16(cpu, cpu->es, (uint16_t)(cpu->bx + 0x20))) {
          uint16_t os = mem_read16(cpu, cpu->ds, 0x6352);
          uint16_t oo = mem_read16(cpu, cpu->ds, 0x6350);
          dumped = 1;
          fprintf(stderr, "[obj1st] vector=%04X:%04X ds=%04X es:bx=%04X:%04X 6350=%04X:%04X fields(es:bx):",
                  seg, off, cpu->ds, cpu->es, cpu->bx, os, oo);
          for (int w = 0; w < 0x30; w += 2)
              fprintf(stderr, " +%X=%04X", w, mem_read16(cpu, cpu->es, (uint16_t)(cpu->bx + w)));
          fprintf(stderr, "\n");
      } }
    static int log_disp = -1;
    if (log_disp < 0) log_disp = getenv("RECOMP_LOG_DISPATCH") ? 1 : 0;
    if (log_disp)
        fprintf(stderr, "[disp] far %04X:%04X (entry)\n", seg, off);
    int hit = (seg == 0xFFF0)
        ? dispatch_kernel_export(cpu, off)
        : lifted_lookup(cpu, seg, off);
    if (log_disp)
        fprintf(stderr, "[disp] far %04X:%04X -> ax=%04X%s\n",
                seg, off, cpu->ax, hit ? "" : " MISS");
    if (!hit) {
        if (seg == 0 && off == 0) {
            /* the notification callback dispatch — resolve to the
             * REGISTERED callback (ds:[0x4F48/0x4F4A]) */
            uint16_t cb_off = mem_read16(cpu, cpu->ds, 0x4F48);
            uint16_t cb_seg = mem_read16(cpu, cpu->ds, 0x4F4A);
            if (cb_seg && cb_off) {
                fprintf(stderr, "[nullcb] dispatching to the registered "
                        "callback %04X:%04X\n", cb_seg, cb_off);
                dispatch_far(cpu, cb_seg, cb_off);
                return;
            }
            fprintf(stderr, "[nullcb] callback is NULL, skipping\n");
            cpu->sp = (uint16_t)(cpu->sp + 4);
            return;
        }
        {   /* a MISS is a call to a target the lifter never emitted: name the
             * caller (host symbol + the guest far-return frame on the emulated
             * stack) and rate-limit per target, so a spin cannot flood the log */
            static struct { uint32_t key; unsigned n; } miss[24];
            static unsigned other;
            uint32_t key = ((uint32_t)seg << 16) | off;
            unsigned i, *cnt = &other;
            for (i = 0; i < 24 && miss[i].key; i++)
                if (miss[i].key == key) { cnt = &miss[i].n; break; }
            if (i < 24 && !miss[i].key) { miss[i].key = key; cnt = &miss[i].n; }
            (*cnt)++;
            if (*cnt <= 4 || *cnt % 500000 == 0) {
#ifdef _WIN32
                void *ra = __builtin_return_address(0);
                const char *sym = "?";
                unsigned long sym_off = (unsigned long)(uintptr_t)ra;
#else
                Dl_info di;
                void *ra = __builtin_return_address(0);
                const char *sym = (dladdr(ra, &di) && di.dli_sname) ? di.dli_sname : "?";
                unsigned long sym_off = (unsigned long)((uintptr_t)ra - (uintptr_t)di.dli_saddr);
#endif
                fprintf(stderr, "[dispatch] far MISS %04X:%04X x%u from %s+0x%lx "
                        "(guest %04X:%04X words %04X %04X %04X)\n", seg, off, *cnt, sym,
                        sym_off,
                        cpu->ss, cpu->sp, mem_read16(cpu, cpu->ss, cpu->sp),
                        mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 2)),
                        mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4)));
            }
        }
    }
}

void dispatch_near(CPU *cpu, uint16_t seg, uint16_t off) {
    trace_call(cpu, 'n', seg, off);
    uint16_t sp0 = cpu->sp;
    static int log_disp = -1;
    if (log_disp < 0) log_disp = getenv("RECOMP_LOG_DISPATCH") ? 1 : 0;
    if (log_disp)
        fprintf(stderr, "[disp] near %04X:%04X (entry)\n", seg, off);
    int hit = lifted_lookup(cpu, seg, off);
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

/* The guest arena stays mapped until process exit: exit-time readers (the
 * destructor dumps, atexit hooks) still walk guest memory. */
void hal_cleanup(void) {}

/* ── Runtime symbols that cpu.h declares as extern ── */
const char *g_fn_ring[4096];
unsigned g_fn_ring_pos = 0;
int g_fncount = 0;
int g_watch_ds = 0;
uint16_t g_wsel = 0;
/* ── Write watchpoint (cpu.h's RECOMP_WATCH_MEM hook; the pcrecomp
 * runtime's copy lives in its own main.c which is not linked here).
 * Arm with RECOMP_WATCH=seg:off (hex). Logs the first 24 writes plus
 * the function-ring tail, so the WRITER of a guest word is named. */
uint16_t g_watch_seg = 0xFFFF, g_watch_off = 0xFFFF;
int g_watch_armed = 0;
void recomp_watch_hit(uint16_t seg, uint16_t off, uint16_t val) {
    static int n = 0;
    if (!g_watch_armed) return;
    if (n++ >= 24) return;
    fprintf(stderr, "[WATCH] write %04X:%04X = %04X ring:", seg, off, val);
    for (int _i = 14; _i > 0; _i--) {
        const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)_i) & 4095];
        if (nm) fprintf(stderr, " %s", nm + 3);
    }
    fprintf(stderr, "\n");
}
__attribute__((constructor)) static void watch_env_init(void) {
    const char *w = getenv("RECOMP_WATCH");
    unsigned s, o;
    if (w && sscanf(w, "%x:%x", &s, &o) == 2) {
        g_watch_seg = (uint16_t)s; g_watch_off = (uint16_t)o;
        g_watch_armed = 1;
        fprintf(stderr, "[WATCH] armed on %04X:%04X\n", g_watch_seg, g_watch_off);
    }
}
/* [VERIFY] throwaway: trace-window — armed by the _hread shim after the
 * play map read; dumps the next N TRACE_FN entries (the stall point). */
static int tw_armed; static unsigned tw_pos;
void trace_window_arm(int entries) { tw_armed = 1; tw_pos = g_fn_ring_pos;
    (void)entries; }
void trace_window_tick(void) {
    if (0) {
        fprintf(stderr, "[tracewin] the %d entries after the play map read:\n",
                200);
        dump_fn_ring(200);
    }
}
void dump_fn_ring(int n) {
    unsigned total = g_fn_ring_pos;
    unsigned start = total > (unsigned)n ? total - (unsigned)n : 0;
    fprintf(stderr, "[fn-ring] %u entries, last %u:\n", total, total - start);
    for (unsigned i = start; i < total; i++)
        fprintf(stderr, "  %s\n", g_fn_ring[i & 4095]);
}

/* RECOMP_RING_TAIL=N: the last N lifted-function entries, printed at exit —
 * the ring as it stands when the guest aborts. */
static void ring_tail_dump(void) {
    const char *e = getenv("RECOMP_RING_TAIL");
    dump_fn_ring(e ? atoi(e) : 400);
}
__attribute__((constructor)) static void ring_tail_arm(void) {
    if (getenv("RECOMP_RING_TAIL")) atexit(ring_tail_dump);
}
void trace_window_poll(void) {
    if (tw_armed && g_fn_ring_pos - tw_pos >= 600) {
        tw_armed = 0;
        fprintf(stderr, "[tracewin] 600 entries from the arm point:\n");
        for (unsigned i = tw_pos; i < tw_pos + 600; i++)
            fprintf(stderr, "  %s\n", g_fn_ring[i & 4095]);
    }
}
/* ── Function census (RECOMP_FN_COUNT=1) ────────────────────────────
 * Every lifted function entry passes TRACE_FN, and under RECOMP_WATCH_SP
 * that ends here: the one hook that also sees the lift's direct far/near
 * calls (dispatch_far/dispatch_near see only the register-indirect ones).
 * Open addressing keyed on the name literal; reported at exit, busiest
 * first. */
#define RECOMP_FNC_BITS 17
#define RECOMP_FNC_SIZE (1u << RECOMP_FNC_BITS)
typedef struct { const char *n; unsigned long c; } FncEntry;
static FncEntry g_fnc[RECOMP_FNC_SIZE];
static int fnc_by_count(const void *a, const void *b) {
    const FncEntry *x = a, *y = b;
    if (x->c != y->c) return x->c > y->c ? -1 : 1;
    return strcmp(x->n, y->n);
}
static void fnc_report(void) {
    FncEntry *u = malloc(sizeof g_fnc);
    unsigned k = 0;
    if (!u) { fprintf(stderr, "[fnc] out of memory\n"); return; }
    for (unsigned i = 0; i < RECOMP_FNC_SIZE; i++)
        if (g_fnc[i].n) u[k++] = g_fnc[i];
    qsort(u, k, sizeof *u, fnc_by_count);
    fprintf(stderr, "[fnc] %u functions entered\n", k);
    for (unsigned i = 0; i < k; i++)
        fprintf(stderr, "[fnc] %s %lu\n", u[i].n, u[i].c);
    free(u);
}
__attribute__((constructor)) static void fnc_arm(void) {
    if (getenv("RECOMP_FN_COUNT")) atexit(fnc_report);
}
/* ── Filtered call trace (RECOMP_RING_SEGS=23,26,...) ──────────────
 * Every lifted function entry reaches recomp_sp_check (TRACE_FN under
 * RECOMP_WATCH_SP), so this is the one hook that sees each call in order:
 * it prints the entries whose lift segment is listed. RECOMP_RING_AFTER=
 * segNNN_XYYY holds the trace until that function is first entered,
 * RECOMP_RING_T0=<ms> until the guest clock reaches that time;
 * RECOMP_RING_MAX caps the lines. */
int g_ringf;
static int rs_segs[24], rs_n, rs_on, rs_max;
static uint32_t rs_t0;
static const char *rs_after;
__attribute__((constructor)) static void ring_arm(void) {
    const char *e = getenv("RECOMP_RING_SEGS");
    if (!e || !*e) return;
    if (!strcmp(e, "all")) { rs_n = -1; }
    else for (const char *p = e; *p && rs_n < 24;) {
        char *q; long v = strtol(p, &q, 10);
        if (q == p) break;
        rs_segs[rs_n++] = (int)v; p = (*q == ',') ? q + 1 : q;
    }
    rs_after = getenv("RECOMP_RING_AFTER");
    const char *m = getenv("RECOMP_RING_MAX");
    rs_max = m ? atoi(m) : 40000;
    const char *t = getenv("RECOMP_RING_T0");
    rs_t0 = t ? (uint32_t)strtoul(t, NULL, 10) : 0;
    rs_on = (rs_after || rs_t0) ? 0 : 1;
    g_ringf = rs_n != 0;
}
void recomp_ring_hit(const char *nm) {
    if (!nm) return;
    if (!rs_on) {
        if (rs_t0) { extern uint32_t hal_timegettime_ms(void);
                     if ((int32_t)(hal_timegettime_ms() - rs_t0) < 0) return; }
        else if (strcmp(nm, rs_after)) return;
        rs_on = 1;
    }
    int s = (nm[3] - '0') * 100 + (nm[4] - '0') * 10 + (nm[5] - '0');
    if (rs_n >= 0) { int hit = 0; for (int k = 0; k < rs_n; k++) if (rs_segs[k] == s) { hit = 1; break; } if (!hit) return; }
    if (rs_max-- <= 0) { g_ringf = 0; fprintf(stderr, "[ring] ==== max ====\n"); return; }
    fprintf(stderr, "[ring] %s\n", nm);
}
void recomp_sp_check(const char *nm) {
    if (g_ringf) recomp_ring_hit(nm);
    if (!g_fncount || !nm) return;
    uintptr_t h = ((uintptr_t)nm >> 3) * 2654435761u;
    unsigned i = (unsigned)(h >> 47);
    for (unsigned k = 0; k < RECOMP_FNC_SIZE; k++) {
        FncEntry *e = &g_fnc[(i + k) & (RECOMP_FNC_SIZE - 1u)];
        if (e->n == nm) { e->c++; return; }
        if (!e->n) { e->n = nm; e->c = 1; return; }
    }
}
void recomp_unreachable(const char *seg, unsigned off) {
    fprintf(stderr, "[UNLIFTED] branch into seg%s:%04X\n", seg, off);
}
void recomp_div0(const char *op) {
    /* the stock's host dumps the ring for the first one (main.c:190): the
     * site is a divide whose denominator the clock emptied */
    static int fired;
    fprintf(stderr, "[DIV0] guest %s by zero; registers left unchanged\n", op);
    if (fired++ == 0) dump_fn_ring(12);
}

/* ── The framebuffer (shared with the Metal presenter) ── */
uint8_t g_idx[640 * 460];
uint8_t g_pal[256 * 4];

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
