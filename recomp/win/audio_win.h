/* audio_win.h — Windows winmm waveOut PCM backend implementing the same
 * 5-function streaming interface as audio_linux.h so mmsystem_mac.c and
 * svtts_mac.c share their ring-buffer, pause/resume, and timing logic. */
#ifndef HWH_AUDIO_WIN_H
#define HWH_AUDIO_WIN_H

#include <stdint.h>

typedef struct hwh_audio_linux hwh_audio_linux_t;

hwh_audio_linux_t *hwh_audio_linux_open(const char *stream_name,
                                        uint32_t rate, uint16_t ch, uint16_t bits);
int  hwh_audio_linux_write(hwh_audio_linux_t *a, const uint8_t *buf,
                           uint32_t len, float volume);
void hwh_audio_linux_flush(hwh_audio_linux_t *a);
void hwh_audio_linux_drain(hwh_audio_linux_t *a);
void hwh_audio_linux_close(hwh_audio_linux_t *a);

#endif /* HWH_AUDIO_WIN_H */
