/* app_shell_linux.c — Linux GTK3 + Cairo + libpng shell implementing all of
 * recomp/app/app_shell.h.
 *
 * Works natively on both X11 and Wayland (and under Xvfb for headless/smoke
 * testing). Provides:
 *   - GtkWindow with native GtkMenuBar + 640x460 Cairo GtkDrawingArea
 *     (nearest-neighbor scaling, aspect-preserving letterboxing)
 *   - Mouse, scroll wheel, keyboard, and GtkIMMulticontext UTF-16 text input
 *   - Windows 3.1 hourglass + custom 32x32 monochrome AND/XOR cursors
 *   - Native GtkMessageDialog, modal Win16 RT_DIALOGs, GtkFileChooserDialog,
 *     xdg-open URL/help launcher, GtkPrintOperation, and thread-safe PNG export
 */
#include <ctype.h>
#include <errno.h>
#include <math.h>
#include <png.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#include <gtk/gtk.h>
#include <gdk/gdkkeysyms.h>

#include "../app/app_shell.h"
#include "../hal/input_mac.h"

static const int kClientW = 640;
static const int kClientH = 460;

static int              g_gtk_ready;
static GtkWidget       *g_win;
static GtkWidget       *g_vbox;
static GtkWidget       *g_menubar;
static GtkWidget       *g_canvas;
static GtkIMContext    *g_im;
static uint8_t          g_frame[640 * 460 * 4];
static cairo_surface_t *g_surface;
static int              g_frame_valid;
static double           g_draw_ox = 0.0, g_draw_oy = 0.0;
static double           g_draw_sw = 640.0, g_draw_sh = 460.0;
static int              g_vk_down;

static GdkCursor *g_cur_current;
static GdkCursor *g_cur_blank;
static GdkCursor *g_cur_arrow;
static GdkCursor *g_cur_ibeam;
static GdkCursor *g_cur_cross;
static GdkCursor *g_cur_wait;
static GdkCursor *g_cur_mono;
static struct hwh_cursor_mono g_last_mono;
static int        g_last_mono_valid;

static int is_background(void) {
    static int b = -1;
    if (b < 0) b = getenv("RECOMP_BACKGROUND") ? 1 : 0;
    return b != 0;
}

