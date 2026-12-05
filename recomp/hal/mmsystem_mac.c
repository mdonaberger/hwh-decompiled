/* mmsystem_mac.c — macOS HAL: the MMSYSTEM surface.
 *
 * The engine imports these MMSYSTEM APIs: waveOutOpen / Close /
 * PrepareHeader / UnprepareHeader / Write / Reset / GetPosition /
 * GetNumDevs / GetDevCaps, timeGetTime. They carry the MOVI player's
 * audio: seg089 writes one interleaved chunk per waveOutWrite and the
 * player advances when MM_WOM_DONE (0x3BD) reaches the window it
 * registered (CALLBACK_WINDOW — seg089.c:2488 pushes dwFlags 0x10000),
 * where HH16's frame wndproc dispatches it (seg095_0D26: 0x3BB → 12D2
 * open, 0x3BC → 1300 close, 0x3BD → 12E3 done → seg089_0F9B, which
 * recycles the WAVEHDR and lets the pump read the next chunk).
 *
 * The device is a Core Audio output queue draining a byte ring. A
 * buffer is reported done when its last sample has actually been
 * HEARD: the completion callback knows which chunk it just took from
 * the ring and where its buffer sits on the device's playback
 * timeline, so the picture the player draws after each completion
 * cannot run ahead of the sound. With no device (RECOMP_AUDIO=0, or
 * none could be created) a buffer completes after its nominal length.
 *
 * Calling convention — pascal, args pushed right to left, so inside a
 * shim the first argument sits highest (law: the lifted call sites in
 * seg089.c — 7766-7775 query open, 7817-7829 open, 7988-7993 prepare,
 * 8002-8007 write, 8551-8557 position, 8827-8835 reset/close):
 *   waveOutOpen(lphWaveOut@18/20, uDeviceID@16, lpFormat@12/14,
 *               dwCallback@8/10, dwInstance@4/6, dwFlags@0/2)      purge 22
 *   waveOut{Write,PrepareHeader,UnprepareHeader}(hWaveOut@6,
 *               lpWaveOutHdr@2/4, cbWaveHdr@0)                     purge 8
 *   waveOutGetPosition(hWaveOut@6, lpMMTime@2/4, uSize@0)          purge 8
 *   waveOutReset / waveOutClose(hWaveOut@0)                        purge 2
 * WAVEHDR (Win16 mmsystem.h, 0x20 bytes; seg089_2530/2553 fill it):
 *   lpData@0 (far), dwBufferLength@4, dwBytesRecorded@8, dwUser@0xC
 *   (the engine parks its chunk size there), dwFlags@0x10, dwLoops@0x14.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>

#include "cpu.h"
#include "runtime_api.h"
#include "audio_dsp.h"
#ifdef __APPLE__
#include <AudioToolbox/AudioQueue.h>
#elif defined(_WIN32)
#include "../win/audio_win.h"
#else
#include "../linux/audio_linux.h"
#endif

extern void hal_set_tick(uint32_t t);
extern uint32_t hal_get_tick(void);
extern uint32_t hal_timegettime_ms(void);
extern CPU *hal_cpu(void);
void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam);
extern uint16_t g_main_hwnd;

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}

/* mmsystem.h */
#define MMSYSERR_NOERROR        0
#define MMSYSERR_BADDEVICEID    2
#define MMSYSERR_INVALHANDLE    5
#define MMSYSERR_ALLOCATED      9
#define MMSYSERR_INVALPARAM    11
#define MMSYSERR_NOTSUPPORTED   8
#define WAVERR_BADFORMAT       32
#define WAVERR_STILLPLAYING    33
#define WAVERR_UNPREPARED      34
#define WHDR_DONE         0x00000001u
#define WHDR_PREPARED     0x00000002u
#define WHDR_INQUEUE      0x00000010u
#define MM_WOM_OPEN  0x3BB   /* mmsystem.h: the ids are consecutive, NOT done-last */
#define MM_WOM_CLOSE 0x3BC
#define MM_WOM_DONE  0x3BD
#define CALLBACK_WINDOW  0x00010000u
#define WAVE_FORMAT_QUERY 1
#define WAVE_MAPPER      0xFFFFu
/* MMTIME.wType (mmsystem.h): the caller's REQUESTED time format on input, the
 * format actually returned on output. */
#define TIME_MS     1
#define TIME_SAMPLES 2
#define TIME_BYTES  4

/* MMSYSTEM.607 timeGetTime → the scheduler's clock */
void MMSYSTEM_TIMEGETTIME(CPU *cpu) {
    uint32_t t = hal_timegettime_ms();
    cpu->ax = (uint16_t)t; cpu->dx = (uint16_t)(t >> 16);
    ret(cpu, 0);
}

/* ── The device: a Core Audio output queue draining a byte ring ──
 * The engine hands the shim PCM chunks of ~0.5 s (22254 Hz, mono, 16-bit). */
#define AQ_NBUF      4
#define AQ_BUF_BYTES 4096                 /* ≈92 ms at 22254 Hz × 2 bytes */
#define AU_RING_CAP  (32u << 20)          /* 32 MB ≈ 12 min of 22 kHz mono 16-bit */
#define AU_PENDING   0xFFFFFFFFu

