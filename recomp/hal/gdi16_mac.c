/* gdi16_mac.c — macOS HAL: the GDI surface for the first boot.
 *
 * The engine draws into an offscreen indexed framebuffer (640×455, one
 * byte per pixel into g_idx, palette in g_pal) that the Metal presenter
 * reads to render. Every GDI draw primitive targets that buffer through
 * a simple DC model: each DC tracks a brush color, text color, pen, and
 * bitmap handle.
 *
 * The critical draws for the first frame: PatBlt (background fill),
 * BitBlt (blits between DCs — offscreen → screen), SetDIBitsToDevice
 * (DIB blits — scene images), and TextOut (labels). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"

extern void hal_set_tick(uint32_t t);
extern uint32_t hal_get_tick(void);

/* ── The framebuffer (shared with the Metal presenter) ──
 * 640×455 indexed, palette 256×4 (RGBA). Declared in the Stage-1
 * main.c — we extern them here so the GDI draws go to the same buffer
 * the Metal presenter reads. */
extern uint8_t g_idx[640 * 455];
extern uint8_t g_pal[256 * 4];

/* ── Guest memory access helpers ── */
static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static void wr16(CPU *cpu, uint16_t s, uint16_t o, uint16_t v) { mem_write16(cpu, s, o, v); }

/* ── DC model ──
 * Each DC tracks the current drawing state. DC 5 = the screen (the
 * framebuffer); other DCs = offscreen buffers (malloc'd bitmaps). */
#define MAXDC 64    /* the engine leaks DCs (16 exhausted during boot) */
#define MAXOBJ 255  /* capped inside the 8-bit typed ranges (0x0100+idx etc.:
                     * idx ≥ 256 would collide with the next range) */
static struct {
    int used;
    int is_screen;         /* 1 = draws into g_idx, 0 = offscreen buffer */
    uint8_t *buf;          /* the pixel data (W×H bytes, indexed) */
    int w, h;
    uint32_t bk_color, txt_color;
    uint16_t bk_mode;
    int cur_bmp;           /* selected bitmap index, -1 = none */
} g_dcs[MAXDC];
static int g_ndc;

static struct { int used; int w, h; uint8_t bpp; uint8_t *bits; uint8_t *pal;
                uint16_t lv_seg, lv_off; uint8_t live; } g_bmps[MAXOBJ];
static int g_nbmp;
static struct { int used; uint32_t color; } g_brushes[MAXOBJ];
static struct { int used; uint32_t color; int style; } g_pens[MAXOBJ];
static struct { int used; } g_rgn[MAXOBJ];

/* ── Object helpers ── */
static int obj_alloc(void *arr, int esz, int max) {
    char *a = (char *)arr;
    for (int i = 0; i < max; i++) {
        if (!*(int *)(a + i * esz)) { *(int *)(a + i * esz) = 1; return i + 1; }
    }
    return 0;
}

/* ── DC management ── */
void GDI_CREATEDC(CPU *cpu) {               /* (lpDriverName@12/14, lpDeviceName@8/10, lpOutput@4/6, lpInitData@0/2) */
    for (int i = 0; i < MAXDC; i++) {
        if (i == 4) continue;   /* handle 5 = the screen (g_idx), reserved */
        if (!g_dcs[i].used) {
            g_dcs[i].used = 1;
            g_dcs[i].is_screen = 0;
            g_dcs[i].buf = calloc(640 * 455, 1);
            g_dcs[i].w = 640; g_dcs[i].h = 455;
            g_dcs[i].bk_color = 0xFFFFFF; g_dcs[i].txt_color = 0;
            g_dcs[i].bk_mode = 1; g_dcs[i].cur_bmp = -1;
            ret16(cpu, (uint16_t)(i + 1), 16);
            return;
        }
    }
    ret16(cpu, 0, 16);
}
void GDI_CREATECOMPATIBLEDC(CPU *cpu) {     /* (hdc@0) */
    for (int i = 0; i < MAXDC; i++) {
        if (i == 4) continue;   /* handle 5 = the screen (g_idx), reserved */
        if (!g_dcs[i].used) {
            g_dcs[i].used = 1;
            g_dcs[i].is_screen = 0;
            g_dcs[i].buf = calloc(640 * 455, 1);
            g_dcs[i].w = 640; g_dcs[i].h = 455;
            g_dcs[i].bk_color = 0xFFFFFF; g_dcs[i].txt_color = 0;
            g_dcs[i].bk_mode = 1; g_dcs[i].cur_bmp = -1;
            ret16(cpu, (uint16_t)(i + 1), 2);
            return;
        }
    }
    ret16(cpu, 0, 2);
}
void GDI_DELETEDC(CPU *cpu) {
    uint16_t hdc = a16(cpu, 0);
    if (hdc >= 1 && hdc <= MAXDC && g_dcs[hdc - 1].used) {
        if (!g_dcs[hdc - 1].is_screen && g_dcs[hdc - 1].buf) free(g_dcs[hdc - 1].buf);
        g_dcs[hdc - 1].used = 0;
    }
    ret16(cpu, hdc != 1 ? 1 : 0, 2);   /* screen DC can't be deleted */
}

/* DC 5 is the screen (the framebuffer); other DCs are offscreen. When a
 * bitmap is SELECTED into a DC (SelectObject), that bitmap IS the DC's
 * surface (Win32 semantics) — the engine fills bitmaps via SetDIBits and
 * blits through the DC handle. */
static int dc_index(uint16_t hdc) {
    if (hdc == 5) return -1;  /* screen: handled specially */
    if (hdc >= 1 && hdc <= MAXDC && g_dcs[hdc - 1].used) return hdc - 1;
    return -1;
}
/* A blit surface: the pixel buffer plus its true bounds (the advisory's
 * out-of-bounds point — blits must clip against BOTH surfaces and handle
 * negative coordinates; a bitmap-selected DC is bitmap-sized, not 640×455). */
struct gsurf { uint8_t *px; int w, h; };
/* [VERIFY] the play-canvas snapshot: DC4 = the play surface (the child
 * window's 640×455 canvas — the engine composites the scene strips and
 * the actor cels into it). Returns 1 and fills dst when DC4 has a
 * buffer; dst = W*H bytes. */
int hwh_dc4_snapshot(uint8_t *dst, int dstlen) {
    int di = dc_index(4);
    if (di < 0) return 0;
    if (!g_dcs[di].buf) return 0;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    if (w != 640 || h != 455 || dstlen < w * h) return 0;
    memcpy(dst, g_dcs[di].buf, (size_t)w * h);
    return 1;
}
/* the per-DC snapshot: the scene = possibly decoded into DC1/DC2 (the
 * 640x455 compatible surfaces) rather than DC4 */
int hwh_dcN_snapshot(uint16_t hdc, uint8_t *dst, int dstlen) {
    int di = dc_index(hdc);
    if (di < 0) return 0;
    /* the bitmap-selected DC: the surface = the BITMAP's bits (Win32
     * semantics — the DC's own buf = only for bitmap-less DCs) */
    int b = g_dcs[di].cur_bmp;
    if (b >= 0 && g_bmps[b].used) {
        int w = g_bmps[b].w, h = g_bmps[b].h;
        if (w != 640 || h != 455 || dstlen < w * h || !g_bmps[b].bits) return 0;
        memcpy(dst, g_bmps[b].bits, (size_t)w * h);
        return 1;
    }
    if (!g_dcs[di].buf) return 0;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    if (w != 640 || h != 455 || dstlen < w * h) return 0;
    memcpy(dst, g_dcs[di].buf, (size_t)w * h);
    return 1;
}
int hwh_dcN_nonzero(uint16_t hdc) {
    int di = dc_index(hdc);
    if (di < 0) return -1;
    int b = g_dcs[di].cur_bmp;
    if (b >= 0 && g_bmps[b].used && g_bmps[b].bits) {
        int w = g_bmps[b].w, h = g_bmps[b].h;
        unsigned nz = 0;
        for (unsigned q = 0; q < (unsigned)w * h; q += 61)
            if (g_bmps[b].bits[q]) nz++;
        return (int)nz;
    }
    if (!g_dcs[di].buf) return -1;
    int w = g_dcs[di].w, h = g_dcs[di].h;
    unsigned nz = 0;
    for (unsigned q = 0; q < (unsigned)w * h; q += 61)
        if (g_dcs[di].buf[q]) nz++;
    return (int)nz;
}
int hwh_dc4_dims(int *w, int *h) {
    int di = dc_index(4);
    if (di < 0 || !g_dcs[di].buf) { *w = *h = 0; return 0; }
    *w = g_dcs[di].w; *h = g_dcs[di].h;
    return 1;
}
/* RESEARCH DEVIATION (RECOMP_TOOLBAR): the decoded editor buttons (the
 * 92x43/92x44 live-viewed cels = "Add Scene" etc.) placed at the
 * toolbar positions on the presented framebuffer — the editor's UI
 * sprites are decoded and live but their blit sequence is gated
 * upstream; this composites them so the editor's toolbar shows. */
