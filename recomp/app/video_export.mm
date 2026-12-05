/* video_export.mm — R-07 Native MP4 (VideoToolbox AVAssetWriter) & WebM (VP9+Opus)
 * Recording/Export + R-08 Native AppKit A/V Enhancement Settings UI. */
#import <AppKit/AppKit.h>
#import <AVFoundation/AVFoundation.h>
#import <CoreMedia/CoreMedia.h>
#import <CoreVideo/CoreVideo.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#include "video_export.h"
#include "app_shell.h"
#include "../present/metal_present.h"
#include "../hal/audio_dsp.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <pthread.h>
#include <string>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>

namespace {

static pthread_mutex_t g_rec_mu = PTHREAD_MUTEX_INITIALIZER;
static bool g_rec_active = false;
static hwh_video_export_opts_t g_rec_opts;
static std::string g_rec_path;
static std::string g_rec_tmp_mp4;
static int64_t g_rec_frame_idx = 0;
static int64_t g_rec_audio_samples = 0;
static uint32_t g_rec_last_guest_ms;   /* the offline render's last present stamp */
static std::vector<int16_t> g_audio_accum; /* 48 kHz stereo mixed PCM awaiting flush */
static std::vector<uint8_t> g_scaled_buf;

/* AVAssetWriter state (MP4 VideoToolbox H.264 + AAC; WebM transcodes from high-bitrate MP4 or pipes to ffmpeg) */
static AVAssetWriter *g_writer = nil;
static AVAssetWriterInput *g_vinput = nil;
static AVAssetWriterInputPixelBufferAdaptor *g_adaptor = nil;
static AVAssetWriterInput *g_ainput = nil;
static CMAudioFormatDescriptionRef g_audio_fmt = NULL;

static std::string find_ffmpeg(void) {
    static const char *cands[] = { "/opt/homebrew/bin/ffmpeg", "/usr/local/bin/ffmpeg", "/usr/bin/ffmpeg", NULL };
    for (int i = 0; cands[i]; i++) {
        if (access(cands[i], X_OK) == 0) return cands[i];
    }
    return "";
}

static void on_audio_tap(const int16_t *stereo_48k, size_t frames, uint32_t ts_ms, void *ctx) {
    (void)ts_ms; (void)ctx;
    pthread_mutex_lock(&g_rec_mu);
    if (g_rec_active && stereo_48k && frames > 0) {
        size_t cur = g_audio_accum.size();
        g_audio_accum.resize(cur + frames * 2);
        memcpy(g_audio_accum.data() + cur, stereo_48k, frames * 4);
    }
    pthread_mutex_unlock(&g_rec_mu);
}

static void flush_audio_samples_locked(size_t target_frames) {
    if (!g_ainput || !g_audio_fmt || target_frames == 0) return;
    if (!g_ainput.readyForMoreMediaData) return;
    std::vector<int16_t> chunk(target_frames * 2, 0);
    size_t avail_frames = g_audio_accum.size() / 2;
    size_t copy_frames = std::min(avail_frames, target_frames);
    if (copy_frames > 0) {
        memcpy(chunk.data(), g_audio_accum.data(), copy_frames * 4);
        g_audio_accum.erase(g_audio_accum.begin(), g_audio_accum.begin() + (ptrdiff_t)(copy_frames * 2));
    }
    size_t nbytes = target_frames * 4;
    CMBlockBufferRef bb = NULL;
    if (CMBlockBufferCreateWithMemoryBlock(kCFAllocatorDefault, NULL, nbytes,
                                           kCFAllocatorDefault, NULL, 0, nbytes, 0, &bb) != kCMBlockBufferNoErr)
        return;
    CMBlockBufferReplaceDataBytes(chunk.data(), bb, 0, nbytes);
    CMSampleBufferRef sb = NULL;
    CMTime pts = CMTimeMake(g_rec_audio_samples, 48000);
    if (CMAudioSampleBufferCreateWithPacketDescriptions(
            kCFAllocatorDefault, bb, true, NULL, NULL, g_audio_fmt,
            (CMItemCount)target_frames, pts, NULL, &sb) == noErr && sb) {
        [g_ainput appendSampleBuffer:sb];
        CFRelease(sb);
        g_rec_audio_samples += (int64_t)target_frames;
    }
    CFRelease(bb);
}

static bool append_bgra_frame_locked(const uint8_t *bgra, int w, int h, int64_t frame_idx, int fps) {
    if (!g_vinput || !g_adaptor || !g_vinput.readyForMoreMediaData) return false;
    CVPixelBufferRef pb = NULL;
    CVPixelBufferPoolRef pool = g_adaptor.pixelBufferPool;
    CVReturn r = pool ? CVPixelBufferPoolCreatePixelBuffer(NULL, pool, &pb) : kCVReturnError;
    if (r != kCVReturnSuccess || !pb) {
        NSDictionary *attrs = @{
            (NSString *)kCVPixelBufferCGImageCompatibilityKey: @YES,
            (NSString *)kCVPixelBufferCGBitmapContextCompatibilityKey: @YES,
        };
        r = CVPixelBufferCreate(kCFAllocatorDefault, (size_t)w, (size_t)h,
                                kCVPixelFormatType_32BGRA, (__bridge CFDictionaryRef)attrs, &pb);
        if (r != kCVReturnSuccess || !pb) return false;
    }
    CVPixelBufferLockBaseAddress(pb, 0);
    uint8_t *dst = (uint8_t *)CVPixelBufferGetBaseAddress(pb);
    size_t dst_stride = CVPixelBufferGetBytesPerRow(pb);
    size_t src_stride = (size_t)w * 4;
    for (int y = 0; y < h; y++) {
        memcpy(dst + (size_t)y * dst_stride, bgra + (size_t)y * src_stride, src_stride);
    }
    CVPixelBufferUnlockBaseAddress(pb, 0);
    CMTime pts = CMTimeMake(frame_idx, fps);
    BOOL ok = [g_adaptor appendPixelBuffer:pb withPresentationTime:pts];
    CVPixelBufferRelease(pb);
    return ok == YES;
}

static bool append_bgra_frame_ms_locked(const uint8_t *bgra, int w, int h, uint32_t guest_ms) {
    if (!g_vinput || !g_adaptor) return false;
    /* appending while the encoder is busy RAISES — skip the frame instead:
     * the VFR stamps hold the previous picture and the next pump call
     * retries, so sync lives on the guest clock either way */
    if (![g_vinput isReadyForMoreMediaData]) return false;
    CVPixelBufferRef pb = NULL;
    CVPixelBufferPoolRef pool = g_adaptor.pixelBufferPool;
    CVReturn r = pool ? CVPixelBufferPoolCreatePixelBuffer(NULL, pool, &pb) : kCVReturnError;
    if (r != kCVReturnSuccess || !pb) {
        NSDictionary *attrs = @{
            (NSString *)kCVPixelBufferCGImageCompatibilityKey: @YES,
            (NSString *)kCVPixelBufferCGBitmapContextCompatibilityKey: @YES,
        };
        r = CVPixelBufferCreate(kCFAllocatorDefault, (size_t)w, (size_t)h,
                                kCVPixelFormatType_32BGRA, (__bridge CFDictionaryRef)attrs, &pb);
        if (r != kCVReturnSuccess || !pb) return false;
    }
    CVPixelBufferLockBaseAddress(pb, 0);
    uint8_t *dst = (uint8_t *)CVPixelBufferGetBaseAddress(pb);
    size_t dst_stride = CVPixelBufferGetBytesPerRow(pb);
    size_t src_stride = (size_t)w * 4;
    for (int y = 0; y < h; y++) {
        memcpy(dst + (size_t)y * dst_stride, bgra + (size_t)y * src_stride, src_stride);
    }
    CVPixelBufferUnlockBaseAddress(pb, 0);
    /* the offline render's own clock: millisecond presentation stamps (a VFR
     * track — the engine does not pump every guest tick, and the player
     * holds each frame to the next stamp) */
    CMTime pts = CMTimeMake(guest_ms, 1000);
    BOOL ok = [g_adaptor appendPixelBuffer:pb withPresentationTime:pts];
    CVPixelBufferRelease(pb);
    return ok == YES;
}

} /* namespace */

