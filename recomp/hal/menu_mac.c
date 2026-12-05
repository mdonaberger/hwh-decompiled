/* menu_mac.c — macOS HAL: USER's menus.
 *
 * A menu is a tree in this file's own memory: made whole by LoadMenu from
 * the Win16 menu template the engine keeps in its data, or piece by piece
 * with CreateMenu and AppendMenu; changed by CheckMenuItem and
 * EnableMenuItem; given to a window by SetMenu. SetMenu and every later
 * change put the tree on the window's native menu bar (app_shell). A pick
 * posts WM_COMMAND with the item's id — the message the engine's own
 * command handlers take, as a Windows menu does.
 *
 * The look is the Mac's, the golden masters' platform: the system menu
 * bar, the items in the engine's own words and order. A shortcut the
 * engine spells after a tab ("Ctrl+O") is the item's key equivalent, with
 * Ctrl read as Command. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"
#include "input_mac.h"
#include "../app/app_shell.h"
extern void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam);   /* user16_mac.c */
extern uint16_t hal_main_hwnd(void);

extern void hal_send_now(uint16_t hwnd, uint16_t msg, uint16_t wp, uint32_t lp);   /* user16_mac.c */
/* ── Guest argument access ── */
static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }

/* ── The Win16 menu flags ── */
enum {
    MF_GRAYED = 0x01, MF_DISABLED = 0x02, MF_BITMAP = 0x04, MF_CHECKED = 0x08,
    MF_POPUP = 0x10, MF_END = 0x80, MF_BYPOSITION = 0x400, MF_SEPARATOR = 0x800
};

/* ── The tree ──
 * A node is a line of a menu: its text, its command id and its state. A
 * popup line also holds the lines that drop down from it, and so does a
 * menu's own node, which a menu handle names. */
#define MAXNODE 512
#define MAXMENU 32
#define MAXLINE 64
#define MAXWIN 32
struct mnode {
    char text[80];                /* as the engine wrote it: '&' marks the mnemonic, '\t' the shortcut */
    uint16_t id;
    unsigned flags;               /* the MF_* state: GRAYED, DISABLED, CHECKED, SEPARATOR, POPUP */
    int kids[MAXLINE], nkids;
};
static struct mnode g_nd[MAXNODE];
static int g_nnd;
static struct { int used, root; } g_menu[MAXMENU];
static struct { uint16_t hwnd; uint16_t hmenu; } g_winmenu[MAXWIN];

/* The frame's menu bar handle, or 0 — for callers outside this file that
 * must address WM_INITMENU at it (the queued enabler pass: posted, the
 * engine runs it in its own loop context; a synchronous send from the pump
 * shim re-enters the guest mid-loop and the dispatch dies there). */
uint16_t hwh_menu_bar_of(uint16_t hwnd) {
    for (int w = 0; w < MAXWIN; w++)
        if (g_winmenu[w].hwnd == hwnd && g_winmenu[w].hmenu) return g_winmenu[w].hmenu;
    return 0;
}

/* Menu handles live in the 0x0500 range: below the first bitmap handle,
 * apart from every other typed kind. */
#define HMENU_H(i) ((uint16_t)(0x0500u + (uint16_t)(i)))
static int menu_index(uint16_t h) {
    int i = (int)h - 0x0500;
    return (i >= 0 && i < MAXMENU && g_menu[i].used) ? i : -1;
}
static struct mnode *menu_box(uint16_t hmenu) {
    int m = menu_index(hmenu);
    return (m < 0 || g_menu[m].root < 0) ? NULL : &g_nd[g_menu[m].root];
}
static int new_node(void) {
    if (g_nnd >= MAXNODE) return -1;
    memset(&g_nd[g_nnd], 0, sizeof g_nd[0]);
    return g_nnd++;
}
static int new_menu(int root) {
    for (int i = 0; i < MAXMENU; i++)
        if (!g_menu[i].used) {
            g_menu[i].used = 1;
            g_menu[i].root = root;
            return i;
        }
    return -1;
}