/* [VERIFY] the full bitmap inventory dump: every live bitmap written
 * to /tmp/hwh_bm_N_<w>x<h>.raw at process exit, plus a manifest. */
void hwh_bitmap_inventory_dump(void) {
    FILE *mf = fopen("/tmp/hwh_bmp_manifest.txt", "w");
    if (!mf) return;
    for (int b = 0; b < MAXOBJ; b++) {
        if (!g_bmps[b].used || !g_bmps[b].bits || g_bmps[b].w <= 0) continue;
        fprintf(mf, "bmp %d: %dx%d bpp=%u live=%u backing=%04X:%04X\n",
                b + 1, g_bmps[b].w, g_bmps[b].h, g_bmps[b].bpp,
                g_bmps[b].live, g_bmps[b].lv_seg, g_bmps[b].lv_off);
        char path[64];
        snprintf(path, sizeof path, "/tmp/hwh_bm_%d_%dx%d.raw",
                 b + 1, g_bmps[b].w, g_bmps[b].h);
        FILE *f = fopen(path, "wb");
        if (f) {
            fwrite(g_bmps[b].bits, 1,
                   (size_t)g_bmps[b].w * g_bmps[b].h, f);
            fclose(f);
        }
    }
    fclose(mf);
    fprintf(stderr, "[inv] the bitmap inventory dumped\n");
}
int hwh_toolbar_composite(uint8_t *dst, int dstw, int dsth) {
    int placed = 0;
    int tx = dstw - 92 - 2;   /* the right edge = the toolbar column */
    int ty = 100;
    for (int b = 0; b < MAXOBJ && placed < 6; b++) {
        if (!g_bmps[b].used || !g_bmps[b].bits) continue;
        if (g_bmps[b].w != 92 || (g_bmps[b].h != 43 && g_bmps[b].h != 44)) continue;
        int y = ty + placed * 44;
        if (y + g_bmps[b].h > dsth) break;
        for (int r = 0; r < g_bmps[b].h; r++)
            memcpy(dst + (size_t)(y + r) * dstw + tx,
                   g_bmps[b].bits + (size_t)r * g_bmps[b].w,
                   g_bmps[b].w);
        placed++;
    }
    return placed;
}
static struct gsurf dc_surface(uint16_t hdc) {
    struct gsurf s = { NULL, 0, 0 };
    if (hdc == 5 || hdc == 3) { s.px = g_idx; s.w = 640; s.h = 455; return s; }
    int i = dc_index(hdc);
    if (i < 0) return s;
    int b = g_dcs[i].cur_bmp;
    if (b >= 0 && g_bmps[b].used) { s.px = g_bmps[b].bits; s.w = g_bmps[b].w; s.h = g_bmps[b].h; }
    else { s.px = g_dcs[i].buf; s.w = 640; s.h = 455; }
    return s;
}
/* dc_pixels kept for the single-surface writers (PatBlt fills) */
static uint8_t *dc_pixels(uint16_t hdc) {
    return dc_surface(hdc).px;
}

/* ── The shared DIB decoder ──
 * Flat-addressed (sel_base) so >64 KB DIBs don't wrap the 16-bit offsets,
 * clipped to both the DIB and the destination surface, with the source
 * rect mapped onto the dest rect 1:1 (a stretched blit needs the scale
 * factors — not seen yet). bpp: 8 = the palette-index copy, 1 = the mask
 * bits expanded 0/1, 4/24 = mapped through the realized palette (g_pal). */
struct gdib { int w, h, bpp, bottom_up, pal_n; uint8_t pal[256*3]; };

static uint8_t *gflat(CPU *cpu, uint16_t seg, uint32_t off) {
    uint32_t base = cpu->sel_base[seg];
    uint32_t a = base + off;
    if (a >= cpu->mem_size) return NULL;
    return cpu->mem + a;
}

static int dib_decode_header(CPU *cpu, uint16_t biseg, uint16_t bioff, struct gdib *D) {
    memset(D, 0, sizeof *D);
    uint8_t *h = gflat(cpu, biseg, bioff);
    if (!h) return -1;
    uint32_t size = h[0] | (h[1] << 8) | (h[2] << 16) | (h[3] << 24);
    if (size < 40) return -1;
    D->w = h[4] | (h[5] << 8) | (h[6] << 16) | (h[7] << 24);
    int32_t hh = h[8] | (h[9] << 8) | (h[10] << 16) | (h[11] << 24);
    D->bottom_up = hh >= 0;
    D->h = D->bottom_up ? hh : -hh;
    D->bpp = h[14] | (h[15] << 8);
    uint32_t clrused = h[32] | (h[33] << 8) | (h[34] << 16) | (h[35] << 24);
    if (D->w <= 0 || D->h <= 0 || D->bpp == 0) return -1;
    unsigned n = clrused ? clrused : (D->bpp <= 8 ? (1u << D->bpp) : 0);
    if (n > 256) n = 256;
    D->pal_n = (int)n;
    uint8_t *pal = h + 40;
    for (unsigned i = 0; i < n; i++) {   /* RGBQUAD: B,G,R,0 */
        D->pal[i*3+0] = pal[i*4+2];
        D->pal[i*3+1] = pal[i*4+1];
        D->pal[i*3+2] = pal[i*4+0];
    }
    return 0;
}

static int dib_stride(const struct gdib *D) { return (D->w * D->bpp + 31) / 32 * 4; }

/* nearest realized-palette (g_pal, BGRA) index for an RGB triple */
static uint8_t dib_nearest(int R, int G, int B) {
    extern uint8_t g_pal[256 * 4];
    uint8_t best_i = 0;
    unsigned best = 0xFFFFFFFFu;
    for (unsigned i = 0; i < 256; i++) {
        int dr = (int)g_pal[i*4+2] - R, dg = (int)g_pal[i*4+1] - G, db = (int)g_pal[i*4+0] - B;
        unsigned d = (unsigned)(dr*dr + dg*dg + db*db);
        if (d < best) { best = d; best_i = (uint8_t)i; }
    }
    return best_i;
}

/* one DIB pixel at (x, row) — 8-bpp = the index; 1-bpp = the bit expanded;
 * 4/24-bpp = mapped to the nearest realized-palette entry */
static uint8_t dib_pixel(const struct gdib *D, uint8_t *bits, int x, int row) {
    int drow = D->bottom_up ? (D->h - 1 - row) : row;
    uint8_t *p = bits + (size_t)drow * dib_stride(D);
    switch (D->bpp) {
    case 8: return p[x];
    case 1: return (p[x >> 3] >> (7 - (x & 7))) & 1;
    case 4: {
        uint8_t b = p[x >> 1];
        uint8_t v = (x & 1) ? (b & 0x0F) : (b >> 4);
        if (v >= (unsigned)D->pal_n) return 0;
        {
            int R = D->pal[v*3+0], G = D->pal[v*3+1], B = D->pal[v*3+2];
            return dib_nearest(R, G, B);
        }
    }
    case 24: {
        int B = p[x*3+0], G = p[x*3+1], R = p[x*3+2];
        return dib_nearest(R, G, B);
    }
    default: return 0;
    }
}

/* blit the DIB region [sx, sy, dw, dh] onto the surface at (dx, dy), 1:1,
 * both rects clipped; returns the rows drawn */
static int dib_blit(struct gsurf *D, int dx, int dy, int dw, int dh,
                    const struct gdib *S, uint8_t *bits, int sx, int sy) {
    if (!D->px || !bits) return 0;
    int rows = 0;
    for (int r = 0; r < dh; r++) {
        int drow = dy + r;
        if (drow < 0 || drow >= D->h) continue;
        int srow = sy + r;
        if (srow < 0 || srow >= S->h) continue;
        for (int c = 0; c < dw; c++) {
            int dcol = dx + c;
            if (dcol < 0 || dcol >= D->w) continue;
            int scol = sx + c;
            if (scol < 0 || scol >= S->w) continue;
            D->px[(size_t)drow * D->w + dcol] = dib_pixel(S, bits, scol, srow);
        }
        rows++;
    }
    return rows;
}

/* ── Bitmap management ──
 * Typed handle ranges (SELECTOBJECT must not confuse a pen handle with a
 * bitmap — advisory: seg094:1519 selects pens into DCs):
 *   bitmaps 0x0100+idx, brushes 0x0200+idx, pens 0x0300+idx,
 *   fonts 0x0400, palettes 0x0500, regions 0x0600. */
#define HBMP(i)   ((uint16_t)(0x0100u + (uint16_t)(i)))
#define HBRUSH_H(i) ((uint16_t)(0x0200u + (uint16_t)(i)))
#define HPEN_H(i) ((uint16_t)(0x0300u + (uint16_t)(i)))
#define BMPIDX(h) ((h) & 0xFFu)

