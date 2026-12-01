/* filedlg_mac.c — macOS HAL: COMMDLG's Open and Save file dialogs.
 *
 * The engine asks with a Win16 OPENFILENAME and gets the chosen file in
 * lpstrFile, as under Windows: 1 when one was chosen, 0 when the box was
 * dismissed. The box is the system's own panel (app_shell), opened in the
 * engine's initial directory, offering what its filter names.
 *
 * RECOMP_OPEN_FILE=<path> (or RECOMP_PLAY) answers without showing a box —
 * the scripted drives' stand-in. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>

#include "cpu.h"
#include "runtime_api.h"
#include "../app/app_shell.h"

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }

extern int map_guest_path(const char *g, char *host, int hostsz);   /* kernel16_mac.c */

/* The engine's string at a far pointer, as the host's own path: a path it
 * can already open is taken as written, one of the guest's is mapped. */
static void host_string(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max) {
    char g[512];
    int k = 0;
    for (; seg && k < (int)sizeof g - 1; k++) {
        uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
        if (!c) break;
        g[k] = (char)c;
    }
    g[k] = 0;
    if (!k) { out[0] = 0; return; }
    if (g[0] == '/' || g[0] == '~')
        for (k = 0; g[k] && k < max - 1; k++) out[k] = g[k];
    else if (!map_guest_path(g, out, max))
        out[0] = 0;
    out[max - 1] = 0;
}

/* The Win16 OPENFILENAME: lStructSize@0, hwndOwner@4, hInstance@6,
 * lpstrFilter@8, lpstrCustomFilter@C, nMaxCustFilter@10, nFilterIndex@14,
 * lpstrFile@18, nMaxFile@1C, lpstrFileTitle@20, nMaxFileTitle@24,
 * lpstrInitialDir@28, lpstrTitle@2C, Flags@30, nFileOffset@34,
 * nFileExtension@36, lpstrDefExt@38, lCustData@3C. */
static int file_dialog(CPU *cpu, int save) {
    uint16_t ooff = a16(cpu, 0), oseg = a16(cpu, 2);
    if (!oseg) return 0;
    uint32_t size = mem_read32(cpu, oseg, ooff);
    uint16_t foff = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x18)), fseg = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x1A));
    uint32_t nmax = mem_read32(cpu, oseg, (uint16_t)(ooff + 0x1C));
    if (size < 0x3C || !fseg) return 0;
    if (nmax < 2 || nmax > 1024) nmax = 1024;

    char chosen[1024], current[1024], title[128], dir[512];
    host_string(cpu, fseg, foff, current, sizeof current);
    host_string(cpu, mem_read16(cpu, oseg, (uint16_t)(ooff + 0x2E)), mem_read16(cpu, oseg, (uint16_t)(ooff + 0x2C)), title, sizeof title);
    host_string(cpu, mem_read16(cpu, oseg, (uint16_t)(ooff + 0x2A)), mem_read16(cpu, oseg, (uint16_t)(ooff + 0x28)), dir, sizeof dir);

    /* the filter: "Plays (*.hhi)\0*.hhi\0...\0\0", read whole */
    char filter[512];
    { uint16_t seg = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x0A)), off = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x08));
      int k = 0, done = 0;
      for (; seg && k < (int)sizeof filter - 1 && k < 500 && !done; k++) {
          uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
          filter[k] = (char)c;
          if (!c && k && !filter[k - 1]) done = 1;
      }
      filter[k] = 0; }

    const char *scripted = getenv("RECOMP_OPEN_FILE");
    if (!scripted || !*scripted) scripted = getenv("RECOMP_PLAY");
    int ok;
    const char *how;
    if (scripted && *scripted) {
        snprintf(chosen, sizeof chosen, "%s", scripted);
        ok = 1;
        how = "scripted";
    } else {
        /* what the engine proposes: the file, else its title */
        char name[260] = "";
        if (current[0]) {
            const char *leaf = strrchr(current, '/');
            snprintf(name, sizeof name, "%s", leaf ? leaf + 1 : current);
        }
        if (!dir[0]) snprintf(dir, sizeof dir, "%s", "work/hostbuild/game");
        ok = hwh_app_file_dialog(save, title[0] ? title : NULL, name[0] ? name : NULL, dir, filter, chosen, sizeof chosen);
        how = "panel";
    }
    fprintf(stderr, "[commdlg] %s%s -> %s \"%s\"\n", save ? "GetSaveFileName" : "GetOpenFileName",
            how[0] == 's' ? " (scripted)" : "", ok ? "chosen" : "cancelled", ok ? chosen : "");
    if (!ok) return 0;

    /* Back under a name of the engine's own, as it writes paths: a file in
     * its folder is "C:\HHW\name" (the folder it opens everything from),
     * any other is "C:\HWH\" and the host path — which the file mapper
     * reads back. A host path whole would overrun the engine's title. */
    char guest[1024], cwd[768];
    if (!getcwd(cwd, sizeof cwd)) cwd[0] = 0;
    const char *game = "/work/hostbuild/game";
    size_t cl = strlen(cwd) + strlen(game);
    char folder[800];
    snprintf(folder, sizeof folder, "%s%s", cwd, game);
    /* A bare name (the scripted drive's "JJFOOD.HHI") is a file of the
     * engine's folder, as the panel's own pick would be. */
    char full[1024];
    if (chosen[0] && !strchr(chosen, '/')) snprintf(full, sizeof full, "%s/%s", folder, chosen);
    else snprintf(full, sizeof full, "%s", chosen);
    const char *rest = !strncmp(full, folder, cl) ? full + cl : NULL;
    if (rest && *rest == '/') snprintf(guest, sizeof guest, "C:\\HHW%s", rest);
    else snprintf(guest, sizeof guest, "C:\\HWH\\%s", full);
    for (char *q = guest; *q; q++) if (*q == '/') *q = '\\';
    uint32_t n = (uint32_t)strlen(guest);
    if (n + 1 > nmax) return 0;
    for (uint32_t k = 0; k <= n; k++)
        mem_write8(cpu, fseg, (uint16_t)(foff + k), (uint8_t)guest[k]);
    const char *leaf = strrchr(guest, '\\'), *ext = leaf ? strrchr(leaf, '.') : NULL;
    mem_write16(cpu, oseg, (uint16_t)(ooff + 0x34), (uint16_t)(leaf ? (leaf - guest + 1) : 0));   /* nFileOffset */
    mem_write16(cpu, oseg, (uint16_t)(ooff + 0x36), (uint16_t)(ext ? (ext - guest + 1) : 0));     /* nFileExtension */
    uint16_t toff = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x20)), tseg = mem_read16(cpu, oseg, (uint16_t)(ooff + 0x22));
    uint32_t tmax = mem_read32(cpu, oseg, (uint16_t)(ooff + 0x24));
    if (tseg && toff && tmax >= 2 && leaf) {
        uint32_t k = 0;
        for (; leaf[k] && k < tmax - 1; k++) mem_write8(cpu, tseg, (uint16_t)(toff + k), (uint8_t)leaf[k]);
        mem_write8(cpu, tseg, (uint16_t)(toff + k), 0);
    }
    return 1;
}

void COMMDLG_GETOPENFILENAME(CPU *cpu) { ret16(cpu, file_dialog(cpu, 0), 4); }
void COMMDLG_GETSAVEFILENAME(CPU *cpu) { ret16(cpu, file_dialog(cpu, 1), 4); }
void COMMDLG_COMMDLGEXTENDEDERROR(CPU *cpu) { ret16(cpu, 0, 0); }
