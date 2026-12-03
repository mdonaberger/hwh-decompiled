/* rf_assets.c — Mac Resource Fork (.RF), Im08, snd, clut, PackBits, Mac Roman,
 * and .wmo movie codecs (R-06 Asset Explorer & R-10 Mod VFS). */
#include "rf_assets.h"

#include <ctype.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint16_t rd16be(const uint8_t *p) { return (uint16_t)((p[0] << 8) | p[1]); }
static int16_t  rdi16be(const uint8_t *p) { return (int16_t)rd16be(p); }
static uint32_t rd32be(const uint8_t *p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
}
static uint32_t rd32le(const uint8_t *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}
static uint16_t rd16le(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }

static void wr16be(uint8_t *p, uint16_t v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
static void wr32be(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)(v >> 24); p[1] = (uint8_t)(v >> 16); p[2] = (uint8_t)(v >> 8); p[3] = (uint8_t)v;
}
static void wr16le(uint8_t *p, uint16_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }
static void wr32le(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24);
}

/* ── Mac Roman <-> UTF-8 ── */
static const uint16_t kMacRomanHi[128] = {
    0x00C4,0x00C5,0x00C7,0x00C9,0x00D1,0x00D6,0x00DC,0x00E1,
    0x00E0,0x00E2,0x00E4,0x00E3,0x00E5,0x00E7,0x00E9,0x00E8,
    0x00EA,0x00EB,0x00ED,0x00EC,0x00EE,0x00EF,0x00F1,0x00F3,
    0x00F2,0x00F4,0x00F6,0x00F5,0x00FA,0x00F9,0x00FB,0x00FC,
    0x2020,0x00B0,0x00A2,0x00A3,0x00A7,0x2022,0x00B6,0x00DF,
    0x00AE,0x00A9,0x2122,0x00B4,0x00A8,0x2260,0x00C6,0x00D8,
    0x221E,0x00B1,0x2264,0x2265,0x00A5,0x00B5,0x2202,0x2211,
    0x220F,0x03C0,0x222B,0x00AA,0x00BA,0x03A9,0x00E6,0x00F8,
    0x00BF,0x00A1,0x00AC,0x221A,0x0192,0x2248,0x2206,0x00AB,
    0x00BB,0x2026,0x00A0,0x00C0,0x00C3,0x00D5,0x0152,0x0153,
    0x2013,0x2014,0x201C,0x201D,0x2018,0x2019,0x00F7,0x25CA,
    0x00FF,0x0178,0x2044,0x20AC,0x2039,0x203A,0xFB01,0xFB02,
    0x2021,0x00B7,0x201A,0x201E,0x2030,0x00C2,0x00CA,0x00C1,
    0x00CB,0x00C8,0x00CD,0x00CE,0x00CF,0x00CC,0x00D3,0x00D4,
    0xF8FF,0x00D2,0x00DA,0x00DB,0x00D9,0x0131,0x02C6,0x02DC,
    0x00AF,0x02D8,0x02D9,0x02DA,0x00B8,0x02DD,0x02DB,0x02C7,
};

size_t hwh_mac_roman_to_utf8(const uint8_t *src, size_t len, char *dst, size_t dst_cap) {
    if (!dst || dst_cap == 0) return 0;
    size_t w = 0;
    for (size_t i = 0; i < len && w + 4 < dst_cap; i++) {
        uint8_t b = src[i];
        if (b == '\r') { dst[w++] = '\n'; continue; }
        uint32_t cp = b < 0x80 ? b : kMacRomanHi[b - 0x80];
        if (cp < 0x80) {
            dst[w++] = (char)cp;
        } else if (cp < 0x800) {
            dst[w++] = (char)(0xC0 | (cp >> 6));
            dst[w++] = (char)(0x80 | (cp & 0x3F));
        } else {
            dst[w++] = (char)(0xE0 | (cp >> 12));
            dst[w++] = (char)(0x80 | ((cp >> 6) & 0x3F));
            dst[w++] = (char)(0x80 | (cp & 0x3F));
        }
    }
    dst[w] = 0;
    return w;
}

size_t hwh_utf8_to_mac_roman(const char *src, uint8_t *dst, size_t dst_cap) {
    if (!src || !dst || dst_cap == 0) return 0;
    size_t w = 0;
    const uint8_t *p = (const uint8_t *)src;
    while (*p && w < dst_cap) {
        uint32_t cp = 0;
        if (*p < 0x80) {
            cp = *p++;
            if (cp == '\n') cp = '\r';
            dst[w++] = (uint8_t)cp;
            continue;
        } else if ((*p & 0xE0) == 0xC0 && p[1]) {
            cp = ((p[0] & 0x1F) << 6) | (p[1] & 0x3F);
            p += 2;
        } else if ((*p & 0xF0) == 0xE0 && p[1] && p[2]) {
            cp = ((p[0] & 0x0F) << 12) | ((p[1] & 0x3F) << 6) | (p[2] & 0x3F);
            p += 3;
        } else {
            p++;
            continue;
        }
        uint8_t out = '?';
        for (int k = 0; k < 128; k++) {
            if (kMacRomanHi[k] == cp) { out = (uint8_t)(0x80 + k); break; }
        }
        dst[w++] = out;
    }
    return w;
}

/* ── Mac Resource Fork (.RF) parser ── */
int hwh_rf_open(const char *path, hwh_rf_file_t *out) {
    memset(out, 0, sizeof *out);
    FILE *f = fopen(path, "rb");
    if (!f) return -1;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 256) { fclose(f); return -2; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf || fread(buf, 1, (size_t)sz, f) != (size_t)sz) {
        free(buf); fclose(f); return -3;
    }
    fclose(f);

    uint32_t data_off = rd32be(buf + 0);
    uint32_t map_off  = rd32be(buf + 4);
    if (map_off == 0 || map_off + 28 > (uint32_t)sz) { free(buf); return -4; }

    const uint8_t *rmap = buf + map_off;
    size_t rmap_len = (size_t)sz - map_off;
    uint16_t tlo = rd16be(rmap + 24);
    uint16_t nlo = rd16be(rmap + 26);
    if ((size_t)tlo + 2 > rmap_len) { free(buf); return -5; }

    int num_types = (int)rd16be(rmap + tlo) + 1;
    int cap = 256, count = 0;
    hwh_rf_entry_t *entries = (hwh_rf_entry_t *)calloc((size_t)cap, sizeof *entries);
    if (!entries) { free(buf); return -6; }

    for (int i = 0; i < num_types; i++) {
        size_t eoff = (size_t)tlo + 2 + (size_t)i * 8;
        if (eoff + 8 > rmap_len) break;
        char tcode[5];
        memcpy(tcode, rmap + eoff, 4);
        tcode[4] = 0;
        int nres = (int)rd16be(rmap + eoff + 4) + 1;
        size_t ref_start = (size_t)tlo + rd16be(rmap + eoff + 6);
        for (int r = 0; r < nres; r++) {
            size_t roff = ref_start + (size_t)r * 12;
            if (roff + 12 > rmap_len) break;
            if (count >= cap) {
                cap *= 2;
                hwh_rf_entry_t *ne = (hwh_rf_entry_t *)realloc(entries, (size_t)cap * sizeof *entries);
                if (!ne) break;
                entries = ne;
            }
            hwh_rf_entry_t *e = &entries[count++];
            memset(e, 0, sizeof *e);
            memcpy(e->type_code, tcode, 5);
            e->id = rdi16be(rmap + roff);
            uint16_t name_off = rd16be(rmap + roff + 2);
            uint32_t rdo = ((uint32_t)rmap[roff + 5] << 16) | rd16be(rmap + roff + 6);
            if (name_off != 0xFFFF && (size_t)nlo + name_off < rmap_len) {
                size_t nabs = (size_t)nlo + name_off;
                uint8_t nlen = rmap[nabs];
                if (nabs + 1 + nlen > rmap_len) nlen = (uint8_t)(rmap_len - nabs - 1);
                hwh_mac_roman_to_utf8(rmap + nabs + 1, nlen, e->name, sizeof e->name);
            } else {
                snprintf(e->name, sizeof e->name, "%d", (int)e->id);
            }
            uint32_t abs_off = data_off + rdo;
            if (abs_off + 4 <= (uint32_t)sz) {
                uint32_t plen = rd32be(buf + abs_off);
                e->data_offset = abs_off + 4;
                e->data_len = (e->data_offset + plen <= (uint32_t)sz) ? plen : (uint32_t)sz - e->data_offset;
            }
        }
    }
    snprintf(out->path, sizeof out->path, "%s", path);
    out->buf = buf;
    out->size = (size_t)sz;
    out->entries = entries;
    out->count = count;
    return 0;
}

