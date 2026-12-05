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
#include <time.h>

#include "cpu.h"
#include "runtime_api.h"
#include "input_mac.h"
#include "../app/app_shell.h"
#include "mem_layout.h"
extern uint8_t g_idx[640 * 460];          /* the frame itself (main_arm64.c) */
static uint32_t send_now(CPU *cpu, uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp);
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
static struct { int created; int visible; int enabled; char title[512]; uint16_t style, ctrlid, parent;
                uint16_t ws;             /* the window-styles word (WS_CHILD, WS_VISIBLE…; Win16 bits) */
                char cls[20];            /* the class it was created with */
                int x, y, w, h; } g_wins[MAXWIN];
static int g_nwin;
static int win_index(uint16_t hwnd);
static void win_client_size(int i, int *w, int *h);
static int win_client_rect(uint16_t hwnd, int *l, int *t, int *r, int *b);

/* Does window a stand above window b in the frame's stacking order? A
 * child stands over its parent; among siblings the later-made one stands
 * above (no flow of the engine restacks them). */
static int win_depth(int i) {
    int d = 0;
    while (g_wins[i].parent) {
        int p = win_index(g_wins[i].parent);
        if (p < 0) break;
        i = p; d++;
    }
    return d;
}
int hal_win_above(uint16_t a, uint16_t b) {
    int ia = win_index(a), ib = win_index(b);
    if (ia < 0 || ib < 0 || ia == ib) return 0;
    for (int p = g_wins[ib].parent, g = 0; p && g < MAXWIN; g++) {   /* b's line: is a an ancestor of b? */
        if (p == a) return 0;
        int ip = win_index(p); if (ip < 0) break;
        p = g_wins[ip].parent;
    }
    for (int p = g_wins[ia].parent, g = 0; p && g < MAXWIN; g++) {   /* a's line: is b an ancestor of a? */
        if (p == b) return 1;
        int ip = win_index(p); if (ip < 0) break;
        p = g_wins[ip].parent;
    }
    if (g_wins[ia].parent == g_wins[ib].parent) return ia > ib;   /* siblings: the later-made one stands above */
    int da = win_depth(ia), db = win_depth(ib);
    while (da > db) { ia = win_index(g_wins[ia].parent); da--; }
    while (db > da) { ib = win_index(g_wins[ib].parent); db--; }
    while (ia >= 0 && ib >= 0 && ia != ib) {          /* climb to the common parent */
        uint16_t pa = g_wins[ia].parent, pb = g_wins[ib].parent;
        if (pa != pb) return 0;
        ia = win_index(pa); ib = win_index(pb);
        if (ia < 0 || ib < 0) return 0;
        if (ia != ib && g_wins[ia].parent == g_wins[ib].parent) return ia > ib;
    }
    return 0;
}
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
/* When the frame got its own title ("Hollywood High") — the lobby's
 * arrival; the boot's decode stages are wall-bound, so guest-time guesses
 * land mid-boot at scaled clocks. */
uint32_t g_main_titled_ms;

/* ── Message queue ──
 * A simple ring buffer for the guest's PeekMessage/GetMessage. The host
 * pushes WM_PAINT when the window is invalidated, and the guest pumps. */
#define MSGQ 256
struct guest_msg { uint16_t hwnd, msg, wParam; uint32_t lParam; uint16_t px, py; };   /* px, py: the message's point, as MSG.pt and GetMessagePos give it */
static struct guest_msg g_msgq[MSGQ];
static int g_msg_head, g_msg_tail;

/* The update region, one bit per window: set when a WM_PAINT is queued
 * for it (shown, uncovered, its child hidden), cleared when it is
 * validated (BeginPaint, ValidateRect). UpdateWindow paints at once when
 * the bit is set, as Windows does — and does nothing when it is not. */
static uint8_t g_win_invalid[MAXWIN];

static void msg_push_at(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam, int x, int y) {
    /* [VERIFY] throwaway: coalesce duplicate queued D950 (qwave Next
     * Message) — the burst posts a fresh one per event; if the queue
     * depth nests the present cascade, one pending message converges. */
    if (msg == 0xD950)
        for (int i = g_msg_head; i < g_msg_tail; i++)
            if (g_msgq[i % MSGQ].msg == 0xD950) return;
    /* the ring is finite and the write has always clobbered whatever the
     * tail landed on: at a scaled clock the guest's timers arrive eight
     * times as dense and a queued command could be overwritten before the
     * guest ever saw it. Drop the oldest non-paint message instead (a
     * paint's update region only clears when its message runs). */
    if (g_msg_tail - g_msg_head >= MSGQ) {
        for (int i = g_msg_head; i < g_msg_tail; i++) {
            if (g_msgq[i % MSGQ].msg != 0x000F) {
                for (int j = i; j > g_msg_head; j--)
                    g_msgq[j % MSGQ] = g_msgq[(j - 1) % MSGQ];
                g_msg_head++;
                break;
            }
        }
    }
    g_msgq[g_msg_tail % MSGQ].hwnd = hwnd;
    g_msgq[g_msg_tail % MSGQ].msg = msg;
    g_msgq[g_msg_tail % MSGQ].wParam = wparam;
    g_msgq[g_msg_tail % MSGQ].lParam = lparam;
    g_msgq[g_msg_tail % MSGQ].px = (uint16_t)x;          /* a pointer message's point is its lParam's; the rest carry the pointer's place too */
    g_msgq[g_msg_tail % MSGQ].py = (uint16_t)y;
    g_msg_tail++;
    if (msg == 0x000F && hwnd < MAXWIN) g_win_invalid[hwnd] = 1;   /* the window has an update region */
}
static void msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam) {
    msg_push_at(hwnd, msg, wparam, lparam, (int16_t)(uint16_t)lparam, (int16_t)(uint16_t)(lparam >> 16));
}
/* A message with a point of its own (WM_SETCURSOR's lParam is its hit test
 * and mouse message; its point is where the pointer is). */
void hal_msg_post_at(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam, int x, int y) {
    msg_push_at(hwnd, msg, wparam, lparam, x, y);
}

/* The update region, one bit per window: set when a WM_PAINT is queued
 * for it (shown, uncovered, its child hidden), cleared when it is
 * validated (BeginPaint, ValidateRect). UpdateWindow paints at once when
 * the bit is set, as Windows does — and does nothing when it is not. */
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
            break;
        }
    }
    if (hwnd < MAXWIN) g_win_invalid[hwnd] = 0;
}
/* ValidateRect's other half for a window that has just painted: no
 * WM_PAINT for it stays queued. */
void hal_validate(uint16_t hwnd) { msg_remove_paint(hwnd); }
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
        { extern CPU *g_cpup;
          fprintf(stderr, "[pop] hwnd=%04X msg=%04X rem=%d min=%04X max=%04X sp=%04X\n",
                  m->hwnd, m->msg, remove, min, max, g_cpup ? g_cpup->sp : 0); }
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

/* ── REGISTERCLASS (class@0/2 = WNDCLASS far ptr) → atom ──
 * The registered classes, each with its window procedure: the frame's
 * ("HW\HWindow"), and the ones the engine registers as it goes — its
 * Voice dialog registers a second. A window is dispatched by its own
 * class's procedure. (One slot for "the" procedure handed the frame's
 * messages to the dialog's as soon as the dialog registered, and the
 * engine overflowed its stack.) g_wndproc_* stays the frame's: the first
 * class registered. */
uint16_t g_wndproc_seg, g_wndproc_off;   /* the frame's WndProc (seg95:0C19) */
#define MAXCLASS 16
#define CLASS_ATOM_BASE 0xC000          /* a window class's atom: 0xC000 and up, as in Windows */
static struct { char name[32]; uint16_t seg, off; uint16_t bg; uint16_t style; uint16_t hcursor; } g_classes[MAXCLASS];   /* bg: the class's background brush, or COLOR_x + 1; style: its style word (CS_DBLCLKS…); hcursor: the cursor Windows shows over its windows */
static int g_nclass;

/* the window procedure of a window's class; a class that is not
 * registered (the built-in controls') answers with the frame's */
static void wndproc_of(uint16_t hwnd, uint16_t *seg, uint16_t *off) {
    *seg = g_wndproc_seg;
    *off = g_wndproc_off;
    int i = win_index(hwnd);
    for (int k = 0; i >= 0 && k < g_nclass; k++)
        if (!strcmp(g_classes[k].name, g_wins[i].cls)) {
            *seg = g_classes[k].seg;
            *off = g_classes[k].off;
        }
}