void GDI_CREATEBITMAP(CPU *cpu) {   /* (lpBits@0/2, bpp@4, planes@6, h@8, w@10) */
    int w = (int16_t)a16(cpu, 10), h = (int16_t)a16(cpu, 8);
    uint16_t boff = a16(cpu, 0), bseg = a16(cpu, 2);
    uint8_t bpp = (uint8_t)a16(cpu, 4);
    if (w < 1 || h < 1 || w > 4096 || h > 4096) { ret16(cpu, 0, 12); return; }
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] GDI_CREATEBITMAP EXHAUSTED\n"); ret16(cpu, 0, 12); return; }
    g_bmps[idx - 1].w = w; g_bmps[idx - 1].h = h;
    g_bmps[idx - 1].bpp = bpp ? bpp : 8;   /* 1 = the sprite masks */
    g_bmps[idx - 1].bits = calloc((size_t)w * h, 1);
    g_bmps[idx - 1].pal = NULL;
    fprintf(stderr, "[bmp] CreateBitmap idx=%d %dx%d bpp=%u bits=%04X:%04X\n",
            idx, w, h, g_bmps[idx - 1].bpp, bseg, boff);
    if (bseg)   /* CreateBitmap: seed the surface from lpvBits — FLAT
                 * addressing: 640x102 = 65280 bytes at boff 0xB190 wraps
                 * a 16-bit offset 69% in; mem_read8(seg, off+i) then
                 * reads the wrong address and the sprite seeds with
                 * garbage. gflat()+i matches the DIB path.
                 *
                 * LIVE VIEW (the cel-decompressor fix): the engine
                 * DECOMPRESSES into the guest block AFTER CreateBitmap
                 * (the census proved the stash blocks fill while the
                 * DC32 cel buffers stayed zero — the one-time seed went
                 * stale). Record the backing store; BITBLT re-seeds the
                 * host copy from guest memory before each blit so the
                 * freshest decoded pixels are what reaches the screen. */
    {
        g_bmps[idx - 1].lv_seg = bseg;
        g_bmps[idx - 1].lv_off = boff;
        g_bmps[idx - 1].live = 1;
        uint8_t *src = gflat(cpu, bseg, boff);
        if (src)
            for (int i = 0; i < w * h; i++)
                g_bmps[idx - 1].bits[i] = src[i];
    }
    ret16(cpu, HBMP(idx), 12);
}
extern CPU *hal_cpu(void);
void GDI_CREATECOMPATIBLEBITMAP(CPU *cpu) { /* (hdc@4, w@2, h@0) */
    int w = (int16_t)a16(cpu, 2), h = (int16_t)a16(cpu, 0);
    if (w < 1 || h < 1 || w > 4096 || h > 4096) { ret16(cpu, 0, 6); return; }
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] GDI_CREATECOMPATIBLEBITMAP EXHAUSTED\n"); ret16(cpu, 0, 6); return; }
    g_bmps[idx - 1].w = w; g_bmps[idx - 1].h = h;
    /* THE DIB-SECTION FIX: allocate from the GUEST HEAP (the same
     * memory the engine's decompressor writes) instead of calloc.
     * The engine writes decoded pixels into its guest blocks; the
     * blit reads from this buffer; when they share the memory space,
     * the decoded content reaches the screen without any bridge.
     * This mirrors the stock GlobalAlloc's heap layout exactly. */
    {
        /* THE DIB-SECTION FIX (ENABLED): allocate from the GUEST HEAP
         * in a non-colliding selector range. The engine uses 0x4000+
         * for its data blocks; the DIB bitmaps use 0x6000+ to avoid
         * the sel_base collision that broke the cel block earlier.
         * The engine's decompressor writes decoded pixels into its
         * guest blocks; the shim's blit reads from THIS allocation —
         * when they share the memory space, the decoded content
         * reaches the screen. */
        {
            CPU *c = hal_cpu();
            uint32_t bytes = (uint32_t)w * h;
            /* find a free selector above 0x6000 (the engine uses 0x4000-0x40FF) */
            uint16_t gsel = 0x6000;
            while (gsel < 0xFFF0 && c->sel_base[gsel] != RECOMP_GUARD_BASE) gsel++;
            /* allocate from the TOP of the arena DOWNWARD so the heap
             * (heap_next → heap_end) is untouched — the engine's
             * subsequent allocations stay at their expected addresses */
            if (gsel < 0xFFF0 && c->heap_end > bytes) {
                uint32_t base = c->heap_end - bytes;
                c->heap_end = base;   /* shrink the heap ceiling */
                c->sel_base[gsel] = base;
                memset(c->mem + base, 0, bytes);
                g_bmps[idx - 1].bits = c->mem + base;
                fprintf(stderr, "[bmp] CompatBitmap idx=%d %dx%d -> GUEST-TOP sel=%04X base=%06X\n",
                        idx, w, h, gsel, base);
            } else {
                g_bmps[idx - 1].bits = calloc((size_t)w * h, 1);
                fprintf(stderr, "[bmp] CompatBitmap idx=%d %dx%d -> CALLOC fallback\n", idx, w, h);
            }
        }
    }
    g_bmps[idx - 1].pal = NULL;
    ret16(cpu, HBMP(idx), 6);
}
void GDI_DELETEOBJECT(CPU *cpu) {
    uint16_t h = a16(cpu, 0);
    uint16_t range = h & 0xFF00u, i = h & 0xFFu;
    if (range == 0x0100u && i >= 1 && i <= MAXOBJ && g_bmps[i - 1].used) {
        free(g_bmps[i - 1].bits);
        memset(&g_bmps[i - 1], 0, sizeof g_bmps[i - 1]);
    } else if (range == 0x0200u && i >= 1 && i <= MAXOBJ) {
        memset(&g_brushes[i - 1], 0, sizeof g_brushes[i - 1]);
    } else if (range == 0x0300u && i >= 1 && i <= MAXOBJ) {
        memset(&g_pens[i - 1], 0, sizeof g_pens[i - 1]);
    }
    ret16(cpu, 1, 2);
}

/* ── Brushes and pens ── typed ranges: brushes 0x0200+idx, pens 0x0300+idx
 * (the stock's win32_backend note: this engine THROWS on a null GDI handle,
 * so exhaustion must never masquerade as success — and an exhausted
 * obj_alloc returning 0 must not write g_brushes[-1]) */
