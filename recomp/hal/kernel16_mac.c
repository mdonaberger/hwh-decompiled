/* kernel16_mac.c — macOS HAL: the KERNEL surface that the engine needs
 * for its first boot. Implements the guest's GlobalAlloc heap as a bump
 * allocator over the guest's flat arena (matching the stock host's
 * model), the task init (INITTASK sets registers + command line), and
 * the file/profile APIs through POSIX.
 *
 * The stock Win32 host (pcrecomp runtime/win16/host/win16_impl.c) is
 * the reference implementation — the same PASCAL purge-correct calling
 * convention, but backed by POSIX instead of Win32. */
#include <stdio.h>
#include <ctype.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <sys/stat.h>
#include <dirent.h>
#ifdef _WIN32
#include <direct.h>
#endif
#include "svtran_lift.h"

#include "cpu.h"
#include "runtime_api.h"
#include "mem_layout.h"
#include "svtts_mac.h"
#include "cpu_platform.h"

extern CPU *hal_cpu(void);  /* cpu_platform.c */

/* ── Guest memory access helpers ── */
static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static uint32_t rd32(CPU *cpu, uint16_t s, uint16_t o) {
    return (uint32_t)mem_read16(cpu, s, o) | ((uint32_t)mem_read16(cpu, s, (uint16_t)(o + 2)) << 16);
}
static void wr16(CPU *cpu, uint16_t s, uint16_t o, uint16_t v) { mem_write16(cpu, s, o, v); }
static void wr32(CPU *cpu, uint16_t s, uint16_t o, uint32_t v) {
    mem_write16(cpu, s, o, (uint16_t)v);
    mem_write16(cpu, s, (uint16_t)(o + 2), (uint16_t)(v >> 16));
}
void read_asciiz(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max) {
    int k = 0;
    for (; k < max - 1; k++) {
        uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
        if (!c) break;
        out[k] = (char)c;
    }
    out[k] = 0;
}

/* ── The one clock ── law: pcrecomp runtime/win16/host/win16_impl.c:1918-1926 —
 * one clock shared by GetTickCount / timeGetTime / WM_TIMER, "monotonic and
 * always advancing so the engine's calibration waits terminate". The old
 * g_ticks*33 form was FROZEN in this build: g_ticks only moved from the
 * Stage-1 pattern loop (main.c:79), which main_arm64 never runs — so
 * GetTickCount and timeGetTime answered 0 forever and every guest deadline
 * loop (GetTickCount()+N, e.g. seg062_0B26) span forever. Default = the real
 * monotonic clock; HWH_DETERMINISTIC_TICK selects the +16 ms/call counter
 * (the stock's determinism mode) for golden runs. */
/* RECOMP_CLOCK_SCALE=<num>/<den> (default 1): the golden masters ran the same
 * code with the guest clock ~4.16x ahead of our real-time clock — measured
 * twice and agreeing: (a) our play reaches the content the golden shows at
 * tick 5310 already at our tick 1275 (5310/1275 = 4.16), and (b) the play's
 * scene lands at our tick 1188 vs the golden's tick 0, needing 1188/285 =
 * 4.17. Scaling the ONE clock (guest GetTickCount/timeGetTime, the pump's
 * present gate, and the capture's tick stamp all read it) paces the play's
 * content to the golden's 135-tick narration law and pulls the scene paint to
 * ~tick 285. Present cadence and RECOMP_PRESENT_HZ are unchanged in kind: the
 * gate is 33 guest-ms, so a 4.16x clock presents at ~125 real Hz.
 * HWH_DETERMINISTIC_TICK (the +16 ms/call counter) is applied unscaled. */
static uint32_t g_virt_ms = 0;
static uint32_t g_clk_num = 1, g_clk_den = 1;   /* the guest clock against the wall */
static uint64_t g_clk_real0, g_clk_virt0;       /* the wall ms and the guest ms when the scale last took effect */
static uint64_t hal_wall_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    /* from the first call's base: the absolute monotonic ms (~1.33e9) times
     * a 4.16 scale overflows uint32 and wraps, which scrambles the capture's
     * tick stamps. */
    return (uint64_t)(ts.tv_sec * 1000u + ts.tv_nsec / 1000000u);
}
uint32_t hal_timegettime_ms(void) {
    static int det = -1;
    if (det < 0) {
        det = getenv("HWH_DETERMINISTIC_TICK") ? 1 : 0;
        const char *s = getenv("RECOMP_CLOCK_SCALE");
        if (s && *s) {
            unsigned long a = strtoul(s, (char **)&s, 10);
            unsigned long b = (*s == '/') ? strtoul(s + 1, NULL, 10) : 1;
            if (a && b) { g_clk_num = (uint32_t)a; g_clk_den = (uint32_t)b; }
        }
    }
    if (det) { g_virt_ms += 16; return g_virt_ms; }
    uint64_t ms = hal_wall_ms();
    if (!g_clk_real0) { g_clk_real0 = ms; g_clk_virt0 = 0; }
    return (uint32_t)(g_clk_virt0 + (ms - g_clk_real0) * g_clk_num / g_clk_den);
}
/* The guest clock against the wall, changed mid-run without a jump. The
 * offline render boots, loads and opens the theater at the stock's own pace
 * — the movie player divides by the intro's remaining time (seg084_0990),
 * which a scaled clock has already emptied — and then runs the show fast. */
void hal_clock_scale(uint32_t num, uint32_t den) {
    if (!num || !den || (num == g_clk_num && den == g_clk_den)) return;
    uint32_t now = hal_timegettime_ms();
    g_clk_virt0 = now;
    g_clk_real0 = hal_wall_ms();
    g_clk_num = num;
    g_clk_den = den;
}
uint32_t hal_gettickcount_ms(void) { return hal_timegettime_ms(); }
void hal_set_tick(uint32_t t) { g_virt_ms = t; }   /* Stage-1 pattern loop */
uint32_t hal_get_tick(void)   { return g_virt_ms / 33; }

/* ── Guest heap (GlobalAlloc bump allocator) ──
 * The guest heap is the region after the static image in cpu->mem.
 * GlobalAlloc'd blocks get their own selectors (matching Win16 semantics),
 * with the data area at the selector's base. */
#define MAXHEAP 512                     /* the log lists the first MAXHEAP blocks */
static unsigned g_nheap;               /* blocks handed out (log only) */
/* Requested size of every live block, indexed by its handle (== selector).
 * Uncapped on purpose. The first version kept a 512-row table; once it was
 * full a block's size read as 0, so GlobalReAlloc took every later block for
 * empty and "grew" it into a fresh one with nothing copied. The engine trims
 * each resource block to its exact size through GlobalReAlloc, so every
 * backdrop loaded after the 512th allocation came back empty (h=0, w=0).
 * law: pcrecomp runtime/win16/host/win16_impl.c:58 g_sel_size. */
uint32_t g_sel_size[0x10000];
static uint16_t g_next_sel;

/* GlobalAlloc — law: pcrecomp runtime/win16/host/win16_impl.c:120-176.
 * Bump-allocate from the flat heap, bind a fresh selector (handle == sel),
 * zero on GMEM_ZEROINIT, clear CF on success / set CF on failure. Blocks
 * over 64 KB get their 64 KB tiles mapped (sel + k) — guest huge-pointer
 * code walks past 0xFFFF by adding to the selector (__AHINCR model), and
 * without the tiles every access past the first 64 KB lands in the guard.
 * law: pcrecomp runtime/win16/cpu.h:845 cpu_tile_selectors. */
uint16_t hal_global_alloc(uint32_t bytes, uint16_t wflags) {
    CPU *c = hal_cpu();
    uint32_t base = (c->heap_next + 0xFu) & ~0xFu;
    if (bytes == 0) bytes = 16;
    uint16_t sel = 0;
    if (base + bytes <= c->heap_end && c->next_sel != 0) {
        c->heap_next = base + bytes;
        sel = c->next_sel++;
        c->sel_base[sel] = base;
        g_sel_size[sel] = bytes;
        if (g_nheap < MAXHEAP) {
            fprintf(stderr, "[kernel16] GlobalAlloc %u bytes -> sel %04X (next %04X)\n",
                    bytes, sel, c->next_sel);
            g_nheap++;
        }
        if (wflags & 0x0040 /* GMEM_ZEROINIT, win16_impl.c:114 */)
            memset(c->mem + base, 0, bytes);
        else if (bytes > 0x8000)              /* bring-up: sentinel-fill big blocks */
            memset(c->mem + base, 0xA5, bytes);
        /* huge-block tiles: tile k is sel + k; selectors between tiles alias
         * the tile below them, as the stock's cpu_tile_selectors does */
        uint16_t next = (uint16_t)(sel + 1);
        for (uint32_t off = 0x10000u; off < bytes; off += 0x10000u) {
            uint16_t tile = (uint16_t)(sel + (off >> 16));
            if (tile == 0) break;
            for (uint16_t t = next; t < tile; t++) c->sel_base[t] = base + off - 0x10000u;
            c->sel_base[tile] = base + off;
            next = (uint16_t)(tile + 1);
        }
        if (c->next_sel < next) c->next_sel = next;
    } else {
        fprintf(stderr, "[kernel16] GlobalAlloc FAIL %u bytes (base %06X + %u > heap_end %06X, next_sel %04X) -> sel 0\n",
                bytes, base, bytes, c->heap_end, c->next_sel);
    }
    return sel;
}
void KERNEL_GLOBALALLOC(CPU *cpu) {
    uint16_t sel = hal_global_alloc(a32(cpu, 0), a16(cpu, 4));
    cpu->ax = sel;
    if (sel) cpu->flags &= ~FLAG_CF; else cpu->flags |= FLAG_CF;
    ret(cpu, 6);
}
void KERNEL_GLOBALFREE(CPU *cpu) { cpu->ax = 0; ret(cpu, 2); }
void KERNEL_GLOBALLOCK(CPU *cpu) {          /* -> far ptr DX:AX = handle:0000 */
    uint16_t h = a16(cpu, 0);
    cpu->dx = h; cpu->ax = 0;
    ret(cpu, 2);
}
void KERNEL_GLOBALSIZE(CPU *cpu) {           /* (hMem@0) → DWORD size in DX:AX */
    uint32_t size = g_sel_size[a16(cpu, 0)];
    cpu->ax = (uint16_t)size;
    cpu->dx = (uint16_t)(size >> 16);
    ret(cpu, 2);
}

/* ── KERNEL: the local heap ──
 * LocalAlloc / LocalReAlloc / LocalFree / LocalSize: the local heap of the
 * caller's DGROUP, the NE header's heap+stack tail of its auto data segment.
 * HH16's own modules never import these; svtran.dll's Borland runtime does.
 * Blocks are fixed and the handle is the near offset; the bookkeeping stays
 * on the host side so a guest overrun cannot corrupt the heap's own links.
 * law: pcrecomp runtime/win16/host/win16_impl.c (KERNEL: local heap). */
