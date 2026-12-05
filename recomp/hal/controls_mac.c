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
#include "dialog_bands.h"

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
    int list_up, dy, dh, bar_press;    /* combobox: its list opened over the field; how far the window was raised for it; how much it grew for the panel; the press on its bar */
    char **items; int *data;           /* combobox, listbox: the list's strings, and each row's data */
    int nitems, cap;
    int pos, min, max, page;           /* scrollbar: position, range, a page */
    int pressed;                       /* button: held down */
    int check;                         /* button: a check box's or a radio button's mark (a 3-state's: 0, 1 or 2) */
    char *etext;                       /* edit: its text; top is then how far it is scrolled to the left */
    int caret, anchor;                 /* edit: the caret's place, and where a selection starts (the same: none) */
    int dragging, drag0, pos0;         /* scrollbar: the thumb is being dragged. a list's: its bar's thumb, from row pos0 */
    int top, tracking;                 /* a list's first standing row. listbox: the press that chose a row follows the pointer */
    uint8_t *pix;                      /* the picture: palette indices, row-major — the controls' own palette (g_ctl_pal) */
    uint8_t *pown;                     /* per pixel of pix: 1 = the control's ink (its palette), 0 = the frame beneath shows */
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
/* A control's picture is drawn in the CONTROLS' palette (g_ctl_pal, the
 * Mac's system colours the original's dialogs used, which the frame's
 * 256-colour palette does not carry), and `own` says per pixel whether the
 * control's ink stands there: the plane's own pixel shows where it is 0
 * (a rounded corner). The presenter reads the plane through the frame's
 * palette where the bank plane is 0 and through g_ctl_pal where it is 1
 * (metal_present.mm); the bank plane is written as the pictures are laid. */
struct pic { uint8_t *pix; int w, h; uint8_t *own; };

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

/* ── The controls' palette and the bank plane ──
 * The original's Mac build drew its controls in the platinum greys (the
 * face 222, its bevels 173 and 114, the scroll box's edges 115, 139, 172,
 * 189 and 205), a purple menu highlight, a selection yellow, the lobby's
 * portrait-slot blue and the scroll bar's lavender end cap; those are the
 * fixed entries, read off the owner's goldens (golden/editor-portion/
 * reference). The rest is a gray of every level from 18 up — the chrome
 * pass writes the backgrounds' gradients through it — and black, white
 * and the dark shadow 32 are the first entries. */
uint8_t g_ctl_pal[256 * 4];
static uint8_t g_bank[640 * 460];
enum {
    C_BLACK = 0, C_WHITE, C_FACE, C_MID, C_DARK, C_MENU_HILITE, C_SELECT, C_SLOT, C_LIGHT, C_SHADOW,
    C_EDGE1,      /* the scroll box's dark edge, 115 */
    C_EDGE2,      /* 139 */
    C_THUMB,      /* the scroll box, 172 */
    C_EDGE3,      /* 189 */
    C_EDGE4,      /* its light edge, 205 */
    C_CAP_L,      /* the scroll bar's end cap: the light lavender (its column and row, and the light stripes) */
    C_CAP_D,      /* the dark one: the face */
    C_YELLOW,     /* the Character bar's selected row */
    C_CAP_DD,     /* the end cap's dark column */
    C_CAP_LL,     /* the end cap's first row's light column */
    C_GRAY0 = 20, /* C_GRAY0 + v - 20 is the gray of level v, 20..255 */
};
static void ctl_pal_init(void) {
    static const uint8_t fixed[][3] = {
        {0, 0, 0},        {255, 255, 255},  {222, 222, 222},  {173, 173, 173},  {114, 114, 114},
        {95, 52, 99},     {255, 255, 168},  {128, 198, 243},  {247, 247, 247},  {32, 32, 32},
        {115, 115, 115},  {139, 139, 139},  {172, 172, 172},  {189, 189, 189},  {205, 205, 205},
        {235, 183, 240},  {201, 149, 208},  {251, 238, 127},
        {169, 115, 175},  {255, 222, 255},  /* the end cap's dark column (138) and its first row's light pixel (242) */
    };
    unsigned n = 0;
    for (unsigned i = 0; i < sizeof fixed / sizeof fixed[0]; i++, n++) {
        g_ctl_pal[n * 4 + 0] = fixed[i][2]; g_ctl_pal[n * 4 + 1] = fixed[i][1];
        g_ctl_pal[n * 4 + 2] = fixed[i][0]; g_ctl_pal[n * 4 + 3] = 0xFF;
    }
    for (int v = C_GRAY0; n < 256; v++, n++) {                /* a gray of every level: 255 lands on 255 */
        g_ctl_pal[n * 4 + 0] = g_ctl_pal[n * 4 + 1] = g_ctl_pal[n * 4 + 2] = (uint8_t)v;
        g_ctl_pal[n * 4 + 3] = 0xFF;
    }
}
/* the palette entry of a gray level */
static uint8_t gray(int v) {
    if (v < C_GRAY0) return C_BLACK;
    if (v > 255) v = 255;
    return (uint8_t)(C_GRAY0 + v - 18);
}
/* the controls' palette entry nearest a color */
static uint8_t ctl_nearest(int r, int g, int b) {
    unsigned best = 0xFFFFFFFFu;
    uint8_t bi = 0;
    for (unsigned i = 0; i < 256; i++) {
        int dr = (int)g_ctl_pal[i * 4 + 2] - r, dg = (int)g_ctl_pal[i * 4 + 1] - g, db = (int)g_ctl_pal[i * 4 + 0] - b;
        unsigned d = (unsigned)(dr * dr + dg * dg + db * db);
        if (d < best) { best = d; bi = (uint8_t)i; }
    }
    return bi;
}
const uint8_t *hwh_controls_palette(void) { return g_ctl_pal; }
const uint8_t *hwh_controls_bank(void) { return g_bank; }

