/* metal_present.mm — Metal presentation + R-08 Graphic Upscaling, Display Shaders,
 * MetalFX Spatial Upscaling, and GPU Optical-Flow Frame Interpolation. */
#import <AppKit/AppKit.h>
#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>
#if __has_include(<MetalFX/MetalFX.h>)
#import <MetalFX/MetalFX.h>
#define HWH_HAS_METALFX_HEADER 1
#else
#define HWH_HAS_METALFX_HEADER 0
#endif

#include "metal_present.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    float src_w, src_h;
    float dst_w, dst_h;
    float vp_x, vp_y, vp_w, vp_h;
    int32_t scaler;
    int32_t display_shader;
    int32_t interp_mode;
    float interp_alpha;
    float scanline_strength;
    float bloom_strength;
    float overscan;
    float _pad;
} PresentUniforms;

static id<MTLDevice>              g_dev;
static id<MTLCommandQueue>        g_q;
static CAMetalLayer              *g_layer;
static id<MTLTexture>             g_idx;        /* R8Uint      640x460 */
static id<MTLTexture>             g_lut;        /* BGRA8Unorm  512x1 */
static id<MTLTexture>             g_bank;       /* R8Uint      640x460 */
static id<MTLTexture>             g_rgba[2];    /* BGRA8Unorm  640x460 double-buffered (prev/curr) */
static id<MTLTexture>             g_interp_tex; /* BGRA8Unorm  640x460 interpolated frame */
static id<MTLTexture>             g_off;        /* BGRA8Unorm  640x460 headless native copy */
static id<MTLTexture>             g_scaled_tex; /* BGRA8Unorm  arbitrary size for export / MetalFX */
static int                        g_scaled_w, g_scaled_h;
static int                        g_cur_slot;
static int                        g_has_prev;
static id<MTLRenderPipelineState> g_pso_expand;
static id<MTLRenderPipelineState> g_pso_interp;
static id<MTLRenderPipelineState> g_pso_present;
static id<MTLRenderPipelineState> g_pso_display_only;
#if HWH_HAS_METALFX_HEADER
static id<MTLFXSpatialScaler>     g_mfx_scaler;
static int                        g_mfx_w, g_mfx_h;
#endif
static uint8_t                    g_back[640 * 460 * 4];
static const uint8_t              g_zero_bank[640 * 460] = {0};
static int                        g_headless;
static int                        g_capture_on;
static int                        g_drawable_w = 640, g_drawable_h = 460;

static hwh_present_config_t g_pcfg = {
    .scaler = HWH_SCALE_NEAREST,
    .display_shader = HWH_DISPLAY_NONE,
    .interp_mode = HWH_INTERP_OFF,
    .target_fps = 30,
    .integer_lock = 0,
    .aspect_mode = HWH_ASPECT_FIT,
    .scanline_strength = 0.35f,
    .bloom_strength = 0.20f,
    .overscan = 0.0f,
};

void hwh_present_default_config(hwh_present_config_t *cfg) {
    if (!cfg) return;
    cfg->scaler = HWH_SCALE_NEAREST;
    cfg->display_shader = HWH_DISPLAY_NONE;
    cfg->interp_mode = HWH_INTERP_OFF;
    cfg->target_fps = 30;
    cfg->integer_lock = 0;
    cfg->aspect_mode = HWH_ASPECT_FIT;
    cfg->scanline_strength = 0.35f;
    cfg->bloom_strength = 0.20f;
    cfg->overscan = 0.0f;
}

void hwh_metal_set_config(const hwh_present_config_t *cfg) {
    if (!cfg) return;
    g_pcfg = *cfg;
    if (g_pcfg.scaler < 0 || g_pcfg.scaler >= HWH_SCALE_COUNT) g_pcfg.scaler = HWH_SCALE_NEAREST;
    if (g_pcfg.display_shader < 0 || g_pcfg.display_shader >= HWH_DISPLAY_COUNT) g_pcfg.display_shader = HWH_DISPLAY_NONE;
    if (g_pcfg.interp_mode < 0 || g_pcfg.interp_mode >= HWH_INTERP_COUNT) g_pcfg.interp_mode = HWH_INTERP_OFF;
    if (g_pcfg.target_fps < 30) g_pcfg.target_fps = 30;
    if (g_pcfg.target_fps > 144) g_pcfg.target_fps = 144;
    if (g_layer && g_drawable_w > 0 && g_drawable_h > 0) {
        g_layer.drawableSize = CGSizeMake(g_drawable_w, g_drawable_h);
    }
}

void hwh_metal_get_config(hwh_present_config_t *out) {
    if (out) *out = g_pcfg;
}

int hwh_metal_metalfx_supported(void) {
#if HWH_HAS_METALFX_HEADER
    if (@available(macOS 13.0, *)) {
        id<MTLDevice> dev = g_dev ?: MTLCreateSystemDefaultDevice();
        if (dev && [MTLFXSpatialScalerDescriptor supportsDevice:dev]) return 1;
    }
#endif
    return 0;
}

static NSString *kMSL = @R"MSL(
#include <metal_stdlib>
using namespace metal;

struct Uniforms {
    float src_w, src_h;
    float dst_w, dst_h;
    float vp_x, vp_y, vp_w, vp_h;
    int   scaler;
    int   display_shader;
    int   interp_mode;
    float interp_alpha;
    float scanline_strength;
    float bloom_strength;
    float overscan;
    float _pad;
};