static double now_sec(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

static int ensure_gtk(void) {
    if (g_gtk_ready) return 1;
    int argc = 0;
    char **argv = NULL;
    if (!gtk_init_check(&argc, &argv)) {
        fprintf(stderr, "[surface] gtk_init_check failed (DISPLAY=%s, WAYLAND_DISPLAY=%s)\n",
                getenv("DISPLAY") ? getenv("DISPLAY") : "",
                getenv("WAYLAND_DISPLAY") ? getenv("WAYLAND_DISPLAY") : "");
        return 0;
    }
    g_gtk_ready = 1;
    return 1;
}

/* ── Modifier & Key mapping (GDK → Windows VK) ── */
static int modifier_flags(guint state) {
    int m = 0;
    if (state & GDK_SHIFT_MASK)   m |= HWH_MOD_SHIFT;
    if (state & GDK_CONTROL_MASK) m |= HWH_MOD_CONTROL;
    if (state & GDK_MOD1_MASK)    m |= HWH_MOD_ALT;
    if (state & GDK_SUPER_MASK)   m |= HWH_MOD_COMMAND;
    return m;
}

static int windows_vk_special(guint kv) {
    switch (kv) {
        case GDK_KEY_Return: case GDK_KEY_KP_Enter: return 0x0D;
        case GDK_KEY_Tab: case GDK_KEY_ISO_Left_Tab: case GDK_KEY_KP_Tab: return 0x09;
        case GDK_KEY_BackSpace: return 0x08;
        case GDK_KEY_Delete: case GDK_KEY_KP_Delete: return 0x2E;
        case GDK_KEY_Escape: return 0x1B;
        case GDK_KEY_Left: case GDK_KEY_KP_Left: return 0x25;
        case GDK_KEY_Up: case GDK_KEY_KP_Up: return 0x26;
        case GDK_KEY_Right: case GDK_KEY_KP_Right: return 0x27;
        case GDK_KEY_Down: case GDK_KEY_KP_Down: return 0x28;
        case GDK_KEY_Home: case GDK_KEY_KP_Home: return 0x24;
        case GDK_KEY_End: case GDK_KEY_KP_End: return 0x23;
        case GDK_KEY_Page_Up: case GDK_KEY_KP_Page_Up: return 0x21;
        case GDK_KEY_Page_Down: case GDK_KEY_KP_Page_Down: return 0x22;
        case GDK_KEY_Insert: case GDK_KEY_KP_Insert: return 0x2D;
        case GDK_KEY_F1:  return 0x70;
        case GDK_KEY_F2:  return 0x71;
        case GDK_KEY_F3:  return 0x72;
        case GDK_KEY_F4:  return 0x73;
        case GDK_KEY_F5:  return 0x74;
        case GDK_KEY_F6:  return 0x75;
        case GDK_KEY_F7:  return 0x76;
        case GDK_KEY_F8:  return 0x77;
        case GDK_KEY_F9:  return 0x78;
        case GDK_KEY_F10: return 0x79;
        case GDK_KEY_F11: return 0x7A;
        case GDK_KEY_F12: return 0x7B;
        default: return 0;
    }
}

static int windows_vk_alnum(guint kv) {
    if (kv >= 'a' && kv <= 'z') return (int)(kv - 'a' + 'A');
    if (kv >= 'A' && kv <= 'Z') return (int)kv;
    if (kv >= '0' && kv <= '9') return (int)kv;
    return 0;
}

static void emit_utf8_text(const char *utf8) {
    if (!utf8 || !*utf8) return;
    glong n16 = 0;
    gunichar2 *u16 = g_utf8_to_utf16(utf8, -1, NULL, &n16, NULL);
    if (!u16) return;
    for (glong i = 0; i < n16; ) {
        int count = 1;
        if (u16[i] >= 0xD800 && u16[i] <= 0xDBFF && i + 1 < n16 &&
            u16[i + 1] >= 0xDC00 && u16[i + 1] <= 0xDFFF)
            count = 2;
        uint16_t units[2] = { u16[i], count == 2 ? u16[i + 1] : 0 };
        hwh_input_text(units, count);
        i += count;
    }
    g_free(u16);
}

static void on_im_commit(GtkIMContext *im, const gchar *str, gpointer ud) {
    (void)im; (void)ud;
    emit_utf8_text(str);
}

static void update_im_cursor(void) {
    if (!g_im || !g_canvas) return;
    int x = kClientW / 2, y = kClientH / 2, h = 12;
    hwh_input_caret_rect(&x, &y, &h);
    GdkRectangle r;
    r.x = (int)(g_draw_ox + x * g_draw_sw / kClientW);
    r.y = (int)(g_draw_oy + y * g_draw_sh / kClientH);
    r.width = 1;
    r.height = (int)(h * g_draw_sh / kClientH);
    if (r.height < 1) r.height = 1;
    gtk_im_context_set_cursor_location(g_im, &r);
}

/* ── Coordinate mapping (widget → 640x460 client space) ── */
static void to_client(double wx, double wy, int *cx, int *cy) {
    double fx = (g_draw_sw > 0.0) ? ((wx - g_draw_ox) * kClientW / g_draw_sw) : wx;
    double fy = (g_draw_sh > 0.0) ? ((wy - g_draw_oy) * kClientH / g_draw_sh) : wy;
    int ix = (int)floor(fx);
    int iy = (int)floor(fy);
    if (ix < 0) ix = 0; else if (ix >= kClientW) ix = kClientW - 1;
    if (iy < 0) iy = 0; else if (iy >= kClientH) iy = kClientH - 1;
    *cx = ix;
    *cy = iy;
}

/* ── Canvas callbacks ── */
void hwh_app_present_bgra(const uint8_t *bgra, int w, int h) {
    if (!bgra || w != kClientW || h != kClientH) return;
    memcpy(g_frame, bgra, sizeof g_frame);
    g_frame_valid = 1;
    if (g_canvas) gtk_widget_queue_draw(g_canvas);
}

static gboolean on_draw(GtkWidget *widget, cairo_t *cr, gpointer ud) {
    (void)ud;
    int aw = gtk_widget_get_allocated_width(widget);
    int ah = gtk_widget_get_allocated_height(widget);
    if (aw <= 0 || ah <= 0) return FALSE;

    /* Aspect-preserving fit inside the canvas; letterbox black if resized. */
    double sx = (double)aw / (double)kClientW;
    double sy = (double)ah / (double)kClientH;
    double scale = sx < sy ? sx : sy;
    if (scale <= 0.0) scale = 1.0;
    double sw = (double)kClientW * scale;
    double sh = (double)kClientH * scale;
    double ox = floor(((double)aw - sw) * 0.5);
    double oy = floor(((double)ah - sh) * 0.5);
    g_draw_ox = ox; g_draw_oy = oy;
    g_draw_sw = sw; g_draw_sh = sh;

    cairo_set_source_rgb(cr, 0.0, 0.0, 0.0);
    cairo_paint(cr);

    if (g_frame_valid && g_surface) {
        cairo_surface_mark_dirty(g_surface);
        cairo_save(cr);
        cairo_translate(cr, ox, oy);
        cairo_scale(cr, scale, scale);
        cairo_set_source_surface(cr, g_surface, 0.0, 0.0);
        cairo_pattern_set_filter(cairo_get_source(cr), CAIRO_FILTER_NEAREST);
        cairo_rectangle(cr, 0.0, 0.0, (double)kClientW, (double)kClientH);
        cairo_fill(cr);
        cairo_restore(cr);
    }
    return FALSE;
}

static gboolean on_motion(GtkWidget *w, GdkEventMotion *ev, gpointer ud) {
    (void)w; (void)ud;
    int x, y;
    to_client(ev->x, ev->y, &x, &y);
    int buttons = (ev->state & GDK_BUTTON1_MASK) ? 1 : 0;
    hwh_input_mouse(HWH_MOUSE_MOVE, x, y, buttons, modifier_flags(ev->state));
    return TRUE;
}

static gboolean on_button_press(GtkWidget *w, GdkEventButton *ev, gpointer ud) {
    (void)ud;
    if (ev->type != GDK_BUTTON_PRESS) return TRUE; /* double-clicks handled by engine timer */
    gtk_widget_grab_focus(w);
    int x, y;
    to_client(ev->x, ev->y, &x, &y);
    int mods = modifier_flags(ev->state);
    if (ev->button == 1)
        hwh_input_mouse(HWH_MOUSE_DOWN, x, y, 1, mods);
    else if (ev->button == 3)
        hwh_input_mouse(HWH_MOUSE_RDOWN, x, y, 0, mods);
    return TRUE;
}

static gboolean on_button_release(GtkWidget *w, GdkEventButton *ev, gpointer ud) {
    (void)w; (void)ud;
    int x, y;
    to_client(ev->x, ev->y, &x, &y);
    int mods = modifier_flags(ev->state);
    if (ev->button == 1)
        hwh_input_mouse(HWH_MOUSE_UP, x, y, 0, mods);
    else if (ev->button == 3)
        hwh_input_mouse(HWH_MOUSE_RUP, x, y, 0, mods);
    return TRUE;
}

static gboolean on_scroll(GtkWidget *w, GdkEventScroll *ev, gpointer ud) {
    (void)w; (void)ud;
    int x, y;
    to_client(ev->x, ev->y, &x, &y);
    double dx = 0.0, dy = 0.0;
    int precise = 0;
    if (ev->direction == GDK_SCROLL_UP) dy = 1.0;
    else if (ev->direction == GDK_SCROLL_DOWN) dy = -1.0;
    else if (ev->direction == GDK_SCROLL_LEFT) dx = 1.0;
    else if (ev->direction == GDK_SCROLL_RIGHT) dx = -1.0;
    else if (ev->direction == GDK_SCROLL_SMOOTH) {
        precise = 1;
        dx = -ev->delta_x * 12.0;
        dy = -ev->delta_y * 12.0;
    }
    hwh_input_wheel(x, y, precise, dx, dy, HWH_WHEEL_CHANGED, modifier_flags(ev->state));
    return TRUE;
}

static gboolean on_key_press(GtkWidget *w, GdkEventKey *ev, gpointer ud) {
    (void)w; (void)ud;
    int mods = modifier_flags(ev->state);
    /* Ctrl/Alt combos go directly to the engine's Win16 accelerator table
     * (Ctrl+C/X/V/A/Z/N/O/W/S/P, Alt+F4). */
    if ((mods & (HWH_MOD_CONTROL | HWH_MOD_ALT)) && !(mods & HWH_MOD_COMMAND)) {
        int vk = windows_vk_special(ev->keyval);
        if (!vk) vk = windows_vk_alnum(ev->keyval);
        if (vk) {
            g_vk_down = vk;
            hwh_input_key(vk, 1, mods);
            return TRUE;
        }
    }
    int svk = windows_vk_special(ev->keyval);
    if (svk) {
        g_vk_down = svk;
        hwh_input_key(svk, 1, mods);
        return TRUE;
    }
    if (g_im) {
        update_im_cursor();
        if (gtk_im_context_filter_keypress(g_im, ev))
            return TRUE;
    }
    guint32 uc = gdk_keyval_to_unicode(ev->keyval);
    if (uc >= 0x20 && uc != 0x7F) {
        char buf[8];
        int n = g_unichar_to_utf8(uc, buf);
        if (n > 0) {
            buf[n] = 0;
            emit_utf8_text(buf);
            return TRUE;
        }
    }
    return FALSE;
}

static gboolean on_key_release(GtkWidget *w, GdkEventKey *ev, gpointer ud) {
    (void)w; (void)ud;
    int vk = g_vk_down;
    g_vk_down = 0;
    if (!vk) vk = windows_vk_special(ev->keyval);
    if (vk) {
        hwh_input_key(vk, 0, modifier_flags(ev->state));
        return TRUE;
    }
    if (g_im && gtk_im_context_filter_keypress(g_im, ev))
        return TRUE;
    return FALSE;
}

static gboolean on_focus_in(GtkWidget *w, GdkEventFocus *ev, gpointer ud) {
    (void)w; (void)ev; (void)ud;
    if (g_im) gtk_im_context_focus_in(g_im);
    return FALSE;
}

static gboolean on_focus_out(GtkWidget *w, GdkEventFocus *ev, gpointer ud) {
    (void)w; (void)ev; (void)ud;
    if (g_im) gtk_im_context_focus_out(g_im);
    return FALSE;
}

static gboolean on_delete_event(GtkWidget *w, GdkEvent *ev, gpointer ud) {
    (void)w; (void)ev; (void)ud;
    hal_msg_post(hal_main_hwnd(), 0x0010 /* WM_CLOSE */, 0, 0);
    return TRUE; /* let the engine decide whether to exit */
}

static void on_canvas_realize(GtkWidget *w, gpointer ud) {
    (void)ud;
    GdkWindow *gw = gtk_widget_get_window(w);
    if (g_im && gw) gtk_im_context_set_client_window(g_im, gw);
    if (g_cur_current && gw) gdk_window_set_cursor(gw, g_cur_current);
}

static void load_window_icon(GtkWindow *win) {
    static const char *const paths[] = {
        "extracted/ICONS/progicon_32x32_4bpp.bmp",
        "../extracted/ICONS/progicon_32x32_4bpp.bmp",
        NULL
    };
    for (int i = 0; paths[i]; i++) {
        GdkPixbuf *pb = gdk_pixbuf_new_from_file(paths[i], NULL);
        if (pb) {
            gtk_window_set_icon(win, pb);
            g_object_unref(pb);
            return;
        }
    }
}

int hwh_app_open_window(int w, int h, const char *title) {
    if (!ensure_gtk()) return -1;

    g_surface = cairo_image_surface_create_for_data(
        g_frame, CAIRO_FORMAT_RGB24, kClientW, kClientH, kClientW * 4);

    g_win = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(g_win), title && *title ? title : "Hollywood High");
    gtk_window_set_position(GTK_WINDOW(g_win), GTK_WIN_POS_CENTER);
    gtk_window_set_resizable(GTK_WINDOW(g_win), TRUE);
    load_window_icon(GTK_WINDOW(g_win));
    if (is_background()) {
        gtk_window_set_focus_on_map(GTK_WINDOW(g_win), FALSE);
        gtk_window_set_accept_focus(GTK_WINDOW(g_win), FALSE);
    }
    g_signal_connect(g_win, "delete-event", G_CALLBACK(on_delete_event), NULL);

    g_vbox = gtk_box_new(GTK_ORIENTATION_VERTICAL, 0);
    gtk_container_add(GTK_CONTAINER(g_win), g_vbox);

    g_menubar = gtk_menu_bar_new();
    gtk_box_pack_start(GTK_BOX(g_vbox), g_menubar, FALSE, FALSE, 0);

    g_canvas = gtk_drawing_area_new();
    gtk_widget_set_size_request(g_canvas, w > 0 ? w : kClientW, h > 0 ? h : kClientH);
    gtk_widget_set_hexpand(g_canvas, TRUE);
    gtk_widget_set_vexpand(g_canvas, TRUE);
    gtk_widget_set_can_focus(g_canvas, TRUE);
    gtk_widget_add_events(g_canvas,
        GDK_POINTER_MOTION_MASK | GDK_BUTTON_PRESS_MASK | GDK_BUTTON_RELEASE_MASK |
        GDK_SCROLL_MASK | GDK_SMOOTH_SCROLL_MASK |
        GDK_KEY_PRESS_MASK | GDK_KEY_RELEASE_MASK | GDK_FOCUS_CHANGE_MASK);
    gtk_box_pack_start(GTK_BOX(g_vbox), g_canvas, TRUE, TRUE, 0);

    g_im = gtk_im_multicontext_new();
    g_signal_connect(g_im, "commit", G_CALLBACK(on_im_commit), NULL);

    g_signal_connect(g_canvas, "draw", G_CALLBACK(on_draw), NULL);
    g_signal_connect(g_canvas, "realize", G_CALLBACK(on_canvas_realize), NULL);
    g_signal_connect(g_canvas, "motion-notify-event", G_CALLBACK(on_motion), NULL);
    g_signal_connect(g_canvas, "button-press-event", G_CALLBACK(on_button_press), NULL);
    g_signal_connect(g_canvas, "button-release-event", G_CALLBACK(on_button_release), NULL);
    g_signal_connect(g_canvas, "scroll-event", G_CALLBACK(on_scroll), NULL);
    g_signal_connect(g_canvas, "key-press-event", G_CALLBACK(on_key_press), NULL);
    g_signal_connect(g_canvas, "key-release-event", G_CALLBACK(on_key_release), NULL);
    g_signal_connect(g_canvas, "focus-in-event", G_CALLBACK(on_focus_in), NULL);
    g_signal_connect(g_canvas, "focus-out-event", G_CALLBACK(on_focus_out), NULL);

    gtk_widget_show_all(g_win);
    if (!is_background()) gtk_widget_grab_focus(g_canvas);

    hwh_app_pump(0.05);
    hwh_input_script_poll();
    return 0;
}

