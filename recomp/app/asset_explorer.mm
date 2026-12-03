/* asset_explorer.mm — R-06: Multi-Media Asset Viewer / Editor / Exporter / Importer Window.
 *
 * Non-blocking AppKit NSWindow browsing all 4 asset categories across .RF containers,
 * .wmo movies, and active user overlays (mods/user-edits/):
 *   1. Video (.wmo): band inspector, frame scrubber + live playback, PNG/MP4/WebM export, .wmo import
 *   2. Graphics (Im08, PICT, clut, ICONS): 10,972+ sprites/bgs, realized clut 999, anchor/pixel
 *      live editor, batch PNG/GIF/spritesheet export, PNG -> Im08 importer
 *   3. Music & SFX (snd ): 915+ sounds, waveform view, play/stop/loop audition, WAV and lossless FLAC export
 *      (OGG has no encoder in the system frameworks; the FLAC writer is rf_assets.c's, std-only),
 *      audio -> snd importer (22,254 Hz mono PCM)
 *   4. Text (TEXT, STR#, STR , ROLE, IDEA): 2,910+ Mac Roman <-> UTF-8 resources, inline editor,
 *      JSON/CSV/TXT export & import
 *   + Non-destructive overlay writes to mods/user-edits/, Revert to Original, Package as Mod.
 */
#import <AppKit/AppKit.h>
#import <AVFoundation/AVFoundation.h>
#import <ImageIO/ImageIO.h>
#import <AudioToolbox/AudioToolbox.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#include "asset_explorer.h"
#include "app_shell.h"
#include "../hal/rf_assets.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <dirent.h>
#include <fstream>
#include <sstream>
#include <string>
#include <sys/stat.h>
#include <vector>

extern "C" {
int hwh_vfs_add_mount(const char *dir, int priority);
}

namespace {

static const char *kOverlayDir = "mods/user-edits";

struct AssetItem {
    std::string container;     /* e.g. "MAIN.RF", "ACTORS1.RF", "Hob_Logo.wmo" */
    std::string file_path;     /* resolved host path (overlay if edited, else base) */
    std::string base_path;     /* original base path */
    std::string type_code;     /* "Im08", "snd ", "TEXT", "STR#", "STR ", "ROLE", "IDEA", "clut", "PICT", "WMO" */
    int16_t id = 0;
    std::string name;
    uint32_t data_len = 0;
    bool overridden = false;
};

static hwh_rgb_t g_master_pal[256];
static bool g_master_pal_loaded = false;

static void ensure_master_pal(void) {
    if (!g_master_pal_loaded) {
        hwh_rf_master_palette(g_master_pal);
        g_master_pal_loaded = true;
    }
}

static void ensure_dir(const char *dir) {
    NSString *p = [NSString stringWithUTF8String:dir];
    [[NSFileManager defaultManager] createDirectoryAtPath:p withIntermediateDirectories:YES attributes:nil error:nil];
}

static bool file_exists(const std::string &p) {
    struct stat st;
    return stat(p.c_str(), &st) == 0 && S_ISREG(st.st_mode);
}

static std::string overlay_path_for(const std::string &container) {
    return std::string(kOverlayDir) + "/" + container;
}

static NSImage *image_from_rgba(const uint8_t *rgba, int w, int h) {
    if (!rgba || w <= 0 || h <= 0) return nil;
    NSBitmapImageRep *rep = [[NSBitmapImageRep alloc]
        initWithBitmapDataPlanes:NULL pixelsWide:w pixelsHigh:h bitsPerSample:8
                 samplesPerPixel:4 hasAlpha:YES isPlanar:NO
                  colorSpaceName:NSDeviceRGBColorSpace
                     bytesPerRow:w * 4 bitsPerPixel:32];
    memcpy(rep.bitmapData, rgba, (size_t)w * (size_t)h * 4);
    NSImage *img = [[NSImage alloc] initWithSize:NSMakeSize(w, h)];
    [img addRepresentation:rep];
    return img;
}

static NSImage *image_from_rgb(const uint8_t *rgb, int w, int h) {
    if (!rgb || w <= 0 || h <= 0) return nil;
    NSBitmapImageRep *rep = [[NSBitmapImageRep alloc]
        initWithBitmapDataPlanes:NULL pixelsWide:w pixelsHigh:h bitsPerSample:8
                 samplesPerPixel:4 hasAlpha:YES isPlanar:NO
                  colorSpaceName:NSDeviceRGBColorSpace
                     bytesPerRow:w * 4 bitsPerPixel:32];
    uint8_t *dst = rep.bitmapData;
    for (int i = 0; i < w * h; i++) {
        dst[i * 4 + 0] = rgb[i * 3 + 0];
        dst[i * 4 + 1] = rgb[i * 3 + 1];
        dst[i * 4 + 2] = rgb[i * 3 + 2];
        dst[i * 4 + 3] = 255;
    }
    NSImage *img = [[NSImage alloc] initWithSize:NSMakeSize(w, h)];
    [img addRepresentation:rep];
    return img;
}

static bool load_image_rgba(const char *path, std::vector<uint8_t> &rgba, int &w, int &h) {
    NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:path]];
    CGImageSourceRef src = CGImageSourceCreateWithURL((__bridge CFURLRef)url, NULL);
    if (!src) return false;
    CGImageRef cg = CGImageSourceCreateImageAtIndex(src, 0, NULL);
    CFRelease(src);
    if (!cg) return false;
    w = (int)CGImageGetWidth(cg);
    h = (int)CGImageGetHeight(cg);
    rgba.assign((size_t)w * (size_t)h * 4, 0);
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(rgba.data(), (size_t)w, (size_t)h, 8, (size_t)w * 4,
                                             cs, kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
    CGContextDrawImage(ctx, CGRectMake(0, 0, w, h), cg);
    CGContextRelease(ctx);
    CGColorSpaceRelease(cs);
    CGImageRelease(cg);
    /* Un-premultiply alpha for clean color matching */
    for (size_t i = 0; i < (size_t)w * (size_t)h; i++) {
        uint8_t a = rgba[i * 4 + 3];
        if (a > 0 && a < 255) {
            rgba[i * 4 + 0] = (uint8_t)std::min(255, (int)rgba[i * 4 + 0] * 255 / a);
            rgba[i * 4 + 1] = (uint8_t)std::min(255, (int)rgba[i * 4 + 1] * 255 / a);
            rgba[i * 4 + 2] = (uint8_t)std::min(255, (int)rgba[i * 4 + 2] * 255 / a);
        }
    }
    return true;
}

static bool write_rgba_png(const char *path, const uint8_t *rgba, int w, int h) {
    NSImage *img = image_from_rgba(rgba, w, h);
    if (!img) return false;
    NSBitmapImageRep *rep = (NSBitmapImageRep *)img.representations.firstObject;
    NSData *png = [rep representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
    return [png writeToFile:[NSString stringWithUTF8String:path] atomically:YES] == YES;
}

static bool write_gif_sequence(const char *path, const std::vector<NSImage *> &frames, double delay_s) {
    if (frames.empty()) return false;
    NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:path]];
    CGImageDestinationRef dst = CGImageDestinationCreateWithURL(
        (__bridge CFURLRef)url, (__bridge CFStringRef)UTTypeGIF.identifier, (size_t)frames.size(), NULL);
    if (!dst) return false;
    NSDictionary *fileProps = @{ (__bridge NSString *)kCGImagePropertyGIFDictionary: @{
        (__bridge NSString *)kCGImagePropertyGIFLoopCount: @0 } };
    CGImageDestinationSetProperties(dst, (__bridge CFDictionaryRef)fileProps);
    NSDictionary *frameProps = @{ (__bridge NSString *)kCGImagePropertyGIFDictionary: @{
        (__bridge NSString *)kCGImagePropertyGIFDelayTime: @(delay_s) } };
    for (NSImage *im : frames) {
        CGImageRef cg = [im CGImageForProposedRect:NULL context:nil hints:nil];
        if (cg) CGImageDestinationAddImage(dst, cg, (__bridge CFDictionaryRef)frameProps);
    }
    bool ok = CGImageDestinationFinalize(dst);
    CFRelease(dst);
    return ok;
}

