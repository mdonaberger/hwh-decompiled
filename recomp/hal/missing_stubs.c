/* missing_stubs.c — auto-generated stubs for imports without HAL implementations.
 * Each returns 0 (or 1 for BOOL-like functions) with the correct purge.
 * Auto-generated from runtime_api.h minus the HAL implementations. */

#include "cpu.h"
#include "runtime_api.h"
#include "input_mac.h"

#include <time.h>
#include <dirent.h>
#include <ctype.h>
#include <sys/stat.h>
#include <unistd.h>
#ifndef _WIN32
#include <dlfcn.h>
#endif

void read_asciiz(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max);
static uint8_t dirent_dos_attr(const char *base, const struct dirent *e) {
#ifdef _WIN32
    char full[768];
    struct stat st;
    snprintf(full, sizeof full, "%s%s", base, e->d_name);
    return (stat(full, &st) == 0 && S_ISDIR(st.st_mode)) ? 0x10 : 0x20;
#else
    (void)base;
    return (e->d_type == DT_DIR) ? 0x10 : 0x20;
#endif
}
int map_guest_path(const char *g, char *host, int hostsz);

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
/* Census: name every stub the engine reaches (its first two calls), so the
 * silent imports become a list to work from. The stubs are one-liners; this
 * file is compiled with sibling calls disabled (build_arm64_sp.sh), or each
 * stub would tail-jump here and lose its identity. */
