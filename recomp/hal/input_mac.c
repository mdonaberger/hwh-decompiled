/* input_mac.c — the native input: what the AppKit view sees, delivered to
 * the lifted engine as the Win16 messages it was written for.
 *
 * The view (recomp/app/app_shell.mm) hands over pointer events in the
 * frame's client space, scroll-wheel deltas, committed text and non-text
 * keys. Here each becomes what Windows 3.1 would have produced:
 *
 *  - the pointer: the window under it — the frame, or its deepest visible
 *    child containing the point — gets WM_MOUSEMOVE / WM_LBUTTONDOWN /
 *    WM_LBUTTONUP with its own client coordinates and the button and shift
 *    state in wParam. A window that captured the pointer keeps every
 *    pointer message until it releases it. A click on a built-in control
 *    gives it the focus, as the control's own wndproc would.
 *  - the keys: the focus window gets WM_KEYDOWN and then the WM_CHAR that
 *    TranslateMessage would have made of it; text arrives already
 *    translated (one composed character at a time) and is WM_CHAR alone.
 *  - the wheel: a line per notch for the scrollable window under the
 *    pointer — a scrollbar control, else the nearest ancestor with a
 *    scroll bar — as WM_VSCROLL / WM_HSCROLL SB_LINE*. A trackpad's points
 *    gather until they make a line.
 *
 * RECOMP_INPUT_SCRIPT="t:click,x,y;t:text,Hello;t:key,0x0D;…" replays a
 * session through this same path (t seconds after the play opened): the
 * harness for everything above, since nothing else can type into the
 * window. */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "input_mac.h"
#include "../app/app_shell.h"

extern uint16_t g_main_hwnd;
extern void hwh_menu_pick(int id);   /* menu_mac.c: a pick of the menu bar */
extern uint32_t g_title_hhi_ms;
extern uint32_t hal_timegettime_ms(void);

enum {
    WM_SETFOCUS = 0x0007, WM_KILLFOCUS = 0x0008,
    WM_KEYDOWN = 0x0100, WM_KEYUP = 0x0101, WM_CHAR = 0x0102,
    WM_HSCROLL = 0x0114, WM_VSCROLL = 0x0115,
    WM_MOUSEMOVE = 0x0200, WM_LBUTTONDOWN = 0x0201, WM_LBUTTONUP = 0x0202, WM_LBUTTONDBLCLK = 0x0203,
    WM_RBUTTONDOWN = 0x0204, WM_RBUTTONUP = 0x0205
};
enum { MK_LBUTTON = 0x01, MK_RBUTTON = 0x02, MK_SHIFT = 0x04, MK_CONTROL = 0x08 };
enum {
    VK_LBUTTON = 0x01, VK_RBUTTON = 0x02, VK_BACK = 0x08, VK_TAB = 0x09, VK_RETURN = 0x0D,
    VK_SHIFT = 0x10, VK_CONTROL = 0x11, VK_MENU = 0x12, VK_ESCAPE = 0x1B,
    VK_LEFT = 0x25, VK_UP = 0x26, VK_RIGHT = 0x27, VK_DOWN = 0x28
};
enum { SB_LINEUP = 0, SB_LINEDOWN = 1, SB_LINELEFT = 0, SB_LINERIGHT = 1 };

static uint16_t g_focus, g_capture;
static int g_left, g_right, g_mods;
static int g_down[256];
static int g_ptr_x, g_ptr_y;
static int g_caret_x, g_caret_y, g_caret_w, g_caret_h, g_caret_ok;
static double g_acc_x, g_acc_y;
#define PT_PER_LINE 20.0           /* trackpad points that make one scrolled line */

/* ── Focus, capture, key state ── */
uint16_t hal_focus_get(void) {
    struct hal_win w;
    if (g_focus && hal_win_get(g_focus, &w) && !(w.ws & WS_DISABLED)) return g_focus;
    return g_main_hwnd;
}

