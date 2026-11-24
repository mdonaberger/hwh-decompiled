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
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"
#include "mem_layout.h"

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
static void read_asciiz(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max) {
    int k = 0;
    for (; k < max - 1; k++) {
        uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
        if (!c) break;
        out[k] = (char)c;
    }
    out[k] = 0;
}

/* ── The one clock (tick-based, deterministic) ── */
static uint32_t g_ticks = 0;
void hal_set_tick(uint32_t t) { g_ticks = t; }
uint32_t hal_get_tick(void)   { return g_ticks; }
uint32_t hal_gettickcount_ms(void) { return g_ticks * 33; }
uint32_t hal_timegettime_ms(void)  { return g_ticks * 33; }

/* ── Guest heap (GlobalAlloc bump allocator) ──
 * The guest heap is the region after the static image in cpu->mem.
 * GlobalAlloc'd blocks get their own selectors (matching Win16 semantics),
 * with the data area at the selector's base. */
#define MAXHEAP 512
static struct { uint32_t base, size; uint16_t sel; int locked; } g_heap[MAXHEAP];
static int g_nheap;
static uint16_t g_next_sel;

void KERNEL_GLOBALALLOC(CPU *cpu) {          /* (wFlags@4, dwBytes@0) → handle */
    uint32_t nbytes = a32(cpu, 0);
    if (g_nheap >= MAXHEAP || hal_cpu()->heap_next + nbytes > hal_cpu()->heap_end) {
        ret16(cpu, 0, 6); return;  /* NULL handle */
    }
    uint16_t sel = g_next_sel++;
    hal_cpu()->sel_base[sel] = hal_cpu()->heap_next;
    g_heap[g_nheap].base = hal_cpu()->heap_next;
    g_heap[g_nheap].size = nbytes;
    g_heap[g_nheap].sel = sel;
    hal_cpu()->heap_next += (nbytes + 15) & ~15;   /* 16-byte align */
    g_nheap++;
    ret16(cpu, sel, 6);
}
void KERNEL_GLOBALFREE(CPU *cpu) {           /* (hMem@0) */
    ret16(cpu, 0, 2);  /* always succeeds */
}
void KERNEL_GLOBALLOCK(CPU *cpu) {           /* (hMem@0) → far ptr DX:AX */
    uint16_t h = a16(cpu, 0);
    for (int i = 0; i < g_nheap; i++) {
        if (g_heap[i].sel == h) {
            g_heap[i].locked++;
            cpu->dx = g_heap[i].sel;      /* segment */
            cpu->ax = 0;                   /* offset 0 */
            ret(cpu, 2); return;
        }
    }
    cpu->ax = cpu->dx = 0;
    ret(cpu, 2);
}
void KERNEL_GLOBALUNLOCK(CPU *cpu) {         /* (hMem@0) */
    ret16(cpu, 0, 2);
}
void KERNEL_GLOBALHANDLE(CPU *cpu) {         /* (hMem@0) */
    cpu->ax = a16(cpu, 0);  /* in our model, the handle IS the selector */
    ret(cpu, 2);
}
void KERNEL_GLOBALSIZE(CPU *cpu) {           /* (hMem@0) */
    uint16_t h = a16(cpu, 0);
    for (int i = 0; i < g_nheap; i++) {
        if (g_heap[i].sel == h) { ret16(cpu, (uint16_t)g_heap[i].size, 2); return; }
    }
    ret16(cpu, 0, 2);
}

/* ── Task init ──
 * Borland C0 reads: AX = success, CX = stack size, DX = nCmdShow,
 * DI = hInstance, SI = hPrevInstance, ES:BX = command line. */
void KERNEL_INITTASK(CPU *cpu) {
    uint16_t hinst = RECOMP_AUTO_DATA_SEG;
    cpu->ax = 1;
    cpu->cx = RECOMP_MODULES[RECOMP_NUM_MODULES - 1].stack;
    cpu->dx = 1;  /* SW_SHOWNORMAL */
    cpu->si = 0;  /* hPrevInstance = none */
    cpu->di = hinst;
    cpu->es = hinst;
    cpu->bx = 0x0080;  /* command line in the PSP at DGROUP:0x80 */
    cpu->bp = 0;
    ret(cpu, 0);
}

