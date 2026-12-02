/* font_linux.c — Linux HAL: system & bundled fonts, rasterized with FreeType2
 * plus the original Mac GVB1 screen bitmap faces (geneva10.bin, geneva12-bold.bin).
 * Implements the exact recomp/hal/font_mac.h contract. */
#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <ft2build.h>
#include FT_FREETYPE_H

#include "../hal/font_mac.h"

struct bm_glyph { uint8_t adv; int8_t bx, by; uint8_t h, w; const uint8_t *rows; };
struct bm_face { int ascent, descent; struct bm_glyph g[256]; uint8_t *data; };

struct hwh_font {
    FT_Face ft;
    const struct bm_face *bm;  /* set: bitmap face, ft is NULL */
    int height, ascent, descent, leading, max_w, ave_w;
    int underline;
    int pen_num;               /* pen factor in hundredths (100 = natural) */
    int slant;                 /* 1 = apply 0.2 synthetic italic shear */
    int px_size;               /* pixel size for FT_Set_Pixel_Sizes */
    uint32_t glyph[256];       /* FT glyph index per CP1252 byte */
    int16_t adv16[256];        /* pen advance in 1/16 px */
};

#define INK_THRESHOLD 128

static FT_Library g_ft;

static int ft_init(void) {
    if (g_ft) return 1;
    return FT_Init_FreeType(&g_ft) == 0;
}

static const uint16_t cp1252_hi[32] = {
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F,
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178
};

static uint32_t cp1252(uint8_t b) {
    return (b < 0x80 || b >= 0xA0) ? (uint32_t)b : (uint32_t)cp1252_hi[b - 0x80];
}

static int find_font_file(const char *name, char *out, size_t cap) {
    if (!name || !*name) return 0;
    if (name[0] == '/') {
        FILE *f = fopen(name, "rb");
        if (f) { fclose(f); snprintf(out, cap, "%s", name); return 1; }
        return 0;
    }
    static const char *roots[] = {
        "fonts/", "../fonts/", "../../fonts/", "../../../fonts/", "../../../../fonts/"
    };
    for (unsigned i = 0; i < sizeof roots / sizeof roots[0]; i++) {
        snprintf(out, cap, "%s%s", roots[i], name);
        FILE *f = fopen(out, "rb");
        if (f) { fclose(f); return 1; }
    }
    const char *root = getenv("HWH_ROOT");
    if (root && *root) {
        snprintf(out, cap, "%s/fonts/%s", root, name);
        FILE *f = fopen(out, "rb");
        if (f) { fclose(f); return 1; }
    }
    return 0;
}

static const char *times_fallback(int weight, int italic, int *slant) {
    if (italic && weight >= 600) { *slant = 0; return "TimesLTStd-SemiboldItalic.otf"; }
    *slant = italic;
    if (weight >= 800) return "TimesLTStd-ExtraBold.otf";
    if (weight >= 700) return "TimesLTStd-Bold.otf";
    if (weight >= 600) return "TimesLTStd-Semibold.otf";
    return "TimesLTStd-Roman.otf";
}

static const char *courier_system_file(int bold, int italic, int *slant) {
    static const char *const cands[4][4] = {
        { "/usr/share/fonts/truetype/liberation/LiberationMono-Regular.ttf",
          "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf",
          "/usr/share/fonts/liberation-mono/LiberationMono-Regular.ttf", NULL },
        { "/usr/share/fonts/truetype/liberation/LiberationMono-Italic.ttf",
          "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Oblique.ttf",
          "/usr/share/fonts/liberation-mono/LiberationMono-Italic.ttf", NULL },
        { "/usr/share/fonts/truetype/liberation/LiberationMono-Bold.ttf",
          "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf",
          "/usr/share/fonts/liberation-mono/LiberationMono-Bold.ttf", NULL },
        { "/usr/share/fonts/truetype/liberation/LiberationMono-BoldItalic.ttf",
          "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-BoldOblique.ttf",
          "/usr/share/fonts/liberation-mono/LiberationMono-BoldItalic.ttf", NULL }
    };
    int idx = (bold ? 2 : 0) | (italic ? 1 : 0);
    for (int i = 0; cands[idx][i]; i++) {
        FILE *f = fopen(cands[idx][i], "rb");
        if (f) { fclose(f); *slant = 0; return cands[idx][i]; }
    }
    *slant = italic;
    return "TimesLTStd-Roman.otf";
}

static void apply_transform(FT_Face face, int slant) {
    if (slant) {
        FT_Matrix m = { 0x10000L, (FT_Fixed)(0.2 * 65536.0), 0, 0x10000L };
        FT_Set_Transform(face, &m, NULL);
    } else {
        FT_Set_Transform(face, NULL, NULL);
    }
}