uint16_t hal_focus_set(uint16_t hwnd) {
    uint16_t old = hal_focus_get();
    struct hal_win w;
    if (hwnd && (!hal_win_get(hwnd, &w) || (w.ws & WS_DISABLED))) return old;
    if (hwnd == old) return old;
    g_focus = hwnd;
    { static int log = -1;                   /* RECOMP_LOG_MSG: every change of focus */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[focus] %u -> %u\n", old, hwnd); }
    /* told by message: no guest code runs from inside the pump */
    if (old) hal_msg_post(old, WM_KILLFOCUS, hwnd, 0);
    if (hwnd) hal_msg_post(hwnd, WM_SETFOCUS, old, 0);
    return old;
}

void hal_capture_set(uint16_t hwnd) { g_capture = hwnd; }

int hal_key_state(int vk) {
    int down = 0;
    if (vk == VK_LBUTTON) down = g_left;
    else if (vk == VK_RBUTTON) down = g_right;
    else if (vk == VK_SHIFT) down = (g_mods & HWH_MOD_SHIFT) != 0;
    else if (vk == VK_CONTROL) down = (g_mods & HWH_MOD_CONTROL) != 0;
    else if (vk == VK_MENU) down = (g_mods & HWH_MOD_ALT) != 0;
    else if (vk < 256) down = g_down[vk];
    return down ? (int)0x8000 : 0;
}

void hal_pointer_pos(int *x, int *y) { *x = g_ptr_x; *y = g_ptr_y; }

void hal_caret_seen(int x, int y, int w, int h) {
    if (w < 2 || w > 40 || h < 6 || h > 40) return;   /* the caret is a thin tall bar */
    g_caret_x = x; g_caret_y = y; g_caret_w = w; g_caret_h = h; g_caret_ok = 1;
}

int hwh_input_caret_rect(int *x, int *y, int *h) {
    if (!g_caret_ok) return 0;
    *x = g_caret_x; *y = g_caret_y; *h = g_caret_h;
    return 1;
}

/* ── Where the pointer is ── */
/* the window's corner in the frame's space: a child sits in its parent's
 * client area, the frame's client corner is the origin */
static void origin_of(uint16_t hwnd, int *ax, int *ay) {
    int x = 0, y = 0;
    for (uint16_t h = hwnd, guard = 0; h && guard++ < 8; ) {
        struct hal_win w;
        if (!hal_win_get(h, &w)) break;
        if (h != g_main_hwnd) { x += w.x; y += w.y; }
        h = w.parent;
    }
    *ax = x; *ay = y;
}

static int depth_of(uint16_t hwnd) {
    int depth = 0;
    for (uint16_t h = hwnd, guard = 0; h && guard++ < 8; ) {
        struct hal_win w;
        if (!hal_win_get(h, &w)) break;
        h = w.parent;
        depth++;
    }
    return depth;
}

/* the window at a point of the frame's space, and the point in its own
 * client coordinates: the deepest visible child, the latest made on top */
static void hit_test(int x, int y, uint16_t *out, int *lx, int *ly) {
    uint16_t best = g_main_hwnd;
    int bx = x, by = y, best_depth = -1;
    for (int i = hal_win_count() - 1; i >= 0; i--) {
        uint16_t h = hal_win_hwnd(i);
        struct hal_win w;
        if (!hal_win_get(h, &w) || !w.visible || !w.enabled || w.w <= 0 || w.h <= 0) continue;
        int ax, ay;
        origin_of(h, &ax, &ay);
        if (x < ax || y < ay || x >= ax + w.w || y >= ay + w.h) continue;
        if (!hwh_control_hittest(h, x - ax, y - ay)) continue;
        int depth = depth_of(h);
        if (depth > best_depth) { best = h; bx = x - ax; by = y - ay; best_depth = depth; }
    }
    *out = best; *lx = bx; *ly = by;
}

/* ── The pointer ── */
void hwh_input_mouse(int kind, int x, int y, int buttons, int modifiers) {
    g_ptr_x = x; g_ptr_y = y; g_mods = modifiers;
    if (kind == HWH_MOUSE_DOWN || kind == HWH_MOUSE_UP) g_left = kind == HWH_MOUSE_DOWN;
    else if (kind == HWH_MOUSE_MOVE) g_left = buttons != 0;
    if (kind == HWH_MOUSE_RDOWN || kind == HWH_MOUSE_RUP) g_right = kind == HWH_MOUSE_RDOWN;
    { extern int hwh_unlock_button_mouse(int kind, int x, int y);
      if (hwh_unlock_button_mouse(kind, x, y)) return; }

    uint16_t hwnd = g_main_hwnd;
    int lx = x, ly = y;
    struct hal_win w;
    if (g_capture && hal_win_get(g_capture, &w)) {
        int ax, ay;
        origin_of(g_capture, &ax, &ay);
        hwnd = g_capture; lx = x - ax; ly = y - ay;
    } else {
        hit_test(x, y, &hwnd, &lx, &ly);
        /* Before every pointer message, with the pointer not captured, the
         * window under it is asked WM_SETCURSOR (wParam its own handle,
         * lParam the hit test HTCLIENT and the message to follow), and the
         * point travels with it as the message's own: the frame's handler
         * reads GetMessagePos and hit-tests the stage (seg095_0FD7 — the
         * hover preview and the hand over a figure). */
        extern void hal_msg_post_at(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam, int x, int y);
        int mouse_msg = kind == HWH_MOUSE_DOWN ? WM_LBUTTONDOWN : kind == HWH_MOUSE_UP ? WM_LBUTTONUP
                       : kind == HWH_MOUSE_RDOWN ? WM_RBUTTONDOWN : kind == HWH_MOUSE_RUP ? WM_RBUTTONUP : WM_MOUSEMOVE;
        hal_msg_post_at(hwnd, 0x0020, hwnd, ((uint32_t)mouse_msg << 16) | 1u, x, y);
    }
    uint32_t lp = ((uint32_t)(uint16_t)ly << 16) | (uint16_t)lx;
    { static int log = -1;                   /* RECOMP_LOG_MSG: what the pointer became */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log)
          fprintf(stderr, "[input] %s -> hwnd=%u at (%d,%d)\n",
                  kind == HWH_MOUSE_DOWN ? "down" : kind == HWH_MOUSE_UP ? "up" :
                  kind == HWH_MOUSE_RDOWN ? "rdown" : kind == HWH_MOUSE_RUP ? "rup" : "move",
                  hwnd, lx, ly); }
    int mk = (modifiers & HWH_MOD_SHIFT ? MK_SHIFT : 0) | (modifiers & HWH_MOD_CONTROL ? MK_CONTROL : 0);
    switch (kind) {
        case HWH_MOUSE_DOWN: {
            /* Windows: a second press on the same window, within the double-click time (500 ms)
             * and its rectangle (4 px), is WM_LBUTTONDBLCLK when the class asks for them
             * (CS_DBLCLKS). The sequence is down, up, double-click, up, and a third press begins
             * a new one. The engine's own window classes ask: its script page opens a word's
             * pronunciation on one. */
            static uint16_t first_h;
            static int first_x, first_y, armed;
            static uint32_t first_ms;
            struct hal_win cw;
            uint32_t now = hal_timegettime_ms();
            if (armed && first_h == hwnd && abs(x - first_x) <= 2 && abs(y - first_y) <= 2 && now - first_ms <= 500 &&
                hal_win_get(hwnd, &cw) && (cw.cstyle & 0x0008)) {
                hal_msg_post(hwnd, WM_LBUTTONDBLCLK, (uint16_t)(MK_LBUTTON | mk), lp);
                armed = 0;
                break;
            }
            hal_msg_post(hwnd, WM_LBUTTONDOWN, (uint16_t)(MK_LBUTTON | mk), lp);
            first_h = hwnd; first_x = x; first_y = y; first_ms = now; armed = 1;
            break;
        }
        case HWH_MOUSE_UP:   hal_msg_post(hwnd, WM_LBUTTONUP, (uint16_t)mk, lp); break;
        case HWH_MOUSE_RDOWN: hal_msg_post(hwnd, WM_RBUTTONDOWN, (uint16_t)(MK_RBUTTON | mk), lp); break;
        case HWH_MOUSE_RUP:  hal_msg_post(hwnd, WM_RBUTTONUP, (uint16_t)mk, lp); break;
        default:
            hal_msg_post(hwnd, WM_MOUSEMOVE, (uint16_t)(mk | (g_left ? MK_LBUTTON : 0) | (g_right ? MK_RBUTTON : 0)), lp);
            break;
    }
}