void *hwh_app_view(void) {
    return (void *)g_canvas;
}

void hwh_app_pump(double seconds) {
    if (!g_gtk_ready) return;
    double deadline = now_sec() + (seconds > 0.0 ? seconds : 0.0);
    for (;;) {
        int did = 0;
        while (gtk_events_pending()) {
            gtk_main_iteration_do(FALSE);
            did = 1;
        }
        double rem = deadline - now_sec();
        if (rem <= 0.0) break;
        if (!did) {
            struct timespec ts;
            double step = rem < 0.002 ? rem : 0.002;
            ts.tv_sec = (time_t)step;
            ts.tv_nsec = (long)((step - (double)ts.tv_sec) * 1e9);
            if (ts.tv_nsec < 100000) ts.tv_nsec = 100000;
            nanosleep(&ts, NULL);
        }
    }
}

/* ── Cursors (exact Windows 3.1 hourglass + HH16.EXE mono cursors) ── */
static const unsigned char kWaitXor[128] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x1F, 0xFC, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0A, 0xA8, 0x00, 0x00, 0x0D, 0x58, 0x00,
    0x00, 0x0E, 0xB8, 0x00, 0x00, 0x0F, 0x78, 0x00, 0x00, 0x0F, 0xF8, 0x00, 0x00, 0x07, 0x70, 0x00,
    0x00, 0x03, 0xE0, 0x00, 0x00, 0x01, 0xC0, 0x00, 0x00, 0x00, 0x80, 0x00, 0x00, 0x00, 0x80, 0x00,
    0x00, 0x00, 0x80, 0x00, 0x00, 0x01, 0xC0, 0x00, 0x00, 0x03, 0x60, 0x00, 0x00, 0x06, 0xB0, 0x00,
    0x00, 0x0D, 0x58, 0x00, 0x00, 0x0A, 0xA8, 0x00, 0x00, 0x0F, 0xD8, 0x00, 0x00, 0x0F, 0xF8, 0x00,
    0x00, 0x0F, 0xF8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1F, 0xFC, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const unsigned char kWaitAnd[128] = {
    0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x80, 0x00, 0xFF, 0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xE0, 0x03, 0xFF,
    0xFF, 0xF0, 0x07, 0xFF, 0xFF, 0xF8, 0x0F, 0xFF, 0xFF, 0xFC, 0x1F, 0xFF, 0xFF, 0xFC, 0x1F, 0xFF,
    0xFF, 0xFC, 0x1F, 0xFF, 0xFF, 0xF8, 0x0F, 0xFF, 0xFF, 0xF0, 0x07, 0xFF, 0xFF, 0xE0, 0x03, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0xC0, 0x01, 0xFF, 0xFF, 0x80, 0x00, 0xFF, 0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF
};