#ifdef __APPLE__
static AudioQueueRef g_aq;
static AudioQueueBufferRef g_aq_buf[AQ_NBUF];
#else
static hwh_audio_linux_t *g_aq;
static pthread_t g_au_thr;
static int g_au_thr_up;
static int g_au_quit;
static pthread_cond_t g_au_cv = PTHREAD_COND_INITIALIZER;
#endif
static uint8_t *g_ring;
static uint32_t g_ring_rd, g_ring_wr;     /* ring slots */
static uint64_t g_ring_rd_total, g_ring_wr_total;   /* bytes ever taken / stored */
static pthread_mutex_t g_au_mu = PTHREAD_MUTEX_INITIALIZER;
static uint32_t g_au_bps, g_au_rate;
static uint16_t g_au_ch, g_au_bits;
static uint8_t g_au_silence;
static int g_au_off;                      /* no device: silent, nominal timing */
static hwh_audio_dsp_state_t *g_au_dsp;
static int g_au_dsp_rate;                   /* > 0 when AudioQueue runs at upscaled stereo rate */

/* RECOMP_VOLUME=<0..1, or a percentage>: the output volume of the two wave
 * devices (the engine's music and sounds, the voice). Unity by default:
 * the game's sounds are mastered to full scale and the port plays them as
 * they are; this is the listener's knob, not a change to the port. */
float hal_output_volume(void) {
    static float v = -1.0f;
    if (v < 0.0f) {
        const char *e = getenv("RECOMP_VOLUME");
        v = e && *e ? (float)atof(e) : 1.0f;
        if (e && strchr(e, '%')) v /= 100.0f;
        if (!(v >= 0.0f)) v = 0.0f;
        if (v > 1.0f) v = 1.0f;
    }
    return v;
}
static int g_primed;                      /* buffers are enqueued, the queue runs */
static int g_sched = 1;                   /* au_output_locked dates the chunks it consumes */
static uint32_t g_cb_ms;                  /* when the device last finished a buffer */
/* The playback timeline (µs on the host clock): every buffer handed to the
 * queue holds AU_BUF_BYTES and the buffers play back to back, so byte
 * number c of the stream is heard at g_anchor_us + c·1e6/bps. The anchor
 * moves only when the queue (re)starts. */
static int64_t g_anchor_us;
static uint64_t g_enq_bytes;

/* One waveOutWrite waiting for its last sample to be heard. The engine
 * queues as far ahead as it likes (it allocates one header per chunk of
 * the stream), so the list grows; it is only touched with g_au_mu held. */
struct chunk { uint32_t due_ms, submitted_ms, nominal_ms; uint64_t end_wr;
               uint16_t hseg, hoff; };
static struct chunk *g_chunk;
static int g_nchunk, g_chunk_cap;
/* With no device the queue still has a playback position: a chunk plays
 * for its nominal length once everything queued before it has played. */
static uint32_t g_silent_due_ms;

/* The open wave-out device (one) */
static int g_wo_open;
static uint16_t g_wo_handle = 0x00F1;
static uint16_t g_wo_hwnd;                /* CALLBACK_WINDOW sink */
static uint32_t g_wo_instance;

static uint64_t now_us(void) { return (uint64_t)hal_timegettime_ms() * 1000u; }
static uint32_t au_used(void) {
    return (g_ring_wr >= g_ring_rd) ? g_ring_wr - g_ring_rd : AU_RING_CAP - g_ring_rd + g_ring_wr;
}

static void capture_close(void);
static uint32_t g_cap_vrate;
static int g_vcap_done;
void voice_capture_close(void);
static void au_dispose(void) {
    capture_close();
    voice_capture_close();
#ifdef __APPLE__
    pthread_mutex_lock(&g_au_mu);
    g_primed = 0;                         /* the callbacks leave the buffers out */
    pthread_mutex_unlock(&g_au_mu);
    AudioQueueStop(g_aq, true);
    AudioQueueDispose(g_aq, true);
    g_aq = NULL;
#else
    pthread_mutex_lock(&g_au_mu);
    g_primed = 0;
    g_au_quit = 1;
    pthread_cond_broadcast(&g_au_cv);
    int join = g_au_thr_up;
    g_au_thr_up = 0;
    pthread_mutex_unlock(&g_au_mu);
    if (g_aq) hwh_audio_linux_flush(g_aq);
    if (join) pthread_join(g_au_thr, NULL);
    if (g_aq) { hwh_audio_linux_close(g_aq); g_aq = NULL; }
    g_au_quit = 0;
#endif
}

/* waveOutReset, and the start of every waveOutOpen: what is queued comes
 * back at once and the playback position restarts from zero. */
static void au_stop(void) {
    if (!g_aq) return;
    pthread_mutex_lock(&g_au_mu);
    int was = g_primed;
    g_primed = 0;
    g_ring_rd = g_ring_wr; g_ring_rd_total = g_ring_wr_total;
    pthread_mutex_unlock(&g_au_mu);
#ifdef __APPLE__
    if (was) AudioQueueReset(g_aq);       /* returns every enqueued buffer */
#else
    if (was) hwh_audio_linux_flush(g_aq);
#endif
}

#ifdef __APPLE__
/* Hand one buffer to the queue: as much ring audio as it holds, silence
 * for the rest. The chunks whose last byte just left the ring finish
 * inside this buffer, at a known point of the playback timeline. */
