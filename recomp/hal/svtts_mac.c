/* svtts_mac.c — macOS HAL: the SoftVoice speech surface (SVTTS.DLL, and
 * SVTRAN.DLL lifted beside the game).
 *
 * HH16 does not import the speech engine. SpeechInit (lift seg099_022D)
 * LoadLibrary's "SVTTS.dll" and "SVTRAN.dll" and resolves 17 names by
 * GetProcAddress into a slot table at ds:0x8DC0; every call goes through a
 * slot. GetProcAddress hands back FFF0:<0x200 + index> for each of the 17
 * names and dispatch_kernel_export routes the call here. Sixteen names are
 * answered by this file; SVTextToPhon, the one the translator owns, is
 * svtran.dll's own export, run from its lift (recomp/hal/svtran_lift.c).
 *
 * law: docs/speech-protocol.md — read from the lifted call sites and from
 * the two DLLs themselves. The points that shape this file:
 *
 *  - Footprints. What HH16 pushes is what each shim pops (the "@nn" of a
 *    decorated name is 4 x parameter count, NOT a stack size): 16 bytes to
 *    SVOpenSpeech and SVNarrate, 20 to SVTextToPhon, 10 to
 *    SVGetErrorText, 4 to each SVSet*, 2 to SVAbort/Pause/Resume/CloseSpeech
 *    — the root DLLs' own `retf` immediates.
 *  - SVNarrate(DWORD, flags, hwnd, buf, handle): argument 2 is a flags
 *    bitmask. HH16 passes 8, or 0x18 from its replay entry (bit 0x10 is
 *    never tested by the DLL). Bit 0x20 aborts the job in progress first;
 *    without it a call while busy answers 0x1B66.
 *  - Notifications. The DLL queues a timed entry per frame record and a
 *    50 ms timer (timeSetEvent(50, 10, ..., TIME_PERIODIC), svtts 1:2a37)
 *    posts each due entry as the registered "SVSyncMessages" message to
 *    the window. With flags bit 3 Hollywood High receives 1008 (value =
 *    the record's mouth class) whenever that class changes, 1007 once per
 *    `{{usync 1}}` mark MAIN16 writes in front of every spoken chunk (the
 *    translator passes it on as `{usync 1}`), and 1001 when the last buffer
 *    has played. 1003 never fires there.
 *  - SVAbort resets the device and pumps the completions itself, so an
 *    aborted job posts 1001 before the call returns (svtts 1:d21e).
 *  - SVPause/SVResume keep markers aligned with the audio: the DLL turns
 *    its timeline origin into "elapsed at pause" and back (1:cf85, 1:d095).
 *
 * The synthesis backend is the `sv-session` sidecar (port/crates/hwh-tts,
 * the clean-room SoftVoice engine behind protocol v2): one process per
 * SVOpenSpeech, asked once per SVNarrate. It answers with the PCM and the
 * SVSyncMessages posts for the request's flags; policy stays there.
 *
 * Env: HWH_TTS_SESSION = path of the sidecar (default
 * port/target/release/sv-session under the repo root); RECOMP_LOG_TTS = 1
 * logs every call. RECOMP_AUDIO=0 silences the device and paces the job on
 * the clock. HWH_PACING_LUT = a caption schedule measured from a golden
 * recording (tools/caption_schedule.py): posts the sync notes on the
 * recording's caption timeline — the measurement pacing, silent clock only. */
#include <errno.h>
#ifndef _WIN32
#include <poll.h>
#include <sys/wait.h>
#endif
#ifdef __APPLE__
#include <mach-o/dyld.h>
#endif
#include <pthread.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#ifdef __APPLE__
#include <AudioToolbox/AudioQueue.h>
#elif defined(_WIN32)
#include <windows.h>
#include "../win/audio_win.h"
#else
#include "../linux/audio_linux.h"
#endif

#include "cpu.h"
#include "svtts_mac.h"
#include "svtran_lift.h"

extern CPU *hal_cpu(void);                          /* cpu_platform.c */
extern uint32_t hal_timegettime_ms(void);           /* kernel16_mac.c */
extern void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam);
extern uint16_t hal_register_window_message(const char *name);

/* ── Guest argument access (the shims' shared frame: args follow the far
 * return address; Pascal order, first argument highest) ── */
static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}

/* ── Error codes: svtts.dll 1:ce90 indexes `code - 0x1B58` into a 23-far-
 * pointer table at DGROUP 0x31EE and answers index 0x16 (returning
 * 0x1B62) for anything else ── */
#define SV_ERR_PHONEME  0x1B59
#define SV_ERR_ALLOC    0x1B5A
#define SV_ERR_HANDLE   0x1B61
#define SV_ERR_RANGE    0x1B62
#define SV_ERR_NODEVICE 0x1B63
#define SV_ERR_FORMAT   0x1B64
#define SV_ERR_OPENDEV  0x1B65
#define SV_ERR_BUSY     0x1B66
#define SV_ERR_BASE     0x1B58

static const char *const SV_ERROR_TEXTS[23] = {
    "No error",
    "Phoneme code error",
    "Can't allocate necessary memory",
    "Internal Error - Can't allocate COEF memory",
    "Internal Error - Can't allocate waveform header",
    "Internal Error - Can't allocate waveform data block",
    "Internal Error - Can't lock memory block",
    "Internal Error - waveOutPrepareHeader error",
    "Internal Error - waveOutWrite error",
    "Invalid speech engine handle",
    "Parameter out of range",
    "No waveOut devices installed",
    "Audio format not supported",
    "Can't open waveOut device",
    "Speech device busy",
    "Embedded command error",
    "Override abort failed",
    "Internal Error - Can't create window",
    "Can't open user dictionary",
    "Premature EOF on user dictionary",
    "Format error in user dictionary",
    "Evaluation period has expired (demo versions only)",
    "Error index out of range",
};

/* ── The voice ── */
#define SV_STATE_IDLE     1     /* voice->[0x0E] */
#define SV_STATE_SPEAKING 2
#define SV_STATE_PAUSED   4

static int g_sv_open;                    /* a voice exists */
static uint16_t g_sv_handle = 0x0001;    /* what SVOpenSpeech hands out */
static int g_sv_state = SV_STATE_IDLE;
static uint16_t g_sv_msg;                /* RegisterWindowMessage("SVSyncMessages") */
static uint16_t g_sv_hwnd;               /* the narrator window the posts go to */
static uint32_t g_sv_flags;              /* the current job's SVNarrate flags */

/* The last translation as the sidecar gets it: the whole buffer HH16 hands
 * SVNarrate. HH16 asks the translator for 0x2000 bytes, and a far pointer's
 * offset is the most any one buffer holds; the copy follows the size the
 * guest passed rather than a cap of its own — a cut buffer would drop the
 * tail of a long line without a word. */
#define SV_TEXT_MAX 0xFFFFu
static char g_sv_text[SV_TEXT_MAX + 2];

/* The nine SVSet* slots, in HH16's setter order (seg099_0621). A slot is
 * sent to the engine only once HH16 has set it: an absent protocol line
 * leaves the engine's own value alone, which is what the DLL's defaults do.
 * Domains are the DLL's own compares: rate 20..500 (1:cb0c), pitch 10..2000
 * (1:cb52), f0 range 0..500 (1:cc9a), f0 perturb 0..500 (1:cc58), voicing
 * mode 0..2 (1:cdb4), f0 style 0..4 (1:cc18), personality 0..0x13
 * (1:cdf4); av bias and vowel factor are stored unchecked (1:ccdc, 1:cd7e). */
enum {
    P_PERSONALITY, P_RATE, P_PITCH, P_F0RANGE, P_F0PERTURB, P_AVBIAS,
    P_VOWELFACTOR, P_VOICINGMODE, P_F0STYLE, P_COUNT
};
static const char *const P_LINE[P_COUNT] = {
    "personality", "rate", "pitch", "f0_range", "f0_perturb", "av_bias",
    "vowel_factor", "voicing_mode", "f0_style"
};
static const int P_LO[P_COUNT] = { 0, 20, 10, 0, 0, 0, 0, 0, 0 };
static const int P_HI[P_COUNT] = { 0x13, 500, 2000, 500, 500, 0, 0, 2, 4 };   /* lo == hi → unchecked */
static int32_t g_pval[P_COUNT];
static uint8_t g_pset[P_COUNT];

/* RECOMP_SPEECH_PACE=num/den — how much longer each utterance is to last:
 * the rate HH16 set is divided by it before it reaches the engine, and
 * kept in the rate's domain. The default (1/1) is the engine's own rate.
 * Measured against the Mac golden (2026-11-27): at HH16's rates the
 * engine's captions last about three quarters of the original's, and the
 * play runs a thousand ticks ahead of the golden by its end. */
