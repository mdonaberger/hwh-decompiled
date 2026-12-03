/* launcher.mm — R-09 Modern Launcher & TTS voice router settings, R-10 Mod Manager.
 *
 * Settings live in <support>/settings.json (NSJSONSerialization) and replace the
 * environment-variable knobs: hwh_settings_apply_at_boot() runs before the engine
 * reads a single getenv() and maps them onto RECOMP_VOLUME, RECOMP_SKIP_LOGO,
 * HWH_PACING_LUT / HWH_CAPTION_LUT, RECOMP_CAPTURE, HWH_TTS_ROUTER/CONFIG/MOOD
 * and HWH_MODS_ENABLED (an explicitly-set variable still wins);
 * hwh_settings_apply_av() pushes the presenter (R-08) and audio-DSP configs once
 * Metal is up. A play's own settings ("plays", by file name) come into force at
 * the engine's play-open title stamp: hwh_play_settings_begin() sets its pacing
 * (a caption schedule for the engine here, a durations table for a session — the
 * protocol's lut= line) and its frame capture, and puts its pack first in the
 * mod layers; hwh_play_settings_end() restores the defaults.
 *
 * Windows:
 *   Launcher       play library (recent + sample + game-folder plays, and the plays
 *                  installed play packs ship), quick actions (Unlock Hollywood,
 *                  Asset Explorer, Analyze, Mod Manager, TTS Voices, A/V, Export
 *                  Video, About), graphics/audio/pacing presets, mod profiles,
 *                  window scale & fullscreen, and per-play pacing & capture.
 *   TTS Voices     the 20 SoftVoice personalities → provider / voice / endpoint /
 *                  mood prompts (a route's other keys, as sv, are kept); API keys
 *                  into the Keychain (tts-router --set-key); writes tts-router.json.
 *   Mod Manager    install .hwhmod (a bundle's mods install beside it), enable/
 *                  disable, drag or ▲▼ to order, dependency & conflict report with
 *                  the rows marked, cover art, Apply & Reload, hot reload while a
 *                  mod's files change, new mod from Asset Explorer edits, export
 *                  play + mods as one bundle.
 */
#import <AppKit/AppKit.h>
#import <ImageIO/ImageIO.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#include <mach-o/dyld.h>

#include "app_shell.h"
#include "play_analyzer.h"
#include "asset_explorer.h"
#include "video_export.h"
#include "../present/metal_present.h"
#include "../hal/audio_dsp.h"
#include "../hal/mods.h"
#include "../hal/rf_assets.h"

#include <algorithm>
#include <cstring>
#include <dirent.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>
#include <stdio.h>
#include <CoreServices/CoreServices.h>
#include <dispatch/dispatch.h>
extern "C" void hwh_svtts_set_pacing(const char *schedule_tsv, const char *durations_json);   /* svtts_mac.c */

namespace {

static NSString *g_support_dir;

static NSString *support_dir(void) {
    if (g_support_dir) return g_support_dir;
    NSFileManager *fm = [NSFileManager defaultManager];
    NSString *base = [fm URLsForDirectory:NSApplicationSupportDirectory inDomains:NSUserDomainMask].firstObject.path;
    const char *env = getenv("HWH_ROOT_DIR");
    g_support_dir = (env && *env) ? [NSString stringWithUTF8String:env] : [base stringByAppendingPathComponent:@"Hollywood High"];
    [fm createDirectoryAtPath:g_support_dir withIntermediateDirectories:YES attributes:nil error:nil];
    return g_support_dir;
}

static NSString *settings_path(void) { return [support_dir() stringByAppendingPathComponent:@"settings.json"]; }

static NSMutableDictionary *g_settings;
static NSMutableDictionary *load_settings(void) {
    if (g_settings) return g_settings;
    NSData *d = [NSData dataWithContentsOfFile:settings_path()];
    id obj = d ? [NSJSONSerialization JSONObjectWithData:d options:NSJSONReadingMutableContainers error:nil] : nil;
    g_settings = [obj isKindOfClass:[NSMutableDictionary class]] ? obj : [NSMutableDictionary dictionary];
    return g_settings;
}
static void save_settings(void) {
    NSData *d = [NSJSONSerialization dataWithJSONObject:load_settings() options:NSJSONWritingPrettyPrinted error:nil];
    [d writeToFile:settings_path() atomically:YES];
}
static NSMutableDictionary *settings_section(NSString *key) {
    NSMutableDictionary *s = load_settings()[key];
    if (![s isKindOfClass:[NSMutableDictionary class]]) {
        s = [NSMutableDictionary dictionary];
        load_settings()[key] = s;
    }
    return s;
}

/* ── the image decoder mods.c uses for .png overrides ── */
static int png_decode_rgba(const char *path, uint8_t **rgba, int *w, int *h) {
    NSURL *url = [NSURL fileURLWithPath:[NSString stringWithUTF8String:path]];
    CGImageSourceRef src = CGImageSourceCreateWithURL((__bridge CFURLRef)url, NULL);
    if (!src) return -1;
    CGImageRef cg = CGImageSourceCreateImageAtIndex(src, 0, NULL);
    CFRelease(src);
    if (!cg) return -1;
    *w = (int)CGImageGetWidth(cg);
    *h = (int)CGImageGetHeight(cg);
    *rgba = (uint8_t *)calloc((size_t)*w * (size_t)*h, 4);
    if (!*rgba) { CGImageRelease(cg); return -1; }
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(*rgba, (size_t)*w, (size_t)*h, 8, (size_t)*w * 4, cs,
                                             kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big);
    CGContextDrawImage(ctx, CGRectMake(0, 0, *w, *h), cg);
    CGContextRelease(ctx);
    CGColorSpaceRelease(cs);
    CGImageRelease(cg);
    return 0;
}
static int mod_audio_decode(const char *path, void *out) { return hwh_decode_any_audio(path, (hwh_snd_t *)out); }
static void ensure_mod_decoder(void) {
    hwh_mods_set_image_decoder(png_decode_rgba);
    hwh_mods_set_audio_decoder(mod_audio_decode);
}

static BOOL file_exists(NSString *p) {
    struct stat st;
    return stat(p.fileSystemRepresentation, &st) == 0 && S_ISREG(st.st_mode);
}

static BOOL write_bytes(NSString *path, const uint8_t *bytes, uint32_t len) {
    return [[NSData dataWithBytes:bytes length:len] writeToFile:path atomically:YES];
}

static NSArray<NSString *> *list_dir(NSString *dir, NSString *ext) {
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    DIR *d = opendir(dir.fileSystemRepresentation);
    if (!d) return out;
    struct dirent *de;
    while ((de = readdir(d)) != NULL) {
        NSString *n = [NSString stringWithUTF8String:de->d_name];
        if ([n.pathExtension caseInsensitiveCompare:ext] == NSOrderedSame) [out addObject:[dir stringByAppendingPathComponent:n]];
    }
    closedir(d);
    [out sortUsingSelector:@selector(localizedCaseInsensitiveCompare:)];
    return out;
}

static NSArray<NSArray *> *column_specs(NSArray<NSArray *> *specs) {
    /* the literal arrays carry NSNumber widths so the compiler boxes them once */
    return specs;
}

/* ── present / audio configs from settings ── */
static hwh_present_config_t present_from_settings(void) {
    hwh_present_config_t p;
    hwh_present_default_config(&p);
    NSDictionary *d = settings_section(@"present");
    p.scaler = [d[@"scaler"] intValue];
    p.display_shader = [d[@"shader"] intValue];
    p.interp_mode = [d[@"interp"] intValue];
    p.target_fps = [d[@"fps"] intValue] ?: 30;
    p.integer_lock = [d[@"int_lock"] boolValue];
    p.aspect_mode = [d[@"aspect"] intValue];
    p.scanline_strength = d[@"scanline"] ? [d[@"scanline"] floatValue] : 0.35f;
    p.bloom_strength = d[@"bloom"] ? [d[@"bloom"] floatValue] : 0.20f;
    p.overscan = [d[@"overscan"] floatValue];
    return p;
}

static hwh_audio_dsp_config_t audio_from_settings(void) {
    hwh_audio_dsp_config_t a;
    hwh_audio_dsp_default_config(&a);
    NSDictionary *d = settings_section(@"audio");
    /* the settings file is authoritative: absent keys mean authentic defaults */
    a.enabled = d[@"enabled"] ? [d[@"enabled"] boolValue] : 1;
    a.target_rate = [d[@"rate"] intValue] ?: 48000;
    a.dc_remove = d[@"dc"] ? [d[@"dc"] boolValue] : 1;
    a.declick = d[@"declick"] ? [d[@"declick"] boolValue] : 1;
    a.warmth_eq = d[@"eq"] ? [d[@"eq"] boolValue] : 1;
    a.room_ambience = d[@"room"] ? [d[@"room"] boolValue] : 1;
    a.room_mix = d[@"room_mix"] ? [d[@"room_mix"] floatValue] : 0.12f;
    a.speech_enhance = [d[@"speech_enhance"] boolValue];
    a.master_volume = d[@"volume"] ? [d[@"volume"] floatValue] : 1.0f;
    return a;
}

static void write_present(const hwh_present_config_t *p) {
    NSMutableDictionary *d = settings_section(@"present");
    d[@"scaler"] = @(p->scaler);
    d[@"shader"] = @(p->display_shader);
    d[@"interp"] = @(p->interp_mode);
    d[@"fps"] = @(p->target_fps);
    d[@"int_lock"] = @(p->integer_lock);
    d[@"aspect"] = @(p->aspect_mode);
    d[@"scanline"] = @(p->scanline_strength);
    d[@"bloom"] = @(p->bloom_strength);
    d[@"overscan"] = @(p->overscan);
    save_settings();
}

static void write_audio(const hwh_audio_dsp_config_t *a) {
    NSMutableDictionary *d = settings_section(@"audio");
    d[@"enabled"] = @(a->enabled);
    d[@"rate"] = @(a->target_rate);
    d[@"dc"] = @(a->dc_remove);
    d[@"declick"] = @(a->declick);
    d[@"eq"] = @(a->warmth_eq);
    d[@"room"] = @(a->room_ambience);
    d[@"room_mix"] = @(a->room_mix);
    d[@"speech_enhance"] = @(a->speech_enhance);
    d[@"volume"] = @(a->master_volume);
    save_settings();
}

/* ── the play library ── */
struct PlayEntry { NSString *path; NSString *name; NSString *where; NSString *pack; };
static std::vector<PlayEntry> g_plays;

static void add_play(NSString *path, NSString *where, NSString *pack = nil) {
    if (!file_exists(path)) return;
    for (const auto &p : g_plays) if ([p.path isEqualToString:path]) return;
    PlayEntry e;
    e.path = path;
    e.name = path.lastPathComponent.stringByDeletingPathExtension;
    e.where = where;
    e.pack = pack;
    g_plays.push_back(e);
}

/* the staged game folder the engine resolves bare play names from (kernel16_mac.c HWH_GAME_DIR) */
static NSString *game_dir(void) {
    static const char *roots[] = { "work/hostbuild/game", "../work/hostbuild/game", "game", NULL };
    for (int i = 0; roots[i]; i++) {
        struct stat st;
        if (stat(roots[i], &st) == 0 && S_ISDIR(st.st_mode)) return [NSString stringWithUTF8String:roots[i]];
    }
    return nil;
}

/* ── folders ── */
static NSArray<NSString *> *subdirs_of(NSString *dir) {
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    DIR *d = opendir(dir.fileSystemRepresentation);
    if (!d) return out;
    struct dirent *de;
    while ((de = readdir(d)) != NULL) {
        NSString *n = [NSString stringWithUTF8String:de->d_name];
        if (!n.length || [n hasPrefix:@"."]) continue;
        NSString *p = [dir stringByAppendingPathComponent:n];
        struct stat st;
        if (stat(p.fileSystemRepresentation, &st) == 0 && S_ISDIR(st.st_mode)) [out addObject:p];
    }
    closedir(d);
    [out sortUsingSelector:@selector(localizedCaseInsensitiveCompare:)];
    return out;
}
static void find_named(NSString *dir, NSString *leaf, int depth, NSMutableArray<NSString *> *out) {
    for (NSString *p in subdirs_of(dir)) {
        NSString *here = [p stringByAppendingPathComponent:leaf];
        if (file_exists(here)) [out addObject:here];
        if (depth > 0) find_named(p, leaf, depth - 1, out);
    }
}
/* the mods folders: the user's (Application Support) first, then the repo's */
static NSString *user_mods_dir(void) {
    NSString *d = [support_dir() stringByAppendingPathComponent:@"mods"];
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil];
    return d;
}
static NSArray<NSString *> *mod_dirs(void) {
    NSMutableArray *out = [NSMutableArray arrayWithObject:user_mods_dir()];
    struct stat st;
    NSString *repo = @"mods";
    if (stat(repo.fileSystemRepresentation, &st) == 0 && S_ISDIR(st.st_mode) &&
        ![repo.stringByStandardizingPath isEqualToString:user_mods_dir().stringByStandardizingPath]) [out addObject:repo];
    return out;
}
/* the installed mods' folders, by id */
static NSDictionary<NSString *, NSString *> *mod_dirs_by_id(void) {
    NSMutableDictionary *out = [NSMutableDictionary dictionary];
    for (NSString *root in mod_dirs())
        for (NSString *d in subdirs_of(root)) {
            hwh_mod_t m;
            if (hwh_mod_parse_manifest(d.fileSystemRepresentation, &m) == 0) out[[NSString stringWithUTF8String:m.id]] = d;
        }
    return out;
}

