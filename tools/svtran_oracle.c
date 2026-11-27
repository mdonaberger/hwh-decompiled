/* svtran_oracle.c — the real svtran.dll's SVTextToPhon, run on stdin lines.
 *
 * The translator is lifted on its own (tools/svtran_oracle.sh -> the repo's
 * NE lift into work/svtran_oracle) and linked with the app's CPU host and
 * KERNEL shim (recomp/hal/cpu_platform.c, kernel16_mac.c), so the export
 * runs on the same INITTASK / GlobalAlloc the game's lifted code does. Each
 * input line becomes one call:
 *
 *   SVTextToPhon(DWORD handle, DWORD language, LPSTR buf, DWORD size, LPSTR text)
 *
 * and one line comes back: the answer (dx:ax) and buf. recomp/hal/svtts_mac.c
 * answers the same call with a decoded stand-in; this host is what that
 * stand-in is measured against (and what hwh-tts's text stages are measured
 * against).
 *
 * usage: svtran_oracle [IMAGE] [LANGUAGE] [SIZE]
 *        (default work/svtran_oracle/mem_image.bin, 1, 0x2000)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "runtime_api.h"
#include "svtts_mac.h"
#include "mem_layout.h"

extern int hal_load_image(const char *path);
extern int hal_boot_modules(void);
extern CPU *hal_cpu(void);
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
extern void KERNEL_GLOBALALLOC(CPU *cpu);
extern void KERNEL_GLOBALFREE(CPU *cpu);
extern void KERNEL_GLOBALSIZE(CPU *cpu);

/* svtran.dll exports: seg 1, movable entries (NE entry table). */
#define SVTRAN_SEG        1
#define SVTRAN_TEXTTOPHON 0x1B30

/* Scratch selectors outside the module's 1..31 and the runtime's 0x4000+ heap. */
#define SEL_TEXT  0x3000
#define SEL_BUF   0x3001
#define SEL_STACK 0x3002

/* ── The KERNEL names svtran.dll imports and the game never does ──
 * recomp/hal/kernel16_mac.c carries what HH16 needs; these are the rest,
 * each the pcrecomp reference host's implementation (runtime/win16/host/
 * win16_impl.c) with its Win32-free logic kept. */

static uint16_t ka16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void kret(CPU *cpu, int purge) { cpu->sp = (uint16_t)(cpu->sp + 4 + purge); }

/* Call one of kernel16_mac.c's own shims on a scratch frame: the shim reads
 * its Pascal arguments off SS:SP and returns through the far return address. */
static uint16_t kcall0(CPU *c, void (*fn)(CPU *)) {
    uint16_t ss = c->ss, sp = c->sp;
    c->ss = SEL_STACK; c->sp = 0xFFFE; push16(c, 0); push16(c, 0);
    fn(c);
    c->ss = ss; c->sp = sp;
    return c->ax;
}
static uint16_t kcall(CPU *c, void (*fn)(CPU *), const uint16_t *args, int n) {
    /* first argument highest: pushed first */
    uint16_t ss = c->ss, sp = c->sp;
    c->ss = SEL_STACK; c->sp = 0xFFFE;
    for (int i = 0; i < n; i++) push16(c, args[i]);
    push16(c, 0); push16(c, 0);
    fn(c);
    c->ss = ss; c->sp = sp;
    return c->ax;
}

/* LocalAlloc / LocalReAlloc / LocalFree / LocalSize: the local heap of the
 * caller's DGROUP, the NE header's heap+stack tail of the auto data segment.
 * Blocks are fixed; the handle is the near offset. Bookkeeping is on the host
 * side so a guest overrun cannot corrupt the heap's own links. */
