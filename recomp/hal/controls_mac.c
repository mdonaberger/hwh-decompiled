/* controls_mac.c — USER's built-in control classes: the window procedures
 * of the windows the engine creates in those classes and never registers.
 * The editor makes a COMBOBOX (CBS_DROPDOWNLIST: the picker under the
 * character and voice fields), a vertical SCROLLBAR and, in its Actions
 * picker, a LISTBOX.
 *
 * A built-in control owns its window: none of its messages reach the
 * engine's own window procedure (user16_mac.c routes them here, as Windows
 * does by the window's class), and it tells its parent what happened with
 * WM_COMMAND: its id in wParam, and lParam its window in the low word and
 * the notification code in the high one (Windows 3.1's own shape; below).
 *
 * Its picture is not drawn where it stands: the engine blits its whole
 * scene over the window, which would wipe it. Each control keeps its own
 * picture, redrawn when its state changes, and hwh_controls_composite puts
 * the controls over the frame before it is shown — above their parent's
 * painting, as a child window is under Windows.
 *
 * The look is the Mac's, the golden masters' platform: a white field with a
 * one-pixel frame, the text in the font the engine set, a dropped list as a
 * white box with the highlighted row in black. */
#include <ctype.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "font_mac.h"
#include "input_mac.h"

extern CPU *g_cpup;
extern uint8_t g_pal[256 * 4];            /* BGRA: the palette the frame shows in */
extern uint8_t g_idx[640 * 460];          /* the frame itself (main_arm64.c) */
extern int hal_win_above(uint16_t a, uint16_t b);
extern void hal_validate(uint16_t hwnd);
extern hwh_font_t *hwh_gdi_font(uint16_t hfont);

enum {
    WM_SETFOCUS = 0x0007, WM_KILLFOCUS = 0x0008, WM_ENABLE = 0x000A,
    WM_SETTEXT = 0x000C, WM_GETTEXT = 0x000D, WM_GETTEXTLENGTH = 0x000E,
    WM_PAINT = 0x000F, WM_ERASEBKGND = 0x0014, WM_SHOWWINDOW = 0x0018,
    WM_GETDLGCODE = 0x002F, WM_NCCREATE = 0x0081, WM_SETCURSOR = 0x0020,
    WM_SETFONT = 0x0030, WM_GETFONT = 0x0031,
    WM_KEYDOWN = 0x0100, WM_CHAR = 0x0102, WM_SYSKEYDOWN = 0x0104, WM_COMMAND = 0x0111,
    WM_HSCROLL = 0x0114, WM_VSCROLL = 0x0115,
    WM_MOUSEMOVE = 0x0200, WM_LBUTTONDOWN = 0x0201, WM_LBUTTONUP = 0x0202, WM_LBUTTONDBLCLK = 0x0203,
    /* virtual keys */
    VK_PRIOR = 0x21, VK_NEXT = 0x22, VK_END = 0x23, VK_HOME = 0x24,
    VK_LEFT = 0x25, VK_UP = 0x26, VK_RIGHT = 0x27, VK_DOWN = 0x28,
    VK_TAB = 0x09, VK_CANCEL = 0x03, VK_SHIFT = 0x10,
    VK_RETURN = 0x0D, VK_SPACE = 0x20, VK_ESCAPE = 0x1B
};
enum { DLGC_WANTARROWS = 0x0001, DLGC_WANTCHARS = 0x0080, WM_SETREDRAW = 0x0005 };

#define WM_USER 0x0400
/* ── COMBOBOX ── */
/* Windows 3.1 numbers a control's messages from WM_USER — the table the
 * engine was built against (.vm/bc31/include/windows.h:4754-4780). Win32
 * moved these to 0x0140 and up; the engine sends the Windows 3.1 numbers. */
enum {
    CB_GETEDITSEL = WM_USER + 0, CB_LIMITTEXT = WM_USER + 1, CB_SETEDITSEL = WM_USER + 2,
    CB_ADDSTRING = WM_USER + 3, CB_DELETESTRING = WM_USER + 4, CB_DIR = WM_USER + 5,
    CB_GETCOUNT = WM_USER + 6, CB_GETCURSEL = WM_USER + 7, CB_GETLBTEXT = WM_USER + 8,
    CB_GETLBTEXTLEN = WM_USER + 9, CB_INSERTSTRING = WM_USER + 10, CB_RESETCONTENT = WM_USER + 11,
    CB_FINDSTRING = WM_USER + 12, CB_SELECTSTRING = WM_USER + 13, CB_SETCURSEL = WM_USER + 14,
    CB_SHOWDROPDOWN = WM_USER + 15, CB_GETITEMDATA = WM_USER + 16, CB_SETITEMDATA = WM_USER + 17,
    CB_GETDROPPEDCONTROLRECT = WM_USER + 18, CB_SETITEMHEIGHT = WM_USER + 19,
    CB_GETITEMHEIGHT = WM_USER + 20, CB_SETEXTENDEDUI = WM_USER + 21, CB_GETEXTENDEDUI = WM_USER + 22,
    CB_GETDROPPEDSTATE = WM_USER + 23, CB_FINDSTRINGEXACT = WM_USER + 24
};
enum { CBN_SELCHANGE = 1, CBN_SETFOCUS = 3, CBN_KILLFOCUS = 4, CBN_DROPDOWN = 7,
       CBN_CLOSEUP = 8, CBN_SELENDOK = 9, CBN_SELENDCANCEL = 10 };
#define CBS_SORT 0x0100
#define CB_ERR (-1)

/* ── SCROLLBAR ── */
#define SBS_VERT 0x0001
enum { SB_LINEUP = 0, SB_LINEDOWN = 1, SB_PAGEUP = 2, SB_PAGEDOWN = 3,
       SB_THUMBPOSITION = 4, SB_THUMBTRACK = 5,
       SB_LINELEFT = 0, SB_LINERIGHT = 1, SB_PAGELEFT = 2, SB_PAGERIGHT = 3 };
/* the scroll API's bar selectors: a window's own bars, or a scroll bar control */
enum { SB_HORZ = 0, SB_VERT = 1, SB_CTL = 2 };

/* ── The records ── */
#define MAXCTL 1024
struct ctl {
    int used;
    uint16_t hwnd, font;
    int closed_h, item_h_set;          /* combobox: the selection field's height, a list row's (a listbox's row, set for it) */
    int sel, hover;                    /* combobox: the chosen row; the row the list highlights. listbox: the chosen row */
    int dropped, captured, opening;    /* combobox: the list is down; it holds the pointer; the list went up on this press */
    int list_up, dy, bar_press;        /* combobox: its list opened over the field; how far the window was raised for it; the press on its bar */
    char **items; int *data;           /* combobox, listbox: the list's strings, and each row's data */
    int nitems, cap;
    int pos, min, max, page;           /* scrollbar: position, range, a page */
    int pressed;                       /* button: held down */
    int check;                         /* button: a check box's or a radio button's mark (a 3-state's: 0, 1 or 2) */
    char *etext;                       /* edit: its text; top is then how far it is scrolled to the left */
    int caret, anchor;                 /* edit: the caret's place, and where a selection starts (the same: none) */
    int dragging, drag0, pos0;         /* scrollbar: the thumb is being dragged. a list's: its bar's thumb, from row pos0 */
    int top, tracking;                 /* a list's first standing row. listbox: the press that chose a row follows the pointer */
    uint8_t *pix;                      /* the picture: palette indices, row-major */
    int pw, ph;
    int dirty, shown_h;                /* stale?, and how many of its rows stand */
};
static struct ctl g_ctl[MAXCTL];

/* A window's own (non-client) scroll bars, for SB_HORZ and SB_VERT:
 * [hwnd][bar]. State only: the engine has made no such bar. */
static struct { int used, pos, min, max; } g_wbar[MAXCTL][2];

static struct ctl *ctl_of(uint16_t hwnd) {
    if (hwnd < 1 || hwnd > MAXCTL) return NULL;
    struct ctl *c = &g_ctl[hwnd - 1];
    if (!c->used) {
        memset(c, 0, sizeof *c);
        c->used = 1;
        c->hwnd = hwnd;
        c->sel = CB_ERR;
        c->hover = CB_ERR;
        c->min = 0; c->max = 100;
    }
    return c;
}

static int class_is(const struct hal_win *w, const char *name) {
    char low[24];
    unsigned i;
    for (i = 0; i + 1 < sizeof low && w->cls[i]; i++)
        low[i] = (char)tolower((unsigned char)w->cls[i]);
    low[i] = 0;
    return !strcmp(low, name);
}

/* where a control takes the pointer: a dropdown list that is up takes its
 * whole window; closed, only its selection field */
int hwh_control_hittest(uint16_t hwnd, int lx, int ly) {
    struct hal_win w;
    if (!hal_win_get(hwnd, &w) || !class_is(&w, "combobox")) return 1;
    struct ctl *c = ctl_of(hwnd);
    if (!c) return 1;
    if (c->dropped) return 1;
    (void)lx;
    return ly >= 0 && ly < (c->closed_h > 0 ? c->closed_h : w.h);
}

/* the scrollbar record of a window the engine made in that class, or NULL */
static struct ctl *bar_of(uint16_t hwnd) {
    struct hal_win w;
    if (!hal_win_get(hwnd, &w) || !class_is(&w, "scrollbar")) return NULL;
    return ctl_of(hwnd);
}

/* ── Guest memory ── */
static char *read_far_str(uint32_t lp) {
    CPU *cpu = g_cpup;
    uint16_t off = (uint16_t)lp, seg = (uint16_t)(lp >> 16);
    if (!cpu || !seg) return NULL;
    size_t n = 0;
    while (n < 2048 && mem_read8(cpu, seg, (uint16_t)(off + n))) n++;
    char *s = malloc(n + 1);
    if (!s) return NULL;
    for (size_t i = 0; i < n; i++) s[i] = (char)mem_read8(cpu, seg, (uint16_t)(off + i));
    s[n] = 0;
    return s;
}

/* write s and its terminator into guest memory at a far pointer */
static void write_far_str(uint32_t lp, const char *s) {
    if (!g_cpup || !(lp >> 16)) return;
    for (size_t k = 0; k <= strlen(s); k++)
        mem_write8(g_cpup, (uint16_t)(lp >> 16), (uint16_t)((lp & 0xFFFF) + k), (uint8_t)s[k]);
}

/* write a 16-bit int into guest memory at a far pointer */
static void write_far_int(uint32_t lp, int v) {
    if (!g_cpup || !(lp >> 16)) return;
    mem_write16(g_cpup, (uint16_t)(lp >> 16), (uint16_t)lp, (uint16_t)(int16_t)v);
}

/* ── Telling the parent ──
 * Windows 3.1's control notifications, as its own controls send them
 * (USER.EXE, the list box's at 0x38794 and the button's at 0x269B2, the
 * call's arguments pushed left to right): WM_COMMAND with the control's
 * id in wParam, and lParam the control's window in its low word and the
 * notification code in its high one — BN_CLICKED 0, LBN_SELCHANGE 1,
 * CBN_SELCHANGE 1 … and the edit's EN_SETFOCUS 0x100, EN_CHANGE 0x300,
 * EN_UPDATE 0x400, EN_ERRSPACE 0x500 whole. The engine reads them so: the
 * dialog host (seg094_0293) takes the window from lParam's low word and the
 * code from its high one, and the frame (seg095_11CC) CBN_SELENDOK 9,
 * CBN_DROPDOWN 7 and CBN_CLOSEUP 8 there. (The port had the code in
 * wParam's high byte and lParam the window alone: every code read 0, a
 * button's click — so the buttons worked and the list's, the picker's and
 * the edit's notifications never reached their handlers.) */
static void notify(const struct hal_win *w, int code) {
    hal_msg_post(w->parent, WM_COMMAND, w->ctrlid, ((uint32_t)(code & 0xFFFF) << 16) | w->hwnd);
}

/* ── Pictures: palette indices in a row-major buffer ── */
struct pic { uint8_t *pix; int w, h; };

/* the palette entry nearest a color: the frame's own white and black */
static uint8_t nearest(int r, int g, int b) {
    unsigned best = 0xFFFFFFFFu;
    uint8_t bi = 0;
    for (unsigned i = 0; i < 256; i++) {
        int dr = (int)g_pal[i * 4 + 2] - r, dg = (int)g_pal[i * 4 + 1] - g, db = (int)g_pal[i * 4 + 0] - b;
        unsigned d = (unsigned)(dr * dr + dg * dg + db * db);
        if (d < best) { best = d; bi = (uint8_t)i; }
    }
    return bi;
}

static void pic_fill(struct pic p, int x, int y, int w, int h, uint8_t c) {
    if (x < 0) { w += x; x = 0; }
    if (y < 0) { h += y; y = 0; }
    if (x + w > p.w) w = p.w - x;
    if (y + h > p.h) h = p.h - y;
    for (int r = 0; r < h; r++)
        if (w > 0) memset(p.pix + (size_t)(y + r) * p.w + x, c, (size_t)w);
}

static void pic_frame(struct pic p, int x, int y, int w, int h, uint8_t c) {
    if (w < 2 || h < 2) return;
    pic_fill(p, x, y, w, 1, c);
    pic_fill(p, x, y + h - 1, w, 1, c);
    pic_fill(p, x, y, 1, h, c);
    pic_fill(p, x + w - 1, y, 1, h, c);
}

/* s with its cell's top row on y, cut at the column `right` */
static void pic_text(struct pic p, int x, int y, const char *s, hwh_font_t *f, uint8_t fg, int right) {
    if (!f || !s) return;
    int len = (int)strlen(s);
    int h = 12;
    hwh_font_metrics(f, &h, NULL, NULL, NULL, NULL, NULL);
    int adv = hwh_font_extent(f, (const uint8_t *)s, len);
    if (adv <= 0) return;
    int stride = adv + 1;
    uint8_t *mask = calloc((size_t)h * (size_t)stride, 1);
    if (!mask) return;
    hwh_font_draw(f, (const uint8_t *)s, len, mask, stride);
    int lim = right < p.w ? right : p.w;
    for (int r = 0; r < h && y + r < p.h; r++) {
        if (y + r < 0) continue;
        for (int c = 0; c < adv && x + c < lim; c++)
            if (mask[r * stride + c] && x + c >= 0)
                p.pix[(size_t)(y + r) * p.w + x + c] = fg;
    }
    free(mask);
}