static GdkCursor *make_mono_cursor(GdkDisplay *disp, const struct hwh_cursor_mono *m) {
    GdkPixbuf *pb = gdk_pixbuf_new(GDK_COLORSPACE_RGB, TRUE, 8, 32, 32);
    if (!pb) return NULL;
    guchar *px = gdk_pixbuf_get_pixels(pb);
    int rs = gdk_pixbuf_get_rowstride(pb);
    for (int y = 0; y < 32; y++) {
        int src = 31 - y;
        for (int x = 0; x < 32; x++) {
            int a  = (m->and_mask[src * 4 + x / 8] >> (7 - x % 8)) & 1;
            int xo = (m->xor_mask[src * 4 + x / 8] >> (7 - x % 8)) & 1;
            uint8_t v = (!a && xo) ? 0x00 : 0xFF;
            uint8_t alpha = (a && !xo) ? 0x00 : 0xFF;
            guchar *p = px + y * rs + x * 4;
            p[0] = v; p[1] = v; p[2] = v; p[3] = alpha;
        }
    }
    int hx = m->hot_x; if (hx < 0) hx = 0; if (hx > 31) hx = 31;
    int hy = m->hot_y; if (hy < 0) hy = 0; if (hy > 31) hy = 31;
    GdkCursor *c = gdk_cursor_new_from_pixbuf(disp, pb, hx, hy);
    g_object_unref(pb);
    return c;
}

void hwh_app_set_cursor(int kind, const struct hwh_cursor_mono *mono, int visible) {
    if (!g_gtk_ready || !g_canvas) return;
    GdkDisplay *disp = gtk_widget_get_display(g_canvas);
    if (!disp) return;
    GdkCursor *c = NULL;
    if (!visible) {
        if (!g_cur_blank) g_cur_blank = gdk_cursor_new_for_display(disp, GDK_BLANK_CURSOR);
        c = g_cur_blank;
    } else {
        switch (kind) {
            case HWH_CURSOR_ARROW:
                if (!g_cur_arrow) g_cur_arrow = gdk_cursor_new_from_name(disp, "default");
                c = g_cur_arrow;
                break;
            case HWH_CURSOR_IBEAM:
                if (!g_cur_ibeam) g_cur_ibeam = gdk_cursor_new_from_name(disp, "text");
                c = g_cur_ibeam;
                break;
            case HWH_CURSOR_CROSS:
                if (!g_cur_cross) g_cur_cross = gdk_cursor_new_from_name(disp, "crosshair");
                c = g_cur_cross;
                break;
            case HWH_CURSOR_WAIT:
                if (!g_cur_wait) {
                    struct hwh_cursor_mono m;
                    memcpy(m.xor_mask, kWaitXor, 128);
                    memcpy(m.and_mask, kWaitAnd, 128);
                    m.hot_x = 16; m.hot_y = 16;
                    g_cur_wait = make_mono_cursor(disp, &m);
                }
                c = g_cur_wait;
                break;
            case HWH_CURSOR_MONO:
                if (mono && (!g_last_mono_valid || memcmp(&g_last_mono, mono, sizeof g_last_mono) != 0)) {
                    if (g_cur_mono) g_object_unref(g_cur_mono);
                    g_last_mono = *mono;
                    g_last_mono_valid = 1;
                    g_cur_mono = make_mono_cursor(disp, mono);
                }
                c = g_cur_mono;
                break;
            default:
                break;
        }
    }
    g_cur_current = c;
    GdkWindow *gw = gtk_widget_get_window(g_canvas);
    if (gw) gdk_window_set_cursor(gw, c);
}