extern "C" {

int hwh_video_recorder_is_active(void) {
    pthread_mutex_lock(&g_rec_mu);
    int a = g_rec_active ? 1 : 0;
    pthread_mutex_unlock(&g_rec_mu);
    return a;
}

int hwh_video_recorder_start(const char *out_path, const hwh_video_export_opts_t *opts) {
    if (!out_path || !*out_path || !opts) return -1;
    @autoreleasepool {
        pthread_mutex_lock(&g_rec_mu);
        if (g_rec_active) { pthread_mutex_unlock(&g_rec_mu); return -2; }

        g_rec_opts = *opts;
        if (g_rec_opts.width < 64) g_rec_opts.width = 640;
        if (g_rec_opts.height < 64) g_rec_opts.height = 460;
        if (g_rec_opts.fps < 30) g_rec_opts.fps = 30;
        if (g_rec_opts.bitrate_kbps < 500) g_rec_opts.bitrate_kbps = 8000;
        /* H.264 requires even dimensions */
        g_rec_opts.width &= ~1;
        g_rec_opts.height &= ~1;

        g_rec_path = out_path;
        std::string write_path = (g_rec_opts.format == HWH_VID_FMT_WEBM)
                                     ? (g_rec_path + ".hwh_stage.mp4")
                                     : g_rec_path;
        g_rec_tmp_mp4 = (g_rec_opts.format == HWH_VID_FMT_WEBM) ? write_path : "";
        unlink(write_path.c_str());

        NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:write_path.c_str()]];
        NSError *err = nil;
        AVAssetWriter *writer = [[AVAssetWriter alloc] initWithURL:url fileType:AVFileTypeMPEG4 error:&err];
        if (!writer || err) {
            fprintf(stderr, "[video] AVAssetWriter init failed: %s\n", err.localizedDescription.UTF8String ?: "?");
            pthread_mutex_unlock(&g_rec_mu);
            return -3;
        }

        NSDictionary *vsettings = @{
            AVVideoCodecKey: AVVideoCodecTypeH264,
            AVVideoWidthKey: @(g_rec_opts.width),
            AVVideoHeightKey: @(g_rec_opts.height),
            AVVideoCompressionPropertiesKey: @{
                AVVideoAverageBitRateKey: @(g_rec_opts.bitrate_kbps * 1000),
                AVVideoExpectedSourceFrameRateKey: @(g_rec_opts.fps),
                AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
            },
        };
        AVAssetWriterInput *vin = [AVAssetWriterInput assetWriterInputWithMediaType:AVMediaTypeVideo outputSettings:vsettings];
        vin.expectsMediaDataInRealTime = YES;
        NSDictionary *pbAttrs = @{
            (NSString *)kCVPixelBufferPixelFormatTypeKey: @(kCVPixelFormatType_32BGRA),
            (NSString *)kCVPixelBufferWidthKey: @(g_rec_opts.width),
            (NSString *)kCVPixelBufferHeightKey: @(g_rec_opts.height),
        };
        AVAssetWriterInputPixelBufferAdaptor *adaptor =
            [AVAssetWriterInputPixelBufferAdaptor assetWriterInputPixelBufferAdaptorWithAssetWriterInput:vin
                                                                             sourcePixelBufferAttributes:pbAttrs];

        NSDictionary *asettings = @{
            AVFormatIDKey: @(kAudioFormatMPEG4AAC),
            AVSampleRateKey: @48000,
            AVNumberOfChannelsKey: @2,
            AVEncoderBitRateKey: @192000,
        };
        AVAssetWriterInput *ain = [AVAssetWriterInput assetWriterInputWithMediaType:AVMediaTypeAudio outputSettings:asettings];
        ain.expectsMediaDataInRealTime = YES;

        if (![writer canAddInput:vin] || ![writer canAddInput:ain]) {
            pthread_mutex_unlock(&g_rec_mu);
            return -4;
        }
        [writer addInput:vin];
        [writer addInput:ain];
        if (![writer startWriting]) {
            fprintf(stderr, "[video] startWriting failed: %s\n", writer.error.localizedDescription.UTF8String ?: "?");
            pthread_mutex_unlock(&g_rec_mu);
            return -5;
        }
        [writer startSessionAtSourceTime:kCMTimeZero];

        AudioStreamBasicDescription asbd;
        memset(&asbd, 0, sizeof asbd);
        asbd.mSampleRate = 48000;
        asbd.mFormatID = kAudioFormatLinearPCM;
        asbd.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
        asbd.mBitsPerChannel = 16;
        asbd.mChannelsPerFrame = 2;
        asbd.mFramesPerPacket = 1;
        asbd.mBytesPerFrame = 4;
        asbd.mBytesPerPacket = 4;
        CMAudioFormatDescriptionCreate(kCFAllocatorDefault, &asbd, 0, NULL, 0, NULL, NULL, &g_audio_fmt);

        g_writer = writer;
        g_vinput = vin;
        g_adaptor = adaptor;
        g_ainput = ain;
        g_rec_frame_idx = 0;
        g_rec_audio_samples = 0;
        g_audio_accum.clear();
        g_scaled_buf.resize((size_t)g_rec_opts.width * (size_t)g_rec_opts.height * 4);
        g_rec_active = true;
        pthread_mutex_unlock(&g_rec_mu);

        hwh_audio_tap_set(on_audio_tap, NULL);
        fprintf(stderr, "[video] recording started: %s (%dx%d @ %d fps, %s)\n",
                out_path, g_rec_opts.width, g_rec_opts.height, g_rec_opts.fps,
                g_rec_opts.format == HWH_VID_FMT_WEBM ? "WebM VP9+Opus" : "MP4 H.264+AAC");
        return 0;
    }
}