/* ── Module lookups ── */
void KERNEL_GETMODULEHANDLE(CPU *cpu) {      /* (lpName@0/2) → hModule */
    /* Return the auto data segment as the "module handle" — our modules
     * are pre-loaded and identified by their DGROUP selectors. */
    cpu->ax = RECOMP_AUTO_DATA_SEG;
    ret(cpu, 4);
}
void KERNEL_GETPROCADDRESS(CPU *cpu) {       /* (hModule@4, lpProcName@0/2) */
    /* Return 0 = not found; the engine's fallback path handles it. */
    ret16(cpu, 0, 6);
}
void KERNEL_LOADLIBRARY(CPU *cpu) {          /* (lpLibFileName@0/2) → hInst */
    /* Return 0 = failure; the engine takes its no-DLL path. */
    ret16(cpu, 0, 4);
}
void KERNEL_FREELIBRARY(CPU *cpu) {          /* (hLibModule@0) */
    ret16(cpu, 1, 2);
}

/* ── File I/O ── */
#define NFILES 64
static FILE *g_files[NFILES];
static int g_nfiles;

static int16_t file_open(const char *path, const char *mode) {
    FILE *f = fopen(path, mode);
    if (!f) return -1;
    for (int i = 0; i < NFILES; i++) {
        if (!g_files[i]) { g_files[i] = f; return (int16_t)(i + 1); }
    }
    fclose(f);
    return -1;
}

void KERNEL_OPENFILE(CPU *cpu) {             /* (lpFile@6/8, lpReOpen@0/2, wStyle@4) */
    uint16_t style = a16(cpu, 4);
    uint16_t noff = a16(cpu, 6), nseg = a16(cpu, 8);
    char name[256];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    const char *mode = (style & 0x1000) ? "w+b" : "rb";
    int16_t h = file_open(name, mode);
    /* OFSTRUCT: cBytes, fFixedDisk, nErrCode, reserved, szPathName */
    uint16_t roff = a16(cpu, 0), rseg = a16(cpu, 2);
    if (rseg) {
        mem_write8(cpu, rseg, roff, (uint8_t)sizeof(name));
        mem_write16(cpu, rseg, (uint16_t)(roff + 2), (uint16_t)(h < 0 ? 2 : 0));
        int k = 0;
        for (; name[k] && k < 127; k++) mem_write8(cpu, rseg, (uint16_t)(roff + 8 + k), (uint8_t)name[k]);
        mem_write8(cpu, rseg, (uint16_t)(roff + 8 + k), 0);
    }
    ret16(cpu, (uint16_t)h, 10);
}
void KERNEL__LOPEN(CPU *cpu) {               /* (lpPath@0/2, rw@4) */
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    char name[256];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    int16_t h = file_open(name, "rb");
    ret16(cpu, (uint16_t)h, 6);
}
void KERNEL__LCREAT(CPU *cpu) {              /* (lpPath@0/2, attr@4) */
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    char name[256];
    read_asciiz(cpu, nseg, noff, name, sizeof name);
    int16_t h = file_open(name, "w+b");
    ret16(cpu, (uint16_t)h, 6);
}
void KERNEL__LCLOSE(CPU *cpu) {              /* (hFile@0) */
    int16_t h = (int16_t)a16(cpu, 0);
    if (h >= 1 && h <= NFILES && g_files[h - 1]) { fclose(g_files[h - 1]); g_files[h - 1] = NULL; }
    ret16(cpu, 0, 2);
}

/* ── Profile reads (prefs.ini / engine.ini) ── */
static char g_ini_buf[64 * 1024];
static int g_ini_loaded;
static const char *g_ini_path;

static void load_ini(const char *path) {
    if (g_ini_loaded && g_ini_path && strcmp(g_ini_path, path) == 0) return;
    g_ini_loaded = 0;
    FILE *f = fopen(path, "rb");
    if (!f) return;
    size_t n = fread(g_ini_buf, 1, sizeof g_ini_buf - 1, f);
    fclose(f);
    g_ini_buf[n] = 0;
    g_ini_path = path;
    g_ini_loaded = 1;
}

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
                    return p + strlen(key) + 1;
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

