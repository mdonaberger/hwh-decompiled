/* svtts_mac.c — macOS HAL: the SoftVoice speech engine (SVTTS.DLL + SVTRAN.DLL).
 *
 * HH16 does not import the speech engine. SpeechInit (lift seg099_022D)
 * LoadLibrary's "SVTTS.dll" and "SVTRAN.dll" and resolves 17 names by
 * GetProcAddress into a slot table at ds:0x8DC0; every call goes through a
 * slot. This file IS that pair of DLLs: GetProcAddress hands back
 * FFF0:<0x200 + index> for each of the 17 names and dispatch_kernel_export
 * routes the call here.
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
 *    the record's mouth class) whenever that class changes, and 1001 when
 *    the last buffer has played. No marker token exists in its play files,
 *    so 1003/1007 never fire there.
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
 * the clock. */
#include <errno.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

#include <AudioToolbox/AudioQueue.h>

#include "cpu.h"
#include "svtts_mac.h"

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

#define SV_TEXT_MAX 2047
static char g_sv_text[SV_TEXT_MAX + 1];  /* the last SVTextToPhon translation */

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

/* ── The current job ── */
struct sv_note { uint64_t sample; uint16_t message; uint16_t value; };
static struct sv_note *g_notes;
static unsigned g_nnotes, g_notes_cap, g_next_note;

static unsigned char *g_pcm;            /* the utterance: 16-bit mono at g_rate */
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

/* ── The voice's own wave device ──
 * The DLL opens a wave-out device per job (svtts 1:2ca), writes 0x2000 and
 * 0x1000-byte buffers and closes it when the last one has played. Here it
 * is an AudioQueue of its own: the engine's music device is a separate one
 * (mmsystem_mac.c), as the two devices were under Windows. */
#define VBUF_BYTES 4096
#define VBUF_N 6
static AudioQueueRef g_vq;
static AudioQueueBufferRef g_vbuf[VBUF_N];
static pthread_mutex_t g_vmu = PTHREAD_MUTEX_INITIALIZER;
static unsigned g_vqueued;              /* buffers in the device */
static uint32_t g_voffset;              /* PCM bytes handed to the device */
static int g_vdone;                     /* the last sample has been heard */
static int g_voff;                      /* RECOMP_AUDIO=0 */

/* One buffer: the next chunk of the utterance; 0 once it is exhausted. */
static int v_fill_locked(AudioQueueBufferRef b) {
    if (g_voffset >= g_pcm_bytes) return 0;
    uint32_t n = g_pcm_bytes - g_voffset;
    if (n > VBUF_BYTES) n = VBUF_BYTES;
    memcpy(b->mAudioData, g_pcm + g_voffset, n);
    b->mAudioDataByteSize = n;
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
    if (off) { g_voff = 1; return 0; }
    g_voff = 0;
    AudioStreamBasicDescription f;
    memset(&f, 0, sizeof f);
    f.mSampleRate = g_rate;
    f.mFormatID = kAudioFormatLinearPCM;
    f.mFormatFlags = kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked;
    f.mBytesPerPacket = f.mBytesPerFrame = 2;
    f.mFramesPerPacket = 1;
    f.mChannelsPerFrame = 1;
    f.mBitsPerChannel = 16;
    /* no run loop: the callbacks get a thread of their own, so playback
     * does not depend on when the guest next pumps its messages */
    OSStatus st = AudioQueueNewOutput(&f, v_cb, NULL, NULL, kCFRunLoopCommonModes, 0, &g_vq);
    for (int i = 0; st == noErr && i < VBUF_N; i++)
        st = AudioQueueAllocateBuffer(g_vq, VBUF_BYTES, &g_vbuf[i]);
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
    if (st != noErr) {
        v_stop();
        return -1;
    }
    return 0;
}

/* ── The sidecar ── */
static pid_t g_sv_pid = -1;
static int g_sv_rd = -1, g_sv_wr = -1;   /* its stdout, its stdin */

