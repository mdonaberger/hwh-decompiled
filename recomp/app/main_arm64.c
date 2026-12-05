void hwh_gdi_canvas_sync(void);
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
#include <strings.h>
#include <stdint.h>
#include <signal.h>
#include <pthread.h>
#include <unistd.h>
#include <sys/stat.h>
#include <ctype.h>
#ifdef __linux__
#include <sys/resource.h>
#endif
#ifdef _WIN32
#include <direct.h>
#define HWH_MKDIR(p) _mkdir(p)
#else
#define HWH_MKDIR(p) mkdir((p), 0755)
#endif

#include "../hal/win16.h"
#include "../present/metal_present.h"
#include "app_shell.h"
#include "video_export.h"

/* The pcrecomp runtime — portable C, compiled natively for arm64. */
#include "../hal/cpu_platform.h"
#include "../hal/svtran_lift.h"

#define W 640
#define H 460

/* The guest's GDI writes pixels here (the HAL's screen DC = DC 5). The
 * Metal presenter reads them through hwh_host_frame_pump() below. */
extern uint8_t g_idx[W * H];
extern uint8_t g_pal[256 * 4];
/* What the screen shows: the engine's frame with the controls over it
 * (controls_mac.c), made afresh at every present. The engine's own pixels
 * stay untouched underneath, so a control that closes or hides uncovers
 * them again, as a popup does. */
static uint8_t g_shown[W * H];

static unsigned g_present_count;        /* frames presented: the drive waits for one after a press */
unsigned hwh_present_count(void) { return g_present_count; }
extern int hwh_controls_composite(uint8_t *dst, int w, int h);
extern const uint8_t *hwh_controls_palette(void);   /* the controls' 256-entry BGRA palette (controls_mac.c) */
extern const uint8_t *hwh_controls_bank(void);      /* per pixel of the plane: 1 = that palette */
static const uint8_t *g_bank;                       /* the last composite's bank plane */
/* a shown pixel's colour: the controls' palette where the bank says so, the frame's elsewhere */
static const uint8_t *shown_color(unsigned i) { return (g_bank[i] ? hwh_controls_palette() : g_pal) + (size_t)g_shown[i] * 4; }

/* A checksum of the presented COLORS of a rectangle — the palette and the
   * bank applied, exactly what the screen shows. The unattended drive reads
   * the theater's play button off it: the button's index bytes are the same
   * in both its states, and only its realized color tells them apart. */
unsigned hwh_frame_color_sum(int x, int y, int w, int h) {
    unsigned s = 0;
    for (int r = y; r < y + h; r++)
        for (int c = x; c < x + w; c++) {
            const uint8_t *p = shown_color((unsigned)r * W + (unsigned)c);
            s = s * 31u + (unsigned)p[0] + (unsigned)p[1] * 7u + (unsigned)p[2] * 13u;
        }
    return s;
}

/* ── Stage-4 surface: window + Metal + the event pump ──
 * hwh_host_frame_pump() runs from the guest's message shims (the guest
 * loop spins through PeekMessage at high frequency); it rate-limits to
 * ~30 Hz so the window stays responsive without starving the engine. */
#include <time.h>
static uint32_t g_last_present_ms;
uint32_t g_first_present_ms;   /* for the RECOMP_MENU_OPEN gate */
uint32_t g_first_present_guest_ms;   /* the same moment on the guest's own clock — the gates that compare against hal_timegettime_ms must not mix clocks (scaled runs) */
static int g_surface_ready;
volatile sig_atomic_t g_terminate;   /* SIGTERM/SIGINT seen: leave through the normal exit path */
void on_terminate(int sig) { (void)sig; g_terminate = 1; }

/* ── Frame capture writer ── the capture seam below queues frames; this thread
 * encodes and writes them, so the engine's own timing is untouched. */
#define CAP_Q 256
static uint8_t *g_cap_q[CAP_Q];
static unsigned g_cap_qn, g_cap_qrd;
static pthread_mutex_t g_cap_mu = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t g_cap_cv;
static const char *g_cap_dir;

/* R-09: the play's own capture directory, ahead of RECOMP_CAPTURE — NULL
 * leaves the environment's, "" is none. The seam restarts into a new one. */
static char g_cap_req[1024];
static int g_cap_forced;
void hwh_capture_set_dir(const char *dir) {
    g_cap_forced = dir != NULL;
    snprintf(g_cap_req, sizeof g_cap_req, "%s", dir ? dir : "");
}
static int g_cap_th_started;
static void *cap_writer(void *arg) {
    (void)arg;
    for (;;) {
        pthread_mutex_lock(&g_cap_mu);
        while (g_cap_qn == g_cap_qrd) pthread_cond_wait(&g_cap_cv, &g_cap_mu);
        uint8_t *f = g_cap_q[g_cap_qrd++ % CAP_Q];
        const char *dir = g_cap_dir;           /* the directory this frame was queued for */
        pthread_mutex_unlock(&g_cap_mu);
        if (!f) break;                         /* the stop token */
        uint32_t tick;
        memcpy(&tick, f, 4);
        char path[1024];
        snprintf(path, sizeof path, "%s/frames/t%05u.png", dir, tick);
        if (hwh_write_png(path, f + 4, W, H) != 0)
            fprintf(stderr, "[capture] could not write %s\n", path);
        free(f);
    }
    return NULL;
}
static void cap_start(void) {
    if (g_cap_th_started) return;
    g_cap_th_started = 1;
    pthread_cond_init(&g_cap_cv, NULL);
    pthread_t th;
    pthread_create(&th, NULL, cap_writer, NULL);
}
static void cap_drain(void) {                  /* every queued frame has gone to the writer */
    for (int i = 0; i < 2000; i++) {
        pthread_mutex_lock(&g_cap_mu);
        unsigned qn = g_cap_qn, qrd = g_cap_qrd;
        pthread_mutex_unlock(&g_cap_mu);
        if (qn == qrd) return;
        usleep(1000);
    }
}
static void cap_push(uint8_t *f) {
    pthread_mutex_lock(&g_cap_mu);
    if (g_cap_qn - g_cap_qrd < CAP_Q) {
        g_cap_q[g_cap_qn++ % CAP_Q] = f;
        pthread_cond_signal(&g_cap_cv);
    } else {
        free(f);                               /* the writer fell behind */
    }
    pthread_mutex_unlock(&g_cap_mu);
}
__attribute__((destructor)) static void cap_stop(void) {
    if (!g_cap_qn) return;
    cap_push(NULL);
    for (int i = 0; i < 600 && g_cap_qrd < g_cap_qn; i++) usleep(20000);   /* ≤ 12 s */
}