void hwh_rf_close(hwh_rf_file_t *rf) {
    if (!rf) return;
    free(rf->buf);
    free(rf->entries);
    memset(rf, 0, sizeof *rf);
}

const hwh_rf_entry_t *hwh_rf_find(const hwh_rf_file_t *rf, const char *type4, int16_t id) {
    if (!rf || !type4) return NULL;
    for (int i = 0; i < rf->count; i++) {
        if (rf->entries[i].id == id && memcmp(rf->entries[i].type_code, type4, 4) == 0)
            return &rf->entries[i];
    }
    return NULL;
}

/* Rebuild a valid big-endian Mac Resource Fork with patches applied */
int hwh_rf_write_patched(const char *src_path, const char *dst_path,
                         const hwh_rf_patch_t *patches, int npatches) {
    hwh_rf_file_t rf;
    int has_src = (src_path && hwh_rf_open(src_path, &rf) == 0);
    if (!has_src) memset(&rf, 0, sizeof rf);

    typedef struct {
        char type[4];
        int16_t id;
        char name[128];
        const uint8_t *data;
        uint32_t len;
        uint32_t rel_data_off;
        uint16_t name_off;
    } item_t;

    int cap = rf.count + npatches + 16;
    item_t *items = (item_t *)calloc((size_t)cap, sizeof *items);
    int nitems = 0;

    for (int i = 0; i < rf.count; i++) {
        item_t *it = &items[nitems++];
        memcpy(it->type, rf.entries[i].type_code, 4);
        it->id = rf.entries[i].id;
        snprintf(it->name, sizeof it->name, "%s", rf.entries[i].name);
        it->data = rf.buf + rf.entries[i].data_offset;
        it->len = rf.entries[i].data_len;
    }
    for (int p = 0; p < npatches; p++) {
        int replaced = 0;
        for (int i = 0; i < nitems; i++) {
            if (items[i].id == patches[p].id && memcmp(items[i].type, patches[p].type_code, 4) == 0) {
                items[i].data = patches[p].data;
                items[i].len = patches[p].data_len;
                if (patches[p].name[0]) snprintf(items[i].name, sizeof items[i].name, "%s", patches[p].name);
                replaced = 1;
                break;
            }
        }
        if (!replaced && nitems < cap) {
            item_t *it = &items[nitems++];
            memcpy(it->type, patches[p].type_code, 4);
            it->id = patches[p].id;
            snprintf(it->name, sizeof it->name, "%s", patches[p].name);
            it->data = patches[p].data;
            it->len = patches[p].data_len;
        }
    }

    /* Group unique 4-char types */
    char types[128][4];
    int type_counts[128];
    int ntypes = 0;
    for (int i = 0; i < nitems; i++) {
        int found = -1;
        for (int t = 0; t < ntypes; t++)
            if (memcmp(types[t], items[i].type, 4) == 0) { found = t; break; }
        if (found < 0 && ntypes < 128) {
            memcpy(types[ntypes], items[i].type, 4);
            type_counts[ntypes] = 1;
            ntypes++;
        } else if (found >= 0) {
            type_counts[found]++;
        }
    }

    /* Compute data section size & offsets */
    uint32_t data_len = 0;
    for (int i = 0; i < nitems; i++) {
        items[i].rel_data_off = data_len;
        data_len += 4 + items[i].len;
    }

    /* Build name list */
    size_t name_cap = 4096 + (size_t)nitems * 130;
    uint8_t *name_buf = (uint8_t *)malloc(name_cap);
    size_t name_len = 0;
    for (int i = 0; i < nitems; i++) {
        char id_str[16];
        snprintf(id_str, sizeof id_str, "%d", (int)items[i].id);
        if (!items[i].name[0] || strcmp(items[i].name, id_str) == 0) {
            items[i].name_off = 0xFFFF;
        } else {
            uint8_t mr[128];
            size_t mlen = hwh_utf8_to_mac_roman(items[i].name, mr, sizeof mr);
            if (mlen > 255) mlen = 255;
            if (name_len + 1 + mlen < 0xFFFE && name_len + 1 + mlen < name_cap) {
                items[i].name_off = (uint16_t)name_len;
                name_buf[name_len++] = (uint8_t)mlen;
                memcpy(name_buf + name_len, mr, mlen);
                name_len += mlen;
            } else {
                items[i].name_off = 0xFFFF;
            }
        }
    }

    uint32_t data_off = 256;
    uint32_t map_off = data_off + data_len;
    uint16_t type_list_off = 28;
    size_t type_list_size = 2 + (size_t)ntypes * 8;
    size_t ref_list_size = (size_t)nitems * 12;
    uint16_t name_list_off = (uint16_t)(type_list_off + type_list_size + ref_list_size);
    uint32_t map_len = (uint32_t)(name_list_off + name_len);

    FILE *f = fopen(dst_path, "wb");
    if (!f) { free(name_buf); free(items); if (has_src) hwh_rf_close(&rf); return -1; }

    /* 256-byte header */
    uint8_t hdr[256];
    memset(hdr, 0, sizeof hdr);
    wr32be(hdr + 0, data_off);
    wr32be(hdr + 4, map_off);
    wr32be(hdr + 8, data_len);
    wr32be(hdr + 12, map_len);
    fwrite(hdr, 1, 256, f);

    /* Data section */
    for (int i = 0; i < nitems; i++) {
        uint8_t lb[4];
        wr32be(lb, items[i].len);
        fwrite(lb, 1, 4, f);
        if (items[i].len) fwrite(items[i].data, 1, items[i].len, f);
    }

    /* Map header (28 bytes) */
    uint8_t mhdr[28];
    memset(mhdr, 0, sizeof mhdr);
    memcpy(mhdr, hdr, 16);
    wr16be(mhdr + 24, type_list_off);
    wr16be(mhdr + 26, name_list_off);
    fwrite(mhdr, 1, 28, f);

    /* Type list */
    uint8_t tc_cnt[2];
    wr16be(tc_cnt, (uint16_t)(ntypes > 0 ? ntypes - 1 : 0xFFFF));
    fwrite(tc_cnt, 1, 2, f);
    uint16_t cur_ref_off = (uint16_t)type_list_size;
    for (int t = 0; t < ntypes; t++) {
        uint8_t te[8];
        memcpy(te, types[t], 4);
        wr16be(te + 4, (uint16_t)(type_counts[t] - 1));
        wr16be(te + 6, cur_ref_off);
        fwrite(te, 1, 8, f);
        cur_ref_off += (uint16_t)(type_counts[t] * 12);
    }

    /* Ref lists grouped by type */
    for (int t = 0; t < ntypes; t++) {
        for (int i = 0; i < nitems; i++) {
            if (memcmp(items[i].type, types[t], 4) != 0) continue;
            uint8_t re[12];
            memset(re, 0, sizeof re);
            wr16be(re + 0, (uint16_t)items[i].id);
            wr16be(re + 2, items[i].name_off);
            re[4] = 0;
            re[5] = (uint8_t)((items[i].rel_data_off >> 16) & 0xFF);
            wr16be(re + 6, (uint16_t)(items[i].rel_data_off & 0xFFFF));
            fwrite(re, 1, 12, f);
        }
    }

    /* Name list */
    if (name_len) fwrite(name_buf, 1, name_len, f);

    fclose(f);
    free(name_buf);
    free(items);
    if (has_src) hwh_rf_close(&rf);
    return 0;
}

