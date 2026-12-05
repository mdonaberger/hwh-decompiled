/* metal_present.h — Metal presentation + R-08 Graphic Upscaling, Display Shaders,
 * MetalFX Spatial Upscaling, and GPU Frame Interpolation (30 -> 60/90/120/144 fps). */
#ifndef HWH_METAL_PRESENT_H
#define HWH_METAL_PRESENT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define HWH_PLANE_W 640
#define HWH_PLANE_H 460

enum {
    HWH_SCALE_NEAREST        = 0,
    HWH_SCALE_BILINEAR       = 1,
    HWH_SCALE_BICUBIC        = 2,
    HWH_SCALE_LANCZOS        = 3,
    HWH_SCALE_SHARP_BILINEAR = 4,
    HWH_SCALE_SCALE2X        = 5,
    HWH_SCALE_HQX            = 6,
    HWH_SCALE_XBRZ           = 7,
    HWH_SCALE_METALFX        = 8,
    HWH_SCALE_COUNT          = 9
};

enum {
    HWH_DISPLAY_NONE         = 0,
    HWH_DISPLAY_CRT_APERTURE = 1,
    HWH_DISPLAY_CRT_SHADOW   = 2,
    HWH_DISPLAY_LCD_SUBPIXEL = 3,
    HWH_DISPLAY_COUNT        = 4
};

enum {
    HWH_INTERP_OFF           = 0,
    HWH_INTERP_BLEND         = 1,
    HWH_INTERP_OPTICAL_FLOW  = 2,
    HWH_INTERP_COUNT         = 3
};

enum {
    HWH_ASPECT_FIT           = 0, /* preserve 640:460 aspect with pillarbox/letterbox */
    HWH_ASPECT_FILL          = 1, /* crop to fill viewport */
    HWH_ASPECT_STRETCH       = 2  /* stretch to viewport */
};

typedef struct {
    int scaler;              /* HWH_SCALE_* (default HWH_SCALE_NEAREST) */
    int display_shader;      /* HWH_DISPLAY_* (default HWH_DISPLAY_NONE) */
    int interp_mode;         /* HWH_INTERP_* (default HWH_INTERP_OFF) */
    int target_fps;          /* 30, 60, 90, 120, or 144 */
    int integer_lock;        /* 1 = integer scale lock when using Nearest/Sharp */
    int aspect_mode;         /* HWH_ASPECT_* */
    float scanline_strength; /* 0.0..1.0 (default 0.35) */
    float bloom_strength;    /* 0.0..1.0 (default 0.20) */
    float overscan;          /* 0.0..0.10 (default 0.0) */
} hwh_present_config_t;

void hwh_present_default_config(hwh_present_config_t *cfg);
void hwh_metal_set_config(const hwh_present_config_t *cfg);
void hwh_metal_get_config(hwh_present_config_t *out);
int  hwh_metal_metalfx_supported(void);

int  hwh_metal_init(void *ns_view);
void hwh_metal_resize(int drawable_w, int drawable_h);
void hwh_metal_set_palette(const uint8_t *bgra_256x4);
void hwh_metal_set_control_palette(const uint8_t *bgra_256x4);
void hwh_metal_set_bank(const uint8_t *bank_640x460);

/* Upload new 30 Hz guest indexed frame, palette-expand, and present. */
int  hwh_metal_present(const uint8_t *idx_640x460);

/* The offline render's present (R-07): palette-expand for the recorder's pass
 * (hwh_metal_render_scaled) and show nothing — no drawable, no upscale, no wait. */
void hwh_metal_present_offscreen(const uint8_t *idx_640x460);

/* Re-present an interpolated sub-frame (alpha in [0, 1]) between 30 Hz guest ticks. */
void hwh_metal_present_subframe(float interp_alpha);

/* Render current frame (with R-08 scaler, display shader, and interpolation) into
 * caller-supplied out_bgra (out_w * out_h * 4 bytes) for R-07 MP4/WebM export. */
int  hwh_metal_render_scaled(uint8_t *out_bgra, int out_w, int out_h, float interp_alpha);

void hwh_metal_set_capture(int on);
const uint8_t *hwh_metal_last_bgra(void);
void hwh_metal_shutdown(void);

/* Headless GPU verification of all R-08 scalers, display shaders, MetalFX, and interpolation. */
int  hwh_metal_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_METAL_PRESENT_H */