void hwh_app_beep(void) {
    if (!g_gtk_ready) return;
    GdkDisplay *disp = gdk_display_get_default();
    if (disp) gdk_display_beep(disp);
}

/* ── MessageBox ── */
int hwh_app_message_box(const char *caption, const char *text, unsigned type) {
    if (!ensure_gtk()) return 1;
    GtkMessageType mtype = GTK_MESSAGE_INFO;
    switch ((type >> 4) & 0x0F) {
        case 1: mtype = GTK_MESSAGE_ERROR; break;
        case 2: mtype = GTK_MESSAGE_QUESTION; break;
        case 3: mtype = GTK_MESSAGE_WARNING; break;
        default: mtype = GTK_MESSAGE_INFO; break;
    }
    GtkWidget *dlg = gtk_message_dialog_new(
        g_win ? GTK_WINDOW(g_win) : NULL,
        GTK_DIALOG_MODAL | GTK_DIALOG_DESTROY_WITH_PARENT,
        mtype, GTK_BUTTONS_NONE,
        "%s", text ? text : "");
    gtk_window_set_title(GTK_WINDOW(dlg), caption && *caption ? caption : "Hollywood High");

    static const int codes[6][3] = {
        {1, 0, 0}, {1, 2, 0}, {3, 4, 5}, {6, 7, 2}, {6, 7, 0}, {4, 2, 0}
    };
    static const char *const names[6][3] = {
        {"OK", "", ""}, {"OK", "Cancel", ""}, {"Abort", "Retry", "Ignore"},
        {"Yes", "No", "Cancel"}, {"Yes", "No", ""}, {"Retry", "Cancel", ""}
    };
    static const int counts[6] = {1, 2, 3, 3, 2, 2};
    unsigned kind = (type & 0x0F) < 6 ? (type & 0x0F) : 0;
    for (int i = 0; i < counts[kind]; i++)
        gtk_dialog_add_button(GTK_DIALOG(dlg), names[kind][i], codes[kind][i]);
    gtk_dialog_set_default_response(GTK_DIALOG(dlg), codes[kind][0]);

    gint resp = gtk_dialog_run(GTK_DIALOG(dlg));
    gtk_widget_destroy(dlg);
    hwh_app_pump(0.0);
    return resp > 0 ? (int)resp : 2;
}

/* ── Native Win16 RT_DIALOG ── */
#define MAX_DLG_CTRL 64
static GtkWidget *g_dlg;
static struct { int id; int is_edit; GtkWidget *w; } g_dlg_ctrls[MAX_DLG_CTRL];
static int g_dlg_nctrl;
static int (*g_dlg_on_button)(int id);
static int g_dlg_result;

static void on_dlg_btn(GtkButton *b, gpointer ud) {
    (void)b;
    int cmd = GPOINTER_TO_INT(ud);
    int r = g_dlg_on_button ? g_dlg_on_button(cmd) : cmd;
    if (r >= 0) {
        g_dlg_result = r;
        if (g_dlg) gtk_dialog_response(GTK_DIALOG(g_dlg), r);
    }
}

void hwh_app_dialog_begin(const char *title, const struct hwh_dlg_item *items, int n) {
    if (!ensure_gtk()) return;
    int W = 0, H = 0;
    for (int i = 0; i < n; i++) {
        if (items[i].x + items[i].w > W) W = items[i].x + items[i].w;
        if (items[i].y + items[i].h > H) H = items[i].y + items[i].h;
    }
    W += 20; H += 20;
    if (W < 200) W = 200;
    if (H < 80) H = 80;

    g_dlg = gtk_dialog_new();
    gtk_window_set_title(GTK_WINDOW(g_dlg), title && *title ? title : "Hollywood High");
    if (g_win) gtk_window_set_transient_for(GTK_WINDOW(g_dlg), GTK_WINDOW(g_win));
    gtk_window_set_modal(GTK_WINDOW(g_dlg), TRUE);
    gtk_window_set_resizable(GTK_WINDOW(g_dlg), FALSE);

    GtkWidget *area = gtk_dialog_get_content_area(GTK_DIALOG(g_dlg));
    GtkWidget *fixed = gtk_fixed_new();
    gtk_widget_set_size_request(fixed, W, H);
    gtk_container_add(GTK_CONTAINER(area), fixed);

    g_dlg_nctrl = 0;
    g_dlg_result = 2; /* IDCANCEL */
    for (int i = 0; i < n && g_dlg_nctrl < MAX_DLG_CTRL; i++) {
        const struct hwh_dlg_item *it = &items[i];
        if (!it->cls || !*it->cls) continue;
        int cw = it->w > 0 ? it->w : 60;
        int ch = it->h > 0 ? it->h : 20;
        const char *txt = it->text ? it->text : "";
        if (!strcasecmp(it->cls, "Edit")) {
            GtkWidget *e = gtk_entry_new();
            gtk_entry_set_text(GTK_ENTRY(e), txt);
            gtk_widget_set_size_request(e, cw, ch);
            gtk_fixed_put(GTK_FIXED(fixed), e, 10 + it->x, 10 + it->y);
            g_dlg_ctrls[g_dlg_nctrl].id = it->id;
            g_dlg_ctrls[g_dlg_nctrl].is_edit = 1;
            g_dlg_ctrls[g_dlg_nctrl].w = e;
            g_dlg_nctrl++;
        } else if (!strcasecmp(it->cls, "Static")) {
            GtkWidget *l = gtk_label_new(txt);
            gtk_label_set_xalign(GTK_LABEL(l), 0.0f);
            gtk_widget_set_size_request(l, cw, ch);
            gtk_fixed_put(GTK_FIXED(fixed), l, 10 + it->x, 10 + it->y);
            g_dlg_ctrls[g_dlg_nctrl].id = it->id;
            g_dlg_ctrls[g_dlg_nctrl].is_edit = 0;
            g_dlg_ctrls[g_dlg_nctrl].w = l;
            g_dlg_nctrl++;
        } else if (!strcasecmp(it->cls, "Button")) {
            GtkWidget *b = gtk_button_new_with_label(txt);
            gtk_widget_set_size_request(b, cw, ch);
            int cmd = it->id ? it->id : 1;
            g_signal_connect(b, "clicked", G_CALLBACK(on_dlg_btn), GINT_TO_POINTER(cmd));
            gtk_fixed_put(GTK_FIXED(fixed), b, 10 + it->x, 10 + it->y);
        }
    }
    gtk_widget_show_all(g_dlg);
}

