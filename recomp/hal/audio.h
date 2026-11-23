/* audio.h — waveOut → CoreAudio spike (R9). */
#ifndef HWH_AUDIO_H
#define HWH_AUDIO_H

/* Plays a 440 Hz sine for `seconds` through an AudioQueue (the same
 * CoreAudio path the waveOut relay will use). 0 = ok. */
int hal_audio_test_tone(float seconds);

#endif /* HWH_AUDIO_H */
