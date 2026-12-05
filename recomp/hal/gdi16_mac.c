/* gdi16_mac.c — macOS HAL: the GDI surface for the first boot.
 *
 * The engine draws into an offscreen indexed framebuffer (640×460, one
 * byte per pixel into g_idx, palette in g_pal) that the Metal presenter
 * reads to render. Every GDI draw primitive targets that buffer through
 * a simple DC model: each DC tracks a brush color, text color, pen, and
 * bitmap handle.
 *
 * The critical draws for the first frame: PatBlt (background fill),
 * BitBlt (blits between DCs — offscreen → screen), SetDIBitsToDevice
 * (DIB blits — scene images), and TextOut (labels). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"
#include "font_mac.h"

/* [VERIFY] pixel watch (RECOMP_WATCH_PIX=x,y): every blit whose write covers
 * the point logs what it did there and the guest call chain that issued it. */
static int g_pw_x = -1, g_pw_y, g_pw_n;
static void pix_watch(int x0, int y0, int w, int h, const char *what) {
    if (g_pw_x < 0) {
        const char *e = getenv("RECOMP_WATCH_PIX");
        if (!e || sscanf(e, "%d,%d", &g_pw_x, &g_pw_y) != 2) { g_pw_x = -2; return; }
    }
    if (g_pw_x < 0 || g_pw_n >= 60) return;
    if (w > 320 || h > 200) return;      /* the movie's full-width bands are not sprites */
    if (w * h < 3000) return;            /* nor are the intro's small moving pieces */
    if (g_pw_x < x0 || g_pw_x >= x0 + w || g_pw_y < y0 || g_pw_y >= y0 + h) return;
    g_pw_n++;
    fprintf(stderr, "[pixwatch] #%d %s covers (%d,%d) rect=(%d,%d %dx%d)\n",
            g_pw_n, what, g_pw_x, g_pw_y, x0, y0, w, h);
    extern void dump_fn_ring(int n);
    dump_fn_ring(g_pw_n <= 6 ? 48 : 14);   /* deep for the first hits: the full caller chain */
}

extern void hal_set_tick(uint32_t t);
extern uint32_t hal_get_tick(void);

/* ── The framebuffer (shared with the Metal presenter) ──
 * 640×460 indexed, palette 256×4 (RGBA). Declared in the Stage-1
 * main.c — we extern them here so the GDI draws go to the same buffer
 * the Metal presenter reads. */
extern uint8_t g_idx[640 * 460];
extern uint8_t g_pal[256 * 4];
void hwh_control_text_adjust(uint16_t owner, int *x, int *y);   /* controls_mac.c: the Mac build's label positions */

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

/* ── DC model ──
 * Each DC tracks the current drawing state. DC 5 = the screen (the
 * framebuffer); other DCs = offscreen buffers (malloc'd bitmaps). */
/* The engine gives every drawn element its own memory DC (each movie band,
 * each letter, each UI cel) and keeps it for reuse; a 64-entry table was
 * exhausted 58 elements in, after which CreateCompatibleDC returned 0 and
 * nothing else was ever drawn (the intro went blank; the editor and theater
 * never drew a single cel). Backing buffers are allocated lazily — a DC
 * with a selected bitmap never uses its own. */
/* 256 keeps every DC handle (1..256) below the first real bitmap handle
 * (0x0102): the engine passes DC handles to DeleteObject (see below), and
 * the two kinds of handle must never be mistaken for one another. */
#define MAXDC 256
#define MAXOBJ 255  /* capped inside the 8-bit typed ranges (0x0100+idx etc.:
                     * idx ≥ 256 would collide with the next range) */
static struct {
    int used;
    int is_screen;         /* 1 = draws into g_idx, 0 = offscreen buffer */
    int is_printer;        /* 1 = a printer DC: a page at print resolution, its own palette */
    uint8_t *buf;          /* the pixel data (W×H bytes, indexed) */
    int w, h;
    uint32_t bk_color, txt_color;
    uint16_t bk_mode;
    int cur_bmp;           /* selected bitmap index; 0 = the DC's default 1×1 bitmap */
    int cur_font;          /* selected font table index, -1 = none (the DC draws in the system font) */
    uint8_t txt_set, bk_set;   /* the engine set the text / background color on this DC */
    int cur_brush;          /* selected brush table slot, -1 = the default white stock brush */
    int vo_x, vo_y;        /* viewport origin (SetViewportOrgEx) */
    int wo_x, wo_y;        /* window origin (SetWindowOrgEx) */
    uint16_t owner;         /* the window a display DC is a window's own for; 0 = none */
    int clip_on;            /* a clip rectangle is set on this DC (device units) */
    int cl, ct, cr, cb;     /* its left, top, right, bottom */
} g_dcs[MAXDC];
static int g_ndc;
/* ── The printer ──
 * A printer DC — CreateDC with a driver other than DISPLAY, or the one
 * PrintDlg hands back — is a page in the same 8-bit form as every other DC:
 * US Letter at 300 dots to the inch, filled with paper white, its colours
 * chosen from a palette of its own (black at 0 and white at 255, as the
 * frame's anchors; the VGA colours, a 6-step cube, greys). The engine draws
 * a page between StartPage and EndPage; each page is kept as it stood, and
 * EndDoc hands the pages to the print panel (`hwh_app_print_pages`). */
#define PRINT_DPI 300
#define PRINT_W   (17 * PRINT_DPI / 2)      /* 8.5 in wide */
#define PRINT_H   (11 * PRINT_DPI)
static uint8_t g_print_pal[256 * 4];       /* BGRA, as g_pal */
static void print_pal_init(void) {
    if (g_print_pal[255 * 4 + 2] == 255 && g_print_pal[0] == 0) return;
    static const uint8_t vga[16][3] = {
        {0, 0, 0}, {128, 0, 0}, {0, 128, 0}, {128, 128, 0}, {0, 0, 128}, {128, 0, 128}, {0, 128, 128},
        {192, 192, 192}, {128, 128, 128}, {255, 0, 0}, {0, 255, 0}, {255, 255, 0}, {0, 0, 255},
        {255, 0, 255}, {0, 255, 255}, {255, 255, 255} };
    int n = 0;
#define PPUT(r, g, b) do { g_print_pal[n * 4 + 2] = (uint8_t)(r); g_print_pal[n * 4 + 1] = (uint8_t)(g); \
                           g_print_pal[n * 4 + 0] = (uint8_t)(b); n++; } while (0)
    PPUT(0, 0, 0);
    for (int i = 1; i < 15; i++) PPUT(vga[i][0], vga[i][1], vga[i][2]);
    for (int r = 0; r < 6; r++)
        for (int g = 0; g < 6; g++)
            for (int b = 0; b < 6; b++) {
                if (r == g && g == b && (r == 0 || r == 5)) continue;      /* black and white are the anchors */
                PPUT(r * 51, g * 51, b * 51);
            }
    while (n < 255) { int v = n * 255 / 254; PPUT(v, v, v); }
    PPUT(255, 255, 255);
#undef PPUT
    for (int i = 0; i < 256; i++) g_print_pal[i * 4 + 3] = 0xFF;
}
/* the palette a DC's colours are chosen from */
static const uint8_t *dc_pal(int di) {
    if (di < 0 || !g_dcs[di].is_printer) return g_pal;
    print_pal_init();
    return g_print_pal;
}

static struct { int used; int w, h; uint8_t bpp; uint8_t *bits; uint8_t *pal;
                uint16_t lv_seg, lv_off; uint8_t live; } g_bmps[MAXOBJ];
static int g_nbmp;
static struct { int used; uint32_t color; } g_brushes[MAXOBJ];
static struct { int used; uint32_t color; int style; } g_pens[MAXOBJ];
static struct { int used; int has_rect; int l, t, r, b; } g_rgn[MAXOBJ];   /* a rectangle, or a region of no known shape */

/* ── Fonts ── typed handles 0x0400+idx; each entry wraps a face from fonts/
 * (font_mac.c). A DC's cur_font selects one; text extent, metrics and
 * rendering all follow it. */
#define MAXFNT 64
#define HFNT(i) ((uint16_t)(0x0400u + (uint16_t)(i)))
static struct { int used; hwh_font_t *f; int weight, italic, underline; } g_fnts[MAXFNT];

/* the font behind a handle the engine selected into a DC or sent to a control */
hwh_font_t *hwh_gdi_font(uint16_t hfont) {
    if ((hfont & 0xFF00u) != 0x0400u) return NULL;
    int fi = (int)(hfont & 0xFFu) - 1;
    return (fi >= 0 && fi < MAXFNT && g_fnts[fi].used) ? g_fnts[fi].f : NULL;
}

/* ── Object helpers ── */
static int obj_alloc(void *arr, int esz, int max) {
    char *a = (char *)arr;
    for (int i = 0; i < max; i++) {
        if (!*(int *)(a + i * esz)) { *(int *)(a + i * esz) = 1; return i + 1; }
    }
    return 0;
}

/* ── The DC default bitmap ──
 * A new memory DC has a 1×1 monochrome bitmap selected. The engine relies
 * on it after every draw (seg080_333F): `old := SelectObject(dc, strip)`;
 * BitBlt; `SelectObject(dc, old)`; `DeleteObject(strip)`. Returning 0 for
 * `old` (as this shim did) left the strip selected, the delete then failed,
 * and every bitmap ever drawn leaked until the table was exhausted. Slot 0
 * is reserved for the default; it is a stock object and cannot be deleted. */
static uint8_t g_default_bmp_bits;
static void bmp_ensure_default(void) {
    if (!g_bmps[0].used) {
        memset(&g_bmps[0], 0, sizeof g_bmps[0]);
        g_bmps[0].used = 1; g_bmps[0].w = 1; g_bmps[0].h = 1;
        g_bmps[0].bpp = 1; g_bmps[0].bits = &g_default_bmp_bits;
    }
}

/* ── Logical palettes ── */
/* A palette is an object: CreatePalette copies a LOGPALETTE into a slot and
 * answers a handle in the 0x0700 range. A DC remembers the palette selected
 * into it, and RealizePalette(hdc) maps that palette's entries into the
 * frame's palette (g_pal, which the presenter shows the indexed framebuffer
 * in) — an identity mapping: the engine lays its palettes out for a
 * 256-colour display and draws its indices direct. Creating a palette
 * changes nothing on screen until it is realized. The engine makes one for
 * each actor it drags and realizes the scene's own again afterwards; taking
 * the newest created palette for the whole frame turned the lobby's chrome
 * red, its indices read through the actor's colours. A DC with no palette
 * selected realizes nothing. */
#define PAL_BASE 0x0700
#define MAXPAL 64
struct hpal { int used, n; uint8_t rgb[256 * 3]; };   /* its entries: R, G, B each */
static struct hpal g_hpals[MAXPAL];
static uint16_t g_dc_pal[MAXDC + 1];       /* per DC slot (dc_index): its selected palette, 0 the default */

/* ── DC management ── */
/* A new DC's attribute state. The background mode starts TRANSPARENT: the
 * engine sets it wherever it draws text. */
static void dc_init(int i, int is_screen) {
    g_dcs[i].used = 1;
    g_dcs[i].is_screen = is_screen;
    g_dcs[i].is_printer = 0;
    g_dcs[i].buf = NULL;            /* lazily allocated on first use */
    g_dcs[i].w = 640; g_dcs[i].h = 460;
    g_dcs[i].bk_color = 0xFFFFFF; g_dcs[i].txt_color = 0;
    g_dcs[i].bk_mode = 1; g_dcs[i].cur_bmp = 0;
    g_dcs[i].cur_font = -1; g_dcs[i].cur_brush = -1; g_dcs[i].txt_set = g_dcs[i].bk_set = 0;
    g_dcs[i].vo_x = g_dcs[i].vo_y = g_dcs[i].wo_x = g_dcs[i].wo_y = 0;
    g_dcs[i].clip_on = 0;
    g_dc_pal[i] = 0;                /* the default palette: none of the engine's */
}

/* Handle 5 is the display DC (GetDC / BeginPaint). Its surface is the
 * framebuffer and it carries attribute state like every other DC: the
 * engine measures its captions on it — SelectObject(hdc, font), then
 * GetTextExtent — and centers each line by that width. A display DC whose
 * selected font is forgotten measures 8 px a character, and every centered
 * line lands out of place. No CreateDC / CreateCompatibleDC hands this slot
 * out. */
#define SCREEN_HDC 5
#define SCREEN_SLOT (SCREEN_HDC - 1)
static void screen_dc_ensure(void) {
    if (!g_dcs[SCREEN_SLOT].used) dc_init(SCREEN_SLOT, 1);
}

static int g_canvas_live;   /* DC 3 is the engine's canvas: sync it to the frame */
void dc_trace(const char *what, uint16_t h, int aux) {
    extern uint32_t hal_timegettime_ms(void);
    fprintf(stderr, "[dctr] t=%u %s -> %04X aux=%d ring:", (unsigned)hal_timegettime_ms(), what, h, aux);
    for (int k = 6; k > 0; k--) fprintf(stderr, " %s", g_fn_ring[(g_fn_ring_pos - (unsigned)k) & (RECOMP_FN_RING_SIZE - 1)]);
    fprintf(stderr, "\n");
}

/* The display DC of a window other than the frame: one slot per window,
 * drawing into the frame with the window's client corner for its origin,
 * so the window's procedure paints where it means to. (x, y) is that
 * corner in the frame's client space; w and h the client's size. */
uint16_t hwh_gdi_window_dc(uint16_t hwnd, int x, int y, int w, int h) {
    bmp_ensure_default();
    int free_slot = -1;
    for (int i = 0; i < MAXDC; i++) {
        if (i == SCREEN_SLOT) continue;
        if (g_dcs[i].used && g_dcs[i].is_screen && g_dcs[i].owner == hwnd) {
            g_dcs[i].vo_x = x; g_dcs[i].vo_y = y;
            g_dcs[i].w = w; g_dcs[i].h = h;
            return (uint16_t)(i + 1);
        }
        if (!g_dcs[i].used && free_slot < 0) free_slot = i;
    }
    if (free_slot < 0) return SCREEN_HDC;
    dc_init(free_slot, 1);
    g_dcs[free_slot].owner = hwnd;
    g_dcs[free_slot].vo_x = x; g_dcs[free_slot].vo_y = y;
    g_dcs[free_slot].w = w; g_dcs[free_slot].h = h;
    if (getenv("RECOMP_LOG_DC")) dc_trace("window-DC-new", (uint16_t)(free_slot + 1), hwnd);
    return (uint16_t)(free_slot + 1);
}

/* is the guest string at seg:off `name`, ignoring case? (no pointer is no name) */
static int gstr_is(CPU *cpu, uint16_t seg, uint16_t off, const char *name) {
    if (!seg) return 0;
    for (unsigned i = 0; i < 64; i++) {
        int c = mem_read8(cpu, seg, (uint16_t)(off + i)), n = (unsigned char)name[i];
        if (c >= 'a' && c <= 'z') c -= ' ';
        if (c != n) return 0;
        if (c == 0) return 1;
    }
    return 0;
}
/* A new offscreen DC slot. `printer` makes it the printer's page instead of
 * the 640×460 one. 0 = none left. */
static uint16_t dc_alloc(int printer, const char *what) {
    bmp_ensure_default();
    for (int i = 0; i < MAXDC; i++) {
        if (i == SCREEN_SLOT) continue;
        if (!g_dcs[i].used) {
            dc_init(i, 0);
            if (printer) { g_dcs[i].is_printer = 1; g_dcs[i].w = PRINT_W; g_dcs[i].h = PRINT_H; }
            if (getenv("RECOMP_LOG_DC")) dc_trace(what, (uint16_t)(i + 1), 0);
            return (uint16_t)(i + 1);
        }
    }
    return 0;
}
/* The DC CreateDC / CreateIC make from their frame — (lpDriverName@12/14,
 * lpDeviceName@8/10, lpOutput@4/6, lpInitData@0/2). "DISPLAY" is the
 * offscreen DC as ever; any other driver is the printer. */
static uint16_t dc_new(CPU *cpu, const char *what) {
    return dc_alloc(!gstr_is(cpu, a16(cpu, 14), a16(cpu, 12), "DISPLAY"), what);
}
void GDI_CREATEDC(CPU *cpu) {               /* (lpDriverName@12/14, lpDeviceName@8/10, lpOutput@4/6, lpInitData@0/2) */
    uint16_t h = dc_new(cpu, "CreateDC");
    if (getenv("RECOMP_LOG_PRINT")) fprintf(stderr, "[print] CreateDC driver=%s%s -> hdc %04X\n",
        gstr_is(cpu, a16(cpu, 14), a16(cpu, 12), "DISPLAY") ? "DISPLAY" : "printer",
        a16(cpu, 14) && a16(cpu, 8) ? "" : " (no device)", h);
    ret16(cpu, h, 16);
}
void GDI_CREATECOMPATIBLEDC(CPU *cpu) {     /* (hdc@0) */
    bmp_ensure_default();
    for (int i = 0; i < MAXDC; i++) {
        if (i == SCREEN_SLOT) continue;
        if (!g_dcs[i].used) {
            dc_init(i, 0);
            if (getenv("RECOMP_LOG_DC")) dc_trace("CreateCompatibleDC", (uint16_t)(i + 1), (int16_t)a16(cpu, 0));
            if (i == 2) g_canvas_live = 1;
            ret16(cpu, (uint16_t)(i + 1), 2);
            return;
        }
    }
    ret16(cpu, 0, 2);
}
void GDI_DELETEDC(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0);
    /* a window DC goes back by ReleaseDC; DeleteDC leaves it alone */
    if (hdc != SCREEN_HDC && hdc >= 1 && hdc <= MAXDC && g_dcs[hdc - 1].used) {
        if (!g_dcs[hdc - 1].is_screen && g_dcs[hdc - 1].buf) free(g_dcs[hdc - 1].buf);
        g_dcs[hdc - 1].used = 0;
    }
    if (getenv("RECOMP_LOG_DC")) dc_trace("DeleteDC", hdc, 0);
    if (hdc == 3) g_canvas_live = 0;
    ret16(cpu, hdc != 1 ? 1 : 0, 2);   /* screen DC can't be deleted */
}

/* DC 5 is the screen (the framebuffer); other DCs are offscreen. When a
 * bitmap is SELECTED into a DC (SelectObject), that bitmap IS the DC's
 * surface (Win32 semantics) — the engine fills bitmaps via SetDIBits and
 * blits through the DC handle. */
static int dc_index(uint16_t hdc) {
    if (hdc == SCREEN_HDC) { screen_dc_ensure(); return SCREEN_SLOT; }
    if (hdc >= 1 && hdc <= MAXDC && g_dcs[hdc - 1].used) return hdc - 1;
    return -1;
}
/* ── Coordinate origins ──
 * The engine sets a memory DC's viewport origin to (−rect.left, −rect.top)
 * for each strip, then blits with ONE rect as both the source and the
 * destination (seg080_0DA3 → seg080_1ECE): the source DC's origin is what
 * maps that rect onto the strip bitmap's (0,0). law: seg080.c:8127.
 * With the origins dropped, every strip after the first read from rows
 * that do not exist in its bitmap (the intro showed 1 band of 5).
 * Logical → device: device = logical − window origin + viewport origin
 * (MM_TEXT). The display DC (handle 5) keeps its origins in its slot. */
static void dc_org_get(uint16_t hdc, int window, int *x, int *y) {
    int i = dc_index(hdc);
    if (i < 0) { *x = 0; *y = 0; return; }
    *x = window ? g_dcs[i].wo_x : g_dcs[i].vo_x;
    *y = window ? g_dcs[i].wo_y : g_dcs[i].vo_y;
}
static void dc_org_set(uint16_t hdc, int window, int x, int y) {
    int i = dc_index(hdc);
    if (i < 0) return;
    if (window) { g_dcs[i].wo_x = x; g_dcs[i].wo_y = y; } else { g_dcs[i].vo_x = x; g_dcs[i].vo_y = y; }
}
static void dc_to_device(uint16_t hdc, int *x, int *y) {
    int vx = 0, vy = 0, wx = 0, wy = 0;
    dc_org_get(hdc, 0, &vx, &vy);
    dc_org_get(hdc, 1, &wx, &wy);
    *x += vx - wx; *y += vy - wy;
}