static int g_pace_num = 1, g_pace_den = 1, g_pace_ready;
static int32_t paced(int i) {
    if (!g_pace_ready) {
        g_pace_ready = 1;
        const char *e = getenv("RECOMP_SPEECH_PACE");
        int num, den;
        if (e && sscanf(e, "%d/%d", &num, &den) == 2 && num > 0 && den > 0) {
            g_pace_num = num; g_pace_den = den;
            fprintf(stderr, "[svtts] speech pace %d/%d: the engine's rate is divided by it\n", num, den);
        } else if (e && *e) {
            fprintf(stderr, "[svtts] RECOMP_SPEECH_PACE=\"%s\" is not num/den: the engine's own rate\n", e);
        }
    }
    int32_t v = g_pval[i];
    if (i == P_RATE && g_pace_num != g_pace_den) {
        v = g_pval[i] * g_pace_den / g_pace_num;
        if (v < P_LO[i]) v = P_LO[i];
        if (v > P_HI[i]) v = P_HI[i];
    }
    return v;
}

/* ── The current job ── */
struct sv_note { uint64_t sample; uint16_t message; uint16_t value; };
static struct sv_note *g_notes;
static unsigned g_nnotes, g_notes_cap, g_next_note;

static unsigned char *g_wav;            /* the job's buffer: the WAV, header included */
static unsigned char *g_pcm;            /* the utterance's samples in it: 16-bit mono at g_rate */
static uint32_t g_pcm_bytes, g_rate;

/* The notifications' lParam targets live in guest memory: entry i is 30
 * bytes at g_ent_base + 30*i and the word the receiver reads (lParam + 8)
 * is written when the job starts, so an entry stays valid however long the
 * message waits. The DLL's ring of 99 entries is not reproduced: a line
 * with more notifications than that would wrap there. */
#define SV_ENTRY_BYTES 30
static uint16_t g_ent_sel;
static uint32_t g_ent_base;
static unsigned g_ent_cap;

/* The DLL's timeline: the origin is taken right before the first write
 * (svtts 1:296b), the marker timer is a 50 ms period from the job's start
 * (1:2a37), and SVPause/SVResume re-express the origin as elapsed time and
 * back. */
#define SV_TIMER_MS 50
static uint32_t g_t0_ms;                /* voice->[0x12..0x14] */
static uint32_t g_timer_ms;             /* the next timer call */
static int g_timer_on;                  /* [0x6B56]: the timer exists */
static int g_job_active;                /* [0xA20] */
static uint32_t g_nominal_ms;           /* RECOMP_AUDIO=0: the job's length */
static void pac_begin(void);            /* measurement pacing: the job's marks against a schedule */
/* The job's last posted sync note (SV_NO_POST: none yet). The engine's
 * caption reveal follows these posts — a 1008 repaints the narrator and
 * advances the typewriter — so a caption drawn right after note n belongs
 * to n: the text log carries it, and the measurement pacing is keyed by it. */
#define SV_NO_POST 0xFFFFFFFFu
static unsigned g_sv_posted = SV_NO_POST;
unsigned svtts_posted(void) { return g_sv_posted; }

/* ── The voice's own wave device ──
 * The DLL opens a wave-out device per job (svtts 1:2ca), writes 0x2000 and
 * 0x1000-byte buffers and closes it when the last one has played. Here it
 * is an AudioQueue of its own: the engine's music device is a separate one
 * (mmsystem_mac.c), as the two devices were under Windows. */
#define VBUF_BYTES 4096
#define VBUF_N 6
#ifdef __APPLE__
static AudioQueueRef g_vq;
static AudioQueueBufferRef g_vbuf[VBUF_N];
static pthread_mutex_t g_vmu = PTHREAD_MUTEX_INITIALIZER;
static unsigned g_vqueued;              /* buffers in the device */
static uint32_t g_voffset;              /* PCM bytes handed to the device */
static int g_vdone;                     /* the last sample has been heard */
#include "audio_dsp.h"
static hwh_audio_dsp_state_t *g_v_dsp;
static int g_v_dsp_rate;
static int g_voff;                      /* RECOMP_AUDIO=0 */

/* One buffer: the next chunk of the utterance; 0 once it is exhausted. */
static int v_fill_locked(AudioQueueBufferRef b) {
    if (g_voffset >= g_pcm_bytes) return 0;
    uint32_t n = g_pcm_bytes - g_voffset;
    if (n > VBUF_BYTES) n = VBUF_BYTES;
    { extern void voice_capture(const unsigned char *p, uint32_t n, uint32_t rate); voice_capture(g_pcm + g_voffset, n, g_rate); }
    hwh_audio_tap_push(HWH_AUDIO_STREAM_SPEECH, g_pcm + g_voffset, n, (int)g_rate, 1, 16, hal_timegettime_ms());
    if (g_v_dsp_rate > 0 && g_v_dsp) {
        size_t max_frames = b->mAudioDataBytesCapacity / 4;
        size_t frames = hwh_audio_dsp_process(g_v_dsp, g_pcm + g_voffset, n, (int)g_rate, 1, 16,
                                              (int16_t *)b->mAudioData, max_frames, g_v_dsp_rate);
        b->mAudioDataByteSize = (uint32_t)(frames * 4);
    } else {
        memcpy(b->mAudioData, g_pcm + g_voffset, n);
        b->mAudioDataByteSize = n;
    }
    g_voffset += n;
    AudioQueueEnqueueBuffer(g_vq, b, 0, NULL);
    g_vqueued++;
    return 1;
}

/* The buffer that just played is handed back; the job is over when nothing
 * is left to hand out and nothing is left in the device. Runs on the
 * queue's own thread — it touches no guest state. */
static void v_cb(void *ud, AudioQueueRef q, AudioQueueBufferRef b) {
    (void)ud; (void)q;
    pthread_mutex_lock(&g_vmu);
    if (g_vq) {
        g_vqueued--;
        if (!v_fill_locked(b) && g_vqueued == 0) g_vdone = 1;
    }
    pthread_mutex_unlock(&g_vmu);
}

static void v_stop(void) {
    /* Clear g_vq under the mutex first so a callback in flight lets go;
     * Stop and Dispose run outside it (Dispose guarantees no callback
     * runs after it returns). */
    pthread_mutex_lock(&g_vmu);
    AudioQueueRef q = g_vq;
    g_vq = NULL;
    pthread_mutex_unlock(&g_vmu);
    if (!q) return;
    AudioQueueStop(q, true);
    AudioQueueDispose(q, true);
}

static int v_start(void) {
    static int off = -1;
    if (off < 0) { const char *e = getenv("RECOMP_AUDIO"); off = (e && !atoi(e)) ? 1 : 0; }
    if (off) {
        g_voff = 1;
        if (g_pcm && g_pcm_bytes > 0)
            hwh_audio_tap_push(HWH_AUDIO_STREAM_SPEECH, g_pcm, g_pcm_bytes, (int)g_rate, 1, 16, hal_timegettime_ms());
        return 0;
    }
    g_voff = 0;
    hwh_audio_dsp_config_t dcfg;
    hwh_audio_dsp_get_config(&dcfg);
    g_v_dsp_rate = dcfg.enabled ? dcfg.target_rate : 0;
    if (g_v_dsp_rate > 0) {
        if (!g_v_dsp) g_v_dsp = hwh_audio_dsp_create(1);
        else hwh_audio_dsp_reset(g_v_dsp);
    }
    AudioStreamBasicDescription f;
    memset(&f, 0, sizeof f);
    if (g_v_dsp_rate > 0) {
        f.mSampleRate = g_v_dsp_rate;
        f.mFormatID = kAudioFormatLinearPCM;
        f.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
        f.mBytesPerPacket = f.mBytesPerFrame = 4;
        f.mFramesPerPacket = 1;
        f.mChannelsPerFrame = 2;
        f.mBitsPerChannel = 16;
    } else {
        f.mSampleRate = g_rate;
        f.mFormatID = kAudioFormatLinearPCM;
        f.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
        f.mBytesPerPacket = f.mBytesPerFrame = 2;
        f.mFramesPerPacket = 1;
        f.mChannelsPerFrame = 1;
        f.mBitsPerChannel = 16;
    }
    uint32_t alloc_bytes = g_v_dsp_rate > 0 ? (uint32_t)(VBUF_BYTES * 16) : (uint32_t)VBUF_BYTES;
    /* no run loop: the callbacks get a thread of their own, so playback
     * does not depend on when the guest next pumps its messages */
    OSStatus st = AudioQueueNewOutput(&f, v_cb, NULL, NULL, kCFRunLoopCommonModes, 0, &g_vq);
    for (int i = 0; st == noErr && i < VBUF_N; i++)
        st = AudioQueueAllocateBuffer(g_vq, alloc_bytes, &g_vbuf[i]);
    if (st != noErr) {
        fprintf(stderr, "[svtts] no output device (status %d)\n", (int)st);
        v_stop();
        return -1;
    }
    pthread_mutex_lock(&g_vmu);
    g_voffset = g_vqueued = 0;
    g_vdone = 0;
    for (int i = 0; i < VBUF_N; i++) v_fill_locked(g_vbuf[i]);
    pthread_mutex_unlock(&g_vmu);
    st = AudioQueueStart(g_vq, NULL);
    if (st == noErr) { extern float hal_output_volume(void); AudioQueueSetParameter(g_vq, kAudioQueueParam_Volume, hal_output_volume()); }
    if (st != noErr) {
        v_stop();
        return -1;
    }
    return 0;
}
#else
static hwh_audio_linux_t *g_vq;
static pthread_t g_vthr;
static int g_vthr_up;
static int g_vstop_req;
static int g_vpaused;
static pthread_mutex_t g_vmu = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t g_vcv = PTHREAD_COND_INITIALIZER;
static uint32_t g_voffset;
static int g_vdone;
static int g_voff;