static void measure(hwh_font_t *f) {
    FT_Size_Metrics *m = &f->ft->size->metrics;
    double asc = (double)m->ascender / 64.0;
    double desc = (double)(-m->descender) / 64.0;
    double ht = (double)m->height / 64.0;
    if (asc < 1.0) asc = (double)f->px_size * 0.8;
    if (desc < 0.0) desc = 0.0;
    f->ascent = (int)floor(asc + 0.5);
    f->descent = (int)floor(desc + 0.5);
    f->height = f->ascent + f->descent;
    if (f->height < 1) f->height = 1;
    double lead = ht - (asc + desc);
    f->leading = lead > 0.0 ? (int)floor(lead + 0.5) : 0;

    apply_transform(f->ft, f->slant);
    long sum = 0, mx = 0;
    int cnt = 0;
    for (int b = 0; b < 256; b++) {
        uint32_t u = cp1252((uint8_t)b);
        FT_UInt g = FT_Get_Char_Index(f->ft, u);
        f->glyph[b] = g;
        double adv = 0.0;
        if (g && FT_Load_Glyph(f->ft, g, FT_LOAD_DEFAULT) == 0)
            adv = (double)f->ft->glyph->advance.x / 64.0;
        f->adv16[b] = (int16_t)floor(adv * (double)f->pen_num * 16.0 / 100.0 + 0.5);
        if (b >= 32 && b < 127) {
            if (f->adv16[b] > mx) mx = f->adv16[b];
            if (b >= 'a' && b <= 'z') { sum += f->adv16[b]; cnt++; }
        }
    }
    f->ave_w = cnt ? (int)floor((double)sum / cnt / 16.0 + 0.5) : f->height / 2;
    f->max_w = mx ? (int)ceil((double)mx / 16.0) : f->height / 2;
}

static hwh_font_t *open_bitmap(const char *file, int underline) {
    static struct { char key[64]; hwh_font_t *f; } cache[32];
    char key[64];
    snprintf(key, sizeof key, "%s|%d", file, !!underline);
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (cache[i].f && !strcmp(cache[i].key, key)) return cache[i].f;
    char path[512];
    if (!find_font_file(file, path, sizeof path)) return NULL;
    FILE *fp = fopen(path, "rb");
    if (!fp) return NULL;
    uint8_t hdr[16];
    if (fread(hdr, 1, 16, fp) != 16 || memcmp(hdr, "GVB1", 4) != 0) { fclose(fp); return NULL; }
    uint32_t asc, desc, count;
    memcpy(&asc, hdr + 4, 4); memcpy(&desc, hdr + 8, 4); memcpy(&count, hdr + 12, 4);
    asc = __builtin_bswap32(asc); desc = __builtin_bswap32(desc); count = __builtin_bswap32(count);
    if (count > 256) { fclose(fp); return NULL; }
    long data_start = ftell(fp);
    fseek(fp, 0, SEEK_END);
    long data_len = ftell(fp) - data_start;
    fseek(fp, data_start, SEEK_SET);
    struct bm_face *face = calloc(1, sizeof *face);
    hwh_font_t *f = calloc(1, sizeof *f);
    if (!face || !f || data_len <= 0) { free(face); free(f); fclose(fp); return NULL; }
    face->data = malloc((size_t)data_len);
    if (!face->data || fread(face->data, 1, (size_t)data_len, fp) != (size_t)data_len) {
        free(face->data); free(face); free(f); fclose(fp);
        return NULL;
    }
    fclose(fp);
    face->ascent = (int)asc; face->descent = (int)desc;
    const uint8_t *p = face->data, *end = face->data + data_len;
    for (uint32_t i = 0; i < count && p + 6 <= end; i++) {
        struct bm_glyph g;
        unsigned code = p[0];
        g.adv = p[1]; g.bx = (int8_t)p[2]; g.by = (int8_t)p[3]; g.h = p[4]; g.w = p[5];
        p += 6;
        size_t bytes = (size_t)g.h * ((g.w + 7) / 8);
        if (p + bytes > end) break;
        g.rows = p;
        p += bytes;
        if (code < 256) face->g[code] = g;
    }
    f->bm = face;
    f->underline = !!underline;
    f->ascent = face->ascent; f->descent = face->descent; f->height = face->ascent + face->descent;
    f->leading = 0;
    long sum = 0, mx = 0; int cnt = 0;
    for (int b = 0; b < 256; b++) {
        const struct bm_glyph *g = &face->g[b];
        if (!g->adv && !(b >= 32 && b < 127)) g = &face->g['?'];
        if (!g->adv && b != 32) g = &face->g[32];
        f->adv16[b] = (int16_t)(g->adv * 16);
        if (b >= 32 && b < 127) {
            if (f->adv16[b] > mx) mx = f->adv16[b];
            if (b >= 'a' && b <= 'z') { sum += f->adv16[b]; cnt++; }
        }
    }
    f->ave_w = cnt ? (int)floor((double)sum / cnt / 16.0 + 0.5) : f->height / 2;
    f->max_w = mx ? (int)ceil((double)mx / 16.0) : f->height / 2;
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] bitmap face %s: %u glyphs, ascent %d, descent %d\n",
            file, count, face->ascent, face->descent);
    return f;
}

