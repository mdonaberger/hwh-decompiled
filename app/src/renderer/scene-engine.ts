import type { DialogLine, Actor, StageDirection } from "../types";

export interface PlacedActor {
  actor: Actor;
  x: number;
  y: number;
  spriteImg: HTMLImageElement | null;
  opacity: number;
  poseFrames: Record<string, HTMLImageElement[]>;
  currentPose: string;
  currentFrameIndex: number;
  animTick: number;
}

interface FadeState {
  active: boolean;
  direction: "in" | "out";
  startTime: number;
  duration: number;
  startOpacity: number;
}

export interface SceneEngineEvents {
  onLineStart?: (lineIndex: number, line: DialogLine) => void;
  onLineEnd?: (lineIndex: number, line: DialogLine) => void;
  onSceneEnd?: () => void;
  onTick?: (lineIndex: number, progress: number) => void;
}

export class SceneEngine {
  private canvas: HTMLCanvasElement;
  private ctx: CanvasRenderingContext2D;
  private background: HTMLImageElement | null = null;
  private actors: PlacedActor[] = [];
  private lines: DialogLine[] = [];
  private _currentLineIndex = -1;
  private _isPlaying = false;
  private animFrameId = 0;
  private lineStartTime = 0;
  private baseLineDuration = 2500;
  private events: SceneEngineEvents;
  private fadeMap = new Map<PlacedActor, FadeState>();
  private lastFrameTime = 0;
  private animAccumulator = 0;
  private readonly IDLE_FPS = 8;
  private readonly TALKING_FPS = 12;
  private readonly FADE_DURATION_MS = 300;

  constructor(
    canvas: HTMLCanvasElement,
    ctx: CanvasRenderingContext2D,
    events?: SceneEngineEvents,
  ) {
    this.canvas = canvas;
    this.ctx = ctx;
    this.events = events ?? {};
  }

  loadScene(
    background: HTMLImageElement | null,
    actors: PlacedActor[],
    lines: DialogLine[],
  ): void {
    this.background = background;
    this.actors = actors.map((a) => ({ ...a, opacity: a.opacity ?? 1 }));
    this.lines = lines;
    this._currentLineIndex = -1;
    this._isPlaying = false;
    this.fadeMap.clear();
    this.lastFrameTime = 0;
    this.animAccumulator = 0;
    this.cancelLoop();
    this.renderStatic();
  }

  play(): void {
    if (this._isPlaying) return;
    if (this.lines.length === 0) return;
    this._isPlaying = true;
    if (this._currentLineIndex < 0 || this._currentLineIndex >= this.lines.length) {
      this._currentLineIndex = 0;
    }
    this.emitLineStart(this._currentLineIndex);
    this.lineStartTime = performance.now();
    this.lastFrameTime = performance.now();
    this.animAccumulator = 0;
    this.animFrameId = requestAnimationFrame(this.tick);
  }

  pause(): void {
    this._isPlaying = false;
    this.cancelLoop();
  }

  stop(): void {
    this._isPlaying = false;
    this.cancelLoop();
    this._currentLineIndex = -1;
    this.actors.forEach((a) => { a.opacity = 1; });
    this.fadeMap.clear();
    this.renderStatic();
  }

  stepForward(): void {
    if (this._isPlaying) this.pause();
    if (this._currentLineIndex < this.lines.length - 1) {
      this._currentLineIndex++;
      this.emitLineStart(this._currentLineIndex);
      this.renderStatic();
    } else {
      this.events.onSceneEnd?.();
    }
  }

  stepBackward(): void {
    if (this._isPlaying) this.pause();
    if (this._currentLineIndex > 0) {
      this._currentLineIndex--;
      this.emitLineStart(this._currentLineIndex);
      this.renderStatic();
    }
  }

  seekTo(index: number): void {
    if (this._isPlaying) this.pause();
    this._currentLineIndex = Math.max(0, Math.min(index, this.lines.length - 1));
    this.emitLineStart(this._currentLineIndex);
    this.renderStatic();
  }