void USER_REGISTERCLASS(CPU *cpu) {
    /* WNDCLASS: style@0(2) lpfnWndProc@2(4 far) ... lpszClassName@22(4). */
    uint16_t coff = a16(cpu, 0), cseg = a16(cpu, 2);
    uint16_t off = mem_read16(cpu, cseg, (uint16_t)(coff + 2));
    uint16_t seg = mem_read16(cpu, cseg, (uint16_t)(coff + 4));
    char cls[32] = "";
    { uint16_t n_off = mem_read16(cpu, cseg, (uint16_t)(coff + 22));
      uint16_t n_seg = mem_read16(cpu, cseg, (uint16_t)(coff + 24));
      if (n_seg)
          for (unsigned k = 0; k < sizeof cls - 1; k++) {
              uint8_t ch = mem_read8(cpu, n_seg, (uint16_t)(n_off + k));
              if (!ch) break;
              cls[k] = (char)ch;
          } }
    int k;
    for (k = 0; k < g_nclass && strcmp(g_classes[k].name, cls); k++) {}
    if (k == g_nclass && k < MAXCLASS) g_nclass++;
    if (k < MAXCLASS) {
        snprintf(g_classes[k].name, sizeof g_classes[k].name, "%s", cls);
        g_classes[k].seg = seg;
        g_classes[k].off = off;
    }
    if (!g_wndproc_seg) { g_wndproc_seg = seg; g_wndproc_off = off; }
    /* RegisterClass answers an atom, and CreateWindow takes one back in
     * place of the name (MAKEINTATOM: a far pointer with no segment). */
    if (k < MAXCLASS) g_classes[k].bg = mem_read16(cpu, cseg, (uint16_t)(coff + 16));
    if (k < MAXCLASS) g_classes[k].style = mem_read16(cpu, cseg, coff);
    if (k < MAXCLASS) g_classes[k].hcursor = mem_read16(cpu, cseg, (uint16_t)(coff + 14));   /* WNDCLASS.hCursor */
    uint16_t atom = k < MAXCLASS ? (uint16_t)(CLASS_ATOM_BASE + k) : 0;
    fprintf(stderr, "[regclass] \"%s\" wndproc=%04X:%04X atom=%04X (%d class%s) style=%04X bg=%04X\n",
            cls, seg, off, atom, g_nclass, g_nclass == 1 ? "" : "es",
            mem_read16(cpu, cseg, coff), mem_read16(cpu, cseg, (uint16_t)(coff + 16)));
    ret16(cpu, atom, 4);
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

/* GetParent(hwnd@0) → its parent window, 0 for a top-level one.
 * (It was a stub that passed the parent for the purge count and answered
 * 0: a byte of stack leaked per call for a child of the frame, two for
 * the frame, and the engine's dialog loop lost its stack to it.) */
void USER_GETPARENT(CPU *cpu) { ret16(cpu, hal_win_parent(a16(cpu, 0)), 2); }

/* ── The window table, for the native input (input_mac.c) ──
 * A window's record in the frame's client space, which is the game's
 * 640x460 pixels: the frame's client corner is the origin and its
 * children's coordinates are relative to it. */
int hal_win_get(uint16_t hwnd, struct hal_win *out) {
    if (hwnd < 1 || hwnd > (uint16_t)g_nwin || !g_wins[hwnd - 1].created) return 0;
    int i = hwnd - 1;
    out->hwnd = hwnd;
    out->parent = g_wins[i].parent;
    out->style = g_wins[i].style;
    out->ws = g_wins[i].ws;
    out->visible = g_wins[i].visible;
    out->enabled = g_wins[i].enabled;
    out->x = g_wins[i].x; out->y = g_wins[i].y;
    out->ctrlid = g_wins[i].ctrlid;
    out->w = g_wins[i].w; out->h = g_wins[i].h;
    memcpy(out->cls, g_wins[i].cls, sizeof out->cls);
    /* the class's style word: a registered class carries its own; of the
     * built-in controls the list box alone takes a double-click (it has an
     * LBN_DBLCLK to tell); the rest answer none, as they did before */
    out->cstyle = 0;
    for (int k = 0; k < g_nclass && k < MAXCLASS; k++)
        if (!strcmp(g_classes[k].name, g_wins[i].cls)) { out->cstyle = g_classes[k].style; break; }
    if (!strcasecmp(g_wins[i].cls, "listbox")) out->cstyle |= 0x0008;   /* CS_DBLCLKS */
    memcpy(out->title, g_wins[i].title, sizeof out->title);
    return 1;
}

/* A control keeps its window's text as the user changes it, so that
 * GetWindowText reads what the control shows. */
void hal_win_set_title(uint16_t hwnd, const char *text) {
    if (hwnd < 1 || hwnd > (uint16_t)g_nwin || !g_wins[hwnd - 1].created) return;
    snprintf(g_wins[hwnd - 1].title, sizeof g_wins[hwnd - 1].title, "%s", text);
}
void hal_win_shift(uint16_t hwnd, int dx, int dy) {
    int i = win_index(hwnd);
    if (i >= 0) { g_wins[i].x += dx; g_wins[i].y += dy; }
}
/* a window grown by dw, dh while a dropped popup shows (its panel is taller than the control) */
void hal_win_resize(uint16_t hwnd, int dw, int dh) {
    int i = win_index(hwnd);
    if (i >= 0 && g_wins[i].w + dw > 0 && g_wins[i].h + dh > 0) { g_wins[i].w += dw; g_wins[i].h += dh; }
}
int hal_win_count(void) { return g_nwin; }
uint16_t hal_win_hwnd(int index) { return (uint16_t)(index + 1); }
void hal_msg_post(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp) { msg_push(hwnd, msg, wp, lp); }
/* Call a window's wndproc now, the way SendMessage does: lParam, wParam,
 * msg, hwnd; the wndproc cleans its own 10 bytes of arguments. */
uint32_t hal_wnd_send(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp) {
    extern CPU *g_cpup;
    extern void push16(CPU *cpu, uint16_t v);
    CPU *cpu = g_cpup;
    if (!cpu || !g_wndproc_seg || !hwnd) return 0;
    uint32_t cr;
    if (hwh_control_proc(hwnd, msg, wp, lp, &cr)) return cr;   /* a control's own wndproc */
    uint16_t wseg, woff;
    wndproc_of(hwnd, &wseg, &woff);
    push16(cpu, hwnd);
    push16(cpu, msg);
    push16(cpu, wp);
    push16(cpu, (uint16_t)(lp >> 16));
    push16(cpu, (uint16_t)lp);
    push16(cpu, cpu->cs);
    push16(cpu, 0x0000);
    dispatch_far(cpu, wseg, woff);
    return cpu->ax | ((uint32_t)cpu->dx << 16);
}

/* ── CREATEWINDOW (15 words = 30 bytes) → hwnd, and CREATEWINDOWEX ──
 * create_window makes the window from the pushed frame, low to high:
 * lpParam, hInstance, hMenu, hwndParent, cy, cx, y, x, the style dword,
 * the title and the class as far pointers (+22/+24, +26/+28).
 * CreateWindowEx (USER.452, 34 bytes) is the same with a dwExStyle dword
 * on top (+30/+32), and purges four bytes more. (Read off the engine's
 * one call of it, its Voice dialog: parent 1, 192x264 at x 5, class
 * ds:0x330A, exStyle 1.) */
static int class_registered(const char *cls) {
    for (int k = 0; k < g_nclass; k++)
        if (!strcmp(g_classes[k].name, cls)) return 1;
    return 0;
}

/* The background brush a window's class was registered with, or 0 if none. */
static uint16_t class_background(uint16_t hwnd) {
    extern uint16_t hwh_gdi_stock_white_brush(void);
    int i = win_index(hwnd);
    if (i < 0) return 0;
    for (int k = 0; k < g_nclass; k++)
        if (!strcmp(g_classes[k].name, g_wins[i].cls)) {
            uint16_t bg = g_classes[k].bg;
            /* COLOR_x + 1 is a system color's brush; the engine's classes
             * name COLOR_WINDOW, which is white. [VERIFY] any other color. */
            return (bg && bg <= 0x15) ? hwh_gdi_stock_white_brush() : bg;
        }
    return 0;
}

/* ── The Mac build's dialog layout ──
 * The original's Mac build placed the dialogs the engine opens at the top
 * of the window five pixels further down and right than its Win16 build
 * does: in the owner's goldens every control of the Sound Effects, Titles,
 * Pronunciation and Idea Machine dialogs and the dialog's own bitmap stand
 * at +5,+5 of the Win16 rectangle (golden 04: the OK button's outline at
 * 385,177 for the control at 374,168 in the dialog at 6,4), and the
 * Character Profile, opened at the bottom, one column to the left (golden
 * 10: its frame line at 2, its Name field at 270,304 for the engine's
 * 271,302). The white panel under a dialog ends at the dialog's right
 * margin. A dialog's list box is two columns wider than its control (golden
 * 04: the list's outline at 61..329 for the control 50..317 wide at 268,
 * and one column more for the scroll box's edge, which pushes the outline
 * out beside it). A default push button's ring is three pixels out around
 * a button the engine makes 22 rows tall (golden 04: the ring at 382..449
 * by 174..199 around the OK at 385..446 by 177..196) and, around one 20
 * rows tall, three rows out above and below but two columns in at the
 * sides, the ring's outline the control's own columns (golden 06: the ring
 * at 515..580 by 193..216 around the OK at 517..578 by 196..213; golden 10
 * the same) — the control grows to hold the ring. The Character Profile's
 * edit field sits two rows lower and one column narrower than its control
 * (golden 10). */
static int is_dialog_class(const char *cls) { return strstr(cls, "blt db") != NULL; }
static uint16_t g_focus_edit_dialog;   /* the dialog whose first edit was just focused, and when */
static uint32_t g_focus_edit_at;
extern uint32_t hal_timegettime_ms(void);
static void mac_layout(int i) {
    typeof(g_wins[0]) *W = &g_wins[i], *P;
    if (W->parent && W->parent <= (uint16_t)g_nwin && is_dialog_class(g_wins[W->parent - 1].cls)) {
        int bottom = g_wins[W->parent - 1].y > 100;
        if (!strcmp(W->cls, "LISTBOX")) W->w += 2;
        else if (!strcmp(W->cls, "BUTTON") && (W->style & 0x000F) == 0x0001) {
            if (W->h >= 22) { W->x -= 3; W->w += 6; }    /* the ring three out every way */
            W->y -= 3; W->h += 6;                          /* (a shorter button's ring keeps the control's columns) */
        }
        else if (!strcmp(W->cls, "EDIT") && bottom) { W->y += 2; W->w -= 1; }
        return;
    }
    if (!strcmp(W->cls, "scrollbar") && W->parent == g_main_hwnd) { W->w += 1; return; }   /* the Script page's bar: one column wider than the Win16 control (golden 03: 618..634) */
    if (!is_dialog_class(W->cls)) return;
    int bottom = W->y != 4;                               /* the dialog opened at the window's bottom */
    P = i > 0 ? &g_wins[i - 1] : NULL;                    /* the white panel the engine made just before, under the dialog */
    int panel = P && P->created && !strcmp(P->cls, "STATIC") && P->parent == W->parent &&
                P->x == W->x && P->y == W->y && P->w == W->w && P->h == W->h;
    if (bottom) W->x -= 1; else { W->x += 5; W->y += 5; }
    if (panel) { P->x = W->x; P->y = W->y; P->w -= 10; }  /* the panel follows, and ends at the dialog's right margin */
    /* the dialog's own white, which the engine paints at the rectangle it made
     * before the Mac layout moved it, would stand as a white band left of and
     * above the frame: the panel's white is clipped to the dialog's frame */
    if (panel) { P->y += 2; P->h -= 2; }
}

static void create_window(CPU *cpu, int cls_off, int purge) {
    uint16_t sp0 = cpu->sp;              /* entry sp (see the CS block) */
    char cls[64] = "", title[512] = "";
    uint16_t cseg = a16(cpu, cls_off + 2), coff = a16(cpu, cls_off);
    uint16_t style = a16(cpu, 18);
    uint16_t ws = a16(cpu, 20);          /* the window-styles word above the class styles */
    uint16_t hmenu = a16(cpu, 6);
    uint16_t lppseg = a16(cpu, 2), lppoff = a16(cpu, 0);
    if (!cseg && coff >= CLASS_ATOM_BASE && coff < CLASS_ATOM_BASE + MAXCLASS && g_classes[coff - CLASS_ATOM_BASE].name[0])
        snprintf(cls, sizeof cls, "%s", g_classes[coff - CLASS_ATOM_BASE].name);   /* the class's atom */
    else if (cseg)
        read_asciiz(cpu, cseg, coff, cls, sizeof cls);
    if (cls_off == 26) {                 /* the CreateWindow frame carries a title too */
        uint16_t tseg = a16(cpu, 24), toff = a16(cpu, 22);
        if (tseg) read_asciiz(cpu, tseg, toff, title, sizeof title);
    }

    if (g_nwin < MAXWIN) {
        g_wins[g_nwin].created = 1;
        g_wins[g_nwin].style = style;
        g_wins[g_nwin].ws = ws;
        snprintf(g_wins[g_nwin].cls, sizeof g_wins[g_nwin].cls, "%s", cls);
        g_wins[g_nwin].enabled = 1;
        g_wins[g_nwin].ctrlid = hmenu;
        g_wins[g_nwin].visible = 0;
        g_wins[g_nwin].parent = a16(cpu, 8);   /* hwndParent (CREATESTRUCT
             * word order: lpCreateParams, hInstance, hMenu, hwndParent) */
        g_wins[g_nwin].x = (int16_t)a16(cpu, 16);   /* x, y: 0 when CW_USEDEFAULT */
        g_wins[g_nwin].y = (int16_t)a16(cpu, 14);
        g_wins[g_nwin].w = (int16_t)a16(cpu, 12);   /* cx, cy */
        g_wins[g_nwin].h = (int16_t)a16(cpu, 10);
        if (g_wins[g_nwin].x == -32768) { g_wins[g_nwin].x = 0; g_wins[g_nwin].y = 0; }
        mac_layout(g_nwin);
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
         * for the outer frame is ret16(cpu, hwnd, purge) below.
         * Default OFF: the WM_CREATE handler chain recurses in pure
         * guest code (seg086_0152→016B→0172→00D2 ↔ seg080_0F74 — see
         * boot_csfix.log's abort ring) and overflows the 64K guest
         * stack. RECOMP_SEND_CREATE=1 enables it for the hunt.
         * They go to the new window's own class procedure, and only to a
         * window of a class the engine registered: the built-in controls
         * (hwnd 2-4, lpParam = 0) keep theirs. */
        if (getenv("RECOMP_SEND_CREATE") && g_wndproc_seg && (lppseg || lppoff || class_registered(cls))) {
            uint16_t wseg, woff;
            wndproc_of(hwnd, &wseg, &woff);
            fprintf(stderr, "[user16] create-dispatch wndproc=%04X:%04X\n", wseg, woff);
            static const struct { uint16_t msg; const char *tag; } msgs[2] = {
                { 0x0081, "WM_NCCREATE" }, { 0x0001, "WM_CREATE" } };
            uint16_t lpoff = (uint16_t)(cpu->sp + 4); /* the arg block:
                * sp points at the far-ret pair (retIP@sp, retCS@sp+2);
                * the 15 pushed words start at sp+4, lpParam first —
                * the CREATESTRUCT-shaped block OWL's WM_NCCREATE reads */
            /* CREATESTRUCT = the caller's arg block read low→high
             * (lpCreateParams, hInstance, hMenu, hwndParent, cy, cx, y,
             * x, style, lpszName, lpszClass) plus dwExStyle appended.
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
            mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 30), purge > 30 ? a16(cpu, 30) : 0); /* dwExStyle */
            mem_write16(cpu, cpu->ss, (uint16_t)(cs_sp + 32), purge > 30 ? a16(cpu, 32) : 0);
            for (int mi = 0; mi < 2; mi++) {
                push16(cpu, hwnd);                       /* stock frame order */
                push16(cpu, msgs[mi].msg);
                push16(cpu, 0x0000);                     /* wParam */
                push16(cpu, cpu->ss);                    /* lParam: CS block */
                push16(cpu, cs_sp);
                push16(cpu, cpu->cs);
                push16(cpu, 0x0000);
                dispatch_far(cpu, wseg, woff);
                cpu->ax = 0;                             /* DefWindowProc… don't care */
            }
        }
        cpu->sp = sp0;                       /* undo the CS allocation —
             * the dispatch loop is sp-balanced (the wndproc self-cleans),
             * but leaving sp at cs_sp made ret16 return at entry+2 and
             * the lifted caller then popped a corrupted frame. */
        ret16(cpu, hwnd, purge);
        return;
    }
    ret16(cpu, 0, purge);
}

void USER_CREATEWINDOW(CPU *cpu) { create_window(cpu, 26, 30); }
void USER_CREATEWINDOWEX(CPU *cpu) { create_window(cpu, 26, 34); }

/* ── SHOWWINDOW(hwnd@2, cmd@0) ── */
void dc_trace(const char *what, uint16_t h, int aux);

/* R-09: a play is open — from the frame's "*.HHI" title (USER_SETWINDOWTEXT)
 * until its own view comes back (USER_SHOWWINDOW below). The view is the
 * editor's controls that appear with the play, right after its title: the
 * Theater hides all of them together, and the way back out of the theater
 * shows them again. */
static int g_play_open, g_play_children_hidden;
#define HWH_VIEW_MAX 24
static uint16_t g_view[HWH_VIEW_MAX];
static unsigned char g_view_hidden[HWH_VIEW_MAX];
static int g_view_n;
static uint32_t g_view_until;              /* the view is recorded until this guest-ms */
static unsigned g_theater_opens;           /* how many times a theater opened: the drive's "the theater is open" */
unsigned hwh_theater_opens(void) { return g_theater_opens; }

void USER_SHOWWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2);
    uint16_t cmd = a16(cpu, 0);
    if (getenv("RECOMP_LOG_WW")) fprintf(stderr, "[ww] ShowWindow(hwnd=%u, cmd=%d) nwin=%u\n", hwnd, cmd, g_nwin);
    if (hwnd >= 1 && hwnd <= (uint16_t)g_nwin) {
        int was = g_wins[hwnd - 1].visible;
        g_wins[hwnd - 1].visible = (cmd != 0);
        { static int log = -1;                     /* RECOMP_LOG_MSG: a window shown or hidden */
          if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
          if (log && was != g_wins[hwnd - 1].visible)
              fprintf(stderr, "[win] hwnd %u %s (ShowWindow cmd %u)\n", hwnd, cmd ? "shown" : "hidden", cmd); }
        /* A hidden window that holds the keyboard focus hands it to its
         * parent (the window manager's rule for SW_HIDE: Wine's
         * show_window, "Revert focus to parent"). The editor leans on it:
         * it hides its pickers after a choice and never calls SetFocus. */
        if (was && !cmd && hal_focus_get() == hwnd)
            hal_focus_set(g_wins[hwnd - 1].parent ? g_wins[hwnd - 1].parent : g_main_hwnd);
        /* The frame, or a window of one of the engine's own classes (its
         * Voice dialog), is now visible: its client is unpainted, so it
         * gets a WM_PAINT — as a shown window does under Windows. */
        if (cmd != 0 && (hwnd == g_main_hwnd || class_registered(g_wins[hwnd - 1].cls))) {
            msg_push(hwnd, 0x000F, 0, 0);
        }
        /* A window shown takes its place over the panels beneath it (its
         * parent's, with its own among them) at once. */
        if (cmd != 0) hwh_controls_underlay(g_wins[hwnd - 1].parent, g_idx, 640, 460);
        /* R-09: the play is over when its own view comes back. The Theater's
         * opening is the whole view going away, inside the Theater button's
         * own dispatch; the way back out of the theater shows the view again;
         * the frame's title stays the play's. A show that simply runs out
         * stays in the theater on its last scene — the unattended drive reads
         * that ending off the projector's button. The watch once took any
         * child's hide for the theater: a save prompt's close (a dialog of
         * the frame's, one window) armed it, and the next control the reload
         * showed read as the end. */
        if (g_play_open && was != g_wins[hwnd - 1].visible && g_wins[hwnd - 1].parent == g_main_hwnd
            && !is_dialog_class(g_wins[hwnd - 1].cls)) {
            extern uint32_t hal_timegettime_ms(void);
            extern void hwh_play_settings_end(void);
            uint32_t now_ms = hal_timegettime_ms();
            int k = 0, gone = 1;
            while (k < g_view_n && g_view[k] != hwnd) k++;
            if (k == g_view_n) {
                if (cmd != 0 && (int32_t)(now_ms - g_view_until) < 0 && g_view_n < HWH_VIEW_MAX) {
                    g_view[g_view_n++] = hwnd;                /* a control that came with the play */
                    g_view_hidden[g_view_n - 1] = 0;
                    { static int log = -1;
                      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
                      if (log) fprintf(stderr, "[view] hwnd %u came with the play, %d ms after its title\n", hwnd, (int)(now_ms - g_title_hhi_ms)); }
                }
            } else if (cmd == 0) {
                g_view_hidden[k] = 1;
                for (k = 0; k < g_view_n; k++) gone &= g_view_hidden[k];
                if (gone && !g_play_children_hidden) {       /* the theater is open */
                    g_play_children_hidden = 1;
                    g_theater_opens++;
                }
            } else {
                g_view_hidden[k] = 0;
                if (g_play_children_hidden && now_ms - g_title_hhi_ms >= 1500) {
                    g_play_children_hidden = g_play_open = 0;
                    hwh_play_settings_end();
                    { extern void hwh_offline_render_play_end(void); hwh_offline_render_play_end(); }
                }
            }
        }
        /* A dialog the engine opens takes the keyboard focus into its first
         * edit field, as the original's Mac build did (golden 10: the Name
         * field of the Character Profile holds the focus, its text selected).
         * The Win16 build hands it to the default button a moment later
         * (SetFocus(hwnd=7), measured right after the Character Profile
         * shows); that one call is turned back to the edit. */
        if (cmd != 0 && is_dialog_class(g_wins[hwnd - 1].cls)) {
            for (int j = 0; j < g_nwin; j++)
                if (g_wins[j].parent == hwnd && g_wins[j].visible && !strcmp(g_wins[j].cls, "EDIT")) {
                    g_focus_edit_dialog = hwnd;
                    g_focus_edit_at = hal_timegettime_ms();
                    hal_focus_set((uint16_t)(j + 1));
                    break;
                }
        }
        /* A hidden child leaves a hole in its parent's picture: the parent
         * repaints there (InvalidateRect on hide, as under Windows). */
        if (was && !cmd && g_wins[hwnd - 1].parent)
            msg_push(g_wins[hwnd - 1].parent, 0x000F, 0, 0);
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

/* ── GETDC(hwnd@0) → hdc, and BeginPaint ──
 * The frame's is the display DC (handle 5). Another window's — the
 * engine's Voice dialog — is a DC of its own that draws into the frame
 * with the window's client corner for its origin, so the window's
 * procedure paints where it means to. */
extern uint16_t hwh_gdi_window_dc(uint16_t hwnd, int x, int y, int w, int h);
static uint16_t window_dc(uint16_t hwnd, int *w, int *h) {
    int l, t, r, b;
    if (hwnd == 0 || hwnd == g_main_hwnd || !win_client_rect(hwnd, &l, &t, &r, &b)) {
        if (w) { *w = 640; *h = 460; }
        return 5;
    }
    if (w) { *w = r - l; *h = b - t; }
    return hwh_gdi_window_dc(hwnd, l, t, r - l, b - t);
}
void USER_GETDC(CPU *cpu) { ret16(cpu, window_dc(a16(cpu, 0), NULL, NULL), 2); }
void USER_RELEASEDC(CPU *cpu) { if (getenv("RECOMP_LOG_DC")) dc_trace("ReleaseDC", a16(cpu, 0), a16(cpu, 2)); ret16(cpu, 1, 4); }

/* BEGINPAINT(hwnd@4, lpPaint@0/2) → hdc. Fills a Win16 PAINTSTRUCT:
 * hdc(2), fErase(2), rcPaint(8: 4×2), fRestore(2), fIncUpdate(2),
 * rgbReserved[16] = 32 bytes total; rcPaint is the window's client. */
void USER_BEGINPAINT(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 4);
    uint16_t pseg = a16(cpu, 2), poff = a16(cpu, 0);
    { /* [VERIFY] measurement: which windows paint (the child paint
       * handlers are the candidate path for the main-screen content) */
      static int bn; if (bn++ < 16)
        fprintf(stderr, "[paintbegin] hwnd=%u\n", hwnd); }
    int w, h;
    uint16_t hdc = window_dc(hwnd, &w, &h);
    if (pseg) {
        wr16(cpu, pseg, poff, hdc);
        wr16(cpu, pseg, (uint16_t)(poff + 2), 1);  /* fErase = TRUE */
        wr16(cpu, pseg, (uint16_t)(poff + 4), 0);  /* rcPaint.left */
        wr16(cpu, pseg, (uint16_t)(poff + 6), 0);  /* rcPaint.top */
        wr16(cpu, pseg, (uint16_t)(poff + 8), (uint16_t)w);  /* rcPaint.right */
        wr16(cpu, pseg, (uint16_t)(poff + 10), (uint16_t)h); /* rcPaint.bottom */
        for (int i = 12; i < 32; i += 2) wr16(cpu, pseg, (uint16_t)(poff + i), 0);
    }
    msg_remove_paint(hwnd);  /* BeginPaint validates the update region */
    /* BeginPaint has the window erase its background first — WM_ERASEBKGND
     * with the DC in wParam — and fErase says whether it did. Both of the
     * engine's classes carry a background brush, and without the erase
     * whatever stood before a repaint stays under it (the Voice dialog's
     * label outlived the dialog). */
    if (send_now(cpu, hwnd, 0x0014, hdc, 0) == 0 && pseg)
        wr16(cpu, pseg, (uint16_t)(poff + 2), 1);     /* not erased: the paint must */
    ret16(cpu, hdc, 6);
}
void USER_ENDPAINT(CPU *cpu) {
    /* A window's paint never covers its children or the siblings above
         * it: the panels among them go back over what it drew. */
    hwh_controls_underlay(a16(cpu, 4), g_idx, 640, 460);
    ret16(cpu, 0, 6);
}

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
    g_last_msg_pt_x = m->px;
    g_last_msg_pt_y = m->py;
    wr16(cpu, mseg, moff, m->hwnd);
    wr16(cpu, mseg, (uint16_t)(moff + 2), m->msg);
    wr16(cpu, mseg, (uint16_t)(moff + 4), m->wParam);
    wr16(cpu, mseg, (uint16_t)(moff + 6), (uint16_t)m->lParam);
    wr16(cpu, mseg, (uint16_t)(moff + 8), (uint16_t)(m->lParam >> 16));
    wr16(cpu, mseg, (uint16_t)(moff + 10), (uint16_t)now);
    wr16(cpu, mseg, (uint16_t)(moff + 12), (uint16_t)(now >> 16));
    wr16(cpu, mseg, (uint16_t)(moff + 14), m->px);  /* pt.x */
    wr16(cpu, mseg, (uint16_t)(moff + 16), m->py);  /* pt.y */
}

