/* audio_dsp.h — R-08 Sound Upscaling DSP & R-07 Dual-Stream Sample-Accurate Audio Tap.
 *
 * Features:
 * - High-precision 16-tap Blackman-windowed sinc polyphase resampling (22,254 Hz -> 48 kHz / 96 kHz)
 * - DC-offset removal (1-pole high-pass @ 20 Hz)
 * - Buffer-boundary de-clicking (smooth micro-ramp across discontinuities)
 * - Gentle parametric warmth EQ (low-shelf warmth + presence + anti-aliasing rolloff)
 * - Optional subtle stereo Theater room ambience (early reflections + decorrelated Schroeder reverb)
 * - Optional toggleable neural-inspired speech super-resolution / denoising pass (gate + harmonic exciter)
 * - Dual-stream synchronized stereo 48 kHz tap mixing SFX/music (mmsystem) + speech (SoftVoice/TTS)
 *   for R-07 MP4/WebM recording with zero drift.
 */
#ifndef HWH_AUDIO_DSP_H
#define HWH_AUDIO_DSP_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    int enabled;             /* master audio upscaling toggle (0 = authentic raw 22,254 Hz) */
    int target_rate;         /* 48000 or 96000 (default 48000) */
    int dc_remove;           /* 1 = remove DC offset */
    int declick;             /* 1 = smooth buffer boundaries */
    int warmth_eq;           /* 1 = gentle parametric warmth EQ */
    int room_ambience;       /* 1 = subtle Theater stereo room ambience (0..100 strength via room_mix) */
    float room_mix;          /* 0.0..0.5 (default 0.14) */
    int speech_enhance;      /* 1 = speech super-resolution / denoising pass */
    float master_volume;     /* 0.0..1.5 (default 1.0) */
} hwh_audio_dsp_config_t;

void hwh_audio_dsp_default_config(hwh_audio_dsp_config_t *cfg);
void hwh_audio_dsp_set_config(const hwh_audio_dsp_config_t *cfg);
void hwh_audio_dsp_get_config(hwh_audio_dsp_config_t *out);

typedef struct hwh_audio_dsp_state hwh_audio_dsp_state_t;

hwh_audio_dsp_state_t *hwh_audio_dsp_create(int is_speech_stream);
void hwh_audio_dsp_destroy(hwh_audio_dsp_state_t *st);
void hwh_audio_dsp_reset(hwh_audio_dsp_state_t *st);

/* Process mono/stereo 16-bit or 8-bit PCM at `in_rate` into interleaved stereo
 * 16-bit LE PCM at `out_rate` (written into `out_stereo`, capacity `max_out_frames`).
 * Returns number of output stereo frames produced. */
size_t hwh_audio_dsp_process(hwh_audio_dsp_state_t *st,
                             const uint8_t *in_pcm, size_t in_bytes,
                             int in_rate, int in_channels, int in_bits,
                             int16_t *out_stereo, size_t max_out_frames,
                             int out_rate);

/* ── R-07 Dual-Stream Audio Recording Tap (48 kHz stereo int16) ── */
enum { HWH_AUDIO_STREAM_SFX = 0, HWH_AUDIO_STREAM_SPEECH = 1 };

typedef void (*hwh_audio_tap_fn)(const int16_t *stereo_48k, size_t frames, uint32_t ts_ms, void *ctx);

void hwh_audio_tap_set(hwh_audio_tap_fn fn, void *ctx);
/* Called from mmsystem_mac.c (SFX/music) and svtts_mac.c (speech) whenever PCM plays */
void hwh_audio_tap_push(int stream_id, const uint8_t *pcm, size_t bytes,
                        int sample_rate, int channels, int bits, uint32_t ts_ms);

/* Self-test verifying polyphase resampler, DC removal, EQ, reverb, and dual-stream mix. */
int hwh_audio_dsp_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_AUDIO_DSP_H */
