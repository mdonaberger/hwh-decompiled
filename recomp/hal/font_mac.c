/* font_mac.c — the recomp's system fonts, rasterized with CoreText.
 *
 * The engine asks GDI for fonts by name through LOGFONTs. The Windows build
 * of HH16 asks for the Windows side of its face table (HH16.EXE
 * ConfigureGPortModule: Mac Monaco / Geneva / Chicago / Helvetica / "New
 * York" / Times against Win MS Sans Serif / Courier New / Arial / MS Serif)
 * plus the engine's own "Times" and "MarkerFeltThin-Plain" (MAIN16.DLL
 * 0x8f645 / 0x8f64c). The golden masters are the Mac build, so each Windows
 * request resolves to the face the Mac build drew with:
 *
 *   "MS Serif", "Times", "New York"   → Times New Roman, the system's. The
 *       caption and text face: the original's caption grid (golden frame
 *       f00040) is a 9 px 'T' crossbar, 10 cap rows, 7 x-height rows and a
 *       3-row descender — the proportions of Times New Roman at 14 px (cap
 *       9.3, x-height 6.3, descender 3.0).
 *   "Arial", "Helvetica"              → Helvetica
 *   "MS Sans Serif", Geneva, Monaco,
 *   Chicago, System                   → Geneva   [INFERENCE: the Mac UI face]
 *   "Courier New", Courier            → Courier
 *   "MarkerFeltThin-Plain"            → fonts/Marker Felt.ttf (the overlay face)
 *   anything else                     → fonts/comic-sans-10px.otf
 *
 * Times New Roman is the measured face and cannot ship in the repo: it comes
 * from the system, and where the system lacks it the serif requests fall
 * back to the tracked fonts/TimesLTStd-*.otf family (checked by PostScript
 * name — CTFontCreateWithName otherwise answers Helvetica without a word).
 *
 * THE PEN. A string advances by the natural per-character advance (no
 * kerning) under its face's pen factor, in 1/16 px fixed point, and every
 * glyph lands on the rounded cumulative pen. The serif faces carry ×0.99:
 * the original's ink widths are the natural Times-14 advances times 0.99
 * (the frozen baselines' law; 25/25 caption pages measured on the original
 * capture). The first caption, "Today was the day that Susan had been
 * dreading all year.", is 321.5 px natural, 317.8 under the pen, and sits
 * centered at x 161..473 in the golden.
 *
 * Glyphs are rendered 1-bit (a coverage threshold on an antialiased
 * raster), matching the game's 256-color, unantialiased text. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <ctype.h>

#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <CoreText/CoreText.h>

#include "font_mac.h"

/* a bitmap face — the original's own screen bitmaps (tools/geneva_bdat.py
 * reads them out of Apple's Geneva.ttf; tools/geneva_bold_extract.py cuts the
 * bold face, which that font lacks, from the owner's goldens). A GVB1 file:
 * u32 magic, ascent, descent, count, then per glyph u8 char, u8 advance,
 * i8 bearingX, u8 bearingY, u8 height, u8 width and height rows of
 * (width + 7) / 8 bytes, the top row first, the ink in the high bits. */
struct bm_glyph { uint8_t adv; int8_t bx, by; uint8_t h, w; const uint8_t *rows; };
struct bm_face { int ascent, descent; struct bm_glyph g[256]; uint8_t *data; };

struct hwh_font {
    CTFontRef ct;
    const struct bm_face *bm;  /* set: the face is a bitmap one and ct is NULL */
    int height, ascent, descent, leading, max_w, ave_w;
    int underline;
    int pen_num;             /* the pen factor, in hundredths (100 = natural) */
    uint16_t glyph[256];     /* per byte of the game's CP1252 text */
    int16_t adv16[256];      /* its pen advance, 1/16 px */
};

#define INK_THRESHOLD 128       /* of 255: a pixel is ink when covered at least half */

/* 0x80..0x9F of Windows Latin 1; the five undefined bytes stay controls */
static const uint16_t cp1252_hi[32] = {
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F,
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178
};