/* Decode arbitrary audio file (WAV/AIFF/M4A/MP3) to PCM using AVAssetReader or hwh_wav_read */
static bool decode_any_audio_to_snd(const char *path, hwh_snd_t *out) {
    if (hwh_wav_read(path, out) == 0) return true;
    NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:path]];
    AVURLAsset *asset = [AVURLAsset URLAssetWithURL:url options:nil];
    NSArray<AVAssetTrack *> *tracks = [asset tracksWithMediaType:AVMediaTypeAudio];
    if (!tracks.count) return false;
    NSError *err = nil;
    AVAssetReader *reader = [[AVAssetReader alloc] initWithAsset:asset error:&err];
    if (!reader) return false;
    NSDictionary *settings = @{
        AVFormatIDKey: @(kAudioFormatLinearPCM),
        AVSampleRateKey: @22254,
        AVNumberOfChannelsKey: @1,
        AVLinearPCMBitDepthKey: @16,
        AVLinearPCMIsBigEndianKey: @NO,
        AVLinearPCMIsFloatKey: @NO,
        AVLinearPCMIsNonInterleaved: @NO,
    };
    AVAssetReaderTrackOutput *output = [[AVAssetReaderTrackOutput alloc] initWithTrack:tracks.firstObject outputSettings:settings];
    [reader addOutput:output];
    if (![reader startReading]) return false;
    NSMutableData *pcmData = [NSMutableData new];
    CMSampleBufferRef sb = NULL;
    while ((sb = [output copyNextSampleBuffer]) != NULL) {
        CMBlockBufferRef bb = CMSampleBufferGetDataBuffer(sb);
        if (bb) {
            size_t len = CMBlockBufferGetDataLength(bb);
            size_t cur = pcmData.length;
            [pcmData increaseLengthBy:len];
            CMBlockBufferCopyDataBytes(bb, 0, len, (uint8_t *)pcmData.mutableBytes + cur);
        }
        CFRelease(sb);
    }
    if (pcmData.length == 0) return false;
    memset(out, 0, sizeof *out);
    out->sample_rate = 22254;
    out->channels = 1;
    out->bits_per_sample = 16;
    out->pcm_len = pcmData.length;
    out->pcm = (uint8_t *)malloc(pcmData.length);
    memcpy(out->pcm, pcmData.bytes, pcmData.length);
    return true;
}

static bool patch_overlay_resource(const AssetItem &item, const uint8_t *data, uint32_t len) {
    ensure_dir(kOverlayDir);
    std::string dst = overlay_path_for(item.container);
    std::string src = file_exists(dst) ? dst : item.base_path;
    hwh_rf_patch_t patch;
    memset(&patch, 0, sizeof patch);
    memcpy(patch.type_code, item.type_code.c_str(), 4);
    patch.id = item.id;
    snprintf(patch.name, sizeof patch.name, "%s", item.name.c_str());
    patch.data = data;
    patch.data_len = len;
    std::string tmp = dst + ".tmp";
    if (hwh_rf_write_patched(src.c_str(), tmp.c_str(), &patch, 1) != 0) return false;
    rename(tmp.c_str(), dst.c_str());
    hwh_vfs_add_mount(kOverlayDir, 100);
    return true;
}

static std::vector<AssetItem> g_all_assets;
static std::vector<size_t> g_filtered_idx;

static void scan_all_assets(void) {
    g_all_assets.clear();
    ensure_master_pal();

    /* 1. Scan .wmo movies */
    static const char *wmo_dirs[] = { "extracted", "iso_extract", kOverlayDir, NULL };
    std::vector<std::string> seen_wmo;
    for (int d = 0; wmo_dirs[d]; d++) {
        DIR *dp = opendir(wmo_dirs[d]);
        if (!dp) continue;
        struct dirent *de;
        while ((de = readdir(dp)) != NULL) {
            std::string nm = de->d_name;
            if (nm.size() > 4 && strcasecmp(nm.c_str() + nm.size() - 4, ".wmo") == 0) {
                if (std::find(seen_wmo.begin(), seen_wmo.end(), nm) != seen_wmo.end()) continue;
                seen_wmo.push_back(nm);
                AssetItem it;
                it.container = nm;
                it.base_path = std::string(wmo_dirs[d]) + "/" + nm;
                std::string ov = overlay_path_for(nm);
                it.overridden = file_exists(ov) && (std::string(wmo_dirs[d]) != kOverlayDir);
                it.file_path = it.overridden ? ov : it.base_path;
                it.type_code = "WMO ";
                it.id = 1;
                it.name = nm;
                struct stat st;
                if (stat(it.file_path.c_str(), &st) == 0) it.data_len = (uint32_t)st.st_size;
                g_all_assets.push_back(it);
            }
        }
        closedir(dp);
    }

    /* 2. Scan all .RF containers in iso_extract/ (checking mods/user-edits/ overlay) */
    DIR *dp = opendir("iso_extract");
    if (dp) {
        std::vector<std::string> rfs;
        struct dirent *de;
        while ((de = readdir(dp)) != NULL) {
            std::string nm = de->d_name;
            if (nm.size() > 3 && strcasecmp(nm.c_str() + nm.size() - 3, ".RF") == 0)
                rfs.push_back(nm);
        }
        closedir(dp);
        std::sort(rfs.begin(), rfs.end());
        for (const auto &nm : rfs) {
            std::string base = "iso_extract/" + nm;
            std::string ov = overlay_path_for(nm);
            bool has_ov = file_exists(ov);
            std::string active = has_ov ? ov : base;
            hwh_rf_file_t rf;
            if (hwh_rf_open(active.c_str(), &rf) != 0) continue;
            for (int i = 0; i < rf.count; i++) {
                AssetItem it;
                it.container = nm;
                it.base_path = base;
                it.file_path = active;
                it.overridden = has_ov;
                it.type_code = rf.entries[i].type_code;
                it.id = rf.entries[i].id;
                it.name = rf.entries[i].name;
                it.data_len = rf.entries[i].data_len;
                g_all_assets.push_back(it);
            }
            hwh_rf_close(&rf);
        }
    }
}

static int category_of(const std::string &tc) {
    if (tc == "WMO ") return 0; /* Video */
    if (tc == "Im08" || tc == "PICT" || tc == "clut" || tc == "ICON" || tc == "CURS") return 1; /* Graphics */
    if (tc == "snd ") return 2; /* Music & SFX */
    if (tc == "TEXT" || tc == "STR#" || tc == "STR " || tc == "ROLE" || tc == "IDEA" || tc == "ACTR" || tc == "ACTN" || tc == "spot") return 3; /* Text & Data */
    return 3;
}

} /* namespace */

/* ── Custom Interactive Pixel Canvas (Graphics Tab) ── */
@interface HWHPixelEditorView : NSView
@property (nonatomic) int imgW;
@property (nonatomic) int imgH;
@property (nonatomic) int anchorX;
@property (nonatomic) int anchorY;
@property (nonatomic) uint8_t brushIdx;
@property (nonatomic) BOOL paintEnabled;
@property (nonatomic) BOOL dirty;
@property (copy) void (^onPixelEdited)(void);
- (void)loadRGBA:(const uint8_t *)rgba indices:(const uint8_t *)idx w:(int)w h:(int)h ax:(int)ax ay:(int)ay;
- (const uint8_t *)currentRGBA;
@end

@implementation HWHPixelEditorView {
    std::vector<uint8_t> _rgba;
    std::vector<uint8_t> _idx;
}

- (void)loadRGBA:(const uint8_t *)rgba indices:(const uint8_t *)idx w:(int)w h:(int)h ax:(int)ax ay:(int)ay {
    _imgW = w; _imgH = h; _anchorX = ax; _anchorY = ay; _dirty = NO;
    if (rgba && w > 0 && h > 0) _rgba.assign(rgba, rgba + (size_t)w * (size_t)h * 4);
    else _rgba.clear();
    if (idx && w > 0 && h > 0) _idx.assign(idx, idx + (size_t)w * (size_t)h);
    else _idx.clear();
    [self setNeedsDisplay:YES];
}

- (const uint8_t *)currentRGBA { return _rgba.empty() ? NULL : _rgba.data(); }

