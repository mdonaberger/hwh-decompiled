/* kernel16.c - Hollywood High's KERNEL ordinal shims that need real host
 * behavior, not default return-0 stubs.
 *
 * KERNEL.97 GETTEMPFILENAME (purge 12): BYTE drive, LPCSTR prefix, UINT
 * unique, LPSTR buf. Reached at startup in every boot as an unimplemented
 * return-0 stub, which writes nothing into the caller's buffer and returns
 * no unique number. Windows 3.1's GetTempFileName CREATES the empty file
 * and fills the buffer; a CD game that extracts media to a temp file
 * before opening it (the .wmo set may be installer-created - DeIsL1.isu at
 * the repo root is an InstallShield log proving a Windows install
 * existed) depends on this path. Faithful shape: generate a unique name
 * under the guest install dir, CREATE the empty file (as Win16 did), fill
 * the buffer, return the unique number.
 */
#include "cpu.h"
#include "runtime_api.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>

extern uint32_t recomp_tick_ms(void);          /* win16_impl.c: the one clock */

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void wr_str(CPU *cpu, uint16_t s, uint16_t o, const char *v) {
    for (; *v; v++, o++) mem_write8(cpu, s, o, (uint8_t)*v);
    mem_write8(cpu, s, o, 0);
}

/* RECOMP_SKIP_LOGO=1: serve a minimal valid Hob_Logo.wmo so the opening
 * activity can start. The file was installer-shipped content our CD
 * extract lacks; the Mac original opened straight to the editor without
 * it. Bytes come from the MOVIStart parser reconstruction (seg084.c) —
 * see MoviFormat task deliverable. Loud banner; unset the env to revert. */
extern int recomp_map_guest_path(const char *g, char *host, int hostsz); /* win16_impl.c */
static int skip_logo_served;

static void serve_skip_logo(void) {
    if (skip_logo_served) return;
    skip_logo_served = 1;
    if (!getenv("RECOMP_SKIP_LOGO")) return;
    /* [PENDING: byte layout from the MOVIStart parser reconstruction] */
    static const unsigned char minimal_movi[] = { 0 };
    unsigned n = sizeof minimal_movi;
    char host[320];
    if (!recomp_map_guest_path("C:\\HHW\\Hob_Logo.wmo", host, sizeof host)) return;
    FILE *f = fopen(host, "wb");
    if (!f) { fprintf(stderr, "[skip-logo] cannot write %s\n", host); return; }
    fwrite(minimal_movi, 1, n, f);
    fclose(f);
    fprintf(stderr, "[skip-logo] SERVED minimal Hob_Logo.wmo (%u bytes) at %s "
            "-- DEVIATION ACTIVE (unset RECOMP_SKIP_LOGO to revert)\n", n, host);
}

/* KERNEL.97 GetTempFileName(bDrive@10, lpPrefix@6, uUnique@4, lpBuf@0) */
void KERNEL_GETTEMPFILENAME(CPU *cpu) {
    serve_skip_logo();   /* the engine asks for the temp name right before the logo open */
    uint16_t buf_s = (uint16_t)(a32(cpu, 0) >> 16), buf_o = (uint16_t)a32(cpu, 0);
    uint16_t unique = a16(cpu, 4);
    char prefix[8] = "TMP";
    { uint32_t pp = a32(cpu, 6); uint16_t ps = (uint16_t)(pp >> 16), po = (uint16_t)pp;
      if (ps) { int k = 0;
        for (; k < 3; k++) { char c = (char)mem_read8(cpu, ps, (uint16_t)(po + k)); if (!c) break; prefix[k] = c; }
        prefix[k] = 0; } }
    /* Unique number: Windows derives it from the tick; use ours. */
    uint16_t n = unique ? unique : (uint16_t)(recomp_tick_ms() & 0x7FFF);
    /* The guest-relative name lives in the install dir (C:\HHW), where the
     * engine's later opens map through the host's data-dir tail match. */
    char name[64];
    snprintf(name, sizeof name, "%s%04X.TMP", prefix, n);
    char guest_path[80], host[320];
    snprintf(guest_path, sizeof guest_path, "C:\\HHW\\%s", name);
    extern int recomp_map_guest_path(const char *g, char *host, int hostsz); /* win16_impl.c */
    FILE *f = NULL;
    if (recomp_map_guest_path(guest_path, host, sizeof host)) {
        f = fopen(host, "wb");                      /* Win16 created it too */
    }
    if (buf_s) wr_str(cpu, buf_s, buf_o, name);
    fprintf(stderr, "[kernel16] GetTempFileName -> %s (created %s: %s)\n", name,
            f ? "empty file" : "name only", f ? host : "map failed");
    cpu->ax = n;
    ret(cpu, 12);
}

/* GDI.77 GetClipBox(hdc@4, lpRect@0) — purge 6. The generated stub
 * returned 0 = NULLREGION, which tells the engine's WM_PAINT handler
 * "nothing to draw" — the screen stayed black with a live window
 * (boot37 capture). Real GetClipBox on the mapped host DC returns the
 * actual update rect; without a DC answer the client rect as
 * SIMPLEREGION so the paint path proceeds. */
void GDI_GETCLIPBOX(CPU *cpu) {
    uint16_t gdc = a16(cpu, 4);
    uint32_t rp = a32(cpu, 0);
    uint16_t rs = (uint16_t)(rp >> 16), ro = (uint16_t)rp;
    int16_t L = 0, T = 0, R = 0, B = 0, type = 1 /* SIMPLEREGION */;
    extern HDC recomp_real_hdc(uint16_t guest_hdc);   /* win32_backend.c */
    HDC hdc = recomp_real_hdc(gdc);
    RECT r;
    if (hdc) {
        type = GetClipBox(hdc, &r);
        L = (int16_t)r.left; T = (int16_t)r.top;
        R = (int16_t)r.right; B = (int16_t)r.bottom;
    }
    if (type <= 0) {
        /* no real clip region (e.g. no DC): give the engine the screen
         * rect so its paint path proceeds — matches the win16 host's
         * one-window model (RECOMP_SCREEN_W/H). */
        L = 0; T = 0; R = 640; B = 480; type = 1;
    }
    if (rs) {
        mem_write16(cpu, rs, ro, (uint16_t)(uint16_t)L);
        mem_write16(cpu, rs, (uint16_t)(ro + 2), (uint16_t)(uint16_t)T);
        mem_write16(cpu, rs, (uint16_t)(ro + 4), (uint16_t)(uint16_t)R);
        mem_write16(cpu, rs, (uint16_t)(ro + 6), (uint16_t)(uint16_t)B);
    }
    fprintf(stderr, "[gdi16] GetClipBox(dc=%04X) -> %d [%d %d %d %d]\n",
            gdc, type, L, T, R, B);
    cpu->ax = (uint16_t)type;
    ret(cpu, 6);
}
