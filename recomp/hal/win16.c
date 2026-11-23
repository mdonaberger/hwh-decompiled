/* win16.c — Stage-1 HAL skeleton. Grows only along the census
 * (docs/ne-census.md); unreached relays log loudly on first hit (R9). */
#include "win16.h"

static uint32_t g_tick;

void hal_set_tick(uint32_t tick) { g_tick = tick; }
uint32_t hal_get_tick(void) { return g_tick; }

/* 30 Hz: one tick = 1/30 s = 33.333 ms. tick*100/3 in the ms domain,
 * computed in uint64 to avoid the 32-bit overflow past ~35 minutes. */
uint32_t hal_gettickcount_ms(void) { return (uint32_t)((uint64_t)g_tick * 100u / 3u); }
uint32_t hal_timegettime_ms(void) { return hal_gettickcount_ms(); }