struct VOut {
    float4 pos [[position]];
    float2 uv;
};

vertex VOut vs(uint vid [[vertex_id]]) {
    float2 P[4] = { float2(-1.0, -1.0), float2(1.0, -1.0),
                    float2(-1.0,  1.0), float2(1.0,  1.0) };
    float2 U[4] = { float2(0.0, 1.0), float2(1.0, 1.0),
                    float2(0.0, 0.0), float2(1.0, 0.0) };
    VOut o;
    o.pos = float4(P[vid], 0.0, 1.0);
    o.uv  = U[vid];
    return o;
}

/* Pass 1: 8-bit indexed + 2-bank LUT -> BGRA8Unorm 640x460 */
fragment float4 fs_expand(VOut in [[stage_in]],
                          texture2d<uint>  idxTex [[texture(0)]],
                          texture2d<float> lut    [[texture(1)]],
                          texture2d<uint>  bank   [[texture(2)]]) {
    uint2 tc = clamp(uint2(in.uv * float2(640.0, 460.0)), uint2(0), uint2(639, 459));
    uint idx = idxTex.read(tc).r;
    return lut.read(uint2(idx + 256u * bank.read(tc).r, 0));
}

inline float luma(float3 c) { return dot(c, float3(0.299, 0.587, 0.114)); }

/* Pass 2: Temporal / Optical-Flow Frame Interpolation (30 Hz -> 60/90/120/144 Hz) */
fragment float4 fs_interp(VOut in [[stage_in]],
                          texture2d<float> prevTex [[texture(0)]],
                          texture2d<float> currTex [[texture(1)]],
                          constant Uniforms &u     [[buffer(0)]]) {
    constexpr sampler lin(coord::normalized, address::clamp_to_edge, filter::linear);
    float4 c0 = prevTex.sample(lin, in.uv);
    float4 c1 = currTex.sample(lin, in.uv);
    float a = clamp(u.interp_alpha, 0.0, 1.0);
    if (u.interp_mode == 0 || a >= 0.999) return c1;
    if (u.interp_mode == 1) return mix(c0, c1, a);

    /* Optical-Flow block-matching motion vector search (-3..+3 px window) */
    float2 texel = float2(1.0 / u.src_w, 1.0 / u.src_h);
    float best_err = 1e9;
    float2 best_mv = float2(0.0);
    float zero_err = 0.0;
    for (int dy = -3; dy <= 3; dy++) {
        for (int dx = -3; dx <= 3; dx++) {
            float2 mv = float2(dx, dy) * texel;
            float err = 0.0;
            for (int sy = -1; sy <= 1; sy++) {
                for (int sx = -1; sx <= 1; sx++) {
                    float2 o = float2(sx, sy) * texel;
                    float3 p0 = prevTex.sample(lin, in.uv + o).rgb;
                    float3 p1 = currTex.sample(lin, in.uv + o + mv).rgb;
                    err += dot(abs(p0 - p1), float3(1.0));
                }
            }
            if (dx == 0 && dy == 0) zero_err = err;
            /* Slight zero-motion preference prevents background jitter */
            float bias = (dx == 0 && dy == 0) ? 0.0 : 0.04;
            if (err + bias < best_err) { best_err = err + bias; best_mv = mv; }
        }
    }
    /* Scene-cut / occlusion guard: fall back to clean blend when error is high */
    float conf = clamp(1.0 - best_err / 4.5, 0.0, 1.0);
    if (zero_err < 0.06) best_mv = float2(0.0);
    float4 w0 = prevTex.sample(lin, in.uv - best_mv * a);
    float4 w1 = currTex.sample(lin, in.uv + best_mv * (1.0 - a));
    float4 warped = mix(w0, w1, a);
    float4 blended = mix(c0, c1, a);
    return mix(blended, warped, conf);
}

/* Helper: fetch clamped source pixel */
inline float4 texel_at(texture2d<float> t, int2 p, int2 sz) {
    return t.read(uint2(clamp(p, int2(0), sz - int2(1))));
}

inline float yuv_diff(float3 a, float3 b) {
    float3 d = a - b;
    float y = abs(0.299 * d.r + 0.587 * d.g + 0.114 * d.b);
    float u = abs(-0.147 * d.r - 0.289 * d.g + 0.436 * d.b);
    float v = abs(0.615 * d.r - 0.515 * d.g - 0.100 * d.b);
    return y * 1.0 + u * 0.5 + v * 0.5;
}

inline float catmull(float x) {
    x = abs(x);
    if (x <= 1.0) return 1.5 * x * x * x - 2.5 * x * x + 1.0;
    if (x < 2.0)  return -0.5 * x * x * x + 2.5 * x * x - 4.0 * x + 2.0;
    return 0.0;
}

inline float sinc(float x) {
    if (abs(x) < 1e-5) return 1.0;
    float px = 3.14159265 * x;
    return sin(px) / px;
}

inline float lanczos3(float x) {
    x = abs(x);
    if (x >= 3.0) return 0.0;
    return sinc(x) * sinc(x / 3.0);
}

