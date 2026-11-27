/* main.c — Stage-1 bring-up: window or headless, 30 Hz integer tick, the
 * deterministic test pattern, the capture seam (tNNNNN.png, PLAN §9.7), and
 * the Metal presenter. No game logic yet — that arrives with the Stage-2
 * lift. Wall-clock is used ONLY to pace presentation, never for state. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>

#include "../hal/win16.h"
#include "../hal/audio.h"
#include "../present/metal_present.h"
#include "app_shell.h"

#define W 640
#define H 460

static uint8_t g_idx[W * H];
static uint8_t g_pal[256 * 4];

static void build_palette(void) {
    /* Deterministic identity-ish ramp: blue axis = index, green = index/2,
     * red ramp down; index 0 black, 255 near-white. Visible, tickless. */
    for (int i = 0; i < 256; i++) {
        g_pal[i * 4 + 0] = (uint8_t)i;              /* B */
        g_pal[i * 4 + 1] = (uint8_t)(i / 2);        /* G */
        g_pal[i * 4 + 2] = (uint8_t)(255 - i);      /* R */
        g_pal[i * 4 + 3] = 0xFF;                    /* A */
    }
}

static void build_pattern(int tick) {
    /* Deterministic: a white bar sweeping on the index gradient. Position is
     * pure function of the tick; identical ticks render identical frames. */
    const int bar_w = 16;
    const int bar_x = (tick * 8) % (W + bar_w) - bar_w;
    for (int y = 0; y < H; y++) {
        uint8_t *row = g_idx + (size_t)y * W;
        for (int x = 0; x < W; x++) {
            uint8_t v = (uint8_t)((x / 4 + y / 4) & 0xFF);
            if (x >= bar_x && x < bar_x + bar_w)
                v = 0xFF;
            row[x] = v;
        }
    }
}

int main(int argc, char **argv) {
    int frames = 90;            /* 3 s at 30 Hz */
    int headless = 0;
    const char *capture = NULL;
    const char *play = NULL;

    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "--present-frames") && i + 1 < argc) frames = atoi(argv[++i]);
        else if (!strcmp(argv[i], "--capture") && i + 1 < argc) capture = argv[++i];
        else if (!strcmp(argv[i], "--headless")) headless = 1;
        else if (!strcmp(argv[i], "--audio-tone")) { return hal_audio_test_tone(0.5f); }
        else if (!strcmp(argv[i], "--play") && i + 1 < argc) play = argv[++i];
        else { fprintf(stderr, "unknown arg: %s\n", argv[i]); return 1; }
    }
    if (play)
        fprintf(stderr, "note: --play %s accepted; play loading arrives with "
                        "the Stage-2 lift\n", play);

    if (headless) {
        if (hwh_metal_init(NULL) != 0) { fprintf(stderr, "metal init failed\n"); return 1; }
    } else {
        hwh_app_open_window(W, H, "Hollywood High — recomp (Stage 1)");
        if (hwh_metal_init(hwh_app_view()) != 0) { fprintf(stderr, "metal init failed\n"); return 1; }
    }

    build_palette();
    hwh_metal_set_palette(g_pal);
    hwh_metal_set_capture(capture != NULL);

    for (uint32_t t = 0; t < (uint32_t)frames; t++) {
        hal_set_tick(t);
        build_pattern((int)t);
        if (hwh_metal_present(g_idx) != 0) { fprintf(stderr, "present failed @%u\n", t); return 2; }
        if (capture) {
            char path[512];
            snprintf(path, sizeof path, "%s/t%05u.png", capture, t);
            /* BGRA (Metal) -> RGB for the PNG */
            static uint8_t rgb[W * H * 3];
            const uint8_t *bgra = hwh_metal_last_bgra();
            for (int i = 0; i < W * H; i++) {
                rgb[i * 3 + 0] = bgra[i * 4 + 2];
                rgb[i * 3 + 1] = bgra[i * 4 + 1];
                rgb[i * 3 + 2] = bgra[i * 4 + 0];
            }
            if (hwh_write_png(path, rgb, W, H) != 0) {
                fprintf(stderr, "capture write failed: %s\n", path);
                return 3;
            }
        }
        /* Pacing only: never game state. */
        usleep(33000);
        hwh_app_pump(0.001);
    }

    printf("presented %u ticks @30 Hz (%s)%s%s\n", (unsigned)frames,
           headless ? "headless" : "windowed",
           capture ? " capture=" : "", capture ? capture : "");
    hwh_metal_shutdown();
    return 0;
}