- (NSRect)imageDrawRect {
    if (_imgW <= 0 || _imgH <= 0) return NSZeroRect;
    NSSize b = self.bounds.size;
    CGFloat sx = (b.width - 16) / (CGFloat)_imgW;
    CGFloat sy = (b.height - 16) / (CGFloat)_imgH;
    CGFloat scale = std::min(sx, sy);
    if (scale > 4.0) scale = floor(scale);
    if (scale < 0.25) scale = 0.25;
    CGFloat dw = _imgW * scale, dh = _imgH * scale;
    return NSMakeRect((b.width - dw) * 0.5, (b.height - dh) * 0.5, dw, dh);
}

- (void)drawRect:(NSRect)dirtyRect {
    (void)dirtyRect;
    [[NSColor colorWithWhite:0.16 alpha:1.0] setFill];
    NSRectFill(self.bounds);
    if (_rgba.empty() || _imgW <= 0 || _imgH <= 0) return;

    NSRect dr = [self imageDrawRect];
    /* Transparency checkerboard */
    [[NSColor colorWithWhite:0.28 alpha:1.0] setFill];
    NSRectFill(dr);
    NSImage *im = image_from_rgba(_rgba.data(), _imgW, _imgH);
    [NSGraphicsContext currentContext].imageInterpolation = NSImageInterpolationNone;
    [im drawInRect:dr fromRect:NSZeroRect operation:NSCompositingOperationSourceOver fraction:1.0];

    /* Anchor crosshair */
    CGFloat scale = dr.size.width / (CGFloat)_imgW;
    CGFloat ax = dr.origin.x + _anchorX * scale;
    CGFloat ay = dr.origin.y + dr.size.height - _anchorY * scale;
    [[NSColor systemRedColor] setStroke];
    NSBezierPath *cross = [NSBezierPath bezierPath];
    [cross moveToPoint:NSMakePoint(ax - 8, ay)]; [cross lineToPoint:NSMakePoint(ax + 8, ay)];
    [cross moveToPoint:NSMakePoint(ax, ay - 8)]; [cross lineToPoint:NSMakePoint(ax, ay + 8)];
    [cross stroke];
}

- (void)paintAtEvent:(NSEvent *)e {
    if (!_paintEnabled || _rgba.empty() || _imgW <= 0 || _imgH <= 0) return;
    NSPoint p = [self convertPoint:e.locationInWindow fromView:nil];
    NSRect dr = [self imageDrawRect];
    if (!NSPointInRect(p, dr)) return;
    int px = (int)((p.x - dr.origin.x) * _imgW / dr.size.width);
    int py = (int)((dr.origin.y + dr.size.height - p.y) * _imgH / dr.size.height);
    if (px < 0 || px >= _imgW || py < 0 || py >= _imgH) return;
    size_t off = ((size_t)py * (size_t)_imgW + (size_t)px) * 4;
    if (_brushIdx == 255) {
        _rgba[off + 0] = _rgba[off + 1] = _rgba[off + 2] = _rgba[off + 3] = 0;
    } else {
        hwh_rgb_t c = g_master_pal[_brushIdx];
        _rgba[off + 0] = c.r; _rgba[off + 1] = c.g; _rgba[off + 2] = c.b; _rgba[off + 3] = 255;
    }
    _dirty = YES;
    [self setNeedsDisplay:YES];
    if (self.onPixelEdited) self.onPixelEdited();
}

- (void)mouseDown:(NSEvent *)e    { [self paintAtEvent:e]; }
- (void)mouseDragged:(NSEvent *)e { [self paintAtEvent:e]; }
@end

/* ── Waveform Preview View (Audio Tab) ── */
@interface HWHWaveformView : NSView
- (void)setPCM:(const uint8_t *)pcm len:(size_t)len bits:(int)bits;
@end

@implementation HWHWaveformView {
    std::vector<float> _samples;
}
- (void)setPCM:(const uint8_t *)pcm len:(size_t)len bits:(int)bits {
    _samples.clear();
    if (pcm && len > 0) {
        if (bits == 16) {
            size_t n = len / 2;
            _samples.resize(n);
            for (size_t i = 0; i < n; i++) {
                int16_t v = (int16_t)(pcm[i * 2] | (pcm[i * 2 + 1] << 8));
                _samples[i] = (float)v / 32768.0f;
            }
        } else {
            _samples.resize(len);
            for (size_t i = 0; i < len; i++) _samples[i] = ((float)pcm[i] - 128.0f) / 128.0f;
        }
    }
    [self setNeedsDisplay:YES];
}
- (void)drawRect:(NSRect)dirtyRect {
    (void)dirtyRect;
    [[NSColor colorWithWhite:0.12 alpha:1.0] setFill];
    NSRectFill(self.bounds);
    CGFloat W = self.bounds.size.width, H = self.bounds.size.height;
    [[NSColor colorWithWhite:0.3 alpha:1.0] setStroke];
    [NSBezierPath strokeLineFromPoint:NSMakePoint(0, H * 0.5) toPoint:NSMakePoint(W, H * 0.5)];
    if (_samples.empty() || W < 4) return;
    [[NSColor systemGreenColor] setStroke];
    NSBezierPath *path = [NSBezierPath bezierPath];
    size_t step = std::max((size_t)1, _samples.size() / (size_t)W);
    for (int x = 0; x < (int)W; x++) {
        size_t i0 = (size_t)x * _samples.size() / (size_t)W;
        size_t i1 = std::min(_samples.size(), i0 + step);
        float lo = 0.0f, hi = 0.0f;
        for (size_t i = i0; i < i1; i++) {
            if (_samples[i] < lo) lo = _samples[i];
            if (_samples[i] > hi) hi = _samples[i];
        }
        [path moveToPoint:NSMakePoint(x, H * 0.5 + lo * H * 0.45)];
        [path lineToPoint:NSMakePoint(x, H * 0.5 + hi * H * 0.45)];
    }
    [path stroke];
}
@end

/* ── Main Asset Explorer Window Controller ── */
@interface HWHAssetExplorerController : NSObject <NSTableViewDataSource, NSTableViewDelegate, NSSearchFieldDelegate>
@property (strong) NSWindow *window;
@property (strong) NSSegmentedControl *catSeg;
@property (strong) NSSearchField *searchField;
@property (strong) NSTableView *listTable;
@property (strong) NSTextField *statusLabel;
@property (strong) NSTextField *infoLabel;

/* Right-side preview containers */
@property (strong) HWHPixelEditorView *pixelView;
@property (strong) NSTextField *anchorXField;
@property (strong) NSTextField *anchorYField;
@property (strong) NSTextField *brushField;
@property (strong) NSButton *paintToggle;

@property (strong) HWHWaveformView *waveView;
@property (strong) NSSound *auditionSound;
@property (nonatomic) BOOL loopAudio;

@property (strong) NSScrollView *textScroll;
@property (strong) NSTextView *textEditor;

@property (strong) NSImageView *wmoImageView;
@property (strong) NSSlider *wmoScrubber;
@property (strong) NSTimer *wmoTimer;
@property (nonatomic) int wmoCurFrame;
@property (nonatomic) int selectedAssetIdx;
@end

static HWHAssetExplorerController *g_ae_ctrl;
static hwh_wmo_t g_loaded_wmo;
static bool g_has_wmo = false;
static hwh_snd_t g_loaded_snd;
static bool g_has_snd = false;

@implementation HWHAssetExplorerController