inline float3 apply_display_shader(float3 col, float2 uv, float2 screen_px,
                                   texture2d<float> srcTex, constant Uniforms &u) {
    if (u.display_shader == 0) return col;
    constexpr sampler lin(coord::normalized, address::clamp_to_edge, filter::linear);

    /* Subtle bloom / halation */
    if (u.bloom_strength > 0.001) {
        float2 bstep = float2(1.5 / u.src_w, 1.5 / u.src_h);
        float3 b = (srcTex.sample(lin, uv + float2( bstep.x, 0)).rgb +
                    srcTex.sample(lin, uv + float2(-bstep.x, 0)).rgb +
                    srcTex.sample(lin, uv + float2(0,  bstep.y)).rgb +
                    srcTex.sample(lin, uv + float2(0, -bstep.y)).rgb) * 0.25;
        float3 bright = max(b - float3(0.55), float3(0.0));
        col += bright * u.bloom_strength * 0.85;
    }

    if (u.display_shader == 1 || u.display_shader == 2) {
        /* Scanlines locked to native 460 source rows */
        float row_phase = fract(uv.y * u.src_h);
        float scan = 1.0 - u.scanline_strength * (0.5 - 0.5 * cos(row_phase * 6.2831853));
        col *= scan;

        /* Aperture grille (1) or Shadow mask (2) */
        int px = int(screen_px.x);
        int py = int(screen_px.y);
        int triad = (u.display_shader == 2) ? ((px + (py & 1) * 2) % 3) : (px % 3);
        float3 mask = float3(0.84);
        if (triad == 0) mask.r = 1.12;
        else if (triad == 1) mask.g = 1.12;
        else mask.b = 1.12;
        col *= mask;

        /* Gentle CRT corner vignette */
        float2 centered = uv * 2.0 - 1.0;
        float vig = 1.0 - dot(centered, centered) * 0.12;
        col *= clamp(vig, 0.65, 1.0);
    } else if (u.display_shader == 3) {
        /* LCD subpixel grid */
        int px = int(screen_px.x) % 3;
        float3 sub = float3(0.88);
        if (px == 0) sub.r = 1.08;
        else if (px == 1) sub.g = 1.08;
        else sub.b = 1.08;
        float gy = fract(uv.y * u.src_h);
        float grid = (gy < 0.12 || gy > 0.88) ? 0.90 : 1.0;
        col *= sub * grid;
    }
    return clamp(col, float3(0.0), float3(1.0));
}

