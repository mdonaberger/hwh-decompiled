/* wave16.c - Hollywood High's Win16 waveOut ordinal imports.
 *
 * pcrecomp's mmsystem.c serves MMSYSTEM only through GetProcAddress (SimAnt
 * LoadLibrary's it). HWH imports the wave family by ORDINAL (census:
 * MMSYSTEM.404-412), which reached generated return-0 stubs: waveOutOpen
 * "succeeded" with handle 0 and timeGetTime answered 0 forever, so the
 * seg-29 audio scheduler's queue-drain never completed (boot 7: 1.07 G
 * calls/60 s, seg089 interleaved with the seg065 scheduler ring).
 *
 * This file is the real shim surface for those ordinals: a silent device
 * with correct lifetimes. waveOutOpen succeeds against the REAL Win32
 * waveOut (winmm; under CrossOver that is CoreAudio), writes drain by
 * posting MM_WOM_DONE to the guest callback window immediately - the
 * engine sees a completed queue, audio is silent for now. Real buffered
 * playback is the Stage-4 audio work (PLAN §4 Stage 4).
 *
 * Callbacks: CALLBACK_WINDOW posts MM_WOM_OPEN/CLOSE/DONE (0x3BB/0x3BC/
 * 0x3BD) through the host's real message pipeline (win32_backend forwards
 * posted messages to the guest WNDPROC). CALLBACK_FUNCTION is unused by
 * HWH (it passes an hwnd); refuse it loudly instead of mis-signalling.
 */
#include "cpu.h"
#include "runtime_api.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>
#include <mmsystem.h>

uint32_t recomp_tick_ms(void);                 /* win16_impl.c: the one clock */
HWND    recomp_real_hwnd(uint16_t guest_hwnd); /* win32_backend.c */

#define MAXW 8
static struct { uint16_t guest; uint16_t cbwnd; uint32_t open_ms; } g_wav[MAXW];
static int g_nwav;

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static uint32_t rd32(CPU *cpu, uint16_t s, uint16_t o) {
    return (uint32_t)mem_read16(cpu, s, o) | ((uint32_t)mem_read16(cpu, s, (uint16_t)(o + 2)) << 16);
}
static void wr32(CPU *cpu, uint16_t s, uint16_t o, uint32_t v) {
    mem_write16(cpu, s, o, (uint16_t)v);
    mem_write16(cpu, s, (uint16_t)(o + 2), (uint16_t)(v >> 16));
}

/* waveOutOpen(lphwo@18, wDevID@16, lpFmt@12, dwCallback@8, dwInst@4, fl@0).
 * Constants from the guest's own MMSYSTEM.H (.vm/win31/Win/BC31/INCLUDE):
 * CALLBACK_TYPEMASK 0x70000, CALLBACK_WINDOW 0x10000, CALLBACK_FUNCTION
 * 0x30000; WAVE_FORMAT_QUERY is fl bit 0. A QUERY only validates the
 * format — allocate nothing. On a real open, mint a synthetic handle
 * (a real waveOutOpen needs a converted WAVEFORMATEX; silent completion
 * is the bring-up contract, real buffered playback is Stage 4). */