static void au_output_locked(AudioQueueBufferRef b) {
    uint32_t cap = AQ_BUF_BYTES;
    uint32_t n = 0;
    int64_t start_us = g_anchor_us + (int64_t)(g_enq_bytes * 1000000ull / g_au_bps);
    int64_t now = (int64_t)now_us();
    if (start_us < now) {                 /* the queue was idle: this buffer starts now */
        g_anchor_us = now - (int64_t)(g_enq_bytes * 1000000ull / g_au_bps);
        start_us = now;
    }
    uint64_t rd_before = g_ring_rd_total;
    uint8_t raw[AQ_BUF_BYTES];
    if (g_ring && au_used()) {
        n = au_used() < cap ? au_used() : cap;
        uint32_t first = (g_ring_rd + n <= AU_RING_CAP) ? n : AU_RING_CAP - g_ring_rd;
        memcpy(raw, g_ring + g_ring_rd, first);
        if (n > first) memcpy(raw + first, g_ring, n - first);
        g_ring_rd = (g_ring_rd + n) % AU_RING_CAP;
        g_ring_rd_total += n;
    }
    if (n < cap) memset(raw + n, g_au_silence, cap - n);
    if (n > 0)
        hwh_audio_tap_push(HWH_AUDIO_STREAM_SFX, raw, n, (int)g_au_rate, (int)g_au_ch, (int)g_au_bits, hal_timegettime_ms());
    if (g_au_dsp_rate > 0 && g_au_dsp) {
        size_t max_frames = b->mAudioDataBytesCapacity / 4;
        size_t frames = hwh_audio_dsp_process(g_au_dsp, raw, cap, (int)g_au_rate, (int)g_au_ch, (int)g_au_bits,
                                              (int16_t *)b->mAudioData, max_frames, g_au_dsp_rate);
        b->mAudioDataByteSize = (uint32_t)(frames * 4);
    } else {
        memcpy(b->mAudioData, raw, cap);
        b->mAudioDataByteSize = cap;
    }
    for (int i = 0; i < g_nchunk; i++) {
        struct chunk *c = &g_chunk[i];
        if (g_sched && c->due_ms == AU_PENDING && c->end_wr <= g_ring_rd_total)
            c->due_ms = (uint32_t)((start_us + (int64_t)((c->end_wr - rd_before) * 1000000ull / g_au_bps)) / 1000);
    }
    g_enq_bytes += cap;
    AudioQueueEnqueueBuffer(g_aq, b, 0, NULL);
}

static void au_cb(void *ud, AudioQueueRef q, AudioQueueBufferRef b) {
    (void)ud; (void)q;
    pthread_mutex_lock(&g_au_mu);
    g_cb_ms = hal_timegettime_ms();
    if (g_primed) au_output_locked(b);    /* else the queue is stopped: leave the buffer out */
    pthread_mutex_unlock(&g_au_mu);
}
#else
static void *au_linux_thread(void *arg) {
    (void)arg;
    uint8_t buf[AQ_BUF_BYTES];
    for (;;) {
        pthread_mutex_lock(&g_au_mu);
        while (!g_primed && !g_au_quit)
            pthread_cond_wait(&g_au_cv, &g_au_mu);
        if (g_au_quit) {
            pthread_mutex_unlock(&g_au_mu);
            break;
        }
        uint32_t cap = AQ_BUF_BYTES;
        uint32_t n = 0;
        int64_t start_us = g_anchor_us + (int64_t)(g_enq_bytes * 1000000ull / g_au_bps);
        int64_t now = (int64_t)now_us();
        if (start_us < now) {
            g_anchor_us = now - (int64_t)(g_enq_bytes * 1000000ull / g_au_bps);
            start_us = now;
        }
        uint64_t rd_before = g_ring_rd_total;
        if (g_ring && au_used()) {
            n = au_used() < cap ? au_used() : cap;
            uint32_t first = (g_ring_rd + n <= AU_RING_CAP) ? n : AU_RING_CAP - g_ring_rd;
            memcpy(buf, g_ring + g_ring_rd, first);
            if (n > first) memcpy(buf + first, g_ring, n - first);
            g_ring_rd = (g_ring_rd + n) % AU_RING_CAP;
            g_ring_rd_total += n;
        }
        if (n < cap) memset(buf + n, g_au_silence, cap - n);
        for (int i = 0; i < g_nchunk; i++) {
            struct chunk *c = &g_chunk[i];
            if (g_sched && c->due_ms == AU_PENDING && c->end_wr <= g_ring_rd_total)
                c->due_ms = (uint32_t)((start_us + (int64_t)((c->end_wr - rd_before) * 1000000ull / g_au_bps)) / 1000);
        }
        g_enq_bytes += cap;
        g_cb_ms = hal_timegettime_ms();
        hwh_audio_linux_t *dev = g_aq;
        pthread_mutex_unlock(&g_au_mu);
        if (dev) hwh_audio_linux_write(dev, buf, cap, hal_output_volume());
    }
    return NULL;
}
#endif

