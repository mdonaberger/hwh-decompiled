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

    /* Selector table: segments 1..RECOMP_NUM_SEG map to their image bases.
     * Dynamically allocated selectors (guest heap) start after the static
     * segments and get their own arena. */
    g_cpu.sel_base = calloc(65536, sizeof(uint32_t));
    if (!g_cpu.sel_base) return -1;
    for (int i = 0; i <= RECOMP_NUM_SEG; i++)
        g_cpu.sel_base[i] = SEG_SEGMENT_BASE[i];
    g_cpu.next_sel = RECOMP_NUM_SEG + 1;
    g_cpu.heap_next = RECOMP_IMAGE_SIZE;
    g_cpu.heap_end = g_cpu.mem_size;
    g_cpu.sel_step = 1;

    /* Guard: selectors beyond the static image + heap are invalid. */
    for (int i = RECOMP_NUM_SEG + 1; i < 65536; i++)
        g_cpu.sel_base[i] = RECOMP_GUARD_BASE;

    image_loaded = 1;
    return 0;
}

/* ── Module boot (matching the stock host's main.c:485-510) ──
 * Dispatch each DLL's LibMain in load order, then the EXE's startup. */
int hal_boot_modules(void) {
    if (!image_loaded) return -1;

    for (int mi = 0; mi < RECOMP_NUM_MODULES; mi++) {
        const RecompModule *mod = &RECOMP_MODULES[mi];
        if (!mod->cs) continue;    /* DLL with no entry = no LibMain */

        g_cpu.cs = mod->cs;
        g_cpu.ip = mod->ip;
        g_cpu.ds = mod->dgroup;
        g_cpu.es = mod->dgroup;
        g_cpu.ss = RECOMP_STACK_SEG;
        g_cpu.sp = RECOMP_STACK_SP ? RECOMP_STACK_SP : 0xFFFE;

        if (!recomp_dispatch_lookup(&g_cpu, mod->cs, mod->ip)) {
            fprintf(stderr, "%s: entry seg%u:%04X was never lifted\n",
                    mod->name, mod->cs, mod->ip);
            return -1;
        }
        fprintf(stderr, "%s init returned (ax=%04X)\n", mod->name, g_cpu.ax);
    }
    return 0;
}

/* ── Dispatch (the guest call mechanism) ──
 * The lifted code is compiled C: each lifted function is a void fn(CPU*).
 * recomp_dispatch_lookup (generated in _dispatch.c) finds the function
 * by (seg, offset) and calls it. The caller sets cpu->cs/ip/sp before
 * the dispatch, and the lifted function manages its own frame. */
int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);  /* _dispatch.c */

void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off) {
    if (!recomp_dispatch_lookup(cpu, seg, off)) {
        fprintf(stderr, "[dispatch] far MISS seg=%u off=%04X\n", seg, off);
        cpu->sp = (uint16_t)(cpu->sp + 4);  /* pop the far retaddr */
    }
}

void dispatch_near(CPU *cpu, uint16_t seg, uint16_t off) {
    if (!recomp_dispatch_lookup(cpu, seg, off)) {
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
void dump_fn_ring(int n) { (void)n; }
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