static UniChar cp1252(uint8_t b)
{
    return (b < 0x80 || b >= 0xA0) ? (UniChar)b : cp1252_hi[b - 0x80];
}

static int find_font_file(const char *name, char *out, size_t cap)
{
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

/* where a face comes from */
struct source {
    CFStringRef sys;         /* a system font's PostScript name ... */
    const char *file;        /* ... or else a file in fonts/ */
    int pen;                 /* the pen factor, hundredths */
    int slant;               /* its italic has to be synthesized */
};

/* the engine's face name (lower-case, no spaces) → a font */
static struct source resolve(const char *low, int weight, int italic)
{
    struct source s = { NULL, "comic-sans-10px.otf", 100, 1 };
    int bold = weight >= 600;
    if (strstr(low, "markerfelt") || strstr(low, "marker-felt")) {
        s.file = "Marker Felt.ttf";
    } else if (strstr(low, "courier")) {
        s.sys = bold ? (italic ? CFSTR("Courier-BoldOblique") : CFSTR("Courier-Bold"))
                     : (italic ? CFSTR("Courier-Oblique") : CFSTR("Courier"));
        s.slant = 0;
    } else if (strstr(low, "arial") || strstr(low, "helvetica")) {
        s.sys = bold ? (italic ? CFSTR("Helvetica-BoldOblique") : CFSTR("Helvetica-Bold"))
                     : (italic ? CFSTR("Helvetica-Oblique") : CFSTR("Helvetica"));
        s.slant = 0;
    } else if ((strstr(low, "serif") && !strstr(low, "sans")) || strstr(low, "times") || strstr(low, "newyork")) {
        /* the text face: Times New Roman, else the tracked Times family */
        s.sys = bold ? (italic ? CFSTR("TimesNewRomanPS-BoldItalicMT") : CFSTR("TimesNewRomanPS-BoldMT"))
                     : (italic ? CFSTR("TimesNewRomanPS-ItalicMT") : CFSTR("TimesNewRomanPSMT"));
        s.pen = 99;
        s.slant = 0;
    } else if (strstr(low, "chicago")) {
        s.sys = CFSTR("Chicago");         /* the Mac system font: the controls' own text */
    } else if (strstr(low, "sansserif") || strstr(low, "geneva") || strstr(low, "monaco") ||
               strstr(low, "system")) {
        s.sys = CFSTR("Geneva");
    }
    return s;
}

/* the tracked Times family a serif request falls back to where the system
 * has no Times New Roman */
static const char *times_fallback(int weight, int italic, int *slant)
{
    if (italic && weight >= 600) { *slant = 0; return "TimesLTStd-SemiboldItalic.otf"; }
    *slant = italic;
    if (weight >= 800) return "TimesLTStd-ExtraBold.otf";
    if (weight >= 700) return "TimesLTStd-Bold.otf";
    if (weight >= 600) return "TimesLTStd-Semibold.otf";
    return "TimesLTStd-Roman.otf";
}

/* A system face by PostScript name, or NULL when the system lacks it: CoreText
 * substitutes Helvetica for an unknown name without reporting it. */
static CTFontRef open_system(CFStringRef psname, CGFloat size, const CGAffineTransform *mtx)
{
    CTFontRef ct = CTFontCreateWithName(psname, size, mtx);
    if (!ct) return NULL;
    CFStringRef ps = CTFontCopyPostScriptName(ct);
    int ok = ps && CFEqual(ps, psname);
    if (ps) CFRelease(ps);
    if (!ok) { CFRelease(ct); return NULL; }
    return ct;
}

static CTFontRef open_file(const char *file, CGFloat size, const CGAffineTransform *mtx)
{
    char path[512];
    if (!find_font_file(file, path, sizeof path)) return NULL;
    CGDataProviderRef dp = CGDataProviderCreateWithFilename(path);
    if (!dp) return NULL;
    CGFontRef cg = CGFontCreateWithDataProvider(dp);
    CGDataProviderRelease(dp);
    if (!cg) return NULL;
    CTFontRef ct = CTFontCreateWithGraphicsFont(cg, size, mtx, NULL);
    CGFontRelease(cg);
    return ct;
}

/* the em size whose (ascent + descent) is `cell` px at 100 px: CoreText
 * metrics scale linearly with the size */
static CGFloat size_for_cell(CTFontRef probe, int cell)
{
    CGFloat h = CTFontGetAscent(probe) + CTFontGetDescent(probe);
    return (cell <= 0 || h <= 0) ? (CGFloat)(cell > 0 ? cell : 12) : (CGFloat)cell * 100.0 / h;
}

static void measure(hwh_font_t *f)
{
    /* The line box in whole pixels, rounded to nearest: Times New Roman at
     * 14 px (ascent 12.48, descent 3.03) is 12 above and 3 below, a 15-row
     * cell. The engine places a caption's baseline at 328 − tmDescent and
     * the GPort layer takes the ascent off for TextOut, so the caption's ink
     * lands on frame rows 315..325 — the golden's rows 313..325 under the
     * measured alignment (our row r is the golden's row r + 82 in its
     * 1280×768 frame, i.e. row r − 2 of the (316,84) crop). */
    f->ascent = (int)floor(CTFontGetAscent(f->ct) + 0.5);
    f->descent = (int)floor(CTFontGetDescent(f->ct) + 0.5);
    f->height = f->ascent + f->descent;
    f->leading = (int)floor(CTFontGetLeading(f->ct) + 0.5);
    /* every byte's glyph and pen advance */
    long sum = 0, mx = 0; int cnt = 0;
    for (int b = 0; b < 256; b++) {
        UniChar u = cp1252((uint8_t)b);
        CGGlyph g = 0;
        CGSize a = { 0, 0 };
        if (CTFontGetGlyphsForCharacters(f->ct, &u, &g, 1) && g)
            CTFontGetAdvancesForGlyphs(f->ct, kCTFontOrientationHorizontal, &g, &a, 1);
        f->glyph[b] = g;
        f->adv16[b] = (int16_t)floor(a.width * (double)f->pen_num * 16.0 / 100.0 + 0.5);
        if (b >= 32 && b < 127) {
            if (f->adv16[b] > mx) mx = f->adv16[b];
            if (b >= 'a' && b <= 'z') { sum += f->adv16[b]; cnt++; }
        }
    }
    /* tmAveCharWidth is the mean of a–z, tmMaxCharWidth the widest of the
     * printable set (Win16) */
    f->ave_w = cnt ? (int)floor((double)sum / cnt / 16.0 + 0.5) : f->height / 2;
    f->max_w = mx ? (int)ceil(mx / 16.0) : f->height / 2;
}

/* A GVB1 face from fonts/, as a font of this module: cached per file and
 * underline flag; NULL when the file is not there or is not a face. Every
 * byte of the game's text has an entry (those past ASCII take the question
 * mark's). */
static hwh_font_t *open_bitmap(const char *file, int underline)
{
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
    face->data = malloc((size_t)data_len);
    if (!face || !f || !face->data || !data_len ||
        fread(face->data, 1, (size_t)data_len, fp) != (size_t)data_len) {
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
    f->max_w = mx ? (int)ceil(mx / 16.0) : f->height / 2;
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] bitmap face %s: %u glyphs, ascent %d, descent %d\n", file, count, face->ascent, face->descent);
    return f;
}

hwh_font_t *hwh_font_open(const char *face, int lf_height, int weight,
                          int italic, int underline)
{
    static struct { char key[96]; hwh_font_t *f; } cache[48];
    char low[40];
    unsigned n = 0, k = 0;
    for (; face && face[k] && n + 1 < sizeof low; k++)
        if (!isspace((unsigned char)face[k])) low[n++] = (char)tolower((unsigned char)face[k]);
    low[n] = 0;

    struct source src = resolve(low, weight, italic);
    char what[64];               /* what the request resolves to: the cache key's face */
    if (src.sys) {
        if (!CFStringGetCString(src.sys, what, sizeof what, kCFStringEncodingASCII))
            snprintf(what, sizeof what, "?");
    } else {
        snprintf(what, sizeof what, "%s", src.file);
    }
    char key[96];
    snprintf(key, sizeof key, "%s|%d|%d|%d", what, lf_height, italic && src.slant, !!underline);
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (cache[i].f && !strcmp(cache[i].key, key)) return cache[i].f;

    /* The UI face is the original's own screen bitmaps. The Mac build drew
     * its editor in Geneva 12 bold (labels, fields, buttons, menu items) and
     * its small captions in Geneva 10 plain (the Character bar's role and
     * hobby, golden/editor-portion): the engine's 10 px "MS Sans Serif" is
     * the one, its 9 px the other. Without the files, CoreText's Geneva. */
    if (strstr(low, "sansserif") || strstr(low, "geneva") || strstr(low, "monaco") ||
        strstr(low, "chicago") || strstr(low, "system") || strstr(low, "arial") ||
        strstr(low, "helvetica")) {                        /* Arial 12 bold is the engine's dialog label font; the Mac drew them in the bold face */
        const char *bm_file = (lf_height == -9 || lf_height == 9) ? "geneva10.bin" : "geneva12-bold.bin";
        hwh_font_t *bf = open_bitmap(bm_file, underline);
        if (bf) return bf;
    }

    /* R-01: Script editor & caption serif faces — exact Classic Mac Times
     * 1-bit bitmap strikes (GVB1, generated by tools/times_gvb1.c from Apple
     * Times.ttc). Identical pixel-for-pixel across macOS, Linux, and Windows. */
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

    /* a face without an italic takes a slanting matrix for one */
    CGAffineTransform mtx = CGAffineTransformIdentity;
    if (italic && src.slant) mtx = CGAffineTransformMake(1, 0, 0.2, 1, 0, 0);

    /* the size: LOGFONT height < 0 is the character height in px, > 0 the
     * cell height, 0 a default */
    CGFloat size = 12.0;
    CTFontRef ct = NULL;
    if (src.sys) {
        if (lf_height > 0) {
            CTFontRef probe = open_system(src.sys, 100.0, NULL);
            if (probe) { size = size_for_cell(probe, lf_height); CFRelease(probe); }
            else size = (CGFloat)lf_height;
        } else if (lf_height < 0) {
            size = (CGFloat)(-lf_height);
        }
        ct = open_system(src.sys, size, &mtx);
        if (!ct) {
            /* no such system face: the serif requests take the tracked Times
             * family, everything else the small outline */
            if (src.pen == 99) src.file = times_fallback(weight, italic, &src.slant);
            else src.file = "comic-sans-10px.otf";
            mtx = (italic && src.slant) ? CGAffineTransformMake(1, 0, 0.2, 1, 0, 0)
                                        : CGAffineTransformIdentity;
        }
    }
    if (!ct) {
        if (lf_height > 0) {
            CTFontRef probe = open_file(src.file, 100.0, NULL);
            if (probe) { size = size_for_cell(probe, lf_height); CFRelease(probe); }
            else size = (CGFloat)lf_height;
        } else if (lf_height < 0) {
            size = (CGFloat)(-lf_height);
        }
        ct = open_file(src.file, size, &mtx);
    }
    if (!ct) {
        static char reported[8][64]; static unsigned rn;
        for (unsigned i = 0; i < rn; i++) if (!strcmp(reported[i], src.file)) return NULL;
        if (rn < 8) snprintf(reported[rn++], sizeof reported[0], "%s", src.file);
        fprintf(stderr, "[font] fonts/%s not found (face \"%s\") — falling back to the bitmap font\n",
                src.file, face ? face : "");
        return NULL;
    }
    hwh_font_t *f = calloc(1, sizeof *f);
    if (!f) { CFRelease(ct); return NULL; }
    f->ct = ct;
    f->underline = !!underline;
    f->pen_num = src.pen;
    measure(f);
    /* cache the open font; the CoreText object stays alive for the process */
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] \"%s\" -> %s, %d px (h=%d asc=%d desc=%d, weight %d%s%s, pen %d)\n",
            face ? face : "", what, (int)(CTFontGetSize(f->ct) + 0.5), f->height, f->ascent,
            f->descent, weight, italic ? ", italic" : "", underline ? ", underline" : "",
            f->pen_num);
    return f;
}