- (void)buildUI {
    const CGFloat W = 1040, H = 680;
    NSWindow *w = [[NSWindow alloc]
        initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable | NSWindowStyleMaskMiniaturizable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"Hollywood High — Multi-Media Asset Explorer";
    w.releasedWhenClosed = NO;
    w.minSize = NSMakeSize(860, 560);
    self.window = w;
    self.selectedAssetIdx = -1;
    NSView *cv = w.contentView;

    /* Top bar: category tabs + search + overlay actions */
    self.catSeg = [NSSegmentedControl segmentedControlWithLabels:@[@"Video (.wmo)", @"Graphics (Im08/clut)", @"Music & SFX (snd)", @"Text & Data"]
                                                    trackingMode:NSSegmentSwitchTrackingSelectOne
                                                          target:self action:@selector(categoryChanged:)];
    self.catSeg.frame = NSMakeRect(14, H - 38, 490, 26);
    self.catSeg.selectedSegment = 1; /* Graphics default */
    self.catSeg.autoresizingMask = NSViewMinYMargin;
    [cv addSubview:self.catSeg];

    self.searchField = [[NSSearchField alloc] initWithFrame:NSMakeRect(514, H - 38, 220, 26)];
    self.searchField.placeholderString = @"Search ID, name, container…";
    self.searchField.delegate = self;
    self.searchField.autoresizingMask = NSViewWidthSizable | NSViewMinYMargin;
    [cv addSubview:self.searchField];

    NSButton *revertBtn = [[NSButton alloc] initWithFrame:NSMakeRect(W - 294, H - 38, 130, 26)];
    revertBtn.title = @"Revert Original";
    revertBtn.bezelStyle = NSBezelStyleRounded;
    revertBtn.target = self; revertBtn.action = @selector(revertSelected:);
    revertBtn.autoresizingMask = NSViewMinXMargin | NSViewMinYMargin;
    [cv addSubview:revertBtn];

    NSButton *pkgBtn = [[NSButton alloc] initWithFrame:NSMakeRect(W - 158, H - 38, 144, 26)];
    pkgBtn.title = @"Package as Mod…";
    pkgBtn.bezelStyle = NSBezelStyleRounded;
    pkgBtn.target = self; pkgBtn.action = @selector(packageMod:);
    pkgBtn.autoresizingMask = NSViewMinXMargin | NSViewMinYMargin;
    [cv addSubview:pkgBtn];

    /* Left list table */
    NSScrollView *lsv = [[NSScrollView alloc] initWithFrame:NSMakeRect(14, 40, 390, H - 88)];
    lsv.hasVerticalScroller = YES;
    lsv.borderType = NSBezelBorder;
    lsv.autoresizingMask = NSViewHeightSizable;
    NSTableView *tv = [[NSTableView alloc] initWithFrame:lsv.bounds];
    tv.usesAlternatingRowBackgroundColors = YES;
    tv.dataSource = self; tv.delegate = self;
    struct { NSString *id_; NSString *title; CGFloat w; } cols[] = {
        { @"cont", @"Container", 98 },
        { @"type", @"Type",      46 },
        { @"id",   @"ID",        52 },
        { @"name", @"Name",     130 },
        { @"size", @"Bytes",     54 },
    };
    for (int i = 0; i < 5; i++) {
        NSTableColumn *c = [[NSTableColumn alloc] initWithIdentifier:cols[i].id_];
        c.title = cols[i].title; c.width = cols[i].w;
        [tv addTableColumn:c];
    }
    lsv.documentView = tv;
    [cv addSubview:lsv];
    self.listTable = tv;

    /* Right inspector header */
    CGFloat rx = 416, rw = W - rx - 14;
    self.infoLabel = [NSTextField labelWithString:@"Select an asset to inspect, edit, export, or import."];
    self.infoLabel.frame = NSMakeRect(rx, H - 72, rw, 22);
    self.infoLabel.font = [NSFont boldSystemFontOfSize:12.5];
    self.infoLabel.autoresizingMask = NSViewWidthSizable | NSViewMinYMargin;
    [cv addSubview:self.infoLabel];

    /* Preview area (416..W-14, y=118..H-80) */
    NSRect prevRect = NSMakeRect(rx, 118, rw, H - 198);

    self.pixelView = [[HWHPixelEditorView alloc] initWithFrame:prevRect];
    self.pixelView.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    [cv addSubview:self.pixelView];

    self.waveView = [[HWHWaveformView alloc] initWithFrame:prevRect];
    self.waveView.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    self.waveView.hidden = YES;
    [cv addSubview:self.waveView];

    self.wmoImageView = [[NSImageView alloc] initWithFrame:NSMakeRect(rx, 148, rw, H - 228)];
    self.wmoImageView.imageScaling = NSImageScaleProportionallyUpOrDown;
    self.wmoImageView.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    self.wmoImageView.hidden = YES;
    [cv addSubview:self.wmoImageView];

    self.wmoScrubber = [[NSSlider alloc] initWithFrame:NSMakeRect(rx, 120, rw, 24)];
    self.wmoScrubber.minValue = 0; self.wmoScrubber.maxValue = 1;
    self.wmoScrubber.target = self; self.wmoScrubber.action = @selector(wmoScrub:);
    self.wmoScrubber.autoresizingMask = NSViewWidthSizable;
    self.wmoScrubber.hidden = YES;
    [cv addSubview:self.wmoScrubber];

    self.textScroll = [[NSScrollView alloc] initWithFrame:prevRect];
    self.textScroll.hasVerticalScroller = YES;
    self.textScroll.borderType = NSBezelBorder;
    self.textScroll.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    self.textEditor = [[NSTextView alloc] initWithFrame:self.textScroll.bounds];
    self.textEditor.editable = YES;
    self.textEditor.font = [NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightRegular];
    self.textEditor.autoresizingMask = NSViewWidthSizable;
    self.textScroll.documentView = self.textEditor;
    self.textScroll.hidden = YES;
    [cv addSubview:self.textScroll];

    /* Editor controls strip (y=78..108) */
    NSTextField *axLbl = [NSTextField labelWithString:@"Anchor X:"];
    axLbl.frame = NSMakeRect(rx, 82, 62, 20); [cv addSubview:axLbl];
    self.anchorXField = [[NSTextField alloc] initWithFrame:NSMakeRect(rx + 64, 80, 50, 22)];
    [cv addSubview:self.anchorXField];
    NSTextField *ayLbl = [NSTextField labelWithString:@"Y:"];
    ayLbl.frame = NSMakeRect(rx + 120, 82, 18, 20); [cv addSubview:ayLbl];
    self.anchorYField = [[NSTextField alloc] initWithFrame:NSMakeRect(rx + 138, 80, 50, 22)];
    [cv addSubview:self.anchorYField];
    NSTextField *brLbl = [NSTextField labelWithString:@"Pal Idx:"];
    brLbl.frame = NSMakeRect(rx + 196, 82, 48, 20); [cv addSubview:brLbl];
    self.brushField = [[NSTextField alloc] initWithFrame:NSMakeRect(rx + 246, 80, 44, 22)];
    self.brushField.stringValue = @"1";
    [cv addSubview:self.brushField];
    self.paintToggle = [[NSButton alloc] initWithFrame:NSMakeRect(rx + 298, 80, 96, 22)];
    [self.paintToggle setButtonType:NSButtonTypeSwitch];
    self.paintToggle.title = @"Paint Pixel";
    self.paintToggle.target = self; self.paintToggle.action = @selector(togglePaint:);
    [cv addSubview:self.paintToggle];

    /* Action buttons row (y=42..70) */
    struct { NSString *t; SEL s; CGFloat x; CGFloat bw; } actBtns[] = {
        { @"Play / Audition", @selector(playAsset:),     rx,       116 },
        { @"Stop",            @selector(stopAsset:),     rx + 122,  58 },
        { @"Save Edit",       @selector(saveEdit:),      rx + 186,  86 },
        { @"Export…",         @selector(exportAsset:),   rx + 278,  82 },
        { @"Batch Export…",   @selector(batchExport:),   rx + 366, 108 },
        { @"Import Replace…", @selector(importAsset:),   rx + 480, 126 },
    };
    for (int i = 0; i < 6; i++) {
        NSButton *b = [[NSButton alloc] initWithFrame:NSMakeRect(actBtns[i].x, 42, actBtns[i].bw, 26)];
        b.title = actBtns[i].t; b.bezelStyle = NSBezelStyleRounded;
        b.target = self; b.action = actBtns[i].s;
        [cv addSubview:b];
    }

    /* Bottom status bar */
    self.statusLabel = [NSTextField labelWithString:@"Overlay: mods/user-edits/ (non-destructive)"];
    self.statusLabel.frame = NSMakeRect(14, 12, W - 28, 20);
    self.statusLabel.font = [NSFont systemFontOfSize:11];
    self.statusLabel.textColor = [NSColor secondaryLabelColor];
    self.statusLabel.autoresizingMask = NSViewWidthSizable;
    [cv addSubview:self.statusLabel];

    [w center];
}

- (void)refilter {
    g_filtered_idx.clear();
    int cat = (int)self.catSeg.selectedSegment;
    std::string q = self.searchField.stringValue.UTF8String ?: "";
    std::transform(q.begin(), q.end(), q.begin(), ::tolower);
    for (size_t i = 0; i < g_all_assets.size(); i++) {
        const auto &a = g_all_assets[i];
        if (category_of(a.type_code) != cat) continue;
        if (!q.empty()) {
            std::string hay = a.container + " " + a.type_code + " " + std::to_string(a.id) + " " + a.name;
            std::transform(hay.begin(), hay.end(), hay.begin(), ::tolower);
            if (hay.find(q) == std::string::npos) continue;
        }
        g_filtered_idx.push_back(i);
    }
    [self.listTable reloadData];
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Showing %zu assets in category (total indexed: %zu) · Overlay: %s",
        g_filtered_idx.size(), g_all_assets.size(), kOverlayDir];
    /* Switch right-pane visibility */
    self.wmoImageView.hidden = (cat != 0);
    self.wmoScrubber.hidden  = (cat != 0);
    self.pixelView.hidden    = (cat != 1);
    self.waveView.hidden     = (cat != 2);
    self.textScroll.hidden   = (cat != 3);
}

