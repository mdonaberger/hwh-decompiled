/* app_shell_win.c — Native Win32 shell implementing all of recomp/app/app_shell.h.
 *
 * Uses Win32 USER32, GDI32, COMDLG32, SHELL32, and zlib (for thread-safe PNG
 * writing). Zero external DLL dependencies beyond standard Windows 11 system DLLs. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <commdlg.h>
#include <shellapi.h>
#include <direct.h>
#include <zlib.h>

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "../app/app_shell.h"
#include "../hal/input_mac.h"

static const int kClientW = 640;
static const int kClientH = 460;

static HWND    g_hwnd;
static HMENU   g_hmenu;
static uint8_t g_frame[640 * 460 * 4];
static int     g_frame_valid;
static int     g_draw_ox = 0, g_draw_oy = 0, g_draw_sw = 640, g_draw_sh = 460;

static HCURSOR g_cur_current;
static HCURSOR g_cur_wait;
static HCURSOR g_cur_mono;
static int     g_cur_visible = 1;
static struct hwh_cursor_mono g_last_mono;
static int     g_last_mono_valid;

static int is_background(void) {
    static int b = -1;
    if (b < 0) b = getenv("RECOMP_BACKGROUND") ? 1 : 0;
    return b != 0;
}

static WCHAR *utf8_to_wide(const char *s, WCHAR *buf, int cap) {
    if (!s) { buf[0] = 0; return buf; }
    int n = MultiByteToWideChar(CP_UTF8, 0, s, -1, buf, cap);
    if (n <= 0) MultiByteToWideChar(CP_ACP, 0, s, -1, buf, cap);
    buf[cap - 1] = 0;
    return buf;
}

static void wide_to_utf8(const WCHAR *ws, char *buf, int cap) {
    if (!ws || cap <= 0) { if (cap > 0) buf[0] = 0; return; }
    int n = WideCharToMultiByte(CP_UTF8, 0, ws, -1, buf, cap, NULL, NULL);
    if (n <= 0) buf[0] = 0;
    buf[cap - 1] = 0;
}

static int current_mods(void) {
    int m = 0;
    if (GetKeyState(VK_SHIFT)   & 0x8000) m |= HWH_MOD_SHIFT;
    if (GetKeyState(VK_CONTROL) & 0x8000) m |= HWH_MOD_CONTROL;
    if (GetKeyState(VK_MENU)    & 0x8000) m |= HWH_MOD_ALT;
    return m;
}

static void to_client(int wx, int wy, int *cx, int *cy) {
    int ix = g_draw_sw > 0 ? ((wx - g_draw_ox) * kClientW / g_draw_sw) : wx;
    int iy = g_draw_sh > 0 ? ((wy - g_draw_oy) * kClientH / g_draw_sh) : wy;
    if (ix < 0) ix = 0; else if (ix >= kClientW) ix = kClientW - 1;
    if (iy < 0) iy = 0; else if (iy >= kClientH) iy = kClientH - 1;
    *cx = ix;
    *cy = iy;
}

static void paint_frame(HDC hdc, HWND hwnd) {
    RECT rc;
    GetClientRect(hwnd, &rc);
    int aw = rc.right - rc.left;
    int ah = rc.bottom - rc.top;
    if (aw <= 0 || ah <= 0) return;

    double sx = (double)aw / (double)kClientW;
    double sy = (double)ah / (double)kClientH;
    double scale = sx < sy ? sx : sy;
    if (scale <= 0.0) scale = 1.0;
    int sw = (int)floor((double)kClientW * scale + 0.5);
    int sh = (int)floor((double)kClientH * scale + 0.5);
    int ox = (aw - sw) / 2;
    int oy = (ah - sh) / 2;
    g_draw_ox = ox; g_draw_oy = oy; g_draw_sw = sw; g_draw_sh = sh;

    HBRUSH blk = (HBRUSH)GetStockObject(BLACK_BRUSH);
    if (oy > 0) {
        RECT r1 = { 0, 0, aw, oy };
        RECT r2 = { 0, oy + sh, aw, ah };
        FillRect(hdc, &r1, blk);
        FillRect(hdc, &r2, blk);
    }
    if (ox > 0) {
        RECT r1 = { 0, oy, ox, oy + sh };
        RECT r2 = { ox + sw, oy, aw, oy + sh };
        FillRect(hdc, &r1, blk);
        FillRect(hdc, &r2, blk);
    }
    if (!g_frame_valid) {
        RECT r = { ox, oy, ox + sw, oy + sh };
        FillRect(hdc, &r, blk);
        return;
    }

    BITMAPINFO bi;
    memset(&bi, 0, sizeof bi);
    bi.bmiHeader.biSize        = sizeof bi.bmiHeader;
    bi.bmiHeader.biWidth       = kClientW;
    bi.bmiHeader.biHeight      = -kClientH; /* top-down */
    bi.bmiHeader.biPlanes      = 1;
    bi.bmiHeader.biBitCount    = 32;
    bi.bmiHeader.biCompression = BI_RGB;

    SetStretchBltMode(hdc, COLORONCOLOR);
    StretchDIBits(hdc, ox, oy, sw, sh, 0, 0, kClientW, kClientH,
                  g_frame, &bi, DIB_RGB_COLORS, SRCCOPY);
}

