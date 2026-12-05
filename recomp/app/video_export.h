/* video_export.h — R-07 Native MP4/WebM Recording & Export + R-08 A/V Settings UI. */
#ifndef HWH_VIDEO_EXPORT_H
#define HWH_VIDEO_EXPORT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

enum { HWH_VID_FMT_MP4 = 0, HWH_VID_FMT_WEBM = 1 };

typedef struct {
    int format;          /* HWH_VID_FMT_MP4 or HWH_VID_FMT_WEBM */
    int width;           /* 640, 1280, 1920, 3840 */
    int height;          /* 460, 920, 1080, 2160 */
    int fps;             /* 30, 60, 90, 120 */
    int bitrate_kbps;    /* e.g. 2500, 6000, 12000, 25000 */
    int aspect_mode;     /* HWH_ASPECT_* */
} hwh_video_export_opts_t;

/* Called from main_arm64.c after each 30 Hz hwh_metal_present() */
void hwh_video_recorder_on_frame(uint32_t guest_ms);
/* R-07 offline render: stamp by GUEST time — the engine does not pump every
 * guest tick, so a present-k-at-k/fps movie would run fast. Missing frames
 * are back-filled with the held picture; the movie stays real-time and the
 * audio track stays sample-locked to it. new_frame = 0 for a present whose
 * picture is the last one recorded: the audio alone advances to guest_ms.
 * Returns 1 when a frame was appended. */
int  hwh_video_recorder_on_guest_frame(uint32_t guest_ms, int new_frame);
int  hwh_video_recorder_is_active(void);
int  hwh_video_recorder_start(const char *out_path, const hwh_video_export_opts_t *opts);
int  hwh_video_recorder_stop(void);

/* Native AppKit dialogs (R-07 & R-08) */
void hwh_app_show_video_export(void);
void hwh_app_toggle_live_recording(void);
void hwh_app_show_av_settings(void);

/* Headless verification test for R-07 (MP4 VideoToolbox + WebM VP9/Opus with audio) */
int  hwh_video_export_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_VIDEO_EXPORT_H */
