/* app_shell.mm — AppKit window + the native input surface + NSRunLoop pump
 * + PNG encode via ImageIO. All AppKit/ImageIO usage is confined to this
 * translation unit; the lifted engine and the HAL stay pure C (PLAN §4
 * Stage 1).
 *
 * The content view is the game's input surface. The engine is a Windows 3.1
 * program: it expects mouse messages, key messages, and characters, and its
 * own controls do the editing. So the pointer, the scroll wheel and the
 * keys arrive here as NSEvents and leave for the HAL as the client-space
 * events of app_shell.h. Text goes through the macOS text-input system
 * (NSTextInputClient): dead keys, the press-and-hold accent menu, input
 * methods and emoji pickers all end in -insertText:, and each composed
 * character is handed over whole. Commands (the arrows, Return, Tab,
 * Backspace, Escape, page and document keys) come back as selectors with
 * the event's key code, and are forwarded with the matching Windows
 * virtual-key code. Marked text — a composition in progress — is held
 * until it is committed: the engine has no way to show it inline. */
#import <AppKit/AppKit.h>
#import <ImageIO/ImageIO.h>
#import <CoreGraphics/CoreGraphics.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#include <unistd.h>
#include <ctype.h>

#include "app_shell.h"
#include "play_analyzer.h"
#include "asset_explorer.h"
#include "video_export.h"
#include "../present/metal_present.h"
extern "C" {
#include "../hal/input_mac.h"
extern int hwh_keygen_derive(const char *challenge, char *out, size_t outsz);
extern int hwh_read_id950(char *out, size_t outsz);
}

static NSWindow *g_win;
static NSView *g_view;
static BOOL g_built;

static const int kClientW = 640, kClientH = 460;

static int modifier_flags(NSEventModifierFlags f) {
    int m = 0;
    if (f & NSEventModifierFlagShift)   m |= HWH_MOD_SHIFT;
    if (f & NSEventModifierFlagControl) m |= HWH_MOD_CONTROL;
    if (f & NSEventModifierFlagOption)  m |= HWH_MOD_ALT;
    if (f & NSEventModifierFlagCommand) m |= HWH_MOD_COMMAND;
    return m;
}

/* macOS virtual key codes → Windows virtual-key codes. 0: no counterpart
 * (letters, digits and punctuation arrive as text instead). */
static int windows_vk(unsigned short kc) {
    switch (kc) {
        case 36: return 0x0D;   /* Return */
        case 76: return 0x0D;   /* Enter (keypad) */
        case 48: return 0x09;   /* Tab */
        case 51: return 0x08;   /* Delete (backspace) */
        case 117: return 0x2E;  /* Forward Delete */
        case 53: return 0x1B;   /* Escape */
        case 123: return 0x25;  /* Left */
        case 124: return 0x27;  /* Right */
        case 125: return 0x28;  /* Down */
        case 126: return 0x26;  /* Up */
        case 115: return 0x24;  /* Home */
        case 119: return 0x23;  /* End */
        case 116: return 0x21;  /* Page Up */
        case 121: return 0x22;  /* Page Down */
        case 122: return 0x70;  /* F1 */
        case 120: return 0x71;  /* F2 */
        case 99:  return 0x72;  /* F3 */
        case 118: return 0x73;  /* F4 */
        case 96:  return 0x74;  /* F5 */
        case 97:  return 0x75;  /* F6 */
        case 98:  return 0x76;  /* F7 */
        case 100: return 0x77;  /* F8 */
        case 101: return 0x78;  /* F9 */
        case 109: return 0x79;  /* F10 */
        case 103: return 0x7A;  /* F11 */
        case 111: return 0x7B;  /* F12 */
        default:  return 0;
    }
}

/* The letters by key code, in Windows' own virtual-key numbers (the ANSI
 * layout; a letter's Windows code is the letter). */
static int windows_vk_letter(unsigned short kc) {
    static const int letters[0x22] = {
        0x41, 0x53, 0x44, 0x46, 0x48, 0x47, 0x5A, 0x58, 0x43, 0x56, 0, 0x42, 0x51, 0x57, 0x45, 0x52, 0x59, 0x54,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x4F, 0x55 };
    return kc < sizeof letters / sizeof letters[0] ? letters[kc] : 0;
}

@interface HWHGameView : NSView <NSTextInputClient>
@property (strong) NSTrackingArea *tracking;
@property (strong) NSAttributedString *marked;
@property (strong) NSEvent *keyEvent;   /* the keyDown being interpreted */
@property (nonatomic) int vkDown;       /* the Windows key a Control/Alt press sent down, for its release */
@end

@implementation HWHGameView

- (instancetype)initWithFrame:(NSRect)frame {
    if ((self = [super initWithFrame:frame])) {
        _marked = [[NSAttributedString alloc] initWithString:@""];
    }
    return self;
}

- (BOOL)acceptsFirstResponder { return YES; }
- (BOOL)acceptsFirstMouse:(NSEvent *)event { return YES; }
/* The pointer's shape is the engine's (hwh_app_set_cursor): the cursor rects
 * would otherwise put the arrow back over the view at every mouse move. */
static NSCursor *g_cursor;              /* what the engine last set (nil: the arrow) */
static BOOL g_cursor_hidden;            /* NSCursor hide is in effect */
- (void)resetCursorRects { [self addCursorRect:[self bounds] cursor:g_cursor ?: [NSCursor arrowCursor]]; }
- (void)cursorUpdate:(NSEvent *)event { (void)event; [(g_cursor ?: [NSCursor arrowCursor]) set]; }

- (void)updateTrackingAreas {
    [super updateTrackingAreas];
    if (_tracking) [self removeTrackingArea:_tracking];
    _tracking = [[NSTrackingArea alloc] initWithRect:[self bounds]
                                              options:NSTrackingMouseMoved |
                                                      NSTrackingActiveInKeyWindow | NSTrackingInVisibleRect
                                                owner:self userInfo:nil];
    [self addTrackingArea:_tracking];
}

/* an event's place in the game's client space (640x460, y down) */
- (NSPoint)clientPoint:(NSEvent *)event {
    NSPoint p = [self convertPoint:[event locationInWindow] fromView:nil];
    NSSize b = [self bounds].size;
    return NSMakePoint(p.x * kClientW / b.width, (b.height - p.y) * kClientH / b.height);
}

/* ── The pointer ── */
- (void)mouseMoved:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_MOVE, (int)p.x, (int)p.y, 0, modifier_flags(event.modifierFlags));
    [(g_cursor ?: [NSCursor arrowCursor]) set];   /* the engine may have changed it on the way */
}
- (void)mouseDragged:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_MOVE, (int)p.x, (int)p.y, 1, modifier_flags(event.modifierFlags));
    [(g_cursor ?: [NSCursor arrowCursor]) set];
}
- (void)mouseDown:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_DOWN, (int)p.x, (int)p.y, 1, modifier_flags(event.modifierFlags));
}
- (void)mouseUp:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_UP, (int)p.x, (int)p.y, 0, modifier_flags(event.modifierFlags));
}
- (void)rightMouseDown:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_RDOWN, (int)p.x, (int)p.y, 0, modifier_flags(event.modifierFlags));
}
- (void)rightMouseUp:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    hwh_input_mouse(HWH_MOUSE_RUP, (int)p.x, (int)p.y, 0, modifier_flags(event.modifierFlags));
}

/* The scroll wheel and the trackpad. A mouse's wheel reports notches (a
 * line each); a trackpad reports points, in phases: the fingers' own
 * movement, then momentum. */
- (void)scrollWheel:(NSEvent *)event {
    NSPoint p = [self clientPoint:event];
    int phase = HWH_WHEEL_CHANGED;
    if (event.momentumPhase != NSEventPhaseNone) {
        phase = HWH_WHEEL_MOMENTUM;
    } else if (event.phase & NSEventPhaseBegan) {
        phase = HWH_WHEEL_BEGAN;
    } else if (event.phase & (NSEventPhaseEnded | NSEventPhaseCancelled)) {
        phase = HWH_WHEEL_ENDED;
    }
    hwh_input_wheel((int)p.x, (int)p.y, event.hasPreciseScrollingDeltas ? 1 : 0,
                    event.hasPreciseScrollingDeltas ? event.scrollingDeltaX : event.deltaX,
                    event.hasPreciseScrollingDeltas ? event.scrollingDeltaY : event.deltaY,
                    phase, modifier_flags(event.modifierFlags));
}

/* ── The keys, through the text-input system ── */
/* Control or Option held is Windows' own combination: WM_KEYDOWN (a
 * WM_SYSKEYDOWN under Alt) and no character — the engine's accelerator
 * table answers Ctrl+C, X, V, A, Z, N, O, W, S, P and Alt+F4, and the text
 * system makes nothing of them. The Command key stays the menu bar's. */
- (void)keyDown:(NSEvent *)event {
    int mods = modifier_flags(event.modifierFlags);
    if ((mods & (HWH_MOD_CONTROL | HWH_MOD_ALT)) && !(mods & HWH_MOD_COMMAND)) {
        int vk = windows_vk(event.keyCode) ?: windows_vk_letter(event.keyCode);
        if (vk) { self.vkDown = vk; hwh_input_key(vk, 1, mods); return; }
    }
    self.keyEvent = event;
    [self interpretKeyEvents:@[ event ]];
    self.keyEvent = nil;
}
- (void)keyUp:(NSEvent *)event {
    int vk = self.vkDown;
    self.vkDown = 0;
    if (!vk) vk = windows_vk(event.keyCode);
    if (vk)
        hwh_input_key(vk, 0, modifier_flags(event.modifierFlags));
}

