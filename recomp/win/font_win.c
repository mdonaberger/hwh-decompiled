/* font_win.c — Windows HAL: GVB1 bitmap UI faces (geneva10.bin, geneva12-bold.bin)
 * plus Win32 GDI TrueType/OpenType rasterization (registering bundled fonts/
 * privately via AddFontResourceExA). Implements recomp/hal/font_mac.h. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "../hal/font_mac.h"

struct bm_glyph { uint8_t adv; int8_t bx, by; uint8_t h, w; const uint8_t *rows; };
struct bm_face  { int ascent, descent; struct bm_glyph g[256]; uint8_t *data; };

struct hwh_font {
    HFONT hfont;
    const struct bm_face *bm;  /* set: bitmap face, hfont is NULL */
    int height, ascent, descent, leading, max_w, ave_w;
    int underline;
    int pen_num;               /* pen factor in hundredths (100 = natural) */
    int16_t adv16[256];        /* pen advance in 1/16 px */
};

#define INK_THRESHOLD 128

static const uint16_t cp1252_hi[32] = {
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F,
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178
};

static WCHAR cp1252(uint8_t b) {
    return (b < 0x80 || b >= 0xA0) ? (WCHAR)b : (WCHAR)cp1252_hi[b - 0x80];
}

static int find_font_file(const char *name, char *out, size_t cap) {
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

static void register_bundled_fonts_once(void) {
    static int done;
    if (done) return;
    done = 1;
    static const char *const files[] = {
        "Marker Felt.ttf",
        "comic-sans-10px.otf",
        "TimesLTStd-Roman.otf",
        "TimesLTStd-Bold.otf",
        "TimesLTStd-Semibold.otf",
        "TimesLTStd-SemiboldItalic.otf",
        "TimesLTStd-ExtraBold.otf",
        NULL
    };
    for (int i = 0; files[i]; i++) {
        char path[512];
        if (find_font_file(files[i], path, sizeof path))
            AddFontResourceExA(path, FR_PRIVATE, 0);
    }
}

static HDC scratch_dc(void) {
    static HDC dc;
    if (!dc) dc = CreateCompatibleDC(NULL);
    return dc;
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
    struct bm_face *face = (struct bm_face *)calloc(1, sizeof *face);
    hwh_font_t *f = (hwh_font_t *)calloc(1, sizeof *f);
    if (!face || !f || data_len <= 0) { free(face); free(f); fclose(fp); return NULL; }
    face->data = (uint8_t *)malloc((size_t)data_len);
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

static void measure_gdi(hwh_font_t *f) {
    HDC dc = scratch_dc();
    HGDIOBJ old = SelectObject(dc, f->hfont);
    TEXTMETRICW tm;
    memset(&tm, 0, sizeof tm);
    GetTextMetricsW(dc, &tm);
    f->ascent  = tm.tmAscent > 0 ? tm.tmAscent : 10;
    f->descent = tm.tmDescent >= 0 ? tm.tmDescent : 2;
    f->height  = f->ascent + f->descent;
    if (f->height < 1) f->height = 1;
    f->leading = tm.tmExternalLeading;

    long sum = 0, mx = 0; int cnt = 0;
    for (int b = 0; b < 256; b++) {
        WCHAR u = cp1252((uint8_t)b);
        ABCFLOAT abcf;
        double adv = 0.0;
        if (GetCharABCWidthsFloatW(dc, u, u, &abcf)) {
            adv = (double)(abcf.abcfA + abcf.abcfB + abcf.abcfC);
        } else {
            int w = 0;
            if (GetCharWidth32W(dc, u, u, &w)) adv = (double)w;
        }
        if (adv < 0.0) adv = 0.0;
        f->adv16[b] = (int16_t)floor(adv * (double)f->pen_num * 16.0 / 100.0 + 0.5);
        if (b >= 32 && b < 127) {
            if (f->adv16[b] > mx) mx = f->adv16[b];
            if (b >= 'a' && b <= 'z') { sum += f->adv16[b]; cnt++; }
        }
    }
    f->ave_w = cnt ? (int)floor((double)sum / cnt / 16.0 + 0.5) : (tm.tmAveCharWidth > 0 ? tm.tmAveCharWidth : f->height / 2);
    f->max_w = mx ? (int)ceil((double)mx / 16.0) : (tm.tmMaxCharWidth > 0 ? tm.tmMaxCharWidth : f->height / 2);
    SelectObject(dc, old);
}

hwh_font_t *hwh_font_open(const char *face, int lf_height, int weight,
                          int italic, int underline) {
    static struct { char key[96]; hwh_font_t *f; } cache[48];
    register_bundled_fonts_once();

    char low[40];
    unsigned n = 0, k = 0;
    for (; face && face[k] && n + 1 < sizeof low; k++)
        if (!isspace((unsigned char)face[k])) low[n++] = (char)tolower((unsigned char)face[k]);
    low[n] = 0;

    if (strstr(low, "sansserif") || strstr(low, "geneva") || strstr(low, "monaco") ||
        strstr(low, "chicago") || strstr(low, "system") || strstr(low, "arial") ||
        strstr(low, "helvetica")) {
        const char *bm_file = (lf_height == -9 || lf_height == 9) ? "geneva10.bin" : "geneva12-bold.bin";
        hwh_font_t *bf = open_bitmap(bm_file, underline);
        if (bf) return bf;
    }

    /* R-01: Script editor & caption serif bitmap strikes (shared GVB1 with macOS/Linux). */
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

    const WCHAR *win_face = L"Comic Sans 10px";
    const char  *tag      = "Comic Sans 10px";
    int pen = 100;
    if (strstr(low, "markerfelt") || strstr(low, "marker-felt")) {
        win_face = L"Marker Felt";
        tag = "Marker Felt";
    } else if (strstr(low, "courier")) {
        win_face = L"Courier New";
        tag = "Courier New";
    } else if (strstr(low, "serif") && !strstr(low, "sans")) {
        win_face = L"Times New Roman";
        tag = "Times New Roman";
        pen = 99;
    } else if (strstr(low, "arial") || strstr(low, "helvetica")) {
        win_face = L"Arial";
        tag = "Arial";
    }

    char key[96];
    snprintf(key, sizeof key, "%s|%d|%d|%d|%d", tag, lf_height, weight, !!italic, !!underline);
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (cache[i].f && !strcmp(cache[i].key, key)) return cache[i].f;

    int h = lf_height ? lf_height : -12;
    HFONT hf = CreateFontW(
        h, 0, 0, 0,
        weight > 0 ? weight : FW_NORMAL,
        italic ? TRUE : FALSE,
        FALSE, /* underline drawn explicitly at ascent+1 */
        FALSE,
        DEFAULT_CHARSET,
        OUT_TT_PRECIS,
        CLIP_DEFAULT_PRECIS,
        ANTIALIASED_QUALITY,
        DEFAULT_PITCH | FF_DONTCARE,
        win_face);
    if (!hf) return NULL;

    hwh_font_t *f = (hwh_font_t *)calloc(1, sizeof *f);
    if (!f) { DeleteObject(hf); return NULL; }
    f->hfont = hf;
    f->underline = !!underline;
    f->pen_num = pen;
    measure_gdi(f);

    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] \"%s\" -> %s, lf=%d (h=%d asc=%d desc=%d, weight %d%s%s, pen %d)\n",
            face ? face : "", tag, h, f->height, f->ascent, f->descent,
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
    enum { PAD = 4 };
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

    int W = adv + 2 * PAD;
    int H = f->height + 2;
    BITMAPINFO bi;
    memset(&bi, 0, sizeof bi);
    bi.bmiHeader.biSize        = sizeof bi.bmiHeader;
    bi.bmiHeader.biWidth       = W;
    bi.bmiHeader.biHeight      = -H; /* top-down */
    bi.bmiHeader.biPlanes      = 1;
    bi.bmiHeader.biBitCount    = 32;
    bi.bmiHeader.biCompression = BI_RGB;

    void *bits = NULL;
    HDC dc = scratch_dc();
    HBITMAP bmp = CreateDIBSection(dc, &bi, DIB_RGB_COLORS, &bits, NULL, 0);
    if (!bmp || !bits) return adv;
    memset(bits, 0, (size_t)W * (size_t)H * 4);

    HGDIOBJ old_bmp = SelectObject(dc, bmp);
    HGDIOBJ old_fnt = SelectObject(dc, f->hfont);
    SetBkMode(dc, TRANSPARENT);
    SetTextColor(dc, RGB(255, 255, 255));
    SetTextAlign(dc, TA_TOP | TA_LEFT);

    long cum = 0;
    for (int i = 0; i < len; i++) {
        WCHAR ch = cp1252(text[i]);
        int x = PAD + (int)((cum + 8) >> 4);
        cum += f->adv16[text[i]];
        ExtTextOutW(dc, x, 0, 0, NULL, &ch, 1, NULL);
    }
    GdiFlush();

    const uint8_t *px = (const uint8_t *)bits;
    for (int y = 0; y < f->height; y++) {
        const uint8_t *row = px + (size_t)y * (size_t)W * 4;
        for (int x = 0; x < adv; x++) {
            const uint8_t *c = row + (size_t)(x + PAD) * 4;
            int cov = (c[0] + c[1] + c[2]) / 3;
            if (cov > INK_THRESHOLD) mask[(size_t)y * stride + x] = 1;
        }
    }

    SelectObject(dc, old_fnt);
    SelectObject(dc, old_bmp);
    DeleteObject(bmp);

    if (f->underline && f->ascent + 1 < f->height)
        memset(mask + (size_t)(f->ascent + 1) * stride, 1, (size_t)adv);
    return adv;
}
