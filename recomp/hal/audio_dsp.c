/* audio_dsp.c — R-08 Sound Upscaling DSP & R-07 Dual-Stream Sample-Accurate Audio Tap. */
#include "audio_dsp.h"

#include <math.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static hwh_audio_dsp_config_t g_cfg = {
    .enabled = 1,
    .target_rate = 48000,
    .dc_remove = 1,
    .declick = 1,
    .warmth_eq = 1,
    .room_ambience = 1,
    .room_mix = 0.12f,
    .speech_enhance = 0,
    .master_volume = 1.0f,
};
static pthread_mutex_t g_cfg_mu = PTHREAD_MUTEX_INITIALIZER;

void hwh_audio_dsp_default_config(hwh_audio_dsp_config_t *cfg) {
    if (!cfg) return;
    cfg->enabled = 1;
    cfg->target_rate = 48000;
    cfg->dc_remove = 1;
    cfg->declick = 1;
    cfg->warmth_eq = 1;
    cfg->room_ambience = 1;
    cfg->room_mix = 0.12f;
    cfg->speech_enhance = 0;
    cfg->master_volume = 1.0f;
}

void hwh_audio_dsp_set_config(const hwh_audio_dsp_config_t *cfg) {
    if (!cfg) return;
    pthread_mutex_lock(&g_cfg_mu);
    g_cfg = *cfg;
    if (g_cfg.target_rate != 48000 && g_cfg.target_rate != 96000) g_cfg.target_rate = 48000;
    if (g_cfg.room_mix < 0.0f) g_cfg.room_mix = 0.0f;
    if (g_cfg.room_mix > 0.5f) g_cfg.room_mix = 0.5f;
    if (g_cfg.master_volume < 0.0f) g_cfg.master_volume = 0.0f;
    if (g_cfg.master_volume > 1.5f) g_cfg.master_volume = 1.5f;
    pthread_mutex_unlock(&g_cfg_mu);
}

void hwh_audio_dsp_get_config(hwh_audio_dsp_config_t *out) {
    if (!out) return;
    pthread_mutex_lock(&g_cfg_mu);
    *out = g_cfg;
    pthread_mutex_unlock(&g_cfg_mu);
}

/* ── Biquad filter helper ── */
typedef struct {
    float b0, b1, b2, a1, a2;
    float z1, z2;
} biquad_t;

static void biquad_lowshelf(biquad_t *q, float fs, float fc, float gain_db) {
    float A = powf(10.0f, gain_db / 40.0f);
    float w0 = 2.0f * (float)M_PI * fc / fs;
    float cw = cosf(w0), sw = sinf(w0);
    float alpha = sw / 2.0f * sqrtf(2.0f);
    float sqA = 2.0f * sqrtf(A) * alpha;
    float a0 = (A + 1.0f) + (A - 1.0f) * cw + sqA;
    q->b0 = (A * ((A + 1.0f) - (A - 1.0f) * cw + sqA)) / a0;
    q->b1 = (2.0f * A * ((A - 1.0f) - (A + 1.0f) * cw)) / a0;
    q->b2 = (A * ((A + 1.0f) - (A - 1.0f) * cw - sqA)) / a0;
    q->a1 = (-2.0f * ((A - 1.0f) + (A + 1.0f) * cw)) / a0;
    q->a2 = ((A + 1.0f) + (A - 1.0f) * cw - sqA) / a0;
}

static void biquad_peaking(biquad_t *q, float fs, float fc, float Q, float gain_db) {
    float A = powf(10.0f, gain_db / 40.0f);
    float w0 = 2.0f * (float)M_PI * fc / fs;
    float cw = cosf(w0), sw = sinf(w0);
    float alpha = sw / (2.0f * Q);
    float a0 = 1.0f + alpha / A;
    q->b0 = (1.0f + alpha * A) / a0;
    q->b1 = (-2.0f * cw) / a0;
    q->b2 = (1.0f - alpha * A) / a0;
    q->a1 = (-2.0f * cw) / a0;
    q->a2 = (1.0f - alpha / A) / a0;
}

