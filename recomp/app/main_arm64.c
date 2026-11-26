/* main_arm64.c — Stage-3: the macOS-native boot for the lifted engine.
 *
 * Replicates the stock host's boot sequence (pcrecomp
 * runtime/win16/host/main.c:440-510) natively on arm64:
 * 1. Allocate CPU + flat arena, load mem_image.bin
 * 2. Map selectors from SEG_SEGMENT_BASE
 * 3. Dispatch each DLL's LibMain (DS=dgroup, DI=dgroup, CX=heap)
 * 4. Dispatch the EXE's C0 startup (InitTask → WinMain)
 * 5. WinMain: InitApp/RegisterClass → CreateWindow → ShowWindow → loop
 * 6. The message loop calls our USER_GETMESSAGE/DISPATCH shims
 * 7. On WM_PAINT: BeginPaint → engine draws → present via Metal
 *
 * The Win16 API surface is provided by recomp/hal/ (the macOS HAL).
 * The stock host (runtime/win16/host/) is the reference implementation. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "../hal/win16.h"
#include "../present/metal_present.h"
#include "app_shell.h"

/* The pcrecomp runtime — portable C, compiled natively for arm64. */
#include "../hal/cpu_platform.h"

#define W 640
#define H 455

/* The guest's GDI writes pixels here (the HAL's screen DC = DC 5). The
 * Metal presenter reads them through hwh_host_frame_pump() below. */
uint8_t g_idx[W * H];
uint8_t g_pal[256 * 4];

/* ── Stage-4 surface: window + Metal + the event pump ──
 * hwh_host_frame_pump() runs from the guest's message shims (the guest
 * loop spins through PeekMessage at high frequency); it rate-limits to
 * ~30 Hz so the window stays responsive without starving the engine. */
#include <time.h>
static uint32_t g_last_present_ms;
uint32_t g_first_present_ms;   /* for the RECOMP_MENU_OPEN gate */
static int g_surface_ready;