#define LH_MAX 1024
typedef struct { uint16_t ds, lo, hi, n; uint16_t off[LH_MAX], size[LH_MAX]; } LocalHeap;
static LocalHeap g_lheap[4];
static LocalHeap *lheap(CPU *cpu) {
    for (int i = 0; i < 4; i++) if (g_lheap[i].ds == cpu->ds) return &g_lheap[i];
    for (int i = 0; i < RECOMP_NUM_MODULES; i++) {
        const RecompModule *m = &RECOMP_MODULES[i];
        if (!m->dgroup || m->dgroup != cpu->ds) continue;
        for (int k = 0; k < 4; k++) if (!g_lheap[k].ds) {
            LocalHeap *h = &g_lheap[k];
            /* the segment after DGROUP starts where it ends; the last one
             * ends at the guard region */
            uint32_t end = m->dgroup < RECOMP_NUM_SEG ? SEG_SEGMENT_BASE[m->dgroup + 1] : RECOMP_GUARD_BASE;
            uint32_t total = end - SEG_SEGMENT_BASE[m->dgroup];
            uint32_t want = (uint32_t)m->heap + m->stack;
            h->ds = cpu->ds;
            h->hi = (uint16_t)(total > 0xFFF0 ? 0xFFF0 : total);
            h->lo = (uint16_t)(((total > want ? total - want : 0x100) + 15) & 0xFFF0);
            fprintf(stderr, "[oracle] local heap ds=%04X %04X-%04X\n", h->ds, h->lo, h->hi);
            return h;
        }
    }
    return NULL;
}
static uint16_t lh_alloc(CPU *cpu, LocalHeap *h, uint16_t bytes, int zero) {
    uint16_t need = (uint16_t)(((bytes ? bytes : 1) + 3) & ~3u), at = h->lo;
    if (h->n >= LH_MAX) return 0;
    int i = 0;
    for (; i < h->n; i++) {                       /* table is sorted by offset */
        if ((uint32_t)at + need <= h->off[i]) break;
        at = (uint16_t)(h->off[i] + ((h->size[i] + 3) & ~3u));
    }
    if ((uint32_t)at + need > h->hi) return 0;
    memmove(&h->off[i + 1], &h->off[i], (size_t)(h->n - i) * sizeof h->off[0]);
    memmove(&h->size[i + 1], &h->size[i], (size_t)(h->n - i) * sizeof h->size[0]);
    h->off[i] = at; h->size[i] = bytes ? bytes : 1; h->n++;
    if (zero) for (uint16_t k = 0; k < need; k++) mem_write8(cpu, h->ds, (uint16_t)(at + k), 0);
    return at;
}
static int lh_find(LocalHeap *h, uint16_t off) {
    for (int i = 0; i < h->n; i++) if (h->off[i] == off) return i;
    return -1;
}
static void lh_free(LocalHeap *h, int i) {
    memmove(&h->off[i], &h->off[i + 1], (size_t)(h->n - i - 1) * sizeof h->off[0]);
    memmove(&h->size[i], &h->size[i + 1], (size_t)(h->n - i - 1) * sizeof h->size[0]);
    h->n--;
}

/* (wFlags@2, wBytes@0) -> near handle */
void KERNEL_LOCALALLOC(CPU *cpu) {
    uint16_t bytes = ka16(cpu, 0), flags = ka16(cpu, 2);
    LocalHeap *h = lheap(cpu);
    cpu->ax = h ? lh_alloc(cpu, h, bytes, flags & 0x40) : 0;
    kret(cpu, 4);
}
/* (hMem@0) -> 0 on success */
void KERNEL_LOCALFREE(CPU *cpu) {
    LocalHeap *h = lheap(cpu); uint16_t m = ka16(cpu, 0);
    int i = h ? lh_find(h, m) : -1;
    if (i >= 0) lh_free(h, i);
    cpu->ax = i >= 0 ? 0 : m;
    kret(cpu, 2);
}
void KERNEL_LOCALSIZE(CPU *cpu) {
    LocalHeap *h = lheap(cpu); int i = h ? lh_find(h, ka16(cpu, 0)) : -1;
    cpu->ax = i >= 0 ? h->size[i] : 0;
    kret(cpu, 2);
}
/* (hMem@4, wBytes@2, wFlags@0) */
void KERNEL_LOCALREALLOC(CPU *cpu) {
    uint16_t flags = ka16(cpu, 0), bytes = ka16(cpu, 2), m = ka16(cpu, 4);
    LocalHeap *h = lheap(cpu); int i = h ? lh_find(h, m) : -1;
    cpu->ax = 0;
    if (i >= 0) {
        uint16_t old = h->size[i];
        lh_free(h, i);
        uint16_t n = lh_alloc(cpu, h, bytes, 0);
        if (!n) n = lh_alloc(cpu, h, old, 0);    /* failed: keep the old block */
        else {
            uint16_t keep = old < bytes ? old : bytes;
            if (n != m) {
                if (n < m) for (uint16_t k = 0; k < keep; k++)
                    mem_write8(cpu, h->ds, (uint16_t)(n + k), mem_read8(cpu, h->ds, (uint16_t)(m + k)));
                else for (int k = keep - 1; k >= 0; k--)
                    mem_write8(cpu, h->ds, (uint16_t)(n + k), mem_read8(cpu, h->ds, (uint16_t)(m + k)));
            }
            if ((flags & 0x40) && bytes > old)
                for (uint16_t k = old; k < bytes; k++) mem_write8(cpu, h->ds, (uint16_t)(n + k), 0);
            cpu->ax = n;
        }
    }
    kret(cpu, 6);
}