hwh_font_t *hwh_font_open(const char *face, int lf_height, int weight,
                          int italic, int underline) {
    static struct { char key[96]; hwh_font_t *f; } cache[48];
    char low[40];
    unsigned n = 0, k = 0;
    for (; face && face[k] && n + 1 < sizeof low; k++)
        if (!isspace((unsigned char)face[k])) low[n++] = (char)tolower((unsigned char)face[k]);
    low[n] = 0;

    /* UI bitmap faces (same as macOS: geneva10.bin / geneva12-bold.bin). */
    if (strstr(low, "sansserif") || strstr(low, "geneva") || strstr(low, "monaco") ||
        strstr(low, "chicago") || strstr(low, "system") || strstr(low, "arial") ||
        strstr(low, "helvetica")) {
        const char *bm_file = (lf_height == -9 || lf_height == 9) ? "geneva10.bin" : "geneva12-bold.bin";
        hwh_font_t *bf = open_bitmap(bm_file, underline);
        if (bf) return bf;
    }

    /* R-01: Script editor & caption serif bitmap strikes (shared GVB1 with macOS/Windows). */
    if ((strstr(low, "serif") && !strstr(low, "sans")) ||
        strstr(low, "times") || strstr(low, "newyork")) {
        int apx = lf_height < 0 ? -lf_height : lf_height;
        if (apx == 11 || apx == 12 || apx == 14) {
            int is_bold = weight >= 600;
            const char *sty = is_bold ? (italic ? "-bolditalic" : "-bold")
                                      : (italic ? "-italic" : "");
            char bm_file[48];
            snprintf(bm_file, sizeof bm_file, "times%d%s.bin", apx, sty);
            hwh_font_t *bf = open_bitmap(bm_file, underline);
            if (bf) return bf;
        }
    }

    int bold = weight >= 600;
    int pen = 100;
    int slant = italic ? 1 : 0;
    const char *file = "comic-sans-10px.otf";
    if (strstr(low, "markerfelt") || strstr(low, "marker-felt")) {
        file = "Marker Felt.ttf";
    } else if (strstr(low, "courier")) {
        file = courier_system_file(bold, italic, &slant);
    } else if (strstr(low, "serif") && !strstr(low, "sans")) {
        file = times_fallback(weight, italic, &slant);
        pen = 99;
    }

    char key[96];
    snprintf(key, sizeof key, "%s|%d|%d|%d", file, lf_height, slant, !!underline);
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (cache[i].f && !strcmp(cache[i].key, key)) return cache[i].f;

    if (!ft_init()) return NULL;
    char path[512];
    if (!find_font_file(file, path, sizeof path)) {
        static char reported[8][64]; static unsigned rn;
        for (unsigned i = 0; i < rn; i++) if (!strcmp(reported[i], file)) return NULL;
        if (rn < 8) snprintf(reported[rn++], sizeof reported[0], "%s", file);
        fprintf(stderr, "[font] fonts/%s not found (face \"%s\") — falling back to the bitmap font\n",
                file, face ? face : "");
        return NULL;
    }

    FT_Face ft = NULL;
    if (FT_New_Face(g_ft, path, 0, &ft) != 0 || !ft) return NULL;
    FT_Select_Charmap(ft, FT_ENCODING_UNICODE);

    double size = 12.0;
    if (lf_height > 0) {
        double span = (double)(ft->ascender - ft->descender);
        if (span > 0.0 && ft->units_per_EM > 0)
            size = (double)lf_height * (double)ft->units_per_EM / span;
        else
            size = (double)lf_height;
    } else if (lf_height < 0) {
        size = (double)(-lf_height);
    }
    int px = (int)floor(size + 0.5);
    if (px < 1) px = 1;
    FT_Set_Pixel_Sizes(ft, 0, (FT_UInt)px);

    hwh_font_t *f = calloc(1, sizeof *f);
    if (!f) { FT_Done_Face(ft); return NULL; }
    f->ft = ft;
    f->underline = !!underline;
    f->pen_num = pen;
    f->slant = slant;
    f->px_size = px;
    measure(f);

    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] \"%s\" -> %s, %d px (h=%d asc=%d desc=%d, weight %d%s%s, pen %d)\n",
            face ? face : "", file, px, f->height, f->ascent, f->descent,
            weight, italic ? ", italic" : "", underline ? ", underline" : "", f->pen_num);
    return f;
}

