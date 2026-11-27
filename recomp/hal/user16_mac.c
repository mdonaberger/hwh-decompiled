/* user16_mac.c — macOS HAL: the USER surface for the first boot.
 *
 * Implements the window lifecycle (RegisterClass, CreateWindow, ShowWindow),
 * the paint path (BeginPaint/EndPaint with the Metal presenter's framebuffer),
 * the message pump (GetMessage/PeekMessage/DispatchMessage), and the core
 * UI primitives (GetClientRect, GetDC, InvalidateRect, SetTimer).
 *
 * The window is a real macOS NSWindow backed by a CAMetalLayer (via the
 * Stage-1 AppKit shell). The guest's GDI draws go into a shared CPU-side
 * indexed framebuffer (g_idx/g_pal) that the Metal presenter reads to
 * render each frame.
 *
 * This is the minimum viable surface: the editor draws here, not through
 * CoreGraphics. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>

#include "cpu.h"
#include "runtime_api.h"
#include "mem_layout.h"
#ifndef SEG_3
#define SEG_3 ((uint16_t)3)
#endif

extern void hal_set_tick(uint32_t t);
extern uint32_t hal_get_tick(void);
extern void hwh_host_frame_pump(void);   /* main_arm64.c: 30 Hz present+pump */

/* ── Guest memory access helpers ── */
static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static void wr16(CPU *cpu, uint16_t s, uint16_t o, uint16_t v) { mem_write16(cpu, s, o, v); }
static void read_asciiz(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max) {
    int k = 0;
    for (; k < max - 1; k++) {
        uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
        if (!c) break;
        out[k] = (char)c;
    }
    out[k] = 0;
}

/* ── Window model ──
 * One window: the guest creates a frame, we hand back a handle. The
 * Metal presenter draws into it. Child windows (scrollbar, combos) are
 * tracked but their rendering is the engine's job. */
#define MAXWIN 512
#define WEXTRA 64
static struct { int created; int visible; char title[64]; uint16_t style, ctrlid, parent;
                int x, y, w, h; } g_wins[MAXWIN];
static int g_nwin;
static int win_index(uint16_t hwnd);
static void win_client_size(int i, int *w, int *h);
/* per-window extra bytes, indexed by the guest's hwnd (up to 64K values)
 * (the ObjectWindows TWindow* lives at offset 0) */
static uint8_t g_wextra[65536][WEXTRA]; /* 4 MB — sparse in effect */
static void g_ww_census(void) __attribute__((destructor));
static void g_ww_census(void) {
    unsigned bound = 0, total = 0;
    for (unsigned h = 1; h < 512; h++) {
        uint32_t w0;
        memcpy(&w0, &g_wextra[h][0], 4);
        if (w0) bound++;
        if (memcmp(&g_wextra[h][4], &g_wextra[0][4], WEXTRA - 4) != 0) total++;
    }
    fprintf(stderr, "[WW-CENSUS] hwnds with word0!=0: %u / touched: %u\n", bound, total);
}
static uint16_t g_hwnd_proc_seg[65536], g_hwnd_proc_off[65536];
uint16_t g_main_hwnd;          /* the first frame window (read by mmsystem_mac.c) */
/* The moment the play window got its "*.HHI" title (USER_SETWINDOWTEXT
 * stamps it; the sweep and the child-click arms gate on it). */
uint32_t g_title_hhi_ms;

/* ── Message queue ──
 * A simple ring buffer for the guest's PeekMessage/GetMessage. The host
 * pushes WM_PAINT when the window is invalidated, and the guest pumps. */
#define MSGQ 64
struct guest_msg { uint16_t hwnd, msg, wParam; uint32_t lParam; };
static struct guest_msg g_msgq[MSGQ];
static int g_msg_head, g_msg_tail;

static void msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam) {
    /* [VERIFY] throwaway: coalesce duplicate queued D950 (qwave Next
     * Message) — the burst posts a fresh one per event; if the queue
     * depth nests the present cascade, one pending message converges. */
    if (msg == 0xD950)
        for (int i = g_msg_head; i < g_msg_tail; i++)
            if (g_msgq[i % MSGQ].msg == 0xD950) return;
    g_msgq[g_msg_tail % MSGQ].hwnd = hwnd;
    g_msgq[g_msg_tail % MSGQ].msg = msg;
    g_msgq[g_msg_tail % MSGQ].wParam = wparam;
    g_msgq[g_msg_tail % MSGQ].lParam = lparam;
    g_msg_tail++;
}
/* remove the first queued WM_PAINT for hwnd (the BeginPaint/ValidateRect
 * semantics — the update region is validated so Windows stops re-posting) */
static void msg_remove_paint(uint16_t hwnd) {
    int n = g_msg_tail - g_msg_head;
    for (int i = 0; i < n; i++) {
        struct guest_msg *m = &g_msgq[(g_msg_head + i) % MSGQ];
        if (m->hwnd == hwnd && m->msg == 0x000F) {
            for (int j = i; j > 0; j--)
                g_msgq[(g_msg_head + j) % MSGQ] = g_msgq[(g_msg_head + j - 1) % MSGQ];
            g_msg_head++;
            return;
        }
    }
}
static int msg_pop(struct guest_msg *out) {
    if (g_msg_head >= g_msg_tail) return 0;
    *out = g_msgq[g_msg_head % MSGQ];
    g_msg_head++;
    return 1;
}
/* PeekMessage(lpMsg, hwnd, min, max, wRemoveMsg): the engine's qwave pump
 * pulls by message-id range — MM_WOM_DONE (0x3BD) first, then the
 * RegisterWindowMessage id at ds:[0x2016] (seg089_0AEC, :2753, :9562).
 * An unfiltered pop eats WM_PAINT while the pump waits for a specific id
 * and starves the scheduler. min=max=0 = no filter (Win16 semantics). */
static int g_d950_pops;             /* the qwave burst drain counter */
static uint32_t g_last_d950_ms;
/* hand queued message #i (offset from the head) to the guest */
static void msg_take(struct guest_msg *out, int i, int remove, uint16_t min, uint16_t max) {
    extern uint32_t hal_timegettime_ms(void);
    struct guest_msg *m = &g_msgq[(g_msg_head + i) % MSGQ];
    *out = *m;
    { /* [VERIFY] throwaway: queue handout trace */
      static int pn;
      if (pn++ < 4000) {
        fprintf(stderr, "[pop] hwnd=%04X msg=%04X rem=%d min=%04X max=%04X\n",
                m->hwnd, m->msg, remove, min, max);
      }
      if (m->msg == 0xD950) { g_d950_pops++; g_last_d950_ms = hal_timegettime_ms(); } }
    if (remove) {
        for (int j = i; j > 0; j--)
            g_msgq[(g_msg_head + j) % MSGQ] = g_msgq[(g_msg_head + j - 1) % MSGQ];
        g_msg_head++;
    }
}
static int msg_pop_filtered(struct guest_msg *out, uint16_t min, uint16_t max,
                            int remove, uint16_t hwnd_filter) {
    int n = g_msg_tail - g_msg_head;
    int paint = -1;                     /* the first eligible WM_PAINT, if any */
    for (int i = 0; i < n; i++) {
        struct guest_msg *m = &g_msgq[(g_msg_head + i) % MSGQ];
        int in_range = (min == 0 && max == 0) || (m->msg >= min && m->msg <= max);
        int hwnd_ok = (hwnd_filter == 0) || (m->hwnd == hwnd_filter)
                      || (m->hwnd == 0);   /* thread messages pass any filter */
        if (!in_range || !hwnd_ok) continue;
        /* WM_PAINT (0x000F) is the lowest-priority message: Windows generates
         * it only once nothing else is pending. An eligible WM_PAINT is held
         * back while any other eligible message is still queued, so deferred
         * work (restoring saved regions, timer tasks) runs before painting. */
        if (m->msg == 0x000F) { if (paint < 0) paint = i; continue; }
        msg_take(out, i, remove, min, max);
        return 1;
    }
    if (paint >= 0) { msg_take(out, paint, remove, min, max); return 1; }
    return 0;
}

/* ── REGISTERCLASS (class@0/2 = WNDCLASS far ptr) → atom ── */
uint16_t g_wndproc_seg, g_wndproc_off;   /* the guest WndProc (seg95:0C19) */

void USER_REGISTERCLASS(CPU *cpu) {
    /* WNDCLASS: style@0(2) lpfnWndProc@2(4 far) ... lpszClassName@22(4).
     * Save the WndProc — DISPATCHMESSAGE dispatches into it (law: the
     * stock's win32_backend.c:393). */
    uint16_t coff = a16(cpu, 0), cseg = a16(cpu, 2);
    g_wndproc_off = mem_read16(cpu, cseg, (uint16_t)(coff + 2));
    g_wndproc_seg = mem_read16(cpu, cseg, (uint16_t)(coff + 4));
    fprintf(stderr, "[shim] REGISTERCLASS wndproc=%04X:%04X caller=%04X:%04X\n",
            g_wndproc_seg, g_wndproc_off,
            mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 2)),
            mem_read16(cpu, cpu->ss, cpu->sp));
    { extern void dump_fn_ring(int n); dump_fn_ring(14);
      { uint16_t b1s = mem_read16(cpu, 103, 0x8E32), b1o = mem_read16(cpu, 103, 0x8E30);
        fprintf(stderr, "[regdump@RC] block1 %04X:%04X:", b1s, b1o);
        if (b1s) for (int k = 0; k < 0x20; k += 2) fprintf(stderr, " %04X", mem_read16(cpu, b1s, (uint16_t)(b1o + k)));
        fprintf(stderr, "\n"); } }
    /* log the class name (at WNDCLASS+22/24 = lpszClassName far ptr) */
    { uint16_t n_off = mem_read16(cpu, cseg, (uint16_t)(coff + 22));
      uint16_t n_seg = mem_read16(cpu, cseg, (uint16_t)(coff + 24));
      if (n_seg) {
          char cls[64] = ""; unsigned k = 0;
          for (; k < 60; k++) {
              uint8_t ch = mem_read8(cpu, n_seg, (uint16_t)(n_off + k));
              if (ch == 0) break;
              cls[k] = (char)ch;
          }
          cls[k] = 0;
          fprintf(stderr, "[regclass] class name = \"%s\"\n", cls);
      }
    }
    ret16(cpu, 1, 4);
}