void hwh_app_present_bgra(const uint8_t *bgra, int w, int h) {
    if (!bgra || w != kClientW || h != kClientH) return;
    memcpy(g_frame, bgra, sizeof g_frame);
    g_frame_valid = 1;
    if (g_hwnd) {
        HDC hdc = GetDC(g_hwnd);
        if (hdc) {
            paint_frame(hdc, g_hwnd);
            ReleaseDC(g_hwnd, hdc);
        }
    }
}

static int is_special_vk(WPARAM vk) {
    switch (vk) {
        case VK_RETURN: case VK_TAB: case VK_BACK: case VK_DELETE: case VK_ESCAPE:
        case VK_LEFT: case VK_RIGHT: case VK_UP: case VK_DOWN:
        case VK_HOME: case VK_END: case VK_PRIOR: case VK_NEXT: case VK_INSERT:
        case VK_F1: case VK_F2: case VK_F3: case VK_F4: case VK_F5: case VK_F6:
        case VK_F7: case VK_F8: case VK_F9: case VK_F10: case VK_F11: case VK_F12:
            return 1;
        default:
            return 0;
    }
}

static LRESULT CALLBACK main_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
        case WM_PAINT: {
            PAINTSTRUCT ps;
            HDC hdc = BeginPaint(hwnd, &ps);
            paint_frame(hdc, hwnd);
            EndPaint(hwnd, &ps);
            return 0;
        }
        case WM_ERASEBKGND:
            return 1;
        case WM_CLOSE:
            if (hal_main_hwnd()) hal_msg_post(hal_main_hwnd(), 0x0010 /* WM_CLOSE */, 0, 0);
            return 0;
        case WM_SETCURSOR:
            if (LOWORD(lp) == HTCLIENT) {
                SetCursor(g_cur_visible ? (g_cur_current ? g_cur_current : LoadCursor(NULL, IDC_ARROW)) : NULL);
                return TRUE;
            }
            break;
        case WM_MOUSEMOVE: {
            if (!hal_main_hwnd() || is_background()) return 0;
            int x, y;
            to_client((short)LOWORD(lp), (short)HIWORD(lp), &x, &y);
            hwh_input_mouse(HWH_MOUSE_MOVE, x, y, (wp & MK_LBUTTON) ? 1 : 0, current_mods());
            return 0;
        }
        case WM_LBUTTONDOWN: {
            if (!hal_main_hwnd()) return 0;
            int x, y;
            SetCapture(hwnd);
            to_client((short)LOWORD(lp), (short)HIWORD(lp), &x, &y);
            hwh_input_mouse(HWH_MOUSE_DOWN, x, y, 1, current_mods());
            return 0;
        }
        case WM_LBUTTONUP: {
            if (!hal_main_hwnd()) return 0;
            int x, y;
            if (GetCapture() == hwnd) ReleaseCapture();
            to_client((short)LOWORD(lp), (short)HIWORD(lp), &x, &y);
            hwh_input_mouse(HWH_MOUSE_UP, x, y, 0, current_mods());
            return 0;
        }
        case WM_RBUTTONDOWN: {
            if (!hal_main_hwnd()) return 0;
            int x, y;
            to_client((short)LOWORD(lp), (short)HIWORD(lp), &x, &y);
            hwh_input_mouse(HWH_MOUSE_RDOWN, x, y, 0, current_mods());
            return 0;
        }
        case WM_RBUTTONUP: {
            if (!hal_main_hwnd()) return 0;
            int x, y;
            to_client((short)LOWORD(lp), (short)HIWORD(lp), &x, &y);
            hwh_input_mouse(HWH_MOUSE_RUP, x, y, 0, current_mods());
            return 0;
        }
        case WM_MOUSEWHEEL: {
            if (!hal_main_hwnd()) return 0;
            POINT pt = { (short)LOWORD(lp), (short)HIWORD(lp) };
            ScreenToClient(hwnd, &pt);
            int x, y;
            to_client(pt.x, pt.y, &x, &y);
            double dy = (double)(short)HIWORD(wp) / (double)WHEEL_DELTA;
            hwh_input_wheel(x, y, 0, 0.0, dy, HWH_WHEEL_CHANGED, current_mods());
            return 0;
        }
        case WM_KEYDOWN:
        case WM_SYSKEYDOWN: {
            if (!hal_main_hwnd()) return 0;
            int mods = current_mods();
            if ((mods & (HWH_MOD_CONTROL | HWH_MOD_ALT)) || is_special_vk(wp)) {
                hwh_input_key((int)wp, 1, mods);
                return 0;
            }
            break;
        }
        case WM_KEYUP:
        case WM_SYSKEYUP: {
            if (!hal_main_hwnd()) return 0;
            int mods = current_mods();
            if ((mods & (HWH_MOD_CONTROL | HWH_MOD_ALT)) || is_special_vk(wp)) {
                hwh_input_key((int)wp, 0, mods);
                return 0;
            }
            break;
        }
        case WM_CHAR: {
            if (!hal_main_hwnd()) return 0;
            if (wp >= 0x20 && wp != 0x7F && !(current_mods() & (HWH_MOD_CONTROL | HWH_MOD_ALT))) {
                uint16_t u = (uint16_t)wp;
                hwh_input_text(&u, 1);
            }
            return 0;
        }
        case WM_INITMENUPOPUP: {
            if (!HIWORD(lp)) {
                static int inside;
                if (!inside) {
                    inside = 1;
                    hwh_menu_will_open((int)LOWORD(lp));
                    inside = 0;
                }
            }
            return 0;
        }
        case WM_COMMAND: {
            int id = (int)LOWORD(wp);
            if (id && !lp) {
                hwh_menu_pick(id);
                return 0;
            }
            break;
        }
        default:
            break;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