/* ── Reading the engine's strings ── */
static void read_text(CPU *cpu, uint16_t seg, uint16_t off, char *out, int max) {
    int k = 0;
    if (seg)
        for (; k < max - 1; k++) {
            uint8_t c = mem_read8(cpu, seg, (uint16_t)(off + k));
            if (!c) break;
            out[k] = (char)c;
        }
    out[k] = 0;
}

/* ── Presenting the tree on the menu bar ── */
static struct hwh_menu_item *g_flat;
static int g_flat_n, g_flat_cap;

/* The text without its '&' markers. */
static void plain_title(const struct mnode *n, char *title) {
    int w = 0;
    for (const char *s = n->text; *s && *s != '\t' && w < 78; s++) {
        if (*s == '&') {
            if (s[1] == '&') s++;
            else continue;
        }
        title[w++] = *s;
    }
    title[w] = 0;
}
static const char *shortcut(const struct mnode *n) {
    const char *tab = strchr(n->text, '\t');
    return tab && tab[1] ? tab + 1 : NULL;
}
/* One node, then (for a popup) its children: depth first, one run. */
static int flatten(int ni) {
    const struct mnode *n = &g_nd[ni];
    if (g_flat_n >= g_flat_cap) return -1;
    int here = g_flat_n++;
    struct hwh_menu_item *o = &g_flat[here];
    memset(o, 0, sizeof *o);
    o->id = n->id;
    if (n->flags & MF_SEPARATOR) {
        o->title = NULL;
        o->flags |= HWH_MENU_SEP;
        return here;
    }
    plain_title(n, o->title_buf);
    o->title = o->title_buf;
    o->accel = shortcut(n);
    if (n->flags & (MF_GRAYED | MF_DISABLED)) o->flags |= HWH_MENU_DISABLED;
    if (n->flags & MF_CHECKED) o->flags |= HWH_MENU_CHECKED;
    if (n->flags & MF_POPUP) {
        o->children = &g_flat[g_flat_n];
        o->nchildren = n->nkids;
        for (int k = 0; k < n->nkids; k++)
            if (flatten(n->kids[k]) < 0) return -1;
    }
    return here;
}
static int g_menu_open;   /* a native menu is showing: do not replace the bar */
/* Build the depth-first flat run for a menu (caller frees g_flat). */
static struct hwh_menu_item *build_flat(uint16_t hmenu) {
    struct mnode *box = menu_box(hmenu);
    if (!box) return NULL;
    g_flat_cap = 2 * g_nnd + 8;
    g_flat = calloc((size_t)g_flat_cap, sizeof *g_flat);
    if (!g_flat) return NULL;
    g_flat_n = 0;
    for (int k = 0; k < box->nkids; k++)
        if (flatten(box->kids[k]) < 0) break;
    return g_flat;
}
static void present(uint16_t hwnd, uint16_t hmenu) {
    (void)hwnd;
    if (g_menu_open) return;   /* applying state instead, while open */
    struct hwh_menu_item *flat = build_flat(hmenu);
    if (!flat) return;
    hwh_app_set_menu(flat, g_flat_n);
    free(g_flat);
    g_flat = NULL;
}
static void refresh_all(void) {
    if (g_menu_open) return;  /* hwh_menu_will_open applies the flags in place */
    for (int w = 0; w < MAXWIN; w++)
        if (g_winmenu[w].hwnd) present(g_winmenu[w].hwnd, g_winmenu[w].hmenu);
}

/* A pick: the command the engine's own handlers take. One is the Mac's:
 * "Theatrix on the WWW" (0x4E21) looks for the Netscape that theatnet.ini
 * names, probes for it on disk and drives it over DDE — and with none in
 * place answers "Web Browser specified does not exist." The page opens in
 * the default browser instead, at the engine's own address (MAIN.RF). */