/* ── per-play pacing tables (R-09) ──
 * The SoftVoice engine in this process paces a play by a caption schedule,
 * recomp/pacing/<play>.caption_schedule.tsv; a session (sv-session, tts-router)
 * by a durations table from the Mac master's capture — a durations.json in a
 * golden session folder named for the play. Both are found by play name. */
static NSString *pacing_tsv_for(NSString *play) {
    NSString *p = [NSString stringWithFormat:@"recomp/pacing/%@.caption_schedule.tsv", play.lowercaseString];
    return file_exists(p) ? p : nil;
}
static NSString *pacing_json_for(NSString *play) {
    static NSArray<NSString *> *tables;
    if (!tables) {
        NSMutableArray *m = [NSMutableArray array];
        find_named(@"golden/macos9/sessions", @"durations.json", 3, m);
        tables = m;
    }
    NSString *want = play.lowercaseString;
    /* a folder named exactly for the play; else the shortest folder name that contains it */
    for (NSString *t in tables)
        if ([t.stringByDeletingLastPathComponent.lastPathComponent.lowercaseString isEqualToString:want] && ![t containsString:@"recomp"]) return t;
    NSString *best = nil;
    NSUInteger bestLen = 0;
    for (NSString *t in tables) {
        NSString *dir = t.stringByDeletingLastPathComponent.lastPathComponent.lowercaseString;
        if (![dir containsString:want] || [dir containsString:@"recomp"]) continue;
        if (!best || dir.length < bestLen) { best = t; bestLen = dir.length; }
    }
    return best;
}

/* the user's TTS routes: the TTS Voices window's file */
static NSString *tts_config_path(void) {
    NSString *saved = settings_section(@"tts")[@"config"];
    return ([saved isKindOfClass:[NSString class]] && saved.length) ? saved : [support_dir() stringByAppendingPathComponent:@"tts-router.json"];
}

static void refresh_plays(void) {
    g_plays.clear();
    NSArray *recent = load_settings()[@"recent_plays"];
    if ([recent isKindOfClass:[NSArray class]])
        for (NSString *p in recent) if ([p isKindOfClass:[NSString class]]) add_play(p, @"recent");
    NSString *gd = game_dir();
    if (gd) for (NSString *p in list_dir(gd, @"hhi")) add_play(p, @"game folder");
    for (NSString *p in list_dir(@"example hhi", @"hhi")) add_play(p, @"samples");
    for (NSString *p in list_dir(@".", @"hhi")) add_play(p, @"samples");
    /* the plays the installed play packs ship: listed with their pack, launched with it leading */
    for (NSString *root in mod_dirs())
        for (NSString *d in subdirs_of(root)) {
            hwh_mod_t m;
            if (hwh_mod_parse_manifest(d.fileSystemRepresentation, &m) != 0 || !m.nplays) continue;
            NSString *id = [NSString stringWithUTF8String:m.id];
            for (NSString *sub in @[@"", @"plays"]) {
                NSString *pd = sub.length ? [d stringByAppendingPathComponent:sub] : d;
                for (NSString *p in list_dir(pd, @"hhi")) add_play(p, [NSString stringWithFormat:@"pack %@", id], id);
            }
        }
}

static NSArray<NSString *> *enabled_mod_ids(void) {
    NSArray *mods = load_settings()[@"mods"];
    return [mods isKindOfClass:[NSArray class]] ? mods : @[];
}

/* the engine's sidecar lives beside the executable */
static NSString *executable_path(const char *leaf) {
    char exe[1024];
    uint32_t size = sizeof exe;
    if (_NSGetExecutablePath(exe, &size) != 0) return nil;
    if (leaf) {
        char *slash = strrchr(exe, '/');
        if (slash) snprintf(slash + 1, sizeof exe - (size_t)(slash + 1 - exe), "%s", leaf);
    }
    return [NSString stringWithUTF8String:exe];
}

static const char *const kPersonalities[20] = {
    "Male", "Female", "Large Male", "Child", "Giant Male", "Mellow Female", "Mellow Male", "Crisp Male",
    "The Fly", "Robotoid", "Martian", "Colossus", "Fast Fred", "Old Woman", "Munchkin", "Troll",
    "Nerd", "Milktoast", "Tipsy", "Choir Boy"
};

} /* namespace */

/* ══════════════════════════ extern "C": settings ══════════════════════════ */
extern "C" {

const char *hwh_user_support_dir(void) { return support_dir().UTF8String; }

/* An explicitly-set variable wins over the settings file. */
static void setenv_if_absent(const char *name, const char *value) {
    if (getenv(name)) return;
    setenv(name, value, 1);
}

void hwh_settings_apply_at_boot(void) {
    @autoreleasepool {
        NSDictionary *audio = settings_section(@"audio"), *pacing = settings_section(@"pacing"), *tts = settings_section(@"tts");
        if (audio[@"volume"]) {
            char v[32];
            snprintf(v, sizeof v, "%.3f", [audio[@"volume"] doubleValue]);
            setenv_if_absent("RECOMP_VOLUME", v);
        }
        if (pacing[@"skip_logo"] && [pacing[@"skip_logo"] boolValue]) setenv_if_absent("RECOMP_SKIP_LOGO", "1");
        NSString *lut = pacing[@"speech_pace_lut"];
        if ([lut isKindOfClass:[NSString class]] && lut.length) {
            NSString *abs = lut.isAbsolutePath ? lut : [NSString stringWithFormat:@"recomp/pacing/%@", lut];
            setenv_if_absent("HWH_PACING_LUT", abs.UTF8String);
            /* the SoftVoice session's own table for the same play, when a capture made one */
            NSString *js = pacing_json_for([lut lastPathComponent].stringByDeletingPathExtension);
            if (js) setenv_if_absent("HWH_CAPTION_LUT", js.UTF8String);
        }
        NSString *cap = pacing[@"capture_dir"];
        if ([cap isKindOfClass:[NSString class]] && cap.length) setenv_if_absent("RECOMP_CAPTURE", cap.UTF8String);
        if (tts[@"router"] && [tts[@"router"] boolValue]) setenv_if_absent("HWH_TTS_ROUTER", "1");
        NSString *cfg = tts[@"config"];
        if ([cfg isKindOfClass:[NSString class]] && cfg.length) setenv_if_absent("HWH_TTS_CONFIG", cfg.UTF8String);
        if (tts[@"mood"] && [tts[@"mood"] intValue] > 0) {
            char m[16];
            snprintf(m, sizeof m, "%d", [tts[@"mood"] intValue]);
            setenv_if_absent("HWH_TTS_MOOD", m);
        }
        NSArray *mods = enabled_mod_ids();
        if (mods.count) setenv_if_absent("HWH_MODS_ENABLED", [mods componentsJoinedByString:@","].UTF8String);
        /* the user's mods folder is scanned beside the repo's */
        setenv_if_absent("HWH_MODS_DIR", [support_dir() stringByAppendingPathComponent:@"mods"].UTF8String);
    }
}

/* ── R-10: what a mod declares beyond resources — a presentation preset
 * (category 13), a cursor pack and the app icon (10), voice routes (7) — is
 * applied after every apply, the enabled mods in priority order. ── */
static int enum_by_name(const char *name, const char *const *names, int count, int dflt) {
    if (!name || !*name) return dflt;
    for (int i = 0; i < count; i++) if (!strcasecmp(name, names[i])) return i;
    return dflt;
}
static NSDictionary *read_json(NSString *path) {
    NSData *d = [NSData dataWithContentsOfFile:path];
    id obj = d ? [NSJSONSerialization JSONObjectWithData:d options:NSJSONReadingMutableContainers error:nil] : nil;
    return [obj isKindOfClass:[NSDictionary class]] ? obj : nil;
}
void hwh_mods_apply_declarations(void) {
    @autoreleasepool {
        NSDictionary *dirs = mod_dirs_by_id();
        NSArray *enabled = enabled_mod_ids();
        NSString *icon = nil;
        BOOL have_present = NO;
        NSMutableDictionary *routes = [NSMutableDictionary dictionary];
        /* voice routes: the lower a mod's priority, the earlier its routes are laid down */
        for (NSString *id in enabled.reverseObjectEnumerator) {
            NSDictionary *r = dirs[id] ? read_json([dirs[id] stringByAppendingPathComponent:@"tts-routes.json"]) : nil;
            if ([r[@"voices"] isKindOfClass:[NSDictionary class]]) [routes addEntriesFromDictionary:r[@"voices"]];
        }
        hwh_app_clear_cursor_images();
        for (NSString *id in enabled) {                  /* first = highest priority */
            hwh_mod_t m;
            NSString *mdir = dirs[id];
            if (!mdir || hwh_mod_parse_manifest(mdir.fileSystemRepresentation, &m) != 0) continue;
            if (!have_present && m.has_present) {
                static const char *const scalers[] = { "nearest", "bilinear", "bicubic", "lanczos", "sharp_bilinear", "scale2x", "hqx", "xbrz", "metalfx" };
                static const char *const shaders[] = { "none", "crt_aperture", "crt_shadow", "lcd_subpixel" };
                static const char *const interps[] = { "off", "blend", "optical_flow" };
                hwh_present_config_t p;
                hwh_present_default_config(&p);
                p.scaler = enum_by_name(m.present_scaler, scalers, 9, p.scaler);
                p.display_shader = enum_by_name(m.present_shader, shaders, 4, p.display_shader);
                p.interp_mode = enum_by_name(m.present_interp, interps, 3, p.interp_mode);
                p.target_fps = m.present_fps > 0 ? m.present_fps : p.target_fps;
                hwh_metal_set_config(&p);
                have_present = YES;
            }
            for (int c = 0; c < m.ncursors; c++) {
                const char *k = m.cursors[c].kind;
                int kind = !strcmp(k, "arrow") ? HWH_CURSOR_ARROW : !strcmp(k, "ibeam") ? HWH_CURSOR_IBEAM :
                           !strcmp(k, "cross") ? HWH_CURSOR_CROSS : !strcmp(k, "wait") ? HWH_CURSOR_WAIT : -1;
                if (kind >= 0)
                    hwh_app_set_cursor_image(kind, [dirs[id] stringByAppendingPathComponent:[NSString stringWithUTF8String:m.cursors[c].file]].UTF8String,
                                             m.cursors[c].hot_x, m.cursors[c].hot_y);
            }
            if (!icon && m.app_icon[0]) icon = [dirs[id] stringByAppendingPathComponent:[NSString stringWithUTF8String:m.app_icon]];
        }
        if (!have_present) {
            hwh_present_config_t p = present_from_settings();
            hwh_metal_set_config(&p);
        }
        hwh_app_set_icon_png(icon.UTF8String);
        /* the user's own routes win, slot by slot; a session reads the merged file */
        NSString *user = tts_config_path();
        NSDictionary *mine = read_json(user);
        if (routes.count) {
            if ([mine[@"voices"] isKindOfClass:[NSDictionary class]]) [routes addEntriesFromDictionary:mine[@"voices"]];
            NSMutableDictionary *cfg = [mine mutableCopy] ?: [NSMutableDictionary dictionary];
            cfg[@"voices"] = routes;
            NSString *merged = [support_dir() stringByAppendingPathComponent:@"tts-router.merged.json"];
            [[NSJSONSerialization dataWithJSONObject:cfg options:NSJSONWritingPrettyPrinted error:nil] writeToFile:merged atomically:YES];
            setenv("HWH_TTS_CONFIG", merged.UTF8String, 1);
        } else if (mine) {
            setenv("HWH_TTS_CONFIG", user.UTF8String, 1);
        }
    }
}

/* The enabled mods applied, an optional pack first: the active play's own
 * (R-10's top layer). Recomposes and remounts; the saved order is not changed. */
static NSString *g_leading_pack;
static void apply_mods(NSString *leading) {
    NSMutableArray *ids = [enabled_mod_ids() mutableCopy] ?: [NSMutableArray array];
    if (leading) {
        [ids removeObject:leading];
        [ids insertObject:leading atIndex:0];
    }
    setenv("HWH_MODS_DIR", user_mods_dir().UTF8String, 1);
    setenv("HWH_MODS_ENABLED", [ids componentsJoinedByString:@","].UTF8String, 1);
    hwh_mods_boot();
    hwh_mods_apply_declarations();
    g_leading_pack = leading;
}

/* R-09: the engine's frame title stamps a play's opening (user16_mac.c
 * USER_SETWINDOWTEXT) — the moment the play's own settings come into force:
 * its pacing and its frame capture, and its pack leading the layers. The
 * settings live in settings.json's "plays", keyed by the play's file name. */
void hwh_play_settings_begin(const char *play_name) {
    @autoreleasepool {
        NSString *leaf = [NSString stringWithUTF8String:play_name].uppercaseString;
        NSString *stem = leaf.stringByDeletingPathExtension;
        NSDictionary *pp = settings_section(@"plays")[leaf];
        if (![pp isKindOfClass:[NSDictionary class]]) pp = @{};
        const char *tsv = NULL, *json = NULL;
        if ([pp[@"pacing"] isEqualToString:@"table"]) {
            tsv = pacing_tsv_for(stem).UTF8String ?: "";
            json = pacing_json_for(stem).UTF8String ?: "";
        } else if ([pp[@"pacing"] isEqualToString:@"own"]) {
            tsv = json = "";
        }
        hwh_svtts_set_pacing(tsv, json);
        NSString *cap = [pp[@"capture_dir"] isKindOfClass:[NSString class]] ? pp[@"capture_dir"] : nil;
        hwh_capture_set_dir(cap.UTF8String);
        /* a play a pack ships runs with its pack leading the layers */
        NSString *pack = nil;
        hwh_mod_t pm;
        for (NSString *root in mod_dirs())
            if (hwh_mod_find_play(root.fileSystemRepresentation, leaf.UTF8String, &pm) == 1) { pack = [NSString stringWithUTF8String:pm.id]; break; }
        if (pack && ![pack isEqualToString:g_leading_pack ?: @""]) apply_mods(pack);
        fprintf(stderr, "[play-settings] %s: pacing %s, capture %s%s\n", leaf.UTF8String,
                pp[@"pacing"] ? [pp[@"pacing"] UTF8String] : "default",
                cap ? (cap.length ? cap.UTF8String : "off") : "default", pack ? " — its pack leads the layers" : "");
    }
}

/* The frame window carries another title: the play is over, the defaults again */
void hwh_play_settings_end(void) {
    @autoreleasepool {
        hwh_svtts_set_pacing(NULL, NULL);
        hwh_capture_set_dir(NULL);
        if (g_leading_pack) apply_mods(nil);
        fprintf(stderr, "[play-settings] the play is over: the default settings again\n");
    }
}

void hwh_settings_apply_av(void) {
    @autoreleasepool {
        hwh_present_config_t p = present_from_settings();
        hwh_metal_set_config(&p);
        hwh_audio_dsp_config_t a = audio_from_settings();
        hwh_audio_dsp_set_config(&a);
        NSDictionary *win = settings_section(@"window");
        int scale = [win[@"scale"] intValue];
        if (scale > 1) hwh_app_set_window_scale(scale);
        if ([win[@"fullscreen"] boolValue]) hwh_app_toggle_fullscreen();
    }
}

} /* extern "C" */

