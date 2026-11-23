/* audio.c — waveOut → CoreAudio spike (R9 go/no-go completion).
 *
 * The census shows HH16 drives waveOut* directly (seg 29: WAVEOUTOPEN →
 * PREPAREHEADER → WRITE → RESET, plus TIMEGETTIME/WAVEOUTGETPOSITION).
 * This proves our process can push PCM out through CoreAudio the same way
 * the HAL's waveOut relay will — a 440 Hz sine for `seconds`, synchronous. */
#include <AudioToolbox/AudioQueue.h>
#include <math.h>
#include <stdint.h>
#include <unistd.h>

static void tone_cb(void *ud, AudioQueueRef q, AudioQueueBufferRef b) {
    (void)ud; (void)q; (void)b;   /* one-shot: nothing to refill */
}

int hal_audio_test_tone(float seconds) {
    AudioStreamBasicDescription fmt = {0};
    fmt.mSampleRate = 22050;
    fmt.mFormatID = kAudioFormatLinearPCM;
    fmt.mFormatFlags = kLinearPCMFormatFlagIsSignedInteger
                     | kLinearPCMFormatFlagIsPacked;
    fmt.mBitsPerChannel = 16;
    fmt.mChannelsPerFrame = 1;
    fmt.mBytesPerFrame = 2;
    fmt.mFramesPerPacket = 1;
    fmt.mBytesPerPacket = 2;

    AudioQueueRef q = NULL;
    OSStatus st = AudioQueueNewOutput(&fmt, tone_cb, NULL, NULL, NULL, 0, &q);
    if (st != noErr || !q) return -1;

    int n = (int)(22050 * seconds);
    AudioQueueBufferRef b = NULL;
    st = AudioQueueAllocateBuffer(q, (UInt32)(n * 2), &b);
    if (st != noErr || !b) { AudioQueueDispose(q, true); return -2; }

    int16_t *s = (int16_t *)b->mAudioData;
    for (int i = 0; i < n; i++)
        s[i] = (int16_t)(8000.0 * sin(2.0 * 3.14159265358979 * 440.0 * i / 22050.0));
    b->mAudioDataByteSize = (UInt32)(n * 2);

    st = AudioQueueEnqueueBuffer(q, b, 0, NULL);
    if (st == noErr) st = AudioQueueStart(q, NULL);
    usleep((useconds_t)(n * 1000000L / 22050));   /* let it play out */
    AudioQueueStop(q, true);
    AudioQueueDispose(q, true);
    return (st == noErr) ? 0 : -3;
}