/* Pass 3: Upscaler + Display Shader */
fragment float4 fs_present(VOut in [[stage_in]],
                           texture2d<float> srcTex [[texture(0)]],
                           constant Uniforms &u    [[buffer(0)]]) {
    constexpr sampler near_s(coord::normalized, address::clamp_to_edge, filter::nearest);
    constexpr sampler lin_s(coord::normalized, address::clamp_to_edge, filter::linear);

    /* Viewport letterbox/pillarbox mapping */
    float2 px = in.uv * float2(u.dst_w, u.dst_h);
    if (px.x < u.vp_x || px.y < u.vp_y || px.x >= u.vp_x + u.vp_w || px.y >= u.vp_y + u.vp_h) {
        return float4(0.0, 0.0, 0.0, 1.0);
    }
    float2 uv = (px - float2(u.vp_x, u.vp_y)) / float2(u.vp_w, u.vp_h);
    if (u.overscan > 0.001) {
        uv = (uv - 0.5) * (1.0 - 2.0 * u.overscan) + 0.5;
    }
    int2 sz = int2(int(u.src_w), int(u.src_h));
    float2 src_pos = uv * float2(u.src_w, u.src_h) - 0.5;
    int2 p0 = int2(floor(src_pos));
    float2 f = fract(src_pos);
    float3 col = float3(0.0);

    if (u.scaler == 0) {
        /* Nearest Neighbor */
        col = srcTex.sample(near_s, uv).rgb;
    } else if (u.scaler == 1) {
        /* Bilinear */
        col = srcTex.sample(lin_s, uv).rgb;
    } else if (u.scaler == 2) {
        /* Bicubic (Catmull-Rom 4x4) */
        float3 acc = float3(0.0);
        float wsum = 0.0;
        for (int j = -1; j <= 2; j++) {
            float wy = catmull(float(j) - f.y);
            for (int i = -1; i <= 2; i++) {
                float w = catmull(float(i) - f.x) * wy;
                acc += texel_at(srcTex, p0 + int2(i, j), sz).rgb * w;
                wsum += w;
            }
        }
        col = clamp(acc / max(wsum, 1e-5), float3(0.0), float3(1.0));
    } else if (u.scaler == 3) {
        /* Lanczos-3 (6x6) */
        float3 acc = float3(0.0);
        float wsum = 0.0;
        for (int j = -2; j <= 3; j++) {
            float wy = lanczos3(float(j) - f.y);
            for (int i = -2; i <= 3; i++) {
                float w = lanczos3(float(i) - f.x) * wy;
                acc += texel_at(srcTex, p0 + int2(i, j), sz).rgb * w;
                wsum += w;
            }
        }
        col = clamp(acc / max(wsum, 1e-5), float3(0.0), float3(1.0));
    } else if (u.scaler == 4) {
        /* Sharp Bilinear: pixel-crisp non-integer scaling */
        float2 scale = float2(u.vp_w / u.src_w, u.vp_h / u.src_h);
        float2 texel = uv * float2(u.src_w, u.src_h);
        float2 fl = floor(texel);
        float2 fr = fract(texel);
        float2 half_s = max(scale, float2(1.0));
        float2 sharp_f = clamp((fr - 0.5) * half_s + 0.5, float2(0.0), float2(1.0));
        float2 suv = (fl + sharp_f) / float2(u.src_w, u.src_h);
        col = srcTex.sample(lin_s, suv).rgb;
    } else if (u.scaler == 5) {
        /* Scale2x / EPX */
        int2 c = int2(floor(uv * float2(u.src_w, u.src_h)));
        float2 sub = fract(uv * float2(u.src_w, u.src_h));
        float3 E = texel_at(srcTex, c, sz).rgb;
        float3 B = texel_at(srcTex, c + int2(0, -1), sz).rgb;
        float3 D = texel_at(srcTex, c + int2(-1, 0), sz).rgb;
        float3 F = texel_at(srcTex, c + int2(1,  0), sz).rgb;
        float3 H = texel_at(srcTex, c + int2(0,  1), sz).rgb;
        bool b_ne_h = yuv_diff(B, H) > 0.08;
        bool d_ne_f = yuv_diff(D, F) > 0.08;
        col = E;
        if (b_ne_h && d_ne_f) {
            if (sub.x < 0.5 && sub.y < 0.5 && yuv_diff(D, B) < 0.08) col = D;
            else if (sub.x >= 0.5 && sub.y < 0.5 && yuv_diff(B, F) < 0.08) col = F;
            else if (sub.x < 0.5 && sub.y >= 0.5 && yuv_diff(D, H) < 0.08) col = D;
            else if (sub.x >= 0.5 && sub.y >= 0.5 && yuv_diff(H, F) < 0.08) col = F;
        }
    } else if (u.scaler == 6) {
        /* HQx edge-directed YUV interpolation */
        int2 c = int2(floor(uv * float2(u.src_w, u.src_h)));
        float2 sub = fract(uv * float2(u.src_w, u.src_h));
        float3 C = texel_at(srcTex, c, sz).rgb;
        float3 N = texel_at(srcTex, c + int2(0, -1), sz).rgb;
        float3 S = texel_at(srcTex, c + int2(0,  1), sz).rgb;
        float3 W = texel_at(srcTex, c + int2(-1, 0), sz).rgb;
        float3 E = texel_at(srcTex, c + int2(1,  0), sz).rgb;
        float3 NW = texel_at(srcTex, c + int2(-1, -1), sz).rgb;
        float3 NE = texel_at(srcTex, c + int2( 1, -1), sz).rgb;
        float3 SW = texel_at(srcTex, c + int2(-1,  1), sz).rgb;
        float3 SE = texel_at(srcTex, c + int2( 1,  1), sz).rgb;
        float3 Hn = (sub.x < 0.5) ? W : E;
        float3 Vn = (sub.y < 0.5) ? N : S;
        float3 Dn = (sub.x < 0.5) ? ((sub.y < 0.5) ? NW : SW) : ((sub.y < 0.5) ? NE : SE);
        float wH = (yuv_diff(C, Hn) < 0.16) ? (1.0 - abs(sub.x - 0.5) * 2.0) * 0.35 : 0.0;
        float wV = (yuv_diff(C, Vn) < 0.16) ? (1.0 - abs(sub.y - 0.5) * 2.0) * 0.35 : 0.0;
        float wD = (yuv_diff(Hn, Vn) < 0.14 && yuv_diff(C, Hn) > 0.10) ? 0.55 :
                   ((yuv_diff(C, Dn) < 0.14) ? 0.20 : 0.0);
        col = (C + Hn * wH + Vn * wV + Dn * wD) / (1.0 + wH + wV + wD);
    } else {
        /* xBRZ (7) — directional diagonal & corner-preserving pixel-art scaler */
        int2 c = int2(floor(uv * float2(u.src_w, u.src_h)));
        float2 sub = fract(uv * float2(u.src_w, u.src_h));
        float3 E  = texel_at(srcTex, c, sz).rgb;
        float3 B  = texel_at(srcTex, c + int2( 0, -1), sz).rgb;
        float3 D  = texel_at(srcTex, c + int2(-1,  0), sz).rgb;
        float3 F  = texel_at(srcTex, c + int2( 1,  0), sz).rgb;
        float3 H  = texel_at(srcTex, c + int2( 0,  1), sz).rgb;
        float3 A  = texel_at(srcTex, c + int2(-1, -1), sz).rgb;
        float3 C  = texel_at(srcTex, c + int2( 1, -1), sz).rgb;
        float3 G  = texel_at(srcTex, c + int2(-1,  1), sz).rgb;
        float3 I  = texel_at(srcTex, c + int2( 1,  1), sz).rgb;
        /* Select active quadrant and test 45-degree edge continuity */
        float2 q = float2(sub.x < 0.5 ? (0.5 - sub.x) : (sub.x - 0.5),
                          sub.y < 0.5 ? (0.5 - sub.y) : (sub.y - 0.5));
        float3 sideX = (sub.x < 0.5) ? D : F;
        float3 sideY = (sub.y < 0.5) ? B : H;
        float3 oppX  = (sub.x < 0.5) ? F : D;
        float3 oppY  = (sub.y < 0.5) ? H : B;
        float3 diag  = (sub.x < 0.5) ? ((sub.y < 0.5) ? A : G) : ((sub.y < 0.5) ? C : I);
        float d_edge = yuv_diff(sideX, sideY);
        float d_main = yuv_diff(E, diag) + yuv_diff(E, oppX) * 0.5 + yuv_diff(E, oppY) * 0.5;
        float blend = 0.0;
        if (d_edge < 0.14 && d_edge < d_main * 0.65 && (q.x + q.y) > 0.5) {
            blend = smoothstep(0.5, 0.85, q.x + q.y);
        }
        float3 edge_col = 0.5 * (sideX + sideY);
        col = mix(E, edge_col, blend);
    }

    col = apply_display_shader(col, uv, px, srcTex, u);
    return float4(col, 1.0);
}