void hwh_video_recorder_on_frame(uint32_t guest_ms) {
    (void)guest_ms;
    pthread_mutex_lock(&g_rec_mu);
    if (!g_rec_active || !g_writer) { pthread_mutex_unlock(&g_rec_mu); return; }
    int w = g_rec_opts.width, h = g_rec_opts.height, fps = g_rec_opts.fps;
    int subframes = std::max(1, fps / 30);
    for (int s = 0; s < subframes; s++) {
        float alpha = (float)(s + 1) / (float)subframes;
        if (hwh_metal_render_scaled(g_scaled_buf.data(), w, h, alpha) == 0) {
            if (append_bgra_frame_locked(g_scaled_buf.data(), w, h, g_rec_frame_idx, fps)) {
                g_rec_frame_idx++;
            }
        }
    }
    /* Keep audio stream sample-accurate at 48000 / 30 = 1600 stereo frames per 30 Hz tick */
    flush_audio_samples_locked(1600);
    pthread_mutex_unlock(&g_rec_mu);
}

int hwh_video_recorder_on_guest_frame(uint32_t guest_ms, int new_frame) {
    @autoreleasepool {
    @try {
    pthread_mutex_lock(&g_rec_mu);
    if (!g_rec_active || !g_writer) { pthread_mutex_unlock(&g_rec_mu); return 0; }
    int w = g_rec_opts.width, h = g_rec_opts.height;
    /* one present, stamped at its own guest moment — the engine does not
     * pump every guest tick, so the video track is VFR and the player holds
     * each frame to the next stamp: the movie runs real-time. A present
     * whose picture is the last one appended (new_frame = 0) adds none: the
     * track already holds that picture. The audio goes on regardless, to
     * the same guest moment: 48 samples per guest-ms at 48 kHz */
    int appended = 0;
    if (new_frame && hwh_metal_render_scaled(g_scaled_buf.data(), w, h, 1.0f) == 0 &&
        append_bgra_frame_ms_locked(g_scaled_buf.data(), w, h, guest_ms)) {
        appended = 1;
        g_rec_frame_idx++;
    }
    int64_t owed = (int64_t)guest_ms * 48 - g_rec_audio_samples;
    flush_audio_samples_locked(owed > 0 ? (size_t)owed : 0);
    g_rec_last_guest_ms = guest_ms;
    pthread_mutex_unlock(&g_rec_mu);
    return appended;
    } @catch (NSException *e) {
        fprintf(stderr, "[video] guest-frame append failed: %s (%s)\n",
                e.name.UTF8String ?: "?", e.reason.UTF8String ?: "?");
        pthread_mutex_unlock(&g_rec_mu);
        hwh_video_recorder_stop();   /* close what was recorded instead of dying */
        return 0;
    }
    }
}

