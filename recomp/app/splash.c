/* hwh16 splash — RECOMP_SPLASH=1 research shim.
 * law: PLAN.md "SESSION FINDINGS"; golden/macos9 frame 1 = the target.
 * The display chain (g_idx -> Metal present) is verified live at 30 Hz
 * but the guest's paint path is parked upstream (the script interpreter,
 * PLAN.md the cold 0x59 segment). This shim draws the game's own
 * ORIGINAL opening asset — extracted/MAIN/images/splash screen_9.png,
 * the 8-bit indexed title card (colortype 3, PLTE 256) dumped verbatim
 * from the Windows resources by hollywood-asset-dumper — into the
 * framebuffer so the pipeline is proven end to end with real content.
 * The indices go straight into g_idx and the PLTE into g_pal: lossless,
 * no resampling, no invented pixels. A marked deviation: it bypasses
 * the guest's GDI; unset RECOMP_SPLASH to restore the guest path. */
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include <zlib.h>

#define SPLASH_W 640
#define SPLASH_H 463
extern uint8_t g_idx[640 * 455];
extern uint8_t g_pal[256 * 4];

static int png_read_u32(const unsigned char *p) {
    return (p[0] << 24) | (p[1] << 16) | (p[2] << 8) | p[3];
}

/* Paeth predictor (PNG spec 6.6). */
static int paeth(int a, int b, int c) {
    int p = a + b - c;
    int pa = p > a ? p - a : a - p;
    int pb = p > b ? p - b : b - p;
    int pc = p > c ? p - c : c - p;
    return (pa <= pb && pa <= pc) ? a : (pb <= pc ? b : c);
}

/* the splash's own palette, sticky against the guest's palette
 * replaces (RealizePalette overwrites g_pal at boot; without this the
 * full framebuffer renders as a solid wash of the guest's color 0) */
static unsigned char s_pal[256 * 4];
static unsigned char s_img[640 * 455];
static int s_active;

int hwh_splash_pal_sticky(void) {
    if (!s_active) return -1;
    memcpy(g_pal, s_pal, sizeof s_pal);
    return 0;
}

/* repaint the splash only while the guest has no content of its own;
 * the first real guest frame overwrites it and this stops touching. */
int hwh_splash_repaint_if_empty(void) {
    if (!s_active) return -1;
    unsigned nz = 0;
    for (unsigned q = 0; q < sizeof g_idx; q += 61) if (g_idx[q]) nz++;
    if (nz > 2000) return 1;   /* the guest is drawing — stand down */
    memcpy(g_idx, s_img, sizeof s_img);
    memcpy(g_pal, s_pal, sizeof s_pal);
    return 0;
}

