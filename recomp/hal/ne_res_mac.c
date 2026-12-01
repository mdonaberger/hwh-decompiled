/* ne_res_mac.c — macOS HAL: the NE modules' resources.
 *
 * The engine asks for a resource by name or number (LoadMenu's "MenuBar",
 * LoadString's table, a bitmap); in the original the loader finds it in the
 * module's NE file. Here the same file is read: the resource table's type
 * blocks, each with its name entries and their place in the file.
 * law: pcrecomp runtime/win16/host/ne_resources.c:73 parse_ne. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <ctype.h>

#define HWH_GAME_DIR "work/hostbuild/game"
#define MAXMODULE 8

static uint16_t rd16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }

struct nmod { char file[64]; uint8_t *data; long size; uint32_t res_base; int loaded; };
static struct nmod g_mod[MAXMODULE];
static int g_nmod;

static struct nmod *module(const char *file) {
    for (int k = 0; k < g_nmod; k++)
        if (!strcmp(g_mod[k].file, file)) return g_mod[k].loaded ? &g_mod[k] : NULL;
    if (g_nmod >= MAXMODULE) return NULL;
    struct nmod *m = &g_mod[g_nmod++];
    snprintf(m->file, sizeof m->file, "%s", file);
    char path[512];
    snprintf(path, sizeof path, "%s/%s", HWH_GAME_DIR, file);
    FILE *f = fopen(path, "rb");
    if (!f) return NULL;
    fseek(f, 0, SEEK_END);
    m->size = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (m->size < 0x40) { fclose(f); return NULL; }
    m->data = malloc((size_t)m->size);
    if (!m->data || fread(m->data, 1, (size_t)m->size, f) != (size_t)m->size) { fclose(f); free(m->data); m->data = NULL; return NULL; }
    fclose(f);
    uint32_t e = rd16(m->data + 0x3C);
    if (e + 64 > (uint32_t)m->size || m->data[e] != 'N' || m->data[e + 1] != 'E') return NULL;
    m->res_base = 0;
    uint16_t res_off = rd16(m->data + e + 36);
    if (res_off) m->res_base = e + res_off;
    m->loaded = 1;
    return m;
}

/* A raw NE type or name value: the high bit set is a number, otherwise an
 * offset into the resource table of a length-prefixed name. */
static int resolve(uint8_t *d, long size, uint32_t res_base, uint16_t val, char *out, int outsz) {
    out[0] = 0;
    if (val & 0x8000) return val & 0x7FFF;
    uint32_t o = res_base + val;
    if (o < (uint32_t)size) {
        int n = d[o], i = 0;
        for (; i < n && i < outsz - 1 && (o + 1 + i) < (uint32_t)size; i++) out[i] = (char)d[o + 1 + i];
        out[i] = 0;
    }
    return -1;
}
static int ieq(const char *a, const char *b) {
    for (; *a && *b; a++, b++) if (toupper((unsigned char)*a) != toupper((unsigned char)*b)) return 0;
    return !*a && !*b;
}

/* One pass of the resource table: the entry of integer `type` named `name`,
 * or numbered `ordinal` when name is NULL. Data offsets count from the
 * file's start, in the table's alignment units. */
static int table_find(struct nmod *m, int type, const char *name, int ordinal, uint8_t **out, uint32_t *len) {
    uint8_t *d = m->data;
    uint32_t align = rd16(d + m->res_base), p = m->res_base + 2;
    while (p + 8 <= (uint32_t)m->size) {
        uint16_t tid = rd16(d + p);
        if (!tid) break;
        uint16_t cnt = rd16(d + p + 2);
        char tname[64];
        int tint = resolve(d, m->size, m->res_base, tid, tname, sizeof tname);
        p += 8;
        if (tint == type) {
            for (int i = 0; i < cnt && p + 12 <= (uint32_t)m->size; i++, p += 12) {
                char nstr[64];
                int nint = resolve(d, m->size, m->res_base, rd16(d + p + 6), nstr, sizeof nstr);
                if ((name && nint < 0 && ieq(nstr, name)) || (!name && nint == ordinal)) {
                    uint32_t off = (uint32_t)rd16(d + p) << align;
                    uint32_t n = (uint32_t)rd16(d + p + 2) << align;
                    if (off >= (uint32_t)m->size) return 0;
                    if (off + n > (uint32_t)m->size) n = (uint32_t)m->size - off;
                    *out = d + off;
                    *len = n;
                    return 1;
                }
            }
        } else p += (uint32_t)cnt * 12;
    }
    return 0;
}