static struct { uintptr_t ra; unsigned n; } g_stub_seen[512];
static int g_stub_nseen;
static const char *stub_name(uintptr_t ra) {
#ifdef _WIN32
    (void)ra;
    return "?";
#else
    Dl_info di;
    return (dladdr((void *)ra, &di) && di.dli_sname) ? di.dli_sname : "?";
#endif
}
static void stub_note(void *ra) {
    int i;
    for (i = 0; i < g_stub_nseen && g_stub_seen[i].ra != (uintptr_t)ra; i++) {}
    if (i == g_stub_nseen) {
        if (g_stub_nseen == 512) return;
        g_stub_seen[g_stub_nseen++].ra = (uintptr_t)ra;
    }
    if (++g_stub_seen[i].n <= 2) fprintf(stderr, "[stub] %s\n", stub_name((uintptr_t)ra));
}
/* at exit: how often the engine reached each stub, busiest first */
__attribute__((destructor)) static void stub_report(void) {
    fprintf(stderr, "[stub-summary] %d stubs reached\n", g_stub_nseen);
    for (;;) {
        unsigned best = 0;
        int bi = -1;
        for (int i = 0; i < g_stub_nseen; i++)
            if (g_stub_seen[i].n > best) { best = g_stub_seen[i].n; bi = i; }
        if (bi < 0) break;
        fprintf(stderr, "[stub-summary] %8u %s\n", best, stub_name(g_stub_seen[bi].ra));
        g_stub_seen[bi].n = 0;
    }
}
__attribute__((noinline)) static void ret_raw(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
__attribute__((noinline)) static void ret(CPU *cpu, int purge) {
    stub_note(__builtin_return_address(0));
    ret_raw(cpu, purge);
}
__attribute__((noinline)) static void ret16(CPU *cpu, uint16_t v, int purge) {
    stub_note(__builtin_return_address(0));
    cpu->ax = v;
    ret_raw(cpu, purge);
}

/* int 21h — bare INT-instruction call: the lifted site pushes no retaddr and
 * passes no stack args, so this must NOT touch cpu->sp (the stock host's
 * dos_int21 emulates in registers only). The +4-per-call here drained the
 * guest stack upward through UNMAIN16's C0 (two calls in its init chain)
 * and corrupted the discard-walk bounds. law: pcrecomp runtime/win16/host/
 * win16_impl.c:2370 (0x4C exit, 0x30 version, 0x2A/0x2C date-time). */
/* int 21h — bare INT-instruction call: must NOT touch cpu->sp.
 * Ported from the stock host (runtime/win16/host/win16_impl.c:2370+):
 * 4C terminate, 30 DOS 5.00, 2A/2C real date-time, 3D open, 3E close,
 * 3F read, 40 write, 42 lseek, 43 get-attributes (existence check via
 * the mapped path — WinMain's stream helper needs it to see the
 * alternate directory), 44 ioctl-device-info, 1A/2F DTA, 4E/4F FindFirst/
 * FindNext with the DTA the guest reads back. */
#define DOS_MAXFILES 20
static FILE *g_dos_files[DOS_MAXFILES];
static uint16_t g_dta_seg;
static uint16_t g_dta_off = 0x80;
static struct { int used; DIR *d; char base[192]; } g_dos_find[8];

static FILE *dos_file(uint16_t h) {
    return (h >= 1 && h <= DOS_MAXFILES) ? g_dos_files[h - 1] : NULL;
}

void dos_int21(CPU *cpu) {
    switch (cpu->ah) {
    case 0x4C: {                            /* terminate process */
        fprintf(stderr, "[INT21/4C] program exit, code=%u\n", cpu->al);
        dump_fn_ring(2793);                 /* what ran just before the exit */
        fflush(stderr);
        exit(cpu->al);
    }
    case 0x30:                              /* DOS version -> 5.00 */
        cpu->al = 5; cpu->ah = 0;
        cpu->flags &= ~FLAG_CF;
        break;
    case 0x2A: {                            /* get date — the real date (the
             engine dates the pet from it in the save file) */
        time_t t = time(NULL);
        struct tm *st = localtime(&t);
        cpu->cx = (uint16_t)(st->tm_year + 1900);
        cpu->dh = (uint8_t)(st->tm_mon + 1);
        cpu->dl = (uint8_t)st->tm_mday;
        cpu->al = (uint8_t)st->tm_wday;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x2C: {                            /* get time */
        time_t t = time(NULL);
        struct tm *st = localtime(&t);
        cpu->ch = (uint8_t)st->tm_hour;
        cpu->cl = (uint8_t)st->tm_min;
        cpu->dh = (uint8_t)st->tm_sec;
        cpu->dl = 0;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x3D: {                            /* open file: DS:DX name, AL mode */
        char g[256], host[512];
        read_asciiz(cpu, cpu->ds, cpu->dx, g, sizeof g);
        fprintf(stderr, "[int21] 3D open \"%s\" mode=%02X\n", g, cpu->al);
        const char *mode = (cpu->al & 0x02) ? "r+b" : "rb";
        if (!map_guest_path(g, host, sizeof host)) { cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        FILE *f = fopen(host, mode);
        if (!f) { cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        uint16_t h = 0;
        for (int i = 0; i < DOS_MAXFILES; i++)
            if (!g_dos_files[i]) { g_dos_files[i] = f; h = (uint16_t)(i + 1); break; }
        if (!h) { fclose(f); cpu->ax = 4; cpu->flags |= FLAG_CF; break; }
        cpu->ax = h; cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x3E: {                            /* close: bx=handle */
        FILE *f = dos_file(cpu->bx);
        if (f) { fclose(f); g_dos_files[cpu->bx - 1] = NULL; cpu->flags &= ~FLAG_CF; }
        else { cpu->ax = 6; cpu->flags |= FLAG_CF; }
        break;
    }
    case 0x3F: {                            /* read: bx=handle, cx=bytes, ds:dx buf */
        FILE *f = dos_file(cpu->bx);
        if (!f) { cpu->ax = 6; cpu->flags |= FLAG_CF; break; }
        static char buf[0x8000];
        uint16_t n = cpu->cx;
        if (n > sizeof buf) n = sizeof buf;
        size_t got = fread(buf, 1, n, f);
        for (size_t i = 0; i < got; i++)
            mem_write8(cpu, cpu->ds, (uint16_t)(cpu->dx + i), (uint8_t)buf[i]);
        cpu->ax = (uint16_t)got;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x40: {                            /* write: bx=handle, cx=bytes, ds:dx buf */
        FILE *f = dos_file(cpu->bx);
        if (!f) { cpu->ax = 6; cpu->flags |= FLAG_CF; break; }
        for (uint16_t i = 0; i < cpu->cx; i++)
            fputc(mem_read8(cpu, cpu->ds, (uint16_t)(cpu->dx + i)), f);
        cpu->ax = cpu->cx;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x42: {                            /* lseek: bx=handle, cx:dx offset, AL origin */
        FILE *f = dos_file(cpu->bx);
        if (!f) { cpu->ax = 6; cpu->flags |= FLAG_CF; break; }
        long off = (long)((uint32_t)cpu->cx << 16 | cpu->dx);
        int whence = (cpu->al == 0) ? SEEK_SET : (cpu->al == 1) ? SEEK_CUR : SEEK_END;
        if (fseek(f, off, whence)) { cpu->ax = 1; cpu->flags |= FLAG_CF; break; }
        long pos = ftell(f);
        cpu->ax = (uint16_t)pos; cpu->dx = (uint16_t)((uint32_t)pos >> 16);
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x43: {                            /* get attributes = existence check */
        char g[256], host[512];
        read_asciiz(cpu, cpu->ds, cpu->dx, g, sizeof g);
        if (map_guest_path(g, host, sizeof host)) {
            FILE *f = fopen(host, "rb");
            if (!f) f = fopen(host, "r");     /* a directory may open read-only */
            if (f) { fclose(f); cpu->cx = 0x10 /* _A_SUBDIR if it is one */; cpu->flags &= ~FLAG_CF; break; }
        }
        cpu->ax = 2; cpu->flags |= FLAG_CF;
        break;
    }
    case 0x44:                              /* ioctl get-device-info -> regular disk file */
        cpu->dx = 0; cpu->ax = 0; cpu->flags &= ~FLAG_CF;
        break;
    case 0x1A:                              /* set DTA = ds:dx */
        g_dta_seg = cpu->ds; g_dta_off = cpu->dx;
        break;
    case 0x2F:                              /* get DTA -> es:bx */
        cpu->es = g_dta_seg; cpu->bx = g_dta_off;
        break;
    case 0x4E: {                            /* FindFirst: ds:dx pattern, cx attributes */
        char pat[192];
        read_asciiz(cpu, cpu->ds, cpu->dx, pat, sizeof pat);
        char dirpart[192] = ".";
        const char *leaf = pat;
        for (const char *q = pat; *q; q++)
            if (*q == '\\' || *q == '/' || *q == ':') { leaf = q + 1; }
        if (leaf != pat) {
            size_t dl = (size_t)(leaf - pat - 1);
            if (dl >= sizeof dirpart) dl = sizeof dirpart - 1;
            memcpy(dirpart, pat, dl); dirpart[dl] = 0;
        }
        char host[512];
        if (!map_guest_path(dirpart, host, sizeof host)) { cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        DIR *d = opendir(host);
        if (!d) { cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        int slot = -1;
        for (int i = 0; i < 8; i++) if (!g_dos_find[i].used) { slot = i; break; }
        if (slot < 0) { closedir(d); cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        g_dos_find[slot].used = 1;
        g_dos_find[slot].d = d;
        snprintf(g_dos_find[slot].base, sizeof g_dos_find[slot].base, "%s/", host);
        /* find the first entry matching the leaf pattern */
        struct dirent *e;
        uint8_t attrs = 0; int found = 0; char found_name[64] = "";
        while ((e = readdir(d))) {
            if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, "..")) continue;
            int match = 1;
            const char *p = leaf, *q = e->d_name;
            while (*p && match) {                       /* crude *-aware glob */
                if (*p == '*') { while (*q && p[1] && *q != p[1]) q++; while (p[1] && *q && *q == p[1]) { p++; q++; } p++; }
                else if (*p == '?') { if (!*q) match = 0; else { p++; q++; } }
                else { if (toupper((unsigned char)*p) != toupper((unsigned char)*q)) match = 0; else { p++; q++; } }
            }
            if (match && (!*p || (p[0] == '*' && !p[1]))) {
                snprintf(found_name, sizeof found_name, "%s", e->d_name);
                attrs = dirent_dos_attr(g_dos_find[slot].base, e);
                found = 1;
                break;
            }
        }
        if (!found) {
            g_dos_find[slot].used = 0; closedir(d);
            cpu->ax = 2; cpu->flags |= FLAG_CF;
            break;
        }
        /* DTA layout: 0x15 attr, 0x16 time, 0x18 date, 0x1A size(dword), 0x1E name */
        uint16_t s = g_dta_seg, o = g_dta_off;
        mem_write8(cpu, s, (uint16_t)(o + 0x15), attrs);
        mem_write16(cpu, s, (uint16_t)(o + 0x16), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x18), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x1A), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x1C), 0);
        { int i = 0; for (; found_name[i] && i < 12; i++)
            mem_write8(cpu, s, (uint16_t)(o + 0x1E + i), (uint8_t)toupper((unsigned char)found_name[i]));
          mem_write8(cpu, s, (uint16_t)(o + 0x1E + i), 0); }
        cpu->ax = slot + 1;                    /* find-handle */
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x4F: {                            /* FindNext: DTA at g_dta */
        int fi = -1;
        for (int i = 0; i < 8; i++) if (g_dos_find[i].used) { fi = i; break; }
        if (fi < 0) { cpu->ax = 2; cpu->flags |= FLAG_CF; break; }
        DIR *d = g_dos_find[fi].d;
        struct dirent *e;
        int found = 0;
        while ((e = readdir(d))) {
            if (!strcmp(e->d_name, ".") || !strcmp(e->d_name, "..")) continue;
            found = 1;
            break;
        }
        if (!found) {
            g_dos_find[fi].used = 0; closedir(d);
            cpu->ax = 2; cpu->flags |= FLAG_CF;
            break;
        }
        uint16_t s = g_dta_seg, o = g_dta_off;
        mem_write8(cpu, s, (uint16_t)(o + 0x15), dirent_dos_attr(g_dos_find[fi].base, e));
        mem_write16(cpu, s, (uint16_t)(o + 0x16), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x18), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x1A), 0);
        mem_write16(cpu, s, (uint16_t)(o + 0x1C), 0);
        { int i = 0; for (; e->d_name[i] && i < 12; i++)
            mem_write8(cpu, s, (uint16_t)(o + 0x1E + i), (uint8_t)toupper((unsigned char)e->d_name[i]));
          mem_write8(cpu, s, (uint16_t)(o + 0x1E + i), 0); }
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x3B: {                            /* chdir: DS:DX path (the engine sets
             its install/CD directory before opening the containers) */
        char g[256];
        char host2[512] = ".";
        read_asciiz(cpu, cpu->ds, cpu->dx, g, sizeof g);
        if (map_guest_path(g, host2, sizeof host2)) {
            /* strip the leaf file if the tail matched one; chdir wants a dir */
            char *slash = strrchr(host2, '/');
            if (slash && slash != host2) {
                FILE *d = fopen(host2, "rb");
                if (d) fclose(d);
                else *slash = 0;
            }
        }
        /* record the guest CWD; do NOT move the host process CWD — relative
         * file probes must keep resolving from the launch root */
        {
            extern char hwh_guest_cwd[512];
            snprintf(hwh_guest_cwd, sizeof hwh_guest_cwd, "%s", host2);
        }
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x19:                              /* get current disk: AL = drive (0=A) */
        cpu->ah = 0; cpu->al = 2;           /* drive C */
        break;
    case 0x0E:                              /* select disk: AL = drive */
        cpu->ah = 0; cpu->al = 1;           /* the number of drives */
        break;
    default: {                              /* unhandled: registers untouched */
        static unsigned char told[256];
        if (!told[cpu->ah]) {
            told[cpu->ah] = 1;
            fprintf(stderr, "[int21] unhandled AH=%02X AX=%04X\n", cpu->ah, cpu->ax);
        }
        break;
    }
    }
}
void DDEML_DDECREATESTRINGHANDLE(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDECREATESTRINGHANDLE\n"); ret16(cpu, 0, 10); }
void DDEML_DDEFREESTRINGHANDLE(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDEFREESTRINGHANDLE\n"); ret16(cpu, 0, 8); }
void DDEML_DDEGETDATA(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDEGETDATA\n"); ret16(cpu, 0, 16); }
void DDEML_DDEINITIALIZE(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDEINITIALIZE\n"); ret16(cpu, 0, 16); }
void DDEML_DDENAMESERVICE(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDENAMESERVICE\n"); ret16(cpu, 0, 14); }
void DDEML_DDEUNINITIALIZE(CPU *cpu)
    { fprintf(stderr, "[shim] DDEML_DDEUNINITIALIZE\n"); ret16(cpu, 0, 4); }
void KERNEL_SETHANDLECOUNT(CPU *cpu)
    { fprintf(stderr, "[shim] KERNEL_SETHANDLECOUNT\n"); ret16(cpu, 0, 2); }
void KERNEL_THROW(CPU *cpu)
    { fprintf(stderr, "[shim] KERNEL_THROW\n"); ret16(cpu, 0, 6); }

void KERNEL___AHSHIFT(CPU *cpu)
    { fprintf(stderr, "[shim] KERNEL___AHSHIFT\n"); ret16(cpu, 0, 0); }
/* USER_DIALOGBOX / USER_ENDDIALOG live in dialog_mac.c now. */
void USER_GETMESSAGEPOS(CPU *cpu) {
    /* GetMessagePos: AX = pt.x, DX = pt.y of the last message dequeued
     * (msg_write_full's pt). Returning 0 told the press handler the
     * click came from (0,0) — a press rejection shape. */
    extern uint16_t hal_last_msg_pt_x(void), hal_last_msg_pt_y(void);
    cpu->ax = hal_last_msg_pt_x();
    cpu->dx = hal_last_msg_pt_y();
    ret(cpu, 0);
}
void USER_GETMESSAGETIME(CPU *cpu) {
    /* GetMessageTime: DX:AX = the last message's time (msg_write_full). */
    extern uint32_t hal_last_msg_time(void);
    uint32_t t = hal_last_msg_time();
    cpu->ax = (uint16_t)t;
    cpu->dx = (uint16_t)(t >> 16);
    ret(cpu, 0);
}
extern uint32_t hal_timegettime_ms(void);
extern void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam);
/* GetTickCount → a real monotonic ms clock as a 32-bit DX:AX — the engine
 * combines the words (shl eax,16; shrd eax,edx,16) into dword deadlines
 * (seg062_0AFD +0x2710, seg094_1DCF +0x6E); a stale DX corrupts every
 * wait. A 0-forever answer is the documented scheduler-spin failure
 * (wave16.c: "timeGetTime answered 0 forever — 1.07G calls/60 s"). */
void USER_GETTICKCOUNT(CPU *cpu) {
    uint32_t t = hal_timegettime_ms();
    cpu->ax = (uint16_t)t;
    cpu->dx = (uint16_t)(t >> 16);
    ret(cpu, 0);
}
/* GetWindow(hwnd@2, uCmd@0): the window's neighbour in the port's tree —
 * GW_HWNDFIRST 0, GW_HWNDLAST 1, GW_HWNDNEXT 2, GW_HWNDPREV 3 (siblings,
 * in the order they were made), GW_OWNER 4 (none here), GW_CHILD 5 (the
 * first child). OWL walks a frame's children with it (seg098_153D). */
uint16_t hal_win_parent(uint16_t hwnd);
int hal_win_count(void);
uint16_t hal_win_hwnd(int index);
void USER_GETWINDOW(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2);
    int cmd = (int16_t)a16(cpu, 0), n = hal_win_count(), r = 0;
    if (cmd == 5) {                                      /* GW_CHILD: the first window whose parent it is */
        for (int i = 0; i < n && !r; i++)
            if (hal_win_parent(hal_win_hwnd(i)) == hwnd) r = hal_win_hwnd(i);
    } else if (cmd >= 0 && cmd <= 3) {
        uint16_t parent = hal_win_parent(hwnd);
        int self = -1, first = -1, last = -1;
        for (int i = 0; i < n; i++) {
            uint16_t h = hal_win_hwnd(i);
            if (h == hwnd) self = i;
            if (hal_win_parent(h) == parent && h) { if (first < 0) first = i; last = i; }
        }
        int i;
        if (cmd == 0) r = first >= 0 ? hal_win_hwnd(first) : 0;
        else if (cmd == 1) r = last >= 0 ? hal_win_hwnd(last) : 0;
        else if (cmd == 2) for (i = self + 1; i < n; i++) if (hal_win_parent(hal_win_hwnd(i)) == parent) { r = hal_win_hwnd(i); break; }
        else for (i = self - 1; i >= 0; i--) if (hal_win_parent(hal_win_hwnd(i)) == parent) { r = hal_win_hwnd(i); break; }
    }
    ret16(cpu, (uint16_t)r, 4);
}
/* GetWindowText(hWnd@6, lpString@2/4, nMax@0): the window's text copied,
 * cut to nMax - 1 characters and terminated, and its length answered — 0
 * for a window there is not. (The push order: seg064_08AB pushes the
 * window, then the buffer, then 0x3C.) */
__attribute__((noinline)) static uint16_t window_text(CPU *cpu, uint16_t hwnd, uint16_t seg, uint16_t off, uint16_t nmax) {
    struct hal_win w;
    uint16_t n = 0;
    if (!seg || !nmax || !hal_win_get(hwnd, &w)) return 0;
    for (; n + 1 < nmax && w.title[n]; n++) mem_write8(cpu, seg, (uint16_t)(off + n), (uint8_t)w.title[n]);
    mem_write8(cpu, seg, (uint16_t)(off + n), 0);
    return n;
}
void USER_GETWINDOWTEXT(CPU *cpu)
    { ret16(cpu, window_text(cpu, a16(cpu, 6), a16(cpu, 4), a16(cpu, 2), a16(cpu, 0)), 8); }
void USER_GLOBALADDATOM(CPU *cpu)
    { fprintf(stderr, "[shim] USER_GLOBALADDATOM\n"); ret16(cpu, 0, 4); }
void USER_GLOBALDELETEATOM(CPU *cpu)
    { fprintf(stderr, "[shim] USER_GLOBALDELETEATOM\n"); ret16(cpu, 0, 2); }
void USER_GLOBALGETATOMNAME(CPU *cpu)
    { fprintf(stderr, "[shim] USER_GLOBALGETATOMNAME\n"); ret16(cpu, 0, 8); }
/* InitApp(hInstance): create the app message queue. Return nonzero on success.
 * Do NOT write ds:[0xB8]: HH16's C0 treats a nonzero instance-data word at
 * [0xB8] as an init failure (seg061_0027 shows the "Message" box and exits
 * 255); the je([0xB8]==0) branch is the success path into WinMain.
 * law: pcrecomp runtime/win16/host/win16_impl.c:1987. */
void USER_INITAPP(CPU *cpu) { cpu->ax = 1; ret(cpu, 2); }
/* USER_ISDIALOGMESSAGE lives in dialog_mac.c now. */
/* MessageBeep(uType@0): the system sound — the Mac's own beep. (OWL's
 * beep helper, seg097_1480.) */
void USER_MESSAGEBEEP(CPU *cpu)
    { extern void hwh_app_beep(void); hwh_app_beep(); ret16(cpu, 1, 2); }
/* PostAppMessage(htask@8, msg@6, wParam@4, lParam@0/2): a message to the
 * task itself — queued with no window, as the engine's pump reads a thread
 * message. */
void USER_POSTAPPMESSAGE(CPU *cpu) {
    uint32_t lparam = (uint32_t)a16(cpu, 0) | ((uint32_t)a16(cpu, 2) << 16);
    hal_msg_push(0, a16(cpu, 6), a16(cpu, 4), lparam);
    ret16(cpu, 1, 10);
}
void USER_POSTMESSAGE(CPU *cpu) {
    /* PostMessage(hwnd, msg, wParam, lParam) — Win16 __pascal pushes
     * left-to-right, so the LAST arg sits lowest: lp@0/2, wp@4, msg@6,
     * hwnd@8 (frame 10). The engine posts the qwave message id
     * (ds:[0x2016]) to itself and pumps it with an id-filtered
     * PeekMessage (seg089_2D77 / seg089_0AEC); reading hwnd=a16(0)
     * posted {msg=0}, the filter never matched, and the scheduler
     * starved. law: seg089_2D77 push order. */
    uint32_t lparam = (uint32_t)a16(cpu, 0) | ((uint32_t)a16(cpu, 2) << 16);
    uint16_t wparam = a16(cpu, 4);
    uint16_t msg = a16(cpu, 6);
    uint16_t hwnd = a16(cpu, 8);
    hal_msg_push(hwnd, msg, wparam, lparam);
    ret16(cpu, 1, 10);
}
void USER_REALIZEPALETTE(CPU *cpu) {
    /* RealizePalette(hDC@0): the entries of the palette selected into the DC
     * become the frame's (gdi16_mac.c, hwh_pal_realize; the law is written
     * there). The engine realizes an identity palette before every scene
     * blit; without this the frame shows its first palette. */
    extern int hwh_pal_realize(uint16_t hdc);
    ret16(cpu, (uint16_t)hwh_pal_realize(a16(cpu, 0)), 2);
}
/* RegisterWindowMessage's id law, shared with the speech surface: it posts
 * under the id HH16 registered for "SVSyncMessages" (svtts_mac.c), so the
 * id must come from here. A system id in 0xC000-0xFFFF, stable per string
 * for the session. */
uint16_t hal_register_window_message(const char *name) {
    uint32_t h = 0xC000u;
    for (int k = 0; name[k]; k++) h = h * 31u + (uint8_t)name[k];
    return (uint16_t)(0xC000u | (h & 0x3FFFu));
}
void USER_REGISTERWINDOWMESSAGE(CPU *cpu) {
    /* RegisterWindowMessage returns a system id in 0xC000-0xFFFF, stable
     * per string for the session. The engine (seg089_08B2) stores it at
     * ds:[0x2016] and seg089_0930 RETURNS it as the sound probe's result —
     * a 0 here reads as probe failure ("requires 16 bit sound"). Mint a
     * stable id from the string hash (law: win32_backend.c:3106 calls the
     * real RegisterWindowMessageA). */
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    char name[256];
    int i = 0;
    for (; i < 255; i++) {
        char c = (char)mem_read8(cpu, nseg, (uint16_t)(noff + i));
        if (!c) break;
        name[i] = c;
    }
    name[i] = 0;
    uint16_t id = hal_register_window_message(name);
    fprintf(stderr, "[shim] USER_REGISTERWINDOWMESSAGE(\"%s\") -> %04X\n", name, id);
    ret16(cpu, id, 4);
}
void USER_SELECTPALETTE(CPU *cpu)
{
    /* SelectPalette(hDC@4, hPal@2, fBackground@0): the engine pushes its
     * arguments left to right (the string before the window in
     * SetWindowText). The DC keeps the palette for RealizePalette. */
    extern int hwh_pal_select(uint16_t hdc, uint16_t hpal);
    { static int log = -1;                   /* RECOMP_LOG_MSG: each selection */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log) fprintf(stderr, "[pal] SelectPalette(hdc=%04X hpal=%04X fBackground=%u)\n",
                       a16(cpu, 4), a16(cpu, 2), a16(cpu, 0)); }
    hwh_pal_select(a16(cpu, 4), a16(cpu, 2));
    ret16(cpu, 0, 6);                        /* what was selected before: none of the engine's */
}
/* SetActiveWindow(hwnd@0): the window that was active. The port's one
 * top-level window is the frame's; the answer is what GetActiveWindow gives. */
void USER_SETACTIVEWINDOW(CPU *cpu)
    { extern uint16_t hal_main_hwnd(void); ret16(cpu, hal_main_hwnd(), 2); }
/* USER_SETDLGITEMTEXT lives in dialog_mac.c now. */
/* SetMessageQueue(cMsgQSize): create/resize the task message queue; returns
 * the queue handle. 0 = failure -> the engine exits "Unable to allocate
 * message queue!". law: pcrecomp runtime/win16/host/win16_impl.c:2032. */
void dump_walk_table(CPU *cpu);   /* cpu_platform.c: bring-up */
void USER_SETMESSAGEQUEUE(CPU *cpu) { dump_walk_table(cpu); ret16(cpu, 1, 2); }
/* SetWindowPlacement(hwnd@2, lpPos@0/2): a window's restore position; the
 * port's window is placed by the shell, and the call is answered TRUE. */
void USER_SETWINDOWPLACEMENT(CPU *cpu)
    { ret16(cpu, 1, 6); }
void USER_SWAPMOUSEBUTTON(CPU *cpu)
    { fprintf(stderr, "[shim] USER_SWAPMOUSEBUTTON\n"); ret16(cpu, 0, 2); }
/* UnregisterClass(cls@4/2, hInstance@0): TRUE; the classes go with the task. */
void USER_UNREGISTERCLASS(CPU *cpu)
    { ret16(cpu, 1, 6); }
/* WaitMessage: yields until a message comes. The host's pump runs the
 * engine's timers and the shell from inside it; the answer is 0 — a
 * WM_QUIT is not pending. */
void USER_WAITMESSAGE(CPU *cpu)
    { extern void hwh_host_frame_pump(void); hwh_host_frame_pump(); ret16(cpu, 0, 0); }
/* format16 — wsprintf's engine, ported from the stock (win16_impl.c:2710).
 * wsprintf builds EVERY engine path/key/message ("C:\HHW\%s.rf", the ini
 * keys); without it the buffers keep stale text (the engine's OpenFile was
 * literally opening "cannot be run with multiple processes" as a path). */
static uint16_t fmt16(CPU *cpu, uint16_t oseg, uint16_t ooff,
                      uint16_t fseg, uint16_t foff, uint16_t aseg, uint16_t aoff) {
#define FA16(i) mem_read16(cpu, aseg, (uint16_t)(aoff + (i)))
#define FA32(i) ((uint32_t)FA16(i) | (uint32_t)FA16((uint16_t)((i) + 2)) << 16)
    int argi = 0;
    char fmt[512]; read_asciiz(cpu, fseg, foff, fmt, sizeof fmt);
    char out[1024]; int n = 0;
    for (const char *p = fmt; *p && n < (int)sizeof out - 1; p++) {
        if (*p != '%') { out[n++] = *p; continue; }
        p++;
        if (*p == '%') { out[n++] = '%'; continue; }
        int left = 0, zero = 0, width = 0, lng = 0;
        for (; *p == '-' || *p == '0'; p++) { if (*p == '-') left = 1; else zero = 1; }
        for (; *p >= '0' && *p <= '9'; p++) width = width * 10 + (*p - '0');
        if (*p == '.') { p++; while (*p >= '0' && *p <= '9') p++; }
        if (*p == 'l' || *p == 'L') { lng = 1; p++; }
        char item[512]; item[0] = 0;
        switch (*p) {
        case 's': {
            uint16_t soff = FA16(argi), sseg = FA16((uint16_t)(argi + 2)); argi += 4;
            if (sseg) read_asciiz(cpu, sseg, soff, item, sizeof item);
            else { item[0] = '('; item[1] = 'n'; item[2] = 'u'; item[3] = 'l'; item[4] = ')'; item[5] = 0; }
            break;
        }
        case 'c': item[0] = (char)FA16(argi); item[1] = 0; argi += 2; break;
        case 'd': case 'i': {
            long v = lng ? (long)(int32_t)FA32(argi) : (long)(int16_t)FA16(argi);
            argi += lng ? 4 : 2;
            snprintf(item, sizeof item, "%ld", v);
            break;
        }
        case 'u': {
            unsigned long v = lng ? (unsigned long)FA32(argi) : (unsigned long)FA16(argi);
            argi += lng ? 4 : 2;
            snprintf(item, sizeof item, "%lu", v);
            break;
        }
        case 'x': case 'X': {
            unsigned long v = lng ? (unsigned long)FA32(argi) : (unsigned long)FA16(argi);
            argi += lng ? 4 : 2;
            snprintf(item, sizeof item, *p == 'x' ? "%lx" : "%lX", v);
            break;
        }
        default: item[0] = '%'; item[1] = *p; item[2] = 0; break;
        }
        int ilen = (int)strlen(item), pad = width > ilen ? width - ilen : 0;
        if (!left) for (int i = 0; i < pad && n < (int)sizeof out - 1; i++) out[n++] = zero ? '0' : ' ';
        for (int i = 0; i < ilen && n < (int)sizeof out - 1; i++) out[n++] = item[i];
        if (left)  for (int i = 0; i < pad && n < (int)sizeof out - 1; i++) out[n++] = ' ';
    }
    out[n] = 0;
    for (int i = 0; i <= n; i++) mem_write8(cpu, oseg, (uint16_t)(ooff + i), (uint8_t)out[i]);
#undef FA16
#undef FA32
    return (uint16_t)n;
}

/* wsprintf(lpOut, lpFmt, ...): cdecl — the caller cleans. */
void USER__WSPRINTF(CPU *cpu) {
    cpu->ax = fmt16(cpu, a16(cpu, 2), a16(cpu, 0), a16(cpu, 6), a16(cpu, 4),
                    cpu->ss, (uint16_t)(cpu->sp + 4 + 8));
    ret(cpu, 0);
}
/* wvsprintf(lpOut@8/10, lpFmt@4/6, lpArgs@0/2): pascal, args behind a far ptr. */
void USER_WVSPRINTF(CPU *cpu) {
    cpu->ax = fmt16(cpu, a16(cpu, 10), a16(cpu, 8), a16(cpu, 6), a16(cpu, 4),
                    a16(cpu, 2), a16(cpu, 0));
    ret(cpu, 12);
}
void WIN87EM___FPMATH(CPU *cpu)
    { fprintf(stderr, "[shim] WIN87EM___FPMATH\n"); ret16(cpu, 0, 0); }

/* ── The imports of svtran.dll, lifted beside the game (tools/svtran_lift.sh)
 * ── KERNEL.DOS3CALL is INT 21h on the guest's registers; the lifted site
 * pushes its own far return first. FATALEXIT ends the task. SVTTS.27 is
 * SVWARP, the query the translator makes for a non-zero voice handle before
 * it translates (svtran 1:1b50): HH16 passes handle 0, so play never
 * reaches it, and there is no decoded answer to give. */
void KERNEL_DOS3CALL(CPU *cpu) { ret_raw(cpu, 0); dos_int21(cpu); }
void KERNEL_FATALEXIT(CPU *cpu)
    { fprintf(stderr, "[stub] KERNEL.FATALEXIT: exit code %u\n", (unsigned)cpu->ax); exit(3); }
void SVTTS_Ord27(CPU *cpu)
    { fprintf(stderr, "[stub] SVTTS.SVWARP (ordinal 27): reached with a non-zero handle\n"); ret16(cpu, 0, 2); }