void hwh_menu_pick(int id) {
    if (id == 0x4E21) {
        extern int hwh_app_open_url(const char *url);
        hwh_app_open_url("http://www.theatrix.com/hhigh.html");
        return;
    }
    if (id == 0x3201) {
        hwh_app_show_about();
        return;
    }
    hal_msg_push(hal_main_hwnd(), 0x0111 /* WM_COMMAND */, (uint16_t)id, 0);
}
static uint16_t submenu_at(uint16_t hmenu, int pos);

/* The native bar is about to open; `popup` is the place on it of the
 * drop-down about to show, -1 when that is not known.
 *
 * Windows sends WM_INITMENU (0x0116) with the bar's HMENU through
 * SendMessage before the bar appears: the engine's OWL enablers
 * (seg095_0D39 -> seg082_0859) then grey what the current state cannot
 * do. And WM_INITMENUPOPUP (0x0117) with a drop-down's own HMENU and its
 * place before that one shows: OWL's dispatch for it changes no item in
 * this program (measured), but Windows sends it, so the port does too.
 *
 * Both are delivered synchronously, as USER does, then the new flags go
 * to the already-built bar in place — replacing the whole bar while a
 * menu is open destroys its display. */
void hwh_menu_will_open(int popup) {
    for (int w = 0; w < MAXWIN; w++)
        if (g_winmenu[w].hwnd && g_winmenu[w].hmenu) {
            uint16_t hwnd = g_winmenu[w].hwnd, hmenu = g_winmenu[w].hmenu;
            g_menu_open = 1;
            hal_send_now(hwnd, 0x0116, hmenu, 0);
            uint16_t sub = popup >= 0 ? submenu_at(hmenu, popup) : 0;
            if (sub)                                   /* lParam: its place on the bar; not the system menu */
                hal_send_now(hwnd, 0x0117, sub, (uint32_t)(unsigned)popup);
            g_menu_open = 0;
            struct hwh_menu_item *flat = build_flat(hmenu);
            if (flat) { hwh_menu_apply_state(flat, g_flat_n); free(g_flat); g_flat = NULL; }
            return;
        }
}

/* ── Making and changing menus ── */
static uint16_t create_menu(void) {
    int root = new_node(), m = root < 0 ? -1 : new_menu(root);
    return m < 0 ? 0 : HMENU_H(m);
}
void USER_CREATEMENU(CPU *cpu) { ret16(cpu, create_menu(), 0); }
void USER_CREATEPOPUPMENU(CPU *cpu) { ret16(cpu, create_menu(), 0); }

void USER_DESTROYMENU(CPU *cpu) {
    int m = menu_index(a16(cpu, 0));
    if (m >= 0) g_menu[m].used = 0;
    ret16(cpu, 1, 2);
}

/* AppendMenu(hMenu@6, wFlags@4, wIDNewItem@2, lpNewItem@0/2) */
static int add_line(CPU *cpu, uint16_t hmenu, unsigned flags, uint16_t id, uint16_t tseg, uint16_t toff) {
    struct mnode *box = menu_box(hmenu);
    if (!box || box->nkids >= MAXLINE) return 0;
    int ni = new_node();
    if (ni < 0) return 0;
    struct mnode *n = &g_nd[ni];
    n->flags = flags & (MF_GRAYED | MF_DISABLED | MF_CHECKED | MF_SEPARATOR | MF_POPUP | MF_BITMAP);
    n->id = id;
    if (flags & MF_POPUP) {
        struct mnode *sub = menu_box(id);
        if (!sub) return 0;
        n->nkids = sub->nkids;                       /* the popup's lines are its own */
        memcpy(n->kids, sub->kids, sizeof n->kids);
    }
    if (!(flags & (MF_SEPARATOR | MF_BITMAP)))
        read_text(cpu, tseg, toff, n->text, sizeof n->text);
    { static int log = -1;                   /* RECOMP_LOG_MENU: each line the engine adds */
      if (log < 0) log = getenv("RECOMP_LOG_MENU") != NULL;
      if (log) fprintf(stderr, "[menu] + %04X \"%s\" (flags %04X)\n", id, n->text, flags); }

    box->kids[box->nkids++] = ni;
    return 1;
}
void USER_APPENDMENU(CPU *cpu) {
    /* Pascal pushes: lpNewItem off, lpNewItem seg, wIDNewItem, wFlags,
     * hMenu — the calls from seg082_09DB measured at the shim. */
    ret16(cpu, add_line(cpu, a16(cpu, 8), a16(cpu, 6), a16(cpu, 4), a16(cpu, 2), a16(cpu, 0)), 10);
}
/* InsertMenu — the engine's Pascal pushes (seg082_0CB9): hMenu,
 * wPosition, wFlags, popup handle, text seg, text off; the far return
 * makes the first word a16(10). */