/* arrowheads `n` pixels across, their base on the named side of (x, y) */
static void pic_arrow_down(struct pic p, int x, int y, int n, uint8_t c) {
    for (int r = 0; r < (n + 1) / 2; r++) pic_fill(p, x + r, y + r, n - 2 * r, 1, c);
}
static void pic_arrow_up(struct pic p, int x, int y, int n, uint8_t c) {
    for (int r = 0; r < (n + 1) / 2; r++) pic_fill(p, x + r, y + (n + 1) / 2 - 1 - r, n - 2 * r, 1, c);
}
static void pic_arrow_right(struct pic p, int x, int y, int n, uint8_t c) {
    for (int k = 0; k < (n + 1) / 2; k++) pic_fill(p, x + k, y + k, 1, n - 2 * k, c);
}
static void pic_arrow_left(struct pic p, int x, int y, int n, uint8_t c) {
    for (int k = 0; k < (n + 1) / 2; k++) pic_fill(p, x + (n + 1) / 2 - 1 - k, y + k, 1, n - 2 * k, c);
}

static hwh_font_t *font_of(const struct ctl *c) { return c->font ? hwh_gdi_font(c->font) : NULL; }
static int font_h(const struct ctl *c) {
    int h = 12;
    hwh_font_metrics(font_of(c), &h, NULL, NULL, NULL, NULL, NULL);
    return h;
}

/* ── macOS (Aqua) control chrome ──
 * The engine builds its dialogs from Win16 child windows drawn into the
 * indexed frame, so a real NSButton/NSPopUpButton cannot simply be placed
 * over them without a second, re-entrant event path. Their look is drawn
 * here instead: rounded fields, vertical shading, a blue default button and
 * a blue selection highlight — the Aqua appearance the rest of the port
 * uses (NSAlert, the RT_DIALOG panel, NSMenu). Colours are the palette
 * entries nearest the Aqua greys/blues; the frame stays 8-bpp and every
 * message, hit test and state field of the control is untouched. */
static uint8_t aqua(int r, int g, int b) { return nearest(r, g, b); }

/* Row inset of a rounded rectangle of height h and corner radius. */
static int round_inset(int r, int h, int radius) {
    int d = (r < radius) ? radius - 1 - r
          : (r >= h - radius) ? radius - 1 - (h - 1 - r) : 0;
    return d < 0 ? 0 : d;
}
static void pic_round_fill(struct pic p, int x, int y, int w, int h, uint8_t c, int radius) {
    if (w <= 0 || h <= 0) return;
    if (radius > h / 2) radius = h / 2;
    for (int r = 0; r < h; r++) {
        int inset = round_inset(r, h, radius);
        if (inset > w / 2) inset = w / 2;
        pic_fill(p, x + inset, y + r, w - 2 * inset, 1, c);
    }
}
static void pic_round_frame(struct pic p, int x, int y, int w, int h, uint8_t c, int radius) {
    if (w <= 0 || h <= 0) return;
    if (radius > h / 2) radius = h / 2;
    for (int r = 0; r < h; r++) {
        int inset = round_inset(r, h, radius);
        if (inset > w / 2) inset = w / 2;
        if (w - 2 * inset <= 0) continue;
        pic_fill(p, x + inset, y + r, 1, 1, c);
        pic_fill(p, x + w - 1 - inset, y + r, 1, 1, c);
    }
    pic_fill(p, x + radius, y, w - 2 * radius, 1, c);
    pic_fill(p, x + radius, y + h - 1, w - 2 * radius, 1, c);
}
static void pic_gradient(struct pic p, int x, int y, int w, int h,
                          uint8_t top, uint8_t bottom, int radius) {
    if (w <= 0 || h <= 0) return;
    if (radius > h / 2) radius = h / 2;
    for (int r = 0; r < h; r++) {
        int inset = round_inset(r, h, radius);
        if (inset > w / 2) inset = w / 2;
        pic_fill(p, x + inset, y + r, w - 2 * inset, 1, r * 2 < h ? top : bottom);
    }
}

/* The Aqua greys used by a push button / popup field. */
#define AQUA_FACE_TOP   aqua(255, 255, 255)
#define AQUA_FACE_BOT   aqua(232, 233, 235)
#define AQUA_EDGE       aqua(150, 151, 154)
#define AQUA_INK         aqua(28, 28, 30)
#define AQUA_BLUE        aqua(0, 90, 214)
#define AQUA_BLUE_DARK   aqua(0, 64, 160)
#define AQUA_BLUE_INK    aqua(255, 255, 255)
#define AQUA_HILITE      aqua(10, 106, 232)
#define AQUA_HILITE_INK  aqua(255, 255, 255)
#define AQUA_RADIUS      4

/* a control's corner in the frame's space: a child sits in its parent's
 * client area, and the frame's client corner is the origin of the space */
static int corner(uint16_t hwnd, int *ax, int *ay) {
    int x = 0, y = 0;
    for (uint16_t p = hwnd, guard = 0; p && guard++ < 8; ) {
        struct hal_win pw;
        if (!hal_win_get(p, &pw)) return 0;
        if (!pw.parent) break;
        x += pw.x; y += pw.y;
        p = pw.parent;
    }
    *ax = x; *ay = y;
    return 1;
}

/* the window and every window above it are showing */
static int showing(uint16_t hwnd) {
    for (uint16_t p = hwnd, guard = 0; p && guard++ < 8; ) {
        struct hal_win w;
        if (!hal_win_get(p, &w)) return 0;
        if (!w.visible) return 0;
        if (!w.parent) return 1;
        p = w.parent;
    }
    return 1;
}

/* cut a rectangle in the frame's space down to the client areas of the
 * control's ancestors: a child shows nowhere else */
static void clip_parents(uint16_t hwnd, int *cx, int *cy, int *cw, int *ch) {
    for (uint16_t p = hwnd, guard = 0; p && guard++ < 8; ) {
        struct hal_win w;
        if (!hal_win_get(p, &w) || !w.parent) return;
        int ox, oy;
        if (!corner(p, &ox, &oy)) return;
        int x0 = *cx > ox ? *cx : ox, y0 = *cy > oy ? *cy : oy;
        int x1 = *cx + *cw < ox + w.w ? *cx + *cw : ox + w.w;
        int y1 = *cy + *ch < oy + w.h ? *cy + *ch : oy + w.h;
        *cx = x0; *cy = y0;
        *cw = x1 > x0 ? x1 - x0 : 0;
        *ch = y1 > y0 ? y1 - y0 : 0;
        p = w.parent;
    }
}

static int item_h(const struct ctl *c) { return c->item_h_set > 0 ? c->item_h_set : font_h(c) + 1; }
static int closed_h(const struct ctl *c) { return c->closed_h > 0 ? c->closed_h : item_h(c) + 2; }
#define COMBO_ARROW 7                         /* the down arrow beside the selection */
#define LB_BAR 11                             /* a list's scroll bar, at its right edge — a dropped list's or a list box's */

/* The dropped list: under the field in the window's own rectangle, or over
 * it in a window combo_place_list raised. Rows past its height are reached
 * by the bar at its right edge, by the wheel, or by the keys, as a list
 * box's are. */
static int combo_list_y(const struct ctl *c) { return c->list_up ? 0 : closed_h(c); }
/* rows that stand whole in the list */
static int combo_rows(const struct ctl *c, const struct hal_win *w) {
    int inner = w->h - closed_h(c) - 2;
    return inner > 0 ? inner / item_h(c) : 0;
}
static int combo_scrolls(const struct ctl *c, const struct hal_win *w) { return c->nitems > combo_rows(c, w); }
/* the width of the rows' field: the window less its frame, less its bar */
static int combo_text_w(const struct ctl *c, const struct hal_win *w) { return w->w - 2 - (combo_scrolls(c, w) ? LB_BAR : 0); }
static int combo_max_top(const struct ctl *c, const struct hal_win *w) {
    int rows = combo_rows(c, w);
    return c->nitems > rows ? c->nitems - rows : 0;
}
/* the row the list lights — the one under the pointer, else the chosen one; CB_ERR for none */
static int combo_lit(const struct ctl *c) {
    if (c->hover >= 0 && c->hover < c->nitems) return c->hover;
    return c->sel >= 0 && c->sel < c->nitems ? c->sel : CB_ERR;
}
/* the first row kept in the list, within its range. The view moves on its own — the bar, the wheel — and
 * neither the chosen row nor the lit one holds it back */
static void combo_clamp(struct ctl *c, const struct hal_win *w) {
    if (c->top < 0) c->top = 0;
    if (c->top > combo_max_top(c, w)) c->top = combo_max_top(c, w);
}
static void combo_set_top(struct ctl *c, const struct hal_win *w, int top) {
    if (top < 0) top = 0;
    if (top > combo_max_top(c, w)) top = combo_max_top(c, w);
    c->top = top;
    c->dirty = 1;
}
/* its bar's thumb: where it starts and how long, in a track two pixels in from the list's ends */
static void combo_thumb(const struct ctl *c, const struct hal_win *w, int *at, int *len) {
    int track = w->h - closed_h(c) - 4, rows = combo_rows(c, w), max = combo_max_top(c, w);
    *len = c->nitems > 0 && rows > 0 ? track * rows / c->nitems : track;
    if (*len < 12) *len = 12;
    if (*len > track) *len = track;
    *at = combo_list_y(c) + 2 + (max > 0 ? (track - *len) * c->top / max : 0);
}
/* light a row (-1, none) and bring it into view, as the keys and type-ahead move the light */
static void combo_light(struct ctl *c, const struct hal_win *w, int idx) {
    if (idx < 0 || idx >= c->nitems) idx = CB_ERR;
    c->hover = idx;
    combo_clamp(c, w);
    if (idx >= 0) {
        int rows = combo_rows(c, w);
        if (idx < c->top) c->top = idx;
        if (rows > 0 && idx >= c->top + rows) c->top = idx - rows + 1;
    }
    c->dirty = 1;
}

static void combo_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    hwh_font_t *f = font_of(c);
    int fh = font_h(c), ih = item_h(c), ch = closed_h(c), lh = p.h - ch;
    int fy = c->list_up ? lh : 0;                           /* the selection field's top: under a list that opened upward */
    if (ch > p.h) ch = p.h;
    int radius = AQUA_RADIUS;
    /* the closed popup field: a rounded, shaded capsule with an Aqua edge */
    pic_round_fill(p, 0, fy, p.w, ch, AQUA_FACE_BOT, radius);
    pic_gradient(p, 1, fy + 1, p.w - 2, ch - 2, AQUA_FACE_TOP, AQUA_FACE_BOT, radius - 1);
    pic_round_frame(p, 0, fy, p.w, ch, AQUA_EDGE, radius);
    if (c->sel >= 0 && c->sel < c->nitems)
        pic_text(p, 6, fy + 1 + (ch - 2 - fh) / 2, c->items[c->sel], f, AQUA_INK, p.w - COMBO_ARROW - 10);
    /* the up/down disclosure chevrons at the field's right edge */
    uint8_t ink = AQUA_INK;
    pic_arrow_up(p, p.w - COMBO_ARROW - 3, fy + 2, 5, ink);
    pic_arrow_down(p, p.w - COMBO_ARROW - 3, fy + ch - 6, 5, ink);
    c->shown_h = c->list_up ? p.h : ch;
    if (!c->dropped) return;
    int ly = combo_list_y(c);                               /* the list, while it is down */
    if (lh <= 0) return;
    combo_clamp(c, w);
    int rows = combo_rows(c, w), tw = combo_text_w(c, w), lit = combo_lit(c);
    pic_fill(p, 0, ly, p.w, lh, AQUA_FACE_TOP);
    pic_frame(p, 0, ly, p.w, lh, AQUA_EDGE);
    for (int i = c->top; i < c->nitems && i < c->top + rows; i++) {
        int iy = ly + 1 + (i - c->top) * ih;
        if (i == lit) {
            pic_fill(p, 1, iy, tw, ih, AQUA_HILITE);
            pic_text(p, 4, iy, c->items[i], f, AQUA_HILITE_INK, 1 + tw);
        } else {
            pic_text(p, 4, iy, c->items[i], f, AQUA_INK, 1 + tw);
        }
    }
    if (combo_scrolls(c, w)) {                              /* its bar: a track and a thumb, no arrows */
        int at, len, bx = tw + 1;
        combo_thumb(c, w, &at, &len);
        pic_fill(p, bx, ly + 1, p.w - 1 - bx, lh - 2, aqua(236, 236, 236));
        pic_fill(p, bx + 2, at, p.w - 1 - bx - 4, len, aqua(160, 160, 164));
    }
    c->shown_h = p.h;
}

/* RECOMP_LOG_MSG: what a control does with the pointer, for the harness */
static void ctl_log(const char *fmt, ...) {
    static int log = -1;
    va_list ap;
    if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
    if (!log) return;
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    fputc('\n', stderr);
    va_end(ap);
}

/* Where the dropped list stands: in the window's own rectangle under the
 * field when it holds whole inside the parent's client area; else as a
 * Windows dropdown does when the screen ends under it — over the field.
 * The window is raised by the list's height until the list closes, so the
 * field stays where the engine put it and the list has the room above.
 * Where neither side takes it, the roomier one does. */
static void combo_place_list(struct ctl *c, const struct hal_win *w) {
    int x, y;
    c->list_up = 0;
    c->dy = 0;
    if (!corner(c->hwnd, &x, &y)) return;
    int cx = 0, cy = 0, cw = 640, ch = 460;                  /* the frame's client area */
    if (w->parent) clip_parents(w->parent, &cx, &cy, &cw, &ch);
    int lh = w->h - closed_h(c);
    int below = cy + ch - (y + closed_h(c)), above = y - cy;
    if (lh <= below || (lh > above && below >= above)) return;
    c->list_up = 1;
    c->dy = -lh;
    hal_win_shift(c->hwnd, 0, c->dy);
}

static void combo_drop(struct ctl *c, const struct hal_win *w) {
    if (c->dropped) return;
    c->dropped = 1;
    c->captured = 1;
    c->hover = CB_ERR;
    c->bar_press = c->dragging = 0;
    c->top = c->sel >= 0 ? c->sel : 0;        /* a list that has to scroll opens on the chosen row */
    combo_clamp(c, w);
    combo_place_list(c, w);
    hal_capture_set(w->hwnd);
    notify(w, CBN_DROPDOWN);
    c->dirty = 1;
    ctl_log("hwnd=%u drop: field %d, row height %d, %d rows whole of %d, list %s, window raised %d",
            w->hwnd, closed_h(c), item_h(c), combo_rows(c, w), c->nitems,
            c->list_up ? "over the field" : "under the field", c->dy);
}

static void combo_close(struct ctl *c, const struct hal_win *w, int ok) {
    if (!c->dropped) return;
    c->dropped = 0;
    c->hover = CB_ERR;
    c->bar_press = c->dragging = 0;
    if (c->dy) { hal_win_shift(c->hwnd, 0, -c->dy); c->dy = 0; }   /* the window comes back where the engine put it */
    c->list_up = 0;
    if (c->captured) { hal_capture_set(0); c->captured = 0; }
    notify(w, ok ? CBN_SELENDOK : CBN_SELENDCANCEL);
    notify(w, CBN_CLOSEUP);
    c->dirty = 1;
}

