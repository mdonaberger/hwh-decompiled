/* audio_linux.c — Linux PCM output via dlopen'd PulseAudio (PipeWire) or ALSA. */
#include "audio_linux.h"

#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ── PulseAudio simple API (libpulse-simple.so.0) ── */
#define HWH_PA_SAMPLE_U8       0
#define HWH_PA_SAMPLE_S16LE    3
#define HWH_PA_STREAM_PLAYBACK 1

typedef struct pa_simple pa_simple;
typedef struct {
    int format;
    uint32_t rate;
    uint8_t channels;
} hwh_pa_sample_spec;

typedef struct {
    uint32_t maxlength;
    uint32_t tlength;
    uint32_t prebuf;
    uint32_t minreq;
    uint32_t fragsize;
} hwh_pa_buffer_attr;

typedef pa_simple *(*fn_pa_simple_new)(const char *, const char *, int,
    const char *, const char *, const hwh_pa_sample_spec *, const void *,
    const hwh_pa_buffer_attr *, int *);
typedef int  (*fn_pa_simple_write)(pa_simple *, const void *, size_t, int *);
typedef int  (*fn_pa_simple_drain)(pa_simple *, int *);
typedef int  (*fn_pa_simple_flush)(pa_simple *, int *);
typedef void (*fn_pa_simple_free)(pa_simple *);

static struct {
    int probed;
    int ok;
    fn_pa_simple_new   open;
    fn_pa_simple_write write;
    fn_pa_simple_drain drain;
    fn_pa_simple_flush flush;
    fn_pa_simple_free  close;
} g_pa;

/* ── ALSA PCM API (libasound.so.2) ── */
#define HWH_SND_PCM_STREAM_PLAYBACK       0
#define HWH_SND_PCM_FORMAT_U8             1
#define HWH_SND_PCM_FORMAT_S16_LE         2
#define HWH_SND_PCM_ACCESS_RW_INTERLEAVED 3

typedef struct _snd_pcm snd_pcm_t;
typedef int  (*fn_snd_pcm_open)(snd_pcm_t **, const char *, int, int);
typedef int  (*fn_snd_pcm_set_params)(snd_pcm_t *, int, int, unsigned int,
                                      unsigned int, int, unsigned int);
typedef long (*fn_snd_pcm_writei)(snd_pcm_t *, const void *, unsigned long);
typedef int  (*fn_snd_pcm_prepare)(snd_pcm_t *);
typedef int  (*fn_snd_pcm_drop)(snd_pcm_t *);
typedef int  (*fn_snd_pcm_drain)(snd_pcm_t *);
typedef int  (*fn_snd_pcm_recover)(snd_pcm_t *, int, int);
typedef int  (*fn_snd_pcm_close)(snd_pcm_t *);

static struct {
    int probed;
    int ok;
    fn_snd_pcm_open       open;
    fn_snd_pcm_set_params set_params;
    fn_snd_pcm_writei     writei;
    fn_snd_pcm_prepare    prepare;
    fn_snd_pcm_drop       drop;
    fn_snd_pcm_drain      drain;
    fn_snd_pcm_recover    recover;
    fn_snd_pcm_close      close;
} g_alsa;

static pthread_mutex_t g_dl_mu = PTHREAD_MUTEX_INITIALIZER;

static int load_pulse(void) {
    pthread_mutex_lock(&g_dl_mu);
    if (!g_pa.probed) {
        g_pa.probed = 1;
        void *h = dlopen("libpulse-simple.so.0", RTLD_LAZY);
        if (h) {
            g_pa.open  = (fn_pa_simple_new)dlsym(h, "pa_simple_new");
            g_pa.write = (fn_pa_simple_write)dlsym(h, "pa_simple_write");
            g_pa.drain = (fn_pa_simple_drain)dlsym(h, "pa_simple_drain");
            g_pa.flush = (fn_pa_simple_flush)dlsym(h, "pa_simple_flush");
            g_pa.close = (fn_pa_simple_free)dlsym(h, "pa_simple_free");
            g_pa.ok = g_pa.open && g_pa.write && g_pa.drain && g_pa.flush && g_pa.close;
        }
    }
    int ok = g_pa.ok;
    pthread_mutex_unlock(&g_dl_mu);
    return ok;
}