/* Display-only pass (used right after MetalFX Spatial Scaler output) */
fragment float4 fs_display_only(VOut in [[stage_in]],
                                texture2d<float> srcTex [[texture(0)]],
                                constant Uniforms &u    [[buffer(0)]]) {
    constexpr sampler lin_s(coord::normalized, address::clamp_to_edge, filter::linear);
    float2 px = in.uv * float2(u.dst_w, u.dst_h);
    if (px.x < u.vp_x || px.y < u.vp_y || px.x >= u.vp_x + u.vp_w || px.y >= u.vp_y + u.vp_h)
        return float4(0.0, 0.0, 0.0, 1.0);
    float2 uv = (px - float2(u.vp_x, u.vp_y)) / float2(u.vp_w, u.vp_h);
    float3 col = srcTex.sample(lin_s, uv).rgb;
    col = apply_display_shader(col, uv, px, srcTex, u);
    return float4(col, 1.0);
}
)MSL";

static void compute_viewport(int dst_w, int dst_h, PresentUniforms *u) {
    u->src_w = (float)HWH_PLANE_W;
    u->src_h = (float)HWH_PLANE_H;
    u->dst_w = (float)dst_w;
    u->dst_h = (float)dst_h;
    float vx = 0, vy = 0, vw = (float)dst_w, vh = (float)dst_h;

    if (g_pcfg.integer_lock && (g_pcfg.scaler == HWH_SCALE_NEAREST || g_pcfg.scaler == HWH_SCALE_SHARP_BILINEAR)) {
        int s = (dst_w / HWH_PLANE_W < dst_h / HWH_PLANE_H) ? (dst_w / HWH_PLANE_W) : (dst_h / HWH_PLANE_H);
        if (s >= 1) {
            vw = (float)(HWH_PLANE_W * s);
            vh = (float)(HWH_PLANE_H * s);
            vx = floorf(((float)dst_w - vw) * 0.5f);
            vy = floorf(((float)dst_h - vh) * 0.5f);
        }
    } else if (g_pcfg.aspect_mode == HWH_ASPECT_FIT) {
        float src_ar = (float)HWH_PLANE_W / (float)HWH_PLANE_H;
        float dst_ar = (float)dst_w / (float)dst_h;
        if (dst_ar > src_ar) {
            vh = (float)dst_h;
            vw = floorf(vh * src_ar + 0.5f);
            vx = floorf(((float)dst_w - vw) * 0.5f);
        } else {
            vw = (float)dst_w;
            vh = floorf(vw / src_ar + 0.5f);
            vy = floorf(((float)dst_h - vh) * 0.5f);
        }
    } else if (g_pcfg.aspect_mode == HWH_ASPECT_FILL) {
        float src_ar = (float)HWH_PLANE_W / (float)HWH_PLANE_H;
        float dst_ar = (float)dst_w / (float)dst_h;
        if (dst_ar > src_ar) {
            vw = (float)dst_w;
            vh = floorf(vw / src_ar + 0.5f);
            vy = floorf(((float)dst_h - vh) * 0.5f);
        } else {
            vh = (float)dst_h;
            vw = floorf(vh * src_ar + 0.5f);
            vx = floorf(((float)dst_w - vw) * 0.5f);
        }
    }
    u->vp_x = vx; u->vp_y = vy; u->vp_w = vw; u->vp_h = vh;
    u->scaler = g_pcfg.scaler;
    u->display_shader = g_pcfg.display_shader;
    u->interp_mode = g_pcfg.interp_mode;
    u->scanline_strength = g_pcfg.scanline_strength;
    u->bloom_strength = g_pcfg.bloom_strength;
    u->overscan = g_pcfg.overscan;
}

static id<MTLTexture> make_rgba_tex(int w, int h, MTLTextureUsage usage) {
    MTLTextureDescriptor *d = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
        width:(NSUInteger)w height:(NSUInteger)h mipmapped:NO];
    d.usage = usage;
    d.storageMode = MTLStorageModeManaged;
    return [g_dev newTextureWithDescriptor:d];
}

static id<MTLRenderPipelineState> make_pso(id<MTLLibrary> lib, NSString *fragName, NSError **err) {
    MTLRenderPipelineDescriptor *pd = [[MTLRenderPipelineDescriptor alloc] init];
    pd.vertexFunction = [lib newFunctionWithName:@"vs"];
    pd.fragmentFunction = [lib newFunctionWithName:fragName];
    pd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    return [g_dev newRenderPipelineStateWithDescriptor:pd error:err];
}