static void combo_select(struct ctl *c, const struct hal_win *w, int idx, int tell) {
    if (idx < 0 || idx >= c->nitems) idx = CB_ERR;
    int changed = idx != c->sel;
    c->sel = idx;
    c->dirty = 1;
    if (changed && tell) notify(w, CBN_SELCHANGE);
}

/* the row the pointer is on in a dropped list, or CB_ERR: its bar, its
 * field, past the last row that stands whole */
static int item_at(struct ctl *c, uint32_t lp) {
    int ly = (int16_t)(lp >> 16), lx = (int16_t)lp;
    struct hal_win w;
    if (!hal_win_get(c->hwnd, &w)) return CB_ERR;
    int inner = ly - combo_list_y(c) - 1, row = inner >= 0 ? inner / item_h(c) : -1;
    if (lx < 0 || lx >= combo_text_w(c, &w) || row < 0 || row >= combo_rows(c, &w)) return CB_ERR;
    int i = c->top + row;
    return (i >= 0 && i < c->nitems) ? i : CB_ERR;
}

/* the pointer's place in this control as it stands now, packed as a mouse
 * message's lParam: a message carries where the pointer was when it was
 * posted, and for a list that opened upward that may have been against the
 * window's old place */
static uint32_t pointer_lp(uint16_t hwnd) {
    int px, py, ox, oy;
    hal_pointer_pos(&px, &py);
    if (!corner(hwnd, &ox, &oy)) return 0;
    return ((uint32_t)(uint16_t)(py - oy) << 16) | (uint16_t)(px - ox);
}

/* the first row that matches s from `start` on (the row after it, around
 * the list; start = -1 is the whole list), exactly or by its opening */
static int combo_find(const struct ctl *c, const char *s, int start, int exact) {
    if (c->nitems <= 0) return CB_ERR;
    int first = ((start + 1) % c->nitems + c->nitems) % c->nitems;
    for (int k = 0; k < c->nitems; k++) {
        int i = (first + k) % c->nitems;
        if (exact ? !strcmp(c->items[i], s) : !strncasecmp(c->items[i], s, strlen(s))) return i;
    }
    return CB_ERR;
}

/* where a sorted list keeps s; an unsorted one takes it at its end */
static int combo_slot(const struct ctl *c, const struct hal_win *w, const char *s) {
    if (!(w->style & CBS_SORT)) return c->nitems;
    int i = 0;
    while (i < c->nitems && strcasecmp(c->items[i], s) < 0) i++;
    return i;
}

/* the list with room for one more row: both arrays grow together or not at all */
static int combo_grow(struct ctl *c) {
    if (c->nitems < c->cap) return 1;
    int cap = c->cap ? c->cap * 2 : 16;
    char **items = malloc((size_t)cap * sizeof *items);
    int *data = malloc((size_t)cap * sizeof *data);
    if (!items || !data) { free(items); free(data); return 0; }
    if (c->nitems) {
        memcpy(items, c->items, (size_t)c->nitems * sizeof *items);
        memcpy(data, c->data, (size_t)c->nitems * sizeof *data);
    }
    free(c->items); free(c->data);
    c->items = items; c->data = data; c->cap = cap;
    return 1;
}

static int combo_proc(struct ctl *c, const struct hal_win *w, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    int selected = c->sel >= 0 && c->sel < c->nitems;
    switch (msg) {
        case WM_SETFOCUS: notify(w, CBN_SETFOCUS); *result = 0; return 1;
        case WM_KILLFOCUS: combo_close(c, w, 0); notify(w, CBN_KILLFOCUS); *result = 0; return 1;
        case WM_GETDLGCODE: *result = DLGC_WANTARROWS | DLGC_WANTCHARS; return 1;
        case WM_SETTEXT: {                                      /* selects the first row that matches */
            char *s = read_far_str(lp);
            if (s) { combo_select(c, w, combo_find(c, s, -1, 0), 0); free(s); }
            *result = 1;
            return 1;
        }
        case WM_GETTEXT:
            *result = 0;
            if (selected && (lp >> 16) && wp > 1) {
                const char *s = c->items[c->sel];
                size_t n = strlen(s) < (size_t)wp - 1 ? strlen(s) : (size_t)wp - 1;
                char *tmp = malloc(n + 1);
                if (tmp) { memcpy(tmp, s, n); tmp[n] = 0; write_far_str(lp, tmp); free(tmp); }
                *result = (uint32_t)n;
            }
            return 1;
        case WM_GETTEXTLENGTH: *result = selected ? (uint32_t)strlen(c->items[c->sel]) : 0; return 1;
        case WM_KEYDOWN:
            if (wp == 0x73 || (wp == VK_DOWN && (lp & (1u << 29)))) {   /* F4, or Alt+Down (lParam's context bit) */
                if (c->dropped) combo_close(c, w, 1);
                else combo_drop(c, w);
            } else if (c->dropped && (wp == VK_DOWN || wp == VK_RIGHT || wp == VK_UP || wp == VK_LEFT ||
                                      wp == VK_PRIOR || wp == VK_NEXT || wp == VK_HOME || wp == VK_END)) {
                /* the list is down: the arrows, the pages and the ends move its light over the rows, as a
                 * list box's do, and the light stays in view; Return takes the row it stands on */
                int lit = combo_lit(c), rows = combo_rows(c, w);
                if (wp == VK_DOWN || wp == VK_RIGHT) combo_light(c, w, lit < 0 ? 0 : lit < c->nitems - 1 ? lit + 1 : lit);
                else if (wp == VK_UP || wp == VK_LEFT) combo_light(c, w, lit < 0 ? c->nitems - 1 : lit > 0 ? lit - 1 : lit);
                else if (wp == VK_PRIOR) combo_light(c, w, lit < 0 ? c->top : lit - rows);
                else if (wp == VK_NEXT) combo_light(c, w, lit < 0 ? c->top + rows - 1 : lit + rows);
                else if (wp == VK_HOME) combo_light(c, w, 0);
                else combo_light(c, w, c->nitems - 1);
            } else if (wp == VK_RETURN && c->dropped) {
                int lit = combo_lit(c);                      /* Return takes the lit row; with none, the choice stands */
                if (lit >= 0) combo_select(c, w, lit, 1);
                combo_close(c, w, 1);
            } else if ((wp == VK_DOWN || wp == VK_RIGHT) && c->nitems)
                combo_select(c, w, c->sel < 0 ? 0 : (c->sel + 1) % c->nitems, 1);
            else if ((wp == VK_UP || wp == VK_LEFT) && c->nitems)
                combo_select(c, w, c->sel < 0 ? c->nitems - 1 : (c->sel + c->nitems - 1) % c->nitems, 1);
            else if (wp == VK_ESCAPE) combo_close(c, w, 0);
            *result = 0;
            return 1;
        case WM_CHAR: {                                      /* type-ahead: the next row that starts with it — the light with the list down, the choice otherwise */
            int ch = toupper((unsigned char)(wp & 0xFF)), from = c->sel < 0 ? 0 : c->sel;
            for (int k = 1; c->nitems && k <= c->nitems; k++) {
                int i = (from + k) % c->nitems;
                if (toupper((unsigned char)c->items[i][0]) == ch) {
                    if (c->dropped) combo_light(c, w, i);
                    else combo_select(c, w, i, 1);
                    break;
                }
            }
            *result = 0;
            return 1;
        }
        case WM_LBUTTONDOWN:
            if (!c->dropped) {
                if (((int16_t)(lp >> 16)) >= 0 && ((int16_t)(lp >> 16)) < closed_h(c)) {
                    c->opening = 1;                          /* the press that put the list up */
                    c->bar_press = 0;
                    combo_drop(c, w);
                }
            } else {                                        /* the list is down: its bar takes the press — a page either way, or the thumb to drag */
                lp = pointer_lp(c->hwnd);
                int x = (int16_t)lp, y = (int16_t)(lp >> 16);
                c->opening = 0;
                c->bar_press = 0;
                if (combo_scrolls(c, w) && x >= combo_text_w(c, w) && y >= combo_list_y(c)) {
                    int at, len, rows = combo_rows(c, w);
                    combo_thumb(c, w, &at, &len);
                    if (y < at) combo_set_top(c, w, c->top - rows);
                    else if (y >= at + len) combo_set_top(c, w, c->top + rows);
                    else { c->dragging = 1; c->drag0 = y; c->pos0 = c->top; }
                    c->bar_press = 1;                        /* no row is taken when this press ends */
                }
            }
            *result = 0;
            return 1;
        case WM_MOUSEMOVE:
            if (c->dropped) {
                lp = pointer_lp(c->hwnd);
                int y = (int16_t)(lp >> 16);
                if (c->dragging) {                           /* the thumb follows the pointer */
                    int at, len, travel = w->h - closed_h(c) - 4, max = combo_max_top(c, w);
                    combo_thumb(c, w, &at, &len);
                    travel -= len;
                    if (travel > 0 && max > 0) combo_set_top(c, w, c->pos0 + (y - c->drag0) * max / travel);
                } else {                                     /* the pointer lights a row; the choice is the release */
                    int i = item_at(c, lp);
                    if (i != c->hover) { c->hover = i; c->dirty = 1; }
                }
            }
            *result = 0;
            return 1;
        case WM_LBUTTONUP:
            if (c->dropped) {
                lp = pointer_lp(c->hwnd);
                if (c->bar_press) { c->bar_press = 0; c->dragging = 0; }   /* the bar's press ends: the list stays down */
                else {
                    int i = item_at(c, lp);
                    ctl_log("hwnd=%u up at (%d,%d): field %d, row height %d -> row %d (had %d), opening %d",
                            w->hwnd, (int16_t)lp, (int16_t)(lp >> 16), closed_h(c), item_h(c), i, c->sel, c->opening);
                    if (!c->opening && i == CB_ERR) combo_close(c, w, 0);   /* let go elsewhere: no change */
                    else if (i != CB_ERR) { combo_select(c, w, i, 1); combo_close(c, w, 1); }
                }
            }
            c->opening = 0;
            *result = 0;
            return 1;
        case WM_VSCROLL: case WM_HSCROLL: {                  /* the wheel over the picker, as a window's own bar gets it */
            int vertical = msg == WM_VSCROLL, code = wp & 0xFF;
            int rows = combo_rows(c, w);
            if (!c->dropped) {                               /* closed, it turns the choice over by a line, as the arrows do */
                int forward = code == SB_LINEDOWN || code == SB_LINERIGHT || code == SB_PAGEDOWN || code == SB_PAGERIGHT;
                if (c->nitems)
                    combo_select(c, w, c->sel < 0 ? (forward ? 0 : c->nitems - 1) : (c->sel + (forward ? 1 : c->nitems - 1)) % c->nitems, 1);
            } else if (vertical) {                           /* down, it scrolls the list: a line or a page either way */
                if (code == SB_LINEUP) combo_set_top(c, w, c->top - 1);
                else if (code == SB_LINEDOWN) combo_set_top(c, w, c->top + 1);
                else if (code == SB_PAGEUP) combo_set_top(c, w, c->top - rows);
                else if (code == SB_PAGEDOWN) combo_set_top(c, w, c->top + rows);
            }
            *result = 0;
            return 1;
        }
        case CB_GETCOUNT: *result = (uint32_t)c->nitems; return 1;
        case CB_GETCURSEL: *result = (uint32_t)(int32_t)c->sel; return 1;
        case CB_SETCURSEL: {
            uint32_t old = (uint32_t)(int32_t)c->sel;
            combo_select(c, w, (int)(int16_t)wp, 0);
            *result = old;
            return 1;
        }
        case CB_ADDSTRING: case CB_INSERTSTRING: {
            char *s = read_far_str(lp);
            if (!s || c->nitems == 32767 || !combo_grow(c)) { free(s); *result = (uint32_t)(int32_t)CB_ERR; return 1; }
            int at = (msg == CB_INSERTSTRING) ? (int)(int16_t)wp : combo_slot(c, w, s);
            if (at < 0 || at > c->nitems) at = c->nitems;
            memmove(c->items + at + 1, c->items + at, (size_t)(c->nitems - at) * sizeof *c->items);
            memmove(c->data + at + 1, c->data + at, (size_t)(c->nitems - at) * sizeof *c->data);
            c->items[at] = s;
            c->data[at] = 0;
            c->nitems++;
            if (c->sel >= at) c->sel++;
            if (c->hover >= at) c->hover++;
            c->dirty = 1;
            *result = (uint32_t)at;
            return 1;
        }
        case CB_DELETESTRING: {
            int i = (int)(int16_t)wp;
            if (i < 0 || i >= c->nitems) { *result = (uint32_t)(int32_t)CB_ERR; return 1; }
            free(c->items[i]);
            memmove(c->items + i, c->items + i + 1, (size_t)(c->nitems - i - 1) * sizeof *c->items);
            memmove(c->data + i, c->data + i + 1, (size_t)(c->nitems - i - 1) * sizeof *c->data);
            c->nitems--;
            if (c->sel == i) c->sel = CB_ERR;
            else if (c->sel > i) c->sel--;
            if (c->hover == i) c->hover = CB_ERR;
            else if (c->hover > i) c->hover--;
            c->dirty = 1;
            *result = (uint32_t)c->nitems;
            return 1;
        }
        case CB_RESETCONTENT:
            for (int i = 0; i < c->nitems; i++) free(c->items[i]);
            c->nitems = 0;
            c->sel = CB_ERR;
            c->hover = CB_ERR;
            c->top = 0;
            c->dirty = 1;
            *result = 0;
            return 1;
        case CB_GETLBTEXTLEN: {
            int i = (int)(int16_t)wp;
            *result = (i >= 0 && i < c->nitems) ? (uint32_t)strlen(c->items[i]) : (uint32_t)(int32_t)CB_ERR;
            return 1;
        }
        case CB_GETLBTEXT: {
            int i = (int)(int16_t)wp;
            *result = (uint32_t)(int32_t)CB_ERR;
            if (i >= 0 && i < c->nitems && (lp >> 16)) {
                write_far_str(lp, c->items[i]);
                *result = (uint32_t)strlen(c->items[i]);
            }
            return 1;
        }
        case CB_GETITEMDATA: case CB_SETITEMDATA: {
            int i = (int)(int16_t)wp;
            if (i < 0 || i >= c->nitems) { *result = (uint32_t)(int32_t)CB_ERR; return 1; }
            *result = (uint32_t)c->data[i];
            if (msg == CB_SETITEMDATA) c->data[i] = (int32_t)lp;
            return 1;
        }
        case CB_FINDSTRING: case CB_FINDSTRINGEXACT: case CB_SELECTSTRING: {
            char *s = read_far_str(lp);
            int found = s ? combo_find(c, s, (int)(int16_t)wp, msg != CB_FINDSTRING) : CB_ERR;
            free(s);
            if (msg == CB_SELECTSTRING) combo_select(c, w, found, 1);
            *result = (uint32_t)(int32_t)found;
            return 1;
        }
        case CB_SHOWDROPDOWN:
            if (wp) combo_drop(c, w);
            else combo_close(c, w, 1);
            *result = 1;
            return 1;
        case CB_GETDROPPEDSTATE: *result = (uint32_t)c->dropped; return 1;
        case CB_GETITEMHEIGHT:
            *result = (uint32_t)(((int)(int16_t)wp < 0) ? closed_h(c) : item_h(c));
            return 1;
        case CB_SETITEMHEIGHT:                               /* -1 is the selection field; 0 or more, a list row */
            if ((int)(int16_t)wp < 0) c->closed_h = (int)(int16_t)lp;
            else c->item_h_set = (int)(int16_t)lp;
            ctl_log("hwnd=%u heights: field %d, row %d", w->hwnd, c->closed_h, c->item_h_set);
            c->dirty = 1;
            *result = 0;
            return 1;
        case CB_GETDROPPEDCONTROLRECT: {                     /* the list's rectangle, in the frame's client space [VERIFY: Windows gives screen space] */
            int x, y;                                        /* wherever the list stands: under the field, or over it in a raised window */
            *result = 0;
            if ((lp >> 16) && corner(w->hwnd, &x, &y)) {
                int top = y + combo_list_y(c);
                write_far_int(lp, x);
                write_far_int(lp + 2, top);
                write_far_int(lp + 4, x + w->w);
                write_far_int(lp + 6, top + w->h - closed_h(c));
                *result = 1;
            }
            return 1;
        }
        case CB_GETEDITSEL: case CB_LIMITTEXT: case CB_SETEDITSEL: case CB_DIR:
        case CB_SETEXTENDEDUI: case CB_GETEXTENDEDUI:
            *result = 0;                                     /* a dropdown list has no edit field */
            return 1;
        default: return 0;
    }
}