/* ── CREATEWINDOW (15 words = 30 bytes) → hwnd ──
 * Win16 __pascal layout, verified against the 15-word push at
 * seg098.c:1604-1624: lpParam@0/2, hInstance@4, hMenu@6, hwndParent@8,
 * h@10, w@12, y@14, x@16, dwStyle@18/20, lpWindowName@22/24,
 * lpClassName@26/28. The OLD map was shifted one dword (read class@22
 * = the name, name@18 = style hi/lo, style@14 = y, hMenu@2 = lpParam
 * lo): g_wins[].style held y and the "titles" were style bytes.
 * lpParam = the ObjectWindows `this` handoff: OWL passes the TWindow*
 * here and stores it into the window words during WM_NCCREATE/WM_CREATE
 * (seg098_09DE(hwnd, ptr) → SetWindowLong(hwnd, 0, ptr)). Our old shim
 * dispatched NEITHER message, so the TWindow* never landed at offset 0
 * and every WM_PAINT resolved to a null object (no BeginPaint, children
 * never painted). Now: dispatch WM_NCCREATE (0x81) then WM_CREATE
 * (0x01) synchronously through the wndproc with lParam = the guest's
 * own arg block (ss:sp+4..+33 — the stack IS a CREATESTRUCT-shaped
 * run of the same fields, lpCreateParams first at @0). */
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
/* [VERIFY] throwaway: window record accessor (missing_stubs GETPARENT). */
uint16_t hal_win_parent(uint16_t hwnd) {
    return (hwnd >= 1 && hwnd <= g_nwin) ? g_wins[hwnd - 1].parent : 0;
}

/* [VERIFY] throwaway: allocate a window record for USER_CREATEWINDOWEX
 * (the helper/script-clock window path, seg094_0F2B). */
uint16_t hal_win_alloc(const char *tag) {
    if (g_nwin >= MAXWIN) return 0;
    g_wins[g_nwin].created = 1;
    g_wins[g_nwin].visible = 0;
    strncpy(g_wins[g_nwin].title, tag, sizeof g_wins[g_nwin].title - 1);
    uint16_t hwnd = (uint16_t)(g_nwin + 1);
    g_nwin++;
    return hwnd;
}

void USER_CREATEWINDOW(CPU *cpu) {
    uint16_t sp0 = cpu->sp;              /* entry sp (see the CS block) */
    char cls[64] = "", title[64] = "";
    uint16_t cseg = a16(cpu, 28), coff = a16(cpu, 26);
    uint16_t tseg = a16(cpu, 24), toff = a16(cpu, 22);
    uint16_t style = a16(cpu, 18);
    uint16_t hmenu = a16(cpu, 6);
    uint16_t lppseg = a16(cpu, 2), lppoff = a16(cpu, 0);
    if (cseg) read_asciiz(cpu, cseg, coff, cls, sizeof cls);
    if (tseg) read_asciiz(cpu, tseg, toff, title, sizeof title);

    if (g_nwin < MAXWIN) {
        g_wins[g_nwin].created = 1;
        g_wins[g_nwin].style = style;
        g_wins[g_nwin].ctrlid = hmenu;
        g_wins[g_nwin].visible = 0;
        g_wins[g_nwin].parent = a16(cpu, 8);   /* hwndParent (CREATESTRUCT
             * word order: lpCreateParams, hInstance, hMenu, hwndParent) */
        g_wins[g_nwin].x = (int16_t)a16(cpu, 16);   /* x, y: 0 when CW_USEDEFAULT */
        g_wins[g_nwin].y = (int16_t)a16(cpu, 14);
        g_wins[g_nwin].w = (int16_t)a16(cpu, 12);   /* cx, cy */
        g_wins[g_nwin].h = (int16_t)a16(cpu, 10);
        if (g_wins[g_nwin].x == -32768) { g_wins[g_nwin].x = 0; g_wins[g_nwin].y = 0; }
        strncpy(g_wins[g_nwin].title, title, sizeof g_wins[g_nwin].title - 1);
        fprintf(stderr, "[createwin] n=%d class=\"%s\" title=\"%s\" style=%04X parent=%04X at (%d,%d) %dx%d\n",
                g_nwin, cls, title, style, a16(cpu, 8),
                g_wins[g_nwin].x, g_wins[g_nwin].y, g_wins[g_nwin].w, g_wins[g_nwin].h);
        uint16_t hwnd = (uint16_t)(g_nwin + 1);
        g_nwin++;
        if (!g_main_hwnd) g_main_hwnd = hwnd;
        fprintf(stderr, "[user16] CreateWindow(hwnd=%u, \"%s\", lpParam=%04X:%04X)\n",
                hwnd, title, lppseg, lppoff);
        /* NOTE: no HAL-side stores here. The earlier attempts wrote the
         * TWindow* into g_wextra and hwnd at [[lpParam]]+5 — but [[lpParam]]
         * is the object's VMT pointer (seg098_09DE dereferences its SECOND
         * argument: obj=*ptr; obj->[5]=hwnd; SetWindowLong(hwnd,0,obj)),
         * so the +5 write clobbered the VMT's second entry, and the
         * window-words pre-store usurped the guest's own WM_CREATE store
         * (seg098_09DA -> 09DE -> 0F1D). Both stores belong to the guest
         * once WM_CREATE reaches seg098_09DA. */
        /* The creation messages, synchronously (SendMessage frame shape):
         * push lp (the guest arg block: ss, sp+4), wp=0, msg, hwnd, fake
         * far-ret pair; the wndproc self-cleans; ret(cpu,10)-equivalent
         * for the outer frame is ret16(cpu, hwnd, 30) below. */
        /* Default OFF: the WM_CREATE handler chain recurses in pure
         * guest code (seg086_0152→016B→0172→00D2 ↔ seg080_0F74 — see
         * boot_csfix.log's abort ring) and overflows the 64K guest
         * stack. RECOMP_SEND_CREATE=1 enables it for the hunt. */
        if ((lppseg || lppoff) && g_wndproc_seg && getenv("RECOMP_SEND_CREATE")) {
            /* Only TWindow-bearing creations get the app wndproc:
             * hwnd 2-4 are lpParam=0 system-class children whose
             * WM_NCCREATE/WM_CREATE belong to the control's own
             * wndproc, not seg095_0C19. */
            fprintf(stderr, "[user16] create-dispatch wndproc=%04X:%04X\n",
                    g_wndproc_seg, g_wndproc_off);
            static const struct { uint16_t msg; const char *tag; } msgs[2] = {
                { 0x0081, "WM_NCCREATE" }, { 0x0001, "WM_CREATE" } };
            uint16_t lpoff = (uint16_t)(cpu->sp + 4); /* the arg block:
                * sp points at the far-ret pair (retIP@sp, retCS@sp+2);
                * the 15 pushed words start at sp+4, lpParam first —
                * the CREATESTRUCT-shaped block OWL's WM_NCCREATE reads */
            /* CREATESTRUCT = the caller's arg block read low→high
             * (lpCreateParams, hInstance, hMenu, hwndParent, cy, cx, y,
             * x, style, lpszName, lpszClass) plus dwExStyle=0 appended.
             * A reordered "field-correct" copy was tried and broke the
             * handler (it read hInstance at cs+4 etc.) — Win16's
             * CREATESTRUCT really is the CreateWindow stack block. */
            uint16_t blk[14];
            for (int w = 0; w < 14; w++)
                blk[w] = a16(cpu, 4 + w * 2);   /* read BEFORE sp moves */
            uint16_t cs_sp = (uint16_t)(sp0 - 36);  /* 16 words + headroom;
             * the +30/+32 writes must NOT reach sp0 (the 32-byte variant
             * zeroed the caller's far-return offset at cs_sp+32 = sp0). */
            cpu->sp = cs_sp;
            mem_write16(cpu, cpu->ss, cs_sp, lppoff);
            mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 2), lppseg);
            for (int w = 0; w < 14; w++)
                mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 4 + w * 2), blk[w]);
            mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 30), 0); /* dwExStyle */
            mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 32), 0);
            for (int mi = 0; mi < 2; mi++) {
                push16(cpu, hwnd);                       /* stock frame order */
                push16(cpu, msgs[mi].msg);
                push16(cpu, 0x0000);                     /* wParam */
                push16(cpu, cpu->ss);                    /* lParam: CS block */
                push16(cpu, cs_sp);
                push16(cpu, cpu->cs);
                push16(cpu, 0x0000);
                dispatch_far(cpu, g_wndproc_seg, g_wndproc_off);
                cpu->ax = 0;                             /* DefWindowProc… don't care */
            }
        }
        cpu->sp = sp0;                       /* undo the CS allocation —
             * the dispatch loop is sp-balanced (the wndproc self-cleans),
             * but leaving sp at cs_sp made ret16 return at entry+2 and
             * the lifted caller then popped a corrupted frame. */
        ret16(cpu, hwnd, 30);
        return;
    }
    ret16(cpu, 0, 30);
}

/* ── SHOWWINDOW(hwnd@2, cmd@0) ── */
void USER_SHOWWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2);
    uint16_t cmd = a16(cpu, 0);
    if (getenv("RECOMP_LOG_WW")) fprintf(stderr, "[ww] ShowWindow(hwnd=%u, cmd=%d) nwin=%u\n", hwnd, cmd, g_nwin);
    if (hwnd >= 1 && hwnd <= (uint16_t)g_nwin) {
        g_wins[hwnd - 1].visible = (cmd != 0);
        if (hwnd == g_main_hwnd && cmd != 0) {
            /* The main frame is now visible: push a WM_PAINT so the
             * engine draws its chrome. */
            msg_push(hwnd, 0x000F /* WM_PAINT */, 0, 0);
        }
    }
    ret16(cpu, 1, 4);
}

/* ── GETCLIENTRECT(hwnd@4, lpRect@0/2) ── */
void USER_GETCLIENTRECT(CPU *cpu) {
    /* GetClientRect(hwnd, lpRect) — pascal left-to-right: lpRect@0/2,
     * hwnd@4 (frame 6): the window's own client size. law: seg063_019F. */
    uint16_t roff = a16(cpu, 0), rseg = a16(cpu, 2), hwnd = a16(cpu, 4);
    int i = win_index(hwnd), w = 640, h = 460;
    if (i >= 0 && g_wins[i].w > 0 && g_wins[i].h > 0) win_client_size(i, &w, &h);
    { static int cn;
      if (cn++ < 4) fprintf(stderr, "[clientrect] hwnd=%u %dx%d\n", hwnd, w, h); }
    if (rseg) {
        wr16(cpu, rseg, roff, 0);
        wr16(cpu, rseg, (uint16_t)(roff + 2), 0);
        wr16(cpu, rseg, (uint16_t)(roff + 4), (uint16_t)w);
        wr16(cpu, rseg, (uint16_t)(roff + 6), (uint16_t)h);
    }
    ret16(cpu, 1, 6);
}

/* ── GETDC(hwnd@0) → hdc ── */
void USER_GETDC(CPU *cpu) {
    /* Return a fixed DC handle — the HAL's GDI shim routes draws
     * through this handle to the Metal presenter's framebuffer. */
    ret16(cpu, 5, 2);
}
void USER_RELEASEDC(CPU *cpu) { ret16(cpu, 1, 4); }

/* ── BEGINPAINT(hwnd@4, lpPaint@0/2) → hdc ──
 * Fills a Win16 PAINTSTRUCT: hdc(2), fErase(2), rcPaint(8: 4×2),
 * fRestore(2), fIncUpdate(2), rgbReserved[16] = 32 bytes total. */
