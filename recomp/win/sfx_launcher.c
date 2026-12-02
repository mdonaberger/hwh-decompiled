/* sfx_launcher.c — Self-contained single-EXE Windows 11 launcher for Hollywood High.
 *
 * Layout of the single .exe:
 *   [PE executable (this launcher)]
 *   [zstd-compressed HWHPK001 archive payload]
 *   [32-byte footer: "HWHPK001" + u64 payload_off + u64 payload_size + u64 bundle_id]
 *
 * On first run for a given bundle_id, unpacks the runtime, SoftVoice TTS sidecars,
 * fonts, help, and all game assets once into %LOCALAPPDATA%\Hollywood High\bundle-<id>\
 * (with a native Win32 progress bar and NTFS hardlink deduplication). Subsequent runs
 * launch immediately. Forwards dropped/CLI .hhi files via RECOMP_OPEN_FILE and flags
 * like --unlock directly to hwh16.exe. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <zstd.h>

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define FOOTER_MAGIC "HWHPK001"
#define FOOTER_SIZE  32

static uint64_t rd_le64(const uint8_t *p) {
    uint64_t v = 0;
    for (int i = 0; i < 8; i++) v |= ((uint64_t)p[i]) << (i * 8);
    return v;
}
static uint16_t rd_le16(const uint8_t *p) {
    return (uint16_t)p[0] | ((uint16_t)p[1] << 8);
}

static void fail_box(const char *msg) {
    MessageBoxA(NULL, msg, "Hollywood High", MB_OK | MB_ICONERROR);
}

static void ensure_parent_dirs(const char *path) {
    char tmp[1024];
    snprintf(tmp, sizeof tmp, "%s", path);
    for (char *p = tmp + 3; *p; p++) {
        if (*p == '\\' || *p == '/') {
            char saved = *p;
            *p = 0;
            CreateDirectoryA(tmp, NULL);
            *p = saved;
        }
    }
}

static void join_rel(const char *root, const char *rel, char *out, size_t cap) {
    size_t n = (size_t)snprintf(out, cap, "%s\\%s", root, rel);
    for (size_t i = 0; i < n && i < cap; i++)
        if (out[i] == '/') out[i] = '\\';
}

/* ── Minimal native GDI progress window (shown only on first-run extraction) ── */
static HWND g_prog_hwnd;
static int  g_prog_pct;

static LRESULT CALLBACK prog_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    if (msg == WM_PAINT) {
        PAINTSTRUCT ps;
        HDC hdc = BeginPaint(hwnd, &ps);
        RECT rc;
        GetClientRect(hwnd, &rc);
        FillRect(hdc, &rc, (HBRUSH)(COLOR_BTNFACE + 1));

        HFONT fnt = (HFONT)GetStockObject(DEFAULT_GUI_FONT);
        HGDIOBJ old = SelectObject(hdc, fnt);
        SetBkMode(hdc, TRANSPARENT);
        SetTextColor(hdc, GetSysColor(COLOR_WINDOWTEXT));
        RECT tr = { 20, 16, rc.right - 20, 42 };
        char txt[128];
        snprintf(txt, sizeof txt, "Preparing Hollywood High (first launch)... %d%%", g_prog_pct);
        DrawTextA(hdc, txt, -1, &tr, DT_LEFT | DT_SINGLELINE | DT_VCENTER);

        RECT bar = { 20, 48, rc.right - 20, 72 };
        FrameRect(hdc, &bar, (HBRUSH)GetStockObject(GRAY_BRUSH));
        RECT inner = { bar.left + 2, bar.top + 2, bar.right - 2, bar.bottom - 2 };
        FillRect(hdc, &inner, (HBRUSH)GetStockObject(WHITE_BRUSH));
        int fill_w = (inner.right - inner.left) * g_prog_pct / 100;
        if (fill_w > 0) {
            RECT fill = { inner.left, inner.top, inner.left + fill_w, inner.bottom };
            HBRUSH br = CreateSolidBrush(RGB(0, 120, 215));
            FillRect(hdc, &fill, br);
            DeleteObject(br);
        }
        SelectObject(hdc, old);
        EndPaint(hwnd, &ps);
        return 0;
    }
    return DefWindowProcA(hwnd, msg, wp, lp);
}

