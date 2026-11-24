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
void MMSYSTEM_WAVEOUTOPEN(CPU *cpu) {
    uint16_t flags_lo = a16(cpu, 0);
    int query = flags_lo & 1;            /* WAVE_FORMAT_QUERY */
    fprintf(stderr, "[mmac] waveOutOpen (silent device%s)\n", query ? ", QUERY" : "");
    if (!query) {
        uint16_t hoff = a16(cpu, 18), hseg = a16(cpu, 20);
        if (hseg) mem_write16(cpu, hseg, hoff, 0x00F1);   /* the device handle */
    }
    ret16(cpu, 0, 22);  /* MMSYSERR_NOERROR */
}

void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu) { ret16(cpu, 0, 2); }
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTWRITE(CPU *cpu) { ret16(cpu, 0, 8); }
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