void USER_BEGINPAINT(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 4);
    uint16_t pseg = a16(cpu, 2), poff = a16(cpu, 0);
    { /* [VERIFY] measurement: which windows paint (the child paint
       * handlers are the candidate path for the main-screen content) */
      static int bn; if (bn++ < 16)
        fprintf(stderr, "[paintbegin] hwnd=%u\n", hwnd); }
    if (pseg) {
        wr16(cpu, pseg, poff, 5);  /* hdc = our fixed DC */
        wr16(cpu, pseg, (uint16_t)(poff + 2), 1);  /* fErase = TRUE */
        wr16(cpu, pseg, (uint16_t)(poff + 4), 0);  /* rcPaint.left */
        wr16(cpu, pseg, (uint16_t)(poff + 6), 0);  /* rcPaint.top */
        wr16(cpu, pseg, (uint16_t)(poff + 8), 640); /* rcPaint.right */
        wr16(cpu, pseg, (uint16_t)(poff + 10), 460); /* rcPaint.bottom */
        for (int i = 12; i < 32; i += 2) wr16(cpu, pseg, (uint16_t)(poff + i), 0);
    }
    msg_remove_paint(hwnd);  /* BeginPaint validates the update region */
    ret16(cpu, 5, 6);
}
void USER_ENDPAINT(CPU *cpu) { ret16(cpu, 0, 6); }

/* ── The message pump ── */
/* [VERIFY] throwaway: write the FULL 18-byte MSG (hwnd@0, msg@2, wp@4,
 * lp@6/8, time@10/12, pt@14/16) — the stock layout
 * (win32_backend.c:2040-2051). The click handler's USER_GETMESSAGETIME
 * reads msg.time: without it the handler reads stale stack. */
static uint32_t g_last_msg_time;   /* for USER_GETMESSAGETIME/POS */
static uint16_t g_last_msg_pt_x, g_last_msg_pt_y;
static void msg_write_full(CPU *cpu, uint16_t mseg, uint16_t moff,
                           const struct guest_msg *m, uint32_t now) {
    g_last_msg_time = now;
    g_last_msg_pt_x = (uint16_t)(m->lParam & 0xFFFF);
    g_last_msg_pt_y = (uint16_t)((m->lParam >> 16) & 0xFFFF);
    wr16(cpu, mseg, moff, m->hwnd);
    wr16(cpu, mseg, (uint16_t)(moff + 2), m->msg);
    wr16(cpu, mseg, (uint16_t)(moff + 4), m->wParam);
    wr16(cpu, mseg, (uint16_t)(moff + 6), (uint16_t)m->lParam);
    wr16(cpu, mseg, (uint16_t)(moff + 8), (uint16_t)(m->lParam >> 16));
    wr16(cpu, mseg, (uint16_t)(moff + 10), (uint16_t)now);
    wr16(cpu, mseg, (uint16_t)(moff + 12), (uint16_t)(now >> 16));
    wr16(cpu, mseg, (uint16_t)(moff + 14), (uint16_t)(m->lParam & 0xFFFF));  /* pt.x */
    wr16(cpu, mseg, (uint16_t)(moff + 16), (uint16_t)((m->lParam >> 16) & 0xFFFF)); /* pt.y */
}

static int g_quit_posted;       /* PostQuitMessage was called: WM_QUIT is pending */
void USER_GETMESSAGE(CPU *cpu) {
    /* GetMessage(lpMsg, hWnd, min, max) — mirrored frame like Peek:
     * max@0, min@2, hWnd@4, lpMsg@6/8 (frame 10; purge 10 is right). */
    extern uint32_t hal_timegettime_ms(void);
    uint16_t fmax = a16(cpu, 0), fmin = a16(cpu, 2);
    uint16_t fhwnd = a16(cpu, 4);
    uint16_t mseg = a16(cpu, 8), moff = a16(cpu, 6);
    struct guest_msg m;
    uint32_t idle_since = 0;
    int reported = 0;
    for (;;) {
        hwh_host_frame_pump();               /* timers, 30 Hz present, NSRunLoop */
        if (msg_pop_filtered(&m, fmin, fmax, 1, fhwnd)) break;
        /* An empty queue does not return: Win16 GetMessage waits for input, a
         * timer or a posted message. (0 is WM_QUIT's own value, and the
         * guest's `or ax, ax / je` reads it as exactly that.) */
        if (g_quit_posted) { g_quit_posted = 0; cpu->ax = 0; ret(cpu, 10); return; }
        uint32_t now = hal_timegettime_ms();
        if (!idle_since) idle_since = now;
        else if (!reported && now - idle_since >= 3000) {
            reported = 1;
            fprintf(stderr, "[getmsg] idle: no message for 3 s\n");
        }
        usleep(2000);
    }
    if (mseg)
        msg_write_full(cpu, mseg, moff, &m, hal_timegettime_ms());
    cpu->ax = m.msg;
    ret(cpu, 10);
}
void USER_PEEKMESSAGE(CPU *cpu) {
    /* PeekMessage(lpMsg, hWnd, min, max, remove) — pascal left-to-right,
     * FIRST arg highest: remove@0, max@2, min@4, hWnd@6, lpMsg@8/10
     * (frame 12). The old map (lpMsg@0/2, min@6, max@8, remove@10) was
     * mirrored: the struct write landed at (max:remove), the range
     * filter became [hWnd, lpMsg.lo] (no filter), and remove = lpMsg.seg
     * & 1 = always 1 — the engine's MM_WOM_DONE peek (min=0x3BB,
     * max=0x3BD at seg089:2676-2683) consumed the qwave message instead,
     * which is the real scheduler starvation. law: seg089.c:2676-2683.
     * Win16: a NULL hWnd filter passes every message; thread messages
     * (hwnd NULL) are for the engine's own post-peek code, not the
     * wndproc. */
    hwh_host_frame_pump();                   /* 30 Hz present + NSRunLoop */
    uint16_t fflags = a16(cpu, 0);
    uint16_t fmax = a16(cpu, 2), fmin = a16(cpu, 4);
    uint16_t fhwnd = a16(cpu, 6);
    uint16_t mseg = a16(cpu, 10), moff = a16(cpu, 8);
    int remove = (fflags & 0x1) != 0;        /* PM_REMOVE */
    struct guest_msg m;
    if (msg_pop_filtered(&m, fmin, fmax, remove, fhwnd)) {
        /* [VERIFY] measurement: every message handed to the guest (the
         * WM_PAINT dispatch chain per PLAN.md:4919). */
        if (getenv("RECOMP_LOG_MSG"))
            fprintf(stderr, "[msg] PeekMessage -> hwnd=%u msg=%04X wp=%04X lp=%04X rem=%d\n",
                    m.hwnd, m.msg, m.wParam, (uint32_t)m.lParam & 0xFFFF, remove);
        if (mseg)
            msg_write_full(cpu, mseg, moff, &m, hal_timegettime_ms());
        ret16(cpu, m.msg, 12);
    } else {
        ret16(cpu, 0, 12);
    }
}
static uint16_t g_engine_ds;       /* guest-context DS, captured at dispatch */
void USER_TRANSLATEMESSAGE(CPU *cpu) { ret16(cpu, 0, 4); }
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
void USER_DISPATCHMESSAGE(CPU *cpu) {
    if (cpu->ds) g_engine_ds = cpu->ds;   /* guest-context DS capture */
    { /* [VERIFY] throwaway: inspect the kernel task object (ds:[0xFA6]). */
      static int ti;
      if (ti++ < 3) {
          /* seg002's sites run with DS=SEG_3; 0xFA6 lives there */
          uint16_t o = mem_read16(cpu, SEG_3, 0xFA6);
          uint16_t sg = mem_read16(cpu, SEG_3, 0xFA8);
          if (sg) {
              fprintf(stderr, "[taskobj] %04X:%04X head:", sg, o);
              for (int w = 0; w < 16; w += 4)
                  fprintf(stderr, " +%X=%04X:%04X", w,
                          mem_read16(cpu, sg, (uint16_t)(o + w)),
                          mem_read16(cpu, sg, (uint16_t)(o + w + 2)));
              fprintf(stderr, "\n");
              /* follow the VMT ptr at +0: check ITS +0x3E0/+0x594 */
              uint16_t vo = mem_read16(cpu, sg, o);
              uint16_t vs = mem_read16(cpu, sg, (uint16_t)(o + 2));
              if (vs)
                  fprintf(stderr, "[taskobj] vmt %04X:%04X +3E0=%04X:%04X +594=%04X:%04X\n",
                          vs, vo,
                          mem_read16(cpu, vs, (uint16_t)(vo + 0x3E0)),
                          mem_read16(cpu, vs, (uint16_t)(vo + 0x3E2)),
                          mem_read16(cpu, vs, (uint16_t)(vo + 0x594)),
                          mem_read16(cpu, vs, (uint16_t)(vo + 0x596)));
          }
          else {
              fprintf(stderr, "[taskobj] ds:[0xFA6]=0 (no task object)\n");
          }
          { /* bucket state per-DGROUP: HH16 = 103/0x67, MAIN16 = 60 */
            fprintf(stderr, "[bq] d=%u HH16(103): b3=%04X/%04X b0=%04X/%04X | "
                    "MAIN16(60): b3=%04X/%04X\n", ti,
                        mem_read16(cpu, 103, 0x759E),
                        mem_read16(cpu, 103, 0x75A0),
                        mem_read16(cpu, 103, 0x7592),
                        mem_read16(cpu, 103, 0x7594),
                        mem_read16(cpu, 60, 0x759E),
                        mem_read16(cpu, 60, 0x75A0));
          }
          { /* the class object 400B:0A3A: dump the constructor slots */
            static int ci;
            if (ci++ < 2) {
                fprintf(stderr, "[class] 400B:0A3A ctor slots:\n");
                for (int off = 0x30; off <= 0x70; off += 8)
                    fprintf(stderr, "  +%02X: %04X:%04X %04X:%04X\n", off,
                            mem_read16(cpu, 0x400B, (uint16_t)(0x0A3A + off)),
                            mem_read16(cpu, 0x400B, (uint16_t)(0x0A3A + off + 2)),
                            mem_read16(cpu, 0x400B, (uint16_t)(0x0A3A + off + 4)),
                            mem_read16(cpu, 0x400B, (uint16_t)(0x0A3A + off + 6)));
            }
          }
      }
    }
    { static unsigned n; static unsigned t;
      uint16_t m_ = a16(cpu, 0), ms_ = a16(cpu, 2);
      if (ms_) {
          uint16_t m__ = mem_read16(cpu, ms_, (uint16_t)(m_ + 2));
          if (m__ == 0x0113 && t++ < 6)
              fprintf(stderr, "[disp] WM_TIMER dispatched wp=%04X\n",
                      mem_read16(cpu, ms_, (uint16_t)(m_ + 4)));
      }
      if ((n++ % 5000) == 0) {
          unsigned bound = 0;
          for (unsigned h = 1; h < 512; h++) {
              uint32_t w0; memcpy(&w0, &g_wextra[h][0], 4);
              if (w0) bound++;
          }
          fprintf(stderr, "[disp] n=%u bound=%u\n", n, bound);
      } }
    /* lpMsg@0/2: (hwnd@0, msg@2, wParam@4, lParam@6/8). Dispatch into the
     * guest WndProc with a Borland far-pascal frame: lParam, wParam, msg,
     * hwnd pushed in reverse so hwnd lands at [bp+6] (law: the stock's
     * win32_backend.c:2106; the WndProc = seg95:0C19, tag 0x005F0C19). */
    uint16_t moff = a16(cpu, 0), mseg = a16(cpu, 2);
    if (!g_wndproc_seg || !mseg) { cpu->ax = 0; ret(cpu, 4); return; }
    uint16_t hwnd = mem_read16(cpu, mseg, moff);
    uint16_t msg = mem_read16(cpu, mseg, (uint16_t)(moff + 2));
    uint16_t wp = mem_read16(cpu, mseg, (uint16_t)(moff + 4));
    uint16_t lp_lo = mem_read16(cpu, mseg, (uint16_t)(moff + 6));
    uint16_t lp_hi = mem_read16(cpu, mseg, (uint16_t)(moff + 8));
    /* The stock's wndproc frame (win32_backend.c:212-216): a[5] =
     * { hwnd, msg, wp, lp>>16, lp } pushed in order, so hwnd lands at
     * [bp+0xE] and msg at [bp+0xC] — seg095_0C1D reads si=[bp+0xE] as
     * hwnd and di=[bp+0xC] as msg, and 0C63 switches on di. The MIRROR
     * order (lp_hi first) made the wndproc read hwnd=lParam.hi and
     * msg=lParam.lo on EVERY message: WM_PAINT arrived as msg 0, the
     * qwave id never matched 1311's cmp, WM_SETFONT/0x403/0x413 were
     * garbage. The wndproc still cleans 10 bytes. */
    push16(cpu, hwnd);
    push16(cpu, msg);
    push16(cpu, wp);
    push16(cpu, lp_hi);
    push16(cpu, lp_lo);
    push16(cpu, cpu->cs);          /* the far ret the lifted callee pops */
    push16(cpu, 0x0000);
    { /* [VERIFY] throwaway: the MM_WOM_DONE handler's body trace */
      static int d3n;
      if (msg == 0x03BD && d3n < 2) {   /* MM_WOM_DONE: seg095_12E3 → seg089_0F9B */
        d3n++;
        fprintf(stderr, "[d3bd] dispatching MM_WOM_DONE hwnd=%u\n", hwnd);
        extern void dump_fn_ring(int n);
        static const uint16_t keys[] = { 0x2016, 0x2022, 0x2024, 0x2040,
                                         0x2044, 0x11F6, 0x40FF };
        for (unsigned k = 0; k < 7; k++)
            fprintf(stderr, "[d3bd] pre  ds:%04X = %04X\n", keys[k],
                    mem_read16(cpu, cpu->ds, keys[k]));
        dispatch_far(cpu, g_wndproc_seg, g_wndproc_off);
        for (unsigned k = 0; k < 7; k++)
            fprintf(stderr, "[d3bd] post ds:%04X = %04X\n", keys[k],
                    mem_read16(cpu, cpu->ds, keys[k]));
        dump_fn_ring(120);
        cpu->ax = 0;
        ret(cpu, 4);
        return;
      }
    }
    dispatch_far(cpu, g_wndproc_seg, g_wndproc_off);
    /* The wndproc's epilogue is `sp += 0xE; retf` (seg095.c:2407): it
     * cleans its OWN 10 arg bytes plus our fake ret pair (14 = 0xE).
     * After dispatch_far SP is back at the caller's ret — do NOT pop
     * anything more here. The old `cpu->sp += 10` ate the caller's
     * lpMsg arg + ret + 2 extra bytes on EVERY dispatched message,
     * draining the message loop's frame until its epilogue masked it
     * no longer. ret(cpu,4) pops DispatchMessage's own far ret + the
     * caller's 4-byte lpMsg arg — exactly right. */
    cpu->ax = 0;
    ret(cpu, 4);
}

