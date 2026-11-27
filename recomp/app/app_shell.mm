/* app_shell.mm — AppKit window + NSRunLoop pump + PNG encode via ImageIO.
 * All AppKit/ImageIO usage is confined to this translation unit; the lifted
 * engine and the HAL stay pure C (PLAN §4 Stage 1). */
#import <AppKit/AppKit.h>
#import <ImageIO/ImageIO.h>
#import <CoreGraphics/CoreGraphics.h>

#include "app_shell.h"

static NSWindow *g_win;
static NSView *g_view;
static BOOL g_built;

static void ensure_app(void) {
    if (g_built) return;
    [NSApplication sharedApplication];
    [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];
    [NSApp finishLaunching];   /* without run(), this is what makes the window come up/key */
    g_built = YES;
}

int hwh_app_open_window(int w, int h, const char *title) {
    ensure_app();
    NSRect r = NSMakeRect(0, 0, w, h);
    g_win = [[NSWindow alloc]
        initWithContentRect:r
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
        backing:NSBackingStoreBuffered
        defer:NO];
    [g_win setTitle:[NSString stringWithUTF8String:title]];
    NSView *v = [[NSView alloc] initWithFrame:r];
    g_win.contentView = v;
    [g_win center];
    [g_win makeKeyAndOrderFront:nil];
    [NSApp activateIgnoringOtherApps:YES];
    g_view = v;
    hwh_app_pump(0.05);   /* let the window surface before Metal init */
    return 0;
}

void *hwh_app_view(void) { return (__bridge void *)g_view; }

void hwh_app_pump(double seconds) {
    NSDate *d = [NSDate dateWithTimeIntervalSinceNow:seconds];
    [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:d];
}

int hwh_write_png(const char *path, const uint8_t *rgb, int w, int h) {
    @autoreleasepool {              /* also called from the capture thread */
        CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
        CGDataProviderRef dp = CGDataProviderCreateWithData(
            NULL, rgb, (size_t)w * h * 3, NULL);
        CGImageRef img = CGImageCreate(w, h, 8, 24, w * 3, cs,
                                       kCGImageAlphaNone, dp, NULL,
                                       false, kCGRenderingIntentDefault);
        NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:path]];
        CGImageDestinationRef dst = CGImageDestinationCreateWithURL(
            (CFURLRef)url, CFSTR("public.png"), 1, NULL);
        int ok = -1;
        if (dst) {
            CGImageDestinationAddImage(dst, img, nil);
            ok = CGImageDestinationFinalize(dst) ? 0 : -1;
            CFRelease(dst);
        }
        if (img) CGImageRelease(img);
        if (dp) CFRelease(dp);
        if (cs) CFRelease(cs);
        return ok;
    }
}