static void prog_open(void) {
    HINSTANCE hi = GetModuleHandleA(NULL);
    WNDCLASSA wc;
    memset(&wc, 0, sizeof wc);
    wc.lpfnWndProc   = prog_wndproc;
    wc.hInstance     = hi;
    wc.hIcon         = LoadIconA(hi, MAKEINTRESOURCEA(1));
    wc.hCursor       = LoadCursorA(NULL, IDC_WAIT);
    wc.hbrBackground = (HBRUSH)(COLOR_BTNFACE + 1);
    wc.lpszClassName = "HWHExtractProgress";
    RegisterClassA(&wc);

    int w = 420, h = 128;
    int sx = (GetSystemMetrics(SM_CXSCREEN) - w) / 2;
    int sy = (GetSystemMetrics(SM_CYSCREEN) - h) / 2;
    g_prog_hwnd = CreateWindowExA(WS_EX_TOPMOST, wc.lpszClassName, "Hollywood High",
                                  WS_OVERLAPPED | WS_CAPTION | WS_VISIBLE,
                                  sx, sy, w, h, NULL, NULL, hi, NULL);
    UpdateWindow(g_prog_hwnd);
}

static void prog_update(int pct) {
    if (pct < 0) pct = 0; if (pct > 100) pct = 100;
    if (pct == g_prog_pct && g_prog_hwnd) {
        MSG m;
        while (PeekMessageA(&m, NULL, 0, 0, PM_REMOVE)) { TranslateMessage(&m); DispatchMessageA(&m); }
        return;
    }
    g_prog_pct = pct;
    if (g_prog_hwnd) {
        InvalidateRect(g_prog_hwnd, NULL, FALSE);
        UpdateWindow(g_prog_hwnd);
        MSG m;
        while (PeekMessageA(&m, NULL, 0, 0, PM_REMOVE)) { TranslateMessage(&m); DispatchMessageA(&m); }
    }
}

static void prog_close(void) {
    if (g_prog_hwnd) { DestroyWindow(g_prog_hwnd); g_prog_hwnd = NULL; }
}

/* ── Streaming zstd reader ── */
struct zreader {
    HANDLE   fh;
    uint64_t rem;
    uint64_t total;
    uint64_t consumed;
    ZSTD_DStream *zs;
    uint8_t *in_buf;
    size_t   in_cap;
    ZSTD_inBuffer zin;
    uint8_t *out_buf;
    size_t   out_cap;
    size_t   out_pos;
    size_t   out_len;
};

static int zr_init(struct zreader *z, HANDLE fh, uint64_t off, uint64_t size) {
    memset(z, 0, sizeof *z);
    z->fh = fh;
    z->rem = size;
    z->total = size;
    LARGE_INTEGER li;
    li.QuadPart = (LONGLONG)off;
    if (!SetFilePointerEx(fh, li, NULL, FILE_BEGIN)) return -1;
    z->zs = ZSTD_createDStream();
    if (!z->zs) return -1;
    ZSTD_initDStream(z->zs);
    z->in_cap  = 256 * 1024;
    z->out_cap = 256 * 1024;
    z->in_buf  = (uint8_t *)malloc(z->in_cap);
    z->out_buf = (uint8_t *)malloc(z->out_cap);
    if (!z->in_buf || !z->out_buf) return -1;
    z->zin.src = z->in_buf;
    return 0;
}

static void zr_free(struct zreader *z) {
    if (z->zs) ZSTD_freeDStream(z->zs);
    free(z->in_buf);
    free(z->out_buf);
}

static int zr_read(struct zreader *z, void *dst, size_t n) {
    uint8_t *out = (uint8_t *)dst;
    while (n > 0) {
        if (z->out_pos < z->out_len) {
            size_t take = z->out_len - z->out_pos;
            if (take > n) take = n;
            memcpy(out, z->out_buf + z->out_pos, take);
            out += take;
            z->out_pos += take;
            n -= take;
            continue;
        }
        if (z->zin.pos >= z->zin.size) {
            if (z->rem == 0) return -1;
            DWORD want = z->rem > z->in_cap ? (DWORD)z->in_cap : (DWORD)z->rem;
            DWORD got = 0;
            if (!ReadFile(z->fh, z->in_buf, want, &got, NULL) || got == 0) return -1;
            z->rem -= got;
            z->consumed += got;
            z->zin.src  = z->in_buf;
            z->zin.size = got;
            z->zin.pos  = 0;
            if (z->total > 0) prog_update((int)(z->consumed * 100 / z->total));
        }
        ZSTD_outBuffer zout = { z->out_buf, z->out_cap, 0 };
        size_t rc = ZSTD_decompressStream(z->zs, &zout, &z->zin);
        if (ZSTD_isError(rc)) return -1;
        z->out_pos = 0;
        z->out_len = zout.pos;
    }
    return 0;
}