/* ── Palette (clut 999 + FUN_10f8_05e4 realization) ── */
int hwh_rf_load_clut(const char *rf_path, int16_t clut_id, hwh_rgb_t out_pal[256]) {
    hwh_rf_file_t rf;
    if (hwh_rf_open(rf_path, &rf) != 0) return -1;
    const hwh_rf_entry_t *e = hwh_rf_find(&rf, "clut", clut_id);
    if (!e || e->data_len < 8) { hwh_rf_close(&rf); return -2; }
    const uint8_t *d = rf.buf + e->data_offset;
    int count = (int)rd16be(d + 6) + 1;
    memset(out_pal, 0, 256 * sizeof(hwh_rgb_t));
    for (int i = 0; i < count && i < 256; i++) {
        size_t off = 8 + (size_t)i * 8;
        if (off + 8 > e->data_len) break;
        out_pal[i].r = (uint8_t)(rd16be(d + off + 2) >> 8);
        out_pal[i].g = (uint8_t)(rd16be(d + off + 4) >> 8);
        out_pal[i].b = (uint8_t)(rd16be(d + off + 6) >> 8);
    }
    hwh_rf_close(&rf);
    return 0;
}

static int manhattan(hwh_rgb_t a, hwh_rgb_t b) {
    return abs((int)a.r - (int)b.r) + abs((int)a.g - (int)b.g) + abs((int)a.b - (int)b.b);
}

void hwh_palette_realize(const hwh_rgb_t raw_clut[256], hwh_rgb_t out_realized[256]) {
    static const struct { int slot; hwh_rgb_t c; } targets[18] = {
        { 1, {191, 0, 0}},   { 2, {0, 191, 0}},   { 3, {191, 191, 0}},
        { 4, {0, 0, 191}},   { 5, {191, 0, 191}}, { 6, {0, 191, 191}},
        { 7, {192, 192, 192}}, { 8, {192, 220, 192}}, { 9, {164, 200, 240}},
        {246, {255, 251, 240}}, {247, {160, 160, 164}}, {248, {128, 128, 128}},
        {249, {255, 0, 0}},  {250, {0, 255, 0}},  {251, {255, 255, 0}},
        {252, {0, 0, 255}},  {253, {255, 0, 255}}, {254, {0, 255, 255}},
    };
    memcpy(out_realized, raw_clut, 256 * sizeof(hwh_rgb_t));
    uint8_t used[256] = {0};
    for (int t = 0; t < 18; t++) {
        int slot = targets[t].slot, best = -1, best_d = 999999;
        for (int idx = 1; idx < 255; idx++) {
            if (used[idx] || idx == slot) continue;
            int d = manhattan(out_realized[idx], targets[t].c);
            if (d < best_d) { best_d = d; best = idx; }
        }
        if (best >= 0 && best != slot) {
            hwh_rgb_t tmp = out_realized[slot];
            out_realized[slot] = out_realized[best];
            out_realized[best] = tmp;
            used[slot] = 1;
        }
    }
    out_realized[255] = (hwh_rgb_t){0, 0, 0};
}

int hwh_rf_master_palette(hwh_rgb_t out_realized[256]) {
    static const char *cands[] = {
        "iso_extract/MAIN.RF", "iso_extract/main.rf",
        "extracted/MAIN.RF", "../iso_extract/MAIN.RF", NULL
    };
    hwh_rgb_t raw[256];
    for (int i = 0; cands[i]; i++) {
        if (hwh_rf_load_clut(cands[i], 999, raw) == 0) {
            hwh_palette_realize(raw, out_realized);
            return 0;
        }
    }
    for (int i = 0; i < 256; i++)
        out_realized[i] = (hwh_rgb_t){(uint8_t)i, (uint8_t)i, (uint8_t)i};
    return -1;
}

/* ── PackBits ── */
size_t hwh_packbits_decompress(const uint8_t *src, size_t src_len,
                               uint8_t *dst, size_t dst_cap) {
    size_t i = 0, o = 0;
    while (i < src_len && o < dst_cap) {
        int8_t flag = (int8_t)src[i++];
        if (flag >= 0) {
            size_t n = (size_t)flag + 1;
            if (i + n > src_len) n = src_len - i;
            if (o + n > dst_cap) n = dst_cap - o;
            memcpy(dst + o, src + i, n);
            i += n; o += n;
        } else if (flag > -128) {
            size_t n = (size_t)(257 - (uint8_t)flag);
            if (i >= src_len) break;
            uint8_t v = src[i++];
            if (o + n > dst_cap) n = dst_cap - o;
            memset(dst + o, v, n);
            o += n;
        } else {
            break;
        }
    }
    return o;
}

uint8_t *hwh_packbits_compress(const uint8_t *src, size_t src_len, size_t *out_len) {
    uint8_t *out = (uint8_t *)malloc(src_len * 2 + 16);
    if (!out) return NULL;
    size_t i = 0, o = 0;
    while (i < src_len) {
        /* Check repeat run of >= 3 identical bytes */
        size_t run = 1;
        while (i + run < src_len && run < 128 && src[i + run] == src[i]) run++;
        if (run >= 3) {
            out[o++] = (uint8_t)(257 - run);
            out[o++] = src[i];
            i += run;
        } else {
            size_t lit_start = i;
            size_t lit = 0;
            while (i < src_len && lit < 128) {
                size_t r = 1;
                while (i + r < src_len && r < 3 && src[i + r] == src[i]) r++;
                if (r >= 3) break;
                i++; lit++;
            }
            out[o++] = (uint8_t)(lit - 1);
            memcpy(out + o, src + lit_start, lit);
            o += lit;
        }
    }
    *out_len = o;
    return out;
}

/* ── Im08 decode & encode ── */
int hwh_im08_decode(const uint8_t *data, size_t len, const hwh_rgb_t pal[256], hwh_im08_t *out) {
    memset(out, 0, sizeof *out);
    if (!data || len < 44) return -1;
    if (rd32be(data + 8) != 0x00000101u) return -2;
    int16_t ay = rdi16be(data + 0);
    int16_t ax = rdi16be(data + 2);
    int h = rdi16be(data + 4);
    int w = rdi16be(data + 6);
    if (w <= 0 || h <= 0 || w > 4096 || h > 4096) return -3;
    uint32_t c1_off = rd32le(data + 12);
    uint32_t c1_sz  = rd32le(data + 32);
    if (c1_off + c1_sz > len) return -4;

    size_t rb = ((size_t)w + 3u) & ~3u;
    uint8_t *raw = (uint8_t *)calloc((size_t)h * rb, 1);
    if (!raw) return -5;
    hwh_packbits_decompress(data + c1_off, c1_sz, raw, (size_t)h * rb);

    uint8_t *idx = (uint8_t *)malloc((size_t)w * (size_t)h);
    uint8_t *rgba = (uint8_t *)malloc((size_t)w * (size_t)h * 4);
    if (!idx || !rgba) { free(raw); free(idx); free(rgba); return -6; }

    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            uint8_t v = raw[(size_t)y * rb + (size_t)x];
            uint8_t mapped = (v == 0) ? 255 : v;
            idx[(size_t)y * (size_t)w + (size_t)x] = mapped;
            uint8_t *px = rgba + ((size_t)y * (size_t)w + (size_t)x) * 4;
            if (v == 255) {
                px[0] = px[1] = px[2] = px[3] = 0;
            } else {
                hwh_rgb_t c = pal[mapped];
                px[0] = c.r; px[1] = c.g; px[2] = c.b; px[3] = 255;
            }
        }
    }
    free(raw);
    out->anchor_x = ax; out->anchor_y = ay;
    out->width = w; out->height = h;
    out->indices = idx; out->rgba = rgba;
    return 0;
}

