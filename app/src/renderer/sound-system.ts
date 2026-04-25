interface PlayingSound {
  source: AudioBufferSourceNode;
  gainNode: GainNode;
}

export class SoundSystem {
  private audioCtx: AudioContext;
  private buffers: Map<string, AudioBuffer> = new Map();
  private playing: Map<string, PlayingSound> = new Map();
  private masterGain: GainNode;

  constructor() {
    this.audioCtx = new AudioContext();
    this.masterGain = this.audioCtx.createGain();
    this.masterGain.connect(this.audioCtx.destination);
  }

  async loadSoundFromBase64(soundId: string, base64Data: string): Promise<void> {
    const binary = atob(base64Data);
    const bytes = new Uint8Array(binary.length);
    for (let i = 0; i < binary.length; i++) bytes[i] = binary.charCodeAt(i);
    const audioBuffer = await this.audioCtx.decodeAudioData(bytes.buffer.slice(0));
    this.buffers.set(soundId, audioBuffer);
  }

  play(soundId: string, options?: { loop?: boolean; volume?: number }): void {
    const buffer = this.buffers.get(soundId);
    if (!buffer) return;

    if (this.audioCtx.state === "suspended") this.audioCtx.resume();

    this.stop(soundId, 0);

    const source = this.audioCtx.createBufferSource();
    source.buffer = buffer;
    source.loop = options?.loop ?? false;

    const gainNode = this.audioCtx.createGain();
    gainNode.gain.value = options?.volume ?? 1;

    source.connect(gainNode);
    gainNode.connect(this.masterGain);
    source.start(0);

    this.playing.set(soundId, { source, gainNode });
    source.onended = () => { this.playing.delete(soundId); };
  }

  stop(soundId: string, fadeOutMs: number = 200): void {
    const snd = this.playing.get(soundId);
    if (!snd) return;

    if (fadeOutMs > 0) {
      snd.gainNode.gain.linearRampToValueAtTime(
        0, this.audioCtx.currentTime + fadeOutMs / 1000,
      );
      setTimeout(() => {
        try { snd.source.stop(); } catch { /* already stopped */ }
        this.playing.delete(soundId);
      }, fadeOutMs);
    } else {
      try { snd.source.stop(); } catch { /* already stopped */ }
      this.playing.delete(soundId);
    }
  }

  stopAll(): void {
    const ids = Array.from(this.playing.keys());
    for (const id of ids) this.stop(id, 100);
  }

  setVolume(soundId: string, volume: number): void {
    const snd = this.playing.get(soundId);
    if (snd) snd.gainNode.gain.value = volume;
  }

  setMasterVolume(volume: number): void {
    this.masterGain.gain.value = volume;
  }

  getLoadedIds(): string[] {
    return Array.from(this.buffers.keys());
  }

  isLoaded(soundId: string): boolean {
    return this.buffers.has(soundId);
  }

  dispose(): void {
    this.stopAll();
    this.buffers.clear();
    this.audioCtx.close();
  }
}
