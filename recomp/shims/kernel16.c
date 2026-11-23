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

/* KERNEL.97 GetTempFileName(bDrive@10, lpPrefix@6, uUnique@4, lpBuf@0) */
void KERNEL_GETTEMPFILENAME(CPU *cpu) {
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
