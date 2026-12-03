/* svtts_mac.h — the SoftVoice surface's hooks into the host (svtts_mac.c).
 *
 * HH16 LoadLibrary's "SVTTS.dll" / "SVTRAN.dll" and resolves 17 exports by
 * name; the kernel shim answers those lookups and dispatches the calls into
 * the speech surface. law: docs/speech-protocol.md. */
#ifndef HWH_SVTTS_MAC_H
#define HWH_SVTTS_MAC_H

#include <stdint.h>
#include "cpu.h"

/* The speech exports live in the KERNEL pseudo-segment's dispatch table
 * at FFF0:SVTTS_ORD_BASE + index. */
#define SVTTS_ORD_BASE 0x200
#define SVTTS_NEXPORTS 17

/* Is `base` — an export name without its leading '_' or "@nn" decoration —
 * one of the 17? Writes its index (HH16's resolve order) and answers 1. */
int svtts_resolve(const char *base, uint16_t *idx);

/* FFF0:SVTTS_ORD_BASE + idx: run the export and pop its frame with the
 * purge HH16's call site pushed for it. */
int svtts_dispatch(CPU *cpu, uint16_t idx);

/* The host pump, on the guest's thread: the marker timer's 50 ms calls and
 * the end of a job (the SVSyncMessages 1001 post). */
void svtts_pump(void);

/* The last SVTextToPhon buffer as SVNarrate's sidecar reads it — the whole
 * of what the translator wrote into the guest's buf. tools/svtran_oracle.c
 * holds it against the translator's own answer. */
const char *svtts_translated_text(void);

/* R-09 per-play pacing. Each argument: NULL = the environment's table stands;
 * "" = the engine's own pace; a path = that table (a caption schedule .tsv
 * for the engine in this process, a durations .json for a session). The
 * engine's schedule is read again at the next job. */
void hwh_svtts_set_pacing(const char *schedule_tsv, const char *durations_json);
/* Forget the schedule read so far: the next job looks for its table again. */
void hwh_svtts_pacing_reload(void);
/* The schedule in effect for the engine in this process (NULL: own pace). */
const char *hwh_svtts_pacing_tsv(void);

#endif /* HWH_SVTTS_MAC_H */