#define LH_MAX 1024
typedef struct { uint16_t ds, lo, hi, n; uint16_t off[LH_MAX], size[LH_MAX]; } LocalHeap;
static LocalHeap g_lheap[4];
static LocalHeap *lheap(CPU *cpu) {
    for (int i = 0; i < 4; i++) if (g_lheap[i].ds == cpu->ds) return &g_lheap[i];
    uint16_t lo = 0, hi = 0;
    int known = 0;
    for (int i = 0; i < RECOMP_NUM_MODULES && !known; i++) {
        const RecompModule *m = &RECOMP_MODULES[i];
        /* a row on rebased selectors (a lift beside the game's) is not
         * indexed by this table: svtran_local_heap knows it */
        if (!m->dgroup || m->dgroup > RECOMP_NUM_SEG || m->dgroup != cpu->ds) continue;
        /* the segment after DGROUP starts where it ends; the last one ends
         * at the guard region */
        uint32_t end = m->dgroup < RECOMP_NUM_SEG ? SEG_SEGMENT_BASE[m->dgroup + 1] : RECOMP_GUARD_BASE;
        uint32_t total = end - SEG_SEGMENT_BASE[m->dgroup];
        uint32_t want = (uint32_t)m->heap + m->stack;
        hi = (uint16_t)(total > 0xFFF0 ? 0xFFF0 : total);
        lo = (uint16_t)(((total > want ? total - want : 0x100) + 15) & 0xFFF0);
        known = 1;
    }
    /* a module lifted beside the game's owns its own layout (svtran_lift.c) */
    if (!known && !svtran_local_heap(cpu->ds, &lo, &hi)) return NULL;
    for (int k = 0; k < 4; k++) if (!g_lheap[k].ds) {
        LocalHeap *h = &g_lheap[k];
        h->ds = cpu->ds;
        h->lo = lo;
        h->hi = hi;
        return h;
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
void KERNEL_LOCALALLOC(CPU *cpu) {          /* (wFlags@2, wBytes@0) -> near handle */
    uint16_t bytes = a16(cpu, 0), flags = a16(cpu, 2);
    LocalHeap *h = lheap(cpu);
    cpu->ax = h ? lh_alloc(cpu, h, bytes, flags & 0x40) : 0;
    ret(cpu, 4);
}
void KERNEL_LOCALFREE(CPU *cpu) {           /* (hMem@0) -> 0 on success */
    LocalHeap *h = lheap(cpu); uint16_t m = a16(cpu, 0);
    int i = h ? lh_find(h, m) : -1;
    if (i >= 0) lh_free(h, i);
    cpu->ax = i >= 0 ? 0 : m;
    ret(cpu, 2);
}
void KERNEL_LOCALSIZE(CPU *cpu) {
    LocalHeap *h = lheap(cpu); int i = h ? lh_find(h, a16(cpu, 0)) : -1;
    cpu->ax = i >= 0 ? h->size[i] : 0;
    ret(cpu, 2);
}
void KERNEL_LOCALREALLOC(CPU *cpu) {        /* (hMem@4, wBytes@2, wFlags@0) */
    uint16_t flags = a16(cpu, 0), bytes = a16(cpu, 2), m = a16(cpu, 4);
    LocalHeap *h = lheap(cpu); int i = h ? lh_find(h, m) : -1;
    cpu->ax = 0;
    if (i >= 0) {
        uint16_t old = h->size[i];
        lh_free(h, i);
        uint16_t n = lh_alloc(cpu, h, bytes, 0);
        if (!n) {
            n = lh_alloc(cpu, h, old, 0);    /* failed: keep the old block */
        } else {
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
    ret(cpu, 6);
}

/* GetVersion() -> AX = Windows version, DX = DOS version: Windows 3.10,
 * DOS 5.00 (the reference host's answer). */
void KERNEL_GETVERSION(CPU *cpu) { cpu->ax = 0x0A03; cpu->dx = 0x0005; ret(cpu, 0); }

/* LockSegment(seg) -> the segment, locked; -1 means the caller's DS. Nothing
 * moves in the flat arena, so there is nothing to lock. */
void KERNEL_LOCKSEGMENT(CPU *cpu) {
    uint16_t s = a16(cpu, 0);
    cpu->ax = s == 0xFFFF ? cpu->ds : s;
    ret(cpu, 2);
}

/* ── Task init ──
 * Borland C0 reads: AX = success, CX = stack size, DX = nCmdShow,
 * DI = hInstance, SI = hPrevInstance, ES:BX = command line. */
void KERNEL_INITTASK(CPU *cpu) {
    uint16_t hinst = RECOMP_AUTO_DATA_SEG;   /* fake hInstance == WAD DGROUP sel */
    /* The command line in the (fake) PSP at DGROUP:0080: length byte, text,
       CR. Empty, as every non-screensaver game was brought up with.
       law: pcrecomp win16_impl.c:1814-1834 — without this write, HH16's
       DGROUP:0x80 holds whatever the image loaded there (the Borland
       RTL's "cannot be run with multiple processes" string), and WinMain's
       lpCmdLine points into it, causing the scene-load to resolve to the
       error text instead of a real scene name. */
    /* [VERIFY] RECOMP_PLAY=<name.hhi>: hand the play file to WinMain's
     * lpCmdLine (the golden capture loaded plays via the UI; this feeds
     * the same string through the command line instead). */
    const char *play = getenv("RECOMP_CMDLINE_PLAY");
    if (play && *play) {
        uint16_t plen = 0;
        while (play[plen] && plen < 120) plen++;
        mem_write8(cpu, hinst, 0x80, (uint8_t)plen);
        for (uint16_t k = 0; k < plen; k++)
            mem_write8(cpu, hinst, (uint16_t)(0x81 + k), (uint8_t)play[k]);
        /* Space-pad a short name to 16 so the guest's scan ends inside the
         * padded run, then CR. A longer name gets its CR right after its
         * last character: the terminator used to be written at offset 16
         * whatever the length, which cut "c:\hhw\jjfood.hhi" (17) mid-name.
         * Then zeros — no stale-data leak past the name ("with multiple
         * processes", the RTL string that lived here in the image). */
        uint16_t end = plen < 16 ? 16 : plen;
        for (uint16_t k = plen; k < end; k++)
            mem_write8(cpu, hinst, (uint16_t)(0x81 + k), 0x20);
        mem_write8(cpu, hinst, (uint16_t)(0x81 + end), 0x0D);
        for (uint16_t k = end + 1; k < end + 25 && k < 126; k++)
            mem_write8(cpu, hinst, (uint16_t)(0x81 + k), 0x00);
        fprintf(stderr, "[initask] cmdline = \"%s\" (%u bytes)\n", play, plen);
    } else {
        mem_write8(cpu, hinst, 0x80, 0);         /* length byte = 0 (empty) */
        mem_write8(cpu, hinst, 0x81, 0x0D);      /* CR terminator */
    }
    cpu->ax = 1;                 /* success (nonzero) */
    cpu->cx = RECOMP_MODULES[RECOMP_NUM_MODULES - 1].stack;   /* the host's, last in load order */
    cpu->dx = 1;                 /* nCmdShow = SW_SHOWNORMAL */
    cpu->si = 0;                 /* hPrevInstance = none */
    cpu->di = hinst;             /* hInstance */
    /* ES:BX -> command line: the text at 0x81, as Windows hands it to WinMain.
       Kept at the (empty) length byte when there is none. */
    cpu->es = hinst; cpu->bx = 0x0080;
    cpu->bp = 0;
    ret(cpu, 0);
}

/* The handle a lifted module goes by in the guest's hands: its dgroup
 * selector where that reads as a handle — 32 and up, over Windows'
 * HINSTANCE_ERROR line — and otherwise that selector lifted over the
 * line. UNMAIN16's dgroup is 3, and a LoadLibrary answering 3 is Windows'
 * failure code: the shell read a good load of the unlock activity as "a
 * file needed for the opening activity is missing" and never asked it for
 * _SCRIPTMAIN. MAIN16's 0x3C was never under the line, so its handle is
 * what it was. */
static uint16_t hmod_of(const RecompModule *m) {
    return m->dgroup >= 32 ? m->dgroup : (uint16_t)(m->dgroup + 0x0030);
}
/* GetModuleHandle(lpModuleName@0/2): a lifted module answers with its handle
 * (hmod_of — GetProcAddress keys on it); the system modules get
 * stand-ins (KERNEL -> 0x13B, matching the stock's 0x00F0+'K') so callers
 * that only check nonzero carry on. An arg already a handle: identity.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2995-3012. */
void KERNEL_GETMODULEHANDLE(CPU *cpu) {
    uint16_t o = a16(cpu, 0), s = a16(cpu, 2);
    char name[64] = "";
    if (s) read_asciiz(cpu, s, o, name, sizeof name);
    else { cpu->ax = o; ret(cpu, 4); return; }   /* already a handle: identity */
    char base[64]; int k = 0;
    for (const char *p = name; *p && *p != '.' && k < 63; p++)
        base[k++] = (char)toupper((unsigned char)*p);
    base[k] = 0;
    cpu->ax = 0;
    for (int i = 0; i < RECOMP_NUM_MODULES; i++) {
        const RecompModule *m = &RECOMP_MODULES[i];
        char fb[32]; int j = 0;
        for (const char *p = m->file; *p && *p != '.' && j < 31; p++)
            fb[j++] = (char)toupper((unsigned char)*p);
        fb[j] = 0;
        /* a lifted DLL answers only once the program has loaded it; the host
         * EXE is running by definition */
        if ((m->is_dll ? hal_module_inited(i) : 1) &&
            (!strcmp(base, fb) || !strcasecmp(base, m->name))) {
            cpu->ax = hmod_of(m);
            break;
        }
    }
    if (!cpu->ax && (!strcmp(base, "KERNEL") || !strcmp(base, "USER") || !strcmp(base, "GDI")))
        cpu->ax = (uint16_t)(0x00F0 + base[0]);  /* nonzero, never a lifted DGROUP */
    ret(cpu, 4);
}

void dump_walk_table(CPU *cpu);   /* cpu_platform.c: bring-up */

/* ── KERNEL exports: the stock host answers GetProcAddress(KERNEL, name)
 *    with FFF0:0000..NN (pseudo-segment + export ordinal); its dispatch
 *    routes FFF0:NN to the KERNEL shim. We mirror that: the registration
 *    loop in MAIN16's init stores these pointers into its discard table —
 *    a 0 here left the 9th entry null and the walk near-called LibMain.
 *    law: pcrecomp runtime/win16/host/ne_resources.c:472 ne_proc_address,
 *    hostboot log [win16] GetProcAddress(013B, GlobalAlloc) -> FFF0:0000. */
typedef void (*KernelExport)(CPU *);
static const struct { const char *name; KernelExport fn; } KERNEL_EXPORTS[] = {
    { "GlobalAlloc",  KERNEL_GLOBALALLOC },
    { "GlobalFree",   KERNEL_GLOBALFREE },
    { "GlobalLock",   KERNEL_GLOBALLOCK },
    { "GlobalUnlock", KERNEL_GLOBALUNLOCK },
    { "GlobalHandle", KERNEL_GLOBALHANDLE },
};
#define KERNEL_NEXPORTS 5

/* MMSYSTEM exports (dispatch ordinals 0x100+): the sound surface the
 * engine resolves by name from its LoadLibrary("MMSYSTEM.DLL") handle. */
void MMSYSTEM_WAVEOUTGETNUMDEVS(CPU *cpu);
void MMSYSTEM_WAVEOUTGETDEVCAPS(CPU *cpu);
void MMSYSTEM_WAVEOUTOPEN(CPU *cpu);
void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu);
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu);
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu);
void MMSYSTEM_WAVEOUTWRITE(CPU *cpu);
void MMSYSTEM_WAVEOUTRESET(CPU *cpu);
void MMSYSTEM_WAVEOUTGETPOSITION(CPU *cpu);
void MMSYSTEM_TIMEGETTIME(CPU *cpu);
void MMSYSTEM_WAVEOUTMESSAGE(CPU *cpu);
void MMSYSTEM_SNDPLAYSOUND(CPU *cpu);
static const struct { const char *name; KernelExport fn; } MMSYSTEM_EXPORTS[] = {
    { "waveOutGetNumDevs",        MMSYSTEM_WAVEOUTGETNUMDEVS },
    { "waveOutGetDevCaps",        MMSYSTEM_WAVEOUTGETDEVCAPS },
    { "waveOutOpen",              MMSYSTEM_WAVEOUTOPEN },
    { "waveOutClose",             MMSYSTEM_WAVEOUTCLOSE },
    { "waveOutPrepareHeader",     MMSYSTEM_WAVEOUTPREPAREHEADER },
    { "waveOutUnprepareHeader",   MMSYSTEM_WAVEOUTUNPREPAREHEADER },
    { "waveOutWrite",             MMSYSTEM_WAVEOUTWRITE },
    { "waveOutReset",             MMSYSTEM_WAVEOUTRESET },
    { "waveOutGetPosition",       MMSYSTEM_WAVEOUTGETPOSITION },
    { "waveOutMessage",           MMSYSTEM_WAVEOUTMESSAGE },
    { "timeGetTime",              MMSYSTEM_TIMEGETTIME },
    { "sndPlaySound",             MMSYSTEM_SNDPLAYSOUND },   /* nothing is played */
};
#define MMSYSTEM_NEXPORTS 12
#define MMSYSTEM_ORD_BASE 0x100

/* LoadLibrary handle for SVTTS.dll / SVTRAN.dll (distinct from the
 * benign 0x0040 so GetProcAddress attributes the module). The SoftVoice
 * surface itself — the 17 exports HH16 resolves, and the engine behind
 * them — is svtts_mac.c. */
#define HMOD_SVTTS  0x0060
#define HMOD_SVTRAN 0x0061

int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off);  /* _dispatch.c */

