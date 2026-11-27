/* font_mac.c — the recomp's system fonts, loaded from fonts/ in the repo
 * root and rasterized with CoreText.
 *
 * The engine asks GDI for fonts by name through LOGFONTs (face names from
 * its own table: "MarkerFeltThin-Plain", "Times", "Arial", "Helvetica",
 * "Courier New", "System", "Chicago", "Geneva"). This module resolves those
 * requests onto the files in fonts/:
 *   Marker Felt            → the text-overlay face (the engine's
 *                            "MarkerFeltThin-Plain")
 *   TimesLTStd-<weight>    → the composer face ("Times" / "Times New
 *                            Roman"), by LOGFONT weight and italic
 *   comic-sans-10px        → every other face (the small UI text)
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

struct hwh_font {
    CTFontRef ct;
    int height, ascent, descent, leading, max_w, ave_w;
    int underline;
};

#define INK_THRESHOLD 110        /* of 255: a little under half, to keep thin strokes */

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

/* the engine's face name → a file in fonts/ */
static const char *pick_file(const char *face, int weight, int italic, int *is_italic_file)
{
    char low[40];
    unsigned n = 0, k = 0;
    for (; face[k] && n + 1 < sizeof low; k++)
        if (!isspace((unsigned char)face[k])) low[n++] = (char)tolower((unsigned char)face[k]);
    low[n] = 0;
    *is_italic_file = 0;
    if (strstr(low, "markerfelt") || strstr(low, "marker-felt")) return "Marker Felt.ttf";
    if (strstr(low, "times")) {
        if (italic && weight >= 600) { *is_italic_file = 1; return "TimesLTStd-SemiboldItalic.otf"; }
        if (weight >= 800) return "TimesLTStd-ExtraBold.otf";
        if (weight >= 700) return "TimesLTStd-Bold.otf";
        if (weight >= 600) return "TimesLTStd-Semibold.otf";
        return "TimesLTStd-Roman.otf";
    }
    return "comic-sans-10px.otf";
}

/* the pixel size whose (ascent + descent) is `cell` px: CoreText metrics
 * scale linearly with the point size */
static CGFloat size_for_cell(CGFontRef cg, int cell)
{
    if (cell <= 0) return 12;
    CTFontRef probe = CTFontCreateWithGraphicsFont(cg, 100.0, NULL, NULL);
    CGFloat h = CTFontGetAscent(probe) + CTFontGetDescent(probe);
    CFRelease(probe);
    if (h <= 0) return (CGFloat)cell;
    return (CGFloat)cell * 100.0 / h;
}

static void measure(hwh_font_t *f)
{
    CGFloat asc = CTFontGetAscent(f->ct), desc = CTFontGetDescent(f->ct);
    f->ascent = (int)ceil(asc);
    f->descent = (int)ceil(desc);
    f->height = f->ascent + f->descent;
    f->leading = (int)floor(CTFontGetLeading(f->ct) + 0.5);
    /* average width of a–z and the widest of the printable set (Win16
     * tmAveCharWidth / tmMaxCharWidth) */
    enum { N = 95 };
    UniChar u[N]; CGGlyph g[N]; CGSize a[N];
    for (int i = 0; i < N; i++) u[i] = (UniChar)(32 + i);
    f->max_w = f->ave_w = f->height / 2;
    if (CTFontGetGlyphsForCharacters(f->ct, u, g, N)) {
        CTFontGetAdvancesForGlyphs(f->ct, kCTFontOrientationHorizontal, g, a, N);
        CGFloat mx = 0, sum = 0; int cnt = 0;
        for (int i = 0; i < N; i++) {
            if (!g[i]) continue;
            if (a[i].width > mx) mx = a[i].width;
            if (u[i] >= 'a' && u[i] <= 'z') { sum += a[i].width; cnt++; }
        }
        if (mx > 0) f->max_w = (int)ceil(mx);
        if (cnt) f->ave_w = (int)floor(sum / cnt + 0.5);
    }
}