/* ── Clip rectangles ──
 * A DC's clip rectangle, in device units (0 = none is set). The engine
 * selects a rectangle region around its script text (6,318,618,456 on the
 * editor's canvas: the text stops at the scrollbar) and clears it again;
 * with no clip the lines ran on to the frame's edge and stayed there under
 * the theatre, which never repaints its last two columns. */
#define HRGN_H(i) ((uint16_t)(0x0600u + (uint16_t)(i)))
static int dc_clip(uint16_t hdc, int *l, int *t, int *r, int *b) {
    int di = dc_index(hdc);
    if (di < 0 || !g_dcs[di].clip_on) return 0;
    *l = g_dcs[di].cl; *t = g_dcs[di].ct; *r = g_dcs[di].cr; *b = g_dcs[di].cb;
    return 1;
}
/* narrow a destination rectangle to the DC's clip; returns 0 when nothing is left */
static int dc_clip_rect(uint16_t hdc, int *l, int *t, int *r, int *b) {
    int cl, ct, cr, cb;
    if (!dc_clip(hdc, &cl, &ct, &cr, &cb)) return 1;
    if (*l < cl) *l = cl;
    if (*t < ct) *t = ct;
    if (*r > cr) *r = cr;
    if (*b > cb) *b = cb;
    return *r > *l && *b > *t;
}
static int rgn_new(int has_rect, int l, int t, int r, int b) {
    for (int i = 0; i < MAXOBJ; i++)
        if (!g_rgn[i].used) {
            g_rgn[i].used = 1; g_rgn[i].has_rect = has_rect;
            g_rgn[i].l = l; g_rgn[i].t = t; g_rgn[i].r = r; g_rgn[i].b = b;
            return (int)HRGN_H(i + 1);
        }
    return 0;
}
static int rgn_index(uint16_t hrgn) {
    int i = (int)(hrgn & 0xFFu) - 1;
    return ((hrgn & 0xFF00u) == 0x0600u && i >= 0 && i < MAXOBJ && g_rgn[i].used) ? i : -1;
}
/* the region type a DC's clip answers with: NULLREGION 1, SIMPLEREGION 2 */
static int dc_clip_type(int di) {
    return g_dcs[di].clip_on && g_dcs[di].cr > g_dcs[di].cl && g_dcs[di].cb > g_dcs[di].ct ? 2 : 1;
}

/* ── Colors and brushes ──
 * COLORREF → 8-bpp palette index (Win16 wingdi.h). PALETTEINDEX(i)
 * (0x0100xxxx) carries the index in its low word. PALETTERGB(r,g,b)
 * (0x0200xxxx) and RGB(r,g,b) (0x00xxxxxx) are colors: an exact entry of
 * the realized palette, else the nearest (law: GetNearestPaletteIndex).
 * Hollywood High sets its text with PALETTERGB — the caption is
 * PALETTERGB(0,0,0) on PALETTERGB(255,255,255) — so reading that byte as
 * an index handed it 0 and 255 whatever the palette held there. */
static int colorref_to_index_in(const uint8_t *pal, uint32_t c) {
    if ((c & 0xFF000000u) == 0x01000000u) return (int)(c & 0xFFu);
    int R = (int)(c & 0xFFu), G = (int)((c >> 8) & 0xFFu), B = (int)((c >> 16) & 0xFFu);
    int best = 0; long bestd = -1;
    for (int i = 0; i < 256; i++) {
        long dr = R - pal[i * 4 + 2], dg = G - pal[i * 4 + 1], db = B - pal[i * 4 + 0];
        long d = dr * dr + dg * dg + db * db;
        if (bestd < 0 || d < bestd) { bestd = d; best = i; }
    }
    return best;
}
static int colorref_to_index(uint32_t c) { return colorref_to_index_in(g_pal, c); }
/* Stock brushes occupy the top three slots of the brush table, so they have
 * ordinary typed handles that CreateSolidBrush can never hand out. On an
 * 8-bpp device the white brush is palette index 255 and the black brush
 * index 0 — the game's "white" is whatever its palette holds at 255. */
#define STOCK_WHITE_SLOT (MAXOBJ - 3)
#define STOCK_BLACK_SLOT (MAXOBJ - 2)
#define STOCK_NULL_SLOT  (MAXOBJ - 1)
static void brushes_ensure_stock(void) {
    if (g_brushes[STOCK_NULL_SLOT].used) return;
    g_brushes[STOCK_WHITE_SLOT].used = 1; g_brushes[STOCK_WHITE_SLOT].color = 0x010000FFu;
    g_brushes[STOCK_BLACK_SLOT].used = 1; g_brushes[STOCK_BLACK_SLOT].color = 0x01000000u;
    g_brushes[STOCK_NULL_SLOT].used = 1;  g_brushes[STOCK_NULL_SLOT].color = 0xFFFFFFFFu;
}
/* brush handle → palette index; -1 = paints nothing */
static int brush_index_in(const uint8_t *pal, uint16_t hb) {
    brushes_ensure_stock();
    if ((hb & 0xFF00u) != 0x0200u) return -1;
    int i = (int)(hb & 0xFFu) - 1;
    if (i < 0 || i >= MAXOBJ || !g_brushes[i].used) return -1;
    if (g_brushes[i].color == 0xFFFFFFFFu) return -1;
    return colorref_to_index_in(pal, g_brushes[i].color);
}
static int brush_index(uint16_t hb) { return brush_index_in(g_pal, hb); }

/* The white stock brush's handle — a class's COLOR_WINDOW+1 background. */
uint16_t hwh_gdi_stock_white_brush(void) {
    brushes_ensure_stock();
    return (uint16_t)(0x0200u + (uint16_t)(STOCK_WHITE_SLOT + 1));   /* HBRUSH_H */
}
/* A blit surface: the pixel buffer plus its true bounds (the advisory's
 * out-of-bounds point — blits must clip against BOTH surfaces and handle
 * negative coordinates; a bitmap-selected DC is bitmap-sized, not 640×460). */
struct gsurf { uint8_t *px; int w, h; };
/* [VERIFY] the play-canvas snapshot: DC4 = the play surface (the child
 * window's 640×460 canvas — the engine composites the scene strips and
 * the actor cels into it). Returns 1 and fills dst when DC4 has a
 * buffer; dst = W*H bytes. */
int hwh_dc4_snapshot(uint8_t *dst, int dstlen) {
    int di = dc_index(4);
    if (di < 0) return 0;
    if (!g_dcs[di].buf) return 0;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    if (w != 640 || h != 460 || dstlen < w * h) return 0;
    memcpy(dst, g_dcs[di].buf, (size_t)w * h);
    return 1;
}
/* the per-DC snapshot: the scene = possibly decoded into DC1/DC2 (the
 * 640x455 compatible surfaces) rather than DC4 */
int hwh_dcN_snapshot(uint16_t hdc, uint8_t *dst, int dstlen) {
    int di = dc_index(hdc);
    if (di < 0) return 0;
    /* the bitmap-selected DC: the surface = the BITMAP's bits (Win32
     * semantics — the DC's own buf = only for bitmap-less DCs) */
    int b = g_dcs[di].cur_bmp;
    if (b >= 1 && g_bmps[b].used) {
        int w = g_bmps[b].w, h = g_bmps[b].h;
        if (w != 640 || h != 460 || dstlen < w * h || !g_bmps[b].bits) return 0;
        memcpy(dst, g_bmps[b].bits, (size_t)w * h);
        return 1;
    }
    if (!g_dcs[di].buf) return 0;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    if (w != 640 || h != 460 || dstlen < w * h) return 0;
    memcpy(dst, g_dcs[di].buf, (size_t)w * h);
    return 1;
}
int hwh_dcN_nonzero(uint16_t hdc) {
    int di = dc_index(hdc);
    if (di < 0) return -1;
    int b = g_dcs[di].cur_bmp;
    if (b >= 1 && g_bmps[b].used && g_bmps[b].bits) {
        int w = g_bmps[b].w, h = g_bmps[b].h;
        unsigned nz = 0;
        for (unsigned q = 0; q < (unsigned)w * h; q += 61)
            if (g_bmps[b].bits[q]) nz++;
        return (int)nz;
    }
    if (!g_dcs[di].buf) return -1;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    unsigned nz = 0;
    for (unsigned q = 0; q < (unsigned)w * h; q += 61)
        if (g_dcs[di].buf[q]) nz++;
    return (int)nz;
}
int hwh_dc4_dims(int *w, int *h) {
    int di = dc_index(4);
    if (di < 0 || !g_dcs[di].buf) { *w = *h = 0; return 0; }
    *w = g_dcs[di].w; *h = g_dcs[di].h;
    return 1;
}
/* RESEARCH DEVIATION (RECOMP_TOOLBAR): the decoded editor buttons (the
 * 92x43/92x44 live-viewed cels = "Add Scene" etc.) placed at the
 * toolbar positions on the presented framebuffer — the editor's UI
 * sprites are decoded and live but their blit sequence is gated
 * upstream; this composites them so the editor's toolbar shows. */
/* [VERIFY] the full bitmap inventory dump: every live bitmap written
 * to /tmp/hwh_bm_N_<w>x<h>.raw at process exit, plus a manifest. */
void hwh_bitmap_inventory_dump(void) {
    FILE *mf = fopen("/tmp/hwh_bmp_manifest.txt", "w");
    if (!mf) return;
    for (int b = 0; b < MAXOBJ; b++) {
        if (!g_bmps[b].used || !g_bmps[b].bits || g_bmps[b].w <= 0) continue;
        fprintf(mf, "bmp %d: %dx%d bpp=%u live=%u backing=%04X:%04X\n",
                b + 1, g_bmps[b].w, g_bmps[b].h, g_bmps[b].bpp,
                g_bmps[b].live, g_bmps[b].lv_seg, g_bmps[b].lv_off);
        char path[64];
        snprintf(path, sizeof path, "/tmp/hwh_bm_%d_%dx%d.raw",
                 b + 1, g_bmps[b].w, g_bmps[b].h);
        FILE *f = fopen(path, "wb");
        if (f) {
            fwrite(g_bmps[b].bits, 1,
                   (size_t)g_bmps[b].w * g_bmps[b].h, f);
            fclose(f);
        }
    }
    fclose(mf);
    fprintf(stderr, "[inv] the bitmap inventory dumped\n");
}
int hwh_toolbar_composite(uint8_t *dst, int dstw, int dsth) {
    int placed = 0;
    int tx = dstw - 92 - 2;   /* the right edge = the toolbar column */
    int ty = 100;
    for (int b = 0; b < MAXOBJ && placed < 6; b++) {
        if (!g_bmps[b].used || !g_bmps[b].bits) continue;
        if (g_bmps[b].w != 92 || (g_bmps[b].h != 43 && g_bmps[b].h != 44)) continue;
        int y = ty + placed * 44;
        if (y + g_bmps[b].h > dsth) break;
        for (int r = 0; r < g_bmps[b].h; r++)
            memcpy(dst + (size_t)(y + r) * dstw + tx,
                   g_bmps[b].bits + (size_t)r * g_bmps[b].w,
                   g_bmps[b].w);
        placed++;
    }
    return placed;
}
/* Does this DC draw into the frame? Only the screen handle (5) and
 * a window's display DC (hwh_gdi_window_dc) do.
 *
 * Handle 3 is the engine's offscreen canvas (its own
 * CreateCompatibleDC(GetDC(hwnd)), never deleted): a memory DC, as it is
 * in Windows. What the engine draws there reaches the frame through
 * hwh_gdi_canvas_sync at each host present — the pixels of the canvas
 * that changed since the last one are copied to the frame. That is what
 * the engine expects where it draws the lobby's hover preview into the
 * canvas with no present of its own, while a read of the canvas (a
 * drag's "restore the dirty rectangle from the canvas") still sees only
 * what the engine drew, never a proxy it presented from another DC. */
static int dc_is_screen(uint16_t hdc) {
    if (hdc == 5) return 1;
    int i = dc_index(hdc);
    return i >= 0 && g_dcs[i].is_screen;
}
static struct gsurf dc_surface(uint16_t hdc);
static int dc_index(uint16_t hdc);
/* The canvas's changed pixels, onto the frame. Called once per host present. */
void hwh_gdi_canvas_sync(void) {
    if (!g_canvas_live) return;
    int i = dc_index(3);
    if (i < 0) return;
    struct gsurf s = dc_surface(3);
    if (!s.px || s.px == g_idx) return;
    static uint8_t seen[640 * 460];
    int w = s.w < 640 ? s.w : 640, h = s.h < 460 ? s.h : 460;
    for (int y = 0; y < h; y++)
        for (int x = 0; x < w; x++) {
            uint8_t v = s.px[(size_t)y * s.w + x];
            if (v != seen[(size_t)y * 640 + x]) { seen[(size_t)y * 640 + x] = v; g_idx[(size_t)y * 640 + x] = v; }
        }
}

static struct gsurf dc_surface(uint16_t hdc) {
    struct gsurf s = { NULL, 0, 0 };
    if (dc_is_screen(hdc)) {
        s.px = g_idx; s.w = 640; s.h = 460;
        { /* [VERIFY] the screen-draw trace (RECOMP_LOG_SCREEN=1): who fetches the screen
           * surface and when — the MOVI player's frame blits arrive as
           * "096_0ECE 080_1ECA 080_1ECE". */
          extern uint32_t hal_timegettime_ms(void);
          extern char *getenv(const char *);
          static int on = -1, left;
          if (on < 0) { on = getenv("RECOMP_LOG_SCREEN") != 0; left = 1500; }
          if (on && left-- > 0) {
              fprintf(stderr, "[scr] t=%u hdc=%u from:", hal_timegettime_ms(), hdc);
              for (int k = 4; k > 0; k--) {
                  const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)k) & (RECOMP_FN_RING_SIZE - 1)];
                  fprintf(stderr, " %s", nm ? nm + 3 : "?");
              }
              fprintf(stderr, "\n");
          } }
        return s;
    }
    int i = dc_index(hdc);
    if (i < 0) return s;
    int b = g_dcs[i].cur_bmp;
    if (b >= 1 && g_bmps[b].used) { s.px = g_bmps[b].bits; s.w = g_bmps[b].w; s.h = g_bmps[b].h; }
    else {
        if (!g_dcs[i].buf) {
            g_dcs[i].buf = calloc((size_t)g_dcs[i].w * g_dcs[i].h, 1);
            if (g_dcs[i].buf && g_dcs[i].is_printer) memset(g_dcs[i].buf, 255, (size_t)g_dcs[i].w * g_dcs[i].h);
        }
        s.px = g_dcs[i].buf; s.w = g_dcs[i].w; s.h = g_dcs[i].h;
    }
    return s;
}
/* dc_pixels kept for the single-surface writers (PatBlt fills) */
static uint8_t *dc_pixels(uint16_t hdc) {
    return dc_surface(hdc).px;
}

/* FillRect(hBrush@0, lprc@2/4, hDC@6) → int; purge 8. A USER entry point in
 * Win16 — the engine's generic control-background fill (seg080_1821
 * pushes the brush, the rect, then si = the DC). Measured at the call:
 * 0x02FD (the white stock brush) at 0 and the DC (1, 3, 5) at 6. The
 * old order had them swapped: the fill looked for a DC called 0x02FD,
 * found no surface, and every FillRect of the engine's drew nothing. */
void gdi_fillrect(CPU *cpu) {
    uint16_t hdc = a16(cpu, 6), rseg = a16(cpu, 4), roff = a16(cpu, 2);
    int color = brush_index_in(dc_pal(dc_index(hdc)), a16(cpu, 0));
    struct gsurf D = dc_surface(hdc);
    if (color >= 0 && D.px && rseg) {
        int l = (int16_t)mem_read16(cpu, rseg, roff), t = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 2));
        int r = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 4)), b = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 6));
        dc_to_device(hdc, &l, &t); dc_to_device(hdc, &r, &b);
        if (l < 0) l = 0; if (t < 0) t = 0;
        if (r > D.w) r = D.w; if (b > D.h) b = D.h;
        if (!dc_clip_rect(hdc, &l, &t, &r, &b)) { ret16(cpu, 1, 8); return; }   /* outside the DC's clip */
        for (int y = t; y < b; y++)
            if (r > l) memset(D.px + (size_t)y * D.w + l, color, (size_t)(r - l));
    }
    ret16(cpu, 1, 8);
}

/* ScrollDC(hDC@18, dx@16, dy@14, lprcScroll@12/10, lprcClip@8/6,
 * hrgnUpdate@4, lprcUpdate@2/0) → TRUE; purge 20 (OWL's TWindow scroll,
 * seg080_1E38: the rectangles are pushed as far pointers, the DC last).
 * The bits inside the scroll rectangle — the whole DC when it is NULL —
 * move by (dx, dy), clipped by lprcClip and the DC's own clip, in logical
 * units taken to device ones; the uncovered part is left as it stands and
 * its bounding rectangle, in device units, goes to lprcUpdate — empty when
 * nothing was uncovered. */
void USER_SCROLLDC(CPU *cpu) {
    uint16_t hdc = a16(cpu, 18);
    int dx = (int16_t)a16(cpu, 16), dy = (int16_t)a16(cpu, 14);
    uint16_t rs_seg = a16(cpu, 12), rs_off = a16(cpu, 10);
    uint16_t rc_seg = a16(cpu, 8), rc_off = a16(cpu, 6);
    uint16_t ru_seg = a16(cpu, 2), ru_off = a16(cpu, 0);
    struct gsurf S = dc_surface(hdc);
    if (!S.px) { ret16(cpu, 0, 20); return; }
    int l = 0, t = 0, r = S.w, b = S.h;
    if (rs_seg) {
        l = (int16_t)mem_read16(cpu, rs_seg, rs_off); t = (int16_t)mem_read16(cpu, rs_seg, (uint16_t)(rs_off + 2));
        r = (int16_t)mem_read16(cpu, rs_seg, (uint16_t)(rs_off + 4)); b = (int16_t)mem_read16(cpu, rs_seg, (uint16_t)(rs_off + 6));
        dc_to_device(hdc, &l, &t); dc_to_device(hdc, &r, &b);
    }
    if (rc_seg) {
        int cl = (int16_t)mem_read16(cpu, rc_seg, rc_off), ct = (int16_t)mem_read16(cpu, rc_seg, (uint16_t)(rc_off + 2));
        int cr = (int16_t)mem_read16(cpu, rc_seg, (uint16_t)(rc_off + 4)), cb = (int16_t)mem_read16(cpu, rc_seg, (uint16_t)(rc_off + 6));
        dc_to_device(hdc, &cl, &ct); dc_to_device(hdc, &cr, &cb);
        if (cl > l) l = cl; if (ct > t) t = ct; if (cr < r) r = cr; if (cb < b) b = cb;
    }
    if (l < 0) l = 0; if (t < 0) t = 0; if (r > S.w) r = S.w; if (b > S.h) b = S.h;
    dc_clip_rect(hdc, &l, &t, &r, &b);
    /* the part of the scroll rectangle the move lands in: its source is that shifted back */
    int dl = l + dx, dt = t + dy, dr = r + dx, db = b + dy;
    if (dl < l) dl = l; if (dt < t) dt = t; if (dr > r) dr = r; if (db > b) db = b;
    for (int y = dy > 0 ? db - 1 : dt; dy > 0 ? y >= dt : y < db; y += dy > 0 ? -1 : 1) {
        int sx = dx > 0 ? dr - 1 : dl, ex = dx > 0 ? dl : dr - 1;   /* away from the side the copy fills */
        for (int x = sx; dx > 0 ? x >= ex : x <= ex; x += dx > 0 ? -1 : 1)
            S.px[(size_t)y * S.w + x] = S.px[(size_t)(y - dy) * S.w + (x - dx)];
    }
    if (ru_seg) {                                      /* the uncovered region's bounds: the band the move left behind */
        int ul = l, ut = t, ur = r, ub = b;             /* both axes moved: an L of a band each way, whose bounds are the whole rectangle */
        if (!dx && !dy) { ul = ut = ur = ub = 0; }
        else if (!dx) { if (dy > 0) { ub = t + dy; if (ub > b) ub = b; } else { ut = b + dy; if (ut < t) ut = t; } }   /* the band at the top, or the bottom */
        else if (!dy) { if (dx > 0) { ur = l + dx; if (ur > r) ur = r; } else { ul = r + dx; if (ul < l) ul = l; } }   /* the band at the left, or the right */
        if (ur <= ul || ub <= ut) { ul = ut = ur = ub = 0; }
        mem_write16(cpu, ru_seg, ru_off, (uint16_t)ul); mem_write16(cpu, ru_seg, (uint16_t)(ru_off + 2), (uint16_t)ut);
        mem_write16(cpu, ru_seg, (uint16_t)(ru_off + 4), (uint16_t)ur); mem_write16(cpu, ru_seg, (uint16_t)(ru_off + 6), (uint16_t)ub);
    }
    ret16(cpu, 1, 20);
}
/* ── The shared DIB decoder ──
 * Flat-addressed (sel_base) so >64 KB DIBs don't wrap the 16-bit offsets,
 * clipped to both the DIB and the destination surface, with the source
 * rect mapped onto the dest rect 1:1 (a stretched blit needs the scale
 * factors — not seen yet). bpp: 8 = the palette-index copy, 1 = the mask
 * bits expanded 0/1, 4/24 = mapped through the realized palette (g_pal). */