void hwh_host_frame_pump(void) {
    extern void hal_pump_timers(void);
    hal_pump_timers();   /* WM_TIMER posts (the guest's armed timers) */
    { /* RECOMP_ANIM_SKIP: the research-mode animation-complete shim.
       * The play script's animation steps wait on the record's done
       * flag (+0x31) and the record's timing (+0x3A). The real [WINR]
       * record format is installer-generated and undecoded; this shim
       * marks every animation record done each frame so the script
       * advances past the animation steps and the classroom render
       * unblocks (the goldendiff scoring starts). A marked deviation:
       * the animations don't visibly play, but the script flow works. */
      static const char *askip;
      if (!askip) askip = getenv("RECOMP_ANIM_SKIP");
      if (askip && *askip) {
          extern unsigned char *g_movie_heap_base;  /* not needed; use sel_base */
          CPU *cpu = hal_cpu();
          uint32_t head = 0;
          uint16_t dseg = 60;   /* MAIN16 DGROUP */
          if (cpu->sel_base[dseg]) {
              head = (uint32_t)mem_read32(cpu, dseg, 0x5648);
              uint32_t node = head;
              int walks = 0;
              while (node && walks < 64) {
                  uint16_t ns = (uint16_t)(node >> 16), no = (uint16_t)node;
                  if (!cpu->sel_base[ns]) break;
                  uint32_t nbase = cpu->sel_base[ns] + no;
                  /* the record ptr = the node's +0x14/+0x16 far ptr */
                  uint16_t rseg = mem_read16(cpu, ns, (uint16_t)(no + 0x14));
                  uint16_t roff = mem_read16(cpu, ns, (uint16_t)(no + 0x16));
                  if (rseg && cpu->sel_base[rseg]) {
                      uint32_t rbase = cpu->sel_base[rseg] + roff;
                      /* set +0x31 (the done flag) = 1 */
                      cpu->mem[rbase + 0x31] = 1;
                  }
                  node = mem_read32(cpu, ns, (uint16_t)(no + 0x4));
                  walks++;
              }
          }
      }
    }
    if (!g_surface_ready) return;
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    uint32_t now = (uint32_t)(ts.tv_sec * 1000u + ts.tv_nsec / 1000000u);
    if (now - g_last_present_ms < 33) return;   /* ~30 Hz */
    g_last_present_ms = now;
    { /* RESEARCH DEVIATION (RECOMP_DC4_COMPOSITE): DC4 = the play
       * surface (the child window's 640x455 canvas - the engine
       * composites the scene strips and the actor cels into it via
       * BitBlt). When it holds content, copy it over the bands: the
       * play's render replaces the static lobby on the screen.
       * Unset to restore. */
      static const char *dc4c;
      if (!dc4c) dc4c = getenv("RECOMP_DC4_COMPOSITE");
      if (dc4c && *dc4c && g_surface_ready && 0) { /* DISABLED: masks the pump's missing frame blit */
          extern int hwh_dc4_snapshot(uint8_t *dst, int dstlen);
          unsigned nz4 = 0;
          uint8_t tmp[291200];
          if (hwh_dc4_snapshot(tmp, sizeof tmp)) {
              for (unsigned q = 0; q < sizeof tmp; q += 61) if (tmp[q]) nz4++;
              if (nz4 > 2000)
                  memcpy(g_idx, tmp, sizeof tmp);
          }
      }
      { /* RECOMP_TOOLBAR: the decoded editor buttons composited at the
         * toolbar column (the cels are live and decoded; their blit
         * sequence is gated upstream). Unset to restore. */
        static const char *tb;
        if (!tb) tb = getenv("RECOMP_TOOLBAR");
        if (tb && *tb && g_surface_ready) {
            extern int hwh_toolbar_composite(uint8_t *dst, int w, int h);
            int placed = hwh_toolbar_composite(g_idx, 640, 455);
            static unsigned tn;
            if (placed && (tn++ % 120) == 0)
                fprintf(stderr, "[toolbar] placed %d buttons\n", placed);
        }
      }
      /* THE PALETTE FIX: GDI_CREATEPALETTE captures the guest's LOGPALETTE
       * into g_pal_pending but nothing applied it — every index mapped
       * through the stale default palette = the red-pixel-rain the user
       * saw. Apply the pending palette before the present. */
      { extern uint8_t g_pal_pending[256 * 3]; extern int g_pal_pending_n;
        if (g_pal_pending_n > 0) {
            for (int i = 0; i < 256; i++) {
                g_pal[i * 4 + 0] = g_pal_pending[i * 3 + 2]; /* B */
                g_pal[i * 4 + 1] = g_pal_pending[i * 3 + 1]; /* G */
                g_pal[i * 4 + 2] = g_pal_pending[i * 3 + 0]; /* R */
                g_pal[i * 4 + 3] = 0;
            }
        }
      }
      /* the sticky splash palette REMOVED: it overwrote the guest's
       * realized palette every frame (the "red marching pixels") — the
       * guest's own CreatePalette -> g_pal_pending -> g_pal is the
       * authoritative path now */ }
    { /* [VERIFY] the surface-object bridge probe: sample sel 4009:0210 (the
       * movie/scene surface the decoder writes) to see if the frame
       * content lives there instead of g_idx. */
      static int bd;
      static unsigned sbridged;
      if (!bd && g_surface_ready) {
          CPU *cc = hal_cpu();
          if (cc->sel_base[0x4009]) {
              unsigned nz = 0;
              for (unsigned q = 0; q < 291200; q += 97)
                  if (cc->mem[cc->sel_base[0x4009] + 0x210 + q]) nz++;
              fprintf(stderr, "[surf] 4009:0210 nz/100=%u of 3002 samples\\n", nz);
              bd = 1;
          }
      }
      /* DISABLED: the band-row composite produced the "red pixel rain"
       * (the user's report) — the MOVI bands are PARTIAL UPDATE
       * RECTANGLES from the stream (d=(56,236) 76x78 etc.), not
       * full-width row slices; compositing them at guessed row offsets
       * = glitch rain. The band blit must use the MOVI's own rects. */
      static const char *bcomp;
      if (!bcomp) bcomp = getenv("RECOMP_BAND_COMPOSITE");
      if (bcomp && *bcomp && g_surface_ready && 0) { /* DISABLED: wrong rects + wrong offsets = the glitch rain */
          CPU *cc = hal_cpu();
          static const struct { uint16_t sel; uint32_t off; int row; } bands[] = {
              { 0x4028, 0x10,   0   },
              { 0x4028, 0xFF10, 102 },
              { 0x4029, 0xFE10, 204 },
              { 0x402A, 0xFD10, 306 },
              { 0x402B, 0xFC10, 408 },
          };
          static uint8_t shadow[455 * 640];
          static int shadow_valid;
          /* assemble the band image into the shadow, then diff against
           * the last composited frame: copy ONLY on a real band change,
           * so the guest's GDI-drawn UI layer (the captions, the picker
           * boxes) persists between band updates instead of being wiped
           * 30 times a second. */
          static uint8_t frame[455 * 640];
          for (unsigned k = 0; k < sizeof bands / sizeof bands[0]; k++) {
              if (!cc->sel_base[bands[k].sel]) continue;
              int rows = (k == 4) ? 47 : 102;
              uint32_t base = cc->sel_base[bands[k].sel] + (uint32_t)bands[k].off;
              if (base + (uint32_t)rows * 640 > cc->mem_size) continue;
              memcpy(frame + (size_t)bands[k].row * 640, cc->mem + base,
                     (size_t)rows * 640);
          }
          if (!shadow_valid || memcmp(shadow, frame, sizeof shadow) != 0) {
              memcpy(shadow, frame, sizeof shadow);
              memcpy(g_idx, frame, sizeof shadow);
              shadow_valid = 1;
          }
      }
      else {
        extern int hwh_splash_pal_sticky(void);
        (void)hwh_splash_pal_sticky();
      }
      /* [VERIFY] the framebuffer census (RECOMP_FB_CENSUS): the decoded
       * frame's location is unknown — sample the candidate engine blocks
       * (the GlobalAlloc'd cel/scene buffers and the surface object) and
       * report their non-zero fractions, so the assembled frame's buffer
       * can be identified by its fill level and structure. */
      static const char *cen;
      if (!cen) cen = getenv("RECOMP_FB_CENSUS");
      static unsigned cn;
      static unsigned buf4_nz, scn11_nz;
      if (cen && *cen && g_surface_ready && (cn++ % 60) == 0) {
          CPU *cc = hal_cpu();
          buf4_nz = 0; scn11_nz = 0;
          fprintf(stderr, "[fbc] g_idx:");
          unsigned gz = 0;
          for (unsigned q = 0; q < 291200; q += 97) if (g_idx[q]) gz++;
          fprintf(stderr, " %u", gz);
          static const struct { uint16_t sel; uint32_t off; const char *nm; } cands[] = {
              { 0x4009, 0x210, "surfobj" },
              { 0x4014, 0x96,  "cel3" },
              { 0x4019, 0xBA,  "scn9" },
              { 0x4019, 0x2DFE, "act10" },
              { 0x401C, 0xE6,  "scn11" },
              { 0x401E, 0xF5F6, "buf4" },
              { 0x4074, 0x4010, "str15" },
              { 0x4028, 0x10,  "band6" },
              { 0x4028, 0xFF10, "band7" },
              { 0x4029, 0xFE10, "band8" },
              { 0x402A, 0xFD10, "band9" },
          };
          for (unsigned k = 0; k < sizeof cands / sizeof cands[0]; k++) {
              uint16_t sel = cands[k].sel;
              if (!cc->sel_base[sel]) continue;
              uint32_t base = cc->sel_base[sel] + (uint16_t)cands[k].off;
              if (base + 291200 > cc->mem_size) continue;
              unsigned nz = 0;
              for (unsigned q = 0; q < 291200; q += 97)
                  if (cc->mem[base + q]) nz++;
              if (cands[k].sel == 0x401E) buf4_nz = nz;
              if (cands[k].sel == 0x401C) scn11_nz = nz;
              fprintf(stderr, " %s:%u", cands[k].nm, nz);
          }
          fprintf(stderr, "\n");
          (void)0; /* the cel dump moved to the exit destructor below */
      } }
    hwh_metal_set_palette(g_pal);
    { static unsigned pn; pn++;
      if ((pn % 30) == 1) {
          unsigned nz = 0;
          for (unsigned q = 0; q < sizeof g_idx; q++) if (g_idx[q]) nz++;
          fprintf(stderr, "[fb-present] pn=%u g_idx nz=%u / %zu\n", pn, nz, sizeof g_idx);
      } }
    hwh_metal_present(g_idx);
    /* paint monitor: count non-zero indices every present, report when
       the count changes (the game writes pixels via its GDI shim) */
    { extern uint32_t g_first_present_ms;   /* the UI-input gate reads this */
      static int first_seen;
      if (!first_seen && g_surface_ready) {
          first_seen = 1;
          struct timespec ps;
          clock_gettime(CLOCK_MONOTONIC, &ps);
          g_first_present_ms = (uint32_t)(ps.tv_sec * 1000u + ps.tv_nsec / 1000000u);
          fprintf(stderr, "[present] first present at %u ms\n", g_first_present_ms);
      } }
    {
        unsigned nonzero = 0;
        for (unsigned i = 0; i < sizeof g_idx; i++)
            if (g_idx[i]) nonzero++;
        static unsigned last_nonzero;
        static int first;
        if (!first || nonzero != last_nonzero) {
            first = 1;
            fprintf(stderr, "[paint] %u / %lu non-zero\n",
                    nonzero, sizeof g_idx);
            last_nonzero = nonzero;
        }
        /* [VERIFY] throwaway: dump the presented frame as PPM on every
         * count change AND every ~5 s (RECOMP_DUMP_IDX=path prefix ->
         * path_N.ppm) for golden compare. */
        static uint32_t present_n;
        static int dump_n;
        present_n++;
        int trigger = (!last_nonzero) ? 1
                    : (present_n % 150 == 0) ? 1 : 0;
        const char *dump = getenv("RECOMP_DUMP_IDX");
        if (dump && trigger && dump_n < 8) {
            char nm[512];
            snprintf(nm, sizeof nm, "%s_%d.ppm", dump, dump_n);
            FILE *fp = fopen(nm, "wb");
            if (fp) {
                fprintf(fp, "P6\n%u %u\n255\n",
                        (unsigned)(sizeof g_idx / 455), 455u);
                for (unsigned i = 0; i < sizeof g_idx; i++) {
                    const uint8_t *c = g_pal + g_idx[i] * 4;  /* BGRA */
                    fputc(c[2], fp); fputc(c[1], fp); fputc(c[0], fp);
                }
                fclose(fp);
                fprintf(stderr, "[dump] %s (%u nz)\n", nm, nonzero);
                dump_n++;
            }
        }
    }
    hwh_app_pump(0.0008);   /* keep the NSWindow responsive */
}