/* ── LISTBOX ── */
/* A single-selection list of strings, standing in its own window: the
 * engine's Actions picker makes one (LBS_NOTIFY) and fills it with
 * LB_ADDSTRING. The rows keep their order unless the style says LBS_SORT.
 * The chosen row wears the Aqua highlight; rows past the window's height
 * are reached by the bar at its right edge, by the wheel, or by the keys;
 * a press chooses a row and follows the pointer until it is let go. With
 * LBS_NOTIFY the parent hears LBN_SELCHANGE and LBN_DBLCLK. Windows 3.1's
 * message numbers, as the combo's. */
enum {
    LB_ADDSTRING = WM_USER + 1, LB_INSERTSTRING = WM_USER + 2, LB_DELETESTRING = WM_USER + 3,
    LB_RESETCONTENT = WM_USER + 5, LB_SETSEL = WM_USER + 6, LB_SETCURSEL = WM_USER + 7,
    LB_GETSEL = WM_USER + 8, LB_GETCURSEL = WM_USER + 9, LB_GETTEXT = WM_USER + 10,
    LB_GETTEXTLEN = WM_USER + 11, LB_GETCOUNT = WM_USER + 12, LB_SELECTSTRING = WM_USER + 13,
    LB_DIR = WM_USER + 14, LB_GETTOPINDEX = WM_USER + 15, LB_FINDSTRING = WM_USER + 16,
    LB_GETSELCOUNT = WM_USER + 17, LB_GETSELITEMS = WM_USER + 18, LB_SETTABSTOPS = WM_USER + 19,
    LB_GETHORIZONTALEXTENT = WM_USER + 20, LB_SETHORIZONTALEXTENT = WM_USER + 21,
    LB_SETCOLUMNWIDTH = WM_USER + 22, LB_SETTOPINDEX = WM_USER + 24,
    LB_GETITEMDATA = WM_USER + 26, LB_SETITEMDATA = WM_USER + 27,
    LB_SETCARETINDEX = WM_USER + 31, LB_GETCARETINDEX = WM_USER + 32,
    LB_SETITEMHEIGHT = WM_USER + 33, LB_GETITEMHEIGHT = WM_USER + 34, LB_FINDSTRINGEXACT = WM_USER + 35
};
enum { LBN_SELCHANGE = 1, LBN_DBLCLK = 2, LBN_SELCANCEL = 3, LBN_SETFOCUS = 4, LBN_KILLFOCUS = 5 };
#define LBS_NOTIFY 0x0001
#define LBS_SORT   0x0002
#define LB_ERR     (-1)

/* rows that stand in the window at its row height */
static int list_rows(const struct ctl *c, const struct hal_win *w) {
    int h = w->h - 2;
    return h > 0 ? h / item_h(c) : 0;
}
static int list_scrolls(const struct ctl *c, const struct hal_win *w) { return c->nitems > list_rows(c, w); }
/* the width of the rows' field: the window less its frame, less its bar */
static int list_text_w(const struct ctl *c, const struct hal_win *w) { return w->w - 2 - (list_scrolls(c, w) ? LB_BAR : 0); }
static int list_max_top(const struct ctl *c, const struct hal_win *w) {
    int rows = list_rows(c, w);
    return c->nitems > rows ? c->nitems - rows : 0;
}
/* the first row kept in the list, within its range. The view moves on its own — the bar, the wheel — and the
 * chosen row does not hold it back: it comes into view when the choice moves (list_reveal) */
static void list_clamp(struct ctl *c, const struct hal_win *w) {
    if (c->top < 0) c->top = 0;
    if (c->top > list_max_top(c, w)) c->top = list_max_top(c, w);
}
/* the chosen row in view, once the choice has moved */
static void list_reveal(struct ctl *c, const struct hal_win *w) {
    int rows = list_rows(c, w);
    list_clamp(c, w);
    if (c->sel >= 0 && c->sel < c->top) c->top = c->sel;
    if (c->sel >= 0 && rows > 0 && c->sel >= c->top + rows) c->top = c->sel - rows + 1;
}
/* choose a row (-1, none) and keep it in view; with LBS_NOTIFY the parent hears a change */
static void list_select(struct ctl *c, const struct hal_win *w, int idx, int tell) {
    if (idx < 0 || idx >= c->nitems) idx = LB_ERR;
    int changed = idx != c->sel;
    c->sel = idx;
    list_reveal(c, w);
    c->dirty = 1;
    if (changed && tell && (w->style & LBS_NOTIFY)) notify(w, idx < 0 ? LBN_SELCANCEL : LBN_SELCHANGE);
}
static void list_set_top(struct ctl *c, const struct hal_win *w, int top) {
    if (top < 0) top = 0;
    if (top > list_max_top(c, w)) top = list_max_top(c, w);
    c->top = top;
    c->dirty = 1;
}
/* the row under the pointer, or LB_ERR: beside the rows, or past the last */
static int list_row_at(const struct ctl *c, const struct hal_win *w, uint32_t lp) {
    int x = (int16_t)lp, y = (int16_t)(lp >> 16);
    if (x < 0 || x >= list_text_w(c, w) || y < 1) return LB_ERR;
    int i = c->top + (y - 1) / item_h(c);
    return i < c->nitems ? i : LB_ERR;
}
/* its bar's thumb: where it starts and how long, in a track two pixels in from the window's ends */
static void list_thumb(const struct ctl *c, const struct hal_win *w, int *at, int *len) {
    int track = w->h - 4, rows = list_rows(c, w), max = list_max_top(c, w);
    *len = rows > 0 ? track * rows / c->nitems : track;
    if (*len < 12) *len = 12;
    if (*len > track) *len = track;
    *at = 2 + (max > 0 ? (track - *len) * c->top / max : 0);
}
/* where a sorted list keeps s; an unsorted one takes it at its end */
static int list_slot(const struct ctl *c, const struct hal_win *w, const char *s) {
    if (!(w->style & LBS_SORT)) return c->nitems;
    int i = 0;
    while (i < c->nitems && strcasecmp(c->items[i], s) <= 0) i++;
    return i;
}

static void list_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    hwh_font_t *f = font_of(c);
    int ih = item_h(c), tw = list_text_w(c, w);
    list_clamp(c, w);
    pic_fill(p, 0, 0, p.w, p.h, AQUA_FACE_TOP);
    pic_frame(p, 0, 0, p.w, p.h, AQUA_EDGE);
    for (int i = c->top; i < c->nitems; i++) {
        int iy = 1 + (i - c->top) * ih;
        if (iy + ih > p.h - 1) break;
        if (i == c->sel) {
            pic_fill(p, 1, iy, tw, ih, AQUA_HILITE);
            pic_text(p, 4, iy, c->items[i], f, AQUA_HILITE_INK, 1 + tw);
        } else {
            pic_text(p, 4, iy, c->items[i], f, AQUA_INK, 1 + tw);
        }
    }
    if (list_scrolls(c, w)) {                 /* its bar: a track and a thumb, no arrows */
        int at, len, bx = tw + 1;
        list_thumb(c, w, &at, &len);
        pic_fill(p, bx, 1, p.w - 1 - bx, p.h - 2, aqua(236, 236, 236));
        pic_fill(p, bx + 2, at, p.w - 1 - bx - 4, len, aqua(160, 160, 164));
    }
    c->shown_h = p.h;
}

static int list_proc(struct ctl *c, const struct hal_win *w, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    int tells = (w->style & LBS_NOTIFY) != 0;
    int rows = list_rows(c, w);
    switch (msg) {
        case WM_SETFOCUS: if (tells) notify(w, LBN_SETFOCUS); c->dirty = 1; *result = 0; return 1;
        case WM_KILLFOCUS:
            if (c->captured) { c->captured = 0; hal_capture_set(0); }
            c->tracking = c->dragging = 0;
            if (tells) notify(w, LBN_KILLFOCUS);
            c->dirty = 1;
            *result = 0;
            return 1;
        case WM_GETDLGCODE: *result = DLGC_WANTARROWS | DLGC_WANTCHARS; return 1;
        case WM_SETREDRAW: if (wp) c->dirty = 1; *result = 0; return 1;
        case WM_KEYDOWN:
            if (!c->nitems) { *result = 0; return 1; }
            if (wp == VK_DOWN || wp == VK_RIGHT) list_select(c, w, c->sel < 0 ? 0 : c->sel < c->nitems - 1 ? c->sel + 1 : c->sel, 1);
            else if (wp == VK_UP || wp == VK_LEFT) list_select(c, w, c->sel < 0 ? c->nitems - 1 : c->sel > 0 ? c->sel - 1 : c->sel, 1);
            else if (wp == VK_PRIOR) list_select(c, w, c->sel < 0 ? c->top : c->sel - rows, 1);
            else if (wp == VK_NEXT) list_select(c, w, c->sel < 0 ? c->top + rows - 1 : c->sel + rows, 1);
            else if (wp == VK_HOME) list_select(c, w, 0, 1);
            else if (wp == VK_END) list_select(c, w, c->nitems - 1, 1);
            *result = 0;
            return 1;
        case WM_CHAR: {                                      /* type-ahead: the next row that starts with it */
            int ch = toupper((unsigned char)(wp & 0xFF)), from = c->sel < 0 ? 0 : c->sel + 1;
            if (ch >= ' ')
                for (int k = 0; k < c->nitems; k++) {
                    int i = (from + k) % c->nitems;
                    if (toupper((unsigned char)c->items[i][0]) == ch) { list_select(c, w, i, 1); break; }
                }
            *result = 0;
            return 1;
        }
        case WM_LBUTTONDOWN: case WM_LBUTTONDBLCLK: {
            int x = (int16_t)lp, y = (int16_t)(lp >> 16);
            c->captured = 1;
            hal_capture_set(w->hwnd);
            c->tracking = 0;
            if (list_scrolls(c, w) && x >= list_text_w(c, w)) {   /* its bar: a page either way, or the thumb to drag */
                int at, len;
                list_thumb(c, w, &at, &len);
                if (y < at) list_set_top(c, w, c->top - rows);
                else if (y >= at + len) list_set_top(c, w, c->top + rows);
                else { c->dragging = 1; c->drag0 = y; c->pos0 = c->top; }
            } else {
                int i = list_row_at(c, w, lp);
                if (i != LB_ERR) list_select(c, w, i, 1);
                if (msg == WM_LBUTTONDBLCLK) { if (tells) notify(w, LBN_DBLCLK); }
                else c->tracking = 1;
            }
            *result = 0;
            return 1;
        }
        case WM_MOUSEMOVE: {
            int y = (int16_t)(lp >> 16);
            if (c->dragging) {                                /* the thumb follows the pointer */
                int at, len, travel = w->h - 4, max = list_max_top(c, w);
                list_thumb(c, w, &at, &len);
                travel -= len;
                if (travel > 0 && max > 0) list_set_top(c, w, c->pos0 + (y - c->drag0) * max / travel);
            } else if (c->tracking) {                        /* the press that chose a row follows the pointer */
                int i = list_row_at(c, w, lp);
                if (i != LB_ERR && i != c->sel) list_select(c, w, i, 1);
            }
            *result = 0;
            return 1;
        }
        case WM_LBUTTONUP:
            if (c->captured) { c->captured = 0; hal_capture_set(0); }
            c->tracking = 0;
            c->dragging = 0;
            *result = 0;
            return 1;
        case WM_VSCROLL: {                                   /* a line or a page either way: the wheel's, as a window's own bar gets them */
            switch (wp & 0xFF) {
                case SB_LINEUP: list_set_top(c, w, c->top - 1); break;
                case SB_LINEDOWN: list_set_top(c, w, c->top + 1); break;
                case SB_PAGEUP: list_set_top(c, w, c->top - rows); break;
                case SB_PAGEDOWN: list_set_top(c, w, c->top + rows); break;
                default: break;
            }
            *result = 0;
            return 1;
        }
        case LB_ADDSTRING: case LB_INSERTSTRING: {
            char *s = read_far_str(lp);
            if (!s || c->nitems == 32767 || !combo_grow(c)) { free(s); *result = (uint32_t)(int32_t)LB_ERR; return 1; }
            int at = (msg == LB_INSERTSTRING) ? (int)(int16_t)wp : list_slot(c, w, s);
            if (at < 0 || at > c->nitems) at = c->nitems;
            memmove(c->items + at + 1, c->items + at, (size_t)(c->nitems - at) * sizeof *c->items);
            memmove(c->data + at + 1, c->data + at, (size_t)(c->nitems - at) * sizeof *c->data);
            c->items[at] = s;
            c->data[at] = 0;
            c->nitems++;
            if (c->sel >= at) c->sel++;
            list_clamp(c, w);
            c->dirty = 1;
            *result = (uint32_t)at;
            return 1;
        }
        case LB_DELETESTRING: {
            int i = (int)(int16_t)wp;
            if (i < 0 || i >= c->nitems) { *result = (uint32_t)(int32_t)LB_ERR; return 1; }
            free(c->items[i]);
            memmove(c->items + i, c->items + i + 1, (size_t)(c->nitems - i - 1) * sizeof *c->items);
            memmove(c->data + i, c->data + i + 1, (size_t)(c->nitems - i - 1) * sizeof *c->data);
            c->nitems--;
            if (c->sel == i) c->sel = LB_ERR;
            else if (c->sel > i) c->sel--;
            list_clamp(c, w);
            c->dirty = 1;
            *result = (uint32_t)c->nitems;
            return 1;
        }
        case LB_RESETCONTENT:
            for (int i = 0; i < c->nitems; i++) free(c->items[i]);
            c->nitems = 0;
            c->sel = LB_ERR;
            c->top = 0;
            c->dirty = 1;
            *result = 0;
            return 1;
        case LB_GETCOUNT: *result = (uint32_t)c->nitems; return 1;
        case LB_GETCURSEL: case LB_GETCARETINDEX: *result = (uint32_t)(int32_t)c->sel; return 1;
        case LB_SETCURSEL: case LB_SETCARETINDEX: {
            int i = (int)(int16_t)wp;
            if (i < -1 || i >= c->nitems) { *result = (uint32_t)(int32_t)LB_ERR; return 1; }
            list_select(c, w, i, 0);                         /* the program's choice: the parent is not told */
            *result = 0;
            return 1;
        }
        case LB_SETSEL: {                                    /* one selection at a time: selecting a row selects it */
            int i = (int)(int16_t)lp;
            if (i < -1 || i >= c->nitems) { *result = (uint32_t)(int32_t)LB_ERR; return 1; }
            if (wp) list_select(c, w, i, 0);
            else if (i < 0 || i == c->sel) list_select(c, w, LB_ERR, 0);
            *result = 0;
            return 1;
        }
        case LB_GETSEL: {
            int i = (int)(int16_t)wp;
            *result = (i < 0 || i >= c->nitems) ? (uint32_t)(int32_t)LB_ERR : (uint32_t)(i == c->sel);
            return 1;
        }
        case LB_GETSELCOUNT: *result = (uint32_t)(c->sel >= 0 ? 1 : 0); return 1;
        case LB_GETSELITEMS:
            *result = 0;
            if (c->sel >= 0 && (int)(int16_t)wp >= 1 && (lp >> 16)) { write_far_int(lp, c->sel); *result = 1; }
            return 1;
        case LB_GETTEXT: {
            int i = (int)(int16_t)wp;
            *result = (uint32_t)(int32_t)LB_ERR;
            if (i >= 0 && i < c->nitems && (lp >> 16)) {
                write_far_str(lp, c->items[i]);
                *result = (uint32_t)strlen(c->items[i]);
            }
            return 1;
        }
        case LB_GETTEXTLEN: {
            int i = (int)(int16_t)wp;
            *result = (i >= 0 && i < c->nitems) ? (uint32_t)strlen(c->items[i]) : (uint32_t)(int32_t)LB_ERR;
            return 1;
        }
        case LB_GETITEMDATA: case LB_SETITEMDATA: {
            int i = (int)(int16_t)wp;
            if (i < 0 || i >= c->nitems) { *result = (uint32_t)(int32_t)LB_ERR; return 1; }
            *result = (uint32_t)c->data[i];
            if (msg == LB_SETITEMDATA) c->data[i] = (int32_t)lp;
            return 1;
        }
        case LB_FINDSTRING: case LB_FINDSTRINGEXACT: case LB_SELECTSTRING: {
            char *s = read_far_str(lp);
            int found = s ? combo_find(c, s, (int)(int16_t)wp, msg != LB_FINDSTRING) : LB_ERR;
            free(s);
            if (msg == LB_SELECTSTRING) list_select(c, w, found, 0);
            *result = (uint32_t)(int32_t)found;
            return 1;
        }
        case LB_GETTOPINDEX: *result = (uint32_t)c->top; return 1;
        case LB_SETTOPINDEX: list_set_top(c, w, (int)(int16_t)wp); *result = 0; return 1;
        case LB_SETITEMHEIGHT:                               /* index 0 is the row's height */
            if ((int)(int16_t)wp <= 0) c->item_h_set = (int)(int16_t)lp;
            list_clamp(c, w);
            c->dirty = 1;
            *result = 0;
            return 1;
        case LB_GETITEMHEIGHT: *result = (uint32_t)item_h(c); return 1;
        case LB_SETTABSTOPS: *result = 1; return 1;
        case LB_GETHORIZONTALEXTENT: case LB_SETHORIZONTALEXTENT: case LB_SETCOLUMNWIDTH: case LB_DIR:
            *result = 0;
            return 1;
        default: return 0;
    }
}