/* ── The keys ── */
/* the scan code of a virtual key, and whether it is an extended one */
static int scancode(int vk, int *ext) {
    *ext = 0;
    switch (vk) {
        case VK_RETURN: return 0x1C;
        case VK_TAB:    return 0x0F;
        case VK_BACK:   return 0x0E;
        case VK_ESCAPE: return 0x01;
        case 0x25: case 0x27: case 0x26: case 0x28: *ext = 1;   /* the arrows */
            return vk == 0x25 ? 0x4B : vk == 0x27 ? 0x4D : vk == 0x26 ? 0x48 : 0x50;
        case 0x24: case 0x23: case 0x21: case 0x22: *ext = 1;   /* Home, End, PgUp, PgDn */
            return vk == 0x24 ? 0x47 : vk == 0x23 ? 0x4F : vk == 0x21 ? 0x49 : 0x51;
        case 0x2D: case 0x2E: *ext = 1;                        /* Insert, Delete */
            return vk == 0x2D ? 0x52 : 0x53;
        default: return (vk >= 0x70 && vk <= 0x7B) ? 0x3B + vk - 0x70 : 0;   /* F1…F12 */
    }
}

/* the WM_KEYDOWN / WM_KEYUP lParam: repeat count 1, the scan code, the
 * previous state and the transition */