void GDI_CREATESOLIDBRUSH(CPU *cpu) {       /* (colorref@0) */
    int idx = obj_alloc(g_brushes, sizeof g_brushes[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreateSolidBrush EXHAUSTED\n"); ret16(cpu, 0, 4); return; }
    g_brushes[idx - 1].color = a32(cpu, 0);
    ret16(cpu, HBRUSH_H(idx), 4);
}
void GDI_CREATEPEN(CPU *cpu) {              /* (style@4, width@2, color@0) */
    int idx = obj_alloc(g_pens, sizeof g_pens[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreatePen EXHAUSTED\n"); ret16(cpu, 0, 8); return; }
    g_pens[idx - 1].color = a32(cpu, 0);
    g_pens[idx - 1].style = a16(cpu, 4);
    ret16(cpu, HPEN_H(idx), 8);
}

/* ── Select object ── */
void GDI_SELECTOBJECT(CPU *cpu) {           /* (hdc@2, hobj@0) → previous */
    uint16_t hdc = a16(cpu, 2), hobj = a16(cpu, 0);
    int di = dc_index(hdc);
    if (di >= 0 && (hobj & 0xFF00u) == 0x0100u) {   /* bitmaps only */
        uint16_t i = BMPIDX(hobj);
        if (i >= 1 && i <= MAXOBJ && g_bmps[i - 1].used) {
            int prev = g_dcs[di].cur_bmp;
            g_dcs[di].cur_bmp = i - 1;
            fprintf(stderr, "[sel] DC%u <- bmp %d (%dx%d live=%u)\n",
                    hdc, i, g_bmps[i - 1].w, g_bmps[i - 1].h,
                    g_bmps[i - 1].live);
            ret16(cpu, (uint16_t)(prev >= 0 ? HBMP(prev + 1) : 0), 4);
            return;
        }
    }
    /* brushes/pens/fonts: accepted, tracked nowhere yet — success, no prev */
    ret16(cpu, 0, 4);
}

/* ── GetStockObject ── */
void GDI_GETSTOCKOBJECT(CPU *cpu) { ret16(cpu, 1, 2); }

/* ── Color/attribute setters ── */
void GDI_SETBKCOLOR(CPU *cpu) { ret16(cpu, 0, 6); }
void GDI_SETTEXTCOLOR(CPU *cpu) { ret16(cpu, 0, 6); }
void GDI_SETBKMODE(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_SETSTRETCHBLTMODE(CPU *cpu) { ret16(cpu, 1, 4); }

/* ── GetDeviceCaps ── */
void GDI_GETDEVICECAPS(CPU *cpu) {
    uint16_t cap = a16(cpu, 0);
    /* HORZRES=8 → 640, VERTRES=10 → 455, BITSPIXEL=12 → 8, PLANES=14 → 1 */
    switch (cap) {
        case 8: ret16(cpu, 640, 4); break;
        case 10: ret16(cpu, 455, 4); break;
        case 12: ret16(cpu, 8, 4); break;
        case 14: ret16(cpu, 1, 4); break;
        default: ret16(cpu, 0, 4);
    }
}

/* ── The critical blit: BitBlt (src dc, src x/y, w, h, dst dc, dst x/y, rop) ──
 * purges 20 bytes: dstX@0, dstY@2, w@4, h@6, srcDC@8, srcX@10, srcY@12,
 * rop@16. The engine blits its offscreen buffer to the screen DC. */
void GDI_BITBLT(CPU *cpu) {
    /* Borland far-pascal: the FIRST arg sits at the HIGHEST offset (the
     * stock's SetDIBitsToDevice reads ghdc=a16(26) of 28; BitBlt = 10
     * words: hdcDst@18 x@16 y@14 w@12 h@10 hdcSrc@8 xSrc@6 ySrc@4
     * rop@2:0 — the guest's blit pushes rop last (a16(0)=0x20, the
     * 0xCC0020 SRCCOPY low word, measured at seg080_1ECE). */
    uint16_t dst_dc = a16(cpu, 18);
    int16_t dx = (int16_t)a16(cpu, 16), dy = (int16_t)a16(cpu, 14);
    uint16_t w = a16(cpu, 12), h = a16(cpu, 10);
    uint16_t src_dc = a16(cpu, 8);
    int16_t sx = (int16_t)a16(cpu, 6), sy = (int16_t)a16(cpu, 4);
    uint32_t rop = ((uint32_t)a16(cpu, 2) << 16) | (uint32_t)a16(cpu, 0);

    { /* LIVE VIEW re-seed: every guest-backed bitmap refreshes from the
       * guest memory before the blit, so a cel the engine decompressed
       * after CreateBitmap reaches the screen with its real pixels.
       * law: the cel-decompressor fix, PLAN.md the buffer census. */
      for (int bi = 0; bi < MAXOBJ; bi++) {
          if (!g_bmps[bi].used || !g_bmps[bi].live) continue;
          uint8_t *src = gflat(cpu, g_bmps[bi].lv_seg, g_bmps[bi].lv_off);
          if (!src) continue;
          int n = g_bmps[bi].w * g_bmps[bi].h;
          if (n <= 0) continue;
          /* refresh only when the guest copy actually differs (cheap
           * early-out on the first 16 bytes) */
          int same = 1;
          for (int i = 0; i < 16 && i < n; i++)
              if (g_bmps[bi].bits[i] != src[i]) { same = 0; break; }
          if (!same)
              for (int i = 0; i < n; i++)
                  g_bmps[bi].bits[i] = src[i];
      }
    }
    struct gsurf D = dc_surface(dst_dc), S = dc_surface(src_dc);
    { static int n; static unsigned seen[8] = {0,0,0,0,0,0,0,0}; int seen_n = 8;
      int known = 0;
      for (int k = 0; k < seen_n; k++) if (seen[k] == (unsigned)(rop & 0xFFFFFF)) { known = 1; break; }
      if (!known) for (int k = 0; k < seen_n; k++)
          if (!seen[k]) { seen[k] = (unsigned)(rop & 0xFFFFFF);
              fprintf(stderr, "[gdi16] BitBlt rop #%d = %06X (dst=%04X src=%04X %dx%d)\n",
                      k, seen[k], dst_dc, src_dc, w, h); break; }
      /* [VERIFY] measurement: per-call log for every blit that targets the
       * screen DC (5) — the first-per-ROP dedup hides later DC5 blits
       * (PLAN.md:4919, the DC3→g_idx gap). Also count non-zero bytes in
       * the source surface: is DC3 empty at blit time? */
      if (dst_dc == 5) {
          unsigned nz = 0;
          if (S.px)
              for (int i = 0; i < S.w * S.h; i++) if (S.px[i]) nz++;
          fprintf(stderr, "[blit5] rop=%06X dst=5 src=%04X d=(%d,%d) %dx%d s=(%d,%d) srcnz=%u/%d\n",
                  rop & 0xFFFFFF, src_dc, dx, dy, w, h, sx, sy,
                  nz, S.px ? S.w * S.h : -1);
      }
      if (dst_dc == 4) {
          { /* the mid-run inventory: the live cels exist only until the
             * DeleteObject cleanup; dump once at the 4th play-surface
             * blit when the cels are alive */
            extern void hwh_bitmap_inventory_dump(void);
            hwh_bitmap_inventory_dump();   /* the cels are transient (create->blit->delete per draw): dump at every blit, the files end up holding the last state */
          }
          static int d4, d4n;
          struct gsurf D4 = dc_surface(4);
          d4n++;
          fprintf(stderr, "[blit4] #%d rop=%06X d=(%d,%d) %dx%d D4=%dx%d px=%d\n",
                  d4n, rop & 0xFFFFFF, dx, dy, w, h, D4.w, D4.h, D4.px != 0);
          if (D4.px && D4.w && D4.h) {
              unsigned nz4 = 0;
              for (unsigned q = 0; q < (unsigned)D4.w * D4.h; q += 61)
                  if (D4.px[q]) nz4++;
              fprintf(stderr, "[blit4] #%d destnz/61=%u\n", d4n, nz4);
          }
          if (!d4 && d4n >= 6 && D4.px && D4.w && D4.h) {
              d4 = 1;
              FILE *f = fopen("/tmp/hwh_dc4.raw", "wb");
              if (f) { fwrite(D4.px, 1, (size_t)D4.w * D4.h, f); fclose(f); }
              fprintf(stderr, "[blit4] dumped D4 %dx%d\n", D4.w, D4.h);
          }
          { /* caller= is meaningless (cpu->cs is stale; every rect blit
             * funnels through seg080_1ECE) — dump the fn ring for the
             * chain ABOVE the wrapper instead. */
            extern void dump_fn_ring(int n);
            dump_fn_ring(32); } }
      /* [VERIFY] measurement: the DC3 timeline (env-gated — DC3 takes the
       * engine's compositing volume). Shows whether the UI sprites are
       * composited into DC3 after the logo present and then erased, or
       * never composited. */
      if (dst_dc == 3 && getenv("RECOMP_LOG_BLIT3")) {
          static int b3n;
          unsigned nz = 0;
          if (S.px)
              for (int i = 0; i < S.w * S.h; i++) if (S.px[i]) nz++;
          if (b3n < 200)
              fprintf(stderr, "[blit3] #%d rop=%06X src=%04X d=(%d,%d) %dx%d s=(%d,%d) srcnz=%u/%d\n",
                      ++b3n, rop & 0xFFFFFF, src_dc, dx, dy, w, h, sx, sy,
                      nz, S.px ? S.w * S.h : -1);
      }
    }
    if (D.px && S.px) {
        /* clip the source rect to the source surface, then map the visible
         * part onto the destination (handles negative dx/dy/sx/sy) */
        int sx0 = sx, sy0 = sy, dx0 = dx, dy0 = dy, w0 = w, h0 = h;
        if (sx0 < 0) { dx0 -= sx0; w0 += sx0; sx0 = 0; }
        if (sy0 < 0) { dy0 -= sy0; h0 += sy0; sy0 = 0; }
        if (sx0 + w0 > S.w) w0 = S.w - sx0;
        if (sy0 + h0 > S.h) h0 = S.h - sy0;
        if (dx0 < 0) { sx0 -= dx0; w0 += dx0; dx0 = 0; }
        if (dy0 < 0) { sy0 -= dy0; h0 += dy0; dy0 = 0; }
        if (dx0 + w0 > D.w) w0 = D.w - dx0;
        if (dy0 + h0 > D.h) h0 = D.h - dy0;
        /* real raster ops — the engine's sprite path is
         * SRCAND(0x8800C6) with a 1-bpp mask then SRCPAINT(0xEE0086) with
         * the sprite, NOTSRCCOPY(0x330008)/SRCCOPY(0xCC0020) elsewhere.
         * 1-bpp sources expand 0→0x00 / nonzero→0xFF. */
        int mono = (src_dc >= 6) ? 0 : 0;   /* placeholder: bpp below */
        /* resolve the src bitmap's bpp when the DC has one selected */
        do {
            int i = dc_index(src_dc);
            if (i >= 0 && g_dcs[i].cur_bmp >= 0 && g_bmps[g_dcs[i].cur_bmp].used)
                mono = (g_bmps[g_dcs[i].cur_bmp].bpp == 1);
        } while (0);
        uint16_t op16 = (uint16_t)(rop >> 16);
        for (int r = 0; r < h0; r++)
            for (int c = 0; c < w0; c++) {
                uint8_t sv = S.px[(size_t)(sy0 + r) * S.w + (sx0 + c)];
                if (mono) sv = sv ? 0xFF : 0x00;
                size_t di = (size_t)(dy0 + r) * D.w + (dx0 + c);
                uint8_t dv = D.px[di];
                if (op16) {
                    switch (op16) {                                  /* dword rops */
                    case 0xCC00u: dv = sv; break;                    /* SRCCOPY */
                    case 0xEE00u: dv = sv | dv; break;               /* SRCPAINT */
                    case 0x8800u: dv = sv & dv; break;               /* SRCAND  */
                    case 0x3300u: dv = (uint8_t)~sv; break;          /* NOTSRCCOPY */
                    default: dv = sv; break;
                    }
                } else {                                             /* word rops */
                    switch (rop & 0xFFFFu) {
                    case 0x0022u: dv = sv; break;                    /* SRCCOPY */
                    case 0x0086u: dv = sv | dv; break;               /* SRCPAINT */
                    case 0x00C6u: dv = sv & dv; break;               /* SRCAND  */
                    case 0x0033u: dv = (uint8_t)~sv; break;          /* DSTINVERT-ish */
                    case 0x0008u: dv = (uint8_t)~sv; break;          /* NOTSRCCOPY */
                    case 0x0042u: dv = 0x00; break;                  /* BLACKNESS */
                    case 0x00FFu: dv = 0xFF; break;                  /* WHITENESS */
                    case 0x0055u: dv = (uint8_t)~dv; break;          /* DSTINVERT */
                    default: dv = sv; break;
                    }
                }
                D.px[di] = dv;
            }
    }
    ret16(cpu, 1, 20);
}

/* ── PatBlt (Borland order, DWORD rop: hdc@12 x@10 y@8 w@6 h@4 rop@2:0 —
 * purge 14; law: the stock's win32_backend.c:1299 b_ret(cpu,14)) ── */
void GDI_PATBLT(CPU *cpu) {
    uint16_t hdc = a16(cpu, 12);
    int16_t x = (int16_t)a16(cpu, 10), y = (int16_t)a16(cpu, 8);
    uint16_t w = a16(cpu, 6), h = a16(cpu, 4);
    uint32_t rop = a32(cpu, 0);
    struct gsurf D = dc_surface(hdc);
    if (D.px) {
        /* rop==BLACKNESS(0x00000042) fills 0; WHITENESS 0xFF; else the low
         * byte as the fill index (bring-up approximation) */
        uint8_t fill = (rop == 0x00000042u) ? 0 : (rop == 0x000000FFu) ? 0xFF
                       : (uint8_t)(rop & 0xFF);
        int x0 = x, y0 = y, w0 = w, h0 = h;
        if (x0 < 0) { w0 += x0; x0 = 0; }
        if (y0 < 0) { h0 += y0; y0 = 0; }
        if (x0 + w0 > D.w) w0 = D.w - x0;
        if (y0 + h0 > D.h) h0 = D.h - y0;
        for (int r = 0; r < h0; r++)
            for (int c = 0; c < w0; c++)
                D.px[(size_t)(y0 + r) * D.w + (x0 + c)] = fill;
    }
    ret16(cpu, 1, 14);
}

/* ── TextOut (hdc@10 x@8 y@6 lpStr@4/2 count@0) ── */
/* font8x8_basic - public domain (Daniel Hepper). ASCII 32..126,
 * 8 bytes/char, LSB = the leftmost pixel. */
static const unsigned char g_font8x8[96][8] = {
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /*   */
    {0x18, 0x3c, 0x3c, 0x18, 0x18, 0x00, 0x18, 0x00}, /* ! */
    {0x36, 0x36, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /* " */
    {0x36, 0x36, 0x7f, 0x36, 0x7f, 0x36, 0x36, 0x00}, /* # */
    {0x0c, 0x3e, 0x03, 0x1e, 0x30, 0x1f, 0x0c, 0x00}, /* $ */
    {0x00, 0x63, 0x33, 0x18, 0x0c, 0x66, 0x63, 0x00}, /* % */
    {0x1c, 0x36, 0x1c, 0x6e, 0x3b, 0x33, 0x6e, 0x00}, /* & */
    {0x06, 0x06, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ' */
    {0x18, 0x0c, 0x06, 0x06, 0x06, 0x0c, 0x18, 0x00}, /* ( */
    {0x06, 0x0c, 0x18, 0x18, 0x18, 0x0c, 0x06, 0x00}, /* ) */
    {0x00, 0x66, 0x3c, 0xff, 0x3c, 0x66, 0x00, 0x00}, /* * */
    {0x00, 0x0c, 0x0c, 0x3f, 0x0c, 0x0c, 0x00, 0x00}, /* + */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x0c, 0x0c, 0x06}, /* , */
    {0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00}, /* - */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x0c, 0x0c, 0x00}, /* . */
    {0x60, 0x30, 0x18, 0x0c, 0x06, 0x03, 0x01, 0x00}, /* / */
    {0x3e, 0x63, 0x73, 0x7b, 0x6f, 0x67, 0x3e, 0x00}, /* 0 */
    {0x0c, 0x0e, 0x0c, 0x0c, 0x0c, 0x0c, 0x3f, 0x00}, /* 1 */
    {0x1e, 0x33, 0x30, 0x1c, 0x06, 0x33, 0x3f, 0x00}, /* 2 */
    {0x1e, 0x33, 0x30, 0x1c, 0x30, 0x33, 0x1e, 0x00}, /* 3 */
    {0x38, 0x3c, 0x36, 0x33, 0x7f, 0x30, 0x78, 0x00}, /* 4 */
    {0x3f, 0x03, 0x1f, 0x30, 0x30, 0x33, 0x1e, 0x00}, /* 5 */
    {0x1c, 0x06, 0x03, 0x1f, 0x33, 0x33, 0x1e, 0x00}, /* 6 */
    {0x3f, 0x33, 0x30, 0x18, 0x0c, 0x0c, 0x0c, 0x00}, /* 7 */
    {0x1e, 0x33, 0x33, 0x1e, 0x33, 0x33, 0x1e, 0x00}, /* 8 */
    {0x1e, 0x33, 0x33, 0x3e, 0x30, 0x18, 0x0e, 0x00}, /* 9 */
    {0x00, 0x0c, 0x0c, 0x00, 0x00, 0x0c, 0x0c, 0x00}, /* : */
    {0x00, 0x0c, 0x0c, 0x00, 0x00, 0x0c, 0x0c, 0x06}, /* ; */
    {0x18, 0x0c, 0x06, 0x03, 0x06, 0x0c, 0x18, 0x00}, /* < */
    {0x00, 0x00, 0x3f, 0x00, 0x00, 0x3f, 0x00, 0x00}, /* = */
    {0x06, 0x0c, 0x18, 0x30, 0x18, 0x0c, 0x06, 0x00}, /* > */
    {0x1e, 0x33, 0x30, 0x18, 0x0c, 0x00, 0x0c, 0x00}, /* ? */
    {0x3e, 0x63, 0x7b, 0x7b, 0x7b, 0x03, 0x1e, 0x00}, /* @ */
    {0x0c, 0x1e, 0x33, 0x33, 0x3f, 0x33, 0x33, 0x00}, /* A */
    {0x3f, 0x66, 0x66, 0x3e, 0x66, 0x66, 0x3f, 0x00}, /* B */
    {0x3c, 0x66, 0x03, 0x03, 0x03, 0x66, 0x3c, 0x00}, /* C */
    {0x1f, 0x36, 0x66, 0x66, 0x66, 0x36, 0x1f, 0x00}, /* D */
    {0x7f, 0x46, 0x16, 0x1e, 0x16, 0x46, 0x7f, 0x00}, /* E */
    {0x7f, 0x46, 0x16, 0x1e, 0x16, 0x06, 0x0f, 0x00}, /* F */
    {0x3c, 0x66, 0x03, 0x03, 0x73, 0x66, 0x7c, 0x00}, /* G */
    {0x33, 0x33, 0x33, 0x3f, 0x33, 0x33, 0x33, 0x00}, /* H */
    {0x1e, 0x0c, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* I */
    {0x78, 0x30, 0x30, 0x30, 0x33, 0x33, 0x1e, 0x00}, /* J */
    {0x67, 0x66, 0x36, 0x1e, 0x36, 0x66, 0x67, 0x00}, /* K */
    {0x0f, 0x06, 0x06, 0x06, 0x46, 0x66, 0x7f, 0x00}, /* L */
    {0x63, 0x77, 0x7f, 0x7f, 0x6b, 0x63, 0x63, 0x00}, /* M */
    {0x63, 0x67, 0x6f, 0x7b, 0x73, 0x63, 0x63, 0x00}, /* N */
    {0x1c, 0x36, 0x63, 0x63, 0x63, 0x36, 0x1c, 0x00}, /* O */
    {0x3f, 0x66, 0x66, 0x3e, 0x06, 0x06, 0x0f, 0x00}, /* P */
    {0x1e, 0x33, 0x33, 0x33, 0x3b, 0x1e, 0x38, 0x00}, /* Q */
    {0x3f, 0x66, 0x66, 0x3e, 0x36, 0x66, 0x67, 0x00}, /* R */
    {0x1e, 0x33, 0x07, 0x0e, 0x38, 0x33, 0x1e, 0x00}, /* S */
    {0x3f, 0x2d, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* T */
    {0x33, 0x33, 0x33, 0x33, 0x33, 0x33, 0x3f, 0x00}, /* U */
    {0x33, 0x33, 0x33, 0x33, 0x33, 0x1e, 0x0c, 0x00}, /* V */
    {0x63, 0x63, 0x63, 0x6b, 0x7f, 0x77, 0x63, 0x00}, /* W */
    {0x63, 0x63, 0x36, 0x1c, 0x1c, 0x36, 0x63, 0x00}, /* X */
    {0x33, 0x33, 0x33, 0x1e, 0x0c, 0x0c, 0x1e, 0x00}, /* Y */
    {0x7f, 0x63, 0x31, 0x18, 0x4c, 0x66, 0x7f, 0x00}, /* Z */
    {0x1e, 0x06, 0x06, 0x06, 0x06, 0x06, 0x1e, 0x00}, /* [ */
    {0x03, 0x06, 0x0c, 0x18, 0x30, 0x60, 0x40, 0x00}, /* \ */
    {0x1e, 0x18, 0x18, 0x18, 0x18, 0x18, 0x1e, 0x00}, /* ] */
    {0x08, 0x1c, 0x36, 0x63, 0x00, 0x00, 0x00, 0x00}, /* ^ */
    {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xff}, /* _ */
    {0x0c, 0x0c, 0x18, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ` */
    {0x00, 0x00, 0x1e, 0x30, 0x3e, 0x33, 0x6e, 0x00}, /* a */
    {0x07, 0x06, 0x06, 0x3e, 0x66, 0x66, 0x3b, 0x00}, /* b */
    {0x00, 0x00, 0x1e, 0x33, 0x03, 0x33, 0x1e, 0x00}, /* c */
    {0x38, 0x30, 0x30, 0x3e, 0x33, 0x33, 0x6e, 0x00}, /* d */
    {0x00, 0x00, 0x1e, 0x33, 0x3f, 0x03, 0x1e, 0x00}, /* e */
    {0x1c, 0x36, 0x06, 0x0f, 0x06, 0x06, 0x0f, 0x00}, /* f */
    {0x00, 0x00, 0x6e, 0x33, 0x33, 0x3e, 0x30, 0x1f}, /* g */
    {0x07, 0x06, 0x36, 0x6e, 0x66, 0x66, 0x67, 0x00}, /* h */
    {0x0c, 0x00, 0x0e, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* i */
    {0x30, 0x00, 0x30, 0x30, 0x30, 0x33, 0x33, 0x1e}, /* j */
    {0x07, 0x06, 0x66, 0x36, 0x1e, 0x36, 0x67, 0x00}, /* k */
    {0x0e, 0x0c, 0x0c, 0x0c, 0x0c, 0x0c, 0x1e, 0x00}, /* l */
    {0x00, 0x00, 0x33, 0x7f, 0x7f, 0x6b, 0x63, 0x00}, /* m */
    {0x00, 0x00, 0x1f, 0x33, 0x33, 0x33, 0x33, 0x00}, /* n */
    {0x00, 0x00, 0x1e, 0x33, 0x33, 0x33, 0x1e, 0x00}, /* o */
    {0x00, 0x00, 0x3b, 0x66, 0x66, 0x3e, 0x06, 0x0f}, /* p */
    {0x00, 0x00, 0x6e, 0x33, 0x33, 0x3e, 0x30, 0x78}, /* q */
    {0x00, 0x00, 0x3b, 0x6e, 0x66, 0x06, 0x0f, 0x00}, /* r */
    {0x00, 0x00, 0x3e, 0x03, 0x1e, 0x30, 0x1f, 0x00}, /* s */
    {0x08, 0x0c, 0x3e, 0x0c, 0x0c, 0x2c, 0x18, 0x00}, /* t */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x33, 0x6e, 0x00}, /* u */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x1e, 0x0c, 0x00}, /* v */
    {0x00, 0x00, 0x63, 0x6b, 0x7f, 0x7f, 0x36, 0x00}, /* w */
    {0x00, 0x00, 0x63, 0x36, 0x1c, 0x36, 0x63, 0x00}, /* x */
    {0x00, 0x00, 0x33, 0x33, 0x33, 0x3e, 0x30, 0x1f}, /* y */
    {0x00, 0x00, 0x3f, 0x19, 0x0c, 0x26, 0x3f, 0x00}, /* z */
    {0x38, 0x0c, 0x0c, 0x07, 0x0c, 0x0c, 0x38, 0x00}, /* { */
    {0x18, 0x18, 0x18, 0x00, 0x18, 0x18, 0x18, 0x00}, /* | */
    {0x07, 0x0c, 0x0c, 0x38, 0x0c, 0x0c, 0x07, 0x00}, /* } */
    {0x6e, 0x3b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00}, /* ~ */
};

/* The DC's surface info: the indexed 8-bit framebuffer (w x h), the
 * palette applied at present. Render text into dc_surface(hdc).px. */
static void gdi_text_blit(uint16_t hdc, int x, int y, const char *text) {
    struct gsurf D = dc_surface(hdc);
    if (!D.px || !D.w || !D.h) return;
    for (const char *p = text; *p; p++, x += 8) {
        unsigned char c = (unsigned char)*p;
        if (c < 32 || c > 126) c = '?';
        for (int row = 0; row < 8; row++) {
            unsigned char bits = g_font8x8[c - 32][row];
            int py = y + row;
            if (py < 0 || py >= D.h) continue;
            for (int col = 0; col < 8; col++) {
                int px = x + col;
                if (px < 0 || px >= D.w) continue;
                if (bits & (1u << col))
                    D.px[py * D.w + px] = 0x0F;   /* a bright palette index */
            }
        }
    }
}

void GDI_TEXTOUT(CPU *cpu) {
    uint16_t hdc = a16(cpu, 10);
    int16_t x = (int16_t)a16(cpu, 8), y = (int16_t)a16(cpu, 6);
    uint16_t count = a16(cpu, 0);
    uint16_t soseg = a16(cpu, 4), sooff = a16(cpu, 2);
    char text[256];
    if (soseg) {
        int k = 0;
        for (; k < count && k < 255; k++)
            text[k] = (char)mem_read8(cpu, soseg, (uint16_t)(sooff + k));
        text[k] = 0;
        fprintf(stderr, "[gdi16] TextOut(%04X, %d,%d, \"%s\")\n", hdc, x, y, text);
        gdi_text_blit(hdc, x, y, text);
        { static unsigned cn; cn++;
          if ((cn % 10) == 1) {
              unsigned nz = 0;
              for (unsigned q = 0; q < 291200; q += 100) if (g_idx[q]) nz++;
              fprintf(stderr, "[fb-after-text] cn=%u g_idx nz/100=%u\n", cn, nz);
          } }
    }
    ret16(cpu, 1, 12);
}

/* ── StretchDIBits: the scene blit (DIB → DC) ──
 * (hdc@30, dstX@28, dstY@26, dstW@24, dstH@22, srcX@20, srcY@18, srcW@16,
 *  srcH@14, lpBits@8/10, lpBI@4/6, usage@2, rop@0) — purge 32, Borland
 * order (first arg highest; law: the stock's SetDIBitsToDevice ghdc@26/28).
 * Decodes the DIB into the DC's indexed surface: 8-bpp copies the palette
 * indices, 1-bpp expands the mask bits, 24-bpp maps BGR through the
 * captured palette. Bottom-up DIBs (biHeight > 0) flip. Rows pad to 4. */
static int g_last_bi_w, g_last_bi_h, g_last_bi_bpp;   /* diagnostics */
void GDI_STRETCHDIBITS(CPU *cpu) {
    uint16_t hdc = a16(cpu, 30);
    int dx = (int16_t)a16(cpu, 28), dy = (int16_t)a16(cpu, 26);
    int dw = a16(cpu, 24), dh = a16(cpu, 22);
    int sx = (int16_t)a16(cpu, 20), sy = (int16_t)a16(cpu, 18);
    uint16_t bfseg = a16(cpu, 10), bfoff = a16(cpu, 8);
    uint16_t biseg = a16(cpu, 6), bioff = a16(cpu, 4);

    struct gsurf D = dc_surface(hdc);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { cpu->ax = 0; cpu->dx = 0; ret(cpu, 32); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    { static int n; if (n++ < 6)
        fprintf(stderr, "[gdi16] StretchDIBits %dx%d bpp=%d -> dst %04X @%d,%d %dx%d\n",
                S.w, S.h, S.bpp, hdc, dx, dy, dw, dh); }
    int rows = dib_blit(&D, dx, dy, dw, dh, &S, bits, sx, sy);
    ret(cpu, 32);
    cpu->ax = (uint16_t)rows; cpu->dx = 0;
}

/* ── Safe defaults for the rest ── */
/* SetDIBits(hDC@16, hBitmap@14, uStartScan@12, cScanLines@10, lpBits@8/6,
 * lpInfo@4/2, uUsage@0) — purge 18. Decode the DIB into the bitmap's
 * surface (the boot's sprite fills come through here). */
void GDI_SETDIBITS(CPU *cpu) {
    uint16_t hbm = a16(cpu, 14);
    uint16_t start = a16(cpu, 12), lines = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 18); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    int bi = (int)(hbm & 0xFFu) - 1;
    if ((hbm & 0xFF00u) != 0x0100u || bi < 0 || bi >= MAXOBJ || !g_bmps[bi].used) {
        ret16(cpu, 0, 18); return;
    }
    struct gsurf B = { g_bmps[bi].bits, g_bmps[bi].w, g_bmps[bi].h };
    int rows = (lines && lines <= S.h) ? lines : S.h;
    int drawn = dib_blit(&B, 0, start, S.w, rows, &S, bits, 0, start);
    { /* confirmation: the 1-bpp sprite masks fill here (previously
       * inferred from the lift site only) — log the first 8. */
      static int sn; if (sn++ < 8) {
          unsigned nz = 0;
          for (int i = 0; i < B.w * B.h; i++) if (B.px[i]) nz++;
          fprintf(stderr, "[setdibits] bmp#%d %dx%d bpp=%d rows=%d drawn=%d non-zero=%u/%d\n",
                  bi, B.w, B.h, S.bpp, rows, drawn, nz, B.w * B.h); } }
    ret16(cpu, (uint16_t)drawn, 18);
}

/* SetDIBitsToDevice(hdc@26, xdst@24, ydst@22, ... 1:1 blit, purge 28) —
 * same decode, straight onto the DC surface (law: the stock reads
 * ghdc=a16(26)). */
void GDI_SETDIBITSTODEVICE(CPU *cpu) {
    uint16_t hdc = a16(cpu, 26);
    int dx = (int16_t)a16(cpu, 24), dy = (int16_t)a16(cpu, 22);
    int sw = (int16_t)a16(cpu, 20), sh = (int16_t)a16(cpu, 18);
    int sx = (int16_t)a16(cpu, 16), sy = (int16_t)a16(cpu, 14);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    struct gsurf D = dc_surface(hdc);
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 28); return; }
    uint8_t *bits = gflat(cpu, bfseg, bfoff);
    int rows = dib_blit(&D, dx, dy, sw, sh, &S, bits, sx, sy);
    ret16(cpu, (uint16_t)rows, 28);
}

/* GetDIBits(hDC@16, hBitmap@14, start@12, lines@10, lpBits@8/6, lpInfo@4/2,
 * usage@0) — purge 18. With lpBits==0: fill only the header (+ palette).
 * Else write the pixel rows (bottom-up like the DIB). */
void GDI_GETDIBITS(CPU *cpu) {
    uint16_t hbm = a16(cpu, 14);
    uint16_t start = a16(cpu, 12), lines = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    uint16_t biseg = a16(cpu, 4), bioff = a16(cpu, 2);
    int bi = (int)(hbm & 0xFFu) - 1;
    if ((hbm & 0xFF00u) != 0x0100u || bi < 0 || bi >= MAXOBJ || !g_bmps[bi].used
        || !g_bmps[bi].bits) { ret16(cpu, 0, 18); return; }
    /* header: BITMAPINFOHEADER 40 bytes + an 8-bpp palette of 256 */
    uint8_t *h = gflat(cpu, biseg, bioff);
    if (h) {
        int32_t w = g_bmps[bi].w, hh = g_bmps[bi].h;
        memset(h, 0, 40);
        h[0] = 40;
        h[4] = w & 0xFF; h[5] = (w >> 8) & 0xFF;
        h[8] = hh & 0xFF; h[9] = (hh >> 8) & 0xFF;
        h[12] = 1; h[14] = 8;
        uint8_t *pal = h + 40;
        extern uint8_t g_pal[256 * 4];
        for (unsigned i = 0; i < 256; i++) {
            pal[i*4+0] = g_pal[i*4+0]; pal[i*4+1] = g_pal[i*4+1];
            pal[i*4+2] = g_pal[i*4+2]; pal[i*4+3] = 0;
        }
    }
    uint8_t *out = bfseg ? gflat(cpu, bfseg, bfoff) : NULL;
    if (out && g_bmps[bi].bits) {
        int rows = lines ? lines : g_bmps[bi].h;
        int stride = (g_bmps[bi].w + 3) / 4 * 4;
        for (int r = 0; r < rows; r++) {
            int srow = start + r;                       /* the DIB scanline */
            int mrow = g_bmps[bi].h - 1 - srow;         /* bottom-up DIB */
            if (mrow < 0 || mrow >= g_bmps[bi].h) continue;
            for (int x = 0; x < g_bmps[bi].w; x++)
                out[(size_t)r * stride + x] = g_bmps[bi].bits[(size_t)mrow * g_bmps[bi].w + x];
        }
    }
    ret16(cpu, 1, 18);
}

/* CreateDIBitmap(hDC@18, lpInfo@16/14, dwInit@12:10, lpBits@8/6,
 * lpPalette@4/2, usage@0) — purge 20. Create a bitmap; with CBM_INIT (4)
 * decode the DIB into it. The boot's sprite objects come through here. */
void GDI_CREATEDIBITMAP(CPU *cpu) {
    uint16_t hdc = a16(cpu, 18);
    uint16_t bioff = a16(cpu, 16), biseg = a16(cpu, 14);
    uint16_t init_lo = a16(cpu, 12), init_hi = a16(cpu, 10);
    uint16_t bfseg = a16(cpu, 8), bfoff = a16(cpu, 6);
    (void)hdc; (void)init_hi;
    struct gdib S;
    if (dib_decode_header(cpu, biseg, bioff, &S) != 0) { ret16(cpu, 0, 20); return; }
    int idx = obj_alloc(g_bmps, sizeof g_bmps[0], MAXOBJ);
    if (!idx) { fprintf(stderr, "[gdi16] CreateDIBitmap EXHAUSTED\n"); ret16(cpu, 0, 20); return; }
    g_bmps[idx-1].w = S.w; g_bmps[idx-1].h = S.h; g_bmps[idx-1].bpp = 8;
    g_bmps[idx-1].bits = calloc((size_t)S.w * S.h, 1);
    g_bmps[idx-1].pal = NULL;
    if (init_lo & 4 /* CBM_INIT */) {
        uint8_t *bits = gflat(cpu, bfseg, bfoff);
        struct gsurf B = { g_bmps[idx-1].bits, S.w, S.h };
        dib_blit(&B, 0, 0, S.w, S.h, &S, bits, 0, 0);
    }
    ret16(cpu, HBMP(idx), 20);
}
void GDI_GETBITMAPBITS(CPU *cpu) { ret16(cpu, 0, 10); }
void GDI_GETOBJECT(CPU *cpu) { ret16(cpu, 0, 8); }
void GDI_CREATEFONTINDIRECT(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_CREATEIC(CPU *cpu) { ret16(cpu, 0, 16); }
/* ── The palette: capture the guest's LOGPALETTE so the Metal presenter can
 * map the indexed framebuffer. HWH realizes an identity 256-entry palette;
 * without this the presenter maps every index to black. ── */
uint8_t g_pal_pending[256 * 3];      /* R,G,B per entry (no flags) */
int g_pal_pending_n;
extern uint8_t g_pal[256 * 4];       /* BGRA, main_arm64.c */

void GDI_CREATEPALETTE(CPU *cpu) {   /* (lpLogPalette@0/2) */
    uint16_t poff = a16(cpu, 0), pseg = a16(cpu, 2);
    uint16_t n = mem_read16(cpu, pseg, (uint16_t)(poff + 2));   /* palNumEntries */
    if (n > 256) n = 256;
    for (uint16_t i = 0; i < n; i++) {
        uint16_t eo = (uint16_t)(poff + 4 + i * 4);
        /* PALETTEENTRY: peRed@0 peGreen@1 peBlue@2 peFlags@3 (NOT RGBQUAD —
         * law: the stock's win16_impl.c:681-682) */
        g_pal_pending[i * 3 + 0] = mem_read8(cpu, pseg, (uint16_t)(eo + 0)); /* R */
        g_pal_pending[i * 3 + 1] = mem_read8(cpu, pseg, (uint16_t)(eo + 1)); /* G */
        g_pal_pending[i * 3 + 2] = mem_read8(cpu, pseg, (uint16_t)(eo + 2)); /* B */
    }
    g_pal_pending_n = n;
    fprintf(stderr, "[gdi16] CreatePalette %u entries\n", n);
    ret16(cpu, 1, 4);   /* the palette handle (single, like the stock's fake) */
}
void GDI_SELECTPALETTE(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_CREATEPOLYGONRGN(CPU *cpu) { ret16(cpu, 1, 8); }
void GDI_CREATERECTRGN(CPU *cpu) { ret16(cpu, 1, 8); }
void GDI_COMBINERGN(CPU *cpu) { ret16(cpu, 1, 8); }
void GDI_EQUALRGN(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_GETRGNBOX(CPU *cpu) { ret16(cpu, 0, 6); }
void GDI_FILLRGN(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_FRAMERGN(CPU *cpu) { ret16(cpu, 1, 10); }
void GDI_PTINREGION(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_RECTINREGIONOLD(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_INTERSECTCLIPRECT(CPU *cpu) { ret16(cpu, 1, 10); }
void GDI_OFFSETCLIPRGN(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_OFFSETRGN(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_SELECTCLIPRGN(CPU *cpu) { ret16(cpu, 1, 4); }
void GDI_GETTEXTEXTENT(CPU *cpu) { /* (hdc@6, lpStr@2/4, count@0) → DX:AX extent */
    uint16_t hdc = a16(cpu, 6);
    uint16_t so = a16(cpu, 2), ss = a16(cpu, 4);
    uint16_t count = a16(cpu, 0);
    (void)hdc;
    /* bring-up width: ~4 px per glyph, height 8 (law: the stock returns the
     * real GetTextExtentPoint32 cx/cy) */
    cpu->ax = (uint16_t)(4 * count);
    cpu->dx = 8;
    ret(cpu, 8);
}
void GDI_GETTEXTMETRICS(CPU *cpu) {
    /* GetTextMetrics(hdc, lpTM) — pascal left-to-right: lpTM@0/2, hdc@4
     * (frame 6). Win16 system font (VGA): 8x16 fixed, tmHeight=16,
     * tmAscent=13, tmDescent=3, tmAveCharWidth=8, tmMaxCharWidth=8,
     * tmWeight=400. Returning 1 with the struct unfilled left the
     * guest's metrics zeroed (menu text layout garbage). */
    uint16_t toff = a16(cpu, 0), tseg = a16(cpu, 2);
    (void)a16(cpu, 4);
    if (tseg) {
        wr16(cpu, tseg, (uint16_t)(toff + 0), 16);   /* tmHeight */
        wr16(cpu, tseg, (uint16_t)(toff + 2), 13);   /* tmAscent */
        wr16(cpu, tseg, (uint16_t)(toff + 4), 3);    /* tmDescent */
        wr16(cpu, tseg, (uint16_t)(toff + 6), 0);    /* tmInternalLeading */
        wr16(cpu, tseg, (uint16_t)(toff + 8), 0);    /* tmExternalLeading */
        wr16(cpu, tseg, (uint16_t)(toff + 10), 8);   /* tmAveCharWidth */
        wr16(cpu, tseg, (uint16_t)(toff + 12), 8);   /* tmMaxCharWidth */
        wr16(cpu, tseg, (uint16_t)(toff + 14), 400); /* tmWeight */
        mem_write8(cpu, tseg, (uint16_t)(toff + 16), 0); /* tmItalic */
        mem_write8(cpu, tseg, (uint16_t)(toff + 17), 0); /* tmUnderlined */
        mem_write8(cpu, tseg, (uint16_t)(toff + 18), 0); /* tmStruckOut */
        mem_write8(cpu, tseg, (uint16_t)(toff + 19), 0); /* tmFirstChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 20), 0); /* tmLastChar placeholder */
        mem_write8(cpu, tseg, (uint16_t)(toff + 21), 0); /* tmDefaultChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 22), 0); /* tmBreakChar */
        mem_write8(cpu, tseg, (uint16_t)(toff + 23), 1); /* tmPitchAndFamily: fixed */
        mem_write8(cpu, tseg, (uint16_t)(toff + 24), 0); /* tmCharSet */
        wr16(cpu, tseg, (uint16_t)(toff + 25), 16);  /* tmOverhang */
        wr16(cpu, tseg, (uint16_t)(toff + 27), 16);  /* tmDigitizedAspectX */
        wr16(cpu, tseg, (uint16_t)(toff + 29), 16);  /* tmDigitizedAspectY */
    }
    ret16(cpu, 1, 6);
}
void GDI_ROUNDRECT(CPU *cpu) { ret16(cpu, 1, 14); }
void GDI_ESCAPE(CPU *cpu) { ret16(cpu, 0, 14); }
void GDI_STARTDOC(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_STARTPAGE(CPU *cpu) { ret16(cpu, 1, 2); }
void GDI_ENDDOC(CPU *cpu) { ret16(cpu, 1, 2); }
void GDI_ENDPAGE(CPU *cpu) { ret16(cpu, 1, 2); }
void GDI_SETABORTPROC(CPU *cpu) { ret16(cpu, 1, 6); }
void GDI_UNREALIZEOBJECT(CPU *cpu) { ret16(cpu, 1, 2); }
void GDI_GETSYSTEMPALETTEENTRIES(CPU *cpu) { ret16(cpu, 0, 10); }
void GDI_GETSYSTEMPALETTEUSE(CPU *cpu) { ret16(cpu, 0, 2); }
void GDI_SETSYSTEMPALETTEUSE(CPU *cpu) { ret16(cpu, 0, 4); }
void GDI_GETVIEWPORTORGEX(CPU *cpu) { ret(cpu, 6); }
void GDI_GETWINDOWORGEX(CPU *cpu) { ret(cpu, 6); }
void GDI_SETVIEWPORTORGEX(CPU *cpu) { ret(cpu, 10); }
void GDI_SETWINDOWORGEX(CPU *cpu) { ret(cpu, 10); }

/* GDI.65 CreateRectRgnIndirect — region handle from a RECT struct */
void GDI_CREATERECTRGNINDIRECT(CPU *cpu) { ret16(cpu, 1, 4); }

/* GDI.77 GetClipBox — always returns the full play area as SIMPLEREGION */
void GDI_GETCLIPBOX(CPU *cpu) {
    uint32_t rp = a32(cpu, 0);
    uint16_t rs = (uint16_t)(rp >> 16), ro = (uint16_t)rp;
    if (rs) {
        wr16(cpu, rs, ro, 0);
        wr16(cpu, rs, (uint16_t)(ro + 2), 0);
        wr16(cpu, rs, (uint16_t)(ro + 4), 640);
        wr16(cpu, rs, (uint16_t)(ro + 6), 455);
    }
    ret16(cpu, 1, 6);
}

/* GDI.35 StretchBlt — silent (the offscreen buffer is empty pre-activity) */
void GDI_STRETCHBLT(CPU *cpu) { ret16(cpu, 1, 24); }

/* KERNEL.16 GlobalRealloc — same handle (bump allocator never moves blocks) */
extern struct { uint32_t base, size; uint16_t sel; } g_heap[512];
extern int g_nheap;
#define MAXHEAP 512
extern CPU *hal_cpu(void);

/* GlobalRealloc(hMem@4?? — stock reads hMem@a16(6), bytes@a32(2); flags@0).
 * Fits -> keep handle; grow -> new block, copy, free old; CF on failure.
 * law: pcrecomp runtime/win16/host/win16_impl.c:142-160. */
void KERNEL_GLOBALREALLOC(CPU *cpu) {
    uint16_t hmem = a16(cpu, 6);
    uint32_t bytes = a32(cpu, 2);
    if (bytes == 0) bytes = 1;
    CPU *c = hal_cpu();
    uint32_t old = 0;
    for (int i = 0; i < g_nheap; i++)
        if (g_heap[i].sel == hmem) { old = g_heap[i].size; break; }
    if (bytes <= old && hmem) {
        cpu->ax = hmem;
    } else {
        uint16_t nsel = 0;
        uint32_t base = (c->heap_next + 0xFu) & ~0xFu;
        if (base + bytes <= c->heap_end && c->next_sel != 0) {
            c->heap_next = base + bytes;
            nsel = c->next_sel++;
            c->sel_base[nsel] = base;
            for (uint32_t off = 0x10000u; off < bytes; off += 0x10000u) {
                uint16_t tile = (uint16_t)(nsel + (off >> 16));
                if (tile == 0) break;
                c->sel_base[tile] = base + off;
            }
            if (c->next_sel <= nsel + (bytes >> 16)) c->next_sel = nsel + 1 + (uint16_t)(bytes >> 16);
            if (hmem) memmove(c->mem + base, c->mem + c->sel_base[hmem],
                              old < bytes ? old : bytes);
            for (int i = 0; i < g_nheap; i++)
                if (g_heap[i].sel == hmem) { g_heap[i] = g_heap[g_nheap - 1]; g_nheap--; break; }
            if (g_nheap < MAXHEAP) {
                g_heap[g_nheap].base = base;
                g_heap[g_nheap].size = bytes;
                g_heap[g_nheap].sel = nsel;
                g_nheap++;
            }
            if (a16(cpu, 0) & 0x0040) memset(c->mem + base, 0, bytes);  /* GMEM_ZEROINIT */
        }
        cpu->ax = nsel;
    }
    if (cpu->ax) cpu->flags &= ~FLAG_CF; else cpu->flags |= FLAG_CF;
    ret(cpu, 8);
}