int hwh_metal_init(void *ns_view) {
    g_dev = MTLCreateSystemDefaultDevice();
    if (!g_dev) return -1;
    g_q = [g_dev newCommandQueue];

    MTLTextureDescriptor *di = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatR8Uint width:640 height:460 mipmapped:NO];
    di.usage = MTLTextureUsageShaderRead;
    g_idx = [g_dev newTextureWithDescriptor:di];
    g_bank = [g_dev newTextureWithDescriptor:di];
    hwh_metal_set_bank(NULL);

    MTLTextureDescriptor *dl = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm width:512 height:1 mipmapped:NO];
    dl.usage = MTLTextureUsageShaderRead;
    g_lut = [g_dev newTextureWithDescriptor:dl];

    MTLTextureUsage rt_sr = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    g_rgba[0]    = make_rgba_tex(640, 460, rt_sr);
    g_rgba[1]    = make_rgba_tex(640, 460, rt_sr);
    g_interp_tex = make_rgba_tex(640, 460, rt_sr);
    g_off        = make_rgba_tex(640, 460, rt_sr);
    g_cur_slot   = 0;
    g_has_prev   = 0;

    NSError *err = nil;
    id<MTLLibrary> lib = [g_dev newLibraryWithSource:kMSL options:nil error:&err];
    if (!lib) {
        NSLog(@"hwh_metal: MSL compile failed: %@", err.localizedDescription);
        return -2;
    }
    g_pso_expand       = make_pso(lib, @"fs_expand", &err);
    g_pso_interp       = make_pso(lib, @"fs_interp", &err);
    g_pso_present      = make_pso(lib, @"fs_present", &err);
    g_pso_display_only = make_pso(lib, @"fs_display_only", &err);
    if (!g_pso_expand || !g_pso_interp || !g_pso_present || !g_pso_display_only) {
        NSLog(@"hwh_metal: PSO failed: %@", err.localizedDescription);
        return -3;
    }

    if (ns_view) {
        NSView *view = (__bridge NSView *)ns_view;
        CAMetalLayer *layer = [CAMetalLayer layer];
        layer.device = g_dev;
        layer.pixelFormat = MTLPixelFormatBGRA8Unorm;
        CGFloat scale = view.window ? view.window.backingScaleFactor : 2.0;
        if (scale < 1.0) scale = 1.0;
        g_drawable_w = (int)(view.bounds.size.width * scale);
        g_drawable_h = (int)(view.bounds.size.height * scale);
        if (g_drawable_w < 640) g_drawable_w = 640;
        if (g_drawable_h < 460) g_drawable_h = 460;
        layer.drawableSize = CGSizeMake(g_drawable_w, g_drawable_h);
        layer.contentsScale = scale;
        layer.maximumDrawableCount = 3;
        layer.displaySyncEnabled = YES;
        layer.magnificationFilter = kCAFilterNearest;
        layer.minificationFilter = kCAFilterNearest;
        view.wantsLayer = YES;
        view.layer = layer;
        g_layer = layer;
        g_headless = 0;
    } else {
        g_headless = 1;
    }
    return 0;
}

void hwh_metal_resize(int drawable_w, int drawable_h) {
    if (drawable_w < 64 || drawable_h < 64) return;
    g_drawable_w = drawable_w;
    g_drawable_h = drawable_h;
    if (g_layer) g_layer.drawableSize = CGSizeMake(drawable_w, drawable_h);
}

void hwh_metal_set_palette(const uint8_t *bgra_256x4) {
    [g_lut replaceRegion:MTLRegionMake2D(0, 0, 256, 1) mipmapLevel:0 withBytes:bgra_256x4 bytesPerRow:256 * 4];
}

void hwh_metal_set_control_palette(const uint8_t *bgra_256x4) {
    [g_lut replaceRegion:MTLRegionMake2D(256, 0, 256, 1) mipmapLevel:0 withBytes:bgra_256x4 bytesPerRow:256 * 4];
}

void hwh_metal_set_bank(const uint8_t *bank_640x460) {
    [g_bank replaceRegion:MTLRegionMake2D(0, 0, 640, 460) mipmapLevel:0
                withBytes:bank_640x460 ? bank_640x460 : g_zero_bank bytesPerRow:640];
}

static void encode_expand(id<MTLCommandBuffer> cb, id<MTLTexture> dst) {
    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = dst;
    rp.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:g_pso_expand];
    [enc setFragmentTexture:g_idx atIndex:0];
    [enc setFragmentTexture:g_lut atIndex:1];
    [enc setFragmentTexture:g_bank atIndex:2];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
}

static id<MTLTexture> encode_interp(id<MTLCommandBuffer> cb, float alpha) {
    id<MTLTexture> curr = g_rgba[g_cur_slot];
    if (g_pcfg.interp_mode == HWH_INTERP_OFF || !g_has_prev || alpha >= 0.999f) return curr;
    id<MTLTexture> prev = g_rgba[1 - g_cur_slot];
    PresentUniforms u;
    memset(&u, 0, sizeof u);
    u.src_w = 640.0f; u.src_h = 460.0f;
    u.interp_mode = g_pcfg.interp_mode;
    u.interp_alpha = alpha;

    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = g_interp_tex;
    rp.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:g_pso_interp];
    [enc setFragmentTexture:prev atIndex:0];
    [enc setFragmentTexture:curr atIndex:1];
    [enc setFragmentBytes:&u length:sizeof u atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
    return g_interp_tex;
}

