/* win16.h — the Win16 HAL surface (Stage 1 skeleton).
 *
 * Only what the census demands grows here (docs/ne-census.md). Everything is
 * deterministic: the 30 Hz tick counter is the only clock; wall-clock-adjacent
 * guest reads (GETTICKCOUNT, TIMEGETTIME, WAVEOUTGETPOSITION) are serviced
 * from the tick counter, never from the host clock (PLAN §4 Stage 1). */
#ifndef HWH_WIN16_H
#define HWH_WIN16_H

#include <stdint.h>

/* The master clock: one tick per presented frame (30 Hz). */
void     hal_set_tick(uint32_t tick);
uint32_t hal_get_tick(void);

/* Deterministic stand-ins for the guest's wall-clock reads (millisecond
 * domain: tick*100/3 = tick*33.33 ms, exact at 30 Hz). */
uint32_t hal_gettickcount_ms(void);
uint32_t hal_timegettime_ms(void);

#endif /* HWH_WIN16_H */