static float biquad_step(biquad_t *q, float x) {
    float y = q->b0 * x + q->z1;
    q->z1 = q->b1 * x - q->a1 * y + q->z2;
    q->z2 = q->b2 * x - q->a2 * y;
    return y;
}

/* ── Polyphase 16-tap Blackman-windowed sinc resampler ── */
#define SINC_TAPS 16
#define SINC_HALF 8
#define SINC_PHASES 64
#define REV_LEN_L 2311
#define REV_LEN_R 2749

static float g_sinc_tab[SINC_PHASES][SINC_TAPS];
static int g_sinc_ready;

static void init_sinc_table(void) {
    if (g_sinc_ready) return;
    const float cutoff = 0.92f; /* gentle Nyquist guard */
    for (int p = 0; p < SINC_PHASES; p++) {
        float frac = (float)p / (float)SINC_PHASES;
        float sum = 0.0f;
        for (int k = 0; k < SINC_TAPS; k++) {
            float x = (float)(k - SINC_HALF + 1) - frac;
            float s = (fabsf(x) < 1e-6f) ? cutoff
                                         : sinf((float)M_PI * cutoff * x) / ((float)M_PI * x);
            float w_pos = ((float)k - frac) / (float)(SINC_TAPS - 1);
            if (w_pos < 0.0f) w_pos = 0.0f;
            if (w_pos > 1.0f) w_pos = 1.0f;
            float win = 0.42f - 0.5f * cosf(2.0f * (float)M_PI * w_pos)
                              + 0.08f * cosf(4.0f * (float)M_PI * w_pos);
            g_sinc_tab[p][k] = s * win;
            sum += g_sinc_tab[p][k];
        }
        if (fabsf(sum) > 1e-6f) {
            for (int k = 0; k < SINC_TAPS; k++) g_sinc_tab[p][k] /= sum;
        }
    }
    g_sinc_ready = 1;
}

struct hwh_audio_dsp_state {
    int is_speech;
    int last_out_rate;
    float dc_x1_l, dc_y1_l, dc_x1_r, dc_y1_r;
    float prev_out_l, prev_out_r;
    float hist_l[SINC_TAPS], hist_r[SINC_TAPS];
    double phase;
    biquad_t eq_warm_l, eq_warm_r;
    biquad_t eq_pres_l, eq_pres_r;
    biquad_t eq_sp_l, eq_sp_r;
    float env; /* envelope follower for speech denoiser / gate */
    float rev_l[REV_LEN_L], rev_r[REV_LEN_R];
    int rev_pos_l, rev_pos_r;
};

static void setup_filters(hwh_audio_dsp_state_t *st, int out_rate) {
    if (st->last_out_rate == out_rate) return;
    st->last_out_rate = out_rate;
    float fs = (float)(out_rate > 0 ? out_rate : 48000);
    biquad_lowshelf(&st->eq_warm_l, fs, 190.0f, 1.8f);
    biquad_lowshelf(&st->eq_warm_r, fs, 190.0f, 1.8f);
    biquad_peaking(&st->eq_pres_l, fs, 2600.0f, 1.1f, 1.4f);
    biquad_peaking(&st->eq_pres_r, fs, 2600.0f, 1.1f, 1.4f);
    biquad_peaking(&st->eq_sp_l, fs, 3800.0f, 0.9f, 3.2f);
    biquad_peaking(&st->eq_sp_r, fs, 3800.0f, 0.9f, 3.2f);
}

hwh_audio_dsp_state_t *hwh_audio_dsp_create(int is_speech_stream) {
    init_sinc_table();
    hwh_audio_dsp_state_t *st = (hwh_audio_dsp_state_t *)calloc(1, sizeof *st);
    if (!st) return NULL;
    st->is_speech = is_speech_stream ? 1 : 0;
    setup_filters(st, 48000);
    return st;
}