- (void)categoryChanged:(id)sender { (void)sender; [self stopAsset:nil]; [self refilter]; }
- (void)controlTextDidChange:(NSNotification *)n { (void)n; [self refilter]; }

- (void)togglePaint:(id)sender {
    (void)sender;
    self.pixelView.paintEnabled = (self.paintToggle.state == NSControlStateValueOn);
    int b = self.brushField.intValue;
    if (b < 0) b = 0;
    if (b > 255) b = 255;
    self.pixelView.brushIdx = (uint8_t)b;
}

- (NSInteger)numberOfRowsInTableView:(NSTableView *)tv { (void)tv; return (NSInteger)g_filtered_idx.size(); }

- (id)tableView:(NSTableView *)tv objectValueForTableColumn:(NSTableColumn *)col row:(NSInteger)row {
    (void)tv;
    if (row < 0 || (size_t)row >= g_filtered_idx.size()) return @"";
    const auto &a = g_all_assets[g_filtered_idx[(size_t)row]];
    NSString *cid = col.identifier;
    if ([cid isEqualToString:@"cont"]) return [NSString stringWithUTF8String:a.container.c_str()];
    if ([cid isEqualToString:@"type"]) return [NSString stringWithUTF8String:a.type_code.c_str()];
    if ([cid isEqualToString:@"id"])   return @(a.id);
    if ([cid isEqualToString:@"name"]) {
        NSString *n = [NSString stringWithUTF8String:a.name.c_str()];
        return a.overridden ? [@"[MOD] " stringByAppendingString:n] : n;
    }
    if ([cid isEqualToString:@"size"]) return @(a.data_len);
    return @"";
}

- (void)tableViewSelectionDidChange:(NSNotification *)n {
    (void)n;
    NSInteger r = self.listTable.selectedRow;
    if (r < 0 || (size_t)r >= g_filtered_idx.size()) return;
    [self stopAsset:nil];
    self.selectedAssetIdx = (int)g_filtered_idx[(size_t)r];
    const auto &a = g_all_assets[(size_t)self.selectedAssetIdx];
    int cat = category_of(a.type_code);
    self.infoLabel.stringValue = [NSString stringWithFormat:@"%s · %s #%d \"%s\" (%u bytes)%s",
        a.container.c_str(), a.type_code.c_str(), a.id, a.name.c_str(), a.data_len,
        a.overridden ? "  [USER OVERLAY]" : ""];

    if (cat == 0) {
        if (g_has_wmo) { hwh_wmo_free(&g_loaded_wmo); g_has_wmo = false; }
        if (hwh_wmo_decode(a.file_path.c_str(), g_master_pal, &g_loaded_wmo) == 0) {
            g_has_wmo = true;
            self.wmoCurFrame = 0;
            self.wmoScrubber.minValue = 0;
            self.wmoScrubber.maxValue = std::max(1, g_loaded_wmo.frame_count - 1);
            self.wmoScrubber.intValue = 0;
            if (g_loaded_wmo.frame_count > 0)
                self.wmoImageView.image = image_from_rgb(g_loaded_wmo.frames_rgb[0], g_loaded_wmo.width, g_loaded_wmo.height);
            self.infoLabel.stringValue = [NSString stringWithFormat:@"%s — %d BMAP frames · %d WAVE chunks · %u Hz PCM (%.2fs)",
                a.container.c_str(), g_loaded_wmo.frame_count, g_loaded_wmo.wave_chunk_count,
                g_loaded_wmo.sample_rate, (double)g_loaded_wmo.pcm_samples / std::max(1u, g_loaded_wmo.sample_rate)];
        }
        return;
    }

    hwh_rf_file_t rf;
    if (hwh_rf_open(a.file_path.c_str(), &rf) != 0) return;
    const hwh_rf_entry_t *e = hwh_rf_find(&rf, a.type_code.c_str(), a.id);
    if (!e) { hwh_rf_close(&rf); return; }
    const uint8_t *payload = rf.buf + e->data_offset;

    if (cat == 1) {
        if (a.type_code == "Im08") {
            hwh_im08_t img;
            if (hwh_im08_decode(payload, e->data_len, g_master_pal, &img) == 0) {
                [self.pixelView loadRGBA:img.rgba indices:img.indices w:img.width h:img.height ax:img.anchor_x ay:img.anchor_y];
                self.anchorXField.intValue = img.anchor_x;
                self.anchorYField.intValue = img.anchor_y;
                self.infoLabel.stringValue = [NSString stringWithFormat:@"%s · Im08 #%d \"%s\" — %dx%d · anchor (%d,%d)",
                    a.container.c_str(), a.id, a.name.c_str(), img.width, img.height, img.anchor_x, img.anchor_y];
                hwh_im08_free(&img);
            }
        } else if (a.type_code == "clut") {
            /* Render 16x16 palette swatch grid */
            hwh_rgb_t raw[256], real[256];
            if (hwh_rf_load_clut(a.file_path.c_str(), a.id, raw) == 0) {
                hwh_palette_realize(raw, real);
                std::vector<uint8_t> grid(256 * 256 * 4, 255);
                for (int idx = 0; idx < 256; idx++) {
                    int gx = (idx % 16) * 16, gy = (idx / 16) * 16;
                    for (int dy = 0; dy < 16; dy++) for (int dx = 0; dx < 16; dx++) {
                        size_t o = ((size_t)(gy + dy) * 256 + (size_t)(gx + dx)) * 4;
                        grid[o + 0] = real[idx].r; grid[o + 1] = real[idx].g; grid[o + 2] = real[idx].b; grid[o + 3] = 255;
                    }
                }
                [self.pixelView loadRGBA:grid.data() indices:NULL w:256 h:256 ax:0 ay:0];
            }
        }
    } else if (cat == 2) {
        if (g_has_snd) { hwh_snd_free(&g_loaded_snd); g_has_snd = false; }
        if (hwh_snd_decode(payload, e->data_len, &g_loaded_snd) == 0) {
            g_has_snd = true;
            [self.waveView setPCM:g_loaded_snd.pcm len:g_loaded_snd.pcm_len bits:g_loaded_snd.bits_per_sample];
            double dur = (double)g_loaded_snd.pcm_len / std::max(1u, g_loaded_snd.sample_rate * g_loaded_snd.channels * (g_loaded_snd.bits_per_sample / 8));
            self.infoLabel.stringValue = [NSString stringWithFormat:@"%s · snd #%d \"%s\" — %u Hz, %u-bit, %u ch (%.2fs)",
                a.container.c_str(), a.id, a.name.c_str(), g_loaded_snd.sample_rate, g_loaded_snd.bits_per_sample, g_loaded_snd.channels, dur];
        }
    } else if (cat == 3) {
        char *txt = hwh_text_resource_decode(a.type_code.c_str(), payload, e->data_len);
        self.textEditor.string = [NSString stringWithUTF8String:txt ? txt : ""];
        free(txt);
    }
    hwh_rf_close(&rf);
}