/* RECOMP_CAPTURE_AT_CLICK=N: the capture's tick 0 is the first presented
 * frame after the N-th click the click harness posts that no longer shows
 * the picture the click was made on — on the stock route, the cut that
 * follows the projector's play click. The golden masters' tick 0 is that
 * cut too. (The lit-fraction cut detector cannot find it on this route: the
 * Theater button already shows a lit scene.) The engine takes a few ticks
 * to answer the click; measuring the cut keeps that out of the numbers. */
static uint32_t g_click_ms[16];
static uint8_t g_click_frame[W * H];
static int g_click_frame_set;
void hwh_capture_click(int index) {
    extern uint32_t hal_timegettime_ms(void);
    if (index > 0 && index < 16) {
        g_click_ms[index] = hal_timegettime_ms();
        memcpy(g_click_frame, g_shown, sizeof g_click_frame);
        g_click_frame_set = 1;
    }
}

/* ── R-07: the offline/headless render ──
 * RECOMP_VIDEO_RENDER=<out.mp4|out.webm>[,fps] records a play straight off
 * the engine's own seams, unattended. The guest clock may scale
 * (RECOMP_CLOCK_SCALE, defaulted from RECOMP_VIDEO_RENDER_SCALE); every
 * present is stamped at its own guest millisecond (a VFR track — the engine
 * does not pump every tick) and the audio taps fill to the same guest
 * moment, so guest time is the movie's time and the wall clock only
 * stretches it. The audio devices stay off (the audio-off paths push the
 * taps at write time), so the room is silent while the render runs. The
 * drive (user16_mac.c, RECOMP_DRIVE) opens RECOMP_OPEN_FILE's play and
 * starts the performance on the engine's own signals, each step after the
 * last. The movie closes when the play ends (the editor's controls come
 * back), on RECOMP_VIDEO_RENDER_END, on stillness, or on exit; SIGINT
 * leaves through the normal exit path and still writes the file. */
static char g_offline_path[1024];
static int g_offline_fmt;          /* HWH_VID_FMT_MP4 / HWH_VID_FMT_WEBM */
static int g_offline_fps = 30;
static int g_offline;              /* the mode is on: presents run on guest time */
static int g_offline_on;           /* the recorder is live */
static int g_offline_done;         /* the play ended: close the movie on the next present */

static void hwh_offline_render_atexit(void) {
    if (!g_offline_on) return;
    g_offline_on = 0;
    fprintf(stderr, "[render] exit — closing %s\n", g_offline_path);
    hwh_video_recorder_stop();
}

void hwh_offline_render_play_end(void) {
    /* with the drive at work the show's ending is its own to read (the
     * projector's button) */
    extern int hwh_drive_active(void);
    if (g_offline && g_offline_on && !hwh_drive_active()) g_offline_done = 1;
}

static void hwh_offline_render_finish(const char *why) {
    g_offline = 0;                  /* no re-entry; the atexit guard sees it closed */
    g_offline_on = 0;
    fprintf(stderr, "[render] %s — closing %s\n", why, g_offline_path);
    int rc = hwh_video_recorder_stop();
    exit(rc == 0 ? 0 : 1);
}

static int g_offline_end_ms;       /* RECOMP_VIDEO_RENDER_END: close at this guest ms */
static int g_offline_scale = 1;      /* RECOMP_VIDEO_RENDER_SCALE: the show's speed once it runs (the boot is at the stock's pace) */

/* The offline render's presents: how many offered a picture the movie did
 * not hold, and how many of those the movie took (the encoder was busy for
 * the rest; the next present offers the newer picture). */
static unsigned g_render_presents, g_render_new_pictures, g_render_taken;
static void hwh_offline_render_poll(uint32_t now) {
    if (g_offline_done) { hwh_offline_render_finish("the play ended"); return; }
    if (g_offline_end_ms && now >= (uint32_t)g_offline_end_ms) {
        hwh_offline_render_finish("the requested end was reached");
        return;
    }
    { extern int hwh_drive_active(void), hwh_drive_given_up(void), hwh_drive_show_over(void), hwh_drive_show_running(void);
      if (hwh_drive_active() && hwh_drive_given_up()) {
          hwh_offline_render_finish("the drive gave up");
          return;
      }
      if (hwh_drive_active() && hwh_drive_show_over()) {
          hwh_offline_render_finish("the performance ended");
          return;
      }
      if (g_offline_scale > 1 && hwh_drive_active() && hwh_drive_show_running()) {
          /* the performance is under way: from here the guest clock runs
           * fast. Everything before — the boot, the load, the theater's
           * opening — keeps the stock's own pace (the movie player divides
           * by the intro's remaining time, which a scaled clock empties). */
          extern void hal_clock_scale(uint32_t, uint32_t);
          hal_clock_scale((uint32_t)g_offline_scale, 1);
          fprintf(stderr, "[render] the show runs at x%d\n", g_offline_scale);
          g_offline_scale = 1;
      } }
    static struct timespec t0; static int t0_set; static double last_log;
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    if (!t0_set) { t0 = ts; t0_set = 1; }
    uint64_t wall = ((uint64_t)ts.tv_sec * 1000u + (uint64_t)ts.tv_nsec / 1000000u)
                  - ((uint64_t)t0.tv_sec * 1000u + (uint64_t)t0.tv_nsec / 1000000u);
    { /* the stillness watch: a theater that keeps presenting an unchanged
       * picture after the show has moved (an end card, a parked lobby) has
       * nothing left to record. The WHOLE picture, in its presented colors:
       * a band of index bytes sat still over the classroom's desks while
       * the show played on above and below it. Measured on the WALL clock:
       * a boot or decode stage is wall-bound, and at a scaled clock minutes
       * of guest time pass while the picture has every reason to sit still.
       * Once a play has opened (its "*.HHI" title) the show owes the screen
       * motion; the first minute is always allowed. */
      static unsigned prev; static uint64_t last_change; static unsigned sample;
      extern uint32_t g_title_hhi_ms;
      extern unsigned hwh_frame_color_sum(int x, int y, int w, int h);
      uint64_t patience = g_title_hhi_ms ? 30000u : 120000u;
      if ((sample++ & 7) == 0) {
          unsigned cur = hwh_frame_color_sum(0, 0, W, H);
          if (!last_change || cur != prev) {
              prev = cur;
              last_change = wall;
          } else if (wall > 60000 && wall - last_change > patience) {
              hwh_offline_render_finish(g_title_hhi_ms
                                            ? "the picture has been still for 30 s"
                                            : "no play opened — the picture has been still for 120 s");
              return;
          }
      }
    }
    double el = (double)wall / 1000.0;
    if (el - last_log >= 2.0) {
        last_log = el;
        fprintf(stderr, "[render] guest %u ms in %.1f s wall (%.1fx real-time); %u presents, %u new pictures, %u in the movie\n",
                now, el, el > 0.01 ? (double)now / 1000.0 / el : 0.0,
                g_render_presents, g_render_new_pictures, g_render_taken);
    }
}

