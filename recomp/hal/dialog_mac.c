/* dialog_mac.c — macOS HAL: Win16 modal dialogs (DialogBox/EndDialog and
 * their Get/SetDlgItemText, GetDlgItem, IsDialogMessage helpers).
 *
 * The engine's one DialogBox opens "Theatrix On-Line Setup" (resource
 * TOLSETUP, RT_DIALOG ordinal 3); CreateDialog opens two print-progress
 * boxes. Windows builds these from a DLGTEMPLATE at runtime; the stock
 * backend does the same. Here the template is parsed from HH16's NE
 * resource table, its controls are laid into a native macOS panel
 * (app_shell.mm), and the engine's own DLGPROC is driven by real
 * WM_INITDIALOG / WM_COMMAND messages so its setup, validation and INI
 * writes still run — the dialog is not a lookalike but the engine's own.
 *
 * Frames (Borland far-pascal; the FIRST argument is pushed LAST, so it
 * sits at the lowest a16 offset):
 *   DialogBox(hInst, lpTemplate, hWndParent, lpDialogFunc)   purge 12
 *     a16(0..2) = dlgproc far, a16(4) = hwndParent,
 *     a16(6..8) = lpTemplate far (a NAME string, e.g. "TOLSETUP"),
 *     a16(10)   = hInstance.
 *   EndDialog(hDlg@2, nResult@0)                            purge 4
 *   SetDlgItemText(hDlg@6, nIDDlgItem@4, lpString@0/2)       purge 8
 *   GetDlgItemText(hDlg@8, nIDDlgItem@6, lpString@2/4, nMax@0) purge 10
 *   GetDlgItem(hDlg@2, nIDDlgItem@0)                         purge 4
 *   IsDialogMessage(hDlg@4, lpMsg@0/2)                       purge 6
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"
#include "input_mac.h"
#include "../app/app_shell.h"

extern CPU *g_cpup;             /* the live CPU (cpu_platform.c) */
/* Guest memory / stack helpers (cpu.h / lifted runtime). */
extern void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
extern void read_asciiz(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max);
extern int  hwh_ne_resource(const char *file, int type, const char *name,
                            int ordinal, uint8_t **out, uint32_t *len);

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }

/* ── Dialog state ── */
#define MAXITEMS 32
struct item {
    uint16_t id;
    char cls[16];
    char text[128];
    int x, y, w, h;
};
static struct {
    int active;
    uint16_t hwnd;              /* the guest dialog handle we hand back */
    uint16_t proc_seg, proc_off; /* the guest DLGPROC (MakeProcInstance) */
    int ended;                  /* EndDialog was called */
    uint16_t result;
    struct item items[MAXITEMS];
    int nitems;
    char title[128];
} g_dlg;

/* DLGTEMPLATE strings are NUL-terminated; control classes may be encoded
 * as one ordinal byte 0x80..0x85 (Button, Edit, Static, ListBox,
 * ScrollBar, ComboBox) or as a NUL-terminated class name. */
static const char *ctl_class(uint8_t b) {
    switch (b) {
        case 0x80: return "Button";
        case 0x81: return "Edit";
        case 0x82: return "Static";
        case 0x83: return "ListBox";
        case 0x84: return "ScrollBar";
        case 0x85: return "ComboBox";
        default:   return NULL;
    }
}
/* Dialog units -> pixels. Win16 MS Sans Serif 8pt: 8 wide, 16 high base
 * units; the template was authored against GetDialogBaseUnits() = 8x16.
 * Integer math only (no floats in the render path). */
#define DUB_X 8
#define DUB_Y 16
static int du_x(int u) { return u * DUB_X / 4; }
static int du_y(int u) { return u * DUB_Y / 8; }

static const uint8_t *dlg_string(const uint8_t *p, const uint8_t *end,
                                 char *out, int max) {
    int i = 0;
    while (p < end && *p) { if (i < max - 1) out[i++] = (char)*p; p++; }
    out[i] = 0;
    return (p < end) ? p + 1 : end;
}