- (NSArray<NSAttributedStringKey> *)validAttributesForMarkedText { return @[]; }
- (BOOL)hasMarkedText { return self.marked.length > 0; }
- (NSRange)markedRange { return self.marked.length ? NSMakeRange(0, self.marked.length) : NSMakeRange(NSNotFound, 0); }
- (NSRange)selectedRange { return NSMakeRange(NSNotFound, 0); }
- (NSAttributedString *)attributedSubstringForProposedRange:(NSRange)range actualRange:(NSRangePointer)actual { return nil; }
- (NSAttributedString *)attributedStringForProposedRange:(NSRange)range actualRange:(NSRangePointer)actual { return nil; }
- (NSUInteger)characterIndexForPoint:(NSPoint)point { return 0; }
- (CGFloat)fractionOfDistanceThroughGlyphForPoint:(NSPoint)point { return 0; }
- (CGFloat)baselineDeltaForCharacterAtIndex:(NSUInteger)index { return 0; }
- (NSWindowLevel)windowLevel { return g_win ? [g_win level] : NSNormalWindowLevel; }
- (BOOL)drawsItsOwnCharacter:(NSUInteger)glyphIndex { return NO; }

/* A composition in progress: kept, not shown (the engine draws its own
 * text), and handed over when it is committed. */
- (void)setMarkedText:(id)string selectedRange:(NSRange)selected replacementRange:(NSRange)replacement {
    NSString *s = [string isKindOfClass:[NSAttributedString class]] ? [string string] : string;
    self.marked = [[NSAttributedString alloc] initWithString:s ?: @""];
}
- (void)unmarkText { self.marked = [[NSAttributedString alloc] initWithString:@""]; }

- (void)insertText:(id)string replacementRange:(NSRange)replacement {
    NSString *s = [string isKindOfClass:[NSAttributedString class]] ? [string string] : string;
    [self unmarkText];
    /* one composed character (a base and its combining marks, or a pair) at a time */
    [s enumerateSubstringsInRange:NSMakeRange(0, s.length)
                           options:NSStringEnumerationByComposedCharacterSequences
                        usingBlock:^(NSString *sub, NSRange r, NSRange er, BOOL *stop) {
                            uint16_t units[16];
                            if (sub.length > 16) return;
                            [sub getCharacters:units range:NSMakeRange(0, sub.length)];
                            hwh_input_text(units, (int)sub.length);
                        }];
}

/* The text system's commands: the event's key code says which Windows key
 * it is. */
- (void)doCommandBySelector:(SEL)selector {
    NSEvent *e = self.keyEvent;
    int vk = e ? windows_vk(e.keyCode) : 0;
    if (vk)
        hwh_input_key(vk, 1, e ? modifier_flags(e.modifierFlags) : 0);
}

/* Where the caret is, on screen: the input methods put their candidate
 * window there. */
- (NSRect)firstRectForCharacterRange:(NSRange)range actualRange:(NSRangePointer)actual {
    int x = 0, y = 0, h = 12;
    if (!hwh_input_caret_rect(&x, &y, &h)) { x = kClientW / 2; y = kClientH / 2; }
    NSRect content = [g_win convertRectToScreen:[self bounds]];
    return NSMakeRect(content.origin.x + x, content.origin.y + content.size.height - y - h, 1, h);
}

@end

/* RECOMP_BACKGROUND: the process becomes an accessory and its window is
 * ordered behind everything, so a scripted drive never takes the keyboard
 * or the front of a desktop someone is using. Input still arrives through
 * RECOMP_INPUT_SCRIPT and frames through RECOMP_CAPTURE. A message box
 * still needs RECOMP_MESSAGEBOX=auto (a modal alert would want the
 * front), and a file dialog is not available. */
static void panel_test_pump(void);   /* RECOMP_PANEL_TEST: see hwh_app_print_dialog */
static bool g_background(void) {
    static int b = -1;
    if (b < 0) b = getenv("RECOMP_BACKGROUND") ? 1 : 0;
    return b != 0;
}

static void ensure_app(void) {
    if (g_built) return;
    [NSApplication sharedApplication];
    [NSApp setActivationPolicy:g_background() ? NSApplicationActivationPolicyAccessory
                                             : NSApplicationActivationPolicyRegular];
    [NSApp finishLaunching];   /* without run(), this is what makes the window come up/key */
    g_built = YES;
}

/* The window's close box is Windows' own: the frame is handed WM_CLOSE, and
 * its default answers with the program's File › Exit (user16_mac.c: the
 * engine's own way out, which asks about unsaved changes as the menu does).
 * AppKit is told not to close the window itself: the engine ends the
 * program, or keeps the window if its question is answered away. */
@interface HWHWindowDelegate : NSObject <NSWindowDelegate>
@end
@implementation HWHWindowDelegate
- (BOOL)windowShouldClose:(id)sender {
    (void)sender;
    hal_msg_post(hal_main_hwnd(), 0x0010 /* WM_CLOSE */, 0, 0);
    return NO;
}
- (void)windowDidResize:(NSNotification *)notification {
    (void)notification;
    if (!g_win || !g_view) return;
    CGFloat sc = g_win.backingScaleFactor > 0 ? g_win.backingScaleFactor : 2.0;
    NSSize sz = g_view.bounds.size;
    hwh_metal_resize((int)(sz.width * sc), (int)(sz.height * sc));
}
@end
int hwh_app_open_window(int w, int h, const char *title) {
    ensure_app();
    NSRect r = NSMakeRect(0, 0, w, h);
    g_win = [[NSWindow alloc]
        initWithContentRect:r
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskMiniaturizable | NSWindowStyleMaskResizable
        backing:NSBackingStoreBuffered
        defer:NO];
    g_win.minSize = NSMakeSize(w, h);
    g_win.collectionBehavior = NSWindowCollectionBehaviorFullScreenPrimary;
    [g_win setTitle:[NSString stringWithUTF8String:title]];
    HWHGameView *v = [[HWHGameView alloc] initWithFrame:r];
    g_win.contentView = v;
    g_win.delegate = [[HWHWindowDelegate alloc] init];
    [g_win center];
    [g_win setInitialFirstResponder:v];
    if (g_background()) {
        g_win.level = kCGDesktopIconWindowLevel + 1;   /* above the icons, under every window */
        [g_win orderBack:nil];
    } else {
        [g_win makeKeyAndOrderFront:nil];
        [g_win makeFirstResponder:v];
        [NSApp activateIgnoringOtherApps:YES];
    }
    g_view = v;
    hwh_app_pump(0.05);   /* let the window surface before Metal init */
    hwh_input_script_poll();   /* an entry at t=0 lands before the guest's first pump */
    return 0;
}

void hwh_app_set_window_scale(int scale) {
    @autoreleasepool {
        if (!g_win || scale < 1 || scale > 6) return;
        [g_win setContentSize:NSMakeSize(kClientW * scale, kClientH * scale)];
        [g_win center];
    }
}

void hwh_app_toggle_fullscreen(void) {
    @autoreleasepool {
        if (g_win) [g_win toggleFullScreen:nil];
    }
}

int hwh_app_fullscreen(void) {
    return (g_win && (g_win.styleMask & NSWindowStyleMaskFullScreen)) ? 1 : 0;
}

/* MessageBox: one alert, its buttons and look taken from the type word,
 * run modally — the engine asks and waits, as it did on Windows. */
int hwh_app_message_box(const char *caption, const char *text, unsigned type) {
    @autoreleasepool {
        ensure_app();
        NSAlert *a = [NSAlert new];
        a.messageText = [NSString stringWithUTF8String:caption && *caption ? caption : "Hollywood High"];
        a.informativeText = [NSString stringWithUTF8String:text ? text : ""];
        /* The button sets of the type word's low nibble, in Windows order,
         * each by the ID code it answers: MB_OK, MB_OKCANCEL,
         * MB_ABORTRETRYIGNORE, MB_YESNOCANCEL, MB_YESNO, MB_RETRYCANCEL. */
        static const int codes[6][3] = {
            {1, 0, 0}, {1, 2, 0}, {3, 4, 5}, {6, 7, 2}, {6, 7, 0}, {4, 2, 0}};
        static const char *const names[6][3] = {
            {"OK", "", ""}, {"OK", "Cancel", ""}, {"Abort", "Retry", "Ignore"},
            {"Yes", "No", "Cancel"}, {"Yes", "No", ""}, {"Retry", "Cancel", ""}};
        static const int counts[6] = {1, 2, 3, 3, 2, 2};
        unsigned kind = (type & 0x0F) < 6 ? (type & 0x0F) : 0;   /* an unknown set is MB_OK */
        for (int i = 0; i < counts[kind]; i++)
            [a addButtonWithTitle:[NSString stringWithUTF8String:names[kind][i]]];
        switch ((type >> 4) & 0x0F) {                /* MB_ICONHAND, QUESTION, EXCLAMATION, ASTERISK */
            case 1: a.alertStyle = NSAlertStyleCritical; break;
            case 3: a.alertStyle = NSAlertStyleWarning; break;
            default: a.alertStyle = NSAlertStyleInformational; break;
        }
        [NSApp activateIgnoringOtherApps:YES];
        /* runModal answers NSAlertFirstButtonReturn plus the pressed button's index */
        NSInteger pressed = (NSInteger)[a runModal] - NSAlertFirstButtonReturn;
        return pressed >= 0 && pressed < counts[kind] ? codes[kind][pressed] : 1;
    }
}