static void hwh_offline_render_begin(void) {
    hwh_video_export_opts_t opts;
    memset(&opts, 0, sizeof opts);
    opts.format = g_offline_fmt;
    opts.width = W;
    opts.height = H;
    opts.fps = g_offline_fps;
    opts.bitrate_kbps = 10000;
    opts.aspect_mode = 0;
    if (hwh_video_recorder_start(g_offline_path, &opts) == 0) {
        g_offline_on = 1;
        atexit(hwh_offline_render_atexit);
        fprintf(stderr, "[render] offline render started: %s (%dx%d @ %d fps)\n",
                g_offline_path, W, H, g_offline_fps);
    } else {
        fprintf(stderr, "[render] the recorder failed to start — continuing without a movie\n");
        g_offline = 0;
    }
}

void hwh_host_frame_pump(void) {
    extern void hal_pump_timers(void);
    hal_pump_timers();   /* WM_TIMER posts (the guest's armed timers) */
    { extern volatile sig_atomic_t g_terminate;
      if (g_terminate) { fprintf(stderr, "[exit] SIGTERM\n"); exit(0); } }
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
    /* R-07 offline render: the present gate runs on the GUEST clock — the
     * recorder stamps frame k at k/fps and the taps fill 1600 samples per
     * frame, so guest time is the movie's time; the wall clock only
     * stretches it. */
    uint32_t now;
    if (g_offline) {
        now = hal_timegettime_ms();
    } else {
        struct timespec ts;
        clock_gettime(CLOCK_MONOTONIC, &ts);
        now = (uint32_t)(ts.tv_sec * 1000u + ts.tv_nsec / 1000000u);
    }
    { /* The present cadence. 30 Hz is the port's tick law; RECOMP_PRESENT_HZ
       * decouples it from the guest's message rate. The scene/strip decoders
       * advance one unit per guest message, so a slower present cadence lets
       * the guest's own message loop run the load-time decode in a burst (the
       * stock behavior: the scene is ready at the play's first frame) instead
       * of one strip per presented frame. */
      static uint32_t period_ms;
      if (!period_ms) {
          const char *hz = getenv("RECOMP_PRESENT_HZ");
          int h = hz ? atoi(hz) : 0;
          period_ms = (h > 0 && h <= 1000) ? (uint32_t)(1000 / h) : 33;
      }
      if (now - g_last_present_ms < period_ms) {
          /* R-08: High-refresh sub-frame interpolation between 30 Hz guest ticks
           * (the offline render skips it: the recorder makes its own subframes) */
          if (!g_offline) {
          hwh_present_config_t pcfg;
          hwh_metal_get_config(&pcfg);
          if (pcfg.interp_mode != HWH_INTERP_OFF && pcfg.target_fps > 30) {
              static uint32_t last_sub_ms;
              uint32_t sub_period = (uint32_t)(1000 / pcfg.target_fps);
              if (sub_period < 6) sub_period = 6;
              if (now - last_sub_ms >= sub_period) {
                  last_sub_ms = now;
                  float alpha = (float)(now - g_last_present_ms) / (float)period_ms;
                  if (alpha > 1.0f) alpha = 1.0f;
                  hwh_metal_present_subframe(alpha);
              }
          }
          }
          return;
      }
    }
    g_last_present_ms = now;
    if (g_offline && !g_offline_on) hwh_offline_render_begin();   /* Metal is live here */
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
          uint8_t tmp[294400];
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
            int placed = hwh_toolbar_composite(g_idx, 640, 460);
            static unsigned tn;
            if (placed && (tn++ % 120) == 0)
                fprintf(stderr, "[toolbar] placed %d buttons\n", placed);
        }
      }
      /* The frame's palette is the engine's own, realized: CreatePalette makes
       * an object, SelectPalette gives it to a DC, RealizePalette copies its
       * entries into g_pal (gdi16_mac.c). Nothing is re-applied here: taking
       * the newest created palette for every frame recolored the lobby's
       * chrome the moment an actor's palette was made (the red UI), and the
       * old sticky splash palette overwrote the guest's realized palette
       * every frame (the "red marching pixels"). */
    }
    { /* [VERIFY] the surface-object bridge probe: sample sel 4009:0210 (the
       * movie/scene surface the decoder writes) to see if the frame
       * content lives there instead of g_idx. */
      static int bd;
      static unsigned sbridged;
      if (!bd && g_surface_ready) {
          CPU *cc = hal_cpu();
          if (cc->sel_base[0x4009]) {
              unsigned nz = 0;
              for (unsigned q = 0; q < 294400; q += 97)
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
          static uint8_t shadow[460 * 640];
          static int shadow_valid;
          /* assemble the band image into the shadow, then diff against
           * the last composited frame: copy ONLY on a real band change,
           * so the guest's GDI-drawn UI layer (the captions, the picker
           * boxes) persists between band updates instead of being wiped
           * 30 times a second. */
          static uint8_t frame[460 * 640];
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
          for (unsigned q = 0; q < 294400; q += 97) if (g_idx[q]) gz++;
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
              if (base + 294400 > cc->mem_size) continue;
              unsigned nz = 0;
              for (unsigned q = 0; q < 294400; q += 97)
                  if (cc->mem[base + q]) nz++;
              if (cands[k].sel == 0x401E) buf4_nz = nz;
              if (cands[k].sel == 0x401C) scn11_nz = nz;
              fprintf(stderr, " %s:%u", cands[k].nm, nz);
          }
          fprintf(stderr, "\n");
          (void)0; /* the cel dump moved to the exit destructor below */
      } }
    hwh_gdi_canvas_sync();
    memcpy(g_shown, g_idx, sizeof g_shown);
    hwh_controls_composite(g_shown, W, H);
    g_bank = hwh_controls_bank();
    hwh_metal_set_palette(g_pal);
    hwh_metal_set_control_palette(hwh_controls_palette());
    hwh_metal_set_bank(g_bank);
    { static unsigned pn; pn++;
      if ((pn % 30) == 1) {
          unsigned nz = 0;
          for (unsigned q = 0; q < sizeof g_idx; q++) if (g_idx[q]) nz++;
          fprintf(stderr, "[fb-present] pn=%u g_idx nz=%u / %zu\n", pn, nz, sizeof g_idx);
      } }
    { /* RECOMP_TRACE_OPEN=<file>: the engine's last five functions (the
         * fn-ring) sampled at every 3rd present with the ms clock — what the
         * engine runs through, frame by frame. Off unless the file is named. */
      extern const char *g_fn_ring[]; extern unsigned g_fn_ring_pos;
      extern uint32_t hal_timegettime_ms(void);
      static FILE *tf; static unsigned sn;
      if (!tf && getenv("RECOMP_TRACE_OPEN")) tf = fopen(getenv("RECOMP_TRACE_OPEN"), "w");
      if (tf && (sn++ % 3) == 0) {
          fprintf(tf, "%u:", hal_timegettime_ms());
          for (int k = 5; k > 0; k--) {
              const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)k) & 4095];
              fprintf(tf, " %s", nm ? nm + 3 : "?");
          }
          fputc('\n', tf);
      }
    }
    { extern void recomp_exit_after_poll(void); recomp_exit_after_poll(); }
    if (g_offline) {
        /* The offline render records a picture once. A present whose frame,
         * bank and palettes are those of the picture the recorder last took
         * is already in the movie (the VFR track holds each frame to the next
         * stamp): nothing is expanded, read back or encoded for it, and the
         * audio alone moves on to this moment. At the clock's x8 a present
         * cost the engine's thread a GPU wait and a readback whether or not
         * anything had moved. */
        static uint8_t shown_prev[sizeof g_shown], bank_prev[sizeof g_shown];
        static uint8_t pal_prev[256 * 4], ctl_pal_prev[256 * 4];
        static int taken;                         /* the last picture is in the movie */
        int same = taken && !memcmp(g_shown, shown_prev, sizeof g_shown)
                            && !memcmp(g_bank, bank_prev, sizeof bank_prev)
                            && !memcmp(g_pal, pal_prev, sizeof pal_prev)
                            && !memcmp(hwh_controls_palette(), ctl_pal_prev, sizeof ctl_pal_prev);
        g_render_presents++;
        if (!same) {
            g_render_new_pictures++;
            hwh_metal_present_offscreen(g_shown);   /* nothing is shown: the recorder's pass reads the expanded frame */
            memcpy(shown_prev, g_shown, sizeof g_shown);
            memcpy(bank_prev, g_bank, sizeof bank_prev);
            memcpy(pal_prev, g_pal, sizeof pal_prev);
            memcpy(ctl_pal_prev, hwh_controls_palette(), sizeof ctl_pal_prev);
            taken = hwh_video_recorder_on_guest_frame(now, 1);   /* 0: the recorder was busy — the next present offers the picture again */
            g_render_taken += (unsigned)taken;
        } else {
            hwh_video_recorder_on_guest_frame(now, 0);
        }
    } else {
        hwh_metal_present(g_shown);
        hwh_video_recorder_on_frame(now);
    }
    g_present_count++;
    if (g_offline) hwh_offline_render_poll(now);   /* progress, cancel, the play's end */
    /* paint monitor: count non-zero indices every present, report when
       the count changes (the game writes pixels via its GDI shim) */
    { extern uint32_t g_first_present_ms;   /* the UI-input gate reads this */
      extern uint32_t g_first_present_guest_ms;
      static int first_seen;
      if (!first_seen && g_surface_ready) {
          first_seen = 1;
          struct timespec ps;
          clock_gettime(CLOCK_MONOTONIC, &ps);
          g_first_present_ms = (uint32_t)(ps.tv_sec * 1000u + ps.tv_nsec / 1000000u);
          g_first_present_guest_ms = hal_timegettime_ms();
          fprintf(stderr, "[present] first present at %u ms\n", g_first_present_ms);
      } }
    {
        unsigned nonzero = 0;
        for (unsigned i = 0; i < sizeof g_shown; i++)
            if (g_shown[i]) nonzero++;
        static unsigned last_nonzero;
        static int first;
        if (!first || nonzero != last_nonzero) {
            first = 1;
            fprintf(stderr, "[paint] %u / %lu non-zero\n",
                    nonzero, sizeof g_shown);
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
                        (unsigned)(sizeof g_shown / 460), 460u);
                for (unsigned i = 0; i < sizeof g_shown; i++) {
                    const uint8_t *c = shown_color(i);  /* BGRA */
                    fputc(c[2], fp); fputc(c[1], fp); fputc(c[0], fp);
                }
                fclose(fp);
                fprintf(stderr, "[dump] %s (%u nz)\n", nm, nonzero);
                dump_n++;
            }
        }
    }
    { /* ── Capture seam (goldendiff's contract) ──
       * RECOMP_CAPTURE=<dir>: every presented frame is written as
       * <dir>/frames/tNNNNN.png — the 640×460 client framebuffer with its
       * palette, NNNNN = ticks (30 Hz) since the play opened (the "*.HHI"
       * window title, the engine's own play stamp; RECOMP_CAPTURE_T0_MS
       * shifts tick 0, RECOMP_CAPTURE_FROM_BOOT numbers from the first
       * present). Encoding runs off the engine thread; a frame identical to
       * the previous one is not written (goldendiff's --slide spans such holds). */
      const char *cap = g_cap_forced ? (g_cap_req[0] ? g_cap_req : NULL) : getenv("RECOMP_CAPTURE");
      if (cap && *cap && g_surface_ready) {
          static char dir[1024];
          static int started, t0_set, saw_lobby;
          static uint32_t t0, last_tick = 0xFFFFFFFFu;
          static uint8_t *last_idx;
          static uint32_t last_pal[256];
          static uint8_t last_bank[W * H];
          if (!started || strcmp(dir, cap) != 0) {
              /* the first capture, or the next play's own directory (R-09): the
               * clock, the hold test and the writer's directory start over */
              if (started) cap_drain();
              started = 1;
              snprintf(dir, sizeof dir, "%s", cap);
              t0_set = 0;
              saw_lobby = 0;
              last_tick = 0xFFFFFFFFu;
              pthread_mutex_lock(&g_cap_mu);
              g_cap_dir = dir;
              pthread_mutex_unlock(&g_cap_mu);
              char sub[1024];
              HWH_MKDIR(dir);
              snprintf(sub, sizeof sub, "%s/frames", dir);
              HWH_MKDIR(sub);
              if (!last_idx) last_idx = malloc(sizeof g_idx);
              cap_start();
              fprintf(stderr, "[capture] frames -> %s/frames/tNNNNN.png\n", dir);
          }
          /* The same ONE clock the guest and the play-open stamp use, so a
           * RECOMP_CLOCK_SCALE scales the capture's tick stamp too (30
           * guest-Hz ticks). */
          extern uint32_t hal_timegettime_ms(void);
          uint32_t now = hal_timegettime_ms();
          if (!t0_set) {
              extern uint32_t g_title_hhi_ms;   /* when the play stamped "*.HHI" */
              static const char *cut = NULL;
              if (!cut) cut = getenv("RECOMP_CAPTURE_AT_CUT");
              static const char *clk = NULL;
              if (!clk) clk = getenv("RECOMP_CAPTURE_AT_CLICK");
              if (getenv("RECOMP_CAPTURE_FROM_BOOT")) { t0 = now; t0_set = 1; }
              else if (clk && *clk) {                 /* RECOMP_CAPTURE_AT_CLICK=N */
                  int nth = atoi(clk);
                  if (nth > 0 && nth < 16 && g_click_ms[nth] && g_click_frame_set) {
                      /* every 7th index differing: more than a fifteenth of the picture */
                      unsigned diff = 0;
                      for (unsigned i = 0; i < sizeof g_shown; i += 7)
                          diff += g_shown[i] != g_click_frame[i];
                      if (diff * 7 * 15 > sizeof g_shown) {
                          t0 = now;
                          t0_set = 1;
                          fprintf(stderr, "[capture] play cut at t0=%u ms, %u ms after its click\n",
                                  t0, t0 - g_click_ms[nth]);
                      }
                  }
              }
              else if (getenv("RECOMP_CAPTURE_AT_SCRIPT_CLICK")) {
                  /* RECOMP_CAPTURE_AT_SCRIPT_CLICK=N: the harness's own Nth
                   * click. The golden masters' tick 0 is the Play click; the
                   * harness fires that click, so its clock is the seam. */
                  extern uint32_t hwh_input_script_click_ms(int);
                  int nth = atoi(getenv("RECOMP_CAPTURE_AT_SCRIPT_CLICK"));
                  uint32_t c = nth > 0 && nth <= 16 ? hwh_input_script_click_ms(nth) : 0;
                  if (c) {
                      t0 = c;
                      t0_set = 1;
                      fprintf(stderr, "[capture] scripted click %d at t0=%u ms\n", nth, t0);
                  }
              }
              else if (cut && *cut) {
                  /* RECOMP_CAPTURE_AT_CUT: the golden masters' tick 0 is the
                   * play's CUT to the first scene - the theater canvas painted,
                   * not the lobby (the golden's t00000 = the classroom; ours at
                   * play-open = the lobby; law: PLAN.md the recording-offset
                   * law). A TRANSITION gate, armed only once the play is open:
                   * first see the dark stage (the lobby, measured coverage
                   * ~0.137), then stamp t0 at the first presented frame whose
                   * lit fraction crosses 45% (the scene, measured ~0.763). The
                   * boot splash fills the band, so a bare threshold fires at
                   * t0=221 ms. Integer math, no floats in the render path. */
                  if (!g_title_hhi_ms) { /* not open yet */ }
                  else {
                      unsigned hit = 0, n = 0;
                      for (unsigned y = 0; y < 280; y += 4)
                          for (unsigned x = 0; x < 520; x += 4) {
                              const uint8_t *c = g_pal + g_idx[y * W + x] * 4;
                              n++;
                              hit += (c[0] + c[1] + c[2]) > 120;
                          }
                      unsigned pct = n ? hit * 100u / n : 0u;
                      if (!saw_lobby && pct < 45u) {
                          saw_lobby = 1;
                          fprintf(stderr, "[capture] lobby stage at %u ms cov=%u%%\n",
                                  now, pct);
                      } else if (saw_lobby && pct > 45u) {
                          t0 = now; t0_set = 1;
                          fprintf(stderr, "[capture] canvas cut at t0=%u ms cov=%u%%\n",
                                  t0, pct);
                      }
                  }
              }
              else if (g_title_hhi_ms) {
                  const char *o = getenv("RECOMP_CAPTURE_T0_MS");
                  t0 = g_title_hhi_ms + (o ? (uint32_t)atoi(o) : 0);
                  t0_set = 1;
                  fprintf(stderr, "[capture] play opened at t0=%u ms\n", t0);
              }
          }
          if (t0_set && (int32_t)(now - t0) >= 0) {
              uint32_t tick = (uint32_t)((now - t0) * 30u / 1000u);
              int same = tick == last_tick && !memcmp(g_shown, last_idx, sizeof g_shown)
                      && !memcmp(g_pal, last_pal, sizeof last_pal)
                      && !memcmp(g_bank, last_bank, sizeof last_bank);
              if (!same) {
                  last_tick = tick;
                  memcpy(last_idx, g_shown, sizeof g_shown);
                  memcpy(last_pal, g_pal, sizeof last_pal);
                  memcpy(last_bank, g_bank, sizeof last_bank);
                  uint8_t *f = malloc(4 + (size_t)W * H * 3);
                  if (f) {
                      memcpy(f, &tick, 4);
                      uint8_t *rgb = f + 4;
                      for (unsigned i = 0; i < (unsigned)W * H; i++) {
                        const uint8_t *c = shown_color(i);   /* BGRA */
                          *rgb++ = c[2]; *rgb++ = c[1]; *rgb++ = c[0];
                      }
                      cap_push(f);
                  }
              }
          }
      }
    }
    /* The NSWindow's events and timers. The stock loop's wait of 0.8 ms a
     * call is wall time, and at a scaled clock it took a sixth of the
     * engine's thread (measured at x8): the offline render waits only one
     * call in sixteen — a run loop that never waits fires no timer — and
     * drains the queue without waiting the rest of the time. */
    { static unsigned app_pumps;
      app_pumps++;
      hwh_app_pump(g_offline && (app_pumps & 15) ? 0 : 0.0008); }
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
    if (fi) { fwrite(g_shown, 1, 294400, fi); fclose(fi); }
    /* the scene buffers: scn9 (4019:BA) and scn11 (401C:E6) = the
     * scene-bitmap assembly targets (the census showed them filling) */
    if (cc->sel_base[0x4019]) {
        FILE *f9 = fopen("/tmp/hwh_scn9_final.bin", "wb");
        if (f9) { fwrite(cc->mem + cc->sel_base[0x4019] + 0xBA, 1, 294400, f9); fclose(f9); }
    }
    if (cc->sel_base[0x401C]) {
        FILE *f11 = fopen("/tmp/hwh_scn11_final.bin", "wb");
        if (f11) { fwrite(cc->mem + cc->sel_base[0x401C] + 0xE6, 1, 294400, f11); fclose(f11); }
    }
    { extern int hwh_dcN_snapshot(uint16_t, uint8_t*, int);
      extern int hwh_dcN_nonzero(uint16_t);
      static uint8_t buf[294400];
      for (unsigned dc = 1; dc <= 10; dc++) {
          int nz = hwh_dcN_nonzero((uint16_t)dc);
          fprintf(stderr, "[exitdump] DC%u nz/61=%d\n", dc, nz);
          if (nz > 0) {
              char path[64];
              snprintf(path, sizeof path, "/tmp/hwh_dc%u_final.raw", dc);
              if (hwh_dcN_snapshot((uint16_t)dc, buf, sizeof buf)) {
                  FILE *f = fopen(path, "wb");
                  if (f) { fwrite(buf, 1, 294400, f); fclose(f); }
              }
          }
      } }
    { extern void hwh_bitmap_inventory_dump(void);
      hwh_bitmap_inventory_dump(); }
    { /* the play's scene layers (the sweep-era census): 4112 = the
       * Scenes3.rf stream (113 KB), 4115 = the compressed layer,
       * 4116 = the 500-wide decoded layer (~92 rows), 4114/4117 =
       * siblings. Raw dumps for the offline golden diff. */
      static const uint16_t sels[] = { 0x4112, 0x4114, 0x4115, 0x4116, 0x4117,
                                       0x4028, 0x4029, 0x402A, 0x402B };
      for (unsigned q = 0; q < sizeof sels / sizeof sels[0]; q++) {
          uint16_t s = sels[q];
          if (!cc->sel_base[s]) continue;
          char path[64];
          snprintf(path, sizeof path, "/tmp/hwh_scene_%04X.bin", s);
          FILE *fs = fopen(path, "wb");
          if (fs) {
              uint32_t sz = 294400;   /* no sel_len field; the arena is
                                       * contiguous — adjacent data is
                                       * harmless for the diff */
              fwrite(cc->mem + cc->sel_base[s], 1, sz, fs);
              fclose(fs);
              fprintf(stderr, "[exitdump] scene sel %04X (%u bytes)\n", s, sz);
          }
      } }
    { /* the five-tile frame block (the band bitmaps at 4028:0010 —
       * the guest-side frame buffer the blit5 path reads): 294400
       * bytes from +0x10 = the assembled 640x460 frame. */
      if (cc->sel_base[0x4028]) {
          FILE *ff = fopen("/tmp/hwh_frame4028.bin", "wb");
          if (ff) { fwrite(cc->mem + cc->sel_base[0x4028] + 0x10, 1, 294400, ff);
                    fclose(ff);
                    fprintf(stderr, "[exitdump] frame4028 written\n"); }
      } }
    fprintf(stderr, "[exitdump] 4014 hi/lo + pal + g_idx + scn9/scn11 written\n");
}