void MMSYSTEM_WAVEOUTOPEN(CPU *cpu) {
    uint32_t fl = a32(cpu, 0), cb = a32(cpu, 8);
    uint16_t lphwo_s = (uint16_t)(a32(cpu, 18) >> 16), lphwo_o = (uint16_t)a32(cpu, 18);
    if ((fl & 0x70000) == 0x30000) {   /* CALLBACK_FUNCTION: not HWH's shape */
        fprintf(stderr, "[wave16] CALLBACK_FUNCTION unsupported\n");
        ret16(cpu, 2 /*MMSYSERR_INVALPARAM*/, 22); return;
    }
    if (fl & 1) {                      /* WAVE_FORMAT_QUERY: validate, don't mint */
        fprintf(stderr, "[wave16] format query -> OK\n");
        if (lphwo_s) wr32(cpu, lphwo_s, lphwo_o, 0);
        ret16(cpu, 0, 22); return;
    }
    if (g_nwav >= MAXW) { ret16(cpu, 4 /*MMSYSERR_ALLOCATED*/, 22); return; }
    uint16_t guest = (uint16_t)(0xC001 | (uint16_t)(g_nwav << 5));
    g_wav[g_nwav].guest = guest;
    g_wav[g_nwav].cbwnd = (fl & 0x70000) == 0x10000 ? (uint16_t)cb : 0;
    g_wav[g_nwav].open_ms = recomp_tick_ms();
    g_nwav++;
    if (lphwo_s) wr32(cpu, lphwo_s, lphwo_o, guest);
    fprintf(stderr, "[wave16] opened %04X fl=%08lX cb=%08lX cbwnd=%04X\n",
            guest, (unsigned long)fl, (unsigned long)cb, g_wav[g_nwav-1].cbwnd);
    ret16(cpu, 0, 22);
}
/* purge-8 family: cbwh@0, lpHdr@2, hwo@6. purge-2: hwo@0. */
static int wav_of(CPU *cpu, int off) {
    uint16_t g = a16(cpu, off);
    for (int i = 0; i < g_nwav; i++) if (g_wav[i].guest == g) return i;
    return -1;
}
/* waveOutPrepareHeader(hwo@6, lpHdr@2, cbwh@0): set WHDR_PREPARED (0x2) —
 * the engine checks it before queueing. */
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu) {
    uint32_t hdr = a32(cpu, 2);
    uint16_t hs = (uint16_t)(hdr >> 16), ho = (uint16_t)hdr;
    if (hs) {
        uint32_t fl = rd32(cpu, hs, (uint16_t)(ho + 16));
        wr32(cpu, hs, (uint16_t)(ho + 16), fl | 0x2u);
    }
    ret16(cpu, 0, 8);
}
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu){
    uint32_t hdr = a32(cpu, 2);
    uint16_t hs = (uint16_t)(hdr >> 16), ho = (uint16_t)hdr;
    if (hs) {
        uint32_t fl = rd32(cpu, hs, (uint16_t)(ho + 16));
        wr32(cpu, hs, (uint16_t)(ho + 16), fl & ~0x2u);
    }
    ret16(cpu, 0, 8);
}
/* waveOutWrite: drain instantly. No callback window (HWH opens with
 * cbwnd=0), so the engine polls the header: WHDR layout is lpData@0(4),
 * dwBufferLength@4(4), dwBytesRecorded@8(4), dwUser@12(4), dwFlags@16(4).
 * Set WHDR_DONE (0x1), clear WHDR_INQUEUE (0x10), and stamp
 * dwBytesRecorded = dwBufferLength, as Windows does on completion. */
void MMSYSTEM_WAVEOUTWRITE(CPU *cpu) {
    int i = wav_of(cpu, 6);
    uint32_t hdr = a32(cpu, 2);
    uint16_t hs = (uint16_t)(hdr >> 16), ho = (uint16_t)hdr;
    if (i < 0 || !hs) { ret16(cpu, 2 /*MMSYSERR_INVALHANDLE*/, 8); return; }
    uint32_t len = rd32(cpu, hs, (uint16_t)(ho + 4));
    wr32(cpu, hs, (uint16_t)(ho + 8), len);              /* dwBytesRecorded */
    uint32_t fl = rd32(cpu, hs, (uint16_t)(ho + 16));
    fl = (fl & ~0x10u) | 0x1u;                           /* DONE in, INQUEUE out */
    wr32(cpu, hs, (uint16_t)(ho + 16), fl);
    if (g_wav[i].cbwnd) {
        HWND w = recomp_real_hwnd(g_wav[i].cbwnd);
        if (w) PostMessageA(w, MM_WOM_DONE, g_wav[i].guest, hdr);
    }
    ret16(cpu, 0, 8);
}
void MMSYSTEM_WAVEOUTRESET(CPU *cpu) {
    ret16(cpu, 0, 2);
}
/* waveOutGetPosition(hwo@6, lpMmt@2, cbwh@0): guest MMTIME is
 * UINT wType@0; union u@2 (TIME_SAMPLES: DWORD sample@2). The position
 * ADVANCES at a nominal 22.05 kHz since open — a frozen 0 made the
 * mixer's tick-conversion (seg095_1881: delta*3003/50000 accumulating
 * at ds:0x3782/0x378A) stand still, and the scheduler's `now` runs on
 * that timebase. */
void MMSYSTEM_WAVEOUTGETPOSITION(CPU *cpu) {
    int i = wav_of(cpu, 6);
    uint32_t mmt = a32(cpu, 2);
    uint16_t s = (uint16_t)(mmt >> 16), o = (uint16_t)mmt;
    if (s) {
        uint32_t elapsed = recomp_tick_ms() - (i >= 0 ? g_wav[i].open_ms : recomp_tick_ms());
        mem_write16(cpu, s, o, 2 /* TIME_SAMPLES */);
        wr32(cpu, s, (uint16_t)(o + 2), elapsed * 22);   /* nominal 22.05 kHz */
    }
    ret16(cpu, 0, 8);
}
void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu) {
    int i = wav_of(cpu, 0);
    if (i < 0) { ret16(cpu, 2, 2); return; }
    if (g_wav[i].cbwnd) {
        HWND w = recomp_real_hwnd(g_wav[i].cbwnd);
        if (w) PostMessageA(w, MM_WOM_CLOSE, g_wav[i].guest, 0);
    }
    g_wav[i] = g_wav[g_nwav - 1];
    g_nwav--;
    ret16(cpu, 0, 2);
}