static void *v_linux_thread(void *arg) {
    hwh_audio_linux_t *dev = (hwh_audio_linux_t *)arg;
    extern float hal_output_volume(void);
    extern void voice_capture(const unsigned char *p, uint32_t n, uint32_t rate);
    for (;;) {
        pthread_mutex_lock(&g_vmu);
        while (g_vpaused && !g_vstop_req)
            pthread_cond_wait(&g_vcv, &g_vmu);
        if (g_vstop_req || g_voffset >= g_pcm_bytes) {
            int stopped = g_vstop_req;
            pthread_mutex_unlock(&g_vmu);
            if (!stopped) hwh_audio_linux_drain(dev);
            pthread_mutex_lock(&g_vmu);
            if (!g_vstop_req) g_vdone = 1;
            pthread_mutex_unlock(&g_vmu);
            break;
        }
        uint32_t n = g_pcm_bytes - g_voffset;
        if (n > VBUF_BYTES) n = VBUF_BYTES;
        const unsigned char *p = g_pcm + g_voffset;
        g_voffset += n;
        pthread_mutex_unlock(&g_vmu);
        voice_capture(p, n, g_rate);
        if (hwh_audio_linux_write(dev, p, n, hal_output_volume()) != 0) {
            pthread_mutex_lock(&g_vmu);
            g_vdone = 1;
            pthread_mutex_unlock(&g_vmu);
            break;
        }
    }
    return NULL;
}

static void v_stop(void) {
    pthread_mutex_lock(&g_vmu);
    g_vstop_req = 1;
    g_vpaused = 0;
    pthread_cond_broadcast(&g_vcv);
    int join = g_vthr_up;
    g_vthr_up = 0;
    hwh_audio_linux_t *q = g_vq;
    g_vq = NULL;
    pthread_mutex_unlock(&g_vmu);
    if (q) hwh_audio_linux_flush(q);
    if (join) pthread_join(g_vthr, NULL);
    if (q) hwh_audio_linux_close(q);
}

static int v_start(void) {
    static int off = -1;
    if (off < 0) { const char *e = getenv("RECOMP_AUDIO"); off = (e && !atoi(e)) ? 1 : 0; }
    if (off) { g_voff = 1; return 0; }
    v_stop();
    hwh_audio_linux_t *q = hwh_audio_linux_open("Speech", g_rate, 1, 16);
    if (!q) {
        fprintf(stderr, "[svtts] no Linux output device — staying silent\n");
        g_voff = 1;
        return 0;
    }
    pthread_mutex_lock(&g_vmu);
    g_vq = q;
    g_voff = 0;
    g_voffset = 0;
    g_vdone = 0;
    g_vstop_req = 0;
    g_vpaused = 0;
    int rc = pthread_create(&g_vthr, NULL, v_linux_thread, q);
    if (rc == 0) g_vthr_up = 1;
    pthread_mutex_unlock(&g_vmu);
    if (rc != 0) {
        hwh_audio_linux_close(q);
        g_vq = NULL;
        g_voff = 1;
        return 0;
    }
    return 0;
}
#endif

/* ── The sidecar ── */
#ifdef _WIN32
static HANDLE g_sv_proc = NULL;
static HANDLE g_sv_rd = NULL, g_sv_wr = NULL;
#define SV_RUNNING() (g_sv_proc != NULL)

static int sv_logging(void) {
    const char *e = getenv("RECOMP_LOG_TTS");
    return e && *e && atoi(e);
}

static int win_file_exists(const char *p) {
    DWORD attr = GetFileAttributesA(p);
    return attr != INVALID_FILE_ATTRIBUTES && !(attr & FILE_ATTRIBUTE_DIRECTORY);
}

static int sv_find_session(char *out, size_t cap) {
    const char *env = getenv("HWH_TTS_SESSION");
    if (env && *env) {
        if (!win_file_exists(env)) {
            fprintf(stderr, "[svtts] HWH_TTS_SESSION=%s not found\n", env);
            return 0;
        }
        snprintf(out, cap, "%s", env);
        return 1;
    }
    char self[1024];
    DWORD n = GetModuleFileNameA(NULL, self, sizeof self - 1);
    if (n > 0 && n < sizeof self) {
        self[n] = 0;
        char *slash = strrchr(self, '\\');
        if (!slash) slash = strrchr(self, '/');
        if (slash) {
            slash[1] = 0;
            char cand[1024];
            snprintf(cand, sizeof cand, "%ssv-session.exe", self);
            if (win_file_exists(cand)) { snprintf(out, cap, "%s", cand); return 1; }
        }
    }
    static const char *roots[] = { "", "../", "../../", "../../../", "../../../../" };
    const char *leaf = "port/target/release/sv-session.exe";
    char path[1024];
    for (unsigned i = 0; i < sizeof roots / sizeof roots[0]; i++) {
        snprintf(path, sizeof path, "%s%s", roots[i], leaf);
        if (win_file_exists(path)) { snprintf(out, cap, "%s", path); return 1; }
    }
    const char *root = getenv("HWH_ROOT");
    if (root && *root) {
        snprintf(path, sizeof path, "%s/%s", root, leaf);
        if (win_file_exists(path)) { snprintf(out, cap, "%s", path); return 1; }
    }
    return 0;
}

static void sv_kill(void) {
    if (g_sv_proc) {
        TerminateProcess(g_sv_proc, 1);
        WaitForSingleObject(g_sv_proc, 2000);
        CloseHandle(g_sv_proc);
        g_sv_proc = NULL;
    }
    if (g_sv_rd) { CloseHandle(g_sv_rd); g_sv_rd = NULL; }
    if (g_sv_wr) { CloseHandle(g_sv_wr); g_sv_wr = NULL; }
}

static int sv_spawn(void) {
    sv_kill();
    char path[1024];
    if (!sv_find_session(path, sizeof path)) {
        fprintf(stderr, "[svtts] no speech engine: sv-session.exe not found\n");
        return -1;
    }
    SECURITY_ATTRIBUTES sa;
    memset(&sa, 0, sizeof sa);
    sa.nLength = sizeof sa;
    sa.bInheritHandle = TRUE;
    HANDLE in_rd = NULL, in_wr = NULL, out_rd = NULL, out_wr = NULL;
    if (!CreatePipe(&in_rd, &in_wr, &sa, 0) || !CreatePipe(&out_rd, &out_wr, &sa, 0)) {
        if (in_rd) CloseHandle(in_rd); if (in_wr) CloseHandle(in_wr);
        if (out_rd) CloseHandle(out_rd); if (out_wr) CloseHandle(out_wr);
        return -1;
    }
    SetHandleInformation(in_wr, HANDLE_FLAG_INHERIT, 0);
    SetHandleInformation(out_rd, HANDLE_FLAG_INHERIT, 0);

    STARTUPINFOA si;
    PROCESS_INFORMATION pi;
    memset(&si, 0, sizeof si);
    memset(&pi, 0, sizeof pi);
    si.cb = sizeof si;
    si.dwFlags = STARTF_USESTDHANDLES;
    si.hStdInput = in_rd;
    si.hStdOutput = out_wr;
    si.hStdError = GetStdHandle(STD_ERROR_HANDLE);

    char cmdline[1100];
    snprintf(cmdline, sizeof cmdline, "\"%s\"", path);
    BOOL ok = CreateProcessA(path, cmdline, NULL, NULL, TRUE,
                             CREATE_NO_WINDOW, NULL, NULL, &si, &pi);
    CloseHandle(in_rd);
    CloseHandle(out_wr);
    if (!ok) {
        CloseHandle(in_wr);
        CloseHandle(out_rd);
        return -1;
    }
    CloseHandle(pi.hThread);
    g_sv_proc = pi.hProcess;
    g_sv_wr = in_wr;
    g_sv_rd = out_rd;
    if (sv_logging()) fprintf(stderr, "[svtts] speech engine started: pid %lu, %s\n", (unsigned long)pi.dwProcessId, path);
    return 0;
}

