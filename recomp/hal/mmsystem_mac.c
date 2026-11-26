/* mmsystem_mac.c — macOS HAL: the MMSYSTEM surface for the first boot.
 *
 * The engine imports 8 MMSYSTEM APIs (census): waveOutOpen/Close/
 * PrepareHeader/UnprepareHeader/Write/Reset/GetPosition/TimeGetTime.
 * These drive the 8-channel mixer timeline. The wave16.c shim already
 * covers the wave family — this file adds the TIMEGETTIME entry and
 * the audio-enable callbacks that the scheduler uses.
 *
 * The audio goes through Core Audio (AudioQueue) when connected, or
 * silent (correct pre-content state) until then. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "cpu.h"
#include "runtime_api.h"

extern void hal_set_tick(uint32_t t);
extern uint32_t hal_get_tick(void);
extern uint32_t hal_timegettime_ms(void);
extern CPU *hal_cpu(void);

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }
static uint32_t a32(CPU *cpu, int off) {
    return (uint32_t)a16(cpu, off) | ((uint32_t)a16(cpu, off + 2) << 16);
}

/* MMSYSTEM.607 timeGetTime → the scheduler's clock */
void MMSYSTEM_TIMEGETTIME(CPU *cpu) {
    uint32_t t = hal_timegettime_ms();
    cpu->ax = (uint16_t)t; cpu->dx = (uint16_t)(t >> 16);
    ret(cpu, 0);
}

/* MMSYSTEM.404 waveOutOpen(lphWaveOut@0/2, uDeviceID@4, lpFormat@6/8,
 * dwCallback@10/12, dwInstance@14/16, wFlags@18) → 0. The engine reads the
 * handle it passed a pointer for: without a nonzero store it reports
 * "requires 16 bit sound". The device is silent but alive. */
/* The lifted site (seg089.c:7714-7724) pushes lphWaveOut@18/20,
 * wDeviceID@16 (WAVE_MAPPER), lpFormat@12/14, dwCallback@8, dwInstance@4,
 * dwFlags@0. WAVE_FORMAT_QUERY (flags&1) validates only — no allocation,
 * no handle store (stock wave16.c). The engine reads the stored handle:
 * without a nonzero store it reports "requires 16 bit sound". The device
 * is silent but alive. */
/* [VERIFY] the qwake model: stock MMSYSTEM posts the stream's registered
 * "qwave Next Message" (D950) on buffer COMPLETE. The shim used to be
 * fire-and-forget: the engine's 7-deep header queue drains once, then
 * the movie idles. Model it: on OPEN capture the format's
 * nAvgBytesPerSec; on WRITE schedule a D950 post bytes/bps ms later
 * (the playback-complete wake the qwave scheduler pumps on). */
void hal_msg_push(uint16_t hwnd, uint16_t msg, uint16_t wparam, uint32_t lparam);
uint32_t hal_timegettime_ms(void);

static uint32_t g_wstream_bps;          /* bytes/sec of the last stream */
static uint16_t g_wstream_hwnd;         /* dwCallback LOWORD (msg sink) */
struct qpost { uint32_t due_ms; uint16_t msg, wparam, hwnd; uint16_t hseg, hoff; };
extern uint16_t g_main_hwnd;
static struct qpost g_qpost[16];
static int g_qpost_n;