/* The dispatch fallback for the KERNEL pseudo-segment: FFF0:NN runs the
 * NNth export shim directly (args on the guest stack; the shim's ret
 * pops the far retaddr + purge, matching the caller's push). */
int dispatch_kernel_export(CPU *cpu, uint16_t off) {
    if (off < KERNEL_NEXPORTS) { KERNEL_EXPORTS[off].fn(cpu); return 1; }
    if (off >= MMSYSTEM_ORD_BASE && off - MMSYSTEM_ORD_BASE < MMSYSTEM_NEXPORTS) {
        MMSYSTEM_EXPORTS[off - MMSYSTEM_ORD_BASE].fn(cpu);
        return 1;
    }
    if (off >= SVTTS_ORD_BASE && off - SVTTS_ORD_BASE < SVTTS_NEXPORTS)
        return svtts_dispatch(cpu, (uint16_t)(off - SVTTS_ORD_BASE));   /* svtts_mac.c: the SoftVoice surface */
    return 0;
}

/* ne_export_address — resolve an exported name to (segment, offset) in the
 * module's own numbering, via the module's NE file on disk: resident then
 * non-resident name table → ordinal → entry table.
 * law: pcrecomp runtime/win16/host/ne_resources.c:472 ne_proc_address. */
#include <stdio.h>
#include <ctype.h>
static int ne_export_address(const RecompModule *m, const char *name,
                             uint16_t *eseg, uint16_t *eoff) {
    static char cache_file[64];
    static uint8_t *cache; static uint32_t cache_size; static uint16_t cache_ne;
    if (!cache || strcmp(cache_file, m->file) != 0) {
        char path[128];
        snprintf(path, sizeof path, "iso_extract/%s", m->file);
        FILE *f = fopen(path, "rb");
        if (!f) return 0;
        fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
        free(cache);
        cache = malloc((uint32_t)sz);
        if (!cache || fread(cache, 1, (size_t)sz, f) != (size_t)sz) { fclose(f); return 0; }
        fclose(f);
        snprintf(cache_file, sizeof cache_file, "%s", m->file);
        cache_size = (uint32_t)sz;
        cache_ne = (uint16_t)*(const uint32_t *)(cache + 0x3C);
    }
    const uint8_t *d = cache;
    uint32_t ne = cache_ne;
#define RD16(p) ((uint16_t)(d[(p)] | (d[(p) + 1] << 8)))

    /* name -> ordinal: resident table (ne+0x26), then non-resident (ne+0x2C) */
    int ordinal = 0;
    uint32_t tabs[2] = { ne + RD16(ne + 0x26),
                         (uint32_t)d[ne + 0x2C] | ((uint32_t)d[ne + 0x2D] << 8) |
                         ((uint32_t)d[ne + 0x2E] << 16) | ((uint32_t)d[ne + 0x2F] << 24) };
    for (int t = 0; t < 2 && ordinal <= 0; t++) {
        uint32_t p = tabs[t];
        if (!p || p >= cache_size) continue;
        p += 1u + d[p] + 2u;                     /* skip the module-name entry */
        while (p < cache_size && d[p]) {
            int n = d[p] > 127 ? 127 : d[p];
            char nm[128];
            memcpy(nm, d + p + 1, (size_t)n); nm[n] = 0;
            int eq = 1;
            for (int i = 0; name[i] || nm[i]; i++)
                if (toupper((unsigned char)name[i]) != toupper((unsigned char)nm[i]))
                    { eq = 0; break; }
            if (eq) { ordinal = RD16(p + 1 + d[p]); break; }
            p += 1u + d[p] + 2u;
        }
    }
    if (ordinal <= 0) return 0;

    /* ordinal -> entry-table walk */
    uint32_t p = ne + RD16(ne + 0x04), end = p + RD16(ne + 0x06);
    int ord = 1;
    while (p < end && d[p]) {
        int count = d[p], type = d[p + 1];
        p += 2;
        if (type == 0) { ord += count; continue; }          /* unused ordinals */
        for (int i = 0; i < count; i++, ord++) {
            int s; uint16_t o;
            if (type == 0xFF) { s = d[p + 3]; o = RD16(p + 4); p += 6; }
            else              { s = type;     o = RD16(p + 1); p += 3; }
            if (ord == ordinal) {
                if (s == 0 || s >= 0xFE) return 0;          /* constant, not code */
                *eseg = (uint16_t)s;
                *eoff = o;
                return 1;
            }
        }
    }
    return 0;
}

void KERNEL_GETPROCADDRESS(CPU *cpu) {       /* (hModule@4, lpProcName@0/2) */
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    char name[64];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    for (int i = 0; i < KERNEL_NEXPORTS; i++) {
        if (strcmp(name, KERNEL_EXPORTS[i].name) == 0) {
            if (i == 0) dump_walk_table(cpu);   /* bring-up: table pre-registration */
            cpu->ax = (uint16_t)i;           /* off: export ordinal */
            cpu->dx = 0xFFF0;                /* seg: KERNEL pseudo-segment */
            fprintf(stderr, "[kernel16] GetProcAddress(KERNEL, %s) -> FFF0:%04X\n",
                    name, i);
            ret(cpu, 6);
            return;
        }
    }
    /* Lifted-module exports: the entry table gives (segment, offset) in the
     * module's own numbering; the far pointer the guest gets back is
     * (first_seg - 1 + segment, offset).
     * law: pcrecomp runtime/win16/host/ne_resources.c:472 ne_proc_address
     * (the boot resolves MAIN16's "_SCRIPTMAIN" this way -> 0005:1E00). */
    {
        uint16_t hmod = a16(cpu, 4);
        for (int mi = 0; mi < RECOMP_NUM_MODULES; mi++) {
            const RecompModule *m = &RECOMP_MODULES[mi];
            if (hmod_of(m) != hmod) continue;
            uint16_t eseg, eoff;
            if (ne_export_address(m, name, &eseg, &eoff)) {
                cpu->ax = eoff;
                cpu->dx = (uint16_t)(m->first_seg - 1 + eseg);
                fprintf(stderr,
                    "[kernel16] GetProcAddress(%s, %s) -> %04X:%04X\n",
                    m->name, name, cpu->dx, cpu->ax);
                ret(cpu, 6);
                return;
            }
        }
    }
    { /* SVTTS.dll / SVTRAN.dll: the SoftVoice surface (svtts_mac.c). The
       * export name is matched without a leading '_' or the "@nn"
       * decoration (HH16 asks for "SVOpenSpeech@20"). */
        uint16_t hmod = a16(cpu, 4), idx;
        char base[64];
        int b = 0;
        const char *p = name;
        if (*p == '_') p++;
        for (; *p && *p != '@' && b < 63; p++) base[b++] = *p;
        base[b] = 0;
        if ((hmod == HMOD_SVTTS || hmod == HMOD_SVTRAN) && svtts_resolve(base, &idx)) {
            cpu->ax = (uint16_t)(SVTTS_ORD_BASE + idx);
            cpu->dx = 0xFFF0;
            fprintf(stderr, "[kernel16] GetProcAddress(h=%04X, %s) -> FFF0:%04X (%s)\n",
                    hmod, name, cpu->ax, base);
            ret(cpu, 6);
            return;
        }
    }
    fprintf(stderr, "[kernel16] GetProcAddress(h=%04X, %s) -> 0000:0000\n",
            a16(cpu, 4), name);
    cpu->dx = 0;   /* the stock zeroes both words; a stale DX leaked into
                    * the RTL FreeLibrary pointers (0004:0000 at MAIN16's
                    * ds:[0x45], measured at seg004_00A3) */
    ret16(cpu, 0, 6);
}
/* LoadLibrary(lpLibFileName@0/2): MMSYSTEM gets a live handle (the engine's
 * sound init fails without it — "requires 16 bit sound"); any other name
 * gets the benign 0x0040 handle (the stock's DLLs-without-resources path).
 * law: pcrecomp runtime/win16/host/win16_impl.c:222-242. */
void KERNEL_LOADLIBRARY(CPU *cpu) {
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    char name[128];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    fprintf(stderr, "[kernel16] LoadLibrary(\"%s\")\n", name);
    char base[64]; int k = 0;
    const char *leaf = name;
    for (const char *p = name; *p; p++)
        if (*p == '\\' || *p == '/') leaf = p + 1;   /* stem after the path */
    for (const char *p = leaf; *p && *p != '.' && k < 63; p++)
        base[k++] = (char)toupper((unsigned char)*p);
    base[k] = 0;
    if (!strcmp(base, "MMSYSTEM")) { ret16(cpu, 0x0050, 4); return; }
    if (!strcmp(base, "SVTTS"))  { fprintf(stderr, "[kernel16] LoadLibrary(\"%s\") -> SVTTS handle %04X\n", name, HMOD_SVTTS);  ret16(cpu, HMOD_SVTTS, 4); return; }
    if (!strcmp(base, "SVTRAN")) { fprintf(stderr, "[kernel16] LoadLibrary(\"%s\") -> SVTRAN handle %04X\n", name, HMOD_SVTRAN); ret16(cpu, HMOD_SVTRAN, 4); return; }
    /* HWH LoadLibrary's MAIN16.DLL BY PATH: the stem must match the lifted
     * modules or the DLL "loads twice" (0x0040 stand-in vs the lifted
     * dgroup) and GetProcAddress(0x0040, _SCRIPTMAIN) finds nothing — the
     * game's "opening activity is missing" box. law: pcrecomp
     * runtime/win16/host/ne_resources.c:240 ne_loadlib (stem match). */
    for (int mi = 0; mi < RECOMP_NUM_MODULES; mi++) {
        const RecompModule *m = &RECOMP_MODULES[mi];
        if (strchr(m->name, '.')) continue;   /* lifted names have no dot */
        if (strlen(m->name) == (size_t)k && !memcmp(m->name, base, k)) {
            /* The loader's call: this module's LibMain runs now if it never
             * did, on this stack — the order the stock has (the host's
             * runtime is up first; cpu_platform.c). The registers are the
             * caller's again afterwards; only AX carries the verdict. */
            /* Only the registers are the caller's again afterwards: the
             * heap cursor and the selector counter belong to the guest as
             * a whole, and rolling them back handed every block the init
             * allocated (MAIN16's near heap among them) to the next
             * GlobalAlloc -- the far heap's arena took the selector of the
             * runtime's heap segment, and the runtime wrote over the
             * arena's free-run record (the unlocked open's hang). */
            CPU saved = *cpu;
            int rc = hal_module_inited(mi) ? 0 : hal_module_init(mi);
            uint32_t heap_next = cpu->heap_next;
            uint16_t next_sel = cpu->next_sel;
            *cpu = saved;
            cpu->heap_next = heap_next;
            cpu->next_sel = next_sel;
            if (rc != 0) {
                fprintf(stderr, "[kernel16] LoadLibrary(\"%s\") -> failed: %s did not initialise\n",
                        name, m->name);
                ret16(cpu, 0, 4);            /* under 32: Windows' failure answer */
                return;
            }
            fprintf(stderr, "[kernel16] LoadLibrary(\"%s\") -> lifted %s (handle %04X, dgroup %04X)\n",
                    name, m->name, hmod_of(m), m->dgroup);
            ret16(cpu, hmod_of(m), 4);
            return;
        }
    }
    ret16(cpu, 0x0040, 4);
}
void KERNEL_FREELIBRARY(CPU *cpu) {          /* (hLibModule@0) */
    ret16(cpu, 1, 2);
}

