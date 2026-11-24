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

/* MMSYSTEM.404 waveOutOpen — the engine opens the wave device */
void MMSYSTEM_WAVEOUTOPEN(CPU *cpu) {
    fprintf(stderr, "[mmac] waveOutOpen (silent device)\n");
    ret16(cpu, 0, 22);  /* MMSYSERR_NOERROR */
}

void MMSYSTEM_WAVEOUTCLOSE(CPU *cpu) { ret16(cpu, 0, 2); }
void MMSYSTEM_WAVEOUTPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTUNPREPAREHEADER(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTWRITE(CPU *cpu) { ret16(cpu, 0, 8); }
void MMSYSTEM_WAVEOUTRESET(CPU *cpu) { ret16(cpu, 0, 2); }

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