/* [VERIFY] exit-time dump: the scene cels stream into 4014 during the
 * play ([1251] probe); capture the block's final state when the process
 * exits, plus the last presented frame and the palette. */
static void hwh_exit_dump(void) __attribute__((destructor));
static void hwh_exit_dump(void) {
    CPU *cc = hal_cpu();
    if (!cc || !cc->sel_base[0x4014]) return;
    uint32_t cb = cc->sel_base[0x4014];
    FILE *f = fopen("/tmp/hwh_cel4014.bin", "wb");
    if (f) { fwrite(cc->mem + cb + 0x8000, 1, 0x8000, f); fclose(f); }
    FILE *f2 = fopen("/tmp/hwh_cel4014_lo.bin", "wb");
    if (f2) { fwrite(cc->mem + cb, 1, 0x8000, f2); fclose(f2); }
    FILE *fp = fopen("/tmp/hwh_pal.bin", "wb");
    if (fp) { fwrite(g_pal, 1, 1024, fp); fclose(fp); }
    FILE *fi = fopen("/tmp/hwh_gidx_final.raw", "wb");
    if (fi) { fwrite(g_idx, 1, 291200, fi); fclose(fi); }
    /* the scene buffers: scn9 (4019:BA) and scn11 (401C:E6) = the
     * scene-bitmap assembly targets (the census showed them filling) */
    if (cc->sel_base[0x4019]) {
        FILE *f9 = fopen("/tmp/hwh_scn9_final.bin", "wb");
        if (f9) { fwrite(cc->mem + cc->sel_base[0x4019] + 0xBA, 1, 291200, f9); fclose(f9); }
    }
    if (cc->sel_base[0x401C]) {
        FILE *f11 = fopen("/tmp/hwh_scn11_final.bin", "wb");
        if (f11) { fwrite(cc->mem + cc->sel_base[0x401C] + 0xE6, 1, 291200, f11); fclose(f11); }
    }
    { extern int hwh_dcN_snapshot(uint16_t, uint8_t*, int);
      extern int hwh_dcN_nonzero(uint16_t);
      static uint8_t buf[291200];
      for (unsigned dc = 1; dc <= 4; dc++) {
          int nz = hwh_dcN_nonzero((uint16_t)dc);
          fprintf(stderr, "[exitdump] DC%u nz/61=%d\n", dc, nz);
          if (nz > 500) {
              char path[64];
              snprintf(path, sizeof path, "/tmp/hwh_dc%u_final.raw", dc);
              if (hwh_dcN_snapshot((uint16_t)dc, buf, sizeof buf)) {
                  FILE *f = fopen(path, "wb");
                  if (f) { fwrite(buf, 1, 291200, f); fclose(f); }
              }
          }
      } }
    { extern void hwh_bitmap_inventory_dump(void);
      hwh_bitmap_inventory_dump(); }
    fprintf(stderr, "[exitdump] 4014 hi/lo + pal + g_idx + scn9/scn11 written\n");
}