static int g_quit_posted;       /* PostQuitMessage was called: WM_QUIT is pending */
void hwh_spstep(const char *what);
/* ── Timers: Win16 SetTimer arms one; WM_TIMER (0x0113) is never queued.
 * It is made when a message pump finds nothing else — no posted message,
 * no paint pending — and a live timer is due (timer_due). The engine
 * arms one (seg094:1809) and starves without it. ── */
#define MAXTIMER 8
static struct { uint16_t hwnd, id, period_ms, live; uint32_t last; } g_timers[MAXTIMER];
static int g_ntimer;

/* The next due WM_TIMER that passes a pump's filter, or 0. The lowest
 * priority of all messages: asked for only once the queue holds nothing
 * the pump would take. A timer that was killed has no message left
 * behind — the engine's Voice dialog hides its window before it tears
 * the clock down, and a tick queued in advance reached a half-dead
 * window and overflowed the stack. */
static int timer_due(struct guest_msg *out, uint16_t fhwnd, uint16_t fmin, uint16_t fmax, int take) {
    int in_range = (fmin == 0 && fmax == 0) || (0x0113 >= fmin && 0x0113 <= fmax);
    if (!in_range) return 0;
    uint32_t now = hal_timegettime_ms();
    int best = -1;
    uint32_t oldest = 0;
    for (int i = 0; i < g_ntimer; i++) {
        if (!g_timers[i].live || now - g_timers[i].last < g_timers[i].period_ms) continue;
        if (fhwnd != 0 && g_timers[i].hwnd != fhwnd) continue;
        if (best < 0 || now - g_timers[i].last > oldest) { best = i; oldest = now - g_timers[i].last; }
    }
    if (best < 0) return 0;
    if (take) g_timers[best].last = now;   /* a PM_NOREMOVE peek leaves it due */
    out->hwnd = g_timers[best].hwnd;
    out->msg = 0x0113;
    out->wParam = g_timers[best].id;
    out->lParam = 0;
    return 1;
}
void USER_GETMESSAGE(CPU *cpu) {
    hwh_spstep("getmsg");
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
        if (timer_due(&m, fhwnd, fmin, fmax, 1)) break;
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
    if (msg_pop_filtered(&m, fmin, fmax, remove, fhwnd) || timer_due(&m, fhwnd, fmin, fmax, remove)) {
        { /* RECOMP_TRACE_CMD: the Open command's way through the guest —
           * which loop's peek handed it over (the far return on the stack) */
          static const char *tc;
          if (!tc) tc = getenv("RECOMP_TRACE_CMD");
          if (tc && (m.msg == 0x0111 || m.msg == 0x0116))
              fprintf(stderr, "[cmdtrace] peek got hwnd=%u msg=%04X wp=%04X filter=%04X-%04X remove=%d from %04X:%04X\n",
                      m.hwnd, m.msg, m.wParam, fmin, fmax, remove,
                      mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 2)), mem_read16(cpu, cpu->ss, cpu->sp));
        }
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
/* [VERIFY] bring-up: the guest's stack pointer at the last steps of
 * message handling, kept in a ring and printed at an engine error */