static int load_alsa(void) {
    pthread_mutex_lock(&g_dl_mu);
    if (!g_alsa.probed) {
        g_alsa.probed = 1;
        void *h = dlopen("libasound.so.2", RTLD_LAZY);
        if (h) {
            g_alsa.open       = (fn_snd_pcm_open)dlsym(h, "snd_pcm_open");
            g_alsa.set_params = (fn_snd_pcm_set_params)dlsym(h, "snd_pcm_set_params");
            g_alsa.writei     = (fn_snd_pcm_writei)dlsym(h, "snd_pcm_writei");
            g_alsa.prepare    = (fn_snd_pcm_prepare)dlsym(h, "snd_pcm_prepare");
            g_alsa.drop       = (fn_snd_pcm_drop)dlsym(h, "snd_pcm_drop");
            g_alsa.drain      = (fn_snd_pcm_drain)dlsym(h, "snd_pcm_drain");
            g_alsa.recover    = (fn_snd_pcm_recover)dlsym(h, "snd_pcm_recover");
            g_alsa.close      = (fn_snd_pcm_close)dlsym(h, "snd_pcm_close");
            g_alsa.ok = g_alsa.open && g_alsa.set_params && g_alsa.writei &&
                        g_alsa.prepare && g_alsa.drop && g_alsa.drain &&
                        g_alsa.recover && g_alsa.close;
        }
    }
    int ok = g_alsa.ok;
    pthread_mutex_unlock(&g_dl_mu);
    return ok;
}

struct hwh_audio_linux {
    int is_pulse;
    pa_simple *pa;
    snd_pcm_t *alsa;
    uint32_t rate;
    uint16_t ch;
    uint16_t bits;
    uint32_t frame_bytes;
    uint8_t *scratch;
    uint32_t scratch_cap;
};

hwh_audio_linux_t *hwh_audio_linux_open(const char *stream_name,
                                        uint32_t rate, uint16_t ch, uint16_t bits) {
    if ((bits != 8 && bits != 16) || !ch || ch > 2 || !rate) return NULL;

    /* Try PulseAudio / PipeWire-Pulse first (mixes multiple streams cleanly). */
    if (load_pulse()) {
        hwh_pa_sample_spec ss;
        ss.format = (bits == 8) ? HWH_PA_SAMPLE_U8 : HWH_PA_SAMPLE_S16LE;
        ss.rate = rate;
        ss.channels = (uint8_t)ch;

        hwh_pa_buffer_attr attr;
        uint32_t bps = rate * (bits / 8u) * ch;
        attr.maxlength = (uint32_t)-1;
        attr.tlength   = (bps / 12u) & ~3u; /* ~83 ms target latency */
        if (attr.tlength < 2048u) attr.tlength = 2048u;
        attr.prebuf    = (uint32_t)-1;
        attr.minreq    = (uint32_t)-1;
        attr.fragsize  = (uint32_t)-1;

        int err = 0;
        pa_simple *pa = g_pa.open(NULL, "Hollywood High", HWH_PA_STREAM_PLAYBACK,
                                  NULL, stream_name ? stream_name : "Audio",
                                  &ss, NULL, &attr, &err);
        if (pa) {
            hwh_audio_linux_t *a = calloc(1, sizeof *a);
            if (!a) { g_pa.close(pa); return NULL; }
            a->is_pulse = 1;
            a->pa = pa;
            a->rate = rate;
            a->ch = ch;
            a->bits = bits;
            a->frame_bytes = (bits / 8u) * ch;
            return a;
        }
    }

    /* Fall back to ALSA default PCM. */
    if (load_alsa()) {
        snd_pcm_t *pcm = NULL;
        if (g_alsa.open(&pcm, "default", HWH_SND_PCM_STREAM_PLAYBACK, 0) == 0 && pcm) {
            int fmt = (bits == 8) ? HWH_SND_PCM_FORMAT_U8 : HWH_SND_PCM_FORMAT_S16_LE;
            if (g_alsa.set_params(pcm, fmt, HWH_SND_PCM_ACCESS_RW_INTERLEAVED,
                                  ch, rate, 1, 80000) == 0) {
                hwh_audio_linux_t *a = calloc(1, sizeof *a);
                if (!a) { g_alsa.close(pcm); return NULL; }
                a->is_pulse = 0;
                a->alsa = pcm;
                a->rate = rate;
                a->ch = ch;
                a->bits = bits;
                a->frame_bytes = (bits / 8u) * ch;
                return a;
            }
            g_alsa.close(pcm);
        }
    }

    return NULL;
}