void hwh_im08_free(hwh_im08_t *img) {
    if (!img) return;
    free(img->indices);
    free(img->rgba);
    memset(img, 0, sizeof *img);
}

/* Quantize RGBA to realized palette (avoiding index 255 for opaque pixels,
 * mapping transparent pixels alpha<128 to index 255), PackBits-compress 4-byte
 * padded rows, and generate a minimal valid QuickDraw rectangular region mask. */
uint8_t *hwh_im08_encode_rgba(const uint8_t *rgba, int w, int h,
                              int16_t anchor_x, int16_t anchor_y,
                              const hwh_rgb_t pal[256], size_t *out_len) {
    if (!rgba || w <= 0 || h <= 0 || w > 4096 || h > 4096) return NULL;
    size_t rb = ((size_t)w + 3u) & ~3u;
    uint8_t *padded = (uint8_t *)malloc((size_t)h * rb);
    if (!padded) return NULL;
    memset(padded, 255, (size_t)h * rb);

    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            const uint8_t *p = rgba + ((size_t)y * (size_t)w + (size_t)x) * 4;
            if (p[3] < 128) {
                padded[(size_t)y * rb + (size_t)x] = 255;
                continue;
            }
            /* Exact black maps to outline index 0 (which engine remaps to realized 255 black) */
            if (p[0] < 8 && p[1] < 8 && p[2] < 8) {
                padded[(size_t)y * rb + (size_t)x] = 0;
                continue;
            }
            int best = 1, best_d = 999999;
            for (int k = 1; k < 255; k++) {
                int dr = (int)p[0] - (int)pal[k].r;
                int dg = (int)p[1] - (int)pal[k].g;
                int db = (int)p[2] - (int)pal[k].b;
                int d = dr * dr + dg * dg + db * db;
                if (d < best_d) { best_d = d; best = k; if (d == 0) break; }
            }
            padded[(size_t)y * rb + (size_t)x] = (uint8_t)best;
        }
    }

    size_t c1_sz = 0;
    uint8_t *c1 = hwh_packbits_compress(padded, (size_t)h * rb, &c1_sz);
    free(padded);
    if (!c1) return NULL;

    /* QuickDraw rectangular region mask (10 bytes: rgnSize=10, bbox=(0,0,h,w)) */
    uint8_t rgn[10];
    wr16be(rgn + 0, 10);
    wr16be(rgn + 2, 0);
    wr16be(rgn + 4, 0);
    wr16be(rgn + 6, (uint16_t)h);
    wr16be(rgn + 8, (uint16_t)w);

    size_t total = 44 + c1_sz + sizeof rgn;
    uint8_t *blob = (uint8_t *)calloc(total, 1);
    if (!blob) { free(c1); return NULL; }

    wr16be(blob + 0, (uint16_t)anchor_y);
    wr16be(blob + 2, (uint16_t)anchor_x);
    wr16be(blob + 4, (uint16_t)h);
    wr16be(blob + 6, (uint16_t)w);
    wr32be(blob + 8, 0x00000101u);
    wr32le(blob + 12, 44u);
    wr32le(blob + 32, (uint32_t)c1_sz);
    wr32le(blob + 36, (uint32_t)(44 + c1_sz));
    wr32le(blob + 40, (uint32_t)sizeof rgn);
    memcpy(blob + 44, c1, c1_sz);
    memcpy(blob + 44 + c1_sz, rgn, sizeof rgn);
    free(c1);

    *out_len = total;
    return blob;
}

/* ── Mac snd resource decode/encode & WAV I/O ── */
int hwh_snd_decode(const uint8_t *data, size_t len, hwh_snd_t *out) {
    memset(out, 0, sizeof *out);
    if (!data || len < 20) return -1;
    uint16_t fmt = rd16be(data + 0);
    if (fmt != 1) return -2;
    size_t nmods = rd16be(data + 2);
    size_t off = 4 + nmods * 6;
    if (off + 2 > len) return -3;
    size_t ncmds = rd16be(data + off);
    off += 2;
    for (size_t i = 0; i < ncmds && off + 8 <= len; i++, off += 8) {
        uint16_t cmd = rd16be(data + off);
        uint32_t p2  = rd32be(data + off + 4);
        if ((cmd & 0x8000u) && (size_t)p2 + 26 <= len) {
            size_t ho = p2;
            uint32_t nchan_raw = rd32be(data + ho + 4);
            uint32_t sr = rd32be(data + ho + 8) >> 16;
            uint8_t enc = data[ho + 20];
            uint32_t frames, nch, bits;
            size_t dstart;
            if (enc == 254 || enc == 255) {
                frames = rd32be(data + ho + 22);
                nch = nchan_raw ? nchan_raw : 1;
                bits = rd16be(data + ho + 48);
                if (bits < 8) bits = 8;
                dstart = ho + 64;
            } else {
                frames = rd32be(data + ho + 4);
                nch = 1; bits = 8;
                dstart = ho + 22;
            }
            size_t bytes = (size_t)frames * (size_t)nch * (size_t)(bits / 8);
            if (dstart + bytes > len) bytes = (dstart < len) ? (len - dstart) : 0;
            if (bytes == 0) return -4;
            uint8_t *pcm = (uint8_t *)malloc(bytes);
            if (!pcm) return -5;
            memcpy(pcm, data + dstart, bytes);
            if (bits == 16) {
                for (size_t k = 0; k + 1 < bytes; k += 2) {
                    uint8_t t = pcm[k]; pcm[k] = pcm[k + 1]; pcm[k + 1] = t;
                }
            }
            out->sample_rate = sr ? sr : 22254;
            out->channels = (uint16_t)nch;
            out->bits_per_sample = (uint16_t)bits;
            out->pcm = pcm;
            out->pcm_len = bytes;
            return 0;
        }
    }
    return -6;
}

void hwh_snd_free(hwh_snd_t *s) {
    if (!s) return;
    free(s->pcm);
    memset(s, 0, sizeof *s);
}

int hwh_wav_write(const char *path, const hwh_snd_t *s) {
    if (!path || !s || !s->pcm) return -1;
    FILE *f = fopen(path, "wb");
    if (!f) return -2;
    uint8_t hdr[44];
    uint16_t block_align = (uint16_t)(s->channels * (s->bits_per_sample / 8));
    uint32_t byte_rate = s->sample_rate * block_align;
    memcpy(hdr + 0, "RIFF", 4);
    wr32le(hdr + 4, (uint32_t)(36 + s->pcm_len));
    memcpy(hdr + 8, "WAVEfmt ", 8);
    wr32le(hdr + 16, 16);
    wr16le(hdr + 20, 1); /* PCM */
    wr16le(hdr + 22, s->channels);
    wr32le(hdr + 24, s->sample_rate);
    wr32le(hdr + 28, byte_rate);
    wr16le(hdr + 32, block_align);
    wr16le(hdr + 34, s->bits_per_sample);
    memcpy(hdr + 36, "data", 4);
    wr32le(hdr + 40, (uint32_t)s->pcm_len);
    fwrite(hdr, 1, 44, f);
    fwrite(s->pcm, 1, s->pcm_len, f);
    fclose(f);
    return 0;
}