void USER_INSERTMENU(CPU *cpu) {
    uint16_t hmenu = a16(cpu, 10);
    int pos = (int16_t)a16(cpu, 8);
    struct mnode *box = menu_box(hmenu);
    int end = box ? box->nkids : 0;
    if (pos < 0 || pos > end) pos = end;
    int ok = add_line(cpu, hmenu, a16(cpu, 6), a16(cpu, 4), a16(cpu, 2), a16(cpu, 0));
    if (ok && pos != end) {                          /* it went to the end: move it up */
        int last = box->kids[end];
        for (int k = end; k > pos; k--) box->kids[k] = box->kids[k - 1];
        box->kids[pos] = last;
    }
    ret16(cpu, ok, 12);
}

/* A menu template to read: a resource's bytes, or the engine's own memory. */
struct msrc { CPU *cpu; uint16_t seg; const uint8_t *bytes; uint32_t off, end; };
static uint16_t src_word(struct msrc *s) {
    uint16_t v = s->bytes ? (uint16_t)(s->bytes[s->off] | (s->bytes[s->off + 1] << 8))
                          : mem_read16(s->cpu, s->seg, (uint16_t)s->off);
    s->off += 2;
    return v;
}
static void src_text(struct msrc *s, char *out, int max) {
    int k = 0;
    for (; k < max - 1; k++) {
        uint8_t c = s->bytes ? s->bytes[s->off + (uint32_t)k] : mem_read8(s->cpu, s->seg, (uint16_t)(s->off + k));
        if (!c) break;
        out[k] = (char)c;
    }
    out[k] = 0;
    s->off += (uint32_t)k + 1;
}

/* A Win16 menu template — one word of flags per line, then the id (plain
 * lines only), then the text; the last line of each menu carries MF_END. */
static int read_menu(struct msrc *s, int box) {
    for (;;) {
        if (s->bytes && s->off + 2 > s->end) return 0;
        unsigned flags = src_word(s);
        uint16_t id = 0;
        if (!(flags & MF_POPUP)) id = src_word(s);
        int ni = new_node();
        if (ni < 0 || box < 0 || g_nd[box].nkids >= MAXLINE) return 0;
        struct mnode *n = &g_nd[ni];
        n->flags = flags & (MF_GRAYED | MF_DISABLED | MF_CHECKED | MF_SEPARATOR | MF_POPUP);
        n->id = id;
        src_text(s, n->text, sizeof n->text);
        /* a line of no id and no text, as the resource compiler writes a separator */
        if (!(flags & MF_POPUP) && !id && !n->text[0]) n->flags |= MF_SEPARATOR;
        g_nd[box].kids[g_nd[box].nkids++] = ni;
        if (flags & MF_POPUP && !read_menu(s, ni)) return 0;
        if (flags & MF_END) return 1;
    }
}

