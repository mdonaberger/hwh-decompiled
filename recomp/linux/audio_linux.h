/* audio_linux.h — Linux PCM output backend (PulseAudio / PipeWire via
 * libpulse-simple.so.0, falling back to ALSA via libasound.so.2, both
 * loaded at runtime with dlopen so the binary needs no audio build deps
 * and degrades gracefully to silent nominal timing when headless). */
#ifndef HWH_AUDIO_LINUX_H
#define HWH_AUDIO_LINUX_H

#include <stdint.h>

typedef struct hwh_audio_linux hwh_audio_linux_t;

/* Open a playback stream for unsigned 8-bit or signed 16-bit LE PCM.
 * Returns NULL if no Linux audio backend is available. */
hwh_audio_linux_t *hwh_audio_linux_open(const char *stream_name,
                                        uint32_t rate, uint16_t ch, uint16_t bits);

/* Write `len` bytes of PCM, applying linear software volume (0.0..1.0).
 * Blocks until the audio server accepts the buffer. Returns 0 on ok. */
int hwh_audio_linux_write(hwh_audio_linux_t *a, const uint8_t *buf,
                          uint32_t len, float volume);

/* Immediately drop queued samples (for reset / abort). */
void hwh_audio_linux_flush(hwh_audio_linux_t *a);

/* Wait for all written samples to finish playing. */
void hwh_audio_linux_drain(hwh_audio_linux_t *a);

/* Flush and close the stream. */
void hwh_audio_linux_close(hwh_audio_linux_t *a);

#endif /* HWH_AUDIO_LINUX_H */