/* A Win16 RT_DIALOG rendered as a native macOS panel. Three phases:
 *   hwh_app_dialog_begin  build the panel from the parsed template (no modal yet)
 *   hwh_app_dialog_run    run the nested modal loop, answer the button id
 *   hwh_app_dialog_end    tear down
 * The guest's WM_INITDIALOG / WM_COMMAND run between begin and end; they
 * read and write the live edit fields through the calls below. */
/* struct hwh_dlg_item is declared in app_shell.h. */
@class HWHDialogButton;
static NSWindow *g_dlg_panel;
static NSMutableArray<NSTextField *> *g_dlg_fields;   /* edits AND statics */
static NSMutableArray<NSNumber *> *g_dlg_field_ids;
static NSMutableArray<NSTextField *> *g_dlg_edits;    /* editable only */
static NSMutableArray<NSNumber *> *g_dlg_edit_ids;
static NSMutableArray<HWHDialogButton *> *g_dlg_targets;
static int g_dlg_result;

static int (*g_dlg_on_button)(int id);

@interface HWHDialogButton : NSObject
@property (nonatomic) int command;
- (void)press:(id)sender;
@end
@implementation HWHDialogButton
- (void)press:(id)sender {
    (void)sender;
    int r = g_dlg_on_button ? g_dlg_on_button(self.command) : self.command;
    if (r >= 0) { g_dlg_result = r; [NSApp stopModal]; }
}
- (void)autoFillUnlock:(id)sender {
    (void)sender;
    char chal[64] = "";
    for (NSUInteger k = 0; k < g_dlg_fields.count; k++) {
        NSString *v = [g_dlg_fields[k].stringValue stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (v.length >= 3 && v.length <= 12) {
            const char *s = v.UTF8String;
            int letters = 0, ok = 1;
            for (const char *p = s; p && *p; p++) {
                if (*p == ' ') continue;
                if (strchr("2BCD3FGH4JKLMN5PQRST67W8YZ", toupper((unsigned char)*p))) letters++;
                else { ok = 0; break; }
            }
            if (ok && letters >= 3 && letters <= 5) { snprintf(chal, sizeof chal, "%s", s); break; }
        }
    }
    if (!chal[0]) hwh_read_id950(chal, sizeof chal);
    char key[32] = "";
    if (hwh_keygen_derive(chal, key, sizeof key)) {
        if (g_dlg_edits.count > 0)
            g_dlg_edits[0].stringValue = [NSString stringWithUTF8String:key];
        int r = g_dlg_on_button ? g_dlg_on_button(1 /* IDOK */) : 1;
        if (r >= 0) { g_dlg_result = r; [NSApp stopModal]; }
    }
}
@end

void hwh_app_dialog_begin(const char *title, const struct hwh_dlg_item *items, int n) {
    @autoreleasepool {
        ensure_app();
        int W = 0, H = 0;
        for (int i = 0; i < n; i++) {
            if (items[i].x + items[i].w > W) W = items[i].x + items[i].w;
            if (items[i].y + items[i].h > H) H = items[i].y + items[i].h;
        }
        W += 20; H += 20;
        if (W < 200) W = 200;
        if (H < 80) H = 80;
        NSWindow *p = [[NSWindow alloc]
            initWithContentRect:NSMakeRect(0, 0, W, H)
            styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
            backing:NSBackingStoreBuffered defer:NO];
        [p setTitle:[NSString stringWithUTF8String:title && *title ? title : "Hollywood High"]];
        g_dlg_panel = p;
        g_dlg_fields = [NSMutableArray new];
        g_dlg_field_ids = [NSMutableArray new];
        g_dlg_edits = [NSMutableArray new];
        g_dlg_edit_ids = [NSMutableArray new];
        g_dlg_targets = [NSMutableArray new];
        g_dlg_result = 2;   /* IDCANCEL: closing the panel cancels */
        NSView *cv = p.contentView;
        for (int i = 0; i < n; i++) {
            const struct hwh_dlg_item *it = &items[i];
            if (!it->cls || !*it->cls) continue;
            NSRect fr = NSMakeRect(10 + it->x, H - 10 - it->y - it->h,
                                   it->w > 0 ? it->w : 60, it->h > 0 ? it->h : 20);
            NSString *txt = [NSString stringWithUTF8String:it->text ? it->text : ""];
            if (!strcasecmp(it->cls, "Edit")) {
                NSTextField *f = [[NSTextField alloc] initWithFrame:fr];
                f.stringValue = txt; f.bezeled = YES; f.editable = YES; f.selectable = YES;
                [cv addSubview:f];
                [g_dlg_edits addObject:f]; [g_dlg_edit_ids addObject:@(it->id)];
                [g_dlg_fields addObject:f]; [g_dlg_field_ids addObject:@(it->id)];
            } else if (!strcasecmp(it->cls, "Static")) {
                NSTextField *f = [[NSTextField alloc] initWithFrame:fr];
                f.stringValue = txt; f.bezeled = NO; f.editable = NO; f.selectable = NO;
                f.drawsBackground = NO;
                [cv addSubview:f];
                [g_dlg_fields addObject:f]; [g_dlg_field_ids addObject:@(it->id)];
            } else if (!strcasecmp(it->cls, "Button")) {
                NSButton *b = [[NSButton alloc] initWithFrame:fr];
                b.title = txt; b.bezelStyle = NSBezelStyleRounded;
                HWHDialogButton *t = [HWHDialogButton new];
                t.command = it->id ? it->id : 1;
                b.target = t; b.action = @selector(press:);
                if (t.command == 1) b.keyEquivalent = @"\r";
                [cv addSubview:b];
                [g_dlg_targets addObject:t];
            }
        }
        /* R-03: If this native RT_DIALOG is an Unlock dialog, add one-click Auto-Fill Key & Unlock */
        if (title && (strcasestr(title, "unlock") != NULL) && g_dlg_edits.count > 0) {
            NSButton *af = [[NSButton alloc] initWithFrame:NSMakeRect(12, 10, 165, 24)];
            af.title = @"Auto-Fill Key & Unlock";
            af.bezelStyle = NSBezelStyleRounded;
            HWHDialogButton *t = [HWHDialogButton new];
            t.command = 1;
            af.target = t;
            af.action = @selector(autoFillUnlock:);
            [cv addSubview:af];
            [g_dlg_targets addObject:t];
        }
        [p center];
        [NSApp activateIgnoringOtherApps:YES];
        [p makeKeyAndOrderFront:nil];
    }
}

int hwh_app_dialog_run(int (*on_button)(int id)) {
    @autoreleasepool {
        if (!g_dlg_panel) return 2;
        g_dlg_on_button = on_button;
        [NSApp runModalForWindow:g_dlg_panel];
        g_dlg_on_button = NULL;
        [g_dlg_panel orderOut:nil];
        return g_dlg_result;
    }
}

void hwh_app_dialog_end(void) {
    @autoreleasepool {
        if (g_dlg_panel) [g_dlg_panel close];
        g_dlg_panel = nil;
        g_dlg_edits = nil; g_dlg_edit_ids = nil; g_dlg_targets = nil;
        g_dlg_fields = nil; g_dlg_field_ids = nil;
    }
}

/* Write a value into a live text control (SetDlgItemText): both edits and
 * statics carry an item id, so the dlgproc can update either. */
void hwh_app_dialog_set_text(int id, const char *text) {
    @autoreleasepool {
        if (!g_dlg_fields || !text) return;
        NSString *s = [NSString stringWithUTF8String:text];
        for (NSUInteger k = 0; k < g_dlg_field_ids.count; k++)
            if (g_dlg_field_ids[k].intValue == id) { g_dlg_fields[k].stringValue = s; return; }
    }
}

int hwh_app_dialog_edit(int id, char *buf, int bufsz) {
    @autoreleasepool {
        if (!g_dlg_edits || bufsz <= 0) return 0;
        for (NSUInteger k = 0; k < g_dlg_edit_ids.count; k++)
            if (g_dlg_edit_ids[k].intValue == id) {
                const char *s = g_dlg_edits[k].stringValue.UTF8String;
                snprintf(buf, (size_t)bufsz, "%s", s ? s : "");
                return (int)strlen(buf);
            }
        return 0;
    }
}

void *hwh_app_view(void) { return (__bridge void *)g_view; }
/* ── The pointer's shape ──
 * Windows 3.1's hourglass, the system cursor its display drivers carry
 * (the stock's own Windows: SVGA256.DRV's cursor table, the DIB after the
 * arrow and the diagonal arrows, its hot spot 16,16). 32×32 monochrome,
 * rows bottom-up, the XOR mask then the AND mask: a set AND bit keeps the
 * screen, a set XOR bit inverts what is kept and paints black what is not.
 * The Mac has no wait cursor of its own; this is the one the program showed. */
static const unsigned char kWaitXor[128] = {
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x1F, 0xFC, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x0A, 0xA8, 0x00,
    0x00, 0x0D, 0x58, 0x00,
    0x00, 0x0E, 0xB8, 0x00,
    0x00, 0x0F, 0x78, 0x00,
    0x00, 0x0F, 0xF8, 0x00,
    0x00, 0x07, 0x70, 0x00,
    0x00, 0x03, 0xE0, 0x00,
    0x00, 0x01, 0xC0, 0x00,
    0x00, 0x00, 0x80, 0x00,
    0x00, 0x00, 0x80, 0x00,
    0x00, 0x00, 0x80, 0x00,
    0x00, 0x01, 0xC0, 0x00,
    0x00, 0x03, 0x60, 0x00,
    0x00, 0x06, 0xB0, 0x00,
    0x00, 0x0D, 0x58, 0x00,
    0x00, 0x0A, 0xA8, 0x00,
    0x00, 0x0F, 0xD8, 0x00,
    0x00, 0x0F, 0xF8, 0x00,
    0x00, 0x0F, 0xF8, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x1F, 0xFC, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};

static const unsigned char kWaitAnd[128] = {
    0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xE0, 0x03, 0xFF,
    0xFF, 0xF0, 0x07, 0xFF,
    0xFF, 0xF8, 0x0F, 0xFF,
    0xFF, 0xFC, 0x1F, 0xFF,
    0xFF, 0xFC, 0x1F, 0xFF,
    0xFF, 0xFC, 0x1F, 0xFF,
    0xFF, 0xF8, 0x0F, 0xFF,
    0xFF, 0xF0, 0x07, 0xFF,
    0xFF, 0xE0, 0x03, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0xC0, 0x01, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0x80, 0x00, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF,
    0xFF, 0xFF, 0xFF, 0xFF
};

/* A monochrome cursor as an NSCursor: the image is the game's own pixel
 * size (32 points over the 640-wide client), drawn at 2x so its edges stay
 * hard on a Retina screen. */
static NSCursor *mono_cursor(const struct hwh_cursor_mono *m) {
    NSBitmapImageRep *rep = [[NSBitmapImageRep alloc]
        initWithBitmapDataPlanes:NULL pixelsWide:64 pixelsHigh:64 bitsPerSample:8 samplesPerPixel:4
                         hasAlpha:YES isPlanar:NO colorSpaceName:NSDeviceRGBColorSpace
                      bytesPerRow:64 * 4 bitsPerPixel:32];
    /* the pixels go straight into the bitmap (RGBA, 8 bits, premultiplied): setColor:atX:y:
     * wrote nothing into a rep made without planes (measured: every byte 0) */
    uint8_t *data = rep.bitmapData;
    for (int y = 0; y < 32; y++)
        for (int x = 0; x < 32; x++) {
            int src = 31 - y;                        /* the masks keep their last row first */
            int a = (m->and_mask[src * 4 + x / 8] >> (7 - x % 8)) & 1;
            int xo = (m->xor_mask[src * 4 + x / 8] >> (7 - x % 8)) & 1;
            /* transparent where the screen shows through; black; white — or inverted, where the stock would invert */
            uint8_t v = (!a && xo) ? 0x00 : 0xFF, alpha = (a && !xo) ? 0x00 : 0xFF;
            for (int dy = 0; dy < 2; dy++)
                for (int dx = 0; dx < 2; dx++) {
                    uint8_t *px = data + ((y * 2 + dy) * 64 + (x * 2 + dx)) * 4;
                    px[0] = px[1] = px[2] = v; px[3] = alpha;
                }
        }
    { static const char *dump;                /* RECOMP_CURSOR_PNG=<prefix>: each cursor made, as a picture to look at */
      static int n;
      if (!dump) dump = getenv("RECOMP_CURSOR_PNG");
      if (dump && *dump) {
          char path[512];
          snprintf(path, sizeof path, "%s-%d.png", dump, ++n);
          NSData *png = [rep representationUsingType:NSBitmapImageFileTypePNG properties:@{}];
          [png writeToFile:[NSString stringWithUTF8String:path] atomically:YES];
      } }
    NSImage *img = [[NSImage alloc] initWithSize:NSMakeSize(32, 32)];
    [img addRepresentation:rep];
    /* the hot spot is a pixel's centre, counted from the image's top left */
    return [[NSCursor alloc] initWithImage:img hotSpot:NSMakePoint(m->hot_x + 0.5, 32 - m->hot_y - 0.5)];
}

/* R-10: a mod's cursor pack (category 10). Each kind the engine asks for by
 * name — arrow, ibeam, cross, wait — may be a 32x32 PNG (a 64x64 one is its
 * 2x form), its hot spot counted from the top left in the 32-point space. */
static NSCursor *g_mod_cursors[4];
static int mod_cursor_slot(int kind) {
    switch (kind) {
        case HWH_CURSOR_ARROW: return 0;
        case HWH_CURSOR_IBEAM: return 1;
        case HWH_CURSOR_CROSS: return 2;
        case HWH_CURSOR_WAIT: return 3;
        default: return -1;
    }
}

void hwh_app_set_cursor(int kind, const struct hwh_cursor_mono *mono, int visible) {
    @autoreleasepool {
        static NSCursor *wait;                  /* the hourglass, made once */
        static struct hwh_cursor_mono last;     /* the engine's cursor last made, and its NSCursor */
        static NSCursor *lastc;
        NSCursor *c = nil;
        { int slot = mod_cursor_slot(kind); if (slot >= 0) c = g_mod_cursors[slot]; }   /* the pack's, else the stock cursor */
        if (!c) switch (kind) {
            case HWH_CURSOR_ARROW: c = NSCursor.arrowCursor; break;
            case HWH_CURSOR_IBEAM: c = NSCursor.IBeamCursor; break;
            case HWH_CURSOR_CROSS: c = NSCursor.crosshairCursor; break;
            case HWH_CURSOR_WAIT:
                if (!wait) {
                    struct hwh_cursor_mono m;
                    memcpy(m.xor_mask, kWaitXor, 128);
                    memcpy(m.and_mask, kWaitAnd, 128);
                    m.hot_x = 16; m.hot_y = 16;
                    wait = mono_cursor(&m);
                }
                c = wait;
                break;
            case HWH_CURSOR_MONO:
                /* two cursors, asked for again at every change: made anew only when the masks differ */
                if (mono && (!lastc || memcmp(&last, mono, sizeof last) != 0)) { last = *mono; lastc = mono_cursor(mono); }
                c = lastc;
                break;
            default: break;                     /* none: the pointer stays hidden while visible is 0 */
        }
        if (c != g_cursor) {
            g_cursor = c;
            if (g_win && g_view) [g_win invalidateCursorRectsForView:g_view];
        }
        if (!visible) {
            if (!g_cursor_hidden) { [NSCursor hide]; g_cursor_hidden = YES; }
            return;
        }
        if (g_cursor_hidden) { [NSCursor unhide]; g_cursor_hidden = NO; }
        [(c ?: NSCursor.arrowCursor) set];
        { static int log = -1;               /* RECOMP_LOG_MSG: what the pointer shows */
          if (log < 0) log = getenv("RECOMP_LOG_MSG") != NULL;
          if (log) fprintf(stderr, "[cursor] shown kind=%d %s\n", kind,
                           [[(c ?: NSCursor.arrowCursor) description] UTF8String]); }
    }
}

void hwh_app_set_cursor_image(int kind, const char *png_path, int hot_x, int hot_y) {
    @autoreleasepool {
        int slot = mod_cursor_slot(kind);
        NSImage *src = slot >= 0 && png_path ? [[NSImage alloc] initWithContentsOfFile:[NSString stringWithUTF8String:png_path]] : nil;
        NSImageRep *rep = src.representations.firstObject;
        if (!rep || rep.pixelsWide <= 0 || rep.pixelsHigh <= 0) return;
        CGFloat scale = (rep.pixelsWide > 32 || rep.pixelsHigh > 32) ? 2.0 : 1.0;
        NSImage *img = [[NSImage alloc] initWithSize:NSMakeSize(rep.pixelsWide / scale, rep.pixelsHigh / scale)];
        rep.size = NSMakeSize(rep.pixelsWide / scale, rep.pixelsHigh / scale);
        [img addRepresentation:rep];
        g_mod_cursors[slot] = [[NSCursor alloc] initWithImage:img hotSpot:NSMakePoint(hot_x + 0.5, hot_y + 0.5)];
        g_cursor = nil;                      /* the next request shows it */
        if (g_win && g_view) [g_win invalidateCursorRectsForView:g_view];
    }
}

/* The stock cursors again */
void hwh_app_clear_cursor_images(void) {
    @autoreleasepool {
        for (int i = 0; i < 4; i++) g_mod_cursors[i] = nil;
        g_cursor = nil;
        if (g_win && g_view) [g_win invalidateCursorRectsForView:g_view];
    }
}

/* R-10: a mod's app icon (category 10); NULL puts the bundle's own back */
void hwh_app_set_icon_png(const char *png_path) {
    @autoreleasepool {
        [NSApp setApplicationIconImage:png_path ? [[NSImage alloc] initWithContentsOfFile:[NSString stringWithUTF8String:png_path]] : nil];
    }
}

void hwh_app_beep(void) { NSBeep(); }


/* Run the AppKit side until `seconds` from now. AppKit hands the window its
 * mouse and keyboard events only through the event queue: each is taken
 * off and sent on here. Waiting for one runs the run loop, so timers and
 * redraws are served as before. */
void hwh_app_pump(double seconds) {
    @autoreleasepool {
        panel_test_pump();   /* RECOMP_PANEL_TEST: the app never returns to the run loop */
        NSDate *until = [NSDate dateWithTimeIntervalSinceNow:seconds];
        for (;;) {
            NSEvent *e = [NSApp nextEventMatchingMask:NSEventMaskAny
                                           untilDate:until
                                              inMode:NSDefaultRunLoopMode
                                             dequeue:YES];
            if (!e) break;
            [NSApp sendEvent:e];
        }
    }
}

/* ── Menu bar ──
 * The tree the HAL describes, as an NSMenu: one target per line, holding
 * the command id it hands back. The bar opens with the application menu
 * macOS expects; the engine's own menus follow it. */
@interface HWHMenuTarget : NSObject
@property (nonatomic) int command;
- (void)pick:(id)sender;
@end
@implementation HWHMenuTarget
- (void)pick:(id)sender { (void)sender; hwh_menu_pick(self.command); }
@end
static NSMutableArray *g_menu_targets;

/* The shortcut as a Windows program spells it — "Ctrl+O", "Shift+Ctrl+X",
 * "F5", "Del" — as a key equivalent; Ctrl reads as Command. */
static void key_equivalent(const char *accel, NSString **chars, NSEventModifierFlags *mods) {
    *chars = @""; *mods = 0;
    if (!accel) return;
    char buf[40];
    for (int k = 0; k < 39 && accel[k]; k++) buf[k] = accel[k];
    buf[strlen(accel) < 39 ? strlen(accel) : 39] = 0;
    for (char *tok = strtok(buf, "+"); tok; tok = strtok(NULL, "+")) {
        if (!strcmp(tok, "Ctrl")) { *mods |= NSEventModifierFlagCommand; continue; }
        if (!strcmp(tok, "Shift")) { *mods |= NSEventModifierFlagShift; continue; }
        if (!strcmp(tok, "Alt")) { *mods |= NSEventModifierFlagOption; continue; }
        static const struct { const char *win; unichar mac; } keys[] = {
            {"Enter", '\r'}, {"Return", '\r'}, {"Esc", 27}, {"Tab", '\t'}, {"Space", ' '},
            {"Del", NSDeleteFunctionKey}, {"Ins", NSHelpFunctionKey}, {"Home", NSHomeFunctionKey},
            {"End", NSEndFunctionKey}, {"PgUp", NSPageUpFunctionKey}, {"PgDn", NSPageDownFunctionKey},
            {"Left", NSLeftArrowFunctionKey}, {"Right", NSRightArrowFunctionKey},
            {"Up", NSUpArrowFunctionKey}, {"Down", NSDownArrowFunctionKey}};
        int hit = 0;
        for (unsigned k = 0; k < sizeof keys / sizeof keys[0]; k++)
            if (!strcmp(tok, keys[k].win)) { *chars = [NSString stringWithCharacters:&keys[k].mac length:1]; hit = 1; break; }
        /* a capital letter is how a Windows menu writes the key, not Shift */
        if (!hit && tok[0]) {
            unichar c = (unichar)(unsigned char)tok[0];
            if (!(*mods & NSEventModifierFlagShift) && c >= 'A' && c <= 'Z') c = (unichar)(c + 32);
            *chars = [NSString stringWithFormat:@"%C", c];
        }
    }
    if (![*chars length]) *mods = 0;
}

/* macOS appends its own services to a menu that opens (Writing Tools,
 * AutoFill, the dictation and emoji items). The engine's menus are the
 * engine's: a line nobody of ours answers for goes. */
@interface HWHMenuDelegate : NSObject <NSMenuDelegate>
@end
@implementation HWHMenuDelegate
- (void)menuNeedsUpdate:(NSMenu *)menu {
    /* Windows delivers WM_INITMENU before the menu bar appears and
     * WM_INITMENUPOPUP before a drop-down does: the engine's OWL enablers
     * then grey what the current state cannot do, and OWL's default for
     * the drop-down turns the Edit commands by what has the focus. The
     * drop-down's place on the bar goes with it; the HAL delivers both. */
    NSMenu *bar = NSApp.mainMenu;
    NSInteger popup = -1;
    if (menu != bar)
        for (NSInteger k = 0; k < bar.numberOfItems; k++)
            if ([bar itemAtIndex:k].submenu == menu) { popup = k; break; }
    static BOOL inside;                     /* applying the new flags may ask again: not re-entrantly */
    if (!inside) { inside = YES; hwh_menu_will_open((int)popup); inside = NO; }
    for (NSInteger k = menu.numberOfItems - 1; k >= 0; k--) {
        NSMenuItem *it = [menu itemAtIndex:k];
        if (!it.target && !it.isSeparatorItem) [menu removeItem:it];
    }
}
/* They come back after that, just before display: asked line by line, each
 * of ours is shown and the rest are not. */
- (BOOL)menu:(NSMenu *)menu updateItem:(NSMenuItem *)item atIndex:(NSInteger)index shouldCancel:(BOOL)shouldCancel {
    (void)menu; (void)index; (void)shouldCancel;
    return item.target != nil || item.isSeparatorItem;
}
@end

static void build_menu(NSMenu *m, const hwh_menu_item *items, int n) {
    m.autoenablesItems = NO;
    static HWHMenuDelegate *delegate;
    if (!delegate) delegate = [HWHMenuDelegate new];
    m.delegate = delegate;
    int i = 0;
    while (i < n) {
        const hwh_menu_item *it = &items[i];
        i += 1 + (it->nchildren > 0 ? it->nchildren : 0);
        if (!it->title || (it->flags & HWH_MENU_SEP)) {
            [m addItem:[NSMenuItem separatorItem]];
            continue;
        }
        HWHMenuTarget *t = [HWHMenuTarget new];
        t.command = it->id;
        [g_menu_targets addObject:t];
        NSMenuItem *mi = [[NSMenuItem alloc] initWithTitle:[NSString stringWithUTF8String:it->title]
                                                   action:@selector(pick:) keyEquivalent:@""];
        mi.target = t;
        mi.enabled = (it->flags & HWH_MENU_DISABLED) ? NO : YES;
        mi.state = (it->flags & HWH_MENU_CHECKED) ? NSControlStateValueOn : NSControlStateValueOff;
        NSString *chars; NSEventModifierFlags mods;
        key_equivalent(it->accel, &chars, &mods);
        mi.keyEquivalent = chars;
        mi.keyEquivalentModifierMask = mods;
        [m addItem:mi];                           /* an item belongs to one menu: it is made in it */
        if (it->nchildren > 0) {
            NSMenu *sub = [NSMenu new];
            build_menu(sub, it->children, it->nchildren);
            [m setSubmenu:sub forItem:mi];
        }
    }
}

/* ── R-02: Native 'About Hollywood High Recompilation' Window ── */
static NSWindow *g_about_win;

@interface HWHAboutActions : NSObject
- (void)openRepo:(id)sender;
- (void)openHelp:(id)sender;
- (void)openLicense:(id)sender;
- (void)openDataFolder:(id)sender;
- (void)openLogsFolder:(id)sender;
- (void)closeAbout:(id)sender;
- (void)showAboutFromMenu:(id)sender;
- (void)openPlayAnalyzer:(id)sender;
- (void)openAssetExplorer:(id)sender;
- (void)openVideoExport:(id)sender;
- (void)toggleLiveRec:(id)sender;
- (void)openAVSettings:(id)sender;
- (void)openLauncher:(id)sender;
- (void)openTTSVoices:(id)sender;
- (void)openModManager:(id)sender;
@end

@implementation HWHAboutActions
- (void)showAboutFromMenu:(id)sender { (void)sender; hwh_app_show_about(); }
- (void)openPlayAnalyzer:(id)sender  { (void)sender; hwh_app_show_play_analyzer(NULL); }
- (void)openAssetExplorer:(id)sender { (void)sender; hwh_app_show_asset_explorer(); }
- (void)openVideoExport:(id)sender   { (void)sender; hwh_app_show_video_export(); }
- (void)toggleLiveRec:(id)sender     { (void)sender; hwh_app_toggle_live_recording(); }
- (void)openAVSettings:(id)sender    { (void)sender; hwh_app_show_av_settings(); }
- (void)openLauncher:(id)sender    { (void)sender; hwh_app_show_launcher(); }
- (void)openTTSVoices:(id)sender   { (void)sender; hwh_app_show_tts_settings(); }
- (void)openModManager:(id)sender  { (void)sender; hwh_app_show_mod_manager(); }
- (void)openRepo:(id)sender {
    (void)sender;
    hwh_app_open_url("https://forge.mitch.science/mitcheffendi/hwh-decompiled");
}
- (void)openHelp:(id)sender {
    (void)sender;
    char cwd[512] = "";
    if (!getcwd(cwd, sizeof cwd)) strcpy(cwd, ".");
    char url[768];
    snprintf(url, sizeof url, "file://%s/recomp/app/hollywd-help.html", cwd);
    hwh_app_open_url(url);
}
- (void)openLicense:(id)sender {
    (void)sender;
    NSAlert *a = [NSAlert new];
    a.messageText = @"Preservation Notice & License Disclaimer";
    a.informativeText =
        @"Hollywood High (1996) was originally created and published by Theatrix Interactive, Inc., "
        @"which ceased operations decades ago. By every practical measure, the original software is "
        @"abandonware: out of print for nearly 30 years and unplayable on modern operating systems "
        @"without legacy emulation.\n\n"
        @"The Hollywood High Recompilation Project is a strictly non-commercial fan preservation "
        @"effort (\"share and share alike\"). All clean-room host HAL code, SoftVoice TTS sidecar, "
        @"and creator tools are provided for historical preservation and creative play.\n\n"
        @"Repository: https://forge.mitch.science/mitcheffendi/hwh-decompiled";
    a.alertStyle = NSAlertStyleInformational;
    [a addButtonWithTitle:@"OK"];
    if (g_about_win) [a beginSheetModalForWindow:g_about_win completionHandler:nil];
    else [a runModal];
}
- (void)openDataFolder:(id)sender {
    (void)sender;
    NSString *appSup = [@"~/Library/Application Support/Hollywood High" stringByExpandingTildeInPath];
    NSFileManager *fm = [NSFileManager defaultManager];
    NSString *target = [fm fileExistsAtPath:appSup] ? appSup : [fm currentDirectoryPath];
    [[NSWorkspace sharedWorkspace] openURL:[NSURL fileURLWithPath:target isDirectory:YES]];
}
- (void)openLogsFolder:(id)sender {
    (void)sender;
    NSString *logs = [@"~/Library/Logs/Hollywood High" stringByExpandingTildeInPath];
    NSFileManager *fm = [NSFileManager defaultManager];
    if (![fm fileExistsAtPath:logs])
        [fm createDirectoryAtPath:logs withIntermediateDirectories:YES attributes:nil error:nil];
    [[NSWorkspace sharedWorkspace] openURL:[NSURL fileURLWithPath:logs isDirectory:YES]];
}
- (void)closeAbout:(id)sender {
    (void)sender;
    if (g_about_win) [g_about_win close];
}
@end
static HWHAboutActions *g_about_actions;

static NSImage *load_about_icon(void) {
    NSImage *img = [NSApp applicationIconImage];
    if (img && img.size.width >= 32) return img;
    static const char *paths[] = {
        "extracted/ICONS/progicon_32x32_4bpp.bmp",
        "../extracted/ICONS/progicon_32x32_4bpp.bmp",
        NULL
    };
    for (int i = 0; paths[i]; i++) {
        NSString *p = [NSString stringWithUTF8String:paths[i]];
        if ([[NSFileManager defaultManager] fileExistsAtPath:p]) {
            NSImage *loaded = [[NSImage alloc] initWithContentsOfFile:p];
            if (loaded) return loaded;
        }
    }
    return [NSImage imageNamed:NSImageNameApplicationIcon];
}

void hwh_app_show_about(void) {
    @autoreleasepool {
        ensure_app();
        if (!g_about_actions) g_about_actions = [HWHAboutActions new];
        if (g_about_win) {
            [g_about_win makeKeyAndOrderFront:nil];
            if (!g_background()) [NSApp activateIgnoringOtherApps:YES];
            return;
        }
        const CGFloat W = 540, H = 430;
        NSWindow *w = [[NSWindow alloc]
            initWithContentRect:NSMakeRect(0, 0, W, H)
            styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable
            backing:NSBackingStoreBuffered defer:NO];
        w.title = @"About Hollywood High Recompilation";
        w.releasedWhenClosed = NO;
        NSView *cv = w.contentView;

        /* Header icon + title + version metadata */
        NSImageView *iv = [[NSImageView alloc] initWithFrame:NSMakeRect(22, H - 92, 64, 64)];
        iv.image = load_about_icon();
        iv.imageScaling = NSImageScaleProportionallyUpOrDown;
        [cv addSubview:iv];

        NSTextField *title = [NSTextField labelWithString:@"Hollywood High Recompilation"];
        title.frame = NSMakeRect(100, H - 52, W - 120, 28);
        title.font = [NSFont boldSystemFontOfSize:19];
        [cv addSubview:title];

#if defined(__aarch64__) || defined(__arm64__)
        NSString *arch = @"macOS arm64 (Apple Silicon) · Metal + AppKit HAL";
#else
        NSString *arch = @"macOS x86_64 · Metal + AppKit HAL";
#endif
        NSTextField *ver = [NSTextField labelWithString:
            [NSString stringWithFormat:@"Version 0.9.1 (recomp-enhanced) · %@\nSoftVoice Clean-Room TTS Sidecar v2.0 (sv-session)", arch]];
        ver.frame = NSMakeRect(100, H - 92, W - 120, 36);
        ver.font = [NSFont systemFontOfSize:11.5];
        ver.textColor = [NSColor secondaryLabelColor];
        [cv addSubview:ver];

        /* Summary box */
        NSTextField *summary = [NSTextField wrappingLabelWithString:
            @"Static binary lifting of the original 1996 16-bit Windows executables "
            @"(HH16.EXE, MAIN16.DLL, UNMAIN16.DLL) paired with a native macOS / Linux / Windows HAL, "
            @"a clean-room SoftVoice text-to-speech synthesizer, and modern creator & preservation tooling."];
        summary.frame = NSMakeRect(22, H - 166, W - 44, 58);
        summary.font = [NSFont systemFontOfSize:12.5];
        [cv addSubview:summary];

        /* Clickable Repository Link */
        NSButton *repoBtn = [[NSButton alloc] initWithFrame:NSMakeRect(22, H - 196, W - 44, 24)];
        repoBtn.bordered = NO;
        repoBtn.alignment = NSTextAlignmentLeft;
        NSMutableAttributedString *link = [[NSMutableAttributedString alloc]
            initWithString:@"Repository: https://forge.mitch.science/mitcheffendi/hwh-decompiled"];
        NSRange urlRange = [link.string rangeOfString:@"https://forge.mitch.science/mitcheffendi/hwh-decompiled"];
        [link addAttributes:@{ NSFontAttributeName: [NSFont systemFontOfSize:12],
                               NSForegroundColorAttributeName: [NSColor labelColor] }
                      range:NSMakeRange(0, link.length)];
        [link addAttributes:@{ NSForegroundColorAttributeName: [NSColor linkColor],
                               NSUnderlineStyleAttributeName: @(NSUnderlineStyleSingle) }
                      range:urlRange];
        repoBtn.attributedTitle = link;
        repoBtn.target = g_about_actions;
        repoBtn.action = @selector(openRepo:);
        [cv addSubview:repoBtn];

        /* Preservation & Abandonware Note box */
        NSBox *presBox = [[NSBox alloc] initWithFrame:NSMakeRect(22, 72, W - 44, 152)];
        presBox.title = @"Preservation & Abandonware Note";
        presBox.boxType = NSBoxPrimary;
        NSTextField *pres = [NSTextField wrappingLabelWithString:
            @"Hollywood High (1996, Theatrix Interactive) is abandonware by every practical measure — "
            @"out of print for decades, original publisher long defunct, and inaccessible on modern "
            @"operating systems without legacy emulation.\n\n"
            @"This fan preservation project is strictly non-commercial (\"share and share alike\"), "
            @"created to keep a beloved 1990s storytelling studio alive and playable for future generations."];
        pres.frame = NSMakeRect(10, 8, W - 76, 114);
        pres.font = [NSFont systemFontOfSize:11.5];
        pres.textColor = [NSColor secondaryLabelColor];
        [presBox.contentView addSubview:pres];
        [cv addSubview:presBox];

        /* Quick-link action buttons */
        struct { const char *label; SEL sel; CGFloat x; CGFloat bw; } btns[] = {
            { "Help Viewer",   @selector(openHelp:),       22,  100 },
            { "License…",      @selector(openLicense:),   128,   88 },
            { "User Data",     @selector(openDataFolder:),222,   96 },
            { "Logs Folder",   @selector(openLogsFolder:),324,  100 },
            { "Close",         @selector(closeAbout:),    W - 94, 72 },
        };
        for (unsigned i = 0; i < sizeof btns / sizeof btns[0]; i++) {
            NSButton *b = [[NSButton alloc] initWithFrame:NSMakeRect(btns[i].x, 22, btns[i].bw, 28)];
            b.title = [NSString stringWithUTF8String:btns[i].label];
            b.bezelStyle = NSBezelStyleRounded;
            b.target = g_about_actions;
            b.action = btns[i].sel;
            if (i == 4) b.keyEquivalent = @"\r";
            [cv addSubview:b];
        }

        g_about_win = w;
        [w center];
        if (!g_background()) {
            [w makeKeyAndOrderFront:nil];
            [NSApp activateIgnoringOtherApps:YES];
        }
    }
}

void hwh_app_set_menu(const hwh_menu_item *items, int n) {
    @autoreleasepool {
        ensure_app();
        g_menu_targets = [NSMutableArray new];
        NSMenu *bar = [NSMenu new];
        bar.autoenablesItems = NO;
        NSMenuItem *appItem = [NSMenuItem new];
        NSMenu *appMenu = [NSMenu new];
        appMenu.title = @"Hollywood High";
        if (!g_about_actions) g_about_actions = [HWHAboutActions new];
        NSMenuItem *aboutMi = [[NSMenuItem alloc] initWithTitle:@"About Hollywood High"
                                                         action:@selector(showAboutFromMenu:)
                                                  keyEquivalent:@""];
        aboutMi.target = g_about_actions;
        [appMenu addItem:aboutMi];
        [appMenu addItem:[NSMenuItem separatorItem]];
        NSMenuItem *launcherMi = [[NSMenuItem alloc] initWithTitle:@"Launcher…"
                                                           action:@selector(openLauncher:) keyEquivalent:@"l"];
        launcherMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagShift;
        launcherMi.target = g_about_actions;
        [appMenu addItem:launcherMi];
        [appMenu addItem:[[NSMenuItem alloc] initWithTitle:@"Quit Hollywood High"
                                                  action:@selector(terminate:) keyEquivalent:@"q"]];
        appItem.submenu = appMenu;
        [bar addItem:appItem];
        if (items && n > 0) build_menu(bar, items, n);   /* the tree's top lines are the bar's menus */
        /* Native Tools menu (R-05 Analyze This Play, R-06 Asset Explorer) */
        NSMenuItem *toolsItem = [[NSMenuItem alloc] initWithTitle:@"Tools" action:nil keyEquivalent:@""];
        NSMenu *toolsMenu = [[NSMenu alloc] initWithTitle:@"Tools"];
        toolsMenu.autoenablesItems = NO;
        NSMenuItem *anMi = [[NSMenuItem alloc] initWithTitle:@"Analyze This Play…"
                                                      action:@selector(openPlayAnalyzer:) keyEquivalent:@"i"];
        anMi.target = g_about_actions;
        [toolsMenu addItem:anMi];
        NSMenuItem *aeMi = [[NSMenuItem alloc] initWithTitle:@"Asset Explorer…"
                                                      action:@selector(openAssetExplorer:) keyEquivalent:@"A"];
        aeMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagShift;
        aeMi.target = g_about_actions;
        [toolsMenu addItem:aeMi];
        [toolsMenu addItem:[NSMenuItem separatorItem]];
        NSMenuItem *veMi = [[NSMenuItem alloc] initWithTitle:@"Export Video (MP4 / WebM)…"
                                                      action:@selector(openVideoExport:) keyEquivalent:@"E"];
        veMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagShift;
        veMi.target = g_about_actions;
        [toolsMenu addItem:veMi];
        NSMenuItem *lrMi = [[NSMenuItem alloc] initWithTitle:@"Record Live Theater…"
                                                      action:@selector(toggleLiveRec:) keyEquivalent:@"r"];
        lrMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagOption;
        lrMi.target = g_about_actions;
        [toolsMenu addItem:lrMi];
        NSMenuItem *avMi = [[NSMenuItem alloc] initWithTitle:@"A/V Enhancements (Upscaling & DSP)…"
                                                      action:@selector(openAVSettings:) keyEquivalent:@","];
        avMi.target = g_about_actions;
        [toolsMenu addItem:avMi];
        [toolsMenu addItem:[NSMenuItem separatorItem]];
        NSMenuItem *ttsMi = [[NSMenuItem alloc] initWithTitle:@"TTS Voices & Router…"
                                                       action:@selector(openTTSVoices:) keyEquivalent:@"t"];
        ttsMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagShift;
        ttsMi.target = g_about_actions;
        [toolsMenu addItem:ttsMi];
        NSMenuItem *mmMi = [[NSMenuItem alloc] initWithTitle:@"Mod Manager…"
                                                      action:@selector(openModManager:) keyEquivalent:@"m"];
        mmMi.keyEquivalentModifierMask = NSEventModifierFlagCommand | NSEventModifierFlagShift;
        mmMi.target = g_about_actions;
        [toolsMenu addItem:mmMi];
        toolsItem.submenu = toolsMenu;
        [bar addItem:toolsItem];
        [NSApp setMainMenu:bar];
    }
}
/* Update the enabled/checked state of the items already on the main menu
 * bar, without replacing the bar while it is open. Match by command id:
 * the engine's enablers change flags, not titles or order. */
static void apply_to_menu(NSMenu *m, const hwh_menu_item *items, int n) {
    for (NSInteger k = 0; k < m.numberOfItems; k++) {
        NSMenuItem *mi = [m itemAtIndex:k];
        if (![mi.target isKindOfClass:[HWHMenuTarget class]]) continue;
        int cmd = ((HWHMenuTarget *)mi.target).command;
        for (int j = 0; j < n; j++)
            if (items[j].id == cmd && items[j].title) {
                mi.enabled = (items[j].flags & HWH_MENU_DISABLED) ? NO : YES;
                mi.state = (items[j].flags & HWH_MENU_CHECKED) ? NSControlStateValueOn : NSControlStateValueOff;
                break;
            }
        if (mi.submenu) apply_to_menu(mi.submenu, items, n);
    }
}
void hwh_menu_apply_state(const hwh_menu_item *items, int n) {
    @autoreleasepool {
        NSMenu *bar = [NSApp mainMenu];
        if (!bar) return;
        for (NSInteger k = 0; k < bar.numberOfItems; k++) {
            NSMenuItem *mi = [bar itemAtIndex:k];
            if (mi.submenu) apply_to_menu(mi.submenu, items, n);
        }
    }
}

/* File dialogs: the engine's filter string as the panel's allowed types.
 * The string is pairs — a description, then its patterns ("*.hhi;*.txt")
 * — each ended by a NUL, the whole ended by an empty one; a "*.*" or "*"
 * pattern lets anything be chosen. */
static BOOL filter_types(const char *filters, NSArray<UTType *> **types) {
    *types = nil;
    if (!filters) return NO;
    NSMutableArray<UTType *> *uts = [NSMutableArray new];
    const char *p = filters;
    while (*p) {
        p += strlen(p) + 1;                         /* the description: the panel lists its own kind column */
        if (!*p) break;
        const char *pat = p;
        p += strlen(pat) + 1;
        for (const char *s = pat; *s; ) {
            const char *semi = strchr(s, ';');
            size_t n = semi ? (size_t)(semi - s) : strlen(s);
            NSString *one = [[NSString stringWithUTF8String:s] substringToIndex:n];
            if ([one isEqualToString:@"*.*"] || [one isEqualToString:@"*"]) return NO;   /* anything: no list */
            NSRange dot = [one rangeOfString:@"." options:NSBackwardsSearch];
            if (dot.location != NSNotFound && dot.location + 1 < one.length) {
                UTType *t = [UTType typeWithFilenameExtension:[[one substringFromIndex:dot.location + 1] lowercaseString]];
                if (t && ![uts containsObject:t]) [uts addObject:t];
            }
            s += semi ? n + 1 : n;
        }
    }
    *types = uts.count ? uts : nil;
    return *types != nil;
}

int hwh_app_file_dialog(int save, const char *title, const char *name, const char *dir,
                        const char *filters, char *out, int outsz) {
    @autoreleasepool {
        ensure_app();
        NSSavePanel *panel = save ? [NSSavePanel savePanel] : [NSOpenPanel openPanel];
        NSArray<UTType *> *types;
        if (filter_types(filters, &types)) panel.allowedContentTypes = types;
        if (!save) {
            NSOpenPanel *op = (NSOpenPanel *)panel;
            op.canChooseDirectories = NO;
            op.canChooseFiles = YES;
        }
        if (title && *title) panel.title = [NSString stringWithUTF8String:title];
        if (name && *name) panel.nameFieldStringValue = [NSString stringWithUTF8String:name];
        NSString *d = dir && *dir ? [NSString stringWithUTF8String:dir] : nil;
        if (d) {
            d = [d stringByExpandingTildeInPath];
            panel.directoryURL = [NSURL fileURLWithPath:d];
        }
        [NSApp activateIgnoringOtherApps:YES];
        if ([panel runModal] != NSModalResponseOK) return 0;
        NSString *chosen = [[panel URL] path] ?: panel.URL.path;
        if (!chosen) return 0;
        const char *u = chosen.UTF8String;
        if (!u || (int)strlen(u) >= outsz) return 0;
        strcpy(out, u);
        return 1;
    }
}

int hwh_app_open_url(const char *url) {
    @autoreleasepool {
        ensure_app();
        NSURL *u = [NSURL URLWithString:[NSString stringWithUTF8String:url]];
        if (!u) return -1;
        if (g_background()) {                  /* a scripted run never opens anything */
            fprintf(stderr, "[app] background run: not opening %s\n", url);
            return 0;
        }
        [NSApp activateIgnoringOtherApps:NO];
        return [[NSWorkspace sharedWorkspace] openURL:u] ? 0 : -1;
    }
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
        if (dp) CGDataProviderRelease(dp);
        if (cs) CGColorSpaceRelease(cs);
        return ok;
    }
}