void hwh_font_metrics(const hwh_font_t *f, int *height, int *ascent, int *descent,
                      int *ext_leading, int *ave_char_w, int *max_char_w)
{
    if (!f) return;
    if (height) *height = f->height;
    if (ascent) *ascent = f->ascent;
    if (descent) *descent = f->descent;
    if (ext_leading) *ext_leading = f->leading;
    if (ave_char_w) *ave_char_w = f->ave_w;
    if (max_char_w) *max_char_w = f->max_w;
}

/* the pen's total for `len` bytes, in 1/16 px */
long hwh_font_pen16(const hwh_font_t *f, const uint8_t *text, int len)
{
    long sum = 0;
    for (int i = 0; i < len; i++) sum += f->adv16[text[i]];
    return sum;
}

/* the pen's total for `len` bytes, in whole pixels */
int hwh_font_extent(const hwh_font_t *f, const uint8_t *text, int len)
{
    return (int)((hwh_font_pen16(f, text, len) + 8) >> 4);
}

int hwh_font_draw(const hwh_font_t *f, const uint8_t *text, int len,
                  uint8_t *mask, int stride)
{
    enum { PAD = 4, RUN = 256 };   /* PAD columns on the left absorb a negative bearing */
    if (len <= 0) return 0;
    int adv = hwh_font_extent(f, text, len);
    if (!mask || stride < adv) return adv;
    for (int y = 0; y < f->height; y++)
        memset(mask + (size_t)y * stride, 0, (size_t)adv);
    if (f->bm) {                      /* the bitmap face: each glyph on the rounded cumulative pen, its top ascent − bearingY rows down */
        long cum = 0;
        for (int i = 0; i < len; i++) {
            const struct bm_glyph *g = &f->bm->g[text[i]];
            if (!g->adv && text[i] != 32) g = text[i] >= 32 && text[i] < 127 ? &f->bm->g[text[i]] : &f->bm->g['?'];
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
    int W = adv + 2 * PAD, H = f->height + 2;
    uint8_t *buf = calloc((size_t)W * H, 1);
    CGContextRef ctx = CGBitmapContextCreate(buf, W, H, 8, W, NULL, kCGImageAlphaOnly);
    if (ctx) {
        CGContextSetShouldAntialias(ctx, true);
        CGContextSetShouldSmoothFonts(ctx, false);
        CGContextSetTextMatrix(ctx, CGAffineTransformIdentity);
        /* The raster: an alpha-only mask (CoreText's coverage, 0..255), memory
         * row 0 = the top row (CG's origin is the bottom-left, so text drawn
         * y-up lands upright in memory). Not a DeviceGray context: on macOS 26
         * CoreText draws nothing into one — measured for every face in fonts/,
         * 0 bytes of ink against 428 for this — and with it every string the
         * game drew in a selected font was blank (its captions, its script
         * pane). The baseline sits `ascent` rows below the top (GDI: y +
         * tmAscent); each glyph lands on the rounded cumulative pen. */
        long cum = 0;
        for (int i = 0; i < len; i += RUN) {
            int n = (len - i) < RUN ? (len - i) : RUN;
            CGGlyph glyphs[RUN];
            CGPoint pos[RUN];
            for (int k = 0; k < n; k++) {
                uint8_t b = text[i + k];
                glyphs[k] = f->glyph[b];
                pos[k] = CGPointMake((CGFloat)(PAD + ((cum + 8) >> 4)), (CGFloat)(H - f->ascent));
                cum += f->adv16[b];
            }
            CTFontDrawGlyphs(f->ct, glyphs, pos, (CFIndex)n, ctx);
        }
        CGContextRelease(ctx);
    }
    for (int y = 0; y < f->height; y++)
        for (int x = 0; x < adv; x++)
            if (buf[(size_t)y * W + x + PAD] > INK_THRESHOLD) mask[(size_t)y * stride + x] = 1;
    free(buf);
    if (f->underline && f->ascent + 1 < f->height)
        memset(mask + (size_t)(f->ascent + 1) * stride, 1, (size_t)adv);
    return adv;
}