/* ── FLAC writer (R-06): fixed predictors with 4-bit Rice-coded residuals, the
 * frames 4096 samples long — a subset stream every decoder takes. 8-bit input
 * is written as 16-bit; the MD5 is left zero (not computed). ── */
typedef struct { uint8_t *buf; size_t cap, len; uint32_t acc; int nbits; } flac_bw_t;

static int fb_byte(flac_bw_t *b, uint8_t v) {
    if (b->len >= b->cap) {
        size_t nc = b->cap ? b->cap * 2 : 4096;
        uint8_t *nb = (uint8_t *)realloc(b->buf, nc);
        if (!nb) return -1;
        b->buf = nb;
        b->cap = nc;
    }
    b->buf[b->len++] = v;
    return 0;
}
static int fb_bit(flac_bw_t *b, int bit) {       /* whole bytes leave as soon as they are complete */
    b->acc = (b->acc << 1) | (uint32_t)(bit & 1);
    if (++b->nbits == 8) { b->nbits = 0; return fb_byte(b, (uint8_t)b->acc); }
    return 0;
}
static int fb_bits(flac_bw_t *b, uint32_t v, int n) {
    for (int i = n - 1; i >= 0; i--)
        if (fb_bit(b, (int)((v >> i) & 1))) return -1;
    return 0;
}
static int fb_align(flac_bw_t *b) {
    while (b->nbits)
        if (fb_bit(b, 0)) return -1;
    return 0;
}
static uint8_t fb_crc8(const uint8_t *p, size_t n) {       /* x^8 + x^2 + x + 1 */
    uint8_t c = 0;
    for (size_t i = 0; i < n; i++) {
        c ^= p[i];
        for (int k = 0; k < 8; k++) c = (uint8_t)((c & 0x80) ? ((c << 1) ^ 0x07) : (c << 1));
    }
    return c;
}
static uint16_t fb_crc16(const uint8_t *p, size_t n) {     /* x^16 + x^15 + x^2 + 1 */
    uint16_t c = 0;
    for (size_t i = 0; i < n; i++) {
        c ^= (uint16_t)(p[i] << 8);
        for (int k = 0; k < 8; k++) c = (uint16_t)((c & 0x8000) ? ((c << 1) ^ 0x8005) : (c << 1));
    }
    return c;
}
static int fb_utf8(flac_bw_t *b, uint64_t v) {            /* the frame number, in FLAC's UTF-8 form */
    int n = v < 0x80 ? 1 : v < 0x800 ? 2 : v < 0x10000 ? 3 : v < 0x200000 ? 4 : v < 0x4000000 ? 5 : v < 0x80000000 ? 6 : 7;
    if (n == 1) return fb_bits(b, (uint32_t)v, 8);
    if (fb_bits(b, (uint32_t)(0xFFu << (8 - n)) | (uint32_t)(v >> (6 * (n - 1))), 8)) return -1;
    for (int i = n - 2; i >= 0; i--)
        if (fb_bits(b, 0x80u | (uint32_t)((v >> (6 * i)) & 0x3F), 8)) return -1;
    return 0;
}
static const int32_t kFlacFixed[5][4] = { {0, 0, 0, 0}, {1, 0, 0, 0}, {2, -1, 0, 0}, {3, -3, 1, 0}, {4, -6, 4, -1} };

/* one frame of `n` samples for `channels` channels (x[c] is channel c's run) */
static int fb_frame(flac_bw_t *b, const int32_t *const *x, int channels, int n, uint32_t rate, uint64_t frame_no) {
    size_t start = b->len;
    if (fb_bits(b, 0x3FFE, 14)) return -1;                /* the sync code */
    if (fb_bit(b, 0) || fb_bit(b, 0)) return -1;         /* a reserved zero, then fixed blocks */
    if (fb_bits(b, 0x7, 4)) return -1;                    /* the block size follows, as size - 1 */
    if (fb_bits(b, 0xD, 4)) return -1;                    /* the sample rate follows, in Hz */
    if (fb_bits(b, (uint32_t)(channels - 1), 4)) return -1;     /* independent channels: their number - 1 */
    if (fb_bits(b, 0x4, 3)) return -1;                    /* 16-bit samples */
    if (fb_bit(b, 0)) return -1;
    if (fb_utf8(b, frame_no)) return -1;
    if (fb_bits(b, (uint32_t)(n - 1), 16)) return -1;
    if (fb_bits(b, rate, 16)) return -1;
    if (fb_byte(b, fb_crc8(b->buf + start, b->len - start))) return -1;
    for (int c = 0; c < channels; c++) {
        const int32_t *s = x[c];
        int constant = 1;
        for (int i = 1; i < n; i++) if (s[i] != s[0]) { constant = 0; break; }
        if (fb_bit(b, 0)) return -1;                      /* the subframe's zero bit */
        if (constant) {
            if (fb_bits(b, 0, 6)) return -1;
            if (fb_bit(b, 0)) return -1;                  /* no wasted bits */
            if (fb_bits(b, (uint32_t)s[0] & 0xFFFF, 16)) return -1;
            continue;
        }
        /* the fixed order whose residuals are smallest */
        int best = 0;
        uint64_t best_sum = 0;
        int maxo = n > 4 ? 4 : n - 1;
        for (int o = 0; o <= maxo; o++) {
            uint64_t sum = 0;
            for (int i = o; i < n; i++) {
                int32_t p = 0;
                for (int k = 0; k < o; k++) p += kFlacFixed[o][k] * s[i - 1 - k];
                int32_t r = s[i] - p;
                sum += (uint64_t)(r < 0 ? -(int64_t)r : (int64_t)r);
            }
            if (o == 0 || sum < best_sum) { best = o; best_sum = sum; }
        }
        int32_t *res = (int32_t *)malloc((size_t)n * sizeof *res);
        if (!res) return -1;
        int allzero = 1;
        for (int i = best; i < n; i++) {
            int32_t p = 0;
            for (int k = 0; k < best; k++) p += kFlacFixed[best][k] * s[i - 1 - k];
            res[i] = s[i] - p;
            if (res[i]) allzero = 0;
        }
        int rc = -1;
        if (!fb_bits(b, 1, 3) && !fb_bits(b, (uint32_t)best, 3) && !fb_bit(b, 0)) {
            rc = 0;
            for (int i = 0; i < best && !rc; i++) rc = fb_bits(b, (uint32_t)s[i] & 0xFFFF, 16);
            if (!rc) rc = fb_bits(b, 0, 2) | fb_bits(b, 0, 4);     /* 4-bit Rice, one partition */
            if (!rc && allzero) rc = fb_bits(b, 0xF, 4) | fb_bits(b, 0, 5);   /* the escape: unencoded, 0 bits a sample — every residual zero */
            if (!rc && !allzero) {
                uint64_t mean = best_sum / (uint64_t)(n - best);
                int prm = 0;
                while (prm < 14 && (mean >> (prm + 2)) != 0) prm++;
                rc = fb_bits(b, (uint32_t)prm, 4);
                for (int i = best; i < n && !rc; i++) {
                    uint32_t u = ((uint32_t)res[i] << 1) ^ (uint32_t)(res[i] >> 31);   /* zigzag */
                    uint32_t q = u >> prm;
                    for (uint32_t k = 0; k < q && !rc; k++) rc = fb_bit(b, 0);   /* the quotient, unary: zeros, then a one */
                    if (!rc) rc = fb_bit(b, 1);
                    if (!rc && prm) rc = fb_bits(b, u & ((1u << prm) - 1), prm);
                }
            }
        }
        free(res);
        if (rc) return -1;
    }
    if (fb_align(b)) return -1;
    uint16_t crc = fb_crc16(b->buf + start, b->len - start);
    return fb_byte(b, (uint8_t)(crc >> 8)) || fb_byte(b, (uint8_t)crc) ? -1 : 0;
}