hwh_font_t *hwh_font_open(const char *face, int lf_height, int weight,
                          int italic, int underline)
{
    static struct { char key[96]; hwh_font_t *f; } cache[48];
    int italic_file;
    const char *file = pick_file(face ? face : "", weight, italic, &italic_file);
    char key[96];
    snprintf(key, sizeof key, "%s|%d|%d|%d", file, lf_height, italic && !italic_file, !!underline);
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (cache[i].f && !strcmp(cache[i].key, key)) return cache[i].f;

    char path[512];
    if (!find_font_file(file, path, sizeof path)) {
        static char reported[8][64]; static unsigned rn;
        for (unsigned i = 0; i < rn; i++) if (!strcmp(reported[i], file)) return NULL;
        if (rn < 8) snprintf(reported[rn++], sizeof reported[0], "%s", file);
        fprintf(stderr, "[font] fonts/%s not found (face \"%s\") — falling back to the bitmap font\n",
                file, face ? face : "");
        return NULL;
    }
    CGDataProviderRef dp = CGDataProviderCreateWithFilename(path);
    if (!dp) return NULL;
    CGFontRef cg = CGFontCreateWithDataProvider(dp);
    CGDataProviderRelease(dp);
    if (!cg) return NULL;
    CGFloat size = (lf_height < 0) ? (CGFloat)(-lf_height)
                  : (lf_height > 0) ? size_for_cell(cg, lf_height) : 12.0;
    CGAffineTransform mtx = CGAffineTransformIdentity;
    if (italic && !italic_file) mtx = CGAffineTransformMake(1, 0, 0.2, 1, 0, 0);
    CTFontRef ct = CTFontCreateWithGraphicsFont(cg, size, &mtx, NULL);
    CGFontRelease(cg);
    if (!ct) return NULL;
    hwh_font_t *f = calloc(1, sizeof *f);
    if (!f) { CFRelease(ct); return NULL; }
    f->ct = ct;
    f->underline = !!underline;
    measure(f);
    /* cache the open font; the CoreText object stays alive for the process */
    for (unsigned i = 0; i < sizeof cache / sizeof cache[0]; i++)
        if (!cache[i].f) { cache[i].f = f; snprintf(cache[i].key, sizeof cache[i].key, "%s", key); break; }
    fprintf(stderr, "[font] \"%s\" -> %s, %d px (h=%d asc=%d desc=%d, weight %d%s%s)\n",
            face ? face : "", file, (int)(size + 0.5), f->height, f->ascent, f->descent,
            weight, italic ? ", italic" : "", underline ? ", underline" : "");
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

/* build the line for `text`; returns the advance width (px, rounded up) */
static int make_line(const hwh_font_t *f, const uint8_t *text, int len, CTLineRef *line)
{
    *line = NULL;
    if (len <= 0) return 0;
    CFStringRef s = CFStringCreateWithBytes(kCFAllocatorDefault, text, len,
                                            kCFStringEncodingWindowsLatin1, false);
    if (!s) return 0;
    CFMutableDictionaryRef attrs = CFDictionaryCreateMutable(
        kCFAllocatorDefault, 1, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CFDictionaryAddValue(attrs, kCTFontAttributeName, f->ct);
    CFAttributedStringRef as = CFAttributedStringCreate(kCFAllocatorDefault, s, attrs);
    CFRelease(attrs);
    CFRelease(s);
    if (!as) return 0;
    *line = CTLineCreateWithAttributedString(as);
    CFRelease(as);
    if (!*line) return 0;
    double w = CTLineGetTypographicBounds(*line, NULL, NULL, NULL);
    int adv = (int)ceil(w - 1e-6);
    return adv > 0 ? adv : 1;
}

int hwh_font_extent(const hwh_font_t *f, const uint8_t *text, int len)
{
    CTLineRef line;
    int adv = make_line(f, text, len, &line);
    if (line) CFRelease(line);
    return adv;
}

int hwh_font_draw(const hwh_font_t *f, const uint8_t *text, int len,
                  uint8_t *mask, int stride)
{
    CTLineRef line;
    int adv = make_line(f, text, len, &line);
    if (!line) return adv;
    if (mask && stride >= adv) {
        for (int y = 0; y < f->height; y++)
            memset(mask + (size_t)y * stride, 0, (size_t)adv);
        /* the raster: 8-bit gray, memory row 0 = the top row (CG's origin
         * is the bottom-left, so text drawn y-up lands upright in memory) */
        int W = adv + 4, H = f->height + 2;
        uint8_t *buf = calloc((size_t)W * H, 1);
        CGColorSpaceRef cs = CGColorSpaceCreateDeviceGray();
        CGContextRef ctx = CGBitmapContextCreate(buf, W, H, 8, W, cs, kCGImageAlphaNone);
        if (ctx) {
            CGContextSetGrayFillColor(ctx, 1.0, 1.0);
            CGContextSetShouldAntialias(ctx, true);
            CGContextSetShouldSmoothFonts(ctx, true);
            /* the baseline sits `ascent` rows from the top */
            CGContextSetTextPosition(ctx, 0.0, (CGFloat)(H - 1 - f->ascent));
            CTLineDraw(line, ctx);
            CGContextRelease(ctx);
        }
        CGColorSpaceRelease(cs);
        for (int y = 0; y < f->height; y++)
            for (int x = 0; x < adv; x++)
                if (buf[(size_t)y * W + x] >= INK_THRESHOLD) mask[(size_t)y * stride + x] = 1;
        free(buf);
        if (f->underline && f->ascent + 1 < f->height)
            memset(mask + (size_t)(f->ascent + 1) * stride, 1, (size_t)adv);
    }
    CFRelease(line);
    return adv;
}