/* ── SCROLLBAR ── */
/* The Mac's: a white track with a frame, a black bar for the thumb, and a
 * square arrow box at each end. */
#define SB_ARROW 16

static int sb_vertical(const struct hal_win *w) { return (w->style & SBS_VERT) != 0; }
static int sb_across(const struct hal_win *w) { return sb_vertical(w) ? w->w : w->h; }
static int sb_span(const struct hal_win *w) { return sb_vertical(w) ? w->h : w->w; }
/* the arrow boxes are squares, as wide as the bar */
static int sb_arrow(const struct hal_win *w) {
    int a = sb_across(w);
    return a < SB_ARROW ? (a > 0 ? a : 0) : SB_ARROW;
}
static int sb_len(const struct hal_win *w) { return sb_span(w) - 2 * sb_arrow(w); }
static int sb_thumb_len(const struct ctl *c, int len) {
    int range = c->max - c->min + 1;
    int n = range > 0 ? len / range : len;
    if (n < 8) n = 8;
    return n > len ? len : n;
}
static int sb_thumb_at(const struct ctl *c, int len, int th) {
    int range = c->max - c->min;
    return range > 0 ? (len - th) * (c->pos - c->min) / range : 0;
}
/* a page, in the range's units: what the thumb's length covers of the track */
static int sb_page(const struct ctl *c, int len) {
    int page = len > 0 ? (c->max - c->min) * sb_thumb_len(c, len) / len : 1;
    return page > 0 ? page : 1;
}

static void sb_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    int vertical = sb_vertical(w), across = sb_across(w), span = sb_span(w);
    int a = sb_arrow(w);
    uint8_t white = nearest(255, 255, 255), black = nearest(0, 0, 0);
    pic_fill(p, 0, 0, p.w, p.h, white);
    pic_frame(p, 0, 0, p.w, p.h, black);
    int len = sb_len(w), th = sb_thumb_len(c, len), t = sb_thumb_at(c, len, th);
    if (len > 0) {
        if (vertical) pic_fill(p, 3, a + t, across - 6, th, black);
        else pic_fill(p, a + t, 3, th, across - 6, black);
    }
    /* the lines between the arrow boxes and the track, and the arrowheads */
    if (vertical) {
        pic_fill(p, 1, a, across - 2, 1, black);
        pic_fill(p, 1, span - a, across - 2, 1, black);
        if (a >= 7) {
            pic_arrow_up(p, across / 2 - 3, a / 2 - 2, 7, black);
            pic_arrow_down(p, across / 2 - 3, span - a / 2 - 2, 7, black);
        }
    } else {
        pic_fill(p, a, 1, 1, across - 2, black);
        pic_fill(p, span - a, 1, 1, across - 2, black);
        if (a >= 7) {
            pic_arrow_left(p, a / 2 - 2, across / 2 - 3, 7, black);
            pic_arrow_right(p, span - a / 2 - 2, across / 2 - 3, 7, black);
        }
    }
    c->shown_h = p.h;
}

/* The control tells its parent it moved: the scroll code in the low byte
 * of wParam, the position in the high one, the control's window in lParam. */
static void sb_tell(const struct ctl *c, const struct hal_win *w, int code) {
    hal_msg_post(w->parent, sb_vertical(w) ? WM_VSCROLL : WM_HSCROLL,
                 (uint16_t)((code & 0xFF) | ((c->pos & 0xFF) << 8)), w->hwnd);
}

/* move to a position within the range and tell the parent */
static void sb_set(struct ctl *c, const struct hal_win *w, int pos, int code) {
    if (pos < c->min) pos = c->min;
    if (pos > c->max) pos = c->max;
    c->pos = pos;
    c->dirty = 1;
    sb_tell(c, w, code);
}

static int sb_proc(struct ctl *c, const struct hal_win *w, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    int vertical = sb_vertical(w), a = sb_arrow(w), span = sb_span(w);
    int len = sb_len(w);
    int along = vertical ? (int16_t)(lp >> 16) : (int16_t)lp;
    switch (msg) {
        case WM_LBUTTONDOWN:
            if (along < a) {
                sb_set(c, w, c->pos - 1, SB_LINEUP);
            } else if (along >= span - a) {
                sb_set(c, w, c->pos + 1, SB_LINEDOWN);
            } else {
                int t = sb_thumb_at(c, len, sb_thumb_len(c, len)), th = sb_thumb_len(c, len);
                if (along - a < t) sb_set(c, w, c->pos - sb_page(c, len), SB_PAGEUP);
                else if (along - a >= t + th) sb_set(c, w, c->pos + sb_page(c, len), SB_PAGEDOWN);
                else {
                    c->dragging = 1;
                    c->drag0 = along;
                    c->pos0 = c->pos;
                    hal_capture_set(w->hwnd);
                }
            }
            *result = 0;
            return 1;
        case WM_MOUSEMOVE:
            if (c->dragging) {
                int travel = len > sb_thumb_len(c, len) ? len - sb_thumb_len(c, len) : 1;
                sb_set(c, w, c->pos0 + (along - c->drag0) * (c->max - c->min) / travel, SB_THUMBTRACK);
            }
            *result = 0;
            return 1;
        case WM_LBUTTONUP:
            if (c->dragging) {
                c->dragging = 0;
                hal_capture_set(0);
                sb_tell(c, w, SB_THUMBPOSITION);
            }
            *result = 0;
            return 1;
        case WM_KEYDOWN:
            if (wp == VK_UP || wp == VK_LEFT) sb_set(c, w, c->pos - 1, SB_LINEUP);
            else if (wp == VK_DOWN || wp == VK_RIGHT) sb_set(c, w, c->pos + 1, SB_LINEDOWN);
            else if (wp == VK_PRIOR) sb_set(c, w, c->pos - sb_page(c, len), SB_PAGEUP);
            else if (wp == VK_NEXT) sb_set(c, w, c->pos + sb_page(c, len), SB_PAGEDOWN);
            *result = 0;
            return 1;
        default: return 0;
    }
}

/* ── The scroll API ── */
/* a window's own bar ranges 0 to 100 until the engine sets it another */
static void wbar_init(uint16_t hwnd, int bar) {
    if (!g_wbar[hwnd - 1][bar].used) {
        g_wbar[hwnd - 1][bar].used = 1;
        g_wbar[hwnd - 1][bar].max = 100;
    }
}

int hwh_scroll_get(uint16_t hwnd, int bar, int *pos, int *min, int *max) {
    if (bar == SB_CTL) {
        struct ctl *c = bar_of(hwnd);
        if (!c) return 0;
        *pos = c->pos; *min = c->min; *max = c->max;
        return 1;
    }
    if ((bar != SB_HORZ && bar != SB_VERT) || hwnd < 1 || hwnd > MAXCTL) return 0;
    wbar_init(hwnd, bar);
    *pos = g_wbar[hwnd - 1][bar].pos;
    *min = g_wbar[hwnd - 1][bar].min;
    *max = g_wbar[hwnd - 1][bar].max;
    return 1;
}

/* SetScrollPos and SetScrollRange: what the flags name is changed, and a
 * control bar whose picture must follow is marked stale. */
void hwh_scroll_set(uint16_t hwnd, int bar, int pos, int set_pos, int min, int max, int set_range, int redraw) {
    int *p = NULL, *lo = NULL, *hi = NULL;
    struct ctl *c = NULL;
    if (bar == SB_CTL) {
        c = bar_of(hwnd);
        if (!c) return;
        p = &c->pos; lo = &c->min; hi = &c->max;
    } else {
        if ((bar != SB_HORZ && bar != SB_VERT) || hwnd < 1 || hwnd > MAXCTL) return;
        wbar_init(hwnd, bar);
        p = &g_wbar[hwnd - 1][bar].pos; lo = &g_wbar[hwnd - 1][bar].min; hi = &g_wbar[hwnd - 1][bar].max;
    }
    if (set_range) { *lo = (int16_t)min; *hi = (int16_t)max; }
    if (set_pos) *p = (int16_t)pos;
    /* a position outside the range is clipped to it, as a bar does */
    if (*p < *lo) *p = *lo;
    if (*p > *hi) *p = *hi;
    if (c && redraw) c->dirty = 1;
}

/* ── BUTTON ──
 * A push button: white, a one-pixel frame, its text in the engine's
 * font; the default one wears a second frame. Held, it turns black with
 * white text. A press that ends on it tells its parent BN_CLICKED. The
 * button messages are WM_USER + 0…4 in Windows 3.1, like the rest. */
enum { BM_GETCHECK = WM_USER + 0, BM_SETCHECK = WM_USER + 1, BM_GETSTATE = WM_USER + 2,
       BM_SETSTATE = WM_USER + 3, BM_SETSTYLE = WM_USER + 4 };
#define BS_TYPE 0x000F
#define BS_DEFPUSHBUTTON 0x0001
#define BN_CLICKED 0
#define DLGC_DEFPUSHBUTTON 0x0010
#define DLGC_UNDEFPUSHBUTTON 0x0020
#define DLGC_BUTTON 0x2000
#define BS_PUSHBUTTON 0x0000
#define BS_CHECKBOX 0x0002
#define BS_AUTOCHECKBOX 0x0003
#define BS_RADIOBUTTON 0x0004
#define BS_3STATE 0x0005
#define BS_AUTO3STATE 0x0006
#define BS_GROUPBOX 0x0007
#define BS_AUTORADIOBUTTON 0x0009
#define BST_CHECKED 0x0004
/* an edit's notifications, Windows 3.1's numbers: their high byte is what the parent is told */
enum { EN_SETFOCUS = 0x0100, EN_KILLFOCUS = 0x0200, EN_CHANGE = 0x0300, EN_UPDATE = 0x0400 };

static int inside(const struct hal_win *w, uint32_t lp) {
    int x = (int16_t)lp, y = (int16_t)(lp >> 16);
    return x >= 0 && y >= 0 && x < w->w && y < w->h;
}