static void pic_fill(struct pic p, int x, int y, int w, int h, uint8_t c) {
    if (x < 0) { w += x; x = 0; }
    if (y < 0) { h += y; y = 0; }
    if (x + w > p.w) w = p.w - x;
    if (y + h > p.h) h = p.h - y;
    for (int r = 0; r < h; r++) {
        if (w > 0) {
            memset(p.pix + (size_t)(y + r) * p.w + x, c, (size_t)w);
            if (p.own) memset(p.own + (size_t)(y + r) * p.w + x, 1, (size_t)w);
        }
    }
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
                { p.pix[(size_t)(y + r) * p.w + x + c] = fg; if (p.own) p.own[(size_t)(y + r) * p.w + x + c] = 1; }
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
/* The face a control's text is drawn in: the original's Mac build set every
 * control of its dialogs, every popup's rows and every list box's in the
 * bold 12 face, whatever smaller face the engine selects (golden 04: the
 * Silence label bold where the engine selects its 9 px face; golden 08,
 * 09: the popups' rows bold); the face is the bitmap one font_mac.c opens
 * for an Arial 12 bold request. Elsewhere a control keeps the engine's. */
static int in_dialog_of(uint16_t hwnd, uint16_t dlg) {
    for (uint16_t p = hwnd, guard = 0; p && guard++ < 8; ) {
        if (p == dlg) return 1;
        struct hal_win pw;
        if (!hal_win_get(p, &pw) || !pw.parent) break;
        p = pw.parent;
    }
    return 0;
}
static int in_dialog(const struct hal_win *w) {
    for (uint16_t p = w->hwnd, guard = 0; p && guard++ < 8; ) {
        struct hal_win pw;
        if (!hal_win_get(p, &pw) || !pw.parent) break;
        if (class_is(&pw, "blt db window class")) return 1;
        p = pw.parent;
    }
    return 0;
}
static hwh_font_t *label_font(const struct ctl *c, const struct hal_win *w) {
    if (in_dialog(w) || class_is(w, "combobox") || class_is(w, "listbox")) return hwh_font_open("Arial", -12, 700, 0, 0);
    return font_of(c);
}
static int font_h(const struct ctl *c) {
    int h = 12;
    hwh_font_metrics(font_of(c), &h, NULL, NULL, NULL, NULL, NULL);
    return h;
}

/* ── The Mac look of the original's controls ──
 * The engine builds its dialogs from Win16 child windows drawn into the
 * indexed frame, so the platform's own controls cannot simply be placed over
 * them without a second, re-entrant event path. Their look is drawn here as
 * the original's Mac build drew its controls — the platinum face and its
 * bevels, white fields with a black outline and a one-pixel shadow, the
 * selection yellow, the purple menu highlight — every measure read off the
 * owner's goldens (golden/editor-portion/reference, brought back to the 1x
 * plane by tools/golden1x.py). The frame stays 8-bpp and every message, hit
 * test and state field of the control is untouched. */

/* A push button w by h at (x0, y0): a black outline with two-pixel cut
 * corners; the face is lit along its top and left by a line of the face and
 * one of white, shaded along its bottom and right by a line of the dark
 * bevel and one of the mid one. The cut corners' inner pixels read 189 (the
 * dark bevel at the bottom right), and where the mid bevel's line and column
 * meet at that corner the pixel is the dark bevel (golden 04, the Silence
 * button, rows 84..103). Pressed, the lit and shaded sides change places. */
static void mac_button(struct pic p, int x0, int y0, int w, int h, int pressed) {
    if (w < 6 || h < 6) return;
    uint8_t lit1 = pressed ? C_DARK : C_FACE, lit2 = pressed ? C_MID : C_WHITE;
    uint8_t dark1 = pressed ? C_FACE : C_DARK, dark2 = pressed ? C_WHITE : C_MID;
    /* the shape: a pixel is inside unless its two distances to the nearer
     * vertical and horizontal edges add up to less than two (the cut corner) */
    unsigned char *inside = (unsigned char *)calloc((size_t)w * h, 1);
    unsigned char *edge = (unsigned char *)calloc((size_t)w * h, 1);
    if (!inside || !edge) { free(inside); free(edge); return; }
    for (int r = 0; r < h; r++) for (int c = 0; c < w; c++) {
        int dc = c < w / 2 ? c : w - 1 - c, dr = r < h / 2 ? r : h - 1 - r;
        inside[r * w + c] = (unsigned char)(dc + dr >= 2);
    }
    for (int r = 0; r < h; r++) for (int c = 0; c < w; c++) {
        if (!inside[r * w + c]) continue;
        int out = c == 0 || r == 0 || c == w - 1 || r == h - 1 ||
                  !inside[r * w + c - 1] || !inside[r * w + c + 1] || !inside[(r - 1) * w + c] || !inside[(r + 1) * w + c];
        edge[r * w + c] = (unsigned char)out;
    }
    for (int r = 0; r < h; r++) for (int c = 0; c < w; c++) {
        int i = r * w + c;
        if (!inside[i]) continue;
        uint8_t col = C_FACE;
        if (edge[i]) col = C_BLACK;
        else {
            int near = 0;                                       /* outline pixels among the eight neighbours */
            for (int dr = -1; dr <= 1; dr++) for (int dc = -1; dc <= 1; dc++) {
                int rr = r + dr, cc = c + dc;
                if ((dr || dc) && rr >= 0 && rr < h && cc >= 0 && cc < w && edge[rr * w + cc]) near++;
            }
            if (near >= 2) col = (r < h / 2 || c < w / 2) ? C_EDGE3 : C_DARK;
            else if (c == w - 3 && r == h - 3) col = C_DARK;
            else {
                int best = 99, lit = 0, dark = 0;
                for (int dr = -2; dr <= 2; dr++) for (int dc = -2; dc <= 2; dc++) {
                    int rr = r + dr, cc = c + dc, d = (dr < 0 ? -dr : dr) + (dc < 0 ? -dc : dc);
                    if ((dr || dc) && d <= 2 && rr >= 0 && rr < h && cc >= 0 && cc < w && edge[rr * w + cc]) {
                        if (d < best) { best = d; lit = dark = 0; }
                        if (dr < 0 || dc < 0) lit = 1;
                        if (dr > 0 || dc > 0) dark = 1;
                    }
                }
                if (best <= 2) {
                    if (lit && dark) col = C_FACE;
                    else if (lit) col = best == 1 ? lit1 : lit2;
                    else col = best == 1 ? dark1 : dark2;
                }
            }
        }
        pic_fill(p, x0 + c, y0 + r, 1, 1, col);
    }
    free(inside); free(edge);
}

/* The default push button's ring: three pixels out around the button, a
 * black outline with three-pixel cut corners, lit (the face) along its top
 * and left next to the outline and shaded (the dark bevel) along its bottom
 * and right, the mid bevel next to the button (golden 04, the OK button:
 * the outline at 382..449 by 174..199 around the button at 385..446 by
 * 177..196). */
static void mac_default_ring(struct pic p, int x0, int y0, int w, int h, int rx, int ry) {
    int X0 = x0 - rx, Y0 = y0 - ry, W = w + 2 * rx, H = h + 2 * ry;
    for (int r = 0; r < H; r++) for (int c = 0; c < W; c++) {
        int dc = c < W / 2 ? c : W - 1 - c, dr = r < H / 2 ? r : H - 1 - r;
        int sum = dc + dr;
        if (sum < 3 && !(dc == 1 && dr == 1)) continue;      /* outside the cut corner */
        int dout = dc < dr ? dc : dr;
        uint8_t col;
        int stair = rx >= 3 && ((dc == 1 && (dr == 1 || dr == 2)) || (dc == 3 && dr == 0));   /* the outline's corner steps */
        if (dout == 0 || stair) col = C_BLACK;
        else {
            /* the distance to the button's rectangle */
            int din = 0, t;
            if ((t = x0 - (X0 + c)) > din) din = t;
            if ((t = (X0 + c) - (x0 + w - 1)) > din) din = t;
            if ((t = y0 - (Y0 + r)) > din) din = t;
            if ((t = (Y0 + r) - (y0 + h - 1)) > din) din = t;
            if (din == 1) col = C_MID;
            else if (dout == 1) col = (dr == dout && (r < H / 2)) || (dc == dout && (c < W / 2)) ? C_FACE : C_DARK;
            else col = C_FACE;
        }
        pic_fill(p, X0 + c, Y0 + r, 1, 1, col);
    }
}

/* A Mac field — a popup's closed field, an edit, a list: white inside a
 * one-pixel black outline, and (shadow) a one-pixel black drop shadow at
 * its right and below, two pixels in from the top right corner and three
 * from the bottom left (golden 04, the Category field at 130..329 by
 * 75..93). */
static void mac_field(struct pic p, int x0, int y0, int w, int h, int shadow) {
    if (w < 2 || h < 2) return;
    pic_fill(p, x0, y0, w, h, C_WHITE);
    pic_frame(p, x0, y0, w, h, C_BLACK);
    if (shadow) {
        pic_fill(p, x0 + w, y0 + 2, 1, h - 1, C_BLACK);
        pic_fill(p, x0 + 3, y0 + h, w - 2, 1, C_BLACK);
    }
}

/* The popup field's disclosure: a solid triangle ten pixels across at its
 * top, six rows tall, its right end seven pixels in from the field's right
 * outline (golden 04 rows 81..86, golden 07 rows 295..300). */
static void mac_triangle_down(struct pic p, int right, int y) {
    for (int r = 0; r < 6; r++) pic_fill(p, right - 9 + r, y + r, 10 - 2 * r, 1, C_BLACK);
}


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

/* The Mac popup field is 18 rows tall whatever height the engine asked for
 * (20 in the editor's bar and its dialogs), and a dropped list's and a list
 * box's rows are 16 (golden 04: the Category field at 75..92, the list's
 * rows from 103 by 16; golden 07: the bar's fields at 289..306). */
static int item_h(const struct ctl *c) { (void)c; return 16; }
static int closed_h(const struct ctl *c) { (void)c; return 18; }
#define COMBO_PAD 5                           /* the dropped panel's top below the field's shadow (golden 09: the field ends at 307, the panel at 312) */
#define COMBO_TEXT 14                         /* the field's text from the field's left outline (golden 04: Animals at 144 in the field from 130) */
#define LB_BAR 16                             /* a list box's scroll bar, at its right edge (golden 04: columns 314..329) */

/* The dropped list: under the field in the window's own rectangle, or over
 * it in a window combo_place_list raised. Rows past its height are reached
 * by the bar at its right edge, by the wheel, or by the keys, as a list
 * box's are. */
static int combo_list_y(const struct ctl *c) { return c->list_up ? 0 : closed_h(c) + COMBO_PAD; }
/* A Mac menu shows every item: the rows sixteen tall from the outline's
 * own row, the outline again on the row after the last (golden 09: the
 * moods, 321 tall). The cast popup opens with a divider first — seven blank
 * rows, then a line on its first row's own top — and a blank row before
 * its outline (golden 08: the outline at 18, the line at 26, Narrator's
 * cell there, Ed's ending at 233, the outline at 235: 218 tall). */
static int combo_band(const struct ctl *c) { return c->nitems > 0 && c->items[0] && !strcmp(c->items[0], "Narrator") ? 8 : 0; }
static int combo_list_h(const struct ctl *c, const struct hal_win *w) {
    int band = combo_band(c);
    return band + c->nitems * item_h(c) + 1 + (band ? 1 : 0);
}
/* rows that stand whole in the panel: every item, a row cut at the panel's end left out */
static int combo_rows(const struct ctl *c, const struct hal_win *w) { (void)w; return c->nitems; }
static int combo_scrolls(const struct ctl *c, const struct hal_win *w) { return c->nitems > combo_rows(c, w); }
/* the width of the rows' field: the panel less its outline, its white line and the shadow */
static int combo_text_w(const struct ctl *c, const struct hal_win *w) { (void)c; return w->w - 3; }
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
    int track = combo_list_h(c, w) - 4, rows = combo_rows(c, w), max = combo_max_top(c, w);
    *len = c->nitems > 0 && rows > 0 ? track * rows / c->nitems : track;
    if (*len < 12) *len = 12;
    if (*len > track) *len = track;
    *at = combo_list_y(c) + 2 + (max > 0 ? (track - *len) * c->top / max : 0);
    (void)w;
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

/* The popup: its closed field is a Mac field with the disclosure triangle at
 * its right and the chosen row's text in the bold face; the dropped panel
 * is a Mac menu — the platinum face in a black outline with a white line
 * inside its top and left and a one-pixel shadow at its right and below,
 * its rows 16 tall from three below its top, the text 22 in from its left
 * outline, a check mark before the chosen row and the purple highlight, its
 * text white, over the lit row (golden 08: the cast popup, golden 09: the
 * moods). The editor's bar draws its own fields' text, so a popup of the
 * main window draws none. The field is the control's own rectangle (golden
 * 04: the field at 130..329 for the control the engine lays out from the
 * bold face's metrics; golden 07: the bar's field at 7..161 for its control
 * 156 wide). */
extern uint16_t g_main_hwnd;                             /* the frame window (user16_mac.c) */
int hal_win_y(uint16_t hwnd);
int hwh_dialog_at_top(uint16_t dlg) { return hal_win_y(dlg) < 100; }
int hal_win_y(uint16_t hwnd) { struct hal_win w; return hal_win_get(hwnd, &w) ? w.y : 0; }
static int combo_in_dialog(const struct hal_win *w) { return w->parent && w->parent != g_main_hwnd; }
static void combo_field_rect(const struct ctl *c, const struct hal_win *w, int *fx, int *fw) {
    (void)c;
    int bottom = w->parent && w->parent != g_main_hwnd && !hwh_dialog_at_top(w->parent);
    if (bottom) { *fx = 0; *fw = w->w - 1; }               /* the Character Profile's popups (golden 10: the field 269..446 for the control at 269, 179 wide) */
    else { *fx = 0; *fw = w->w; }
}
/* is the dialog window one the engine opens at the top of the window? (the Character Profile opens at the bottom) */
int hwh_dialog_at_top(uint16_t dlg);
/* the check mark before the chosen row: eight rows, nine columns (golden 08, rows 47..54) */
static const int8_t check_rows[8][4] = {
    {7, 1, -1, 0}, {7, 2, -1, 0}, {6, 2, -1, 0}, {5, 2, -1, 0}, {0, 2, 4, 2}, {0, 5, -1, 0}, {1, 3, -1, 0}, {2, 1, -1, 0},
};
static void mac_check_mark(struct pic p, int x, int y) {
    for (int r = 0; r < 8; r++)
        for (int k = 0; k < 4 && check_rows[r][k] >= 0; k += 2)
            pic_fill(p, x + check_rows[r][k], y + r, check_rows[r][k + 1], 1, C_BLACK);
}
static void combo_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    hwh_font_t *f = label_font(c, w);
    int ih = item_h(c), ch = closed_h(c), lh = combo_list_h(c, w);
    int fy = c->list_up ? lh + COMBO_PAD : 0;                /* the selection field's top: under a list that opened upward */
    int fx, fw;
    combo_field_rect(c, w, &fx, &fw);
    mac_field(p, fx, fy, fw, ch, 1);
    mac_triangle_down(p, fx + fw - 1, fy + 6);
    if (c->sel >= 0 && c->sel < c->nitems && f)
        pic_text(p, fx + COMBO_TEXT, fy, c->items[c->sel], f, C_BLACK, fx + fw - 18);
    c->shown_h = c->list_up ? p.h : ch + 1;
    if (!c->dropped) return;
    int ly = combo_list_y(c);                               /* the panel, while it is down */
    if (lh <= 0) return;
    combo_clamp(c, w);
    int rows = combo_rows(c, w), tw = combo_text_w(c, w), lit = combo_lit(c), band = combo_band(c);
    pic_fill(p, 0, ly, p.w, lh, C_FACE);
    pic_fill(p, 1, ly + 1, p.w - 2, 1, C_WHITE);            /* the white line inside the top and the left */
    pic_fill(p, 1, ly + 1, 1, lh - 2, C_WHITE);
    pic_frame(p, 0, ly, p.w - 1, lh - 1, C_BLACK);         /* the outline, a column and a row in: the shadow's room */
    pic_fill(p, p.w - 1, ly + 2, 1, lh - 3, C_BLACK);      /* the shadow at the right and below */
    pic_fill(p, 3, ly + lh - 1, p.w - 3, 1, C_BLACK);
    if (band) pic_fill(p, 1, ly + band, p.w - 2, 1, C_BLACK);   /* the divider, on the first row's own top */
    for (int i = c->top; i < c->nitems && i < c->top + rows; i++) {
        int iy = ly + band + (i - c->top) * ih;              /* the row's cell: its top is the text's */
        if (i == lit) {
            pic_fill(p, 1, iy, tw, ih, C_MENU_HILITE);
            pic_text(p, 22, iy, c->items[i], f, C_WHITE, 1 + tw);
        } else {
            pic_text(p, 22, iy, c->items[i], f, C_BLACK, 1 + tw);
        }
        if (i == c->sel) mac_check_mark(p, 4, iy + 5);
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
 * field stays where the engine put it and the list has the room above (a
 * list with no room above the field pushes the field down, as a menu that
 * outgrows the screen does). The control grows to hold the panel. Where
 * neither side takes it, the roomier one does. */
static void combo_place_list(struct ctl *c, const struct hal_win *w) {
    int x, y;
    c->list_up = 0;
    c->dy = 0;
    if (!corner(c->hwnd, &x, &y)) return;
    int cx = 0, cy = 0, cw = 640, ch = 460;                  /* the frame's client area */
    if (w->parent) clip_parents(w->parent, &cx, &cy, &cw, &ch);
    int lh = combo_list_h(c, w);
    c->dh = closed_h(c) + COMBO_PAD + lh - w->h;           /* the panel's room: the control grows to the panel's height and the field's */
    if (c->dh > 0) hal_win_resize(c->hwnd, 0, c->dh);
    int below = cy + ch - (y + closed_h(c)), above = y - cy;
    if (lh <= below || (lh > above && below >= above)) return;
    c->list_up = 1;
    c->dy = -lh - COMBO_PAD;                  /* the field comes to stand under the panel */
    if (y + c->dy < cy) c->dy = cy - y;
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
    if (c->dh) { hal_win_resize(c->hwnd, 0, -c->dh); c->dh = 0; }   /* and to its size */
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
    int inner = ly - combo_list_y(c) - combo_band(c), row = inner >= 0 ? inner / item_h(c) : -1;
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
    int h = w->h - 2;                                  /* the rows stand between the outline rows */
    (void)c;
    return h > 0 ? h / item_h(c) : 0;
}
static int list_rows_unused(const struct ctl *c, const struct hal_win *w) {
    int h = w->h - 2;
    return h > 0 ? h / item_h(c) : 0;
}
static int list_scrolls(const struct ctl *c, const struct hal_win *w) { return c->nitems > list_rows(c, w); }
/* the width of the rows' field: the window less its frame, less its bar */
/* the width of the rows' field: the window less its outline and the bar, which a Mac list always has */
static int list_text_w(const struct ctl *c, const struct hal_win *w) { (void)c; return w->w - 1 - LB_BAR; }
/* the scroll bar's track: between the line under the end cap and the line over
 * the arrow boxes — the list's height less the cap's 15, the three lines, the
 * two boxes' 14 and the two outline rows (golden 04: 50 rows in a 98-row list) */
static int list_track(const struct hal_win *w) { int t = w->h - 48; return t > 0 ? t : 0; }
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
    if (x < 1 || x >= list_text_w(c, w) || y < 0) return LB_ERR;
    int i = c->top + y / item_h(c);                    /* the first row's cell is the outline's own row */
    return i < c->nitems ? i : LB_ERR;
}
/* its bar's thumb: where it starts and how long, in the track under the end cap */
/* where a sorted list keeps s; an unsorted one takes it at its end */
static int list_slot(const struct ctl *c, const struct hal_win *w, const char *s) {
    if (!(w->style & LBS_SORT)) return c->nitems;
    int i = 0;
    while (i < c->nitems && strcasecmp(c->items[i], s) <= 0) i++;
    return i;
}

/* A Mac list box: a white field in a black outline, its rows 16 tall from the
 * top outline's own row (the glyphs' ink starts four down), the text five in
 * from the outline, the chosen row a yellow bar from the second column to
 * the bar and a row below the cell, its text black; the scroll bar at its
 * right is sixteen columns wide — a striped lavender end cap with its pip at
 * the top, the scroll box (172, a dark edge 115 and 139 at its left and a
 * light one 189 and 205 at its right) in a track between black lines, and
 * two arrow boxes with white top and left edges, 189 bottom and right ones
 * and black arrows (golden 04: the Sound Effects list at 61..329 by
 * 103..200). */
static void mac_list_bar(struct pic p, int bx, int iw, int T) {
    pic_fill(p, bx, 1, 1, 17 + T + 30 + 1, C_BLACK);        /* the bar's outline at the list's side, to the bottom one */
    /* the end cap, fifteen rows: dark lavender with a light first column, its
     * first row light, its last dark; a dark column at its right; the pip — four
     * light and four purple lines (golden 04, rows 104..118) */
    pic_fill(p, bx + 1, 1, iw, 15, C_CAP_D);
    pic_fill(p, bx + 1, 1, 1, 14, C_CAP_L);
    pic_fill(p, bx + 1, 1, 1, 1, C_CAP_LL);
    pic_fill(p, bx + 2, 1, iw - 2, 1, C_CAP_L);
    pic_fill(p, bx + iw, 2, 1, 13, C_CAP_DD);
    for (int k = 0; k < 4; k++) {
        pic_fill(p, bx + 4, 4 + 2 * k, 7, 1, C_CAP_L);
        pic_fill(p, bx + 5, 5 + 2 * k, 7, 1, C_MENU_HILITE);
    }
    pic_fill(p, bx + 2, 15, iw - 1, 1, C_CAP_DD);
    pic_fill(p, bx + 1, 16, iw, 1, C_BLACK);                 /* the line under the cap */
    /* the scroll box fills the track — a dark top row, a darker edge (115,
     * 139) at its left, a light one (189) at its right and the lightest (205)
     * over the outline column beside it (golden 04, rows 120..169; golden 03,
     * the Script page's bar, rows 335..424: the page fits, the list does not,
     * and both show the box the track long) */
    pic_fill(p, bx + 1, 17, iw, T, C_FACE);
    pic_fill(p, bx + 1, 17, iw - 1, 1, C_EDGE1);
    pic_fill(p, bx + iw, 17, 1, 1, C_EDGE4);
    if (T >= 2) {
        pic_fill(p, bx + 1, 18, 1, T - 1, C_EDGE1);
        pic_fill(p, bx + 2, 18, iw - 2, 1, C_EDGE2);         /* the second row: the darker edge across */
        pic_fill(p, bx + 2, 19, 1, T - 2, C_EDGE2);
        pic_fill(p, bx + 3, 19, iw - 4, T - 2, C_THUMB);
        pic_fill(p, bx + iw, 18, 1, T - 1, C_EDGE3);
        if (bx + iw + 1 < p.w) pic_fill(p, bx + iw + 1, 18, 1, T - 1, C_EDGE4);   /* the box's light edge over the outline column */
        if (bx + iw + 2 < p.w) pic_fill(p, bx + iw + 2, 18, 1, T - 1, C_BLACK);   /* which moves out by the box */
    }
    pic_fill(p, bx + 1, 17 + T, iw, 1, C_BLACK);             /* the line over the arrow boxes */
    for (int k = 0; k < 2; k++) {                            /* the arrow boxes, fourteen rows each */
        int ay = 18 + T + k * 15;
        pic_fill(p, bx + 1, ay, iw, 14, C_FACE);
        pic_fill(p, bx + 1, ay, iw - 1, 1, C_WHITE);
        pic_fill(p, bx + 1, ay + 1, 1, 12, C_WHITE);
        pic_fill(p, bx + iw, ay, 1, 1, C_FACE);
        pic_fill(p, bx + iw, ay + 1, 1, 12, C_EDGE3);
        pic_fill(p, bx + 1, ay + 13, 1, 1, C_FACE);
        pic_fill(p, bx + 2, ay + 13, iw - 1, 1, C_EDGE3);
        for (int r = 0; r < 4; r++) {
            if (k == 0) pic_fill(p, bx + 7 - r, ay + 5 + r, 2 + 2 * r, 1, C_BLACK);
            else pic_fill(p, bx + 4 + r, ay + 5 + r, 8 - 2 * r, 1, C_BLACK);
        }
        if (k == 0) pic_fill(p, bx + 1, ay + 14, iw, 1, C_BLACK);
    }
}
static void list_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    hwh_font_t *f = label_font(c, w);
    int ih = item_h(c), tw = list_text_w(c, w);
    list_clamp(c, w);
    mac_field(p, 0, 0, p.w - 1, p.h, 0);                     /* the window is two columns wider than the engine's list: the outline lands one past it, and the scroll box's edge pushes it out one more beside the box (golden 04: 61..329 for 268, 330 beside the box) */
    for (int i = c->top; i < c->nitems; i++) {
        int iy = (i - c->top) * ih;
        if (iy + ih > p.h - 1) break;
        if (i == c->sel) pic_fill(p, 2, iy + 1, tw - 1, ih, C_SELECT);
        pic_text(p, 5, iy, c->items[i], f, C_BLACK, 1 + tw);
    }
    mac_list_bar(p, p.w - LB_BAR - 1, LB_BAR - 2, list_track(w));   /* the bar at the list engine-wide; the extra column is the box's edge and its outline */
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
            if (list_scrolls(c, w) && x >= list_text_w(c, w)) {   /* its bar, as the Mac's: the cap takes nothing, the track pages, the arrows step */
                int track = list_track(w), arrows = 18 + track;
                if (y >= 17 && y < 17 + track) list_set_top(c, w, c->top + (y - 17 < track / 2 ? -rows : rows));
                else if (y >= arrows && y < arrows + 14) list_set_top(c, w, c->top - 1);
                else if (y >= arrows + 15) list_set_top(c, w, c->top + 1);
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
            if (c->tracking) {                               /* the press that chose a row follows the pointer */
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
/* The window's own bar is a Mac's, as a list box's is (mac_list_bar): the
 * striped end cap at the top, the scroll box the track long, the two arrow
 * boxes together at the bottom (golden 03: the Script page's bar, seventeen
 * columns from 618 — one wider than the Win16 control, which the layout
 * gives it — by 138 rows from 318: the cap 319..333, the track 335..424, the
 * arrows 426..439 and 441..454). A bar of another shape — one laid out
 * horizontally — keeps the plain frame it had. */
static int sb_vertical(const struct hal_win *w) { return (w->style & SBS_VERT) != 0; }
static int sb_across(const struct hal_win *w) { return sb_vertical(w) ? w->w : w->h; }
static int sb_span(const struct hal_win *w) { return sb_vertical(w) ? w->h : w->w; }
static int sb_len(const struct hal_win *w) { return sb_span(w) - 48; }   /* the track, between the cap's line and the arrows' */
static int sb_mac(const struct hal_win *w) { return sb_vertical(w) && sb_across(w) >= 16 && sb_len(w) > 0; }
static int sb_page(const struct ctl *c, int len) { (void)len; return (c->max - c->min) / 2 + 1; }

static void sb_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    int across = sb_across(w), span = sb_span(w);
    if (sb_mac(w)) {
        pic_fill(p, 0, 0, p.w, p.h, C_FACE);
        pic_fill(p, 0, 0, p.w, 1, C_BLACK);                 /* the outline's top */
        pic_fill(p, 0, span - 1, p.w, 1, C_BLACK);          /* and bottom */
        pic_fill(p, p.w - 1, 0, 1, p.h, C_BLACK);           /* and the side away from the page */
        mac_list_bar(p, 0, across - 2, sb_len(w));
        c->shown_h = p.h;
        return;
    }
    uint8_t white = ctl_nearest(255, 255, 255), black = ctl_nearest(0, 0, 0);
    pic_fill(p, 0, 0, p.w, p.h, white);
    pic_frame(p, 0, 0, p.w, p.h, black);
    int a = sb_across(w), len = sb_len(w);
    if (len > 0) pic_fill(p, 3, a, across - 6, len, black);
    pic_fill(p, 1, a, across - 2, 1, black);
    pic_fill(p, 1, span - a, across - 2, 1, black);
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
    int vertical = sb_vertical(w), a = sb_across(w), span = sb_span(w);
    int len = sb_len(w);
    int along = vertical ? (int16_t)(lp >> 16) : (int16_t)lp;
    if (sb_mac(w)) {                                       /* the Mac bar: the cap takes nothing, the track pages, the arrows step */
        int track = 17, arrows = span - 30;
        switch (msg) {
            case WM_LBUTTONDOWN:
                if (along >= track && along < track + len) sb_set(c, w, c->pos + (along - track < len / 2 ? -sb_page(c, len) : sb_page(c, len)),
                                                                  along - track < len / 2 ? SB_PAGEUP : SB_PAGEDOWN);
                else if (along >= arrows && along < arrows + 14) sb_set(c, w, c->pos - 1, SB_LINEUP);
                else if (along >= arrows + 15) sb_set(c, w, c->pos + 1, SB_LINEDOWN);
                *result = 0;
                return 1;
            case WM_MOUSEMOVE:
            case WM_LBUTTONUP:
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
    a = a < 16 ? (a > 0 ? a : 0) : 16;                     /* the plain bar's arrow boxes are squares */
    switch (msg) {
        case WM_LBUTTONDOWN:
            if (along < a) {
                sb_set(c, w, c->pos - 1, SB_LINEUP);
            } else if (along >= span - a) {
                sb_set(c, w, c->pos + 1, SB_LINEDOWN);
            } else if (along - a < len / 2) {
                sb_set(c, w, c->pos - sb_page(c, len), SB_PAGEUP);
            } else {
                sb_set(c, w, c->pos + sb_page(c, len), SB_PAGEDOWN);
            }
            *result = 0;
            return 1;
        case WM_MOUSEMOVE:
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
/* a check mark, 7 by 6 */
static const uint8_t check_bits[6][7] = {
    {0, 0, 0, 0, 0, 0, 1}, {0, 0, 0, 0, 0, 1, 1}, {1, 0, 0, 0, 1, 1, 0},
    {1, 1, 0, 1, 1, 0, 0}, {0, 1, 1, 1, 0, 0, 0}, {0, 1, 1, 0, 0, 0, 0},
};
#define MARK_BOX 12
#define MARK_DX 1                             /* the box from the control's left, and below its top */
#define MARK_DY 2
#define MARK_TEXT 17                          /* the caption from the control's left, a row above its top (golden 06: Change All) */

/* a check box: a white square in a black outline, twelve by twelve, two
 * below the control's top and one in from its left; checked, a black check
 * mark within; the caption in the bold face after it (golden 06). A radio
 * button is the same box with a filled dot. */
static void mark_render(struct ctl *c, const struct hal_win *w, struct pic p, int radio) {
    int bx = MARK_DX, by = MARK_DY, on = c->check != 0;
    pic_fill(p, bx, by, MARK_BOX, MARK_BOX, C_WHITE);
    pic_frame(p, bx, by, MARK_BOX, MARK_BOX, C_BLACK);
    if (on && radio) {
        for (int j = 3; j < 9; j++) for (int i = 3; i < 9; i++)
            if ((i - 6) * (i - 6) + (j - 6) * (j - 6) <= 6) pic_fill(p, bx + i, by + j, 1, 1, C_BLACK);
    } else if (on) {
        for (int j = 0; j < 6; j++) for (int i = 0; i < 7; i++)
            if (check_bits[j][i]) pic_fill(p, bx + 2 + i, by + 3 + j, 1, 1, C_BLACK);
        if (c->check == 2) pic_fill(p, bx + 3, by + 5, MARK_BOX - 6, 2, C_BLACK);
    }
    hwh_font_t *f = label_font(c, w);
    if (w->title[0] && f) pic_text(p, MARK_TEXT, -1, w->title, f, C_BLACK, p.w - 2);
    c->shown_h = p.h;
}

/* a group box: the engine's bitmaps draw the platinum groups of the dialogs
 * themselves; a Win16 group box of the engine's own (if one is ever made)
 * is a black outline with a cut corner */
static void group_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    (void)c; (void)w;
    pic_frame(p, 0, 0, p.w, p.h, C_BLACK);
    c->shown_h = p.h;
}

/* A push button is the Mac button two rows shorter than the engine's control
 * from its top (golden 04: 20 rows for 22; golden 06: 18 for 20; golden 10),
 * its caption in the bold face centred and one row down; the default one has
 * the ring three pixels out around it. */
static void button_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    int type = w->style & BS_TYPE;
    if (type == BS_CHECKBOX || type == BS_AUTOCHECKBOX || type == BS_3STATE || type == BS_AUTO3STATE) { mark_render(c, w, p, 0); return; }
    if (type == BS_RADIOBUTTON || type == BS_AUTORADIOBUTTON) { mark_render(c, w, p, 1); return; }
    if (type == BS_GROUPBOX) { group_render(c, w, p); return; }
    int def = type == BS_DEFPUSHBUTTON;
    int tall = p.h - 6 >= 22;                              /* the engine's button 22 rows tall: its ring three out every way */
    int ox = def ? (tall ? 3 : 2) : 0, oy = def ? 3 : 0, bw = p.w - 2 * ox, bh = p.h - 2 * oy;
    int h = bh - 2 > 5 ? bh - 2 : bh;
    pic_fill(p, 0, 0, p.w, p.h, C_WHITE);
    if (def) mac_default_ring(p, ox, oy, bw, h, tall ? 3 : 2, 3);
    mac_button(p, ox, oy, bw, h, c->pressed);
    hwh_font_t *f = label_font(c, w);
    int adv = w->title[0] && f ? hwh_font_extent(f, (const uint8_t *)w->title, (int)strlen(w->title)) : 0;
    if (adv > 0)
        pic_text(p, ox + (bw - adv) / 2, oy + 1, w->title, f, C_BLACK, p.w - 4);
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
/* A label's text stands three columns left of and one row above its control's
 * corner (golden 05: Create a title:; golden 06: Looks like:; golden 10:
 * Name:), in the bold face; a wrapped one starts there and wraps a column
 * before the control's right edge. The engine's dialogs draw their groups
 * themselves; a blank static stays the white panel it is. */
#define STATIC_DX (-3)
#define STATIC_DY (-1)
/* A static is laid into the frame itself, under the controls, in the frame's
 * own palette (nearest), not in the bank's. */
static void static_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    pic_fill(p, 0, 0, p.w, p.h, nearest(255, 255, 255));
    if (w->title[0]) {
        hwh_font_t *f = label_font(c, w);
        uint8_t ink = nearest(0, 0, 0);
        if ((w->style & 0xF) == 0 /* SS_LEFT */ && f) wrapped_text(p, 1 + STATIC_DX, 1 + STATIC_DY, w->title, f, ink, p.w - 1, p.h, font_h(c));
        else pic_text(p, 1 + STATIC_DX, 1 + STATIC_DY, w->title, f, ink, p.w - 1);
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
    { static int log = -1;                   /* RECOMP_LOG_MSG: the text after each change, and the caret */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[edit] hwnd=%u caret=%d text=\"%s\"\n", w->hwnd, c->caret, c->etext); }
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

/* the text from a to b at x on y, the selected part of it on blue. A
 * single-line field's selection that reaches the text's end runs on to the
 * field's last column but three (golden 10: Gus chosen, the bar from 273 to
 * 443 in the field 270..446). */
static void edit_draw(struct ctl *c, hwh_font_t *f, struct pic p, int a, int b, int x, int y, int fh,
                      int s0, int s1, uint8_t ink, int one_line) {
    if (s0 < a) s0 = a;                                     /* the selection, cut to what is drawn */
    if (s0 > b) s0 = b;
    if (s1 < a) s1 = a;
    if (s1 > b) s1 = b;
    int from[3] = { a, s0, s1 }, to[3] = { s0, s1, b };               /* plain, selected, plain */
    for (int k = 0; k < 3; k++) {
        int len = to[k] - from[k];
        if (len <= 0) continue;
        int rx = x + edit_width(f, c->etext + a, from[k] - a);
        if (k == 1) {
            int sw = edit_width(f, c->etext + from[k], len);
            if (one_line && s1 == b && rx + sw < p.w - 4) sw = p.w - 4 - rx;
            pic_fill(p, rx, y, sw, fh + 2, C_SELECT);          /* the selection: yellow, two rows past the cell */
        }
        char run[EDIT_MAX];
        if (len >= (int)sizeof run) len = (int)sizeof run - 1;
        memcpy(run, c->etext + from[k], (size_t)len);
        run[len] = 0;
        pic_text(p, rx, y, run, f, C_BLACK, p.w - EDIT_PAD);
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

/* A Mac edit field: a white field in a black outline, its text in the bold
 * face three columns in and two rows down, the selection a yellow bar two
 * rows past the text's cell with the text black over it, the caret a black
 * line seventeen rows tall from a row below the cell's top (golden 05: the
 * caret at 70, rows 103..119; golden 06: Hollywood at 61,134 in the field
 * from 57,132; golden 10: Gus selected). A multi-line edit wraps its words
 * and scrolls by lines to keep the caret's in view. */
#define EDIT_TEXT_X 3
#define EDIT_TEXT_Y 2
#define EDIT_LINE 16
#define CARET_H 17
static void edit_render(struct ctl *c, const struct hal_win *w, struct pic p) {
    edit_text(c, w);
    hwh_font_t *f = label_font(c, w);
    int n = (int)strlen(c->etext);
    int focused = hal_focus_get() == w->hwnd;
    int s0, s1;
    edit_sel(c, &s0, &s1);
    mac_field(p, 0, 0, p.w, p.h, 0);
    if (!(w->style & 0x0004)) {
        int cx = EDIT_TEXT_X + edit_width(f, c->etext, c->caret) - c->top;   /* the caret stays in view */
        if (cx > p.w - EDIT_PAD) c->top += cx - (p.w - EDIT_PAD);
        if (cx < EDIT_TEXT_X) c->top -= EDIT_TEXT_X - cx;
        if (c->top < 0) c->top = 0;
        edit_draw(c, f, p, 0, n, EDIT_TEXT_X - c->top, EDIT_TEXT_Y, font_h(c), s0, s1, C_BLACK, 1);
        if (focused) pic_fill(p, EDIT_TEXT_X + edit_width(f, c->etext, c->caret) - c->top, EDIT_TEXT_Y + 1, 1, CARET_H, C_BLACK);
        c->shown_h = p.h;
        return;
    }
    int starts[EDIT_LINES_MAX];
    int nl = edit_layout(c, w, starts);
    int visible = (p.h - 2 * EDIT_TEXT_Y) / EDIT_LINE, cl = edit_line_of(starts, nl, c->caret);
    if (visible < 1) visible = 1;
    if (cl < c->top) c->top = cl;                           /* the caret's line stays in view */
    if (cl >= c->top + visible) c->top = cl - visible + 1;
    for (int k = c->top; k < nl && k < c->top + visible; k++) {
        int len = edit_line_len(c->etext, starts[k], starts[k + 1]);
        edit_draw(c, f, p, starts[k], starts[k] + len, EDIT_TEXT_X, EDIT_TEXT_Y + (k - c->top) * EDIT_LINE, font_h(c), s0, s1, C_BLACK, 0);
    }
    if (focused)
        pic_fill(p, EDIT_TEXT_X + edit_width(f, c->etext + starts[cl], c->caret - starts[cl]),
                 EDIT_TEXT_Y + 1 + (cl - c->top) * EDIT_LINE, 1, CARET_H, C_BLACK);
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
        case WM_SETFOCUS:
            /* a Mac edit field takes its whole text as the selection when it
             * gets the focus by the dialog (golden 10: Gus selected in the
             * Character Profile's Name field) */
            if (in_dialog(w) && n) { c->anchor = 0; c->caret = n; }
            notify(w, EN_SETFOCUS); c->dirty = 1; return 1;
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

/* Where the Mac build drew a label the engine draws with TextOut: in one of
 * its dialogs, two pixels up and left of where the engine puts it (golden
 * 04: Category:'s cell at 62,75 for the engine's 64,77; golden 05: Title
 * on screen:'s at 69,189 for 73,191); in the editor's bar, a popup field's text
 * five columns further right (golden 07: Gus at 22 for the engine's 17).
 * The DC's owner window tells which; a DC without an owner is the main
 * window's, and the bar's fields are its popups. */
void hwh_control_text_adjust(uint16_t owner, int *x, int *y) {
    struct hal_win w;
    if (owner && hal_win_get(owner, &w) && w.parent && class_is(&w, "blt db window class")) { *x -= 2; *y -= 2; return; }   /* the Mac dialog's labels sit two columns left and two rows up ("Category:"'s ink at 79..89 for the engine's 81..91, golden 04) */
    if (owner && owner != g_main_hwnd) return;
    int n = hal_win_count();
    for (int k = 0; k < n; k++) {
        struct hal_win f;
        uint16_t h = hal_win_hwnd((uint16_t)k);
        if (h == owner || !hal_win_get(h, &f) || !f.visible || f.parent != owner || !class_is(&f, "combobox")) continue;
        int fx, fw, cx, cy;
        if (!corner(h, &cx, &cy)) continue;
        combo_field_rect(NULL, &f, &fx, &fw);
        if (*x >= cx + fx && *x < cx + fx + fw && *y >= cy && *y < cy + closed_h(NULL)) { *x += 5; return; }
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
    struct pic p = { c->pix, c->pw, c->ph, c->pown };
    c->shown_h = 0;
    if (p.own) memset(p.own, 0, (size_t)p.w * (size_t)p.h);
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

/* put one control's picture over dst: the shown plane (banked: the picture's
 * own pixels go to the bank plane, its palette is the controls') or the
 * frame itself (the static panels the engine's own painting comes over:
 * the frame's palette, no bank) */
static int place(struct ctl *c, uint8_t *dst, int W, int H, int banked) {
    struct hal_win w;
    if (!hal_win_get(c->hwnd, &w) || w.w <= 0 || w.h <= 0 || !showing(c->hwnd)) return 0;
    if (!c->pix || c->pw != w.w || c->ph != w.h) {
        uint8_t *pix = realloc(c->pix, (size_t)w.w * (size_t)w.h);
        uint8_t *own = banked ? realloc(c->pown, (size_t)w.w * (size_t)w.h) : c->pown;
        if (!pix || (banked && !own)) { free(pix); return 0; }
        c->pix = pix; c->pown = own; c->pw = w.w; c->ph = w.h;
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
    for (int ry = y0; ry < y1; ry++) {
        size_t at = (size_t)(ry - y) * c->pw + (x0 - x);
        memcpy(dst + (size_t)ry * W + x0, c->pix + at, (size_t)(x1 - x0));
        if (banked) memcpy(g_bank + (size_t)ry * W + x0, c->pown + at, (size_t)(x1 - x0));
    }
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

/* ── R-03: One-Click "Auto-Fill & Unlock" button on the Unlock modal ──
 * Detects when UNMAIN16's "Your Secret Code / Your Key" challenge screen is
 * visible, renders a crisp native-styled Mac button beside the key field,
 * reads the displayed 4-char challenge (or theatrix.ini ID950), computes the
 * exact 3-char completion key via hwh_keygen_derive(), populates the edit box,
 * and presses OK so the lifted engine walks through verification & celebration. */
extern int hwh_keygen_derive(const char *challenge, char *out, size_t outsz);
extern int hwh_read_id950(char *out, size_t outsz);
static int dlg_press(uint16_t hdlg, uint16_t want_h, const char *caption, uint16_t id);

static struct {
    int active;
    int pressed;
    int rx, ry, rw, rh;         /* button rect in 640x460 client space */
    uint16_t dlg_hwnd;
    uint16_t edit_hwnd;
    uint16_t ok_hwnd;
    uint16_t chal_hwnd;
    char challenge[32];
} g_unlock_btn;

static int is_base26_challenge(const char *s) {
    if (!s || !*s) return 0;
    static const char *alpha = "2BCD3FGH4JKLMN5PQRST67W8YZ";
    int chars = 0;
    for (const char *p = s; *p; p++) {
        if (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') continue;
        if (!strchr(alpha, toupper((unsigned char)*p))) return 0;
        chars++;
    }
    return chars >= 3 && chars <= 5;
}

static void unlock_btn_probe(void) {
    g_unlock_btn.active = 0;
    int n = hal_win_count();
    for (int i = 0; i < n; i++) {
        struct hal_win d;
        uint16_t dh = hal_win_hwnd((uint16_t)i);
        if (!hal_win_get(dh, &d) || !d.visible) continue;
        uint16_t ok_h = 0, later_h = 0, edit_h = 0, chal_h = 0;
        struct hal_win edit_w;
        memset(&edit_w, 0, sizeof edit_w);
        char chal_txt[32] = "";
        for (int j = 0; j < n; j++) {
            struct hal_win c;
            uint16_t ch = hal_win_hwnd((uint16_t)j);
            if (!hal_win_get(ch, &c) || !c.visible || c.parent != dh) continue;
            if (class_is(&c, "button")) {
                if (!strcasecmp(c.title, "OK") || !strcasecmp(c.title, "&OK")) ok_h = ch;
                else if (strstr(c.title, "later") || strstr(c.title, "Later")) later_h = ch;
            } else if (class_is(&c, "edit")) {
                edit_h = ch;
                edit_w = c;
            } else if (class_is(&c, "static")) {
                if (is_base26_challenge(c.title)) {
                    chal_h = ch;
                    snprintf(chal_txt, sizeof chal_txt, "%s", c.title);
                }
            }
        }
        if (ok_h && later_h && edit_h) {
            int ax = d.x + edit_w.x, ay = d.y + edit_w.y;
            if (dh == g_main_hwnd) { ax = edit_w.x; ay = edit_w.y; }
            int bw = 132, bh = 22;
            int bx = ax + edit_w.w + 10;
            int by = ay + (edit_w.h - bh) / 2;
            if (bx + bw > 630) bx = 630 - bw;
            if (by < 10) by = 10;
            g_unlock_btn.active = 1;
            g_unlock_btn.rx = bx; g_unlock_btn.ry = by;
            g_unlock_btn.rw = bw; g_unlock_btn.rh = bh;
            g_unlock_btn.dlg_hwnd = dh;
            g_unlock_btn.edit_hwnd = edit_h;
            g_unlock_btn.ok_hwnd = ok_h;
            g_unlock_btn.chal_hwnd = chal_h;
            snprintf(g_unlock_btn.challenge, sizeof g_unlock_btn.challenge, "%s", chal_txt);
            return;
        }
    }
}

static void unlock_btn_draw(uint8_t *dst, int W, int H) {
    unlock_btn_probe();
    if (!g_unlock_btn.active) return;
    int bw = g_unlock_btn.rw, bh = g_unlock_btn.rh;
    uint8_t pix[160 * 32], own[160 * 32];
    memset(pix, C_WHITE, sizeof pix);
    memset(own, 0, sizeof own);
    struct pic p = { pix, bw, bh, own };
    mac_button(p, 0, 0, bw, bh, g_unlock_btn.pressed);
    hwh_font_t *f = hwh_font_open("Geneva", -12, 700, 0, 0);
    const char *label = "Auto-Fill & Unlock";
    if (f) {
        int adv = hwh_font_extent(f, (const uint8_t *)label, (int)strlen(label));
        pic_text(p, (bw - adv) / 2, 3, label, f, C_BLACK, bw - 4);
    }
    for (int r = 0; r < bh; r++) {
        int py = g_unlock_btn.ry + r;
        if (py < 0 || py >= H || py >= 460) continue;
        for (int c = 0; c < bw; c++) {
            int px = g_unlock_btn.rx + c;
            if (px < 0 || px >= W || px >= 640) continue;
            if (!own[r * bw + c]) continue;
            size_t di = (size_t)py * W + px;
            dst[di] = pix[r * bw + c];
            g_bank[di] = 1;
        }
    }
}

int hwh_unlock_button_mouse(int kind, int x, int y) {
    unlock_btn_probe();
    if (!g_unlock_btn.active) { g_unlock_btn.pressed = 0; return 0; }
    int in = x >= g_unlock_btn.rx && x < g_unlock_btn.rx + g_unlock_btn.rw &&
             y >= g_unlock_btn.ry && y < g_unlock_btn.ry + g_unlock_btn.rh;
    if (kind == 1 /* HWH_MOUSE_DOWN */ && in) {
        g_unlock_btn.pressed = 1;
        return 1;
    }
    if (kind == 0 /* HWH_MOUSE_MOVE */ && g_unlock_btn.pressed) {
        return 1;
    }
    if (kind == 2 /* HWH_MOUSE_UP */ && g_unlock_btn.pressed) {
        g_unlock_btn.pressed = 0;
        if (in) {
            char chal[64] = "";
            if (g_unlock_btn.challenge[0])
                snprintf(chal, sizeof chal, "%s", g_unlock_btn.challenge);
            else
                hwh_read_id950(chal, sizeof chal);
            char key[32] = "";
            if (hwh_keygen_derive(chal, key, sizeof key)) {
                struct ctl *ec = ctl_of(g_unlock_btn.edit_hwnd);
                if (ec) {
                    free(ec->etext);
                    ec->etext = strdup(key);
                    ec->caret = ec->anchor = (int)strlen(key);
                    ec->top = 0;
                    ec->dirty = 1;
                }
                fprintf(stderr, "[unlock] auto-fill challenge=\"%s\" -> key=\"%s\", pressing OK\n", chal, key);
                dlg_press(g_unlock_btn.dlg_hwnd, g_unlock_btn.ok_hwnd, NULL, 0);
            }
        }
        return 1;
    }
    return 0;
}

static void hwh_chrome_pass(uint8_t *dst, int W, int H);

int hwh_controls_composite(uint8_t *dst, int W, int H) {
    static uint8_t pal_seen[256 * 4];
    static int pal_ready;
    if (!pal_ready) { ctl_pal_init(); pal_ready = 1; }
    if (memcmp(pal_seen, g_pal, sizeof pal_seen)) {         /* a new palette recolors every picture */
        memcpy(pal_seen, g_pal, sizeof pal_seen);
        for (int i = 0; i < MAXCTL; i++) g_ctl[i].dirty = 1;
        hwh_controls_underlay(0, dst, W, H);
        if (dst != g_idx) hwh_controls_underlay(0, g_idx, W, H);
    }
    /* the bank is this composite's alone: what the controls do not cover reads
     * the frame's palette, whoever drew it since */
    memset(g_bank, 0, (size_t)(W > 640 ? 640 : W) * (size_t)(H > 460 ? 460 : H));
    hwh_chrome_pass(dst, W, H);                             /* the window's frame and the smooth backgrounds, under the controls */
    int placed = 0;
    /* a control stands over the ones its window stands over: the editor's
     * bar fields under a dialog's controls (golden 10 shows the bar's fields
     * hidden by the Character Profile), a dropped list over its siblings */
    int order[MAXCTL], rank[MAXCTL], n = 0;
    int ndlg = 0;
    uint16_t dlgs[16];                                       /* the dialogs the engine has open */
    for (int k = 0; k < hal_win_count() && ndlg < 16; k++) {
        struct hal_win d;
        uint16_t h = hal_win_hwnd((uint16_t)k);
        if (hal_win_get(h, &d) && d.visible && strstr(d.cls, "blt db")) dlgs[ndlg++] = h;
    }
    for (int i = 0; i < MAXCTL; i++) {
        struct ctl *c = &g_ctl[i];
        if (!c->used || is_panel(c)) continue;
        int covered = 0;                                     /* a modal dialog covers what stands under it */
        for (int k = 0; k < ndlg && !covered; k++)
            if (!in_dialog_of(c->hwnd, dlgs[k]) && hal_win_above(dlgs[k], c->hwnd)) covered = 1;
        if (covered) continue;
        rank[i] = c->dropped ? MAXCTL : 0;
        for (int j = 0; j < MAXCTL; j++) {
            struct ctl *d = &g_ctl[j];
            if (i != j && d->used && !is_panel(d) && c->dropped == d->dropped && hal_win_above(c->hwnd, d->hwnd)) rank[i]++;
        }
        order[n++] = i;
    }
    for (int a = 1; a < n; a++) {                           /* insertion sort by rank, stable */
        int key = order[a], kr = rank[key], b = a - 1;
        while (b >= 0 && rank[order[b]] > kr) { order[b + 1] = order[b]; b--; }
        order[b + 1] = key;
    }
    for (int k = 0; k < n; k++) {
        struct ctl *c = &g_ctl[order[k]];
        if (place(c, dst, W, H, 1)) placed++;
    }
    unlock_btn_draw(dst, W, H);
    return placed;
}

/* ── The window's chrome ──
 * The original's window had a black frame line with a light line and a white
 * margin inside it along its top and left (golden 04, 07: the line at
 * column 9 and row 7, 189 next to it, white to column 14 and row 12), its
 * right line at column 635 and its bottom one at row 452 (golden 02); and
 * its backgrounds — the title band, the lobby's field, the Character bar —
 * were smooth gradients, where the engine's Win16 build ships them
 * dithered. The pass lays the frame over the shown frame and replaces each
 * dithered gray by the mean of its neighbourhood through the bank plane,
 * where a striped field shows (every pixel of its 3 by 3 neighbourhood is
 * one of the dither's grays — a sprite's lone gray stays), before the
 * controls are laid over it. A dialog the engine opens in the window gets
 * the same frame around its own rectangle: the line two pixels out at its
 * top and left, the light line and the white margin inside, and at its right
 * the white margin, a dark line (156, 82) and the black one two columns in
 * from the engine's right edge (golden 04: columns 503..509 for the dialog
 * ending at 510). */
static int dither_gray(const uint8_t *c) {                   /* c: BGRA, as g_pal keeps it */
    static const int g[][3] = { {188, 189, 189}, {143, 140, 141}, {128, 126, 136}, {157, 165, 162}, {163, 177, 175},
                                {151, 147, 159}, {194, 196, 201}, {201, 208, 204}, {155, 154, 142} };
    for (unsigned i = 0; i < sizeof g / sizeof g[0]; i++)
        if (abs(c[2] - g[i][0]) <= 7 && abs(c[1] - g[i][1]) <= 7 && abs(c[0] - g[i][2]) <= 7) return 1;
    return 0;
}
static void chrome_smooth(uint8_t *dst, int W, int H) {
    /* The dither's grays and their channel sums by color index, read off the
     * palette again when the palette has changed. The pass runs over the
     * whole frame at every present, and the composite it opens was a third
     * of the engine's thread at the clock's x8. */
    static uint8_t pal_seen[256 * 4], dith[256];
    static uint16_t lum[256];
    static int pal_ready;
    if (!pal_ready || memcmp(pal_seen, g_pal, sizeof pal_seen)) {
        memcpy(pal_seen, g_pal, sizeof pal_seen);
        for (int c = 0; c < 256; c++) {
            const uint8_t *p = g_pal + (size_t)c * 4;
            dith[c] = (uint8_t)dither_gray(p);
            lum[c] = (uint16_t)(p[0] + p[1] + p[2]);
        }
        pal_ready = 1;
    }
    for (int y = 1; y + 1 < H && y + 1 < 460; y++) for (int x = 1; x + 1 < W && x + 1 < 640; x++) {
        int sum = 0, n = 0;
        for (int r = -1; r <= 1 && n == ((r + 1) * 3); r++) for (int c = -1; c <= 1; c++) {
            uint8_t ci = dst[(size_t)(y + r) * W + x + c];
            if (!dith[ci]) break;
            sum += lum[ci];
            n++;
        }
        if (n != 9) continue;
        size_t i = (size_t)y * W + x;
        dst[i] = gray((sum + 13) / 27);
        g_bank[i] = 1;
    }
}
static void chrome_line(uint8_t *dst, int W, int H, int x, int y, int w, int h, uint8_t c) {
    for (int r = 0; r < h; r++) for (int k = 0; k < w; k++) {
        int px = x + k, py = y + r;
        if (px < 0 || px >= W || py < 0 || py >= H || px >= 640 || py >= 460) continue;
        size_t i = (size_t)py * W + px;
        dst[i] = c;
        g_bank[i] = 1;
    }
}
/* is the Script page standing: its bar (the frame's own scroll bar) laid out to a height */
static int script_page_up(void) {
    for (int k = 0; k < hal_win_count(); k++) {
        struct hal_win w;
        uint16_t h = hal_win_hwnd((uint16_t)k);
        if (hal_win_get(h, &w) && w.visible && !strcmp(w.cls, "scrollbar") && w.parent == g_main_hwnd && w.h > 0) return 1;
    }
    return 0;
}
static void hwh_chrome_pass(uint8_t *dst, int W, int H) {
    chrome_smooth(dst, W, H);
    /* the window's frame: the engine's own (its top edge is row 6, the
     * stage's picture stands from row 7 at column 11, the left border two
     * columns wide beside the stage — golden 03, the Script screen), over
     * which the chrome draws nothing, but for the Script page's white, which
     * reaches the border's columns where the page stands (golden 03: rows
     * 318..454, columns 9 and 10); the theater and the lobby have no page
     * and keep the engine's border whole */
    if (script_page_up()) {
        chrome_line(dst, W, H, 9, 318, 1, 137, C_WHITE);
        chrome_line(dst, W, H, 10, 318, 1, 137, C_WHITE);
    }
    /* the dialogs' stripes and frames */
    int n = hal_win_count();
    for (int k = 0; k < n; k++) {
        struct hal_win w;
        uint16_t h = hal_win_hwnd((uint16_t)k);
        if (!hal_win_get(h, &w) || !w.visible || !strstr(w.cls, "blt db")) continue;
        int x = w.x, y = w.y, r = w.x + w.w, b = w.y + w.h;  /* the engine's rectangle, as the HAL placed it */
        for (unsigned t = 0; t < sizeof g_dialog_bands / sizeof g_dialog_bands[0]; t++) {
            const typeof(g_dialog_bands[0]) *bd = &g_dialog_bands[t];
            if (bd->w != w.w || bd->h != w.h) continue;
            int found = !bd->child;
            for (int j = 0; !found && j < n; j++) {         /* a same-sized dialog is told apart by a child's title */
                struct hal_win c;
                uint16_t ch = hal_win_hwnd((uint16_t)j);
                if (hal_win_get(ch, &c) && c.parent == h && !strcmp(c.title, bd->child)) found = 1;
            }
            if (!found) continue;
            for (int rr = 0; rr < bd->bh; rr++) for (int cc = 0; cc < bd->bw; cc++) {
                int px = x + bd->x + cc, py = y + bd->y + rr;
                if (px < 0 || px >= W || py < 0 || py >= H || px >= 640 || py >= 460) continue;
                size_t i = (size_t)py * W + px;
                dst[i] = gray(bd->px[rr * bd->bw + cc]);
                g_bank[i] = 1;
            }
        }
        if (b > 452) b = 452;

        /* The dialog's window, as the Mac build's own: the black line two
         * pixels out at its top and left, the light line and the white margin
         * inside, the white margin and the (156, 82) line at its right and the
         * black one two columns in from the engine's right edge (golden 04:
         * columns 503..509 for the dialog ending at 510). A dialog the layout
         * raised to the plane's top edge (golden 07: the Idea Machine at -2)
         * has its window's top off the plane: rows at the top's own place are
         * not the window's and are left to the dialog's face. */
        int ty = y - 2, ry = r - 8;
        if (ty - 4 >= 0) {                                  /* the window's top band, four rows above the line (golden 07: 90, 52, 52, 20 at rows 3..6; golden 04 the same) */
            static const int top4[] = { 90, 52, 52, 20 };
            for (int k = 0; k < 4; k++) chrome_line(dst, W, H, x - 2, ty - 4 + k, r - 7 - (x - 2), 1, gray(top4[k]));
        }
        /* and its left band, five columns beside the line (golden 04: 90, 52,
         * 33, 10, 8 at columns 4..8 for the dialog at 11) — over the engine's
         * own white at the rectangle it laid before the Mac moved it */
        if (x - 7 >= 0) {
            static const int left5[] = { 90, 52, 33, 10, 8 };
            for (int k = 0; k < 5; k++) chrome_line(dst, W, H, x - 7 + k, ty < 0 ? 0 : ty, 1, b - (ty < 0 ? 0 : ty), gray(left5[k]));
        }
        if (ty >= 0) chrome_line(dst, W, H, x - 2, ty, r - 7 - (x - 2), 1, C_BLACK);
        if (x > 2) chrome_line(dst, W, H, x - 2, ty, 1, b - ty, C_BLACK);
        if (ty >= 0) chrome_line(dst, W, H, ry, ty, 2, b - ty, C_BLACK);
        if (ty + 1 >= 0) chrome_line(dst, W, H, x - 1, ty + 1, r - 8 - (x - 1), 1, C_EDGE3);
        if (x > 1) chrome_line(dst, W, H, x - 1, ty + 1, 1, b - (ty + 1), C_EDGE3);
        if (ty + 2 >= 0) chrome_line(dst, W, H, x, ty + 2, r - 13 - x, 4, C_WHITE);
        if (x > 3) chrome_line(dst, W, H, x, ty + 2, 4, b - (ty + 2), C_WHITE);
        if (ty + 2 >= 0) chrome_line(dst, W, H, r - 13, ty + 2, 3, b - (ty + 2), C_WHITE);
        if (ty + 1 >= 0) {
            chrome_line(dst, W, H, r - 10, ty + 1, 1, b - (ty + 1), gray(156));
            chrome_line(dst, W, H, r - 9, ty + 1, 1, b - (ty + 1), gray(82));
        }
        if (r >= 636) {
            static const int band[] = { 90, 52, 52, 20 };
            for (int k = 0; k < 4; k++) chrome_line(dst, W, H, r - 7 + k, ty, 1, b - ty, gray(band[k]));
            if (r >= 639) {
                chrome_line(dst, W, H, r - 2, ty, 3, b - ty, gray(14));
            } else {
                chrome_line(dst, W, H, r - 3, ty, 1, b - ty, gray(82));
                chrome_line(dst, W, H, r - 2, ty, 4, b - ty, gray(222));
                chrome_line(dst, W, H, r + 2, ty, 1, b - ty, gray(82));
            }
        }
        /* The Mac dialog's window ends three rows below its last card row: the
         * (156, 82) line and the black one (golden 04: white to 251, 156 at
         * 253, 82 at 254, black 255..256 over the bar). The dialog's face at
         * those rows is the chrome's to draw (the engine's white has no end). */
        if (y < 100 && b - y > 8 && b + 2 < H) {          /* the window's bottom: the (156, 82) line and the black one (golden 04: white to 252, 156 at 253, 82 at 254, black 255..256 for the dialog the engine ends at row 263), then the Character bar's own stripes under it */
            int e0 = b - 12;
            if (e0 < y) e0 = y;
            chrome_line(dst, W, H, x, e0, r - 7 - x, (b - 10 > e0 ? (b - 10) - e0 : 0), C_WHITE);
            chrome_line(dst, W, H, x, b - 10, r - 7 - x, 1, gray(156));
            chrome_line(dst, W, H, x, b - 9, r - 7 - x, 1, gray(82));
            chrome_line(dst, W, H, x, b - 8, r - 7 - x, 2, C_BLACK);
            chrome_line(dst, W, H, r - 9, b - 10, 1, 3, gray(82));
            for (int k = 0; k < 5; k++) {                 /* the bar's stripes, from its own rows below the engine's white (the Mac window ends here; the engine's does not) */
                int sy = b - 6 + k;
                if (sy < y + 1 || b + 1 + k >= H) continue;
                for (int c = x; c < r - 7 && c < W; c++) dst[(size_t)sy * W + c] = dst[(size_t)(b + 1 + k) * W + c];
            }
        }
        if (y > 100 && w.h > 0) {                          /* a dialog opened at the window's bottom shows its bottom edge (golden 10: white to 445, the line at 446..447, black 448..449) */
            int bb = y + w.h;
            chrome_line(dst, W, H, x, bb - 13, r - 13 - x, 3, C_WHITE);
            chrome_line(dst, W, H, r - 13, bb - 13, 3, 3, C_WHITE);
            chrome_line(dst, W, H, r - 10, bb - 10, 1, 3, gray(156));
            chrome_line(dst, W, H, r - 9, bb - 10, 1, 3, gray(82));
            /* the desktop's dither past the dialog's border, then the light edge at the screen's end (golden 10: 629..633, 634, 635..638, 639) */
            static const int desk[] = { 90, 52, 52, 19, 10 };
            for (int k = 0; k < 5; k++) chrome_line(dst, W, H, r - 6 + k, y - 2, 1, b - (y - 2), gray(desk[k]));
            chrome_line(dst, W, H, r - 1, y - 2, 1, b - (y - 2), gray(82));
            chrome_line(dst, W, H, r, y - 2, 4, b - (y - 2), gray(222));
            chrome_line(dst, W, H, r + 4, y - 2, 1, b - (y - 2), gray(82));
            chrome_line(dst, W, H, x - 2, bb - 8, r - 7 - (x - 2), 1, C_BLACK);
            chrome_line(dst, W, H, x - 2, bb - 7, r - 7 - (x - 2), 1, C_BLACK);
            chrome_line(dst, W, H, x - 1, bb - 6, r - 7 - (x - 1), 1, C_WHITE);
            chrome_line(dst, W, H, x - 1, bb - 5, r - 7 - (x - 1), 1, gray(106));
            chrome_line(dst, W, H, x - 1, bb - 4, r - 7 - (x - 1), 1, gray(108));
            chrome_line(dst, W, H, x - 1, bb - 3, r - 7 - (x - 1), 1, gray(90));
            chrome_line(dst, W, H, x - 1, bb - 2, r - 7 - (x - 1), 1, gray(57));
        }
    }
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
        laid += place(c, dst, W, H, 0);
    }
    return laid;
}

int hwh_controls_panel_relay(uint16_t hwnd, uint8_t *dst, int W, int H) {
    struct ctl *c = panel_of(hwnd);
    if (!c) return 0;
    c->dirty = 1;
    return place(c, dst, W, H, 0);
}

/* The window is destroyed: its record goes, and with it its picture. */
void hwh_control_gone(uint16_t hwnd) {
    if (hwnd < 1 || hwnd > MAXCTL) return;
    struct ctl *c = &g_ctl[hwnd - 1];
    if (c->hwnd == hwnd && c->used) {
        free(c->pix);
        c->pix = NULL;
        free(c->pown);
        c->pown = NULL;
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