static int au_open(uint32_t rate, uint16_t ch, uint16_t bits) {
    static int off = -1;
    if (off < 0) { const char *e = getenv("RECOMP_AUDIO"); off = (e && !atoi(e)) ? 1 : 0; }
    g_au_off = 0;
    g_au_bps = rate * (bits / 8) * ch;
    g_au_silence = (bits == 8) ? 0x80 : 0x00;
    g_silent_due_ms = 0;                  /* a fresh stream: the position starts at zero */
    g_au_rate = rate; g_au_ch = ch; g_au_bits = bits;   /* the offline taps read the stream's own format */
    if (off) { g_au_off = 1; return -1; }
    if (!(g_aq && rate == g_au_rate && ch == g_au_ch && bits == g_au_bits)) {
        au_dispose();
        free(g_ring); g_ring = NULL;
#ifdef __APPLE__
        hwh_audio_dsp_config_t dcfg;
        hwh_audio_dsp_get_config(&dcfg);
        g_au_dsp_rate = dcfg.enabled ? dcfg.target_rate : 0;
        if (g_au_dsp_rate > 0) {
            if (!g_au_dsp) g_au_dsp = hwh_audio_dsp_create(0);
            else hwh_audio_dsp_reset(g_au_dsp);
        }
        AudioStreamBasicDescription f;
        memset(&f, 0, sizeof f);
        if (g_au_dsp_rate > 0) {
            f.mSampleRate = g_au_dsp_rate;
            f.mFormatID = kAudioFormatLinearPCM;
            f.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
            f.mBytesPerPacket = f.mBytesPerFrame = 4; /* stereo 16-bit */
            f.mFramesPerPacket = 1;
            f.mChannelsPerFrame = 2;
            f.mBitsPerChannel = 16;
        } else {
            f.mSampleRate = rate;
            f.mFormatID = kAudioFormatLinearPCM;
            f.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
            f.mBytesPerPacket = f.mBytesPerFrame = (bits / 8) * ch;
            f.mFramesPerPacket = 1;
            f.mChannelsPerFrame = ch;
            f.mBitsPerChannel = bits;
        }
        uint32_t alloc_bytes = g_au_dsp_rate > 0 ? (uint32_t)(AQ_BUF_BYTES * 16) : (uint32_t)AQ_BUF_BYTES;
        OSStatus st = AudioQueueNewOutput(&f, au_cb, NULL, NULL, kCFRunLoopCommonModes, 0, &g_aq);
        if (st == noErr) g_ring = malloc(AU_RING_CAP);
        if (st == noErr && !g_ring) st = (OSStatus)-108;     /* memFullErr */
        for (int i = 0; st == noErr && i < AQ_NBUF; i++)
            st = AudioQueueAllocateBuffer(g_aq, alloc_bytes, &g_aq_buf[i]);
        if (st != noErr) {
            fprintf(stderr, "[audio] no output device (status %d) — staying silent\n", (int)st);
            g_au_off = 1;
            au_dispose();
            free(g_ring); g_ring = NULL;
            return -1;
        }
#else
        g_aq = hwh_audio_linux_open("Sound & Music", rate, ch, bits);
        if (g_aq) g_ring = malloc(AU_RING_CAP);
        if (!g_aq || !g_ring) {
            fprintf(stderr, "[audio] no output device — staying silent\n");
            g_au_off = 1;
            if (g_aq) { hwh_audio_linux_close(g_aq); g_aq = NULL; }
            free(g_ring); g_ring = NULL;
            return -1;
        }
        g_au_quit = 0;
        if (pthread_create(&g_au_thr, NULL, au_linux_thread, NULL) == 0) {
            g_au_thr_up = 1;
        } else {
            g_au_off = 1;
            hwh_audio_linux_close(g_aq); g_aq = NULL;
            free(g_ring); g_ring = NULL;
            return -1;
        }
#endif
        g_au_rate = rate; g_au_ch = ch; g_au_bits = bits;
        g_au_bps = rate * (bits / 8) * ch;
        g_au_silence = (bits == 8) ? 0x80 : 0x00;
    }
    /* a fresh stream: the timeline starts with the first buffer written */
    au_stop();
    pthread_mutex_lock(&g_au_mu);
    g_ring_rd = g_ring_wr = 0; g_ring_rd_total = g_ring_wr_total = 0;
    pthread_mutex_unlock(&g_au_mu);
    static int atexit_done;
    if (!atexit_done) { atexit_done = 1; atexit(au_dispose); }
    fprintf(stderr, "[audio] output ready: %u Hz, %u ch, %u-bit\n", rate, ch, bits);
    return 0;
}

/* Return a buffer to the engine: WHDR_INQUEUE off, WHDR_DONE on, and
 * MM_WOM_DONE to the callback window with the handle and the header. */
static void wo_complete(const struct chunk *c) {
    CPU *cc = hal_cpu();
    if (c->hseg)
        mem_write32(cc, c->hseg, (uint16_t)(c->hoff + 0x10),
                    (mem_read32(cc, c->hseg, (uint16_t)(c->hoff + 0x10)) & ~WHDR_INQUEUE) | WHDR_DONE);
    hal_msg_push(g_wo_hwnd, MM_WOM_DONE, g_wo_handle, ((uint32_t)c->hseg << 16) | c->hoff);
    { static unsigned n;
      if (n++ < 8 || (n % 100) == 0 || getenv("RECOMP_LOG_WAVE"))
          fprintf(stderr, "[audio] t=%u MM_WOM_DONE #%u: %u ms after its write (nominal %u ms)\n",
                  hal_timegettime_ms(), n, hal_timegettime_ms() - c->submitted_ms, c->nominal_ms); }
}

/* Hand the engine every chunk whose last sample has been heard. */
static void wo_post_due(uint32_t now) {
    pthread_mutex_lock(&g_au_mu);
    for (int i = 0; i < g_nchunk; ) {
        struct chunk *c = &g_chunk[i];
        if (c->due_ms == AU_PENDING) {
            /* only a device that stopped finishing buffers may be second-guessed;
             * a deep queue is the engine's own doing and completes in its own time */
            if (now - g_cb_ms < 1000) { i++; continue; }
            c->due_ms = c->submitted_ms + c->nominal_ms;
            { static int wn;
              if (wn++ < 3) fprintf(stderr, "[audio] the output device stopped calling back — releasing buffers on their nominal length\n"); }
        }
        if ((int32_t)(now - c->due_ms) < 0) { i++; continue; }
        wo_complete(c);
        memmove(&g_chunk[i], &g_chunk[i + 1], (size_t)(g_nchunk - 1 - i) * sizeof g_chunk[0]);
        g_nchunk--;
    }
    pthread_mutex_unlock(&g_au_mu);
}

/* Store one written chunk and queue it for completion. */
/* RECOMP_AUDIO_CAPTURE=<file.wav>: record the output stream — every byte
 * the engine writes, in the stream's own format, as handed to the device
 * (the ring's order, before any overrun drop). Diagnostic. */