int hwh_app_open_window(int w, int h, const char *title) {
    SetProcessDPIAware();
    HINSTANCE hinst = GetModuleHandleW(NULL);

    WNDCLASSEXW wc;
    memset(&wc, 0, sizeof wc);
    wc.cbSize        = sizeof wc;
    wc.style         = CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc   = main_wndproc;
    wc.hInstance     = hinst;
    wc.hIcon         = LoadIconW(hinst, MAKEINTRESOURCEW(1));
    wc.hIconSm       = LoadIconW(hinst, MAKEINTRESOURCEW(1));
    if (!wc.hIcon) wc.hIcon = LoadIconW(NULL, IDI_APPLICATION);
    wc.hCursor       = LoadCursorW(NULL, IDC_ARROW);
    wc.hbrBackground = (HBRUSH)GetStockObject(BLACK_BRUSH);
    wc.lpszClassName = L"HWHMainWindowClass";
    RegisterClassExW(&wc);

    DWORD style = WS_OVERLAPPEDWINDOW;
    RECT rc = { 0, 0, w > 0 ? w : kClientW, h > 0 ? h : kClientH };
    AdjustWindowRectEx(&rc, style, TRUE, 0);

    WCHAR wtitle[128];
    utf8_to_wide(title && *title ? title : "Hollywood High", wtitle, 128);
    g_hmenu = CreateMenu();

    int win_w = rc.right - rc.left;
    int win_h = rc.bottom - rc.top;
    int sx = (GetSystemMetrics(SM_CXSCREEN) - win_w) / 2;
    int sy = (GetSystemMetrics(SM_CYSCREEN) - win_h) / 2;
    if (sx < 0) sx = 40;
    if (sy < 0) sy = 40;

    g_hwnd = CreateWindowExW(
        0, wc.lpszClassName, wtitle, style,
        sx, sy, win_w, win_h, NULL, g_hmenu, hinst, NULL);
    if (!g_hwnd) return -1;

    ShowWindow(g_hwnd, is_background() ? SW_SHOWNOACTIVATE : SW_SHOW);
    UpdateWindow(g_hwnd);
    hwh_app_pump(0.05);
    hwh_input_script_poll();
    return 0;
}

void *hwh_app_view(void) {
    return (void *)g_hwnd;
}

void hwh_app_pump(double seconds) {
    ULONGLONG end = GetTickCount64() + (ULONGLONG)(seconds > 0.0 ? seconds * 1000.0 : 0.0);
    MSG msg;
    for (;;) {
        int did = 0;
        while (PeekMessageW(&msg, NULL, 0, 0, PM_REMOVE)) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
            did = 1;
        }
        ULONGLONG now = GetTickCount64();
        if (now >= end) break;
        if (!did) {
            DWORD rem = (DWORD)(end - now);
            MsgWaitForMultipleObjects(0, NULL, FALSE, rem < 4 ? rem : 4, QS_ALLINPUT);
        }
    }
}