/* Parse an RT_DIALOG template into g_dlg.items + title. Returns item count. */
static int parse_template(const uint8_t *d, uint32_t len) {
    if (!d || len < 13) return 0;
    const uint8_t *end = d + len, *p = d;
    uint32_t style = (uint32_t)p[0] | ((uint32_t)p[1] << 8)
                   | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
    int n = p[4];
    (void)style;                 /* DS_SETFONT handled below for layout only */
    p += 13;
    char menu[64] = "", cls[64] = "";
    p = dlg_string(p, end, menu, sizeof menu);
    p = dlg_string(p, end, cls, sizeof cls);
    p = dlg_string(p, end, g_dlg.title, sizeof g_dlg.title);
    if (style & 0x40) {          /* DS_SETFONT: WORD point size + typeface */
        if (p + 2 <= end) p += 2;
        char face[64]; p = dlg_string(p, end, face, sizeof face);
    }
    g_dlg.nitems = 0;
    for (int i = 0; i < n && p + 14 <= end && g_dlg.nitems < MAXITEMS; i++) {
        int ix = p[0] | (p[1] << 8), iy = p[2] | (p[3] << 8);
        int iw = p[4] | (p[5] << 8), ih = p[6] | (p[7] << 8);
        uint16_t id = (uint16_t)(p[8] | (p[9] << 8));
        p += 14;                 /* +4 bytes of item style we do not need */
        struct item *it = &g_dlg.items[g_dlg.nitems];
        memset(it, 0, sizeof *it);
        it->id = id;
        it->x = du_x(ix); it->y = du_y(iy);
        it->w = du_x(iw); it->h = du_y(ih);
        if (p < end && *p >= 0x80 && *p <= 0x85) {
            const char *k = ctl_class(*p);
            snprintf(it->cls, sizeof it->cls, "%s", k ? k : "Static");
            p++;
        } else {
            p = dlg_string(p, end, it->cls, sizeof it->cls);
        }
        p = dlg_string(p, end, it->text, sizeof it->text);
        if (p < end) {
            int extra = *p;
            p += 1 + extra;       /* cbExtra + creation data */
        }
        g_dlg.nitems++;
    }
    return g_dlg.nitems;
}

/* Push a Win16 wndproc frame and call the guest DLGPROC. The proc's
 * epilogue is `sp += 0xE; retf` (it cleans 10 arg bytes + our fake far
 * ret), so sp is saved and restored around the call for safety.
 * lParam is a far pointer here only for WM_INITDIALOG's 0 value. */
static uint16_t call_dlgproc(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp) {
    CPU *cpu = g_cpup;
    if (!cpu || !g_dlg.proc_seg) return 0;
    uint16_t lp_lo = (uint16_t)lp, lp_hi = (uint16_t)(lp >> 16);
    /* Borland far-pascal frame: push args (hwnd,msg,wp,lp) then a fake
     * far-ret pair. The dlgproc's epilogue `sp += 0xE; retf` cleans the
     * 10 arg bytes + the fake ret, leaving sp exactly where we started —
     * exactly like send_now() in user16_mac.c. Do NOT touch sp here. */
    push16(cpu, hwnd);
    push16(cpu, msg);
    push16(cpu, wp);
    push16(cpu, lp_hi);
    push16(cpu, lp_lo);
    push16(cpu, cpu->cs);
    push16(cpu, 0x0000);         /* fake far return */
    dispatch_far(cpu, g_dlg.proc_seg, g_dlg.proc_off);
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] dlgproc(%04X) -> ax=%04X sp=%04X\n", msg, cpu->ax, cpu->sp);
    return cpu->ax;
}

