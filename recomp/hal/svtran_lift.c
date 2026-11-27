/* svtran_lift.c — svtran.dll lifted beside the game (tools/svtran_lift.sh).
 *
 * The speech surface HH16 resolves (recomp/hal/svtts_mac.c) used to answer
 * SVTextToPhon from a reading of the DLL. It is the DLL now: the translator's
 * image is embedded (work/svtran_lift/src/_image.c), loaded into the runtime
 * heap on the selectors it was rebased onto, and booted like any other DLL.
 * What it writes into buf is what the Win16 streamer reads — the phonetic
 * spellings, numbers and symbols spoken (`20%` → `TWEH5NIY PERSEH5NT`, `#` →
 * `NAH4MBER`), and MAIN16's " {{usync 1}} " as " {usync 1} " — so nothing of
 * the translator's text law has to be ported a second time.
 *
 * This file is compiled with the translator's own runtime headers first: its
 * mem_layout.h, not the game's. */
#include <stdio.h>
#include <string.h>
#include "win16.h"
#include "mem_layout.h"
#include "svtran_lift.h"

#if RECOMP_SEL_BASE != SVTRAN_SEL_BASE
#error "the translator's lift is rebased onto another selector base: rerun tools/svtran_lift.sh"
#endif

extern const uint8_t svtran_image[RECOMP_IMAGE_SIZE];   /* _image.c */

void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
CPU *hal_cpu(void);

static int svtran_loaded;

int svtran_boot(void) {
    if (svtran_loaded) return 0;
    CPU *c = hal_cpu();
    const RecompModule *mod = &RECOMP_MODULES[0];

    /* the image at the bottom of the runtime heap, each segment on its selector */
    uint32_t base = (c->heap_next + 0xFu) & ~0xFu;
    if (base + RECOMP_IMAGE_SIZE > c->heap_end) {
        fprintf(stderr, "[boot] %s: no room in the arena for the translator\n", mod->name);
        return -1;
    }
    memcpy(c->mem + base, svtran_image, RECOMP_IMAGE_SIZE);
    c->heap_next = base + RECOMP_IMAGE_SIZE;
    for (uint16_t n = 0; n <= RECOMP_NUM_SEG; n++)
        c->sel_base[SVTRAN_SEL_BASE + n] = base + SEG_SEGMENT_BASE[n];

    /* Its auto-data segment on a block of its own, the whole 64 KB a Win16
     * data segment can hold: the local heap sits above the statics and
     * grows with the work the translator is asked for — a work buffer as
     * long as the text it is given — the way Windows grows the segment. In
     * the image the guard region follows it at once. The rest of the block
     * is the arena's zeros. */
    uint16_t dgroup = (uint16_t)(mod->dgroup - RECOMP_SEL_BASE);
    uint32_t span = RECOMP_GUARD_BASE - SEG_SEGMENT_BASE[dgroup];
    uint32_t room = (c->heap_next + 0xFu) & ~0xFu;
    if (room + 0x10000u > c->heap_end) {
        fprintf(stderr, "[boot] %s: no room in the arena for its data segment\n", mod->name);
        return -1;
    }
    memcpy(c->mem + room, c->mem + base + SEG_SEGMENT_BASE[dgroup], span);
    c->sel_base[mod->dgroup] = room;
    c->heap_next = room + 0x10000u;

    /* Its entry point with the registers hal_boot_modules gives a DLL, on
     * the guard region's 64 KB (selector 0) for a stack; the caller's stack
     * is left as it was. */
    uint16_t ss0 = c->ss, sp0 = c->sp;
    c->cs = mod->cs;
    c->ip = mod->ip;
    c->ds = mod->dgroup;
    c->es = mod->dgroup;
    c->ss = 0;
    c->sp = 0xFFFE;
    memset(c->mem + c->sel_base[0] + 0xE000u, 0, 0x2000u);   /* the C0 reads stack words as args */
    c->di = mod->dgroup;    /* hInstance == DGROUP selector */
    c->cx = mod->heap;      /* NE local heap size */
    c->si = 0;
    dispatch_far(c, mod->cs, mod->ip);
    c->ss = ss0;
    c->sp = sp0;
    fprintf(stderr, "[boot] %s (lifted beside the game) init returned (ax=%04X)\n", mod->name, c->ax);
    svtran_loaded = c->ax != 0;
    return svtran_loaded ? 0 : -1;
}

int svtran_local_heap(uint16_t ds, uint16_t *lo, uint16_t *hi) {
    const RecompModule *m = &RECOMP_MODULES[0];
    if (ds != m->dgroup) return 0;
    /* the row carries rebased selectors; the layout table is indexed by
     * segment. The local heap starts where the NE header's heap+stack tail
     * begins and runs to the top of the segment: svtran_boot() gives the
     * auto-data segment the whole 64 KB, and Windows grows a data segment
     * when LocalAlloc needs the room. */
    uint16_t dgroup = (uint16_t)(m->dgroup - RECOMP_SEL_BASE);
    uint32_t total = RECOMP_GUARD_BASE - SEG_SEGMENT_BASE[dgroup];
    uint32_t want = (uint32_t)m->heap + m->stack;
    *hi = 0xFFF0;
    *lo = (uint16_t)(((total > want ? total - want : 0x100) + 15) & 0xFFF0);
    return 1;
}

int svtran_text_to_phon(CPU *cpu) {
    if (!svtran_loaded) return -1;
    /* The lifted export ends in `retf 0x14`, which pops its frame. Run it on
     * a copy of the guest's frame lower on the same stack, so the export's
     * own return through svtts_dispatch still finds the original. */
    enum { FRAME = 4 + 20 };   /* the far return and the ten argument words */
    uint16_t sp0 = cpu->sp, ss0 = cpu->ss, ds0 = cpu->ds, cs0 = cpu->cs;
    uint16_t ip0 = cpu->ip, es0 = cpu->es;
    cpu->sp = (uint16_t)(sp0 - FRAME);
    for (int k = 0; k < FRAME; k++)
        mem_write8(cpu, ss0, (uint16_t)(cpu->sp + k), mem_read8(cpu, ss0, (uint16_t)(sp0 + k)));
    /* as the loader's thunk would: the DLL's DGROUP in DS, its code current */
    cpu->ds = RECOMP_MODULES[0].dgroup;
    dispatch_far(cpu, SVTRAN_SEL_BASE + 1, SVTRAN_TEXT_TO_PHON);
    cpu->sp = sp0; cpu->ss = ss0;
    cpu->ds = ds0; cpu->es = es0;
    cpu->cs = cs0; cpu->ip = ip0;
    return 0;
}
