/* cpu_platform.h — the macOS HAL's CPU/memory/dispatch surface. */
#ifndef HWH_CPU_PLATFORM_H
#define HWH_CPU_PLATFORM_H

#include <stdint.h>
/* The CPU struct comes from the pcrecomp runtime (portable C). */
#include <cpu.h>

int  hal_load_image(const char *path);
int  hal_boot_modules(void);
void hal_zero_stack(void);   /* scrub the guest stack below SP (see cpu_platform.c) */
void hal_cleanup(void);
CPU *hal_cpu(void);

/* Dispatch — routes guest far/near calls to their lifted implementations. */
void dispatch_far(CPU *cpu, uint16_t seg, uint16_t off);
void dispatch_near(CPU *cpu, uint16_t seg, uint16_t off);

#endif
/* Generated in _dispatch.c (by gen_dispatch.py): routes (seg,off) to the
 * lifted function. Returns 1 = found, 0 = miss. */
int recomp_dispatch_lookup(void *cpu, uint16_t seg, uint16_t off);