/* The stock opens a play by bare name from its game folder (C:\HHW) and
 * titles the frame "Hollywood High - NAME.HHI" — the stamp that arms the
 * play's own settings and the play-end watch. A play named by path is
 * staged there first (copied, as the launcher's Launch button stages a
 * library play); the name goes on in the stock's upper case. */
static void stage_play_for_engine(void) {
    const char *of = getenv("RECOMP_OPEN_FILE");
    if (!of || !*of) return;
    const char *slash = strrchr(of, '/');
    const char *leaf = slash ? slash + 1 : of;
    if (!*leaf) return;
    char upper[256];
    size_t n = strlen(leaf);
    if (n >= sizeof upper) n = sizeof upper - 1;
    for (size_t k = 0; k < n; k++) upper[k] = (char)toupper((unsigned char)leaf[k]);
    upper[n] = 0;
    extern const char *hwh_game_dir(void);
    char dest[600];
    snprintf(dest, sizeof dest, "%s/%s", hwh_game_dir(), upper);
    struct stat sa, sb;
    int same = stat(of, &sa) == 0 && stat(dest, &sb) == 0
               && sa.st_dev == sb.st_dev && sa.st_ino == sb.st_ino;
    if (!slash || same) {                    /* already a name of the folder */
        setenv("RECOMP_OPEN_FILE", upper, 1);
        return;
    }
    HWH_MKDIR(hwh_game_dir());
    FILE *in = fopen(of, "rb"), *out = in ? fopen(dest, "wb") : NULL;
    if (!in || !out) {
        if (in) fclose(in);
        if (out) fclose(out);
        fprintf(stderr, "[render] cannot stage %s as %s — opening it by path instead\n", of, dest);
        return;
    }
    char buf[65536];
    size_t r;
    while ((r = fread(buf, 1, sizeof buf, in)) > 0) fwrite(buf, 1, r, out);
    fclose(in);
    fclose(out);
    fprintf(stderr, "[render] staged %s as %s\n", of, dest);
    setenv("RECOMP_OPEN_FILE", upper, 1);
}