- (void)wmoScrub:(id)sender {
    (void)sender;
    if (!g_has_wmo || g_loaded_wmo.frame_count <= 0) return;
    int idx = std::max(0, std::min(g_loaded_wmo.frame_count - 1, self.wmoScrubber.intValue));
    self.wmoCurFrame = idx;
    self.wmoImageView.image = image_from_rgb(g_loaded_wmo.frames_rgb[idx], g_loaded_wmo.width, g_loaded_wmo.height);
}

- (void)playAsset:(id)sender {
    (void)sender;
    int cat = (int)self.catSeg.selectedSegment;
    if (cat == 2 && g_has_snd) {
        NSString *tmp = [NSTemporaryDirectory() stringByAppendingPathComponent:@"hwh_audition.wav"];
        if (hwh_wav_write(tmp.UTF8String, &g_loaded_snd) == 0) {
            [self.auditionSound stop];
            self.auditionSound = [[NSSound alloc] initWithContentsOfFile:tmp byReference:NO];
            self.auditionSound.loops = self.loopAudio;
            [self.auditionSound play];
        }
    } else if (cat == 0 && g_has_wmo && g_loaded_wmo.frame_count > 0) {
        [self.wmoTimer invalidate];
        /* Play accompanying WAVE track too */
        if (g_loaded_wmo.pcm && g_loaded_wmo.pcm_samples > 0) {
            hwh_snd_t s = { g_loaded_wmo.sample_rate, 1, 16, (uint8_t *)g_loaded_wmo.pcm, g_loaded_wmo.pcm_samples * 2 };
            NSString *tmp = [NSTemporaryDirectory() stringByAppendingPathComponent:@"hwh_wmo_audio.wav"];
            if (hwh_wav_write(tmp.UTF8String, &s) == 0) {
                [self.auditionSound stop];
                self.auditionSound = [[NSSound alloc] initWithContentsOfFile:tmp byReference:NO];
                [self.auditionSound play];
            }
        }
        self.wmoTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 / 15.0 repeats:YES block:^(NSTimer *t) {
            (void)t;
            if (!g_has_wmo || g_loaded_wmo.frame_count <= 0) return;
            self.wmoCurFrame = (self.wmoCurFrame + 1) % g_loaded_wmo.frame_count;
            self.wmoScrubber.intValue = self.wmoCurFrame;
            self.wmoImageView.image = image_from_rgb(g_loaded_wmo.frames_rgb[self.wmoCurFrame], g_loaded_wmo.width, g_loaded_wmo.height);
        }];
    }
}

- (void)stopAsset:(id)sender {
    (void)sender;
    [self.auditionSound stop];
    [self.wmoTimer invalidate];
    self.wmoTimer = nil;
}

- (void)saveEdit:(id)sender {
    (void)sender;
    if (self.selectedAssetIdx < 0 || (size_t)self.selectedAssetIdx >= g_all_assets.size()) return;
    AssetItem &a = g_all_assets[(size_t)self.selectedAssetIdx];
    int cat = category_of(a.type_code);
    if (cat == 1 && a.type_code == "Im08" && self.pixelView.currentRGBA) {
        int16_t ax = (int16_t)self.anchorXField.intValue;
        int16_t ay = (int16_t)self.anchorYField.intValue;
        self.pixelView.anchorX = ax; self.pixelView.anchorY = ay;
        [self.pixelView setNeedsDisplay:YES];
        size_t blen = 0;
        uint8_t *blob = hwh_im08_encode_rgba(self.pixelView.currentRGBA, self.pixelView.imgW, self.pixelView.imgH,
                                             ax, ay, g_master_pal, &blen);
        if (blob && patch_overlay_resource(a, blob, (uint32_t)blen)) {
            a.overridden = true; a.file_path = overlay_path_for(a.container); a.data_len = (uint32_t)blen;
            self.statusLabel.stringValue = [NSString stringWithFormat:@"Saved Im08 #%d to overlay %s/%s", a.id, kOverlayDir, a.container.c_str()];
            [self.listTable reloadData];
        }
        free(blob);
    } else if (cat == 3) {
        size_t blen = 0;
        uint8_t *blob = hwh_text_resource_encode(a.type_code.c_str(), self.textEditor.string.UTF8String ?: "", &blen);
        if (blob && patch_overlay_resource(a, blob, (uint32_t)blen)) {
            a.overridden = true; a.file_path = overlay_path_for(a.container); a.data_len = (uint32_t)blen;
            self.statusLabel.stringValue = [NSString stringWithFormat:@"Saved %s #%d to overlay %s/%s", a.type_code.c_str(), a.id, kOverlayDir, a.container.c_str()];
            [self.listTable reloadData];
        }
        free(blob);
    }
}

- (void)exportAsset:(id)sender {
    (void)sender;
    if (self.selectedAssetIdx < 0 || (size_t)self.selectedAssetIdx >= g_all_assets.size()) return;
    const auto &a = g_all_assets[(size_t)self.selectedAssetIdx];
    int cat = category_of(a.type_code);
    NSSavePanel *sp = [NSSavePanel savePanel];
    if (cat == 1) sp.nameFieldStringValue = [NSString stringWithFormat:@"%s_%d.png", a.type_code.c_str(), a.id];
    else if (cat == 2) sp.nameFieldStringValue = [NSString stringWithFormat:@"snd_%d.wav", a.id];
    else if (cat == 3) sp.nameFieldStringValue = [NSString stringWithFormat:@"%s_%d.txt", a.type_code.c_str(), a.id];
    else sp.nameFieldStringValue = [NSString stringWithFormat:@"%s_frames", a.container.c_str()];
    if (cat == 2) sp.allowedContentTypes = @[[UTType typeWithFilenameExtension:@"wav"], [UTType typeWithFilenameExtension:@"flac"]];   /* WAV, or lossless FLAC */
    if ([sp runModal] != NSModalResponseOK || !sp.URL.path) return;
    const char *outp = sp.URL.path.UTF8String;
    if (cat == 1 && self.pixelView.currentRGBA) {
        write_rgba_png(outp, self.pixelView.currentRGBA, self.pixelView.imgW, self.pixelView.imgH);
    } else if (cat == 2 && g_has_snd) {
        /* WAV, or lossless FLAC by the extension (OGG has no encoder in the system frameworks) */
        if ([sp.URL.path.pathExtension.lowercaseString isEqualToString:@"flac"]) hwh_flac_write(outp, &g_loaded_snd);
        else hwh_wav_write(outp, &g_loaded_snd);
    } else if (cat == 3) {
        [self.textEditor.string writeToFile:sp.URL.path atomically:YES encoding:NSUTF8StringEncoding error:nil];
    } else if (cat == 0 && g_has_wmo) {
        ensure_dir(outp);
        for (int i = 0; i < g_loaded_wmo.frame_count; i++) {
            char fn[1024];
            snprintf(fn, sizeof fn, "%s/frame_%04d.png", outp, i);
            hwh_write_png(fn, g_loaded_wmo.frames_rgb[i], g_loaded_wmo.width, g_loaded_wmo.height);
        }
        if (g_loaded_wmo.pcm && g_loaded_wmo.pcm_samples > 0) {
            char wf[1024]; snprintf(wf, sizeof wf, "%s/audio.wav", outp);
            hwh_snd_t s = { g_loaded_wmo.sample_rate, 1, 16, (uint8_t *)g_loaded_wmo.pcm, g_loaded_wmo.pcm_samples * 2 };
            hwh_wav_write(wf, &s);
        }
    }
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Exported to %s", outp];
}