static FILE *g_cap;
static size_t g_cap_n;
static void capture_write(const uint8_t *p, uint32_t n) {
    if (!g_cap) {
        const char *path = getenv("RECOMP_AUDIO_CAPTURE");
        if (!path || !*path) { g_cap = (FILE *)-1; return; }
        g_cap = fopen(path, "wb");
        if (g_cap) fseek(g_cap, 44, SEEK_SET);      /* room for the header, written at close */
    }
    if (g_cap == (FILE *)-1 || !g_cap) return;
    fwrite(p, 1, n, g_cap);
    g_cap_n += n;
}
static void capture_close(void) {
    if (!g_cap || g_cap == (FILE *)-1) return;
    uint32_t r = g_au_rate, ch = g_au_ch, b = g_au_bits, ba = (b / 8) * ch;
    uint8_t h[44] = {0};
    memcpy(h, "RIFF", 4); memcpy(h + 8, "WAVEfmt ", 8); memcpy(h + 36, "data", 4);
    uint32_t sz = (uint32_t)g_cap_n;
    h[4] = (uint8_t)(sz + 36); h[5] = (uint8_t)((sz + 36) >> 8); h[6] = (uint8_t)((sz + 36) >> 16); h[7] = (uint8_t)((sz + 36) >> 24);
    h[16] = 16; h[20] = 1; h[22] = (uint8_t)ch;
    h[24] = (uint8_t)r; h[25] = (uint8_t)(r >> 8); h[26] = (uint8_t)(r >> 16); h[27] = (uint8_t)(r >> 24);
    uint32_t bv = r * ba; h[28] = (uint8_t)bv; h[29] = (uint8_t)(bv >> 8); h[30] = (uint8_t)(bv >> 16); h[31] = (uint8_t)(bv >> 24);
    h[32] = (uint8_t)ba; h[34] = (uint8_t)b;
    h[40] = (uint8_t)sz; h[41] = (uint8_t)(sz >> 8); h[42] = (uint8_t)(sz >> 16); h[43] = (uint8_t)(sz >> 24);
    fseek(g_cap, 0, SEEK_SET); fwrite(h, 1, 44, g_cap); fclose(g_cap);
    fprintf(stderr, "[audio] captured %lu bytes to the output stream's record\n", (unsigned long)g_cap_n);
    g_cap = (FILE *)-1;
}

/* RECOMP_AUDIO_CAPTURE_VOICE=<file.wav>: the same record of the voice
 * device (the sidecar's PCM as the TTS shim hands it out). */
static FILE *g_vcap;
static size_t g_vcap_n;
void voice_capture_close(void) {
    if (!g_vcap) return;
    uint8_t h[44] = {0}; memcpy(h, "RIFF", 4); memcpy(h + 8, "WAVEfmt ", 8); memcpy(h + 36, "data", 4);
    uint32_t sz = (uint32_t)g_vcap_n, r = g_cap_vrate, bv = r * 2;
    h[4] = (uint8_t)(sz + 36); h[5] = (uint8_t)((sz + 36) >> 8); h[6] = (uint8_t)((sz + 36) >> 16); h[7] = (uint8_t)((sz + 36) >> 24);
    h[16] = 16; h[20] = 1; h[22] = 1; h[24] = (uint8_t)r; h[25] = (uint8_t)(r >> 8); h[26] = (uint8_t)(r >> 16); h[27] = (uint8_t)(r >> 24);
    h[28] = (uint8_t)bv; h[29] = (uint8_t)(bv >> 8); h[30] = (uint8_t)(bv >> 16); h[31] = (uint8_t)(bv >> 24);
    h[32] = 2; h[34] = 16; h[40] = (uint8_t)sz; h[41] = (uint8_t)(sz >> 8); h[42] = (uint8_t)(sz >> 16); h[43] = (uint8_t)(sz >> 24);
    fseek(g_vcap, 0, SEEK_SET); fwrite(h, 1, 44, g_vcap); fclose(g_vcap); g_vcap = NULL;
    g_vcap_done = 1;                        /* a late device callback must not open a second record */
    fprintf(stderr, "[audio] voice record: %lu bytes at %u Hz\n", (unsigned long)g_vcap_n, r);
}
void voice_capture(const unsigned char *p, uint32_t n, uint32_t rate) {
    if (!g_vcap) {
        const char *path = getenv("RECOMP_AUDIO_CAPTURE_VOICE");
        if (g_vcap_done || !path || !*path) return;
        g_vcap = fopen(path, "wb"); if (!g_vcap) return; fseek(g_vcap, 44, SEEK_SET);
        static int done; if (!done) { done = 1; atexit(voice_capture_close); }
    }
    g_cap_vrate = rate;
    fwrite(p, 1, n, g_vcap); g_vcap_n += n;
}
static void au_write(const uint8_t *p, uint32_t n, uint16_t hseg, uint16_t hoff,
                     uint32_t nominal_ms) {
    capture_write(p, n);
    uint32_t now = hal_timegettime_ms();
    pthread_mutex_lock(&g_au_mu);
    if (g_nchunk == g_chunk_cap) {
        int cap = g_chunk_cap ? g_chunk_cap * 2 : 64;
        struct chunk *grown = realloc(g_chunk, (size_t)cap * sizeof *grown);
        if (!grown) { pthread_mutex_unlock(&g_au_mu); return; }
        g_chunk = grown; g_chunk_cap = cap;
    }
    struct chunk *c = &g_chunk[g_nchunk++];
    c->submitted_ms = now; c->nominal_ms = nominal_ms;
    c->hseg = hseg; c->hoff = hoff;
    c->end_wr = g_ring_wr_total;
    if (g_aq && !g_au_off) c->due_ms = AU_PENDING;
    else {                                /* the silent device drains its queue in order */
        uint32_t start = (int32_t)(g_silent_due_ms - now) > 0 ? g_silent_due_ms : now;
        c->due_ms = g_silent_due_ms = start + nominal_ms;
    }
    if (c->due_ms == AU_PENDING) {
        if (n > AU_RING_CAP - 1u) n = AU_RING_CAP - 1u;
        /* overrun — the engine queued more than the ring holds: drop the oldest audio */
        while (AU_RING_CAP - 1u - au_used() < n) {
            uint32_t drop = n - (AU_RING_CAP - 1u - au_used());
            g_ring_rd = (g_ring_rd + drop) % AU_RING_CAP;
            g_ring_rd_total += drop;
            for (int i = 0; i < g_nchunk; i++)
                if (g_chunk[i].due_ms == AU_PENDING && g_chunk[i].end_wr <= g_ring_rd_total)
                    g_chunk[i].due_ms = now;
        }
        uint32_t first = (g_ring_wr + n <= AU_RING_CAP) ? n : AU_RING_CAP - g_ring_wr;
        memcpy(g_ring + g_ring_wr, p, first);
        if (n > first) memcpy(g_ring, p + first, n - first);
        g_ring_wr = (g_ring_wr + n) % AU_RING_CAP;
        g_ring_wr_total += n;
        c->end_wr = g_ring_wr_total;
        if (!g_primed) {                  /* the first write after an open or reset */
            g_cb_ms = now;                /* the liveness clock starts with the queue */
            g_enq_bytes = 0;
#ifdef __APPLE__
            g_sched = 0;                  /* the timeline is anchored once the queue runs */
            for (int i = 0; i < AQ_NBUF; i++) au_output_locked(g_aq_buf[i]);
            AudioQueueStart(g_aq, NULL);  /* its latency must not shift the timeline */
            AudioQueueSetParameter(g_aq, kAudioQueueParam_Volume, hal_output_volume());
            g_anchor_us = (int64_t)now_us();
            for (int i = 0; i < g_nchunk; i++)         /* the chunks inside the primed buffers */
                if (g_chunk[i].due_ms == AU_PENDING && g_chunk[i].end_wr <= g_ring_rd_total)
                    g_chunk[i].due_ms = now + (uint32_t)(g_chunk[i].end_wr * 1000ull / g_au_bps);
            g_sched = 1;
            g_primed = 1;
#else
            g_anchor_us = (int64_t)now_us();
            g_sched = 1;
            g_primed = 1;
            pthread_cond_signal(&g_au_cv);
#endif
        }
    }
    pthread_mutex_unlock(&g_au_mu);
}