/* the cells of a circle d wide, in integers: doubled coordinates keep its centre exact */
static int circle_inside(int i, int j, int d) {
    int c = d - 1, x = 2 * i - c, y = 2 * j - c;
    return x * x + y * y <= d * d;
}
static void pic_circle_fill(struct pic p, int x, int y, int d, uint8_t c) {
    for (int j = 0; j < d; j++) for (int i = 0; i < d; i++)
        if (circle_inside(i, j, d)) pic_fill(p, x + i, y + j, 1, 1, c);
}
/* its rim: the cells inside that touch one outside */
static void pic_circle_frame(struct pic p, int x, int y, int d, uint8_t c) {
    for (int j = 0; j < d; j++) for (int i = 0; i < d; i++) {
        if (!circle_inside(i, j, d)) continue;
        if (!circle_inside(i - 1, j, d) || !circle_inside(i + 1, j, d) ||
            !circle_inside(i, j - 1, d) || !circle_inside(i, j + 1, d)) pic_fill(p, x + i, y + j, 1, 1, c);
    }
}
/* a check mark, 7 by 6 */
static const uint8_t check_bits[6][7] = {
    {0, 0, 0, 0, 0, 0, 1}, {0, 0, 0, 0, 0, 1, 1}, {1, 0, 0, 0, 1, 1, 0},
    {1, 1, 0, 1, 1, 0, 0}, {0, 1, 1, 1, 0, 0, 0}, {0, 1, 1, 0, 0, 0, 0},
};
#define MARK_BOX 12

/* a check box or a radio button: the mark at the left, the caption after it */
static void mark_render(struct ctl *c, const struct hal_win *w, struct pic p, int radio) {
    int by = (p.h - MARK_BOX) / 2;
    int on = c->check != 0;
    if (radio) {
        pic_circle_fill(p, 0, by, MARK_BOX, on ? AQUA_HILITE : AQUA_FACE_TOP);
        pic_circle_frame(p, 0, by, MARK_BOX, on ? AQUA_BLUE_DARK : AQUA_EDGE);
    } else {
        pic_round_fill(p, 0, by, MARK_BOX, MARK_BOX, on ? AQUA_HILITE : AQUA_FACE_TOP, 3);
        pic_round_frame(p, 0, by, MARK_BOX, MARK_BOX, on ? AQUA_BLUE_DARK : AQUA_EDGE, 3);
        if (c->check == 1)
            for (int j = 0; j < 6; j++) for (int i = 0; i < 7; i++)
                if (check_bits[j][i]) pic_fill(p, 2 + i, by + 3 + j, 1, 1, AQUA_HILITE_INK);
        else if (c->check == 2)
            pic_fill(p, 3, by + 5, MARK_BOX - 6, 2, AQUA_HILITE_INK);
    }
    hwh_font_t *f = font_of(c);
    if (w->title[0] && f) pic_text(p, MARK_BOX + 5, (p.h - font_h(c)) / 2, w->title, f, w->enabled ? AQUA_INK : AQUA_EDGE, p.w - 2);
    c->shown_h = p.h;
}

/* a group box: a frame with its caption interrupting the top line */
static void group_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    hwh_font_t *f = font_of(c);
    int fh = font_h(c), gap = 6, tw = 0;
    if (w->title[0] && f) tw = hwh_font_extent(f, (const uint8_t *)w->title, (int)strlen(w->title));
    pic_fill(p, 0, fh / 2, gap, 1, AQUA_EDGE);
    if (gap + tw + 4 < p.w) pic_fill(p, gap + tw + 4, fh / 2, p.w - gap - tw - 4, 1, AQUA_EDGE);
    pic_fill(p, 0, fh / 2, 1, p.h - fh / 2, AQUA_EDGE);
    pic_fill(p, p.w - 1, fh / 2, 1, p.h - fh / 2, AQUA_EDGE);
    pic_fill(p, 0, p.h - 1, p.w, 1, AQUA_EDGE);
    if (tw > 0) pic_text(p, gap + 2, 0, w->title, f, AQUA_INK, p.w - 2);
    c->shown_h = p.h;
}

static void button_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    int type = w->style & BS_TYPE;
    if (type == BS_CHECKBOX || type == BS_AUTOCHECKBOX || type == BS_3STATE || type == BS_AUTO3STATE) { mark_render(c, w, p, 0); return; }
    if (type == BS_RADIOBUTTON || type == BS_AUTORADIOBUTTON) { mark_render(c, w, p, 1); return; }
    if (type == BS_GROUPBOX) { group_render(c, w, p); return; }
    int def = type == BS_DEFPUSHBUTTON;
    int radius = AQUA_RADIUS;
    uint8_t top = def ? AQUA_BLUE : AQUA_FACE_TOP;
    uint8_t bot = def ? AQUA_BLUE_DARK : AQUA_FACE_BOT;
    uint8_t ink = def ? AQUA_BLUE_INK : AQUA_INK;
    if (c->pressed) { top = def ? AQUA_BLUE_DARK : aqua(205, 206, 209);
                      bot = def ? aqua(0, 44, 120) : aqua(186, 187, 190); }
    /* Aqua push button: a rounded, shaded capsule; the default is blue */
    pic_round_fill(p, 0, 0, p.w, p.h, bot, radius);
    pic_gradient(p, 1, 1, p.w - 2, p.h - 2, top, bot, radius - 1);
    pic_round_frame(p, 0, 0, p.w, p.h, def ? AQUA_BLUE_DARK : AQUA_EDGE, radius);
    hwh_font_t *f = font_of(c);
    int h = 12;
    hwh_font_metrics(f, &h, NULL, NULL, NULL, NULL, NULL);
    int adv = w->title[0] ? hwh_font_extent(f, (const uint8_t *)w->title, (int)strlen(w->title)) : 0;
    if (adv > 0)
        pic_text(p, (p.w - adv) / 2, (p.h - h) / 2, w->title, f, ink, p.w - 4);
    c->shown_h = p.h;
}

static int button_proc(struct ctl *c, const struct hal_win *w, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    int type = w->style & BS_TYPE;
    int mark = type == BS_CHECKBOX || type == BS_AUTOCHECKBOX || type == BS_RADIOBUTTON || type == BS_AUTORADIOBUTTON ||
              type == BS_3STATE || type == BS_AUTO3STATE;
    /* the automatic kinds change their own mark when they are told they were clicked */
    int automatic = type == BS_AUTOCHECKBOX || type == BS_AUTO3STATE || type == BS_AUTORADIOBUTTON;
    switch (msg) {
        case WM_GETDLGCODE:
            *result = DLGC_BUTTON | (type == BS_DEFPUSHBUTTON ? DLGC_DEFPUSHBUTTON
                                    : type == BS_PUSHBUTTON ? DLGC_UNDEFPUSHBUTTON : 0);
            return 1;
        case WM_LBUTTONDOWN:
            c->pressed = 1;
            c->captured = 1;
            hal_capture_set(w->hwnd);
            c->dirty = 1;
            *result = 0;
            return 1;
        case WM_MOUSEMOVE:
            if (c->captured) {                          /* held: it follows the pointer in and out */
                int on = inside(w, lp);
                if (on != c->pressed) { c->pressed = on; c->dirty = 1; }
            }
            *result = 0;
            return 1;
        case WM_LBUTTONUP:
            if (c->captured) {
                c->captured = 0;
                hal_capture_set(0);
                c->pressed = 0;
                c->dirty = 1;
                if (inside(w, lp)) {
                    if (automatic) { c->check = type == BS_AUTO3STATE ? (c->check + 1) % 3 : !c->check; c->dirty = 1; }
                    notify(w, BN_CLICKED);
                }
            }
            *result = 0;
            return 1;
        case WM_KILLFOCUS:
            if (c->captured) { c->captured = 0; c->pressed = 0; hal_capture_set(0); c->dirty = 1; }
            return 1;
        case WM_KEYDOWN:                                /* Space presses it; Return a push button's (a mark's is the dialog's) */
            if (wp == VK_SPACE || (wp == VK_RETURN && !mark)) {
                if (automatic) { c->check = type == BS_AUTO3STATE ? (c->check + 1) % 3 : !c->check; c->dirty = 1; }
                notify(w, BN_CLICKED);
            }
            *result = 0;
            return 1;
        case BM_GETSTATE: *result = (uint32_t)(c->pressed | (c->check ? BST_CHECKED : 0)); return 1;
        case BM_SETSTATE: c->pressed = wp != 0; c->dirty = 1; *result = 0; return 1;
        case BM_GETCHECK: *result = (uint32_t)c->check; return 1;
        case BM_SETCHECK: c->check = (int)(wp & 3); c->dirty = 1; *result = 0; return 1;
        default: return 0;
    }
}

/* s from (x, y), a word at a time: a word that would pass `right` starts
 * the next line, `line_h` below; a line break in the text starts one too;
 * nothing is drawn at or below `bottom`. */
static void wrapped_text(struct pic p, int x, int y, const char *s, hwh_font_t *f, uint8_t fg, int right, int bottom, int line_h) {
    int space = hwh_font_extent(f, (const uint8_t *)" ", 1), cx = x;
    if (line_h < 1) line_h = 1;
    while (*s && y + line_h <= bottom) {
        if (*s == '\r' || *s == '\n') { s += s[0] == '\r' && s[1] == '\n' ? 2 : 1; cx = x; y += line_h; continue; }
        if (*s == ' ') { s++; cx += space; continue; }
        const char *e = s;
        while (*e && *e != ' ' && *e != '\r' && *e != '\n') e++;
        int adv = hwh_font_extent(f, (const uint8_t *)s, (int)(e - s));
        if (adv > 0) {
            if (cx > x && cx + adv > right) { cx = x; y += line_h; if (y + line_h > bottom) break; }
            char word[512];
            size_t n = (size_t)(e - s);
            if (n >= sizeof word) n = sizeof word - 1;
            memcpy(word, s, n); word[n] = 0;
            pic_text(p, cx, y, word, f, fg, right);
            cx += adv;
        }
        s = e;
    }
}

/* ── STATIC ──
 * A text control. The dialog's is a blank one the size of its face, the
 * panel its other controls sit on: a white field with no frame. */
/* A left-aligned static wraps its words inside its width, a line to the
 * height of its font, as Windows' does; any other keeps one line. */
static void static_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    pic_fill(p, 0, 0, p.w, p.h, nearest(255, 255, 255));
    if (w->title[0]) {
        hwh_font_t *f = font_of(c);
        uint8_t ink = nearest(0, 0, 0);
        if ((w->style & 0xF) == 0 /* SS_LEFT */ && f) wrapped_text(p, 1, 1, w->title, f, ink, p.w - 1, p.h, font_h(c));
        else pic_text(p, 1, 1, w->title, f, ink, p.w - 1);
    }
    c->shown_h = p.h;
}

/* ── EDIT ── */
/* A single line of text the user changes, with Windows 3.1's messages and
 * notifications — the numbers of the engine's windows.h, where EM_GETSEL
 * is WM_USER + 0 and not Win32's 0x00B0. Its text is kept in its window's
 * title too, where GetWindowText reads it. */
enum { EM_GETSEL = WM_USER + 0, EM_SETSEL = WM_USER + 1, EM_GETLINECOUNT = WM_USER + 10,
       EM_LINEINDEX = WM_USER + 11, EM_LINELENGTH = WM_USER + 17, EM_REPLACESEL = WM_USER + 18,
       EM_GETLINE = WM_USER + 20, EM_LIMITTEXT = WM_USER + 21, EM_LINEFROMCHAR = WM_USER + 25 };
enum { WM_CUT = 0x0300, WM_COPY = 0x0301, WM_PASTE = 0x0302, WM_CLEAR = 0x0303 };
#define EDIT_PAD 5
#define EDIT_MAX 512

/* its text, taken from its window's the first time it is wanted */
static char *edit_text(struct ctl *c, const struct hal_win *w) {
    if (!c->etext) {
        c->etext = calloc(EDIT_MAX, 1);
        if (c->etext) {
            snprintf(c->etext, EDIT_MAX, "%s", w->title);
            c->caret = c->anchor = (int)strlen(c->etext);
        }
    }
    return c->etext;
}
static int edit_width(hwh_font_t *f, const char *s, int n) {
    return f && n > 0 ? hwh_font_extent(f, (const uint8_t *)s, n) : 0;
}
/* the character the field's x-th pixel stands before */
static int edit_index_at(struct ctl *c, hwh_font_t *f, int x) {
    int n = (int)strlen(c->etext), cx = EDIT_PAD - c->top, best = 0, bestd = 1 << 30;
    for (int i = 0; i <= n; i++) {
        int d = x - cx;
        if (d < 0) d = -d;
        if (d < bestd) { bestd = d; best = i; }
        if (i < n) cx += edit_width(f, c->etext + i, 1);
    }
    return best;
}
/* the selection's first character and the one after its last; 0 when there is none */
static int edit_sel(struct ctl *c, int *s0, int *s1) {
    int a = c->caret, b = c->anchor;
    if (a > b) { int t = a; a = b; b = t; }
    *s0 = a;
    *s1 = b;
    return a != b;
}
static void edit_delete_sel(struct ctl *c) {
    int s0, s1;
    if (!edit_sel(c, &s0, &s1)) return;
    memmove(c->etext + s0, c->etext + s1, strlen(c->etext + s1) + 1);
    c->caret = c->anchor = s0;
}
/* what the user changed: the window's text follows, then the parent hears of it */
static void edit_changed(struct ctl *c, const struct hal_win *w) {
    hal_win_set_title(w->hwnd, c->etext);
    c->dirty = 1;
    notify(w, EN_UPDATE);
    notify(w, EN_CHANGE);
}

/* ── a multi-line edit's lines ── */
#define EDIT_LINES_MAX (EDIT_MAX / 2 + 2)
#define EDIT_PAD_Y 3

/* where each line of the text starts when shown `width` wide: at a line
 * break, or at the word that would not fit the line before it. The starts
 * fill `starts`, the end of the text last; the count is answered. */
static int edit_lines(struct ctl *c, hwh_font_t *f, int width, int *starts, int max) {
    const char *t = c->etext;
    int n = (int)strlen(t), nl = 1, i = 0, x = 0;
    starts[0] = 0;
    while (i < n) {
        if (t[i] == '\r' || t[i] == '\n') {                 /* a break ends the line */
            i += t[i] == '\r' && t[i + 1] == '\n' ? 2 : 1;
            if (nl < max - 1) starts[nl++] = i;
            x = 0;
            continue;
        }
        int e = i;                                         /* a word, then the spaces after it */
        while (e < n && t[e] != ' ' && t[e] != '\r' && t[e] != '\n') e++;
        int word = edit_width(f, t + i, e - i);
        if (x > 0 && x + word > width && nl < max - 1) { starts[nl++] = i; x = 0; }
        x += word;
        int s = e;
        while (s < n && t[s] == ' ') s++;
        x += edit_width(f, t + e, s - e);
        i = s;
    }
    starts[nl] = n;
    return nl;
}
/* a line's characters from a to b, its break left out */
static int edit_line_len(const char *t, int a, int b) {
    if (b > a && t[b - 1] == '\n') b--;
    if (b > a && t[b - 1] == '\r') b--;
    return b - a;
}
static int edit_line_of(const int *starts, int nl, int index) {
    int k = 0;
    while (k + 1 < nl && starts[k + 1] <= index) k++;
    return k;
}
/* the lines of the edit as it shows in its window: one when it is single-line */
static int edit_layout(struct ctl *c, const struct hal_win *w, int *starts) {
    if (!(w->style & 0x0004)) { starts[0] = 0; starts[1] = (int)strlen(c->etext); return 1; }
    return edit_lines(c, font_of(c), w->w - 2 * EDIT_PAD, starts, EDIT_LINES_MAX);
}