/* ── File I/O ── */
#define NFILES 64
static FILE *g_files[NFILES];
static int g_nfiles;

/* ── Guest path mapping ──
 * The engine opens everything by absolute guest paths ("C:\HHW\...",
 * "E:\HOLLYWD\...", the alternate directory from prefs.ini). Map them into
 * the data root by longest matching path tail, like the stock host.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2158 map_guest_path. */
#define HWH_DATA_DIR "extracted"
#define HWH_CD_DIR "iso_extract"
#define HWH_GAME_DIR "work/hostbuild/game"   /* the staged game dir: theatrix.ini,
                                              * the 54-byte skip-logo WMO (the
                                              * stock's game root, main.c) */

char hwh_guest_cwd[512] = "";   /* the guest's current directory (int21 3B) */

/* Resolve a candidate host path, falling back to component-by-component
 * case-insensitive directory lookup on case-sensitive filesystems (Linux),
 * and write the resolved on-disk path back into `cand`. */
static int probe_file(char *cand, size_t candsz) {
    FILE *probe = fopen(cand, "rb");
    if (probe) { fclose(probe); return 1; }
    char work[512];
    snprintf(work, sizeof work, "%s", cand);
    char resolved[512] = "";
    size_t rlen = 0;
    char *p = work;
    if (*p == '/') {
        resolved[rlen++] = '/';
        resolved[rlen] = 0;
        while (*p == '/') p++;
    }
    while (*p) {
        char *slash = strchr(p, '/');
        if (slash) *slash = 0;
        const char *dirp = rlen ? resolved : ".";
        DIR *d = opendir(dirp);
        if (!d) return 0;
        const char *found = NULL;
        char match[256];
        struct dirent *de;
        while ((de = readdir(d)) != NULL) {
            if (strcasecmp(de->d_name, p) == 0) {
                snprintf(match, sizeof match, "%s", de->d_name);
                found = match;
                break;
            }
        }
        closedir(d);
        if (!found) return 0;
        if (rlen > 0 && resolved[rlen - 1] != '/') {
            if (rlen + 1 >= sizeof resolved) return 0;
            resolved[rlen++] = '/';
        }
        size_t mlen = strlen(found);
        if (rlen + mlen >= sizeof resolved) return 0;
        memcpy(resolved + rlen, found, mlen + 1);
        rlen += mlen;
        if (!slash) break;
        p = slash + 1;
        while (*p == '/') p++;
    }
    probe = fopen(resolved, "rb");
    if (!probe) return 0;
    fclose(probe);
    snprintf(cand, candsz, "%s", resolved);
    return 1;
}

/* ── Layered VFS / Mod & Hollywood-1995 Asset Pack Mounts (R-04 / R-10) ──
 * Resolution order:
 *   1. User-registered high-priority mounts (active play mods / user mods / asset edits)
 *   2. Original Hollywood (1995) asset pack root (RECOMP_HW95_DIR or hollywood95/)
 *   3. Base game roots (extracted/, iso_extract/, work/hostbuild/game/, guest cwd)
 */
#define HWH_MAX_MOUNTS 64
static struct {
    char dir[512];
    int priority;
    int active;
} g_vfs_mounts[HWH_MAX_MOUNTS];
static int g_vfs_nmounts;

int hwh_vfs_add_mount(const char *dir, int priority) {
    if (!dir || !*dir || g_vfs_nmounts >= HWH_MAX_MOUNTS) return -1;
    for (int i = 0; i < g_vfs_nmounts; i++) {
        if (g_vfs_mounts[i].active && strcmp(g_vfs_mounts[i].dir, dir) == 0) {
            g_vfs_mounts[i].priority = priority;
            return i;
        }
    }
    int idx = g_vfs_nmounts++;
    snprintf(g_vfs_mounts[idx].dir, sizeof g_vfs_mounts[idx].dir, "%s", dir);
    g_vfs_mounts[idx].priority = priority;
    g_vfs_mounts[idx].active = 1;
    /* Keep sorted descending by priority (highest priority checked first) */
    for (int i = idx; i > 0 && g_vfs_mounts[i].priority > g_vfs_mounts[i - 1].priority; i--) {
        typeof(g_vfs_mounts[0]) tmp = g_vfs_mounts[i];
        g_vfs_mounts[i] = g_vfs_mounts[i - 1];
        g_vfs_mounts[i - 1] = tmp;
    }
    return idx;
}

void hwh_vfs_clear_mounts(void) { g_vfs_nmounts = 0; }

int hwh_vfs_mount_count(void) { return g_vfs_nmounts; }

const char *hwh_vfs_mount_dir(int idx) {
    return (idx >= 0 && idx < g_vfs_nmounts && g_vfs_mounts[idx].active) ? g_vfs_mounts[idx].dir : NULL;
}

static int vfs_try_mounts(const char **seg, int nseg, char *host, int hostsz) {
    for (int m = 0; m < g_vfs_nmounts; m++) {
        if (!g_vfs_mounts[m].active) continue;
        for (int k = 0; k < nseg; k++) {
            char cand[512], *w = cand;
            w += snprintf(cand, sizeof cand, "%s/", g_vfs_mounts[m].dir);
            for (const char *r = seg[k]; *r && w < cand + sizeof cand - 1; r++)
                *w++ = (*r == '\\') ? '/' : *r;
            *w = 0;
            if (probe_file(cand, sizeof cand)) {
                fprintf(stderr, "[vfs] mount[%d] \"%s\" -> \"%s\"\n", m, seg[0], cand);
                snprintf(host, hostsz, "%s", cand);
                return 1;
            }
        }
    }
    /* Original Hollywood (1995) asset pack root (R-04) */
    const char *hw95_roots[2] = { getenv("RECOMP_HW95_DIR"), "hollywood95" };
    for (int h = 0; h < 2; h++) {
        if (!hw95_roots[h] || !*hw95_roots[h]) continue;
        for (int k = 0; k < nseg; k++) {
            char cand[512], *w = cand;
            w += snprintf(cand, sizeof cand, "%s/", hw95_roots[h]);
            for (const char *r = seg[k]; *r && w < cand + sizeof cand - 1; r++)
                *w++ = (*r == '\\') ? '/' : *r;
            *w = 0;
            if (probe_file(cand, sizeof cand)) {
                fprintf(stderr, "[vfs] hw95 \"%s\" -> \"%s\"\n", seg[0], cand);
                snprintf(host, hostsz, "%s", cand);
                return 1;
            }
        }
    }
    return 0;
}

static void serve_skip_logo(void);   /* the RECOMP_SKIP_LOGO stand-in, below */
/* The staged game dir — the stock's game root (C:\HHW): where the launcher
   * stages a play for the engine to open by bare name. */
const char *hwh_game_dir(void) { return HWH_GAME_DIR; }
int map_guest_path(const char *g, char *host, int hostsz) {
    /* strip control bytes (the cmdline play name carries a trailing CR
     * that must not reach the host filename) */
    char clean[512]; unsigned ci = 0;
    for (const char *r = g; *r && ci < sizeof clean - 1; r++)
        if ((unsigned char)*r >= 0x20) clean[ci++] = *r;
    clean[ci] = 0;
    while (ci && clean[ci-1] == ' ') clean[--ci] = 0;   /* trailing pad */
    g = clean;
    if (!g[0]) return 0;
    { /* A path the file dialogs chose comes back as the engine writes paths,
       * under a drive letter: "C:\HHW\name" for a file in its own folder
       * falls through to the roots below like any guest path; "C:\HWH\…"
       * is a host path ("C:\HWH\Users\…\play.hhi"), used as it is. */
      char hostish[512];
      unsigned k = 0;
      for (const char *r = g; *r && k < sizeof hostish - 1; r++) hostish[k++] = *r == '\\' ? '/' : *r;
      hostish[k] = 0;
      const char *h = (hostish[0] && hostish[1] == ':') ? hostish + 2 : hostish;
      if (!strncmp(h, "/HWH/", 5)) {
          /* as chosen, whether or not it is there yet: a file being saved
           * is not, and it must land where the panel put it */
          h += 4;
          fprintf(stderr, "[map] \"%s\" -> \"%s\" (as chosen)\n", g, h);
          snprintf(host, hostsz, "%s", h);
          return 1;
      }
    }
    const char *seg[16];
    int nseg = 0;
    seg[nseg++] = g;
    for (const char *q = g; *q && nseg < 16; q++)
        if ((*q == '\\' || *q == '/') && q[1]) seg[nseg++] = q + 1;
    if (vfs_try_mounts(seg, nseg, host, hostsz)) return 1;
    { /* RECOMP_SKIP_LOGO's stand-in outranks the data root: the staged game
       * dir's 54-byte movie answers before extracted/ opens the real 804 KB
       * one. The roots below put the data root first, which silently
       * defeated the deviation — every launch played the whole intro. */
      static int want = -1;
      if (want < 0) want = getenv("RECOMP_SKIP_LOGO") && atoi(getenv("RECOMP_SKIP_LOGO")) ? 1 : 0;
      if (want && !strcasecmp(seg[nseg - 1], "Hob_Logo.wmo")) {
          serve_skip_logo();
          char cand[512];
          snprintf(cand, sizeof cand, "%s/Hob_Logo.wmo", HWH_GAME_DIR);
          if (probe_file(cand, sizeof cand)) {
              fprintf(stderr, "[map] \"%s\" -> \"%s\" (the skip-logo stand-in)\n", g, cand);
              snprintf(host, hostsz, "%s", cand);
              return 1;
          }
      }
    }
    static const char *roots[4] = { HWH_DATA_DIR, HWH_CD_DIR, HWH_GAME_DIR, "" };
    char cwd_prefix[520] = "";
    if (hwh_guest_cwd[0]) snprintf(cwd_prefix, sizeof cwd_prefix, "%s/", hwh_guest_cwd);
    for (int root = 0; root < 4; root++) {
        for (int k = 0; k < nseg; k++) {
            char cand[512], *w = cand;
            if (root == 3 && cwd_prefix[0])
                w += snprintf(cand, sizeof cand, "%s", cwd_prefix);
            else if (roots[root][0])
                w += snprintf(cand, sizeof cand, "%s/", roots[root]);
            for (const char *r = seg[k]; *r && w < cand + sizeof cand - 1; r++)
                *w++ = (*r == '\\') ? '/' : *r;
            *w = 0;
            fprintf(stderr, "[map?] \"%s\" cand=\"%s\"\n", g, cand);
            if (probe_file(cand, sizeof cand)) {
                fprintf(stderr, "[map] \"%s\" -> \"%s\"\n", g, cand);
                snprintf(host, hostsz, "%s", cand); return 1;
            }
        }
    }
    /* report the leaf under the data root, as before */
    const char *leaf = seg[nseg - 1];
    if (!*leaf) return 0;
    snprintf(host, hostsz, "%s/%s", HWH_DATA_DIR, leaf);
    return 1;
}

static FILE *file_get(uint16_t h) {
    return (h >= 1 && h <= NFILES) ? g_files[h - 1] : NULL;
}
static void file_release(uint16_t h) {
    if (h >= 1 && h <= NFILES) g_files[h - 1] = NULL;
}

static char g_current_hhi_path[512];
const char *hwh_current_play_path(void) { return g_current_hhi_path; }
static void note_play_path(const char *p) {
    if (!p || !*p) return;
    size_t n = strlen(p);
    if (n > 4 && strcasecmp(p + n - 4, ".hhi") == 0)
        snprintf(g_current_hhi_path, sizeof g_current_hhi_path, "%s", p);
}

static int16_t file_open(const char *path, const char *mode) {
    char mapped[512];
    int ok = map_guest_path(path, mapped, sizeof mapped);
    const char *final = ok ? mapped : path;
    if (ok) note_play_path(mapped);
    fprintf(stderr, "[file] open guest=\"%s\" -> \"%s\" (%s)\n",
            path, final, ok ? "mapped" : "direct");
    FILE *f = fopen(final, mode);
    if (!f) return -1;
    for (int i = 0; i < NFILES; i++) {
        if (!g_files[i]) { g_files[i] = f; return (int16_t)(i + 1); }
    }
    fclose(f);
    return -1;
}

/* OpenFile(lpFileName, lpReOpenBuff, wStyle): style@0, OFSTRUCT@2/4,
 * name@6/8. OF_EXIST (0x4000) probes without keeping the handle;
 * OF_CREATE (0x1000) truncates. OFSTRUCT: cBytes@0, fFixedDisk@1,
 * nErrCode@2, reserved@4, szPathName@8.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2821-2847. */
void KERNEL_OPENFILE(CPU *cpu) {
    uint16_t style = a16(cpu, 0);
    uint16_t boff  = a16(cpu, 2), bseg = a16(cpu, 4);
    uint16_t noff  = a16(cpu, 6), nseg = a16(cpu, 8);
    char name[192];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    fprintf(stderr, "[kernel16] OpenFile(style=%04X, \"%s\")\n", style, name);

    char host[512];
    int mapped = map_guest_path(name, host, sizeof host);
    fprintf(stderr, "[kernel16]   -> host=\"%s\" mapped=%d\n", mapped ? host : "-", mapped);
    if (style & 0x4000) {                    /* OF_EXIST: report, don't keep open */
        FILE *f = mapped ? fopen(host, "rb") : NULL;
        if (f) fclose(f);
        cpu->ax = f ? 1 : 0xFFFF;
        fprintf(stderr, "[kernel16]   -> OF_EXIST ax=%04X\n", cpu->ax);
    } else {
        const char *mode = (style & 0x1000) ? "w+b" : (style & 3) ? "r+b" : "rb";
        cpu->ax = (uint16_t)file_open(host, mode);
        if ((int16_t)cpu->ax < 0) cpu->ax = 0xFFFF;
    }
    if (bseg) {
        mem_write8(cpu, bseg, boff, (uint8_t)sizeof(name));
        mem_write8(cpu, bseg, (uint16_t)(boff + 1), 0);    /* fFixedDisk: not fixed */
        mem_write16(cpu, bseg, (uint16_t)(boff + 2), (uint16_t)(cpu->ax == 0xFFFF ? 2 : 0));
        int i = 0;
        for (; name[i] && i < 127; i++)
            mem_write8(cpu, bseg, (uint16_t)(boff + 8 + i), (uint8_t)name[i]);
        mem_write8(cpu, bseg, (uint16_t)(boff + 8 + i), 0);
    }
    ret(cpu, 10);
}

void KERNEL__LOPEN(CPU *cpu) {               /* _lopen(lpPathName@2/4, iReadWrite@0) */
    uint16_t rw   = a16(cpu, 0);
    uint16_t noff = a16(cpu, 2), nseg = a16(cpu, 4);
    char name[256];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    fprintf(stderr, "[kernel16] _lopen(\"%s\", rw=%04X)\n", name, rw);
    int16_t h = file_open(name, (rw & 0x02) ? "r+b" : "rb");
    ret16(cpu, (uint16_t)h, 6);
}
void KERNEL__LCREAT(CPU *cpu) {              /* _lcreat(lpPathName@2/4, attr@0) */
    uint16_t noff = a16(cpu, 2), nseg = a16(cpu, 4);
    char name[256];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    int16_t h = file_open(name, "w+b");
    ret16(cpu, (uint16_t)h, 6);
}
/* KERNEL.82 _lclose(hFile@0) — through the shared file table */
void KERNEL__LCLOSE(CPU *cpu) {              /* (hFile@0) */
    uint16_t noff = a16(cpu, 0);
    (void)noff;
    uint16_t h = a16(cpu, 0);
    FILE *f = file_get(h);
    if (f) { fclose(f); file_release(h); cpu->ax = 0; }
    else cpu->ax = 0xFFFF;
    ret(cpu, 2);
}

/* _lread(hFile@6, lpBuffer@2/4, wBytes@0) → bytes read.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2864. */
void KERNEL__LREAD(CPU *cpu) {
    uint16_t n    = a16(cpu, 0);
    uint16_t boff = a16(cpu, 2), bseg = a16(cpu, 4);
    uint16_t h    = a16(cpu, 6);
    FILE *f = file_get(h);
    fprintf(stderr, "[kernel16] _lread(h=%u n=%u)\n", h, n);
    uint16_t got = 0;
    if (f) {
        for (; got < n; got++) {
            int cch = fgetc(f);
            if (cch < 0) break;
            mem_write8(cpu, bseg, (uint16_t)(boff + got), (uint8_t)cch);
        }
        cpu->ax = got;
        if (got < n) cpu->dx = 0;
    } else { cpu->ax = 0xFFFF; cpu->dx = 0xFFFF; }
    ret(cpu, 8);
}

/* _lwrite(hFile@6, lpBuffer@2/4, wBytes@0) → bytes written.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2906. */
void KERNEL__LWRITE(CPU *cpu) {
    uint16_t n = a16(cpu, 0), boff = a16(cpu, 2), bseg = a16(cpu, 4);
    FILE *f = file_get(a16(cpu, 6));
    uint16_t i = 0;
    if (f) {
        for (; i < n; i++)
            if (fputc(mem_read8(cpu, bseg, (uint16_t)(boff + i)), f) < 0) break;
    }
    cpu->ax = i;
    ret(cpu, 8);
}

/* _llseek(hFile@6, lOffset@2/4, nOrigin@0) → DWORD new offset DX:AX.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2924. */
void KERNEL__LLSEEK(CPU *cpu) {
    uint16_t origin = a16(cpu, 0);
    int32_t  off    = (int32_t)a32(cpu, 2);
    uint16_t h      = a16(cpu, 6);
    FILE *f = file_get(h);
    long pos = -1;
    if (f && fseek(f, off, origin == 1 ? SEEK_CUR : origin == 2 ? SEEK_END : SEEK_SET) == 0)
        pos = ftell(f);
    { static unsigned sn; if ((sn++ % 20) == 0)
        fprintf(stderr, "[llseek] h=%u origin=%u off=%d -> pos=%ld\n", h, origin, off, pos); }
    if (h == 15 && off > 1000) {
        fprintf(stderr, "[waveread] h=15 off=%d\n", off);
    }
    cpu->ax = (uint16_t)(pos < 0 ? 0xFFFFu : (uint32_t)pos & 0xFFFFu);
    cpu->dx = (uint16_t)(pos < 0 ? 0xFFFFu : ((uint32_t)pos >> 16) & 0xFFFFu);
    ret(cpu, 8);
}

/* _hread(hFile@8, lpBuffer@4/6, cbBytes@0/2) → bytes as LONG DX:AX.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2890-2904. */
void KERNEL__HREAD(CPU *cpu) {
    uint32_t n    = (uint32_t)a16(cpu, 0) | ((uint32_t)a16(cpu, 2) << 16);
    uint16_t boff = a16(cpu, 4), bseg = a16(cpu, 6);
    uint16_t h    = a16(cpu, 8);
    FILE *f = file_get(h);
    long fpos = f ? ftell(f) : -1;
    { /* [VERIFY] throwaway: after the play map read (n=240 pos=566, the
         * dialog path's second read), arm a 200-entry trace window —
         * the next 200 lifted entries = the stall point. */
      extern void trace_window_arm(int entries);
      if (n == 240 && fpos == 566) {
          trace_window_arm(600);
          fprintf(stderr, "[tracewin] armed after the map read\n");
      } }
    CPU *c = hal_cpu();
    fprintf(stderr, "[kernel16] _hread(h=%u n=%u pos=%ld buf=%04X:%04X base=%08X)\n", h, n, fpos, bseg, boff,
            bseg < 65536 ? c->sel_base[bseg] : 0);
    /* Dynamic selectors (GlobalAlloc tiles, 0x4000+) are valid buffer targets:
     * sel_base[] covers them (KERNEL_GLOBALALLOC wires each tile). The
     * RECOMP_NUM_SEG bound silently dropped every map/payload read into a
     * heap block — the RF dir parsed garbage and the boot died at ExitToShell.
     * law: pcrecomp runtime/win16/host/win16_impl.c:2895 (no bound). */
    uint32_t base = c->sel_base[bseg];
    base += boff;
    uint32_t got = 0;
    if (f && base < c->mem_size) {
        if (n > c->mem_size - base) n = c->mem_size - base;
        got = (uint32_t)fread(c->mem + base, 1, n, f);
        /* [VERIFY] the band-descriptor capture: the MOVI player reads an
         * 8-byte band header into ds:72E4 before each band — the 4 words
         * = the band's rect (the placement the composite needs!) */
        if (n == 8 && bseg == 0x67 && boff == 0x72E4 && got == 8) {
            extern uint32_t hal_timegettime_ms(void);
            fprintf(stderr, "[bandhdr] t=%u pos=%ld %c%c%c%c w2=%04X w3=%04X\n",
                    hal_timegettime_ms(), fpos,
                    mem_read8(c, bseg, boff), mem_read8(c, bseg, (uint16_t)(boff + 1)),
                    mem_read8(c, bseg, (uint16_t)(boff + 2)), mem_read8(c, bseg, (uint16_t)(boff + 3)),
                    (unsigned)mem_read16(c, bseg, (uint16_t)(boff + 4)),
                    (unsigned)mem_read16(c, bseg, (uint16_t)(boff + 6)));
        }
        fprintf(stderr, "[kernel16] _hread -> got=%u eof=%d err=%d newpos=%ld\n", got, feof(f), ferror(f), ftell(f));
        cpu->ax = (uint16_t)got; cpu->dx = (uint16_t)(got >> 16);
    } else {
        cpu->ax = 0xFFFF; cpu->dx = 0xFFFF;  /* HFILE_ERROR as a LONG */
    }
    ret(cpu, 10);
}

/* _hwrite(hFile@8, lpBuffer@4/6, cbBytes@0/2) → the bytes written as a LONG
 * in DX:AX, or -1. The engine saves a play with it, and takes any count
 * short of the request for an I/O error. A count of 0xFFFFFFFF closes the
 * file. */
void KERNEL__HWRITE(CPU *cpu) {
    uint32_t n = (uint32_t)a16(cpu, 0) | ((uint32_t)a16(cpu, 2) << 16);
    uint16_t boff = a16(cpu, 4), bseg = a16(cpu, 6);
    uint16_t h = a16(cpu, 8);
    FILE *f = file_get(h);
    CPU *c = hal_cpu();
    uint32_t base = c->sel_base[bseg] + boff, put = 0;
    if (f && n == 0xFFFFFFFFu) {
        fclose(f);
        file_release(h);
    } else if (f && base < c->mem_size) {
        if (n > c->mem_size - base) n = c->mem_size - base;
        put = (uint32_t)fwrite(c->mem + base, 1, n, f);
        fprintf(stderr, "[kernel16] _hwrite(h=%u n=%u) -> put=%u err=%d pos=%ld\n", h, n, put, ferror(f), ftell(f));
    } else {
        cpu->ax = 0xFFFF; cpu->dx = 0xFFFF;   /* HFILE_ERROR as a LONG */
        ret(cpu, 10);
        return;
    }
    cpu->ax = (uint16_t)put;
    cpu->dx = (uint16_t)(put >> 16);
    ret(cpu, 10);
}

/* GetModuleFileName(hModule@6, lpBuffer@2/4, nSize@0) → the module's file.
 * hModule is the module's DGROUP selector; 0 answers the host module.
 * law: pcrecomp runtime/win16/host/win16_impl.c (the GetModuleFileName port).
 * The guest_dir prefix mirrors the stock's recomp_game.guest_dir — the
 * install root the engine was launched from. */
void KERNEL_GETMODULEFILENAME(CPU *cpu) {
    uint16_t nsize = a16(cpu, 0), off = a16(cpu, 2), seg = a16(cpu, 4);
    uint16_t hmod = a16(cpu, 6);
    const char *file = "HH16.EXE";
    for (int i = 0; i < RECOMP_NUM_MODULES; i++) {
        if (RECOMP_MODULES[i].dgroup == hmod) { file = RECOMP_MODULES[i].file; break; }
    }
    char path[192];
    snprintf(path, sizeof path, "C:\\HHW\\%s", file);
    uint16_t i = 0;
    for (; path[i] && i + 1 < nsize; i++)
        mem_write8(cpu, seg, (uint16_t)(off + i), (uint8_t)path[i]);
    mem_write8(cpu, seg, (uint16_t)(off + i), 0);
    cpu->ax = i;
    ret(cpu, 8);
}

/* ── Profile reads (prefs.ini / engine.ini) ── */
static char g_ini_buf[64 * 1024];
static int g_ini_loaded;
static const char *g_ini_path;

static void load_ini(const char *path) {
    if (g_ini_loaded && g_ini_path && strcmp(g_ini_path, path) == 0) return;
    g_ini_loaded = 0;
    FILE *f = fopen(path, "rb");
    fprintf(stderr, "[ini] load_ini(\"%s\") -> %s\n", path, f ? "opened" : "FAILED");
    if (!f) return;
    size_t n = fread(g_ini_buf, 1, sizeof g_ini_buf - 1, f);
    fclose(f);
    g_ini_buf[n] = 0;
    g_ini_path = path;
    g_ini_loaded = 1;
}

/* ini_find returns a line-bounded copy in a static buffer: the raw file
 * pointer ran past the line's newline, so every value the engine received
 * trailed into the next line ("Hollywd", "E:\" + blank lines). */
static char g_ini_val[256];
static const char *ini_find(const char *section, const char *key) {
    if (!g_ini_loaded) return NULL;
    char hdr[80];
    snprintf(hdr, sizeof hdr, "[%s]", section);
    const char *p = g_ini_buf;
    while (*p) {
        if (*p == '[' && strncasecmp(p, hdr, strlen(hdr)) == 0) {
            p += strlen(hdr);
            while (*p == '\r' || *p == '\n') p++;
            /* scan keys in this section */
            while (*p && *p != '[') {
                const char *eol = strchr(p, '\n');
                if (!eol) eol = p + strlen(p);
                if (key && strncasecmp(p, key, strlen(key)) == 0 && p[strlen(key)] == '=') {
                    const char *v = p + strlen(key) + 1;
                    size_t n = 0;
                    for (; v + n < eol && n < sizeof g_ini_val - 1; n++)
                        if (v[n] == '\r') break;
                    memcpy(g_ini_val, v, n);
                    g_ini_val[n] = 0;
                    return g_ini_val;
                }
                p = *eol ? eol + 1 : eol;
            }
            break;
        }
        p = strchr(p, '\n');
        if (!p) break;
        p++;
    }
    return NULL;
}

/* ── Registration ──
 * The port is the registered program: a play of either save format opens
 * and plays, Hollywood's (version 100) as well as Hollywood High's. The
 * stock is registered by THEATRIX.INI's [CVPP] ID950, a challenge, and
 * ID951, its response; unregistered, it refuses a version-100 play. Its
 * file factory then finds nothing for eleven of the play's objects,
 * builds stand-ins and signals them by throwing, and the handler that
 * catches them shows "Whoops! This show was created using the original
 * "Hollywood."…" (seg010_0DD3 → seg023_13B0 → seg023_038B, which tests
 * the version word alone; measured 2026-11-30: eleven throws and the box
 * with ID951 absent, none with a valid one). The response is the
 * validator's own function of the challenge (seg054_0F4F: the hash
 * seg054_10C2 over the challenge as seg054_1126 packs it, the validator's
 * tag in the high word), so the port writes a valid pair into the staged
 * file before the guest first reads it: the challenge the file names, or
 * the program's own (ds:[0x3666]) when it names none. RECOMP_REGISTERED=0
 * leaves the file alone — the stock's unregistered program.
 * keygen/keygen.py is the same computation. */
static const char KG_ALPHABET[] = "2BCD3FGH4JKLMN5PQRST67W8YZ";   /* ds:[0x3714] */
static const int32_t KG_TABLE[20][2] = {                          /* ds:[0x3674]: mult, div */
    {12549, 84}, {521, 6516}, {8468, 1643}, {1383, 43549}, {6131, 4698},
    {441, 2867}, {65416, 5196}, {1354, 35435}, {4680, 64}, {864, 54},
    {1681, 6163}, {134, 8182}, {184, 7961}, {3211, 8798}, {43513, 5435},
    {1646, 8161}, {6447, 9431}, {341, 9461}, {646, 4169}, {8106, 23},
};

/* base 26, the first character least significant; a character outside the
 * alphabet counts for nothing (seg054_1215) */
static uint32_t kg_decode(const char *s) {
    uint32_t v = 0, m = 1;
    for (; *s; s++) {
        const char *c = strchr(KG_ALPHABET, toupper((unsigned char)*s));
        if (c && *c) { v += (uint32_t)(c - KG_ALPHABET) * m; m *= 26; }
    }
    return v;
}

static uint16_t kg_response(uint32_t challenge) {
    uint32_t code = 0x10000u | (challenge & 0xFFFFu);
    const int32_t *e = KG_TABLE[code % 20];
    int32_t product = (int32_t)((uint64_t)(uint32_t)e[0] * code); /* imul keeps the low 32 bits */
    return (uint16_t)((uint32_t)(product / e[1]) & 0xFFFFu);      /* idiv cuts off toward zero */
}

/* every character followed by a space (seg054_114D) */
static void kg_encode(uint16_t v, char *out) {
    uint32_t n = v;
    do { *out++ = KG_ALPHABET[n % 26]; *out++ = ' '; n /= 26; } while (n);
    *out = 0;
}

static const char *ini_line_next(const char *p);
static const char *ini_line_value(const char *line, const char *key, char *val, size_t valsz);

/* R-03: Public keygen derivation + ID950 reader for the Unlock modal Auto-Fill button.
 * Mirrors keygen/keygen.py & seg054_0F4F/10C2/1126/114D/1215 exactly. */
int hwh_keygen_derive(const char *challenge, char *out, size_t outsz) {
    if (!challenge || !out || outsz < 8) return 0;
    uint32_t dec = kg_decode(challenge);
    uint16_t resp = kg_response(dec);
    char tmp[32];
    kg_encode(resp, tmp);
    size_t len = strlen(tmp);
    while (len > 0 && tmp[len - 1] == ' ') tmp[--len] = 0;
    snprintf(out, outsz, "%s", tmp);
    return len > 0 ? 1 : 0;
}

int hwh_read_id950(char *out, size_t outsz) {
    if (!out || outsz < 4) return 0;
    out[0] = 0;
    char path[320];
    snprintf(path, sizeof path, "%s/theatrix.ini", HWH_GAME_DIR);
    FILE *f = fopen(path, "rb");
    if (!f) return 0;
    char buf[4096];
    size_t n = fread(buf, 1, sizeof buf - 1, f);
    fclose(f);
    buf[n] = 0;
    int in_cvpp = 0;
    for (const char *p = buf; *p; p = ini_line_next(p)) {
        if (*p == '[') in_cvpp = strncasecmp(p, "[CVPP]", 6) == 0;
        else if (in_cvpp && ini_line_value(p, "ID950", out, outsz)) return 1;
    }
    return 0;
}

static const char *ini_line_next(const char *p) {
    const char *nl = strchr(p, '\n');
    return nl ? nl + 1 : p + strlen(p);
}

/* the line's value when the line is `key=` at its start — copied, cut at
 * the line's end and stripped of blanks; NULL for any other line */
static const char *ini_line_value(const char *line, const char *key, char *val, size_t valsz) {
    size_t k = strlen(key);
    if (strncasecmp(line, key, k) != 0 || line[k] != '=') return NULL;
    const char *v = line + k + 1, *e = v;
    while (*e && *e != '\r' && *e != '\n') e++;
    while (v < e && (*v == ' ' || *v == '\t')) v++;
    while (e > v && (e[-1] == ' ' || e[-1] == '\t')) e--;
    size_t n = (size_t)(e - v);
    if (n >= valsz) n = valsz - 1;
    memcpy(val, v, n);
    val[n] = 0;
    return val;
}

void hwh_stage_registration(void) {
    const char *reg = getenv("RECOMP_REGISTERED");
    if (reg && !atoi(reg)) return;
    char path[320];
    snprintf(path, sizeof path, "%s/theatrix.ini", HWH_GAME_DIR);
    char *in = malloc(sizeof g_ini_buf), *out = malloc(sizeof g_ini_buf + 160);
    if (!in || !out) { free(in); free(out); return; }
    size_t n = 0;
    FILE *f = fopen(path, "rb");
    if (f) { n = fread(in, 1, sizeof g_ini_buf - 1, f); fclose(f); }
    in[n] = 0;

    /* the pair the file names, and whether its key answers its challenge */
    char chal[64] = "", key[64] = "", tmp[64];
    int in_cvpp = 0;
    for (const char *p = in; *p; p = ini_line_next(p)) {
        if (*p == '[') in_cvpp = strncasecmp(p, "[CVPP]", 6) == 0;
        else if (in_cvpp) {
            if (!chal[0]) ini_line_value(p, "ID950", chal, sizeof chal);
            if (!key[0]) ini_line_value(p, "ID951", key, sizeof key);
        }
    }
    char dflt[16], resp[16];
    kg_encode(0x7D34, dflt);                       /* the program's own challenge */
    const char *chal_s = chal[0] ? chal : dflt;
    kg_encode(kg_response(kg_decode(chal_s)), resp);
    const char *why;
    if (!n) why = "no file";
    else if (!key[0]) why = chal[0] ? "no key" : "no pair";
    else if (kg_decode(key) == kg_decode(resp)) {
        fprintf(stderr, "[register] %s already registered (ID950=\"%s\")\n", path, chal_s);
        free(in); free(out);
        return;
    } else why = "the key does not answer the challenge";

    /* every line kept as it was, but [CVPP]'s ID950/ID951; the pair goes
     * in the section where it belongs, or in a new one */
    size_t o = 0;
    in_cvpp = 0;
    int saw_cvpp = 0, emitted = 0;
    for (const char *p = in; *p; ) {
        const char *eol = ini_line_next(p);
        if (*p == '[') {
            if (in_cvpp && !emitted) {
                o += (size_t)snprintf(out + o, 128, "ID950=%s\r\nID951=%s\r\n", chal_s, resp);
                emitted = 1;
            }
            in_cvpp = strncasecmp(p, "[CVPP]", 6) == 0;
            saw_cvpp |= in_cvpp;
        } else if (in_cvpp && (ini_line_value(p, "ID950", tmp, sizeof tmp)
                               || ini_line_value(p, "ID951", tmp, sizeof tmp))) {
            p = eol;
            continue;
        }
        memcpy(out + o, p, (size_t)(eol - p));
        o += (size_t)(eol - p);
        if (eol[-1] != '\n') { out[o++] = '\r'; out[o++] = '\n'; }
        p = eol;
    }
    if (!emitted) {
        if (!saw_cvpp) { memcpy(out + o, "[CVPP]\r\n", 8); o += 8; }
        o += (size_t)snprintf(out + o, 128, "ID950=%s\r\nID951=%s\r\n", chal_s, resp);
    }
#ifdef _WIN32
    _mkdir(HWH_GAME_DIR);
#else
    mkdir(HWH_GAME_DIR, 0777);
#endif
    int written = 0;
    f = fopen(path, "wb");
    if (f) { written = fwrite(out, 1, o, f) == o; if (fclose(f) != 0) written = 0; }
    fprintf(stderr, "[register] %s %s: ID950=\"%s\" ID951=\"%s\" (%s)\n", path,
            written ? "written" : "FAILED to write", chal_s, resp, why);
    free(in); free(out);
}

/* KERNEL.131 WritePrivateProfileString(app@12/14, key@8/10, str@4/6, file@0/2)
 * WritePrivateProfileString(lpAppName, lpKeyName, lpString, lpFileName) —
 * Pascal, so the LAST-named arg is at the lowest address: lpFileName@0/2,
 * lpString@4/6, lpKeyName@8/10, lpAppName@12/14; purge 16. A NULL key
 * removes the section, a NULL string the key's line, anything else sets
 * the key or replaces its line, the section made where the file has none;
 * every other line stays as it was. The file is the one the reads map to,
 * else the staged game dir's. The Unlock activity's conclusion lands here:
 * as a print-only stub it kept every key from ever reaching the file. */
/* The host file of a guest .ini: the file layer's mapping — except that
 * the data tree's copy stands for the staged game dir's, the install's,
 * which the stock's program reads and writes: when the mapping lands in
 * the data tree (extracted/, the disc's files) and the game dir has a file
 * of that name, that one is used; for a write it is made from the data
 * one first if the game dir has none. (The engine records its WINR id in
 * prefs.ini at the lobby; that write went into the tracked
 * extracted/prefs.ini.) Answers 1 when the file was mapped. */
static int profile_host(const char *file, const char *leaf, char *host, size_t hostsz, int for_write) {
    int mapped = map_guest_path(file, host, hostsz) && probe_file(host, hostsz);
    if (mapped && !strncmp(host, HWH_DATA_DIR "/", sizeof HWH_DATA_DIR)) {
        char staged[512];
        snprintf(staged, sizeof staged, "%s/%s", HWH_GAME_DIR, leaf);
        if (!probe_file(staged, sizeof staged) && for_write) {
            FILE *src = fopen(host, "rb"), *dst = fopen(staged, "wb");
            if (src && dst) { char buf[4096]; size_t n; while ((n = fread(buf, 1, sizeof buf, src)) > 0) fwrite(buf, 1, n, dst); }
            if (src) fclose(src);
            if (dst) fclose(dst);
        }
        if (probe_file(staged, sizeof staged)) snprintf(host, hostsz, "%s", staged);
    }
    return mapped;
}
void KERNEL_WRITEPRIVATEPROFILESTRING(CPU *cpu) {
    uint16_t fnoff = a16(cpu, 0), fnseg = a16(cpu, 2);
    uint16_t stoff = a16(cpu, 4), stseg = a16(cpu, 6);
    uint16_t kyoff = a16(cpu, 8), kyseg = a16(cpu, 10);
    uint16_t apoff = a16(cpu, 12), apseg = a16(cpu, 14);
    char app[128] = "", key[128] = "", val[256] = "", file[192] = "";
    if (apseg) read_asciiz(cpu, apseg, apoff, app, sizeof app);
    if (kyseg) read_asciiz(cpu, kyseg, kyoff, key, sizeof key);
    if (stseg) read_asciiz(cpu, stseg, stoff, val, sizeof val);
    if (fnseg) read_asciiz(cpu, fnseg, fnoff, file, sizeof file);

    char host[512];
    const char *leaf = strrchr(file, '\\');
    const char *leaf2 = strrchr(file, '/');
    if (leaf2 && (!leaf || leaf2 > leaf)) leaf = leaf2;
    leaf = leaf ? leaf + 1 : file;
    int mapped = profile_host(file, leaf, host, sizeof host, 1);
    if (!mapped) snprintf(host, sizeof host, "%s/%s", HWH_GAME_DIR, leaf);
    g_ini_loaded = 0;                           /* the next read sees the file again */

    char *in = malloc(sizeof g_ini_buf), *out = malloc(sizeof g_ini_buf + 512);
    if (!in || !out) { free(in); free(out); ret16(cpu, 0, 16); return; }
    size_t n = 0;
    FILE *f = fopen(host, "rb");
    if (f) { n = fread(in, 1, sizeof g_ini_buf - 1, f); fclose(f); }
    in[n] = 0;

    size_t o = 0;
    int in_sec = 0, removing = 0, saw_sec = 0, wrote = 0;
    char tmp[64];
    for (const char *p = in; *p; ) {
        const char *eol = ini_line_next(p);
        if (*p == '[') {
            if (in_sec && !removing && !wrote && key[0] && val[0]) {   /* its section ended without it */
                o += (size_t)snprintf(out + o, 512, "%s=%s\r\n", key, val);
                wrote = 1;
            }
            in_sec = strncasecmp(p + 1, app, strlen(app)) == 0 && p[1 + strlen(app)] == ']';
            saw_sec |= in_sec;
            removing = in_sec && !key[0];
            if (removing) { p = eol; continue; }
        } else if (removing) { p = eol; continue; }
        else if (in_sec && key[0] && ini_line_value(p, key, tmp, sizeof tmp)) {
            if (!val[0]) { p = eol; continue; }                        /* a NULL string: the key goes */
            o += (size_t)snprintf(out + o, 512, "%s=%s\r\n", key, val);
            wrote = 1;
            p = eol;
            continue;
        }
        memcpy(out + o, p, (size_t)(eol - p));
        o += (size_t)(eol - p);
        if (eol[-1] != '\n') { out[o++] = '\r'; out[o++] = '\n'; }
        p = eol;
    }
    if (!wrote && key[0] && val[0]) {
        if (!saw_sec) {
            if (o) o += (size_t)snprintf(out + o, 512, "\r\n");
            o += (size_t)snprintf(out + o, 512, "[%s]\r\n", app);
        }
        o += (size_t)snprintf(out + o, 512, "%s=%s\r\n", key, val);
    }
    int ok = 0;
    f = fopen(host, "wb");
    if (f) { ok = fwrite(out, 1, o, f) == o; if (fclose(f) != 0) ok = 0; }
    fprintf(stderr, "[ini] WritePrivateProfileString(%s, [%s] %s, \"%s\") -> %s %s\n", file, app,
            key[0] ? key : "(section)", val, host, ok ? "written" : "FAILED to write");
    free(in); free(out);
    ret16(cpu, ok ? 1 : 0, 16);
}
/* KERNEL.128 GetPrivateProfileString(app@6/8, key@0/2, def@10/12, buf@14/16, sz@18, ini@20/22) */
/* GetPrivateProfileString(lpAppName, lpKeyName, lpDefault, lpReturnedString,
 *   nSize, lpFileName) — Pascal, so the LAST-named arg is at the lowest
 *   address: lpFileName@0/2, nSize@4, lpReturnedString@6/8, lpDefault@10/12,
 *   lpKeyName@14/16, lpAppName@18/20; purge 22.
 * law: pcrecomp runtime/win16/host/win16_impl.c:2631-2650. */
void KERNEL_GETPRIVATEPROFILESTRING(CPU *cpu) {
    uint16_t fnoff = a16(cpu, 0), fnseg = a16(cpu, 2);
    uint16_t nsize = a16(cpu, 4);
    uint16_t rsoff = a16(cpu, 6), rsseg = a16(cpu, 8);
    uint16_t dfoff = a16(cpu, 10), dfseg = a16(cpu, 12);
    uint16_t kyoff = a16(cpu, 14), kyseg = a16(cpu, 16);
    uint16_t apoff = a16(cpu, 18), apseg = a16(cpu, 20);

    char app[128] = "", key[128] = "", def[256] = "", file[192] = "";
    if (apseg) read_asciiz(cpu, apseg, apoff, app, sizeof app);
    if (kyseg) read_asciiz(cpu, kyseg, kyoff, key, sizeof key);
    if (dfseg) read_asciiz(cpu, dfseg, dfoff, def, sizeof def);
    if (fnseg) read_asciiz(cpu, fnseg, fnoff, file, sizeof file);

    /* guest ini path -> host: map through the same tail-match the file layer
     * uses (C:\HHW\prefs.ini -> extracted/prefs.ini) */
    char ini_host[512];
    const char *host_ini = file;
    { const char *lf = strrchr(file, '\\'), *lf2 = strrchr(file, '/');
      if (lf2 && (!lf || lf2 > lf)) lf = lf2;
      if (profile_host(file, lf ? lf + 1 : file, ini_host, sizeof ini_host, 0)) host_ini = ini_host; }
    load_ini(host_ini);

    const char *val = ini_find(app, key);
    { /* RECOMP_MAIN_ACTIVITY=<name> (hwh16 --unlock sets it): the native
       * twin of UNLOCK.EXE, which is this program booted with a prefs.ini
       * whose "Main Activity" is the unlock activity; the name wins over
       * the file's entry */
        const char *act = getenv("RECOMP_MAIN_ACTIVITY");
        if (act && *act && !strcasecmp(app, "configuration") && !strcasecmp(key, "Main Activity"))
            val = act;
    }
    const char *result = val ? val : def;
    char trimmed[256];
    if (val) {
        /* Windows strips leading and trailing whitespace from profile
         * values — the stock logs "M P 4" where the raw ini line has
         * "M P 4 " and the engine's config lookup keys on the trimmed
         * text (the C0's CVPP init step 0xFFFF-failed on the raw value). */
        while (*result == ' ' || *result == '\t') result++;
        int L = (int)strlen(result);
        while (L > 0 && (result[L-1] == ' ' || result[L-1] == '\t'
                         || result[L-1] == '\r' || result[L-1] == '\n')) L--;
        memcpy(trimmed, result, (size_t)L); trimmed[L] = 0;
        result = trimmed;
    }
    if (rsseg) {
        int k = 0;
        for (; result[k] && k < nsize - 1; k++)
            mem_write8(cpu, rsseg, (uint16_t)(rsoff + k), (uint8_t)result[k]);
        mem_write8(cpu, rsseg, (uint16_t)(rsoff + k), 0);
    }
    fprintf(stderr, "[ini] GetPrivateProfileString(%s, [%s] %s, def=\"%s\") -> \"%s\"\n",
            file, app, key, def, result);
    if (strstr(key, "WINR") || strstr(app, "WINR")) {
        extern void dump_fn_ring(int n);
        fprintf(stderr, "[winr] the [WINR] read - the parser's caller chain:\n");
        dump_fn_ring(24);
    }
    /* Win16 returns the char count (not counting NUL) */
    cpu->ax = (uint16_t)strlen(result);
    ret(cpu, 22);
}

/* ── The clock ── */
void KERNEL_GETTICKCOUNT(CPU *cpu) {         /* → DX:AX milliseconds */
    uint32_t t = hal_gettickcount_ms();
    cpu->ax = (uint16_t)t; cpu->dx = (uint16_t)(t >> 16);
    ret(cpu, 0);
}

/* ── System flags ── */
void KERNEL_GETWINFLAGS(CPU *cpu) {
    /* WF_ENHANCED(0x20) | WF_CPU486(0x08) | WF_PMODE(0x01) | WF_80x87(0x0400) */
    cpu->dx = 0; cpu->ax = 0x0429;
    ret(cpu, 0);
}

/* ── Misc (safe defaults) ── */
/* GETDOSENVIRONMENT -> DX:AX = a zeroed 16-byte "empty environment" block.
 * law: pcrecomp runtime/win16/host/win16_impl.c:3021-3026. The discard
 * callback (seg001_24D1) scans this as a string table — a null DX:AX sent
 * its scan through guard memory and the LibMain walk never terminated. */
void KERNEL_GETDOSENVIRONMENT(CPU *cpu) {
    static uint16_t env;
    CPU *c = hal_cpu();
    if (!env) {
        uint32_t base = (c->heap_next + 0xFu) & ~0xFu;
        if (base + 16 <= c->heap_end && c->next_sel != 0) {
            c->heap_next = base + 16;
            env = c->next_sel++;
            c->sel_base[env] = base;   /* memory is already zeroed */
        }
    }
    cpu->dx = env; cpu->ax = 0;
    ret(cpu, 0);
}
void dump_fn_ring(int n);
void KERNEL_GETFREESPACE(CPU *cpu) {        /* -> DX:AX = 16 MB (0x0100:0000) */
    cpu->dx = 0x0100; cpu->ax = 0; ret(cpu, 2);
}
void KERNEL_DEBUGBREAK(CPU *cpu) { ret(cpu, 0); }
void KERNEL_FATALAPPEXIT(CPU *cpu) {
    char msg[256] = "";
    uint16_t mseg = a16(cpu, 2), moff = a16(cpu, 0);
    if (mseg) read_asciiz(cpu, mseg, moff, msg, sizeof msg);
    fprintf(stderr, "[kernel16] FatalAppExit: \"%s\"\n", msg);
    dump_fn_ring(2793);   /* the ENTIRE boot trace */
    fflush(stderr);
    exit(1);            /* Win16 FatalAppExit is terminal */
}
void KERNEL_GETCURRENTTASK(CPU *cpu) { cpu->ax = 1; ret(cpu, 0); }
void KERNEL_GETMODULEUSAGE(CPU *cpu) { ret16(cpu, 1, 2); }
/* hmemcpy(dst@10/8, src@6/4, count@2:0) — the RTL's block copy (law: the
 * stock's win16_impl.c:2982). A no-op leaves every copied name/record
 * stale in the destination. */
void KERNEL_HMEMCPY(CPU *cpu) {
    uint32_t n = a16(cpu, 0) | ((uint32_t)a16(cpu, 2) << 16);
    uint32_t src = cpu->sel_base[a16(cpu, 6)] + a16(cpu, 4);
    uint32_t dst = cpu->sel_base[a16(cpu, 10)] + a16(cpu, 8);
    if (src + n <= cpu->mem_size && dst + n <= cpu->mem_size)
        memmove(cpu->mem + dst, cpu->mem + src, n);
    ret(cpu, 12);
}
void KERNEL_ISBADWRITEPTR(CPU *cpu) { ret16(cpu, 0, 6); }
void KERNEL_ISBADHUGEREADPTR(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL_GETPROFILESTRING(CPU *cpu) { ret16(cpu, 0, 18); }
void KERNEL_GETPRIVATEPROFILEINT(CPU *cpu) { ret16(cpu, 0, 14); }
void KERNEL_FINDRESOURCE(CPU *cpu) { ret16(cpu, 0, 10); }
void KERNEL_FREERESOURCE(CPU *cpu) { ret16(cpu, 0, 2); }
void KERNEL_FREEPROCINSTANCE(CPU *cpu) { ret16(cpu, 0, 4); }
void KERNEL_CATCH(CPU *cpu) { ret16(cpu, 0, 4); }

void KERNEL_SETERRORMODE(CPU *cpu) { ret16(cpu, 0, 2); }


/* KERNEL.91 LOCALINIT (from the stock host — the local heap init) */
void KERNEL_LOCALINIT(CPU *cpu) {           /* -> TRUE; the DLL runs its local heap */
    static int calls;
    if (++calls == 2) dump_walk_table(cpu);  /* bring-up: MAIN16's table pre-walk */
    cpu->ax = 1;
    ret(cpu, 6);
}

/* KERNEL.63 LOADRESOURCE(hInst@4, hResInfo@0) → HGLOBAL */
void KERNEL_LOADRESOURCE(CPU *cpu) { ret16(cpu, 1, 4); }
void KERNEL_LOCKRESOURCE(CPU *cpu) { ret16(cpu, 1, 2); }

/* RECOMP_SKIP_LOGO=1: serve a minimal valid Hob_Logo.wmo so the opening
 * activity can start (the installer-shipped file the CD extract lacks; the
 * Mac original opened straight to the editor without it). Bytes cited to
 * seg084.c (the MoviFormat reconstruction) — law: recomp/shims/kernel16.c
 * serve_skip_logo, which builds only into the CrossOver host. */
static int skip_logo_served;
static void serve_skip_logo(void) {
    if (skip_logo_served) return;
    skip_logo_served = 1;
    if (!getenv("RECOMP_SKIP_LOGO")) return;
    static const unsigned char minimal_movi[] = {
        'H','E','A','D', 0,0,0,38,                              /* HEAD, size 38 BE */
        'V','e','r','1',                                        /* +0x00 Ver1 */
        0,0,0,0,                                                /* +0x04 dword 0 */
        0,0,0,0,0,0,0,0,0,0,0,0,0,0,                            /* +0x08..+0x15 */
        0,0,                                                    /* +0x16 word BE */
        0,0,0,0,                                                /* +0x18 dword BE */
        0,1,                                                    /* +0x1C count=1 BE */
        0,30,0,0, 0,60, 0,0,                                    /* entry: 30 ticks; BE 60 */
        'S','T','O','P', 0,0,0,0,                               /* STOP, size 0 */
    };
    unsigned n = sizeof minimal_movi;
    char host[320];
    /* write into the staged game dir (writable), not extracted/ — the
     * CD-extract tree is a read-only input (CLAUDE.md). The game-dir root
     * maps C:\HHW\Hob_Logo.wmo → work/hostbuild/game/Hob_Logo.wmo first. */
    if (!map_guest_path("C:\\HHW\\Hob_Logo.wmo", host, sizeof host)
        || strncmp(host, HWH_GAME_DIR, strlen(HWH_GAME_DIR)) != 0)
        snprintf(host, sizeof host, HWH_GAME_DIR "/Hob_Logo.wmo");
    FILE *f = fopen(host, "wb");
    if (!f) { fprintf(stderr, "[skip-logo] cannot write %s\n", host); return; }
    fwrite(minimal_movi, 1, n, f);
    fclose(f);
    fprintf(stderr, "[skip-logo] SERVED minimal Hob_Logo.wmo (%u bytes) at %s "
            "-- DEVIATION ACTIVE (unset RECOMP_SKIP_LOGO to revert)\n", n, host);
}

void KERNEL_GETTEMPFILENAME(CPU *cpu) {   /* (lpBuf@0/2, prefix@6, unique@4, ...) */
    serve_skip_logo();   /* the engine asks for the temp name right before the logo open */
    uint16_t buf_s = a16(cpu, 2), buf_o = a16(cpu, 0);
    uint16_t unique = a16(cpu, 4);
    char prefix[8] = "TMP";
    { uint32_t pp = a32(cpu, 6); uint16_t ps = (uint16_t)(pp >> 16), po = (uint16_t)pp;
      if (ps) { int k = 0;
        for (; k < 3; k++) { char c = (char)mem_read8(cpu, ps, (uint16_t)(po + k)); if (!c) break; prefix[k] = c; }
        prefix[k] = 0; } }
    uint16_t n = unique ? unique : (uint16_t)(hal_timegettime_ms() & 0x7FFF);
    char name[64];
    snprintf(name, sizeof name, "%s%04X.TMP", prefix, n);
    char guest_path[80], host[320];
    snprintf(guest_path, sizeof guest_path, "C:\\HHW\\%s", name);
    FILE *f = NULL;
    if (map_guest_path(guest_path, host, sizeof host))
        f = fopen(host, "wb");                      /* Win16 created it too */
    if (buf_s) {
        int k = 0;
        for (; name[k]; k++) mem_write8(cpu, buf_s, (uint16_t)(buf_o + k), (uint8_t)name[k]);
        mem_write8(cpu, buf_s, (uint16_t)(buf_o + k), 0);
    }
    fprintf(stderr, "[kernel16] GetTempFileName -> %s\n", name);
    ret16(cpu, n, 12);
}
/* lstrcpy/lstrcat(lpDst@4/6, lpSrc@0/2) → lpDst in DX:AX (law: the stock's
 * win16_impl.c:3098 lstr_copy). The engine builds file names through
 * lstrcpy — a no-op leaves stale text in the destination (the "cannot be
 * run with multiple processes" path-buffer symptom). */
static void lstr_copy(CPU *cpu, int append) {
    uint16_t doff = a16(cpu, 4), dseg = a16(cpu, 6);
    uint16_t soff = a16(cpu, 0), sseg = a16(cpu, 2);
    uint16_t d = doff;
    if (append) while (mem_read8(cpu, dseg, d)) d++;
    uint8_t c;
    do { c = mem_read8(cpu, sseg, soff++); mem_write8(cpu, dseg, d++, c); } while (c);
    cpu->ax = doff; cpu->dx = dseg;
    ret(cpu, 8);
}
void KERNEL_LSTRCPY(CPU *cpu) { lstr_copy(cpu, 0); }
void KERNEL_LSTRCAT(CPU *cpu) { lstr_copy(cpu, 1); }
/* MakeProcInstance(lpProc@2/4, hInstance@0): Win16 thunks are identity in
 * the lift (no DS reload needed), so answer the same far pointer. The
 * engine stores DX:AX and passes it back as DialogBox's lpDialogFunc;
 * returning 0 made it pass garbage (CS:0). law: win16_impl.c:272. */
void KERNEL_MAKEPROCINSTANCE(CPU *cpu) {
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[mpi] w: %04X %04X %04X %04X\n",
                a16(cpu,0), a16(cpu,2), a16(cpu,4), a16(cpu,6));
    cpu->ax = a16(cpu, 2);   /* offset */
    cpu->dx = a16(cpu, 4);   /* selector */
    ret(cpu, 6);
}


void KERNEL_SIZEOFRESOURCE(CPU *cpu) { ret16(cpu, 0, 4); }
void KERNEL_UNLOCKSEGMENT(CPU *cpu) { ret16(cpu, 0, 2); }

void KERNEL_WAITEVENT(CPU *cpu) { ret16(cpu, 0, 2); }
void KERNEL_WINEXEC(CPU *cpu) { ret16(cpu, 0, 6); }

void KERNEL_GLOBALHANDLE(CPU *cpu) {        /* -> DX:AX = selector:handle (same) */
    uint16_t sel = a16(cpu, 0);
    cpu->dx = sel; cpu->ax = sel;
    ret(cpu, 2);
}
void KERNEL_GLOBALUNLOCK(CPU *cpu) { ret16(cpu, 0, 2); }
