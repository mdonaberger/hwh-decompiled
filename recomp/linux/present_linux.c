/* present_linux.c — Linux software LUT presenter implementing metal_present.h.
 * Expands the 640x460 8-bit indexed framebuffer + per-pixel bank plane
 * through the 512-entry BGRA palette LUT (entries 0..255 = game frame,
 * entries 256..511 = HAL controls) and hands the resulting BGRA image to
 * app_shell_linux.c for Cairo presentation. */
#include <stdint.h>
#include <string.h>

#include "../present/metal_present.h"

extern void hwh_app_present_bgra(const uint8_t *bgra, int w, int h);

static uint32_t g_lut[512];
static uint8_t  g_bank[HWH_PLANE_W * HWH_PLANE_H];
static uint8_t  g_back[HWH_PLANE_W * HWH_PLANE_H * 4];
static int      g_headless;
static int      g_capture_on;

int hwh_metal_init(void *view) {
    memset(g_lut, 0, sizeof g_lut);
    memset(g_bank, 0, sizeof g_bank);
    memset(g_back, 0, sizeof g_back);
    g_headless = (view == NULL);
    return 0;
}

static void load_pal(uint32_t *dst, const uint8_t *bgra_256x4) {
    if (!bgra_256x4) return;
    for (int i = 0; i < 256; i++) {
        uint8_t b = bgra_256x4[i * 4 + 0];
        uint8_t g = bgra_256x4[i * 4 + 1];
        uint8_t r = bgra_256x4[i * 4 + 2];
        /* Little-endian BGRA (0xFFRRGGBB): matches both hwh_metal_last_bgra
         * and Cairo's CAIRO_FORMAT_RGB24 native-endian 0x00RRGGBB layout. */
        dst[i] = ((uint32_t)b) | ((uint32_t)g << 8) | ((uint32_t)r << 16) | 0xFF000000u;
    }
}

void hwh_metal_set_palette(const uint8_t *bgra_256x4) {
    load_pal(g_lut, bgra_256x4);
}

void hwh_metal_set_control_palette(const uint8_t *bgra_256x4) {
    load_pal(g_lut + 256, bgra_256x4);
}

void hwh_metal_set_bank(const uint8_t *bank_640x460) {
    if (bank_640x460)
        memcpy(g_bank, bank_640x460, sizeof g_bank);
    else
        memset(g_bank, 0, sizeof g_bank);
}

int hwh_metal_present(const uint8_t *idx_640x460) {
    if (!idx_640x460) return -1;
    uint32_t *out = (uint32_t *)g_back;
    const uint32_t *lut = g_lut;
    const uint8_t *bank = g_bank;
    const int n = HWH_PLANE_W * HWH_PLANE_H;
    for (int i = 0; i < n; i++) {
        out[i] = lut[(unsigned)idx_640x460[i] + (bank[i] ? 256u : 0u)];
    }
    if (!g_headless)
        hwh_app_present_bgra(g_back, HWH_PLANE_W, HWH_PLANE_H);
    return 0;
}

const uint8_t *hwh_metal_last_bgra(void) {
    return g_back;
}

void hwh_metal_set_capture(int on) {
    g_capture_on = on;
}

void hwh_metal_shutdown(void) {
    g_headless = 1;
}