int hwh_app_dialog_run(int (*on_button)(int id)) {
    if (!g_dlg) return 2;
    g_dlg_on_button = on_button;
    gtk_dialog_run(GTK_DIALOG(g_dlg));
    g_dlg_on_button = NULL;
    gtk_widget_hide(g_dlg);
    return g_dlg_result;
}

void hwh_app_dialog_end(void) {
    if (g_dlg) {
        gtk_widget_destroy(g_dlg);
        g_dlg = NULL;
    }
    g_dlg_nctrl = 0;
    hwh_app_pump(0.0);
}

void hwh_app_dialog_set_text(int id, const char *text) {
    if (!text) return;
    for (int i = 0; i < g_dlg_nctrl; i++) {
        if (g_dlg_ctrls[i].id == id) {
            if (g_dlg_ctrls[i].is_edit)
                gtk_entry_set_text(GTK_ENTRY(g_dlg_ctrls[i].w), text);
            else
                gtk_label_set_text(GTK_LABEL(g_dlg_ctrls[i].w), text);
            return;
        }
    }
}

int hwh_app_dialog_edit(int id, char *buf, int bufsz) {
    if (!buf || bufsz <= 0) return 0;
    for (int i = 0; i < g_dlg_nctrl; i++) {
        if (g_dlg_ctrls[i].id == id && g_dlg_ctrls[i].is_edit) {
            const char *s = gtk_entry_get_text(GTK_ENTRY(g_dlg_ctrls[i].w));
            snprintf(buf, (size_t)bufsz, "%s", s ? s : "");
            return (int)strlen(buf);
        }
    }
    return 0;
}

/* ── Native Menu Bar ── */
#define MAX_MENU_WIDGETS 256
static struct { int cmd; GtkWidget *w; int is_check; } g_menu_widgets[MAX_MENU_WIDGETS];
static int g_nmenu_widgets;
static int g_menu_updating;

static void on_menu_activate(GtkMenuItem *mi, gpointer ud) {
    (void)mi;
    if (g_menu_updating) return;
    int cmd = GPOINTER_TO_INT(ud);
    if (cmd) hwh_menu_pick(cmd);
}

static void on_popup_show(GtkWidget *menu, gpointer ud) {
    (void)menu;
    static int inside;
    if (inside) return;
    inside = 1;
    hwh_menu_will_open(GPOINTER_TO_INT(ud));
    inside = 0;
}

static void format_menu_label(const hwh_menu_item *it, char *out, size_t cap) {
    if (it->accel && *it->accel)
        snprintf(out, cap, "%s\t%s", it->title ? it->title : "", it->accel);
    else
        snprintf(out, cap, "%s", it->title ? it->title : "");
}

static void build_gtk_menu(GtkWidget *shell, const hwh_menu_item *items, int n, int top_level) {
    int i = 0;
    int top_idx = 0;
    while (i < n) {
        const hwh_menu_item *it = &items[i];
        i += 1 + (it->nchildren > 0 ? it->nchildren : 0);
        if (!it->title || (it->flags & HWH_MENU_SEP)) {
            GtkWidget *sep = gtk_separator_menu_item_new();
            gtk_menu_shell_append(GTK_MENU_SHELL(shell), sep);
            continue;
        }
        char lbl[160];
        format_menu_label(it, lbl, sizeof lbl);
        GtkWidget *mi = NULL;
        int is_check = 0;
        if (it->nchildren > 0 || top_level) {
            mi = gtk_menu_item_new_with_label(it->title);
        } else if (it->flags & HWH_MENU_CHECKED) {
            mi = gtk_check_menu_item_new_with_label(lbl);
            gtk_check_menu_item_set_active(GTK_CHECK_MENU_ITEM(mi), TRUE);
            is_check = 1;
        } else {
            mi = gtk_check_menu_item_new_with_label(lbl);
            gtk_check_menu_item_set_active(GTK_CHECK_MENU_ITEM(mi), FALSE);
            gtk_check_menu_item_set_draw_as_radio(GTK_CHECK_MENU_ITEM(mi), FALSE);
            is_check = 1;
        }
        gtk_widget_set_sensitive(mi, (it->flags & HWH_MENU_DISABLED) ? FALSE : TRUE);
        if (it->nchildren > 0) {
            GtkWidget *sub = gtk_menu_new();
            if (top_level) {
                g_signal_connect(sub, "show", G_CALLBACK(on_popup_show), GINT_TO_POINTER(top_idx));
                top_idx++;
            }
            build_gtk_menu(sub, it->children, it->nchildren, 0);
            gtk_menu_item_set_submenu(GTK_MENU_ITEM(mi), sub);
        } else {
            g_signal_connect(mi, "activate", G_CALLBACK(on_menu_activate), GINT_TO_POINTER(it->id));
            if (g_nmenu_widgets < MAX_MENU_WIDGETS) {
                g_menu_widgets[g_nmenu_widgets].cmd = it->id;
                g_menu_widgets[g_nmenu_widgets].w = mi;
                g_menu_widgets[g_nmenu_widgets].is_check = is_check;
                g_nmenu_widgets++;
            }
        }
        gtk_menu_shell_append(GTK_MENU_SHELL(shell), mi);
    }
}

void hwh_app_set_menu(const hwh_menu_item *items, int n) {
    if (!g_gtk_ready || !g_menubar) return;
    g_menu_updating = 1;
    GList *kids = gtk_container_get_children(GTK_CONTAINER(g_menubar));
    for (GList *l = kids; l; l = l->next)
        gtk_widget_destroy(GTK_WIDGET(l->data));
    g_list_free(kids);
    g_nmenu_widgets = 0;

    if (items && n > 0) {
        build_gtk_menu(g_menubar, items, n, 1);
        gtk_widget_show_all(g_menubar);
    } else {
        gtk_widget_hide(g_menubar);
    }
    g_menu_updating = 0;
}