/* ── Printing ──
 * The engine prints to a printer DC of its own page, 2550×3300 indexed
 * pixels at 300 dots to the inch; each page reaches hwh_app_print_pages
 * as it stood. The Print dialog is macOS's own print panel (the page setup
 * sheet for Print Setup); the job then goes to the printer chosen there
 * without a second panel. A background run sends nothing: with
 * RECOMP_PRINT_DIR set, the pages are written there as PNG files instead. */

static const double kPrintPaperW = 612.0, kPrintPaperH = 792.0;   /* US Letter, points */

/* an indexed page under its BGRA palette as plain RGB rows */
static uint8_t *print_page_rgb(const uint8_t *px, const uint8_t *pal, int w, int h) {
    size_t n = (size_t)w * h;
    uint8_t *rgb = (uint8_t *)malloc(n * 3);
    if (!rgb) return NULL;
    for (size_t i = 0; i < n; i++) {
        const uint8_t *c = pal + (size_t)px[i] * 4;
        rgb[i * 3 + 0] = c[2]; rgb[i * 3 + 1] = c[1]; rgb[i * 3 + 2] = c[0];
    }
    return rgb;
}

static void print_provider_release(void *info, const void *data, size_t size) {
    (void)info; (void)size;
    free((void *)data);
}

/* an indexed page as an image sized in points by its resolution */
static NSImage *print_page_image(const uint8_t *px, const uint8_t *pal, int w, int h, int dpi) {
    uint8_t *rgb = print_page_rgb(px, pal, w, h);
    if (!rgb) return nil;
    CGDataProviderRef dp = CGDataProviderCreateWithData(NULL, rgb, (size_t)w * h * 3, print_provider_release);
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGImageRef img = CGImageCreate(w, h, 8, 24, w * 3, cs, kCGImageAlphaNone, dp, NULL,
                                   false, kCGRenderingIntentDefault);
    NSImage *image = nil;
    if (img) {
        NSBitmapImageRep *rep = [[NSBitmapImageRep alloc] initWithCGImage:img];
        image = [[NSImage alloc] initWithSize:NSMakeSize(w * 72.0 / dpi, h * 72.0 / dpi)];
        [image addRepresentation:rep];
        CGImageRelease(img);
    } else {
        free(rgb);
    }
    if (dp) CGDataProviderRelease(dp);
    if (cs) CGColorSpaceRelease(cs);
    return image;
}