  get currentLineIndex(): number { return this._currentLineIndex; }
  get isPlaying(): boolean { return this._isPlaying; }
  get totalLines(): number { return this.lines.length; }

  setPose(placed: PlacedActor, pose: string): void {
    if (placed.currentPose === pose) return;
    placed.currentPose = pose;
    placed.currentFrameIndex = 0;
    placed.animTick = 0;
  }

  private cancelLoop(): void {
    if (this.animFrameId) {
      cancelAnimationFrame(this.animFrameId);
      this.animFrameId = 0;
    }
  }

  private emitLineStart(index: number): void {
    const line = this.lines[index];
    if (line) this.events.onLineStart?.(index, line);
  }

  private lineDuration(line: DialogLine): number {
    return Math.max(2000, Math.min(8000, line.text.length * 80 + this.baseLineDuration));
  }

  private getCurrentFrame(placed: PlacedActor): HTMLImageElement | null {
    const frames = placed.poseFrames[placed.currentPose];
    if (!frames || frames.length === 0) return placed.spriteImg;
    return frames[placed.currentFrameIndex % frames.length] ?? placed.spriteImg;
  }

  private advanceAnimation(deltaMs: number): void {
    const currentLine = this._currentLineIndex >= 0 ? this.lines[this._currentLineIndex] : null;
    const speakingActorId = currentLine?.actorId ?? null;

    const sorted = [...this.actors].sort((a, b) => a.y - b.y);
    for (const placed of sorted) {
      const isSpeaking = placed.actor.name === speakingActorId;
      const targetPose = isSpeaking ? "1" : "0";
      if (placed.currentPose !== targetPose) {
        this.setPose(placed, targetPose);
      }

      const frames = placed.poseFrames[placed.currentPose];
      if (!frames || frames.length <= 1) continue;

      const fps = isSpeaking ? this.TALKING_FPS : this.IDLE_FPS;
      const frameInterval = 1000 / fps;
      placed.animTick += deltaMs;

      if (placed.animTick >= frameInterval) {
        const ticks = Math.floor(placed.animTick / frameInterval);
        placed.currentFrameIndex = (placed.currentFrameIndex + ticks) % frames.length;
        placed.animTick -= ticks * frameInterval;
      }
    }
  }

  private advanceFades(timestamp: number): void {
    for (const [actor, fade] of this.fadeMap) {
      if (!fade.active) continue;
      const elapsed = timestamp - fade.startTime;
      const progress = Math.min(1, elapsed / fade.duration);
      if (fade.direction === "in") {
        actor.opacity = fade.startOpacity + (1 - fade.startOpacity) * progress;
      } else {
        actor.opacity = fade.startOpacity * (1 - progress);
      }
      if (progress >= 1) {
        fade.active = false;
        actor.opacity = fade.direction === "in" ? 1 : 0;
      }
    }
  }

  private startFade(actor: PlacedActor, direction: "in" | "out"): void {
    this.fadeMap.set(actor, {
      active: true,
      direction,
      startTime: performance.now(),
      duration: this.FADE_DURATION_MS,
      startOpacity: actor.opacity,
    });
  }

  private tick = (timestamp: number): void => {
    if (!this._isPlaying) return;
    const line = this.lines[this._currentLineIndex];
    if (!line) { this._isPlaying = false; return; }

    const deltaMs = this.lastFrameTime ? timestamp - this.lastFrameTime : 16;
    this.lastFrameTime = timestamp;

    this.advanceAnimation(deltaMs);
    this.advanceFades(timestamp);

    const elapsed = timestamp - this.lineStartTime;
    const duration = this.lineDuration(line);
    const progress = Math.min(1, elapsed / duration);
    this.events.onTick?.(this._currentLineIndex, progress);
    this.renderFrame(progress);

    if (elapsed >= duration) {
      this.events.onLineEnd?.(this._currentLineIndex, line);
      if (this._currentLineIndex < this.lines.length - 1) {
        this._currentLineIndex++;
        this.emitLineStart(this._currentLineIndex);
        this.lineStartTime = timestamp;
      } else {
        this._isPlaying = false;
        this.events.onSceneEnd?.();
        this.renderStatic();
        return;
      }
    }
    this.animFrameId = requestAnimationFrame(this.tick);
  };