int hwh_video_recorder_stop(void) {
    @autoreleasepool {
        hwh_audio_tap_set(NULL, NULL);
        pthread_mutex_lock(&g_rec_mu);
        if (!g_rec_active || !g_writer) { pthread_mutex_unlock(&g_rec_mu); return -1; }
        g_rec_active = false;
        /* Flush any remaining audio — bounded by the video track's own audio
         * budget (1600 samples per recorded frame). The offline render can
         * drop presents (the engine does not pump every guest tick), and an
         * unbounded tail would run the audio past the picture. */
        {
            int64_t owed = (int64_t)g_rec_last_guest_ms * 48 - g_rec_audio_samples;
            size_t avail = g_audio_accum.size() / 2;
            if (owed > 0) flush_audio_samples_locked(avail < (size_t)owed ? avail : (size_t)owed);
        }
        [g_vinput markAsFinished];
        [g_ainput markAsFinished];
        AVAssetWriter *w = g_writer;
        std::string out_path = g_rec_path;
        std::string tmp_mp4 = g_rec_tmp_mp4;
        int fmt = g_rec_opts.format;
        int64_t total_frames = g_rec_frame_idx;
        g_writer = nil; g_vinput = nil; g_adaptor = nil; g_ainput = nil;
        if (g_audio_fmt) { CFRelease(g_audio_fmt); g_audio_fmt = NULL; }
        pthread_mutex_unlock(&g_rec_mu);

        dispatch_semaphore_t sem = dispatch_semaphore_create(0);
        [w finishWritingWithCompletionHandler:^{ dispatch_semaphore_signal(sem); }];
        dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, 30 * NSEC_PER_SEC));
        if (w.status != AVAssetWriterStatusCompleted) {
            fprintf(stderr, "[video] finishWriting failed: %s\n", w.error.localizedDescription.UTF8String ?: "?");
            return -2;
        }

        if (fmt == HWH_VID_FMT_WEBM && !tmp_mp4.empty()) {
            std::string ff = find_ffmpeg();
            if (ff.empty()) {
                fprintf(stderr, "[video] ffmpeg not found for WebM transcode (keeping %s)\n", tmp_mp4.c_str());
                return -3;
            }
            NSTask *task = [NSTask new];
            task.executableURL = [NSURL fileURLWithPath:[NSString stringWithUTF8String:ff.c_str()]];
            task.arguments = @[
                @"-y", @"-i", [NSString stringWithUTF8String:tmp_mp4.c_str()],
                @"-c:v", @"libvpx-vp9", @"-b:v", @"0", @"-crf", @"30", @"-deadline", @"realtime", @"-cpu-used", @"6",
                @"-c:a", @"libopus", @"-b:a", @"128k",
                [NSString stringWithUTF8String:out_path.c_str()]
            ];
            task.standardOutput = [NSFileHandle fileHandleWithNullDevice];
            task.standardError  = [NSFileHandle fileHandleWithNullDevice];
            [task launchAndReturnError:nil];
            [task waitUntilExit];
            unlink(tmp_mp4.c_str());
            if (task.terminationStatus != 0) {
                fprintf(stderr, "[video] WebM ffmpeg encode failed (rc=%d)\n", task.terminationStatus);
                return -4;
            }
        }
        fprintf(stderr, "[video] saved %s (%lld frames)\n", out_path.c_str(), (long long)total_frames);
        return 0;
    }
}

} /* extern "C" */

/* ── Native AppKit Export Video Dialog (R-07) ── */
@interface HWHVideoExportController : NSObject
@property (strong) NSWindow *window;
@property (strong) NSPopUpButton *fmtPopup;
@property (strong) NSPopUpButton *resPopup;
@property (strong) NSPopUpButton *fpsPopup;
@property (strong) NSPopUpButton *qualPopup;
@property (strong) NSPopUpButton *aspectPopup;
@property (strong) NSTextField *statusLabel;
@property (strong) NSButton *startBtn;
@property (strong) NSButton *stopBtn;
@property (strong) NSProgressIndicator *progress;
- (void)startRecord:(id)sender;
- (void)stopRecord:(id)sender;
@end