/* The native panel asks, on each button press: dispatch WM_COMMAND to the
 * guest DLGPROC. Return EndDialog's result if the proc ended the dialog
 * (USER_ENDDIALOG was reached), else -1 to keep the panel up. */
static int on_button(int id) {
    if (!g_dlg.active) return id;
    g_dlg.ended = 0;
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] WM_COMMAND id=%04X -> dlgproc %04X:%04X\n",
                id, g_dlg.proc_seg, g_dlg.proc_off);
    /* WM_COMMAND = 0x0111; wParam = the button's control id. */
    call_dlgproc(g_dlg.hwnd, 0x0111, (uint16_t)id, 0);
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] WM_COMMAND -> ended=%d result=%04X\n",
                g_dlg.ended, g_dlg.result);
    return g_dlg.ended ? (int)g_dlg.result : -1;
}

/* ── The shims ── */
void USER_DIALOGBOX(CPU *cpu) {
    uint16_t poff = a16(cpu, 0), pseg = a16(cpu, 2);
    uint16_t parent = a16(cpu, 4);
    uint16_t toff = a16(cpu, 6), tseg = a16(cpu, 8);
    (void)a16(cpu, 10);         /* hInstance */
    if (g_dlg.active) { ret16(cpu, 0, 12); return; }   /* no nested dialogs */

    char name[64] = "";
    if (tseg) read_asciiz(cpu, tseg, toff, name, sizeof name);
    uint8_t *d = NULL; uint32_t len = 0;
    int ord = tseg ? 0 : (int)toff;
    /* The three RT_DIALOGs live in HH16.EXE. A named template is resolved
     * through the module's name table (TOLSETUP -> ordinal 3). */
    if (!hwh_ne_resource("HH16.EXE", 5, tseg ? name : NULL, ord, &d, &len)) {
        fprintf(stderr, "[dialog] template \"%s\" not found\n", tseg ? name : "(by id)");
        ret16(cpu, 0, 12); return;
    }
    memset(&g_dlg, 0, sizeof g_dlg);
    if (parse_template(d, len) <= 0) { ret16(cpu, 0, 12); return; }
    g_dlg.active = 1;
    g_dlg.proc_seg = pseg; g_dlg.proc_off = poff;
    g_dlg.hwnd = 0x0F00;        /* a guest dialog handle, outside the window table */
    g_dlg.result = 0; g_dlg.ended = 0;
    (void)parent;

    /* Build the panel, then let the guest populate it. */
    struct hwh_dlg_item ui[MAXITEMS];
    for (int i = 0; i < g_dlg.nitems; i++) {
        const struct item *s = &g_dlg.items[i];
        ui[i].id = s->id; ui[i].cls = s->cls; ui[i].text = s->text;
        ui[i].x = s->x; ui[i].y = s->y; ui[i].w = s->w; ui[i].h = s->h;
    }
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] \"%s\" %d items, dlgproc %04X:%04X hwnd %04X\n",
                g_dlg.title, g_dlg.nitems, g_dlg.proc_seg, g_dlg.proc_off, g_dlg.hwnd);
    hwh_app_dialog_begin(g_dlg.title, ui, g_dlg.nitems);
    /* WM_INITDIALOG = 0x0110; wParam = the first control's handle (0 for
     * our purposes), lParam = the DialogBoxParam dwInitParam (0 here). */
    uint16_t init_r = call_dlgproc(g_dlg.hwnd, 0x0110, 0, 0);
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] WM_INITDIALOG -> ax=%04X ended=%d\n", init_r, g_dlg.ended);
    uint16_t result = (uint16_t)hwh_app_dialog_run(on_button);
    hwh_app_dialog_end();
    g_dlg.active = 0;
    ret16(cpu, result, 12);
}

void USER_ENDDIALOG(CPU *cpu) {
    /* EndDialog(hDlg@2, nResult@0) */
    (void)a16(cpu, 2);
    g_dlg.result = a16(cpu, 0);
    g_dlg.ended = 1;
    ret16(cpu, 1, 4);
}
/* The auto-generated stub set also named the entry USER_ENDIALOG (typo in
 * an earlier lift); keep it as the same behaviour so either binding works. */