  private renderStatic(): void {
    this.renderFrame(this._currentLineIndex >= 0 ? 0.5 : -1);
  }

  private renderFrame(progress: number): void {
    const { ctx, canvas } = this;
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    if (this.background) {
      ctx.drawImage(this.background, 0, 0, canvas.width, canvas.height);
    } else {
      this.drawCheckerboard();
    }

    const sorted = [...this.actors].sort((a, b) => a.y - b.y);
    for (const placed of sorted) this.drawActor(placed);

    if (this._currentLineIndex >= 0 && this._currentLineIndex < this.lines.length && progress >= 0) {
      const line = this.lines[this._currentLineIndex];
      const speaking = this.actors.find((a) => a.actor.name === line.actorId);
      const frame = speaking ? this.getCurrentFrame(speaking) : null;
      if (speaking && frame && speaking.opacity > 0) {
        this.drawHighlight(speaking, frame);
        this.drawSpeechBubble(
          speaking.x + frame.width / 2, speaking.y - 10,
          line.text, line.actorId, progress, speaking.y + frame.height,
        );
      }
    }
  }

  private drawCheckerboard(): void {
    const size = 8;
    for (let y = 0; y < this.canvas.height; y += size) {
      for (let x = 0; x < this.canvas.width; x += size) {
        this.ctx.fillStyle = (x + y) / size % 2 === 0 ? "#ffffff" : "#e8e8e8";
        this.ctx.fillRect(x, y, size, size);
      }
    }
  }

  private drawActor(placed: PlacedActor): void {
    const img = this.getCurrentFrame(placed);
    if (!img || placed.opacity <= 0) return;
    const { ctx } = this;
    ctx.globalAlpha = placed.opacity;
    if (placed.actor.orientation === "left") {
      ctx.save();
      ctx.translate(placed.x + img.width, placed.y);
      ctx.scale(-1, 1);
      ctx.drawImage(img, 0, 0);
      ctx.restore();
    } else {
      ctx.drawImage(img, placed.x, placed.y);
    }
    ctx.globalAlpha = 1;
  }

  private drawHighlight(actor: PlacedActor, frame: HTMLImageElement): void {
    const { ctx } = this;
    ctx.save();
    ctx.strokeStyle = "#FFD700";
    ctx.lineWidth = 2;
    ctx.setLineDash([]);
    ctx.shadowColor = "#FFD700";
    ctx.shadowBlur = 8;
    ctx.strokeRect(actor.x - 3, actor.y - 3, frame.width + 6, frame.height + 6);
    ctx.shadowBlur = 0;
    ctx.restore();
  }