void mmac_pump_due(void) {
    uint32_t now = hal_timegettime_ms();
    /* [VERIFY] throwaway: free-running qwave clock — post the Next
     * Message every ~100 ms once the stream drained (the silent host
     * device consumes as fast as it is fed, so the engine's own
     * refill-on-Next loop just keeps running). */
    if (getenv("RECOMP_QWAVE_CLOCK") && !g_qpost_n) {
        static uint32_t next;
        if (g_wstream_bps && (int32_t)(now - next) >= 0) {
            next = now + 100;
            hal_msg_push(0, 0xD950, 0, 0);
        }
    }
    for (int i = 0; i < g_qpost_n; ) {
        if ((int32_t)(now - g_qpost[i].due_ms) >= 0) {
            if (g_qpost[i].hseg) {
                CPU *cc = hal_cpu();
                mem_write16(cc, g_qpost[i].hseg, (uint16_t)(g_qpost[i].hoff + 4),
                            (uint16_t)(mem_read16(cc, g_qpost[i].hseg, (uint16_t)(g_qpost[i].hoff + 4)) | 0x1)); /* WHR_DONE */
            }
            hal_msg_push(g_qpost[i].hwnd, g_qpost[i].msg, g_qpost[i].wparam, 0);
            g_qpost[i] = g_qpost[--g_qpost_n];
            if (!g_qpost_n) {
                /* the stream drained — stock MMSYSTEM posts MM_WOM_DONE,
                 * and the engine's own wake chain (qwave event → pump-schedule
                 * kick seg072_0287 = 0x0048:0287) is what the EVENT callback
                 * would arm. Post + kick [VERIFY throwaway]. */
                hal_msg_push(g_wstream_hwnd, 0x03BC, 0, 0);
                fprintf(stderr, "[mmac] stream drained -> MM_WOM_DONE\n");
            }
        } else i++;
    }
}

void MMSYSTEM_WAVEOUTOPEN(CPU *cpu) {
    uint16_t flags_lo = a16(cpu, 0);
    int query = flags_lo & 1;            /* WAVE_FORMAT_QUERY */
    fprintf(stderr, "[mmac] waveOutOpen (silent device%s)\n", query ? ", QUERY" : "");
    if (!query) {
        uint16_t hoff = a16(cpu, 18), hseg = a16(cpu, 20);
        if (hseg) mem_write16(cpu, hseg, hoff, 0x00F1);   /* the device handle */

        uint16_t foff = a16(cpu, 12), fseg = a16(cpu, 14);
        if (fseg) {
            uint32_t bps = mem_read32(cpu, fseg, (uint16_t)(foff + 8));
            if (bps) { g_wstream_bps = bps;
                uint16_t ch = mem_read16(cpu, fseg, (uint16_t)(foff + 2));
                uint32_t rate = mem_read32(cpu, fseg, (uint16_t)(foff + 4));
                uint16_t align = mem_read16(cpu, fseg, (uint16_t)(foff + 12));
                fprintf(stderr, "[mmac] stream %u bytes/s (tag=%04X ch=%u rate=%u align=%u)\n", bps,
                        mem_read16(cpu, fseg, foff), ch, rate, align);
                { FILE *ff = fopen("/tmp/hwh_audio.fmt", "w");
                  if (ff) { fprintf(ff, "%u %u %u\n", rate, ch, align * 8u / (ch ? ch : 1u)); fclose(ff); } } }
        g_wstream_hwnd = a16(cpu, 10);   /* dwCallback window handle */
        fprintf(stderr, "[mmac] stream sink hwnd=%04X\n", g_wstream_hwnd);
        }
    }
    ret16(cpu, 0, 22);  /* MMSYSERR_NOERROR */
}