void mmac_pump_due(void) {
    uint32_t now = hal_timegettime_ms();
    /* [VERIFY] throwaway: free-running qwave clock — post the Next
     * Message every ~100 ms once the stream drained. RECOMP_QWAVE_CLOCK. */
    if (getenv("RECOMP_QWAVE_CLOCK") && !g_nchunk) {
        static uint32_t next;
        if (g_au_bps && (int32_t)(now - next) >= 0) {
            next = now + 100;
            hal_msg_push(0, 0xD950, 0, 0);
        }
    }
    wo_post_due(now);
}

void MMSYSTEM_WAVEOUTOPEN(CPU *cpu) {
    uint32_t flags = a32(cpu, 0);
    int query = (flags & WAVE_FORMAT_QUERY) != 0;
    uint16_t hoff = a16(cpu, 18), hseg = a16(cpu, 20);
    uint16_t foff = a16(cpu, 12), fseg = a16(cpu, 14);
    uint32_t callback = a32(cpu, 8), instance = a32(cpu, 4);
    uint16_t dev = a16(cpu, 16);
    uint16_t tag = 0, ch = 0, align = 0, bits = 0;
    uint32_t rate = 0, bps = 0;
    if (fseg) {
        tag = mem_read16(cpu, fseg, foff);
        ch = mem_read16(cpu, fseg, (uint16_t)(foff + 2));
        rate = mem_read32(cpu, fseg, (uint16_t)(foff + 4));
        bps = mem_read32(cpu, fseg, (uint16_t)(foff + 8));
        align = mem_read16(cpu, fseg, (uint16_t)(foff + 12));
        bits = mem_read16(cpu, fseg, (uint16_t)(foff + 14));
    }
    fprintf(stderr, "[mm] t=%u waveOutOpen%s: tag=%04X %u ch %u Hz %u-bit align=%u (%u B/s) callback=%08lX flags=%08lX\n",
            hal_timegettime_ms(), query ? " (QUERY)" : "", tag, ch, rate, bits, align, bps,
            (unsigned long)callback, (unsigned long)flags);
    /* PCM only: 8 or 16 bits, any rate, mono or stereo */
    if (tag != 1 || !ch || ch > 2 || !rate || !bits || !align ||
        (bits != 8 && bits != 16) || align != (uint16_t)((bits / 8) * ch))
        { ret16(cpu, WAVERR_BADFORMAT, 22); return; }
    if (query) { ret16(cpu, MMSYSERR_NOERROR, 22); return; }
    if (dev != WAVE_MAPPER && dev != 0) { ret16(cpu, MMSYSERR_BADDEVICEID, 22); return; }
    if (g_wo_open) { ret16(cpu, MMSYSERR_ALLOCATED, 22); return; }
    au_open(rate, ch, bits);              /* silent device when it fails: the engine still runs */
    g_wo_open = 1;
    g_wo_instance = instance;
    g_wo_hwnd = (flags & CALLBACK_WINDOW) ? (uint16_t)callback : g_main_hwnd;
    if (hseg) mem_write16(cpu, hseg, hoff, g_wo_handle);
    hal_msg_push(g_wo_hwnd, MM_WOM_OPEN, g_wo_handle, instance);
    ret16(cpu, MMSYSERR_NOERROR, 22);
}