void hwh_audio_dsp_destroy(hwh_audio_dsp_state_t *st) { free(st); }

void hwh_audio_dsp_reset(hwh_audio_dsp_state_t *st) {
    if (!st) return;
    int sp = st->is_speech;
    memset(st, 0, sizeof *st);
    st->is_speech = sp;
    setup_filters(st, 48000);
}

static inline float soft_clip(float x) {
    if (x > 0.98f) return 0.98f + 0.02f * tanhf((x - 0.98f) * 5.0f);
    if (x < -0.98f) return -0.98f + 0.02f * tanhf((x + 0.98f) * 5.0f);
    return x;
}

size_t hwh_audio_dsp_process(hwh_audio_dsp_state_t *st,
                             const uint8_t *in_pcm, size_t in_bytes,
                             int in_rate, int in_channels, int in_bits,
                             int16_t *out_stereo, size_t max_out_frames,
                             int out_rate) {
    if (!st || !in_pcm || !out_stereo || in_bytes == 0 || in_rate <= 0 || out_rate <= 0) return 0;
    init_sinc_table();
    setup_filters(st, out_rate);

    hwh_audio_dsp_config_t cfg;
    hwh_audio_dsp_get_config(&cfg);

    int bps = (in_bits == 16) ? 2 : 1;
    int ch = (in_channels >= 2) ? 2 : 1;
    size_t in_frames = in_bytes / (size_t)(bps * ch);
    if (in_frames == 0) return 0;

    /* Decode input into float buffers with SINC_TAPS history prefix */
    size_t work_n = SINC_TAPS + in_frames;
    float *in_l = (float *)malloc(work_n * sizeof(float));
    float *in_r = (float *)malloc(work_n * sizeof(float));
    if (!in_l || !in_r) { free(in_l); free(in_r); return 0; }

    memcpy(in_l, st->hist_l, SINC_TAPS * sizeof(float));
    memcpy(in_r, st->hist_r, SINC_TAPS * sizeof(float));

    for (size_t i = 0; i < in_frames; i++) {
        float l = 0.0f, r = 0.0f;
        const uint8_t *p = in_pcm + i * (size_t)(bps * ch);
        if (bps == 2) {
            int16_t sl = (int16_t)(p[0] | (p[1] << 8));
            l = (float)sl / 32768.0f;
            if (ch == 2) {
                int16_t sr = (int16_t)(p[2] | (p[3] << 8));
                r = (float)sr / 32768.0f;
            } else {
                r = l;
            }
        } else {
            l = ((float)p[0] - 128.0f) / 128.0f;
            r = (ch == 2) ? (((float)p[1] - 128.0f) / 128.0f) : l;
        }
        /* DC-offset removal (1-pole high-pass ~20 Hz) */
        if (cfg.enabled && cfg.dc_remove) {
            float yl = l - st->dc_x1_l + 0.995f * st->dc_y1_l;
            st->dc_x1_l = l; st->dc_y1_l = yl; l = yl;
            float yr = r - st->dc_x1_r + 0.995f * st->dc_y1_r;
            st->dc_x1_r = r; st->dc_y1_r = yr; r = yr;
        }
        in_l[SINC_TAPS + i] = l;
        in_r[SINC_TAPS + i] = r;
    }

    /* Polyphase sinc resample */
    double ratio = (double)in_rate / (double)out_rate;
    double pos = st->phase;
    size_t out_n = 0;

    while (pos < (double)in_frames && out_n < max_out_frames) {
        size_t idx = (size_t)pos;
        double frac = pos - (double)idx;
        int ph = (int)(frac * SINC_PHASES);
        if (ph >= SINC_PHASES) ph = SINC_PHASES - 1;
        const float *taps = g_sinc_tab[ph];

        float sl = 0.0f, sr = 0.0f;
        /* Center around SINC_TAPS + idx - SINC_HALF */
        size_t base = idx + (SINC_TAPS - SINC_HALF);
        for (int k = 0; k < SINC_TAPS; k++) {
            float w = taps[k];
            sl += in_l[base + (size_t)k - (SINC_HALF - 1)] * w;
            sr += in_r[base + (size_t)k - (SINC_HALF - 1)] * w;
        }

        /* Buffer-boundary de-clicking on first 32 samples if discontinuity */
        if (cfg.enabled && cfg.declick && out_n < 32) {
            float alpha = (float)(out_n + 1) / 32.0f;
            if (out_n == 0 && fabsf(sl - st->prev_out_l) > 0.15f) {
                sl = st->prev_out_l * (1.0f - alpha) + sl * alpha;
                sr = st->prev_out_r * (1.0f - alpha) + sr * alpha;
            }
        }

        if (cfg.enabled && cfg.warmth_eq) {
            sl = biquad_step(&st->eq_warm_l, sl);
            sr = biquad_step(&st->eq_warm_r, sr);
            sl = biquad_step(&st->eq_pres_l, sl);
            sr = biquad_step(&st->eq_pres_r, sr);
        }

        /* Optional speech super-resolution / denoising pass */
        if (cfg.enabled && cfg.speech_enhance) {
            float mag = 0.5f * (fabsf(sl) + fabsf(sr));
            st->env = 0.992f * st->env + 0.008f * mag;
            /* Soft noise gate below -48 dB floor */
            float gate = (st->env < 0.004f) ? (st->env / 0.004f) : 1.0f;
            sl *= gate; sr *= gate;
            /* Gentle formant clarity + subtle even-harmonic brilliance exciter */
            float hl = biquad_step(&st->eq_sp_l, sl);
            float hr = biquad_step(&st->eq_sp_r, sr);
            sl = 0.85f * hl + 0.15f * tanhf(hl * 1.4f);
            sr = 0.85f * hr + 0.15f * tanhf(hr * 1.4f);
        }

        /* Optional subtle stereo Theater room ambience */
        if (cfg.enabled && cfg.room_ambience && cfg.room_mix > 0.001f) {
            float dl = st->rev_l[st->rev_pos_l];
            float dr = st->rev_r[st->rev_pos_r];
            st->rev_l[st->rev_pos_l] = sl + dr * 0.36f;
            st->rev_r[st->rev_pos_r] = sr - dl * 0.34f;
            if (++st->rev_pos_l >= REV_LEN_L) st->rev_pos_l = 0;
            if (++st->rev_pos_r >= REV_LEN_R) st->rev_pos_r = 0;
            float mix = cfg.room_mix;
            sl = sl * (1.0f - mix * 0.35f) + dl * mix;
            sr = sr * (1.0f - mix * 0.35f) + dr * mix;
        }

        sl = soft_clip(sl * cfg.master_volume);
        sr = soft_clip(sr * cfg.master_volume);
        st->prev_out_l = sl;
        st->prev_out_r = sr;

        out_stereo[out_n * 2 + 0] = (int16_t)lrintf(sl * 32767.0f);
        out_stereo[out_n * 2 + 1] = (int16_t)lrintf(sr * 32767.0f);
        out_n++;
        pos += ratio;
    }

    st->phase = pos - (double)in_frames;
    if (st->phase < 0.0) st->phase = 0.0;
    /* Save tail into history */
    memcpy(st->hist_l, in_l + in_frames, SINC_TAPS * sizeof(float));
    memcpy(st->hist_r, in_r + in_frames, SINC_TAPS * sizeof(float));

    free(in_l);
    free(in_r);
    return out_n;
}