static int wr_all(HANDLE h, const void *p, size_t n) {
    const unsigned char *b = (const unsigned char *)p;
    while (n) {
        DWORD chunk = n > 65536 ? 65536 : (DWORD)n;
        DWORD w = 0;
        if (!WriteFile(h, b, chunk, &w, NULL) || w == 0) return -1;
        b += w; n -= (size_t)w;
    }
    return 0;
}

struct sv_rd { HANDLE fd; unsigned char buf[8192]; size_t len, pos; };
static uint32_t g_rd_deadline;

static int rd_fill(struct sv_rd *r) {
    if (r->pos < r->len) return 0;
    for (;;) {
        DWORD avail = 0;
        if (!PeekNamedPipe(r->fd, NULL, 0, NULL, &avail, NULL)) return -1;
        if (avail > 0) break;
        int32_t left = (int32_t)(g_rd_deadline - hal_timegettime_ms());
        if (left <= 0) { errno = ETIMEDOUT; return -1; }
        DWORD exit_code = 0;
        if (g_sv_proc && GetExitCodeProcess(g_sv_proc, &exit_code) && exit_code != STILL_ACTIVE)
            return -1;
        Sleep(1);
    }
    DWORD got = 0;
    if (!ReadFile(r->fd, r->buf, (DWORD)sizeof r->buf, &got, NULL) || got == 0) return -1;
    r->pos = 0; r->len = (size_t)got;
    return 0;
}
static int rd_bytes(struct sv_rd *r, void *dst, size_t n) {
    unsigned char *d = (unsigned char *)dst;
    for (size_t k = 0; k < n; ) {
        if (rd_fill(r) != 0) return -1;
        size_t m = r->len - r->pos;
        if (m > n - k) m = n - k;
        memcpy(d + k, r->buf + r->pos, m);
        r->pos += m; k += m;
    }
    return 0;
}
static int rd_line(struct sv_rd *r, char *out, size_t cap) {
    size_t n = 0;
    for (;;) {
        if (rd_fill(r) != 0) return -1;
        unsigned char c = r->buf[r->pos++];
        if (c == '\n') break;
        if (c == '\r') continue;
        if (n + 1 >= cap) return -1;
        out[n++] = (char)c;
    }
    out[n] = 0;
    return (int)n;
}
#else
static pid_t g_sv_pid = -1;
static int g_sv_rd = -1, g_sv_wr = -1;   /* its stdout, its stdin */
#define SV_RUNNING() (g_sv_pid >= 0)

static int sv_logging(void) {
    const char *e = getenv("RECOMP_LOG_TTS");
    return e && *e && atoi(e);
}


/* R-09: the current line's mood for the TTS router's `mood=` line (0 = none).
 * Settable by host/mod tooling through hwh_tts_set_mood(); the engine's own
 * mood opcode (MAIN16 seg052) has no HAL seam yet, so a fixed value may also
 * be given as HWH_TTS_MOOD. */
static int g_tts_mood;
void hwh_tts_set_mood(int mood) { g_tts_mood = mood; }
static int tts_mood(void) {
    if (g_tts_mood > 0) return g_tts_mood;
    const char *e = getenv("HWH_TTS_MOOD");
    return (e && *e) ? atoi(e) : 0;
}
static int g_sv_router;                 /* the session found is tts-router */

static int sv_find_session(char *out, size_t cap) {
    static const char *roots[] = { "", "../", "../../", "../../../", "../../../../" };
    g_sv_router = 0;
    /* HWH_TTS_ROUTER=1 (or a path): route through tts-router — the pluggable
     * engine (SoftVoice by default; local/cloud engines per personality).
     * Without it the authentic sv-session answers, as before. */
    const char *router = getenv("HWH_TTS_ROUTER");
    int want_router = router && *router && strcmp(router, "0") != 0;
    const char *leaf = want_router ? "port/target/release/tts-router" : "port/target/release/sv-session";
    const char *env = getenv("HWH_TTS_SESSION");
    if (!env || !*env) env = (want_router && strchr(router, '/')) ? router : NULL;
    if (env && *env) {
        if (access(env, X_OK) != 0) {
            fprintf(stderr, "[svtts] speech engine %s is not executable\n", env);
            return 0;
        }
        snprintf(out, cap, "%s", env);
        g_sv_router = strstr(env, "tts-router") != NULL;
        return 1;
    }
    char path[1024];
    /* the bundle keeps its sidecars beside the executable */
#ifdef __APPLE__
    {
        uint32_t size = sizeof path;
        if (_NSGetExecutablePath(path, &size) == 0) {
            char *slash = strrchr(path, '/');
            if (slash) {
                snprintf(slash + 1, sizeof path - (size_t)(slash + 1 - path), "%s",
                         want_router ? "tts-router" : "sv-session");
                if (access(path, X_OK) == 0) {
                    snprintf(out, cap, "%s", path);
                    g_sv_router = want_router;
                    return 1;
                }
            }
        }
    }
#endif
    for (unsigned i = 0; i < sizeof roots / sizeof roots[0]; i++) {
        snprintf(path, sizeof path, "%s%s", roots[i], leaf);
        if (access(path, X_OK) == 0) {
            snprintf(out, cap, "%s", path);
            g_sv_router = want_router;
            return 1;
        }
    }
    if (want_router) {                    /* the router is optional: fall back to the authentic engine */
        leaf = "port/target/release/sv-session";
        for (unsigned i = 0; i < sizeof roots / sizeof roots[0]; i++) {
            snprintf(path, sizeof path, "%s%s", roots[i], leaf);
            if (access(path, X_OK) == 0) { snprintf(out, cap, "%s", path); return 1; }
        }
    }
    const char *root = getenv("HWH_ROOT");
    if (root && *root) {
        snprintf(path, sizeof path, "%s/%s", root, leaf);
        if (access(path, X_OK) == 0) { snprintf(out, cap, "%s", path); return 1; }
    }
    return 0;
}

static void sv_kill(void) {
    if (g_sv_pid > 0) {
        kill(g_sv_pid, SIGKILL);
        waitpid(g_sv_pid, NULL, 0);
        g_sv_pid = -1;
    }
    if (g_sv_rd >= 0) close(g_sv_rd);
    if (g_sv_wr >= 0) close(g_sv_wr);
    g_sv_rd = g_sv_wr = -1;
}

static int sv_spawn(void) {
    sv_kill();
    char path[1024];
    if (!sv_find_session(path, sizeof path)) {
        fprintf(stderr, "[svtts] no speech engine: port/target/release/sv-session not found "
                        "(build it: cd port && cargo build -p hwh-tts --release --bins)\n");
        return -1;
    }
    int in[2], out[2];
    if (pipe(in) != 0 || pipe(out) != 0) { close(in[0]); close(in[1]); close(out[0]); close(out[1]); return -1; }
    pid_t pid = fork();
    if (pid == 0) {
        /* the child: only dup2/close/execl before exec */
        dup2(in[0], 0);
        dup2(out[1], 1);
        close(in[0]); close(in[1]); close(out[0]); close(out[1]);
        execl(path, path, (char *)NULL);
        _exit(127);
    }
    close(in[0]); close(out[1]);
    if (pid < 0) { close(in[1]); close(out[0]); return -1; }
    g_sv_wr = in[1]; g_sv_rd = out[0]; g_sv_pid = pid;
    if (sv_logging()) fprintf(stderr, "[svtts] speech engine started: pid %d, %s\n", (int)pid, path);
    return 0;
}

static int wr_all(int fd, const void *p, size_t n) {
    const unsigned char *b = p;
    while (n) {
        ssize_t w = write(fd, b, n);
        if (w < 0) { if (errno == EINTR) continue; return -1; }
        if (w == 0) return -1;
        b += w; n -= (size_t)w;
    }
    return 0;
}

/* A line/byte reader over the sidecar's stdout with a deadline. */
struct sv_rd { int fd; unsigned char buf[8192]; size_t len, pos; };
static uint32_t g_rd_deadline;

