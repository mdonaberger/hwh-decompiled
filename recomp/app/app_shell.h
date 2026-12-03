/* AppKit shell — window + the native input surface + run-loop pump + PNG
 * writer (ImageIO). C ABI so the lifted-C/HAL side never touches ObjC. */
#ifndef HWH_APP_SHELL_H
#define HWH_APP_SHELL_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

int  hwh_app_open_window(int w, int h, const char *title); /* 0 = ok */
void hwh_app_pump(double seconds);   /* run the NSRunLoop briefly */
void *hwh_app_view(void);            /* the content NSView* (for Metal init) */
int  hwh_write_png(const char *path, const uint8_t *rgb, int w, int h);

/* ── Native input ──
 * The content view's events — the pointer, the scroll wheel, and the keys
 * as the macOS text-input system delivers them — handed to the HAL in the
 * client's own space (the game's 640x460 pixels, y down). Implemented in
 * recomp/hal/input_mac.c. */
#define HWH_MOD_SHIFT   0x01
#define HWH_MOD_CONTROL 0x02
#define HWH_MOD_ALT     0x04
#define HWH_MOD_COMMAND 0x08

enum { HWH_MOUSE_MOVE = 0, HWH_MOUSE_DOWN = 1, HWH_MOUSE_UP = 2,
       HWH_MOUSE_RDOWN = 3, HWH_MOUSE_RUP = 4 };
enum { HWH_WHEEL_BEGAN = 1, HWH_WHEEL_CHANGED = 2, HWH_WHEEL_ENDED = 3,
       HWH_WHEEL_MOMENTUM = 4 };

/* kind is one of the HWH_MOUSE_* values; buttons is the held left button
 * (1) or 0; x, y are the pointer's client coordinates. */
void hwh_input_mouse(int kind, int x, int y, int buttons, int modifiers);
/* dx, dy: scroll wheel notches (a line each) or, when precise, points. */
void hwh_input_wheel(int x, int y, int precise, double dx, double dy,
                     int phase, int modifiers);
/* Committed text, one UTF-16 unit at a time (surrogate pairs arrive whole). */
void hwh_input_text(const uint16_t *utf16, int count);
/* A key that is not text, by its Windows virtual-key code. */
void hwh_input_key(int vk, int down, int modifiers);
/* Where the caret last was, in client space; 0 when the engine has shown none. */
int  hwh_input_caret_rect(int *x, int *y, int *h);
/* ── The pointer's shape ──
 * The engine sets the cursor as Windows' SetCursor does (recomp/hal/
 * user16_mac.c); the shell shows it. The system shapes are the Mac's own
 * where it has one (the arrow, the I-beam); the Windows 3.1 hourglass —
 * which the Mac has no counterpart of — and the program's two cursors
 * (HH16.EXE's hand and rotate arrow, 32×32 monochrome AND/XOR masks,
 * rows bottom-up) come up as images of the game's own pixel size. */
enum { HWH_CURSOR_NONE = 0, HWH_CURSOR_ARROW, HWH_CURSOR_IBEAM, HWH_CURSOR_WAIT, HWH_CURSOR_CROSS, HWH_CURSOR_MONO };
struct hwh_cursor_mono {
    uint8_t and_mask[128], xor_mask[128];   /* 32 rows of 4 bytes, the last row first */
    int hot_x, hot_y;                       /* the hot spot, from the image's top left */
};
/* Show `kind` (HWH_CURSOR_MONO reads `mono`); `visible` 0 hides the pointer
 * (ShowCursor's counter below zero, or SetCursor(NULL)). */
void hwh_app_set_cursor(int kind, const struct hwh_cursor_mono *mono, int visible);
/* R-10: a mod's cursor for one named kind (arrow, ibeam, cross, wait) from a
 * 32x32 PNG (64x64 = its 2x form), its hot spot from the top left; the stock
 * cursors again. */
void hwh_app_set_cursor_image(int kind, const char *png_path, int hot_x, int hot_y);
void hwh_app_clear_cursor_images(void);
/* R-10: a mod's app icon; NULL puts the bundle's own back. */
void hwh_app_set_icon_png(const char *png_path);
/* R-09: the play's own frame-capture directory, ahead of RECOMP_CAPTURE
 * (main_arm64.c's capture seam): NULL = the environment's, "" = none. */
void hwh_capture_set_dir(const char *dir);
/* The system beep (MessageBeep). */
void hwh_app_beep(void);
/* A click at a point of the frame's client space, for the harnesses: the
 * pointer arrives, presses and releases, by the path a real click takes. */
void hwh_input_click(int x, int y);
/* A message box — its title, its text and the Windows 3.1 type word (the
 * buttons in the low nibble, the icon in the one above) — shown modally
 * over the game window. Answers the button pressed by its ID code
 * (IDOK 1, IDCANCEL 2, IDABORT 3, IDRETRY 4, IDIGNORE 5, IDYES 6, IDNO 7). */
int  hwh_app_message_box(const char *caption, const char *text, unsigned type);

/* ── Native Win16 dialog (RT_DIALOG) ──
 * The HAL parses the template and hands its controls here; the panel is
 * built, the guest's dlgproc populates it (WM_INITDIALOG), then a modal
 * loop runs. Each button press calls back into the HAL, which dispatches
 * WM_COMMAND to the dlgproc; USER_ENDDIALOG stops the loop. */