static int sv_logging(void) {
    const char *e = getenv("RECOMP_LOG_TTS");
    return e && *e && atoi(e);
}

static int sv_find_session(char *out, size_t cap) {
    static const char *roots[] = { "", "../", "../../", "../../../", "../../../../" };
    const char *leaf = "port/target/release/sv-session";
    const char *env = getenv("HWH_TTS_SESSION");
    if (env && *env) {
        if (access(env, X_OK) != 0) {
            fprintf(stderr, "[svtts] HWH_TTS_SESSION=%s is not executable\n", env);
            return 0;
        }
        snprintf(out, cap, "%s", env);
        return 1;
    }
    char path[1024];
    for (unsigned i = 0; i < sizeof roots / sizeof roots[0]; i++) {
        snprintf(path, sizeof path, "%s%s", roots[i], leaf);
        if (access(path, X_OK) == 0) { snprintf(out, cap, "%s", path); return 1; }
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
        if (left <= 0) return -1;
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
    if (g_sv_pid < 0 && sv_spawn() != 0) { cpu->ax = SV_ERR_ALLOC; cpu->dx = 0; return; }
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

/* svtran.dll's character classes (DGROUP 0x643, file 0x44363): 0x01/0x81
 * upper-case letters, 0x02/0x82 lower-case, 0x84 digits, 0x10 punctuation
 * (the braces of embedded commands included), 0x48 space, 0x28 line
 * breaks and tabs, 0x20 the control range, 0x00 everything from 0x80. */
static const uint8_t SVTRAN_CLASS[256] = {
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x28, 0x28, 0x28, 0x28, 0x28, 0x20, 0x20,
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
    0x48, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x10, 0x81, 0x81, 0x81, 0x81, 0x81, 0x81, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01,
    0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x10, 0x82, 0x82, 0x82, 0x82, 0x82, 0x82, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02,
    0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x10, 0x10, 0x10, 0x10, 0x20,
};
/* svtran.dll's high-character table (cs 0x1c2c, 91 words for 0xa2..0xfc):
 * 1 where the entry is 1cfe — the accented letters and money signs pass
 * verbatim — 0 where it is 1ce2, the general path that spaces them. */
static const uint8_t SVTRAN_HIGH[91] = {
    1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0,
    0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1,
};

/* One byte through the normalizer, svtran 1:1beb-1:1d03: lower case to
 * upper (1:1c0f), the high table's letters verbatim (1:1c16-1:1c26,
 * 1:1cfe), ']' a space unless the language allows embedded commands
 * (1:1ce2-1:1cee), anything else without a class bit in 0x57 a space
 * (1:1cf4-1:1cee). */
static uint8_t svtran_normalize(uint8_t c, uint32_t language) {
    uint8_t cls = SVTRAN_CLASS[c];
    if (cls & 0x02) return (uint8_t)(c - 0x20);
    if (c >= 0xA2 && c <= 0xFC && SVTRAN_HIGH[c - 0xA2]) return c;
    if (c == ']' && !(language & 4)) return ' ';
    return (cls & 0x57) ? c : ' ';
}

static void sv_text_to_phon(CPU *cpu) {
    /* SVTextToPhon(DWORD handle, DWORD language, LPSTR buf, DWORD size,
     * LPSTR text), svtran.dll 1:1b30. Decoded and kept: a non-zero handle
     * is validated (1:1b47-1:1b61); the text goes through the normalizer
     * into a work buffer that starts with a space (1:1bdd-1:1d10); buf is
     * cleared and one byte of size held back for its terminator
     * (1:1d13-1:1d20); every space-delimited word then takes ' ' and the
     * word's output (1:1e30, 1:1e46) as long as two bytes of size remain;
     * when they do not, the last separator is terminated and the answer is
     * 0xffff - the bytes consumed before that word (1:1e2d, 1:1f5c-1:1f84),
     * which HH16 reports as "Speech: svText2Phon" (seg099_0866). Otherwise
     * the answer is 0 (1:1f91).
     *
     * A word that opens with "{{" and closes with "}}" is an embedded
     * command (1:1fa0): cx + 2 bytes of size, cx counting from the body
     * to the first "}" (1:1ffa-1:202f); what is copied starts at the
     * SECOND "{" and runs through that first "}" (1:1fe0, 1:2042), so
     * one brace drops at each end, and the body is lower-cased
     * (1:2061-1:208e). MAIN16's " {{usync 1}} " therefore reaches
     * SVNarrate as " {usync 1} ". Measured against the lifted DLL by
     * tools/svtran_difftest.py. The keyword is not checked: "{{x}}"
     * passes as "{x}".
     *
     * NOT decoded: the stages that rewrite an ordinary word (1:4c7e,
     * 1:20b4, 1:3172, 1:27b8, 1:2fa4, 1:2664). The real DLL spells each
     * word phonetically there, removes digits, gives symbols words of
     * its own ("#" → NAH4MBER) and strips braces from inside a word — a
     * typed "{usync 1}" is SPOKEN as "you-sync" — where this stand-in
     * hands the word on as the normalizer left it
     * [VERIFY-svtran-word-stages]; hwh-tts does the spelling from the
     * word (tools/svtran_oracle.sh prints the real law). Also undecoded:
     * how a stage itself stops at the end of buf. HH16 reads buf no
     * further than its first byte (seg099_06c6) and hands it to
     * SVNarrate; the sidecar is given exactly this buffer, capped at
     * SV_TEXT_MAX. */
    uint16_t handle = a16(cpu, 0);
    uint32_t language = a32(cpu, 4), size = a32(cpu, 8);
    uint16_t boff = a16(cpu, 12), bseg = a16(cpu, 14);
    uint16_t toff = a16(cpu, 16), tseg = a16(cpu, 18);
    static uint8_t work[SV_TEXT_MAX + 2];  /* a leading space, the text, a NUL */
    uint32_t remaining = bseg && size ? size - 1 : 0, out = 0, sep = 0, ret = 0;
    unsigned wn = 1, si = 1, tn = 0;
    if (handle && handle != g_sv_handle) { cpu->ax = SV_ERR_HANDLE; cpu->dx = 0; return; }
    work[0] = ' ';
    if (tseg) {
        for (; wn < sizeof work - 1; wn++) {
            uint8_t ch = mem_read8(cpu, tseg, (uint16_t)(toff + wn - 1));
            if (!ch) break;
            work[wn] = svtran_normalize(ch, language);
        }
    }
    work[wn] = 0;
    if (bseg) mem_write8(cpu, bseg, boff, 0);
    for (;;) {
        while (work[si] == ' ') si++;            /* 1:1d28 */
        if (!work[si]) break;                    /* 1:1d3c: no word left */
        uint32_t consumed = si - 1;              /* 1:1d3f */
        if ((int32_t)remaining < 2) {            /* 1:1e1c-1:1e2d: buf is full */
            ret = 0xFFFFFFFFu - consumed;
            break;
        }
        remaining -= 1;                          /* 1:1e46: the separator */
        sep = out;
        mem_write8(cpu, bseg, (uint16_t)(boff + out++), ' ');
        unsigned close = si;
        if (work[si] == '{' && work[si + 1] == '{') {   /* 1:1fcd: an embedded command */
            close = si + 2;                             /* 1:1ffa: up to the first "}}" */
            while (work[close] && !(work[close] == '}' && work[close + 1] == '}')) close++;
            if (!work[close]) close = si;               /* unterminated: an ordinary word (1:200a) */
        }
        if (close > si) {
            uint32_t n = close - si;          /* cx + 2: the second "{", the body, the first "}" */
            if ((int64_t)remaining < (int64_t)n) {   /* 1:2026: no room */
                ret = 0xFFFFFFFFu - consumed;
                break;
            }
            remaining -= n;
            for (uint32_t k = 1; k <= n; k++) {      /* 1:2042: from the second "{" */
                uint8_t c = work[si + k];
                if (SVTRAN_CLASS[c] & 0x01) c = (uint8_t)(c + 0x20);   /* 1:207d: the body lower-cased */
                mem_write8(cpu, bseg, (uint16_t)(boff + out++), c);
            }
            si = close + 2;
        } else {
            while (work[si] && work[si] != ' ') {
                if ((int32_t)remaining < 2) break;   /* the stage stops at buf's end */
                remaining -= 1;
                mem_write8(cpu, bseg, (uint16_t)(boff + out++), work[si]);
                si++;
            }
            if (work[si] && work[si] != ' ') {       /* the word did not fit */
                ret = 0xFFFFFFFFu - consumed;
                break;
            }
        }
    }
    /* 1:1f78: a full buf is terminated at the last separator, so it holds
     * only the words that fit; otherwise at the last word's end */
    if (ret) out = sep;
    if (bseg) mem_write8(cpu, bseg, (uint16_t)(boff + out), 0);
    /* the sidecar gets what SVNarrate's Win16 streamer would have read */
    for (; tn < SV_TEXT_MAX && bseg; tn++) {
        uint8_t ch = mem_read8(cpu, bseg, (uint16_t)(boff + tn));
        if (!ch) break;
        g_sv_text[tn] = (char)ch;
    }
    g_sv_text[tn] = 0;
    cpu->ax = (uint16_t)ret; cpu->dx = (uint16_t)(ret >> 16);
    if (sv_logging())
        fprintf(stderr, "[svtts] SVTextToPhon(language=%u, size=%u) -> %04X:%04X \"%s\"\n",
                (unsigned)language, (unsigned)size, (unsigned)cpu->ax, (unsigned)cpu->dx, g_sv_text);
    if (sv_logging()) { extern const char *g_fn_ring[]; extern unsigned g_fn_ring_pos;
        fprintf(stderr, "[svtts]   callers:");
        for (int k = 28; k > 0; k--) { const char *nm = g_fn_ring[(g_fn_ring_pos - (unsigned)k) & 4095]; fprintf(stderr, " %s", nm ? nm : "?"); }
        fprintf(stderr, "\n"); }
}

static uint32_t le32(const unsigned char *p) {
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}
static uint16_t le16(const unsigned char *p) {
    return (uint16_t)(p[0] | (p[1] << 8));
}

/* The sidecar did not answer as the protocol says: it is gone or broken.
 * Drop it (the next call starts a fresh one) and report the DLL's own
 * allocation failure. */
static uint16_t sv_engine_lost(void) {
    fprintf(stderr, "[svtts] the speech engine did not answer — restarting it\n");
    sv_kill();
    return SV_ERR_ALLOC;
}

/* Ask the sidecar for one utterance. Fills the job's PCM, notes and their
 * guest entries; 0, or the SoftVoice code SVNarrate returns. */
static uint16_t sv_synthesize(void) {
    if (g_sv_pid < 0 && sv_spawn() != 0) return SV_ERR_ALLOC;
    char req[SV_TEXT_MAX + 320];
    int n = snprintf(req, sizeof req, "voice=\nvt=0\n");
    for (int i = 0; i < P_COUNT && n < (int)sizeof req; i++)
        if (g_pset[i])
            n += snprintf(req + n, sizeof req - (size_t)n, "sv_%s=%d\n", P_LINE[i], g_pval[i]);
    if (n > 0 && n < (int)sizeof req)
        n += snprintf(req + n, sizeof req - (size_t)n, "narrate=%u\ntext=%s\n",
                      (unsigned)(g_sv_flags & 0xFFFFu), g_sv_text);
    if (n < 0 || (size_t)n >= sizeof req) return SV_ERR_PHONEME;
    if (wr_all(g_sv_wr, req, (size_t)n) != 0) return sv_engine_lost();

    struct sv_rd r;
    memset(&r, 0, sizeof r);
    r.fd = g_sv_rd;
    g_rd_deadline = hal_timegettime_ms() + 10000;
    char line[96];
    if (rd_line(&r, line, sizeof line) < 0) return sv_engine_lost();
    uint16_t code = 0;
    if (sscanf(line, "error=%hu", &code) == 1) {
        int idx = code >= SV_ERR_BASE && code < SV_ERR_BASE + 22 ? code - SV_ERR_BASE : 22;
        fprintf(stderr, "[svtts] engine: %s (%04X)\n", SV_ERROR_TEXTS[idx], code);
        return code ? code : SV_ERR_ALLOC;
    }
    unsigned ticks = 0, nsync = 0, wav_len = 0;
    if (sscanf(line, "duration_ticks=%u", &ticks) != 1) return sv_engine_lost();
    if (rd_line(&r, line, sizeof line) != 0 || sscanf(line, "sync=%u", &nsync) != 1 || nsync > 65535)
        return sv_engine_lost();
    if (nsync > g_notes_cap) {
        struct sv_note *grown = realloc(g_notes, nsync * sizeof *grown);
        if (!grown) return SV_ERR_ALLOC;
        g_notes = grown;
        g_notes_cap = nsync;
    }
    for (unsigned k = 0; k < nsync; k++) {
        unsigned long long sample = 0;
        unsigned message = 0, value = 0;
        if (rd_line(&r, line, sizeof line) != 0 ||
            sscanf(line, "n %llu %u %u", &sample, &message, &value) != 3 ||
            message > 0xFFFF || value > 0xFFFF)
            return sv_engine_lost();
        g_notes[k].sample = sample;
        g_notes[k].message = (uint16_t)message;
        g_notes[k].value = (uint16_t)value;
    }
    if (rd_line(&r, line, sizeof line) != 0 || sscanf(line, "wav_len=%u", &wav_len) != 1 ||
        wav_len < 44 || wav_len > (16u << 20))
        return sv_engine_lost();

    unsigned char *wav = malloc(wav_len);     /* the job's buffer: no queue is alive now */
    if (!wav) return SV_ERR_ALLOC;
    if (rd_bytes(&r, wav, wav_len) != 0) { free(wav); return sv_engine_lost(); }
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
    free(g_pcm);
    g_pcm = wav;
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
        free(g_pcm);
        g_pcm = NULL;
        g_pcm_bytes = 0;
        g_job_active = 0;
        g_sv_state = SV_STATE_IDLE;
        sv_fail(cpu, SV_ERR_OPENDEV);
        return;
    }
    g_next_note = 0;
    g_sv_state = SV_STATE_SPEAKING;
    /* the timer first, the origin right before the first write (1:2a37, 1:296b) */
    g_t0_ms = hal_timegettime_ms();
    g_timer_ms = g_t0_ms + SV_TIMER_MS;
    g_timer_on = (flags & 0x40) ? 0 : 1;
    cpu->ax = 0; cpu->dx = 0;
    fprintf(stderr, "[svtts] narrate flags=%04X voice=%d rate=%d pitch=%d f0range=%d f0perturb=%d "
                    "avbias=%d vowel=%d voicing=%d f0style=%d | \"%s\" | %u ms, %u posts\n",
            (unsigned)(flags & 0xFFFFu), g_pval[P_PERSONALITY], g_pval[P_RATE], g_pval[P_PITCH],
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
        if (g_vq) AudioQueuePause(g_vq);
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
        if (g_vq) AudioQueueStart(g_vq, NULL);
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
                uint32_t due = g_t0_ms + (uint32_t)(g_notes[g_next_note].sample * 1000u / g_rate);
                if ((int32_t)(now - due) < 0) break;
                sv_post_entry(g_notes[g_next_note].message, g_next_note);
                g_next_note++;
            }
        }
    }
    /* the last buffer has played: the end path (svtts 1:0ed) */
    int done;
    if (g_voff) {
        done = (int32_t)(now - g_t0_ms - g_nominal_ms) >= 0;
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
