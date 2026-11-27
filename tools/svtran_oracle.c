/* svtran_oracle.c — the real svtran.dll's SVTextToPhon, run on stdin lines.
 *
 * The translator is lifted on its own and rebased (tools/svtran_lift.sh ->
 * work/svtran_lift: the tree the arm64 build compiles) and linked with the
 * app's CPU host, KERNEL shims and loader (recomp/hal/cpu_platform.c,
 * kernel16_mac.c, missing_stubs.c, svtran_lift.c), so the export runs on the
 * same INITTASK / GlobalAlloc / LocalAlloc the game's lifted code does. Each
 * input line becomes one call:
 *
 *   SVTextToPhon(DWORD handle, DWORD language, LPSTR buf, DWORD size, LPSTR text)
 *
 * and one line comes back: the answer (dx:ax) and buf. This is the measured
 * reference for everything downstream of the translator: hwh-tts reads this
 * buffer, and recomp/hal/svtts_mac.c's export is its plumbing.
 *
 * usage: svtran_oracle [IMAGE] [LANGUAGE] [SIZE]
 *        (default work/svtran_lift/mem_image.bin, 1, 0x2000)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "win16.h"
#include "svtts_mac.h"
#include "mem_layout.h"
#include "runtime_api.h"
#include "svtran_lift.h"

extern int hal_load_image(const char *path);
extern CPU *hal_cpu(void);
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
extern void KERNEL_GLOBALALLOC(CPU *cpu);
extern void KERNEL_GLOBALFREE(CPU *cpu);
extern void KERNEL_GLOBALSIZE(CPU *cpu);

/* Scratch selectors outside the module's range and the runtime's 0x4000+ heap. */
#define SEL_TEXT  0x3000
#define SEL_BUF   0x3001
#define SEL_STACK 0x3002

/* ── What the oracle links that the app gets elsewhere ──
 * kernel16_mac.c and missing_stubs.c name these; the oracle has no window, no
 * palette and no wave surface. dos_int21 (missing_stubs.c) is real: the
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
#define WAVE_STUB(name) void name(CPU *cpu) { (void)cpu; cpu->ax = 0; }
WAVE_STUB(MMSYSTEM_WAVEOUTGETNUMDEVS)   /* 0 devices */
WAVE_STUB(MMSYSTEM_WAVEOUTGETDEVCAPS)
WAVE_STUB(MMSYSTEM_WAVEOUTOPEN)
WAVE_STUB(MMSYSTEM_WAVEOUTCLOSE)
WAVE_STUB(MMSYSTEM_WAVEOUTPREPAREHEADER)
WAVE_STUB(MMSYSTEM_WAVEOUTUNPREPAREHEADER)
WAVE_STUB(MMSYSTEM_WAVEOUTWRITE)
WAVE_STUB(MMSYSTEM_WAVEOUTRESET)
WAVE_STUB(MMSYSTEM_WAVEOUTGETPOSITION)
WAVE_STUB(MMSYSTEM_WAVEOUTMESSAGE)
WAVE_STUB(MMSYSTEM_TIMEGETTIME)
WAVE_STUB(MMSYSTEM_SNDPLAYSOUND)

/* The app's GlobalReAlloc is in recomp/hal/gdi16_mac.c, which needs the
 * window surface. This is the reference host's law on kernel16_mac.c's own
 * allocator (pcrecomp runtime/win16/host/win16_impl.c): (hMem@6, dwBytes@2,
 * wFlags@0) — fits, the same handle; else a new block, the old bytes copied,
 * the old block freed. */
static uint16_t ka16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
/* Call one of kernel16_mac.c's shims on a scratch frame: the shim reads its
 * Pascal arguments off SS:SP and returns through the far return address. */
static uint16_t kcall(CPU *c, void (*fn)(CPU *), const uint16_t *args, int n) {
    uint16_t ss = c->ss, sp = c->sp;        /* first argument highest: pushed first */
    c->ss = SEL_STACK; c->sp = 0xFFFE;
    for (int i = 0; i < n; i++) push16(c, args[i]);
    push16(c, 0); push16(c, 0);
    fn(c);
    c->ss = ss; c->sp = sp;
    return c->ax;
}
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
    cpu->sp = (uint16_t)(cpu->sp + 4 + 8);
}

/* No lift but the translator's here: nothing resolves through the game's table. */
int recomp_dispatch_lookup(CPU *cpu, uint16_t seg, uint16_t off) {
    (void)cpu; (void)seg; (void)off;
    return 0;
}

/* ── The oracle ── */

int main(int argc, char **argv) {
    const char *img = argc > 1 ? argv[1] : "work/svtran_lift/mem_image.bin";
    uint32_t language = argc > 2 ? (uint32_t)strtoul(argv[2], NULL, 0) : 1;
    uint32_t size = argc > 3 ? (uint32_t)strtoul(argv[3], NULL, 0) : 0x2000;

    if (hal_load_image(img) != 0) return 1;
    if (svtran_boot() != 0) return 2;
    CPU *c = hal_cpu();

    /* three 64 KiB scratch segments at the bottom of the runtime heap */
    uint32_t scratch = c->heap_next;
    c->sel_base[SEL_TEXT] = scratch;
    c->sel_base[SEL_BUF] = scratch + 0x10000u;
    c->sel_base[SEL_STACK] = scratch + 0x20000u;
    c->heap_next = scratch + 0x30000u;
    if (c->heap_next > c->heap_end) { fprintf(stderr, "oracle: no room for scratch\n"); return 3; }

    /* SVTRAN_DIFFTEST: answer each line a second time through the app's own
     * export (recomp/hal/svtts_mac.c) and print the pair; tools/
     * svtran_difftest.py compares them. */
    int difftest = getenv("SVTRAN_DIFFTEST") != NULL;
    uint16_t shim_idx = 0;
    if (difftest && !svtts_resolve("SVTextToPhon", &shim_idx)) {
        fprintf(stderr, "oracle: the speech surface has no SVTextToPhon\n");
        return 5;
    }

    /* one input line is one text segment: a far pointer's offset is its limit */
    static char line[0x10000];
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
            if (pass == 0) dispatch_far(c, SVTRAN_SEL_BASE + 1, SVTRAN_TEXT_TO_PHON);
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
            if (pass == 1) {
                /* what the sidecar will read: the copy the surface keeps */
                printf("shimtext\t-\t");
                for (const char *s = svtts_translated_text(); *s; s++) {
                    unsigned char ch = (unsigned char)*s;
                    if (ch >= 0x20 && ch < 0x7F) putchar(ch);
                    else printf("<%02X>", ch);
                }
                putchar('\n');
            }
        }
        fflush(stdout);
    }
    return 0;
}