/* ══════════════════════════ Launcher ══════════════════════════ */
@interface HWHLauncherController : NSObject <NSTableViewDataSource, NSTableViewDelegate>
@property (strong) NSWindow *window;
@property (strong) NSTableView *playTable;
@property (strong) NSPopUpButton *presetPopup;
@property (strong) NSPopUpButton *scalePopup;
@property (strong) NSPopUpButton *pacingPopup;
@property (strong) NSPopUpButton *profilePopup;
@property (strong) NSButton *fullscreenCheck;
@property (strong) NSButton *audioCheck;
@property (strong) NSButton *routerCheck;
@property (strong) NSButton *logoCheck;
@property (strong) NSSlider *volumeSlider;
@property (strong) NSPopUpButton *playPacingPopup;
@property (strong) NSPopUpButton *playCapturePopup;
@property (strong) NSTextField *perPlayLabel;
@property (strong) NSTextField *statusLabel;
@property (strong) NSTextField *playInfoLabel;
@end

static HWHLauncherController *g_launcher;

@implementation HWHLauncherController

- (NSButton *)button:(NSString *)title action:(SEL)action frame:(NSRect)r {
    NSButton *b = [[NSButton alloc] initWithFrame:r];
    b.title = title;
    b.bezelStyle = NSBezelStyleRounded;
    b.target = self;
    b.action = action;
    [b.cell setWraps:YES];
    return b;
}

- (NSPopUpButton *)popup:(NSString *)label items:(NSArray<NSString *> *)items y:(CGFloat)y width:(CGFloat)w {
    NSTextField *l = [NSTextField labelWithString:label];
    l.frame = NSMakeRect(712, y + 4, 110, 16);
    l.font = [NSFont systemFontOfSize:11];
    l.autoresizingMask = NSViewMinXMargin;
    [self.window.contentView addSubview:l];
    NSPopUpButton *p = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(826, y, w - 826 - 20, 24) pullsDown:NO];
    [p addItemsWithTitles:items];
    p.target = self;
    p.action = @selector(settingChanged:);
    p.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable;
    [self.window.contentView addSubview:p];
    return p;
}

- (NSButton *)check:(NSString *)title y:(CGFloat)y width:(CGFloat)w {
    NSButton *b = [[NSButton alloc] initWithFrame:NSMakeRect(826, y, w - 826 - 20, 20)];
    [b setButtonType:NSButtonTypeSwitch];
    b.title = title;
    b.target = self;
    b.action = @selector(settingChanged:);
    b.font = [NSFont systemFontOfSize:11];
    b.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable;
    [self.window.contentView addSubview:b];
    return b;
}

- (void)buildUI {
    const CGFloat W = 1100, H = 620;
    NSWindow *w = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable | NSWindowStyleMaskMiniaturizable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"Hollywood High — Launcher";
    w.releasedWhenClosed = NO;
    w.minSize = NSMakeSize(820, 520);
    self.window = w;
    NSView *cv = w.contentView;

    NSImageView *iv = [[NSImageView alloc] initWithFrame:NSMakeRect(20, H - 76, 56, 56)];
    iv.image = [NSApp applicationIconImage] ?: [NSImage imageNamed:NSImageNameApplicationIcon];
    [cv addSubview:iv];
    NSTextField *title = [NSTextField labelWithString:@"Hollywood High Recompilation"];
    title.frame = NSMakeRect(88, H - 56, 420, 26);
    title.font = [NSFont boldSystemFontOfSize:20];
    [cv addSubview:title];
    NSTextField *sub = [NSTextField labelWithString:@"Play library · presets · voices · mods — settings replace the environment variables."];
    sub.frame = NSMakeRect(88, H - 78, 640, 18);
    sub.font = [NSFont systemFontOfSize:11.5];
    sub.textColor = [NSColor secondaryLabelColor];
    [cv addSubview:sub];

    /* ── Play library (left) ── */
    NSTextField *pl = [NSTextField labelWithString:@"PLAY LIBRARY"];
    pl.frame = NSMakeRect(20, H - 108, 300, 16);
    pl.font = [NSFont boldSystemFontOfSize:11];
    [cv addSubview:pl];
    NSScrollView *sv = [[NSScrollView alloc] initWithFrame:NSMakeRect(20, 150, 420, H - 272)];
    sv.hasVerticalScroller = YES;
    sv.borderType = NSBezelBorder;
    sv.autoresizingMask = NSViewHeightSizable | NSViewWidthSizable;
    NSTableView *tv = [[NSTableView alloc] initWithFrame:sv.bounds];
    tv.usesAlternatingRowBackgroundColors = YES;
    tv.dataSource = self;
    tv.delegate = self;
    tv.columnAutoresizingStyle = NSTableViewUniformColumnAutoresizingStyle;
    NSTableColumn *cName = [[NSTableColumn alloc] initWithIdentifier:@"name"];
    cName.title = @"Play";
    cName.width = 230;
    NSTableColumn *cWhere = [[NSTableColumn alloc] initWithIdentifier:@"where"];
    cWhere.title = @"Location";
    cWhere.width = 160;
    [tv addTableColumn:cName];
    [tv addTableColumn:cWhere];
    sv.documentView = tv;
    [cv addSubview:sv];
    self.playTable = tv;

    NSButton *add = [self button:@"Add Play…" action:@selector(addPlay:) frame:NSMakeRect(20, 112, 104, 28)];
    NSButton *rm = [self button:@"Remove" action:@selector(removePlay:) frame:NSMakeRect(130, 112, 86, 28)];
    NSButton *an = [self button:@"Analyze" action:@selector(analyzePlay:) frame:NSMakeRect(222, 112, 90, 28)];
    NSButton *launch = [self button:@"▶  Launch Play" action:@selector(launchPlay:) frame:NSMakeRect(20, 68, 292, 36)];
    launch.font = [NSFont boldSystemFontOfSize:14];
    launch.keyEquivalent = @"\r";
    for (NSView *v in @[add, rm, an, launch]) {
        v.autoresizingMask = NSViewMaxXMargin | NSViewMaxYMargin;
        [cv addSubview:v];
    }
    self.playInfoLabel = [NSTextField wrappingLabelWithString:@"Select a play."];
    self.playInfoLabel.frame = NSMakeRect(320, 64, 120, 44);
    self.playInfoLabel.font = [NSFont systemFontOfSize:10.5];
    self.playInfoLabel.textColor = [NSColor secondaryLabelColor];
    [cv addSubview:self.playInfoLabel];

    /* ── Quick actions (middle) ── */
    NSTextField *qa = [NSTextField labelWithString:@"QUICK ACTIONS"];
    qa.frame = NSMakeRect(460, H - 108, 240, 16);
    qa.font = [NSFont boldSystemFontOfSize:11];
    [cv addSubview:qa];
    struct { NSString *title; SEL action; } acts[] = {
        { @"Unlock Hollywood…", @selector(unlock:) },     { @"Asset Explorer…", @selector(assetExplorer:) },
        { @"Mod Manager…", @selector(modManager:) },       { @"TTS Voices…", @selector(ttsVoices:) },
        { @"A/V Enhancements…", @selector(avSettings:) },  { @"Export Video…", @selector(videoExport:) },
        { @"Record Live Theater…", @selector(liveRec:) },  { @"About Hollywood High…", @selector(about:) },
    };
    for (int i = 0; i < 8; i++) {
        CGFloat x = 460 + (i % 2) * 122, y = H - 156 - (i / 2) * 44;
        NSButton *b = [self button:acts[i].title action:acts[i].action frame:NSMakeRect(x, y, 114, 36)];
        b.font = [NSFont systemFontOfSize:11.5];
        b.autoresizingMask = NSViewMinXMargin | NSViewMinYMargin;
        [cv addSubview:b];
    }
    self.statusLabel = [NSTextField wrappingLabelWithString:@"Ready."];
    self.statusLabel.frame = NSMakeRect(460, 60, 236, 120);
    self.statusLabel.font = [NSFont systemFontOfSize:11];
    self.statusLabel.textColor = [NSColor secondaryLabelColor];
    self.statusLabel.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable;
    [cv addSubview:self.statusLabel];

    /* ── Presets & settings (right) ── */
    NSTextField *ps = [NSTextField labelWithString:@"PRESETS & SETTINGS"];
    ps.frame = NSMakeRect(712, H - 108, 228, 16);
    ps.font = [NSFont boldSystemFontOfSize:11];
    ps.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable;
    [cv addSubview:ps];

    self.presetPopup = [self popup:@"Graphics preset:" items:@[
        @"Authentic (Nearest · 30 Hz)", @"Sharp 2x (Sharp Bilinear, locked)",
        @"Smooth 60 (xBRZ · flow 60 fps)", @"Retro Pixel Art (Scale2x · CRT grille)",
        @"Cinematic CRT (HQx · shadow mask)", @"Modern GPU (MetalFX · 120 fps)"] y:H - 142 width:W];
    self.scalePopup = [self popup:@"Window size:" items:@[@"1× (640×460)", @"2× (1280×920)", @"3× (1920×1380)", @"4× (2560×1840)"] y:H - 176 width:W];
    self.pacingPopup = [self popup:@"Speech pacing:" items:@[@"Engine's own pace", @"005", @"bioclass", @"demo", @"jjfood", @"philned"] y:H - 210 width:W];
    self.profilePopup = [self popup:@"Mod profile:" items:@[@"(none)"] y:H - 244 width:W];
    self.profilePopup.action = @selector(profileChanged:);

    self.fullscreenCheck = [self check:@"Fullscreen window" y:H - 272 width:W];
    self.audioCheck = [self check:@"Sound upscaling & DSP (48 kHz)" y:H - 296 width:W];
    self.routerCheck = [self check:@"Route voices through TTS engines" y:H - 320 width:W];
    self.logoCheck = [self check:@"Skip the intro logo movie" y:H - 344 width:W];

    NSTextField *vl = [NSTextField labelWithString:@"Master volume:"];
    vl.frame = NSMakeRect(712, H - 384, 110, 16);
    vl.font = [NSFont systemFontOfSize:11];
    vl.autoresizingMask = NSViewMinXMargin;
    [cv addSubview:vl];
    self.volumeSlider = [[NSSlider alloc] initWithFrame:NSMakeRect(826, H - 388, W - 826 - 20, 22)];
    self.volumeSlider.minValue = 0.0;
    self.volumeSlider.maxValue = 1.5;
    self.volumeSlider.target = self;
    self.volumeSlider.action = @selector(settingChanged:);
    self.volumeSlider.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable;
    [cv addSubview:self.volumeSlider];

    /* ── Per-play (the selected play): its pacing and capture, ahead of the defaults ── */
    NSTextField *ppl = [NSTextField labelWithString:@"PER-PLAY — THE SELECTED PLAY"];
    ppl.frame = NSMakeRect(712, H - 424, 300, 16);
    ppl.font = [NSFont boldSystemFontOfSize:11];
    ppl.autoresizingMask = NSViewMinXMargin;
    [cv addSubview:ppl];
    self.playPacingPopup = [self popup:@"Speech pacing:" items:@[@"Same as default", @"Engine's own pace", @"This play's recorded table"] y:H - 456 width:W];
    self.playPacingPopup.action = @selector(perPlayChanged:);
    self.playCapturePopup = [self popup:@"Frame capture:" items:@[@"Same as default", @"Off", @"Choose a folder…"] y:H - 490 width:W];
    self.playCapturePopup.action = @selector(perPlayChanged:);
    self.perPlayLabel = [NSTextField wrappingLabelWithString:@""];
    self.perPlayLabel.frame = NSMakeRect(712, 56, W - 712 - 20, H - 522 - 56);
    self.perPlayLabel.font = [NSFont systemFontOfSize:10.5];
    self.perPlayLabel.textColor = [NSColor secondaryLabelColor];
    self.perPlayLabel.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable | NSViewHeightSizable;
    [cv addSubview:self.perPlayLabel];

    NSButton *openFolder = [self button:@"Open settings & logs folder" action:@selector(openFolder:) frame:NSMakeRect(712, 20, W - 712 - 20, 28)];
    openFolder.font = [NSFont systemFontOfSize:11];
    openFolder.autoresizingMask = NSViewMinXMargin | NSViewMaxYMargin;
    [cv addSubview:openFolder];

    [self sync];
    [w center];
}