/* The job's pages as one tall flipped view, a sheet to a page: the print
 * operation paginates it by rectForPage:. */
@interface HWHPrintPagesView : NSView
@property (copy) NSArray<NSImage *> *images;
@property NSSize pageSize;          /* in points */
@end

@implementation HWHPrintPagesView
- (BOOL)isFlipped { return YES; }   /* page 1 is the top of the view */
- (BOOL)knowsPageRange:(NSRangePointer)range {
    range->location = 1;
    range->length = (NSUInteger)self.images.count;
    return YES;
}
- (NSRect)rectForPage:(NSInteger)page {
    return NSMakeRect(0, (CGFloat)(page - 1) * self.pageSize.height, self.pageSize.width, self.pageSize.height);
}
- (void)drawRect:(NSRect)rect {
    NSInteger page = (NSInteger)floor(rect.origin.y / self.pageSize.height) + 1;
    if (page < 1 || page > (NSInteger)self.images.count) return;
    /* the view is y-down: the image must be told, or it prints upside down */
    [self.images[(NSUInteger)(page - 1)] drawInRect:[self rectForPage:page]
                                            fromRect:NSZeroRect
                                           operation:NSCompositingOperationCopy
                                            fraction:1.0
                                      respectFlipped:YES
                                               hints:nil];
}
@end