static int extract_bundle(HANDLE fh, uint64_t off, uint64_t size, const char *root) {
    struct zreader z;
    if (zr_init(&z, fh, off, size) != 0) { zr_free(&z); return -1; }

    prog_open();
    uint8_t *copybuf = (uint8_t *)malloc(256 * 1024);
    int ok = 0;
    for (;;) {
        uint8_t kind = 0;
        if (zr_read(&z, &kind, 1) != 0) { ok = -1; break; }
        if (kind == 0) break; /* end of archive */

        if (kind == 1) { /* regular file */
            uint8_t hdr[10];
            if (zr_read(&z, hdr, 10) != 0) { ok = -1; break; }
            uint16_t plen = rd_le16(hdr);
            uint64_t fsz  = rd_le64(hdr + 2);
            if (plen == 0 || plen >= 700) { ok = -1; break; }
            char rel[768];
            if (zr_read(&z, rel, plen) != 0) { ok = -1; break; }
            rel[plen] = 0;

            char full[1024];
            join_rel(root, rel, full, sizeof full);
            ensure_parent_dirs(full);
            HANDLE wf = CreateFileA(full, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS,
                                    FILE_ATTRIBUTE_NORMAL, NULL);
            if (wf == INVALID_HANDLE_VALUE) { ok = -1; break; }
            uint64_t left = fsz;
            while (left > 0) {
                size_t chunk = left > 256 * 1024 ? 256 * 1024 : (size_t)left;
                if (zr_read(&z, copybuf, chunk) != 0) { ok = -1; break; }
                DWORD wr = 0;
                if (!WriteFile(wf, copybuf, (DWORD)chunk, &wr, NULL) || wr != (DWORD)chunk) { ok = -1; break; }
                left -= chunk;
            }
            CloseHandle(wf);
            if (ok != 0) break;
        } else if (kind == 2) { /* hardlink */
            uint8_t hdr[4];
            if (zr_read(&z, hdr, 4) != 0) { ok = -1; break; }
            uint16_t plen = rd_le16(hdr);
            uint16_t tlen = rd_le16(hdr + 2);
            if (plen == 0 || plen >= 700 || tlen == 0 || tlen >= 700) { ok = -1; break; }
            char rel[768], trel[768];
            if (zr_read(&z, rel, plen) != 0 || zr_read(&z, trel, tlen) != 0) { ok = -1; break; }
            rel[plen] = 0; trel[tlen] = 0;
            char full[1024], target[1024];
            join_rel(root, rel, full, sizeof full);
            join_rel(root, trel, target, sizeof target);
            ensure_parent_dirs(full);
            DeleteFileA(full);
            if (!CreateHardLinkA(full, target, NULL)) {
                /* Fallback to copy if filesystem does not support NTFS hardlinks */
                if (!CopyFileA(target, full, FALSE)) { ok = -1; break; }
            }
        } else {
            ok = -1;
            break;
        }
    }
    free(copybuf);
    zr_free(&z);
    if (ok == 0) prog_update(100);
    prog_close();
    return ok;
}

static int has_hhi_ext(const char *s) {
    const char *dot = strrchr(s, '.');
    return dot && _stricmp(dot, ".hhi") == 0;
}