void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu) {
    uint16_t hwave = a16(cpu, 0);
    if (!g_wo_open || hwave != g_wo_handle) { ret16(cpu, MMSYSERR_INVALHANDLE, 2); return; }
    pthread_mutex_lock(&g_au_mu);
    int pending = 0;
    for (int i = 0; i < g_nchunk; i++) pending |= g_chunk[i].due_ms == AU_PENDING;
    pthread_mutex_unlock(&g_au_mu);
    if (pending) { ret16(cpu, WAVERR_STILLPLAYING, 2); return; }
    wo_post_due(hal_timegettime_ms());    /* finished headers reach the engine first */
    g_wo_open = 0;
    fprintf(stderr, "[mm] t=%u waveOutClose\n", hal_timegettime_ms());
    hal_msg_push(g_wo_hwnd, MM_WOM_CLOSE, g_wo_handle, g_wo_instance);
    ret16(cpu, MMSYSERR_NOERROR, 2);
}

/* (hWaveOut@6, lpWaveOutHdr@2/4, cbWaveHdr@0) → 0, or the error code */
static int wo_header(CPU *cpu) {
    if (!g_wo_open || a16(cpu, 6) != g_wo_handle) return MMSYSERR_INVALHANDLE;
    if (!a16(cpu, 4)) return MMSYSERR_INVALPARAM;
    return 0;
}
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu) {
    int e = wo_header(cpu);
    uint16_t seg = a16(cpu, 4), off = a16(cpu, 2);
    if (!e)
        mem_write32(cpu, seg, (uint16_t)(off + 0x10),
                    mem_read32(cpu, seg, (uint16_t)(off + 0x10)) | WHDR_PREPARED);
    ret16(cpu, (uint16_t)e, 8);
}
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu) {
    int e = wo_header(cpu);
    uint16_t seg = a16(cpu, 4), off = a16(cpu, 2);
    if (!e && (mem_read32(cpu, seg, (uint16_t)(off + 0x10)) & WHDR_INQUEUE))
        e = WAVERR_STILLPLAYING;          /* a queued buffer cannot be unprepared */
    if (!e)
        mem_write32(cpu, seg, (uint16_t)(off + 0x10),
                    mem_read32(cpu, seg, (uint16_t)(off + 0x10)) & ~WHDR_PREPARED);
    ret16(cpu, (uint16_t)e, 8);
}

void MMSYSTEM_WAVEOUTWRITE(CPU *cpu) {
    int e = wo_header(cpu);
    uint16_t seg = a16(cpu, 4), off = a16(cpu, 2);
    uint32_t fl = e ? 0 : mem_read32(cpu, seg, (uint16_t)(off + 0x10));
    if (!e && !(fl & WHDR_PREPARED)) e = WAVERR_UNPREPARED;
    if (!e && (fl & WHDR_INQUEUE)) e = MMSYSERR_INVALPARAM;   /* already queued */
    if (e) {
        static unsigned en;
        if (en++ < 8) fprintf(stderr, "[mm] waveOutWrite refused: error %u (flags %08lX)\n", e, (unsigned long)fl);
        ret16(cpu, (uint16_t)e, 8);
        return;
    }

    uint32_t lp = mem_read32(cpu, seg, off);                      /* lpData (far) */
    uint32_t nbytes = mem_read32(cpu, seg, (uint16_t)(off + 4));  /* dwBufferLength */
    uint16_t lseg = (uint16_t)(lp >> 16), loff = (uint16_t)lp;
    const uint8_t *pcm = NULL;
    CPU *cc = hal_cpu();
    if (nbytes && lseg && cc->sel_base[lseg]) {
        uint32_t lbase = cc->sel_base[lseg] + loff;
        if (lbase + nbytes <= cc->mem_size) pcm = cc->mem + lbase;
    }
    if (!pcm) nbytes = 0;
    uint32_t ms = g_au_bps ? (uint32_t)((uint64_t)nbytes * 1000 / g_au_bps) : 0;
    if (ms < 10) ms = 10;
    if (g_au_off && pcm && nbytes > 0)
        hwh_audio_tap_push(HWH_AUDIO_STREAM_SFX, pcm, nbytes, (int)g_au_rate, (int)g_au_ch, (int)g_au_bits, hal_timegettime_ms());
    au_write(pcm, nbytes, seg, off, ms);
    mem_write32(cpu, seg, (uint16_t)(off + 0x10), fl | WHDR_INQUEUE);
    { static unsigned n;
      n++;
      if (n <= 12 || (n % 100) == 0 || (getenv("RECOMP_LOG_WAVE") && n <= 400))
          fprintf(stderr, "[mm] t=%u waveOutWrite #%u: %u bytes from %04X:%04X%s\n",
                  hal_timegettime_ms(), n, nbytes, lseg, loff, pcm ? "" : " (UNREADABLE)");
    }
    ret16(cpu, MMSYSERR_NOERROR, 8);
}