static void encode_upscale_and_present(id<MTLCommandBuffer> cb, id<MTLTexture> src,
                                       id<MTLTexture> dst, int dst_w, int dst_h) {
    PresentUniforms u;
    memset(&u, 0, sizeof u);
    compute_viewport(dst_w, dst_h, &u);

#if HWH_HAS_METALFX_HEADER
    if (g_pcfg.scaler == HWH_SCALE_METALFX && dst_w > HWH_PLANE_W && dst_h > HWH_PLANE_H) {
        if (@available(macOS 13.0, *)) {
            if ([MTLFXSpatialScalerDescriptor supportsDevice:g_dev]) {
                int tw = (int)u.vp_w, th = (int)u.vp_h;
                if (tw < 640) tw = 640;
                if (th < 460) th = 460;
                if (!g_mfx_scaler || g_mfx_w != tw || g_mfx_h != th) {
                    MTLFXSpatialScalerDescriptor *desc = [MTLFXSpatialScalerDescriptor new];
                    desc.inputWidth = HWH_PLANE_W;
                    desc.inputHeight = HWH_PLANE_H;
                    desc.outputWidth = (NSUInteger)tw;
                    desc.outputHeight = (NSUInteger)th;
                    desc.colorTextureFormat = MTLPixelFormatBGRA8Unorm;
                    desc.outputTextureFormat = MTLPixelFormatBGRA8Unorm;
                    desc.colorProcessingMode = MTLFXSpatialScalerColorProcessingModePerceptual;
                    g_mfx_scaler = [desc newSpatialScalerWithDevice:g_dev];
                    g_mfx_w = tw; g_mfx_h = th;
                }
                if (g_mfx_scaler) {
                    if (!g_scaled_tex || g_scaled_w != tw || g_scaled_h != th) {
                        g_scaled_tex = make_rgba_tex(tw, th, MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead | MTLTextureUsageShaderWrite);
                        g_scaled_w = tw; g_scaled_h = th;
                    }
                    g_mfx_scaler.colorTexture = src;
                    g_mfx_scaler.outputTexture = g_scaled_tex;
                    [g_mfx_scaler encodeToCommandBuffer:cb];

                    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
                    rp.colorAttachments[0].texture = dst;
                    rp.colorAttachments[0].loadAction = MTLLoadActionClear;
                    rp.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 1);
                    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
                    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
                    [enc setRenderPipelineState:g_pso_display_only];
                    [enc setFragmentTexture:g_scaled_tex atIndex:0];
                    [enc setFragmentBytes:&u length:sizeof u atIndex:0];
                    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
                    [enc endEncoding];
                    return;
                }
            }
        }
    }
#endif
    /* Fallback to Lanczos-3 if MetalFX requested on unsupported size/device */
    if (u.scaler == HWH_SCALE_METALFX) u.scaler = HWH_SCALE_LANCZOS;

    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = dst;
    rp.colorAttachments[0].loadAction = MTLLoadActionClear;
    rp.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 1);
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:g_pso_present];
    [enc setFragmentTexture:src atIndex:0];
    [enc setFragmentBytes:&u length:sizeof u atIndex:0];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
}