struct gdib { int w, h, bpp, bottom_up, pal_n; uint8_t pal[256*3]; };

static uint8_t *gflat(CPU *cpu, uint16_t seg, uint32_t off) {
    uint32_t base = cpu->sel_base[seg];
    uint32_t a = base + off;
    if (a >= cpu->mem_size) return NULL;
    return cpu->mem + a;
}

static int dib_decode_header(CPU *cpu, uint16_t biseg, uint16_t bioff, struct gdib *D) {
    memset(D, 0, sizeof *D);
    uint8_t *h = gflat(cpu, biseg, bioff);
    if (!h) return -1;
    uint32_t size = h[0] | (h[1] << 8) | (h[2] << 16) | (h[3] << 24);
    if (size < 40) return -1;
    D->w = h[4] | (h[5] << 8) | (h[6] << 16) | (h[7] << 24);
    int32_t hh = h[8] | (h[9] << 8) | (h[10] << 16) | (h[11] << 24);
    D->bottom_up = hh >= 0;
    D->h = D->bottom_up ? hh : -hh;
    D->bpp = h[14] | (h[15] << 8);
    uint32_t clrused = h[32] | (h[33] << 8) | (h[34] << 16) | (h[35] << 24);
    if (D->w <= 0 || D->h <= 0 || D->bpp == 0) return -1;
    unsigned n = clrused ? clrused : (D->bpp <= 8 ? (1u << D->bpp) : 0);
    if (n > 256) n = 256;
    D->pal_n = (int)n;
    uint8_t *pal = h + 40;
    for (unsigned i = 0; i < n; i++) {   /* RGBQUAD: B,G,R,0 */
        D->pal[i*3+0] = pal[i*4+2];
        D->pal[i*3+1] = pal[i*4+1];
        D->pal[i*3+2] = pal[i*4+0];
    }
    return 0;
}

static int dib_stride(const struct gdib *D) { return (D->w * D->bpp + 31) / 32 * 4; }

/* nearest realized-palette (g_pal, BGRA) index for an RGB triple */
static uint8_t dib_nearest(const uint8_t *pal, int R, int G, int B) {
    uint8_t best_i = 0;
    unsigned best = 0xFFFFFFFFu;
    for (unsigned i = 0; i < 256; i++) {
        int dr = (int)pal[i*4+2] - R, dg = (int)pal[i*4+1] - G, db = (int)pal[i*4+0] - B;
        unsigned d = (unsigned)(dr*dr + dg*dg + db*db);
        if (d < best) { best = d; best_i = (uint8_t)i; }
    }
    return best_i;
}

/* InvertRect(hdc@0, lpRect@2/4) — every pixel of the rect to its inverse
 * color. The caret the engine blinks is drawn this way; on the frame's
 * surface the native input keeps the rect: the text-input system places
 * its candidates at the caret. */
void gdi_invertrect(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0), rseg = a16(cpu, 4), roff = a16(cpu, 2);
    struct gsurf D = dc_surface(hdc);
    if (D.px && rseg) {
        int l = (int16_t)mem_read16(cpu, rseg, roff), t = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 2));
        int r = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 4)), b = (int16_t)mem_read16(cpu, rseg, (uint16_t)(roff + 6));
        dc_to_device(hdc, &l, &t); dc_to_device(hdc, &r, &b);
        if (l < 0) l = 0; if (t < 0) t = 0;
        if (r > D.w) r = D.w; if (b > D.h) b = D.h;
        if (r > l && b > t) {
            extern uint8_t g_pal[256 * 4];
            uint8_t inv[256];
            for (unsigned i = 0; i < 256; i++)
                inv[i] = dib_nearest(g_pal, 255 - g_pal[i * 4 + 2], 255 - g_pal[i * 4 + 1], 255 - g_pal[i * 4]);
            for (int y = t; y < b; y++)
                for (int x = l; x < r; x++)
                    D.px[(size_t)y * D.w + x] = inv[D.px[(size_t)y * D.w + x]];
            if (dc_is_screen(hdc)) {           /* the frame's surface */
                extern void hal_caret_seen(int x, int y, int w, int h);
                hal_caret_seen(l, t, r - l, b - t);
            }
        }
    }
    ret16(cpu, 1, 6);
}

/* one DIB pixel at (x, row) — 8-bpp = the index; 1-bpp = the bit expanded;
 * 4/24-bpp = mapped to the nearest realized-palette entry */
static uint8_t dib_pixel(const struct gdib *D, uint8_t *bits, int x, int row, const uint8_t *pal) {
    int drow = D->bottom_up ? (D->h - 1 - row) : row;
    uint8_t *p = bits + (size_t)drow * dib_stride(D);
    switch (D->bpp) {
    case 8: return p[x];
    case 1: return (p[x >> 3] >> (7 - (x & 7))) & 1;
    case 4: {
        uint8_t b = p[x >> 1];
        uint8_t v = (x & 1) ? (b & 0x0F) : (b >> 4);
        if (v >= (unsigned)D->pal_n) return 0;
        {
            int R = D->pal[v*3+0], G = D->pal[v*3+1], B = D->pal[v*3+2];
            return dib_nearest(pal, R, G, B);
        }
    }
    case 24: {
        int B = p[x*3+0], G = p[x*3+1], R = p[x*3+2];
        return dib_nearest(pal, R, G, B);
    }
    default: return 0;
    }
}

/* blit the DIB region [sx, sy, dw, dh] onto the surface at (dx, dy), 1:1,
 * both rects clipped; returns the rows drawn */
static int dib_blit(struct gsurf *D, int dx, int dy, int dw, int dh,
                    const struct gdib *S, uint8_t *bits, int sx, int sy, const int *clip, const uint8_t *pal) {
    /* clip: the destination DC's clip rectangle (l, t, r, b in device units), or NULL */
    if (!D->px || !bits) return 0;
    int rows = 0;
    for (int r = 0; r < dh; r++) {
        int drow = dy + r;
        if (drow < 0 || drow >= D->h) continue;
        if (clip && (drow < clip[1] || drow >= clip[3])) continue;
        int srow = sy + r;
        if (srow < 0 || srow >= S->h) continue;
        for (int c = 0; c < dw; c++) {
            int dcol = dx + c;
            if (dcol < 0 || dcol >= D->w) continue;
            if (clip && (dcol < clip[0] || dcol >= clip[2])) continue;
            int scol = sx + c;
            if (scol < 0 || scol >= S->w) continue;
            D->px[(size_t)drow * D->w + dcol] = dib_pixel(S, bits, scol, srow, pal);
        }
        rows++;
    }
    return rows;
}

/* ── Bitmap management ──
 * Typed handle ranges (SELECTOBJECT must not confuse a pen handle with a
 * bitmap — advisory: seg094:1519 selects pens into DCs):
 *   bitmaps 0x0100+idx, brushes 0x0200+idx, pens 0x0300+idx,
 *   fonts 0x0400, palettes 0x0500, regions 0x0600. */
#define HBMP(i)   ((uint16_t)(0x0100u + (uint16_t)(i)))
#define HBRUSH_H(i) ((uint16_t)(0x0200u + (uint16_t)(i)))
#define HPEN_H(i) ((uint16_t)(0x0300u + (uint16_t)(i)))
#define BMPIDX(h) ((h) & 0xFFu)

/* Device-dependent bitmaps are stored one byte per pixel. Their rows arrive
 * WORD-aligned and packed (1-bpp = the sprite masks, 4-bpp = 16-color art),
 * so they are unpacked on the way in and packed on the way out. (A flat
 * byte copy once read a mask's packed rows as pixels: eight set bits became
 * eight white pixels and the mask whited out its whole sprite rectangle.) */
static int ddb_stride(int w, int bpp) { return ((w * bpp + 15) >> 4) << 1; }
static void bmp_unpack(uint8_t *dst, int w, int h, int bpp, const uint8_t *src) {
    int stride = ddb_stride(w, bpp);
    for (int y = 0; y < h; y++)
        for (int x = 0; x < w; x++) {
            uint8_t v;
            if (bpp == 1) v = (src[(size_t)y * stride + (x >> 3)] >> (7 - (x & 7))) & 1;
            else if (bpp == 4) { uint8_t b = src[(size_t)y * stride + (x >> 1)]; v = (x & 1) ? (b & 0x0F) : (b >> 4); }
            else v = src[(size_t)y * stride + x];
            dst[(size_t)y * w + x] = v;
        }
}
static void bmp_pack(const uint8_t *src, int w, int h, int bpp, uint8_t *dst) {
    int stride = ddb_stride(w, bpp);
    memset(dst, 0, (size_t)stride * h);
    for (int y = 0; y < h; y++)
        for (int x = 0; x < w; x++) {
            uint8_t v = src[(size_t)y * w + x];
            if (bpp == 1) dst[(size_t)y * stride + (x >> 3)] |= (uint8_t)((v & 1) << (7 - (x & 7)));
            else if (bpp == 4) dst[(size_t)y * stride + (x >> 1)] |= (uint8_t)((x & 1) ? (v << 4) : (v >> 4));
            else dst[(size_t)y * stride + x] = v;
        }
}
/* refresh a bitmap's pixels from its backing store (CreateBitmap's lpBits, or
 * a block the engine keeps decoding into after the call) */
static void bmp_seed(int bi, const uint8_t *src) {
    if (g_bmps[bi].bpp < 8) bmp_unpack(g_bmps[bi].bits, g_bmps[bi].w, g_bmps[bi].h, g_bmps[bi].bpp, src);
    else memcpy(g_bmps[bi].bits, src, (size_t)g_bmps[bi].w * g_bmps[bi].h);
}
void GDI_CREATEBITMAP(CPU *cpu) {   /* (lpBits@0/2, bpp@4, planes@6, h@8, w@10) */
    int w = (int16_t)a16(cpu, 10), h = (int16_t)a16(cpu, 8);
    uint16_t boff = a16(cpu, 0), bseg = a16(cpu, 2);
    uint8_t bpp = (uint8_t)a16(cpu, 4);
    if (w < 1 || h < 1 || w > 4096 || h > 4096) { ret16(cpu, 0, 12); return; }
    bmp_ensure_default();
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] GDI_CREATEBITMAP EXHAUSTED\n"); ret16(cpu, 0, 12); return; }
    g_bmps[idx - 1].w = w; g_bmps[idx - 1].h = h;
    g_bmps[idx - 1].bpp = bpp ? bpp : 8;   /* 1 = the sprite masks */
    g_bmps[idx - 1].bits = calloc((size_t)w * h, 1);
    g_bmps[idx - 1].pal = NULL;
    g_bmps[idx - 1].pal = NULL;
    fprintf(stderr, "[bmp] CreateBitmap idx=%d %dx%d bpp=%u bits=%04X:%04X\n",
            idx, w, h, g_bmps[idx - 1].bpp, bseg, boff);
    if (bseg)   /* CreateBitmap: seed the surface from lpvBits — FLAT
                 * addressing: 640x102 = 65280 bytes at boff 0xB190 wraps
                 * a 16-bit offset 69% in; mem_read8(seg, off+i) then
                 * reads the wrong address and the sprite seeds with
                 * garbage. gflat()+i matches the DIB path.
                 *
                 * LIVE VIEW (the cel-decompressor fix): the engine
                 * DECOMPRESSES into the guest block AFTER CreateBitmap
                 * (the census proved the stash blocks fill while the
                 * DC32 cel buffers stayed zero — the one-time seed went
                 * stale). Record the backing store; BITBLT re-seeds the
                 * host copy from guest memory before each blit so the
                 * freshest decoded pixels are what reaches the screen. */
    {
        g_bmps[idx - 1].lv_seg = bseg;
        g_bmps[idx - 1].lv_off = boff;
        g_bmps[idx - 1].live = 1;
        uint8_t *src = gflat(cpu, bseg, boff);
        if (src) bmp_seed(idx - 1, src);
    }
    ret16(cpu, HBMP(idx), 12);
}
extern CPU *hal_cpu(void);
void GDI_CREATECOMPATIBLEBITMAP(CPU *cpu) { /* (hdc@4, w@2, h@0) */
    int w = (int16_t)a16(cpu, 2), h = (int16_t)a16(cpu, 0);
    if (w < 1 || h < 1 || w > 4096 || h > 4096) { ret16(cpu, 0, 6); return; }
    bmp_ensure_default();
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] GDI_CREATECOMPATIBLEBITMAP EXHAUSTED\n"); ret16(cpu, 0, 6); return; }
    g_bmps[idx - 1].w = w; g_bmps[idx - 1].h = h;
    /* THE DIB-SECTION FIX: allocate from the GUEST HEAP (the same
     * memory the engine's decompressor writes) instead of calloc.
     * The engine writes decoded pixels into its guest blocks; the
     * blit reads from this buffer; when they share the memory space,
     * the decoded content reaches the screen without any bridge.
     * This mirrors the stock GlobalAlloc's heap layout exactly. */
    {
        /* the DIB-section fix (the guest-heap allocation) = IMPLEMENTED
         * but DISABLED: the 640x455 x3 = 873KB from the guest heap
         * disrupts the engine's memory layout (the early exit). The
         * heap budget needs enlargement before enabling. See the
         * guest-heap block below for the code. */
        g_bmps[idx - 1].bits = calloc((size_t)w * h, 1);
    }
    g_bmps[idx - 1].pal = NULL;
    ret16(cpu, HBMP(idx), 6);
}
void GDI_DELETEOBJECT(CPU *cpu) {
    uint16_t h = a16(cpu, 0);
    uint16_t range = h & 0xFF00u, i = h & 0xFFu;
    if (range == PAL_BASE) {                   /* a palette: its slot is free again, and no DC holds it */
        if (i < MAXPAL && g_hpals[i].used) {
            g_hpals[i].used = 0;
            for (int k = 0; k <= MAXDC; k++) if (g_dc_pal[k] == h) g_dc_pal[k] = 0;
            ret16(cpu, 1, 2);
        } else ret16(cpu, 0, 2);
        return;
    }
    if (range == 0x0400u) {                   /* a font from CreateFontIndirect */
        int fi = (int)i - 1;
        if (fi >= 0 && fi < MAXFNT) g_fnts[fi].used = 0;
        ret16(cpu, 1, 2);
        return;
    }
    if (range == 0x0600u) {                   /* a region: its slot is free again */
        int ri = rgn_index(h);
        if (ri < 0) { ret16(cpu, 0, 2); return; }
        g_rgn[ri].used = 0;
        ret16(cpu, 1, 2);
        return;
    }
    bmp_ensure_default();
    /* The strip path releases its per-draw memory DC by passing the DC
     * handle itself to DeleteObject (seg080_3381: `push si; call
     * DeleteObject`, si = CreateCompatibleDC's result). Recycle such a DC
     * instead of letting the numbers climb forever. Only a DC left on its
     * default bitmap qualifies: a DC still holding a cached strip bitmap
     * must stay alive with it. */
    if (h >= 1 && h <= MAXDC && h < HBMP(2) && h != 5
        && g_dcs[h - 1].used && !g_dcs[h - 1].is_screen
        && g_dcs[h - 1].cur_bmp == 0) {
        if (g_dcs[h - 1].buf) { free(g_dcs[h - 1].buf); g_dcs[h - 1].buf = NULL; }
        g_dcs[h - 1].used = 0;
        ret16(cpu, 1, 2);
        return;
    }
    if (range == 0x0100u && i == 1) { ret16(cpu, 0, 2); return; }   /* the stock default */
    if (range == 0x0100u && i >= 2 && i <= MAXOBJ && g_bmps[i - 1].used) {
        /* Win16 semantics: an object still selected into a DC cannot be
         * deleted — the call fails and the slot stays live. The engine
         * reselects the DC's default bitmap first (seg080_333F), so a
         * refusal here is a genuine misuse, not the normal path. */
        for (unsigned d = 0; d < MAXDC; d++) {
            if (g_dcs[d].used && g_dcs[d].cur_bmp == (int)(i - 1)) {
                fprintf(stderr, "[gdi16] DeleteObject bmp#%d REFUSED (selected in DC%u)\n",
                        i - 1, d + 1);
                ret16(cpu, 0, 2);
                return;
            }
        }
        free(g_bmps[i - 1].bits);
        memset(&g_bmps[i - 1], 0, sizeof g_bmps[i - 1]);
    } else if (range == 0x0200u && i >= 1 && i <= MAXOBJ) {
        memset(&g_brushes[i - 1], 0, sizeof g_brushes[i - 1]);
    } else if (range == 0x0300u && i >= 1 && i <= MAXOBJ) {
        memset(&g_pens[i - 1], 0, sizeof g_pens[i - 1]);
    }
    ret16(cpu, 1, 2);
}

/* ── Brushes and pens ── typed ranges: brushes 0x0200+idx, pens 0x0300+idx
 * (the stock's win32_backend note: this engine THROWS on a null GDI handle,
 * so exhaustion must never masquerade as success — and an exhausted
 * obj_alloc returning 0 must not write g_brushes[-1]) */