int main(int argc, char *argv[]) {
    const char *img_path = (argc > 1) ? argv[1] : "work/recomp/mem_image.bin";

    /* 0) The Stage-4 surface: the AppKit window first, then Metal on it */
    if (getenv("HWH_HEADLESS") == NULL) {
        int wok = hwh_app_open_window(W, H, "Hollywood High");
        fprintf(stderr, "[surface] window %s (ret=%d)\n", wok == 0 ? "opened" : "FAILED", wok);
        int mok = (wok == 0) ? hwh_metal_init(hwh_app_view()) : -1;
        fprintf(stderr, "[surface] metal %s (ret=%d)\n", mok == 0 ? "initialized" : "FAILED", mok);
        if (wok == 0 && mok == 0)
            g_surface_ready = 1;
    }

    /* 0b) RECOMP_SPLASH: the research-mode first frame — the game's own
     * original 8-bit title card (the extracted asset, palette intact)
     * straight into the framebuffer so the display pipeline shows real
     * content while the guest's paint path is parked upstream. A marked
     * deviation: see splash.c. law: PLAN.md SESSION FINDINGS. */
    { extern int hwh_splash_load(void);
      int sok = hwh_splash_load();
      if (sok == 0) fprintf(stderr, "[splash] first frame drawn\n"); }

    /* 1) Allocate CPU + flat arena, load the image */
    if (hal_load_image(img_path) != 0) {
        fprintf(stderr, "cannot load image: %s\n", img_path);
        return 1;
    }
    CPU *cpu = hal_cpu();

    printf("Hollywood High arm64 native — Stage 3\n");
    printf("  image: %s (%.2f MB), %d modules\n", img_path,
           RECOMP_IMAGE_SIZE / 1048576.0, RECOMP_NUM_MODULES);

    /* 2) Boot each DLL's LibMain in load order */
    if (hal_boot_modules() != 0) return 1;

    { extern int g_fncount; g_fncount = 1; }   /* [VERIFY] the fn-hit hook */
    /* 3) Boot the EXE's startup (the last module, is_dll=0) */
    const RecompModule *host = &RECOMP_MODULES[RECOMP_NUM_MODULES - 1];
    cpu->ds = cpu->es = host->dgroup;
    cpu->ss = RECOMP_STACK_SEG;
    cpu->sp = RECOMP_STACK_SP ? RECOMP_STACK_SP : 0xFFFE;
    cpu->cs = host->cs;
    cpu->di = host->dgroup;    /* hInstance == DGROUP selector */
    cpu->cx = host->heap;      /* NE local heap size (stock main.c:508) */
    cpu->si = 0;               /* ES:SI = command line (empty) */
    { /* RECOMP_CMDLINE: the stock launches plays via the Program
       * Manager command line; WinMain's chain (seg095_05C2 -> 0611 ->
       * 0621) appends ES:SI's text into the ds:[0x8B4E] play-name
       * buffer, and the shell loop's consumer calls
       * OpenActivity(name). Place the string at stack-seg 0xC000 -
       * outside hal_zero_stack's scrub window (sp-0x2000 = 0xDFFE). */
      const char *cl = getenv("RECOMP_CMDLINE");
      if (cl && *cl) {
          uint32_t base = cpu->sel_base[RECOMP_STACK_SEG];
          uint32_t off = 0xC000;
          for (const char *p = cl;; p++, off++) {
              cpu->mem[base + off] = (uint8_t)*p;
              if (!*p) break;
          }
          cpu->si = (uint16_t)0xC000;
          fprintf(stderr, "[boot] cmdline \"%s\" at %04X:C000\n", cl, RECOMP_STACK_SEG);
      } }
    hal_zero_stack();          /* the C0 reads stack words as args */
    if (!recomp_dispatch_lookup(cpu, host->cs, host->ip)) {
        fprintf(stderr, "%s: entry seg%u:%04X was never lifted\n",
                host->name, host->cs, host->ip);
        return 1;
    }
    printf("%s returned (ax=%04X)\n", host->name, cpu->ax);

    /* 4) The engine is now in its message loop. Present via Metal. */

    fprintf(stderr, "  message loop entered\n");

    hal_cleanup();
    return 0;
}