- (void)sync {
    refresh_plays();
    [self.playTable reloadData];
    hwh_present_config_t p;
    hwh_metal_get_config(&p);
    /* the preset popup shows the closest named preset, else the raw settings */
    NSInteger preset = -1;
    if (p.scaler == HWH_SCALE_NEAREST && p.display_shader == HWH_DISPLAY_NONE && p.interp_mode == HWH_INTERP_OFF) preset = 0;
    else if (p.scaler == HWH_SCALE_SHARP_BILINEAR && p.integer_lock && p.display_shader == HWH_DISPLAY_NONE) preset = 1;
    else if (p.scaler == HWH_SCALE_XBRZ && p.interp_mode == HWH_INTERP_OPTICAL_FLOW && p.target_fps == 60 && p.display_shader == HWH_DISPLAY_NONE) preset = 2;
    else if (p.scaler == HWH_SCALE_SCALE2X && p.display_shader == HWH_DISPLAY_CRT_APERTURE) preset = 3;
    else if (p.scaler == HWH_SCALE_HQX && p.display_shader == HWH_DISPLAY_CRT_SHADOW && p.target_fps == 60) preset = 4;
    else if (p.scaler == HWH_SCALE_METALFX && p.target_fps == 120 && p.display_shader == HWH_DISPLAY_LCD_SUBPIXEL) preset = 5;
    [self.presetPopup selectItemAtIndex:preset >= 0 ? preset : 0];
    [self.scalePopup selectItemAtIndex:([settings_section(@"window")[@"scale"] intValue] ?: 1) - 1];
    NSString *lut = settings_section(@"pacing")[@"speech_pace_lut"];
    [self.pacingPopup selectItemAtIndex:0];
    if ([lut isKindOfClass:[NSString class]] && [lut hasSuffix:@".caption_schedule.tsv"])
        [self.pacingPopup selectItemWithTitle:[[lut lastPathComponent] stringByDeletingPathExtension].stringByDeletingPathExtension];
    self.fullscreenCheck.state = [settings_section(@"window")[@"fullscreen"] boolValue] ? NSControlStateValueOn : NSControlStateValueOff;
    self.audioCheck.state = audio_from_settings().enabled ? NSControlStateValueOn : NSControlStateValueOff;
    self.routerCheck.state = [settings_section(@"tts")[@"router"] boolValue] ? NSControlStateValueOn : NSControlStateValueOff;
    self.logoCheck.state = [settings_section(@"pacing")[@"skip_logo"] boolValue] ? NSControlStateValueOn : NSControlStateValueOff;
    self.volumeSlider.doubleValue = audio_from_settings().master_volume;

    [self.profilePopup removeAllItems];
    [self.profilePopup addItemWithTitle:@"(none)"];
    NSDictionary *profiles = load_settings()[@"profiles"];
    if ([profiles isKindOfClass:[NSDictionary class]])
        for (NSString *k in [[profiles allKeys] sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)]) [self.profilePopup addItemWithTitle:k];
    self.statusLabel.stringValue = [NSString stringWithFormat:@"%@ play(s) in the library.\n%lu mod(s) enabled.\nSettings: %@",
                                    @(g_plays.size()), (unsigned long)enabled_mod_ids().count, settings_path().lastPathComponent];
    [self syncPerPlay];
}

- (NSInteger)numberOfRowsInTableView:(NSTableView *)tv { (void)tv; return (NSInteger)g_plays.size(); }

- (id)tableView:(NSTableView *)tv objectValueForTableColumn:(NSTableColumn *)col row:(NSInteger)row {
    (void)tv;
    if (row < 0 || (size_t)row >= g_plays.size()) return @"";
    const PlayEntry &e = g_plays[(size_t)row];
    return [col.identifier isEqualToString:@"name"] ? e.name : e.where;
}

- (void)tableViewSelectionDidChange:(NSNotification *)n {
    (void)n;
    NSInteger r = self.playTable.selectedRow;
    if (r < 0 || (size_t)r >= g_plays.size()) { self.playInfoLabel.stringValue = @"Select a play."; return; }
    NSString *path = g_plays[(size_t)r].path;
    unsigned long long size = [[[NSFileManager defaultManager] attributesOfItemAtPath:path error:nil] fileSize];
    self.playInfoLabel.stringValue = [NSString stringWithFormat:@"%@\n%@ — %llu KB", g_plays[(size_t)r].where, path.lastPathComponent, size / 1024ULL];
    [self syncPerPlay];
}

- (void)noteRecent:(NSString *)path {
    NSMutableArray *recent = [settings_section(@"recent_plays")[@"recent_plays"] mutableCopy] ?: [NSMutableArray array];
    [recent removeObject:path];
    [recent addObject:path];
    while (recent.count > 24) [recent removeObjectAtIndex:0];
    settings_section(@"recent_plays")[@"recent_plays"] = recent;
    save_settings();
}

- (void)addPlay:(id)sender {
    (void)sender;
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.allowedContentTypes = @[[UTType typeWithFilenameExtension:@"hhi"]];
    op.title = @"Choose a Hollywood / Hollywood High play (.hhi)";
    if ([op runModal] == NSModalResponseOK && op.URL.path) {
        [self noteRecent:op.URL.path];
        [self sync];
    }
}

- (void)removePlay:(id)sender {
    (void)sender;
    NSInteger r = self.playTable.selectedRow;
    if (r < 0 || (size_t)r >= g_plays.size()) return;
    NSString *path = g_plays[(size_t)r].path;
    NSMutableArray *recent = [settings_section(@"recent_plays")[@"recent_plays"] mutableCopy] ?: [NSMutableArray array];
    [recent removeObject:path];
    settings_section(@"recent_plays")[@"recent_plays"] = recent;
    save_settings();
    [self sync];
}

- (void)analyzePlay:(id)sender {
    (void)sender;
    NSInteger r = self.playTable.selectedRow;
    NSString *path = (r >= 0 && (size_t)r < g_plays.size()) ? g_plays[(size_t)r].path : nil;
    hwh_app_show_play_analyzer(path.UTF8String);
}

/* Launch: the engine resolves bare names from its game folder, so the play is
 * staged there (uppercase, as the stock keeps them) and requested by name; the
 * request is retried until the guest sits at HH16's DGROUP. */
- (void)launchPlay:(id)sender {
    (void)sender;
    NSInteger r = self.playTable.selectedRow;
    if (r < 0 || (size_t)r >= g_plays.size()) { self.statusLabel.stringValue = @"Select a play to launch."; return; }
    const PlayEntry &e = g_plays[(size_t)r];
    NSString *path = e.path, *name = path.lastPathComponent.uppercaseString;
    if (e.pack) {
        /* a play pack's: its layers mount first, so the engine resolves the name through them */
        apply_mods(e.pack);
    } else {
        /* the engine resolves bare names from its game folder, so the play is staged there (uppercase,
         * as the stock keeps them) and requested by name; the request is retried until the guest sits
         * at HH16's DGROUP */
        NSString *gd = game_dir();
        if (!gd) { self.statusLabel.stringValue = @"No game folder found to stage the play in."; return; }
        NSString *dest = [gd stringByAppendingPathComponent:name];
        NSFileManager *fm = [NSFileManager defaultManager];
        if (![path isEqualToString:dest]) {
            NSError *err = nil;
            if ([fm fileExistsAtPath:dest]) [fm removeItemAtPath:dest error:nil];
            if (![fm copyItemAtPath:path toPath:dest error:&err]) {
                self.statusLabel.stringValue = [NSString stringWithFormat:@"Cannot stage the play: %@", err.localizedDescription];
                return;
            }
        }
    }
    [self noteRecent:path];
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Launching %@…", name];
    [self performSelector:@selector(requestPlay:) withObject:name afterDelay:0.4];
}

- (void)requestPlay:(NSString *)name {
    static int tries;
    int rc = hwh_request_play(name.UTF8String);
    if (rc == 1) { tries = 0; self.statusLabel.stringValue = [NSString stringWithFormat:@"%@ — opening in the theater…", name]; return; }
    if (rc < 0 || ++tries > 40) {
        tries = 0;
        self.statusLabel.stringValue = [NSString stringWithFormat:@"Could not request %@ (the engine is busy).", name];
        return;
    }
    [self performSelector:@selector(requestPlay:) withObject:name afterDelay:0.5];
}

- (void)unlock:(id)sender {
    (void)sender;
    NSString *exe = executable_path(NULL);
    if (!exe) return;
    pid_t pid = fork();
    if (pid == 0) { execl(exe.UTF8String, exe.UTF8String, "--unlock", (char *)NULL); _exit(127); }
    self.statusLabel.stringValue = pid > 0 ? @"Unlock Hollywood started in its own window." : @"Could not start Unlock Hollywood.";
}
- (void)assetExplorer:(id)sender { (void)sender; hwh_app_show_asset_explorer(); }
- (void)modManager:(id)sender { (void)sender; hwh_app_show_mod_manager(); }
- (void)ttsVoices:(id)sender { (void)sender; hwh_app_show_tts_settings(); }
- (void)avSettings:(id)sender { (void)sender; hwh_app_show_av_settings(); }
- (void)videoExport:(id)sender { (void)sender; hwh_app_show_video_export(); }
- (void)liveRec:(id)sender { (void)sender; hwh_app_toggle_live_recording(); }
- (void)about:(id)sender { (void)sender; hwh_app_show_about(); }

- (void)openFolder:(id)sender {
    (void)sender;
    NSWorkspace *ws = [NSWorkspace sharedWorkspace];
    [ws openURL:[NSURL fileURLWithPath:support_dir() isDirectory:YES]];
    NSString *logs = [@"~/Library/Logs/Hollywood High" stringByExpandingTildeInPath];
    [[NSFileManager defaultManager] createDirectoryAtPath:logs withIntermediateDirectories:YES attributes:nil error:nil];
    [ws openURL:[NSURL fileURLWithPath:logs isDirectory:YES]];
}

- (void)applyPreset:(NSInteger)p {
    hwh_present_config_t c;
    hwh_present_default_config(&c);
    switch (p) {
        case 0: c.scaler = HWH_SCALE_NEAREST;        c.interp_mode = HWH_INTERP_OFF;         c.target_fps = 30;  c.display_shader = HWH_DISPLAY_NONE;         c.integer_lock = 0; break;
        case 1: c.scaler = HWH_SCALE_SHARP_BILINEAR; c.interp_mode = HWH_INTERP_OFF;         c.target_fps = 30;  c.display_shader = HWH_DISPLAY_NONE;         c.integer_lock = 1; break;
        case 2: c.scaler = HWH_SCALE_XBRZ;           c.interp_mode = HWH_INTERP_OPTICAL_FLOW; c.target_fps = 60; c.display_shader = HWH_DISPLAY_NONE;         break;
        case 3: c.scaler = HWH_SCALE_SCALE2X;        c.interp_mode = HWH_INTERP_OFF;         c.target_fps = 30;  c.display_shader = HWH_DISPLAY_CRT_APERTURE;  c.scanline_strength = 0.30f; c.bloom_strength = 0.25f; break;
        case 4: c.scaler = HWH_SCALE_HQX;            c.interp_mode = HWH_INTERP_OPTICAL_FLOW; c.target_fps = 60; c.display_shader = HWH_DISPLAY_CRT_SHADOW;    c.scanline_strength = 0.40f; c.bloom_strength = 0.30f; break;
        case 5: c.scaler = HWH_SCALE_METALFX;        c.interp_mode = HWH_INTERP_OPTICAL_FLOW; c.target_fps = 120; c.display_shader = HWH_DISPLAY_LCD_SUBPIXEL; break;
        default: return;
    }
    write_present(&c);
    hwh_metal_set_config(&c);
}