static uint32_t key_lparam(int vk, int down, int modifiers) {
    int ext;
    int sc = scancode(vk, &ext);
    return 1u | ((uint32_t)sc << 16) | ((uint32_t)ext << 24) |
           ((modifiers & HWH_MOD_ALT) ? 1u << 29 : 0u) |
           (down ? 0u : (1u << 30) | (1u << 31));
}

/* TranslateMessage: the character of a key that has one */
static int translated(int vk) {
    switch (vk) {
        case VK_RETURN: return '\r';
        case VK_TAB:    return '\t';
        case VK_BACK:   return 0x08;
        case VK_ESCAPE: return 0x1B;
        default:        return 0;
    }
}

static void post_key(int vk, int down, int modifiers) {
    uint16_t hwnd = hal_focus_get();
    /* No window yet to receive it: before the engine has made its window,
     * Windows makes no key message at all. Posted to window 0 it comes
     * back to the engine as a thread message, which its loop reads as a
     * signal of its own: a character typed while the window opens skipped
     * the boot script, and the lobby then parked for half a minute. */
    if (!hwnd) return;
    { static int log = -1;                   /* RECOMP_LOG_MSG: where a key went */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[input] key %02X %s -> hwnd=%u\n", vk, down ? "down" : "up", hwnd); }
    /* a key pressed with Alt is a system key (WM_SYSKEYDOWN / WM_SYSKEYUP):
     * the accelerator table's Alt+F4 is one */
    uint16_t msg = (modifiers & HWH_MOD_ALT) ? (down ? 0x0104 : 0x0105) : (down ? WM_KEYDOWN : WM_KEYUP);
    hal_msg_post(hwnd, msg, (uint16_t)vk, key_lparam(vk, down, modifiers));
    int ch = translated(vk);
    if (down && ch && !(modifiers & (HWH_MOD_ALT | HWH_MOD_CONTROL)))
        hal_msg_post(hwnd, WM_CHAR, (uint16_t)ch, key_lparam(vk, down, modifiers));
}

void hwh_input_key(int vk, int down, int modifiers) {
    if (vk <= 0 || vk >= 256) return;
    g_mods = modifiers;
    if (vk == VK_SHIFT || vk == VK_CONTROL || vk == VK_MENU) return;   /* modifiers travel with the events */
    g_down[vk] = down;
    post_key(vk, down, modifiers);
}

void hwh_input_click(int x, int y) {
    hwh_input_mouse(HWH_MOUSE_MOVE, x, y, 0, 0);
    hwh_input_mouse(HWH_MOUSE_DOWN, x, y, 1, 0);
    hwh_input_mouse(HWH_MOUSE_UP, x, y, 0, 0);
}

/* the engine's alphabet is Windows Latin 1 */
static uint8_t latin1_byte(uint32_t u) {
    static const struct { uint16_t u; uint8_t b; } hi[27] = {
        {0x20AC, 0x80}, {0x201A, 0x82}, {0x0192, 0x83}, {0x201E, 0x84}, {0x2026, 0x85}, {0x2020, 0x86},
        {0x2021, 0x87}, {0x02C6, 0x88}, {0x2030, 0x89}, {0x0160, 0x8A}, {0x2039, 0x8B}, {0x0152, 0x8C},
        {0x017D, 0x8E}, {0x2018, 0x91}, {0x2019, 0x92}, {0x201C, 0x93}, {0x201D, 0x94}, {0x2022, 0x95},
        {0x2013, 0x96}, {0x2014, 0x97}, {0x02DC, 0x98}, {0x2122, 0x99}, {0x0161, 0x9A}, {0x203A, 0x9B},
        {0x0153, 0x9C}, {0x017E, 0x9E}, {0x0178, 0x9F}
    };
    if (u == 0) return 0;
    if (u < 0x80 || (u >= 0xA0 && u <= 0xFF)) return (uint8_t)u;
    for (unsigned i = 0; i < 27; i++)
        if (hi[i].u == u) return hi[i].b;
    return 0;                                   /* nothing in the engine's alphabet spells it */
}

void hwh_input_text(const uint16_t *utf16, int count) {
    uint16_t hwnd = hal_focus_get();
    if (!hwnd) return;                      /* as post_key: no window yet, no message */
    for (int i = 0; i < count; i++) {
        uint32_t u = utf16[i];
        if (u >= 0xD800 && u <= 0xDBFF) {        /* a surrogate pair: one character, no byte */
            if (i + 1 < count && utf16[i + 1] >= 0xDC00 && utf16[i + 1] <= 0xDFFF) i++;
            continue;
        }
        if (u >= 0xDC00 && u <= 0xDFFF) continue;
        uint8_t b = latin1_byte(u);
        { static int log = -1;                   /* RECOMP_LOG_MSG: each character as committed */
          if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
          if (log) fprintf(stderr, "[input] text U+%04X -> %02X\n", u, b); }
        if (!b) continue;
        int vk = 0;
        if (b == '\n' || b == '\r') { b = '\r'; vk = VK_RETURN; }
        else if (b == '\t') vk = VK_TAB;
        else if (b == 0x08) vk = VK_BACK;
        else if (b == 0x1B) vk = VK_ESCAPE;
        if (vk) post_key(vk, 1, g_mods);
        else hal_msg_post(hwnd, WM_CHAR, b, 1u);
    }
}

/* ── The wheel ── */

/* one scrolled line for whatever scrolls at the pointer */
static void scroll_line(int x, int y, int vertical, int code) {
    uint16_t w;
    int lx, ly;
    struct hal_win win;
    hit_test(x, y, &w, &lx, &ly);
    if (!hal_win_get(w, &win)) return;
    uint16_t msg = vertical ? WM_VSCROLL : WM_HSCROLL;
    if (!strcasecmp(win.cls, "scrollbar")) {    /* a scrollbar control notifies its parent */
        if (vertical == (win.style & 1)) hal_msg_post(win.parent, msg, (uint16_t)code, win.hwnd);
        return;
    }
    if (!strcasecmp(win.cls, "combobox")) {      /* the picker takes it itself: its list scrolls while it is down; closed, its choice turns over by a line */
        hal_msg_post(w, msg, (uint16_t)code, 0);
        return;
    }
    for (uint16_t h = w, guard = 0; h && guard++ < 8; ) {
        if (!hal_win_get(h, &win)) break;
        if (win.ws & (vertical ? WS_VSCROLL : WS_HSCROLL)) {
            hal_msg_post(h, msg, (uint16_t)code, 0);
            return;
        }
        h = win.parent;
    }
    /* No window here has a scroll style, and yet the engine's own windows
     * answer the message where they draw a bar themselves (the script page:
     * HWindow takes WM_VSCROLL without WS_VSCROLL). The window under the
     * pointer gets it, and its procedure decides. */
    hal_msg_post(w, msg, (uint16_t)code, 0);
}

void hwh_input_wheel(int x, int y, int precise, double dx, double dy, int phase, int modifiers) {
    (void)modifiers;
    if (phase == HWH_WHEEL_BEGAN) { g_acc_x = 0; g_acc_y = 0; }
    int lines_x = 0, lines_y = 0;
    if (precise) {
        g_acc_x += dx; g_acc_y += dy;
        lines_x = (int)(g_acc_x / PT_PER_LINE); g_acc_x -= lines_x * PT_PER_LINE;
        lines_y = (int)(g_acc_y / PT_PER_LINE); g_acc_y -= lines_y * PT_PER_LINE;
    } else {
        lines_x = (int)dx; lines_y = (int)dy;
    }
    /* macOS: a positive delta scrolls towards the top */
    for (int i = 0; i < lines_y; i++) scroll_line(x, y, 1, SB_LINEUP);
    for (int i = 0; i > lines_y; i--) scroll_line(x, y, 1, SB_LINEDOWN);
    for (int i = 0; i < lines_x; i++) scroll_line(x, y, 0, SB_LINELEFT);
    for (int i = 0; i > lines_x; i--) scroll_line(x, y, 0, SB_LINERIGHT);
}

/* ── The harness: RECOMP_INPUT_SCRIPT ──
 * "t:action;…" — each entry fires t seconds after the play opened.
 *   click,x,y   down,x,y   up,x,y   move,x,y   wheel,dy[,dx]
 *   key,VK[,mods] (a Windows virtual-key code, pressed and released; mods 1 shift, 2 control, 4 alt — held
 *                from the press until "mods,0", as a real modifier is held while the engine reads the key)
 *   mods,N      (hold those modifiers, or none with 0)
 *   cmd,ID      (hex: WM_COMMAND ID to the frame, as a menu pick posts it)
 *   menu[,N]    (the bar is about to open, and with N the drop-down at place N: the engine's enablers run,
 *                as before a real menu)
 *   text,chars  (\n Return, \t Tab, \b Backspace, \e Escape, \s space)
 *   char,XX     (a WM_CHAR of that byte, as TranslateMessage makes of Ctrl+C: 3)
 *   post,MSG,WP (a message to the frame, hex: "post,10,0" is WM_CLOSE, the close box's) */
static int g_script_done;
static uint32_t g_script_click_ms[16];   /* the clock at each scripted click, in firing order */
static int g_script_clicks;
/* The clock at a scripted click (nth, from 1); 0 before it fired. The
 * masters' tick 0 is the Play click: the capture seam and the pacing
 * anchor take the harness's own click for it. */
uint32_t hwh_input_script_click_ms(int nth) {
    return (nth > 0 && nth <= g_script_clicks && nth <= 16) ? g_script_click_ms[nth - 1] : 0;
}
/* The center of the topmost visible, enabled BUTTON whose title begins with
 * `prefix` (either case), in the frame's own space — the way to press a
 * dialog's button without guessing its pixels. 0 when there is none. */
int hwh_input_find_button(const char *prefix, int *x, int *y) {
    size_t n = strlen(prefix);
    for (int i = hal_win_count() - 1; i >= 0; i--) {
        uint16_t h = hal_win_hwnd(i);
        struct hal_win w;
        if (!hal_win_get(h, &w) || !w.visible || !w.enabled || w.w <= 0 || w.h <= 0) continue;
        if (strcasecmp(w.cls, "BUTTON") || strncasecmp(w.title, prefix, n)) continue;
        int ax, ay;
        origin_of(h, &ax, &ay);
        *x = ax + w.w / 2;
        *y = ay + w.h / 2;
        return 1;
    }
    return 0;
}
static void script_fire(const char *p) {
    static int script_down;   /* a scripted press is held across the moves that follow it, as a real drag holds it */
    int x = 0, y = 0;
    if (!strncmp(p, "click,", 6) || !strncmp(p, "down,", 5) || !strncmp(p, "up,", 3) || !strncmp(p, "move,", 5)) {
        sscanf(strchr(p, ',') + 1, "%d,%d", &x, &y);
        if (p[0] == 'c') {
            uint32_t at = hal_timegettime_ms();   /* the clock before the click's effect runs */
            if (g_script_clicks < 16) g_script_click_ms[g_script_clicks] = at;
            g_script_clicks++;
            hwh_input_click(x, y);
        }
        else if (p[0] == 'd') hwh_input_mouse(HWH_MOUSE_DOWN, x, y, 1, 0);
        else if (p[0] == 'u') hwh_input_mouse(HWH_MOUSE_UP, x, y, 0, 0);
        else hwh_input_mouse(HWH_MOUSE_MOVE, x, y, script_down, 0);
        if (p[0] == 'd') script_down = 1;
        if (p[0] == 'u') script_down = 0;
    } else if (!strncmp(p, "wheel,", 6)) {
        sscanf(p + 6, "%d", &y);
        hwh_input_wheel(g_ptr_x, g_ptr_y, 0, 0, y, HWH_WHEEL_CHANGED, 0);
    } else if (!strncmp(p, "char,", 5)) {   /* a character as TranslateMessage would make it (a control code: Ctrl+C is 3) */
        unsigned ch = 0;
        sscanf(p + 5, "%x", &ch);
        hal_msg_post(hal_focus_get(), WM_CHAR, (uint16_t)ch, 1u);
    } else if (!strncmp(p, "post,", 5)) {   /* a message to the frame, hex msg and wParam: "post,10,0" is WM_CLOSE */
        unsigned m = 0, w = 0;
        sscanf(p + 5, "%x,%x", &m, &w);
        hal_msg_post(hal_main_hwnd(), (uint16_t)m, (uint16_t)w, 0);
    } else if (!strncmp(p, "key,", 4)) {
        unsigned vk = 0;
        int mods = g_mods;
        sscanf(p + 4, "%x,%d", &vk, &mods);
        hwh_input_key((int)vk, 1, mods);
        hwh_input_key((int)vk, 0, mods);
    } else if (!strncmp(p, "mods,", 5)) {
        sscanf(p + 5, "%d", &g_mods);
    } else if (!strncmp(p, "cmd,", 4)) {
        unsigned id = 0;
        sscanf(p + 4, "%x", &id);
        hwh_menu_pick((int)id);   /* as a pick on the menu bar: the same WM_COMMAND, the Mac's way for the one the engine cannot do */
    } else if (!strncmp(p, "menu", 4)) {
        int popup = -1;                      /* "menu,N": the drop-down at place N is about to show as well */
        sscanf(p + 4, ",%d", &popup);
        hwh_menu_will_open(popup);   /* the bar is about to open: the engine's enablers run, as before a real menu */
    } else if (!strncmp(p, "push,", 5)) {   /* "push,Don't Save": the topmost button whose title begins so, pressed at its own center */
        int bx_, by_;
        if (hwh_input_find_button(p + 5, &bx_, &by_)) hwh_input_click(bx_, by_);
        else fprintf(stderr, "[input] push: no button \"%s\"\n", p + 5);
    } else if (!strncmp(p, "text,", 5)) {
        for (const char *s = p + 5; *s; s++) {
            uint16_t u = (uint8_t)*s;
            if (*s == '\\' && s[1]) {
                s++;
                u = *s == 'n' ? '\r' : *s == 't' ? '\t' : *s == 'b' ? 0x08 : *s == 'e' ? 0x1B : *s == 's' ? ' ' : *s;
            }
            hwh_input_text(&u, 1);
        }
    }
    fprintf(stderr, "[input] script: %s @%u ms\n", p, hal_timegettime_ms());   /* the clock the capture's t0 comes from */
}

void hwh_input_script_poll(void) {
    static const char *script;
    static int idx, primed;
    static int pending;                  /* a due time is set; it may be zero, the clock at the window's opening */
    static uint32_t due;                /* the guest ms the next entry is due */
    static int push_waits;               /* a "push," entry's button has not appeared yet */
    if (!script) script = getenv("RECOMP_INPUT_SCRIPT");
    if (!script || !*script) return;
    static uint32_t t0;
    static int based;
    /* The times count from the play's title; RECOMP_INPUT_FROM_BOOT counts
     * them from the window's opening instead, for a drive that never opens
     * a play by title (the editor, a menu). An entry at t=0 fires at the
     * first poll, before the guest's first PeekMessage: a key typed before
     * the engine ever pumps, as a keystroke that lands during the window's
     * opening does. The engine's clock can still read zero at that poll. */
    if (!based) {
        if (g_title_hhi_ms) t0 = g_title_hhi_ms;
        else if (getenv("RECOMP_INPUT_FROM_BOOT")) t0 = hal_timegettime_ms();
        else return;                        /* the play's title sets the base */
        based = 1;
    }
    uint32_t now = hal_timegettime_ms();
    if (!primed) {
        primed = 1;
        float t = 0;
        if (sscanf(script, "%f:", &t) == 1) { due = t0 + (uint32_t)(t * 1000.0f); pending = 1; }
    }
    if (pending && (int32_t)(now - due) >= 0) {
        const char *p = script;
        for (int k = 0; k < idx && p; k++) { p = strchr(p, ';'); if (p) p++; }
        if (p) {
            char entry[256];
            const char *q = strchr(p, ';');
            size_t n = q ? (size_t)(q - p) : strlen(p);
            if (n < sizeof entry) {
                memcpy(entry, p, n);
                entry[n] = 0;
                const char *act = strchr(entry, ':') ? strchr(entry, ':') + 1 : entry;
                int bx_, by_;
                /* a "push," entry's button may not exist yet — a prompt the
                 * engine is about to raise: the entry waits for it, half a
                 * second at a time, a minute at most */
                if (!strncmp(act, "push,", 5) && !hwh_input_find_button(act + 5, &bx_, &by_) && push_waits++ < 120) {
                    due = now + 500;
                    pending = 1;
                    return;
                }
                push_waits = 0;
                script_fire(act);
            }
            idx++;
            float t = 0;
            if (q && sscanf(q + 1, "%f:", &t) == 1) { due = t0 + (uint32_t)(t * 1000.0f); pending = 1; }
            else pending = 0;
        } else pending = 0;
    }
    (void)g_script_done;
}
