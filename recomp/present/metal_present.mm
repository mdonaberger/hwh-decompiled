/* metal_present.mm — the Stage-1 Metal presentation seam (PLAN §2A).
 *
 * Measured design (pass-2 research, PLAN §2A citations):
 * - CAMetalLayer configured per Apple's AppKit path (wantsLayer + layer),
 *   drawableSize fixed at 640x455 (compositor scales; deterministic).
 * - Palette = 256x1 BGRA8Unorm LUT texture; indices = 640x455 R8Uint
 *   texture; a nearest-sample shader does the expansion. Palette updates
 *   cost 1 KB, index uploads 291 KB/frame.
 * - No vertex buffer: 4-vertex triangle strip generated from vertex_id.
 * - Shaders compile at runtime via newLibraryWithSource (no offline MSL
 *   toolchain needed).
 * - Presents once per 30 Hz game tick; nextDrawable may block when the
 *   drawable pool is exhausted (Stage-1 acceptable; skip-frame-if-stale is
 *   the Stage-2 hardening).
 */
#import <AppKit/AppKit.h>
#import <Metal/Metal.h>
#import <QuartzCore/QuartzCore.h>

#include "metal_present.h"

static id<MTLDevice>           g_dev;
static id<MTLCommandQueue>     g_q;
static CAMetalLayer *          g_layer;
static id<MTLTexture>          g_idx;   /* R8Uint      640x460 */
static id<MTLTexture>          g_lut;   /* BGRA8Unorm  512x1: the frame's palette, then the controls' */
static id<MTLTexture>          g_bank;  /* R8Uint      640x460: 1 = the pixel reads the controls' half */
static id<MTLTexture>          g_off;   /* BGRA8Unorm  640x460 (headless target) */
static id<MTLRenderPipelineState> g_pso;
static uint8_t                 g_back[640 * 460 * 4];
static const uint8_t           g_zero_bank[640 * 460] = {0};
static int                     g_headless;
static int                     g_capture_on;

static NSString *kMSL = @R"MSL(
#include <metal_stdlib>
using namespace metal;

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

fragment float4 fs(VOut in [[stage_in]],
                   texture2d<uint>  idxTex [[texture(0)]],
                   texture2d<float> lut    [[texture(1)]],
                   texture2d<uint>  bank   [[texture(2)]]) {
    uint2 tc = uint2(in.uv * float2(640.0, 460.0));
    uint idx = idxTex.read(tc).r;
    return lut.read(uint2(idx + 256u * bank.read(tc).r, 0));
}
)MSL";