/* one action for the settings controls; only the preset popup rewrites the graphics config */
- (void)settingChanged:(id)sender {
    if (sender == self.presetPopup) [self applyPreset:self.presetPopup.indexOfSelectedItem];

    NSMutableDictionary *win = settings_section(@"window");
    int scale = (int)self.scalePopup.indexOfSelectedItem + 1;
    win[@"scale"] = @(scale);
    hwh_app_set_window_scale(scale);
    BOOL wantFS = self.fullscreenCheck.state == NSControlStateValueOn;
    if (([win[@"fullscreen"] boolValue] != wantFS) && wantFS) hwh_app_toggle_fullscreen();
    win[@"fullscreen"] = @(wantFS);

    NSMutableDictionary *pac = settings_section(@"pacing");
    pac[@"skip_logo"] = @(self.logoCheck.state == NSControlStateValueOn);
    pac[@"speech_pace_lut"] = self.pacingPopup.indexOfSelectedItem == 0 ? @"" : [NSString stringWithFormat:@"%@.caption_schedule.tsv", [self.pacingPopup titleOfSelectedItem]];

    hwh_audio_dsp_config_t a = audio_from_settings();
    a.enabled = self.audioCheck.state == NSControlStateValueOn;
    a.master_volume = (float)self.volumeSlider.doubleValue;
    write_audio(&a);
    hwh_audio_dsp_set_config(&a);

    BOOL router = self.routerCheck.state == NSControlStateValueOn;
    settings_section(@"tts")[@"router"] = @(router);
    setenv("HWH_TTS_ROUTER", router ? "1" : "0", 1);
    save_settings();
    self.statusLabel.stringValue = @"Saved. Graphics, window size and volume apply now; pacing, logo, voices and mods apply to the next play.";
}

- (void)profileChanged:(id)sender {
    (void)sender;
    NSDictionary *profiles = load_settings()[@"profiles"];
    NSString *name = [self.profilePopup titleOfSelectedItem];
    NSArray *ids = [profiles isKindOfClass:[NSDictionary class]] ? profiles[name] : nil;
    if ([ids isKindOfClass:[NSArray class]]) load_settings()[@"mods"] = ids;
    save_settings();
    self.statusLabel.stringValue = [NSString stringWithFormat:@"Mod profile “%@” — Apply & Reload in the Mod Manager.", name];
}

/* ── per-play settings: settings.json's "plays", keyed by the play's file name ── */
- (NSMutableDictionary *)playSettings {
    NSInteger r = self.playTable.selectedRow;
    if (r < 0 || (size_t)r >= g_plays.size()) return nil;
    NSMutableDictionary *plays = settings_section(@"plays");
    NSString *key = g_plays[(size_t)r].path.lastPathComponent.uppercaseString;
    NSMutableDictionary *s = plays[key];
    if (![s isKindOfClass:[NSMutableDictionary class]]) { s = [NSMutableDictionary dictionary]; plays[key] = s; }
    return s;
}

- (void)syncPerPlay {
    NSInteger r = self.playTable.selectedRow;
    BOOL have = r >= 0 && (size_t)r < g_plays.size();
    self.playPacingPopup.enabled = have;
    self.playCapturePopup.enabled = have;
    while (self.playCapturePopup.numberOfItems > 3) [self.playCapturePopup removeItemAtIndex:3];
    if (!have) { self.perPlayLabel.stringValue = @"Select a play: its pacing and frame capture can differ from the defaults."; return; }
    const PlayEntry &e = g_plays[(size_t)r];
    NSDictionary *s = settings_section(@"plays")[e.path.lastPathComponent.uppercaseString];
    if (![s isKindOfClass:[NSDictionary class]]) s = @{};
    NSString *tsv = pacing_tsv_for(e.name), *json = pacing_json_for(e.name);
    NSString *pacing = [s[@"pacing"] isKindOfClass:[NSString class]] ? s[@"pacing"] : @"";
    self.playPacingPopup.itemArray[2].enabled = (tsv != nil || json != nil);
    [self.playPacingPopup selectItemAtIndex:[pacing isEqualToString:@"table"] ? 2 : [pacing isEqualToString:@"own"] ? 1 : 0];
    NSString *cap = [s[@"capture_dir"] isKindOfClass:[NSString class]] ? s[@"capture_dir"] : nil;
    NSInteger ci = 0;
    if (cap) {
        if (cap.length) { [self.playCapturePopup addItemWithTitle:[NSString stringWithFormat:@"Capture to %@", cap.lastPathComponent]]; ci = 3; }
        else ci = 1;
    }
    [self.playCapturePopup selectItemAtIndex:ci];
    self.perPlayLabel.stringValue = [NSString stringWithFormat:@"%@\nEngine table: %@\nSession table: %@",
                                     e.pack ? [NSString stringWithFormat:@"Shipped by the pack “%@”", e.pack] : e.where,
                                     tsv.lastPathComponent ?: @"none", json.stringByDeletingLastPathComponent.lastPathComponent ?: @"none"];
}

- (void)perPlayChanged:(id)sender {
    NSMutableDictionary *s = [self playSettings];
    if (!s) return;
    if (sender == self.playPacingPopup) {
        NSInteger i = self.playPacingPopup.indexOfSelectedItem;
        if (i == 0) [s removeObjectForKey:@"pacing"]; else s[@"pacing"] = i == 1 ? @"own" : @"table";
    } else if (sender == self.playCapturePopup) {
        NSInteger i = self.playCapturePopup.indexOfSelectedItem;
        if (i == 2) {
            NSOpenPanel *op = [NSOpenPanel openPanel];
            op.canChooseDirectories = YES;
            op.canChooseFiles = NO;
            op.canCreateDirectories = YES;
            op.prompt = @"Capture frames here";
            if ([op runModal] != NSModalResponseOK || !op.URL.path) { [self syncPerPlay]; return; }
            s[@"capture_dir"] = op.URL.path;
        } else if (i == 0) {
            [s removeObjectForKey:@"capture_dir"];
        } else if (i == 1) {
            s[@"capture_dir"] = @"";
        }
    }
    save_settings();
    [self syncPerPlay];
    self.statusLabel.stringValue = @"Saved for this play — it applies from the moment the play opens.";
}

/* HWH_LAUNCH_PLAY=<NAME.HHI>: launch a library play as the button would (the harness) */
- (void)autoLaunch:(NSString *)leaf {
    for (size_t i = 0; i < g_plays.size(); i++)
        if ([g_plays[i].path.lastPathComponent caseInsensitiveCompare:leaf] == NSOrderedSame) {
            [self.playTable selectRowIndexes:[NSIndexSet indexSetWithIndex:(NSInteger)i] byExtendingSelection:NO];
            [self launchPlay:nil];
            return;
        }
    self.statusLabel.stringValue = [NSString stringWithFormat:@"HWH_LAUNCH_PLAY: %@ is not in the library.", leaf];
}

@end

/* ══════════════════════════ TTS Voices ══════════════════════════ */
@interface HWHTTSController : NSObject <NSTableViewDataSource, NSTableViewDelegate, NSTextFieldDelegate>
@property (strong) NSWindow *window;
@property (strong) NSTableView *table;
@property (strong) NSPopUpButton *keyProvider;
@property (strong) NSSecureTextField *keyField;
@property (strong) NSTextField *statusLabel;
@property (strong) NSButton *routerCheck;
@property (strong) NSMutableArray<NSMutableDictionary *> *rows;   /* per vt 1..20 */
@end

static HWHTTSController *g_tts;

@implementation HWHTTSController

- (NSString *)configPath { return tts_config_path(); }

- (void)reload {
    self.rows = [NSMutableArray array];
    NSData *data = [NSData dataWithContentsOfFile:self.configPath];
    id parsed = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    NSDictionary *cfg = [parsed isKindOfClass:[NSDictionary class]] ? parsed : @{};
    NSDictionary *voices = [cfg[@"voices"] isKindOfClass:[NSDictionary class]] ? cfg[@"voices"] : @{};
    for (int vt = 1; vt <= 20; vt++) {
        NSDictionary *r = voices[[NSString stringWithFormat:@"%d", vt]];
        if (![r isKindOfClass:[NSDictionary class]]) r = @{};
        NSDictionary *mp = [r[@"mood_prompts"] isKindOfClass:[NSDictionary class]] ? r[@"mood_prompts"] : @{};
        NSMutableArray *moods = [NSMutableArray array];
        for (NSString *k in [mp allKeys]) [moods addObject:[NSString stringWithFormat:@"%@=%@", k, mp[k]]];
        [self.rows addObject:[NSMutableDictionary dictionaryWithDictionary:@{
            @"provider": r[@"provider"] ?: @"softvoice", @"voice": r[@"voice"] ?: @"",
            @"endpoint": r[@"endpoint"] ?: @"", @"moods": [moods componentsJoinedByString:@", "], @"raw": r}]];
    }
    self.routerCheck.state = [settings_section(@"tts")[@"router"] boolValue] ? NSControlStateValueOn : NSControlStateValueOff;
    [self.table reloadData];
}

- (void)buildUI {
    const CGFloat W = 900, H = 640;
    NSWindow *w = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable | NSWindowStyleMaskMiniaturizable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"TTS Voice Router — Hollywood High";
    w.releasedWhenClosed = NO;
    self.window = w;
    NSView *cv = w.contentView;
    NSTextField *hdr = [NSTextField wrappingLabelWithString:
        @"Map each of the 20 SoftVoice personalities to an engine. Authentic SoftVoice is offline and instant; local and cloud engines are "
         "routed through tts-router with a content-addressed cache (a line is never re-billed), mouth-sync marks re-derived from the audio, "
         "and automatic fallback to SoftVoice when offline or rate-limited."];
    hdr.frame = NSMakeRect(20, H - 64, W - 40, 40);
    hdr.font = [NSFont systemFontOfSize:11.5];
    hdr.textColor = [NSColor secondaryLabelColor];
    hdr.autoresizingMask = NSViewWidthSizable | NSViewMinYMargin;
    [cv addSubview:hdr];

    self.routerCheck = [[NSButton alloc] initWithFrame:NSMakeRect(20, H - 92, 340, 20)];
    [self.routerCheck setButtonType:NSButtonTypeSwitch];
    self.routerCheck.title = @"Route voices through tts-router (HWH_TTS_ROUTER)";
    self.routerCheck.target = self;
    self.routerCheck.action = @selector(routerChanged:);
    [cv addSubview:self.routerCheck];

    NSScrollView *sv = [[NSScrollView alloc] initWithFrame:NSMakeRect(20, 150, W - 40, H - 262)];
    sv.hasVerticalScroller = YES;
    sv.borderType = NSBezelBorder;
    sv.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    NSTableView *tv = [[NSTableView alloc] initWithFrame:sv.bounds];
    tv.usesAlternatingRowBackgroundColors = YES;
    tv.dataSource = self;
    tv.delegate = self;
    tv.columnAutoresizingStyle = NSTableViewUniformColumnAutoresizingStyle;
    tv.gridStyleMask = NSTableViewSolidHorizontalGridLineMask;
    NSArray *specs = @[@[@"vt", @"#", @34], @[@"name", @"SoftVoice personality", @150], @[@"provider", @"Engine", @120],
                        @[@"voice", @"Voice / model", @170], @[@"endpoint", @"Endpoint (local servers)", @200], @[@"moods", @"Mood prompts (2=sad, 3=angry…)", @160]];
    for (NSArray *s in specs) {
        NSTableColumn *col = [[NSTableColumn alloc] initWithIdentifier:s[0]];
        col.title = s[1];
        col.width = [s[2] doubleValue];
        [tv addTableColumn:col];
    }
    sv.documentView = tv;
    [cv addSubview:sv];
    self.table = tv;

    NSTextField *kl = [NSTextField labelWithString:@"API key:"];
    kl.frame = NSMakeRect(20, 112, 56, 18);
    [cv addSubview:kl];
    self.keyProvider = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(78, 108, 120, 26) pullsDown:NO];
    [self.keyProvider addItemsWithTitles:@[@"openai", @"elevenlabs", @"openrouter", @"gemini"]];
    [cv addSubview:self.keyProvider];
    self.keyField = [[NSSecureTextField alloc] initWithFrame:NSMakeRect(204, 109, 320, 24)];
    self.keyField.placeholderString = @"paste the key — stored in the macOS Keychain, never on disk";
    [cv addSubview:self.keyField];
    NSButton *store = [[NSButton alloc] initWithFrame:NSMakeRect(532, 108, 160, 26)];
    store.title = @"Store in Keychain";
    store.bezelStyle = NSBezelStyleRounded;
    store.target = self;
    store.action = @selector(storeKey:);
    [cv addSubview:store];

    NSButton *write = [[NSButton alloc] initWithFrame:NSMakeRect(20, 64, 220, 30)];
    write.title = @"Write tts-router.json & Apply";
    write.bezelStyle = NSBezelStyleRounded;
    write.keyEquivalent = @"\r";
    write.target = self;
    write.action = @selector(writeConfig:);
    [cv addSubview:write];
    NSButton *allSV = [[NSButton alloc] initWithFrame:NSMakeRect(248, 64, 200, 30)];
    allSV.title = @"All SoftVoice (authentic)";
    allSV.bezelStyle = NSBezelStyleRounded;
    allSV.target = self;
    allSV.action = @selector(allSoftVoice:);
    [cv addSubview:allSV];
    self.statusLabel = [NSTextField wrappingLabelWithString:@""];
    self.statusLabel.frame = NSMakeRect(20, 16, W - 40, 40);
    self.statusLabel.font = [NSFont systemFontOfSize:11];
    self.statusLabel.textColor = [NSColor secondaryLabelColor];
    self.statusLabel.autoresizingMask = NSViewWidthSizable;
    [cv addSubview:self.statusLabel];
    [w center];
}