  private drawSpeechBubble(
    centerX: number, topY: number, text: string, actorName: string,
    progress: number, actorBottomY: number,
  ): void {
    const { ctx } = this;
    const pad = 10;
    const lh = 16;
    const nameH = 18;

    ctx.font = "12px Tahoma, Arial, sans-serif";
    const wrapped = this.wrapText(text, 220 - pad * 2);

    ctx.font = "bold 11px Tahoma, Arial, sans-serif";
    const nameW = ctx.measureText(actorName).width;

    ctx.font = "12px Tahoma, Arial, sans-serif";
    let maxTw = 0;
    for (const ln of wrapped) maxTw = Math.max(maxTw, ctx.measureText(ln).width);

    const bw = Math.max(nameW + pad * 2, maxTw + pad * 2);
    const bh = nameH + wrapped.length * lh + pad;

    let bx = centerX - bw / 2;
    let by = topY - bh - 12;
    if (bx < 4) bx = 4;
    if (bx + bw > this.canvas.width - 4) bx = this.canvas.width - bw - 4;
    if (by < 4) by = actorBottomY + 10;

    const fadeIn = Math.min(1, progress / 0.15);
    const fadeOut = Math.min(1, (1 - progress) / 0.15);

    ctx.save();
    ctx.globalAlpha = Math.min(fadeIn, fadeOut);

    ctx.fillStyle = "rgba(0,0,0,0.12)";
    this.roundRect(ctx, bx + 2, by + 2, bw, bh, 6);
    ctx.fill();

    ctx.fillStyle = "#ffffff";
    ctx.strokeStyle = "#000000";
    ctx.lineWidth = 1.5;
    this.roundRect(ctx, bx, by, bw, bh, 6);
    ctx.fill();
    ctx.stroke();

    const tailX = Math.max(bx + 12, Math.min(centerX, bx + bw - 12));
    ctx.fillStyle = "#ffffff";
    ctx.beginPath();
    ctx.moveTo(tailX - 7, by + bh);
    ctx.lineTo(tailX + 7, by + bh);
    ctx.lineTo(tailX, by + bh + 10);
    ctx.closePath();
    ctx.fill();
    ctx.strokeStyle = "#000000";
    ctx.beginPath();
    ctx.moveTo(tailX - 7, by + bh);
    ctx.lineTo(tailX, by + bh + 10);
    ctx.lineTo(tailX + 7, by + bh);
    ctx.stroke();
    ctx.fillStyle = "#ffffff";
    ctx.fillRect(tailX - 8, by + bh - 1, 16, 3);

    ctx.fillStyle = "#000080";
    ctx.font = "bold 11px Tahoma, Arial, sans-serif";
    ctx.fillText(actorName, bx + pad, by + pad + 10);

    ctx.fillStyle = "#000000";
    ctx.font = "12px Tahoma, Arial, sans-serif";
    for (let i = 0; i < wrapped.length; i++) {
      ctx.fillText(wrapped[i], bx + pad, by + pad + nameH + 6 + i * lh);
    }

    ctx.restore();
  }

  private wrapText(text: string, maxWidth: number): string[] {
    const { ctx } = this;
    ctx.font = "12px Tahoma, Arial, sans-serif";
    const words = text.split(" ");
    const result: string[] = [];
    let cur = "";
    for (const word of words) {
      const test = cur ? cur + " " + word : word;
      if (ctx.measureText(test).width > maxWidth && cur) {
        result.push(cur);
        cur = word;
      } else {
        cur = test;
      }
    }
    if (cur) result.push(cur);
    return result.length > 0 ? result : [text];
  }

  private roundRect(
    ctx: CanvasRenderingContext2D, x: number, y: number, w: number, h: number, r: number,
  ): void {
    ctx.beginPath();
    ctx.moveTo(x + r, y);
    ctx.lineTo(x + w - r, y);
    ctx.quadraticCurveTo(x + w, y, x + w, y + r);
    ctx.lineTo(x + w, y + h - r);
    ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h);
    ctx.lineTo(x + r, y + h);
    ctx.quadraticCurveTo(x, y + h, x, y + h - r);
    ctx.lineTo(x, y + r);
    ctx.quadraticCurveTo(x, y, x + r, y);
    ctx.closePath();
  }

  executeAction(action: StageDirection): void {
    const actor = this.actors.find((a) => a.actor.name === action.actorId);
    if (!actor) return;
    switch (action.action) {
      case "enter":
        this.startFade(actor, "in");
        break;
      case "exit":
        this.startFade(actor, "out");
        break;
      case "changeMood":
        if (action.mood) {
          actor.actor.mood = action.mood;
          const poseForMood = this.poseForMood(action.mood);
          this.setPose(actor, poseForMood);
        }
        break;
      case "moveTo":
        if (action.x !== undefined) actor.x = action.x;
        if (action.y !== undefined) actor.y = action.y;
        break;
    }
  }

  private poseForMood(mood: string): string {
    const moodToPose: Record<string, string> = {
      neutral: "0",
      happy: "0",
      sad: "0",
      angry: "2",
      surprised: "0",
      scared: "0",
      talking: "1",
    };
    return moodToPose[mood] ?? "0";
  }

  redraw(): void { this.renderStatic(); }
}