/* RT_NAMETABLE (15): Windows 3.0's map from the names a program asks by to
 * the integer type and id its resources were filed under. Entries are
 * [cb: the entry's whole length][type: an integer][id: 0x8000|n][a flag
 * byte][the name], a length of 0 ending it — so HH16's "MENUBAR" is its
 * menu #1, "ABORTPRT" its dialog #1, "MENUBARACCEL" its accelerator table. */
static int by_name_table(struct nmod *m, const char *name, int *type, int *ordinal) {
    uint8_t *t = NULL;
    uint32_t len = 0;
    if (!table_find(m, 15, NULL, 1, &t, &len)) return 0;
    uint32_t p = 0;
    while (p + 2 <= len) {
        uint32_t cb = rd16(t + p);
        if (!cb || p + cb > len || cb < 8) break;
        uint32_t q = p + 7;                         /* past cb, type, id and the flag byte: the name */
        if (q < p + cb && ieq((const char *)(t + q), name)) {
            *type = rd16(t + p + 2);
            *ordinal = rd16(t + p + 4) & 0x7FFF;
            return 1;
        }
        p += cb;
    }
    return 0;
}

/* The resource `type` (an integer type, RT_MENU = 4) named `name`, or
 * numbered `ordinal` when name is NULL, of the module file `file`
 * ("HH16.EXE"): its bytes and length, or 0. A name no entry carries is
 * looked up in the module's name table. The length is the table's, in the
 * file's alignment units — the resource may end sooner. */
int hwh_ne_resource(const char *file, int type, const char *name, int ordinal, uint8_t **out, uint32_t *len) {
    struct nmod *m = module(file);
    if (!m || !m->res_base) return 0;
    if (table_find(m, type, name, ordinal, out, len)) return 1;
    return name && by_name_table(m, name, &type, &ordinal) && table_find(m, type, NULL, ordinal, out, len);
}

/* A cursor asked for by its name (LoadCursor(hInstance, "dragCursor")): the
 * name table maps the name to a group cursor's ordinal (RT_GROUP_CURSOR
 * 12), and a group lists its cursors' ids after its six-byte header —
 * width, height and id, six bytes each. HH16's two groups carry the header
 * and no entries (the two cursors are filed as 1 and 2 under groups 1 and 2
 * [VERIFY: the pairing is the files' own order]), so a group with no entry
 * stands for the cursor of its own number. The answer is the RT_CURSOR (1). */
int hwh_ne_cursor(const char *file, const char *name, uint8_t **out, uint32_t *len) {
    struct nmod *m = module(file);
    int type = 0, ordinal = 0;
    if (!m || !m->res_base) return 0;
    if (table_find(m, 1, name, 0, out, len)) return 1;      /* a cursor filed under the name itself */
    if (!by_name_table(m, name, &type, &ordinal)) return 0;
    int cid = ordinal;
    uint8_t *grp; uint32_t glen;
    if (table_find(m, type, NULL, ordinal, &grp, &glen) && glen >= 8) {
        uint16_t count = rd16(grp + 4);
        for (uint16_t k = 0; k < count && 6 + 6 * (uint32_t)k + 6 <= glen; k++) {
            uint16_t id = rd16(grp + 6 + 6 * k + 4);
            if (id) { cid = id; break; }
        }
    }
    return table_find(m, 1, NULL, cid, out, len);
}