int hwh_splash_load(void) {
    const char *env = getenv("RECOMP_SPLASH");
    if (!env || !*env) return -1;
    /* locate the asset: cwd-relative first (the runs all cwd to the
     * repo root), then $HWH_ROOT. */
    const char *leaf = "extracted/MAIN/images/splash screen_9.png";
    char path[512];
    const char *root = getenv("HWH_ROOT");
    FILE *f = NULL;
    if (root && *root) {
        snprintf(path, sizeof path, "%s/%s", root, leaf);
        f = fopen(path, "rb");
    }
    if (!f) { snprintf(path, sizeof path, "%s", leaf); f = fopen(path, "rb"); }
    if (!f) { fprintf(stderr, "[splash] asset not found (%s)\n", leaf); return -2; }

    unsigned char hdr[8];
    if (fread(hdr, 1, 8, f) != 8 || memcmp(hdr + 1, "PNG", 3) != 0) { fclose(f); return -3; }

    unsigned char *idat = NULL; size_t idat_n = 0;
    unsigned char plte[256 * 3]; int plte_n = 0;
    int w = 0, h = 0;
    for (;;) {
        unsigned char ch[8];
        if (fread(ch, 1, 8, f) != 8) break;
        int len = png_read_u32(ch);
        if (len < 0 || len > 64 * 1024 * 1024) break;
        unsigned char *body = malloc(len ? (size_t)len : 1);
        if (fread(body, 1, (size_t)len, f) != (size_t)len) { free(body); break; }
        fseek(f, 4, SEEK_CUR);   /* skip the CRC */
        if (!memcmp(ch + 4, "IHDR", 4)) {
            w = png_read_u32(body); h = png_read_u32(body + 4);
            /* expect 640x463, 8-bit depth, colortype 3 (indexed) */
            if (w != SPLASH_W || h != SPLASH_H || body[8] != 8 || body[9] != 3) {
                fprintf(stderr, "[splash] unexpected IHDR %dx%d depth=%d ct=%d\n",
                        w, h, body[8], body[9]);
                free(body); fclose(f); return -4;
            }
        } else if (!memcmp(ch + 4, "PLTE", 4)) {
            plte_n = len / 3;
            if (plte_n > 256) plte_n = 256;
            memcpy(plte, body, (size_t)plte_n * 3);
        } else if (!memcmp(ch + 4, "IDAT", 4)) {
            unsigned char *ni = realloc(idat, idat_n + (size_t)len);
            if (!ni) { free(body); free(idat); fclose(f); return -5; }
            idat = ni;
            memcpy(idat + idat_n, body, (size_t)len);
            idat_n += (size_t)len;
        }
        free(body);
        if (!memcmp(ch + 4, "IEND", 4)) break;
    }
    fclose(f);
    if (!idat || !plte_n || w != SPLASH_W) { free(idat); return -6; }

    /* inflate the scanlines: each row = 1 filter byte + w bytes */
    size_t raw_n = (size_t)h * (1 + w);
    unsigned char *raw = malloc(raw_n);
    uLongf zout = raw_n;
    if (uncompress(raw, &zout, idat, idat_n) != Z_OK || zout != raw_n) {
        fprintf(stderr, "[splash] inflate failed (%lu of %zu)\n",
                (unsigned long)zout, raw_n);
        free(raw); free(idat); return -7;
    }
    free(idat);

    /* undo the per-row filters in place; bpp = 1 for indexed */
    unsigned char *img = malloc((size_t)h * w);
    for (int y = 0; y < h; y++) {
        unsigned char ft = raw[y * (1 + w)];
        const unsigned char *src = raw + y * (1 + w) + 1;
        unsigned char *dst = img + (size_t)y * w;
        const unsigned char *prev = y ? img + (size_t)(y - 1) * w : NULL;
        for (int x = 0; x < w; x++) {
            int a = x ? dst[x - 1] : 0;
            int b = prev ? prev[x] : 0;
            int c = (prev && x) ? prev[x - 1] : 0;
            int v = src[x];
            switch (ft) {
            case 0: break;
            case 1: v += a; break;
            case 2: v += b; break;
            case 3: v += (a + b) / 2; break;
            case 4: v += paeth(a, b, c); break;
            }
            dst[x] = (unsigned char)v;
        }
    }
    free(raw);

    /* palette: PLTE RGB -> the HAL's BGRA layout */
    for (int i = 0; i < 256; i++) {
        const unsigned char *p = plte + (i < plte_n ? i : 0) * 3;
        g_pal[i * 4 + 0] = p[2];   /* B */
        g_pal[i * 4 + 1] = p[1];   /* G */
        g_pal[i * 4 + 2] = p[0];   /* R */
        g_pal[i * 4 + 3] = 0;
    }
    memcpy(s_pal, g_pal, sizeof s_pal);
    s_active = 1;
    /* the framebuffer is 640x455; the asset is 640x463 (8 rows taller —
     * the Mac stage cropped the bottom). Copy the top 455 rows verbatim. */
    memcpy(g_idx, img, (size_t)640 * 455);
    memcpy(s_img, img, (size_t)640 * 455);
    free(img);
    fprintf(stderr, "[splash] loaded %s (%dx%d, %d palette entries) -> g_idx\n",
            path, w, h, plte_n);
    return 0;
}