static HWHVideoExportController *g_ve_ctrl;

@implementation HWHVideoExportController
- (void)buildUI {
    const CGFloat W = 460, H = 310;
    NSWindow *w = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"Export Video — Hollywood High";
    w.releasedWhenClosed = NO;
    self.window = w;
    NSView *cv = w.contentView;

    auto addRow = ^NSPopUpButton *(NSString *label, NSArray<NSString *> *items, CGFloat y) {
        NSTextField *l = [NSTextField labelWithString:label];
        l.frame = NSMakeRect(20, y + 3, 130, 20);
        [cv addSubview:l];
        NSPopUpButton *p = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(156, y, W - 176, 26) pullsDown:NO];
        [p addItemsWithTitles:items];
        [cv addSubview:p];
        return p;
    };

    self.fmtPopup    = addRow(@"Container & Codec:", @[@"MP4 (H.264 + AAC · VideoToolbox)", @"WebM (VP9 + Opus)"], H - 50);
    self.resPopup    = addRow(@"Target Resolution:", @[@"640×460 (Native)", @"1280×920 (2x)", @"1920×1080 (1080p)", @"3840×2160 (4K)"], H - 86);
    [self.resPopup selectItemAtIndex:1];
    self.fpsPopup    = addRow(@"Frame Rate:",        @[@"30 fps (Native)", @"60 fps (Interpolated)", @"90 fps (Interpolated)", @"120 fps (Interpolated)"], H - 122);
    [self.fpsPopup selectItemAtIndex:1];
    self.qualPopup   = addRow(@"Quality / Bitrate:", @[@"Medium (4 Mbps)", @"High (10 Mbps)", @"Archival (24 Mbps)"], H - 158);
    [self.qualPopup selectItemAtIndex:1];
    self.aspectPopup = addRow(@"Aspect / Framing:",  @[@"Preserve 4:3 (Letterbox)", @"Crop to Fill", @"Stretch"], H - 194);

    self.progress = [[NSProgressIndicator alloc] initWithFrame:NSMakeRect(20, 74, W - 40, 18)];
    self.progress.indeterminate = YES;
    self.progress.style = NSProgressIndicatorStyleBar;
    [cv addSubview:self.progress];

    self.statusLabel = [NSTextField labelWithString:@"Ready — captures synchronized Video + SFX/Music + Speech."];
    self.statusLabel.frame = NSMakeRect(20, 48, W - 40, 20);
    self.statusLabel.font = [NSFont systemFontOfSize:11];
    self.statusLabel.textColor = [NSColor secondaryLabelColor];
    [cv addSubview:self.statusLabel];

    self.startBtn = [[NSButton alloc] initWithFrame:NSMakeRect(W - 250, 14, 130, 28)];
    self.startBtn.title = @"Start Export…";
    self.startBtn.bezelStyle = NSBezelStyleRounded;
    self.startBtn.keyEquivalent = @"\r";
    self.startBtn.target = self; self.startBtn.action = @selector(startRecord:);
    [cv addSubview:self.startBtn];

    self.stopBtn = [[NSButton alloc] initWithFrame:NSMakeRect(W - 112, 14, 92, 28)];
    self.stopBtn.title = @"Stop & Save";
    self.stopBtn.bezelStyle = NSBezelStyleRounded;
    self.stopBtn.enabled = NO;
    self.stopBtn.target = self; self.stopBtn.action = @selector(stopRecord:);
    [cv addSubview:self.stopBtn];

    [w center];
}

- (void)startRecord:(id)sender {
    (void)sender;
    hwh_video_export_opts_t opts;
    opts.format = (int)self.fmtPopup.indexOfSelectedItem;
    static const int rw[4] = { 640, 1280, 1920, 3840 };
    static const int rh[4] = { 460,  920, 1080, 2160 };
    static const int rf[4] = { 30, 60, 90, 120 };
    static const int rb[3] = { 4000, 10000, 24000 };
    opts.width = rw[self.resPopup.indexOfSelectedItem];
    opts.height = rh[self.resPopup.indexOfSelectedItem];
    opts.fps = rf[self.fpsPopup.indexOfSelectedItem];
    opts.bitrate_kbps = rb[self.qualPopup.indexOfSelectedItem];
    opts.aspect_mode = (int)self.aspectPopup.indexOfSelectedItem;

    NSSavePanel *sp = [NSSavePanel savePanel];
    sp.nameFieldStringValue = opts.format == HWH_VID_FMT_WEBM ? @"hollywood-high.webm" : @"hollywood-high.mp4";
    if ([sp runModal] != NSModalResponseOK || !sp.URL.path) return;

    hwh_present_config_t pcfg;
    hwh_metal_get_config(&pcfg);
    pcfg.aspect_mode = opts.aspect_mode;
    if (opts.fps > 30 && pcfg.interp_mode == HWH_INTERP_OFF) pcfg.interp_mode = HWH_INTERP_OPTICAL_FLOW;
    hwh_metal_set_config(&pcfg);

    if (hwh_video_recorder_start(sp.URL.path.UTF8String, &opts) == 0) {
        self.startBtn.enabled = NO;
        self.stopBtn.enabled = YES;
        [self.progress startAnimation:nil];
        self.statusLabel.stringValue = [NSString stringWithFormat:@"Recording %dx%d @ %d fps… Play your show, then click Stop & Save.", opts.width, opts.height, opts.fps];
    }
}

