/* mods.c — R-10: the exhaustive mod framework's core (pure C, std-only). */
#include "mods.h"
#include "rf_assets.h"

#include <ctype.h>
#include <dirent.h>
#include <errno.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

extern int hwh_vfs_add_mount(const char *dir, int priority);
extern void hwh_vfs_clear_mounts(void);

/* ── small helpers ── */
static char *trim(char *s) {
    size_t n = strlen(s);
    while (n && (unsigned char)s[n - 1] <= ' ') s[--n] = 0;
    char *p = s;
    while (*p && (unsigned char)*p <= ' ') p++;
    return p;
}

static int is_dir(const char *p) {
    struct stat st;
    return stat(p, &st) == 0 && S_ISDIR(st.st_mode);
}

static int is_file(const char *p) {
    struct stat st;
    return stat(p, &st) == 0 && S_ISREG(st.st_mode);
}

static void mkdir_p(const char *path) {
    char tmp[1024];
    snprintf(tmp, sizeof tmp, "%s", path);
    for (char *p = tmp + 1; *p; p++) {
        if (*p == '/') { *p = 0; mkdir(tmp, 0755); *p = '/'; }
    }
    mkdir(tmp, 0755);
}

static int read_file(const char *path, uint8_t **out, size_t *len) {
    FILE *f = fopen(path, "rb");
    if (!f) return -1;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 0) { fclose(f); return -1; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz + 1);
    if (!buf) { fclose(f); return -1; }
    size_t n = fread(buf, 1, (size_t)sz, f);
    fclose(f);
    buf[n] = 0;
    *out = buf;
    *len = n;
    return 0;
}

static int write_file(const char *path, const void *data, size_t len) {
    FILE *f = fopen(path, "wb");
    if (!f) return -1;
    int ok = fwrite(data, 1, len, f) == len;
    fclose(f);
    return ok ? 0 : -1;
}

static int run_cmd(const char *fmt, ...) {
    char cmd[2048];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(cmd, sizeof cmd, fmt, ap);
    va_end(ap);
    return system(cmd);
}

static int copy_file(const char *src, const char *dst) {
    uint8_t *data = NULL;
    size_t len = 0;
    if (read_file(src, &data, &len) != 0) return -1;
    int rc = write_file(dst, data, len);
    free(data);
    return rc;
}

static void copy_tree(const char *src, const char *dst) {
    mkdir_p(dst);
    DIR *d = opendir(src);
    if (!d) return;
    struct dirent *de;
    while ((de = readdir(d)) != NULL) {
        if (!strcmp(de->d_name, ".") || !strcmp(de->d_name, "..")) continue;
        char s[1024], t[1024];
        snprintf(s, sizeof s, "%s/%s", src, de->d_name);
        snprintf(t, sizeof t, "%s/%s", dst, de->d_name);
        if (is_dir(s)) copy_tree(s, t);
        else copy_file(s, t);
    }
    closedir(d);
}

/* ── a flat key/value list: the shape both manifests are read through ── */
typedef struct { char path[160]; char val[512]; } kv_t;
typedef struct { kv_t *v; int n, cap; } kvlist_t;

static void kv_add(kvlist_t *L, const char *path, const char *val) {
    if (L->n >= L->cap) {
        L->cap = L->cap ? L->cap * 2 : 64;
        L->v = (kv_t *)realloc(L->v, (size_t)L->cap * sizeof(kv_t));
    }
    snprintf(L->v[L->n].path, sizeof L->v[0].path, "%s", path);
    snprintf(L->v[L->n].val, sizeof L->v[0].val, "%s", val);
    L->n++;
}

static const char *kv_get(const kvlist_t *L, const char *path) {
    for (int i = 0; i < L->n; i++)
        if (!strcmp(L->v[i].path, path)) return L->v[i].val;
    return NULL;
}

static int kv_int(const kvlist_t *L, const char *path, int dflt) {
    const char *v = kv_get(L, path);
    return v ? atoi(v) : dflt;
}

/* an array's length: how many `prefix[i]` entries exist — a bare scalar
 * (`deps[2]`) or a table's fields (`override[0].container`) both count */
static int kv_len(const kvlist_t *L, const char *prefix) {
    int n = 0;
    while (n < 100000) {
        char p[160];
        snprintf(p, sizeof p, "%s[%d]", prefix, n);
        size_t plen = strlen(p);
        int found = 0;
        for (int i = 0; i < L->n && !found; i++) {
            if (!strncmp(L->v[i].path, p, plen) && (L->v[i].path[plen] == 0 || L->v[i].path[plen] == '.')) found = 1;
        }
        if (!found) break;
        n++;
    }
    return n;
}

/* strip surrounding quotes and unescape \" \\ */
static void unquote(char *s) {
    size_t n = strlen(s);
    if (n >= 2 && s[0] == '"' && s[n - 1] == '"') {
        s[n - 1] = 0;
        memmove(s, s + 1, n - 1);
        char *w = s;
        for (char *r = s; *r; r++) {
            if (r[0] == '\\' && (r[1] == '"' || r[1] == '\\')) r++;
            *w++ = *r;
        }
        *w = 0;
    }
}

/* ── TOML subset: `key = value`, `[table]`, `[[array of tables]]`, string arrays ── */
static int parse_toml(const char *text, kvlist_t *L) {
    char line[1024];
    const char *p = text;
    char prefix[96] = "";
    while (*p) {
        size_t n = 0;
        while (p[n] && p[n] != '\n' && n < sizeof line - 1) { line[n] = p[n]; n++; }
        line[n] = 0;
        p += p[n] == '\n' ? n + 1 : n;
        char *s = trim(line);
        if (!*s || *s == '#') continue;
        if (*s == '[') {
            int arr = (s[1] == '[');
            char *name = strtok(s + (arr ? 2 : 1), "]");
            if (!name) return -1;
            name = trim(name);
            if (arr) {
                /* the next [[name]] index = how many were seen so far */
                snprintf(prefix, sizeof prefix, "%s[%d]", name, kv_len(L, name));
            } else {
                snprintf(prefix, sizeof prefix, "%s", name);
            }
            continue;
        }
        char *eq = strchr(s, '=');
        if (!eq) return -1;
        *eq = 0;
        char *key = trim(s);
        char *val = trim(eq + 1);
        /* cut a trailing comment outside quotes */
        int inq = 0;
        for (char *q = val; *q; q++) {
            if (*q == '"' && (q == val || q[-1] != '\\')) inq = !inq;
            if (*q == '#' && !inq) { *q = 0; val = trim(val); break; }
        }
        char path[256];
        snprintf(path, sizeof path, "%s%s%s", prefix, prefix[0] ? "." : "", key);
        if (*val == '[') {                          /* inline array of strings / numbers */
            char *inner = val + 1;
            char *close = strrchr(inner, ']');
            if (close) *close = 0;
            int i = 0;
            for (char *tok = strtok(inner, ","); tok; tok = strtok(NULL, ",")) {
                char *item = trim(tok);
                unquote(item);
                char ip[300];
                snprintf(ip, sizeof ip, "%s[%d]", path, i++);
                kv_add(L, ip, item);
            }
        } else {
            unquote(val);
            kv_add(L, path, val);
        }
    }
    return 0;
}

/* ── JSON → the same flat list (objects: prefix.key; arrays: prefix[i]) ── */
static int json_skip_ws(const char **p) {
    while (**p && (**p == ' ' || **p == '\t' || **p == '\n' || **p == '\r')) (*p)++;
    return **p != 0;
}

static int json_parse_value(const char **p, kvlist_t *L, const char *path);

static int json_parse_string(const char **p, char *out, size_t cap) {
    if (**p != '"') return -1;
    (*p)++;
    size_t w = 0;
    while (**p && **p != '"') {
        char c = *(*p)++;
        if (c == '\\' && **p) {
            char e = *(*p)++;
            switch (e) {
                case 'n': c = '\n'; break;
                case 't': c = '\t'; break;
                case 'r': c = '\r'; break;
                case 'u': {                       /* BMP escape → UTF-8 */
                    unsigned cp = 0;
                    for (int k = 0; k < 4 && **p; k++) {
                        char h = *(*p)++;
                        cp = cp * 16 + (unsigned)((h >= '0' && h <= '9') ? h - '0' : (h | 32) - 'a' + 10);
                    }
                    if (cp < 0x80) out[w++] = (char)cp;
                    else if (cp < 0x800) { out[w++] = (char)(0xC0 | (cp >> 6)); out[w++] = (char)(0x80 | (cp & 63)); }
                    else { out[w++] = (char)(0xE0 | (cp >> 12)); out[w++] = (char)(0x80 | ((cp >> 6) & 63)); out[w++] = (char)(0x80 | (cp & 63)); }
                    continue;
                }
                default: c = e; break;
            }
        }
        if (w + 1 < cap) out[w++] = c;
    }
    if (**p != '"') return -1;
    (*p)++;
    out[w] = 0;
    return 0;
}