/* ── Cursors ── */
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

static HCURSOR make_mono_cursor(const struct hwh_cursor_mono *m) {
    /* CreateCursor expects top-down AND/XOR bitmaps (32x32, 128 bytes each). */
    uint8_t and_top[128], xor_top[128];
    for (int y = 0; y < 32; y++) {
        memcpy(and_top + y * 4, m->and_mask + (31 - y) * 4, 4);
        memcpy(xor_top + y * 4, m->xor_mask + (31 - y) * 4, 4);
    }
    return CreateCursor(GetModuleHandleW(NULL), m->hot_x, m->hot_y, 32, 32, and_top, xor_top);
}

void hwh_app_set_cursor(int kind, const struct hwh_cursor_mono *mono, int visible) {
    HCURSOR c = NULL;
    switch (kind) {
        case HWH_CURSOR_ARROW: c = LoadCursorW(NULL, IDC_ARROW); break;
        case HWH_CURSOR_IBEAM: c = LoadCursorW(NULL, IDC_IBEAM); break;
        case HWH_CURSOR_CROSS: c = LoadCursorW(NULL, IDC_CROSS); break;
        case HWH_CURSOR_WAIT:
            if (!g_cur_wait) {
                struct hwh_cursor_mono m;
                memcpy(m.xor_mask, kWaitXor, 128);
                memcpy(m.and_mask, kWaitAnd, 128);
                m.hot_x = 16; m.hot_y = 16;
                g_cur_wait = make_mono_cursor(&m);
            }
            c = g_cur_wait;
            break;
        case HWH_CURSOR_MONO:
            if (mono && (!g_last_mono_valid || memcmp(&g_last_mono, mono, sizeof g_last_mono) != 0)) {
                if (g_cur_mono) DestroyCursor(g_cur_mono);
                g_last_mono = *mono;
                g_last_mono_valid = 1;
                g_cur_mono = make_mono_cursor(mono);
            }
            c = g_cur_mono;
            break;
        default:
            break;
    }
    g_cur_current = c;
    g_cur_visible = visible ? 1 : 0;
    SetCursor(g_cur_visible ? (c ? c : LoadCursorW(NULL, IDC_ARROW)) : NULL);
}

void hwh_app_beep(void) {
    MessageBeep(MB_OK);
}

int hwh_app_message_box(const char *caption, const char *text, unsigned type) {
    WCHAR wcap[256], wtxt[2048];
    utf8_to_wide(caption && *caption ? caption : "Hollywood High", wcap, 256);
    utf8_to_wide(text ? text : "", wtxt, 2048);
    return MessageBoxW(g_hwnd, wtxt, wcap, type);
}

/* ── Native Win16 RT_DIALOG ── */
#define MAX_DLG_CTRL 64
static HWND g_dlg;
static struct { int id; int is_edit; HWND hwnd; } g_dlg_ctrls[MAX_DLG_CTRL];
static int  g_dlg_nctrl;
static int  (*g_dlg_on_button)(int id);
static int  g_dlg_done;
static int  g_dlg_result;