- (NSInteger)numberOfRowsInTableView:(NSTableView *)tv { (void)tv; return 20; }

- (NSView *)tableView:(NSTableView *)tv viewForTableColumn:(NSTableColumn *)col row:(NSInteger)row {
    NSString *cid = col.identifier;
    NSMutableDictionary *r = self.rows[(NSUInteger)row];
    if ([cid isEqualToString:@"provider"]) {
        NSPopUpButton *p = [tv makeViewWithIdentifier:cid owner:self];
        if (!p) {
            p = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(0, 0, 110, 24) pullsDown:NO];
            p.identifier = cid;
            [p addItemsWithTitles:@[@"softvoice", @"local", @"openai", @"openrouter", @"elevenlabs", @"gemini"]];
            p.target = self;
            p.action = @selector(providerChanged:);
            p.font = [NSFont systemFontOfSize:11];
            [p sizeToFit];
        }
        [p selectItemWithTitle:r[@"provider"] ?: @"softvoice"];
        return p;
    }
    NSTextField *tf = [tv makeViewWithIdentifier:cid owner:self];
    if (!tf) {
        tf = [[NSTextField alloc] initWithFrame:NSMakeRect(0, 0, 100, 20)];
        tf.identifier = cid;
        tf.font = [NSFont systemFontOfSize:11];
        if ([cid isEqualToString:@"vt"] || [cid isEqualToString:@"name"]) {
            tf.editable = NO;
            tf.selectable = NO;
            tf.drawsBackground = NO;
            tf.bezeled = NO;
        } else {
            tf.editable = YES;
            tf.bezeled = YES;
            tf.delegate = self;
        }
    }
    if ([cid isEqualToString:@"vt"]) tf.stringValue = [NSString stringWithFormat:@"%ld", (long)row + 1];
    else if ([cid isEqualToString:@"name"]) tf.stringValue = [NSString stringWithUTF8String:kPersonalities[row]];
    else tf.stringValue = r[cid] ?: @"";
    tf.placeholderString = [cid isEqualToString:@"endpoint"] ? @"http://127.0.0.1:8000/v1/audio/speech" : @"";
    tf.toolTip = [cid isEqualToString:@"moods"] ? @"Emotional prompt per mood opcode, e.g. 2=sad, 3=angry, 4=surprised" : nil;
    return tf;
}

- (void)providerChanged:(id)sender {
    NSInteger row = [self.table rowForView:sender];
    if (row < 0) return;
    self.rows[(NSUInteger)row][@"provider"] = [(NSPopUpButton *)sender titleOfSelectedItem];
    [self writeConfig:nil];
}

- (void)controlTextDidChange:(NSNotification *)n {
    NSTextField *tf = n.object;
    NSInteger row = [self.table rowForView:tf];
    if (row < 0) return;
    self.rows[(NSUInteger)row][tf.identifier] = tf.stringValue;
    [self writeConfig:nil];
}