static void log_menu(int root, const char *where) {
    fprintf(stderr, "[menu] LoadMenu %s: %d top lines\n", where, g_nd[root].nkids);
    for (int k = 0; k < g_nd[root].nkids; k++) {
        const struct mnode *p = &g_nd[g_nd[root].kids[k]];
        fprintf(stderr, "[menu]   \"%s\"\n", p->text);
        for (int j = 0; j < p->nkids; j++) {
            const struct mnode *n = &g_nd[p->kids[j]];
            fprintf(stderr, "[menu]       %s%04X \"%s\"\n", n->flags & MF_SEPARATOR ? "---- " : "", n->id, n->text);
        }
    }
}

/* LoadMenu(hInstance@2, lpMenuName@0/2): the RT_MENU resource of that name
 * (a MAKEINTRESOURCE with no segment is a number) in the program's modules. */
void USER_LOADMENU(CPU *cpu) {
    uint16_t noff = a16(cpu, 0), nseg = a16(cpu, 2);
    int root = new_node(), m = -1;
    extern int hwh_ne_resource(const char *file, int type, const char *name, int ordinal, uint8_t **out, uint32_t *len);
    if (root >= 0) {
        char name[80];
        int ordinal = 0;
        read_text(cpu, nseg, noff, name, sizeof name);
        if (!nseg) { ordinal = noff; name[0] = 0; }
        static const char *const modules[] = { "HH16.EXE", "MAIN16.DLL", "UNMAIN16.DLL" };
        uint8_t *bytes = NULL;
        uint32_t len = 0;
        const char *found = NULL;
        for (unsigned k = 0; k < sizeof modules / sizeof modules[0] && !bytes; k++)
            if (hwh_ne_resource(modules[k], 4 /* RT_MENU */, nseg ? name : NULL, ordinal, &bytes, &len)) found = modules[k];
        if (bytes) {
            struct msrc s = { NULL, 0, bytes, 4, len };   /* past the header: a version word and a reserved one */
            if (read_menu(&s, root)) m = new_menu(root);
            if (m < 0) {
                fprintf(stderr, "[menu] %s's menu \"%s\" (%u bytes) is not a menu template; its words:", found, name, len);
                for (uint32_t w = 0; w + 1 < len && w < 48; w += 2) fprintf(stderr, " %02X%02X", bytes[w + 1], bytes[w]);
                fprintf(stderr, "\n");
            } else {
                char where[96];
                snprintf(where, sizeof where, "\"%s\" from %s", name, found);
                log_menu(root, where);
            }
        } else {
            fprintf(stderr, "[menu] no menu resource named \"%s\" (ordinal %d) in the modules\n", name, ordinal);
        }
    }
    ret16(cpu, m < 0 ? 0 : HMENU_H(m), 6);
}

/* SetMenu(hWnd@2, hMenu@0) */
void USER_SETMENU(CPU *cpu) {
    uint16_t hwnd = a16(cpu, 2), hmenu = a16(cpu, 0);
    int w;
    for (w = 0; w < MAXWIN && g_winmenu[w].hwnd != hwnd; w++) {}
    if (w == MAXWIN) for (w = 0; w < MAXWIN && g_winmenu[w].hwnd; w++) {}
    if (w < MAXWIN) {
        g_winmenu[w].hwnd = hwnd;
        g_winmenu[w].hmenu = hmenu;
        present(hwnd, hmenu);
    }
    ret16(cpu, 1, 4);
}
/* GetMenu(hWnd@0) */
void USER_GETMENU(CPU *cpu) {
    uint16_t hmenu = 0;
    for (int w = 0; w < MAXWIN; w++)
        if (g_winmenu[w].hwnd && g_winmenu[w].hwnd == a16(cpu, 0)) hmenu = g_winmenu[w].hmenu;
    ret16(cpu, hmenu, 2);
}
void USER_DRAWMENUBAR(CPU *cpu) {
    for (int w = 0; w < MAXWIN; w++)
        if (g_winmenu[w].hwnd == a16(cpu, 0)) present(g_winmenu[w].hwnd, g_winmenu[w].hmenu);
    ret16(cpu, 1, 2);
}
/* the popup at nPos of a menu, as a handle of its own (Win16 GetSubMenu) */
static uint16_t submenu_at(uint16_t hmenu, int pos) {
    struct mnode *box = menu_box(hmenu);
    if (!box || pos < 0 || pos >= box->nkids) return 0;
    int sub = box->kids[pos];
    for (int k = 0; k < MAXMENU; k++)
        if (g_menu[k].used && g_menu[k].root == sub) return HMENU_H(k);
    int k = new_menu(sub);
    return k >= 0 ? HMENU_H(k) : 0;
}
void USER_GETSUBMENU(CPU *cpu) {               /* (nPos@0, hMenu@2) */
    ret16(cpu, submenu_at(a16(cpu, 2), (int16_t)a16(cpu, 0)), 4);
}
void USER_GETMENUITEMCOUNT(CPU *cpu) {
    struct mnode *box = menu_box(a16(cpu, 0));
    ret16(cpu, box ? (uint16_t)box->nkids : (uint16_t)-1, 2);
}