static const uint8_t *apply_volume(hwh_audio_linux_t *a, const uint8_t *buf,
                                   uint32_t len, float vol) {
    if (vol >= 0.999f) return buf;
    if (len > a->scratch_cap) {
        uint8_t *p = realloc(a->scratch, len);
        if (!p) return buf;
        a->scratch = p;
        a->scratch_cap = len;
    }
    if (a->bits == 16) {
        int32_t scale = (int32_t)(vol * 32768.0f + 0.5f);
        if (scale < 0) scale = 0;
        if (scale > 32768) scale = 32768;
        const int16_t *in = (const int16_t *)buf;
        int16_t *out = (int16_t *)a->scratch;
        uint32_t n = len / 2u;
        for (uint32_t i = 0; i < n; i++)
            out[i] = (int16_t)(((int32_t)in[i] * scale) >> 15);
    } else {
        int32_t scale = (int32_t)(vol * 256.0f + 0.5f);
        if (scale < 0) scale = 0;
        if (scale > 256) scale = 256;
        for (uint32_t i = 0; i < len; i++) {
            int32_t s = ((int32_t)buf[i] - 128) * scale;
            a->scratch[i] = (uint8_t)(128 + (s >> 8));
        }
    }
    return a->scratch;
}

int hwh_audio_linux_write(hwh_audio_linux_t *a, const uint8_t *buf,
                          uint32_t len, float volume) {
    if (!a || !buf || !len) return 0;
    const uint8_t *src = apply_volume(a, buf, len, volume);
    if (a->is_pulse) {
        int err = 0;
        return g_pa.write(a->pa, src, len, &err) < 0 ? -1 : 0;
    }
    unsigned long frames = len / a->frame_bytes;
    const uint8_t *p = src;
    while (frames > 0) {
        long w = g_alsa.writei(a->alsa, p, frames);
        if (w < 0) {
            int r = g_alsa.recover(a->alsa, (int)w, 1);
            if (r < 0) return -1;
            continue;
        }
        p += (unsigned long)w * a->frame_bytes;
        frames -= (unsigned long)w;
    }
    return 0;
}

void hwh_audio_linux_flush(hwh_audio_linux_t *a) {
    if (!a) return;
    if (a->is_pulse) {
        int err = 0;
        g_pa.flush(a->pa, &err);
    } else {
        g_alsa.drop(a->alsa);
        g_alsa.prepare(a->alsa);
    }
}

void hwh_audio_linux_drain(hwh_audio_linux_t *a) {
    if (!a) return;
    if (a->is_pulse) {
        int err = 0;
        g_pa.drain(a->pa, &err);
    } else {
        g_alsa.drain(a->alsa);
    }
}

void hwh_audio_linux_close(hwh_audio_linux_t *a) {
    if (!a) return;
    if (a->is_pulse) {
        int err = 0;
        g_pa.flush(a->pa, &err);
        g_pa.close(a->pa);
    } else {
        g_alsa.drop(a->alsa);
        g_alsa.close(a->alsa);
    }
    free(a->scratch);
    free(a);
}