static void print_info_set_page(NSPrintInfo *info) {
    /* the page the engine lays out for: Letter, at scale, from the corner of
     * the printable area — as a Windows printer DC has its origin */
    info.paperSize = NSMakeSize(kPrintPaperW, kPrintPaperH);
    info.topMargin = info.bottomMargin = 0;
    info.leftMargin = info.rightMargin = 0;
    info.scalingFactor = 1.0;
    info.horizontallyCentered = NO;
    info.verticallyCentered = NO;
}

static void panel_test_close(void) {
    /* the harness's way out of a modal panel: the close button (Cancel), and
     * the modal session if the window's own close did not end it */
    NSWindow *k = NSApp.keyWindow;
    if (k) [k performClose:nil];
    if (NSApp.modalWindow) [NSApp stopModalWithCode:NSModalResponseCancel];
}

int hwh_app_print_dialog(int setup, char *device, int device_sz, int *from, int *to, int *copies) {
    @autoreleasepool {
        ensure_app();
        NSPrintInfo *info = [NSPrintInfo sharedPrintInfo];
        print_info_set_page(info);
        const char *test = getenv("RECOMP_PANEL_TEST");
        if (test && *test) {
            /* a driven run: the app does not come forward, and the panel
             * closes itself after <ms> so the run ends without a hand; the
             * modal loop serves timers in its own mode only, so the timer
             * goes into both */
            NSTimer *t = [NSTimer timerWithTimeInterval:atol(test) / 1000.0 repeats:NO
                                                  block:^(NSTimer *timer) { (void)timer; panel_test_close(); }];
            [[NSRunLoop currentRunLoop] addTimer:t forMode:NSDefaultRunLoopMode];
            [[NSRunLoop currentRunLoop] addTimer:t forMode:NSModalPanelRunLoopMode];
        } else {
            [NSApp activateIgnoringOtherApps:YES];
        }
        NSInteger r;
        if (setup) {
            r = [[NSPageLayout pageLayout] runModalWithPrintInfo:info];
        } else {
            NSPrintPanel *panel = [NSPrintPanel printPanel];
            panel.options = NSPrintPanelShowsCopies | NSPrintPanelShowsPageRange | NSPrintPanelShowsPaperSize |
                             NSPrintPanelShowsOrientation | NSPrintPanelShowsScaling | NSPrintPanelShowsPreview;
            r = [panel runModalWithPrintInfo:info];
        }
        if (r != NSModalResponseOK) return 0;
        NSString *name = info.printer.name;
        if (device && device_sz > 0) snprintf(device, (size_t)device_sz, "%s", name ? name.UTF8String ?: "" : "");
        NSNumber *asked = info.dictionary[NSPrintCopies];
        if (copies) *copies = asked.intValue > 0 ? asked.intValue : 1;
        (void)from; (void)to;   /* the page range stays what the engine asked for */
        return 1;
    }
}

