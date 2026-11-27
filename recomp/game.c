/* game.c - Hollywood High's RecompGame for pcrecomp's stock Win16-on-Win32
 * host (the Stage-2 go-before-HAL milestone; PLAN.md §4 Stage 2 item 2).
 *
 * Facts are evidence-sourced:
 * - INI names from strings in the binaries: HH16.EXE carries ".\engine.ini",
 *   "prefs.ini", "theatnet.ini"; MAIN16.DLL carries "theatrix.ini" and
 *   "win.ini". The game opens them by bare name (GetPrivateProfileString),
 *   so they are INI fallbacks served from RECOMP_DATA_DIR.
 * - guest_dir: the game opens the .RF containers by bare name (no drive
 *   letter or directory strings in any module beyond the WorldNet netscape
 *   probe); any guest dir works as long as the files exist under
 *   RECOMP_DATA_DIR's longest-existing-tail mapping.
 * - SVTTS.dll / SVTRAN.dll are LoadLibrary'd at run time (strings in
 *   HH16.EXE) and are NOT on the CD. The macOS HAL supplies the pair
 *   (recomp/hal/svtts_mac.c); when no engine can be started SVOpenSpeech
 *   fails and HH16 shows its own "Speech initialization failed." box —
 *   the original's no-speech path.
 * - The palette resource is (type,id) = (0,0) for now: the synthetic default
 *   palette. The golden captures' CLUT-999 realization law is a macOS HAL
 *   concern; on the stock host the 256-colour default is what Win16 titles
 *   see without a served palette resource. [VERIFY: if the boot shows a
 *   wrong-colour splash, enumerate HH16.EXE's NE resources for a 768-byte
 *   palette entry and set palette_type/palette_id to it.]
 */
#include "recomp_game.h"
#include "runtime_api.h"   /* KERNEL_GLOBAL* shim declarations (generated at lift time) */

/* GetProcAddress into a module that was not lifted. Two live cases:
 *
 * 1. The Borland RTL's EH init (MAIN16.DLL's LibMain) resolves KERNEL's heap
 *    exports by NAME through a module handle the host doesn't know: boot
 *    log 2026-11-23 shows GetProcAddress(0x013B, GlobalAlloc/GlobalFree/
 *    GlobalLock/GlobalUnlock/GlobalHandle) failing, then the RTL's own
 *    MessageBox "Failure to find GlobalAlloc ... in EHINST" and exit 255.
 *    Windows 3.1 answered these; the host's KERNEL shims are host functions,
 *    so hand back recomp_host_thunk() far pointers to them. A guest far call
 *    through the thunk runs dispatch_far -> fn(cpu, arg); each shim already
 *    pops the 4-byte far return frame plus its own PASCAL purge, which is
 *    exactly the thunk contract (recomp_game.h).
 *
 * 2. SVTTS.dll / SVTRAN.dll: LoadLibrary'd at run time (strings in
 *    HH16.EXE), never shipped on the CD. Not this hook's: the macOS HAL
 *    is the engine (recomp/hal/svtts_mac.c — the 17 exports and the
 *    `sv-session` sidecar behind them, docs/speech-protocol.md).
 */
#include <string.h>

static int ieq(const char *a, const char *b) {
    for (; *a && *b; a++, b++) {
        char ca = *a, cb = *b;
        if (ca >= 'a' && ca <= 'z') ca = (char)(ca - 32);
        if (cb >= 'a' && cb <= 'z') cb = (char)(cb - 32);
        if (ca != cb) return 0;
    }
    return *a == *b;
}

/* Thunk adapters: dispatch_far calls fn(cpu, arg); the KERNEL_ shims take
 * only cpu and own the whole far-call unwinding themselves. */
static void th_globalalloc(CPU *c, uint16_t a) { (void)a; KERNEL_GLOBALALLOC(c); }
static void th_globalfree(CPU *c, uint16_t a)   { (void)a; KERNEL_GLOBALFREE(c); }
static void th_globallock(CPU *c, uint16_t a)   { (void)a; KERNEL_GLOBALLOCK(c); }
static void th_globalunlock(CPU *c, uint16_t a) { (void)a; KERNEL_GLOBALUNLOCK(c); }
static void th_globalhandle(CPU *c, uint16_t a) { (void)a; KERNEL_GLOBALHANDLE(c); }

static const struct { const char *name; void (*fn)(CPU *, uint16_t); } KERNEL_EXPORTS[] = {
    { "GlobalAlloc",  th_globalalloc  },
    { "GlobalFree",   th_globalfree   },
    { "GlobalLock",   th_globallock   },
    { "GlobalUnlock", th_globalunlock },
    { "GlobalHandle", th_globalhandle },
};

int hwh_proc_address(uint16_t hinst, const char *name, int ordinal,
                     uint16_t *seg, uint16_t *off) {
    (void)hinst;
    if (ordinal <= 0 && name) {
        for (unsigned i = 0; i < sizeof KERNEL_EXPORTS / sizeof KERNEL_EXPORTS[0]; i++)
            if (ieq(name, KERNEL_EXPORTS[i].name)) {
                uint32_t fp = recomp_host_thunk(KERNEL_EXPORTS[i].fn, 0);
                if (!fp) return 0;
                *seg = (uint16_t)(fp >> 16);
                *off = (uint16_t)fp;
                return 1;
            }
    }
    return 0;
}

const RecompGame recomp_game = {
    .title = "Hollywood High",
    .guest_dir = "C:\\HHW",
    .ini_fallbacks = { "engine.ini", "prefs.ini", "theatnet.ini",
                       "theatrix.ini", NULL },
    .path_anchor = NULL,
    .ini_defaults = { NULL },
    .palette_type = 0, .palette_id = 0,
    .resource_tags = 0,
    .resource_fallback = 1,   /* bring-up setting, not evidence-derived [VERIFY]:
                               * the header's own doc says 0 = Windows semantics;
                               * 1 masks wrong-hInst bugs. Flip to 0 once the
                               * boot progresses, and only re-set on an observed
                               * LoadString/FindResource miss with the miss in
                               * the log as evidence. */
    .serial_key = NULL, .serial_help = NULL,
    .real_windows = 0,        /* [VERIFY] boot first; editor chrome may need 1 */
    .proc_address = hwh_proc_address,
    .create_message = 0,      /* [VERIFY] if the window comes up blank */
    .destroy_message = 0,
    .wing_screen_palette = 0,
    .static_colors = 0,
    .start = NULL,
    .selector_step = 1,
    /* real_clock=1: the host clock is real on the stock host. The 2026-11-23
     * scheduler spin was NEITHER the synthetic clock NOR the wave ordinal
     * stubs — both refuted by A/B (same ~1 G calls/min with each fixed);
     * cause undetermined, see PLAN §4 Stage 2. Determinism is the macOS HAL
     * tick law's job, not this layer's. */
    .real_clock = 1,
};