/* ── Invalidations ── */
void USER_INVALIDATERECT(CPU *cpu) {
    /* InvalidateRect(hwnd, lpRect, bErase) — pascal left-to-right:
     * bErase@0, lpRect@2/4, hwnd@6 (frame 8). a16(4) read lpRect's
     * segment (always 0 from seg094_2796/seg080_10B6's push32 NULL) —
     * the pushed WM_PAINT went to hwnd=0, which the hwnd-filtered
     * PeekMessage then never matched. law: seg094_2796/seg080_10B6. */
    uint16_t hwnd = a16(cpu, 6);
    { /* [VERIFY] the invalidation audit: hwnd=0 paints are dropped by
       * the hwnd-filtered PeekMessage — count and show the args. */
      static unsigned inv_n;
      if ((inv_n++ % 20) == 0)
          fprintf(stderr, "[inv] n=%u hwnd=%04X rect=%04X:%04X erase=%04X stack=@6=%04X @4=%04X @2=%04X @0=%04X\n",
                  inv_n, hwnd, a16(cpu, 4), a16(cpu, 2), a16(cpu, 0),
                  a16(cpu, 6), a16(cpu, 4), a16(cpu, 2), a16(cpu, 0));
    }
    msg_push(hwnd, 0x000F, 0, 0);  /* WM_PAINT */
    ret16(cpu, 1, 8);
}

/* ── Timers: Win16 SetTimer posts WM_TIMER (0x0113) through the message
 * queue. The engine arms one (seg094:1809) and starves without it. ── */
#define MAXTIMER 8
static struct { uint16_t hwnd, id, period_ms, live; uint32_t last; } g_timers[MAXTIMER];
static int g_ntimer;
static uint32_t g_last_tick_ms;
static int g_synth_click_done;
static int g_kick_done;

extern uint32_t hal_timegettime_ms(void);