int hwh_flac_write(const char *path, const hwh_snd_t *s) {
    if (!path || !s || !s->pcm || !s->sample_rate || s->sample_rate > 0xFFFFF) return -1;
    if ((s->channels != 1 && s->channels != 2) || (s->bits_per_sample != 8 && s->bits_per_sample != 16)) return -1;
    size_t bytes = (size_t)s->channels * (s->bits_per_sample / 8);
    uint64_t total = s->pcm_len / bytes;
    if (!total || total > 0xFFFFFFFFu) return -1;
    int ch = s->channels;
    int32_t *x = (int32_t *)malloc((size_t)total * (size_t)ch * sizeof *x);
    if (!x) return -1;
    for (uint64_t i = 0; i < total; i++)
        for (int c = 0; c < ch; c++) {
            const uint8_t *p = s->pcm + i * bytes + (size_t)c * (s->bits_per_sample / 8);
            if (s->bits_per_sample == 8) x[c * total + i] = (int32_t)((int)p[0] - 128) << 8;
            else x[c * total + i] = (int32_t)(int16_t)(p[0] | (p[1] << 8));
        }
    /* the frames: B samples each, the last one the remainder (a final frame under 16 samples is
     * fine — libFLAC emits 4096+1 for 4097 samples). The declared minimum and maximum block size
     * are the nominal 4096, never the actual last frame: CoreAudio rejects a stream whose two
     * declarations differ, and libFLAC writes 4096/4096 even for a 100-sample file, where the
     * single frame is the last block and the spec allows it to be shorter. */
    const uint64_t B = 4096;
    uint64_t nframes = (total + B - 1) / B;
    uint64_t last = total - (nframes - 1) * B;
    uint32_t minbs = 4096, maxbs = 4096;
    flac_bw_t b = {0};
    int rc = -1;
    const uint8_t head[8] = { 'f', 'L', 'a', 'C', 0x80, 0x00, 0x00, 0x22 };   /* the last block, STREAMINFO, 34 bytes */
    uint8_t info[34] = {0};
    for (int i = 0; i < 8; i++) if (fb_byte(&b, head[i])) goto done;
    for (int i = 0; i < 34; i++) if (fb_byte(&b, info[i])) goto done;
    uint32_t minfs = 0, maxfs = 0;
    for (uint64_t f = 0; f < nframes; f++) {
        const int32_t *xp[2];
        for (int c = 0; c < ch; c++) xp[c] = x + c * total + f * B;
        size_t before = b.len;
        if (fb_frame(&b, xp, ch, (int)(f == nframes - 1 ? last : B), s->sample_rate, f)) goto done;
        uint32_t fsz = (uint32_t)(b.len - before);
        if (!minfs || fsz < minfs) minfs = fsz;
        if (fsz > maxfs) maxfs = fsz;
    }
    /* STREAMINFO, now that the frames are measured */
    info[0] = (uint8_t)(minbs >> 8); info[1] = (uint8_t)minbs;
    info[2] = (uint8_t)(maxbs >> 8); info[3] = (uint8_t)maxbs;
    info[4] = (uint8_t)(minfs >> 16); info[5] = (uint8_t)(minfs >> 8); info[6] = (uint8_t)minfs;
    info[7] = (uint8_t)(maxfs >> 16); info[8] = (uint8_t)(maxfs >> 8); info[9] = (uint8_t)maxfs;
    info[10] = (uint8_t)(s->sample_rate >> 12); info[11] = (uint8_t)(s->sample_rate >> 4);
    info[12] = (uint8_t)(((s->sample_rate & 0xF) << 4) | ((ch - 1) << 1));  /* the rate's low nibble, then channels - 1 */
    info[13] = (uint8_t)((((16 - 1) & 0xF) << 4) | (uint8_t)((total >> 32) & 0xF));   /* bits per sample - 1, then the count's top nibble */
    info[14] = (uint8_t)(total >> 24); info[15] = (uint8_t)(total >> 16); info[16] = (uint8_t)(total >> 8); info[17] = (uint8_t)total;
    memcpy(b.buf + 8, info, 34);
    FILE *out = fopen(path, "wb");
    rc = out ? (fwrite(b.buf, 1, b.len, out) == b.len ? 0 : -3) : -2;
    if (out) fclose(out);
done:
    free(b.buf);
    free(x);
    return rc;
}

int hwh_wav_read(const char *path, hwh_snd_t *out) {
    memset(out, 0, sizeof *out);
    FILE *f = fopen(path, "rb");
    if (!f) return -1;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 44) { fclose(f); return -2; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf || fread(buf, 1, (size_t)sz, f) != (size_t)sz) { free(buf); fclose(f); return -3; }
    fclose(f);
    if (memcmp(buf, "RIFF", 4) != 0 || memcmp(buf + 8, "WAVE", 4) != 0) { free(buf); return -4; }
    size_t pos = 12;
    uint16_t ch = 1, bits = 16;
    uint32_t sr = 22254;
    const uint8_t *data_p = NULL;
    size_t data_sz = 0;
    while (pos + 8 <= (size_t)sz) {
        uint32_t csz = rd32le(buf + pos + 4);
        if (memcmp(buf + pos, "fmt ", 4) == 0 && pos + 24 <= (size_t)sz) {
            ch = rd16le(buf + pos + 10);
            sr = rd32le(buf + pos + 12);
            bits = rd16le(buf + pos + 22);
        } else if (memcmp(buf + pos, "data", 4) == 0) {
            data_p = buf + pos + 8;
            data_sz = (pos + 8 + csz <= (size_t)sz) ? csz : ((size_t)sz - pos - 8);
        }
        pos += 8 + csz + (csz & 1);
    }
    if (!data_p || !data_sz) { free(buf); return -5; }
    out->pcm = (uint8_t *)malloc(data_sz);
    if (!out->pcm) { free(buf); return -6; }
    memcpy(out->pcm, data_p, data_sz);
    out->pcm_len = data_sz;
    out->sample_rate = sr;
    out->channels = ch;
    out->bits_per_sample = bits;
    free(buf);
    return 0;
}