#define SPSTEP_N 48
static char g_spstep[SPSTEP_N][48];
static unsigned g_spstep_n;
void hwh_spstep(const char *what) {
    extern CPU *g_cpup;
    snprintf(g_spstep[g_spstep_n++ % SPSTEP_N], sizeof g_spstep[0],
             "%-12s ax=%04X sp=%04X bp=%04X ss=%04X", what, g_cpup->ax, g_cpup->sp, g_cpup->bp, g_cpup->ss);
}
static void spstep_dump(void) {
    unsigned from = g_spstep_n > SPSTEP_N ? g_spstep_n - SPSTEP_N : 0;
    for (unsigned k = from; k < g_spstep_n; k++)
        fprintf(stderr, "[spstep] %2u %s\n", k - from, g_spstep[k % SPSTEP_N]);
}
void USER_TRANSLATEMESSAGE(CPU *cpu) { hwh_spstep("translate"); ret16(cpu, 0, 4); }
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
/* RECOMP_TRACE_CMD: the Open command's dispatch, lifted function by lifted
 * function — where it stops on a scaled clock against 1x */
static unsigned g_cmdtrace_from;
static int g_cmdtrace_on;
static uint32_t g_file_open_returned_ms;   /* the last File > Open's dispatch returned: its play is loaded (the unattended drive's "loaded" signal) */
static unsigned g_up_dispatch_count;   /* WM_LBUTTONUP dispatches into the frame that have returned */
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
    hwh_spstep("dispatch-in");
    uint16_t moff = a16(cpu, 0), mseg = a16(cpu, 2);
    if (!g_wndproc_seg || !mseg) { cpu->ax = 0; ret(cpu, 4); return; }
    uint16_t hwnd = mem_read16(cpu, mseg, moff);
    uint16_t msg = mem_read16(cpu, mseg, (uint16_t)(moff + 2));
    uint16_t wp = mem_read16(cpu, mseg, (uint16_t)(moff + 4));
    uint16_t lp_lo = mem_read16(cpu, mseg, (uint16_t)(moff + 6));
    uint16_t lp_hi = mem_read16(cpu, mseg, (uint16_t)(moff + 8));
    { extern void trace_window_arm(int entries);                     /* TEMP: the Open command after its prompt */
      static int armed;
      if (msg == 0x0202 && hwnd == 9 && !armed++) { trace_window_arm(600); fprintf(stderr, "[tracewin] armed at the Don't Save release\n"); } }
    /* A window of a built-in control class has its own wndproc: the
     * engine's never sees the message (controls_mac.c). */
    { uint32_t cr;
      if (hwh_control_proc(hwnd, msg, wp, ((uint32_t)lp_hi << 16) | lp_lo, &cr)) {
          cpu->ax = 0;
          ret(cpu, 4);
          return;
      } }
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
        { uint16_t ws_, wo_; wndproc_of(hwnd, &ws_, &wo_); dispatch_far(cpu, ws_, wo_); }
        for (unsigned k = 0; k < 7; k++)
            fprintf(stderr, "[d3bd] post ds:%04X = %04X\n", keys[k],
                    mem_read16(cpu, cpu->ds, keys[k]));
        dump_fn_ring(120);
        cpu->ax = 0;
        ret(cpu, 4);
        return;
      }
    }
    { static const char *tc;
      extern unsigned g_fn_ring_pos;
      if (!tc) tc = getenv("RECOMP_TRACE_CMD");
      g_cmdtrace_on = tc && (msg == 0x0111 || msg == 0x0116);
      if (g_cmdtrace_on) {
          uint16_t vs_, vo_; wndproc_of(hwnd, &vs_, &vo_);
          g_cmdtrace_from = g_fn_ring_pos;
          fprintf(stderr, "[cmdtrace] dispatch hwnd=%u msg=%04X wp=%04X (wndproc %04X:%04X)\n", hwnd, msg, wp, vs_, vo_);
      }
    }
    { uint16_t ws_, wo_; wndproc_of(hwnd, &ws_, &wo_); dispatch_far(cpu, ws_, wo_); }
    if (g_cmdtrace_on) {
        extern unsigned g_fn_ring_pos; extern const char *g_fn_ring[];
        unsigned now_ = g_fn_ring_pos, n_ = now_ - g_cmdtrace_from, start_ = n_ > 400 ? now_ - 400 : g_cmdtrace_from;
        fprintf(stderr, "[cmdtrace] the dispatch ran %u lifted entries%s:\n", n_, n_ > 400 ? " (last 400 shown)" : "");
        for (unsigned i_ = start_; i_ < now_; i_++) fprintf(stderr, "  %s\n", g_fn_ring[i_ & 4095]);
        g_cmdtrace_on = 0;
    }
    if (msg == 0x0111 && wp == 0x3266) g_file_open_returned_ms = hal_timegettime_ms();   /* File > Open is back: its play is loaded */
    if (msg == 0x0202 && hwnd == g_main_hwnd) g_up_dispatch_count++;   /* a press on the frame's own picture is back */
    hwh_spstep("dispatch-out");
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

static int g_synth_click_done;
static int g_kick_done;

extern uint32_t hal_timegettime_ms(void);

void mmac_pump_due(void);
void svtts_pump(void);     /* svtts_mac.c */
extern void trace_window_poll(void);
extern CPU *g_cpup;
extern uint32_t g_first_present_ms;
uint16_t hal_engine_ds(void) { return g_engine_ds; }
extern CPU *g_cpup;
/* File > Open as a menu pick delivers it: the enabler pass (WM_INITMENU)
 * first and both POSTED, so the engine runs them in its own loop context —
 * the Open handler answers a command no enabler pass has prepared with
 * nothing, and a synchronous send from a pump shim re-enters the guest
 * mid-loop. */
static void hwh_post_file_open(void) {
    extern uint16_t hwh_menu_bar_of(uint16_t hwnd);
    uint16_t hmenu = hwh_menu_bar_of(g_main_hwnd);
    if (hmenu) msg_push(g_main_hwnd, 0x0116 /* WM_INITMENU */, hmenu, 0);
    msg_push(g_main_hwnd, 0x0111 /* WM_COMMAND */, 0x3266, 0);
}

/* ── The unattended drive (RECOMP_DRIVE=1) ──
 * Opens the play RECOMP_OPEN_FILE names (by bare name — the stock's own
 * route, so the frame's "*.HHI" title arms the per-play settings and the
 * play-end watch), presses the editor's Theater button, answers a "save your
 * changes?" prompt if the engine raises one, and the play triangle on the
 * projector — each step on the signal of the one before, so neither a clock
 * scale nor a wall-bound decode stage can make one outrun the next. */

/* MAIN16's opening activity holds a document — the Open handler's own first
 * check (seg026_12A0: cmp dword ds:[4F50], 0 → return), false until the
 * opening activity has built it and again once it tears it down. */
int hwh_drive_ready(void) {
    CPU *c = g_cpup;
    return c && c->sel_base && c->sel_base[60] && mem_read32(c, 60, 0x4F50) != 0;
}

enum { DRV_OPENING, DRV_LOADING, DRV_THEATER, DRV_PLAY, DRV_SHOW, DRV_OVER, DRV_DONE };
static int g_drive_state = DRV_OPENING, g_drive_tries;
static uint32_t g_drive_t0;            /* guest ms when the current step began */
static unsigned playing;               /* the play button's color while the show runs */

static uint64_t drive_wall_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000u + (uint64_t)(ts.tv_nsec / 1000000);
}

/* The projector's play button, in the frame's presented colors: its icon is
 * the engine's own answer — the triangle while the show waits, the pause
 * bars once it runs. The same press pauses it, so the drive never presses
 * twice without the picture saying the first press was lost. The verdict
 * reads COLORS: the button's index bytes are the same in both its states. */
enum { PLAY_X = 112, PLAY_Y = 428, PLAY_W = 40, PLAY_H = 32 };
extern unsigned hwh_frame_color_sum(int x, int y, int w, int h);
#define PLAY_NOW (hwh_frame_color_sum(PLAY_X, PLAY_Y, PLAY_W, PLAY_H))

static void drive_step(uint32_t now) {
    /* a step that makes no progress for five wall minutes is given up: the
     * render's own stillness watch then closes the movie */
    static uint64_t wall0;
    static int theater_acked;          /* the theater is open — its opening hid the editor's controls */
    static uint64_t ack_wall, stable_wall, click_wall;
    static unsigned sample, snap;      /* the button's color checksum: watched, then taken */
    static int sampled, snapped;
    static unsigned ups_before;
    static unsigned opens_before;       /* theaters opened when the Theater button was pressed: the button's own opening adds one */
    static int theater_tries, click_back;
    static uint64_t back_wall, theater_wall;
    uint64_t wall = drive_wall_ms();
    int before = g_drive_state;
    switch (g_drive_state) {
    case DRV_OPENING:
        if (!hwh_drive_ready()) return;
        if (!g_drive_t0) { g_drive_t0 = now; return; }        /* let the lobby settle a moment */
        if (now - g_drive_t0 < 1500) return;
        hwh_post_file_open();
        fprintf(stderr, "[drive] File > Open posted (MAIN16's activity ready)\n");
        g_drive_state = DRV_LOADING;
        break;
    case DRV_LOADING:
        /* the Open's own dispatch runs the dialog's answer and the load */
        if (g_file_open_returned_ms < g_drive_t0) return;
        fprintf(stderr, "[drive] the play is loaded (%u ms)\n", now - g_drive_t0);
        g_drive_state = DRV_THEATER;
        break;
    case DRV_THEATER:
        if (now - g_drive_t0 < 1000) return;
        ups_before = g_up_dispatch_count;
        opens_before = hwh_theater_opens();
        theater_tries = 1;
        click_back = 0;
        theater_wall = wall;
        hwh_input_click(576, 126);                            /* the editor's Theater button */
        fprintf(stderr, "[drive] the Theater button\n");
        theater_acked = sampled = snapped = 0;
        g_drive_state = DRV_PLAY;
        break;
    case DRV_PLAY:
        { extern unsigned hwh_present_count(void);
          static unsigned presents;       /* frames presented when the last press was acknowledged */
          static int press_acked;
          int x, y;
          if (hwh_input_find_button("Don", &x, &y)) {         /* "save your changes before closing?" — the Theater click's own dispatch waits inside it */
              static uint32_t last_push;
              if (now - last_push >= 700) {
                  hwh_input_click(x, y);                     /* Don't Save, at its own center */
                  last_push = now;
                  fprintf(stderr, "[drive] a save prompt — Don't Save at %d,%d\n", x, y);
              }
              return;
          }
          if (!theater_acked) {
              /* The theater's opening is the play's whole view going away,
               * inside the click's dispatch. A press that comes back without
               * them fell on a frame a prompt had disabled — which discards a
               * press outright, so its return is not waited on past a wall
               * timeout — or was lost: once the prompt is answered, the button
               * is pressed again. */
              int back = g_up_dispatch_count != ups_before;
              int overdue = wall - theater_wall > 2500;
              if (hwh_theater_opens() != opens_before) {
                  theater_acked = 1;
                  ack_wall = wall;
                  fprintf(stderr, "[drive] the theater is open\n");
                  return;
              }
              if (!back && !overdue) { click_back = 0; return; }
              if (!click_back) { click_back = 1; back_wall = wall; return; }
              if (wall - back_wall < 700) return;
              if (theater_tries >= 8) {
                  fprintf(stderr, "[drive] the Theater button never opened the theater — giving up\n");
                  g_drive_state = DRV_DONE;
                  break;
              }
              click_back = 0;
              theater_tries++;
              ups_before = g_up_dispatch_count;
              theater_wall = wall;
              hwh_input_click(576, 126);
              fprintf(stderr, "[drive] the Theater button again (%d)\n", theater_tries);
              return;
          }
          if (wall - ack_wall < 1000) return;                /* the view settles — on the wall clock: a decode is not on the guest's */
          if (!snapped) {
              /* the button's colors held still for a moment, then taken */
              unsigned cur = PLAY_NOW;
              if (!sampled || cur != sample) {
                  sample = cur;
                  sampled = 1;
                  stable_wall = wall;
                  return;
              }
              if (wall - stable_wall < 300) return;
              snap = sample;
              snapped = 1;
              press_acked = 0;
              ups_before = g_up_dispatch_count;
              hwh_input_click(131, 445);                     /* the play triangle on the projector */
              click_wall = wall;
              g_drive_tries++;
              return;
          }
          if (!press_acked) {
              if (g_up_dispatch_count == ups_before) {       /* the press is not dispatched yet */
                  if (wall - click_wall < 20000) return;
                  sampled = snapped = 0;                    /* lost in the queue: again */
                  return;
              }
              press_acked = 1;
              presents = hwh_present_count();               /* the verdict waits for a frame AFTER the press was dispatched */
              return;
          }
          /* the verdict: a frame presented since, and the engine given its
           * moment — starting the show is heavy work, and the button's
           * color follows the show's own palette */
          if (hwh_present_count() == presents || wall - click_wall < 600) {
              if (wall - click_wall < 20000) return;
              sampled = snapped = 0;
              return;
          }
          if (PLAY_NOW != snap) {
              fprintf(stderr, "[drive] the performance began (%d play click%s)\n", g_drive_tries, g_drive_tries == 1 ? "" : "s");
              playing = PLAY_NOW;
              g_drive_state = DRV_SHOW;
              break;
          }
          if (g_drive_tries >= 60) {
              fprintf(stderr, "[drive] the play button never toggled — giving up\n");
              g_drive_state = DRV_DONE;
              break;
          }
          sampled = snapped = 0;                             /* the press was lost: a new still picture, a new press */
          return;
        }
    case DRV_SHOW:
        /* the show over is the button's answer too: the theater stays open on
         * its last scene and the icon returns to the triangle */
        if (PLAY_NOW != playing) {
            fprintf(stderr, "[drive] the performance is over\n");
            g_drive_state = DRV_OVER;
        }
        return;
    case DRV_OVER: case DRV_DONE:
        return;                                              /* the play-end watch (USER_SHOWWINDOW) or the render's own closes it */
    }
    if (g_drive_state != before) { g_drive_t0 = now; wall0 = wall; }
    else if (wall - wall0 > 300000) {
        fprintf(stderr, "[drive] no progress in step %d for five minutes — giving up\n", g_drive_state);
        g_drive_state = DRV_DONE;
    }
}