void mmac_pump_due(void);
void svtts_pump(void);     /* svtts_mac.c */
extern void trace_window_poll(void);
extern CPU *g_cpup;
extern uint32_t g_first_present_ms;
uint16_t hal_engine_ds(void) { return g_engine_ds; }
void hal_pump_timers(void) {
    mmac_pump_due();        /* qwave buffer-complete D950 posts */
    svtts_pump();           /* the speech engine's marker timer and job end (svtts_mac.c) */
    trace_window_poll();    /* the play-map trace window */
    uint32_t now = hal_timegettime_ms();
    /* [VERIFY] Experiment A: the synthetic click. The Mac original opens
     * straight into the editor — the engine may simply be waiting for
     * the user. Post one click sequence (move/down/up at 160,120) a few
     * seconds in, aimed at the frame window. */
    /* Fire only in the IDLE engine: after the qwave burst drained
     * (>=7 D950 pops) and a few seconds past it. A mid-boot click is
     * consumed by the boot-time flush peeks and changes nothing. */
    if (getenv("RECOMP_SYNTH_CLICK") && !g_synth_click_done
        && g_d950_pops >= 7 && now - g_last_d950_ms > 3000 && g_main_hwnd) {
        g_synth_click_done = 1;
        uint16_t cx = 120, cy = 105;   /* the setup screen's first setting box */
        const char *xs = getenv("RECOMP_CLICK_X"), *ys = getenv("RECOMP_CLICK_Y");
        if (xs) cx = (uint16_t)atoi(xs);
        if (ys) cy = (uint16_t)atoi(ys);
        uint16_t hw = g_main_hwnd;
        msg_push(hw, 0x0200 /* WM_MOUSEMOVE */, 0, ((uint32_t)cy << 16) | cx);
        msg_push(hw, 0x0201 /* WM_LBUTTONDOWN */, 1 /* MK_LBUTTON */, ((uint32_t)cy << 16) | cx);
        msg_push(hw, 0x0202 /* WM_LBUTTONUP */, 0, ((uint32_t)cy << 16) | cx);
        fprintf(stderr, "[click] synthetic click posted to hwnd=%u at %u,%u\n", hw, cx, cy);
    }
    { /* RECOMP_CLICK_SCRIPT="t:x,y;t:x,y;…": clicks at client coordinates
         * (the 640×460 window space), each `t` seconds after the play
         * opened (the "*.HHI" title stamp), in order. A purposeful driver
         * for the editor's real controls — e.g. "3:576,126;8:131,445" =
         * the Theater button, then the play triangle on the projector —
         * in place of the blind sweep below. */
      static const char *script; static int idx, primed; static uint32_t due;
      if (!script) script = getenv("RECOMP_CLICK_SCRIPT");
      if (script && *script && g_title_hhi_ms && g_main_hwnd) {
          unsigned t; int x, y;
          if (!primed) {
              primed = 1;
              if (sscanf(script, "%u:%d,%d", &t, &x, &y) == 3) due = g_title_hhi_ms + t * 1000u;
          } else if (due && (int32_t)(now - due) >= 0) {
              const char *p = script;
              for (int k = 0; k < idx && p; k++) { p = strchr(p, ';'); if (p) p++; }
              if (p && sscanf(p, "%u:%d,%d", &t, &x, &y) == 3) {
                  msg_push(g_main_hwnd, 0x0200, 0, ((uint32_t)y << 16) | (uint16_t)x);
                  msg_push(g_main_hwnd, 0x0201, 1, ((uint32_t)y << 16) | (uint16_t)x);
                  msg_push(g_main_hwnd, 0x0202, 0, ((uint32_t)y << 16) | (uint16_t)x);
                  fprintf(stderr, "[script] click %d at %d,%d (t+%us)\n", idx, x, y, t);
                  idx++;
                  const char *q = strchr(p, ';');
                  if (q && sscanf(q + 1, "%u:%d,%d", &t, &x, &y) == 3) due = g_title_hhi_ms + t * 1000u;
                  else due = 0;
              } else due = 0;
          }
      }
    }
    { /* RECOMP_CLICK_SWEEP: sweep a grid across the window (3 s per
         * cell) after the idle gate — the editor's buttons respond to
         * clicks somewhere. */
      static const uint16_t sx[16] = {612, 612, 612, 612, 120, 260, 400,
                                      540, 120, 260, 400, 540, 320, 320,
                                      320, 320};
      static const uint16_t sy[16] = {83, 123, 218, 258, 105, 105, 105,
                                      105, 230, 230, 230, 230, 320, 380,
                                      420, 440};
      static const char *swp; static int sweep_i;
      static uint32_t sweep_next;
      extern uint32_t g_first_present_ms;
      extern uint32_t g_title_hhi_ms;
      uint32_t arm_ms = g_title_hhi_ms ? g_title_hhi_ms
                        : g_first_present_ms + 6000;
      if (getenv("RECOMP_CLICK_SWEEP") && g_main_hwnd
          && arm_ms && now - arm_ms > 2000
          && (int32_t)(now - sweep_next) >= 0 && sweep_i < 16) {
          sweep_next = now + 8000;
          uint16_t cx = sx[sweep_i], cy = sy[sweep_i];
          msg_push(g_main_hwnd, 0x0200, 0, ((uint32_t)cy << 16) | cx);
          msg_push(g_main_hwnd, 0x0201, 1, ((uint32_t)cy << 16) | cx);
          msg_push(g_main_hwnd, 0x0202, 0, ((uint32_t)cy << 16) | cx);
          fprintf(stderr, "[sweep] click %d at %u,%u\n", sweep_i, cx, cy);
          sweep_i++;
      }
    }
    { /* RECOMP_PLAY_REQUEST=<name>: simulate the editor's Play command
         * through the app's own request mechanism - fill the play-name
         * buffer ds:[0x8B4E] and set the request flag ds:[0x3420]. The
         * shell loop's consumer (L_seg095_0ABA_000A75) then runs
         * OpenActivity(name) -> parse -> attach(doc,1) on its next
         * pass, entirely in guest code. */
      static const char *preq; static int preq_done;
      static uint32_t preq_next;
      extern uint32_t g_first_present_ms;
      if (!preq) preq = getenv("RECOMP_PLAY_REQUEST");
      if (preq && *preq && !preq_done && g_main_hwnd
          && g_first_present_ms && now - g_first_present_ms > 6000
          && (int32_t)(now - preq_next) >= 0 && g_cpup) {
          preq_next = now + 2000;
          CPU *c = g_cpup; uint16_t dsg = c->ds;
          if (dsg == 103) {   /* HH16's DGROUP */
              uint32_t base = c->sel_base[dsg];
              uint32_t off;
              for (off = 0; preq[off] && off < 60; off++)
                  c->mem[base + 0x8B4E + off] = (uint8_t)preq[off];
              c->mem[base + 0x8B4E + off] = 0;
              c->mem[base + 0x3420] = 1;
              preq_done = 1;
              fprintf(stderr, "[playreq] name=\"%s\" flag set at ds 0x8B4E/0x3420\n", preq);
          }
      }
    }
    /* [VERIFY] pump-schedule kick at the idle gate (the qwave event the
     * host doesn't model would arm this): seg072_0287 sets 0x1312 = the
     * pump runs seg077_00F6 (the task chain) on the next engine pass. */
    if (getenv("RECOMP_KICK_PUMP") && !g_kick_done
        && g_d950_pops >= 7 && now - g_last_d950_ms > 3000 && g_main_hwnd) {
        g_kick_done = 1;
        extern CPU *g_cpu_ptr;
        /* [VERIFY] throwaway: zero the descend-flag (bmCols) of the two
         * bitmap-backed cascade entries (4E:71C2, 4E:208A) — stock
         * 256-col images carry 0 and terminate the walk there. */
        mem_write32(g_cpu_ptr, 0x004E, 0x71D2, 0);   /* child farptr +0x10 */
        mem_write32(g_cpu_ptr, 0x004E, 0x20A0, 0);
        extern void push16(CPU *cpu, uint16_t v);
        extern uint16_t pop16(CPU *cpu);
        push16(g_cpu_ptr, 0);          /* dummy 4-word arg block for the
        push16(g_cpu_ptr, 0);           * scheduler's seg078_00F0 shape */
        push16(g_cpu_ptr, 0);
        push16(g_cpu_ptr, 0);
        dispatch_far(g_cpu_ptr, 0x0048, 0x0287);
        for (int z = 0; z < 4; z++) pop16(g_cpu_ptr);
        fprintf(stderr, "[kickgate] pump kick @%ums pops=%d\n", now, g_d950_pops);
    }
    { /* [VERIFY] throwaway: click each child window (hwnd 2-8) in
       * sequence — the Play button is a child control, not a frame
       * coordinate. Post WM_LBUTTONDOWN/UP to each child's hwnd. */
      static uint32_t next_child;
      static int child_i;
      if (getenv("RECOMP_CLICK_CHILDREN") && g_main_hwnd
          && g_d950_pops >= 2 && g_title_hhi_ms
          && now - g_title_hhi_ms > 2000
          && (int32_t)(now - next_child) >= 0 && child_i < 7) {
          next_child = now + 2000;
          uint16_t child_hwnd = (uint16_t)(2 + child_i);
          msg_push(child_hwnd, 0x0200, 0, 0);
          msg_push(child_hwnd, 0x0201, 1, 0);
          msg_push(child_hwnd, 0x0202, 0, 0);
          fprintf(stderr, "[childclick] hwnd=%u\n", child_hwnd);
          child_i++;
      }
    }
    { /* [VERIFY] throwaway: pump WM_TIMER(0x63) to hwnd 1 every 110 ms
       * after first present — the tick drives the pump method dispatch
       * through the tree walk (seg095_132A), which the Open handler
       * already proved works. */
      static uint32_t next_tick;
      if (getenv("RECOMP_TICK_PUMP") && g_main_hwnd
          && (int32_t)(now - next_tick) >= 0) {
          next_tick = now + 110;
          msg_push(g_main_hwnd, 0x0113 /* WM_TIMER */, 0x63, 0);
      }
    }
    { /* [VERIFY] the UNMAIN16 script continuation: dispatch the head
       * node's far ptr (0001:4000) — the play engine's entry. */
      static uint32_t next_uc;
      if (getenv("RECOMP_UNMAIN_GO") && g_cpup
          && mem_read16(g_cpup, 103, 0x7596)   /* bucket-1 has nodes */
          && (int32_t)(now - next_uc) >= 0 && now > 8000) {
          next_uc = now + 2000;
          fprintf(stderr, "[unmaingo] reading 0001:4000 (linear = "
                  "seg2's data at offset %d)\n", 0x4000);
          /* the far ptr points into UNMAIN16's data — read the task
           * descriptor (the function far ptr to call) */
          uint16_t save_ds = g_cpup->ds;
          g_cpup->ds = 1;
          /* seg1 is 4KB; offset 0x4000 is past it — in flat terms it
           * overlaps seg2. Read through the flat arena instead: */
          uint32_t flat = 16 + 0x4000;  /* seg1's base + the offset */
          fprintf(stderr, "[unmaingo] flat offset %u: data = ", flat);
          for (unsigned b = 0; b < 24; b += 4) {
              uint32_t v = 0;
              for (unsigned q = 0; q < 4; q++) {
                  /* read via the seg2 selector (which contains this addr) */
                  v |= ((uint32_t)mem_read16(g_cpup, 2,
                        (uint16_t)(0x4000 - 0x1000 + b + q)) ) << (q * 8);
              }
              fprintf(stderr, "%08X ", v);
          }
          fprintf(stderr, "\n");
          g_cpup->ds = save_ds;
      }
    }
    { /* [VERIFY] the script VM tick: dispatch to MAIN16's tick handler
       * (seg005_1DEB, the TCB's registered tick method) every 110 ms —
       * the script VM's own heartbeat, advancing the play. */
      static uint32_t next_vmtick;
      static int vmtick_done;
      if (getenv("RECOMP_VMTICK") && g_cpup && g_engine_ds
          && !vmtick_done
          && (int32_t)(now - next_vmtick) >= 0 && now > 8000) {
          vmtick_done = 1;   /* one-shot: a single script-VM heartbeat */
          next_vmtick = now + 110;
          fprintf(stderr, "[vmtick] ONE-SHOT dispatch seg5:1DEB\n");
          uint16_t save_ds = g_cpup->ds;
          g_cpup->ds = 60;              /* MAIN16's DGROUP */
          dispatch_far(g_cpup, 5, 0x1DEB);
          g_cpup->ds = save_ds;
      }
    }
    { /* [VERIFY] throwaway: inject File-Open (WM_COMMAND id 0x3266) at
       * ~12 s once — the stock UI route into the play loader. */
      extern uint32_t g_first_present_ms;
      static uint32_t next_menu;
      if (getenv("RECOMP_MENU_OPEN") && g_main_hwnd && !next_menu
          && g_first_present_ms && now - g_first_present_ms > 15000) {
          next_menu = 0x7FFFFFFF;   /* fire once, ~15 s after first present */
          msg_push(g_main_hwnd, 0x0111 /* WM_COMMAND */, 0x3266, 0);
          fprintf(stderr, "[menuopen] WM_COMMAND 0x3266 posted to %u\n",
                  g_main_hwnd);
      }
    }
    { /* RECOMP_CMD_POST=<hex>[,hex...]: post WM_COMMAND(id) to the frame
         * once, RECOMP_CMD_DELAY_MS (default 4000) after the play window
         * got its "*.HHI" title. Diagnostic for the engine's command
         * handlers (e.g. the script window's Play commands). */
      static const char *cpost; static int cpost_done;
      static uint32_t cpost_delay;
      if (!cpost) {
          cpost = getenv("RECOMP_CMD_POST");
          if (cpost && *cpost) {
              const char *dl = getenv("RECOMP_CMD_DELAY_MS");
              cpost_delay = dl ? (uint32_t)strtoul(dl, NULL, 0) : 4000;
          } else {
              cpost = "";
          }
      }
      if (*cpost && !cpost_done && g_main_hwnd && g_title_hhi_ms
          && (int32_t)(now - g_title_hhi_ms) > (int32_t)cpost_delay) {
          cpost_done = 1;
          for (const char *p = cpost; *p; ) {
              char *end;
              unsigned long id = strtoul(p, &end, 16);
              if (end == p) break;
              msg_push(g_main_hwnd, 0x0111 /* WM_COMMAND */, (uint16_t)id, 0);
              fprintf(stderr, "[cmdpost] WM_COMMAND %04lX posted to %u\n",
                      id, g_main_hwnd);
              p = (*end == ',') ? end + 1 : end;
          }
      }
    }
    { /* RECOMP_PLAY_CMD: diagnostic stand-ins for input this build never
         * produces (the Panel's buttons are never created as windows), fired
         * once RECOMP_CMD_DELAY_MS (default 5000) after the play title:
         *   1 = the Panel's Continue handler (commands 0x3C3..0x3C5 ->
         *       seg032_1336 -> seg047_2046(node));
         *   2 = the node's own start API seg047_2401(node, 0), node =
         *       MAIN16 ds:[0x4F50] (set playing, run the paragraph executor). */
      static int playcmd_done; static uint32_t playcmd_delay; static int playcmd_set;
      if (!playcmd_set) {
          playcmd_set = 1;
          const char *dl = getenv("RECOMP_CMD_DELAY_MS");
          playcmd_delay = dl ? (uint32_t)strtoul(dl, NULL, 0) : 5000;
      }
      int playcmd_mode = getenv("RECOMP_PLAY_CMD") ? atoi(getenv("RECOMP_PLAY_CMD")) : 0;
      if (playcmd_mode && !playcmd_done && g_cpup && g_title_hhi_ms
          && (int32_t)(now - g_title_hhi_ms) > (int32_t)playcmd_delay) {
          playcmd_done = 1;
          CPU *c = g_cpup;
          extern void push16(CPU *cpu, uint16_t v);
          uint16_t save_ds = c->ds, sp0 = c->sp;
          uint16_t nseg = 0, noff = 0;
          if (playcmd_mode == 2) {        /* MAIN16's current script node */
              noff = mem_read16(c, 60, 0x4F50);
              nseg = mem_read16(c, 60, 0x4F52);
              push16(c, 0);               /* flag 0 = execute now */
              push16(c, nseg);
              push16(c, noff);
              push16(c, 0);               /* the far return the callee pops */
              push16(c, 0);
              dispatch_far(c, 47, 0x2401); /* seg047_2401(node, 0): start + run */
              c->sp = (uint16_t)(c->sp + 6);
              fprintf(stderr, "[playcmd] seg047_2401(node=%04X:%04X, 0) -> ax=%04X sp %04X->%04X\n",
                      nseg, noff, c->ax, sp0, c->sp);
          } else {
              push16(c, 0);
              push16(c, 0);               /* the far return the handler pops */
              dispatch_far(c, 32, 0x1336); /* the Panel's Continue handler */
              fprintf(stderr, "[playcmd] dispatched seg032_1336 -> ax=%04X sp %04X->%04X\n",
                      c->ax, sp0, c->sp);
          }
          c->ds = save_ds;
      }
    }
    { /* [VERIFY] throwaway: bucket-state trajectory, every 10 s wall */
      static uint32_t next_bq;
      static unsigned bqn;
      if (g_cpup && (int32_t)(now - next_bq) >= 0) {
          next_bq = now + 10000;
          { unsigned bound = 0;
            for (unsigned h = 1; h < 512; h++) {
                uint32_t w0; memcpy(&w0, &g_wextra[h][0], 4);
                if (w0) bound++;
            }
            uint16_t e_o = mem_read16(g_cpup, 60, 0x4F0C);
            uint16_t e_s = mem_read16(g_cpup, 60, 0x4F0E);
            fprintf(stderr, "[wwscan] t=%us bound=%u engine=%04X:%04X", (unsigned)(now / 1000), bound, e_s, e_o);
            if (e_s)
                fprintf(stderr, " +3E0=%04X:%04X +2B0=%04X:%04X",
                        mem_read16(g_cpup, e_s, (uint16_t)(e_o + 0x3E2)),
                        mem_read16(g_cpup, e_s, (uint16_t)(e_o + 0x3E0)),
                        mem_read16(g_cpup, e_s, (uint16_t)(e_o + 0x2B2)),
                        mem_read16(g_cpup, e_s, (uint16_t)(e_o + 0x2B0)));
            fprintf(stderr, " param1BB6=%08X pump1312=%02X arm1314=%02X", mem_read32(g_cpup, 60, 0x1BB6), mem_read8(g_cpup, 103, 0x1312), mem_read8(g_cpup, 103, 0x1314));
            fprintf(stderr, "\n"); }
          uint16_t ds_hh = 103, ds_mn = 60;
          /* the movie-machine state per instance (seg089's code, the
           * ds = the object's own segment): the pump flag 0x2022, the
           * write/completion counters, the queue cursor */
          {
              static const uint16_t segs[] = {0x400C, 0x401E, 0x4019, 0x401C, 0x4021};
              for (unsigned si2 = 0; si2 < sizeof segs / sizeof segs[0]; si2++) {
                  if (!g_cpup->sel_base[segs[si2]]) continue;
                  fprintf(stderr, "[pm%04X] 2022=%04X 2024=%04X 201C=%04X "
                          "2038=%04X 203A=%04X 7582=%04X 8834=%04X\n",
                          segs[si2],
                          mem_read16(g_cpup, segs[si2], 0x2022),
                          mem_read16(g_cpup, segs[si2], 0x2024),
                          mem_read16(g_cpup, segs[si2], 0x201C),
                          mem_read16(g_cpup, segs[si2], 0x2038),
                          mem_read16(g_cpup, segs[si2], 0x203A),
                          mem_read16(g_cpup, segs[si2], 0x7582),
                          mem_read16(g_cpup, segs[si2], 0x8834));
              }
          }
          fprintf(stderr, "[bq] t=%us n=%u HH16(103): b1=%04X/%04X "
                  "b3=%04X/%04X | MAIN16(60): b3=%04X/%04X | "
                  "seg103:[0x3306]=%04X\n",
                  mem_read16(g_cpup, 103, 0x3306),
                  now / 1000, bqn++,
                  mem_read16(g_cpup, ds_hh, 0x7596),
                  mem_read16(g_cpup, ds_hh, 0x7598),
                  mem_read16(g_cpup, ds_hh, 0x759E),
                  mem_read16(g_cpup, ds_hh, 0x75A0),
                  mem_read16(g_cpup, ds_mn, 0x759E),
                  mem_read16(g_cpup, ds_mn, 0x75A0));
          if (bqn == 4) {
              /* decode the bucket-1 node: 401D:8D12 = the enqueued task
               * — read its fields (the far ptr + arg per 2D63's shape) */
              uint16_t no = 0x8D12, ns = 0x401D;
              fprintf(stderr, "[node] 401D:8D12 contents:\n");
              for (unsigned w = 0; w < 32; w += 4)
                  fprintf(stderr, "[node]   +%02X: %04X %04X %04X %04X\n", w,
                          mem_read16(g_cpup, ns, (uint16_t)(no + w)),
                          mem_read16(g_cpup, ns, (uint16_t)(no + w + 2)),
                          mem_read16(g_cpup, ns, (uint16_t)(no + w + 4)),
                          mem_read16(g_cpup, ns, (uint16_t)(no + w + 6)));
              /* far ptrs: check for seg 4/5/61-103 (code segments) */
              for (unsigned o = 0; o < 32; o += 2) {
                  uint16_t sg = mem_read16(g_cpup, ns, (uint16_t)(no + o + 2));
                  if (sg >= 1 && sg <= 103)
                      fprintf(stderr, "[node] far@+%02X: %04X:%04X\n",
                              o, sg, mem_read16(g_cpup, ns, (uint16_t)(no + o)));
              }
          }
          if (bqn == 4) {
              /* scan the runtime heap selectors 0x4000..0x4200 for far
               * ptrs into the construction (0x005E:1FA4) and the
               * enumeration (0x0004:4E49) */
              for (uint16_t hs = 0x4000; hs <= 0x4400; hs += 8) {
                  for (unsigned o = 0; o < 0x30000; o += 4) {
                      uint16_t off = mem_read16(g_cpup, hs, (uint16_t)(o));
                      uint16_t sg = mem_read16(g_cpup, hs, (uint16_t)(o + 2));
                      if (sg == 0x005E && off == 0x1FA4)
                          fprintf(stderr, "[1FA4ptr] heap %04X:%04X -> "
                                  "005E:1FA4 (the construction slot)\n", hs, o);
                      if (sg == 0x0004 && off == 0x4E49)
                          fprintf(stderr, "[4E49ptr] heap %04X:%04X -> "
                                  "0004:4E49 (the enumeration slot)\n", hs, o);
                  }
              }
              fprintf(stderr, "[scan] done\n");
          }
          if (bqn == 3) {
              /* byte-scan both DGROUPs for 49 4E 04 00 (far ptr
               * 0004:4E49 — the play-list enumeration dispatch) */
              for (unsigned seg_i = 0; seg_i < 2; seg_i++) {
                  uint16_t sg = seg_i ? 60 : 103;
                  int hits = 0;
                  for (unsigned o = 0; o < 0xFFFB; o += 1) {
                      if (mem_read8(g_cpup, sg, (uint16_t)o) == 0x49
                          && mem_read8(g_cpup, sg, (uint16_t)(o+1)) == 0x4E
                          && mem_read8(g_cpup, sg, (uint16_t)(o+2)) == 0x04
                          && mem_read8(g_cpup, sg, (uint16_t)(o+3)) == 0x00) {
                          if (hits < 8)
                              fprintf(stderr, "[4E49ptr] seg%u off %04X\n", sg, o);
                          hits++;
                      }
                  }
                  fprintf(stderr, "[4E49ptr] seg%u total=%d\n", sg, hits);
              }
          }
      }
    }
    /* [VERIFY] throwaway: free-running script tick. The engine's clock
     * is a one-shot WM_TIMER id 0x63 (seg094_0944: qwave pump + task
     * chain + next step, then KillTimer) that it re-arms per step —
     * nothing in our runs ever arms the first one. */
    if (getenv("RECOMP_TICK_CLOCK") && g_main_hwnd && g_cpup) {
        static uint32_t next_tick;
        if ((int32_t)(now - next_tick) >= 0) {
            next_tick = now + 100;
            /* the tick belongs to the helper window ds:[0x3306]
             * (seg094's own proc handles 0x113 and re-arms SetTimer) */
            uint16_t ds = g_engine_ds ? g_engine_ds : g_cpup->ds;
            uint16_t hw = mem_read16(g_cpup, ds, 0x3306);
            if (!hw) hw = g_main_hwnd;
            static int tp; if (tp++ < 4)
                fprintf(stderr, "[tickpost] hw=%04X ds=%04X\n", hw, ds);
            msg_push(hw, 0x0113 /* WM_TIMER */, 0x63, 0);
        }
    }
    if (now == g_last_tick_ms) return;   /* 1 ms resolution gate */
    g_last_tick_ms = now;
    for (int i = 0; i < g_ntimer; i++) {
        if (!g_timers[i].live) continue;
        if (now - g_timers[i].last < g_timers[i].period_ms) continue;
        g_timers[i].last = now;
        msg_push(g_timers[i].hwnd, 0x0113 /* WM_TIMER */, g_timers[i].id, 0);
    }
}
void USER_SETTIMER(CPU *cpu) {   /* (lpTimerFunc@0/2, elapse@4, id@6, hwnd@8) */
    g_engine_ds = cpu->ds;         /* guest-context DS = engine data seg */
    uint16_t pseg = a16(cpu, 2);
    uint16_t ms = a16(cpu, 4), id = a16(cpu, 6), hwnd = a16(cpu, 8);
    (void)pseg;
    int i = -1;
    for (int k = 0; k < g_ntimer; k++)
        if (g_timers[k].hwnd == hwnd && g_timers[k].id == id) { i = k; break; }
    if (i < 0 && g_ntimer < MAXTIMER) i = g_ntimer++;
    if (i >= 0) {
        g_timers[i].hwnd = hwnd; g_timers[i].id = id;
        g_timers[i].period_ms = ms ? ms : 55;   /* Win16 rounds to 18.2 Hz */
        g_timers[i].last = hal_timegettime_ms();
        g_timers[i].live = 1;
    }
    fprintf(stderr, "[shim] SetTimer(hwnd=%04X id=%u %ums)\n", hwnd, id, ms);
    ret16(cpu, 1, 10);
}
/* PostQuitMessage(nExitCode@0): no window gets it — the next GetMessage
 * returns 0. Win16 purge 2. */