int main(int argc, char *argv[]) {
    SetProcessDPIAware();

    char self[1024];
    DWORD sn = GetModuleFileNameA(NULL, self, sizeof self - 1);
    if (sn == 0 || sn >= sizeof self) { fail_box("Cannot locate executable path."); return 1; }
    self[sn] = 0;

    HANDLE fh = CreateFileA(self, GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING,
                            FILE_ATTRIBUTE_NORMAL, NULL);
    if (fh == INVALID_HANDLE_VALUE) { fail_box("Cannot open executable."); return 1; }

    LARGE_INTEGER fsize;
    if (!GetFileSizeEx(fh, &fsize) || fsize.QuadPart <= FOOTER_SIZE) {
        CloseHandle(fh);
        fail_box("Executable is missing its bundled game payload.");
        return 1;
    }

    LARGE_INTEGER seek;
    seek.QuadPart = fsize.QuadPart - FOOTER_SIZE;
    uint8_t footer[FOOTER_SIZE];
    DWORD got = 0;
    if (!SetFilePointerEx(fh, seek, NULL, FILE_BEGIN) ||
        !ReadFile(fh, footer, FOOTER_SIZE, &got, NULL) || got != FOOTER_SIZE ||
        memcmp(footer, FOOTER_MAGIC, 8) != 0) {
        CloseHandle(fh);
        fail_box("Invalid Hollywood High bundle footer.");
        return 1;
    }
    uint64_t payload_off  = rd_le64(footer + 8);
    uint64_t payload_size = rd_le64(footer + 16);
    uint64_t bundle_id    = rd_le64(footer + 24);
    if (payload_off + payload_size + FOOTER_SIZE != (uint64_t)fsize.QuadPart) {
        CloseHandle(fh);
        fail_box("Corrupted Hollywood High bundle size.");
        return 1;
    }

    char base[768];
    const char *lad = getenv("LOCALAPPDATA");
    if (!lad || !*lad) lad = getenv("TEMP");
    if (!lad || !*lad) lad = ".";
    snprintf(base, sizeof base, "%s\\Hollywood High", lad);
    CreateDirectoryA(base, NULL);

    char root[900];
    snprintf(root, sizeof root, "%s\\bundle-%016llx", base, (unsigned long long)bundle_id);
    CreateDirectoryA(root, NULL);

    char ready[1024];
    snprintf(ready, sizeof ready, "%s\\.ready", root);
    if (GetFileAttributesA(ready) == INVALID_FILE_ATTRIBUTES) {
        if (extract_bundle(fh, payload_off, payload_size, root) != 0) {
            CloseHandle(fh);
            fail_box("Failed to extract Hollywood High game assets (check free disk space).");
            return 1;
        }
        HANDLE rf = CreateFileA(ready, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
        if (rf != INVALID_HANDLE_VALUE) { DWORD w = 0; WriteFile(rf, "ok\n", 3, &w, NULL); CloseHandle(rf); }
    }
    CloseHandle(fh);

    /* Configure engine environment (only set defaults if caller did not override). */
    char tts_path[1024];
    snprintf(tts_path, sizeof tts_path, "%s\\bin\\sv-session.exe", root);
    if (!getenv("HWH_TTS_SESSION"))       SetEnvironmentVariableA("HWH_TTS_SESSION", tts_path);
    if (!getenv("RECOMP_TICK_FIX"))       SetEnvironmentVariableA("RECOMP_TICK_FIX", "1");
    if (!getenv("RECOMP_BAND_COMPOSITE")) SetEnvironmentVariableA("RECOMP_BAND_COMPOSITE", "1");
    if (!getenv("RECOMP_SEND_CREATE"))    SetEnvironmentVariableA("RECOMP_SEND_CREATE", "1");

    char hwh_exe[1024];
    snprintf(hwh_exe, sizeof hwh_exe, "%s\\bin\\hwh16.exe", root);

    char cmd[4096];
    int pos = snprintf(cmd, sizeof cmd, "\"%s\"", hwh_exe);
    for (int i = 1; i < argc; i++) {
        if (has_hhi_ext(argv[i])) {
            char full_hhi[1024];
            if (GetFullPathNameA(argv[i], sizeof full_hhi, full_hhi, NULL)) {
                for (char *p = full_hhi; *p; p++) if (*p == '\\') *p = '/';
                SetEnvironmentVariableA("RECOMP_OPEN_FILE", full_hhi);
            }
        } else if (pos < (int)sizeof cmd - 16) {
            pos += snprintf(cmd + pos, sizeof cmd - (size_t)pos, " \"%s\"", argv[i]);
        }
    }

    char logdir[1024], logpath[1080];
    snprintf(logdir, sizeof logdir, "%s\\logs", base);
    CreateDirectoryA(logdir, NULL);
    snprintf(logpath, sizeof logpath, "%s\\hwh16.log", logdir);

    SECURITY_ATTRIBUTES sa;
    memset(&sa, 0, sizeof sa);
    sa.nLength = sizeof sa;
    sa.bInheritHandle = TRUE;
    HANDLE hlog = CreateFileA(logpath, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE,
                              &sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);

    STARTUPINFOA si;
    PROCESS_INFORMATION pi;
    memset(&si, 0, sizeof si);
    memset(&pi, 0, sizeof pi);
    si.cb = sizeof si;
    if (hlog != INVALID_HANDLE_VALUE) {
        si.dwFlags = STARTF_USESTDHANDLES;
        si.hStdOutput = hlog;
        si.hStdError  = hlog;
        si.hStdInput  = GetStdHandle(STD_INPUT_HANDLE);
    }

    if (!CreateProcessA(hwh_exe, cmd, NULL, NULL, TRUE, CREATE_NO_WINDOW,
                        NULL, root, &si, &pi)) {
        if (hlog != INVALID_HANDLE_VALUE) CloseHandle(hlog);
        fail_box("Failed to launch Hollywood High (hwh16.exe).");
        return 1;
    }
    CloseHandle(pi.hThread);
    WaitForSingleObject(pi.hProcess, INFINITE);
    DWORD exit_code = 0;
    GetExitCodeProcess(pi.hProcess, &exit_code);
    CloseHandle(pi.hProcess);
    if (hlog != INVALID_HANDLE_VALUE) CloseHandle(hlog);
    return (int)exit_code;
}