int hwh_metal_init(void *ns_view) {
    g_dev = MTLCreateSystemDefaultDevice();
    if (!g_dev) return -1;
    if (![g_dev supportsFamily:MTLGPUFamilyApple7])
        fprintf(stderr, "note: GPU is not Apple7-class (M1/A14 or later expected)\n");
    g_q = [g_dev newCommandQueue];

    MTLTextureDescriptor *di = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatR8Uint
        width:640 height:460 mipmapped:NO];
    di.usage = MTLTextureUsageShaderRead;
    g_idx = [g_dev newTextureWithDescriptor:di];

    MTLTextureDescriptor *dl = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
        width:512 height:1 mipmapped:NO];
    dl.usage = MTLTextureUsageShaderRead;
    g_lut = [g_dev newTextureWithDescriptor:dl];

    MTLTextureDescriptor *db = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatR8Uint
        width:640 height:460 mipmapped:NO];
    db.usage = MTLTextureUsageShaderRead;
    g_bank = [g_dev newTextureWithDescriptor:db];
    hwh_metal_set_bank(NULL);

    MTLTextureDescriptor *doff = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
        width:640 height:460 mipmapped:NO];
    doff.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
    g_off = [g_dev newTextureWithDescriptor:doff];

    NSError *err = nil;
    id<MTLLibrary> lib = [g_dev newLibraryWithSource:kMSL options:nil error:&err];
    if (!lib) {
        NSLog(@"hwh_metal: MSL compile failed: %@", err.localizedDescription);
        return -2;
    }
    MTLRenderPipelineDescriptor *pd = [[MTLRenderPipelineDescriptor alloc] init];
    pd.vertexFunction   = [lib newFunctionWithName:@"vs"];
    pd.fragmentFunction = [lib newFunctionWithName:@"fs"];
    pd.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    g_pso = [g_dev newRenderPipelineStateWithDescriptor:pd error:&err];
    if (!g_pso) {
        NSLog(@"hwh_metal: PSO failed: %@", err.localizedDescription);
        return -3;
    }

    if (ns_view) {
        NSView *view = (__bridge NSView *)ns_view;
        CAMetalLayer *layer = [CAMetalLayer layer];
        layer.device       = g_dev;
        layer.pixelFormat  = MTLPixelFormatBGRA8Unorm;
        layer.drawableSize = CGSizeMake(640, 460);
        layer.contentsScale = 1.0;          /* pixel-deterministic present */
        layer.maximumDrawableCount = 3;
        layer.displaySyncEnabled = YES;
        /* compositor scaling must not bilinear-soften the 2x Retina upscale */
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

void hwh_metal_set_palette(const uint8_t *bgra_256x4) {
    [g_lut replaceRegion:MTLRegionMake2D(0, 0, 256, 1)
             mipmapLevel:0
               withBytes:bgra_256x4
             bytesPerRow:256 * 4];
}

void hwh_metal_set_control_palette(const uint8_t *bgra_256x4) {
    [g_lut replaceRegion:MTLRegionMake2D(256, 0, 256, 1)
             mipmapLevel:0
               withBytes:bgra_256x4
             bytesPerRow:256 * 4];
}

void hwh_metal_set_bank(const uint8_t *bank_640x460) {
    [g_bank replaceRegion:MTLRegionMake2D(0, 0, 640, 460)
             mipmapLevel:0
               withBytes:bank_640x460 ? bank_640x460 : g_zero_bank
             bytesPerRow:640];
}

static void encode_into(id<MTLCommandBuffer> cb, id<MTLTexture> dst) {
    MTLRenderPassDescriptor *rp = [MTLRenderPassDescriptor renderPassDescriptor];
    rp.colorAttachments[0].texture = dst;
    rp.colorAttachments[0].loadAction = MTLLoadActionDontCare;
    rp.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> enc = [cb renderCommandEncoderWithDescriptor:rp];
    [enc setRenderPipelineState:g_pso];
    [enc setFragmentTexture:g_idx atIndex:0];
    [enc setFragmentTexture:g_lut atIndex:1];
    [enc setFragmentTexture:g_bank atIndex:2];
    [enc drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [enc endEncoding];
}

int hwh_metal_present(const uint8_t *idx_640x460) {
    [g_idx replaceRegion:MTLRegionMake2D(0, 0, 640, 460)
              mipmapLevel:0
                withBytes:idx_640x460
              bytesPerRow:640];

    id<MTLCommandBuffer> cb = [g_q commandBuffer];
    if (!g_headless) {
        id<CAMetalDrawable> d = [g_layer nextDrawable];
        if (!d) return -1;
        encode_into(cb, d.texture);
        [cb presentDrawable:d];
        if (g_capture_on) {
            encode_into(cb, g_off);          /* same content, readable copy */
            [cb commit];
            [cb waitUntilCompleted];
            [g_off getBytes:g_back
                bytesPerRow:640 * 4
                  fromRegion:MTLRegionMake2D(0, 0, 640, 460)
             mipmapLevel:0];
            return 0;
        }
        [cb commit];
        [cb waitUntilCompleted];
        return 0;
    }
    encode_into(cb, g_off);
    [cb commit];
    [cb waitUntilCompleted];
    [g_off getBytes:g_back
        bytesPerRow:640 * 4
          fromRegion:MTLRegionMake2D(0, 0, 640, 460)
         mipmapLevel:0];
    return 0;
}

void hwh_metal_set_capture(int on) { g_capture_on = on; }

const uint8_t *hwh_metal_last_bgra(void) { return g_back; }

void hwh_metal_shutdown(void) { g_layer = nil; }