/* RECOMP_PANEL_TEST=<ms> with RECOMP_PANEL_KIND=print|setup opens one of
 * the native dialogs a second after the app comes up and lets it close
 * itself: the panels the guest's PrintDlg reaches, on a driven window. */
static void panel_test_pump(void) {
    const char *ms = getenv("RECOMP_PANEL_TEST");
    if (!ms || !*ms) return;
    static int done;
    static double t0;
    if (!t0) t0 = [NSDate timeIntervalSinceReferenceDate];
    if (done || [NSDate timeIntervalSinceReferenceDate] - t0 < 1.2) return;
    done = 1;
    const char *kind = getenv("RECOMP_PANEL_KIND");
    int setup = kind && !strcmp(kind, "setup");
    char dev[128] = "";
    int from = 1, to = 1, copies = 1;
    int ok = hwh_app_print_dialog(setup, dev, sizeof dev, &from, &to, &copies);
    fprintf(stderr, "[app] panel test: %s -> %s\n", setup ? "Print Setup" : "Print",
            ok ? "OK" : "cancelled");
}

/* the pages as PNG files, page-1.png onward; how many were written */
static int print_pages_write(const char *dir, const uint8_t * const *pages, int n, int w, int h,
                             const uint8_t *pal) {
    NSString *path = [NSString stringWithUTF8String:dir].stringByExpandingTildeInPath;
    NSError *err = nil;
    if (![NSFileManager.defaultManager createDirectoryAtPath:path withIntermediateDirectories:YES
                                                 attributes:nil error:&err]) {
        fprintf(stderr, "[app] print: cannot make %s (%s)\n", dir, err.localizedDescription.UTF8String ?: "?");
        return 0;
    }
    int written = 0;
    for (int i = 0; i < n; i++) {
        uint8_t *rgb = print_page_rgb(pages[i], pal, w, h);
        if (!rgb) break;
        char file[1024];
        snprintf(file, sizeof file, "%s/page-%d.png", path.fileSystemRepresentation, i + 1);
        if (hwh_write_png(file, rgb, w, h) == 0) written++;
        free(rgb);
    }
    return written;
}