static int json_parse_value(const char **p, kvlist_t *L, const char *path) {
    if (!json_skip_ws(p)) return -1;
    if (**p == '{') {
        (*p)++;
        if (!json_skip_ws(p)) return -1;
        if (**p == '}') { (*p)++; return 0; }
        for (;;) {
            if (!json_skip_ws(p)) return -1;
            char key[128];
            if (json_parse_string(p, key, sizeof key) != 0) return -1;
            if (!json_skip_ws(p) || **p != ':') return -1;
            (*p)++;
            char child[300];
            snprintf(child, sizeof child, "%s%s%s", path, path[0] ? "." : "", key);
            if (json_parse_value(p, L, child) != 0) return -1;
            if (!json_skip_ws(p)) return -1;
            if (**p == ',') { (*p)++; continue; }
            if (**p == '}') { (*p)++; return 0; }
            return -1;
        }
    }
    if (**p == '[') {
        (*p)++;
        if (!json_skip_ws(p)) return -1;
        if (**p == ']') { (*p)++; return 0; }
        int i = 0;
        for (;;) {
            char child[300];
            snprintf(child, sizeof child, "%s[%d]", path, i++);
            if (json_parse_value(p, L, child) != 0) return -1;
            if (!json_skip_ws(p)) return -1;
            if (**p == ',') { (*p)++; continue; }
            if (**p == ']') { (*p)++; return 0; }
            return -1;
        }
    }
    if (**p == '"') {
        char s[512];
        if (json_parse_string(p, s, sizeof s) != 0) return -1;
        kv_add(L, path, s);
        return 0;
    }
    /* number / literal */
    const char *start = *p;
    while (**p && **p != ',' && **p != '}' && **p != ']' && **p != ' ' && **p != '\n' && **p != '\r' && **p != '\t') (*p)++;
    if (*p == start) return -1;
    char s[64];
    size_t n = (size_t)(*p - start);
    if (n >= sizeof s) n = sizeof s - 1;
    memcpy(s, start, n); s[n] = 0;
    if (!strcmp(s, "true")) s[0] = '1', s[1] = 0;
    if (!strcmp(s, "false")) s[0] = '0', s[1] = 0;
    kv_add(L, path, s);
    return 0;
}

static int parse_json_flat(const char *text, kvlist_t *L) {
    const char *p = text;
    return json_parse_value(&p, L, "");
}