- (void)writeConfig:(id)sender {
    (void)sender;
    NSMutableDictionary *voices = [NSMutableDictionary dictionary];
    int routed = 0;
    for (NSUInteger i = 0; i < self.rows.count; i++) {
        NSDictionary *r = self.rows[i];
        NSString *provider = r[@"provider"];
        /* authentic SoftVoice with no parameter set of its own is the default: not written */
        if ([provider isEqualToString:@"softvoice"] && ![r[@"raw"][@"sv"] isKindOfClass:[NSDictionary class]]) continue;
        if ([provider isEqualToString:@"softvoice"]) { [voices setObject:[r[@"raw"] mutableCopy] forKey:[NSString stringWithFormat:@"%lu", (unsigned long)i + 1]]; continue; }
        routed++;
        NSMutableDictionary *moods = [NSMutableDictionary dictionary];
        for (NSString *pair in [r[@"moods"] componentsSeparatedByString:@","]) {
            NSArray *kv = [pair componentsSeparatedByString:@"="];
            if (kv.count != 2) continue;
            NSString *k = [kv[0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
            if (k.length) moods[k] = [kv[1] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        }
        /* the keys this window does not edit (sv, rate, pitch…) stay as they were */
        NSMutableDictionary *route = [r[@"raw"] isKindOfClass:[NSDictionary class]] ? [r[@"raw"] mutableCopy] : [NSMutableDictionary dictionary];
        route[@"provider"] = provider;
        route[@"voice"] = r[@"voice"] ?: @"";
        if ([r[@"endpoint"] length]) route[@"endpoint"] = r[@"endpoint"]; else [route removeObjectForKey:@"endpoint"];
        if (moods.count) route[@"mood_prompts"] = moods; else [route removeObjectForKey:@"mood_prompts"];
        voices[[NSString stringWithFormat:@"%lu", (unsigned long)i + 1]] = route;
    }
    NSData *d = [NSJSONSerialization dataWithJSONObject:@{@"default": @"softvoice", @"voices": voices} options:NSJSONWritingPrettyPrinted error:nil];
    BOOL ok = [d writeToFile:self.configPath atomically:YES];
    settings_section(@"tts")[@"config"] = self.configPath;
    setenv("HWH_TTS_CONFIG", self.configPath.UTF8String, 1);
    save_settings();
    self.statusLabel.stringValue = ok
        ? [NSString stringWithFormat:@"Wrote %@ — %d personality(ies) routed to local/cloud engines, %d authentic SoftVoice. Takes effect on the next play.", self.configPath.lastPathComponent, routed, 20 - routed]
        : @"Could not write tts-router.json.";
}

- (void)allSoftVoice:(id)sender {
    (void)sender;
    for (NSMutableDictionary *r in self.rows) r[@"provider"] = @"softvoice";
    [self.table reloadData];
    [self writeConfig:nil];
}

- (void)storeKey:(id)sender {
    (void)sender;
    NSString *provider = [self.keyProvider titleOfSelectedItem];
    NSString *key = self.keyField.stringValue;
    if (!key.length) { self.statusLabel.stringValue = @"Paste a key first."; return; }
    NSString *tool = executable_path("tts-router");
    if (!tool || ![NSFileManager.defaultManager isExecutableFileAtPath:tool]) {
        self.statusLabel.stringValue = @"tts-router is not beside the executable.";
        return;
    }
    NSTask *t = [NSTask new];
    t.executableURL = [NSURL fileURLWithPath:tool];
    /* the key goes in through stdin-style argv only to the Keychain tool; it is never logged */
    t.arguments = @[@"--set-key", provider, key];
    t.standardOutput = [NSFileHandle fileHandleWithNullDevice];
    t.standardError = [NSFileHandle fileHandleWithNullDevice];
    [t launchAndReturnError:nil];
    [t waitUntilExit];
    self.keyField.stringValue = @"";
    self.statusLabel.stringValue = t.terminationStatus == 0
        ? [NSString stringWithFormat:@"Key for %@ stored in the macOS Keychain (service hwh-tts-%@).", provider, provider]
        : [NSString stringWithFormat:@"Could not store the %@ key (tts-router --set-key returned %d).", provider, t.terminationStatus];
}

- (void)routerChanged:(id)sender {
    (void)sender;
    int on = self.routerCheck.state == NSControlStateValueOn;
    settings_section(@"tts")[@"router"] = @(on);
    setenv("HWH_TTS_ROUTER", on ? "1" : "0", 1);
    save_settings();
}

@end

/* ══════════════════════════ Mod Manager ══════════════════════════ */
@interface HWHModManagerController : NSObject <NSTableViewDataSource, NSTableViewDelegate>
@property (strong) NSWindow *window;
@property (strong) NSTableView *table;
@property (strong) NSTextView *reportView;
@property (strong) NSImageView *coverView;
@property (strong) NSTextField *statusLabel;
@property (strong) NSMutableArray<NSNumber *> *order;   /* indexes into g_all, priority order */
@property (strong) NSDictionary<NSString *, NSNumber *> *problems;   /* mod id → HWH_MOD_PROB_* */
@property (strong) dispatch_block_t pendingReload;                  /* the hot reload waiting for the writes to settle */
- (void)filesChanged:(NSArray<NSString *> *)paths;     /* hot reload, debounced */
@end

static HWHModManagerController *g_mm;
static std::vector<hwh_mod_t> g_all;
static std::vector<NSString *> g_all_dirs;

@implementation HWHModManagerController

- (void)rescan {
    ensure_mod_decoder();
    g_all.clear();
    NSString *user = [support_dir() stringByAppendingPathComponent:@"mods"];
    [NSFileManager.defaultManager createDirectoryAtPath:user withIntermediateDirectories:YES attributes:nil error:nil];
    std::vector<const char *> cdirs;
    for (NSString *d in mod_dirs()) cdirs.push_back(d.UTF8String);
    hwh_mod_t *mods = NULL;
    int n = 0;
    hwh_mods_scan(cdirs.data(), (int)cdirs.size(), &mods, &n);
    for (int i = 0; i < n; i++) {
        g_all.push_back(mods[i]);
        g_all_dirs.push_back([NSString stringWithUTF8String:mods[i].dir]);
    }
    free(mods);
    /* enabled mods in their saved priority order first, then the disabled ones in scan order */
    self.order = [NSMutableArray array];
    for (NSString *id in enabled_mod_ids())
        for (size_t i = 0; i < g_all.size(); i++)
            if (!strcmp(g_all[i].id, id.UTF8String)) { [self.order addObject:@(i)]; break; }
    for (size_t i = 0; i < g_all.size(); i++) {
        BOOL listed = NO;
        for (NSNumber *idx in self.order) if (idx.unsignedIntegerValue == i) { listed = YES; break; }
        if (!listed) [self.order addObject:@(i)];
    }
    [self refreshStatus];
    [self.table reloadData];
}

- (BOOL)isEnabled:(const hwh_mod_t &)m {
    return [enabled_mod_ids() containsObject:[NSString stringWithUTF8String:m.id]];
}

- (void)buildUI {
    const CGFloat W = 1000, H = 660;
    NSWindow *w = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable | NSWindowStyleMaskMiniaturizable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"Mod Manager — Hollywood High";
    w.releasedWhenClosed = NO;
    w.minSize = NSMakeSize(840, 560);
    self.window = w;
    NSView *cv = w.contentView;

    NSScrollView *sv = [[NSScrollView alloc] initWithFrame:NSMakeRect(20, 250, 620, H - 292)];
    sv.hasVerticalScroller = YES;
    sv.borderType = NSBezelBorder;
    sv.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    NSTableView *tv = [[NSTableView alloc] initWithFrame:sv.bounds];
    tv.usesAlternatingRowBackgroundColors = YES;
    tv.dataSource = self;
    tv.delegate = self;
    [tv registerForDraggedTypes:@[NSPasteboardTypeString]];   /* drag a row to set its priority */
    [tv setDraggingSourceOperationMask:NSDragOperationMove forLocal:YES];
    tv.columnAutoresizingStyle = NSTableViewUniformColumnAutoresizingStyle;
    NSArray *specs = @[@[@"on", @"On", @36], @[@"id", @"Mod", @150], @[@"ver", @"Version · author", @130], @[@"cats", @"Categories", @150], @[@"n", @"Content", @130]];
    for (NSArray *s in specs) {
        NSTableColumn *col = [[NSTableColumn alloc] initWithIdentifier:s[0]];
        col.title = s[1];
        col.width = [s[2] doubleValue];
        [tv addTableColumn:col];
    }
    sv.documentView = tv;
    [cv addSubview:sv];
    self.table = tv;

    struct { NSString *title; SEL action; CGFloat x, w; } btns[] = {
        { @"Install .hwhmod…", @selector(install:), 20, 130 }, { @"Open Mods Folder", @selector(openMods:), 156, 130 },
        { @"New Mod from Asset Edits…", @selector(newFromEdits:), 292, 186 }, { @"Export Play + Mods Bundle…", @selector(exportBundle:), 484, 156 },
    };
    for (int i = 0; i < 4; i++) {
        NSButton *b = [[NSButton alloc] initWithFrame:NSMakeRect(btns[i].x, 210, btns[i].w, 28)];
        b.title = btns[i].title;
        b.bezelStyle = NSBezelStyleRounded;
        b.font = [NSFont systemFontOfSize:11];
        b.target = self;
        b.action = btns[i].action;
        b.autoresizingMask = NSViewMaxYMargin;
        [cv addSubview:b];
    }
    NSButton *up = [[NSButton alloc] initWithFrame:NSMakeRect(20, 172, 64, 28)];
    up.title = @"▲ Up";
    NSButton *down = [[NSButton alloc] initWithFrame:NSMakeRect(90, 172, 64, 28)];
    down.title = @"▼ Down";
    NSButton *check = [[NSButton alloc] initWithFrame:NSMakeRect(160, 172, 120, 28)];
    check.title = @"Check";
    NSButton *apply = [[NSButton alloc] initWithFrame:NSMakeRect(286, 172, 150, 28)];
    apply.title = @"Apply & Reload";
    apply.keyEquivalent = @"\r";
    NSButton *off = [[NSButton alloc] initWithFrame:NSMakeRect(442, 172, 198, 28)];
    off.title = @"Disable All (authentic)";
    for (NSButton *b in @[up, down, check, apply, off]) {
        b.bezelStyle = NSBezelStyleRounded;
        b.target = self;
        b.autoresizingMask = NSViewMaxYMargin;
        [cv addSubview:b];
    }
    up.action = @selector(moveUp:);
    down.action = @selector(moveDown:);
    check.action = @selector(checkMods:);
    apply.action = @selector(apply:);
    off.action = @selector(disableAll:);

    NSScrollView *rs = [[NSScrollView alloc] initWithFrame:NSMakeRect(20, 16, 620, 140)];
    rs.hasVerticalScroller = YES;
    rs.borderType = NSBezelBorder;
    rs.autoresizingMask = NSViewWidthSizable | NSViewMaxYMargin;
    NSTextView *rv = [[NSTextView alloc] initWithFrame:rs.bounds];
    rv.editable = NO;
    rv.font = [NSFont monospacedSystemFontOfSize:10.5 weight:NSFontWeightRegular];
    rv.autoresizingMask = NSViewWidthSizable;
    rs.documentView = rv;
    [cv addSubview:rs];
    self.reportView = rv;

    self.coverView = [[NSImageView alloc] initWithFrame:NSMakeRect(660, H - 280, 320, 220)];
    self.coverView.imageScaling = NSImageScaleProportionallyUpOrDown;
    self.coverView.autoresizingMask = NSViewMinXMargin | NSViewMinYMargin;
    [cv addSubview:self.coverView];
    self.statusLabel = [NSTextField wrappingLabelWithString:
        @"Mods override or add resources without touching the base game: composed .RF layers and mod folders mount above the base files. "
         "Priority = row order (top wins). Apply & Reload recomposes and remounts; already-loaded resources refresh on the next play open."];
    self.statusLabel.frame = NSMakeRect(660, 16, 320, H - 310);
    self.statusLabel.font = [NSFont systemFontOfSize:11];
    self.statusLabel.textColor = [NSColor secondaryLabelColor];
    self.statusLabel.autoresizingMask = NSViewMinXMargin | NSViewWidthSizable | NSViewHeightSizable;
    [cv addSubview:self.statusLabel];
    [w center];
}

/* the checks as flags, for the rows to show (mods.c hwh_mods_status) */
- (void)refreshStatus {
    NSMutableArray<NSString *> *ids = [NSMutableArray array];
    for (NSNumber *idx in self.order) {
        const hwh_mod_t &m = g_all[(size_t)idx.unsignedIntegerValue];
        if ([self isEnabled:m]) [ids addObject:[NSString stringWithUTF8String:m.id]];
    }
    std::vector<const char *> c;
    for (NSString *id in ids) c.push_back(id.UTF8String);
    hwh_mod_status_t st[128];
    int n = c.size() ? hwh_mods_status(g_all.data(), (int)g_all.size(), c.data(), (int)c.size(), st, 128) : 0;
    NSMutableDictionary *out = [NSMutableDictionary dictionary];
    for (int i = 0; i < n && i < 128; i++)
        if (st[i].problems) out[[NSString stringWithUTF8String:st[i].id]] = @(st[i].problems);
    self.problems = out;
}

/* what is wrong with a mod, for its row; nil when nothing is */
- (NSString *)problemText:(const hwh_mod_t &)m {
    NSNumber *f = self.problems[[NSString stringWithUTF8String:m.id]];
    int v = f.intValue;
    if (!f || !v) return nil;
    NSMutableArray *t = [NSMutableArray array];
    if (v & HWH_MOD_PROB_MISSING) [t addObject:@"enabled, but not installed"];
    if (v & HWH_MOD_PROB_DEPENDENCY) [t addObject:@"needs a mod that is not enabled"];
    if (v & HWH_MOD_PROB_CONFLICT) [t addObject:(v & HWH_MOD_PROB_LOSES) ? @"its overrides lose to a higher-priority mod" : @"a lower-priority mod overrides the same resource"];
    return [t componentsJoinedByString:@"; "];
}

/* drag a row to set its priority: it takes the place of the row it is dropped on */
- (BOOL)tableView:(NSTableView *)tv writeRowsWithIndexes:(NSIndexSet *)rows toPasteboard:(NSPasteboard *)pb {
    (void)tv;
    [pb declareTypes:@[NSPasteboardTypeString] owner:self];
    [pb setString:[NSString stringWithFormat:@"%ld", (long)rows.firstIndex] forType:NSPasteboardTypeString];
    return YES;
}
- (NSDragOperation)tableView:(NSTableView *)tv validateDrop:(id<NSDraggingInfo>)info proposedRow:(NSInteger)row proposedOperation:(NSDragOperation)op {
    (void)tv; (void)info; (void)op;
    return row >= 0 && (size_t)row < self.order.count ? NSDragOperationMove : NSDragOperationNone;
}
/* a row dropped on another takes its place (the order is the priority, top wins) */
- (void)moveRow:(NSInteger)from toRow:(NSInteger)to {
    if (from < 0 || (size_t)from >= self.order.count || to < 0 || (size_t)to >= self.order.count || from == to) return;
    NSNumber *moved = self.order[(NSUInteger)from];
    [self.order removeObjectAtIndex:(NSUInteger)from];
    [self.order insertObject:moved atIndex:(NSUInteger)(to > from ? to - 1 : to)];
    [self saveOrder];
    [self refreshStatus];
    [self.table reloadData];
    [self.table selectRowIndexes:[NSIndexSet indexSetWithIndex:[self.order indexOfObject:moved]] byExtendingSelection:NO];
}
- (BOOL)tableView:(NSTableView *)tv acceptDrop:(id<NSDraggingInfo>)info row:(NSInteger)row operation:(NSDragOperation)op {
    (void)tv; (void)op;
    NSInteger from = [info.draggingPasteboard stringForType:NSPasteboardTypeString].integerValue;
    if (from < 0 || (size_t)from >= self.order.count || row < 0 || (size_t)row >= self.order.count) return NO;
    [self moveRow:from toRow:row];
    return YES;
}

/* hot reload: a change under the mods folders — an author editing a mod —
 * re-applies the enabled mods once the writes settle. The compose folder's
 * own writes are this program's and do not count. */
- (void)filesChanged:(NSArray<NSString *> *)paths {
    if (self.pendingReload) dispatch_block_cancel(self.pendingReload);
    __weak HWHModManagerController *wself = self;
    NSArray *seen = paths;
    self.pendingReload = dispatch_block_create((dispatch_block_flags_t)0, ^{ [wself hotReload:seen]; });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), self.pendingReload);
}

- (void)hotReload:(NSArray<NSString *> *)paths {
    NSString *what = paths.firstObject.lastPathComponent;
    if (!enabled_mod_ids().count) {
        [self rescan];
        self.statusLabel.stringValue = [NSString stringWithFormat:@"Mods folder changed (%@) — nothing is enabled; rescanned.", what];
        return;
    }
    [self rescan];
    [self reportWithApply:YES];
    self.reportView.string = [NSString stringWithFormat:@"HOT RELOAD — %@ changed:\n%@", what, self.reportView.string];
}

- (void)show {
    [self rescan];
    [self.window makeKeyAndOrderFront:nil];
    if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
}

- (NSInteger)numberOfRowsInTableView:(NSTableView *)tv { (void)tv; return (NSInteger)self.order.count; }

- (NSView *)tableView:(NSTableView *)tv viewForTableColumn:(NSTableColumn *)col row:(NSInteger)row {
    NSString *cid = col.identifier;
    const hwh_mod_t &m = g_all[(size_t)self.order[(NSUInteger)row].unsignedIntegerValue];
    if ([cid isEqualToString:@"on"]) {
        NSButton *b = [tv makeViewWithIdentifier:cid owner:self];
        if (!b) {
            b = [[NSButton alloc] initWithFrame:NSMakeRect(0, 0, 24, 20)];
            b.identifier = cid;
            [b setButtonType:NSButtonTypeSwitch];
            b.title = @"";
            b.target = self;
            b.action = @selector(toggleEnabled:);
        }
        b.state = [self isEnabled:m] ? NSControlStateValueOn : NSControlStateValueOff;
        return b;
    }
    NSTextField *tf = [tv makeViewWithIdentifier:cid owner:self];
    if (!tf) {
        tf = [[NSTextField alloc] initWithFrame:NSMakeRect(0, 0, 120, 20)];
        tf.identifier = cid;
        tf.editable = NO;
        tf.selectable = NO;
        tf.drawsBackground = NO;
        tf.bezeled = NO;
        tf.lineBreakMode = NSLineBreakByTruncatingTail;
    }
    tf.font = [self isEnabled:m] ? [NSFont boldSystemFontOfSize:11] : [NSFont systemFontOfSize:11];
    tf.textColor = [self isEnabled:m] ? [NSColor labelColor] : [NSColor secondaryLabelColor];
    if ([self problemText:m]) tf.textColor = [NSColor systemRedColor];
    if ([cid isEqualToString:@"id"]) {
        tf.stringValue = [NSString stringWithFormat:@"%@ — %@%@", [NSString stringWithUTF8String:m.id], [NSString stringWithUTF8String:m.name], [self isEnabled:m] ? @"" : @"  (off)"];
    } else if ([cid isEqualToString:@"ver"]) {
        tf.stringValue = [NSString stringWithFormat:@"%@ · %@", [NSString stringWithUTF8String:m.version], [NSString stringWithUTF8String:m.author]];
    } else if ([cid isEqualToString:@"cats"]) {
        NSMutableArray *cats = [NSMutableArray array];
        for (int i = 0; i < m.ncats; i++) [cats addObject:[NSString stringWithUTF8String:m.categories[i]]];
        tf.stringValue = cats.count ? [cats componentsJoinedByString:@", "] : @"—";
    } else {
        NSString *pt = [self problemText:m];
        tf.stringValue = [NSString stringWithFormat:@"%@%d ovr · %d new · %d rule%@ · %d dep%@", pt ? @"⚠  " : @"", m.novr, m.nalloc, m.nrules, m.nrules == 1 ? @"" : @"s",
                         m.ndeps, m.ndeps == 1 ? @"" : @"s"];
    }
    tf.toolTip = [self problemText:m];
    return tf;
}

- (void)tableViewSelectionDidChange:(NSNotification *)n {
    (void)n;
    NSInteger r = self.table.selectedRow;
    if (r < 0 || (size_t)r >= self.order.count) return;
    size_t idx = (size_t)self.order[(NSUInteger)r].unsignedIntegerValue;
    const hwh_mod_t &m = g_all[idx];
    NSString *dir = g_all_dirs[idx];
    NSString *cover = [NSString stringWithUTF8String:m.cover];
    self.coverView.image = cover.length ? [[NSImage alloc] initWithContentsOfFile:[dir stringByAppendingPathComponent:cover]] : nil;
    NSMutableArray *cats = [NSMutableArray array], *deps = [NSMutableArray array];
    for (int i = 0; i < m.ncats; i++) [cats addObject:[NSString stringWithUTF8String:m.categories[i]]];
    for (int i = 0; i < m.ndeps; i++) [deps addObject:[NSString stringWithUTF8String:m.deps[i]]];
    self.statusLabel.stringValue = [NSString stringWithFormat:
        @"%@ %@\nby %@\n\nFolder: %@\nMin engine: %@ · Priority: %d\nCategories: %@\nOverrides: %d · New resources: %d · Script rules: %d\nNeeds: %@",
        [NSString stringWithUTF8String:m.id], [NSString stringWithUTF8String:m.version], [NSString stringWithUTF8String:m.author], dir, [NSString stringWithUTF8String:m.min_engine], m.priority,
        cats.count ? [cats componentsJoinedByString:@", "] : @"—", m.novr, m.nalloc, m.nrules,
        deps.count ? [deps componentsJoinedByString:@", "] : @"nothing"];
}

- (void)setEnabledMod:(const hwh_mod_t &)m enabled:(BOOL)on {
    NSString *id = [NSString stringWithUTF8String:m.id];
    NSMutableArray *enabled = [enabled_mod_ids() mutableCopy] ?: [NSMutableArray array];
    [enabled removeObject:id];
    if (on) [enabled addObject:id];
    load_settings()[@"mods"] = enabled;
    save_settings();
}

- (void)toggleEnabled:(id)sender {
    NSInteger row = [self.table rowForView:sender];
    if (row < 0) return;
    const hwh_mod_t &m = g_all[(size_t)self.order[(NSUInteger)row].unsignedIntegerValue];
    BOOL on = ![self isEnabled:m];
    [self setEnabledMod:m enabled:on];
    [self.table reloadData];
    self.reportView.string = [self.reportView.string stringByAppendingString:
        [NSString stringWithFormat:@"[%@] %s %s\n", on ? @"ON" : @"OFF", m.id, on ? "enabled — Apply & Reload to activate" : "disabled"]];
}

- (void)saveOrder {
    NSMutableArray *ids = [NSMutableArray array];
    for (NSNumber *idx in self.order) {
        const hwh_mod_t &m = g_all[(size_t)idx.unsignedIntegerValue];
        if ([self isEnabled:m]) [ids addObject:[NSString stringWithUTF8String:m.id]];
    }
    load_settings()[@"mods"] = ids;
    save_settings();
}

- (void)move:(NSInteger)delta {
    NSInteger r = self.table.selectedRow;
    if (r < 0 || r + delta < 0 || (size_t)(r + delta) >= self.order.count) return;
    [self.order exchangeObjectAtIndex:(NSUInteger)r withObjectAtIndex:(NSUInteger)(r + delta)];
    [self saveOrder];
    [self.table reloadData];
    [self.table selectRowIndexes:[NSIndexSet indexSetWithIndex:r + delta] byExtendingSelection:NO];
}
- (void)moveUp:(id)sender { (void)sender; [self move:-1]; }
- (void)moveDown:(id)sender { (void)sender; [self move:1]; }

- (void)reportWithApply:(BOOL)apply {
    NSMutableArray *enabledIds = [NSMutableArray array];
    for (NSNumber *idx in self.order) {
        const hwh_mod_t &m = g_all[(size_t)idx.unsignedIntegerValue];
        if ([self isEnabled:m]) [enabledIds addObject:[NSString stringWithUTF8String:m.id]];
    }
    std::vector<const char *> ids;
    for (NSString *id in enabledIds) ids.push_back(id.UTF8String);
    char report[8192] = "";
    int problems = hwh_mods_check(g_all.data(), (int)g_all.size(), ids.data(), (int)ids.size(), report, sizeof report);
    if (apply) {
        /* recompose + remount now, in the user's mods folder */
        setenv("HWH_MODS_DIR", [support_dir() stringByAppendingPathComponent:@"mods"].UTF8String, 1);
        setenv("HWH_MODS_ENABLED", [enabledIds componentsJoinedByString:@","].UTF8String, 1);
        size_t len = strlen(report);
        if (len + 1 < sizeof report) report[len++] = '\n';
        (void)hwh_mods_boot();                     /* it runs the same check itself: its count is not added again */
        hwh_mods_apply_declarations();            /* their presets, cursors, icon, voices */
        g_leading_pack = nil;                     /* the user's order, as saved */
        [self refreshStatus];
    }
    self.reportView.string = [NSString stringWithFormat:@"%@%@", apply ? @"APPLIED — " : @"", [NSString stringWithUTF8String:report]];
    self.statusLabel.stringValue = apply
        ? [NSString stringWithFormat:@"%d problem(s). Layers remounted — open (or reopen) a play to load modded resources.", problems]
        : [NSString stringWithFormat:@"%d problem(s).", problems];
    [self.table reloadData];
}

- (void)checkMods:(id)sender { (void)sender; [self reportWithApply:NO]; }
- (void)apply:(id)sender { (void)sender; [self saveOrder]; [self reportWithApply:YES]; }

- (void)disableAll:(id)sender {
    (void)sender;
    load_settings()[@"mods"] = [NSMutableArray array];
    save_settings();
    [self rescan];
    [self reportWithApply:YES];                   /* an apply with nothing enabled unmounts every layer */
    self.reportView.string = [NSString stringWithFormat:@"All mods disabled — the authentic game; the layers an earlier Apply mounted are gone.\n%@", self.reportView.string];
}

- (void)install:(id)sender {
    (void)sender;
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.title = @"Choose a .hwhmod (ZIP or zstd-wrapped ZIP)";
    if ([op runModal] == NSModalResponseOK && op.URL.path) {
        char out[1024] = "";
        NSString *user = [support_dir() stringByAppendingPathComponent:@"mods"];
        int rc = hwh_mod_install_archive(op.URL.path.fileSystemRepresentation, user.UTF8String, out, sizeof out);
        self.reportView.string = (rc == 0)
            ? [NSString stringWithFormat:@"Installed into %@\n", [NSString stringWithUTF8String:out]]
            : [NSString stringWithFormat:@"Install failed (code %d): not a readable .hwhmod archive or no manifest.\n", rc];
        [self rescan];
    }
}

- (void)openMods:(id)sender {
    (void)sender;
    NSString *user = [support_dir() stringByAppendingPathComponent:@"mods"];
    [NSFileManager.defaultManager createDirectoryAtPath:user withIntermediateDirectories:YES attributes:nil error:nil];
    [NSWorkspace.sharedWorkspace openURL:[NSURL fileURLWithPath:user isDirectory:YES]];
}

/* "New Mod from Asset Edits": the Asset Explorer's non-destructive overlay
 * (the .RF files under mods/user-edits) becomes a proper mod folder whose overrides are the
 * resources that differ from the base containers. */
- (void)newFromEdits:(id)sender {
    (void)sender;
    NSAlert *prompt = [NSAlert new];
    prompt.messageText = @"New mod from Asset Explorer edits";
    prompt.informativeText = @"Mod id (letters, digits, - and _):";
    NSTextField *input = [[NSTextField alloc] initWithFrame:NSMakeRect(0, 0, 240, 24)];
    input.stringValue = @"my-mod";
    prompt.accessoryView = input;
    [prompt addButtonWithTitle:@"Create"];
    [prompt addButtonWithTitle:@"Cancel"];
    if ([prompt runModal] != NSAlertFirstButtonReturn) return;
    NSString *id = input.stringValue;
    NSCharacterSet *allowed = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_"];
    if (!id.length || [id rangeOfCharacterFromSet:[allowed invertedSet]].location != NSNotFound) {
        self.reportView.string = @"Invalid mod id.\n";
        return;
    }
    NSArray<NSString *> *files = list_dir(@"mods/user-edits", @"rf");
    if (!files.count) {
        self.reportView.string = @"No Asset Explorer edits found (mods/user-edits/*.RF). Edit or import an asset in the Asset Explorer first.\n";
        return;
    }
    NSString *dir = [[support_dir() stringByAppendingPathComponent:@"mods"] stringByAppendingPathComponent:id];
    NSString *resDir = [dir stringByAppendingPathComponent:@"resources"];
    [NSFileManager.defaultManager createDirectoryAtPath:resDir withIntermediateDirectories:YES attributes:nil error:nil];
    NSMutableString *toml = [NSMutableString stringWithFormat:
        @"id = \"%@\"\nname = \"Asset Edits: %@\"\nauthor = \"Hollywood High Creator\"\nversion = \"0.1.0\"\nmin_engine_version = \"0.9.1\"\n", id, id];
    int novr = 0;
    for (NSString *rf in files) {
        NSString *container = rf.lastPathComponent;
        hwh_rf_file_t base, edited;
        NSString *basePath = nil;
        for (NSString *root in @[@"iso_extract", @"extracted", @"hollywood95"]) {
            NSString *p = [root stringByAppendingPathComponent:container];
            if (file_exists(p)) { basePath = p; break; }
        }
        if (hwh_rf_open(rf.fileSystemRepresentation, &edited) != 0) continue;
        int haveBase = basePath && hwh_rf_open(basePath.fileSystemRepresentation, &base) == 0;
        NSString *stem = container.stringByDeletingPathExtension;
        for (int i = 0; i < edited.count; i++) {
            const hwh_rf_entry_t *e = &edited.entries[i];
            const hwh_rf_entry_t *b = haveBase ? hwh_rf_find(&base, e->type_code, e->id) : NULL;
            int same = b && b->data_len == e->data_len && !memcmp(base.buf + b->data_offset, edited.buf + e->data_offset, e->data_len);
            if (same) continue;
            /* the type's printable characters keep the file name readable ("snd " → "snd") */
            char t[5] = { 0 };
            for (int k = 0; k < 4; k++) t[k] = isprint((unsigned char)e->type_code[k]) && !isspace((unsigned char)e->type_code[k]) ? e->type_code[k] : '_';
            NSString *file = [NSString stringWithFormat:@"%@_%s_%d.bin", stem, t, e->id];
            if (!write_bytes([resDir stringByAppendingPathComponent:file], edited.buf + e->data_offset, e->data_len)) continue;
            [toml appendFormat:@"\n[[override]]\ncontainer = \"%@\"\ntype = \"%s\"\nid = %d\nfile = \"resources/%@\"\n", container, e->type_code, e->id, file];
            novr++;
        }
        if (haveBase) hwh_rf_close(&base);
        hwh_rf_close(&edited);
    }
    [[toml dataUsingEncoding:NSUTF8StringEncoding] writeToFile:[dir stringByAppendingPathComponent:@"mod.toml"] atomically:YES];
    self.reportView.string = [NSString stringWithFormat:@"Created %@ with %d override(s) from the Asset Explorer overlay. Enable it, then Apply & Reload.\n", dir, novr];
    [self rescan];
}

- (void)exportBundle:(id)sender {
    (void)sender;
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.title = @"Choose the play to bundle";
    op.allowedContentTypes = @[[UTType typeWithFilenameExtension:@"hhi"]];
    if ([op runModal] != NSModalResponseOK || !op.URL.path) return;
    std::vector<hwh_mod_t> mods;
    for (NSNumber *idx in self.order) {
        const hwh_mod_t &m = g_all[(size_t)idx.unsignedIntegerValue];
        if ([self isEnabled:m]) mods.push_back(m);
    }
    NSSavePanel *sp = [NSSavePanel savePanel];
    sp.title = @"Export play + mods as one .hwhmod";
    sp.allowedContentTypes = @[[UTType typeWithFilenameExtension:@"hwhmod"]];
    sp.nameFieldStringValue = [NSString stringWithFormat:@"%@-bundle.hwhmod", op.URL.path.lastPathComponent.stringByDeletingPathExtension];
    if ([sp runModal] != NSModalResponseOK || !sp.URL.path) return;
    int rc = hwh_mods_export_bundle(op.URL.path.fileSystemRepresentation, mods.data(), (int)mods.size(), sp.URL.path.fileSystemRepresentation);
    self.reportView.string = (rc == 0)
        ? [NSString stringWithFormat:@"Bundle written: %@ (play + %lu mod(s), bundle.json load order). Install it like any .hwhmod.\n", sp.URL.path, (unsigned long)mods.size()]
        : @"Bundle export failed.\n";
}

@end

/* hot reload: a change under the mods folders — an author editing a mod —
 * re-applies the enabled mods once the writes settle (the Mod Manager's
 * filesChanged). The compose folder's own writes are this program's and do
 * not count. */
static void mods_watch_cb(ConstFSEventStreamRef s, void *info, size_t n, void *paths, const FSEventStreamEventFlags flags[], const FSEventStreamEventId ids[]) {
    (void)s; (void)info; (void)flags; (void)ids;
    char **p = (char **)paths;
    NSMutableArray<NSString *> *rel = [NSMutableArray array];
    for (size_t i = 0; i < n; i++) {
        NSString *path = [NSString stringWithUTF8String:p[i]];
        if (![path containsString:@"/.compose"] && ![path hasSuffix:@".compose"]) [rel addObject:path];
    }
    if (rel.count) dispatch_async(dispatch_get_main_queue(), ^{ [g_mm filesChanged:rel]; });
}
extern "C" void hwh_start_mods_watcher(void) {
    static BOOL started;
    if (started) return;
    started = YES;
    NSMutableArray *paths = [NSMutableArray array];
    for (NSString *d in mod_dirs()) [paths addObject:d.stringByStandardizingPath];
    if (!paths.count) return;
    FSEventStreamContext ctx = {0, NULL, NULL, NULL, NULL};
    FSEventStreamRef stream = FSEventStreamCreate(kCFAllocatorDefault, mods_watch_cb, &ctx, (__bridge CFArrayRef)paths,
                                                  kFSEventStreamEventIdSinceNow, 0.5, kFSEventStreamCreateFlagFileEvents | kFSEventStreamCreateFlagNoDefer);
    if (!stream) return;
    FSEventStreamScheduleWithRunLoop(stream, CFRunLoopGetMain(), kCFRunLoopDefaultMode);
    FSEventStreamStart(stream);
}

/* ══════════════════════════ entry points ══════════════════════════ */
extern "C" {

void hwh_app_show_launcher(void) {
    @autoreleasepool {
        if (!g_launcher) { g_launcher = [HWHLauncherController new]; [g_launcher buildUI]; }
        [g_launcher sync];
        const char *autoPlay = getenv("HWH_LAUNCH_PLAY");   /* the harness: launch a library play as the button would */
        if (autoPlay && *autoPlay) [g_launcher performSelector:@selector(autoLaunch:) withObject:[NSString stringWithUTF8String:autoPlay] afterDelay:1.0];
        [g_launcher.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

void hwh_app_show_tts_settings(void) {
    @autoreleasepool {
        if (!g_tts) { g_tts = [HWHTTSController new]; [g_tts buildUI]; }
        [g_tts reload];
        [g_tts.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

void hwh_app_show_mod_manager(void) {
    @autoreleasepool {
        if (!g_mm) { g_mm = [HWHModManagerController new]; [g_mm buildUI]; }
        { extern void hwh_start_mods_watcher(void); hwh_start_mods_watcher(); }   /* hot reload during editing */
        [g_mm show];
        /* the harness: HWH_MM_DRAG=<from>:<to> reorders as a drop of row <from> on row <to> would */
        const char *drag = getenv("HWH_MM_DRAG");
        if (drag && *drag) {
            int from = 0, to = 0;
            if (sscanf(drag, "%d:%d", &from, &to) == 2) [g_mm moveRow:from toRow:to];
        }
    }
}

} /* extern "C" */