/* The line a Check/Enable call names: by position, or the first with the
 * id. Win16 MF_BYCOMMAND searches the whole menu tree, popups included —
 * the engine passes the top-level HMENU with an item id from a submenu. */
static struct mnode *find_by_id(int ni, uint16_t id) {
    struct mnode *n = &g_nd[ni];
    if (!(n->flags & MF_POPUP) && n->id == id) return n;
    for (int k = 0; k < n->nkids; k++) {
        struct mnode *hit = find_by_id(n->kids[k], id);
        if (hit) return hit;
    }
    return NULL;
}
static struct mnode *find_line(uint16_t hmenu, uint16_t id, unsigned how) {
    struct mnode *box = menu_box(hmenu);
    if (!box) return NULL;
    if (how & MF_BYPOSITION) return id < (unsigned)box->nkids ? &g_nd[box->kids[id]] : NULL;
    for (int k = 0; k < box->nkids; k++) {
        struct mnode *n = &g_nd[box->kids[k]];
        if (!(n->flags & MF_POPUP) && n->id == id) return n;
        if ((n->flags & MF_POPUP) && (n = find_by_id(box->kids[k], id))) return n;
    }
    return NULL;
}
/* The Check/Enable calls share the engine's Pascal frame (seg082_0B7B):
 * wFlags@0, wIDItem@2, hMenu@4 (frame 6). w6 is the saved DS. */
void USER_ENABLEMENUITEM(CPU *cpu) {
    unsigned how = a16(cpu, 0);
    struct mnode *n = find_line(a16(cpu, 4), a16(cpu, 2), how);
    /* the line was found or not: the guest only needs its answer */
    if (!n) { ret16(cpu, (uint16_t)-1, 6); return; }
    unsigned before = n->flags & (MF_GRAYED | MF_DISABLED);
    n->flags = (n->flags & ~(MF_GRAYED | MF_DISABLED)) | (how & (MF_GRAYED | MF_DISABLED));
    if (before != (n->flags & (MF_GRAYED | MF_DISABLED))) {
        refresh_all();
        { static int log = -1;                   /* RECOMP_LOG_MSG: the engine's enabling and greying of its commands */
          if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
          if (log) fprintf(stderr, "[menu] %s %04X \"%s\"\n", how & (MF_GRAYED | MF_DISABLED) ? "grey" : "enable", n->id, n->text); }
    }
    ret16(cpu, (uint16_t)before, 6);
}
void USER_CHECKMENUITEM(CPU *cpu) {
    unsigned how = a16(cpu, 0);
    struct mnode *n = find_line(a16(cpu, 4), a16(cpu, 2), how);
    if (!n) { ret16(cpu, (uint16_t)-1, 6); return; }
    unsigned before = n->flags & MF_CHECKED;
    n->flags = (how & MF_CHECKED) ? (n->flags | MF_CHECKED) : (n->flags & ~MF_CHECKED);
    if (before != (n->flags & MF_CHECKED)) refresh_all();
    ret16(cpu, (uint16_t)before, 6);
}
