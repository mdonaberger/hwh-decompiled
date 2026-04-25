import type { Scene, Actor, Sprite, DialogLine, ScriptEntry, StageDirection, SoundResource, ActorGroup } from "../types";
import { SceneEngine, type PlacedActor } from "./scene-engine";
import { SoundSystem } from "./sound-system";

const SCENE_GROUPS = ["SCENES1", "SCENES2", "SCENES3"];
const ACTOR_GROUPS = ["ACTORS1", "ACTORS2", "ACTORS3", "ACTORS4"];
const MOODS = ["neutral", "happy", "sad", "angry", "surprised", "scared"] as const;
const POSES = ["standing", "sitting", "walking", "talking"] as const;

const IDLE_FPS = 8;
const TALKING_FPS = 12;
const ANIM_INTERVAL_MS = 100;

const state = {
  scenes: [] as Scene[],
  actors: [] as Actor[],
  actorGroups: [] as ActorGroup[],
  placedActors: [] as PlacedActor[],
  selectedActor: null as PlacedActor | null,
  currentSceneIndex: 0,
  currentBackground: null as HTMLImageElement | null,
  scriptEntries: [] as ScriptEntry[],
  isDragging: false,
  dragOffset: { x: 0, y: 0 },
  sounds: [] as SoundResource[],
};

const canvas = document.getElementById("scene-canvas") as HTMLCanvasElement;
const ctx = canvas.getContext("2d")!;

const statusText = document.getElementById("status-text")!;
const statusLeft = document.getElementById("status-left")!;
const spriteCount = document.getElementById("sprite-count")!;
const actorList = document.getElementById("actor-list")!;
const soundList = document.getElementById("sound-list")!;
const scriptLines = document.getElementById("script-lines")!;
const timelineScrubber = document.getElementById("timeline-scrubber") as HTMLInputElement;
const timelineCurrent = document.getElementById("timeline-current")!;
const timelineTotal = document.getElementById("timeline-total")!;

const soundSystem = new SoundSystem();

const sceneEngine = new SceneEngine(canvas, ctx, {
  onLineStart: (index: number) => {
    updateTimeline(index);
  },
  onLineEnd: (_index: number) => {},
  onSceneEnd: () => {
    setStatus("Scene playback complete");
    updateTransportState();
  },
  onTick: (index: number, _progress: number) => {
    updateTimeline(index);
  },
});

let animationTimerId: ReturnType<typeof setInterval> | null = null;

function setStatus(msg: string): void {
  statusText.textContent = msg;
}

function updateTimeline(index: number): void {
  const dialogLines = getDialogLines();
  const dialogIdx = dialogLines.indexOf(dialogLines[index]);
  timelineScrubber.value = String(Math.max(0, index));
  timelineCurrent.textContent = String(index + 1);
}

function updateTransportState(): void {
  timelineScrubber.max = String(Math.max(0, state.scriptEntries.length - 1));
  timelineTotal.textContent = String(state.scriptEntries.length);
  timelineCurrent.textContent = sceneEngine.currentLineIndex >= 0
    ? String(sceneEngine.currentLineIndex + 1)
    : "-";
}

function getDialogLines(): DialogLine[] {
  return state.scriptEntries
    .filter((e): e is Extract<ScriptEntry, { kind: "dialog" }> => e.kind === "dialog")
    .map((e) => ({ actorId: e.actorId, text: e.text, emotion: e.emotion }));
}

function drawCheckerboard(): void {
  const size = 8;
  for (let y = 0; y < canvas.height; y += size) {
    for (let x = 0; x < canvas.width; x += size) {
      ctx.fillStyle = (x + y) / size % 2 === 0 ? "#ffffff" : "#e8e8e8";
      ctx.fillRect(x, y, size, size);
    }
  }
}

function getCurrentFrame(placed: PlacedActor): HTMLImageElement | null {
  const frames = placed.poseFrames[placed.currentPose];
  if (!frames || frames.length === 0) return placed.spriteImg;
  return frames[placed.currentFrameIndex % frames.length] ?? placed.spriteImg;
}