static LRESULT CALLBACK dlg_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
        case WM_COMMAND: {
            int id = (int)LOWORD(wp);
            if (HIWORD(wp) == BN_CLICKED && id) {
                int r = g_dlg_on_button ? g_dlg_on_button(id) : id;
                if (r >= 0) {
                    g_dlg_result = r;
                    g_dlg_done = 1;
                }
                return 0;
            }
            break;
        }
        case WM_CLOSE:
            g_dlg_result = IDCANCEL;
            g_dlg_done = 1;
            return 0;
        default:
            break;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void hwh_app_dialog_begin(const char *title, const struct hwh_dlg_item *items, int n) {
    static int reg;
    HINSTANCE hinst = GetModuleHandleW(NULL);
    if (!reg) {
        WNDCLASSEXW wc;
        memset(&wc, 0, sizeof wc);
        wc.cbSize        = sizeof wc;
        wc.lpfnWndProc   = dlg_wndproc;
        wc.hInstance     = hinst;
        wc.hCursor       = LoadCursorW(NULL, IDC_ARROW);
        wc.hbrBackground = (HBRUSH)(COLOR_BTNFACE + 1);
        wc.lpszClassName = L"HWHModalDialogClass";
        RegisterClassExW(&wc);
        reg = 1;
    }

    int W = 0, H = 0;
    for (int i = 0; i < n; i++) {
        if (items[i].x + items[i].w > W) W = items[i].x + items[i].w;
        if (items[i].y + items[i].h > H) H = items[i].y + items[i].h;
    }
    W += 20; H += 20;
    if (W < 200) W = 200;
    if (H < 80)  H = 80;

    DWORD style = WS_POPUP | WS_CAPTION | WS_SYSMENU | WS_VISIBLE;
    RECT rc = { 0, 0, W, H };
    AdjustWindowRectEx(&rc, style, FALSE, WS_EX_DLGMODALFRAME);

    WCHAR wtitle[256];
    utf8_to_wide(title && *title ? title : "Hollywood High", wtitle, 256);
    int dw = rc.right - rc.left, dh = rc.bottom - rc.top;
    int sx = (GetSystemMetrics(SM_CXSCREEN) - dw) / 2;
    int sy = (GetSystemMetrics(SM_CYSCREEN) - dh) / 2;

    g_dlg = CreateWindowExW(WS_EX_DLGMODALFRAME, L"HWHModalDialogClass", wtitle,
                            style, sx, sy, dw, dh, g_hwnd, NULL, hinst, NULL);
    HFONT ui_font = (HFONT)GetStockObject(DEFAULT_GUI_FONT);
    g_dlg_nctrl = 0;
    g_dlg_result = IDCANCEL;
    g_dlg_done = 0;

    for (int i = 0; i < n && g_dlg_nctrl < MAX_DLG_CTRL; i++) {
        const struct hwh_dlg_item *it = &items[i];
        if (!it->cls || !*it->cls) continue;
        int cw = it->w > 0 ? it->w : 60;
        int ch = it->h > 0 ? it->h : 20;
        WCHAR wtxt[512];
        utf8_to_wide(it->text ? it->text : "", wtxt, 512);

        HWND ctl = NULL;
        int is_edit = 0;
        if (!strcasecmp(it->cls, "Edit")) {
            ctl = CreateWindowExW(WS_EX_CLIENTEDGE, L"EDIT", wtxt,
                                  WS_CHILD | WS_VISIBLE | WS_TABSTOP | ES_AUTOHSCROLL,
                                  10 + it->x, 10 + it->y, cw, ch, g_dlg,
                                  (HMENU)(INT_PTR)it->id, hinst, NULL);
            is_edit = 1;
        } else if (!strcasecmp(it->cls, "Static")) {
            ctl = CreateWindowExW(0, L"STATIC", wtxt,
                                  WS_CHILD | WS_VISIBLE,
                                  10 + it->x, 10 + it->y, cw, ch, g_dlg,
                                  (HMENU)(INT_PTR)it->id, hinst, NULL);
        } else if (!strcasecmp(it->cls, "Button")) {
            int cmd = it->id ? it->id : IDOK;
            DWORD bs = WS_CHILD | WS_VISIBLE | WS_TABSTOP |
                       (cmd == IDOK ? BS_DEFPUSHBUTTON : BS_PUSHBUTTON);
            ctl = CreateWindowExW(0, L"BUTTON", wtxt, bs,
                                  10 + it->x, 10 + it->y, cw, ch, g_dlg,
                                  (HMENU)(INT_PTR)cmd, hinst, NULL);
        }
        if (ctl) {
            SendMessageW(ctl, WM_SETFONT, (WPARAM)ui_font, TRUE);
            if (!strcasecmp(it->cls, "Edit") || !strcasecmp(it->cls, "Static")) {
                g_dlg_ctrls[g_dlg_nctrl].id = it->id;
                g_dlg_ctrls[g_dlg_nctrl].is_edit = is_edit;
                g_dlg_ctrls[g_dlg_nctrl].hwnd = ctl;
                g_dlg_nctrl++;
            }
        }
    }
}

int hwh_app_dialog_run(int (*on_button)(int id)) {
    if (!g_dlg) return IDCANCEL;
    g_dlg_on_button = on_button;
    g_dlg_done = 0;
    if (g_hwnd) EnableWindow(g_hwnd, FALSE);
    MSG msg;
    while (!g_dlg_done && GetMessageW(&msg, NULL, 0, 0) > 0) {
        if (!IsDialogMessageW(g_dlg, &msg)) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }
    if (g_hwnd) {
        EnableWindow(g_hwnd, TRUE);
        SetForegroundWindow(g_hwnd);
    }
    g_dlg_on_button = NULL;
    return g_dlg_result;
}