void hwh_font_metrics(const hwh_font_t *f, int *height, int *ascent, int *descent,
                      int *ext_leading, int *ave_char_w, int *max_char_w) {
    if (!f) return;
    if (height) *height = f->height;
    if (ascent) *ascent = f->ascent;
    if (descent) *descent = f->descent;
    if (ext_leading) *ext_leading = f->leading;
    if (ave_char_w) *ave_char_w = f->ave_w;
    if (max_char_w) *max_char_w = f->max_w;
}

long hwh_font_pen16(const hwh_font_t *f, const uint8_t *text, int len) {
    long sum = 0;
    for (int i = 0; i < len; i++) sum += f->adv16[text[i]];
    return sum;
}

int hwh_font_extent(const hwh_font_t *f, const uint8_t *text, int len) {
    return (int)((hwh_font_pen16(f, text, len) + 8) >> 4);
}

int hwh_font_draw(const hwh_font_t *f, const uint8_t *text, int len,
                  uint8_t *mask, int stride) {
    if (len <= 0) return 0;
    int adv = hwh_font_extent(f, text, len);
    if (!mask || stride < adv) return adv;
    for (int y = 0; y < f->height; y++)
        memset(mask + (size_t)y * stride, 0, (size_t)adv);

    if (f->bm) {
        long cum = 0;
        for (int i = 0; i < len; i++) {
            const struct bm_glyph *g = &f->bm->g[text[i]];
            if (!g->adv && text[i] != 32)
                g = (text[i] >= 32 && text[i] < 127) ? &f->bm->g[text[i]] : &f->bm->g['?'];
            int x = (int)((cum + 8) >> 4) + g->bx, y = f->ascent - g->by;
            cum += f->adv16[text[i]];
            for (int r = 0; r < g->h; r++) {
                int my = y + r;
                if (my < 0 || my >= f->height) continue;
                const uint8_t *row = g->rows + (size_t)r * ((g->w + 7) / 8);
                for (int c = 0; c < g->w; c++) {
                    int mx = x + c;
                    if (mx < 0 || mx >= adv) continue;
                    if ((row[c >> 3] >> (7 - (c & 7))) & 1) mask[(size_t)my * stride + mx] = 1;
                }
            }
        }
        if (f->underline && f->ascent + 1 < f->height)
            memset(mask + (size_t)(f->ascent + 1) * stride, 1, (size_t)adv);
        return adv;
    }

    apply_transform(f->ft, f->slant);
    long cum = 0;
    for (int i = 0; i < len; i++) {
        uint8_t b = text[i];
        int pen_x = (int)((cum + 8) >> 4);
        cum += f->adv16[b];
        FT_UInt g = f->glyph[b];
        if (!g) continue;
        if (FT_Load_Glyph(f->ft, g, FT_LOAD_RENDER | FT_LOAD_TARGET_NORMAL) != 0) continue;
        FT_GlyphSlot slot = f->ft->glyph;
        FT_Bitmap *bm = &slot->bitmap;
        int gx = pen_x + slot->bitmap_left;
        int gy = f->ascent - slot->bitmap_top;
        for (unsigned r = 0; r < bm->rows; r++) {
            int my = gy + (int)r;
            if (my < 0 || my >= f->height) continue;
            const uint8_t *row = bm->buffer + (size_t)r * (size_t)(bm->pitch >= 0 ? bm->pitch : -bm->pitch);
            for (unsigned c = 0; c < bm->width; c++) {
                int mx = gx + (int)c;
                if (mx < 0 || mx >= adv) continue;
                uint8_t cov = 0;
                if (bm->pixel_mode == FT_PIXEL_MODE_MONO)
                    cov = ((row[c >> 3] >> (7 - (c & 7))) & 1) ? 255 : 0;
                else
                    cov = row[c];
                if (cov > INK_THRESHOLD) mask[(size_t)my * stride + mx] = 1;
            }
        }
    }
    if (f->underline && f->ascent + 1 < f->height)
        memset(mask + (size_t)(f->ascent + 1) * stride, 1, (size_t)adv);
    return adv;
}