/* the text from a to b at x on y, the selected part of it on blue */
static void edit_draw(struct ctl *c, hwh_font_t *f, struct pic p, int a, int b, int x, int y, int fh,
                      int s0, int s1, uint8_t ink) {
    if (s0 < a) s0 = a;                                     /* the selection, cut to what is drawn */
    if (s0 > b) s0 = b;
    if (s1 < a) s1 = a;
    if (s1 > b) s1 = b;
    int from[3] = { a, s0, s1 }, to[3] = { s0, s1, b };               /* plain, selected, plain */
    for (int k = 0; k < 3; k++) {
        int len = to[k] - from[k];
        if (len <= 0) continue;
        int rx = x + edit_width(f, c->etext + a, from[k] - a);
        if (k == 1) pic_fill(p, rx, y, edit_width(f, c->etext + from[k], len), fh, AQUA_HILITE);
        char run[EDIT_MAX];
        if (len >= (int)sizeof run) len = (int)sizeof run - 1;
        memcpy(run, c->etext + from[k], (size_t)len);
        run[len] = 0;
        pic_text(p, rx, y, run, f, k == 1 ? AQUA_HILITE_INK : ink, p.w - EDIT_PAD);
    }
}

/* the character a point of the field stands before: the line at its height */
static int edit_index_xy(struct ctl *c, const struct hal_win *w, hwh_font_t *f, int x, int y) {
    if (!(w->style & 0x0004)) return edit_index_at(c, f, x);
    int starts[EDIT_LINES_MAX];
    int nl = edit_layout(c, w, starts);
    int fh = font_h(c), visible = (w->h - 2 * EDIT_PAD_Y) / fh;
    int line = c->top + (y - EDIT_PAD_Y) / fh;
    if (visible < 1) visible = 1;
    if (line < c->top) line = c->top;
    if (line >= nl) line = nl - 1;
    int a = starts[line], len = edit_line_len(c->etext, a, starts[line + 1]);
    int best = a, bestd = 1 << 30, cx = EDIT_PAD;
    for (int i = 0; i <= len; i++) {
        int d = x - cx;
        if (d < 0) d = -d;
        if (d < bestd) { bestd = d; best = a + i; }
        if (i < len) cx += edit_width(f, c->etext + a + i, 1);
    }
    return best;
}

/* an Aqua text field: a rounded white field, a blue ring while it has the
 * focus, the selection on blue, and the caret. A multi-line edit wraps its
 * words and scrolls by lines to keep the caret's in view. */
static void edit_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    edit_text(c, w);
    hwh_font_t *f = font_of(c);
    int fh = font_h(c), n = (int)strlen(c->etext);
    int focused = hal_focus_get() == w->hwnd;
    int s0, s1;
    edit_sel(c, &s0, &s1);
    pic_round_fill(p, 0, 0, p.w, p.h, AQUA_FACE_TOP, AQUA_RADIUS);
    pic_round_frame(p, 0, 0, p.w, p.h, focused ? AQUA_BLUE : AQUA_EDGE, AQUA_RADIUS);
    uint8_t ink = w->enabled ? AQUA_INK : AQUA_EDGE;
    if (!(w->style & 0x0004)) {
        int ty = (p.h - fh) / 2;
        int cx = EDIT_PAD + edit_width(f, c->etext, c->caret) - c->top;   /* the caret stays in view */
        if (cx > p.w - EDIT_PAD) c->top += cx - (p.w - EDIT_PAD);
        if (cx < EDIT_PAD) c->top -= EDIT_PAD - cx;
        if (c->top < 0) c->top = 0;
        edit_draw(c, f, p, 0, n, EDIT_PAD - c->top, ty, fh, s0, s1, ink);
        if (focused) pic_fill(p, EDIT_PAD + edit_width(f, c->etext, c->caret) - c->top, ty, 1, fh, AQUA_INK);
        c->shown_h = p.h;
        return;
    }
    int starts[EDIT_LINES_MAX];
    int nl = edit_layout(c, w, starts);
    int visible = (p.h - 2 * EDIT_PAD_Y) / fh, cl = edit_line_of(starts, nl, c->caret);
    if (visible < 1) visible = 1;
    if (cl < c->top) c->top = cl;                           /* the caret's line stays in view */
    if (cl >= c->top + visible) c->top = cl - visible + 1;
    for (int k = c->top; k < nl && k < c->top + visible; k++) {
        int len = edit_line_len(c->etext, starts[k], starts[k + 1]);
        edit_draw(c, f, p, starts[k], starts[k] + len, EDIT_PAD, EDIT_PAD_Y + (k - c->top) * fh, fh, s0, s1, ink);
    }
    if (focused)
        pic_fill(p, EDIT_PAD + edit_width(f, c->etext + starts[cl], c->caret - starts[cl]),
                 EDIT_PAD_Y + (cl - c->top) * fh, 1, fh, AQUA_INK);
    c->shown_h = p.h;
}

static int edit_proc(struct ctl *c, const struct hal_win *w, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    char *t = edit_text(c, w);
    if (!t) return 1;
    int n = (int)strlen(t), s0, s1;
    switch (msg) {
        case WM_GETDLGCODE: *result = DLGC_WANTARROWS | DLGC_WANTCHARS; return 1;
        case WM_SETTEXT: {
            char *s = read_far_str(lp);
            if (!s) return 1;
            snprintf(t, EDIT_MAX, "%s", s);
            free(s);
            c->caret = c->anchor = (int)strlen(t);
            c->top = 0;
            hal_win_set_title(w->hwnd, t);
            c->dirty = 1;
            *result = 1;
            return 1;
        }
        case WM_GETTEXT: {                                   /* wParam: the room, lParam: the far buffer */
            int room = wp > 0 ? (int)wp - 1 : 0;
            if (room > n) room = n;
            char buf[EDIT_MAX];
            if (room >= (int)sizeof buf) room = (int)sizeof buf - 1;
            memcpy(buf, t, (size_t)room);
            buf[room] = 0;
            write_far_str(lp, buf);
            *result = (uint32_t)room;
            return 1;
        }
        case WM_GETTEXTLENGTH: *result = (uint32_t)n; return 1;
        case WM_CHAR: {
            int ch = wp & 0xFF;
            if (ch == 0x08) {                                /* backspace: the selection, else the character before (a break: two) */
                if (!edit_sel(c, &s0, &s1) && c->caret > 0) {
                    int back = c->caret >= 2 && t[c->caret - 2] == '\r' && t[c->caret - 1] == '\n' ? 2 : 1;
                    memmove(t + c->caret - back, t + c->caret, (size_t)(n - c->caret + 1));
                    c->caret -= back;
                    c->anchor = c->caret;
                } else edit_delete_sel(c);
            } else if (ch == 0x7F) {                         /* Delete's character: the selection, else the one after */
                if (!edit_sel(c, &s0, &s1) && c->caret < n) {
                    int fwd = c->caret + 1 < n && t[c->caret] == '\r' && t[c->caret + 1] == '\n' ? 2 : 1;
                    memmove(t + c->caret, t + c->caret + fwd, (size_t)(n - c->caret));
                } else edit_delete_sel(c);
                c->anchor = c->caret;
            } else if ((ch == 0x0D || ch == 0x0A) && (w->style & 0x1000) && n < EDIT_MAX - 2) {
                edit_delete_sel(c);                          /* a multi-line edit that wants Return: a line break */
                n = (int)strlen(t);
                memmove(t + c->caret + 2, t + c->caret, (size_t)(n - c->caret + 1));
                t[c->caret++] = '\r';
                t[c->caret++] = '\n';
                c->anchor = c->caret;
            } else if (ch >= 0x20 && n < EDIT_MAX - 1) {
                edit_delete_sel(c);
                n = (int)strlen(t);
                if (w->style & 0x0008) ch = toupper(ch);     /* ES_UPPERCASE */
                if (w->style & 0x0010) ch = tolower(ch);     /* ES_LOWERCASE */
                memmove(t + c->caret + 1, t + c->caret, (size_t)(n - c->caret + 1));
                t[c->caret++] = (char)ch;
                c->anchor = c->caret;
            } else return 0;                                 /* Return without ES_WANTRETURN, Escape and Tab are the dialog's */
            edit_changed(c, w);
            *result = 0;
            return 1;
        }
        case WM_KEYDOWN: {
            int extend = (hal_key_state(VK_SHIFT) & 0x8000) != 0, at = c->caret, moved = 1;
            int st[EDIT_LINES_MAX], nl = edit_layout(c, w, st);
            int line = edit_line_of(st, nl, c->caret), col = c->caret - st[line];
            int up = line > 0 ? edit_line_len(t, st[line - 1], st[line]) : 0;
            int down = line + 1 < nl ? edit_line_len(t, st[line + 1], st[line + 2]) : 0;
            if (wp == VK_LEFT) at--;
            else if (wp == VK_RIGHT) at++;
            else if (wp == VK_HOME) at = st[line];           /* the line's start, and the text's when there is one line */
            else if (wp == VK_END) at = st[line] + edit_line_len(t, st[line], st[line + 1]);
            else if (wp == VK_UP && line > 0) at = st[line - 1] + (col < up ? col : up);          /* the same column, a line up */
            else if (wp == VK_DOWN && line + 1 < nl) at = st[line + 1] + (col < down ? col : down);
            else if (wp == 0x2E) {                           /* Delete */
                if (!edit_sel(c, &s0, &s1) && c->caret < n) {
                    int fwd = c->caret + 1 < n && t[c->caret] == '\r' && t[c->caret + 1] == '\n' ? 2 : 1;
                    memmove(t + c->caret, t + c->caret + fwd, (size_t)(n - c->caret));
                } else edit_delete_sel(c);
                c->anchor = c->caret;
                edit_changed(c, w);
                *result = 0;
                return 1;
            } else moved = 0;
            if (!moved) return 0;
            if (at < 0) at = 0;
            if (at > n) at = n;
            c->caret = at;
            if (!extend) c->anchor = at;                    /* with Shift the selection grows or shrinks */
            c->dirty = 1;
            *result = 0;
            return 1;
        }
        case WM_LBUTTONDOWN:
            c->caret = c->anchor = edit_index_xy(c, w, font_of(c), (int)(int16_t)lp, (int)(int16_t)(lp >> 16));
            c->captured = 1;
            hal_capture_set(w->hwnd);
            c->dirty = 1;
            *result = 0;
            return 1;
        case WM_LBUTTONDBLCLK: {                            /* the word around the caret: what is not a space */
            c->caret = c->anchor = edit_index_xy(c, w, font_of(c), (int)(int16_t)lp, (int)(int16_t)(lp >> 16));
            while (c->caret > 0 && (unsigned char)t[c->caret - 1] > ' ') c->caret--;
            while (c->anchor < n && (unsigned char)t[c->anchor] > ' ') c->anchor++;
            c->dirty = 1;
            *result = 0;
            return 1;
        }
        case WM_MOUSEMOVE:
            if (c->captured) { c->caret = edit_index_xy(c, w, font_of(c), (int)(int16_t)lp, (int)(int16_t)(lp >> 16)); c->dirty = 1; }
            *result = 0;
            return 1;
        case WM_LBUTTONUP:
            if (c->captured) { c->captured = 0; hal_capture_set(0); }
            *result = 0;
            return 1;
        case WM_SETFOCUS: notify(w, EN_SETFOCUS); c->dirty = 1; return 1;
        case WM_KILLFOCUS:
            if (c->captured) { c->captured = 0; hal_capture_set(0); }
            notify(w, EN_KILLFOCUS);
            c->dirty = 1;
            return 1;
        case WM_CUT: case WM_CLEAR:                         /* there is no clipboard: what leaves the text is gone */
            if (edit_sel(c, &s0, &s1)) { edit_delete_sel(c); edit_changed(c, w); }
            *result = 0;
            return 1;
        case WM_COPY: case WM_PASTE: *result = 0; return 1;
        case EM_GETSEL:                                     /* two words at lParam: the first character, the one after the last */
            edit_sel(c, &s0, &s1);
            write_far_int(lp, s0);
            write_far_int(lp + 2, s1);
            *result = (uint32_t)(s1 - s0);
            return 1;
        case EM_SETSEL:                                     /* wParam: the first character; lParam: the one after the last, -1 for the end */
            c->anchor = wp <= (uint16_t)n ? wp : n;
            c->caret = lp == 0xFFFF || (int)(int16_t)lp > n ? n : (int)(int16_t)lp;
            if (c->caret < 0) c->caret = 0;
            c->dirty = 1;
            *result = 0;
            return 1;
        case EM_GETLINECOUNT: { int st[EDIT_LINES_MAX]; *result = (uint32_t)edit_layout(c, w, st); return 1; }
        case EM_LINEINDEX: {                                /* wParam: the line, -1 for the caret's: where it starts, -1 for no such line */
            int st[EDIT_LINES_MAX], nl = edit_layout(c, w, st);
            int line = wp == 0xFFFF ? edit_line_of(st, nl, c->caret) : (int)(int16_t)wp;
            *result = line >= 0 && line < nl ? (uint32_t)st[line] : (uint32_t)-1;
            return 1;
        }
        case EM_LINELENGTH: {                               /* wParam: a character, -1 for the caret's: its line's length */
            int st[EDIT_LINES_MAX], nl = edit_layout(c, w, st), at = wp == 0xFFFF ? c->caret : (int)(int16_t)wp;
            if (at < 0 || at > n) { *result = 0; return 1; }
            *result = (uint32_t)edit_line_len(t, st[edit_line_of(st, nl, at)], st[edit_line_of(st, nl, at) + 1]);
            return 1;
        }
        case EM_LINEFROMCHAR: {                             /* wParam: a character, -1 for the caret's: its line */
            int st[EDIT_LINES_MAX], nl = edit_layout(c, w, st), at = wp == 0xFFFF ? c->caret : (int)(int16_t)wp;
            *result = at >= 0 && at <= n ? (uint32_t)edit_line_of(st, nl, at) : (uint32_t)-1;
            return 1;
        }
        case EM_LIMITTEXT: *result = 0; return 1;
        case EM_REPLACESEL: {
            char *s = read_far_str(lp);
            if (!s) return 1;
            edit_delete_sel(c);
            n = (int)strlen(t);
            int add = (int)strlen(s);
            if (add > EDIT_MAX - 1 - n) add = EDIT_MAX - 1 - n;
            memmove(t + c->caret + add, t + c->caret, (size_t)(n - c->caret + 1));
            memcpy(t + c->caret, s, (size_t)add);
            c->caret += add;
            c->anchor = c->caret;
            free(s);
            edit_changed(c, w);
            *result = 0;
            return 1;
        }
        case EM_GETLINE: {                                  /* wParam: the line; lParam: a far buffer whose first word is its size */
            int st[EDIT_LINES_MAX], nl = edit_layout(c, w, st);
            int room = g_cpup ? (int)mem_read16(g_cpup, (uint16_t)(lp >> 16), (uint16_t)lp) : 0;
            int line = (int)(int16_t)wp, len;
            if (line < 0 || line >= nl || room <= 0) { *result = 0; return 1; }
            len = edit_line_len(t, st[line], st[line + 1]);
            if (room > len) room = len;
            for (int k = 0; k < room; k++)
                mem_write8(g_cpup, (uint16_t)(lp >> 16), (uint16_t)(lp + 2 + k), (uint8_t)t[st[line] + k]);
            *result = (uint32_t)room;
            return 1;
        }
        default: *result = 0; return 1;
    }
}