void hwh_app_dialog_end(void) {
    if (g_dlg) {
        DestroyWindow(g_dlg);
        g_dlg = NULL;
    }
    g_dlg_nctrl = 0;
}

void hwh_app_dialog_set_text(int id, const char *text) {
    if (!text) return;
    WCHAR wtxt[512];
    utf8_to_wide(text, wtxt, 512);
    for (int i = 0; i < g_dlg_nctrl; i++) {
        if (g_dlg_ctrls[i].id == id) {
            SetWindowTextW(g_dlg_ctrls[i].hwnd, wtxt);
            return;
        }
    }
}

int hwh_app_dialog_edit(int id, char *buf, int bufsz) {
    if (!buf || bufsz <= 0) return 0;
    for (int i = 0; i < g_dlg_nctrl; i++) {
        if (g_dlg_ctrls[i].id == id && g_dlg_ctrls[i].is_edit) {
            WCHAR wtxt[512];
            GetWindowTextW(g_dlg_ctrls[i].hwnd, wtxt, 512);
            wide_to_utf8(wtxt, buf, bufsz);
            return (int)strlen(buf);
        }
    }
    return 0;
}

/* ── Native Win32 Menu Bar ── */
static void build_win_menu(HMENU hm, const hwh_menu_item *items, int n) {
    int i = 0;
    while (i < n) {
        const hwh_menu_item *it = &items[i];
        i += 1 + (it->nchildren > 0 ? it->nchildren : 0);
        if (!it->title || (it->flags & HWH_MENU_SEP)) {
            AppendMenuW(hm, MF_SEPARATOR, 0, NULL);
            continue;
        }
        char lbl[160];
        if (it->accel && *it->accel)
            snprintf(lbl, sizeof lbl, "%s\t%s", it->title, it->accel);
        else
            snprintf(lbl, sizeof lbl, "%s", it->title);
        WCHAR wlbl[160];
        utf8_to_wide(lbl, wlbl, 160);

        UINT flags = MF_STRING;
        if (it->flags & HWH_MENU_DISABLED) flags |= MF_GRAYED;
        if (it->flags & HWH_MENU_CHECKED)  flags |= MF_CHECKED;
        if (it->nchildren > 0) {
            HMENU sub = CreatePopupMenu();
            build_win_menu(sub, it->children, it->nchildren);
            AppendMenuW(hm, flags | MF_POPUP, (UINT_PTR)sub, wlbl);
        } else {
            AppendMenuW(hm, flags, (UINT_PTR)it->id, wlbl);
        }
    }
}

void hwh_app_set_menu(const hwh_menu_item *items, int n) {
    if (!g_hwnd) return;
    HMENU old = g_hmenu;
    g_hmenu = CreateMenu();
    if (items && n > 0) build_win_menu(g_hmenu, items, n);
    SetMenu(g_hwnd, g_hmenu);
    DrawMenuBar(g_hwnd);
    if (old) DestroyMenu(old);
}

void hwh_menu_apply_state(const hwh_menu_item *items, int n) {
    if (!g_hmenu || !items || n <= 0) return;
    for (int i = 0; i < n; i++) {
        if (!items[i].title || items[i].nchildren > 0 || !items[i].id) continue;
        EnableMenuItem(g_hmenu, (UINT)items[i].id,
                       MF_BYCOMMAND | ((items[i].flags & HWH_MENU_DISABLED) ? MF_GRAYED : MF_ENABLED));
        CheckMenuItem(g_hmenu, (UINT)items[i].id,
                      MF_BYCOMMAND | ((items[i].flags & HWH_MENU_CHECKED) ? MF_CHECKED : MF_UNCHECKED));
    }
}