void USER_ENDIALOG(CPU *cpu) { USER_ENDDIALOG(cpu); }

void USER_SETDLGITEMTEXT(CPU *cpu) {
    /* SetDlgItemText(hDlg@6, nIDDlgItem@4, lpString@0/2) */
    uint16_t toff = a16(cpu, 0), tseg = a16(cpu, 2);
    int id = a16(cpu, 4);
    char s[256] = "";
    if (tseg) read_asciiz(cpu, tseg, toff, s, sizeof s);
    if (getenv("RECOMP_DLG_TRACE"))
        fprintf(stderr, "[dialog] SetDlgItemText id=%04X = \"%s\"\n", id, s);
    hwh_app_dialog_set_text(id, s);
    ret16(cpu, 1, 8);
}

void USER_GETDLGITEMTEXT(CPU *cpu) {
    /* GetDlgItemText(hDlg@8, nIDDlgItem@6, lpString@2/4, nMax@0) */
    int max = a16(cpu, 0);
    uint16_t boff = a16(cpu, 2), bseg = a16(cpu, 4);
    int id = a16(cpu, 6);
    char s[256] = "";
    int n = hwh_app_dialog_edit(id, s, max > 0 && max < (int)sizeof s ? max : (int)sizeof s);
    if (bseg && max > 0)
        for (int k = 0; k <= n; k++)
            mem_write8(cpu, bseg, (uint16_t)(boff + k), (uint8_t)(k <= n ? s[k] : 0));
    ret16(cpu, (uint16_t)n, 10);
}

void USER_GETDLGITEM(CPU *cpu) {
    /* GetDlgItem(hDlg@2, nIDDlgItem@0): answer a pseudo handle for the item.
     * The engine uses it only with Enable/SetFocus style calls on the Voice
     * combo; a stable id-derived handle is enough for those. */
    (void)a16(cpu, 2);
    ret16(cpu, (uint16_t)(0x1000 + a16(cpu, 0)), 4);
}

void USER_ISDIALOGMESSAGE(CPU *cpu) {
    /* IsDialogMessage(hDlg@4, lpMsg@0/2): purge 6. A native panel owns its
     * own event loop, so keyboard/mouse messages were already consumed by
     * AppKit: it answers "not handled". A dialog the engine runs itself
     * takes the dialog manager's keys here (controls_mac.c). */
    uint16_t moff = a16(cpu, 0), mseg = a16(cpu, 2), hdlg = a16(cpu, 4);
    int handled = g_dlg.active ? 0 : hwh_dialog_key(hdlg, mseg, moff);
    { static int log = -1;                   /* RECOMP_LOG_MSG: every message the loops offer */
      if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
      if (log && mseg && mem_read16(cpu, mseg, (uint16_t)(moff + 2)) >= 0x0100 && mem_read16(cpu, mseg, (uint16_t)(moff + 2)) <= 0x0108)
          fprintf(stderr, "[isdlg] hdlg=%u msg=%04X wp=%04X -> %d\n", hdlg,
                  mem_read16(cpu, mseg, (uint16_t)(moff + 2)), mem_read16(cpu, mseg, (uint16_t)(moff + 4)), handled); }
    ret16(cpu, (uint16_t)handled, 6);
}

void USER_CREATEDIALOG(CPU *cpu) {
    /* CreateDialog(hInst, lpTemplate, hWndParent, lpDialogFunc) purge 12 —
     * the two print-progress modeless boxes. Shown transiently during
     * printing; answer a nonzero pseudo handle so the caller's IsDialogMessage
     * loop stays well-formed, without a second modal panel. */
    ret16(cpu, g_dlg.active ? g_dlg.hwnd : 0x0F01, 12);
}