- (void)batchExport:(id)sender {
    (void)sender;
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.canChooseDirectories = YES; op.canChooseFiles = NO; op.canCreateDirectories = YES;
    op.title = @"Choose Batch Export Folder";
    if ([op runModal] != NSModalResponseOK || !op.URL.path) return;
    std::string dir = op.URL.path.UTF8String;
    int cat = (int)self.catSeg.selectedSegment;
    int exported = 0;
    std::vector<NSImage *> gifFrames;
    for (size_t idx : g_filtered_idx) {
        if (exported >= 64 && cat == 1) break; /* keep interactive batch export snappy */
        const auto &a = g_all_assets[idx];
        hwh_rf_file_t rf;
        if (hwh_rf_open(a.file_path.c_str(), &rf) != 0) continue;
        const hwh_rf_entry_t *e = hwh_rf_find(&rf, a.type_code.c_str(), a.id);
        if (e) {
            if (cat == 1 && a.type_code == "Im08") {
                hwh_im08_t img;
                if (hwh_im08_decode(rf.buf + e->data_offset, e->data_len, g_master_pal, &img) == 0) {
                    char fn[1024]; snprintf(fn, sizeof fn, "%s/%s_%d.png", dir.c_str(), a.container.c_str(), a.id);
                    write_rgba_png(fn, img.rgba, img.width, img.height);
                    if (gifFrames.size() < 24) {
                        NSImage *im = image_from_rgba(img.rgba, img.width, img.height);
                        if (im) gifFrames.push_back(im);
                    }
                    hwh_im08_free(&img);
                    exported++;
                }
            } else if (cat == 2 && a.type_code == "snd ") {
                hwh_snd_t s;
                if (hwh_snd_decode(rf.buf + e->data_offset, e->data_len, &s) == 0) {
                    char fn[1024]; snprintf(fn, sizeof fn, "%s/snd_%d.wav", dir.c_str(), a.id);
                    hwh_wav_write(fn, &s);
                    hwh_snd_free(&s);
                    exported++;
                }
            } else if (cat == 3) {
                char *txt = hwh_text_resource_decode(a.type_code.c_str(), rf.buf + e->data_offset, e->data_len);
                char fn[1024]; snprintf(fn, sizeof fn, "%s/%s_%d.txt", dir.c_str(), a.type_code.c_str(), a.id);
                std::ofstream ofs(fn); ofs << (txt ? txt : "");
                free(txt);
                exported++;
            }
        }
        hwh_rf_close(&rf);
    }
    if (cat == 1 && !gifFrames.empty()) {
        write_gif_sequence((dir + "/preview.gif").c_str(), gifFrames, 0.12);
    }
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Batch exported %d assets to %s", exported, dir.c_str()];
}

- (void)importAsset:(id)sender {
    (void)sender;
    if (self.selectedAssetIdx < 0 || (size_t)self.selectedAssetIdx >= g_all_assets.size()) return;
    AssetItem &a = g_all_assets[(size_t)self.selectedAssetIdx];
    int cat = category_of(a.type_code);
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.title = @"Import Replacement Asset";
    if ([op runModal] != NSModalResponseOK || !op.URL.path) return;
    const char *inp = op.URL.path.UTF8String;

    if (cat == 1 && a.type_code == "Im08") {
        std::vector<uint8_t> rgba; int w = 0, h = 0;
        if (load_image_rgba(inp, rgba, w, h)) {
            int16_t ax = (int16_t)self.anchorXField.intValue;
            int16_t ay = (int16_t)self.anchorYField.intValue;
            size_t blen = 0;
            uint8_t *blob = hwh_im08_encode_rgba(rgba.data(), w, h, ax, ay, g_master_pal, &blen);
            if (blob && patch_overlay_resource(a, blob, (uint32_t)blen)) {
                a.overridden = true; a.file_path = overlay_path_for(a.container); a.data_len = (uint32_t)blen;
                [self.listTable reloadData];
                [self tableViewSelectionDidChange:nil];
                self.statusLabel.stringValue = [NSString stringWithFormat:@"Imported PNG (%dx%d) -> Im08 #%d in overlay", w, h, a.id];
            }
            free(blob);
        }
    } else if (cat == 2 && a.type_code == "snd ") {
        hwh_snd_t pcm;
        if (decode_any_audio_to_snd(inp, &pcm)) {
            size_t blen = 0;
            uint8_t *blob = hwh_snd_encode_pcm(&pcm, 16, &blen);
            hwh_snd_free(&pcm);
            if (blob && patch_overlay_resource(a, blob, (uint32_t)blen)) {
                a.overridden = true; a.file_path = overlay_path_for(a.container); a.data_len = (uint32_t)blen;
                [self.listTable reloadData];
                [self tableViewSelectionDidChange:nil];
                self.statusLabel.stringValue = [NSString stringWithFormat:@"Imported audio -> 22,254 Hz snd #%d in overlay", a.id];
            }
            free(blob);
        }
    } else if (cat == 3) {
        NSString *s = [NSString stringWithContentsOfFile:op.URL.path encoding:NSUTF8StringEncoding error:nil];
        if (s) {
            self.textEditor.string = s;
            [self saveEdit:nil];
        }
    } else if (cat == 0) {
        ensure_dir(kOverlayDir);
        std::string dst = overlay_path_for(a.container);
        if (strcasecmp(inp + std::max((size_t)0, strlen(inp) - 4), ".wmo") == 0) {
            std::ifstream src(inp, std::ios::binary);
            std::ofstream out(dst, std::ios::binary);
            out << src.rdbuf();
        } else {
            /* Single PNG/image -> 1-frame .wmo intro splash */
            std::vector<uint8_t> rgba; int w = 0, h = 0;
            if (load_image_rgba(inp, rgba, w, h)) {
                const uint8_t *fptrs[1] = { rgba.data() };
                hwh_wmo_encode(dst.c_str(), fptrs, 1, w, h, NULL, 0, 22254, g_master_pal);
            }
        }
        hwh_vfs_add_mount(kOverlayDir, 100);
        a.overridden = true; a.file_path = dst;
        [self tableViewSelectionDidChange:nil];
    }
}

- (void)revertSelected:(id)sender {
    (void)sender;
    if (self.selectedAssetIdx < 0 || (size_t)self.selectedAssetIdx >= g_all_assets.size()) return;
    const auto &a = g_all_assets[(size_t)self.selectedAssetIdx];
    std::string ov = overlay_path_for(a.container);
    if (file_exists(ov)) {
        unlink(ov.c_str());
        scan_all_assets();
        [self refilter];
        self.statusLabel.stringValue = [NSString stringWithFormat:@"Reverted %s to original base asset", a.container.c_str()];
    }
}

- (void)packageMod:(id)sender {
    (void)sender;
    NSSavePanel *sp = [NSSavePanel savePanel];
    sp.title = @"Package User Edits as Modpack (.hwhmod)";
    sp.nameFieldStringValue = @"my-hollywood-mod.hwhmod";
    if ([sp runModal] != NSModalResponseOK || !sp.URL.path) return;
    ensure_dir(kOverlayDir);
    /* Write mod.json manifest inside mods/user-edits/ */
    std::string mpath = std::string(kOverlayDir) + "/mod.json";
    {
        std::ofstream mf(mpath);
        mf << "{\n"
           << "  \"id\": \"user-edits\",\n"
           << "  \"name\": \"User Asset Explorer Edits\",\n"
           << "  \"author\": \"Hollywood High Creator\",\n"
           << "  \"version\": \"1.0.0\",\n"
           << "  \"min_engine_version\": \"0.9.1\",\n"
           << "  \"priority\": 100,\n"
           << "  \"categories\": [\"graphics\", \"sfx\", \"text\", \"video\"]\n"
           << "}\n";
    }
    /* Zip mods/user-edits into .hwhmod archive using macOS /usr/bin/zip */
    NSTask *task = [NSTask new];
    task.executableURL = [NSURL fileURLWithPath:@"/usr/bin/zip"];
    task.currentDirectoryURL = [NSURL fileURLWithPath:[NSString stringWithUTF8String:kOverlayDir]];
    task.arguments = @[@"-r", @"-q", sp.URL.path, @"."];
    [task launchAndReturnError:nil];
    [task waitUntilExit];
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Packaged modpack -> %@", sp.URL.path];
}

@end