int hwh_drive_active(void) {
    static int on = -1;
    if (on < 0) { const char *e = getenv("RECOMP_DRIVE"); on = e && atoi(e) ? 1 : 0; }
    return on;
}
int hwh_drive_given_up(void) { return g_drive_state == DRV_DONE; }
int hwh_drive_show_over(void) { return g_drive_state == DRV_OVER; }
int hwh_drive_show_running(void) { return g_drive_state == DRV_SHOW; }

void hwh_drive_poll(uint32_t now) {
    /* The drive's waits are all on the wall clock, and its one dear reading —
     * the projector button's colors — is a pass over the button. Taken at
     * every engine iteration it was a sixth of the engine's thread at the
     * clock's x8; twice a frame is pace enough for a 300 ms stillness. */
    static uint64_t last; static int ready;
    if (!hwh_drive_active()) return;
    uint64_t wall = drive_wall_ms();
    if (ready && wall - last < 8) return;
    last = wall;
    ready = 1;
    drive_step(now);
}

void hal_pump_timers(void) {
    mmac_pump_due();        /* qwave buffer-complete D950 posts */
    svtts_pump();           /* the speech engine's marker timer and job end (svtts_mac.c) */
    trace_window_poll();    /* the play-map trace window */
    hwh_input_script_poll(); /* the native input's harness (input_mac.c) */
    uint32_t now = hal_timegettime_ms();
    hwh_drive_poll(now);      /* the unattended drive (RECOMP_DRIVE) */
    /* [VERIFY] Experiment A: the synthetic click. The Mac original opens
     * straight into the editor — the engine may simply be waiting for
     * the user. Post one click sequence (move/down/up at 160,120) a few
     * seconds in, aimed at the frame window. */
    /* Fire only in the IDLE engine: after the qwave burst drained
     * (>=7 D950 pops) and a few seconds past it. A mid-boot click is
     * consumed by the boot-time flush peeks and changes nothing. */
    static const char *synth_click;             /* read once: this runs at every pump */
    if (!synth_click) synth_click = getenv("RECOMP_SYNTH_CLICK");
    if (synth_click && !g_synth_click_done
        && g_d950_pops >= 7 && now - g_last_d950_ms > 3000 && g_main_hwnd) {
        g_synth_click_done = 1;
        uint16_t cx = 120, cy = 105;   /* the setup screen's first setting box */
        const char *xs = getenv("RECOMP_CLICK_X"), *ys = getenv("RECOMP_CLICK_Y");
        if (xs) cx = (uint16_t)atoi(xs);
        if (ys) cy = (uint16_t)atoi(ys);
        uint16_t hw = g_main_hwnd;
        hwh_input_click(cx, cy);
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
                  hwh_input_click(x, y);
                  { extern void hwh_capture_click(int index); hwh_capture_click(idx + 1); }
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
      extern uint32_t g_first_present_guest_ms;
      extern uint32_t g_title_hhi_ms;
      uint32_t arm_ms = g_title_hhi_ms ? g_title_hhi_ms
                        : g_first_present_guest_ms + 6000;
      static const char *swp_env;               /* read once: this runs at every pump */
      if (!swp_env) swp_env = getenv("RECOMP_CLICK_SWEEP");
      if (swp_env && g_main_hwnd
          && arm_ms && now - arm_ms > 2000
          && (int32_t)(now - sweep_next) >= 0 && sweep_i < 16) {
          sweep_next = now + 8000;
          uint16_t cx = sx[sweep_i], cy = sy[sweep_i];
          hwh_input_click(cx, cy);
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
      extern uint32_t g_first_present_guest_ms;
      if (!preq) preq = getenv("RECOMP_PLAY_REQUEST");
      if (preq && *preq && !preq_done && g_main_hwnd
          && g_first_present_guest_ms && now - g_first_present_guest_ms > 6000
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
     * pump runs seg077_00F6 (the task chain) on the next engine pass.
     * The command-injected drive needs it — without it that route never
     * reaches the theater — and the stock route (the editor's own Play)
     * does not: there it first fires only once a play is under way, 74 s
     * into the bioclass play. It calls into the guest from whatever depth
     * the host pump was reached at, and on a deep stack the called pump
     * overflowed the guest's 8 KB stack (the engine's own "Runtime Error:
     * Stack Overflow"). So it goes only when the guest is near the top of
     * its stack — the idle gate it was meant for — and waits otherwise.
     * Measured 2026-12-01: even from that gate the forced pump re-enters
     * the RTL's message loop (seg072_0000 → seg061_41E5 → seg061_4F2E), and
     * on the click route it ended in the same box in 2 of 5 unpaced runs
     * and 1 of 5 paced ones, each moments after the kick; without it, 0 of
     * 2, the plays whole. The click route arms the pump itself: drivers for
     * it leave RECOMP_KICK_PUMP unset. */
    static const char *kick;                    /* read once: this runs at every pump */
    if (!kick) kick = getenv("RECOMP_KICK_PUMP");
    if (kick && !g_kick_done
        && g_d950_pops >= 7 && now - g_last_d950_ms > 3000 && g_main_hwnd) {
        static uint16_t held_sp;
        uint16_t sp = g_cpup ? g_cpup->sp : 0;
        if (!g_cpup || g_cpup->ss != 103 || sp < 0xF400) {
            if (sp != held_sp) {
                held_sp = sp;
                fprintf(stderr, "[kickgate] kick held: the guest is deep in its stack (sp=%04X)\n", sp);
            }
        } else {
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
    }
    { /* [VERIFY] throwaway: click each child window (hwnd 2-8) in
       * sequence — the Play button is a child control, not a frame
       * coordinate. Post WM_LBUTTONDOWN/UP to each child's hwnd. */
      static uint32_t next_child;
      static int child_i;
      static const char *kids;                  /* read once: this runs at every pump */
      if (!kids) kids = getenv("RECOMP_CLICK_CHILDREN");
      if (kids && g_main_hwnd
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
    { /* [VERIFY] throwaway: inject File-Open (WM_COMMAND id 0x3266) once —
       * the stock UI route into the play loader. RECOMP_MENU_OPEN arms it
       * (any value but 0); it fires 15 guest-s after the frame's title, on
       * the guest's own clock. A time-guess is a harness tool: the
       * unattended drive below waits for the engine instead. */
      static uint32_t next_menu;
      const char *mo = getenv("RECOMP_MENU_OPEN");
      if (mo && atoi(mo) && g_main_hwnd && !next_menu
          && g_main_titled_ms && now - g_main_titled_ms > 15000) {
          next_menu = 0x7FFFFFFF;
          hwh_post_file_open();
          fprintf(stderr, "[menuopen] WM_INITMENU + WM_COMMAND 0x3266 posted to %u\n", g_main_hwnd);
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
    (void)now;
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

/* KillTimer(hwnd@2, nIDEvent@0) → nonzero if the timer was there. Its
 * queued WM_TIMER goes with it: under Windows the message is made when
 * the queue is drained, never after the timer is dead. (It was a stub
 * that killed nothing: the Voice dialog's 100 ms caret timer outlived
 * the dialog, and its handler ran on the main loop's stack.) */
void USER_KILLTIMER(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2), id = a16(cpu, 0);
    int had = 0;
    for (int k = 0; k < g_ntimer; k++)
        if (g_timers[k].live && g_timers[k].hwnd == hwnd && g_timers[k].id == id) {
            g_timers[k].live = 0;
            had = 1;
        }
    int kept = 0, n = g_msg_tail - g_msg_head;
    for (int i = 0; i < n; i++) {
        struct guest_msg m = g_msgq[(g_msg_head + i) % MSGQ];
        if (m.hwnd == hwnd && m.msg == 0x0113 && m.wParam == id) continue;
        g_msgq[(g_msg_head + kept) % MSGQ] = m;
        kept++;
    }
    g_msg_tail = g_msg_head + kept;
    ret16(cpu, had, 4);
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
    /* DefWindowProc(hwnd, msg, wParam, lParam) — the frame the lifted call
     * sites push (seg095_0D84: si, di, wParam, the dword hwnd+msg):
     * lParam@0/2, wParam@4, msg@6, hwnd@8. The default answers are TRUE
     * to WM_NCCREATE — or the window is not made — and 0 to the rest.
     * The windows of the built-in control classes never come here: their
     * messages are their own (controls_mac.c). */
    uint16_t msg = a16(cpu, 6), hwnd = a16(cpu, 8), hdc = a16(cpu, 4);
    if (msg == 0x0014) {                     /* WM_ERASEBKGND: the class brush
                                              * over the window's client */
        uint16_t hbr = class_background(hwnd);
        int l, t, r, b;
        if (hbr && win_client_rect(hwnd, &l, &t, &r, &b)) {
            uint16_t sp0 = cpu->sp;
            push16(cpu, (uint16_t)(b - t)); push16(cpu, (uint16_t)(r - l));
            push16(cpu, 0); push16(cpu, 0);              /* a RECT on the stack */
            push16(cpu, hdc);
            push16(cpu, cpu->ss);
            push16(cpu, (uint16_t)(sp0 - 8));
            push16(cpu, hbr);
            USER_FILLRECT(cpu);                          /* FillRect(hBrush, lprc, hDC) */
            cpu->sp = sp0;
            ret16(cpu, 1, 10);
            return;
        }
    }
    /* Closing, by USER's own rules: Alt+F4 is a system key the default turns
     * into WM_SYSCOMMAND SC_CLOSE, and SC_CLOSE into WM_CLOSE — and WM_CLOSE
     * would destroy the window: the frame's WM_DESTROY (seg095_0FBC) then
     * detaches the window and posts WM_QUIT, which the engine's own pump
     * peeks away and runs on (measured: no window, 5.5 M peeks in 25 s) —
     * the task outlives its window. So WM_CLOSE is answered with the
     * program's own way out, its File › Exit command (12911, which asks
     * about unsaved changes as it does from the menu and ends by Halt). */
    if (msg == 0x0104 && hdc == 0x73 && (a16(cpu, 2) & 0x2000)) {   /* WM_SYSKEYDOWN, F4, the Alt bit of lParam */
        send_now(cpu, hwnd, 0x0112, 0xF060, 0);
        ret16(cpu, 0, 10);
        return;
    }
    if (msg == 0x0112 && hdc == 0xF060) {     /* WM_SYSCOMMAND, SC_CLOSE */
        send_now(cpu, hwnd, 0x0010, 0, 0);
        ret16(cpu, 0, 10);
        return;
    }
    if (msg == 0x0010) {                      /* WM_CLOSE: File › Exit */
        send_now(cpu, hwnd, 0x0111, 12911, 0);
        ret16(cpu, 0, 10);
        return;
    }
    if (msg == 0x0020) {                     /* WM_SETCURSOR: the class cursor, and TRUE */
        extern uint16_t hal_cursor_default(uint16_t hwnd);
        ret16(cpu, hal_cursor_default(hwnd), 10);
        return;
    }
    cpu->ax = (msg == 0x0081) ? 1 : 0;
    cpu->dx = 0;
    ret(cpu, 10);
}
/* MessageBox(hWnd@10, lpText@6/8, lpCaption@2/4, uType@0) → the button
 * pressed (IDOK 1 … IDNO 7). A real box: the engine asks and waits for
 * the answer. RECOMP_MESSAGEBOX=auto answers OK without showing one, for
 * an unattended drive. */
void USER_MESSAGEBOX(CPU *cpu) {
    char text[512] = "", cap[128] = "";
    uint16_t tseg = a16(cpu, 8), cseg = a16(cpu, 4);
    if (tseg) read_asciiz(cpu, tseg, a16(cpu, 6), text, sizeof text);
    if (cseg) read_asciiz(cpu, cseg, a16(cpu, 2), cap, sizeof cap);
    fprintf(stderr, "[MessageBox] \"%s\" | \"%s\" type=%04X\n", cap, text, a16(cpu, 0));
    /* the callers as they stand — an engine error names its path here */
    {
        extern void dump_fn_ring(int n);
        dump_fn_ring(60);
        /* the runtime's own stack check (seg061_41CB): a frame of `locals`
         * bytes overflows when sp - locals comes to ss:[0xA] + 0x440 */
        uint16_t floor = mem_read16(cpu, cpu->ss, 0xA);
        fprintf(stderr, "[mb-ring] ss=%04X sp=%04X | stack floor ss:[0xA]=%04X, limit %04X\n",
                cpu->ss, cpu->sp, floor, (uint16_t)(floor + 0x440));
        spstep_dump();
    }
    static const char *mode;
    if (!mode) mode = getenv("RECOMP_MESSAGEBOX");
    int answer = 1;
    if (!(mode && !strcmp(mode, "auto")))
        answer = hwh_app_message_box(cap, text, a16(cpu, 0));
    fprintf(stderr, "[MessageBox] answered %d\n", answer);
    ret16(cpu, (uint16_t)answer, 12);
}
/* ── Cursors ──
 * LoadCursor(hInstance@4, lpCursorName@0/2) → a handle; SetCursor(hCursor@0)
 * sets the pointer and answers what was set before (0 removes it);
 * ShowCursor(bShow@0) moves the display counter and answers it — the
 * pointer shows at 0 and up, as Windows keeps it. The system cursors are
 * asked for by their ids (IDC_ARROW 0x7F00 … IDC_SIZENS 0x7F0A; the
 * segment is 0), and the id is the handle, as Windows shares them. A cursor
 * of the program's is asked for by name — the engine's OWL asks
 * "dragCursor" and "rotateCursor" — and is HH16.EXE's RT_CURSOR by that
 * name through its name table (ne_res_mac.c): a hot spot, a
 * BITMAPINFOHEADER with its colour table, the XOR mask and the AND mask,
 * 32×32 monochrome, the last row first (law: the file's 0x79C00, the hand,
 * hot spot 16,16; 0x79E00, the rotate arrow, 18,7). Its handle is
 * 0x100 and up. The shell shows the shape (app_shell.mm). */
enum { IDC_ARROW = 0x7F00, IDC_IBEAM, IDC_WAIT, IDC_CROSS, IDC_UPARROW, IDC_SIZE, IDC_ICON,
       IDC_SIZENWSE, IDC_SIZENESW, IDC_SIZEWE, IDC_SIZENS };
#define MAXCURSOR 8
static struct { char name[24]; struct hwh_cursor_mono mono; } g_cursors[MAXCURSOR];
static int g_ncursor;
static uint16_t g_cursor = IDC_ARROW;   /* what SetCursor last set */
static int g_cursor_count;              /* ShowCursor's counter: 0 at the start */
static uint16_t rd16p(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
static int rd32p(const uint8_t *p) { return (int32_t)((uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24)); }
/* the resource's bytes into a cursor: 32×32 monochrome, the only kind the program carries */
static int cursor_parse(const uint8_t *d, uint32_t len, struct hwh_cursor_mono *m) {
    if (len < 52 + 256) return 0;
    if (rd32p(d + 8) != 32 || rd32p(d + 12) != 64 || rd16p(d + 18) != 1) return 0;
    m->hot_x = rd16p(d); m->hot_y = rd16p(d + 2);
    memcpy(m->xor_mask, d + 52, 128);
    memcpy(m->and_mask, d + 52 + 128, 128);
    return 1;
}
/* what the pointer shows now: the shell's */
static void cursor_apply(void) {
    int i, kind = HWH_CURSOR_NONE;
    for (i = 0; i < g_ncursor && g_cursor != (uint16_t)(0x100 + i); i++) {}
    if (g_cursor && i >= g_ncursor) {
        kind = HWH_CURSOR_ARROW;                       /* the arrow, its size variants and the icon; a handle nobody made */
        if (g_cursor == IDC_IBEAM) kind = HWH_CURSOR_IBEAM;
        else if (g_cursor == IDC_WAIT) kind = HWH_CURSOR_WAIT;
        else if (g_cursor == IDC_CROSS) kind = HWH_CURSOR_CROSS;
    } else if (i < g_ncursor) kind = HWH_CURSOR_MONO;
    hwh_app_set_cursor(kind, i < g_ncursor ? &g_cursors[i].mono : NULL, g_cursor != 0 && g_cursor_count >= 0);
}
extern int hwh_ne_cursor(const char *file, const char *name, uint8_t **out, uint32_t *len);
void USER_LOADCURSOR(CPU *cpu) {
    uint16_t hinst = a16(cpu, 4), noff = a16(cpu, 0), nseg = a16(cpu, 2), h = 0;
    char name[32] = "";
    if (!hinst) {
        h = (noff >= IDC_ARROW && noff <= IDC_SIZENS) ? noff : 0;
    } else if (nseg) {
        read_asciiz(cpu, nseg, noff, name, sizeof name);
        int i;
        for (i = 0; i < g_ncursor && strcasecmp(g_cursors[i].name, name); i++) {}
        if (i < g_ncursor) h = (uint16_t)(0x100 + i);
        else if (i < MAXCURSOR) {
            uint8_t *d; uint32_t len;
            if (hwh_ne_cursor("HH16.EXE", name, &d, &len) && cursor_parse(d, len, &g_cursors[i].mono)) {
                snprintf(g_cursors[i].name, sizeof g_cursors[i].name, "%s", name);
                g_ncursor = i + 1;
                h = (uint16_t)(0x100 + i);
            }
        }
    }
    { static int log = -1;                   /* RECOMP_LOG_MSG: each load */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[cursor] LoadCursor(%u, %s) -> %04X\n", hinst,
                       nseg ? name : hinst ? "(null)" : "system", h); }
    ret16(cpu, h, 6);
}
void USER_SETCURSOR(CPU *cpu) {
    uint16_t prev = g_cursor;
    g_cursor = a16(cpu, 0);
    cursor_apply();
    { static int log = -1;                   /* RECOMP_LOG_MSG: each change */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[cursor] SetCursor(%04X) was %04X\n", g_cursor, prev); }
    ret16(cpu, prev, 2);
}
void USER_SHOWCURSOR(CPU *cpu) {
    g_cursor_count += a16(cpu, 0) ? 1 : -1;
    cursor_apply();
    ret16(cpu, (uint16_t)g_cursor_count, 2);
}
/* DefWindowProc's WM_SETCURSOR: the window's class cursor is set — a
 * built-in control's too, the edit's being the I-beam, Windows' own — and
 * with none the arrow; the message is answered TRUE. (The engine's frame
 * answers WM_SETCURSOR itself over its client: seg095_0FD7 hit-tests the
 * point and the figure under the pointer sets the hand.) */
uint16_t hal_cursor_default(uint16_t hwnd) {
    int i = win_index(hwnd);
    uint16_t h = 0;
    if (i >= 0) {
        if (!strcasecmp(g_wins[i].cls, "edit")) h = IDC_IBEAM;
        else for (int k = 0; k < g_nclass; k++)
            if (!strcmp(g_classes[k].name, g_wins[i].cls)) { h = g_classes[k].hcursor; break; }
    }
    g_cursor = h ? h : IDC_ARROW;
    cursor_apply();
    return 1;
}
void USER_LOADICON(CPU *cpu) { ret16(cpu, 1, 6); }

/* ── Accelerators ──
 * LoadAccelerators(hInstance@4, lpTableName@0/2) → a handle to the table;
 * TranslateAccelerator(hWnd@0, hAccel@2, lpMsg@4/6 — the frame the engine
 * pushes at seg095_08D1) → TRUE when the message is a key the table knows:
 * the command goes to the window at once as WM_COMMAND (lParam 0, the
 * menu's own shape; Petzold 3.1: TranslateAccelerator "sends them directly
 * to the window procedure") and the key message goes no further. The
 * engine's table is HH16.EXE's RT_ACCELERATOR by its name, "MENUBARACCEL"
 * through the name table: Win16 entries of five bytes — fVirt, key, cmd —
 * ended by a zero one, the last carrying bit 7 in fVirt (law: the file's
 * 0x7B600): Ctrl+N 12901, Ctrl+O 12902, Ctrl+W 12903, Ctrl+S 12905, Ctrl+P
 * 12909, Alt+F4 12911, Ctrl+Z 13001, Ctrl+X 13003, Ctrl+C 13004, Ctrl+V
 * 13005, Ctrl+A 13008 — the File and Edit menus' own shortcuts. Shift,
 * Control and Alt must be exactly as the entry says; a key pressed with
 * Alt is the WM_SYSKEYDOWN one. */
struct acc16 { uint8_t fVirt, key; uint16_t cmd; };
#define MAXACC 48
static struct { struct acc16 e[MAXACC]; int n; uint16_t h; } g_acc[4];
static int g_nacc;
void USER_LOADACCELERATORS(CPU *cpu) {
    extern int hwh_ne_resource(const char *file, int type, const char *name, int ordinal, uint8_t **out, uint32_t *len);
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2), h = 0;
    char name[32] = "";
    if (nseg && g_nacc < 4) {
        uint8_t *d; uint32_t len;
        read_asciiz(cpu, nseg, noff, name, sizeof name);
        if (hwh_ne_resource("HH16.EXE", 9 /* RT_ACCELERATOR */, name, 0, &d, &len)) {
            int n = 0;
            for (uint32_t p = 0; p + 5 <= len && n < MAXACC; p += 5) {
                uint16_t cmd = rd16p(d + p + 3);
                if (!d[p] && !d[p + 1] && !cmd) break;
                g_acc[g_nacc].e[n].fVirt = d[p] & 0x7F;
                g_acc[g_nacc].e[n].key = d[p + 1];
                g_acc[g_nacc].e[n].cmd = cmd;
                n++;
            }
            g_acc[g_nacc].n = n;
            h = g_acc[g_nacc].h = (uint16_t)(0x00F0 + g_nacc);
            g_nacc++;
            fprintf(stderr, "[accel] LoadAccelerators(\"%s\") -> %04X, %d entries\n", name, h, n);
        }
    }
    ret16(cpu, h, 6);
}
void USER_TRANSLATEACCELERATOR(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 0), hacc = a16(cpu, 2), mseg = a16(cpu, 6), moff = a16(cpu, 4);
    int t;
    for (t = 0; t < g_nacc && g_acc[t].h != hacc; t++) {}
    if (t < g_nacc && mseg) {
        uint16_t msg = mem_read16(cpu, mseg, (uint16_t)(moff + 2)), key = mem_read16(cpu, mseg, (uint16_t)(moff + 4));
        { static int log = -1;                   /* RECOMP_LOG_MSG: every key the table is asked about */
          if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
          if (log && (msg == 0x0100 || msg == 0x0104)) fprintf(stderr, "[accel] asked: key %02X msg %04X shift=%d ctrl=%d alt=%d\n", key, msg,
                           hal_key_state(0x10) >> 15, hal_key_state(0x11) >> 15, hal_key_state(0x12) >> 15); }
        if (msg == 0x0100 || msg == 0x0104) {
            int shift = hal_key_state(0x10) & 0x8000, ctrl = hal_key_state(0x11) & 0x8000, alt = hal_key_state(0x12) & 0x8000;
            for (int k = 0; k < g_acc[t].n; k++) {
                const struct acc16 *e = &g_acc[t].e[k];
                if (e->key != key || !(e->fVirt & 0x01)) continue;   /* FVIRTKEY */
                if (((e->fVirt & 0x04) != 0) != (shift != 0)) continue;
                if (((e->fVirt & 0x08) != 0) != (ctrl != 0)) continue;
                if (((e->fVirt & 0x10) != 0) != (alt != 0)) continue;
                { static int log = -1;                   /* RECOMP_LOG_MSG: each translation */
                  if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
                  if (log) fprintf(stderr, "[accel] key %02X -> WM_COMMAND %u\n", key, e->cmd); }
                send_now(cpu, hwnd, 0x0111, e->cmd, 0);
                ret16(cpu, 1, 8);
                return;
            }
        }
    }
    ret16(cpu, 0, 8);
}
/* USER_SETWINDOWTEXT: the window's text is its own from then on — a static
 * or a button redraws its caption from it (the Actions picker renames its
 * "name" header to the character's) — and a "*.HHI" title stamps
 * g_title_hhi_ms (file scope). */
void USER_SETWINDOWTEXT(CPU *cpu) {
    uint16_t o = a16(cpu, 0), sg = a16(cpu, 2), hwnd = a16(cpu, 4);   /* the string, then the window */
    int i = win_index(hwnd);
    if (i < 0) { ret16(cpu, 1, 6); return; }
    char buf[512];
    unsigned k = 0;
    for (; k < sizeof buf - 1 && mem_read8(cpu, sg, (uint16_t)(o + k)); k++) buf[k] = (char)mem_read8(cpu, sg, (uint16_t)(o + k));
    buf[k] = 0;
    snprintf(g_wins[i].title, sizeof g_wins[i].title, "%s", buf);
    if (hwnd == g_main_hwnd) {                /* the frame's own title — the lobby's arrival */
        extern uint32_t hal_timegettime_ms(void);
        extern uint32_t g_main_titled_ms;
        if (!g_main_titled_ms) g_main_titled_ms = hal_timegettime_ms();
    }
    uint32_t r;
    hwh_control_proc(hwnd, 0x000C /* WM_SETTEXT */, 0, ((uint32_t)sg << 16) | o, &r);
    { struct hal_win w;                       /* a panel's new words go into the frame at once: the panel, then the panels above it */
      if (hal_win_get(hwnd, &w) && !strcasecmp(w.cls, "static")) {
          hwh_controls_panel_relay(hwnd, g_idx, 640, 460);
          hwh_controls_underlay(hwnd, g_idx, 640, 460); } }
    { static int log = -1;                    /* RECOMP_LOG_MSG: each new title */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[settext] hwnd=%u text=\"%s\"\n", hwnd, buf); }
    size_t n = strlen(buf);
    if (n > 4 && !strcmp(buf + n - 4, ".HHI")) {
        extern uint32_t hal_timegettime_ms(void);
        g_title_hhi_ms = hal_timegettime_ms();
        if (g_play_open) hwh_play_settings_end();     /* another play, straight from this one's lobby */
        {
            extern void hwh_play_settings_begin(const char *play_name);
            const char *leaf = buf;
            for (const char *p = buf; *p; p++)
                if (*p == '/' || *p == '\\' || (*p == ' ' && p[1] == '-' && p[2] == ' ')) leaf = p + (p[1] == '-' ? 3 : 1);
            hwh_play_settings_begin(leaf);
            g_play_children_hidden = 0;
            g_view_n = 0;                 /* the play's own view: the frame's controls showing now, and those that appear next */
            for (int k = 0; k < g_nwin && g_view_n < HWH_VIEW_MAX; k++)
                if (g_wins[k].created && g_wins[k].visible && g_wins[k].parent == g_main_hwnd && !is_dialog_class(g_wins[k].cls)) {
                    g_view[g_view_n] = (uint16_t)(k + 1);
                    g_view_hidden[g_view_n++] = 0;
                }
            g_view_until = g_title_hhi_ms + 3000;
            g_play_open = 1;
        }
    } else if (g_play_open && hwnd == g_main_hwnd) {
        hwh_play_settings_end();
        g_play_open = 0;
    }
    ret16(cpu, 1, 6);
}
void USER_ENABLEWINDOW(CPU *cpu) {
    int i = win_index(a16(cpu, 2));
    int was = 1;
    if (i >= 0) { was = g_wins[i].enabled; g_wins[i].enabled = a16(cpu, 0) != 0; }
    uint32_t r;                               /* a control is told at once, as under Windows */
    hwh_control_proc(a16(cpu, 2), 0x000A /* WM_ENABLE */, a16(cpu, 0), 0, &r);
    ret16(cpu, was, 4);
}

/* ── The scroll API ──
 * A bar's position and range are its own (controls_mac.c): a scroll bar
 * control's for SB_CTL, a window's own bar for SB_HORZ and SB_VERT. */
void USER_GETSCROLLPOS(CPU *cpu) {           /* GetScrollPos(hwnd@2, nBar@0) → position */
    int pos = 0, lo, hi;
    ret16(cpu, hwh_scroll_get(a16(cpu, 2), (int)(int16_t)a16(cpu, 0), &pos, &lo, &hi) ? (uint16_t)(int16_t)pos : 0, 4);
}
void USER_GETSCROLLRANGE(CPU *cpu) {         /* GetScrollRange(hwnd@10, nBar@8, lpMin@4/6, lpMax@0/2) */
    int pos, lo = 0, hi = 0;
    if (hwh_scroll_get(a16(cpu, 10), (int)(int16_t)a16(cpu, 8), &pos, &lo, &hi)) {
        if (a16(cpu, 6)) wr16(cpu, a16(cpu, 6), a16(cpu, 4), (uint16_t)(int16_t)lo);
        if (a16(cpu, 2)) wr16(cpu, a16(cpu, 2), a16(cpu, 0), (uint16_t)(int16_t)hi);
    }
    ret16(cpu, 0, 12);
}
void USER_SETSCROLLPOS(CPU *cpu) {           /* SetScrollPos(hwnd@6, nBar@4, nPos@2, bRedraw@0) → was */
    int pos = 0, lo, hi;
    int known = hwh_scroll_get(a16(cpu, 6), (int)(int16_t)a16(cpu, 4), &pos, &lo, &hi);
    hwh_scroll_set(a16(cpu, 6), (int)(int16_t)a16(cpu, 4), (int)(int16_t)a16(cpu, 2), 1, 0, 0, 0, a16(cpu, 0));
    { static int log = -1;                     /* RECOMP_LOG_MSG: where the engine puts a bar */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[scroll] SetScrollPos(hwnd=%u bar=%d pos=%d redraw=%u)\n",
                       a16(cpu, 6), (int16_t)a16(cpu, 4), (int16_t)a16(cpu, 2), a16(cpu, 0)); }
    ret16(cpu, known ? (uint16_t)(int16_t)pos : 0, 8);
}
void USER_SETSCROLLRANGE(CPU *cpu) {         /* SetScrollRange(hwnd@8, nBar@6, nMin@4, nMax@2, bRedraw@0) */
    hwh_scroll_set(a16(cpu, 8), (int)(int16_t)a16(cpu, 6), 0, 0,
                   (int)(int16_t)a16(cpu, 4), (int)(int16_t)a16(cpu, 2), 1, a16(cpu, 0));
    { static int log = -1;                     /* RECOMP_LOG_MSG: the range the engine gives a bar */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[scroll] SetScrollRange(hwnd=%u bar=%d %d..%d redraw=%u)\n",
                       a16(cpu, 8), (int16_t)a16(cpu, 6), (int16_t)a16(cpu, 4), (int16_t)a16(cpu, 2), a16(cpu, 0)); }
    ret16(cpu, 0, 10);
}
void USER_BRINGWINDOWTOTOP(CPU *cpu) { ret16(cpu, 1, 2); }
/* A window and its descendants are gone: no message of theirs is
 * delivered and none of their timers fires. (DestroyWindow was a stub:
 * the engine hides its Voice dialog's clock window and destroys it, and
 * the clock went on ticking for a dead window — its tick reached a
 * half-dismantled procedure and overflowed the stack.) */
static void win_destroy(uint16_t hwnd) {
    int i = win_index(hwnd);
    if (i < 0) return;
    g_wins[i].created = 0;
    g_wins[i].visible = 0;
    hwh_control_gone(hwnd);
    for (int k = 0; k < g_ntimer; k++)
        if (g_timers[k].live && g_timers[k].hwnd == hwnd) g_timers[k].live = 0;
    int kept = 0, n = g_msg_tail - g_msg_head;
    for (int q = 0; q < n; q++) {                    /* its queued messages go with it */
        struct guest_msg m = g_msgq[(g_msg_head + q) % MSGQ];
        if (m.hwnd == hwnd) continue;
        g_msgq[(g_msg_head + kept) % MSGQ] = m;
        kept++;
    }
    g_msg_tail = g_msg_head + kept;
    for (uint16_t c = 1; c <= (uint16_t)g_nwin; c++)
        if (g_wins[c - 1].created && g_wins[c - 1].parent == hwnd) win_destroy(c);
}
void USER_DESTROYWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 0);
    hwh_spstep("destroy");
    int i = win_index(hwnd);
    if (i >= 0) {
        uint16_t parent = g_wins[i].parent;
        win_destroy(hwnd);
        /* A control of the play's view that is destroyed leaves the view
         * (USER_SHOWWINDOW's watch); a view with nothing left is not armed. */
        { int k = 0;
          while (k < g_view_n && g_view[k] != hwnd) k++;
          if (k < g_view_n) {
              for (; k < g_view_n - 1; k++) { g_view[k] = g_view[k + 1]; g_view_hidden[k] = g_view_hidden[k + 1]; }
              if (!--g_view_n) g_play_children_hidden = 0;
          } }
        /* the focus that was inside the tree goes to its parent; the
         * parent repaints the hole it left */
        if (win_index(hal_focus_get()) < 0)
            hal_focus_set(parent ? parent : g_main_hwnd);
        if (parent) msg_push(parent, 0x000F, 0, 0);
    }
    ret16(cpu, i >= 0, 2);
}
void USER_GETDESKTOPWINDOW(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_GETACTIVEWINDOW(CPU *cpu) { ret16(cpu, g_main_hwnd, 0); }

/* WinHelp(hWnd@10, lpHelpFile@6/8, wCommand@4, dwData@0/2), purge 12 — the
 * engine asks for HOLLYWD.HLP's index (seg026_14D7: command 3, data 0). On
 * Windows that starts WinHelp, a program of its own; here it opens the help
 * as a page in the default browser: tools/hlp2html.py writes
 * recomp/app/hollywd-help.html from the file, every topic a section, the
 * table of contents first. The page is looked up from the working directory
 * the port keeps its other inputs in. HELP_QUIT (2) has nothing to close and
 * answers 1. */
void USER_WINHELP(CPU *cpu) {
    uint16_t command = a16(cpu, 4);
    char help[80] = "", cwd[420], url[640];
    if (a16(cpu, 8)) read_asciiz(cpu, a16(cpu, 8), a16(cpu, 6), help, sizeof help);
    if (command == 2) { ret16(cpu, 1, 12); return; }
    if (!getcwd(cwd, sizeof cwd - 32)) { ret16(cpu, 0, 12); return; }
    snprintf(url, sizeof url, "file://%s/recomp/app/hollywd-help.html", cwd);
    extern int hwh_app_open_url(const char *url);
    fprintf(stderr, "[help] WinHelp(\"%s\", command %u) -> %s\n", help, command, url);
    int ok = hwh_app_open_url(url) == 0;
    ret16(cpu, ok, 12);
}
void USER_GETFOCUS(CPU *cpu) { ret16(cpu, hal_focus_get(), 0); }

void USER_GETCURSORPOS(CPU *cpu) {           /* GetCursorPos(lpPoint@0/2): screen = the frame's client space */
    int x = 0, y = 0;
    hal_pointer_pos(&x, &y);
    if (a16(cpu, 2)) {
        wr16(cpu, a16(cpu, 2), a16(cpu, 0), (uint16_t)x);
        wr16(cpu, a16(cpu, 2), (uint16_t)(a16(cpu, 0) + 2), (uint16_t)y);
    }
    ret16(cpu, 1, 4);
}
void USER_GETKEYSTATE(CPU *cpu) { ret16(cpu, (uint16_t)hal_key_state(a16(cpu, 0)), 2); }
void USER_GETASYNCKEYSTATE(CPU *cpu) { ret16(cpu, (uint16_t)hal_key_state(a16(cpu, 0)), 2); }
void USER_GETKEYBOARDSTATE(CPU *cpu) {       /* 256 bytes: bit 7 down, bit 0 toggled */
    uint16_t seg = a16(cpu, 2), off = a16(cpu, 0);
    if (seg)
        for (int vk = 0; vk < 256; vk++)
            mem_write8(cpu, seg, (uint16_t)(off + vk), hal_key_state(vk) < 0 ? 0x80 : 0);
    ret16(cpu, 1, 4);
}
void USER_SETFOCUS(CPU *cpu) {
    hwh_spstep("setfocus");
    uint16_t target = a16(cpu, 0);
    struct hal_win t;
    if (g_focus_edit_dialog && hal_timegettime_ms() - g_focus_edit_at < 2000 &&
        hal_win_get(target, &t) && t.parent == g_focus_edit_dialog) {
        target = hal_focus_get();                          /* the dialog's own default-button habit, turned back to its edit */
        g_focus_edit_dialog = 0;
    }
    uint16_t was = hal_focus_set(target);
    { static int log = -1;                   /* RECOMP_LOG_MSG: the engine moving the focus */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[focus] engine SetFocus(hwnd=%u): had %u\n", a16(cpu, 0), was); }
    ret16(cpu, was, 2);
}
void USER_SETCAPTURE(CPU *cpu) {             /* SetCapture(hwnd@0): the pointer is the window's until released */
    hal_capture_set(a16(cpu, 0));
    ret16(cpu, 0, 2);
}
void USER_RELEASECAPTURE(CPU *cpu) { hal_capture_set(0); ret16(cpu, 0, 0); }
void USER_INVERTRECT(CPU *cpu) {             /* (hDC@0, lpRect@2/4) */
    extern void gdi_invertrect(CPU *cpu);    /* gdi16_mac.c, beside gdi_fillrect */
    gdi_invertrect(cpu);
}
void USER_SETRECT(CPU *cpu) {                /* SetRect(lprc@8/10, left@6, top@4, right@2, bottom@0) */
    uint16_t seg = a16(cpu, 10), off = a16(cpu, 8);
    if (seg) {
        wr16(cpu, seg, off, a16(cpu, 6));
        wr16(cpu, seg, (uint16_t)(off + 2), a16(cpu, 4));
        wr16(cpu, seg, (uint16_t)(off + 4), a16(cpu, 2));
        wr16(cpu, seg, (uint16_t)(off + 6), a16(cpu, 0));
    }
    ret16(cpu, 1, 12);
}
void USER_INTERSECTRECT(CPU *cpu) {          /* IntersectRect(lpDst@10/12, lpSrc1@6/8, lpSrc2@2/4) → not empty */
    uint16_t dseg = a16(cpu, 12), doff = a16(cpu, 10), s1 = a16(cpu, 8), o1 = a16(cpu, 6), s2 = a16(cpu, 4), o2 = a16(cpu, 2);
    int l = 0, t = 0, r = 0, b = 0, notempty = 0;
    if (s1 && s2) {
        l = (int16_t)mem_read16(cpu, s1, o1); t = (int16_t)mem_read16(cpu, s1, (uint16_t)(o1 + 2));
        r = (int16_t)mem_read16(cpu, s1, (uint16_t)(o1 + 4)); b = (int16_t)mem_read16(cpu, s1, (uint16_t)(o1 + 6));
        int l2 = (int16_t)mem_read16(cpu, s2, o2), t2 = (int16_t)mem_read16(cpu, s2, (uint16_t)(o2 + 2));
        int r2 = (int16_t)mem_read16(cpu, s2, (uint16_t)(o2 + 4)), b2 = (int16_t)mem_read16(cpu, s2, (uint16_t)(o2 + 6));
        if (l < l2) l = l2;
        if (t < t2) t = t2;
        if (r > r2) r = r2;
        if (b > b2) b = b2;
        notempty = l < r && t < b;
    }
    if (!notempty) { l = t = r = b = 0; }
    if (dseg) {
        wr16(cpu, dseg, doff, (uint16_t)l);
        wr16(cpu, dseg, (uint16_t)(doff + 2), (uint16_t)t);
        wr16(cpu, dseg, (uint16_t)(doff + 4), (uint16_t)r);
        wr16(cpu, dseg, (uint16_t)(doff + 6), (uint16_t)b);
    }
    ret16(cpu, notempty, 14);
}
void USER_ISRECTEMPTY(CPU *cpu) {            /* IsRectEmpty(lpRect@0/2) → empty */
    uint16_t seg = a16(cpu, 2), off = a16(cpu, 0);
    int empty = 1;
    if (seg)
        empty = !((int16_t)mem_read16(cpu, seg, off) < (int16_t)mem_read16(cpu, seg, (uint16_t)(off + 4)) &&
                  (int16_t)mem_read16(cpu, seg, (uint16_t)(off + 2)) < (int16_t)mem_read16(cpu, seg, (uint16_t)(off + 6)));
    ret16(cpu, empty, 4);
}
void USER_FILLRECT(CPU *cpu) {              /* (hBrush@0, lprc@2/4, hDC@6) */
    extern void gdi_fillrect(CPU *cpu);     /* gdi16_mac.c, beside the DC model */
    gdi_fillrect(cpu);
}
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
/* USER_CREATEDIALOG / USER_GETDLGITEM / USER_GETDLGITEMTEXT /
 * USER_ENDIALOG live in dialog_mac.c now. */
void USER_DRAWFOCUSRECT(CPU *cpu) { ret16(cpu, 1, 6); }
/* ── The clipboard ── */
/* As Windows keeps it: a set of (format, memory handle). A cut or a copy is
 * OpenClipboard, EmptyClipboard and SetClipboardData of the engine's own
 * format (0x3A19) with a GlobalAlloc handle; a paste is GetClipboardData of
 * it. The data stays in the guest's memory, as it was given, until the
 * clipboard is emptied — nothing of it is the host's to carry. */
#define MAXCLIP 16
static struct { uint16_t fmt, handle; } g_clip[MAXCLIP];
static int g_nclip;
static uint16_t g_clip_open, g_clip_owner;
static int clip_find(uint16_t fmt) {
    for (int i = 0; i < g_nclip; i++) if (g_clip[i].fmt == fmt) return i;
    return -1;
}
/* OpenClipboard(hWnd@0): one task at a time; TRUE when this one holds it */
void USER_OPENCLIPBOARD(CPU *cpu) {
    if (g_clip_open) { ret16(cpu, 0, 2); return; }
    g_clip_open = 1;
    g_clip_owner = a16(cpu, 0);
    ret16(cpu, 1, 2);
}
void USER_CLOSECLIPBOARD(CPU *cpu) { g_clip_open = 0; ret16(cpu, 1, 0); }
/* EmptyClipboard: TRUE for the task that holds the clipboard */
void USER_EMPTYCLIPBOARD(CPU *cpu) { g_nclip = 0; ret16(cpu, g_clip_open, 0); }
/* SetClipboardData(hMem@0, uFormat@2): the handle back, or 0 */
void USER_SETCLIPBOARDDATA(CPU *cpu) {
    uint16_t handle = a16(cpu, 0), fmt = a16(cpu, 2);
    int i = g_clip_open ? clip_find(fmt) : -1;
    if (i < 0 && g_clip_open && g_nclip < MAXCLIP) i = g_nclip++;
    if (i < 0) { ret16(cpu, 0, 4); return; }
    g_clip[i].fmt = fmt;
    g_clip[i].handle = handle;
    { static int log = -1;                   /* RECOMP_LOG_MSG: what goes onto the clipboard */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[clip] SetClipboardData(fmt=%u, handle=%04X)\n", fmt, handle); }
    ret16(cpu, handle, 4);
}
/* GetClipboardData(uFormat@0): the handle, or 0 when the format is not on it */
void USER_GETCLIPBOARDDATA(CPU *cpu) {
    int i = clip_find(a16(cpu, 0));
    ret16(cpu, i >= 0 ? g_clip[i].handle : 0, 2);
}
void USER_GETCLIPBOARDOWNER(CPU *cpu) { ret16(cpu, g_clip_owner, 0); }
void USER_ISCLIPBOARDFORMATAVAILABLE(CPU *cpu) { ret16(cpu, clip_find(a16(cpu, 0)) >= 0, 2); }
/* IsWindow / IsWindowEnabled(hWnd@0), of the window table */
void USER_ISWINDOW(CPU *cpu) { ret16(cpu, win_index(a16(cpu, 0)) >= 0, 2); }
void USER_ISWINDOWENABLED(CPU *cpu) {
    int i = win_index(a16(cpu, 0));
    ret16(cpu, i >= 0 && g_wins[i].enabled, 2);
}
void USER_ENUMTASKWINDOWS(CPU *cpu) { ret16(cpu, 0, 10); }

/* Shared with missing_stubs.c's USER_POSTMESSAGE — the guest posted-message
 * queue (the qwave scheduler's self-posted messages land here). */
void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam) {
    msg_push(hwnd, msg, wparam, lparam);
}
/* A synchronous wndproc call from the host side (the native menu opening
 * has no guest message loop of its own). Windows delivers WM_INITMENU/
 * WM_INITMENUPOPUP this way — SendMessage from USER, not a queued post.
 * Uses the live CPU the guest pump last ran on. */
void hal_send_now(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp) {
    extern CPU *g_cpup;
    if (g_cpup) send_now(g_cpup, hwnd, msg, wp, lp);
}

/* ── USER.UpdateWindow: queue a WM_PAINT so the pump dispatches it ──
 * The stock uses the real UpdateWindow (win32_backend.c:663-667); without
 * a WM_PAINT push the engine sits in GetMessage with nothing rendering. */
void USER_UPDATEWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 0);
    /* UpdateWindow: with an update region, the window is painted now —
     * the engine calls it and then validates the region, so a queued
     * paint would be cancelled before it ran (a second scene click in the
     * lobby then left the previous scene's wall on the stage). Without
     * one, nothing happens. */
    if (hwnd < MAXWIN && g_win_invalid[hwnd]) send_now(cpu, hwnd, 0x000F, 0, 0);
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

/* A message to a window's own procedure at once, from this side as much
 * as from SendMessage: DX:AX is its answer. */
static uint32_t send_now(CPU *cpu, uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp) {
    if (!g_wndproc_seg || !hwnd) return 0;
    { uint32_t cr;                             /* a control answers for itself */
      if (hwh_control_proc(hwnd, msg, wp, lp, &cr)) return cr; }
    push16(cpu, hwnd);
    push16(cpu, msg);
    push16(cpu, wp);
    push16(cpu, (uint16_t)(lp >> 16));
    push16(cpu, (uint16_t)lp);
    push16(cpu, cpu->cs);
    push16(cpu, 0x0000);
    { uint16_t ws_, wo_; wndproc_of(hwnd, &ws_, &wo_); dispatch_far(cpu, ws_, wo_); }
    return ((uint32_t)cpu->dx << 16) | cpu->ax;
}
/* ── USER.SendMessage: synchronous wndproc dispatch ──
 * (hwnd@8/10, msg@6/8, wParam@4/6, lParam@0/4). The engine uses
 * SendMessage(hwnd, 0x30, …) = WM_SETFONT (seg094:0F2B). Without this
 * the message is dropped and the wndproc never sees it.
 * law: the same wndproc-bridge pattern as USER_DISPATCHMESSAGE above. */
void USER_SENDMESSAGE(CPU *cpu) {
    uint16_t lp_lo = a16(cpu, 0), lp_hi = a16(cpu, 2);
    uint16_t wp = a16(cpu, 4), msg = a16(cpu, 6);
    hwh_spstep("send-in");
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
    { uint32_t cr;                             /* a control answers for itself */
      if (hwh_control_proc(hwnd, msg, wp, ((uint32_t)lp_hi << 16) | lp_lo, &cr)) {
          cpu->ax = (uint16_t)cr;
          cpu->dx = (uint16_t)(cr >> 16);
          ret(cpu, 10);
          return;
      } }
    cpu->eax = send_now(cpu, hwnd, msg, wp, ((uint32_t)lp_hi << 16) | lp_lo);
    cpu->dx = (uint16_t)(cpu->eax >> 16);
    cpu->ax = (uint16_t)cpu->eax;
    hwh_spstep("send-out");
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
    { static int log = -1;                     /* RECOMP_LOG_MSG: where the engine puts a window */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[win] MoveWindow(hwnd=%u at (%d,%d) %dx%d repaint=%u)\n", a16(cpu, 10),
                       (int16_t)a16(cpu, 8), (int16_t)a16(cpu, 6), (int16_t)a16(cpu, 4), (int16_t)a16(cpu, 2), a16(cpu, 0)); }
    }
    ret16(cpu, 1, 12);
}
/* SetWindowPos(hWnd@12, hWndInsertAfter@10, x@8, y@6, cx@4, cy@2, flags@0):
 * SWP_NOSIZE 1, SWP_NOMOVE 2, SWP_HIDEWINDOW 0x40, SWP_SHOWWINDOW 0x80 */
void USER_SETWINDOWPOS(CPU *cpu) {
    uint16_t flags = a16(cpu, 0);
    uint16_t hwnd = a16(cpu, 12);
    int i = win_index(hwnd);
    if (i >= 0) {
        if (!(flags & 0x0002)) { g_wins[i].x = (int16_t)a16(cpu, 8); g_wins[i].y = (int16_t)a16(cpu, 6); }
        if (!(flags & 0x0001)) { g_wins[i].w = (int16_t)a16(cpu, 4); g_wins[i].h = (int16_t)a16(cpu, 2); }
        if (flags & 0x0040) g_wins[i].visible = 0;
        if (flags & 0x0080) g_wins[i].visible = 1;
    }
    { static int log = -1;                     /* RECOMP_LOG_MSG: where the engine puts a window */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[win] SetWindowPos(hwnd=%u at (%d,%d) %dx%d flags=%04X)\n", hwnd,
                       (int16_t)a16(cpu, 8), (int16_t)a16(cpu, 6), (int16_t)a16(cpu, 4), (int16_t)a16(cpu, 2), flags); }
    ret16(cpu, 1, 14);
}
/* R-09: the Launcher's Launch — the editor's own Play request for a play by
 * name (RECOMP_PLAY_REQUEST's mechanism, on demand): the name goes into the
 * shell's ds:[0x8B4E] buffer and the request flag ds:[0x3420] is set; the
 * shell loop's consumer opens it on its next pass, in guest code. Answers 1
 * when set, 0 to retry (not at HH16's DGROUP right now), -1 for a bad name. */
int hwh_request_play(const char *name) {
    CPU *c = g_cpup;
    if (!c || !name || !*name || strlen(name) >= 60) return -1;
    if (c->ds != 103) return 0;
    uint32_t base = c->sel_base[103];
    uint32_t off;
    for (off = 0; name[off]; off++) c->mem[base + 0x8B4E + off] = (uint8_t)name[off];
    c->mem[base + 0x8B4E + off] = 0;
    c->mem[base + 0x3420] = 1;
    fprintf(stderr, "[playreq] launcher: name=\"%s\" flag set\n", name);
    return 1;
}