uint8_t *hwh_snd_encode_pcm(const hwh_snd_t *in_pcm, int target_bits, size_t *out_len) {
    if (!in_pcm || !in_pcm->pcm || in_pcm->channels == 0 || in_pcm->sample_rate == 0) return NULL;
    const uint32_t dst_rate = 22254;
    int in_bps = in_pcm->bits_per_sample / 8;
    if (in_bps != 1 && in_bps != 2) return NULL;
    size_t in_frames = in_pcm->pcm_len / ((size_t)in_pcm->channels * (size_t)in_bps);
    if (in_frames == 0) return NULL;

    /* Convert to normalized mono float */
    float *mono = (float *)malloc(in_frames * sizeof(float));
    if (!mono) return NULL;
    for (size_t i = 0; i < in_frames; i++) {
        float acc = 0.0f;
        for (int c = 0; c < in_pcm->channels; c++) {
            const uint8_t *p = in_pcm->pcm + (i * in_pcm->channels + (size_t)c) * (size_t)in_bps;
            if (in_bps == 2) {
                int16_t s = (int16_t)rd16le(p);
                acc += (float)s / 32768.0f;
            } else {
                acc += ((float)p[0] - 128.0f) / 128.0f;
            }
        }
        mono[i] = acc / (float)in_pcm->channels;
    }

    /* Resample to 22,254 Hz with linear/cubic interpolation */
    size_t out_frames = (size_t)((double)in_frames * (double)dst_rate / (double)in_pcm->sample_rate + 0.5);
    if (out_frames < 1) out_frames = 1;
    double step = (double)in_pcm->sample_rate / (double)dst_rate;

    int bits = (target_bits == 8) ? 8 : 16;
    size_t header_off = 20;
    size_t sh_len = (bits == 16) ? 64 : 22;
    size_t payload_len = out_frames * (size_t)(bits / 8);
    size_t total = header_off + sh_len + payload_len;
    uint8_t *blob = (uint8_t *)calloc(total, 1);
    if (!blob) { free(mono); return NULL; }

    /* Format 1 snd header + 1 modifier (sampledSynth=5) + 1 bufferCmd (0x8051) */
    wr16be(blob + 0, 1);
    wr16be(blob + 2, 1);
    wr16be(blob + 4, 5);
    wr32be(blob + 6, 0x000000A0u);
    wr16be(blob + 10, 1);
    wr16be(blob + 12, 0x8051u);
    wr16be(blob + 14, 0);
    wr32be(blob + 16, (uint32_t)header_off);

    uint8_t *sh = blob + header_off;
    wr32be(sh + 0, 0);
    wr32be(sh + 8, dst_rate << 16);
    if (bits == 16) {
        wr32be(sh + 4, 1);              /* numChannels = 1 */
        sh[20] = 0xFE;                  /* extSH */
        sh[21] = 60;                    /* baseFrequency */
        wr32be(sh + 22, (uint32_t)out_frames);
        wr16be(sh + 48, 16);            /* sampleSize */
    } else {
        wr32be(sh + 4, (uint32_t)out_frames);
        sh[20] = 0;                     /* stdSH */
        sh[21] = 60;
    }

    uint8_t *dst = sh + sh_len;
    for (size_t i = 0; i < out_frames; i++) {
        double src_pos = (double)i * step;
        size_t i0 = (size_t)src_pos;
        double frac = src_pos - (double)i0;
        float s0 = mono[i0 < in_frames ? i0 : in_frames - 1];
        float s1 = mono[i0 + 1 < in_frames ? i0 + 1 : in_frames - 1];
        float v = s0 + (float)frac * (s1 - s0);
        if (v > 1.0f) v = 1.0f;
        if (v < -1.0f) v = -1.0f;
        if (bits == 16) {
            int16_t iv = (int16_t)lrintf(v * 32767.0f);
            wr16be(dst + i * 2, (uint16_t)iv); /* Mac 16-bit snd is big-endian */
        } else {
            int iv = (int)lrintf(v * 127.0f + 128.0f);
            if (iv < 0) iv = 0;
            if (iv > 255) iv = 255;
            dst[i] = (uint8_t)iv;
        }
    }
    free(mono);
    *out_len = total;
    return blob;
}

/* ── Text resource decode/encode ── */
char *hwh_text_resource_decode(const char *type4, const uint8_t *data, size_t len) {
    if (!type4 || !data) return strdup("");
    if (memcmp(type4, "STR#", 4) == 0 && len >= 2) {
        int num = (int)rd16be(data);
        size_t cap = len * 4 + (size_t)num * 2 + 64;
        char *out = (char *)calloc(cap, 1);
        size_t off = 2, w = 0;
        for (int i = 0; i < num && off < len; i++) {
            size_t slen = data[off++];
            if (off + slen > len) slen = len - off;
            char tmp[1024];
            size_t n = hwh_mac_roman_to_utf8(data + off, slen, tmp, sizeof tmp);
            if (w + n + 2 < cap) {
                memcpy(out + w, tmp, n); w += n;
                out[w++] = '\n';
            }
            off += slen;
        }
        out[w] = 0;
        return out;
    }
    if (memcmp(type4, "STR ", 4) == 0 && len >= 1) {
        size_t slen = data[0];
        if (1 + slen > len) slen = len - 1;
        char *out = (char *)calloc(slen * 4 + 8, 1);
        hwh_mac_roman_to_utf8(data + 1, slen, out, slen * 4 + 8);
        return out;
    }
    /* TEXT, ROLE, IDEA, etc. — decode Mac Roman text directly (skipping NULs as newlines for structured tables) */
    size_t cap = len * 4 + 16;
    char *out = (char *)calloc(cap, 1);
    uint8_t *clean = (uint8_t *)malloc(len + 1);
    if (!clean) { free(out); return strdup(""); }
    for (size_t i = 0; i < len; i++)
        clean[i] = (data[i] == 0) ? (uint8_t)'\r' : data[i];
    hwh_mac_roman_to_utf8(clean, len, out, cap);
    free(clean);
    return out;
}

uint8_t *hwh_text_resource_encode(const char *type4, const char *utf8_text, size_t *out_len) {
    if (!type4 || !utf8_text) return NULL;
    if (memcmp(type4, "STR#", 4) == 0) {
        /* Split lines into Pascal strings */
        const char *p = utf8_text;
        int nlines = 0;
        while (*p) {
            const char *nl = strchr(p, '\n');
            nlines++;
            if (!nl) break;
            p = nl + 1;
            if (!*p) break;
        }
        size_t cap = strlen(utf8_text) + (size_t)nlines * 2 + 16;
        uint8_t *buf = (uint8_t *)malloc(cap);
        wr16be(buf, (uint16_t)nlines);
        size_t w = 2;
        p = utf8_text;
        for (int i = 0; i < nlines && *p; i++) {
            const char *nl = strchr(p, '\n');
            size_t slen = nl ? (size_t)(nl - p) : strlen(p);
            char line[1024];
            if (slen >= sizeof line) slen = sizeof line - 1;
            memcpy(line, p, slen); line[slen] = 0;
            uint8_t mr[255];
            size_t mlen = hwh_utf8_to_mac_roman(line, mr, sizeof mr);
            buf[w++] = (uint8_t)mlen;
            memcpy(buf + w, mr, mlen);
            w += mlen;
            if (!nl) break;
            p = nl + 1;
        }
        *out_len = w;
        return buf;
    }
    if (memcmp(type4, "STR ", 4) == 0) {
        uint8_t *buf = (uint8_t *)malloc(260);
        size_t mlen = hwh_utf8_to_mac_roman(utf8_text, buf + 1, 255);
        buf[0] = (uint8_t)mlen;
        *out_len = 1 + mlen;
        return buf;
    }
    size_t cap = strlen(utf8_text) + 4;
    uint8_t *buf = (uint8_t *)malloc(cap);
    *out_len = hwh_utf8_to_mac_roman(utf8_text, buf, cap);
    return buf;
}