- (void)stopRecord:(id)sender {
    (void)sender;
    [self.progress stopAnimation:nil];
    int rc = hwh_video_recorder_stop();
    self.startBtn.enabled = YES;
    self.stopBtn.enabled = NO;
    self.statusLabel.stringValue = (rc == 0) ? @"Export complete!" : [NSString stringWithFormat:@"Export failed (code %d)", rc];
}
@end

/* ── Native AppKit A/V Enhancements Settings Dialog (R-08) ── */
@interface HWHAVSettingsController : NSObject
@property (strong) NSWindow *window;
@property (strong) NSPopUpButton *scalerPopup;
@property (strong) NSPopUpButton *shaderPopup;
@property (strong) NSPopUpButton *interpPopup;
@property (strong) NSPopUpButton *fpsPopup;
@property (strong) NSPopUpButton *aspectPopup;
@property (strong) NSButton *intLockCheck;
@property (strong) NSSlider *scanSlider;
@property (strong) NSSlider *bloomSlider;
@property (strong) NSButton *audioEnableCheck;
@property (strong) NSPopUpButton *audioRatePopup;
@property (strong) NSButton *eqCheck;
@property (strong) NSButton *roomCheck;
@property (strong) NSSlider *roomSlider;
@property (strong) NSButton *speechEnhCheck;
@property (strong) NSSlider *volSlider;
- (void)applyChanges:(id)sender;
- (void)resetDefaults:(id)sender;
@end

static HWHAVSettingsController *g_av_ctrl;

@implementation HWHAVSettingsController
- (void)buildUI {
    const CGFloat W = 500, H = 520;
    NSWindow *w = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"A/V Enhancements — Graphics, Interpolation & Sound";
    w.releasedWhenClosed = NO;
    self.window = w;
    NSView *cv = w.contentView;

    auto addPopup = ^NSPopUpButton *(NSString *lbl, NSArray<NSString *> *items, CGFloat y) {
        NSTextField *l = [NSTextField labelWithString:lbl];
        l.frame = NSMakeRect(20, y + 3, 150, 20); [cv addSubview:l];
        NSPopUpButton *p = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(176, y, W - 196, 26) pullsDown:NO];
        [p addItemsWithTitles:items];
        p.target = self; p.action = @selector(applyChanges:);
        [cv addSubview:p];
        return p;
    };

    NSString *mfxLabel = hwh_metal_metalfx_supported() ? @"MetalFX Spatial (Apple Silicon ✓)" : @"MetalFX Spatial (Fallback: Lanczos)";
    self.scalerPopup = addPopup(@"Graphic Upscaler:", @[
        @"Nearest Neighbor (Pixel-Exact)", @"Bilinear", @"Bicubic (Catmull-Rom)", @"Lanczos-3",
        @"Sharp Bilinear", @"Scale2x / EPX", @"HQx (HQ2x–HQ4x)", @"xBRZ (2x–6x)", mfxLabel
    ], H - 46);
    self.shaderPopup = addPopup(@"Display Shader:", @[
        @"None (Clean Digital)", @"CRT Aperture Grille", @"CRT Shadow Mask", @"LCD Subpixel Grid"
    ], H - 80);
    self.interpPopup = addPopup(@"Frame Interpolation:", @[
        @"Off (Authentic 30 Hz)", @"Temporal Frame Blending", @"GPU Optical-Flow Motion Compensation"
    ], H - 114);
    self.fpsPopup = addPopup(@"Target Frame Rate:", @[@"30 fps", @"60 fps", @"90 fps", @"120 fps", @"144 fps"], H - 148);
    self.aspectPopup = addPopup(@"Aspect / Framing:", @[@"Preserve 4:3 (Letterbox)", @"Crop Fill", @"Stretch"], H - 182);

    self.intLockCheck = [[NSButton alloc] initWithFrame:NSMakeRect(176, H - 212, 260, 20)];
    [self.intLockCheck setButtonType:NSButtonTypeSwitch];
    self.intLockCheck.title = @"Integer Scale Lock (Nearest / Sharp)";
    self.intLockCheck.target = self; self.intLockCheck.action = @selector(applyChanges:);
    [cv addSubview:self.intLockCheck];

    auto addSlider = ^NSSlider *(NSString *lbl, double lo, double hi, double val, CGFloat y) {
        NSTextField *l = [NSTextField labelWithString:lbl];
        l.frame = NSMakeRect(20, y + 2, 150, 20); [cv addSubview:l];
        NSSlider *s = [[NSSlider alloc] initWithFrame:NSMakeRect(176, y, W - 196, 22)];
        s.minValue = lo; s.maxValue = hi; s.doubleValue = val;
        s.target = self; s.action = @selector(applyChanges:);
        [cv addSubview:s];
        return s;
    };

    self.scanSlider  = addSlider(@"Scanlines Intensity:", 0.0, 1.0, 0.35, H - 244);
    self.bloomSlider = addSlider(@"CRT Bloom / Halation:", 0.0, 1.0, 0.20, H - 274);

    /* Audio Upscaling section */
    NSTextField *ahdr = [NSTextField labelWithString:@"Sound Upscaling & DSP (Polyphase Sinc Resampler)"];
    ahdr.frame = NSMakeRect(20, H - 308, W - 40, 20);
    ahdr.font = [NSFont boldSystemFontOfSize:12.5];
    [cv addSubview:ahdr];

    self.audioEnableCheck = [[NSButton alloc] initWithFrame:NSMakeRect(20, H - 336, 260, 20)];
    [self.audioEnableCheck setButtonType:NSButtonTypeSwitch];
    self.audioEnableCheck.title = @"Enable Sound Upscaling & DC/De-Click";
    self.audioEnableCheck.target = self; self.audioEnableCheck.action = @selector(applyChanges:);
    [cv addSubview:self.audioEnableCheck];

    self.audioRatePopup = addPopup(@"Output Sample Rate:", @[@"48 kHz Stereo", @"96 kHz Stereo"], H - 368);

    self.eqCheck = [[NSButton alloc] initWithFrame:NSMakeRect(20, H - 396, 220, 20)];
    [self.eqCheck setButtonType:NSButtonTypeSwitch];
    self.eqCheck.title = @"Parametric Warmth EQ";
    self.eqCheck.target = self; self.eqCheck.action = @selector(applyChanges:);
    [cv addSubview:self.eqCheck];

    self.roomCheck = [[NSButton alloc] initWithFrame:NSMakeRect(250, H - 396, 230, 20)];
    [self.roomCheck setButtonType:NSButtonTypeSwitch];
    self.roomCheck.title = @"Theater Stereo Room Ambience";
    self.roomCheck.target = self; self.roomCheck.action = @selector(applyChanges:);
    [cv addSubview:self.roomCheck];

    self.speechEnhCheck = [[NSButton alloc] initWithFrame:NSMakeRect(20, H - 422, 340, 20)];
    [self.speechEnhCheck setButtonType:NSButtonTypeSwitch];
    self.speechEnhCheck.title = @"Speech Super-Resolution & Denoising (SoftVoice)";
    self.speechEnhCheck.target = self; self.speechEnhCheck.action = @selector(applyChanges:);
    [cv addSubview:self.speechEnhCheck];

    self.roomSlider = addSlider(@"Room Ambience Mix:", 0.0, 0.45, 0.12, H - 454);
    self.volSlider  = addSlider(@"Master Volume:",     0.0, 1.50, 1.00, H - 484);

    NSButton *rst = [[NSButton alloc] initWithFrame:NSMakeRect(20, 12, 130, 26)];
    rst.title = @"Reset Authentic"; rst.bezelStyle = NSBezelStyleRounded;
    rst.target = self; rst.action = @selector(resetDefaults:);
    [cv addSubview:rst];

    [self syncFromEngine];
    [w center];
}