void hwh_menu_apply_state(const hwh_menu_item *items, int n) {
    if (!g_gtk_ready || !items || n <= 0) return;
    g_menu_updating = 1;
    for (int i = 0; i < g_nmenu_widgets; i++) {
        int cmd = g_menu_widgets[i].cmd;
        for (int j = 0; j < n; j++) {
            if (items[j].id == cmd && items[j].title) {
                gtk_widget_set_sensitive(g_menu_widgets[i].w,
                    (items[j].flags & HWH_MENU_DISABLED) ? FALSE : TRUE);
                if (g_menu_widgets[i].is_check) {
                    gtk_check_menu_item_set_active(
                        GTK_CHECK_MENU_ITEM(g_menu_widgets[i].w),
                        (items[j].flags & HWH_MENU_CHECKED) ? TRUE : FALSE);
                }
                break;
            }
        }
    }
    g_menu_updating = 0;
}

/* ── File dialogs ── */
static void add_win32_filters(GtkFileChooser *fc, const char *filters) {
    if (!filters || !*filters) return;
    const char *p = filters;
    while (*p) {
        const char *desc = p;
        p += strlen(p) + 1;
        if (!*p) break;
        const char *pat = p;
        p += strlen(p) + 1;
        GtkFileFilter *ff = gtk_file_filter_new();
        gtk_file_filter_set_name(ff, desc);
        for (const char *s = pat; *s; ) {
            const char *semi = strchr(s, ';');
            size_t len = semi ? (size_t)(semi - s) : strlen(s);
            char one[64];
            if (len >= sizeof one) len = sizeof one - 1;
            memcpy(one, s, len);
            one[len] = 0;
            if (!strcmp(one, "*.*") || !strcmp(one, "*")) {
                gtk_file_filter_add_pattern(ff, "*");
            } else {
                gtk_file_filter_add_pattern(ff, one);
                /* Also match uppercase/lowercase variants on case-sensitive Linux. */
                char alt[64];
                for (size_t k = 0; k <= len; k++) alt[k] = (char)toupper((unsigned char)one[k]);
                gtk_file_filter_add_pattern(ff, alt);
                for (size_t k = 0; k <= len; k++) alt[k] = (char)tolower((unsigned char)one[k]);
                gtk_file_filter_add_pattern(ff, alt);
            }
            s += semi ? len + 1 : len;
        }
        gtk_file_chooser_add_filter(fc, ff);
    }
}

int hwh_app_file_dialog(int save, const char *title, const char *name, const char *dir,
                        const char *filters, char *out, int outsz) {
    if (!ensure_gtk() || !out || outsz <= 0) return 0;
    GtkWidget *dlg = gtk_file_chooser_dialog_new(
        title && *title ? title : (save ? "Save" : "Open"),
        g_win ? GTK_WINDOW(g_win) : NULL,
        save ? GTK_FILE_CHOOSER_ACTION_SAVE : GTK_FILE_CHOOSER_ACTION_OPEN,
        "_Cancel", GTK_RESPONSE_CANCEL,
        save ? "_Save" : "_Open", GTK_RESPONSE_ACCEPT,
        NULL);
    GtkFileChooser *fc = GTK_FILE_CHOOSER(dlg);
    if (save) {
        gtk_file_chooser_set_do_overwrite_confirmation(fc, TRUE);
        if (name && *name) gtk_file_chooser_set_current_name(fc, name);
    }
    if (dir && *dir) {
        char absdir[1024];
        if (realpath(dir, absdir))
            gtk_file_chooser_set_current_folder(fc, absdir);
        else
            gtk_file_chooser_set_current_folder(fc, dir);
    }
    add_win32_filters(fc, filters);

    int ok = 0;
    if (gtk_dialog_run(GTK_DIALOG(dlg)) == GTK_RESPONSE_ACCEPT) {
        char *fn = gtk_file_chooser_get_filename(fc);
        if (fn) {
            if ((int)strlen(fn) < outsz) {
                strcpy(out, fn);
                ok = 1;
            }
            g_free(fn);
        }
    }
    gtk_widget_destroy(dlg);
    hwh_app_pump(0.0);
    return ok;
}

/* ── Open URL / Help ── */
int hwh_app_open_url(const char *url) {
    if (!url || !*url) return -1;
    if (is_background()) {
        fprintf(stderr, "[app] background run: not opening %s\n", url);
        return 0;
    }
    pid_t pid = fork();
    if (pid == 0) {
        execlp("xdg-open", "xdg-open", url, (char *)NULL);
        _exit(127);
    }
    return pid > 0 ? 0 : -1;
}

/* ── Thread-safe PNG writer (libpng) ── */
int hwh_write_png(const char *path, const uint8_t *rgb, int w, int h) {
    if (!path || !rgb || w <= 0 || h <= 0) return -1;
    FILE *fp = fopen(path, "wb");
    if (!fp) return -1;
    png_structp png = png_create_write_struct(PNG_LIBPNG_VER_STRING, NULL, NULL, NULL);
    if (!png) { fclose(fp); return -1; }
    png_infop info = png_create_info_struct(png);
    if (!info) { png_destroy_write_struct(&png, NULL); fclose(fp); return -1; }
    if (setjmp(png_jmpbuf(png))) {
        png_destroy_write_struct(&png, &info);
        fclose(fp);
        return -1;
    }
    png_init_io(png, fp);
    png_set_IHDR(png, info, (png_uint_32)w, (png_uint_32)h, 8,
                 PNG_COLOR_TYPE_RGB, PNG_INTERLACE_NONE,
                 PNG_COMPRESSION_TYPE_DEFAULT, PNG_FILTER_TYPE_DEFAULT);
    png_write_info(png, info);
    for (int y = 0; y < h; y++)
        png_write_row(png, (png_const_bytep)(rgb + (size_t)y * (size_t)w * 3));
    png_write_end(png, NULL);
    png_destroy_write_struct(&png, &info);
    fclose(fp);
    return 0;
}

/* ── Printing ── */
static GtkPrintSettings *g_print_settings;
static GtkPageSetup     *g_page_setup;