int hwh_app_print_pages(const char *title, const uint8_t * const *pages, int n, int w, int h,
                        int dpi, const uint8_t *pal_bgra) {
    @autoreleasepool {
        const char *dir = getenv("RECOMP_PRINT_DIR");
        if (dir && *dir) {
            int written = print_pages_write(dir, pages, n, w, h, pal_bgra);
            fprintf(stderr, "[app] print: %d of %d pages (%dx%d at %d dpi) written to %s\n",
                    written, n, w, h, dpi, dir);
        }
        /* The harness's route: RECOMP_PRINT_PRINTER names the queue the job
         * goes to, and a background run then sends it there instead of only
         * logging it. The default printer is never touched. */
        NSPrinter *printer = nil;
        const char *queue = getenv("RECOMP_PRINT_PRINTER");
        if (queue && *queue) printer = [NSPrinter printerWithName:[NSString stringWithUTF8String:queue]];
        if (g_background() && !printer) {
            fprintf(stderr, "[app] background run: job \"%s\", %d pages, not sent to a printer\n",
                    title && *title ? title : "", n);
            return 0;
        }
        ensure_app();
        NSMutableArray<NSImage *> *images = [NSMutableArray arrayWithCapacity:(NSUInteger)n];
        for (int i = 0; i < n; i++) {
            NSImage *image = print_page_image(pages[i], pal_bgra, w, h, dpi);
            if (image) [images addObject:image];
        }
        if (!images.count) return -1;
        HWHPrintPagesView *view = [[HWHPrintPagesView alloc] initWithFrame:NSZeroRect];
        view.images = images;
        view.pageSize = NSMakeSize(w * 72.0 / dpi, h * 72.0 / dpi);
        [view setFrameSize:NSMakeSize(view.pageSize.width, view.pageSize.height * (CGFloat)images.count)];
        NSPrintInfo *info = [NSPrintInfo sharedPrintInfo];
        if (printer) info.printer = printer;
        NSPrintOperation *op = [NSPrintOperation printOperationWithView:view printInfo:info];
        op.showsPrintPanel = NO;             /* the Print dialog already asked */
        op.showsProgressPanel = printer ? NO : YES;   /* nothing on the screen from a scripted run */
        op.jobTitle = title && *title ? [NSString stringWithUTF8String:title] : @"Hollywood High";
        if (!g_background()) [NSApp activateIgnoringOtherApps:YES];
        BOOL ok = [op runOperation];
        fprintf(stderr, "[app] print: job \"%s\", %lu pages -> %s\n", op.jobTitle.UTF8String ?: "",
                (unsigned long)images.count, ok ? "sent" : "failed");
        return ok ? 0 : -1;
    }
}
