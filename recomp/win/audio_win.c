/* audio_win.c — Native Win32 winmm waveOut PCM output backend. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <mmsystem.h>

#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#include "audio_win.h"

#define WIN_NBUF 4

struct hwh_audio_linux {
    HWAVEOUT hwo;
    HANDLE   ev;
    WAVEHDR  hdr[WIN_NBUF];
    uint8_t *buf[WIN_NBUF];
    uint32_t cap[WIN_NBUF];
    uint32_t rate;
    uint16_t ch;
    uint16_t bits;
    volatile LONG closing;
};

hwh_audio_linux_t *hwh_audio_linux_open(const char *stream_name,
                                        uint32_t rate, uint16_t ch, uint16_t bits) {
    (void)stream_name;
    if ((bits != 8 && bits != 16) || !ch || ch > 2 || !rate) return NULL;

    HANDLE ev = CreateEventA(NULL, FALSE, FALSE, NULL);
    if (!ev) return NULL;

    WAVEFORMATEX wfx;
    memset(&wfx, 0, sizeof wfx);
    wfx.wFormatTag      = WAVE_FORMAT_PCM;
    wfx.nChannels       = ch;
    wfx.nSamplesPerSec  = rate;
    wfx.wBitsPerSample  = bits;
    wfx.nBlockAlign     = (WORD)((bits / 8u) * ch);
    wfx.nAvgBytesPerSec = rate * wfx.nBlockAlign;

    HWAVEOUT hwo = NULL;
    MMRESULT mm = waveOutOpen(&hwo, WAVE_MAPPER, &wfx, (DWORD_PTR)ev, 0, CALLBACK_EVENT);
    if (mm != MMSYSERR_NOERROR || !hwo) {
        CloseHandle(ev);
        return NULL;
    }

    hwh_audio_linux_t *a = (hwh_audio_linux_t *)calloc(1, sizeof *a);
    if (!a) {
        waveOutClose(hwo);
        CloseHandle(ev);
        return NULL;
    }
    a->hwo  = hwo;
    a->ev   = ev;
    a->rate = rate;
    a->ch   = ch;
    a->bits = bits;
    return a;
}

static void copy_with_volume(const hwh_audio_linux_t *a, uint8_t *dst,
                             const uint8_t *src, uint32_t len, float vol) {
    if (vol >= 0.999f) {
        memcpy(dst, src, len);
        return;
    }
    if (a->bits == 16) {
        int32_t scale = (int32_t)(vol * 32768.0f + 0.5f);
        if (scale < 0) scale = 0;
        if (scale > 32768) scale = 32768;
        const int16_t *in = (const int16_t *)src;
        int16_t *out = (int16_t *)dst;
        uint32_t n = len / 2u;
        for (uint32_t i = 0; i < n; i++)
            out[i] = (int16_t)(((int32_t)in[i] * scale) >> 15);
    } else {
        int32_t scale = (int32_t)(vol * 256.0f + 0.5f);
        if (scale < 0) scale = 0;
        if (scale > 256) scale = 256;
        for (uint32_t i = 0; i < len; i++) {
            int32_t s = ((int32_t)src[i] - 128) * scale;
            dst[i] = (uint8_t)(128 + (s >> 8));
        }
    }
}

static int find_free_slot(hwh_audio_linux_t *a) {
    for (int i = 0; i < WIN_NBUF; i++) {
        if (!(a->hdr[i].dwFlags & WHDR_INQUEUE))
            return i;
    }
    return -1;
}

int hwh_audio_linux_write(hwh_audio_linux_t *a, const uint8_t *buf,
                          uint32_t len, float volume) {
    if (!a || !buf || !len) return 0;
    int slot = -1;
    while (!a->closing) {
        slot = find_free_slot(a);
        if (slot >= 0) break;
        WaitForSingleObject(a->ev, 20);
    }
    if (a->closing || slot < 0) return -1;

    WAVEHDR *h = &a->hdr[slot];
    if (h->dwFlags & WHDR_PREPARED)
        waveOutUnprepareHeader(a->hwo, h, sizeof *h);

    if (len > a->cap[slot]) {
        uint8_t *p = (uint8_t *)realloc(a->buf[slot], len);
        if (!p) return -1;
        a->buf[slot] = p;
        a->cap[slot] = len;
    }
    copy_with_volume(a, a->buf[slot], buf, len, volume);

    memset(h, 0, sizeof *h);
    h->lpData = (LPSTR)a->buf[slot];
    h->dwBufferLength = len;
    if (waveOutPrepareHeader(a->hwo, h, sizeof *h) != MMSYSERR_NOERROR)
        return -1;
    if (waveOutWrite(a->hwo, h, sizeof *h) != MMSYSERR_NOERROR) {
        waveOutUnprepareHeader(a->hwo, h, sizeof *h);
        return -1;
    }
    return 0;
}

void hwh_audio_linux_flush(hwh_audio_linux_t *a) {
    if (!a || !a->hwo) return;
    waveOutReset(a->hwo);
    SetEvent(a->ev);
}

void hwh_audio_linux_drain(hwh_audio_linux_t *a) {
    if (!a || !a->hwo) return;
    while (!a->closing) {
        int busy = 0;
        for (int i = 0; i < WIN_NBUF; i++) {
            if (a->hdr[i].dwFlags & WHDR_INQUEUE) { busy = 1; break; }
        }
        if (!busy) break;
        WaitForSingleObject(a->ev, 20);
    }
}

void hwh_audio_linux_close(hwh_audio_linux_t *a) {
    if (!a) return;
    InterlockedExchange(&a->closing, 1);
    if (a->hwo) {
        waveOutReset(a->hwo);
        SetEvent(a->ev);
        for (int i = 0; i < WIN_NBUF; i++) {
            if (a->hdr[i].dwFlags & WHDR_PREPARED)
                waveOutUnprepareHeader(a->hwo, &a->hdr[i], sizeof a->hdr[i]);
            free(a->buf[i]);
        }
        waveOutClose(a->hwo);
    }
    if (a->ev) CloseHandle(a->ev);
    free(a);
}
