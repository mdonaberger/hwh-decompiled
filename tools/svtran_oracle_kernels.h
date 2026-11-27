/* svtran_oracle_kernels.h — declarations recomp/hal/kernel16_mac.c takes from
 * the game lift's generated runtime_api.h. svtran.dll imports fewer KERNEL
 * names, so its own runtime_api.h lacks them; tools/svtran_oracle.sh includes
 * this first when it compiles that shim for the oracle. */
#ifndef RECOMP_SVTRAN_ORACLE_KERNELS_H
#define RECOMP_SVTRAN_ORACLE_KERNELS_H
#include "cpu.h"
void KERNEL_GLOBALHANDLE(CPU *cpu);
#endif