/* (hMem@6, dwBytes@2, wFlags@0): fits -> the same handle; else a new block,
 * the old bytes copied, the old block freed (kernel16_mac.c's allocator). */
void KERNEL_GLOBALREALLOC(CPU *cpu) {
    uint16_t hMem = ka16(cpu, 6), flags = ka16(cpu, 0);
    uint32_t bytes = (uint32_t)ka16(cpu, 2) | ((uint32_t)ka16(cpu, 4) << 16);
    if (bytes == 0) bytes = 1;
    uint16_t sa[1] = { hMem };
    uint32_t old = hMem ? kcall(cpu, KERNEL_GLOBALSIZE, sa, 1) : 0;
    cpu->ax = hMem;
    if (bytes > old) {
        /* GlobalAlloc(wFlags@4, dwBytes@0): pushed first sits highest */
        uint16_t ga[3] = { flags, (uint16_t)(bytes >> 16), (uint16_t)bytes };
        uint16_t nsel = kcall(cpu, KERNEL_GLOBALALLOC, ga, 3);
        if (nsel && hMem) {
            memmove(cpu->mem + cpu->sel_base[nsel], cpu->mem + cpu->sel_base[hMem], old);
            uint16_t fa[1] = { hMem };
            kcall(cpu, KERNEL_GLOBALFREE, fa, 1);
        }
        cpu->ax = nsel;
    }
    kret(cpu, 8);
}

/* kernel16_mac.c and missing_stubs.c name these; the oracle has no window,
 * no palette and no speech surface. dos_int21 (missing_stubs.c) is real: the
 * translator's file calls go through the game's own DOS shim. */
uint8_t g_pal_pending[256 * 3];
uint16_t hal_last_msg_pt_x(void) { return 0; }
uint16_t hal_last_msg_pt_y(void) { return 0; }
uint32_t hal_last_msg_time(void) { return 0; }
void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam) {
    (void)hwnd; (void)msg; (void)wparam; (void)lparam;
}
uint16_t hal_win_alloc(const char *tag) { (void)tag; return 0; }
uint16_t hal_win_parent(uint16_t hwnd) { (void)hwnd; return 0; }
/* The three imports the lift's generated stub file answers. Its copy also
 * redefines int_handler / bios_int10 / bios_int16 / KERNEL_FATALAPPEXIT,
 * which cpu_platform.c and kernel16_mac.c already carry, so it is not linked. */
extern void dos_int21(CPU *cpu);
void KERNEL_DOS3CALL(CPU *cpu) { dos_int21(cpu); }
void KERNEL_FATALEXIT(CPU *cpu) { (void)cpu; fprintf(stderr, "[oracle] FatalExit\n"); exit(4); }
/* SVTTS ordinal 27 — the handle check SVTextToPhon makes for a non-zero
 * handle only (svtran 1:1b50). The oracle always passes handle 0. */
void SVTTS_Ord27(CPU *cpu) { fprintf(stderr, "[oracle] SVTTS.27 called\n"); cpu->ax = 0; kret(cpu, 2); }

/* Windows 3.10 (AX), DOS 5.00 (DX) */
void KERNEL_GETVERSION(CPU *cpu) { cpu->ax = 0x0A03; cpu->dx = 0x0005; kret(cpu, 0); }

/* LockSegment(seg) -> the segment; -1 means the caller's DS. Nothing moves. */
void KERNEL_LOCKSEGMENT(CPU *cpu) {
    uint16_t s = ka16(cpu, 0);
    cpu->ax = s == 0xFFFF ? cpu->ds : s;
    kret(cpu, 2);
}

