/* times_gvb1.c — Extract Classic Mac Times 1-bit bitmap strikes (GVB1) for the
 * Hollywood High Script editor (R-01).
 *
 * Classic Mac OS 9 rendered Hollywood High's Script editor using Apple's
 * TrueType Times (Times.ttc) rasterized in 1-bit monochrome (QuickDraw
 * unantialiased mode). Baking those exact hinted 1-bit strikes into GVB1
 * files gives bit-identical Script-editor typography across macOS, Linux,
 * and Windows with zero runtime FreeType/CoreText/GDI divergence.
 *
 * Build & run (macOS with Homebrew FreeType):
 *   clang -O2 tools/times_gvb1.c -I/opt/homebrew/include/freetype2 \
 *         -L/opt/homebrew/lib -lfreetype -o /tmp/times_gvb1 && /tmp/times_gvb1 fonts
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <ft2build.h>
#include FT_FREETYPE_H

static const uint16_t cp1252_hi[32] = {
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F,
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178
};

static uint32_t cp1252_to_u(int b) {
    return (b < 0x80 || b >= 0xA0) ? (uint32_t)b : (uint32_t)cp1252_hi[b - 0x80];
}

static void w32(FILE *f, uint32_t v) {
    uint8_t b[4] = {
        (uint8_t)(v >> 24), (uint8_t)(v >> 16),
        (uint8_t)(v >> 8),  (uint8_t)v
    };
    fwrite(b, 1, 4, f);
}

static int gen_strike(FT_Library lib, const char *ttc, int face_idx, int px,
                      int asc, int desc, const char *out_path) {
    FT_Face face = NULL;
    if (FT_New_Face(lib, ttc, face_idx, &face) != 0 || !face) {
        fprintf(stderr, "times_gvb1: failed to open %s[%d]\n", ttc, face_idx);
        return 1;
    }
    FT_Select_Charmap(face, FT_ENCODING_UNICODE);
    FT_Set_Pixel_Sizes(face, 0, (FT_UInt)px);

    int codes[256], ncodes = 0;
    for (int b = 32; b < 256; b++) {
        if (b == 127) continue;
        FT_UInt g = FT_Get_Char_Index(face, cp1252_to_u(b));
        if (g || b == 32) codes[ncodes++] = b;
    }

    FILE *f = fopen(out_path, "wb");
    if (!f) {
        fprintf(stderr, "times_gvb1: cannot write %s\n", out_path);
        FT_Done_Face(face);
        return 1;
    }
    fwrite("GVB1", 1, 4, f);
    w32(f, (uint32_t)asc);
    w32(f, (uint32_t)desc);
    w32(f, (uint32_t)ncodes);

    for (int i = 0; i < ncodes; i++) {
        int b = codes[i];
        FT_UInt g = FT_Get_Char_Index(face, cp1252_to_u(b));
        FT_Load_Glyph(face, g, FT_LOAD_RENDER | FT_LOAD_TARGET_MONO | FT_LOAD_MONOCHROME);
        FT_Bitmap *bm = &face->glyph->bitmap;
        int adv = (int)((face->glyph->advance.x + 32) >> 6);
        int bx = face->glyph->bitmap_left;
        int by = face->glyph->bitmap_top;
        int h = (int)bm->rows, w = (int)bm->width;
        if (adv < 0) adv = 0;
        if (adv > 255) adv = 255;
        if (bx < -128) bx = -128;
        if (bx > 127) bx = 127;
        if (by < -128) by = -128;
        if (by > 127) by = 127;
        uint8_t hdr[6] = {
            (uint8_t)b, (uint8_t)adv, (uint8_t)(int8_t)bx,
            (uint8_t)(int8_t)by, (uint8_t)h, (uint8_t)w
        };
        fwrite(hdr, 1, 6, f);
        int rb = (w + 7) / 8;
        for (int r = 0; r < h; r++)
            fwrite(bm->buffer + r * bm->pitch, 1, (size_t)rb, f);
    }
    fclose(f);
    printf("wrote %-32s (%s %s, %dpx, asc=%d desc=%d, %d glyphs)\n",
           out_path, face->family_name, face->style_name, px, asc, desc, ncodes);
    FT_Done_Face(face);
    return 0;
}

int main(int argc, char **argv) {
    const char *outdir = argc > 1 ? argv[1] : "fonts";
    const char *ttc = argc > 2 ? argv[2] : "/System/Library/Fonts/Times.ttc";
    FT_Library lib = NULL;
    if (FT_Init_FreeType(&lib) != 0) {
        fprintf(stderr, "times_gvb1: FT_Init_FreeType failed\n");
        return 1;
    }
    static const struct {
        int px, asc, desc;
    } sizes[] = {
        { 11, 10, 2 },
        { 12, 10, 3 },
        { 14, 12, 3 },
    };
    static const struct {
        int face_idx;
        const char *suffix;
    } styles[] = {
        { 0, "" },
        { 1, "-bold" },
        { 2, "-italic" },
        { 3, "-bolditalic" },
    };
    int rc = 0;
    for (unsigned s = 0; s < sizeof sizes / sizeof sizes[0]; s++) {
        for (unsigned k = 0; k < sizeof styles / sizeof styles[0]; k++) {
            char path[512];
            snprintf(path, sizeof path, "%s/times%d%s.bin",
                     outdir, sizes[s].px, styles[k].suffix);
            rc |= gen_strike(lib, ttc, styles[k].face_idx, sizes[s].px,
                             sizes[s].asc, sizes[s].desc, path);
        }
    }
    FT_Done_FreeType(lib);
    return rc;
}