- (void)syncFromEngine {
    hwh_present_config_t p; hwh_metal_get_config(&p);
    [self.scalerPopup selectItemAtIndex:p.scaler];
    [self.shaderPopup selectItemAtIndex:p.display_shader];
    [self.interpPopup selectItemAtIndex:p.interp_mode];
    int fi = p.target_fps >= 144 ? 4 : p.target_fps >= 120 ? 3 : p.target_fps >= 90 ? 2 : p.target_fps >= 60 ? 1 : 0;
    [self.fpsPopup selectItemAtIndex:fi];
    [self.aspectPopup selectItemAtIndex:p.aspect_mode];
    self.intLockCheck.state = p.integer_lock ? NSControlStateValueOn : NSControlStateValueOff;
    self.scanSlider.doubleValue = p.scanline_strength;
    self.bloomSlider.doubleValue = p.bloom_strength;

    hwh_audio_dsp_config_t a; hwh_audio_dsp_get_config(&a);
    self.audioEnableCheck.state = a.enabled ? NSControlStateValueOn : NSControlStateValueOff;
    [self.audioRatePopup selectItemAtIndex:(a.target_rate == 96000 ? 1 : 0)];
    self.eqCheck.state = a.warmth_eq ? NSControlStateValueOn : NSControlStateValueOff;
    self.roomCheck.state = a.room_ambience ? NSControlStateValueOn : NSControlStateValueOff;
    self.speechEnhCheck.state = a.speech_enhance ? NSControlStateValueOn : NSControlStateValueOff;
    self.roomSlider.doubleValue = a.room_mix;
    self.volSlider.doubleValue = a.master_volume;
}

