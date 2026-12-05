/* input_mac.h — the native input, and the window table it delivers to.
 * Shared by user16_mac.c (the USER shims), input_mac.c and controls_mac.c. */
#ifndef HWH_INPUT_MAC_H
#define HWH_INPUT_MAC_H
#include <stdint.h>

/* Win16 window styles, the bits of the styles word */
#define WS_TABSTOP  0x0001
#define WS_HSCROLL  0x0010
#define WS_VSCROLL  0x0020
#define WS_DISABLED 0x0800
#define WS_VISIBLE  0x1000
#define WS_CHILD    0x4000

/* One window of the table, placed in the frame's client space — the game's
 * 640x460 pixels. x, y, w, h are the window's rectangle relative to its
 * parent's client; the frame's client corner is the origin of the space. */
struct hal_win {
    uint16_t hwnd, parent, ctrlid;  /* parent 0 = a top-level window; ctrlid = the id its parent knows it by */
    uint16_t style;                 /* the class styles (the low styles word: CBS_*, SBS_*…) */
    uint16_t ws;                    /* the window styles (WS_*, above) */
    uint16_t cstyle;                /* the class's own style word (CS_DBLCLKS 0x8: a second press is a double-click) */
    int visible, enabled;
    int x, y, w, h;
    char cls[20];
    char title[512];                /* the text it was made with, or given later: a button's caption, a static's text */
};

int hal_win_get(uint16_t hwnd, struct hal_win *out);
int hal_win_count(void);
/* Give a window's text a new value, as its control's shows now. */
void hal_win_set_title(uint16_t hwnd, const char *text);
/* Move a child window within its parent's client area without the engine
 * knowing: the control that moved it moves it back (a combo's window,
 * while its list is open over its field — controls_mac.c). */
void hal_win_shift(uint16_t hwnd, int dx, int dy);
void hal_win_resize(uint16_t hwnd, int dw, int dh);
uint16_t hal_win_hwnd(int index);
/* Queue a message for the guest's message loop (PeekMessage/GetMessage). */
void hal_msg_post(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp);
/* Call a window's wndproc now, as SendMessage does; returns its LONG. */
uint32_t hal_wnd_send(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp);
/* The frame: the first top-level window the engine made. */
uint16_t hal_main_hwnd(void);

/* The focus window: what GetFocus answers and where the keys go. */
uint16_t hal_focus_get(void);
uint16_t hal_focus_set(uint16_t hwnd);          /* → the window that had it */
/* The window holding the pointer (SetCapture); 0 releases it. */
void hal_capture_set(uint16_t hwnd);
/* A virtual key's state as GetKeyState reports it: bit 15 down. */
int hal_key_state(int vk);
void hal_pointer_pos(int *x, int *y);
/* The engine inverted a rectangle on the frame's surface: the caret. */
void hal_caret_seen(int x, int y, int w, int h);

/* A window of a built-in control class takes every message sent its way and
 * answers for itself: none of them reaches the engine's window procedure
 * (controls_mac.c). Answers 1 with the control's result in *result; 0 for
 * any other window. */
int hwh_control_proc(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp, uint32_t *result);
/* Put the controls' pictures over a 640x460 frame before it is shown.
 * Returns how many were placed. */
int hwh_controls_composite(uint8_t *dst, int w, int h);
/* Lay the statics (panels) that stand above hwnd — every one for hwnd 0 —
 * into a 640x460 frame, beneath the windows above them. Returns how many. */
int hwh_controls_underlay(uint16_t hwnd, uint8_t *dst, int w, int h);
/* Lay the panel hwnd itself into a 640x460 frame again, with its current
 * text. Returns 1 when it was laid; a window that is not a static is 0. */
int hwh_controls_panel_relay(uint16_t hwnd, uint8_t *dst, int w, int h);
/* The window is destroyed: its control record and picture go. */
void hwh_control_gone(uint16_t hwnd);
/* IsDialogMessage for a dialog the engine runs itself: the dialog manager's
 * keys (controls_mac.c) on the MSG at mseg:moff. Answers 1 when consumed. */
int hwh_dialog_key(uint16_t hdlg, uint16_t mseg, uint16_t moff);
/* A bar's position and range: SB_CTL is a scroll bar control's own, SB_HORZ
 * and SB_VERT a window's. The getters answer 0 when there is no such bar. */
int hwh_scroll_get(uint16_t hwnd, int bar, int *pos, int *min, int *max);
void hwh_scroll_set(uint16_t hwnd, int bar, int pos, int set_pos, int min, int max, int set_range, int redraw);
/* The harness: fires RECOMP_INPUT_SCRIPT's entries when they are due. */
void hwh_input_script_poll(void);
/* Where a control takes the pointer, in its own client coordinates: a
 * window that is not a control takes its whole rectangle. */
/* The center (the frame's own space) of the topmost visible, enabled BUTTON
 * whose title begins with `prefix`, either case; 0 when there is none. */
int hwh_input_find_button(const char *prefix, int *x, int *y);
int hwh_control_hittest(uint16_t hwnd, int lx, int ly);

#endif