static int rd_fill(struct sv_rd *r) {
    if (r->pos < r->len) return 0;
    struct pollfd p = { r->fd, POLLIN, 0 };
    for (;;) {
        int32_t left = (int32_t)(g_rd_deadline - hal_timegettime_ms());
        if (left <= 0) { errno = ETIMEDOUT; return -1; }
        int rc = poll(&p, 1, left);
        if (rc > 0) break;
        if (rc < 0 && errno == EINTR) continue;
        return -1;
    }
    ssize_t n = read(r->fd, r->buf, sizeof r->buf);
    if (n <= 0) return -1;
    r->pos = 0; r->len = (size_t)n;
    return 0;
}
static int rd_bytes(struct sv_rd *r, void *dst, size_t n) {
    unsigned char *d = dst;
    for (size_t k = 0; k < n; ) {
        if (rd_fill(r) != 0) return -1;
        size_t m = r->len - r->pos;
        if (m > n - k) m = n - k;
        memcpy(d + k, r->buf + r->pos, m);
        r->pos += m; k += m;
    }
    return 0;
}
static int rd_line(struct sv_rd *r, char *out, size_t cap) {
    size_t n = 0;
    for (;;) {
        if (rd_fill(r) != 0) return -1;
        unsigned char c = r->buf[r->pos++];
        if (c == '\n') break;
        if (n + 1 >= cap) return -1;
        out[n++] = (char)c;
    }
    out[n] = 0;
    return (int)n;
}
#endif

static int ent_reserve(unsigned n) {
    if (n <= g_ent_cap) return 0;
    CPU *c = hal_cpu();
    unsigned cap = n < 256 ? 256 : n;
    uint32_t bytes = cap * SV_ENTRY_BYTES;
    uint32_t base = (c->heap_next + 0xFu) & ~0xFu;    /* as KERNEL_GLOBALALLOC binds a block */
    if (c->next_sel == 0 || base > c->heap_end || bytes > c->heap_end - base) return -1;
    c->heap_next = base + bytes;
    g_ent_sel = c->next_sel++;
    c->sel_base[g_ent_sel] = base;
    g_ent_base = base;
    g_ent_cap = cap;
    return 0;
}

/* ── Posts ── */
static void sv_post_entry(uint16_t message, unsigned i) {
    hal_msg_push(g_sv_hwnd, g_sv_msg, message,
                 ((uint32_t)g_ent_sel << 16) | (uint16_t)(i * SV_ENTRY_BYTES));
}

/* The end of a job: 1001 to the narrator window (svtts 1:181). The status
 * block the DLL points at carries nothing HH16 reads: it re-posts the
 * message as 999 with the same lParam. */
static void sv_post_finished(void) {
    if (g_sv_hwnd && g_ent_cap)
        sv_post_entry(1001, 0);
}

/* ── The exports ── */
static void sv_open(CPU *cpu) {
    /* SVOpenSpeech(DWORD, DWORD, WORD device, HWND hwnd, LPWORD handle).
     * HH16 pushes `ds, &handle, hwnd, 0xFFFF, 0, 0` (seg099_040C), so the
     * frame holds both dwords, then the device, the window, the handle
     * pointer. The DLL stores the handle before anything can fail (1:c8fb). */
    uint16_t hwnd = a16(cpu, 10);
    uint16_t hoff = a16(cpu, 12), hseg = a16(cpu, 14);
    if (hseg) mem_write16(cpu, hseg, hoff, g_sv_handle);
    if (!g_sv_msg) g_sv_msg = hal_register_window_message("SVSyncMessages");
    memset(g_pset, 0, sizeof g_pset);     /* a new voice starts from the engine's defaults */
    g_sv_hwnd = hwnd;
    if (!SV_RUNNING() && sv_spawn() != 0) { cpu->ax = SV_ERR_ALLOC; cpu->dx = 0; return; }
    if (ent_reserve(1) != 0) { cpu->ax = SV_ERR_ALLOC; cpu->dx = 0; return; }
    g_sv_open = 1;
    g_sv_state = SV_STATE_IDLE;
    cpu->ax = 0; cpu->dx = 0;
    if (sv_logging())
        fprintf(stderr, "[svtts] SVOpenSpeech(hwnd=%04X) -> handle %04X\n", hwnd, g_sv_handle);
}

static void sv_close(CPU *cpu) {
    if (!g_sv_open) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    v_stop();
    g_job_active = g_timer_on = 0;
    g_sv_state = SV_STATE_IDLE;
    g_sv_open = 0;
    sv_kill();
    cpu->ax = 0; cpu->dx = 0;
    if (sv_logging()) fprintf(stderr, "[svtts] SVCloseSpeech\n");
}

static void sv_text_to_phon(CPU *cpu) {
    /* SVTextToPhon(DWORD handle, DWORD language, LPSTR buf, DWORD size,
     * LPSTR text) is svtran.dll's own export (segment 1, 0x1B30), run from
     * the lifted DLL (tools/svtran_lift.sh; recomp/hal/svtran_lift.c): its
     * normalizer, its per-word stages and its answers are the code, not a
     * reading of it. What it writes is what SVNarrate's Win16 streamer
     * reads — phonetic spellings, numbers and symbols spoken as the DLL
     * speaks them, and MAIN16's " {{usync 1}} " as " {usync 1} " (svtran
     * 1:1fa0 copies a `{{...}}` word from the second brace, lower-cased).
     * HH16 reads buf no further than its first byte (seg099_06c6); the
     * sidecar is handed the buffer.
     * tools/svtran_oracle.sh prints it for any line of text. */
    if (svtran_text_to_phon(cpu) != 0) { cpu->ax = SV_ERR_ALLOC; cpu->dx = 0; return; }
    uint16_t boff = a16(cpu, 12), bseg = a16(cpu, 14);
    uint32_t size = a32(cpu, 8);
    uint32_t cap = size ? size - 1 : 0;   /* the export leaves buf terminated inside `size` */
    if (cap > SV_TEXT_MAX) cap = SV_TEXT_MAX;
    unsigned n = 0;
    for (; n < cap && bseg; n++) {
        uint8_t ch = mem_read8(cpu, bseg, (uint16_t)(boff + n));
        if (!ch) break;
        g_sv_text[n] = (char)ch;
    }
    g_sv_text[n] = 0;
    if (sv_logging())
        fprintf(stderr, "[svtts] SVTextToPhon(language=%u, size=%u) -> %04X:%04X \"%s\"\n",
                (unsigned)a32(cpu, 4), (unsigned)size, (unsigned)cpu->ax, (unsigned)cpu->dx,
                g_sv_text);
    if (sv_logging()) { extern const char *g_fn_ring[]; extern unsigned g_fn_ring_pos;
        fprintf(stderr, "[svtts]   callers:");
        for (int k = 28; k > 0; k--) { const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)k) & 4095]; fprintf(stderr, " %s", nm ? nm : "?"); }
        fprintf(stderr, "\n"); }
}

const char *svtts_translated_text(void) { return g_sv_text; }

static uint32_t le32(const unsigned char *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}
static uint16_t le16(const unsigned char *p) {
    return (uint16_t)(p[0] | (p[1] << 8));
}

/* The sidecar did not answer as the protocol says: it is gone or broken.
 * Drop it (the next call starts a fresh one) and report the DLL's own
 * allocation failure. */
static uint16_t sv_engine_lost(const char *where) {
    fprintf(stderr, "[svtts] the speech engine did not answer (%s; %s) — restarting it\n",
            where, strerror(errno));
    sv_kill();
    return SV_ERR_ALLOC;
}

/* R-09 (see the pacing section below): the play's caption table for a session */
static char g_pac_json[1024];
static int g_pac_json_forced;

/* Ask the sidecar for one utterance. Fills the job's PCM, notes and their
 * guest entries; 0, or the SoftVoice code SVNarrate returns. */