struct hwh_dlg_item {
    int id;
    const char *cls;       /* "Edit", "Static", "Button", "" */
    const char *text;
    int x, y, w, h;        /* pixels */
};
void hwh_app_dialog_begin(const char *title, const struct hwh_dlg_item *items, int n);
/* on_button(id) is called on each press; it dispatches the guest WM_COMMAND
 * and returns the EndDialog result (>= 0, closes) or -1 (keep the panel up). */
int  hwh_app_dialog_run(int (*on_button)(int id));
void hwh_app_dialog_end(void);
void hwh_app_dialog_set_text(int id, const char *text);
int  hwh_app_dialog_edit(int id, char *buf, int bufsz);

/* ── Native menu bar ──
 * A menu tree described in C, shown by the shell as the window's menu bar.
 * One depth-first run: a line with children is followed at once by theirs.
 * The tree is copied; the caller's array may go. */
enum { HWH_MENU_SEP = 1, HWH_MENU_DISABLED = 2, HWH_MENU_CHECKED = 4 };
typedef struct hwh_menu_item hwh_menu_item;
struct hwh_menu_item {
    char title_buf[80];        /* the caller writes the line's title here */
    const char *title;         /* title_buf; NULL for a separator */
    int id;                    /* the command id, handed to hwh_menu_pick */
    unsigned flags;            /* HWH_MENU_* */
    int nchildren;             /* a popup: how many lines follow it */
    const hwh_menu_item *children;
    const char *accel;         /* the shortcut as the engine spells it ("Ctrl+O"), or NULL */
};
/* Show `items` (count `n`) as the menu bar; n 0 clears it. */
void hwh_app_set_menu(const hwh_menu_item *items, int n);
/* A line was chosen. Implemented in the HAL (recomp/hal/menu_mac.c). */
void hwh_menu_pick(int id);
/* A native menu is about to open. `popup` is the drop-down's place on the
 * bar (-1 when it is not known): the HAL runs the guest's init-menu
 * enablers, then its init-popup ones for that drop-down, before the items
 * are shown. Implemented in menu_mac.c. */
void hwh_menu_will_open(int popup);
/* Apply grey/check flags to the items already on the native menu bar,
 * without replacing the bar (safe while a menu is open). */
void hwh_menu_apply_state(const hwh_menu_item *items, int n);

/* ── File dialogs ──
 * An open or save panel over the game window. `filters` is the engine's
 * Win32 filter string — "Plays (*.hhi)\0*.hhi\0All files\0*.*\0" ended by an
 * empty one — and names what may be chosen; `name` the proposed file name;
 * `dir` the directory to open in (a host path, or NULL); `title` its title.
 * Answers 1 with the chosen host path in `out`, 0 when cancelled. */
int hwh_app_file_dialog(int save, const char *title, const char *name, const char *dir,
                        const char *filters, char *out, int outsz);

/* Hands a URL to the user's default browser (a web address, or a file).
 * A background run (RECOMP_BACKGROUND=1) only logs it. 0 = handed over. */
int hwh_app_open_url(const char *url);

/* R-02: Native 'About Hollywood High Recompilation' window (AppKit/GTK/Win32). */
void hwh_app_show_about(void);
/* R-08/R-09: the window's size and state — content scaled by `s` (1, 2, 3…)
 * over the 640×460 client, and macOS fullscreen. */
void hwh_app_set_window_scale(int scale);
void hwh_app_toggle_fullscreen(void);
int  hwh_app_fullscreen(void);

/* R-09: the Launcher's Launch — the editor's Play request for a play by
 * name. 1 = set, 0 = retry, -1 = bad name. Implemented in user16_mac.c. */
int  hwh_request_play(const char *name);

/* R-09/R-10: the Launcher, the TTS voice router settings, and the Mod Manager. */
void hwh_app_show_launcher(void);
void hwh_app_show_tts_settings(void);
void hwh_app_show_mod_manager(void);
/* Settings (settings.json) → environment, presenter and audio config, at boot. */
void hwh_settings_apply_at_boot(void);
void hwh_settings_apply_av(void);
/* The user's Hollywood High folder (~/Library/Application Support/Hollywood High). */
const char *hwh_user_support_dir(void);

/* ── Printing ──
 * The Win16 Print dialog as macOS's own: the print panel (printer, copies,
 * page range) or, for `setup`, the page setup sheet. The printer chosen
 * comes back in `device`. Answers 1 when confirmed, 0 when cancelled. */
int hwh_app_print_dialog(int setup, char *device, int device_sz, int *from, int *to, int *copies);
/* A finished job: `n` pages, each `w`×`h` indexed pixels at `dpi` under the
 * 256-entry BGRA palette, sent to the printer the dialog chose. With
 * RECOMP_PRINT_DIR set, the pages are also written there (page-1.png ...).
 * 0 = sent (or written). */
int hwh_app_print_pages(const char *title, const uint8_t * const *pages, int n, int w, int h,
                        int dpi, const uint8_t *pal_bgra);

#ifdef __cplusplus
}
#endif

#endif