int main(int argc, char *argv[]) {
    signal(SIGTERM, on_terminate); signal(SIGINT, on_terminate);

    /* R-09: the Launcher's settings (settings.json) stand in for the environment
     * knobs — before anything reads one */
    { extern void hwh_settings_apply_at_boot(void); hwh_settings_apply_at_boot(); }
    /* R-07: RECOMP_VIDEO_RENDER=<out.mp4|out.webm>[,fps] — the offline render.
     * The audio devices go off (the taps are then fed at write time, on the
     * guest clock — the room stays silent while the movie records) and the
     * guest clock scales by RECOMP_VIDEO_RENDER_SCALE, both after the
     * launcher settings so a batch render is deterministic about it. */
    { const char *vr = getenv("RECOMP_VIDEO_RENDER");
      if (vr && *vr) {
          const char *comma = strchr(vr, ',');
          size_t plen = comma ? (size_t)(comma - vr) : strlen(vr);
          if (plen >= sizeof g_offline_path) plen = sizeof g_offline_path - 1;
          memcpy(g_offline_path, vr, plen);
          g_offline_path[plen] = 0;
          if (comma && comma[1]) g_offline_fps = atoi(comma + 1);
          if (g_offline_fps < 30) g_offline_fps = 30;
          if (g_offline_fps > 120) g_offline_fps = 120;
          size_t len = strlen(g_offline_path);
          g_offline_fmt = (len >= 5 && !strcasecmp(g_offline_path + len - 5, ".webm"))
                              ? HWH_VID_FMT_WEBM : HWH_VID_FMT_MP4;
          g_offline = 1;
          setenv("RECOMP_AUDIO", "0", 1);
          { const char *sc = getenv("RECOMP_VIDEO_RENDER_SCALE");   /* the SHOW's speed: the boot runs at the stock's own pace.
              * Measured on bioclass against its own 1x run (154 s, 24 lines): 2 runs the
              * show 0.9% long, 4 2.5-2.8%, 8 5-8%. The engine's own work between one line
              * and the next is not accelerated with the clock, and costs N times its wall
              * time in guest time — some 60 ms a line; nothing of the host's (the speech
              * sidecar's wait, the presents) enters it (both were tried). Every new picture
              * is in the movie at each speed. **2 is the default**; 4 halves the wall time
              * again (84 s to 45 s) for a show 2.5-2.8% long; 8 is the caller's call. */
            g_offline_scale = sc ? atoi(sc) : 2;
            if (g_offline_scale < 1) g_offline_scale = 1;
            if (g_offline_scale > 16) g_offline_scale = 16; }
          /* the batch render boots like the launcher's own launches (the recipe
           * the engine parks without) and has no use for the 45-s intro logo */
          setenv("RECOMP_SEND_CREATE", "1", 0);
          setenv("RECOMP_TICK_FIX", "1", 0);
          setenv("RECOMP_BAND_COMPOSITE", "1", 0);
          setenv("RECOMP_SKIP_LOGO", "1", 0);
          /* the batch render drives itself (user16_mac.c, RECOMP_DRIVE): the
           * play RECOMP_OPEN_FILE names is staged into the engine's own game
           * folder and opened by bare name — the stock's route, whose
           * "*.HHI" frame title arms the play's own settings and the
           * play-end watch — then the Theater button and the play triangle,
           * each on the signal of the step before, so no clock scale or
           * wall-bound decode stage outruns it. A RECOMP_INPUT_SCRIPT of the
           * caller's own drives instead. */
          if (!getenv("RECOMP_INPUT_SCRIPT")) {
              const char *of = getenv("RECOMP_OPEN_FILE");
              if (of && *of) {
                  stage_play_for_engine();
                  setenv("RECOMP_DRIVE", "1", 0);
              } else {
                  fprintf(stderr, "[render] no RECOMP_OPEN_FILE: the drive is off, and the render records what the engine shows\n");
              }
          }
          if (!(getenv("RECOMP_DRIVE") && atoi(getenv("RECOMP_DRIVE")))) {
              /* no drive of ours to wait for: the clock is the caller's from the first tick */
              char sc[8];
              snprintf(sc, sizeof sc, "%d", g_offline_scale);
              setenv("RECOMP_CLOCK_SCALE", sc, 0);
              g_offline_scale = 1;
          }
          { const char *end = getenv("RECOMP_VIDEO_RENDER_END");
            if (end && *end) g_offline_end_ms = (int)strtoul(end, NULL, 10); }
          fprintf(stderr, "[render] offline render requested: %s (%s, %d fps, the show at x%d)\n",
                  g_offline_path, g_offline_fmt == HWH_VID_FMT_WEBM ? "WebM VP9+Opus" : "MP4 H.264+AAC",
                  g_offline_fps, g_offline_scale);
          if (g_offline_end_ms)
              fprintf(stderr, "[render] end at guest %d ms\n", g_offline_end_ms);
      } }
#ifdef __linux__
    {
        /* Mirror macOS's -Wl,-stack_size,0x20000000 (512 MB) main thread stack
         * for deep lifted-code recursion. */
        struct rlimit rl;
        if (getrlimit(RLIMIT_STACK, &rl) == 0) {
            rlim_t want = 512ul * 1024ul * 1024ul;
            if (rl.rlim_max != RLIM_INFINITY && want > rl.rlim_max) want = rl.rlim_max;
            if (rl.rlim_cur < want) {
                rl.rlim_cur = want;
                setrlimit(RLIMIT_STACK, &rl);
            }
        }
    }
#endif
    int argi = 1;
    if (argc > 1 && (!strcmp(argv[1], "--unlock") || !strcmp(argv[1], "unlock"))) {
        /* hwh16 --unlock: Unlock Hollywood, the native UNLOCK.EXE — this
         * program with the unlock activity as its main one */
#ifdef _WIN32
        if (!getenv("RECOMP_MAIN_ACTIVITY")) _putenv_s("RECOMP_MAIN_ACTIVITY", "unmain");
#else
        setenv("RECOMP_MAIN_ACTIVITY", "unmain", 0);
#endif
        argi = 2;
    }
    if (argc >= 5 && !strcmp(argv[1], "--analyze")) {
        extern int hwh_play_analyze_export(const char *, const char *, const char *);
        _exit(hwh_play_analyze_export(argv[2], argv[3], argv[4]));
    }
    if (argc >= 2 && !strcmp(argv[1], "--asset-self-test")) {
        extern int hwh_asset_self_test(void);
        _exit(hwh_asset_self_test());
    }
    if (argc >= 2 && !strcmp(argv[1], "--av-self-test")) {
        extern int hwh_audio_dsp_self_test(void);
        extern int hwh_metal_self_test(void);
        int r1 = hwh_audio_dsp_self_test();
        int r2 = hwh_metal_self_test();
        _exit((r1 == 0 && r2 == 0) ? 0 : (r1 ? r1 : r2));
    }
    if (argc >= 2 && !strcmp(argv[1], "--video-self-test")) {
        extern int hwh_video_export_self_test(void);
        _exit(hwh_video_export_self_test());
    }
    if (argc >= 2 && !strcmp(argv[1], "--mods-self-test")) {
        extern int hwh_mods_self_test(void);
        _exit(hwh_mods_self_test());
    }
    const char *img_path = (argc > argi) ? argv[argi] : "work/recomp/mem_image.bin";

    /* 0) The Stage-4 surface: the AppKit window first, then Metal on it */
    if (getenv("HWH_HEADLESS") == NULL) {
        int wok = hwh_app_open_window(W, H, "Hollywood High");
        fprintf(stderr, "[surface] window %s (ret=%d)\n", wok == 0 ? "opened" : "FAILED", wok);
        int mok = (wok == 0) ? hwh_metal_init(hwh_app_view()) : -1;
        fprintf(stderr, "[surface] metal %s (ret=%d)\n", mok == 0 ? "initialized" : "FAILED", mok);
        if (wok == 0 && mok == 0) {
            g_surface_ready = 1;
            /* R-08/R-09: the saved presenter, audio and window settings */
            { extern void hwh_settings_apply_av(void); hwh_settings_apply_av(); }
        }
    }
    /* --launcher (or HWH_SHOW_LAUNCHER=1): the Launcher dashboard comes up with the app;
     * HWH_SHOW_WINDOWS=launcher,tts,mods names any of the new windows to show at boot */
    {
        int want = getenv("HWH_SHOW_LAUNCHER") != NULL;
        for (int a = 1; a < argc && !want; a++) if (!strcmp(argv[a], "--launcher")) want = 1;
        char list[128] = "";
        const char *wins = getenv("HWH_SHOW_WINDOWS");
        snprintf(list, sizeof list, "%s%s%s", want ? "launcher" : "", (want && wins && *wins) ? "," : "", wins ? wins : "");
        for (char *tok = strtok(list, ","); tok; tok = strtok(NULL, ",")) {
            if (!strcmp(tok, "launcher")) { extern void hwh_app_show_launcher(void); hwh_app_show_launcher(); }
            else if (!strcmp(tok, "tts")) { extern void hwh_app_show_tts_settings(void); hwh_app_show_tts_settings(); }
            else if (!strcmp(tok, "mods")) { extern void hwh_app_show_mod_manager(void); hwh_app_show_mod_manager(); }
            else if (!strcmp(tok, "about")) { extern void hwh_app_show_about(void); hwh_app_show_about(); }
            else if (!strcmp(tok, "av")) { extern void hwh_app_show_av_settings(void); hwh_app_show_av_settings(); }
            else if (!strcmp(tok, "analyze")) { extern void hwh_app_show_play_analyzer(const char *); hwh_app_show_play_analyzer("bioclass.hhi"); }
            else if (!strcmp(tok, "assets")) { extern void hwh_app_show_asset_explorer(void); hwh_app_show_asset_explorer(); }
            else if (!strcmp(tok, "video")) { extern void hwh_app_show_video_export(void); hwh_app_show_video_export(); }
        }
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
    /* 1b) the port is the registered program: a play of either save format
     * opens and plays. The key is staged before the guest's first read of
     * theatrix.ini (recomp/hal/kernel16_mac.c). */
    { extern void hwh_stage_registration(void); hwh_stage_registration(); }

    /* R-10: the mod layers mount before the engine opens its first file */
    { extern int hwh_mods_boot(void); hwh_mods_boot(); }
    { extern void hwh_mods_apply_declarations(void); hwh_mods_apply_declarations(); }   /* their presets, cursors, icon, voices */


    printf("Hollywood High arm64 native — Stage 3\n");
    printf("  image: %s (%.2f MB), %d modules\n", img_path,
           RECOMP_IMAGE_SIZE / 1048576.0, RECOMP_NUM_MODULES);

    /* 2) No DLL is initialised here: HH16.EXE imports only system modules and
     * loads MAIN16 and UNMAIN16 itself; KERNEL_LOADLIBRARY runs each lifted
     * DLL's LibMain when the program asks for it (see cpu_platform.c). */
    /* the SoftVoice translator, lifted beside the game's modules: the speech
     * surface's SVTextToPhon is its export (recomp/hal/svtran_lift.c) */
    if (svtran_boot() != 0) return 1;

    if (getenv("RECOMP_FN_COUNT")) {   /* per-function census, reported at exit */
        extern int g_fncount; g_fncount = 1;
    }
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
    fprintf(stderr, "[boot] WinMain returned (ax=%04X)\n", cpu->ax);

    /* 4) The engine is now in its message loop. Present via Metal. */

    fprintf(stderr, "  message loop entered\n");

    hal_cleanup();
    return 0;
}