static uint16_t sv_synthesize(void) {
    if (!SV_RUNNING() && sv_spawn() != 0) return SV_ERR_ALLOC;
    size_t cap = strlen(g_sv_text) + 320 + sizeof g_pac_json + 16;   /* room for the play's lut= line */
    char *req = malloc(cap);            /* the request is as long as the buffer */
    if (!req) return SV_ERR_ALLOC;
    /* The authentic session takes `voice=`/`vt=0` (its voice comes from the
     * sv_personality line). The router keys each character by vt = the
     * SoftVoice personality as a 1-based slot (1..20, also named p<n>) and
     * takes the mood= extension; sv-session would reject that line. */
    int n = g_sv_router
        ? snprintf(req, cap, "voice=p%d\nvt=%d\nmood=%d\n",
                   (int)g_pval[P_PERSONALITY] + 1, (int)g_pval[P_PERSONALITY] + 1, tts_mood())
        : snprintf(req, cap, "voice=\nvt=0\n");
    for (int i = 0; i < P_COUNT && (size_t)n < cap; i++)
        if (g_pset[i])
            n += snprintf(req + n, cap - (size_t)n, "sv_%s=%d\n", P_LINE[i], (int)paced(i));
    { /* R-09: the play's own caption table for the session (the protocol's `lut=` line) —
       * only while the play overrides pacing; an empty one asks for the engine's own pace */
      if (g_pac_json_forced && (size_t)n < cap)
          n += snprintf(req + n, cap - (size_t)n, "lut=%s\n", g_pac_json); }
    if (n > 0 && (size_t)n < cap)
        n += snprintf(req + n, cap - (size_t)n, "narrate=%u\ntext=%s\n",
                      (unsigned)(g_sv_flags & 0xFFFFu), g_sv_text);
    int built = n > 0 && (size_t)n < cap;
    int wr = built ? wr_all(g_sv_wr, req, (size_t)n) : 0;
    free(req);
    if (!built) return SV_ERR_PHONEME;
    if (wr != 0) return sv_engine_lost("write");

    struct sv_rd r;
    memset(&r, 0, sizeof r);
    r.fd = g_sv_rd;
    g_rd_deadline = hal_timegettime_ms() + 10000;
    char line[96];
    if (rd_line(&r, line, sizeof line) < 0) return sv_engine_lost("first line");
    uint16_t code = 0;
    if (sscanf(line, "error=%hu", &code) == 1) {
        int idx = code >= SV_ERR_BASE && code < SV_ERR_BASE + 22 ? code - SV_ERR_BASE : 22;
        fprintf(stderr, "[svtts] engine: %s (%04X)\n", SV_ERROR_TEXTS[idx], code);
        return code ? code : SV_ERR_ALLOC;
    }
    unsigned ticks = 0, nsync = 0, wav_len = 0;
    if (sscanf(line, "duration_ticks=%u", &ticks) != 1) return sv_engine_lost("duration line");
    /* rd_line answers a line's length, negative when the engine failed */
    if (rd_line(&r, line, sizeof line) < 0 || sscanf(line, "sync=%u", &nsync) != 1 || nsync > 65535)
        return sv_engine_lost("sync line");
    if (nsync > g_notes_cap) {
        struct sv_note *grown = realloc(g_notes, nsync * sizeof *grown);
        if (!grown) return SV_ERR_ALLOC;
        g_notes = grown;
        g_notes_cap = nsync;
    }
    for (unsigned k = 0; k < nsync; k++) {
        unsigned long long sample = 0;
        unsigned message = 0, value = 0;
        if (rd_line(&r, line, sizeof line) < 0 ||
            sscanf(line, "n %llu %u %u", &sample, &message, &value) != 3 ||
            message > 0xFFFF || value > 0xFFFF)
            return sv_engine_lost("a sync entry");
        g_notes[k].sample = sample;
        g_notes[k].message = (uint16_t)message;
        g_notes[k].value = (uint16_t)value;
    }
    if (rd_line(&r, line, sizeof line) < 0 || sscanf(line, "wav_len=%u", &wav_len) != 1 ||
        wav_len < 44 || wav_len > (16u << 20))
        return sv_engine_lost("wav length line");

    unsigned char *wav = malloc(wav_len);     /* the job's buffer: no queue is alive now */
    if (!wav) return SV_ERR_ALLOC;
    if (rd_bytes(&r, wav, wav_len) != 0) { free(wav); return sv_engine_lost("wav bytes"); }
    /* the canonical header the session writes: RIFF/WAVE, PCM mono 16-bit */
    uint32_t rate = le32(wav + 24);
    if (memcmp(wav, "RIFF", 4) != 0 || memcmp(wav + 8, "WAVE", 4) != 0 ||
        le16(wav + 22) != 1 || le16(wav + 34) != 16 || rate < 4000 || rate > 48000) {
        free(wav);
        return SV_ERR_FORMAT;
    }
    if (ent_reserve(nsync ? nsync : 1) != 0) { free(wav); return SV_ERR_ALLOC; }
    CPU *c = hal_cpu();
    for (unsigned k = 0; k < nsync; k++)      /* the word each post carries, where HH16 reads it */
        mem_write16(c, g_ent_sel, (uint16_t)(k * SV_ENTRY_BYTES + 8), g_notes[k].value);
    free(g_wav);
    g_wav = wav;
    g_pcm = wav + 44;                   /* the device reads the samples, never the header */
    g_pcm_bytes = wav_len - 44;
    g_rate = rate;
    g_nnotes = nsync;
    g_nominal_ms = (uint32_t)((uint64_t)(g_pcm_bytes / 2) * 1000u / g_rate);
    if (sv_logging())
        fprintf(stderr, "[svtts] engine: %u samples (%u ms), %u ticks, %u posts\n",
                g_pcm_bytes / 2, g_nominal_ms, ticks, nsync);
    return 0;
}

/* An export's failure: the code, and the text HH16 will show for it. */
static void sv_fail(CPU *cpu, uint16_t code) {
    fprintf(stderr, "[svtts] -> %04X %s\n", code,
            code >= SV_ERR_BASE && code < SV_ERR_BASE + 22 ? SV_ERROR_TEXTS[code - SV_ERR_BASE] : "?");
    cpu->ax = code;
    cpu->dx = 0;
}

static void sv_narrate(CPU *cpu) {
    /* SVNarrate(DWORD, DWORD flags, HWND, LPSTR buf, HANDLE) */
    uint32_t flags = a32(cpu, 4);
    uint16_t hwnd = a16(cpu, 8);
    uint16_t handle = a16(cpu, 14);
    if (sv_logging())
        fprintf(stderr, "[svtts] SVNarrate(flags=%04X, hwnd=%04X, handle=%04X)\n",
                (unsigned)(flags & 0xFFFFu), hwnd, handle);
    if (!g_sv_open || handle != g_sv_handle) { sv_fail(cpu, SV_ERR_HANDLE); return; }
    if (!g_sv_msg) g_sv_msg = hal_register_window_message("SVSyncMessages");
    if (g_job_active) {
        /* a job is in progress: bit 0x20 overrides it, anything else is busy */
        if (!(flags & 0x20)) { sv_fail(cpu, SV_ERR_BUSY); return; }
        v_stop();
        g_timer_on = 0;
        g_next_note = g_nnotes;
        g_sv_state = SV_STATE_IDLE;
        sv_post_finished();           /* the DLL runs SVAbort here */
    }
    g_sv_hwnd = hwnd;
    g_sv_flags = flags;
    g_job_active = 1;
    uint16_t err = sv_synthesize();
    if (err) {
        g_job_active = 0;
        g_sv_state = SV_STATE_IDLE;
        sv_fail(cpu, err);
        return;
    }
    if (!g_pcm_bytes) {
        /* nothing to play: the DLL posts the end at once (svtts 1:2aec) */
        g_job_active = 0;
        sv_post_finished();
        fprintf(stderr, "[svtts] narrate flags=%04X | \"%s\" | nothing to play\n",
                (unsigned)(flags & 0xFFFFu), g_sv_text);
        cpu->ax = 0; cpu->dx = 0;
        return;
    }
    if (v_start() != 0) {
        free(g_wav);
        g_wav = NULL;
        g_pcm = NULL;
        g_pcm_bytes = 0;
        g_job_active = 0;
        g_sv_state = SV_STATE_IDLE;
        sv_fail(cpu, SV_ERR_OPENDEV);
        return;
    }
    g_next_note = 0;
    g_sv_posted = SV_NO_POST;
    g_sv_state = SV_STATE_SPEAKING;
    /* the timer first, the origin right before the first write (1:2a37, 1:296b) */
    g_t0_ms = hal_timegettime_ms();
    g_timer_ms = g_t0_ms + SV_TIMER_MS;
    g_timer_on = (flags & 0x40) ? 0 : 1;
    pac_begin();
    cpu->ax = 0; cpu->dx = 0;
    /* g_t0_ms is the capture seam's clock: the job starts on tick
     * (g_t0_ms − t0) × 30 / 1000 of a capture */
    fprintf(stderr, "[svtts] narrate @%u ms flags=%04X voice=%d rate=%d pitch=%d f0range=%d f0perturb=%d "
                    "avbias=%d vowel=%d voicing=%d f0style=%d | \"%s\" | %u ms, %u posts\n",
            g_t0_ms, (unsigned)(flags & 0xFFFFu), g_pval[P_PERSONALITY], g_pval[P_RATE], g_pval[P_PITCH],
            g_pval[P_F0RANGE], g_pval[P_F0PERTURB], g_pval[P_AVBIAS], g_pval[P_VOWELFACTOR],
            g_pval[P_VOICINGMODE], g_pval[P_F0STYLE], g_sv_text, g_nominal_ms, g_nnotes);
}

static void sv_abort(CPU *cpu) {
    if (!g_sv_open) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    if (g_sv_state & (SV_STATE_SPEAKING | SV_STATE_PAUSED)) {
        /* waveOutReset and the pumped completions (svtts 1:d23e): the job
         * ends here, inside the call */
        v_stop();
        g_timer_on = 0;
        g_next_note = g_nnotes;
        g_sv_state = SV_STATE_IDLE;
        g_job_active = 0;
        sv_post_finished();
    }
    cpu->ax = 0; cpu->dx = 0;
}