/* ── The window procedures ── */
/* A control's picture is a whole rectangle, composited row by row, so a
 * rounded shape's corners would carry whatever the buffer last held. The
 * picture is seeded with the frame's own pixels beneath the control
 * (dst at its corner), so the corners show the surface the control stands
 * on — the dialog's white, the lobby's striped field, anything. A rounded
 * control is redrawn on every composite for that reason (the frame under it
 * may have been repainted); they are a few thousand pixels each. */
static void render(struct ctl *c, const struct hal_win *w, uint8_t *dst, int W, int H, int ax, int ay) {
    struct pic p = { c->pix, c->pw, c->ph };
    c->shown_h = 0;
    for (int r = 0; r < p.h; r++) {
        uint8_t *row = p.pix + (size_t)r * p.w;
        int fy = ay + r;
        if (fy < 0 || fy >= H || !dst) { memset(row, 0, (size_t)p.w); continue; }
        for (int k = 0; k < p.w; k++) {
            int fx = ax + k;
            row[k] = (fx >= 0 && fx < W) ? dst[(size_t)fy * W + fx] : 0;
        }
    }
    if (class_is(w, "combobox")) combo_render(c, w, p);
    else if (class_is(w, "scrollbar")) sb_render(c, w, p);
    else if (class_is(w, "button")) button_render(c, w, p);
    else if (class_is(w, "listbox")) list_render(c, w, p);
    else if (class_is(w, "static")) static_render(c, w, p);
    else if (class_is(w, "edit")) edit_render(c, w, p);
}

/* put one control's picture over the frame */
static int place(struct ctl *c, uint8_t *dst, int W, int H) {
    struct hal_win w;
    if (!hal_win_get(c->hwnd, &w) || w.w <= 0 || w.h <= 0 || !showing(c->hwnd)) return 0;
    if (!c->pix || c->pw != w.w || c->ph != w.h) {
        uint8_t *pix = realloc(c->pix, (size_t)w.w * (size_t)w.h);
        if (!pix) return 0;
        c->pix = pix; c->pw = w.w; c->ph = w.h;
        c->dirty = 1;
    }
    int x, y;
    if (!corner(c->hwnd, &x, &y)) return 0;
    int rounded = class_is(&w, "button") || class_is(&w, "combobox");
    if (c->dirty || rounded) { render(c, &w, dst, W, H, x, y); c->dirty = 0; }
    if (c->shown_h <= 0) return 0;
    int cx = 0, cy = 0, cw = W, ch = H;
    clip_parents(c->hwnd, &cx, &cy, &cw, &ch);
    int x0 = x > cx ? x : cx, x1 = x + w.w < cx + cw ? x + w.w : cx + cw;
    int y0 = y > cy ? y : cy, y1 = y + c->shown_h < cy + ch ? y + c->shown_h : cy + ch;
    for (int ry = y0; ry < y1; ry++)
        memcpy(dst + (size_t)ry * W + x0, c->pix + (size_t)(ry - y) * c->pw + (x0 - x), (size_t)(x1 - x0));
    return x1 > x0 && y1 > y0;
}

/* A static is a panel, not a widget laid over its elders. The engine puts
 * a white one under its Voice dialog — a later sibling, which paints its
 * label over the panel from its own window DC, into the frame. A static
 * is therefore laid into the frame BENEATH the windows above it and takes
 * no part in the composite. */
/* The control record of a window of the static class — made on first
 * sight, for a panel is laid the moment it is shown, before any message of
 * its own has made the record. NULL for any other window. */
static struct ctl *panel_of(uint16_t hwnd) {
    struct hal_win w;
    if (!hal_win_get(hwnd, &w) || !class_is(&w, "static")) return NULL;
    return ctl_of(hwnd);
}
static int is_panel(struct ctl *c) {
    struct hal_win w;
    return hal_win_get(c->hwnd, &w) && class_is(&w, "static");
}

int hwh_controls_composite(uint8_t *dst, int W, int H) {
    static uint8_t pal_seen[256 * 4];
    if (memcmp(pal_seen, g_pal, sizeof pal_seen)) {         /* a new palette recolors every picture */
        memcpy(pal_seen, g_pal, sizeof pal_seen);
        for (int i = 0; i < MAXCTL; i++) g_ctl[i].dirty = 1;
        hwh_controls_underlay(0, dst, W, H);
        if (dst != g_idx) hwh_controls_underlay(0, g_idx, W, H);
    }
    int placed = 0;
    for (int pass = 0; pass < 2; pass++)                    /* a dropped list goes last: over its siblings */
        for (int i = 0; i < MAXCTL; i++) {
            struct ctl *c = &g_ctl[i];
            if (c->used && c->dropped == pass && !is_panel(c) && place(c, dst, W, H)) placed++;
        }
    return placed;
}

/* Lay the visible statics that stand above hwnd into the frame — every
 * one for hwnd 0. Called when a window is shown and when hwnd finishes
 * painting (a window's DC never covers its children or the siblings
 * above it), and when the palette changes. */
int hwh_controls_underlay(uint16_t hwnd, uint8_t *dst, int W, int H) {
    int laid = 0;
    int n = hal_win_count();
    if (n > MAXCTL) n = MAXCTL;
    for (int h = 1; h <= n; h++) {
        struct ctl *c = panel_of((uint16_t)h);
        if (!c || (hwnd && !hal_win_above((uint16_t)h, hwnd))) continue;
        c->dirty = 1;
        laid += place(c, dst, W, H);
    }
    return laid;
}

int hwh_controls_panel_relay(uint16_t hwnd, uint8_t *dst, int W, int H) {
    struct ctl *c = panel_of(hwnd);
    if (!c) return 0;
    c->dirty = 1;
    return place(c, dst, W, H);
}

/* The window is destroyed: its record goes, and with it its picture. */
void hwh_control_gone(uint16_t hwnd) {
    if (hwnd < 1 || hwnd > MAXCTL) return;
    struct ctl *c = &g_ctl[hwnd - 1];
    if (c->hwnd == hwnd && c->used) {
        free(c->pix);
        c->pix = NULL;
        for (int i = 0; i < c->nitems; i++) free(c->items[i]);   /* a combo's or a list's rows go with it */
        free(c->items); free(c->data);
        c->items = NULL; c->data = NULL; c->nitems = c->cap = 0;
        free(c->etext);
        c->etext = NULL;                                 /* an edit's text goes with it */
        c->used = 0;
    }
}

/* ── The dialog manager's keys ── */
/* IsDialogMessage(hDlg, &msg) for a dialog the engine runs itself (the
 * native panels own their event loop): Return takes the default push
 * button — the button that has the focus, if it is one —, Escape and
 * Break the Cancel button, and Tab, Shift+Tab, or an arrow from a button
 * move the focus among the dialog's tab stops. A button is pressed by the
 * Return its own procedure takes. Answers 1 when the message is consumed. */
#define IDCANCEL 2

/* the dialog's visible, enabled tab stops, in the order they were made */
static int dlg_tab_stops(uint16_t hdlg, uint16_t *out, int max) {
    struct hal_win w;
    int n = 0;
    for (int i = 0; i < hal_win_count() && n < max; i++) {
        uint16_t h = hal_win_hwnd(i);
        if (!hal_win_get(h, &w) || w.parent != hdlg) continue;
        if (w.visible && w.enabled && (w.ws & WS_TABSTOP)) out[n++] = h;
    }
    return n;
}

/* press the dialog's button that is h, or the one whose caption or id is wanted */
static int dlg_press(uint16_t hdlg, uint16_t want_h, const char *caption, uint16_t id) {
    struct hal_win w;
    for (int i = 0; i < hal_win_count(); i++) {
        uint16_t h = hal_win_hwnd(i);
        if (!hal_win_get(h, &w) || w.parent != hdlg || !class_is(&w, "button")) continue;
        if (!w.visible || !w.enabled) continue;
        if (want_h ? h != want_h
                   : caption ? strcasecmp(w.title, caption) != 0
                             : w.ctrlid != id) continue;
        /* Its procedure posts BN_CLICKED to the dialog. A Return posted to the
         * button instead would be offered back to IsDialogMessage, forever. */
        uint32_t r;
        hwh_control_proc(h, WM_KEYDOWN, VK_RETURN, 0, &r);
        return 1;
    }
    return 0;
}

int hwh_dialog_key(uint16_t hdlg, uint16_t mseg, uint16_t moff) {
    CPU *cpu = g_cpup;
    struct hal_win d, f;
    if (!cpu || !mseg || !hal_win_get(hdlg, &d)) return 0;
    uint16_t msg = mem_read16(cpu, mseg, (uint16_t)(moff + 2)), wp = mem_read16(cpu, mseg, (uint16_t)(moff + 4));
    if (msg == WM_CHAR && wp == '\r') return 1;         /* Return's character follows the key that took it */
    if (msg != WM_KEYDOWN && msg != WM_SYSKEYDOWN) return 0;
    uint16_t focus = hal_focus_get();
    int on_button = hal_win_get(focus, &f) && f.parent == hdlg && class_is(&f, "button") &&
                    ((f.style & BS_TYPE) == BS_PUSHBUTTON || (f.style & BS_TYPE) == BS_DEFPUSHBUTTON);
    if (wp == VK_RETURN) {                              /* the focused button, else the default one */
        if (on_button) return dlg_press(hdlg, focus, NULL, 0);
        struct hal_win w;
        for (int i = 0; i < hal_win_count(); i++) {
            uint16_t h = hal_win_hwnd(i);
            if (!hal_win_get(h, &w) || w.parent != hdlg || !class_is(&w, "button")) continue;
            if ((w.style & BS_TYPE) == BS_DEFPUSHBUTTON) return dlg_press(hdlg, h, NULL, 0);
        }
        return 0;
    }
    if (wp == VK_ESCAPE || wp == VK_CANCEL) {           /* the Cancel button; without one, its id */
        if (dlg_press(hdlg, 0, "Cancel", IDCANCEL)) return 1;
        hal_msg_post(hdlg, WM_COMMAND, (uint16_t)IDCANCEL, 0);
        return 1;
    }
    if (wp == VK_TAB || (on_button && (wp == VK_UP || wp == VK_DOWN || wp == VK_LEFT || wp == VK_RIGHT))) {
        uint16_t stops[64];
        int n = dlg_tab_stops(hdlg, stops, 64);
        if (!n) return 0;
        int at = -1;
        for (int k = 0; k < n; k++) if (stops[k] == focus) at = k;
        int back = wp == VK_TAB && (hal_key_state(VK_SHIFT) & 0x8000);
        hal_focus_set(stops[at < 0 ? 0 : (at + (back ? n - 1 : 1)) % n]);
        return 1;
    }
    return 0;
}

/* A window of a built-in control class takes every message sent its way,
 * known or not, and the engine's window procedure never sees it. Answers 1
 * with the control's result in *result; 0 for any other window. */
int hwh_control_proc(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result) {
    struct hal_win w;
    if (!hal_win_get(hwnd, &w)) return 0;
    int combo = class_is(&w, "combobox"), bar = class_is(&w, "scrollbar");
    int btn = class_is(&w, "button"), stc = class_is(&w, "static"), lb = class_is(&w, "listbox"), edt = class_is(&w, "edit");
    if (!combo && !bar && !btn && !stc && !lb && !edt) return 0;
    struct ctl *c = ctl_of(hwnd);
    if (!c) { *result = 0; return 1; }
    *result = 0;
    switch (msg) {
        case WM_NCCREATE: *result = 1; return 1;            /* the control agrees to be made */
        case WM_SETCURSOR:                                 /* the pointer over a control: the edit's I-beam, the rest's arrow (user16_mac.c) */
            { extern uint16_t hal_cursor_default(uint16_t hwnd);
              *result = hal_cursor_default(hwnd); return 1; }
        case WM_ERASEBKGND: *result = 1; return 1;          /* its picture covers it */
        case WM_SHOWWINDOW:
            c->dirty = 1;
            /* a panel shown goes into the frame at once */
            if (stc && wp) hwh_controls_underlay(hwnd, g_idx, 640, 460);
            return 1;
        case WM_ENABLE:
            if (!wp && combo) combo_close(c, &w, 0);        /* a disabled control puts its list away */
            c->dirty = 1;
            return 1;
        case WM_SETFONT: c->font = wp; c->dirty = 1; return 1;
        case WM_GETFONT: *result = c->font; return 1;
        case WM_GETDLGCODE: return (bar || stc) ? 1 : 0;    /* a combo and a button answer for themselves */
        case WM_SETTEXT:                                   /* its caption changed: a static's or a button's picture follows
                                                             * (a combo and an edit take the text themselves) */
            if (!combo && !lb && !edt) { c->dirty = 1; *result = 1; return 1; }
            break;
        case WM_LBUTTONDOWN:                             /* a pressed control takes the keyboard focus, as the
                                                             * built-in classes do in their own wndprocs; a bar
                                                             * and a static have none to take */
            if ((combo || btn || lb || edt) && hal_focus_get() != hwnd) hal_focus_set(hwnd);
            break;
        default: break;
    }
    if (msg == WM_PAINT) {                                  /* its picture follows at the next present */
        c->dirty = 1;
        hal_validate(hwnd);
        return 1;
    }
    if (stc) return 1;                                      /* a static answers 0 to everything */
    if (combo ? combo_proc(c, &w, msg, wp, lp, result)
              : bar ? sb_proc(c, &w, msg, wp, lp, result)
                    : lb ? list_proc(c, &w, msg, wp, lp, result)
                          : edt ? edit_proc(c, &w, msg, wp, lp, result)
                                : button_proc(c, &w, msg, wp, lp, result)) return 1;
    *result = 0;
    return 1;
}