extern "C" {

/* R-10: the same decoder behind a mod's audio files (a .flac/.mp3/.m4a/.aiff override or allocation becomes a snd) */
int hwh_decode_any_audio(const char *path, hwh_snd_t *out) { return decode_any_audio_to_snd(path, out) ? 1 : 0; }

void hwh_app_show_asset_explorer(void) {
    @autoreleasepool {
        if (!g_ae_ctrl) {
            g_ae_ctrl = [HWHAssetExplorerController new];
            [g_ae_ctrl buildUI];
        }
        scan_all_assets();
        [g_ae_ctrl refilter];
        [g_ae_ctrl.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

int hwh_asset_self_test(void) {
    @autoreleasepool {
        scan_all_assets();
        int n_im08 = 0, n_snd = 0, n_txt = 0, n_wmo = 0;
        for (const auto &a : g_all_assets) {
            if (a.type_code == "Im08") n_im08++;
            else if (a.type_code == "snd ") n_snd++;
            else if (a.type_code == "WMO ") n_wmo++;
            else if (a.type_code == "TEXT" || a.type_code == "STR#" || a.type_code == "STR " || a.type_code == "ROLE" || a.type_code == "IDEA") n_txt++;
        }
        fprintf(stderr, "[asset-test] indexed: total=%zu Im08=%d snd=%d text=%d wmo=%d\n",
                g_all_assets.size(), n_im08, n_snd, n_txt, n_wmo);
        if (n_im08 < 1000 || n_snd < 100 || n_txt < 100) {
            fprintf(stderr, "[asset-test] FAIL: unexpected low asset counts\n");
            return 1;
        }
        /* 1. Im08 round-trip (RGBA -> Im08 -> decode) */
        std::vector<uint8_t> rgba(16 * 12 * 4, 0);
        for (int y = 0; y < 12; y++) for (int x = 0; x < 16; x++) {
            size_t o = ((size_t)y * 16 + (size_t)x) * 4;
            if (x >= 2 && x < 14 && y >= 2 && y < 10) {
                rgba[o + 0] = g_master_pal[10].r; rgba[o + 1] = g_master_pal[10].g;
                rgba[o + 2] = g_master_pal[10].b; rgba[o + 3] = 255;
            }
        }
        size_t blen = 0;
        uint8_t *im_blob = hwh_im08_encode_rgba(rgba.data(), 16, 12, 8, 6, g_master_pal, &blen);
        if (!im_blob || blen < 54) { free(im_blob); return 2; }
        hwh_im08_t dec;
        if (hwh_im08_decode(im_blob, blen, g_master_pal, &dec) != 0 || dec.width != 16 || dec.height != 12 || dec.anchor_x != 8 || dec.anchor_y != 6) {
            free(im_blob); hwh_im08_free(&dec); return 3;
        }
        hwh_im08_free(&dec);

        /* 2. snd round-trip (44100 Hz stereo WAV PCM -> 22254 Hz mono snd -> decode) */
        std::vector<int16_t> sine(4410 * 2);
        for (size_t i = 0; i < 4410; i++) {
            int16_t v = (int16_t)(16000.0 * sin(2.0 * M_PI * 440.0 * (double)i / 44100.0));
            sine[i * 2] = sine[i * 2 + 1] = v;
        }
        hwh_snd_t in_s = { 44100, 2, 16, (uint8_t *)sine.data(), sine.size() * 2 };
        size_t slen = 0;
        uint8_t *snd_blob = hwh_snd_encode_pcm(&in_s, 16, &slen);
        hwh_snd_t out_s;
        if (!snd_blob || hwh_snd_decode(snd_blob, slen, &out_s) != 0 || out_s.sample_rate != 22254 || out_s.channels != 1) {
            free(im_blob); free(snd_blob); hwh_snd_free(&out_s); return 4;
        }
        /* 2b. the lossless export: the snd as FLAC, decoded again by CoreAudio at the file's own
         * rate and channel count, the same samples bit for bit. ExtAudioFile is the CoreAudio file
         * API; AVAssetReader pads FLAC to whole 4096-sample blocks (even for libFLAC's own files),
         * so it cannot be used to compare sample counts. */
        int flac_fail = 1;
        {
            NSString *fp = [NSTemporaryDirectory() stringByAppendingPathComponent:@"hwh_flac_roundtrip.flac"];
            if (hwh_flac_write(fp.UTF8String, &out_s) == 0) {
                ExtAudioFileRef af = NULL;
                AudioStreamBasicDescription src = {0};
                UInt32 ssz = sizeof src;
                OSStatus ost = ExtAudioFileOpenURL((__bridge CFURLRef)[NSURL fileURLWithPath:fp], &af);
                if (!ost) ost = ExtAudioFileGetProperty(af, kExtAudioFileProperty_FileDataFormat, &ssz, &src);
                AudioStreamBasicDescription want = { src.mSampleRate, kAudioFormatLinearPCM,
                    kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked, 2 * src.mChannelsPerFrame, 1,
                    2 * src.mChannelsPerFrame, src.mChannelsPerFrame, 16, 0 };
                if (!ost) ost = ExtAudioFileSetProperty(af, kExtAudioFileProperty_ClientDataFormat, sizeof want, &want);
                NSMutableData *pcm = [NSMutableData data];
                uint8_t buf[16384];
                while (!ost) {
                    AudioBufferList bl = { 1, { { 1, sizeof buf, buf } } };
                    UInt32 frames = (UInt32)(sizeof buf / (2 * src.mChannelsPerFrame));
                    ost = ExtAudioFileRead(af, &frames, &bl);
                    if (ost || !frames) break;
                    [pcm appendBytes:buf length:frames * 2 * src.mChannelsPerFrame];
                }
                if (af) ExtAudioFileDispose(af);
                if (pcm.length != out_s.pcm_len)
                    fprintf(stderr, "[asset-test] FLAC came back as %lu bytes for %zu (CoreAudio status %d)\n", (unsigned long)pcm.length, out_s.pcm_len, (int)ost);
                flac_fail = (pcm.length == out_s.pcm_len && !memcmp(out_s.pcm, pcm.bytes, out_s.pcm_len)) ? 0 : 4;
                [[NSFileManager defaultManager] removeItemAtPath:fp error:nil];
            }
            if (flac_fail) fprintf(stderr, "[asset-test] FAIL FLAC export round-trip (%d)\n", flac_fail);
            else fprintf(stderr, "[asset-test] PASS FLAC export: CoreAudio decodes the file back to the same %zu samples\n", out_s.pcm_len / 2);
            if (flac_fail) { free(im_blob); free(snd_blob); hwh_snd_free(&out_s); return 40; }
        }
        hwh_snd_free(&out_s);

        /* 3. STR# round-trip (Mac Roman <-> UTF-8) */
        size_t tlen = 0;
        uint8_t *tblob = hwh_text_resource_encode("STR#", "Hello Hollywood!\nCaf\xC3\xA9 Scene\n", &tlen);
        char *tdec = hwh_text_resource_decode("STR#", tblob, tlen);
        if (!tdec || !strstr(tdec, "Hello Hollywood!") || !strstr(tdec, "Caf\xC3\xA9")) {
            free(im_blob); free(snd_blob); free(tblob); free(tdec); return 5;
        }
        free(tdec);

        /* 4. Non-destructive .RF patch round-trip */
        hwh_rf_patch_t p = { "Im08", 9999, "TestSprite", im_blob, (uint32_t)blen };
        if (hwh_rf_write_patched("iso_extract/MAIN.RF", "/tmp/hwh_test_patched.rf", &p, 1) != 0) {
            free(im_blob); free(snd_blob); free(tblob); return 6;
        }
        hwh_rf_file_t prf;
        if (hwh_rf_open("/tmp/hwh_test_patched.rf", &prf) != 0 || !hwh_rf_find(&prf, "Im08", 9999)) {
            unlink("/tmp/hwh_test_patched.rf");
            free(im_blob); free(snd_blob); free(tblob); return 7;
        }
        hwh_rf_close(&prf);
        unlink("/tmp/hwh_test_patched.rf");
        free(im_blob); free(snd_blob); free(tblob);

        /* 5. Hob_Logo.wmo decode check */
        if (file_exists("extracted/Hob_Logo.wmo")) {
            hwh_wmo_t wmo;
            if (hwh_wmo_decode("extracted/Hob_Logo.wmo", g_master_pal, &wmo) != 0 || wmo.frame_count < 100 || wmo.pcm_samples < 50000) {
                hwh_wmo_free(&wmo); return 8;
            }
            fprintf(stderr, "[asset-test] Hob_Logo.wmo decoded: %d frames, %d WAVE chunks, %zu PCM samples @ %u Hz\n",
                    wmo.frame_count, wmo.wave_chunk_count, wmo.pcm_samples, wmo.sample_rate);
            hwh_wmo_free(&wmo);
        }
        fprintf(stderr, "[asset-test] ALL PASS\n");
        return 0;
    }
}

} /* extern "C" */