/* ── Native Win32 File Dialogs ── */
int hwh_app_file_dialog(int save, const char *title, const char *name, const char *dir,
                        const char *filters, char *out, int outsz) {
    if (!out || outsz <= 0) return 0;
    WCHAR wfile[1024] = L"";
    WCHAR wtitle[256] = L"";
    WCHAR wdir[1024]  = L"";
    WCHAR wfilt[1024];
    memset(wfilt, 0, sizeof wfilt);

    if (name && *name) utf8_to_wide(name, wfile, 1024);
    if (title && *title) utf8_to_wide(title, wtitle, 256);
    if (dir && *dir) {
        char norm[1024];
        snprintf(norm, sizeof norm, "%s", dir);
        for (char *p = norm; *p; p++) if (*p == '/') *p = '\\';
        utf8_to_wide(norm, wdir, 1024);
    }
    if (filters && *filters) {
        int dst = 0;
        const char *p = filters;
        while (*p && dst < 1020) {
            int n = MultiByteToWideChar(CP_UTF8, 0, p, -1, wfilt + dst, 1022 - dst);
            if (n <= 0) break;
            dst += n;
            p += strlen(p) + 1;
        }
        wfilt[dst] = 0;
    }

    OPENFILENAMEW ofn;
    memset(&ofn, 0, sizeof ofn);
    ofn.lStructSize     = sizeof ofn;
    ofn.hwndOwner       = g_hwnd;
    ofn.lpstrFilter     = wfilt[0] ? wfilt : L"Hollywood High Plays (*.hhi)\0*.hhi\0All Files (*.*)\0*.*\0";
    ofn.lpstrFile       = wfile;
    ofn.nMaxFile        = 1024;
    ofn.lpstrInitialDir = wdir[0] ? wdir : NULL;
    ofn.lpstrTitle      = wtitle[0] ? wtitle : NULL;
    ofn.Flags           = OFN_NOCHANGEDIR | (save ? OFN_OVERWRITEPROMPT : (OFN_FILEMUSTEXIST | OFN_PATHMUSTEXIST));

    BOOL ok = save ? GetSaveFileNameW(&ofn) : GetOpenFileNameW(&ofn);
    if (!ok) return 0;
    wide_to_utf8(wfile, out, outsz);
    for (char *p = out; *p; p++) if (*p == '\\') *p = '/';
    return out[0] ? 1 : 0;
}

int hwh_app_open_url(const char *url) {
    if (!url || !*url) return -1;
    if (is_background()) {
        fprintf(stderr, "[app] background run: not opening %s\n", url);
        return 0;
    }
    HINSTANCE r = ShellExecuteA(g_hwnd, "open", url, NULL, NULL, SW_SHOWNORMAL);
    return (INT_PTR)r > 32 ? 0 : -1;
}

/* ── Thread-safe PNG writer using zlib (zero extra deps) ── */
static void put_be32(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)(v >> 24); p[1] = (uint8_t)(v >> 16);
    p[2] = (uint8_t)(v >> 8);  p[3] = (uint8_t)v;
}

static int write_chunk(FILE *fp, const char type[4], const uint8_t *data, uint32_t len) {
    uint8_t hdr[8];
    put_be32(hdr, len);
    memcpy(hdr + 4, type, 4);
    if (fwrite(hdr, 1, 8, fp) != 8) return -1;
    if (len && fwrite(data, 1, len, fp) != len) return -1;
    uLong c = crc32(0L, Z_NULL, 0);
    c = crc32(c, (const Bytef *)type, 4);
    if (len) c = crc32(c, (const Bytef *)data, len);
    uint8_t cb[4];
    put_be32(cb, (uint32_t)c);
    return fwrite(cb, 1, 4, fp) == 4 ? 0 : -1;
}

int hwh_write_png(const char *path, const uint8_t *rgb, int w, int h) {
    if (!path || !rgb || w <= 0 || h <= 0) return -1;
    size_t stride = (size_t)w * 3 + 1;
    size_t raw_sz = stride * (size_t)h;
    uint8_t *raw = (uint8_t *)malloc(raw_sz);
    if (!raw) return -1;
    for (int y = 0; y < h; y++) {
        raw[(size_t)y * stride] = 0; /* filter: None */
        memcpy(raw + (size_t)y * stride + 1, rgb + (size_t)y * (size_t)w * 3, (size_t)w * 3);
    }
    uLongf zsz = compressBound((uLong)raw_sz);
    uint8_t *zbuf = (uint8_t *)malloc(zsz);
    if (!zbuf) { free(raw); return -1; }
    if (compress2(zbuf, &zsz, raw, (uLong)raw_sz, Z_BEST_SPEED) != Z_OK) {
        free(zbuf); free(raw); return -1;
    }
    free(raw);

    FILE *fp = fopen(path, "wb");
    if (!fp) { free(zbuf); return -1; }
    static const uint8_t sig[8] = { 137, 80, 78, 71, 13, 10, 26, 10 };
    uint8_t ihdr[13];
    put_be32(ihdr + 0, (uint32_t)w);
    put_be32(ihdr + 4, (uint32_t)h);
    ihdr[8] = 8; ihdr[9] = 2; ihdr[10] = 0; ihdr[11] = 0; ihdr[12] = 0;
    int ok = (fwrite(sig, 1, 8, fp) == 8 &&
              write_chunk(fp, "IHDR", ihdr, 13) == 0 &&
              write_chunk(fp, "IDAT", zbuf, (uint32_t)zsz) == 0 &&
              write_chunk(fp, "IEND", NULL, 0) == 0) ? 0 : -1;
    fclose(fp);
    free(zbuf);
    return ok;
}