void MMSYSTEM_WAVEOUTRESET(CPU *cpu) {
    if (!g_wo_open || a16(cpu, 0) != g_wo_handle) { ret16(cpu, MMSYSERR_INVALHANDLE, 2); return; }
    au_stop();
    pthread_mutex_lock(&g_au_mu);
    for (int i = 0; i < g_nchunk; i++) g_chunk[i].due_ms = hal_timegettime_ms();
    g_silent_due_ms = 0;                  /* the silent position restarts from zero */
    pthread_mutex_unlock(&g_au_mu);
    wo_post_due(hal_timegettime_ms());    /* every queued buffer comes back now */
    fprintf(stderr, "[mm] t=%u waveOutReset\n", hal_timegettime_ms());
    ret16(cpu, MMSYSERR_NOERROR, 2);
}

/* waveOutGetNumDevs → 1 (a device exists; 0 = the engine's
 * "requires 16 bit sound" exit path). Win16 purge 2. */
void MMSYSTEM_WAVEOUTGETNUMDEVS(CPU *cpu) { ret16(cpu, 1, 2); }

/* waveOutGetDevCaps(uDeviceID@6, lpCaps@0/2, wSize@...): Win16 WAVEOUTCAPS
 * wMid@0 wPid@2 vDriverVersion@4 szPname@6[32] dwFormats@38 wChannels@42
 * dwSupport@46. Report every format (8- and 16-bit, all rates) so the
 * engine's 16-bit-sound check passes. */
void MMSYSTEM_WAVEOUTGETDEVCAPS(CPU *cpu) {
    uint16_t coff = a16(cpu, 2), cseg = a16(cpu, 4);
    if (cseg) {
        mem_write16(cpu, cseg, (uint16_t)(coff + 0), 0x00FF);        /* wMid */
        mem_write16(cpu, cseg, (uint16_t)(coff + 2), 0x0001);        /* wPid */
        mem_write16(cpu, cseg, (uint16_t)(coff + 4), 0x0100);        /* version 1.0 */
        const char *nm = "Core Audio Wave Out";
        int i = 0;
        for (; nm[i] && i < 31; i++)
            mem_write8(cpu, cseg, (uint16_t)(coff + 6 + i), (uint8_t)nm[i]);
        mem_write8(cpu, cseg, (uint16_t)(coff + 6 + i), 0);
        mem_write32(cpu, cseg, (uint16_t)(coff + 38), 0x00000FFFu);  /* all formats, 8+16 bit */
        mem_write16(cpu, cseg, (uint16_t)(coff + 42), 2);            /* stereo */
        mem_write32(cpu, cseg, (uint16_t)(coff + 44), 4u);           /* WAVECAPS_PLAYBACK */
    }
    ret16(cpu, 0, 10);
}

/* waveOutGetPosition(hWaveOut@6, lpMMTime@2/4, uSize@0): how much of the
 * stream has been heard, in the time format the caller asked for.
 *
 * Win16 honours the requested MMTIME.wType and so must this device. The MOVI
 * player asks for TIME_BYTES and never looks at wType again: seg089_2785
 * stores 4, seg089_27AC halves the byte count to 16-bit samples and
 * seg089_27D3 turns samples into ms at the movie's rate — and every
 * waveOutWrite re-derives the movie clock from that value (seg089_2A14 →
 * ds:[0x883A], read back by seg089_283A/286D). Answering a millisecond value
 * to a TIME_BYTES request makes the engine's audio time advance at
 * 1000/(2·rate) of real time, so each write yanked its clock backwards and
 * the picture froze between writes. A type this device does not know is
 * answered in TIME_MS, as the mapper does. Restarted from zero by
 * waveOutReset. */
void MMSYSTEM_WAVEOUTGETPOSITION(CPU *cpu) {
    uint16_t soff = a16(cpu, 2), sseg = a16(cpu, 4);
    if (!g_wo_open || a16(cpu, 6) != g_wo_handle) { ret16(cpu, MMSYSERR_INVALHANDLE, 8); return; }
    uint16_t type = TIME_MS;
    if (sseg) {
        type = mem_read16(cpu, sseg, soff);
        if (type != TIME_SAMPLES && type != TIME_BYTES) type = TIME_MS;
    }
    int64_t heard = 0;                      /* µs of stream time that has been heard */
    if (g_aq && !g_au_off) {
        pthread_mutex_lock(&g_au_mu);
        if (g_primed && g_au_bps) {
            heard = (int64_t)now_us() - g_anchor_us;
            if (heard < 0) heard = 0;
            uint64_t stream_us = g_enq_bytes * 1000000ull / g_au_bps;
            if ((uint64_t)heard > stream_us) heard = (int64_t)stream_us;
        }
        pthread_mutex_unlock(&g_au_mu);
    }
    uint32_t pos;
    switch (type) {
    case TIME_BYTES:   pos = (uint32_t)((uint64_t)heard * g_au_bps / 1000000ull); break;
    case TIME_SAMPLES: pos = (uint32_t)((uint64_t)heard * g_au_rate / 1000000ull); break;
    default:           pos = (uint32_t)((uint64_t)heard / 1000); break;
    }
    if (sseg) {
        mem_write16(cpu, sseg, soff, type);
        mem_write32(cpu, sseg, (uint16_t)(soff + 2), pos);
    }
    ret16(cpu, MMSYSERR_NOERROR, 8);
}

/* waveOutMessage(hWaveOut@0, uMsg@2, dw1@4/6, dw2@8/10): no driver-specific
 * messages are supported. */
void MMSYSTEM_WAVEOUTMESSAGE(CPU *cpu) { ret16(cpu, MMSYSERR_NOTSUPPORTED, 12); }

/* sndPlaySound(lpszSoundName@0/2, wFlags@4) → FALSE: nothing is played. */
void MMSYSTEM_SNDPLAYSOUND(CPU *cpu) { ret16(cpu, 0, 8); }