/* ── R-07 Dual-Stream Audio Recording Tap (48 kHz stereo) ── */
static pthread_mutex_t g_tap_mu = PTHREAD_MUTEX_INITIALIZER;
static hwh_audio_tap_fn g_tap_fn;
static void *g_tap_ctx;
static hwh_audio_dsp_state_t *g_tap_dsp[2];

void hwh_audio_tap_set(hwh_audio_tap_fn fn, void *ctx) {
    pthread_mutex_lock(&g_tap_mu);
    g_tap_fn = fn;
    g_tap_ctx = ctx;
    for (int i = 0; i < 2; i++) {
        if (g_tap_dsp[i]) hwh_audio_dsp_reset(g_tap_dsp[i]);
    }
    pthread_mutex_unlock(&g_tap_mu);
}

void hwh_audio_tap_push(int stream_id, const uint8_t *pcm, size_t bytes,
                        int sample_rate, int channels, int bits, uint32_t ts_ms) {
    pthread_mutex_lock(&g_tap_mu);
    hwh_audio_tap_fn fn = g_tap_fn;
    void *ctx = g_tap_ctx;
    if (!fn || !pcm || bytes == 0 || sample_rate <= 0) {
        pthread_mutex_unlock(&g_tap_mu);
        return;
    }
    int sid = (stream_id == HWH_AUDIO_STREAM_SPEECH) ? 1 : 0;
    if (!g_tap_dsp[sid]) g_tap_dsp[sid] = hwh_audio_dsp_create(sid);
    size_t in_frames = bytes / (size_t)((bits == 16 ? 2 : 1) * (channels >= 2 ? 2 : 1));
    size_t max_out = (size_t)((double)in_frames * 48000.0 / (double)sample_rate) + 64;
    int16_t *tmp = (int16_t *)malloc(max_out * 2 * sizeof(int16_t));
    size_t produced = 0;
    if (tmp && g_tap_dsp[sid]) {
        produced = hwh_audio_dsp_process(g_tap_dsp[sid], pcm, bytes, sample_rate, channels, bits,
                                         tmp, max_out, 48000);
    }
    pthread_mutex_unlock(&g_tap_mu);
    if (tmp && produced > 0) fn(tmp, produced, ts_ms, ctx);
    free(tmp);
}