int hwh_metal_present(const uint8_t *idx_640x460) {
    if (!g_dev) return -1;
    [g_idx replaceRegion:MTLRegionMake2D(0, 0, 640, 460) mipmapLevel:0 withBytes:idx_640x460 bytesPerRow:640];

    /* Advance double buffer: previous curr becomes prev */
    g_cur_slot = 1 - g_cur_slot;
    id<MTLTexture> curr = g_rgba[g_cur_slot];
    id<MTLCommandBuffer> cb = [g_q commandBuffer];
    encode_expand(cb, curr);

    if (!g_headless && g_layer) {
        id<CAMetalDrawable> d = [g_layer nextDrawable];
        if (!d) { [cb commit]; g_has_prev = 1; return -1; }
        id<MTLTexture> frame = encode_interp(cb, 1.0f);
        encode_upscale_and_present(cb, frame, d.texture, (int)d.texture.width, (int)d.texture.height);
        [cb presentDrawable:d];
        if (g_capture_on) {
            encode_expand(cb, g_off);
            id<MTLBlitCommandEncoder> blit = [cb blitCommandEncoder];
            [blit synchronizeResource:g_off];
            [blit endEncoding];
            [cb commit];
            [cb waitUntilCompleted];
            [g_off getBytes:g_back bytesPerRow:640 * 4 fromRegion:MTLRegionMake2D(0, 0, 640, 460) mipmapLevel:0];
            g_has_prev = 1;
            return 0;
        }
        [cb commit];
        [cb waitUntilCompleted];
        g_has_prev = 1;
        return 0;
    }

    /* Headless: exact native 640x460 copy */
    encode_expand(cb, g_off);
    id<MTLBlitCommandEncoder> blit = [cb blitCommandEncoder];
    [blit synchronizeResource:g_off];
    [blit endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    [g_off getBytes:g_back bytesPerRow:640 * 4 fromRegion:MTLRegionMake2D(0, 0, 640, 460) mipmapLevel:0];
    g_has_prev = 1;
    return 0;
}

/* The offline render presents to no one (R-07): the frame is palette-expanded
 * for the recorder's own pass (hwh_metal_render_scaled, queued behind this on
 * the serial queue), and nothing is shown. Measured at x8: the display path's
 * nextDrawable took a third of the engine's thread and the wait after the
 * display's upscale another sixth — for a window nobody watches. */
void hwh_metal_present_offscreen(const uint8_t *idx_640x460) {
    if (!g_dev) return;
    [g_idx replaceRegion:MTLRegionMake2D(0, 0, 640, 460) mipmapLevel:0 withBytes:idx_640x460 bytesPerRow:640];
    g_cur_slot = 1 - g_cur_slot;
    id<MTLCommandBuffer> cb = [g_q commandBuffer];
    encode_expand(cb, g_rgba[g_cur_slot]);
    [cb commit];
    g_has_prev = 1;
}

void hwh_metal_present_subframe(float interp_alpha) {
    if (g_headless || !g_layer || !g_has_prev || g_pcfg.interp_mode == HWH_INTERP_OFF) return;
    id<CAMetalDrawable> d = [g_layer nextDrawable];
    if (!d) return;
    id<MTLCommandBuffer> cb = [g_q commandBuffer];
    id<MTLTexture> frame = encode_interp(cb, interp_alpha);
    encode_upscale_and_present(cb, frame, d.texture, (int)d.texture.width, (int)d.texture.height);
    [cb presentDrawable:d];
    [cb commit];
}

int hwh_metal_render_scaled(uint8_t *out_bgra, int out_w, int out_h, float interp_alpha) {
    if (!g_dev || !out_bgra || out_w <= 0 || out_h <= 0) return -1;
    static id<MTLTexture> rt;                /* kept between calls: each frame used to make one */
    static int rt_w, rt_h;
    if (!rt || rt_w != out_w || rt_h != out_h) {
        rt = make_rgba_tex(out_w, out_h, MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead);
        rt_w = out_w;
        rt_h = out_h;
    }
    if (!rt) return -2;
    id<MTLCommandBuffer> cb = [g_q commandBuffer];
    id<MTLTexture> frame = encode_interp(cb, interp_alpha);
    encode_upscale_and_present(cb, frame, rt, out_w, out_h);
    id<MTLBlitCommandEncoder> blit = [cb blitCommandEncoder];
    [blit synchronizeResource:rt];
    [blit endEncoding];
    [cb commit];
    [cb waitUntilCompleted];
    [rt getBytes:out_bgra bytesPerRow:(NSUInteger)out_w * 4
      fromRegion:MTLRegionMake2D(0, 0, (NSUInteger)out_w, (NSUInteger)out_h) mipmapLevel:0];
    return 0;
}

void hwh_metal_set_capture(int on) { g_capture_on = on; }
const uint8_t *hwh_metal_last_bgra(void) { return g_back; }
void hwh_metal_shutdown(void) { g_layer = nil; }

int hwh_metal_self_test(void) {
    @autoreleasepool {
        if (!g_dev && hwh_metal_init(NULL) != 0) {
            fprintf(stderr, "[metal-test] FAIL: hwh_metal_init failed\n");
            return 1;
        }
        uint8_t pal[256 * 4];
        for (int i = 0; i < 256; i++) {
            pal[i * 4 + 0] = (uint8_t)i;
            pal[i * 4 + 1] = (uint8_t)((i * 3) & 255);
            pal[i * 4 + 2] = (uint8_t)(255 - i);
            pal[i * 4 + 3] = 255;
        }
        hwh_metal_set_palette(pal);
        hwh_metal_set_control_palette(pal);

        /* Two frames with a moving box so optical flow has real motion */
        uint8_t f0[640 * 460], f1[640 * 460];
        memset(f0, 20, sizeof f0); memset(f1, 20, sizeof f1);
        for (int y = 100; y < 180; y++) for (int x = 100; x < 180; x++) f0[y * 640 + x] = 200;
        for (int y = 100; y < 180; y++) for (int x = 103; x < 183; x++) f1[y * 640 + x] = 200;
        hwh_metal_present(f0);
        hwh_metal_present(f1);

        const int tw = 1280, th = 920;
        uint8_t *out = (uint8_t *)malloc((size_t)tw * th * 4);
        if (!out) return 2;
        hwh_present_config_t saved;
        hwh_metal_get_config(&saved);

        for (int sc = 0; sc < HWH_SCALE_COUNT; sc++) {
            hwh_present_config_t c;
            hwh_present_default_config(&c);
            c.scaler = sc;
            c.display_shader = sc % HWH_DISPLAY_COUNT;
            c.interp_mode = (sc % 2 == 0) ? HWH_INTERP_OPTICAL_FLOW : HWH_INTERP_BLEND;
            hwh_metal_set_config(&c);
            if (hwh_metal_render_scaled(out, tw, th, 0.5f) != 0) {
                fprintf(stderr, "[metal-test] FAIL: scaler %d render failed\n", sc);
                free(out); hwh_metal_set_config(&saved); return 3;
            }
            uint64_t sum = 0;
            for (int i = 0; i < tw * th * 4; i += 409) sum += out[i];
            if (sum == 0) {
                fprintf(stderr, "[metal-test] FAIL: scaler %d produced black frame\n", sc);
                free(out); hwh_metal_set_config(&saved); return 4;
            }
        }
        hwh_metal_set_config(&saved);
        free(out);
        fprintf(stderr, "[metal-test] PASS: all %d scalers, %d display shaders, optical-flow interp, MetalFX=%s\n",
                HWH_SCALE_COUNT, HWH_DISPLAY_COUNT, hwh_metal_metalfx_supported() ? "YES" : "fallback");
        return 0;
    }
}