static void sv_pause(CPU *cpu) {
    if (!g_sv_open) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    if (g_sv_state == SV_STATE_SPEAKING) {
#ifdef __APPLE__
        if (g_vq) AudioQueuePause(g_vq);
#else
        pthread_mutex_lock(&g_vmu);
        g_vpaused = 1;
        pthread_mutex_unlock(&g_vmu);
#endif
        g_sv_state = SV_STATE_PAUSED;
        /* the origin becomes "elapsed at pause"; the timer goes away */
        uint32_t now = hal_timegettime_ms();
        g_t0_ms = now - g_t0_ms;
        g_timer_on = 0;
    }
    cpu->ax = 0; cpu->dx = 0;
}

static void sv_resume(CPU *cpu) {
    if (!g_sv_open) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    if (g_sv_state == SV_STATE_PAUSED) {
#ifdef __APPLE__
        if (g_vq) AudioQueueStart(g_vq, NULL);
        if (g_vq) { extern float hal_output_volume(void); AudioQueueSetParameter(g_vq, kAudioQueueParam_Volume, hal_output_volume()); }
#else
        pthread_mutex_lock(&g_vmu);
        g_vpaused = 0;
        pthread_cond_broadcast(&g_vcv);
        pthread_mutex_unlock(&g_vmu);
#endif
        g_sv_state = SV_STATE_SPEAKING;
        uint32_t now = hal_timegettime_ms();
        g_t0_ms = now - g_t0_ms;                 /* the origin moves by the pause */
        if (!(g_sv_flags & 0x40)) {
            g_timer_ms = now + SV_TIMER_MS;      /* timeSetEvent starts a new period */
            g_timer_on = 1;
        }
    }
    cpu->ax = 0; cpu->dx = 0;
}

static void sv_get_error_text(CPU *cpu) {
    /* SVGetErrorText(DWORD code, LPSTR buf, WORD size) — svtts 1:ce90 */
    uint16_t size = a16(cpu, 0);
    uint32_t code = a32(cpu, 2);
    uint16_t boff = a16(cpu, 6), bseg = a16(cpu, 8);
    if (size == 0) { cpu->ax = 0; cpu->dx = 0; return; }
    int idx;
    if (code == 0) {
        idx = 0;
    } else {
        int i = (int)(uint16_t)code - SV_ERR_BASE;
        idx = (i < 0 || i > 0x15) ? 0x16 : i;
    }
    const char *s = SV_ERROR_TEXTS[idx];
    uint32_t n = (uint32_t)strlen(s);
    if (n > (uint32_t)size - 1) n = (uint32_t)size - 1;
    if (bseg) {
        mem_write8(cpu, bseg, boff, 0);
        for (uint32_t k = 0; k < n; k++) mem_write8(cpu, bseg, (uint16_t)(boff + k), (uint8_t)s[k]);
    }
    cpu->ax = (idx == 0x16) ? SV_ERR_RANGE : 0;
    cpu->dx = 0;
}

static void sv_set(CPU *cpu, int slot) {
    /* (HANDLE, WORD value) — 4 bytes */
    uint16_t handle = a16(cpu, 2);
    int32_t v = (int16_t)a16(cpu, 0);
    if (!g_sv_open || handle != g_sv_handle) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    if (P_LO[slot] != P_HI[slot] && (v < P_LO[slot] || v > P_HI[slot])) {
        cpu->ax = SV_ERR_RANGE; cpu->dx = 0;       /* stored nothing */
        return;
    }
    g_pval[slot] = v;
    g_pset[slot] = 1;
    cpu->ax = 0; cpu->dx = 0;
}
static void sv_set_personality(CPU *cpu) { sv_set(cpu, P_PERSONALITY); }
static void sv_set_rate(CPU *cpu)        { sv_set(cpu, P_RATE); }
static void sv_set_pitch(CPU *cpu)        { sv_set(cpu, P_PITCH); }
static void sv_set_f0range(CPU *cpu)      { sv_set(cpu, P_F0RANGE); }
static void sv_set_f0perturb(CPU *cpu)    { sv_set(cpu, P_F0PERTURB); }
static void sv_set_avbias(CPU *cpu)       { sv_set(cpu, P_AVBIAS); }
static void sv_set_vowelfactor(CPU *cpu)  { sv_set(cpu, P_VOWELFACTOR); }
static void sv_set_voicingmode(CPU *cpu)  { sv_set(cpu, P_VOICINGMODE); }
static void sv_set_f0style(CPU *cpu)      { sv_set(cpu, P_F0STYLE); }

/* HH16's resolve order (seg099_02c5) — also GAME_RESOLVE_ORDER in the crate. */
typedef void (*SvFn)(CPU *cpu);
static const struct { const char *name; SvFn fn; int purge; } SV_EXPORTS[SVTTS_NEXPORTS] = {
    { "SVOpenSpeech",    sv_open,             16 },
    { "SVCloseSpeech",   sv_close,             2 },
    { "SVAbort",         sv_abort,             2 },
    { "SVTextToPhon",    sv_text_to_phon,     20 },
    { "SVNarrate",       sv_narrate,          16 },
    { "SVGetErrorText",  sv_get_error_text,   10 },
    { "SVPause",         sv_pause,             2 },
    { "SVResume",        sv_resume,            2 },
    { "SVSetRate",       sv_set_rate,          4 },
    { "SVSetPitch",      sv_set_pitch,         4 },
    { "SVSetF0Perturb",  sv_set_f0perturb,     4 },
    { "SVSetF0Range",    sv_set_f0range,       4 },
    { "SVSetAVBias",     sv_set_avbias,        4 },
    { "SVSetVowelFactor", sv_set_vowelfactor,  4 },
    { "SVSetPersonality", sv_set_personality,  4 },
    { "SVSetVoicingMode", sv_set_voicingmode,  4 },
    { "SVSetF0Style",    sv_set_f0style,       4 },
};

int svtts_resolve(const char *base, uint16_t *idx) {
    for (int i = 0; i < SVTTS_NEXPORTS; i++) {
        if (!strcasecmp(base, SV_EXPORTS[i].name)) { *idx = (uint16_t)i; return 1; }
    }
    return 0;
}

/* The dispatch fallback for FFF0:0x200 + idx (dispatch_kernel_export). The
 * export sets AX (DX) and the frame is popped here with its own purge. */
int svtts_dispatch(CPU *cpu, uint16_t idx) {
    SV_EXPORTS[idx].fn(cpu);
    cpu->sp = (uint16_t)(cpu->sp + 4 + SV_EXPORTS[idx].purge);
    return 1;
}

/* ── Measurement pacing: HWH_PACING_LUT=<caption schedule> ──
 * The Win95 engine and the Mac recording speak at different rates, so the
 * captions cannot land on a golden master's ticks by speech length alone:
 * paragraph 1 of the bioclass play runs 620 ticks here against the
 * recording's 885. A caption schedule measured from the recording
 * (tools/caption_schedule.py) names, for every caption of the play, the
 * tick it appears on, the last tick it is still whole, and the sync note
 * whose posting reveals it (a 1008 repaints the narrator and advances the
 * typewriter). With it every note is posted on a timeline through those
 * knots, and a job ends at its last caption's end. The schedule's tick 0
 * is the first job's start. A line is never held less than
 * PAC_MIN_LINE_MS, and a job that starts late (its cue ran longer than the
 * recording's) never bursts its overdue lines. Jobs the schedule does not
 * name run at natural speed.
 * Silent clock only (RECOMP_AUDIO=0): real audio is not stretched. */
#define PAC_MIN_LINE_MS 400
struct pac_line { uint32_t start_ms, end_ms; int job, note; };
static struct pac_line *g_pac;            /* the schedule, in play order */
static int g_pac_n, g_pac_next;           /* its captions, and the first one not yet spoken */
static int g_pac_tried;                   /* the file was looked for */
static int g_pac_job;                     /* narration jobs so far */
static uint32_t g_pac_anchor_ms;          /* the hal clock at the schedule's tick 0 */
/* The job's posting times, ms after its start, one per note. NULL = the job
 * runs at natural speed. */
static uint32_t *g_pac_due;
static uint32_t g_pac_end_rel_ms;        /* a paced job's end, ms after its start */
/* R-09: the play's own pacing, ahead of the environment. NULL leaves the
 * environment's table (HWH_PACING_LUT for the engine in this process,
 * HWH_CAPTION_LUT in a session); "" is the engine's own pace; a path is that
 * table (a caption_schedule.tsv for the engine here, a durations.json for a
 * session). Either way the engine's schedule is read again, in the new
 * play's order. */