/* ── .wmo Movie Codec ── */
int hwh_wmo_decode(const char *path, const hwh_rgb_t pal[256], hwh_wmo_t *out) {
    memset(out, 0, sizeof *out);
    FILE *f = fopen(path, "rb");
    if (!f) return -1;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 16) { fclose(f); return -2; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf || fread(buf, 1, (size_t)sz, f) != (size_t)sz) { free(buf); fclose(f); return -3; }
    fclose(f);
    if (memcmp(buf, "HEAD", 4) != 0) { free(buf); return -4; }

    /* First pass: count BMAP & WAVE chunks */
    int nbmap = 0, nwave = 0;
    size_t total_pcm_bytes = 0;
    size_t pos = 0;
    uint32_t sample_rate = 22254;
    while (pos + 8 <= (size_t)sz) {
        uint32_t csz = rd32be(buf + pos + 4);
        if (pos + 8 + csz > (size_t)sz) break;
        if (memcmp(buf + pos, "HEAD", 4) == 0 && csz >= 26) {
            uint16_t sr = rd16be(buf + pos + 8 + 24);
            if (sr >= 8000 && sr <= 48000) sample_rate = sr;
        } else if (memcmp(buf + pos, "BMAP", 4) == 0) {
            nbmap++;
        } else if (memcmp(buf + pos, "WAVE", 4) == 0) {
            nwave++;
            total_pcm_bytes += csz;
        } else if (memcmp(buf + pos, "STOP", 4) == 0) {
            break;
        }
        pos += 8 + csz;
    }

    const int W = 640, H = 480;
    uint8_t *canvas = (uint8_t *)calloc((size_t)W * H, 1);
    uint8_t **frames = (uint8_t **)calloc((size_t)(nbmap > 0 ? nbmap : 1), sizeof(uint8_t *));
    int16_t *pcm = total_pcm_bytes ? (int16_t *)malloc(total_pcm_bytes) : NULL;
    size_t pcm_off = 0;
    int fi = 0;

    pos = 0;
    while (pos + 8 <= (size_t)sz) {
        uint32_t csz = rd32be(buf + pos + 4);
        if (pos + 8 + csz > (size_t)sz) break;
        const uint8_t *pay = buf + pos + 8;
        if (memcmp(buf + pos, "WAVE", 4) == 0 && pcm) {
            memcpy((uint8_t *)pcm + pcm_off, pay, csz);
            pcm_off += csz;
        } else if (memcmp(buf + pos, "BMAP", 4) == 0 && fi < nbmap) {
            if (csz > 12) {
                int top    = rdi16be(pay + 0);
                int left   = rdi16be(pay + 2);
                int bottom = rdi16be(pay + 4);
                int right  = rdi16be(pay + 6);
                int rw = right - left, rh = bottom - top;
                if (rw > 0 && rh > 0 && rw <= W && rh <= H) {
                    size_t stride = ((size_t)rw + 3u) & ~3u;
                    uint8_t *tmp = (uint8_t *)calloc((size_t)rh * stride, 1);
                    if (tmp) {
                        hwh_packbits_decompress(pay + 12, csz - 12, tmp, (size_t)rh * stride);
                        for (int y = 0; y < rh; y++) {
                            int dy = top + y;
                            if (dy < 0 || dy >= H) continue;
                            for (int x = 0; x < rw; x++) {
                                int dx = left + x;
                                if (dx < 0 || dx >= W) continue;
                                canvas[(size_t)dy * W + dx] = tmp[(size_t)y * stride + x];
                            }
                        }
                        free(tmp);
                    }
                }
            }
            uint8_t *rgb = (uint8_t *)malloc((size_t)W * H * 3);
            if (rgb) {
                for (int i = 0; i < W * H; i++) {
                    hwh_rgb_t c = pal[canvas[i]];
                    rgb[i * 3 + 0] = c.r;
                    rgb[i * 3 + 1] = c.g;
                    rgb[i * 3 + 2] = c.b;
                }
            }
            frames[fi++] = rgb;
        } else if (memcmp(buf + pos, "STOP", 4) == 0) {
            break;
        }
        pos += 8 + csz;
    }

    free(canvas);
    free(buf);
    out->frame_count = fi;
    out->wave_chunk_count = nwave;
    out->width = W;
    out->height = H;
    out->sample_rate = sample_rate;
    out->frames_rgb = frames;
    out->pcm = pcm;
    out->pcm_samples = pcm_off / 2;
    return 0;
}

void hwh_wmo_free(hwh_wmo_t *wmo) {
    if (!wmo) return;
    if (wmo->frames_rgb) {
        for (int i = 0; i < wmo->frame_count; i++) free(wmo->frames_rgb[i]);
        free(wmo->frames_rgb);
    }
    free(wmo->pcm);
    memset(wmo, 0, sizeof *wmo);
}

int hwh_wmo_encode(const char *out_path, const uint8_t * const *frames_rgba,
                   int frame_count, int w, int h,
                   const int16_t *pcm, size_t pcm_samples, uint32_t sample_rate,
                   const hwh_rgb_t pal[256]) {
    if (!out_path || !frames_rgba || frame_count <= 0 || w <= 0 || h <= 0) return -1;
    FILE *f = fopen(out_path, "wb");
    if (!f) return -2;

    /* HEAD chunk: 30-byte header + 8 bytes per frame timing entry */
    size_t head_len = 30 + (size_t)frame_count * 8;
    uint8_t *head = (uint8_t *)calloc(head_len, 1);
    memcpy(head, "Ver1", 4);
    wr16be(head + 16, 999); /* clut 999 */
    wr16be(head + 22, 16);  /* 16-bit audio */
    wr16be(head + 24, (uint16_t)(sample_rate ? sample_rate : 22254));
    wr16be(head + 28, (uint16_t)frame_count);
    for (int i = 0; i < frame_count; i++) {
        uint8_t *e = head + 30 + (size_t)i * 8;
        wr16be(e + 0, 8);
        wr16be(e + 2, 1);
        wr32be(e + 4, (uint32_t)(0x80 + i));
    }
    uint8_t chdr[8];
    memcpy(chdr, "HEAD", 4); wr32be(chdr + 4, (uint32_t)head_len);
    fwrite(chdr, 1, 8, f);
    fwrite(head, 1, head_len, f);
    free(head);

    size_t stride = ((size_t)w + 3u) & ~3u;
    uint8_t *idx_buf = (uint8_t *)malloc((size_t)h * stride);
    size_t pcm_per_frame = frame_count > 0 ? pcm_samples / (size_t)frame_count : 0;
    size_t pcm_pos = 0;

    for (int fi = 0; fi < frame_count; fi++) {
        /* Quantize frame to palette */
        const uint8_t *rgba = frames_rgba[fi];
        memset(idx_buf, 0, (size_t)h * stride);
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                const uint8_t *p = rgba + ((size_t)y * (size_t)w + (size_t)x) * 4;
                int best = 0, best_d = 999999;
                for (int k = 0; k < 256; k++) {
                    int dr = (int)p[0] - (int)pal[k].r;
                    int dg = (int)p[1] - (int)pal[k].g;
                    int db = (int)p[2] - (int)pal[k].b;
                    int d = dr * dr + dg * dg + db * db;
                    if (d < best_d) { best_d = d; best = k; if (d == 0) break; }
                }
                idx_buf[(size_t)y * stride + (size_t)x] = (uint8_t)best;
            }
        }
        size_t clen = 0;
        uint8_t *comp = hwh_packbits_compress(idx_buf, (size_t)h * stride, &clen);
        uint8_t bhdr[12];
        wr16be(bhdr + 0, 0);
        wr16be(bhdr + 2, 0);
        wr16be(bhdr + 4, (uint16_t)h);
        wr16be(bhdr + 6, (uint16_t)w);
        wr16be(bhdr + 8, 0x0100);
        wr16be(bhdr + 10, 0x0001);
        memcpy(chdr, "BMAP", 4); wr32be(chdr + 4, (uint32_t)(12 + clen));
        fwrite(chdr, 1, 8, f);
        fwrite(bhdr, 1, 12, f);
        fwrite(comp, 1, clen, f);
        free(comp);

        if (pcm && pcm_pos < pcm_samples) {
            size_t take = (fi == frame_count - 1) ? (pcm_samples - pcm_pos) : pcm_per_frame;
            if (take > 0) {
                memcpy(chdr, "WAVE", 4); wr32be(chdr + 4, (uint32_t)(take * 2));
                fwrite(chdr, 1, 8, f);
                fwrite(pcm + pcm_pos, 2, take, f);
                pcm_pos += take;
            }
        }
    }
    free(idx_buf);
    memcpy(chdr, "STOP", 4); wr32be(chdr + 4, 0);
    fwrite(chdr, 1, 8, f);
    fclose(f);
    return 0;
}