static uint8_t *print_page_rgb(const uint8_t *px, const uint8_t *pal, int w, int h) {
    size_t n = (size_t)w * (size_t)h;
    uint8_t *rgb = (uint8_t *)malloc(n * 3);
    if (!rgb) return NULL;
    for (size_t i = 0; i < n; i++) {
        const uint8_t *c = pal + (size_t)px[i] * 4;
        rgb[i * 3 + 0] = c[2];
        rgb[i * 3 + 1] = c[1];
        rgb[i * 3 + 2] = c[0];
    }
    return rgb;
}

static void mkdir_p(const char *dir) {
    char tmp[1024];
    snprintf(tmp, sizeof tmp, "%s", dir);
    for (char *p = tmp + 1; *p; p++) {
        if (*p == '/') { *p = 0; mkdir(tmp, 0755); *p = '/'; }
    }
    mkdir(tmp, 0755);
}

int hwh_app_print_dialog(int setup, char *device, int device_sz, int *from, int *to, int *copies) {
    if (!ensure_gtk()) return 0;
    if (!g_print_settings) g_print_settings = gtk_print_settings_new();
    if (!g_page_setup) {
        g_page_setup = gtk_page_setup_new();
        GtkPaperSize *letter = gtk_paper_size_new(GTK_PAPER_NAME_LETTER);
        gtk_page_setup_set_paper_size_and_default_margins(g_page_setup, letter);
        gtk_paper_size_free(letter);
    }
    if (setup) {
        GtkPageSetup *ns = gtk_print_run_page_setup_dialog(
            g_win ? GTK_WINDOW(g_win) : NULL, g_page_setup, g_print_settings);
        if (!ns) return 0;
        g_object_unref(g_page_setup);
        g_page_setup = ns;
        if (device && device_sz > 0) snprintf(device, (size_t)device_sz, "Linux Print");
        if (copies) *copies = gtk_print_settings_get_n_copies(g_print_settings);
        return 1;
    }
    /* Confirm via GtkPrintOperation's native dialog during hwh_app_print_pages;
     * for now confirm defaults so the engine renders its pages. */
    if (device && device_sz > 0) {
        const char *pr = gtk_print_settings_get_printer(g_print_settings);
        snprintf(device, (size_t)device_sz, "%s", pr && *pr ? pr : "Default");
    }
    if (copies) *copies = gtk_print_settings_get_n_copies(g_print_settings) > 0
                          ? gtk_print_settings_get_n_copies(g_print_settings) : 1;
    (void)from; (void)to;
    return 1;
}

struct print_job {
    const uint8_t * const *pages;
    int n, w, h, dpi;
    const uint8_t *pal;
};

static void on_print_draw_page(GtkPrintOperation *op, GtkPrintContext *ctx,
                               gint page_nr, gpointer ud) {
    (void)op;
    const struct print_job *job = (const struct print_job *)ud;
    if (page_nr < 0 || page_nr >= job->n) return;
    int w = job->w, h = job->h;
    uint32_t *bgra = (uint32_t *)malloc((size_t)w * (size_t)h * 4);
    if (!bgra) return;
    const uint8_t *px = job->pages[page_nr];
    for (int i = 0; i < w * h; i++) {
        const uint8_t *c = job->pal + (size_t)px[i] * 4;
        bgra[i] = ((uint32_t)c[0]) | ((uint32_t)c[1] << 8) | ((uint32_t)c[2] << 16) | 0xFF000000u;
    }
    cairo_surface_t *surf = cairo_image_surface_create_for_data(
        (unsigned char *)bgra, CAIRO_FORMAT_RGB24, w, h, w * 4);
    cairo_t *cr = gtk_print_context_get_cairo_context(ctx);
    double s = 72.0 / (double)(job->dpi > 0 ? job->dpi : 300);
    cairo_save(cr);
    cairo_scale(cr, s, s);
    cairo_set_source_surface(cr, surf, 0.0, 0.0);
    cairo_paint(cr);
    cairo_restore(cr);
    cairo_surface_destroy(surf);
    free(bgra);
}

int hwh_app_print_pages(const char *title, const uint8_t * const *pages, int n, int w, int h,
                        int dpi, const uint8_t *pal_bgra) {
    if (!pages || n <= 0 || w <= 0 || h <= 0 || !pal_bgra) return -1;
    const char *dir = getenv("RECOMP_PRINT_DIR");
    if (dir && *dir) {
        mkdir_p(dir);
        int written = 0;
        for (int i = 0; i < n; i++) {
            uint8_t *rgb = print_page_rgb(pages[i], pal_bgra, w, h);
            if (!rgb) break;
            char file[1024];
            snprintf(file, sizeof file, "%s/page-%d.png", dir, i + 1);
            if (hwh_write_png(file, rgb, w, h) == 0) written++;
            free(rgb);
        }
        fprintf(stderr, "[app] print: %d of %d pages (%dx%d at %d dpi) written to %s\n",
                written, n, w, h, dpi, dir);
    }
    if (is_background()) {
        fprintf(stderr, "[app] background run: job \"%s\", %d pages, not sent to a printer\n",
                title && *title ? title : "", n);
        return 0;
    }
    if (!ensure_gtk()) return -1;
    GtkPrintOperation *op = gtk_print_operation_new();
    if (g_print_settings) gtk_print_operation_set_print_settings(op, g_print_settings);
    if (g_page_setup) gtk_print_operation_set_default_page_setup(op, g_page_setup);
    gtk_print_operation_set_n_pages(op, n);
    gtk_print_operation_set_job_name(op, title && *title ? title : "Hollywood High");
    struct print_job job = { pages, n, w, h, dpi, pal_bgra };
    g_signal_connect(op, "draw-page", G_CALLBACK(on_print_draw_page), &job);
    GError *err = NULL;
    GtkPrintOperationResult res = gtk_print_operation_run(
        op, GTK_PRINT_OPERATION_ACTION_PRINT_DIALOG,
        g_win ? GTK_WINDOW(g_win) : NULL, &err);
    if (res == GTK_PRINT_OPERATION_RESULT_APPLY) {
        if (g_print_settings) g_object_unref(g_print_settings);
        g_print_settings = g_object_ref(gtk_print_operation_get_print_settings(op));
    }
    if (err) {
        fprintf(stderr, "[app] print failed: %s\n", err->message);
        g_error_free(err);
    }
    g_object_unref(op);
    return res == GTK_PRINT_OPERATION_RESULT_ERROR ? -1 : 0;
}