/* kernel16_mac.c's name table names the wave surface; nothing here plays. */
#define WAVE_STUB(name) void name(CPU *cpu) { (void)cpu; cpu->ax = 0; }
WAVE_STUB(MMSYSTEM_WAVEOUTGETNUMDEVS)   /* 0 devices */
WAVE_STUB(MMSYSTEM_WAVEOUTGETDEVCAPS)
WAVE_STUB(MMSYSTEM_WAVEOUTOPEN)         /* MMSYSERR_BADDEVICEID would be 2; unreachable */
WAVE_STUB(MMSYSTEM_WAVEOUTCLOSE)
WAVE_STUB(MMSYSTEM_WAVEOUTPREPAREHEADER)
WAVE_STUB(MMSYSTEM_WAVEOUTUNPREPAREHEADER)
WAVE_STUB(MMSYSTEM_WAVEOUTWRITE)
WAVE_STUB(MMSYSTEM_WAVEOUTRESET)
WAVE_STUB(MMSYSTEM_WAVEOUTGETPOSITION)
WAVE_STUB(MMSYSTEM_WAVEOUTMESSAGE)
WAVE_STUB(MMSYSTEM_TIMEGETTIME)
WAVE_STUB(MMSYSTEM_SNDPLAYSOUND)

/* ── The oracle ── */

int main(int argc, char **argv) {
    const char *img = argc > 1 ? argv[1] : "work/svtran_oracle/mem_image.bin";
    uint32_t language = argc > 2 ? (uint32_t)strtoul(argv[2], NULL, 0) : 1;
    uint32_t size = argc > 3 ? (uint32_t)strtoul(argv[3], NULL, 0) : 0x2000;

    if (hal_load_image(img) != 0) return 1;
    if (hal_boot_modules() != 0) return 2;
    CPU *c = hal_cpu();

    /* three 64 KiB scratch segments at the bottom of the runtime heap */
    uint32_t scratch = c->heap_next;
    c->sel_base[SEL_TEXT] = scratch;
    c->sel_base[SEL_BUF] = scratch + 0x10000u;
    c->sel_base[SEL_STACK] = scratch + 0x20000u;
    c->heap_next = scratch + 0x30000u;
    if (c->heap_next > c->heap_end) { fprintf(stderr, "oracle: no room for scratch\n"); return 3; }

    /* SVTRAN_DIFFTEST: answer each line a second time through the app's own
     * stand-in (recomp/hal/svtts_mac.c) and print the pair; tools/
     * svtran_difftest.py compares what the two share. */
    int difftest = getenv("SVTRAN_DIFFTEST") != NULL;
    uint16_t shim_idx = 0;
    if (difftest && !svtts_resolve("SVTextToPhon", &shim_idx)) {
        fprintf(stderr, "oracle: the shim has no SVTextToPhon\n");
        return 5;
    }

    char line[8192];
    while (fgets(line, sizeof line, stdin)) {
        size_t n = strlen(line);
        while (n && (line[n - 1] == '\n' || line[n - 1] == '\r')) line[--n] = 0;

        for (int pass = 0; pass < 1 + difftest; pass++) {
            for (uint32_t i = 0; i < size && i < 0x10000u; i++)
                mem_write8(c, SEL_BUF, (uint16_t)i, 0xFF);
            for (size_t i = 0; i < n; i++) mem_write8(c, SEL_TEXT, (uint16_t)i, (uint8_t)line[i]);
            mem_write8(c, SEL_TEXT, (uint16_t)n, 0);

            /* the far-pascal frame: the callee's [bp+6] is the first argument */
            c->ss = SEL_STACK;
            c->sp = 0xFFFE;
            c->ds = RECOMP_MODULES[0].dgroup;
            c->es = RECOMP_MODULES[0].dgroup;
            push16(c, SEL_TEXT); push16(c, 0);               /* text */
            push16(c, SEL_BUF);  push16(c, 0);               /* buf */
            push16(c, (uint16_t)(size >> 16)); push16(c, (uint16_t)size);   /* size */
            push16(c, (uint16_t)(language >> 16)); push16(c, (uint16_t)language);   /* language */
            push16(c, 0); push16(c, 0);                      /* handle */
            push16(c, 0); push16(c, 0);                      /* the far return address */
            if (pass == 0) dispatch_far(c, SVTRAN_SEG, SVTRAN_TEXTTOPHON);
            else svtts_dispatch(c, shim_idx);

            if (difftest) printf("%s\t", pass == 0 ? "real" : "shim");
            printf("%04X:%04X\t", c->dx, c->ax);
            for (uint32_t i = 0; i < size && i < 0x10000u; i++) {
                uint8_t ch = mem_read8(c, SEL_BUF, (uint16_t)i);
                if (!ch) break;
                /* the buffer is text: print it as such, escapes for the rest */
                if (ch >= 0x20 && ch < 0x7F) putchar(ch);
                else printf("<%02X>", ch);
            }
            putchar('\n');
        }
        fflush(stdout);
    }
    return 0;
}