/* ── manifest ── */
static void fill_mod(const kvlist_t *L, hwh_mod_t *m) {
    const char *v;
    if ((v = kv_get(L, "id"))) snprintf(m->id, sizeof m->id, "%s", v);
    if ((v = kv_get(L, "name"))) snprintf(m->name, sizeof m->name, "%s", v);
    if ((v = kv_get(L, "author"))) snprintf(m->author, sizeof m->author, "%s", v);
    if ((v = kv_get(L, "version"))) snprintf(m->version, sizeof m->version, "%s", v);
    if ((v = kv_get(L, "min_engine_version"))) snprintf(m->min_engine, sizeof m->min_engine, "%s", v);
    if ((v = kv_get(L, "cover"))) snprintf(m->cover, sizeof m->cover, "%s", v);
    m->priority = kv_int(L, "priority", 0);
    for (int i = 0; i < kv_len(L, "dependencies") && m->ndeps < HWH_MOD_MAX_DEPS; i++) {
        char p[96]; snprintf(p, sizeof p, "dependencies[%d]", i);
        snprintf(m->deps[m->ndeps++], 64, "%s", kv_get(L, p));
    }
    for (int i = 0; i < kv_len(L, "categories") && m->ncats < HWH_MOD_MAX_CATS; i++) {
        char p[96]; snprintf(p, sizeof p, "categories[%d]", i);
        snprintf(m->categories[m->ncats++], 32, "%s", kv_get(L, p));
    }
    /* overrides: TOML [[override]] → override[i].*; JSON overrides[i].* */
    const char *ov = kv_len(L, "override") ? "override" : "overrides";
    for (int i = 0; i < kv_len(L, ov) && m->novr < HWH_MOD_MAX_OVR; i++) {
        char p[128];
        hwh_mod_override_t *o = &m->ovr[m->novr];
        snprintf(p, sizeof p, "%s[%d].container", ov, i); snprintf(o->container, sizeof o->container, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "%s[%d].type", ov, i); snprintf(o->type, sizeof o->type, "%.4s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "%s[%d].id", ov, i); o->id = kv_int(L, p, -1);
        snprintf(p, sizeof p, "%s[%d].file", ov, i); snprintf(o->file, sizeof o->file, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        if (o->id >= 0 && o->container[0]) m->novr++;
    }
    const char *al = kv_len(L, "allocate") ? "allocate" : "allocations";
    for (int i = 0; i < kv_len(L, al) && m->nalloc < HWH_MOD_MAX_ALLOC; i++) {
        char p[128];
        hwh_mod_alloc_t *a = &m->alloc[m->nalloc];
        snprintf(p, sizeof p, "%s[%d].container", al, i); snprintf(a->container, sizeof a->container, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "%s[%d].type", al, i); snprintf(a->type, sizeof a->type, "%.4s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "%s[%d].count", al, i); a->count = kv_int(L, p, 0);
        snprintf(p, sizeof p, "%s[%d].name", al, i); snprintf(a->name, sizeof a->name, "%s", kv_get(L, p) ? kv_get(L, p) : "new");
        snprintf(p, sizeof p, "%s[%d].files", al, i);
        for (int f = 0; f < kv_len(L, p) && f < 32; f++) {
            char fp[160];
            snprintf(fp, sizeof fp, "%s[%d].files[%d]", al, i, f);
            snprintf(a->files[a->nfiles++], sizeof a->files[0], "%s", kv_get(L, fp) ? kv_get(L, fp) : "");
        }
        if (a->nfiles > a->count) a->count = a->nfiles;
        if (a->container[0] && a->type[0]) m->nalloc++;
    }
    const char *sc = kv_len(L, "script") ? "script" : "scripts";
    for (int i = 0; i < kv_len(L, sc) && m->nrules < HWH_MOD_MAX_RULES; i++) {
        char p[128];
        hwh_mod_script_t *r = &m->rules[m->nrules];
        snprintf(p, sizeof p, "%s[%d].op", sc, i); r->op = kv_int(L, p, -1);
        snprintf(p, sizeof p, "%s[%d].steps", sc, i); r->steps = kv_int(L, p, 1);
        snprintf(p, sizeof p, "%s[%d].expand", sc, i); snprintf(r->expand, sizeof r->expand, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        if (r->op > 0 && r->expand[0]) m->nrules++;
    }
    /* category 13: a presentation preset in effect while the mod is enabled */
    if (kv_get(L, "present.scaler") || kv_get(L, "present.interp") || kv_get(L, "present.shader") || kv_get(L, "present.fps")) {
        m->has_present = 1;
        if ((v = kv_get(L, "present.scaler"))) snprintf(m->present_scaler, sizeof m->present_scaler, "%s", v);
        if ((v = kv_get(L, "present.interp"))) snprintf(m->present_interp, sizeof m->present_interp, "%s", v);
        if ((v = kv_get(L, "present.shader"))) snprintf(m->present_shader, sizeof m->present_shader, "%s", v);
        m->present_fps = kv_int(L, "present.fps", 0);
    }
    /* category 10: cursor packs and the app icon */
    if ((v = kv_get(L, "app_icon"))) snprintf(m->app_icon, sizeof m->app_icon, "%s", v);
    for (int i = 0; i < kv_len(L, "cursor") && m->ncursors < HWH_MOD_MAX_CURSORS; i++) {
        char p[128];
        hwh_mod_cursor_t *c = &m->cursors[m->ncursors];
        snprintf(p, sizeof p, "cursor[%d].kind", i); snprintf(c->kind, sizeof c->kind, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "cursor[%d].file", i); snprintf(c->file, sizeof c->file, "%s", kv_get(L, p) ? kv_get(L, p) : "");
        snprintf(p, sizeof p, "cursor[%d].hotspot[0]", i);
        if (kv_get(L, p)) {
            c->hot_x = kv_int(L, p, 0);
            snprintf(p, sizeof p, "cursor[%d].hotspot[1]", i);
            c->hot_y = kv_int(L, p, 0);
        } else {
            snprintf(p, sizeof p, "cursor[%d].hot_x", i); c->hot_x = kv_int(L, p, 0);
            snprintf(p, sizeof p, "cursor[%d].hot_y", i); c->hot_y = kv_int(L, p, 0);
        }
        if (c->kind[0] && c->file[0]) m->ncursors++;
    }
}

int hwh_mod_parse_manifest(const char *dir, hwh_mod_t *m) {
    memset(m, 0, sizeof *m);
    snprintf(m->dir, sizeof m->dir, "%s", dir);
    static const char *names[] = { "mod.toml", "mod.json" };
    for (int k = 0; k < 2; k++) {
        char path[1024];
        snprintf(path, sizeof path, "%s/%s", dir, names[k]);
        uint8_t *text = NULL;
        size_t len = 0;
        if (read_file(path, &text, &len) != 0) continue;
        kvlist_t L = {0};
        int rc = k == 0 ? parse_toml((const char *)text, &L) : parse_json_flat((const char *)text, &L);
        free(text);
        if (rc != 0) { free(L.v); return -2; }
        fill_mod(&L, m);
        free(L.v);
        if (!m->id[0]) return -2;
        if (!m->name[0]) snprintf(m->name, sizeof m->name, "%s", m->id);
        /* the plays it ships: its root and plays/ */
        static const char *subdirs[] = { "", "/plays", NULL };
        for (int s = 0; subdirs[s]; s++) {
            char pd[1100];
            snprintf(pd, sizeof pd, "%s%s", dir, subdirs[s]);
            DIR *dp = opendir(pd);
            if (!dp) continue;
            struct dirent *de;
            while ((de = readdir(dp)) != NULL) {
                size_t len = strlen(de->d_name);
                char fp[1200];
                snprintf(fp, sizeof fp, "%s/%s", pd, de->d_name);
                if (len > 4 && !strcasecmp(de->d_name + len - 4, ".hhi") && is_file(fp)) m->nplays++;
            }
            closedir(dp);
        }
        return 0;
    }
    return -1;
}

/* ── archives ── */
int hwh_mod_install_archive(const char *archive, const char *mods_dir, char *out_dir, size_t cap) {
    const char *base = strrchr(archive, '/');
    base = base ? base + 1 : archive;
    char stem[256];
    snprintf(stem, sizeof stem, "%s", base);
    char *dot = strstr(stem, ".hwhmod");
    if (dot) *dot = 0;
    char dest[1024];
    snprintf(dest, sizeof dest, "%s/%s", mods_dir, stem);
    mkdir_p(mods_dir);
    /* a zstd frame (28 B5 2F FD) wraps a zip: decompress first */
    uint8_t *head = NULL;
    size_t hlen = 0;
    int is_zstd = 0;
    if (read_file(archive, &head, &hlen) == 0) {
        is_zstd = hlen >= 4 && head[0] == 0x28 && head[1] == 0xB5 && head[2] == 0x2F && head[3] == 0xFD;
        free(head);
    }
    char extract_cmd[2048];
    if (is_zstd) {
        char tmpz[1024];
        snprintf(tmpz, sizeof tmpz, "%s/.%s.zip", mods_dir, stem);
        snprintf(extract_cmd, sizeof extract_cmd, "zstd -d -q -f -c '%s' > '%s' 2>/dev/null && ditto -x -k '%s' '%s' 2>/dev/null",
                 archive, tmpz, tmpz, dest);
    } else {
        snprintf(extract_cmd, sizeof extract_cmd, "ditto -x -k '%s' '%s' 2>/dev/null", archive, dest);
    }
    if (run_cmd("%s", extract_cmd) != 0) return -1;
    /* an archive holding one top-level folder: that folder is the mod */
    char inner[1024];
    snprintf(inner, sizeof inner, "%s/mod.toml", dest);
    if (!is_file(inner)) {
        snprintf(inner, sizeof inner, "%s/mod.json", dest);
        if (!is_file(inner)) {
            DIR *d = opendir(dest);
            if (d) {
                struct dirent *de;
                char sub[512] = "";
                int nsub = 0;
                while ((de = readdir(d)) != NULL) {
                    if (!strcmp(de->d_name, ".") || !strcmp(de->d_name, "..")) continue;
                    char p[1024];
                    snprintf(p, sizeof p, "%s/%s", dest, de->d_name);
                    if (is_dir(p)) { snprintf(sub, sizeof sub, "%s", de->d_name); nsub++; }
                }
                closedir(d);
                if (nsub == 1 && sub[0]) {
                    snprintf(out_dir, cap, "%s/%s", dest, sub);
                    return 0;
                }
            }
            return -2;
        }
    }
    snprintf(out_dir, cap, "%s", dest);
    /* a bundle carries its mods under mods/: each becomes an ordinary mod
     * beside it (a folder already there is the user's and stays) */
    char nested[1200];
    snprintf(nested, sizeof nested, "%s/mods", dest);
    DIR *nd = opendir(nested);
    if (nd) {
        struct dirent *ne;
        while ((ne = readdir(nd)) != NULL) {
            if (!strcmp(ne->d_name, ".") || !strcmp(ne->d_name, "..")) continue;
            char src[1500], dst[1500], man[1700];
            snprintf(src, sizeof src, "%s/%s", nested, ne->d_name);
            if (!is_dir(src)) continue;
            snprintf(man, sizeof man, "%s/mod.toml", src);
            if (!is_file(man)) { snprintf(man, sizeof man, "%s/mod.json", src); if (!is_file(man)) continue; }
            snprintf(dst, sizeof dst, "%s/%s", mods_dir, ne->d_name);
            if (!is_dir(dst)) rename(src, dst);
        }
        closedir(nd);
    }
    return 0;
}

/* ── discovery ── */
int hwh_mods_scan(const char *const *dirs, int ndirs, hwh_mod_t **out, int *count) {
    hwh_mod_t *mods = NULL;
    int n = 0, cap = 0;
    for (int d = 0; d < ndirs; d++) {
        DIR *dp = opendir(dirs[d]);
        if (!dp) continue;
        struct dirent *de;
        while ((de = readdir(dp)) != NULL) {
            const char *nm = de->d_name;
            size_t len = strlen(nm);
            char p[1024];
            snprintf(p, sizeof p, "%s/%s", dirs[d], nm);
            if (len > 7 && !strcasecmp(nm + len - 7, ".hwhmod") && is_file(p)) {
                char inst[1024];
                if (hwh_mod_install_archive(p, dirs[d], inst, sizeof inst) == 0)
                    snprintf(p, sizeof p, "%s", inst);
                else continue;
            }
            if (nm[0] == '.') continue;
            if (!is_dir(p)) continue;
            hwh_mod_t m;
            if (hwh_mod_parse_manifest(p, &m) != 0) continue;
            if (n >= cap) {
                cap = cap ? cap * 2 : 8;
                mods = (hwh_mod_t *)realloc(mods, (size_t)cap * sizeof(hwh_mod_t));
            }
            mods[n++] = m;
        }
        closedir(dp);
    }
    *out = mods;
    *count = n;
    return n;
}

/* ── ordering, dependency and conflict checks ── */
static int find_mod(const hwh_mod_t *mods, int n, const char *id) {
    for (int i = 0; i < n; i++)
        if (!strcmp(mods[i].id, id)) return i;
    return -1;
}

/* the report and the per-mod flags come from one pass */
#define SAY(...) do { if (report && cap && w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, __VA_ARGS__); } while (0)
static int check_all(const hwh_mod_t *mods, int n, const char *const *enabled, int n_enabled,
                     char *report, size_t cap, hwh_mod_status_t *st, int stcap) {
    int problems = 0;
    size_t w = 0;
    if (report && cap) report[0] = 0;
    for (int e = 0; st && e < n_enabled && e < stcap; e++) {
        snprintf(st[e].id, sizeof st[e].id, "%s", enabled[e]);
        st[e].problems = 0;
    }
    SAY("MODS (%d enabled):\n", n_enabled);
    for (int e = 0; e < n_enabled; e++) {
        int i = find_mod(mods, n, enabled[e]);
        if (i < 0) {
            SAY("  [MISSING] '%s' is enabled but not installed\n", enabled[e]);
            if (st && e < stcap) st[e].problems |= HWH_MOD_PROB_MISSING;
            problems++;
            continue;
        }
        const hwh_mod_t *m = &mods[i];
        SAY("  %d. %s %s (%s) — %d override(s), %d allocation(s), %d rule(s)\n",
            e + 1, m->id, m->version, m->name, m->novr, m->nalloc, m->nrules);
        for (int k = 0; k < m->ndeps; k++) {
            int ok = 0;
            for (int f = 0; f < n_enabled; f++) if (!strcmp(enabled[f], m->deps[k])) ok = 1;
            if (!ok) {
                SAY("     [DEPENDENCY] '%s' needs '%s' (not enabled)\n", m->id, m->deps[k]);
                if (st && e < stcap) st[e].problems |= HWH_MOD_PROB_DEPENDENCY;
                problems++;
            }
        }
    }
    /* conflicts: the same (container,type,id) overridden by two enabled mods; the earlier one wins */
    for (int a = 0; a < n_enabled; a++) {
        int ia = find_mod(mods, n, enabled[a]);
        if (ia < 0) continue;
        for (int b = a + 1; b < n_enabled; b++) {
            int ib = find_mod(mods, n, enabled[b]);
            if (ib < 0) continue;
            for (int x = 0; x < mods[ia].novr; x++)
                for (int y = 0; y < mods[ib].novr; y++)
                    if (mods[ia].ovr[x].id == mods[ib].ovr[y].id &&
                        !strcmp(mods[ia].ovr[x].container, mods[ib].ovr[y].container) &&
                        !memcmp(mods[ia].ovr[x].type, mods[ib].ovr[y].type, 4)) {
                        SAY("  [CONFLICT] %s %s #%d: '%s' overrides '%s' (higher priority wins)\n",
                            mods[ia].ovr[x].container, mods[ia].ovr[x].type, mods[ia].ovr[x].id,
                            mods[ia].id, mods[ib].id);
                        if (st) {
                            if (a < stcap) st[a].problems |= HWH_MOD_PROB_CONFLICT;
                            if (b < stcap) st[b].problems |= HWH_MOD_PROB_CONFLICT | HWH_MOD_PROB_LOSES;
                        }
                        problems++;
                    }
        }
    }
    return problems;
}
#undef SAY

int hwh_mods_check(const hwh_mod_t *mods, int n, const char *const *enabled, int n_enabled,
                   char *report, size_t cap) {
    return check_all(mods, n, enabled, n_enabled, report, cap, NULL, 0);
}

int hwh_mods_status(const hwh_mod_t *mods, int n, const char *const *enabled, int n_enabled,
                    hwh_mod_status_t *out, int cap) {
    return check_all(mods, n, enabled, n_enabled, NULL, 0, out, cap);
}

/* ── composition ── */
static hwh_mod_image_decoder_fn g_decoder;
void hwh_mods_set_image_decoder(hwh_mod_image_decoder_fn fn) { g_decoder = fn; }
static hwh_mod_audio_decoder_fn g_adecoder;
void hwh_mods_set_audio_decoder(hwh_mod_audio_decoder_fn fn) { g_adecoder = fn; }

static int find_base(const char *container, const hwh_mod_t *ordered, int n, char *out, size_t cap) {
    for (int i = 0; i < n; i++) {
        snprintf(out, cap, "%s/%s", ordered[i].dir, container);
        if (is_file(out)) return 1;                /* a mod ships the whole container */
    }
    const char *hw95 = getenv("RECOMP_HW95_DIR");
    static const char *roots[] = { "hollywood95", "iso_extract", "extracted", "../iso_extract", "../extracted", NULL };
    for (int r = -1; roots[r + 1]; r++) {
        const char *root = r < 0 ? hw95 : roots[r];
        if (!root || !*root) continue;
        snprintf(out, cap, "%s/%s", root, container);
        if (is_file(out)) return 1;
    }
    return 0;
}

/* load a resource file's bytes: a raw resource blob, or an image the decoder quantizes to Im08 */
static uint8_t *load_override_bytes(const char *path, const char *type, size_t *len, char *why, size_t whycap) {
    uint8_t *data = NULL;
    size_t n = 0;
    if (read_file(path, &data, &n) != 0) {
        snprintf(why, whycap, "file not found: %s", path);
        return NULL;
    }
    size_t fl = strlen(path);
    int is_png = fl > 4 && !strcasecmp(path + fl - 4, ".png");
    if (is_png && !memcmp(type, "Im08", 4)) {
        if (!g_decoder) { free(data); snprintf(why, whycap, "no image decoder for %s", path); return NULL; }
        uint8_t *rgba = NULL;
        int w = 0, h = 0;
        if (g_decoder(path, &rgba, &w, &h) != 0 || !rgba) { free(data); snprintf(why, whycap, "cannot decode %s", path); return NULL; }
        hwh_rgb_t pal[256];
        hwh_rf_master_palette(pal);
        uint8_t *blob = hwh_im08_encode_rgba(rgba, w, h, 0, 0, pal, len);
        free(rgba);
        free(data);
        if (!blob) { snprintf(why, whycap, "cannot quantize %s", path); return NULL; }
        return blob;
    }
    if (!memcmp(type, "snd ", 4)) {
        /* categories 5 and 6: an audio file becomes a 22,254 Hz snd — WAV natively, the other
         * formats through the host's decoder; anything else stays a raw resource blob */
        const char *leaf = strrchr(path, '/');
        const char *dot = strrchr(leaf ? leaf + 1 : path, '.');
        const char *ext = dot ? dot + 1 : "";
        int wav = !strcasecmp(ext, "wav");
        int known = wav || !strcasecmp(ext, "aif") || !strcasecmp(ext, "aiff") || !strcasecmp(ext, "flac") ||
                    !strcasecmp(ext, "mp3") || !strcasecmp(ext, "m4a") || !strcasecmp(ext, "caf");
        if (known) {
            hwh_snd_t s;
            memset(&s, 0, sizeof s);
            int have = wav ? hwh_wav_read(path, &s) == 0 : g_adecoder && g_adecoder(path, &s) == 0;
            uint8_t *blob = have ? hwh_snd_encode_pcm(&s, 16, len) : NULL;
            hwh_snd_free(&s);
            free(data);
            if (!have) {
                snprintf(why, whycap, "cannot read the audio in %s (WAV, AIFF, FLAC, MP3, M4A, CAF; OGG is not supported)", path);
                return NULL;
            }
            if (!blob) { snprintf(why, whycap, "cannot resample %s", path); return NULL; }
            return blob;
        }
    }
    *len = n;
    return data;
}

/* an override's file, relative to its mod folder */
static uint8_t *load_override(const hwh_mod_t *m, const hwh_mod_override_t *o, const char *type, size_t *len, char *why, size_t whycap) {
    char path[1024];
    snprintf(path, sizeof path, "%s/%s", m->dir, o->file);
    return load_override_bytes(path, type, len, why, whycap);
}

int hwh_mods_compose(const hwh_mod_t *ordered, int n, const char *out_dir, char *report, size_t cap) {
    size_t w = 0;
    if (report && cap) report[0] = 0;
    mkdir_p(out_dir);
    /* the compose dir is only ever this function's output: what an earlier
     * composition left (a container or a play of a mod disabled since) must
     * not stay mounted above the base game */
    { char marker[1100], cmd[1300];
      snprintf(marker, sizeof marker, "%s/.hwh-compose", out_dir);
      if (is_file(marker)) { snprintf(cmd, sizeof cmd, "rm -rf '%s'", out_dir); run_cmd("%s", cmd); }
      mkdir_p(out_dir);
      FILE *mk = fopen(marker, "w");
      if (mk) { fputs("composed by hwh_mods_compose — safe to delete\n", mk); fclose(mk); } }
    /* collect containers */
    char containers[32][64];
    int nc = 0;
    for (int i = 0; i < n; i++) {
        for (int k = 0; k < ordered[i].novr; k++) {
            int seen = 0;
            for (int c = 0; c < nc; c++) if (!strcmp(containers[c], ordered[i].ovr[k].container)) seen = 1;
            if (!seen && nc < 32) snprintf(containers[nc++], 64, "%s", ordered[i].ovr[k].container);
        }
        for (int k = 0; k < ordered[i].nalloc; k++) {
            int seen = 0;
            for (int c = 0; c < nc; c++) if (!strcmp(containers[c], ordered[i].alloc[k].container)) seen = 1;
            if (!seen && nc < 32) snprintf(containers[nc++], 64, "%s", ordered[i].alloc[k].container);
        }
    }
    FILE *alloc_json = NULL;
    char alloc_path[1024];
    snprintf(alloc_path, sizeof alloc_path, "%s/allocations.json", out_dir);
    unlink(alloc_path);                       /* a reload rebuilds the namespace map */
    int composed = 0, total_errors = 0;
    for (int c = 0; c < nc; c++) {
        char base[1024];
        int has_base = find_base(containers[c], ordered, n, base, sizeof base);
        /* the current id set per type, for allocation */
        hwh_rf_file_t rf;
        int has_rf = has_base && hwh_rf_open(base, &rf) == 0;
        enum { MAX_PATCHES = HWH_MOD_MAX_OVR + HWH_MOD_MAX_ALLOC * 32 };
        hwh_rf_patch_t *patches = (hwh_rf_patch_t *)calloc(MAX_PATCHES, sizeof *patches);
        if (!patches) { if (has_rf) hwh_rf_close(&rf); total_errors++; continue; }
        int np = 0;
        int errors = 0;
        /* lowest priority first: a later patch replaces an earlier one */
        for (int i = n - 1; i >= 0 && np < MAX_PATCHES; i--) {
            const hwh_mod_t *m = &ordered[i];
            for (int k = 0; k < m->novr && np < MAX_PATCHES; k++) {
                const hwh_mod_override_t *o = &m->ovr[k];
                if (strcmp(o->container, containers[c])) continue;
                size_t len = 0;
                char why[128] = "";
                uint8_t *data = load_override(m, o, o->type, &len, why, sizeof why);
                if (!data) {
                    if (w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  [OVERRIDE FAILED] %s: %s %s #%d — %s\n", m->id, o->container, o->type, o->id, why);
                    errors++;
                    continue;
                }
                hwh_rf_patch_t *pp = &patches[np++];
                memset(pp, 0, sizeof *pp);
                memcpy(pp->type_code, o->type, 4);
                pp->id = (int16_t)o->id;
                snprintf(pp->name, sizeof pp->name, "%s", m->id);
                pp->data = data;
                pp->data_len = (uint32_t)len;
            }
            for (int k = 0; k < m->nalloc; k++) {
                const hwh_mod_alloc_t *a = &m->alloc[k];
                if (strcmp(a->container, containers[c])) continue;
                /* ids already used by this type: base + patches so far */
                int used[8192], nu = 0;
                if (has_rf)
                    for (int e = 0; e < rf.count && nu < 8192; e++)
                        if (!memcmp(rf.entries[e].type_code, a->type, 4)) used[nu++] = rf.entries[e].id;
                for (int e = 0; e < np; e++)
                    if (!memcmp(patches[e].type_code, a->type, 4) && nu < 8192) used[nu++] = patches[e].id;
                int next = 1000;
                for (int u = 0; u < nu; u++) if (used[u] >= next) next = used[u] + 1;
                for (int j = 0; j < a->count && np < MAX_PATCHES; j++) {
                    char fpath[1024];
                    /* the per-index source: an explicit files[j], else <name>_<j>.bin|.png, else <name>/<j>.bin|.png */
                    static const char *exts[] = { ".bin", ".png", ".IM08", ".im08" };
                    int found = 0;
                    if (j < a->nfiles && a->files[j][0]) {
                        snprintf(fpath, sizeof fpath, "%s/%s", m->dir, a->files[j]);
                        found = is_file(fpath);
                    }
                    for (int e = 0; e < 4 && !found; e++) {
                        snprintf(fpath, sizeof fpath, "%s/%s_%d%s", m->dir, a->name, j, exts[e]);
                        if (is_file(fpath)) found = 1;
                    }
                    for (int e = 0; e < 4 && !found; e++) {
                        snprintf(fpath, sizeof fpath, "%s/%s/%d%s", m->dir, a->name, j, exts[e]);
                        if (is_file(fpath)) found = 1;
                    }
                    uint8_t *data = NULL;
                    size_t len = 0;
                    if (found) {
                        char why[128] = "";
                        data = load_override_bytes(fpath, a->type, &len, why, sizeof why);
                        if (!data) {
                            if (w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  [ALLOC FAILED] %s: %s — %s\n", m->id, a->name, why);
                            errors++;
                        }
                    } else {
                        data = (uint8_t *)strdup("");       /* a placeholder until the author drops the file in */
                        len = 0;
                    }
                    hwh_rf_patch_t *pp = &patches[np++];
                    memset(pp, 0, sizeof *pp);
                    memcpy(pp->type_code, a->type, 4);
                    pp->id = (int16_t)(next + j);
                    snprintf(pp->name, sizeof pp->name, "%s/%s%d", m->id, a->name, j);
                    pp->data = data;
                    pp->data_len = (uint32_t)len;
                    if (!alloc_json) alloc_json = fopen(alloc_path, "a");
                    if (alloc_json) fprintf(alloc_json, "{\"mod\":\"%s\",\"name\":\"%s\",\"index\":%d,\"container\":\"%s\",\"type\":\"%.4s\",\"id\":%d}\n",
                                            m->id, a->name, j, a->container, a->type, next + j);
                }
                if (w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  [ALLOC] %s: %d new %s %s in %s from #%d\n", m->id, a->count, a->type, a->name, a->container, next);
            }
        }
        if (np == 0) { if (has_rf) hwh_rf_close(&rf); free(patches); total_errors += errors; continue; }
        char out[1024];
        snprintf(out, sizeof out, "%s/%s", out_dir, containers[c]);
        int rc = hwh_rf_write_patched(has_base ? base : NULL, out, patches, np);
        if (has_rf) hwh_rf_close(&rf);
        for (int e = 0; e < np; e++) free((void *)patches[e].data);
        free(patches);
        if (rc != 0) {
            if (w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  [COMPOSE FAILED] %s\n", containers[c]);
            errors++;
            total_errors += errors;
            continue;
        }
        composed++;
        total_errors += errors;
        if (w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  [COMPOSED] %s: %d patch(es)%s\n", containers[c], np, has_base ? "" : " (new container)");
    }
    if (alloc_json) fclose(alloc_json);
    /* the mods' plays (a play pack's) land in the compose dir, where the engine resolves
     * them by bare name; lowest priority first, so a higher mod's play of the same name wins */
    for (int i = n - 1; i >= 0; i--) {
        static const char *subdirs[] = { "", "/plays", NULL };
        for (int s = 0; subdirs[s]; s++) {
            char pd[1024];
            snprintf(pd, sizeof pd, "%s%s", ordered[i].dir, subdirs[s]);
            DIR *dp = opendir(pd);
            if (!dp) continue;
            struct dirent *de;
            while ((de = readdir(dp)) != NULL) {
                size_t len = strlen(de->d_name);
                if (len < 4 || strcasecmp(de->d_name + len - 4, ".hhi")) continue;
                char in[1024], pout[1024];
                snprintf(in, sizeof in, "%s/%s", pd, de->d_name);
                uint8_t *text = NULL;
                size_t tl = 0;
                if (read_file(in, &text, &tl) != 0) continue;
                char *buf = NULL;
                int ne = 0;
                if (ordered[i].nrules) {
                    size_t cap2 = tl * 16 + 64;
                    buf = (char *)calloc(cap2, 1);
                    memcpy(buf, text, tl);
                    ne = hwh_mod_script_expand(buf, cap2, ordered[i].rules, ordered[i].nrules);
                }
                snprintf(pout, sizeof pout, "%s/%s", out_dir, de->d_name);
                if (buf) write_file(pout, buf, strlen(buf));
                else write_file(pout, text, tl);     /* byte for byte */
                if (w + 1 < cap) {
                    if (ne) w += (size_t)snprintf(report + w, cap - w, "  [SCRIPT] %s: %d guarded opcode(s) expanded in %s\n", ordered[i].id, ne, de->d_name);
                    else w += (size_t)snprintf(report + w, cap - w, "  [PLAY] %s ships %s\n", ordered[i].id, de->d_name);
                }
                free(buf);
                free(text);
            }
            closedir(dp);
        }
    }
    if (composed == 0 && w == 0 && w + 1 < cap) w += (size_t)snprintf(report + w, cap - w, "  (nothing to compose)\n");
    return total_errors ? -total_errors : composed;
}

/* ── guarded opcode expansion (category 14) ── */
int hwh_mod_script_expand(char *chunk, size_t cap, const hwh_mod_script_t *rules, int n) {
    int expanded = 0;
    char *p = chunk;
    while ((p = strstr(p, "<<")) != NULL) {
        char *close = strstr(p + 2, ">>");
        if (!close) break;
        /* parse integers inside */
        int args[16], na = 0;
        char inner[256];
        size_t il = (size_t)(close - (p + 2));
        if (il >= sizeof inner) { p = close + 2; continue; }
        memcpy(inner, p + 2, il); inner[il] = 0;
        for (char *tok = strtok(inner, " \t\r\n"); tok && na < 16; tok = strtok(NULL, " \t\r\n")) {
            char *end = NULL;
            long v = strtol(tok, &end, 10);
            if (end && *end == 0) args[na++] = (int)v;
            else { na = 0; break; }
        }
        /* the opcode leads; {i} in a template numbers the arguments after it */
        if (na < 1) { p = close + 2; continue; }
        int op = args[0];
        na--;
        memmove(args, args + 1, (size_t)na * sizeof(int));
        const hwh_mod_script_t *rule = NULL;
        for (int r = 0; r < n; r++) if (rules[r].op == op) rule = &rules[r];
        if (!rule) { p = close + 2; continue; }
        /* build the expansion */
        char out[4096];
        size_t ow = 0;
        int steps = rule->steps < 1 ? 1 : rule->steps;
        for (int s = 0; s < steps && ow + 1 < sizeof out; s++) {
            for (const char *t = rule->expand; *t && ow + 1 < sizeof out; t++) {
                if (*t == '{' && t[1]) {
                    char key = t[1];
                    const char *endc = strchr(t, '}');
                    if (!endc) break;
                    char num[32];
                    if (key >= '0' && key <= '9') {
                        int idx = key - '0';
                        snprintf(num, sizeof num, "%d", idx < na ? args[idx] : 0);
                    } else if (key == 'x' || key == 'y') {
                        /* interpolate between (x0,y0)={1},{2} and (x1,y1)={3},{4} across the steps */
                        int x0 = na > 1 ? args[1] : 0, y0 = na > 2 ? args[2] : 0;
                        int x1 = na > 3 ? args[3] : x0, y1 = na > 4 ? args[4] : y0;
                        int from = key == 'x' ? x0 : y0, to = key == 'x' ? x1 : y1;
                        int v = steps > 1 ? from + (to - from) * s / (steps - 1) : from;
                        snprintf(num, sizeof num, "%d", v);
                    } else {
                        num[0] = 0;
                    }
                    size_t nl = strlen(num);
                    if (ow + nl < sizeof out) { memcpy(out + ow, num, nl); ow += nl; }
                    t = endc;
                } else {
                    out[ow++] = *t;
                }
            }
            if (s + 1 < steps && ow + 1 < sizeof out) out[ow++] = ' ';
        }
        out[ow] = 0;
        /* splice */
        size_t before = (size_t)(p - chunk), after = strlen(close + 2);
        if (before + ow + after + 1 > cap) { p = close + 2; continue; }
        memmove(p + ow, close + 2, after + 1);
        memcpy(p, out, ow);
        expanded++;
        p += ow;
    }
    return expanded;
}

/* ── apply: the whole chain ── */
int hwh_mods_apply(const char *mods_dir, const char *const *enabled, int n_enabled,
                   const char *compose_dir, char *report, size_t cap) {
    const char *dirs[2] = { mods_dir, "mods" };
    hwh_mod_t *mods = NULL;
    int n = 0;
    if (hwh_mods_scan(dirs, 2, &mods, &n) < 0) n = 0;
    int problems = hwh_mods_check(mods, n, enabled, n_enabled, report, cap);
    /* the ordered, enabled mods (those that were found) */
    hwh_mod_t *ordered = n_enabled ? (hwh_mod_t *)calloc((size_t)n_enabled, sizeof(hwh_mod_t)) : NULL;
    int no = 0;
    for (int e = 0; e < n_enabled; e++) {
        int i = find_mod(mods, n, enabled[e]);
        if (i >= 0) ordered[no++] = mods[i];
    }
    size_t w = report ? strlen(report) : 0;
    hwh_vfs_clear_mounts();                   /* what an earlier apply mounted is gone */
    if (no > 0) {
        char sub[2048];
        sub[0] = 0;
        hwh_mods_compose(ordered, no, compose_dir, sub, sizeof sub);
        if (report && w + 1 < cap) strncat(report + w, sub, cap - w - 1);
        hwh_vfs_add_mount(compose_dir, 1000);
        for (int i = 0; i < no; i++) hwh_vfs_add_mount(ordered[i].dir, 100 - i);
    }
    free(ordered);
    free(mods);
    return problems;
}

/* ── boot: apply the enabled mods before the engine reads a single file ──
 * HWH_MODS_ENABLED = comma-separated ids in priority order (first = highest;
 * the Launcher's Mod Manager writes it from settings.json), HWH_MODS_DIR =
 * where mods live (default "mods"). Composes into <dir>/.compose and mounts
 * the layers; the report goes to stderr. Returns # problems. */
int hwh_mods_boot(void) {
    const char *list = getenv("HWH_MODS_ENABLED");
    if (!list || !*list) { hwh_vfs_clear_mounts(); return 0; }
    const char *dir = getenv("HWH_MODS_DIR");
    if (!dir || !*dir) dir = "mods";
    const char *ids[64];
    char buf[1024];
    snprintf(buf, sizeof buf, "%s", list);
    int n = 0;
    for (char *tok = strtok(buf, ","); tok && n < 64; tok = strtok(NULL, ",")) {
        while (*tok == ' ') tok++;
        char *e = tok + strlen(tok);
        while (e > tok && e[-1] == ' ') *--e = 0;
        if (*tok) ids[n++] = tok;
    }
    char compose[1024];
    snprintf(compose, sizeof compose, "%s/.compose", dir);
    static char report[8192];
    int problems = hwh_mods_apply(dir, ids, n, compose, report, sizeof report);
    fprintf(stderr, "[mods] %d enabled, %d problem(s)\n%s", n, problems, report);
    return problems;
}

/* ── play packs: the installed mod that ships a play (category 12) ── */
static int dir_ships_play(const char *dir, const char *leaf) {
    static const char *subdirs[] = { "", "/plays", NULL };
    for (int s = 0; subdirs[s]; s++) {
        char pd[1100];
        snprintf(pd, sizeof pd, "%s%s", dir, subdirs[s]);
        DIR *dp = opendir(pd);
        if (!dp) continue;
        struct dirent *de;
        int found = 0;
        while (!found && (de = readdir(dp)) != NULL) {
            size_t len = strlen(de->d_name);
            if (len > 4 && !strcasecmp(de->d_name + len - 4, ".hhi") && !strcasecmp(de->d_name, leaf)) found = 1;
        }
        closedir(dp);
        if (found) return 1;
    }
    return 0;
}

int hwh_mod_find_play(const char *mods_dir, const char *play_leaf, hwh_mod_t *m) {
    if (!mods_dir || !play_leaf || !*play_leaf) return 0;
    DIR *dp = opendir(mods_dir);
    if (!dp) return 0;
    struct dirent *de;
    int found = 0;
    while (!found && (de = readdir(dp)) != NULL) {
        char p[1200];
        snprintf(p, sizeof p, "%s/%s", mods_dir, de->d_name);
        if (de->d_name[0] == '.' || !is_dir(p)) continue;
        if (dir_ships_play(p, play_leaf) && hwh_mod_parse_manifest(p, m) == 0) found = 1;
    }
    closedir(dp);
    return found;
}

/* ── export: a play + its mods as one shareable .hwhmod ── */
int hwh_mods_export_bundle(const char *play_path, const hwh_mod_t *mods, int n, const char *out_path) {
    char tmp[1024];
    snprintf(tmp, sizeof tmp, "/tmp/hwh-bundle-%d", (int)getpid());
    run_cmd("rm -rf '%s'", tmp);
    mkdir_p(tmp);
    char mdir[1100];
    snprintf(mdir, sizeof mdir, "%s/mods", tmp);
    mkdir_p(mdir);
    FILE *bj = NULL;
    char bpath[1200];
    snprintf(bpath, sizeof bpath, "%s/bundle.json", tmp);
    bj = fopen(bpath, "w");
    if (!bj) return -1;
    fprintf(bj, "{\n  \"play\": \"%s\",\n  \"load_order\": [\n", play_path ? play_path : "");
    for (int i = 0; i < n; i++) {
        fprintf(bj, "    {\"id\": \"%s\", \"version\": \"%s\"}%s\n", mods[i].id, mods[i].version, i + 1 < n ? "," : "");
        char dst[1200];
        snprintf(dst, sizeof dst, "%s/%s", mdir, mods[i].id);
        copy_tree(mods[i].dir, dst);
    }
    fprintf(bj, "  ]\n}\n");
    fclose(bj);
    if (play_path && *play_path) {
        const char *base = strrchr(play_path, '/');
        char dst[1200];
        snprintf(dst, sizeof dst, "%s/%s", tmp, base ? base + 1 : play_path);
        copy_file(play_path, dst);
    }
    /* the bundle itself carries a manifest so it installs like any mod */
    char mp[1200];
    snprintf(mp, sizeof mp, "%s/mod.toml", tmp);
    FILE *mf = fopen(mp, "w");
    if (mf) {
        fprintf(mf, "id = \"bundle\"\nname = \"Play + Mods Bundle\"\nversion = \"1.0.0\"\n");
        fclose(mf);
    }
    char cmd[2400];
    snprintf(cmd, sizeof cmd, "ditto -c -k '%s' '%s' 2>/dev/null", tmp, out_path);
    int rc = run_cmd("%s", cmd);
    run_cmd("rm -rf '%s'", tmp);
    return rc == 0 ? 0 : -1;
}

/* ── self-test ── */
static int st_check(int cond, const char *what, int *fails) {
    if (!cond) { (*fails)++; fprintf(stderr, "[mods-test] FAIL %s\n", what); }
    else fprintf(stderr, "[mods-test] PASS %s\n", what);
    return cond;
}

static void st_write(const char *dir, const char *rel, const char *text) {
    char p[2048];
    snprintf(p, sizeof p, "%s/%s", dir, rel);
    char *slash = strrchr(p, '/');
    if (slash) { *slash = 0; mkdir_p(p); *slash = '/'; }
    write_file(p, text, strlen(text));
}
/* a little 8-bit mono WAV, for the audio importer */
static void st_write_wav(const char *path, int rate, int nsamples) {
    uint8_t *w = (uint8_t *)calloc(44 + (size_t)nsamples, 1);
    memcpy(w, "RIFF", 4);
    uint32_t sz = (uint32_t)(36 + nsamples);
    memcpy(w + 4, &sz, 4);
    memcpy(w + 8, "WAVEfmt ", 8);
    uint32_t sixteen = 16;
    memcpy(w + 16, &sixteen, 4);
    uint16_t one = 1;
    memcpy(w + 20, &one, 2);
    memcpy(w + 22, &one, 2);
    uint32_t r = (uint32_t)rate;
    memcpy(w + 24, &r, 4);
    memcpy(w + 28, &r, 4);
    memcpy(w + 32, &one, 2);
    uint16_t eight = 8;
    memcpy(w + 34, &eight, 2);
    memcpy(w + 36, "data", 4);
    uint32_t ns = (uint32_t)nsamples;
    memcpy(w + 40, &ns, 4);
    for (int i = 0; i < nsamples; i++) w[44 + i] = (uint8_t)(128 + (i % 50));
    write_file(path, w, 44 + (size_t)nsamples);
    free(w);
}

int hwh_mods_self_test(void) {
    int fails = 0;
    char root[1024];
    snprintf(root, sizeof root, "/tmp/hwh-mods-test-%d", (int)getpid());
    run_cmd("rm -rf '%s'", root);
    mkdir_p(root);
    char A[1100], B[1100], C[1100];
    snprintf(A, sizeof A, "%s/a", root);
    snprintf(B, sizeof B, "%s/b", root);
    snprintf(C, sizeof C, "%s/c", root);
    mkdir_p(A); mkdir_p(B); mkdir_p(C);

    /* mod A: TOML, depends on b, overrides MAIN.RF TEXT 9001, allocates 3 Im08, a camera-pan rule */
    st_write(A, "mod.toml",
        "id = \"a\"  # the first\n"
        "name = \"Mod A\"\n"
        "author = \"tester\"\n"
        "version = \"1.2.0\"\n"
        "min_engine_version = \"0.9.1\"\n"
        "priority = 50\n"
        "dependencies = [\"b\"]\n"
        "categories = [\"characters\", \"sfx#1\"]\n"
        "app_icon = \"icon.png\"\n"
        "[present]\n"
        "scaler = \"xbrz\"\n"
        "interp = \"optical_flow\"\n"
        "shader = \"crt_shadow\"\n"
        "fps = 60\n"
        "[[cursor]]\n"
        "kind = \"arrow\"\n"
        "file = \"cursors/arrow.png\"\n"
        "hotspot = [2, 3]\n"
        "[[override]]\n"
        "container = \"MAIN.RF\"\n"
        "type = \"TEXT\"\n"
        "id = 9001\n"
        "file = \"text9001.bin\"\n"
        "[[allocate]]\n"
        "container = \"MAIN.RF\"\n"
        "type = \"Im08\"\n"
        "count = 3\n"
        "name = \"hero\"\n"
        "[[script]]\n"
        "op = 21\n"
        "steps = 3\n"
        "expand = \"<< 3 {0} {x} {y} >>\"\n");
    st_write(A, "text9001.bin", "MOD-A TEXT 9001");
    st_write(A, "hero_0.bin", "HERO0");
    st_write(A, "hero_1.bin", "HERO1");
    st_write(A, "hero_2.bin", "HERO2");
    st_write(A, "plays/PAN.HHI", "Header: 110 100 100 5 0 11 1 0 0\r\nChunk: 0 << 7 1 >>Look! << 21 4 10 20 30 40 >> The end.\r\nMap: <<-1 1 0 4>>\r\n");
    /* mod B: JSON, overrides TEXT 9002 */
    st_write(B, "mod.json",
        "{\"id\":\"b\",\"name\":\"Mod B\",\"version\":\"0.9\",\"overrides\":[{\"container\":\"MAIN.RF\",\"type\":\"TEXT\",\"id\":9002,\"file\":\"b.bin\"},"
        "{\"container\":\"MAIN.RF\",\"type\":\"snd \",\"id\":9500,\"file\":\"beep.wav\"}]}\n");
    st_write(B, "b.bin", "MOD-B TEXT 9002");
    st_write(B, "plays/PACKED.HHI", "Header: 110 100 100 5 0 11 1 0 0\r\nChunk: 1 << 1 0 0 >>\r\n");
    { char wav[1200]; snprintf(wav, sizeof wav, "%s/beep.wav", B); st_write_wav(wav, 8000, 400); }
    /* mod C: TOML, conflicts with A on TEXT 9001, needs a missing mod */
    st_write(C, "mod.toml",
        "id = \"c\"\nname = \"Mod C\"\ndependencies = [\"ghost\"]\n[[override]]\ncontainer = \"MAIN.RF\"\ntype = \"TEXT\"\nid = 9001\nfile = \"c.bin\"\n");
    st_write(C, "c.bin", "MOD-C TEXT 9001");

    /* 1. scan */
    const char *dirs[1] = { root };
    hwh_mod_t *mods = NULL;
    int n = 0;
    hwh_mods_scan(dirs, 1, &mods, &n);
    st_check(n == 3, "scan finds 3 mods (2 TOML, 1 JSON)", &fails);
    int ia = -1, ib = -1;
    for (int i = 0; i < n; i++) { if (!strcmp(mods[i].id, "a")) ia = i; if (!strcmp(mods[i].id, "b")) ib = i; }
    if (ia >= 0) {
        hwh_mod_t *a = &mods[ia];
        st_check(!strcmp(a->name, "Mod A") && !strcmp(a->version, "1.2.0") && a->priority == 50, "TOML scalars (string, comment-strip)", &fails);
        st_check(a->ndeps == 1 && !strcmp(a->deps[0], "b"), "TOML dependencies array", &fails);
        st_check(a->ncats == 2 && !strcmp(a->categories[1], "sfx#1"), "TOML string array keeps # inside quotes", &fails);
        st_check(a->novr == 1 && a->ovr[0].id == 9001 && !strcmp(a->ovr[0].container, "MAIN.RF") && !strcmp(a->ovr[0].type, "TEXT"), "[[override]] table", &fails);
        st_check(a->nalloc == 1 && a->alloc[0].count == 3 && !strcmp(a->alloc[0].type, "Im08"), "[[allocate]] table", &fails);
        st_check(a->nrules == 1 && a->rules[0].op == 21 && a->rules[0].steps == 3 && !strcmp(a->rules[0].expand, "<< 3 {0} {x} {y} >>"), "[[script]] rule", &fails);
        st_check(a->has_present && !strcmp(a->present_scaler, "xbrz") && !strcmp(a->present_interp, "optical_flow") &&
                 !strcmp(a->present_shader, "crt_shadow") && a->present_fps == 60, "[present] preset table (category 13)", &fails);
        st_check(a->ncursors == 1 && !strcmp(a->cursors[0].kind, "arrow") && !strcmp(a->cursors[0].file, "cursors/arrow.png") &&
                 a->cursors[0].hot_x == 2 && a->cursors[0].hot_y == 3 && !strcmp(a->app_icon, "icon.png"), "[[cursor]] pack + app_icon (category 10)", &fails);
        st_check(a->nplays == 1, "a mod's shipped plays are counted (plays/PAN.HHI)", &fails);
    }
    if (ib >= 0)
        st_check(mods[ib].novr == 2 && mods[ib].ovr[0].id == 9002 && !strcmp(mods[ib].ovr[0].file, "b.bin") &&
                 mods[ib].ovr[1].id == 9500 && !strcmp(mods[ib].ovr[1].type, "snd "), "JSON manifest overrides[] (a TEXT and a WAV → snd)", &fails);

    /* 2. checks */
    char rep[4096];
    const char *en1[2] = { "a", "b" };
    st_check(hwh_mods_check(mods, n, en1, 2, rep, sizeof rep) == 0, "a+b: dependency satisfied, no conflicts", &fails);
    const char *en2[2] = { "a", "c" };
    st_check(hwh_mods_check(mods, n, en2, 2, rep, sizeof rep) == 3, "a+c: 1 missing dep + a's unmet dep + 1 conflict = 3 problems", &fails);
    st_check(strstr(rep, "[CONFLICT] MAIN.RF TEXT #9001: 'a' overrides 'c'") != NULL, "conflict report names container/type/id and both mods", &fails);
    st_check(strstr(rep, "[DEPENDENCY] 'c' needs 'ghost'") != NULL, "dependency report names the missing mod", &fails);

    /* 3. compose a+b over the real MAIN.RF */
    char comp[1100], crep[4096];
    snprintf(comp, sizeof comp, "%s/compose", root);
    hwh_mod_t ordered[2];
    ordered[0] = mods[ia]; ordered[1] = mods[ib];
    int nc = hwh_mods_compose(ordered, 2, comp, crep, sizeof crep);
    if (nc != 1) fprintf(stderr, "[mods-test] compose returned %d; report:\n%s\n", nc, crep);
    st_check(nc == 1, "compose: 1 container (MAIN.RF) written", &fails);
    char mrf[1200];
    snprintf(mrf, sizeof mrf, "%s/MAIN.RF", comp);
    hwh_rf_file_t rf;
    int ok = hwh_rf_open(mrf, &rf) == 0;
    st_check(ok, "composed MAIN.RF parses as a resource fork", &fails);
    if (ok) {
        const hwh_rf_entry_t *e1 = hwh_rf_find(&rf, "TEXT", 9001), *e2 = hwh_rf_find(&rf, "TEXT", 9002);
        st_check(e1 && e1->data_len == sizeof("MOD-A TEXT 9001") - 1 && !memcmp(rf.buf + e1->data_offset, "MOD-A TEXT 9001", sizeof("MOD-A TEXT 9001") - 1), "override: TEXT #9001 carries mod A's bytes", &fails);
        st_check(e2 && e2->data_len == sizeof("MOD-B TEXT 9002") - 1 && !memcmp(rf.buf + e2->data_offset, "MOD-B TEXT 9002", sizeof("MOD-B TEXT 9002") - 1), "override: TEXT #9002 carries mod B's bytes", &fails);
        const hwh_rf_entry_t *e0 = hwh_rf_find(&rf, "Im08", 0);
        int im08 = 0, maxid = 0;
        for (int i = 0; i < rf.count; i++) if (!memcmp(rf.entries[i].type_code, "Im08", 4)) { im08++; if (rf.entries[i].id > maxid) maxid = rf.entries[i].id; }
        (void)e0;
        int found_hero = 0;
        for (int j = 0; j < 3; j++) {
            char nm[64]; snprintf(nm, sizeof nm, "a/hero%d", j);
            for (int i = 0; i < rf.count; i++)
                if (!strcmp(rf.entries[i].name, nm) && !memcmp(rf.entries[i].type_code, "Im08", 4) &&
                    rf.entries[i].id > maxid - 3 && rf.entries[i].id <= maxid &&
                    !memcmp(rf.buf + rf.entries[i].data_offset, j == 0 ? "HERO0" : j == 1 ? "HERO1" : "HERO2", 5))
                    found_hero++;
        }
        st_check(found_hero == 3, "allocation: 3 new Im08 ids above the base maximum, named a/hero0..2, with their files' bytes", &fails);
        /* the base resources survived */
        const hwh_rf_entry_t *base_t = hwh_rf_find(&rf, "ROLE", 1);
        st_check(base_t != NULL && im08 >= 100, "base resources (ROLE #1, Im08 set) preserved in the composed container", &fails);
        hwh_rf_close(&rf);
    }
    char apath[1200]; snprintf(apath, sizeof apath, "%s/allocations.json", comp);
    uint8_t *aj_text = NULL; size_t aj_len = 0;
    st_check(read_file(apath, &aj_text, &aj_len) == 0 && strstr((char *)aj_text, "\"name\":\"hero\"") && strstr((char *)aj_text, "\"container\":\"MAIN.RF\""), "allocations.json records the namespace mapping", &fails);
    free(aj_text);
    /* 4. guarded opcode expansion */
    char pan[1200]; snprintf(pan, sizeof pan, "%s/PAN.HHI", comp);
    uint8_t *pt = NULL; size_t pl = 0;
    int have_pan = read_file(pan, &pt, &pl) == 0;
    st_check(have_pan && !strstr((char *)pt, "<< 21 ") && strstr((char *)pt, "<< 3 4 10 20 >>") && strstr((char *)pt, "<< 3 4 20 30 >>") && strstr((char *)pt, "<< 3 4 30 40 >>"),
             "guarded opcode: << 21 slot x0 y0 x1 y1 >> expands to 3 interpolated << 3 >> moves", &fails);
    st_check(have_pan && strstr((char *)pt, "<< 7 1 >>Look!") && strstr((char *)pt, " The end."), "guarded opcode: surrounding text and standard opcodes untouched", &fails);
    free(pt);
    /* 4b. the play pack: a mod without rules ships its play byte for byte; the compose dir is wiped first */
    char packed[1200]; snprintf(packed, sizeof packed, "%s/PACKED.HHI", comp);
    uint8_t *kt = NULL; size_t kl = 0;
    st_check(read_file(packed, &kt, &kl) == 0 && kl == strlen("Header: 110 100 100 5 0 11 1 0 0\r\nChunk: 1 << 1 0 0 >>\r\n") &&
             !memcmp(kt, "Header: 110 100 100 5 0 11 1 0 0\r\nChunk: 1 << 1 0 0 >>\r\n", kl), "play pack: plays/PACKED.HHI lands in the compose dir untouched", &fails);
    free(kt);
    st_write(comp, "STALE.RF", "stale");
    hwh_mods_compose(ordered, 2, comp, crep, sizeof crep);
    st_check(is_file(mrf) && is_file(packed), "re-compose rebuilds the compose dir", &fails);
    { char stale[1200]; snprintf(stale, sizeof stale, "%s/STALE.RF", comp);
      st_check(!is_file(stale), "a container an earlier compose left is gone (no stale layer above the base)", &fails); }
    /* 4c. WAV → snd: 8 kHz 8-bit becomes a 22,254 Hz mono snd */
    if (hwh_rf_open(mrf, &rf) == 0) {
        const hwh_rf_entry_t *es = hwh_rf_find(&rf, "snd ", 9500);
        hwh_snd_t s;
        int dec = es ? hwh_snd_decode(rf.buf + es->data_offset, es->data_len, &s) : -1;
        st_check(dec == 0 && s.sample_rate == 22254 && s.channels == 1, "audio import: a WAV override composes as a 22,254 Hz mono snd", &fails);
        if (dec == 0) hwh_snd_free(&s);
        hwh_rf_close(&rf);
    } else st_check(0, "composed MAIN.RF reopens", &fails);
    /* 4d. the checks as flags, and the pack of a play */
    hwh_mod_status_t st[8];
    const char *en2b[3] = { "a", "c", "zz" };
    int pst = hwh_mods_status(mods, n, en2b, 3, st, 8);
    st_check(pst == 4 && !strcmp(st[0].id, "a") && !strcmp(st[1].id, "c") && !strcmp(st[2].id, "zz"), "status: 4 problems (a+c's 3 and zz absent), in the enabled order", &fails);
    st_check((st[0].problems & (HWH_MOD_PROB_DEPENDENCY | HWH_MOD_PROB_CONFLICT)) == (HWH_MOD_PROB_DEPENDENCY | HWH_MOD_PROB_CONFLICT) &&
             !(st[0].problems & HWH_MOD_PROB_LOSES) && !(st[0].problems & HWH_MOD_PROB_MISSING), "status: 'a' needs 'b' and conflicts with 'c', and wins", &fails);
    st_check((st[1].problems & (HWH_MOD_PROB_DEPENDENCY | HWH_MOD_PROB_CONFLICT | HWH_MOD_PROB_LOSES)) == (HWH_MOD_PROB_DEPENDENCY | HWH_MOD_PROB_CONFLICT | HWH_MOD_PROB_LOSES),
             "status: 'c' needs 'ghost', conflicts with 'a', and loses to it", &fails);
    st_check(st[2].problems == HWH_MOD_PROB_MISSING, "status: 'zz' is enabled but not installed", &fails);
    hwh_mod_t pm;
    st_check(hwh_mod_find_play(root, "packed.hhi", &pm) == 1 && !strcmp(pm.id, "b") && pm.nplays == 1, "find_play: the mod shipping PACKED.HHI is 'b' (by any case)", &fails);
    st_check(hwh_mod_find_play(root, "nowhere.hhi", &pm) == 0, "find_play: an unshipped play has no pack", &fails);

    /* 5. archive install round-trip + export bundle */
    char arch[1200];
    snprintf(arch, sizeof arch, "%s/pack.hwhmod", root);
    run_cmd("ditto -c -k '%s' '%s'", B, arch);
    char inst[1200];
    char inst_manifest[2048];
    int inst_rc = hwh_mod_install_archive(arch, root, inst, sizeof inst);
    snprintf(inst_manifest, sizeof inst_manifest, "%s/mod.json", inst);
    st_check(is_file(arch) && inst_rc == 0 && is_file(inst_manifest), ".hwhmod (zip) installs into a mod folder", &fails);
    hwh_mod_t m;
    st_check(hwh_mod_parse_manifest(inst, &m) == 0 && !strcmp(m.id, "b"), "installed archive's manifest parses", &fails);
    char bundle[1200];
    snprintf(bundle, sizeof bundle, "%s/bundle.hwhmod", root);
    st_check(hwh_mods_export_bundle("bioclass.hhi", ordered, 2, bundle) == 0 && is_file(bundle) && hwh_mod_install_archive(bundle, root, inst, sizeof inst) == 0,
             "export: play + mods as one shareable .hwhmod that installs", &fails);
    char bj[2048];
    snprintf(bj, sizeof bj, "%s/bundle.json", inst);
    uint8_t *bt = NULL; size_t bl = 0;
    st_check(read_file(bj, &bt, &bl) == 0 && strstr((char *)bt, "\"id\": \"a\"") && strstr((char *)bt, "bioclass.hhi"), "bundle.json lists the play and load order", &fails);
    free(bt);
    /* 5b. a bundle's nested mods install beside it */
    char broot[1100], binst[1200];
    snprintf(broot, sizeof broot, "%s/binst", root);
    mkdir_p(broot);
    st_check(hwh_mod_install_archive(bundle, broot, binst, sizeof binst) == 0 && is_dir(binst), "bundle installs into a fresh mods folder", &fails);
    { char ba[1300], bb[1300], left[1300];
      snprintf(ba, sizeof ba, "%s/a/mod.toml", broot);
      snprintf(bb, sizeof bb, "%s/b/mod.json", broot);
      snprintf(left, sizeof left, "%s/mods/a", binst);
      st_check(is_file(ba) && is_file(bb) && !is_dir(left), "the mods a bundle carries become ordinary mods beside it", &fails); }
    /* 5c. an apply with nothing enabled clears the mounts */
    { extern int hwh_vfs_mount_count(void);
      const char *none[1] = { "" };
      hwh_mods_apply(root, none, 0, comp, rep, sizeof rep);
      st_check(hwh_vfs_mount_count() == 0, "apply with nothing enabled leaves no mount (the authentic game)", &fails); }

    /* 6. the whole chain mounts the composed layer above the base */
    const char *en3[2] = { "a", "b" };
    int probs = hwh_mods_apply(root, en3, 2, comp, rep, sizeof rep);
    st_check(probs == 0 && strstr(rep, "[COMPOSED] MAIN.RF") != NULL, "apply: scan → order → check → compose → mount, 0 problems", &fails);
    run_cmd("rm -rf '%s'", root);
    if (fails == 0) fprintf(stderr, "[mods-test] ALL PASS\n");
    return fails;
}