/* RECOMP_KEEP_ALIVE=<ms>: the shell posts WM_QUIT when it considers the
 * play's handoff finished (~tick 506 of BIOCLASS), which truncates the
 * capture. Keep the message loop alive for that many milliseconds so the
 * play runs its full length; the quit then takes effect as usual. */
void USER_POSTQUITMESSAGE(CPU *cpu) {
    (void)a16(cpu, 0);
    static const char *ka;
    if (!ka) ka = getenv("RECOMP_KEEP_ALIVE");
    if (ka && *ka) {
        static uint32_t t0, last_log;
        uint32_t now = hal_timegettime_ms();
        if (!t0) t0 = now;
        if (now - t0 < (uint32_t)atoi(ka) && now - last_log > 2000) {
            last_log = now;
            fprintf(stderr, "[keepalive] WM_QUIT suppressed @%ums (of %sms)\n",
                    now - t0, ka);
            ret16(cpu, 0, 2);
            return;
        }
    }
    g_quit_posted = 1;
    ret16(cpu, 0, 2);
}

/* ── Misc (safe defaults) ── */
void USER_DEFWINDOWPROC(CPU *cpu) {
    /* DefWindowProc(WM_NCCREATE) must return TRUE — Windows fails the
     * creation otherwise. Most other messages legitimately return 0. */
    int16_t msg = (int16_t)a16(cpu, 4);
    cpu->ax = (msg == 0x0081) ? 1 : 0;
    ret(cpu, 10);
}
void USER_LOADCURSOR(CPU *cpu) { ret16(cpu, 1, 6); }
void USER_LOADICON(CPU *cpu) { ret16(cpu, 1, 6); }
/* USER_SETWINDOWTEXT stamps g_title_hhi_ms (file scope) on "*.HHI". */
void USER_SETWINDOWTEXT(CPU *cpu) {
    { /* [VERIFY] throwaway: log the title text (the document-open names
         * the window — the stall point names itself here) */
      static unsigned n;
      if (n < 8) {
          /* a16: 0=hWnd, 2=lpString off, 4=lpString seg */
          uint16_t o = a16(cpu, 0), sg = a16(cpu, 2);
          char buf[48]; unsigned k = 0;
          for (; k < 44; k++) {
              uint8_t ch = mem_read8(cpu, sg, (uint16_t)(o + k));
              if (ch == 0 || ch < 0x20 || ch > 0x7E) break;
              buf[k] = (char)ch;
          }
          buf[k] = 0;
          fprintf(stderr, "[settext] #%u hwnd=%u text=\"%s\"\n",
                  n, a16(cpu, 4), buf);
          { extern uint32_t hal_timegettime_ms(void);
            if (k > 4 && buf[k-4] == '.' && buf[k-3] == 'H'
                && buf[k-2] == 'H' && buf[k-1] == 'I')
                g_title_hhi_ms = hal_timegettime_ms(); }
      }
    }
    ret16(cpu, 1, 6);
}
void USER_DRAWMENUBAR(CPU *cpu) { ret16(cpu, 1, 2); }
void USER_ENABLEWINDOW(CPU *cpu) { ret16(cpu, 1, 4); }
void USER_BRINGWINDOWTOTOP(CPU *cpu) { ret16(cpu, 1, 2); }
void USER_DESTROYWINDOW(CPU *cpu) { ret16(cpu, 1, 2); }
void USER_GETDESKTOPWINDOW(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_GETACTIVEWINDOW(CPU *cpu) { ret16(cpu, g_main_hwnd, 0); }
void USER_GETFOCUS(CPU *cpu) { ret16(cpu, g_main_hwnd, 0); }
void USER_GETCURSORPOS(CPU *cpu) { ret(cpu, 4); }
void USER_GETKEYSTATE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_GETASYNCKEYSTATE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_GETKEYBOARDSTATE(CPU *cpu) { ret(cpu, 4); }
void USER_FILLRECT(CPU *cpu) {              /* (hDC@0, lprc@2/4, hBrush@6) */
    extern void gdi_fillrect(CPU *cpu);     /* gdi16_mac.c, beside the DC model */
    gdi_fillrect(cpu);
}
void USER_GETMENU(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_CREATEMENU(CPU *cpu) { ret16(cpu, 1, 0); }
void USER_DESTROYMENU(CPU *cpu) { ret16(cpu, 1, 2); }
void USER_APPENDMENU(CPU *cpu) { ret16(cpu, 1, 10); }
void USER_CHECKMENUITEM(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_ENABLEMENUITEM(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_GETMENUITEMCOUNT(CPU *cpu) { ret16(cpu, 0, 2); }
/* FindWindow(lpClassName@0/2, lpWindowName@4/6) — the engine caches
 * this into ds:0x1570 for the wave-callback sink (seg081_1245). Match
 * the shim's main window by title; NULL class + a name = the engine
 * asking for the frame window. */
void USER_FINDWINDOW(CPU *cpu) {
    uint16_t cn_off = a16(cpu, 0), cn_seg = a16(cpu, 2);
    uint16_t wn_off = a16(cpu, 4), wn_seg = a16(cpu, 6);
    (void)cn_off;
    if (wn_seg) {
        char want[48]; unsigned k = 0;
        for (; k < 44; k++) {
            uint8_t ch = mem_read8(cpu, wn_seg, (uint16_t)(wn_off + k));
            if (ch == 0) break;
            want[k] = (char)(ch >= 0x20 && ch < 0x7F ? ch : '?');
        }
        want[k] = 0;
        if (k) {
            /* the shim owns exactly one frame window; a non-empty name
             * request resolves to it (the engine looks up "Hollywood
             * High", the exact title it set through SetWindowText). */
            fprintf(stderr, "[findwindow] \"%s\" -> %u\n", want, g_main_hwnd);
            ret16(cpu, g_main_hwnd, 8);
            return;
        }
    }
    ret16(cpu, 0, 8);
}
void USER_CLIENTTOSCREEN(CPU *cpu) { ret16(cpu, 1, 6); }
void USER_CREATEDIALOG(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_ENDIALOG(CPU *cpu) { ret16(cpu, 1, 4); }
void USER_GETDLGITEM(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETDLGITEMTEXT(CPU *cpu) { ret16(cpu, 0, 10); }
void USER_DRAWFOCUSRECT(CPU *cpu) { ret16(cpu, 1, 6); }
void USER_GETCLIPBOARDDATA(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_EMPTYCLIPBOARD(CPU *cpu) { ret16(cpu, 1, 0); }
void USER_CLOSECLIPBOARD(CPU *cpu) { ret16(cpu, 1, 0); }
void USER_GETCLIPBOARDOWNER(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_ENUMTASKWINDOWS(CPU *cpu) { ret16(cpu, 0, 10); }

/* Shared with missing_stubs.c's USER_POSTMESSAGE — the guest posted-message
 * queue (the qwave scheduler's self-posted messages land here). */
void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam) {
    msg_push(hwnd, msg, wparam, lparam);
}

/* ── USER.UpdateWindow: queue a WM_PAINT so the pump dispatches it ──
 * The stock uses the real UpdateWindow (win32_backend.c:663-667); without
 * a WM_PAINT push the engine sits in GetMessage with nothing rendering. */
void USER_UPDATEWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 0);
    msg_push(hwnd, 0x000F /* WM_PAINT */, 0, 0);
    ret16(cpu, 0, 2);
}

void USER_VALIDATERECT(CPU *cpu) {
    /* RESTORED: the InvalidateRect push and this removal are a PAIR.
     * push-without-remove = the WM_PAINT handler re-invalidates → the
     * message loop re-dispatches → ObjectWindows event recursion → the
     * guest drains its 64K stack → "Runtime Error: Stack Overflow".
     * remove-without-push (the earlier state) = no WM_PAINT ever → the
     * guest never gets the screen DC → paint=0 forever. The engine's
     * cycle (Invalidate→draw→Validate) NEEDS the queue to hold the
     * paint between the cycle and the next loop iteration.
     * ValidateRect(hwnd, lpRect) — pascal left-to-right: lpRect@0/2,
     * hwnd@4 (frame 6). a16(0) read lpRect's offset as the hwnd. */
    uint16_t hwnd = a16(cpu, 4);
    msg_remove_paint(hwnd);
    ret16(cpu, 0, 6);
}

/* ── Window words: Get/SetWindowLong/Word for ObjectWindows ──
 * ObjectWindows stores its TWindow* in the window's extra bytes and
 * reads it back on every message. Without this, the wndproc runs with
 * a null object and EvPaint/EvLButtonDown do nothing.
 * law: pcrecomp win32_backend.c:2250-2300. */
void USER_GETWINDOWLONG(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2); int idx = (int16_t)a16(cpu, 0);
    uint32_t v = 0;
    int wi = (hwnd >= 1 && hwnd <= g_nwin) ? hwnd - 1 : -1;
    if (idx == -4) {                     /* GWL_WNDPROC */
        v = ((uint32_t)g_hwnd_proc_seg[hwnd] << 16) | g_hwnd_proc_off[hwnd];
    } else if (idx == -16 && wi >= 0) { /* GWL_STYLE */
        v = g_wins[wi].style;
    } else if (idx >= 0 && idx + 4 <= WEXTRA) {
        memcpy(&v, &g_wextra[hwnd][idx], 4);
    }
    if (getenv("RECOMP_LOG_WW")) fprintf(stderr, "[ww] GetWindowLong(hwnd=%u, idx=%d) -> %08X\n",
            hwnd, idx, v);
    cpu->ax = (uint16_t)v; cpu->dx = (uint16_t)(v >> 16);
    ret(cpu, 4);
}
void USER_SETWINDOWLONG(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 6); int idx = (int16_t)a16(cpu, 4);
    uint32_t nv = a32(cpu, 0), old = 0;
    { /* first-16: the OWL TWindow* store (seg098_0F1D path) was invisible */
      static int ln; if (ln++ < 16)
        fprintf(stderr, "[ww] SetWindowLong(hwnd=%u, idx=%d, val=%08X)\n",
                hwnd, idx, nv); }
    if (idx == -4) {
        old = ((uint32_t)g_hwnd_proc_seg[hwnd] << 16) | g_hwnd_proc_off[hwnd];
        g_hwnd_proc_seg[hwnd] = (uint16_t)(nv >> 16);
        g_hwnd_proc_off[hwnd] = (uint16_t)nv;
    } else if (idx >= 0 && idx + 4 <= WEXTRA) {
        memcpy(&old, &g_wextra[hwnd][idx], 4);
        memcpy(&g_wextra[hwnd][idx], &nv, 4);
    }
    cpu->ax = (uint16_t)old; cpu->dx = (uint16_t)(old >> 16);
    ret(cpu, 8);
}
void USER_GETWINDOWWORD(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2); int idx = (int16_t)a16(cpu, 0);
    uint16_t v = 0;
    int wi = (hwnd >= 1 && hwnd <= g_nwin) ? hwnd - 1 : -1;
    if (idx == -6) v = RECOMP_AUTO_DATA_SEG;       /* GWW_HINSTANCE */
    else if (idx == -12 && wi >= 0) v = g_wins[wi].ctrlid;  /* GWW_ID */
    else if (idx == -16 && wi >= 0) v = g_wins[wi].style;   /* GWL_STYLE */
    else if (idx >= 0 && idx + 2 <= WEXTRA) memcpy(&v, &g_wextra[hwnd][idx], 2);
    if (getenv("RECOMP_LOG_WW")) fprintf(stderr, "[ww] GetWindowWord(hwnd=%u, idx=%d) -> %04X\n", hwnd, idx, v);
    cpu->ax = v;
    ret(cpu, 4);
}
void USER_SETWINDOWWORD(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 4); int idx = (int16_t)a16(cpu, 2);
    uint16_t nv = a16(cpu, 0), old = 0;
    if (idx >= 0 && idx + 2 <= WEXTRA) {
        memcpy(&old, &g_wextra[hwnd][idx], 2);
        memcpy(&g_wextra[hwnd][idx], &nv, 2);
    }
    if (getenv("RECOMP_LOG_WW")) fprintf(stderr, "[ww] SetWindowWord(hwnd=%u, idx=%d, val=%04X)\n", hwnd, idx, nv);
    cpu->ax = old;
    ret(cpu, 6);
}
uint16_t hal_main_hwnd(void) { return g_main_hwnd; }

/* ── USER.SendMessage: synchronous wndproc dispatch ──
 * (hwnd@8/10, msg@6/8, wParam@4/6, lParam@0/4). The engine uses
 * SendMessage(hwnd, 0x30, …) = WM_SETFONT (seg094:0F2B). Without this
 * the message is dropped and the wndproc never sees it.
 * law: the same wndproc-bridge pattern as USER_DISPATCHMESSAGE above. */
void USER_SENDMESSAGE(CPU *cpu) {
    uint16_t lp_lo = a16(cpu, 0), lp_hi = a16(cpu, 2);
    uint16_t wp = a16(cpu, 4), msg = a16(cpu, 6);
    uint16_t hwnd = a16(cpu, 8);
    (void)lp_lo; (void)lp_hi;
    /* Synchronous wndproc dispatch, same frame shape as DispatchMessage:
     * push lParam, wParam, msg, hwnd (Borland far-pascal, hwnd lands at
     * [bp+6]) + a fake far-ret pair; the wndproc's epilogue (seg095.c
     * `sp += 0xE; retf`) cleans its 10 args + the fake ret, so after
     * dispatch_far SP is at the caller's ret. ret(cpu,10) then pops
     * SendMessage's own far ret + the caller's 10 arg bytes.
     * The engine sends WM_SETFONT (0x30) and control messages (0x401,
     * 0x413) through this path (seg094_0F2B, seg094_040A/0424); dropping
     * them left the child controls unstyled. The OLD broken version
     * pushed, dispatched, then `sp += 10` with NO ret at all — +10 per
     * call inside seg094's per-child loop = the T1/T2 Stack Overflow. */
    if (getenv("RECOMP_LOG_MSG"))
        fprintf(stderr, "[msg] SendMessage(hwnd=%u msg=%04X wp=%04X) -> dispatch\n",
                hwnd, msg, wp);
    if (!g_wndproc_seg || !hwnd) { cpu->ax = 0; ret(cpu, 10); return; }
    push16(cpu, hwnd);
    push16(cpu, msg);
    push16(cpu, wp);
    push16(cpu, lp_hi);
    push16(cpu, lp_lo);
    push16(cpu, cpu->cs);
    push16(cpu, 0x0000);
    dispatch_far(cpu, g_wndproc_seg, g_wndproc_off);
    ret(cpu, 10);
}

/* The last-dequeued MSG's time/pt (msg_write_full), for the no-arg
 * Win16 GetMessageTime/GetMessagePos. */
uint32_t hal_last_msg_time(void) { return g_last_msg_time; }
uint16_t hal_last_msg_pt_x(void) { return g_last_msg_pt_x; }
uint16_t hal_last_msg_pt_y(void) { return g_last_msg_pt_y; }

/* ── System metrics (Win16 indices) and the window frame ──
 * A 640×480 screen with the standard frame. The engine sizes its own frame
 * window as W = client + 2×border, H = client + caption + border (measured:
 * 640×940 while the caption metric stood at a placeholder 480, 642×479 with
 * the real values — both a 640×460 client, which is what the golden window
 * measures), so a top-level window's client rectangle is its window
 * rectangle less the same frame. */
#define SYS_CAPTION_H 18
#define SYS_FRAME     4
#define SYS_BORDER    1
#define SYS_SCROLL    16
#define SYS_MENU_H    18
uint16_t hal_system_metric(int idx) {
    switch (idx) {
    case 0: return 640;                  /* SM_CXSCREEN */
    case 1: return 480;                  /* SM_CYSCREEN */
    case 2: case 3: return SYS_SCROLL;   /* SM_CXVSCROLL, SM_CYHSCROLL */
    case 4: return SYS_CAPTION_H;        /* SM_CYCAPTION */
    case 5: case 6: return SYS_BORDER;   /* SM_CXBORDER, SM_CYBORDER */
    case 7: case 8: return SYS_FRAME;    /* SM_CXDLGFRAME, SM_CYDLGFRAME */
    case 9: case 10: return 0;           /* scrollbar thumb sizes */
    case 11: case 12: return 32;         /* SM_CXICON, SM_CYICON */
    case 13: case 14: return 32;         /* SM_CXCURSOR, SM_CYCURSOR */
    case 15: return SYS_MENU_H;          /* SM_CYMENU */
    case 16: return 640;                 /* SM_CXFULLSCREEN */
    case 17: return 480 - SYS_MENU_H;    /* SM_CYFULLSCREEN */
    case 18: return 0;                   /* SM_CYKANJIWINDOW */
    case 19: return 1;                   /* SM_MOUSEPRESENT */
    case 20: return 0;                   /* SM_DEBUG */
    case 32: case 33: return SYS_FRAME;  /* SM_CXFRAME, SM_CYFRAME (sizing frame) */
    default: return 0;
    }
}
void USER_GETSYSTEMMETRICS(CPU *cpu) { ret16(cpu, hal_system_metric((int16_t)a16(cpu, 0)), 2); }
/* the client size of a window: a top-level window's window size less the frame */
static void win_client_size(int i, int *w, int *h) {
    *w = g_wins[i].w; *h = g_wins[i].h;
    if (!g_wins[i].parent) { *w -= 2 * SYS_BORDER; *h -= SYS_CAPTION_H + SYS_BORDER; }
}
/* ── Window geometry ──
 * Screen coordinates start at the frame window's client corner (the app's
 * one top-level window); a child's place is its parent's client origin plus
 * its own (x, y). The rectangle returned is the client rectangle. */
static int win_index(uint16_t hwnd) {
    return (hwnd >= 1 && hwnd <= (uint16_t)g_nwin && g_wins[hwnd - 1].created) ? (int)hwnd - 1 : -1;
}
static int win_client_rect(uint16_t hwnd, int *l, int *t, int *r, int *b) {
    int i = win_index(hwnd);
    if (i < 0) return 0;
    int w, h;
    win_client_size(i, &w, &h);
    int x = g_wins[i].x, y = g_wins[i].y;
    if (hwnd == g_main_hwnd) { x = 0; y = 0; }   /* the frame window's client corner is the origin */
    if (g_wins[i].parent) {
        int pl = 0, pt = 0, pr, pb;
        win_client_rect(g_wins[i].parent, &pl, &pt, &pr, &pb);
        x += pl; y += pt;
    }
    *l = x; *t = y; *r = x + w; *b = y + h;
    return 1;
}
/* GetWindowRect(hwnd@4, lpRect@0/2): the whole window, in screen coordinates */
void USER_GETWINDOWRECT(CPU *cpu) {
    uint16_t roff = a16(cpu, 0), rseg = a16(cpu, 2), hwnd = a16(cpu, 4);
    int l = 0, t = 0, r = 640, b = 460;
    int ok = win_client_rect(hwnd, &l, &t, &r, &b);
    if (rseg) {
        wr16(cpu, rseg, roff, (uint16_t)l);
        wr16(cpu, rseg, (uint16_t)(roff + 2), (uint16_t)t);
        wr16(cpu, rseg, (uint16_t)(roff + 4), (uint16_t)r);
        wr16(cpu, rseg, (uint16_t)(roff + 6), (uint16_t)b);
    }
    ret16(cpu, ok, 6);
}
/* ScreenToClient(hWnd@4, POINT far@0/2): the point becomes client-relative */
void USER_SCREENTOCLIENT(CPU *cpu) {
    uint16_t poff = a16(cpu, 0), pseg = a16(cpu, 2), hwnd = a16(cpu, 4);
    int l, t, r, b;
    if (pseg && win_client_rect(hwnd, &l, &t, &r, &b)) {
        wr16(cpu, pseg, poff, (uint16_t)((int16_t)mem_read16(cpu, pseg, poff) - l));
        wr16(cpu, pseg, (uint16_t)(poff + 2), (uint16_t)((int16_t)mem_read16(cpu, pseg, (uint16_t)(poff + 2)) - t));
    }
    ret16(cpu, 1, 6);
}
/* MoveWindow(hWnd@10, x@8, y@6, w@4, h@2, repaint@0) */
void USER_MOVEWINDOW(CPU *cpu) {
    int i = win_index(a16(cpu, 10));
    if (i >= 0) {
        g_wins[i].x = (int16_t)a16(cpu, 8); g_wins[i].y = (int16_t)a16(cpu, 6);
        g_wins[i].w = (int16_t)a16(cpu, 4); g_wins[i].h = (int16_t)a16(cpu, 2);
    }
    ret16(cpu, 1, 12);
}
/* SetWindowPos(hWnd@12, hWndInsertAfter@10, x@8, y@6, cx@4, cy@2, flags@0):
 * SWP_NOSIZE 1, SWP_NOMOVE 2, SWP_HIDEWINDOW 0x40, SWP_SHOWWINDOW 0x80 */
void USER_SETWINDOWPOS(CPU *cpu) {
    uint16_t flags = a16(cpu, 0);
    int i = win_index(a16(cpu, 12));
    if (i >= 0) {
        if (!(flags & 0x0002)) { g_wins[i].x = (int16_t)a16(cpu, 8); g_wins[i].y = (int16_t)a16(cpu, 6); }
        if (!(flags & 0x0001)) { g_wins[i].w = (int16_t)a16(cpu, 4); g_wins[i].h = (int16_t)a16(cpu, 2); }
        if (flags & 0x0040) g_wins[i].visible = 0;
        if (flags & 0x0080) g_wins[i].visible = 1;
    }
    ret16(cpu, 1, 14);
}