function drawScene(): void {
  drawCheckerboard();

  if (state.currentBackground) {
    ctx.drawImage(state.currentBackground, 0, 0, canvas.width, canvas.height);
  }

  const sorted = [...state.placedActors].sort((a, b) => a.y - b.y);

  for (const placed of sorted) {
    const img = getCurrentFrame(placed);
    if (img) {
      ctx.globalAlpha = placed.opacity ?? 1;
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
  }

  if (state.selectedActor && !sceneEngine.isPlaying) {
    const sel = state.selectedActor;
    const img = getCurrentFrame(sel);
    if (img) {
      ctx.strokeStyle = "#000080";
      ctx.lineWidth = 2;
      ctx.setLineDash([4, 2]);
      ctx.strokeRect(sel.x - 2, sel.y - 2, img.width + 4, img.height + 4);
      ctx.setLineDash([]);
    }
  }
}

function startAnimationLoop(): void {
  if (animationTimerId !== null) return;
  let lastTick = performance.now();

  animationTimerId = setInterval(() => {
    if (sceneEngine.isPlaying) return;

    const now = performance.now();
    const delta = now - lastTick;
    lastTick = now;

    for (const placed of state.placedActors) {
      const frames = placed.poseFrames[placed.currentPose];
      if (!frames || frames.length <= 1) continue;

      const isTalking = placed.currentPose === "1";
      const fps = isTalking ? TALKING_FPS : IDLE_FPS;
      const frameInterval = 1000 / fps;
      placed.animTick += delta;

      if (placed.animTick >= frameInterval) {
        const ticks = Math.floor(placed.animTick / frameInterval);
        placed.currentFrameIndex = (placed.currentFrameIndex + ticks) % frames.length;
        placed.animTick -= ticks * frameInterval;
      }
    }

    drawScene();
  }, ANIM_INTERVAL_MS);
}

function stopAnimationLoop(): void {
  if (animationTimerId !== null) {
    clearInterval(animationTimerId);
    animationTimerId = null;
  }
}

async function loadSceneBackground(scene: Scene): Promise<void> {
  try {
    const dataUri = await window.hollywoodHigh.loadSprite(scene.background);
    const img = new Image();
    img.src = dataUri;
    await new Promise<void>((resolve, reject) => {
      img.onload = () => resolve();
      img.onerror = reject;
    });
    state.currentBackground = img;
    canvas.width = scene.width || 512;
    canvas.height = scene.height || 342;
    drawScene();
  } catch {
    state.currentBackground = null;
    drawScene();
  }
}

function navigateToScene(index: number): void {
  if (index < 0 || index >= state.scenes.length) return;
  state.currentSceneIndex = index;
  statusLeft.textContent = `Scene ${index + 1} of ${state.scenes.length}`;
  loadSceneBackground(state.scenes[index]);
  updateSceneTabs();
}

function updateSceneTabs(): void {
  const tabsEl = document.getElementById("scene-tabs")!;
  tabsEl.innerHTML = "";

  const maxTabs = Math.min(state.scenes.length, 10);
  for (let i = 0; i < maxTabs; i++) {
    const btn = document.createElement("button");
    btn.className = "scene-tab" + (i === state.currentSceneIndex ? " active" : "");
    btn.textContent = `Scene ${i + 1}`;
    btn.addEventListener("click", () => navigateToScene(i));
    tabsEl.appendChild(btn);
  }
}

async function loadActorPalette(): Promise<void> {
  actorList.innerHTML =
    '<div class="loading-message">Loading actors...</div>';

  if (state.actorGroups.length === 0) {
    try {
      state.actorGroups = await window.hollywoodHigh.loadActorGroups();
    } catch {
      actorList.innerHTML =
        '<div class="loading-message">Could not load actor groups.</div>';
      return;
    }
  }

  actorList.innerHTML = "";

  let count = 0;
  for (const group of state.actorGroups) {
    const poseKeys = Object.keys(group.poses);
    if (poseKeys.length === 0) continue;

    count++;
    const item = document.createElement("div");
    item.className = "actor-item";
    item.textContent = group.name;
    item.dataset.actorName = group.name;

    item.addEventListener("click", () => {
      document.querySelectorAll(".actor-item.selected").forEach((el) => {
        el.classList.remove("selected");
      });
      item.classList.add("selected");
      placeActorOnStage(group.name);
    });

    actorList.appendChild(item);
  }

  spriteCount.textContent = `${count} actors loaded`;
}

async function loadSoundPalette(): Promise<void> {
  soundList.innerHTML =
    '<div class="loading-message">Loading sounds...</div>';

  try {
    state.sounds = await window.hollywoodHigh.loadSounds();
  } catch {
    soundList.innerHTML =
      '<div class="loading-message">Could not load sounds.</div>';
    return;
  }

  soundList.innerHTML = "";

  for (const sound of state.sounds) {
    const item = document.createElement("div");
    item.className = "sound-item";
    item.innerHTML = `<span class="sound-icon">&#128264;</span><span class="sound-name">${sound.name}</span>`;

    item.addEventListener("click", async () => {
      const idx = sound.path.lastIndexOf("extracted/");
      if (idx === -1) return;
      const relativePath = sound.path.substring(idx + "extracted/".length);

      try {
        if (!soundSystem.isLoaded(sound.id)) {
          setStatus(`Loading sound: ${sound.name}...`);
          const base64 = await window.hollywoodHigh.readFile(relativePath);
          await soundSystem.loadSoundFromBase64(sound.id, base64);
        }
        soundSystem.play(sound.id);
        setStatus(`Playing: ${sound.name}`);
      } catch (err) {
        setStatus(`Failed to play ${sound.name}: ${err}`);
      }
    });

    soundList.appendChild(item);
  }

  setStatus(`${state.sounds.length} sounds available`);
}

async function loadSpriteImage(sprite: Sprite): Promise<HTMLImageElement> {
  const idx = sprite.path.lastIndexOf("extracted/");
  const relativePath = idx >= 0 ? sprite.path.substring(idx + "extracted/".length) : sprite.path;
  const base64 = await window.hollywoodHigh.readFile(relativePath);
  const img = new Image();
  img.src = "data:image/png;base64," + base64;
  await new Promise<void>((resolve, reject) => {
    img.onload = () => resolve();
    img.onerror = reject;
  });
  return img;
}

async function placeActorOnStage(actorName: string): Promise<void> {
  const group = state.actorGroups.find((g) => g.name === actorName);
  if (!group) {
    setStatus(`Could not find actor group for ${actorName}`);
    return;
  }

  const poseFrames: Record<string, HTMLImageElement[]> = {};

  for (const [poseKey, sprites] of Object.entries(group.poses)) {
    poseFrames[poseKey] = [];
    for (const sprite of sprites) {
      try {
        const img = await loadSpriteImage(sprite);
        poseFrames[poseKey].push(img);
      } catch {
      }
    }
  }

  const firstIdleFrame = poseFrames["0"]?.[0] ?? Object.values(poseFrames)[0]?.[0] ?? null;

  const actor: Actor = {
    id: String(group.characterIndex),
    name: actorName,
    sceneId: "",
    sprites: [],
    x: 200 + Math.random() * 100,
    y: 150 + Math.random() * 50,
    orientation: "right",
    mood: "neutral",
    pose: "standing",
  };

  const placed: PlacedActor = {
    actor,
    x: actor.x,
    y: actor.y,
    spriteImg: firstIdleFrame,
    opacity: 1,
    poseFrames,
    currentPose: "0",
    currentFrameIndex: 0,
    animTick: 0,
  };

  state.placedActors.push(placed);
  state.selectedActor = placed;
  updatePropertiesPanel(placed);
  drawScene();
  setStatus(`Placed ${actorName} on stage (${Object.keys(poseFrames).length} poses loaded)`);
}

function updatePropertiesPanel(placed: PlacedActor): void {
  document.getElementById("prop-character")!.textContent = placed.actor.name;
  (document.getElementById("prop-mood") as HTMLSelectElement).value = placed.actor.mood;
  (document.getElementById("prop-pose") as HTMLSelectElement).value = placed.actor.pose;
  document.getElementById("prop-position")!.textContent =
    `${Math.round(placed.x)}, ${Math.round(placed.y)}`;
  (document.getElementById("prop-orientation") as HTMLSelectElement).value = placed.actor.orientation;
}

function addDialogLine(): void {
  const placeholder = scriptLines.querySelector(".placeholder");
  if (placeholder) placeholder.remove();

  const entry: ScriptEntry = {
    kind: "dialog",
    actorId: state.selectedActor?.actor.name || "Narrator",
    text: "(Double-click to edit)",
    emotion: "neutral",
  };
  state.scriptEntries.push(entry);
  renderScript();
  updateTransportState();
}

function addAction(): void {
  const placeholder = scriptLines.querySelector(".placeholder");
  if (placeholder) placeholder.remove();

  const actionType = prompt("Action type: enter, exit, changeMood, moveTo", "enter");
  if (!actionType) return;

  const validActions: StageDirection["action"][] = ["enter", "exit", "changeMood", "moveTo"];
  if (!validActions.includes(actionType as StageDirection["action"])) {
    setStatus(`Unknown action: ${actionType}`);
    return;
  }

  const entry: ScriptEntry = {
    kind: "action",
    actorId: state.selectedActor?.actor.name || "Narrator",
    action: actionType as StageDirection["action"],
  };

  if (entry.action === "changeMood") {
    const mood = prompt("Mood:", "happy");
    if (mood) entry.mood = mood;
  } else if (entry.action === "moveTo") {
    const pos = prompt("Position (x, y):", "200, 150");
    if (pos) {
      const parts = pos.split(",").map((s) => parseInt(s.trim(), 10));
      if (parts.length >= 2 && !isNaN(parts[0]) && !isNaN(parts[1])) {
        entry.x = parts[0];
        entry.y = parts[1];
      }
    }
  }

  state.scriptEntries.push(entry);
  renderScript();
  updateTransportState();
}

function renderScript(): void {
  scriptLines.innerHTML = "";
  state.scriptEntries.forEach((entry, i) => {
    const el = document.createElement("div");

    if (entry.kind === "dialog") {
      el.className = "script-line";
      el.innerHTML =
        `<span class="speaker">${entry.actorId}</span>` +
        `<span class="emotion">[${entry.emotion}]</span>` +
        `<span class="dialog-text">${entry.text}</span>`;
      el.addEventListener("dblclick", () => {
        const newText = prompt("Edit dialogue:", entry.text);
        if (newText !== null) {
          state.scriptEntries[i] = { ...entry, text: newText };
          renderScript();
        }
      });
    } else {
      el.className = "script-line action-entry";
      const label = describeAction(entry);
      el.innerHTML =
        `<span class="speaker">${entry.actorId}</span>` +
        `<span class="action-type">${entry.action}</span>` +
        `<span class="dialog-text">${label}</span>`;
      el.addEventListener("dblclick", () => {
        const newAction = prompt("Edit action:", entry.action);
        if (newAction) {
          const validActions: StageDirection["action"][] = ["enter", "exit", "changeMood", "moveTo"];
          if (validActions.includes(newAction as StageDirection["action"])) {
            state.scriptEntries[i] = { ...entry, action: newAction as StageDirection["action"] };
            renderScript();
          }
        }
      });
    }

    el.addEventListener("click", () => {
      document.querySelectorAll(".script-line.selected").forEach((s) =>
        s.classList.remove("selected")
      );
      el.classList.add("selected");
    });

    scriptLines.appendChild(el);
  });

  if (state.scriptEntries.length === 0) {
    scriptLines.innerHTML =
      '<div class="script-line placeholder">Click "+ Line" to add dialogue, or "+ Action" to add a stage direction.</div>';
  }
}

function describeAction(entry: Extract<ScriptEntry, { kind: "action" }>): string {
  switch (entry.action) {
    case "enter": return "enters the scene";
    case "exit": return "exits the scene";
    case "changeMood": return `changes mood to ${entry.mood || "?"}`;
    case "moveTo": return `moves to ${entry.x ?? "?"}, ${entry.y ?? "?"}`;
  }
}

function exportProject(): void {
  const project = {
    version: 1,
    sceneIndex: state.currentSceneIndex,
    actors: state.placedActors.map((pa) => ({
      name: pa.actor.name,
      x: pa.x,
      y: pa.y,
      orientation: pa.actor.orientation,
      mood: pa.actor.mood,
      pose: pa.actor.pose,
    })),
    script: state.scriptEntries,
  };
  const json = JSON.stringify(project, null, 2);
  const blob = new Blob([json], { type: "application/json" });
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = "project.hwh";
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  URL.revokeObjectURL(url);
  setStatus("Project exported");
}

function importProject(): void {
  const input = document.createElement("input");
  input.type = "file";
  input.accept = ".hwh,.json";
  input.addEventListener("change", async () => {
    const file = input.files?.[0];
    if (!file) return;
    try {
      const text = await file.text();
      const data = JSON.parse(text);
      if (data.version !== 1) {
        setStatus("Unsupported project version");
        return;
      }

      state.scriptEntries = data.script || [];
      state.placedActors = [];
      state.selectedActor = null;

      if (typeof data.sceneIndex === "number" && data.sceneIndex < state.scenes.length) {
        navigateToScene(data.sceneIndex);
      }

      for (const saved of (data.actors || [])) {
        await placeActorOnStage(saved.name);
        const placed = state.placedActors[state.placedActors.length - 1];
        if (placed) {
          placed.x = saved.x;
          placed.y = saved.y;
          placed.actor.orientation = saved.orientation;
          placed.actor.mood = saved.mood;
          placed.actor.pose = saved.pose;
        }
      }

      state.scriptEntries = data.script || [];
      renderScript();
      drawScene();
      updateTransportState();
      setStatus("Project imported successfully");
    } catch (err) {
      setStatus(`Import failed: ${err}`);
    }
  });
  input.click();
}

function setupCanvasInteraction(): void {
  canvas.addEventListener("mousedown", (e) => {
    if (sceneEngine.isPlaying) return;
    const rect = canvas.getBoundingClientRect();
    const mx = e.clientX - rect.left;
    const my = e.clientY - rect.top;

    const sorted = [...state.placedActors].sort((a, b) => b.y - a.y);

    for (const placed of sorted) {
      const img = getCurrentFrame(placed);
      if (!img) continue;

      if (
        mx >= placed.x &&
        mx <= placed.x + img.width &&
        my >= placed.y &&
        my <= placed.y + img.height
      ) {
        state.selectedActor = placed;
        state.isDragging = true;
        state.dragOffset = { x: mx - placed.x, y: my - placed.y };
        updatePropertiesPanel(placed);
        drawScene();
        return;
      }
    }
    state.selectedActor = null;
    drawScene();
  });

  canvas.addEventListener("mousemove", (e) => {
    if (!state.isDragging || !state.selectedActor) return;
    const rect = canvas.getBoundingClientRect();
    state.selectedActor.x = e.clientX - rect.left - state.dragOffset.x;
    state.selectedActor.y = e.clientY - rect.top - state.dragOffset.y;
    updatePropertiesPanel(state.selectedActor);
    drawScene();
  });

  canvas.addEventListener("mouseup", () => {
    state.isDragging = false;
  });

  canvas.addEventListener("mouseleave", () => {
    state.isDragging = false;
  });
}

function setupPaletteTabs(): void {
  const tabs = document.querySelectorAll(".palette-tab");
  tabs.forEach((tab) => {
    tab.addEventListener("click", () => {
      tabs.forEach((t) => t.classList.remove("active"));
      tab.classList.add("active");

      const target = (tab as HTMLElement).dataset.tab;
      if (target === "sounds") {
        actorList.style.display = "none";
        soundList.style.display = "block";
      } else {
        actorList.style.display = "block";
        soundList.style.display = "none";
      }
    });
  });
}

function poseNameToIndex(poseName: string): string {
  const map: Record<string, string> = {
    standing: "0",
    sitting: "2",
    walking: "3",
    talking: "1",
  };
  return map[poseName] ?? "0";
}

function moodToPoseIndex(mood: string): string {
  const map: Record<string, string> = {
    neutral: "0",
    happy: "0",
    sad: "0",
    angry: "2",
    surprised: "0",
    scared: "0",
  };
  return map[mood] ?? "0";
}

function setupPropertyControls(): void {
  document.getElementById("prop-mood")!.addEventListener("change", (e) => {
    if (!state.selectedActor) return;
    const mood = (e.target as HTMLSelectElement).value;
    state.selectedActor.actor.mood = mood;
    const poseIndex = moodToPoseIndex(mood);
    state.selectedActor.currentPose = poseIndex;
    state.selectedActor.currentFrameIndex = 0;
    state.selectedActor.animTick = 0;
    drawScene();
  });

  document.getElementById("prop-pose")!.addEventListener("change", (e) => {
    if (!state.selectedActor) return;
    const poseName = (e.target as HTMLSelectElement).value;
    state.selectedActor.actor.pose = poseName;
    const poseIndex = poseNameToIndex(poseName);
    state.selectedActor.currentPose = poseIndex;
    state.selectedActor.currentFrameIndex = 0;
    state.selectedActor.animTick = 0;
    drawScene();
  });

  document.getElementById("prop-orientation")!.addEventListener("change", (e) => {
    if (!state.selectedActor) return;
    state.selectedActor.actor.orientation = (e.target as HTMLSelectElement).value as "left" | "right";
    drawScene();
  });
}

function wireToolbar(): void {
  document.getElementById("btn-play")!.addEventListener("click", () => {
    if (state.scriptEntries.length === 0) {
      setStatus("No lines to play");
      return;
    }
    stopAnimationLoop();
    sceneEngine.loadScene(
      state.currentBackground,
      state.placedActors,
      getDialogLines(),
    );
    sceneEngine.play();
    setStatus("Playing scene...");
  });

  document.getElementById("btn-pause")!.addEventListener("click", () => {
    sceneEngine.pause();
    startAnimationLoop();
    setStatus("Paused");
  });

  document.getElementById("btn-stop")!.addEventListener("click", () => {
    sceneEngine.stop();
    soundSystem.stopAll();
    startAnimationLoop();
    drawScene();
    setStatus("Stopped");
    updateTransportState();
  });

  document.getElementById("btn-step-back")!.addEventListener("click", () => {
    if (state.scriptEntries.length === 0) return;
    if (!sceneEngine.isPlaying) {
      sceneEngine.loadScene(state.currentBackground, state.placedActors, getDialogLines());
    }
    sceneEngine.stepBackward();
    updateTransportState();
  });

  document.getElementById("btn-step-fwd")!.addEventListener("click", () => {
    if (state.scriptEntries.length === 0) return;
    if (!sceneEngine.isPlaying) {
      sceneEngine.loadScene(state.currentBackground, state.placedActors, getDialogLines());
    }
    sceneEngine.stepForward();
    updateTransportState();
  });

  document.getElementById("btn-new")!.addEventListener("click", () => {
    sceneEngine.stop();
    soundSystem.stopAll();
    state.placedActors = [];
    state.scriptEntries = [];
    state.selectedActor = null;
    state.currentBackground = null;
    state.currentSceneIndex = 0;
    renderScript();
    drawScene();
    updateTransportState();
    setStatus("New project created");
  });

  document.getElementById("btn-save")!.addEventListener("click", () => {
    exportProject();
  });

  document.getElementById("btn-open")!.addEventListener("click", () => {
    importProject();
  });

  document.getElementById("btn-export")!.addEventListener("click", () => {
    exportProject();
  });

  document.getElementById("btn-import")!.addEventListener("click", () => {
    importProject();
  });

  document.getElementById("btn-prev-scene")!.addEventListener("click", () => {
    if (state.currentSceneIndex > 0) {
      navigateToScene(state.currentSceneIndex - 1);
    }
  });

  document.getElementById("btn-next-scene")!.addEventListener("click", () => {
    if (state.currentSceneIndex < state.scenes.length - 1) {
      navigateToScene(state.currentSceneIndex + 1);
    }
  });

  document.getElementById("btn-add-line")!.addEventListener("click", () => {
    addDialogLine();
  });

  document.getElementById("btn-add-action")!.addEventListener("click", () => {
    addAction();
  });

  timelineScrubber.addEventListener("input", () => {
    const idx = parseInt(timelineScrubber.value, 10);
    if (!sceneEngine.isPlaying && getDialogLines().length > 0) {
      sceneEngine.loadScene(state.currentBackground, state.placedActors, getDialogLines());
    }
    sceneEngine.seekTo(idx);
    updateTransportState();
  });
}

async function init(): Promise<void> {
  setStatus("Loading assets...");

  setupCanvasInteraction();
  setupPaletteTabs();
  setupPropertyControls();
  wireToolbar();
  drawCheckerboard();

  try {
    state.actorGroups = await window.hollywoodHigh.loadActorGroups();
    setStatus(`Loaded ${state.actorGroups.length} actor groups`);
  } catch (err) {
    setStatus(`Error loading actor groups: ${err}`);
  }

  try {
    state.scenes = await window.hollywoodHigh.loadSceneList();
    statusLeft.textContent = `Scene ${state.currentSceneIndex + 1} of ${state.scenes.length}`;
    setStatus(`Loaded ${state.scenes.length} scene backgrounds`);
    updateSceneTabs();

    if (state.scenes.length > 0) {
      loadSceneBackground(state.scenes[0]);
    }
  } catch (err) {
    setStatus(`Error loading scenes: ${err}`);
  }

  try {
    await loadActorPalette();
  } catch (err) {
    setStatus(`Error loading actors: ${err}`);
    actorList.innerHTML =
      '<div class="loading-message">Could not load actors. Check that extracted/ directory exists.</div>';
  }

  try {
    await loadSoundPalette();
  } catch (err) {
    soundList.innerHTML =
      '<div class="loading-message">Could not load sounds.</div>';
  }

  renderScript();
  updateTransportState();
  startAnimationLoop();
}

init();