/* KERNEL.128 GetPrivateProfileString(app@6/8, key@0/2, def@10/12, buf@14/16, sz@18, ini@20/22) */
void KERNEL_GETPRIVATEPROFILESTRING(CPU *cpu) {
    uint16_t sseg = a16(cpu, 8), soff = a16(cpu, 6);
    uint16_t kseg = a16(cpu, 2), koff = a16(cpu, 0);
    uint16_t dseg = a16(cpu, 12), doff = a16(cpu, 10);
    uint16_t sz = a16(cpu, 18);
    uint16_t iseg = a16(cpu, 22), ioff = a16(cpu, 20);
    char app[80], key[80], ini[256], def[256];
    read_asciiz(cpu, sseg, soff, app, sizeof app);
    if (kseg) read_asciiz(cpu, kseg, koff, key, sizeof key); else key[0] = 0;
    read_asciiz(cpu, iseg, ioff, ini, sizeof ini);
    read_asciiz(cpu, dseg, doff, def, sizeof def);
    load_ini(ini);

    const char *val = ini_find(app, key);
    const char *result = val ? val : def;
    uint16_t bseg = a16(cpu, 14), boff = a16(cpu, 16);
    if (bseg) {
        int k = 0;
        for (; result[k] && k < sz - 1; k++)
            mem_write8(cpu, bseg, (uint16_t)(boff + k), (uint8_t)result[k]);
        mem_write8(cpu, bseg, (uint16_t)(boff + k), 0);
    }
    fprintf(stderr, "[ini] GetPrivateProfileString(%s, %s, def=\"%s\") -> \"%s\"\n",
            ini, key, def, val ? val : "");
    /* Win16 returns the char count (not counting NUL) */
    cpu->ax = (uint16_t)(val ? strlen(val) : strlen(def));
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
void KERNEL_GETDOSENVIRONMENT(CPU *cpu) { ret(cpu, 0); }
void KERNEL_GETFREESPACE(CPU *cpu) { cpu->ax = 0xFFFE; cpu->dx = 0xFF; ret(cpu, 2); }
void KERNEL_DEBUGBREAK(CPU *cpu) { ret(cpu, 0); }
void KERNEL_FATALAPPEXIT(CPU *cpu) { fprintf(stderr, "[kernel16] FatalAppExit\n"); ret(cpu, 6); }
void KERNEL_GETCURRENTTASK(CPU *cpu) { cpu->ax = 1; ret(cpu, 0); }
void KERNEL_GETMODULEUSAGE(CPU *cpu) { ret16(cpu, 1, 2); }
void KERNEL_GETMODULEFILENAME(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL_HMEMCPY(CPU *cpu) { ret16(cpu, 1, 12); }
void KERNEL_ISBADWRITEPTR(CPU *cpu) { ret16(cpu, 0, 6); }
void KERNEL_ISBADHUGEREADPTR(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL_GETPROFILESTRING(CPU *cpu) { ret16(cpu, 0, 18); }
void KERNEL_GETPRIVATEPROFILEINT(CPU *cpu) { ret16(cpu, 0, 14); }
void KERNEL_FINDRESOURCE(CPU *cpu) { ret16(cpu, 0, 10); }
void KERNEL_FREERESOURCE(CPU *cpu) { ret16(cpu, 0, 2); }
void KERNEL_FREEPROCINSTANCE(CPU *cpu) { ret16(cpu, 0, 4); }
void KERNEL_CATCH(CPU *cpu) { ret16(cpu, 0, 4); }

void KERNEL_SETERRORMODE(CPU *cpu) { ret16(cpu, 0, 2); }

/* ── The GDI shims that the arm64 native link needs (from the CrossOver
 *    host's gdi16_mac.c + kernel16.c, which include windows.h and can't
 *    compile natively on macOS). These go here until gdi16_mac.c grows
 *    them natively. ── */

/* GDI.65 CreateRectRgnIndirect(const RECT FAR* lprc) — purge 4 */
void GDI_CREATERECTRGNINDIRECT(CPU *cpu) { ret16(cpu, 1, 4); }

/* GDI.77 GetClipBox(hdc@4, lpRect@0/2) — purge 6 */
void GDI_GETCLIPBOX(CPU *cpu) {
    uint32_t rp = a32(cpu, 0);
    uint16_t rs = (uint16_t)(rp >> 16), ro = (uint16_t)rp;
    if (rs) {
        wr16(cpu, rs, ro, 0);
        wr16(cpu, rs, (uint16_t)(ro + 2), 0);
        wr16(cpu, rs, (uint16_t)(ro + 4), 640);
        wr16(cpu, rs, (uint16_t)(ro + 6), 455);
    }
    ret16(cpu, 1, 6);  /* SIMPLEREGION */
}

/* GDI.35 StretchBlt — silent blit (the offscreen buffer is empty pre-activity) */
void GDI_STRETCHBLT(CPU *cpu) { ret16(cpu, 1, 24); }

/* KERNEL.16 GlobalRealloc(hMem@4, dwBytes@0) — purge 8 */
void KERNEL_GLOBALREALLOC(CPU *cpu) {
    /* In our bump-allocator model, realloc = the same block (never moves).
     * The guest just needs the size updated. */
    ret16(cpu, a16(cpu, 4), 8);  /* return the same handle */
}