static char g_pac_tsv[1024];
static int g_pac_tsv_forced;
void hwh_svtts_pacing_reload(void) {
    free(g_pac);
    g_pac = NULL;
    free(g_pac_due);
    g_pac_due = NULL;
    g_pac_n = g_pac_next = g_pac_tried = g_pac_job = 0;
    g_pac_anchor_ms = g_pac_end_rel_ms = 0;
}
void hwh_svtts_set_pacing(const char *schedule_tsv, const char *durations_json) {
    g_pac_tsv_forced = schedule_tsv != NULL;
    snprintf(g_pac_tsv, sizeof g_pac_tsv, "%s", schedule_tsv ? schedule_tsv : "");
    g_pac_json_forced = durations_json != NULL;
    snprintf(g_pac_json, sizeof g_pac_json, "%s", durations_json ? durations_json : "");
    hwh_svtts_pacing_reload();
    fprintf(stderr, "[svtts] pacing: %s%s%s\n",
            g_pac_tsv_forced ? (g_pac_tsv[0] ? g_pac_tsv : "the engine's own pace (engine)") : "the environment's table (engine)",
            g_pac_json_forced ? ", " : "",
            g_pac_json_forced ? (g_pac_json[0] ? g_pac_json : "the engine's own pace (session)") : "the environment's table (session)");
}
/* The schedule in effect for the engine here */
const char *hwh_svtts_pacing_tsv(void) {
    if (g_pac_tsv_forced) return g_pac_tsv[0] ? g_pac_tsv : NULL;
    return getenv("HWH_PACING_LUT");
}

static void pac_load(void) {
    const char *path = hwh_svtts_pacing_tsv();
    if (!path || !*path) return;
    FILE *f = fopen(path, "rb");
    if (!f) { fprintf(stderr, "[svtts] pacing: cannot read %s — nominal timing\n", path); return; }
    char line[128];
    int cap = 0;
    while (fgets(line, sizeof line, f)) {
        unsigned idx, a, b, ink0, ink1, frames, job, note;
        if (*line == '#' ||
            sscanf(line, "%u\t%u\t%u\t%u\t%u\t%u\t%u\t%u",
                    &idx, &a, &b, &ink0, &ink1, &frames, &job, &note) != 8)
            continue;
        if (g_pac_n == cap) {
            cap = cap ? cap * 2 : 64;
            struct pac_line *grown = realloc(g_pac, (size_t)cap * sizeof *grown);
            if (!grown) break;
            g_pac = grown;
        }
        g_pac[g_pac_n].start_ms = a * 1000u / 30u;   /* the schedule is in guest ticks */
        g_pac[g_pac_n].end_ms = b * 1000u / 30u;
        g_pac[g_pac_n].job = (int)job;
        g_pac[g_pac_n].note = (int)note;
        g_pac_n++;
    }
    fclose(f);
    fprintf(stderr, "[svtts] pacing: %d captions from %s\n", g_pac_n, path);
}

/* The job that is starting (g_t0_ms is set): its notes against the
 * schedule's captions for this job. */
static void pac_begin(void) {
    free(g_pac_due);
    g_pac_due = NULL;
    if (!g_pac_tried) { g_pac_tried = 1; pac_load(); }
    if (!g_pac_n) return;
    g_pac_job++;
    if (!g_voff) {
        static int said;
        if (!said++) fprintf(stderr, "[svtts] pacing needs the silent clock (RECOMP_AUDIO=0) — nominal timing\n");
        return;
    }
    int first = g_pac_next;
    if (first >= g_pac_n || g_pac[first].job != g_pac_job) return;   /* not in the schedule */
    int nl = 0;
    while (first + nl < g_pac_n && g_pac[first + nl].job == g_pac_job) nl++;
    for (int k = 0; k < nl; k++) {          /* the notes must run forward inside the job */
        int note = g_pac[first + k].note;
        if (note < 0 || note >= (int)g_nnotes || (k && note <= g_pac[first + k - 1].note)) return;
    }
    g_pac_due = calloc(g_nnotes ? g_nnotes : 1, sizeof *g_pac_due);
    if (!g_pac_due) return;
    if (!g_pac_anchor_ms) {
        /* The schedule's tick 0 is the play's start, the Play click the
         * masters' rig marks. RECOMP_PACING_ANCHOR=<n>: the harness's Nth
         * scripted click; without it the first job's start, as before. */
        g_pac_anchor_ms = g_t0_ms - g_pac[0].start_ms;
        const char *a = getenv("RECOMP_PACING_ANCHOR");
        if (a && *a) {
            extern uint32_t hwh_input_script_click_ms(int);
            uint32_t c = hwh_input_script_click_ms(atoi(a));
            if (c) g_pac_anchor_ms = c;
        }
    }
    int n_prev = -1;
    uint32_t t_prev = 0;
    for (int k = 0; k < nl; k++) {
        const struct pac_line *pl = &g_pac[first + k];
        uint32_t t = (g_pac_anchor_ms + pl->start_ms) - g_t0_ms;   /* wraps when the job started late */
        uint32_t floor = t_prev + (k ? PAC_MIN_LINE_MS : 0);
        if ((int32_t)(t - floor) < 0) t = floor;
        if (n_prev < 0) {                  /* the notes before the first caption's keep their own times */
            for (int n = 0; n < pl->note; n++) {
                uint32_t nat = (uint32_t)((uint64_t)g_notes[n].sample * 1000ull / g_rate);
                g_pac_due[n] = (int32_t)(nat - t) < 0 ? nat : t;
            }
        } else {
            for (int n = n_prev; n < pl->note; n++)
                g_pac_due[n] = t_prev + (uint32_t)((uint64_t)(t - t_prev) * (unsigned)(n - n_prev) /
                                                    (unsigned)(pl->note - n_prev));
        }
        n_prev = pl->note;
        t_prev = t;
    }
    /* the job's end is its last caption's: the recording, not this
     * engine's slower speech, decides when the caption clears */
    uint32_t end = (g_pac_anchor_ms + g_pac[first + nl - 1].end_ms) - g_t0_ms;
    if ((int32_t)(end - (t_prev + PAC_MIN_LINE_MS)) < 0) end = t_prev + PAC_MIN_LINE_MS;
    for (int n = n_prev; n < (int)g_nnotes; n++)
        g_pac_due[n] = t_prev + (uint32_t)((uint64_t)(end - t_prev) * (unsigned)(n - n_prev) /
                                           (unsigned)((int)g_nnotes - n_prev));
    g_pac_end_rel_ms = end;
    g_pac_next = first + nl;
    fprintf(stderr, "[svtts] pacing: job %d, captions %d..%d on notes %d..%d of %u, the job ends %u ms after its start\n",
            g_pac_job, first + 1, first + nl, g_pac[first].note, g_pac[first + nl - 1].note,
            (unsigned)g_nnotes, end);
}

/* ── The marker timer and the job's end ──
 * Called from the host's message pump (the guest's own thread). */
void svtts_pump(void) {
    if (!g_job_active) return;
    uint32_t now = hal_timegettime_ms();
    if (g_timer_on && (int32_t)(now - g_timer_ms) >= 0) {
        /* keep the 50 ms period from its start */
        while ((int32_t)(now - g_timer_ms) >= (int32_t)SV_TIMER_MS) g_timer_ms += SV_TIMER_MS;
        g_timer_ms += SV_TIMER_MS;
        /* the DLL's callback does nothing unless the voice is speaking
         * (svtts 1:020a) and posts every due entry in order (1:024b) */
        if (g_sv_state == SV_STATE_SPEAKING) {
            while (g_next_note < g_nnotes) {
                uint32_t due = g_pac_due ? g_t0_ms + g_pac_due[g_next_note]
                                         : g_t0_ms + (uint32_t)(g_notes[g_next_note].sample * 1000u / g_rate);
                if ((int32_t)(now - due) < 0) break;
                sv_post_entry(g_notes[g_next_note].message, g_next_note);
                g_sv_posted = g_next_note;
                if (sv_logging())
                    fprintf(stderr, "[svtts] post %u (msg %u) at +%u ms, due +%u ms\n",
                            g_next_note, (unsigned)g_notes[g_next_note].message,
                            now - g_t0_ms, due - g_t0_ms);
                g_next_note++;
            }
        }
    }
    /* the last buffer has played: the end path (svtts 1:0ed) */
    int done;
    if (g_voff) {
        done = (int32_t)(now - g_t0_ms - (g_pac_due ? g_pac_end_rel_ms : g_nominal_ms)) >= 0;
    } else {
        pthread_mutex_lock(&g_vmu);
        done = g_vdone;
        pthread_mutex_unlock(&g_vmu);
    }
    if (!done || g_sv_state != SV_STATE_SPEAKING) return;
    v_stop();
    g_timer_on = 0;
    g_sv_state = SV_STATE_IDLE;
    g_job_active = 0;
    sv_post_finished();
}