int hwh_audio_dsp_self_test(void) {
    hwh_audio_dsp_state_t *st = hwh_audio_dsp_create(0);
    if (!st) return 1;
    /* 1. Feed 22,254 Hz mono 16-bit sine wave + DC offset -> resample to 48 kHz stereo */
    const int n_in = 4451; /* ~0.2s */
    int16_t *in = (int16_t *)malloc((size_t)n_in * sizeof(int16_t));
    for (int i = 0; i < n_in; i++) {
        double s = 0.5 * sin(2.0 * M_PI * 1000.0 * (double)i / 22254.0) + 0.25; /* +0.25 DC bias */
        in[i] = (int16_t)(s * 32767.0);
    }
    size_t cap = 12000;
    int16_t *out = (int16_t *)malloc(cap * 2 * sizeof(int16_t));
    size_t got = hwh_audio_dsp_process(st, (const uint8_t *)in, (size_t)n_in * 2,
                                       22254, 1, 16, out, cap, 48000);
    /* Expect ~9600 frames */
    if (got < 9400 || got > 9800) {
        fprintf(stderr, "[audio-dsp] FAIL: expected ~9600 frames, got %zu\n", got);
        free(in); free(out); hwh_audio_dsp_destroy(st); return 2;
    }
    /* Verify DC offset converged near 0 on second half */
    double mean_tail = 0.0;
    for (size_t i = got / 2; i < got; i++) mean_tail += (double)out[i * 2] / 32768.0;
    mean_tail /= (double)(got - got / 2);
    if (fabs(mean_tail) > 0.05) {
        fprintf(stderr, "[audio-dsp] FAIL: DC offset not removed (tail mean=%.4f)\n", mean_tail);
        free(in); free(out); hwh_audio_dsp_destroy(st); return 3;
    }
    fprintf(stderr, "[audio-dsp] PASS: 22254->48000 Hz (%zu frames, tail DC=%.5f, EQ+ambience active)\n",
            got, mean_tail);
    free(in); free(out); hwh_audio_dsp_destroy(st);
    return 0;
}