void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu) { ret16(cpu, 0, 2); }
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTWRITE(CPU *cpu) {
    /* lpWaveHdr farptr @0/2, cbWaveHdr @4, hWaveOut @6. WAVEHDR (16-bit,
     * cb 0x20): dwUser@0 dwFlags@4 lpData@8/10 dwBytes@12/14. Schedule
     * MM_WOM_DONE (0x3BC) at the stream rate — the MOVI player waits for
     * the buffer-complete notification (the activity loop's
     * PeekMessage(0x3BB-0x3BD) filter consumes it) before seeking to the
     * next interleaved chunk. law: stock wave16.c. */
    uint16_t hoff = a16(cpu, 0), hseg = a16(cpu, 2);
    uint32_t nbytes;
    if (hseg) {
        nbytes = mem_read32(cpu, hseg, (uint16_t)(hoff + 12));
        { static int dn; if ((dn++ % 6) == 0)
            fprintf(stderr, "[hdr] hdr=%04X:%04X lpData=%04X:%04X +0C=%08X +4=%08X +8=%08X\n", hseg, hoff,
                    mem_read16(cpu, hseg, (uint16_t)(hoff + 2)), mem_read16(cpu, hseg, hoff),
                    mem_read32(cpu, hseg, (uint16_t)(hoff + 12)), mem_read32(cpu, hseg, (uint16_t)(hoff + 4)),
                    mem_read32(cpu, hseg, (uint16_t)(hoff + 8))); }
        /* the engine's hdr carries only a near offset (the seg var stays
         * 0); the authoritative chunk size lives at MAIN16 ds:[0x7582].
         * law: seg089.c wr2553 fills dwBytes from that word. */
        CPU *cc = hal_cpu();
        nbytes = (uint32_t)(int32_t)(int16_t)mem_read16(cc, 60, 0x7582);
    }
    uint32_t ms = (g_wstream_bps && nbytes)
                      ? (uint32_t)((uint64_t)nbytes * 1000 / g_wstream_bps) : 50;
    if (ms < 10) ms = 10;
    if (ms > 2000) ms = 2000;
    { /* the audio sidecar capture: the played bytes (lpData, nbytes)
       * appended to /tmp/hwh_audio.raw; the sidecar (hwh-audio-out)
       * streams them via cpal. The hdr's near-ptr pattern: the seg
       * falls back to the caller's ds (60 = MAIN16 DGROUP). */
      { /* the audio sidecar capture: hdr lpData (far ptr at +8/+10)
         * appended to /tmp/hwh_audio.raw for the cpal sidecar. The
         * lpData fills in later writes (the hdr copy completes). */
        uint16_t hseg2 = hseg ? hseg : 60;
        if (nbytes && hseg2) {
            uint16_t lp_off = mem_read16(cpu, hseg2, (uint16_t)(hoff + 8));
            uint16_t lp_seg = mem_read16(cpu, hseg2, (uint16_t)(hoff + 10));
            CPU *cc = hal_cpu();
            uint32_t lbase;
            if (lp_seg) {
                lbase = cc->sel_base[lp_seg] + lp_off;
            } else {
                /* the qwave machine's hdr copy carries no lpData: use the
                 * request struct's buffer pointer ds60:[0x757E] (seg089_25A2). */
                uint32_t lptr = mem_read32(cc, 60, 0x757E);
                lbase = cc->sel_base[(uint16_t)(lptr >> 16)] + (uint16_t)lptr;
            }
            if (lbase + nbytes <= cc->mem_size) {
                FILE *fa = fopen("/tmp/hwh_audio.raw", "ab");
                if (fa) { fwrite(cc->mem + lbase, 1, nbytes, fa); fclose(fa); }
            }
        }
      }
    }
    if (g_qpost_n < 16) {
        g_qpost[g_qpost_n].due_ms = hal_timegettime_ms() + ms;
        g_qpost[g_qpost_n].msg = 0x3BC;
        g_qpost[g_qpost_n].wparam = 0;
        g_qpost[g_qpost_n].hwnd = g_main_hwnd;
        g_qpost[g_qpost_n].hseg = hseg;
        g_qpost[g_qpost_n].hoff = hoff;
        g_qpost_n++;
        fprintf(stderr, "[mmac] waveOutWrite %u bytes -> MM_WOM_DONE in %u ms\n",
                nbytes, ms);
    }
    ret16(cpu, 0, 8);
}
void MMSYSTEM_WAVEOUTRESET(CPU *cpu) { ret16(cpu, 0, 2); }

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
        mem_write16(cpu, cseg, (uint16_t)(coff + 2), 0x0001);        /* wPid: WAVE_MAPPER-ish */
        mem_write16(cpu, cseg, (uint16_t)(coff + 4), 0x0100);        /* version 1.0 */
        const char *nm = "HWH Silent Wave";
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

void MMSYSTEM_WAVEOUTGETPOSITION(CPU *cpu) {
    /* Return the current position (advancing, matching the tick clock) */
    uint32_t pos = hal_timegettime_ms();
    uint32_t mmt = a32(cpu, 2);
    uint16_t s = (uint16_t)(mmt >> 16), o = (uint16_t)mmt;
    if (s) {
        mem_write16(cpu, s, o, 2 /* TIME_SAMPLES */);
        mem_write16(cpu, s, (uint16_t)(o + 2), (uint16_t)pos);
        mem_write16(cpu, s, (uint16_t)(o + 4), (uint16_t)(pos >> 16));
    }
    ret16(cpu, 0, 8);
}