/* ── Printing ── */
static HDC g_print_dc;

int hwh_app_print_dialog(int setup, char *device, int device_sz, int *from, int *to, int *copies) {
    if (g_print_dc) { DeleteDC(g_print_dc); g_print_dc = NULL; }
    PRINTDLGW pd;
    memset(&pd, 0, sizeof pd);
    pd.lStructSize = sizeof pd;
    pd.hwndOwner   = g_hwnd;
    pd.Flags       = PD_RETURNDC | (setup ? PD_PRINTSETUP : 0);
    pd.nFromPage   = (WORD)(from && *from > 0 ? *from : 1);
    pd.nToPage     = (WORD)(to && *to > 0 ? *to : 1);
    pd.nMinPage    = 1;
    pd.nMaxPage    = 999;
    pd.nCopies     = (WORD)(copies && *copies > 0 ? *copies : 1);
    if (!PrintDlgW(&pd)) return 0;
    g_print_dc = pd.hDC;
    if (device && device_sz > 0) snprintf(device, (size_t)device_sz, "Windows Printer");
    if (from) *from = pd.nFromPage;
    if (to) *to = pd.nToPage;
    if (copies) *copies = pd.nCopies > 0 ? pd.nCopies : 1;
    if (pd.hDevMode) GlobalFree(pd.hDevMode);
    if (pd.hDevNames) GlobalFree(pd.hDevNames);
    return 1;
}

int hwh_app_print_pages(const char *title, const uint8_t * const *pages, int n, int w, int h,
                        int dpi, const uint8_t *pal_bgra) {
    if (!pages || n <= 0 || w <= 0 || h <= 0 || !pal_bgra) return -1;
    const char *dir = getenv("RECOMP_PRINT_DIR");
    if (dir && *dir) {
        _mkdir(dir);
        for (int i = 0; i < n; i++) {
            uint8_t *rgb = (uint8_t *)malloc((size_t)w * (size_t)h * 3);
            if (!rgb) break;
            for (int k = 0; k < w * h; k++) {
                const uint8_t *c = pal_bgra + (size_t)pages[i][k] * 4;
                rgb[k * 3 + 0] = c[2]; rgb[k * 3 + 1] = c[1]; rgb[k * 3 + 2] = c[0];
            }
            char file[1024];
            snprintf(file, sizeof file, "%s/page-%d.png", dir, i + 1);
            hwh_write_png(file, rgb, w, h);
            free(rgb);
        }
    }
    if (is_background() || !g_print_dc) return 0;

    WCHAR wtitle[256];
    utf8_to_wide(title && *title ? title : "Hollywood High", wtitle, 256);
    DOCINFOW di;
    memset(&di, 0, sizeof di);
    di.cbSize = sizeof di;
    di.lpszDocName = wtitle;
    if (StartDocW(g_print_dc, &di) <= 0) return -1;

    int pw = GetDeviceCaps(g_print_dc, HORZRES);
    int ph = GetDeviceCaps(g_print_dc, VERTRES);
    uint32_t *bgra = (uint32_t *)malloc((size_t)w * (size_t)h * 4);
    BITMAPINFO bi;
    memset(&bi, 0, sizeof bi);
    bi.bmiHeader.biSize        = sizeof bi.bmiHeader;
    bi.bmiHeader.biWidth       = w;
    bi.bmiHeader.biHeight      = -h;
    bi.bmiHeader.biPlanes      = 1;
    bi.bmiHeader.biBitCount    = 32;
    bi.bmiHeader.biCompression = BI_RGB;

    for (int i = 0; i < n && bgra; i++) {
        for (int k = 0; k < w * h; k++) {
            const uint8_t *c = pal_bgra + (size_t)pages[i][k] * 4;
            bgra[k] = ((uint32_t)c[0]) | ((uint32_t)c[1] << 8) | ((uint32_t)c[2] << 16) | 0xFF000000u;
        }
        StartPage(g_print_dc);
        StretchDIBits(g_print_dc, 0, 0, pw, ph, 0, 0, w, h, bgra, &bi, DIB_RGB_COLORS, SRCCOPY);
        EndPage(g_print_dc);
    }
    free(bgra);
    EndDoc(g_print_dc);
    DeleteDC(g_print_dc);
    g_print_dc = NULL;
    (void)dpi;
    return 0;
}