- (void)applyChanges:(id)sender {
    (void)sender;
    static const int fps_vals[5] = { 30, 60, 90, 120, 144 };
    hwh_present_config_t p;
    hwh_present_default_config(&p);
    p.scaler = (int)self.scalerPopup.indexOfSelectedItem;
    p.display_shader = (int)self.shaderPopup.indexOfSelectedItem;
    p.interp_mode = (int)self.interpPopup.indexOfSelectedItem;
    p.target_fps = fps_vals[self.fpsPopup.indexOfSelectedItem];
    p.aspect_mode = (int)self.aspectPopup.indexOfSelectedItem;
    p.integer_lock = (self.intLockCheck.state == NSControlStateValueOn) ? 1 : 0;
    p.scanline_strength = (float)self.scanSlider.doubleValue;
    p.bloom_strength = (float)self.bloomSlider.doubleValue;
    hwh_metal_set_config(&p);

    hwh_audio_dsp_config_t a;
    hwh_audio_dsp_default_config(&a);
    a.enabled = (self.audioEnableCheck.state == NSControlStateValueOn) ? 1 : 0;
    a.target_rate = (self.audioRatePopup.indexOfSelectedItem == 1) ? 96000 : 48000;
    a.warmth_eq = (self.eqCheck.state == NSControlStateValueOn) ? 1 : 0;
    a.room_ambience = (self.roomCheck.state == NSControlStateValueOn) ? 1 : 0;
    a.speech_enhance = (self.speechEnhCheck.state == NSControlStateValueOn) ? 1 : 0;
    a.room_mix = (float)self.roomSlider.doubleValue;
    a.master_volume = (float)self.volSlider.doubleValue;
    hwh_audio_dsp_set_config(&a);
}

- (void)resetDefaults:(id)sender {
    (void)sender;
    hwh_present_config_t p; hwh_present_default_config(&p); hwh_metal_set_config(&p);
    hwh_audio_dsp_config_t a; hwh_audio_dsp_default_config(&a); a.enabled = 0; hwh_audio_dsp_set_config(&a);
    [self syncFromEngine];
}
@end

extern "C" {

void hwh_app_show_video_export(void) {
    @autoreleasepool {
        if (!g_ve_ctrl) { g_ve_ctrl = [HWHVideoExportController new]; [g_ve_ctrl buildUI]; }
        [g_ve_ctrl.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

void hwh_app_toggle_live_recording(void) {
    if (hwh_video_recorder_is_active()) {
        hwh_video_recorder_stop();
        return;
    }
    hwh_app_show_video_export();
}

void hwh_app_show_av_settings(void) {
    @autoreleasepool {
        if (!g_av_ctrl) { g_av_ctrl = [HWHAVSettingsController new]; [g_av_ctrl buildUI]; }
        [g_av_ctrl syncFromEngine];
        [g_av_ctrl.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

int hwh_video_export_self_test(void) {
    @autoreleasepool {
        if (hwh_metal_init(NULL) != 0) return 1;
        uint8_t pal[256 * 4];
        for (int i = 0; i < 256; i++) {
            pal[i * 4 + 0] = (uint8_t)i;
            pal[i * 4 + 1] = (uint8_t)((i * 2) & 255);
            pal[i * 4 + 2] = (uint8_t)(255 - i);
            pal[i * 4 + 3] = 255;
        }
        hwh_metal_set_palette(pal);
        hwh_metal_set_control_palette(pal);

        hwh_present_config_t pcfg;
        hwh_present_default_config(&pcfg);
        pcfg.scaler = HWH_SCALE_XBRZ;
        pcfg.interp_mode = HWH_INTERP_OPTICAL_FLOW;
        hwh_metal_set_config(&pcfg);

        /* Synthetic audio chunk: 22254 Hz mono 440 Hz tone */
        int16_t tone[742];
        for (int i = 0; i < 742; i++) tone[i] = (int16_t)(12000.0 * sin(2.0 * M_PI * 440.0 * i / 22254.0));

        const char *paths[2] = { "/tmp/hwh_r07_test.mp4", "/tmp/hwh_r07_test.webm" };
        int fmts[2] = { HWH_VID_FMT_MP4, HWH_VID_FMT_WEBM };

        for (int t = 0; t < 2; t++) {
            hwh_video_export_opts_t opts = { fmts[t], 1280, 920, 60, 6000, HWH_ASPECT_FIT };
            if (hwh_video_recorder_start(paths[t], &opts) != 0) {
                fprintf(stderr, "[video-test] FAIL: start %s\n", paths[t]);
                return 10 + t;
            }
            uint8_t frame[640 * 460];
            for (int f = 0; f < 30; f++) { /* 1.0 second = 60 interpolated frames */
                memset(frame, (uint8_t)(20 + f * 3), sizeof frame);
                for (int y = 100; y < 220; y++)
                    for (int x = 50 + f * 6; x < 170 + f * 6 && x < 640; x++)
                        frame[y * 640 + x] = 220;
                hwh_metal_present(frame);
                hwh_audio_tap_push(HWH_AUDIO_STREAM_SFX, (const uint8_t *)tone, sizeof tone, 22254, 1, 16, (uint32_t)(f * 33));
                hwh_video_recorder_on_frame((uint32_t)(f * 33));
            }
            if (hwh_video_recorder_stop() != 0) {
                fprintf(stderr, "[video-test] FAIL: stop %s\n", paths[t]);
                return 20 + t;
            }
            struct stat st;
            if (stat(paths[t], &st) != 0 || st.st_size < 4096) {
                fprintf(stderr, "[video-test] FAIL: output missing/small %s\n", paths[t]);
                return 30 + t;
            }
            fprintf(stderr, "[video-test] PASS %s (%lld bytes, 1280x920 @ 60fps + 48kHz audio)\n",
                    paths[t], (long long)st.st_size);
            unlink(paths[t]);
        }
        return 0;
    }
}

} /* extern "C" */