void GDI_CREATESOLIDBRUSH(CPU *cpu) {       /* (colorref@0) */
    int idx = obj_alloc(g_brushes, sizeof g_brushes[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreateSolidBrush EXHAUSTED\n"); ret16(cpu, 0, 4); return; }
    g_brushes[idx - 1].color = a32(cpu, 0);
    ret16(cpu, HBRUSH_H(idx), 4);
}
void GDI_CREATEPEN(CPU *cpu) {              /* (style@4, width@2, color@0) */
    int idx = obj_alloc(g_pens, sizeof g_pens[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreatePen EXHAUSTED\n"); ret16(cpu, 0, 8); return; }
    g_pens[idx - 1].color = a32(cpu, 0);
    g_pens[idx - 1].style = a16(cpu, 4);
    ret16(cpu, HPEN_H(idx), 8);
}

/* ── Select object ── */
void GDI_SELECTOBJECT(CPU *cpu) {           /* (hdc@2, hobj@0) → previous */
    uint16_t hdc = a16(cpu, 2), hobj = a16(cpu, 0);
    int di = dc_index(hdc);
    if ((hobj & 0xFF00u) == 0x0400u) {        /* a font */
        int fi = (int)(hobj & 0xFFu) - 1;
        if (di >= 0 && fi >= 0 && fi < MAXFNT && g_fnts[fi].used) {
            int prev = g_dcs[di].cur_font;
            g_dcs[di].cur_font = fi;
            { static int log = -1;             /* RECOMP_LOG_MSG: the font a DC is given */
              if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
              if (log) fprintf(stderr, "[sel] DC%u <- font %04X\n", hdc, hobj); }
            ret16(cpu, (uint16_t)(prev >= 0 ? HFNT(prev + 1) : 0), 4);
            return;
        }
    }
    if (di >= 0 && (hobj & 0xFF00u) == 0x0200u) {        /* a brush */
        brushes_ensure_stock();
        int bi = (int)(hobj & 0xFFu) - 1;
        if (bi >= 0 && bi < MAXOBJ && g_brushes[bi].used) {
            int prev = g_dcs[di].cur_brush;
            g_dcs[di].cur_brush = bi;
            ret16(cpu, (uint16_t)(prev >= 0 ? HBRUSH_H(prev + 1) : HBRUSH_H(STOCK_WHITE_SLOT + 1)), 4);
            return;
        }
    }
    bmp_ensure_default();
    if (di >= 0 && (hobj & 0xFF00u) == 0x0100u) {   /* bitmaps only */
        uint16_t i = BMPIDX(hobj);
        if (i >= 1 && i <= MAXOBJ && g_bmps[i - 1].used) {
            int prev = g_dcs[di].cur_bmp;
            g_dcs[di].cur_bmp = i - 1;
            if (i > 1)
                fprintf(stderr, "[sel] DC%u <- bmp %d (%dx%d live=%u)\n",
                        hdc, i, g_bmps[i - 1].w, g_bmps[i - 1].h,
                        g_bmps[i - 1].live);
            /* the previous object: a real bitmap, or the stock default
             * (slot 0) — the handle the engine reselects to release the
             * strip for deletion */
            ret16(cpu, (uint16_t)(prev >= 0 ? HBMP(prev + 1) : HBMP(1)), 4);
            return;
        }
    }
    /* brushes/pens/fonts: accepted, tracked nowhere yet — success, no prev */
    ret16(cpu, 0, 4);
}

/* ── GetStockObject ── */
/* GetStockObject(index@0) → handle; purge 2. The engine asks for
 * WHITE_BRUSH(0), BLACK_BRUSH(4), NULL_BRUSH(5) and the fixed fonts
 * (14, 15). The brushes get their reserved typed handles; anything else
 * gets a non-zero handle the shim does not otherwise track. */
void GDI_GETSTOCKOBJECT(CPU *cpu) {
    brushes_ensure_stock();
    switch (a16(cpu, 0)) {
        case 0: ret16(cpu, HBRUSH_H(STOCK_WHITE_SLOT + 1), 2); return;   /* WHITE_BRUSH */
        case 4: ret16(cpu, HBRUSH_H(STOCK_BLACK_SLOT + 1), 2); return;   /* BLACK_BRUSH */
        case 5: ret16(cpu, HBRUSH_H(STOCK_NULL_SLOT + 1), 2); return;    /* NULL_BRUSH */
        default: ret16(cpu, 1, 2); return;
    }
}

/* ── Color/attribute setters ── */
/* SetBkColor(hdc@4, colorref@2/0) → previous COLORREF in DX:AX; purge 6.
 * SetTextColor(hdc@4, colorref@2/0) → previous; purge 6. Stored per DC:
 * the color→monochrome blit rule (a color pixel equal to the destination
 * DC's background color maps to 0) and the text color both read them. */
static void gdi_set_color(CPU *cpu, int text) {
    uint16_t hdc = a16(cpu, 4);
    uint32_t c = a32(cpu, 0), old = 0;
    int di = dc_index(hdc);
    if (di >= 0) {
        uint32_t *slot = text ? &g_dcs[di].txt_color : &g_dcs[di].bk_color;
        old = *slot; *slot = c;
        if (text) g_dcs[di].txt_set = 1; else g_dcs[di].bk_set = 1;
    }
    cpu->dx = (uint16_t)(old >> 16);
    ret16(cpu, (uint16_t)old, 6);
}
void GDI_SETBKCOLOR(CPU *cpu) { gdi_set_color(cpu, 0); }
void GDI_SETTEXTCOLOR(CPU *cpu) { gdi_set_color(cpu, 1); }
/* SetBkMode(hdc@2, mode@0) → previous mode; purge 4. 1 = TRANSPARENT,
 * 2 = OPAQUE (TextOut fills its background rectangle first). */
void GDI_SETBKMODE(CPU *cpu) {
    int di = dc_index(a16(cpu, 2));
    uint16_t old = 1;
    if (di >= 0) { old = g_dcs[di].bk_mode; g_dcs[di].bk_mode = a16(cpu, 0); }
    ret16(cpu, old, 4);
}
void GDI_SETSTRETCHBLTMODE(CPU *cpu) { ret16(cpu, 1, 4); }

/* ── GetDeviceCaps ── */
/* what the printer answers GetDeviceCaps with: a 300-dpi raster printer of
 * 256 colours on US Letter, no unprintable margin, no banding */
static int printer_cap(int cap) {
    switch (cap) {
    case 2:   return 2;          /* TECHNOLOGY: DT_RASPRINTER */
    case 4:   return 2159;       /* HORZSIZE, mm */
    case 6:   return 2794;       /* VERTSIZE, mm */
    case 8:   return PRINT_W;    /* HORZRES */
    case 10:  return PRINT_H;    /* VERTRES */
    case 12:  return 8;          /* BITSPIXEL */
    case 14:  return 1;          /* PLANES */
    case 16:  return -1;         /* NUMBRUSHES: as many as needed */
    case 18:  return 8;          /* NUMPENS */
    case 22:  return 1;          /* NUMFONTS */
    case 24:  return 256;        /* NUMCOLORS: the colour table's size */
    case 28: case 30: case 32: return -1;   /* CURVECAPS, LINECAPS, POLYGONALCAPS: all */
    case 34:  return 0x7C31;     /* TEXTCAPS: character output, any escapement, GDI does the alphabets */
    case 36:  return 1;          /* CLIPCAPS: CP_RECTANGLE */
    case 38:  return 0x2819;     /* RASTERCAPS: BitBlt, StretchBlt, DIBs; no RC_BANDING */
    case 40: case 42: case 44: return PRINT_DPI;   /* ASPECTX, ASPECTXY, ASPECTY */
    case 88: case 90: return PRINT_DPI;           /* LOGPIXELSX, LOGPIXELSY */
    case 104: return 256;        /* SIZEPALETTE */
    case 106: return 0;          /* NUMRESERVED */
    case 108: return 24;         /* COLORRES */
    case 110: return PRINT_W;    /* PHYSICALWIDTH */
    case 111: return PRINT_H;    /* PHYSICALHEIGHT */
    case 112: case 113: return 0;  /* PHYSICALOFFSETX, PHYSICALOFFSETY */
    case 114: case 115: return 0;  /* SCALINGFACTORX, SCALINGFACTORY */
    default:  return 0;
    }
}
void GDI_GETDEVICECAPS(CPU *cpu) {           /* (nIndex@0, hDC@2) */
    uint16_t cap = a16(cpu, 0);
    int di = dc_index(a16(cpu, 2));
    if (di >= 0 && g_dcs[di].is_printer) { ret16(cpu, (uint16_t)printer_cap(cap), 4); return; }
    /* HORZRES=8 → 640, VERTRES=10 → 460, BITSPIXEL=12 → 8, PLANES=14 → 1 */
    switch (cap) {
        case 8: ret16(cpu, 640, 4); break;
        case 10: ret16(cpu, 460, 4); break;
        case 12: ret16(cpu, 8, 4); break;
        case 14: ret16(cpu, 1, 4); break;
        default: ret16(cpu, 0, 4);
    }
}

/* ── Shared blit helpers: the live-view re-seed and the source-bpp
 * test, used by BitBlt AND StretchBlt (a stale copy would fill the
 * stage present with creation-time intro pixels; the 1-bpp mask
 * expansion is what the SRCAND/SRCPAINT sprite path relies on). ── */
static void blt_seed_live(CPU *cpu) {
    for (int bi = 0; bi < MAXOBJ; bi++) {
        if (!g_bmps[bi].used || !g_bmps[bi].live) continue;
        uint8_t *src = gflat(cpu, g_bmps[bi].lv_seg, g_bmps[bi].lv_off);
        int n = g_bmps[bi].w * g_bmps[bi].h;
        if (!src || n <= 0) continue;
        if (g_bmps[bi].bpp < 8) bmp_seed(bi, src);       /* packed rows: always re-read */
        else if (memcmp(g_bmps[bi].bits, src, (size_t)n) != 0)
            memcpy(g_bmps[bi].bits, src, (size_t)n);
    }
}

/* the palette index a DC's brush paints with; -1 = it paints nothing (hollow) */
static int dc_brush_index(int di) {
    if (di < 0 || g_dcs[di].cur_brush < 0) return 0xFF;      /* default: the white stock brush */
    return brush_index_in(dc_pal(di), HBRUSH_H(g_dcs[di].cur_brush + 1));
}
/* Color → monochrome blits turn the source DC's background color into white
 * (1) and every other color into black; an unset background is white. */
static uint8_t dc_bk_index(uint16_t hdc) {
    int i = dc_index(hdc);
    if (i >= 0 && g_dcs[i].bk_set) return (uint8_t)colorref_to_index_in(dc_pal(i), g_dcs[i].bk_color);
    return 0xFF;
}
/* A raster op by its 8-bit index — bits 16–23 of the DWORD the API takes
 * (SRCCOPY is 0xCC0020). The index is a truth table whose bit number is
 * written D S P with D the LEAST significant: bit (P<<2 | S<<1 | D) gives the
 * result for that (dest, src, pattern) triple — so 0xEE (SRCPAINT) is dest OR
 * source, and only the PAT ops read the pattern. (Read the bits the other way
 * round and SRCPAINT becomes "source OR pattern": a white brush then bleeds
 * through every transparent pixel of a masked sprite.) The pattern is the
 * destination DC's solid brush; with a hollow brush any op that reads the
 * pattern leaves the destination alone. */
static int rop_needs_pattern(uint32_t code) {
    for (unsigned bit = 0; bit < 4; bit++)
        if (((code >> bit) & 1u) != ((code >> (bit | 4u)) & 1u)) return 1;
    return 0;
}
static uint8_t rop3(uint32_t code, uint8_t d, uint8_t s, int p) {
    if (p < 0) return rop_needs_pattern(code) ? d : rop3(code, d, s, 0);
    uint8_t r = 0;
    for (int b = 0; b < 8; b++) {
        unsigned bit = ((((unsigned)p >> b) & 1u) << 2) | ((((unsigned)s >> b) & 1u) << 1) | ((unsigned)(d >> b) & 1u);
        r |= (uint8_t)(((code >> bit) & 1u) << b);
    }
    return r;
}
#define ROP_LEAVE 0x100u              /* an op with no known meaning: the pixel stays */
/* the 8-bit op index of the DWORD an API was handed. A bare low word (no
 * index in bits 16–23) is mapped through the Win16 constants' low words. */
static uint32_t rop_index(uint32_t rop) {
    if (rop >> 16) return (rop >> 16) & 0xFFu;
    switch (rop & 0xFFFFu) {
    case 0x0020u: case 0x0022u: return 0xCCu;      /* SRCCOPY */
    case 0x0086u: return 0xEEu;                    /* SRCPAINT */
    case 0x00C6u: return 0x88u;                    /* SRCAND */
    case 0x0046u: return 0x66u;                    /* SRCINVERT */
    case 0x0328u: case 0x0044u: return 0x44u;      /* SRCERASE */
    case 0x0008u: case 0x0033u: return 0x33u;      /* NOTSRCCOPY */
    case 0x00A6u: case 0x0011u: return 0x11u;      /* NOTSRCERASE */
    case 0x00CAu: case 0x00C0u: return 0xC0u;      /* MERGECOPY */
    case 0x0226u: case 0x00BBu: return 0xBBu;      /* MERGEPAINT */
    case 0x0021u: case 0x00F0u: return 0xF0u;      /* PATCOPY */
    case 0x0A09u: case 0x00FBu: return 0xFBu;      /* PATPAINT */
    case 0x0049u: case 0x005Au: return 0x5Au;      /* PATINVERT */
    case 0x0009u: case 0x0055u: return 0x55u;      /* DSTINVERT */
    case 0x0042u: return 0x00u;                    /* BLACKNESS */
    case 0x0062u: case 0x00FFu: return 0xFFu;      /* WHITENESS */
    default: return ROP_LEAVE;
    }
}
static int blt_src_mono(uint16_t src_dc) {
    int i = dc_index(src_dc);
    if (i >= 0 && g_dcs[i].cur_bmp >= 1 && g_bmps[g_dcs[i].cur_bmp].used)
        return (g_bmps[g_dcs[i].cur_bmp].bpp == 1);
    return 0;
}

/* ── The critical blit: BitBlt (src dc, src x/y, w, h, dst dc, dst x/y, rop) ──
 * purges 20 bytes: dstX@0, dstY@2, w@4, h@6, srcDC@8, srcX@10, srcY@12,
 * rop@16. The engine blits its offscreen buffer to the screen DC. */
void GDI_BITBLT(CPU *cpu) {
    /* Borland far-pascal: the FIRST arg sits at the HIGHEST offset (the
     * stock's SetDIBitsToDevice reads ghdc=a16(26) of 28; BitBlt = 10
     * words: hdcDst@18 x@16 y@14 w@12 h@10 hdcSrc@8 xSrc@6 ySrc@4
     * rop@2:0 — the guest's blit pushes rop last (a16(0)=0x20, the
     * 0xCC0020 SRCCOPY low word, measured at seg080_1ECE). */
    uint16_t dst_dc = a16(cpu, 18);
    int dx = (int16_t)a16(cpu, 16), dy = (int16_t)a16(cpu, 14);
    uint16_t w = a16(cpu, 12), h = a16(cpu, 10);
    uint16_t src_dc = a16(cpu, 8);
    int sx = (int16_t)a16(cpu, 6), sy = (int16_t)a16(cpu, 4);
    uint32_t rop = ((uint32_t)a16(cpu, 2) << 16) | (uint32_t)a16(cpu, 0);
    struct gsurf D = dc_surface(dst_dc), S = dc_surface(src_dc);
    blt_seed_live(cpu);
        { int cl, ct, cr, cb, oc = dc_clip(dst_dc, &cl, &ct, &cr, &cb);
        fprintf(stderr, "[pres] t=%u %04X->%04X d=(%d,%d) %dx%d rop=%06lX clip=%d(%d,%d,%d,%d) org=(%d,%d)\n", (unsigned)hal_timegettime_ms(), src_dc, dst_dc, dx, dy, w, h, (unsigned long)(rop & 0xFFFFFF), oc, cl, ct, cr, cb, g_dcs[dc_index(dst_dc)].vo_x - g_dcs[dc_index(dst_dc)].wo_x, g_dcs[dc_index(dst_dc)].vo_y - g_dcs[dc_index(dst_dc)].wo_y); }
    if (getenv("RECOMP_LOG_BLIT")) fprintf(stderr, "[blitall] dst=%04X src=%04X d=(%d,%d) %dx%d s=(%d,%d) rop=%06X\n", dst_dc, src_dc, dx, dy, w, h, sx, sy, rop & 0xFFFFFF);
    /* logical → device: the destination uses its own DC's origins; the
     * source rectangle uses the SOURCE DC's (the strip DC's viewport
     * origin maps the shared rect onto the strip bitmap's (0,0)). */
    dc_to_device(dst_dc, &dx, &dy);
    dc_to_device(src_dc, &sx, &sy);
    { static int n; static unsigned seen[8] = {0,0,0,0,0,0,0,0}; int seen_n = 8;
      int known = 0;
      for (int k = 0; k < seen_n; k++) if (seen[k] == (unsigned)(rop & 0xFFFFFF)) { known = 1; break; }
      if (!known) for (int k = 0; k < seen_n; k++)
          if (!seen[k]) { seen[k] = (unsigned)(rop & 0xFFFFFF);
              fprintf(stderr, "[gdi16] BitBlt rop #%d = %06X (dst=%04X src=%04X %dx%d)\n",
                      k, seen[k], dst_dc, src_dc, w, h); break; }
      /* [VERIFY] measurement: per-call log for every blit that targets the
       * screen DC (5) — the first-per-ROP dedup hides later DC5 blits
       * (PLAN.md:4919, the DC3→g_idx gap). Also count non-zero bytes in
       * the source surface: is DC3 empty at blit time? */
      if (dst_dc == 5) {
          unsigned nz = 0;
          if (S.px)
              for (int i = 0; i < S.w * S.h; i++) if (S.px[i]) nz++;
          fprintf(stderr, "[blit5] rop=%06X dst=5 src=%04X d=(%d,%d) %dx%d s=(%d,%d) srcnz=%u/%d\n",
                  rop & 0xFFFFFF, src_dc, dx, dy, w, h, sx, sy,
                  nz, S.px ? S.w * S.h : -1);
      }
      if (dst_dc == 4) {
          { /* the mid-run inventory: the live cels exist only until the
             * DeleteObject cleanup; dump at every play-surface blit, the
             * files end up holding the last state. On request only
             * (RECOMP_BMP_DUMP=1): it rewrites every live cel under /tmp, and
             * took 6% of the engine's thread at the clock's x8 */
            static int want = -1;
            if (want < 0) want = getenv("RECOMP_BMP_DUMP") != NULL;
            if (want) {
                extern void hwh_bitmap_inventory_dump(void);
                hwh_bitmap_inventory_dump();
            }
          }
          static int d4, d4n;
          struct gsurf D4 = dc_surface(4);
          d4n++;
          fprintf(stderr, "[blit4] #%d rop=%06X d=(%d,%d) %dx%d D4=%dx%d px=%d\n",
                  d4n, rop & 0xFFFFFF, dx, dy, w, h, D4.w, D4.h, D4.px != 0);
          if (D4.px && D4.w && D4.h) {
              unsigned nz4 = 0;
              for (unsigned q = 0; q < (unsigned)D4.w * D4.h; q += 61)
                  if (D4.px[q]) nz4++;
              fprintf(stderr, "[blit4] #%d destnz/61=%u\n", d4n, nz4);
          }
          if (!d4 && d4n >= 6 && D4.px && D4.w && D4.h) {
              d4 = 1;
              FILE *f = fopen("/tmp/hwh_dc4.raw", "wb");
              if (f) { fwrite(D4.px, 1, (size_t)D4.w * D4.h, f); fclose(f); }
              fprintf(stderr, "[blit4] dumped D4 %dx%d\n", D4.w, D4.h);
          }
          { /* caller= is meaningless (cpu->cs is stale; every rect blit
             * funnels through seg080_1ECE) — dump the fn ring for the
             * chain ABOVE the wrapper instead. */
            extern void dump_fn_ring(int n);
            dump_fn_ring(32); } }
      /* [VERIFY] measurement: the DC3 timeline (env-gated — DC3 takes the
       * engine's compositing volume). Shows whether the UI sprites are
       * composited into DC3 after the logo present and then erased, or
       * never composited. */
      if (dst_dc == 3 && getenv("RECOMP_LOG_BLIT3")) {
          static int b3n;
          unsigned nz = 0;
          if (S.px)
              for (int i = 0; i < S.w * S.h; i++) if (S.px[i]) nz++;
          if (b3n < 200)
              fprintf(stderr, "[blit3] #%d rop=%06X src=%04X d=(%d,%d) %dx%d s=(%d,%d) srcnz=%u/%d\n",
                      ++b3n, rop & 0xFFFFFF, src_dc, dx, dy, w, h, sx, sy,
                      nz, S.px ? S.w * S.h : -1);
          /* ONE-SHOT A: the first band present (the intro's working
           * generic image draw) — dump the call chain for the diff
           * against the scene phase's missing step. */
          if (w == 640 && h == 102) {
              static int done_a;
              if (!done_a) { done_a = 1;
                  fprintf(stderr, "[ringA] first band present:\n");
                  extern void dump_fn_ring(int n);
                  dump_fn_ring(40); }
          }
      }
    }
    if (D.px && S.px) {
        /* clip the source rect to the source surface, then map the visible
         * part onto the destination (handles negative dx/dy/sx/sy) */
        int sx0 = sx, sy0 = sy, dx0 = dx, dy0 = dy, w0 = w, h0 = h;
        if (sx0 < 0) { dx0 -= sx0; w0 += sx0; sx0 = 0; }
        if (sy0 < 0) { dy0 -= sy0; h0 += sy0; sy0 = 0; }
        if (sx0 + w0 > S.w) w0 = S.w - sx0;
        if (sy0 + h0 > S.h) h0 = S.h - sy0;
        if (dx0 < 0) { sx0 -= dx0; w0 += dx0; dx0 = 0; }
        if (dy0 < 0) { sy0 -= dy0; h0 += dy0; dy0 = 0; }
        if (dx0 + w0 > D.w) w0 = D.w - dx0;
        if (dy0 + h0 > D.h) h0 = D.h - dy0;
        int cl, ct, cr, cb;
        if (dc_clip(dst_dc, &cl, &ct, &cr, &cb)) {   /* the destination's clip rectangle (device units) */
            if (dx0 < cl) { sx0 += cl - dx0; w0 -= cl - dx0; dx0 = cl; }
            if (dy0 < ct) { sy0 += ct - dy0; h0 -= ct - dy0; dy0 = ct; }
            if (dx0 + w0 > cr) w0 = cr - dx0;
            if (dy0 + h0 > cb) h0 = cb - dy0;
        }
        /* real raster ops — the engine's sprite path is
         * SRCAND(0x8800C6) with a 1-bpp mask then SRCPAINT(0xEE0086) with
         * the sprite, NOTSRCCOPY(0x330008)/SRCCOPY(0xCC0020) elsewhere.
         * 1-bpp sources expand 0→0x00 / nonzero→0xFF. */
        int mono = blt_src_mono(src_dc);    /* a 1-bpp source: bytes 0/1 */
        int dmono = blt_src_mono(dst_dc);   /* a 1-bpp destination: bytes 0/1 */
        uint8_t bki = dc_bk_index(src_dc);  /* color → mono: this index is white */
        int pat = dc_brush_index(dc_index(dst_dc));
        { /* [VERIFY] (RECOMP_LOG_MONOBLT=1): every blit a monochrome bitmap takes
           * part in, both rectangles in device space, plus the source DC's
           * "white" index and viewport origin */
          static int want = -1, n;
          if (want < 0) want = getenv("RECOMP_LOG_MONOBLT") ? 1 : 0;
          int sdi = dc_index(src_dc);
          int svx = (sdi >= 0) ? g_dcs[sdi].vo_x : 0, svy = (sdi >= 0) ? g_dcs[sdi].vo_y : 0;
          if (want && (dmono || mono || (rop & 0xFFFFFFu) == 0x330008u) && n++ < 60)
              fprintf(stderr, "[monoblt] #%d DC%u(%dx%d m=%d) d=(%d,%d %dx%d) <- DC%u(%dx%d m=%d) s=(%d,%d) rop=%06X bki=%02X vo=(%d,%d)\n",
                      n, dst_dc, D.w, D.h, dmono, dx, dy, w, h,
                      src_dc, S.w, S.h, mono, sx, sy, rop & 0xFFFFFF, bki, svx, svy);
        }
        uint16_t op16 = (uint16_t)(rop >> 16);
        { /* [VERIFY] throwaway (RECOMP_DUMP_MASK=1): the engine draws a
           * sprite as SRCPAINT-from-one-DC then SRCAND-from-another; dump
           * both sources of the first pairs on the frame to see which is
           * the mask, and what the key color is. */
          static int pre, post, want = -1;
          if (want < 0) want = getenv("RECOMP_DUMP_MASK") ? 1 : 0;
          extern uint32_t g_title_hhi_ms;   /* set once the play is open */
          int is_pair = (op16 == 0xEE00u || op16 == 0x8800u);
          int n_done = g_title_hhi_ms ? post : pre;
          { static int once;
            if (!once && want && is_pair) { once = 1;
                fprintf(stderr, "[pairchk] first pair blit: title=%u dst=%u op=%04X mono=%d S=%dx%d D=%dx%d\n",
                        g_title_hhi_ms, dst_dc, op16, mono, S.w, S.h, D.w, D.h); } }
          if (want && is_pair && dst_dc == 3 && n_done < 8) {
              int first = (op16 == 0xEE00u);
              char p[96];
              snprintf(p, sizeof p, "/tmp/hwh_pair_%s_%02d_%s_%dx%d.bin",
                       g_title_hhi_ms ? "post" : "pre", n_done / 2, first ? "A" : "B", S.w, S.h);
              FILE *f = fopen(p, "wb");
              if (f) { fwrite(S.px, 1, (size_t)S.w * S.h, f); fclose(f); }
              unsigned nff = 0, nz = 0;
              for (int q = 0; q < S.w * S.h; q++) { if (S.px[q] == 0xFF) nff++; if (S.px[q]) nz++; }
              fprintf(stderr, "[pairdump] %s #%d %s src=DC%u mono=%d %dx%d at(%d,%d) %dx%d nonzero=%u/%u eqFF=%u -> %s\n",
                      g_title_hhi_ms ? "post" : "pre", n_done / 2, first ? "A(SRCPAINT)" : "B(SRCAND) ", src_dc, mono, S.w, S.h,
                      dx, dy, w, h, nz, (unsigned)(S.w * S.h), nff, p);
              if (g_title_hhi_ms) post++; else pre++;
          }
        }
        uint8_t pw_before = 0;       /* the watch point's destination before the blit */
        int pw_hit = (g_pw_x >= dx0 && g_pw_x < dx0 + w0 && g_pw_y >= dy0 && g_pw_y < dy0 + h0);
        int pw_dbg = pw_hit && g_pw_n < 12 && getenv("RECOMP_WATCH_PIX");
        if (pw_hit)
            pw_before = D.px[(size_t)g_pw_y * D.w + g_pw_x];
        for (int r = 0; r < h0; r++)
            for (int c = 0; c < w0; c++) {
                uint8_t sv = S.px[(size_t)(sy0 + r) * S.w + (sx0 + c)];
                if (mono) sv = sv ? 0xFF : 0x00;
                else if (dmono) sv = (sv == bki) ? 0xFF : 0x00;
                size_t di = (size_t)(dy0 + r) * D.w + (dx0 + c);
                uint8_t dpre = D.px[di];
                uint8_t dv = dmono ? (dpre ? 0xFF : 0x00) : dpre;
                uint32_t code = rop_index(rop);
                if (code != ROP_LEAVE) dv = rop3(code, dv, sv, pat);
                D.px[di] = dmono ? (uint8_t)(dv ? 1 : 0) : dv;
                if (pw_dbg && dx0 + c == g_pw_x && dy0 + r == g_pw_y)
                    fprintf(stderr, "[pwstep] raw=%02X sv=%02X dv %02X->%02X (pre-loop %02X) di=%zu (D %dx%d @%p) src=(%d,%d) S@%p mono=%d dmono=%d\n",
                            S.px[(size_t)(sy0 + r) * S.w + (sx0 + c)], sv, dpre, dv, pw_before, di, D.w, D.h, (void *)D.px,
                            sx0 + c, sy0 + r, (void *)S.px, mono, dmono);
            }
        { char what[128];
          int px = sx0 + (g_pw_x - dx0), py = sy0 + (g_pw_y - dy0);
          int in = pw_hit && px >= 0 && px < S.w && py >= 0 && py < S.h;
          snprintf(what, sizeof what, "BitBlt rop=%06X DC%u->DC%u %dx%d mono=%d S[%d,%d]=%02X D %02X->%02X",
                   rop & 0xFFFFFF, src_dc, dst_dc, S.w, S.h, mono, px, py,
                   in ? S.px[(size_t)py * S.w + px] : 0xAB,
                   pw_before, pw_hit ? D.px[(size_t)g_pw_y * D.w + g_pw_x] : 0xAB);
          pix_watch(dx0, dy0, w0, h0, what); }
    }
    ret16(cpu, 1, 20);
}

/* ── PatBlt (Borland order, DWORD rop: hdc@12 x@10 y@8 w@6 h@4 rop@2:0 —
 * purge 14; law: the stock's win32_backend.c:1299 b_ret(cpu,14)) ── */
void GDI_PATBLT(CPU *cpu) {
    uint16_t hdc = a16(cpu, 12);
    int x = (int16_t)a16(cpu, 10), y = (int16_t)a16(cpu, 8);
    uint16_t w = a16(cpu, 6), h = a16(cpu, 4);
    uint32_t rop = a32(cpu, 0);
    dc_to_device(hdc, &x, &y);          /* logical → device */
    struct gsurf D = dc_surface(hdc);
    if (D.px) {
        /* a real raster op over (dest, 0, brush): BLACKNESS, WHITENESS, PATCOPY,
         * PATINVERT, DSTINVERT, PATPAINT … */
        uint32_t code = rop_index(rop);
        int pat = dc_brush_index(dc_index(hdc));
        int x0 = x, y0 = y, w0 = w, h0 = h;
        if (x0 < 0) { w0 += x0; x0 = 0; }
        if (y0 < 0) { h0 += y0; y0 = 0; }
        if (x0 + w0 > D.w) w0 = D.w - x0;
        if (y0 + h0 > D.h) h0 = D.h - y0;
        int dmono = blt_src_mono(hdc);
        for (int r = 0; r < h0; r++)
            for (int c = 0; c < w0; c++) {
                size_t di = (size_t)(y0 + r) * D.w + (x0 + c);
                uint8_t dv = dmono ? (D.px[di] ? 0xFF : 0x00) : D.px[di];
                uint8_t nv = rop3(code, dv, 0, pat);
                D.px[di] = dmono ? (uint8_t)(nv ? 1 : 0) : nv;
            }
        { char what[80];
          snprintf(what, sizeof what, "PatBlt rop=%06X DC%u brush=%d", rop & 0xFFFFFF, hdc, pat);
          pix_watch(x0, y0, w0, h0, what); }
    }
    ret16(cpu, 1, 14);
}

/* ── TextOut (hdc@10 x@8 y@6 lpStr@4/2 count@0) ── */
/* font8x8_basic - public domain (Daniel Hepper). ASCII 32..126,
 * 8 bytes/char, LSB = the leftmost pixel. */
static const unsigned char g_font8x8[96][8] = {
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /*   */
    {0x18, 0x3c, 0x3c, 0x18, 0x18, 0x00, 0x18, 0x00}, /* ! */
    {0x36, 0x36, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /* " */
    {0x36, 0x36, 0x7f, 0x36, 0x7f, 0x36, 0x36, 0x00}, /* # */
    {0x0c, 0x3e, 0x03, 0x1e, 0x30, 0x1f, 0x0c, 0x00}, /* $ */
    {0x00, 0x63, 0x33, 0x18, 0x0c, 0x66, 0x63, 0x00}, /* % */
    {0x1c, 0x36, 0x1c, 0x6e, 0x3b, 0x33, 0x6e, 0x00}, /* & */
    {0x06, 0x06, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ' */
    {0x18, 0x0c, 0x06, 0x06, 0x06, 0x0c, 0x18, 0x00}, /* ( */
    {0x06, 0x0c, 0x18, 0x18, 0x18, 0x0c, 0x06, 0x00}, /* ) */
    {0x00, 0x66, 0x3c, 0xff, 0x3c, 0x66, 0x00, 0x00}, /* * */
    {0x00, 0x0c, 0x0c, 0x3f, 0x0c, 0x0c, 0x00, 0x00}, /* + */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x0c, 0x0c, 0x06}, /* , */
    {0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00}, /* - */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x0c, 0x0c, 0x00}, /* . */
    {0x60, 0x30, 0x18, 0x0c, 0x06, 0x03, 0x01, 0x00}, /* / */
    {0x3e, 0x63, 0x73, 0x7b, 0x6f, 0x67, 0x3e, 0x00}, /* 0 */
    {0x0c, 0x0e, 0x0c, 0x0c, 0x0c, 0x0c, 0x3f, 0x00}, /* 1 */
    {0x1e, 0x33, 0x30, 0x1c, 0x06, 0x33, 0x3f, 0x00}, /* 2 */
    {0x1e, 0x33, 0x30, 0x1c, 0x30, 0x33, 0x1e, 0x00}, /* 3 */
    {0x38, 0x3c, 0x36, 0x33, 0x7f, 0x30, 0x78, 0x00}, /* 4 */
    {0x3f, 0x03, 0x1f, 0x30, 0x30, 0x33, 0x1e, 0x00}, /* 5 */
    {0x1c, 0x06, 0x03, 0x1f, 0x33, 0x33, 0x1e, 0x00}, /* 6 */
    {0x3f, 0x33, 0x30, 0x18, 0x0c, 0x0c, 0x0c, 0x00}, /* 7 */
    {0x1e, 0x33, 0x33, 0x1e, 0x33, 0x33, 0x1e, 0x00}, /* 8 */
    {0x1e, 0x33, 0x33, 0x3e, 0x30, 0x18, 0x0e, 0x00}, /* 9 */
    {0x00, 0x0c, 0x0c, 0x00, 0x00, 0x0c, 0x0c, 0x00}, /* : */
    {0x00, 0x0c, 0x0c, 0x00, 0x00, 0x0c, 0x0c, 0x06}, /* ; */
    {0x18, 0x0c, 0x06, 0x03, 0x06, 0x0c, 0x18, 0x00}, /* < */
    {0x00, 0x00, 0x3f, 0x00, 0x00, 0x3f, 0x00, 0x00}, /* = */
    {0x06, 0x0c, 0x18, 0x30, 0x18, 0x0c, 0x06, 0x00}, /* > */
    {0x1e, 0x33, 0x30, 0x18, 0x0c, 0x00, 0x0c, 0x00}, /* ? */
    {0x3e, 0x63, 0x7b, 0x7b, 0x7b, 0x03, 0x1e, 0x00}, /* @ */
    {0x0c, 0x1e, 0x33, 0x33, 0x3f, 0x33, 0x33, 0x00}, /* A */
    {0x3f, 0x66, 0x66, 0x3e, 0x66, 0x66, 0x3f, 0x00}, /* B */
    {0x3c, 0x66, 0x03, 0x03, 0x03, 0x66, 0x3c, 0x00}, /* C */
    {0x1f, 0x36, 0x66, 0x66, 0x66, 0x36, 0x1f, 0x00}, /* D */
    {0x7f, 0x46, 0x16, 0x1e, 0x16, 0x46, 0x7f, 0x00}, /* E */
    {0x7f, 0x46, 0x16, 0x1e, 0x16, 0x06, 0x0f, 0x00}, /* F */
    {0x3c, 0x66, 0x03, 0x03, 0x73, 0x66, 0x7c, 0x00}, /* G */
    {0x33, 0x33, 0x33, 0x3f, 0x33, 0x33, 0x33, 0x00}, /* H */
    {0x1e, 0x0c, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* I */
    {0x78, 0x30, 0x30, 0x30, 0x33, 0x33, 0x1e, 0x00}, /* J */
    {0x67, 0x66, 0x36, 0x1e, 0x36, 0x66, 0x67, 0x00}, /* K */
    {0x0f, 0x06, 0x06, 0x06, 0x46, 0x66, 0x7f, 0x00}, /* L */
    {0x63, 0x77, 0x7f, 0x7f, 0x6b, 0x63, 0x63, 0x00}, /* M */
    {0x63, 0x67, 0x6f, 0x7b, 0x73, 0x63, 0x63, 0x00}, /* N */
    {0x1c, 0x36, 0x63, 0x63, 0x63, 0x36, 0x1c, 0x00}, /* O */
    {0x3f, 0x66, 0x66, 0x3e, 0x06, 0x06, 0x0f, 0x00}, /* P */
    {0x1e, 0x33, 0x33, 0x33, 0x3b, 0x1e, 0x38, 0x00}, /* Q */
    {0x3f, 0x66, 0x66, 0x3e, 0x36, 0x66, 0x67, 0x00}, /* R */
    {0x1e, 0x33, 0x07, 0x0e, 0x38, 0x33, 0x1e, 0x00}, /* S */
    {0x3f, 0x2d, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* T */
    {0x33, 0x33, 0x33, 0x33, 0x33, 0x33, 0x3f, 0x00}, /* U */
    {0x33, 0x33, 0x33, 0x33, 0x33, 0x1e, 0x0c, 0x00}, /* V */
    {0x63, 0x63, 0x63, 0x6b, 0x7f, 0x77, 0x63, 0x00}, /* W */
    {0x63, 0x63, 0x36, 0x1c, 0x1c, 0x36, 0x63, 0x00}, /* X */
    {0x33, 0x33, 0x33, 0x1e, 0x0c, 0x0c, 0x1e, 0x00}, /* Y */
    {0x7f, 0x63, 0x31, 0x18, 0x4c, 0x66, 0x7f, 0x00}, /* Z */
    {0x1e, 0x06, 0x06, 0x06, 0x06, 0x06, 0x1e, 0x00}, /* [ */
    {0x03, 0x06, 0x0c, 0x18, 0x30, 0x60, 0x40, 0x00}, /* \ */
    {0x1e, 0x18, 0x18, 0x18, 0x18, 0x18, 0x1e, 0x00}, /* ] */
    {0x08, 0x1c, 0x36, 0x63, 0x00, 0x00, 0x00, 0x00}, /* ^ */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xff}, /* _ */
    {0x0c, 0x0c, 0x18, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ` */
    {0x00, 0x00, 0x1e, 0x30, 0x3e, 0x33, 0x6e, 0x00}, /* a */
    {0x07, 0x06, 0x06, 0x3e, 0x66, 0x66, 0x3b, 0x00}, /* b */
    {0x00, 0x00, 0x1e, 0x33, 0x03, 0x33, 0x1e, 0x00}, /* c */
    {0x38, 0x30, 0x30, 0x3e, 0x33, 0x33, 0x6e, 0x00}, /* d */
    {0x00, 0x00, 0x1e, 0x33, 0x3f, 0x03, 0x1e, 0x00}, /* e */
    {0x1c, 0x36, 0x06, 0x0f, 0x06, 0x06, 0x0f, 0x00}, /* f */
    {0x00, 0x00, 0x6e, 0x33, 0x33, 0x3e, 0x30, 0x1f}, /* g */
    {0x07, 0x06, 0x36, 0x6e, 0x66, 0x66, 0x67, 0x00}, /* h */
    {0x0c, 0x00, 0x0e, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* i */
    {0x30, 0x00, 0x30, 0x30, 0x30, 0x33, 0x33, 0x1e}, /* j */
    {0x07, 0x06, 0x66, 0x36, 0x1e, 0x36, 0x67, 0x00}, /* k */
    {0x0e, 0x0c, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* l */
    {0x00, 0x00, 0x33, 0x7f, 0x7f, 0x6b, 0x63, 0x00}, /* m */
    {0x00, 0x00, 0x1f, 0x33, 0x33, 0x33, 0x33, 0x00}, /* n */
    {0x00, 0x00, 0x1e, 0x33, 0x33, 0x33, 0x1e, 0x00}, /* o */
    {0x00, 0x00, 0x3b, 0x66, 0x66, 0x3e, 0x06, 0x0f}, /* p */
    {0x00, 0x00, 0x6e, 0x33, 0x33, 0x3e, 0x30, 0x78}, /* q */
    {0x00, 0x00, 0x3b, 0x6e, 0x66, 0x06, 0x0f, 0x00}, /* r */
    {0x00, 0x00, 0x3e, 0x03, 0x1e, 0x30, 0x1f, 0x00}, /* s */
    {0x08, 0x0c, 0x3e, 0x0c, 0x0c, 0x2c, 0x18, 0x00}, /* t */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x33, 0x6e, 0x00}, /* u */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x1e, 0x0c, 0x00}, /* v */
    {0x00, 0x00, 0x63, 0x6b, 0x7f, 0x7f, 0x36, 0x00}, /* w */
    {0x00, 0x00, 0x63, 0x36, 0x1c, 0x36, 0x63, 0x00}, /* x */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x3e, 0x30, 0x1f}, /* y */
    {0x00, 0x00, 0x3f, 0x19, 0x0c, 0x26, 0x3f, 0x00}, /* z */
    {0x38, 0x0c, 0x0c, 0x07, 0x0c, 0x0c, 0x38, 0x00}, /* { */
    {0x18, 0x18, 0x18, 0x00, 0x18, 0x18, 0x18, 0x00}, /* | */
    {0x07, 0x0c, 0x0c, 0x38, 0x0c, 0x0c, 0x07, 0x00}, /* } */
    {0x6e, 0x3b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ~ */
};

/* The DC's surface info: the indexed 8-bit framebuffer (w x h), the
 * palette applied at present. Render text into dc_surface(hdc).px. */
static hwh_font_t *default_font(void) {
    static hwh_font_t *f;
    static int tried;
    if (!tried) { tried = 1; f = hwh_font_open("MS Sans Serif", -10, 400, 0, 0); }
    return f;
}

/* The font a DC draws and measures with: the one selected into it, else
 * the system font (NULL only if no face could be opened). */
static hwh_font_t *dc_font(int di) {
    return (di >= 0 && g_dcs[di].cur_font >= 0) ? g_fnts[g_dcs[di].cur_font].f : default_font();
}

static void gdi_text_blit(uint16_t hdc, int x, int y, const char *text) {
    struct gsurf D = dc_surface(hdc);
    if (!D.px || !D.w || !D.h) return;
    int di = dc_index(hdc);
    int cl = 0, ct = 0, cr = D.w, cb = D.h;    /* where this DC may draw: its clip, else the whole surface */
    if (di >= 0 && g_dcs[di].clip_on) { cl = g_dcs[di].cl; ct = g_dcs[di].ct; cr = g_dcs[di].cr; cb = g_dcs[di].cb; }
    /* the text color: the engine's SetTextColor when it set one on this DC,
     * else the bright index the bring-up bitmap font always used */
    uint8_t col = 0x0F;
    if (di >= 0 && g_dcs[di].txt_set) col = (uint8_t)colorref_to_index_in(dc_pal(di), g_dcs[di].txt_color);
    /* A DC with no font selected draws in the system font, as a DC does on
     * Windows: Win95's is MS Sans Serif at 13 px (ascent 10, descent 3) —
     * the face and metrics of the engine's own "MS Sans Serif" request. The
     * editor's "Character" header is drawn twice on such a DC (first pass
     * before any font is selected into it, second in font 3), and the two
     * passes have to land glyph on glyph. The 8×8 bitmap font is only what
     * remains when no face can be opened. */
    hwh_font_t *f = dc_font(di);
    int n = (int)strlen(text);
    if (!f) {                                  /* no face could be opened: the 8×8 bitmap font */
        for (const char *p = text; *p; p++, x += 8) {
            unsigned char c = (unsigned char)*p;
            if (c < 32 || c > 126) c = '?';
            for (int row = 0; row < 8; row++) {
                unsigned char bits = g_font8x8[c - 32][row];
                int py = y + row;
                if (py < ct || py >= cb) continue;
                for (int ccol = 0; ccol < 8; ccol++) {
                    int px = x + ccol;
                    if (px < cl || px >= cr) continue;
                    if (bits & (1u << ccol)) D.px[py * D.w + px] = col;
                }
            }
        }
        return;
    }
    int h, adv = hwh_font_extent(f, (const uint8_t *)text, n);
    hwh_font_metrics(f, &h, NULL, NULL, NULL, NULL, NULL);
    if (adv <= 0 || h <= 0) return;
    { static int tl = -1; if (tl < 0) tl = getenv("RECOMP_LOG_TEXT") != NULL;
      if (tl) fprintf(stderr, "[text] \"%s\" at (%d,%d) font %04X h=%d adv=%d\n", text, x, y, di >= 0 ? g_dcs[di].cur_font : 0, h, adv); }
    if (di >= 0 && g_dcs[di].bk_mode == 2 && g_dcs[di].bk_set) {   /* OPAQUE */
        uint8_t bg = (uint8_t)colorref_to_index_in(dc_pal(di), g_dcs[di].bk_color);
        for (int r = 0; r < h; r++) {
            int py = y + r;
            if (py < ct || py >= cb) continue;
            for (int c = 0; c < adv; c++) {
                int px = x + c;
                if (px >= cl && px < cr) D.px[py * D.w + px] = bg;
            }
        }
    }
    int stride = adv + 1;
    uint8_t *mask = calloc((size_t)h * stride, 1);
    if (!mask) return;
    hwh_font_draw(f, (const uint8_t *)text, n, mask, stride);
    for (int r = 0; r < h; r++) {
        int py = y + r;
        if (py < ct || py >= cb) continue;
        for (int c = 0; c < adv; c++) {
            int px = x + c;
            if (px < cl || px >= cr) continue;
            if (mask[r * stride + c]) D.px[py * D.w + px] = col;
        }
    }
    free(mask);
}

void GDI_TEXTOUT(CPU *cpu) {
    extern uint32_t hal_timegettime_ms(void);   /* the capture seam's clock */
    extern unsigned svtts_posted(void);       /* the narration job's last posted sync note */
    uint16_t hdc = a16(cpu, 10);
    int x = (int16_t)a16(cpu, 8), y = (int16_t)a16(cpu, 6);
    dc_to_device(hdc, &x, &y);          /* logical → device */
    uint16_t count = a16(cpu, 0);
    uint16_t soseg = a16(cpu, 4), sooff = a16(cpu, 2);
    char text[256];
    if (soseg) {
        int k = 0;
        for (; k < count && k < 255; k++)
            text[k] = (char)mem_read8(cpu, soseg, (uint16_t)(sooff + k));
        text[k] = 0;
        /* The ms stamp is the clock the capture's ticks come from: a line
         * drawn at ms M lands on tick (M − t0) × 30 / 1000, so a caption's
         * schedule reads straight off this log. */
        fprintf(stderr, "[gdi16] TextOut(%04X, %d,%d, \"%s\") @%u ms note=%u\n", hdc, x, y, text,
                hal_timegettime_ms(), svtts_posted());
        { int di = dc_index(hdc);                          /* the Mac build's label positions */
          if (di >= 0) hwh_control_text_adjust(g_dcs[di].owner, &x, &y);
          if (getenv("RECOMP_LOG_TEXT") && di >= 0) fprintf(stderr, "[text] owner=%u vo=(%d,%d) -> (%d,%d)\n", g_dcs[di].owner, g_dcs[di].vo_x, g_dcs[di].vo_y, x, y); }
        gdi_text_blit(hdc, x, y, text);
        { static unsigned cn; cn++;
          if ((cn % 10) == 1) {
              unsigned nz = 0;
              for (unsigned q = 0; q < 294400; q += 100) if (g_idx[q]) nz++;
              fprintf(stderr, "[fb-after-text] cn=%u g_idx nz/100=%u\n", cn, nz);
          } }
    }
    ret16(cpu, 1, 12);
}

/* ── StretchDIBits: the scene blit (DIB → DC) ──
 * (hdc@30, dstX@28, dstY@26, dstW@24, dstH@22, srcX@20, srcY@18, srcW@16,
 *  srcH@14, lpBits@8/10, lpBI@4/6, usage@2, rop@0) — purge 32, Borland
 * order (first arg highest; law: the stock's SetDIBitsToDevice ghdc@26/28).
 * Decodes the DIB into the DC's indexed surface: 8-bpp copies the palette
 * indices, 1-bpp expands the mask bits, 24-bpp maps BGR through the
 * captured palette. Bottom-up DIBs (biHeight > 0) flip. Rows pad to 4. */
static int g_last_bi_w, g_last_bi_h, g_last_bi_bpp;   /* diagnostics */
void GDI_STRETCHDIBITS(CPU *cpu) {
    uint16_t hdc = a16(cpu, 30);
    int dx = (int16_t)a16(cpu, 28), dy = (int16_t)a16(cpu, 26);
    int dw = a16(cpu, 24), dh = a16(cpu, 22);
    int sx = (int16_t)a16(cpu, 20), sy = (int16_t)a16(cpu, 18);
    dc_to_device(hdc, &dx, &dy);        /* logical → device (no source DC) */
    uint16_t bfseg = a16(cpu, 10), bfoff = a16(cpu, 8);
    uint16_t biseg = a16(cpu, 6), bioff = a16(cpu, 4);

    struct gsurf D = dc_surface(hdc);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { cpu->ax = 0; cpu->dx = 0; ret(cpu, 32); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    { static int n; if (n++ < 6)
        fprintf(stderr, "[gdi16] StretchDIBits %dx%d bpp=%d -> dst %04X @%d,%d %dx%d\n",
                S.w, S.h, S.bpp, hdc, dx, dy, dw, dh); }
    int clipbox[4];
    const int *clip = dc_clip(hdc, &clipbox[0], &clipbox[1], &clipbox[2], &clipbox[3]) ? clipbox : NULL;
    int rows = dib_blit(&D, dx, dy, dw, dh, &S, bits, sx, sy, clip, dc_pal(dc_index(hdc)));
    ret(cpu, 32);
    cpu->ax = (uint16_t)rows; cpu->dx = 0;
}

/* ── Safe defaults for the rest ── */
/* SetDIBits(hDC@16, hBitmap@14, uStartScan@12, cScanLines@10, lpBits@8/6,
 * lpInfo@4/2, uUsage@0) — purge 18. Decode the DIB into the bitmap's
 * surface (the boot's sprite fills come through here). */
void GDI_SETDIBITS(CPU *cpu) {
    uint16_t hbm = a16(cpu, 14);
    uint16_t start = a16(cpu, 12), lines = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 18); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    int bi = (int)(hbm & 0xFFu) - 1;
    if ((hbm & 0xFF00u) != 0x0100u || bi < 0 || bi >= MAXOBJ || !g_bmps[bi].used) {
        ret16(cpu, 0, 18); return;
    }
    struct gsurf B = { g_bmps[bi].bits, g_bmps[bi].w, g_bmps[bi].h };
    int rows = (lines && lines <= S.h) ? lines : S.h;
    int drawn = dib_blit(&B, 0, start, S.w, rows, &S, bits, 0, start, NULL, g_pal);
    { /* confirmation: the 1-bpp sprite masks fill here (previously
       * inferred from the lift site only) — log the first 8. */
      static int sn; if (sn++ < 8) {
          unsigned nz = 0;
          for (int i = 0; i < B.w * B.h; i++) if (B.px[i]) nz++;
          fprintf(stderr, "[setdibits] bmp#%d %dx%d bpp=%d rows=%d drawn=%d non-zero=%u/%d\n",
                  bi, B.w, B.h, S.bpp, rows, drawn, nz, B.w * B.h); } }
    ret16(cpu, (uint16_t)drawn, 18);
}

/* SetDIBitsToDevice(hdc@26, xdst@24, ydst@22, ... 1:1 blit, purge 28) —
 * same decode, straight onto the DC surface (law: the stock reads
 * ghdc=a16(26)). */
void GDI_SETDIBITSTODEVICE(CPU *cpu) {
    uint16_t hdc = a16(cpu, 26);
    int dx = (int16_t)a16(cpu, 24), dy = (int16_t)a16(cpu, 22);
    int sw = (int16_t)a16(cpu, 20), sh = (int16_t)a16(cpu, 18);
    int sx = (int16_t)a16(cpu, 16), sy = (int16_t)a16(cpu, 14);
    dc_to_device(hdc, &dx, &dy);        /* logical → device (no source DC) */
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    struct gsurf D = dc_surface(hdc);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 28); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    { static int sn; if (sn++ < 12)
        fprintf(stderr, "[setd2d] #%d hdc=%04X d=(%d,%d) %dx%d s=(%d,%d) hdr=%dx%d bpp=%d bits=%04X:%04X\n",
                sn, hdc, dx, dy, sw, sh, sx, sy, S.w, S.h, S.bpp, bfseg, bfoff); }
    int clipbox[4];
    const int *clip = dc_clip(hdc, &clipbox[0], &clipbox[1], &clipbox[2], &clipbox[3]) ? clipbox : NULL;
    int rows = dib_blit(&D, dx, dy, sw, sh, &S, bits, sx, sy, clip, dc_pal(dc_index(hdc)));
    ret16(cpu, (uint16_t)rows, 28);
}

/* GetDIBits(hDC@16, hBitmap@14, start@12, lines@10, lpBits@8/6, lpInfo@4/2,
 * usage@0) — purge 18. With lpBits==0: fill only the header (+ palette).
 * Else write the pixel rows (bottom-up like the DIB). */
void GDI_GETDIBITS(CPU *cpu) {
    uint16_t hbm = a16(cpu, 14);
    uint16_t start = a16(cpu, 12), lines = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    int bi = (int)(hbm & 0xFFu) - 1;
    if ((hbm & 0xFF00u) != 0x0100u || bi < 0 || bi >= MAXOBJ || !g_bmps[bi].used
        || !g_bmps[bi].bits) { ret16(cpu, 0, 18); return; }
    /* header: BITMAPINFOHEADER 40 bytes + an 8-bpp palette of 256 */
    uint8_t *h = gflat(cpu, biseg, bioff);
    if (h) {
        int32_t w = g_bmps[bi].w, hh = g_bmps[bi].h;
        memset(h, 0, 40);
        h[0] = 40;
        h[4] = w & 0xFF; h[5] = (w >> 8) & 0xFF;
        h[8] = hh & 0xFF; h[9] = (hh >> 8) & 0xFF;
        h[12] = 1; h[14] = 8;
        uint8_t *pal = h + 40;
        extern uint8_t g_pal[256 * 4];
        for (unsigned i = 0; i < 256; i++) {
            pal[i*4+0] = g_pal[i*4+0]; pal[i*4+1] = g_pal[i*4+1];
            pal[i*4+2] = g_pal[i*4+2]; pal[i*4+3] = 0;
        }
    }
    uint8_t *out = bfseg ? gflat(cpu, bfseg, bfoff) : NULL;
    if (out && g_bmps[bi].bits) {
        int rows = lines ? lines : g_bmps[bi].h;
        int stride = (g_bmps[bi].w + 3) / 4 * 4;
        for (int r = 0; r < rows; r++) {
            int srow = start + r;                       /* the DIB scanline */
            int mrow = g_bmps[bi].h - 1 - srow;         /* bottom-up DIB */
            if (mrow < 0 || mrow >= g_bmps[bi].h) continue;
            for (int x = 0; x < g_bmps[bi].w; x++)
                out[(size_t)r * stride + x] = g_bmps[bi].bits[(size_t)mrow * g_bmps[bi].w + x];
        }
    }
    ret16(cpu, 1, 18);
}

/* CreateDIBitmap(hDC@18, lpInfo@16/14, dwInit@12:10, lpBits@8/6,
 * lpPalette@4/2, usage@0) — purge 20. Create a bitmap; with CBM_INIT (4)
 * decode the DIB into it. The boot's sprite objects come through here. */
void GDI_CREATEDIBITMAP(CPU *cpu) {
    uint16_t hdc = a16(cpu, 18);
    uint16_t bioff = a16(cpu, 16), biseg = a16(cpu, 14);
    uint16_t init_lo = a16(cpu, 12), init_hi = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    (void)hdc; (void)init_hi;
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 20); return; }
    bmp_ensure_default();
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreateDIBitmap EXHAUSTED\n"); ret16(cpu, 0, 20); return; }
    g_bmps[idx-1].w = S.w; g_bmps[idx-1].h = S.h;
    g_bmps[idx-1].bpp = (S.bpp == 1) ? 1 : 8;   /* dib_blit keeps 1-bpp as 0/1 bytes */
    g_bmps[idx-1].bits = calloc((size_t)S.w * S.h, 1);
    g_bmps[idx-1].pal = NULL;
    if (init_lo & 4 /* CBM_INIT */) {
        uint8_t *bits = gflat(cpu, bfseg, bfoff);
        struct gsurf B = { g_bmps[idx-1].bits, S.w, S.h };
        dib_blit(&B, 0, 0, S.w, S.h, &S, bits, 0, 0, NULL, g_pal);
    }
    ret16(cpu, HBMP(idx), 20);
}
/* GetBitmapBits(hbm@8, dwCount@4/6, lpvBits@0/2) — purge 10. The
 * engine's strip blitter reads each bitmap back into its own scratch
 * after BitBlt/SelectObject (seg080's five call sites); with the old
 * no-op stub every readback yielded nothing and the composed rows
 * never reached the present. Copy min(count, w*h) bytes out. */
void GDI_GETBITMAPBITS(CPU *cpu) {
    uint16_t h = a16(cpu, 8);
    uint32_t count = ((uint32_t)a16(cpu, 6) << 16) | a16(cpu, 4);
    uint16_t boff = a16(cpu, 0), bseg = a16(cpu, 2);
    uint16_t range = h & 0xFF00u; int i = (int)(h & 0xFFu) - 1;
    if (range != 0x0100u || i < 0 || i >= MAXOBJ || !g_bmps[i].used
        || !g_bmps[i].bits || !bseg || !cpu->sel_base[bseg]) {
        ret16(cpu, 0, 10);
        return;
    }
    { /* live re-seed: the guest may have re-decoded into the backing */
      if (g_bmps[i].live) {
          uint8_t *src = gflat(cpu, g_bmps[i].lv_seg, g_bmps[i].lv_off);
          if (src && g_bmps[i].w * g_bmps[i].h > 0) bmp_seed(i, src);
      }
      int w = g_bmps[i].w, h = g_bmps[i].h;
      uint8_t *dst = cpu->mem + cpu->sel_base[bseg] + boff;
      uint32_t cpy;
      if (g_bmps[i].bpp < 8) {                     /* packed rows, WORD-aligned */
          int stride = ddb_stride(w, g_bmps[i].bpp);
          uint8_t *packed = malloc((size_t)stride * h);
          if (!packed) { ret16(cpu, 0, 10); return; }
          bmp_pack(g_bmps[i].bits, w, h, g_bmps[i].bpp, packed);
          cpy = count < (uint32_t)stride * h ? count : (uint32_t)stride * h;
          memcpy(dst, packed, cpy);
          free(packed);
      } else {
          int n = w * h;
          cpy = count < (uint32_t)n ? count : (uint32_t)n;
          memcpy(dst, g_bmps[i].bits, cpy);
      }
      { static int gn; if (gn++ < 6)
          fprintf(stderr, "[getbb] bmp#%d %dx%d count=%u copied=%u -> %04X:%04X\n",
                  i, g_bmps[i].w, g_bmps[i].h, count, cpy, bseg, boff); }
      ret16(cpu, (uint16_t)cpy, 10);
      cpu->dx = (uint16_t)(cpy >> 16);
      return;
    }
}
void GDI_GETOBJECT(CPU *cpu) { ret16(cpu, 0, 8); }
/* CreateFontIndirect(lpLogFont@0/2) → font handle; purge 4. LOGFONT:
 * lfHeight@0, lfWidth@2, lfEscapement@4, lfOrientation@6, lfWeight@8,
 * lfItalic@10, lfUnderline@11, lfStrikeOut@12, …, lfFaceName@18[32]. The
 * face, height and weight pick a fonts/ file (font_mac.c). A face that
 * cannot be loaded yields an untracked handle, so text falls back to the
 * bitmap font. */
void GDI_CREATEFONTINDIRECT(CPU *cpu) {
    uint16_t lseg = a16(cpu, 2), loff = a16(cpu, 0);
    char face[32];
    unsigned k = 0;
    int height = 0, weight = 400, italic = 0, underline = 0;
    if (lseg) {
        height = (int16_t)mem_read16(cpu, lseg, loff);
        weight = (int16_t)mem_read16(cpu, lseg, (uint16_t)(loff + 8));
        italic = mem_read8(cpu, lseg, (uint16_t)(loff + 10));
        underline = mem_read8(cpu, lseg, (uint16_t)(loff + 11));
        for (; k < sizeof face - 1; k++) {
            uint8_t ch = mem_read8(cpu, lseg, (uint16_t)(loff + 18 + k));
            if (!ch) break;
            face[k] = (char)ch;
        }
    }
    face[k] = 0;
    hwh_font_t *f = hwh_font_open(face, height, weight, italic, underline);
    int idx = 0;
    if (f) {
        for (int i = 0; i < MAXFNT; i++) if (!g_fnts[i].used) { idx = i + 1; break; }
        if (idx) {
            g_fnts[idx - 1].used = 1; g_fnts[idx - 1].f = f;
            g_fnts[idx - 1].weight = weight; g_fnts[idx - 1].italic = italic;
            g_fnts[idx - 1].underline = underline;
        }
    }
    if (getenv("RECOMP_LOG_TEXT")) fprintf(stderr, "[font] handle %04X \"%s\" height %d weight %d%s\n", idx ? HFNT(idx) : 1, face, height, weight, italic ? " italic" : "");
    ret16(cpu, idx ? HFNT(idx) : 1, 4);
}
void GDI_CREATEIC(CPU *cpu) {               /* (lpDriverName@12/14, lpDeviceName@8/10, lpOutput@4/6, lpInitData@0/2) */
    ret16(cpu, dc_new(cpu, "CreateIC"), 16);
}
/* ── Logical palettes (the objects and the law are declared with the DCs) ── */
static struct hpal *pal_of(uint16_t hpal) {
    if ((hpal & 0xFF00u) != PAL_BASE) return NULL;
    int i = hpal & 0xFFu;
    return i < MAXPAL && g_hpals[i].used ? &g_hpals[i] : NULL;
}

void GDI_CREATEPALETTE(CPU *cpu) {   /* (lpLogPalette@0/2) */
    uint16_t poff = a16(cpu, 0), pseg = a16(cpu, 2);
    uint16_t n = mem_read16(cpu, pseg, (uint16_t)(poff + 2));   /* palNumEntries */
    if (n > 256) n = 256;
    int k;
    for (k = 0; k < MAXPAL && g_hpals[k].used; k++) {}
    if (k == MAXPAL) { fprintf(stderr, "[gdi16] CreatePalette: no palette slot free\n"); ret16(cpu, 0, 4); return; }
    g_hpals[k].used = 1;
    g_hpals[k].n = n;
    for (uint16_t i = 0; i < n; i++) {
        uint16_t eo = (uint16_t)(poff + 4 + i * 4);
        /* PALETTEENTRY: peRed@0 peGreen@1 peBlue@2 peFlags@3 (NOT RGBQUAD —
         * law: the stock's win16_impl.c:681-682) */
        g_hpals[k].rgb[i * 3 + 0] = mem_read8(cpu, pseg, (uint16_t)(eo + 0)); /* R */
        g_hpals[k].rgb[i * 3 + 1] = mem_read8(cpu, pseg, (uint16_t)(eo + 1)); /* G */
        g_hpals[k].rgb[i * 3 + 2] = mem_read8(cpu, pseg, (uint16_t)(eo + 2)); /* B */
    }
    fprintf(stderr, "[gdi16] CreatePalette %u entries -> %04X\n", n, PAL_BASE + k);
    ret16(cpu, (uint16_t)(PAL_BASE + k), 4);
}

/* SelectPalette(hDC, hPal): the DC's palette from now on; 0 is the default */
int hwh_pal_select(uint16_t hdc, uint16_t hpal) {
    int di = dc_index(hdc);
    if (di < 0 || di > MAXDC || (hpal && !pal_of(hpal))) return 0;
    g_dc_pal[di] = hpal;
    return 1;
}

/* The frame's palette is the engine's as written, but for the two anchors:
 * entry 0 is black and entry 255 white. The engine leaves those two to the
 * display — its palettes carry whatever at 0 (dark green, 03 27 00, for the
 * arcade) and yellow at 255 — and both originals show black and white
 * there: the Mac master's arcade wall is black where the port, copying the
 * entry, painted green, and its Character bar has none of the yellow
 * outline the port drew with entry 255. (`hollywood-asset-dumper`'s decode
 * follows the same law for 0: an image's index 0 renders black.) In a
 * 256-colour Windows 95 these two are the first and last of the twenty
 * static colours, which a foreground palette cannot change; the other
 * eighteen the port does not force. The Mac master shows the engine's
 * colours there as written — (231,0,0) at 249, (244,71,176) at 253 — and
 * forcing the Windows set there moved BIOCLASS from 5.86 to 6.45 against
 * it, PHILNED from 5.08 to 5.44, DEMO from 5.09 to 5.36. */

/* RealizePalette(hDC): the palette's entries become the frame's — for the
 * display DC only, with entries 0 and 255 the anchors above. A
 * memory DC's palette maps colours inside that DC and never reaches the
 * screen; the engine animates entries in its memory DCs' palettes (the
 * lobby's two pen entries, which its chrome is drawn with) and realizes
 * the display DC's once; the animated entries reaching the frame's
 * palette is what recolored the chrome (the red lobby after a drag).
 * Answers how many entries changed, as Windows does; a DC holding the
 * default palette changes nothing. */
int hwh_pal_realize(uint16_t hdc) {
    int di = dc_index(hdc);
    if (di < 0 || di > MAXDC) return 0;
    struct hpal *p = pal_of(g_dc_pal[di]);
    if (!p || !g_dcs[di].is_screen) return 0;
    int changed = 0;
    for (int i = 0; i < p->n; i++) {
        static const uint8_t black[3] = {0, 0, 0}, white[3] = {255, 255, 255};
        const uint8_t *c = p->rgb + i * 3;                  /* R, G, B */
        if (i == 0) c = black;
        else if (i == 255) c = white;
        uint8_t *e = g_pal + i * 4;
        if (e[0] != c[2] || e[1] != c[1] || e[2] != c[0]) changed++;
        e[0] = c[2];   /* B */
        e[1] = c[1];   /* G */
        e[2] = c[0];   /* R */
        e[3] = 0xFF;
    }
    { static int log = -1;                   /* RECOMP_LOG_MSG: each change of the frame's palette */
      extern uint32_t hal_timegettime_ms(void);
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log && changed) fprintf(stderr, "[pal] Realize(hdc=%04X hpal=%04X) changed=%d t=%u\n", hdc, g_dc_pal[di], changed,
                                  (unsigned)hal_timegettime_ms()); }
    return changed;
}


void GDI_SELECTPALETTE(CPU *cpu) { ret16(cpu, 1, 4); }   /* the engine selects through USER's */

/* CreatePolygonRgn (not seen from the engine): a region whose shape this
 * port does not hold; selected, it leaves the DC unclipped. */
void GDI_CREATEPOLYGONRGN(CPU *cpu) { ret16(cpu, (uint16_t)rgn_new(0, 0, 0, 0, 0), 8); }
/* CreateRectRgn(left@6, top@4, right@2, bottom@0) — not among the lifted thunks */
void GDI_CREATERECTRGN(CPU *cpu) {
    int l = (int16_t)a16(cpu, 6), t = (int16_t)a16(cpu, 4), r = (int16_t)a16(cpu, 2), b = (int16_t)a16(cpu, 0);
    if (l > r) { int q = l; l = r; r = q; }
    if (t > b) { int q = t; t = b; b = q; }
    ret16(cpu, (uint16_t)rgn_new(1, l, t, r, b), 8);
}
void GDI_COMBINERGN(CPU *cpu) { ret16(cpu, 1, 8); }
void GDI_EQUALRGN(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_GETRGNBOX(CPU *cpu) { ret16(cpu, 0, 6); }
void GDI_FILLRGN(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_FRAMERGN(CPU *cpu) { ret16(cpu, 1, 10); }
void GDI_PTINREGION(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_RECTINREGIONOLD(CPU *cpu) { ret16(cpu, 1, 6); }
/* IntersectClipRect(hdc@8, left@6, top@4, right@2, bottom@0) — the logical
 * rectangle meets the clip; a DC with no clip starts from its whole surface. */
void GDI_INTERSECTCLIPRECT(CPU *cpu) {
    uint16_t hdc = a16(cpu, 8);
    int di = dc_index(hdc);
    if (di >= 0) {
        int l = (int16_t)a16(cpu, 6), t = (int16_t)a16(cpu, 4);
        int r = (int16_t)a16(cpu, 2), b = (int16_t)a16(cpu, 0);
        dc_to_device(hdc, &l, &t); dc_to_device(hdc, &r, &b);
        if (!g_dcs[di].clip_on) {
            struct gsurf D = dc_surface(hdc);
            g_dcs[di].cl = 0; g_dcs[di].ct = 0; g_dcs[di].cr = D.w; g_dcs[di].cb = D.h; g_dcs[di].clip_on = 1;
        }
        dc_clip_rect(hdc, &l, &t, &r, &b);
        g_dcs[di].cl = l; g_dcs[di].ct = t; g_dcs[di].cr = r; g_dcs[di].cb = b;
    }
    ret16(cpu, (uint16_t)(di >= 0 ? dc_clip_type(di) : 0), 10);
}
/* OffsetClipRgn(hdc@4, X@2, Y@0) — moves the clip (device units) */
void GDI_OFFSETCLIPRGN(CPU *cpu) {
    int di = dc_index(a16(cpu, 4));
    if (di >= 0 && g_dcs[di].clip_on) {
        int x = (int16_t)a16(cpu, 2), y = (int16_t)a16(cpu, 0);
        g_dcs[di].cl += x; g_dcs[di].cr += x; g_dcs[di].ct += y; g_dcs[di].cb += y;
    }
    ret16(cpu, (uint16_t)(di >= 0 ? dc_clip_type(di) : 0), 6);
}
void GDI_OFFSETRGN(CPU *cpu) { ret16(cpu, 1, 6); }
/* SelectClipRgn(hdc@2, hrgn@0) — the clip becomes a copy of the region
 * (device units); a null region removes it. */
void GDI_SELECTCLIPRGN(CPU *cpu) {
    int di = dc_index(a16(cpu, 2));
    uint16_t hrgn = a16(cpu, 0);
    int ri = hrgn ? rgn_index(hrgn) : -1;
    if (di >= 0) {
        if (hrgn && ri >= 0 && g_rgn[ri].has_rect) {
            g_dcs[di].cl = g_rgn[ri].l; g_dcs[di].ct = g_rgn[ri].t;
            g_dcs[di].cr = g_rgn[ri].r; g_dcs[di].cb = g_rgn[ri].b; g_dcs[di].clip_on = 1;
        } else {
            g_dcs[di].clip_on = 0;           /* no region, or one of a shape this port does not hold */
        }
    }
    ret16(cpu, (uint16_t)(di < 0 ? 0 : hrgn && ri < 0 ? 0 : dc_clip_type(di)), 4);
}
void GDI_GETTEXTEXTENT(CPU *cpu) { /* (hdc@6, lpStr@2/4, count@0) → DX:AX extent */
    uint16_t hdc = a16(cpu, 6);
    uint16_t so = a16(cpu, 2), ss = a16(cpu, 4);
    uint16_t count = a16(cpu, 0);
    int di = dc_index(hdc);
    hwh_font_t *f = dc_font(di);
    if (f) {                                  /* the DC's font: its real advance */
        uint8_t buf[256];
        long pen = 0;
        for (unsigned k = 0; k < count; k += sizeof buf) {
            unsigned n = (count - k) < sizeof buf ? (count - k) : sizeof buf;
            for (unsigned j = 0; j < n; j++) buf[j] = mem_read8(cpu, ss, (uint16_t)(so + k + j));
            pen += hwh_font_pen16(f, buf, (int)n);
        }
        int h;
        cpu->ax = (uint16_t)((pen + 8) >> 4);
        hwh_font_metrics(f, &h, NULL, NULL, NULL, NULL, NULL);
        cpu->dx = (uint16_t)h;
    } else {
        /* the 8×8 bitmap font's true cell — runs placed by extent must not
         * overlap (the old 4 px estimate drew every other run over the
         * previous one) */
        cpu->ax = (uint16_t)(8u * count);
        cpu->dx = 8;
    }
    ret(cpu, 8);
}
void GDI_GETTEXTMETRICS(CPU *cpu) {
    /* GetTextMetrics(hdc, lpTM) — pascal left-to-right: lpTM@0/2, hdc@4
     * (frame 6). Win16 system font (VGA): 8x16 fixed, tmHeight=16,
     * tmAscent=13, tmDescent=3, tmAveCharWidth=8, tmMaxCharWidth=8,
     * tmWeight=400. Returning 1 with the struct unfilled left the
     * guest's metrics zeroed (menu text layout garbage). */
    uint16_t toff = a16(cpu, 0), tseg = a16(cpu, 2);
    { int di = dc_index(a16(cpu, 4));
      hwh_font_t *f = dc_font(di);
      /* the DC's font's metrics; with no face at all, the 8×8 bitmap font's cell */
      int h = 8, asc = 6, desc = 2, lead = 0, aw = 8, mw = 8, wt = 400, ital = 0, und = 0;
      if (f) {
          hwh_font_metrics(f, &h, &asc, &desc, &lead, &aw, &mw);
          if (di >= 0 && g_dcs[di].cur_font >= 0) {
              wt = g_fnts[g_dcs[di].cur_font].weight;
              ital = g_fnts[g_dcs[di].cur_font].italic;
              und = g_fnts[g_dcs[di].cur_font].underline;
          }
      }
      if (tseg) {
        wr16(cpu, tseg, (uint16_t)(toff + 0), (uint16_t)h);      /* tmHeight */
        wr16(cpu, tseg, (uint16_t)(toff + 2), (uint16_t)asc);    /* tmAscent */
        wr16(cpu, tseg, (uint16_t)(toff + 4), (uint16_t)desc);   /* tmDescent */
        wr16(cpu, tseg, (uint16_t)(toff + 6), 0);                /* tmInternalLeading */
        wr16(cpu, tseg, (uint16_t)(toff + 8), (uint16_t)lead);   /* tmExternalLeading */
        wr16(cpu, tseg, (uint16_t)(toff + 10), (uint16_t)aw);    /* tmAveCharWidth */
        wr16(cpu, tseg, (uint16_t)(toff + 12), (uint16_t)mw);   /* tmMaxCharWidth */
        wr16(cpu, tseg, (uint16_t)(toff + 14), (uint16_t)wt);   /* tmWeight */
        mem_write8(cpu, tseg, (uint16_t)(toff + 16), (uint8_t)!!ital); /* tmItalic */
        mem_write8(cpu, tseg, (uint16_t)(toff + 17), (uint8_t)!!und);  /* tmUnderlined */
        mem_write8(cpu, tseg, (uint16_t)(toff + 18), 0);         /* tmStruckOut */
        mem_write8(cpu, tseg, (uint16_t)(toff + 19), 0);         /* tmFirstChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 20), 255);       /* tmLastChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 21), 0);         /* tmDefaultChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 22), 32);        /* tmBreakChar */
        /* tmPitchAndFamily: the bitmap font is fixed-pitch modern; a real
         * font is variable pitch */
        mem_write8(cpu, tseg, (uint16_t)(toff + 23), (uint8_t)(f ? 1 : 0x30));
        mem_write8(cpu, tseg, (uint16_t)(toff + 24), 0);         /* tmCharSet: ANSI */
        wr16(cpu, tseg, (uint16_t)(toff + 25), 0);               /* tmOverhang */
        wr16(cpu, tseg, (uint16_t)(toff + 27), 96);              /* tmDigitizedAspectX */
        wr16(cpu, tseg, (uint16_t)(toff + 29), 96);              /* tmDigitizedAspectY */
      }
    }
    ret16(cpu, 1, 6);
}
void GDI_ROUNDRECT(CPU *cpu) { ret16(cpu, 1, 14); }
/* ── Printing ──
 * The Win16 Pascal frames: Escape(lpOutData@0/2, lpInData@4/6, cbInput@8,
 * nEscape@0xA, hdc@0xC); StartDoc(lpDocInfo@0/2, hdc@4);
 * StartPage, EndPage, EndDoc (hdc@0); SetAbortProc(proc@0/2, hdc@4).
 * A page is the printer DC's surface as it stood at EndPage; EndDoc hands
 * the job's pages to the shell. The abort proc is the engine's own: asked
 * between pages, as a driver asks, it brings up the PRINTING box and
 * answers whether to go on. */
static uint8_t **g_pages;          /* the job's pages so far, g_job_w × g_job_h each */
static int g_npages, g_pages_cap, g_job_w, g_job_h, g_job_aborted;
static uint16_t g_job_dc;          /* the DC StartDoc was given; 0 = no job */
static char g_job_title[64];
static uint16_t g_abort_seg, g_abort_off;

extern CPU *g_cpup;                                 /* the live CPU (cpu_platform.c) */
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
static int print_log(void) {
    static int on = -1;
    if (on < 0) on = getenv("RECOMP_LOG_PRINT") ? 1 : 0;
    return on;
}
static void pages_free(void) {
    for (int i = 0; i < g_npages; i++) free(g_pages[i]);
    free(g_pages);
    g_pages = NULL; g_npages = g_pages_cap = 0;
}
/* the printer DC's index when hdc is one in a job, else -1 */
static int job_dc_index(uint16_t hdc) {
    int di = dc_index(hdc);
    return (di >= 0 && g_dcs[di].used && g_dcs[di].is_printer) ? di : -1;
}
static int print_poll_abort(void) {
    if (!g_abort_seg) return 1;
    CPU *cpu = g_cpup;
    uint16_t sp0 = cpu->sp;
    push16(cpu, g_job_dc);
    push16(cpu, 0);                       /* the error code: none */
    push16(cpu, cpu->cs); push16(cpu, 0x0000);   /* a fake far return; the proc cleans its frame */
    dispatch_far(cpu, g_abort_seg, g_abort_off);
    cpu->sp = sp0;
    return cpu->ax != 0;
}
void GDI_ESCAPE(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0xC);
    int esc = (int16_t)a16(cpu, 0xA);
    uint16_t oseg = a16(cpu, 2), ooff = a16(cpu, 0);
    int printer = job_dc_index(hdc) >= 0;
    int r = 1;
    switch (esc) {
    case 12:   /* GETPHYSPAGESIZE: a POINT in device units */
        if (printer && oseg) {
            mem_write16(cpu, oseg, ooff, PRINT_W);
            mem_write16(cpu, oseg, (uint16_t)(ooff + 2), PRINT_H);
        }
        break;
    case 13:   /* GETPRINTINGOFFSET: the unprintable margin — none here */
        if (printer && oseg) {
            mem_write16(cpu, oseg, ooff, 0);
            mem_write16(cpu, oseg, (uint16_t)(ooff + 2), 0);
        }
        break;
    case 3:    /* NEXTBAND: the page prints whole */
        r = 0;
        break;
    default: break;
    }
    if (print_log()) fprintf(stderr, "[print] Escape(%d) hdc=%04X -> %d\n", esc, hdc, r);
    ret16(cpu, (uint16_t)r, 14);
}
void GDI_STARTDOC(CPU *cpu) {               /* (lpDocInfo@0/2, hdc@4) */
    uint16_t hdc = a16(cpu, 4), iseg = a16(cpu, 2), ioff = a16(cpu, 0);
    pages_free();
    g_job_dc = hdc; g_job_aborted = 0; g_job_w = g_job_h = 0;
    g_job_title[0] = 0;
    if (iseg) {                            /* DOCINFO: cbSize, lpszDocName, lpszOutput */
        uint16_t nseg = mem_read16(cpu, iseg, (uint16_t)(ioff + 4)), noff = mem_read16(cpu, iseg, (uint16_t)(ioff + 2));
        int k = 0;
        for (; nseg && k < (int)sizeof g_job_title - 1; k++) {
            uint8_t c = mem_read8(cpu, nseg, (uint16_t)(noff + k));
            if (!c) break;
            g_job_title[k] = (char)c;
        }
        g_job_title[k] = 0;
    }
    if (print_log()) fprintf(stderr, "[print] StartDoc hdc=%04X \"%s\"\n", hdc, g_job_title);
    print_poll_abort();
    ret16(cpu, 1, 6);
}
void GDI_STARTPAGE(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0);
    if (job_dc_index(hdc) >= 0) {
        struct gsurf S = dc_surface(hdc);
        if (S.px) memset(S.px, 255, (size_t)S.w * S.h);     /* a fresh sheet, paper white */
        g_job_w = S.w; g_job_h = S.h;
    }
    g_job_aborted = !print_poll_abort();
    if (print_log() && g_job_aborted) fprintf(stderr, "[print] StartPage: the abort proc said stop\n");
    ret16(cpu, g_job_aborted ? (uint16_t)-1 : 1, 2);
}
void GDI_ENDPAGE(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0);
    if (job_dc_index(hdc) >= 0) {
        struct gsurf S = dc_surface(hdc);
        if (S.px && !g_job_aborted) {
            if (g_npages == g_pages_cap) {
                int cap = g_pages_cap ? g_pages_cap * 2 : 4;
                uint8_t **p = (uint8_t **)realloc(g_pages, (size_t)cap * sizeof *p);
                if (p) { g_pages = p; g_pages_cap = cap; }
            }
            if (g_npages < g_pages_cap) {
                uint8_t *page = (uint8_t *)malloc((size_t)S.w * S.h);
                if (page) { memcpy(page, S.px, (size_t)S.w * S.h); g_pages[g_npages++] = page; }
            }
        }
    }
    if (print_log()) fprintf(stderr, "[print] EndPage hdc=%04X -> page %d\n", hdc, g_npages);
    ret16(cpu, 1, 2);
}
void GDI_ENDDOC(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0);
    extern int hwh_app_print_pages(const char *title, const uint8_t * const *pages, int n, int w, int h,
                                   int dpi, const uint8_t *pal_bgra);
    if (print_log()) fprintf(stderr, "[print] EndDoc hdc=%04X pages=%d %dx%d%s\n",
                             hdc, g_npages, g_job_w, g_job_h, g_job_aborted ? " (aborted)" : "");
    if (!g_job_aborted && g_npages > 0)
        hwh_app_print_pages(g_job_title, (const uint8_t * const *)g_pages, g_npages, g_job_w, g_job_h,
                            PRINT_DPI, g_print_pal);
    pages_free();
    g_job_dc = 0;
    ret16(cpu, 1, 2);
}
void GDI_SETABORTPROC(CPU *cpu) {           /* (proc@0/2, hdc@4) */
    g_abort_off = a16(cpu, 0); g_abort_seg = a16(cpu, 2);
    ret16(cpu, 1, 6);
}
/* The Win16 PRINTDLG: lStructSize@0, hwndOwner@4, hDevMode@6, hDevNames@8,
 * hDC@0xA, Flags@0xC, nFromPage@0x10, nToPage@0x12, nMinPage@0x14,
 * nMaxPage@0x16, nCopies@0x18. PD_PRINTSETUP (0x40) asks for the page
 * setup sheet and no DC; PD_RETURNDC (0x100) for a printer DC. The
 * DEVMODE and DEVNAMES it hands back are GlobalAlloc'd blocks, as the
 * dialog's are: the DEVNAMES names the driver, the device and the port,
 * the DEVMODE is the 3.0 record with the page set up portrait on Letter.
 * RECOMP_PRINT_AUTO answers OK with no panel (a scripted run's route);
 * a background run without it opens nothing and cancels. */
void COMMDLG_PRINTDLG(CPU *cpu) {
    extern uint16_t hal_global_alloc(uint32_t bytes, uint16_t wflags);
    extern int hwh_app_print_dialog(int setup, char *device, int device_sz, int *from, int *to, int *copies);
    uint16_t seg = a16(cpu, 2), off = a16(cpu, 0);
    if (!seg) { ret16(cpu, 0, 4); return; }
    uint32_t flags = mem_read32(cpu, seg, off + 0x0C);
    int setup = (flags & 0x40) != 0;
    int from = mem_read16(cpu, seg, (uint16_t)(off + 0x10)), to = mem_read16(cpu, seg, (uint16_t)(off + 0x12));
    int copies = mem_read16(cpu, seg, (uint16_t)(off + 0x18));
    char device[32] = "Hollywood High Printer";
    const char *auto_answer = getenv("RECOMP_PRINT_AUTO");
    int ok = 0;
    if (auto_answer && *auto_answer) ok = 1;
    else if (!getenv("RECOMP_BACKGROUND")) ok = hwh_app_print_dialog(setup, device, sizeof device, &from, &to, &copies);
    fprintf(stderr, "[commdlg] PrintDlg flags=%08lX (%s) -> %s\n", (unsigned long)flags,
            setup ? "Print Setup" : "Print", ok ? "ok" : "cancelled");
    if (!ok) { ret16(cpu, 0, 4); return; }

    uint16_t dn = hal_global_alloc(64, 0x0040), dm = hal_global_alloc(132, 0x0040);
    if (!dn || !dm) { ret16(cpu, 0, 4); return; }
    {   /* DEVNAMES: four offsets, then the driver, the device and the port */
        uint8_t *d = gflat(cpu, dn, 0);
        const char *names[3] = { "WINSPOOL", device, "PORTPROMPT:" };
        int pos = 8;
        for (int i = 0; i < 3; i++) {
            size_t len = strlen(names[i]) + 1;
            d[i * 2] = (uint8_t)pos; d[i * 2 + 1] = (uint8_t)(pos >> 8);
            memcpy(d + pos, names[i], len);
            pos += (int)len;
        }
        d[6] = 1;                                    /* wDefault: DN_DEFAULTPRINTER */
    }
    {   /* DEVMODE */
        uint8_t *m = gflat(cpu, dm, 0);              /* GMEM_ZEROINIT: every field 0 */
        size_t n = strlen(device);
        memcpy(m, device, n < 32 ? n : 31);
        mem_write16(cpu, dm, 32, 0x0300);            /* dmSpecVersion */
        mem_write16(cpu, dm, 34, 0x0300);            /* dmDriverVersion */
        mem_write16(cpu, dm, 36, 68);                /* dmSize */
        mem_write16(cpu, dm, 40, 0x0001 | 0x0002 | 0x0100 | 0x0800);   /* orientation, paper, copies, quality */
        mem_write16(cpu, dm, 44, 1);                 /* dmOrientation: portrait */
        mem_write16(cpu, dm, 46, 1);                 /* dmPaperSize: Letter */
        mem_write16(cpu, dm, 52, 100);               /* dmScale */
        mem_write16(cpu, dm, 54, (uint16_t)copies);  /* dmCopies */
        mem_write16(cpu, dm, 56, 7);                 /* dmDefaultSource: automatic */
        mem_write16(cpu, dm, 58, PRINT_DPI);         /* dmPrintQuality, dots to the inch */
        mem_write16(cpu, dm, 60, 1);                 /* dmColor: colour */
        mem_write16(cpu, dm, 62, 1);                 /* dmDuplex: simplex */
    }
    mem_write16(cpu, seg, (uint16_t)(off + 6), dm);
    mem_write16(cpu, seg, (uint16_t)(off + 8), dn);
    if (!setup && (flags & 0x0100)) {
        uint16_t h = dc_alloc(1, "PrintDlg DC");
        mem_write16(cpu, seg, (uint16_t)(off + 0x0A), h);
    }
    if (flags & 0x2) {                               /* PD_PAGENUMS: the range asked for */
        mem_write16(cpu, seg, (uint16_t)(off + 0x10), (uint16_t)from);
        mem_write16(cpu, seg, (uint16_t)(off + 0x12), (uint16_t)to);
    }
    mem_write16(cpu, seg, (uint16_t)(off + 0x18), (uint16_t)copies);
    ret16(cpu, 1, 4);
}
void GDI_UNREALIZEOBJECT(CPU *cpu) { ret16(cpu, 1, 2); }
void GDI_GETSYSTEMPALETTEENTRIES(CPU *cpu) { ret16(cpu, 0, 10); }
void GDI_GETSYSTEMPALETTEUSE(CPU *cpu) { ret16(cpu, 0, 2); }
void GDI_SETSYSTEMPALETTEUSE(CPU *cpu) { ret16(cpu, 0, 4); }
/* ── Coordinate origins. Argument law for these (and every shim entry):
 * the engine pushes API arguments LEFT TO RIGHT, so the first parameter
 * sits at the TOP of the argument area (law: BitBlt's hdcDst@18 … rop@2:0;
 * seg080_3278's `push hdc / push X / push Y / push NULL`). ── */
/* GetViewportOrgEx(hdc@4, lpPoint@2/0) → POINT {x, y}; purge 6. */
void GDI_GETVIEWPORTORGEX(CPU *cpu) {
    uint16_t oseg = a16(cpu, 2), ooff = a16(cpu, 0);
    int x = 0, y = 0;
    dc_org_get(a16(cpu, 4), 0, &x, &y);
    if (oseg) { wr16(cpu, oseg, ooff, (uint16_t)x); wr16(cpu, oseg, (uint16_t)(ooff + 2), (uint16_t)y); }
    ret16(cpu, 1, 6);
}
/* GetWindowOrgEx(hdc@4, lpPoint@2/0) → POINT {x, y}; purge 6. */
void GDI_GETWINDOWORGEX(CPU *cpu) {
    uint16_t oseg = a16(cpu, 2), ooff = a16(cpu, 0);
    int x = 0, y = 0;
    dc_org_get(a16(cpu, 4), 1, &x, &y);
    if (oseg) { wr16(cpu, oseg, ooff, (uint16_t)x); wr16(cpu, oseg, (uint16_t)(ooff + 2), (uint16_t)y); }
    ret16(cpu, 1, 6);
}
/* SetViewportOrgEx(hdc@8, X@6, Y@4, lpPoint@2/0) → BOOL; purge 10.
 * The engine passes X = −rect.left, Y = −rect.top (seg080_3278). */
void GDI_SETVIEWPORTORGEX(CPU *cpu) {
    uint16_t hdc = a16(cpu, 8);
    int x = (int16_t)a16(cpu, 6), y = (int16_t)a16(cpu, 4);
    uint16_t oseg = a16(cpu, 2), ooff = a16(cpu, 0);
    int ox = 0, oy = 0;
    dc_org_get(hdc, 0, &ox, &oy);
    if (oseg) { wr16(cpu, oseg, ooff, (uint16_t)ox); wr16(cpu, oseg, (uint16_t)(ooff + 2), (uint16_t)oy); }
    dc_org_set(hdc, 0, x, y);
    { static int n; if (n++ < 12)
        fprintf(stderr, "[gdi16] SetViewportOrgEx(DC%u, %d, %d) old=(%d,%d)\n", hdc, x, y, ox, oy); }
    ret16(cpu, 1, 10);
}
/* SetWindowOrgEx(hdc@8, X@6, Y@4, lpPoint@2/0) → BOOL; purge 10. */
void GDI_SETWINDOWORGEX(CPU *cpu) {
    uint16_t hdc = a16(cpu, 8);
    int x = (int16_t)a16(cpu, 6), y = (int16_t)a16(cpu, 4);
    uint16_t oseg = a16(cpu, 2), ooff = a16(cpu, 0);
    int ox = 0, oy = 0;
    dc_org_get(hdc, 1, &ox, &oy);
    if (oseg) { wr16(cpu, oseg, ooff, (uint16_t)ox); wr16(cpu, oseg, (uint16_t)(ooff + 2), (uint16_t)oy); }
    dc_org_set(hdc, 1, x, y);
    { static int n; if (n++ < 12)
        fprintf(stderr, "[gdi16] SetWindowOrgEx(DC%u, %d, %d) old=(%d,%d)\n", hdc, x, y, ox, oy); }
    ret16(cpu, 1, 10);
}

/* GDI.65 CreateRectRgnIndirect — a region handle holding the RECT (lpRect@0/2) */
void GDI_CREATERECTRGNINDIRECT(CPU *cpu) {
    uint16_t s = a16(cpu, 2), o = a16(cpu, 0);
    int l = 0, t = 0, r = 0, b = 0;
    if (s) {
        l = (int16_t)mem_read16(cpu, s, o); t = (int16_t)mem_read16(cpu, s, (uint16_t)(o + 2));
        r = (int16_t)mem_read16(cpu, s, (uint16_t)(o + 4)); b = (int16_t)mem_read16(cpu, s, (uint16_t)(o + 6));
    }
    if (l > r) { int q = l; l = r; r = q; }
    if (t > b) { int q = t; t = b; b = q; }
    ret16(cpu, (uint16_t)rgn_new(1, l, t, r, b), 4);
}

/* GDI.77 GetClipBox(hdc@4, lpRect@0/2) — the DC's clip rectangle in logical
 * units, and the region type; with no clip, the whole 640x460 surface. */
void GDI_GETCLIPBOX(CPU *cpu) {
    uint32_t rp = a32(cpu, 0);
    uint16_t rs = (uint16_t)(rp >> 16), ro = (uint16_t)rp, hdc = a16(cpu, 4);
    int l = 0, t = 0, r = 640, b = 460, di = dc_index(hdc);
    if (!dc_clip_rect(hdc, &l, &t, &r, &b)) { l = t = 0; }          /* an empty clip: an empty box at the origin */
    if (di >= 0) { l -= g_dcs[di].vo_x - g_dcs[di].wo_x; r -= g_dcs[di].vo_x - g_dcs[di].wo_x;
                   t -= g_dcs[di].vo_y - g_dcs[di].wo_y; b -= g_dcs[di].vo_y - g_dcs[di].wo_y; }
    if (rs) {
        wr16(cpu, rs, ro, (uint16_t)l);
        wr16(cpu, rs, (uint16_t)(ro + 2), (uint16_t)t);
        wr16(cpu, rs, (uint16_t)(ro + 4), (uint16_t)r);
        wr16(cpu, rs, (uint16_t)(ro + 6), (uint16_t)b);
    }
    ret16(cpu, (uint16_t)(di >= 0 ? dc_clip_type(di) : 1), 6);
}

/* GDI.35 StretchBlt — silent (the offscreen buffer is empty pre-activity) */
/* StretchBlt (Borland order, purge 24 — law: seg063_0724's pushes):
 * hdcDest@22, xDest@20, yDest@18, wDest@16, hDest@14, hdcSrc@12,
 * xSrc@10, ySrc@8, wSrc@6, hSrc@4, rop@2:0. Equal sizes = the BitBlt
 * path; otherwise nearest-neighbour. The engine's generic rect-to-rect
 * blit (seg063) and the strip blitter (seg080) route through here —
 * with the old success-only stub every such draw vanished. */
void GDI_STRETCHBLT(CPU *cpu) {

    uint16_t dst_dc = a16(cpu, 22);
    int dx = (int16_t)a16(cpu, 20), dy = (int16_t)a16(cpu, 18);
    uint16_t dw = a16(cpu, 16), dh = a16(cpu, 14);
    uint16_t src_dc = a16(cpu, 12);
    int sx = (int16_t)a16(cpu, 10), sy = (int16_t)a16(cpu, 8);
    uint16_t sw = a16(cpu, 6), sh = a16(cpu, 4);
    uint32_t rop = ((uint32_t)a16(cpu, 2) << 16) | (uint32_t)a16(cpu, 0);
    dc_to_device(dst_dc, &dx, &dy);      /* logical → device */
    dc_to_device(src_dc, &sx, &sy);
    { static int sn; if (sn++ < 12)
        fprintf(stderr, "[stretchblt] #%d rop=%06X dst=%04X (%d,%d) %ux%u <- src=%04X (%d,%d) %ux%u\n",
                sn, rop & 0xFFFFFF, dst_dc, dx, dy, dw, dh, src_dc, sx, sy, sw, sh); }
    blt_seed_live(cpu);
    int mono = blt_src_mono(src_dc);
    struct gsurf D = dc_surface(dst_dc), S = dc_surface(src_dc);
    if (D.px && S.px && sw && sh && dw && dh) {
        uint32_t code = rop_index(rop);
        int dmono = blt_src_mono(dst_dc);
        uint8_t bki = dc_bk_index(src_dc);
        int pat = dc_brush_index(dc_index(dst_dc));
        int clipbox[4];                        /* the destination's clip rectangle */
        const int *clip = dc_clip(dst_dc, &clipbox[0], &clipbox[1], &clipbox[2], &clipbox[3]) ? clipbox : NULL;
        for (int r = 0; r < (int)dh; r++) {
            int sr = sy + (int)((uint32_t)r * sh / dh);
            if (sr < 0 || sr >= S.h) continue;
            for (int c = 0; c < (int)dw; c++) {
                int sc = sx + (int)((uint32_t)c * sw / dw);
                if (sc < 0 || sc >= S.w) continue;
                int dr = dy + r, dc2 = dx + c;
                if (dr < 0 || dr >= D.h || dc2 < 0 || dc2 >= D.w) continue;
                if (clip && (dr < clip[1] || dr >= clip[3] || dc2 < clip[0] || dc2 >= clip[2])) continue;
                uint8_t sv = S.px[(size_t)sr * S.w + sc];
                if (mono) sv = sv ? 0xFF : 0x00;
                else if (dmono) sv = (sv == bki) ? 0xFF : 0x00;
                size_t di = (size_t)dr * D.w + dc2;
                uint8_t dpre = D.px[di];
                uint8_t dv = dmono ? (dpre ? 0xFF : 0x00) : dpre;
                if (code != ROP_LEAVE) dv = rop3(code, dv, sv, pat);
                D.px[di] = dmono ? (uint8_t)(dv ? 1 : 0) : dv;
            }
        }
    }
    ret16(cpu, 1, 24);
}

/* KERNEL.16 GlobalRealloc — same handle when the new size fits (the bump
 * allocator never moves a block); grow -> new block, copy, old block released.
 * law: pcrecomp runtime/win16/host/win16_impl.c:142-160.
 * The copy is min(old, new) with `old` = the size GlobalAlloc recorded for the
 * handle (kernel16_mac.c g_sel_size). */
extern uint32_t g_sel_size[0x10000];
extern CPU *hal_cpu(void);

/* GlobalRealloc(hMem@a16(6), dwBytes@a32(2), wFlags@0) -> handle; CF on failure.
 * A handle with no recorded size is not a block this kernel handed out: real
 * KERNEL fails the call. Report it (bounded) instead of handing back an
 * empty block silently, as the capped table did. */
void KERNEL_GLOBALREALLOC(CPU *cpu) {
    uint16_t hmem = a16(cpu, 6);
    uint32_t bytes = a32(cpu, 2);
    if (bytes == 0) bytes = 1;
    CPU *c = hal_cpu();
    uint32_t old = hmem ? g_sel_size[hmem] : 0;
    if (!old && hmem) {
        static int told;
        if (told++ < 8) fprintf(stderr, "[kernel16] GlobalReAlloc: handle %04X has no recorded size (%u bytes requested) -> empty block\n",
                                hmem, (unsigned)bytes);
    }
    if (bytes <= old && hmem) {
        cpu->ax = hmem;
    } else {
        uint16_t nsel = 0;
        uint32_t base = (c->heap_next + 0xFu) & ~0xFu;
        if (base + bytes <= c->heap_end && c->next_sel != 0) {
            c->heap_next = base + bytes;
            nsel = c->next_sel++;
            c->sel_base[nsel] = base;
            for (uint32_t off = 0x10000u; off < bytes; off += 0x10000u) {
                uint16_t tile = (uint16_t)(nsel + (off >> 16));
                if (tile == 0) break;
                c->sel_base[tile] = base + off;
            }
            if (c->next_sel <= nsel + (bytes >> 16)) c->next_sel = nsel + 1 + (uint16_t)(bytes >> 16);
            if (hmem) {
                memmove(c->mem + base, c->mem + c->sel_base[hmem], old < bytes ? old : bytes);
                g_sel_size[hmem] = 0;
            }
            g_sel_size[nsel] = bytes;
            if (a16(cpu, 0) & 0x0040) memset(c->mem + base, 0, bytes);  /* GMEM_ZEROINIT */
        }
        cpu->ax = nsel;
    }
    if (cpu->ax) cpu->flags &= ~FLAG_CF; else cpu->flags |= FLAG_CF;
    ret(cpu, 8);
}
