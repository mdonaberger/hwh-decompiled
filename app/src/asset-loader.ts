import * as fs from "fs";
import * as path from "path";
import type {
  Scene,
  Actor,
  Sprite,
  SoundResource,
  TextResource,
  AssetIndex,
  ActorGroup,
  SoundCategory,
  TextContentMap,
} from "./types";

const EXTRACTED_ROOT = path.resolve(__dirname, "..", "..", "extracted");

const SCENE_DIRS = ["SCENES1", "SCENES2", "SCENES3"];
const ACTOR_DIRS = ["ACTORS1", "ACTORS2", "ACTORS3", "ACTORS4"];
const SOUND_DIRS = ["SOUND1", "SOUND2", "SOUND3", "SOUND4", "SOUND5"];

const TEXT_DIRS = [
  "MAIN",
  "ACTORS1",
  "ACTORS2",
  "ACTORS3",
  "ACTORS4",
  "SCENES1",
  "SCENES2",
  "SCENES3",
  "ENGINE",
  "HOLLYWD",
  "UNMAIN",
];

const DEFAULT_SCENE_WIDTH = 512;
const DEFAULT_SCENE_HEIGHT = 342;

function listFiles(dirPath: string, ext: string): string[] {
  if (!fs.existsSync(dirPath)) return [];
  return fs
    .readdirSync(dirPath)
    .filter((f) => f.endsWith(ext))
    .sort();
}

function parseResourceId(filename: string): string {
  const match = filename.match(/_(\d+)\.\w+$/);
  return match ? match[1] : filename.replace(/\.\w+$/, "");
}

function parseResourceName(filename: string): string {
  const match = filename.match(/^(.+)_\d+\.\w+$/);
  return match ? match[1].trim() : filename.replace(/\.\w+$/, "");
}

function extractCharacterIndex(idNum: number): number {
  if (idNum >= 10000) return Math.floor(idNum / 1000);
  return Math.floor(idNum / 1000) || Math.floor(idNum / 100);
}

function extractPoseIndex(idNum: number, charIndex: number): number {
  const charPrefix = charIndex >= 10 ? charIndex * 1000 : charIndex * 1000;
  const remaining = idNum - charPrefix;
  if (remaining < 100) return 0;
  const prefixLen = charIndex >= 10 ? 1 : 1;
  return Math.floor(remaining / Math.pow(10, prefixLen + 1));
}

function buildCharacterNameMap(): Record<string, string> {
  const names: Record<string, string> = {};

  const imgDir = path.join(EXTRACTED_ROOT, "ACTORS1", "images");
  const namedFiles = listFiles(imgDir, ".png").filter(
    (f) => !/^\d/.test(f)
  );

  for (const file of namedFiles) {
    const btnMatch = file.match(/^(.+?) btn (?:down|up)_(\d+)\.png$/);
    if (btnMatch) {
      const charName = btnMatch[1].trim();
      const id = parseInt(btnMatch[2], 10);
      const charIndex = Math.floor(id / 1000);
      names[String(charIndex)] = charName;
      continue;
    }

    const profileMatch = file.match(
      /^Character (\d+) profile_(\d+)\.png$/
    );
    if (profileMatch && !names[profileMatch[1]]) {
      names[profileMatch[1]] = `Character ${profileMatch[1]}`;
    }
  }

  const textDir = path.join(EXTRACTED_ROOT, "MAIN", "text");
  const textFiles = listFiles(textDir, ".txt");
  for (const file of textFiles) {
    const charMatch = file.match(
      /^([A-Za-z][A-Za-z ]+) character verb_(\d+)\.txt$/
    );
    if (charMatch) {
      const charName = charMatch[1].trim();
      const resId = parseInt(charMatch[2], 10);
      const charIndex = resId % 100;
      if (charIndex >= 11 && charIndex <= 99) {
        names[String(charIndex)] = charName;
      }
    }
  }

  return names;
}

export function loadSceneList(): Scene[] {
  const scenes: Scene[] = [];

  for (const dir of SCENE_DIRS) {
    const imgDir = path.join(EXTRACTED_ROOT, dir, "images");
    const pngs = listFiles(imgDir, ".png");

    for (const png of pngs) {
      const id = parseResourceId(png);
      const name = parseResourceName(png);
      scenes.push({
        id,
        name,
        background: path.join(imgDir, png),
        width: DEFAULT_SCENE_WIDTH,
        height: DEFAULT_SCENE_HEIGHT,
      });
    }
  }

  return scenes;
}

export function loadActors(_sceneId: string): Actor[] {
  const actors: Actor[] = [];

  for (const dir of ACTOR_DIRS) {
    const imgDir = path.join(EXTRACTED_ROOT, dir, "images");
    const pngs = listFiles(imgDir, ".png").filter((f) => /^\d/.test(f));

    for (const png of pngs) {
      const id = parseResourceId(png);
      const name = parseResourceName(png);
      const fullPath = path.join(imgDir, png);
      const sprite: Sprite = {
        id: parseInt(id, 10) || 0,
        path: fullPath,
        width: 0,
        height: 0,
        anchorX: 0,
        anchorY: 0,
      };
      actors.push({
        id,
        name: name || `${dir}/${id}`,
        sceneId: "",
        sprites: [sprite],
        x: 100,
        y: 100,
        orientation: "right",
        mood: "neutral",
        pose: "standing",
      });
    }
  }

  return actors;
}

export function loadSprite(spritePath: string): string {
  if (!fs.existsSync(spritePath)) {
    throw new Error(`Sprite not found: ${spritePath}`);
  }
  const buf = fs.readFileSync(spritePath);
  return "data:image/png;base64," + buf.toString("base64");
}

export function loadText(resourceId: string): TextResource {
  for (const dir of TEXT_DIRS) {
    const textDir = path.join(EXTRACTED_ROOT, dir, "text");
    const files = listFiles(textDir, ".txt");

    for (const file of files) {
      const id = parseResourceId(file);
      if (id === resourceId) {
        const fullPath = path.join(textDir, file);
        const content = fs.readFileSync(fullPath, "utf-8");
        return {
          id,
          name: parseResourceName(file),
          category: dir,
          content,
        };
      }
    }
  }

  return { id: resourceId, name: "(not found)", category: "", content: "" };
}

export function loadSounds(): SoundResource[] {
  const sounds: SoundResource[] = [];
  const allSoundDirs = [...SOUND_DIRS, "MAIN", "ENGINE", "HOLLYWD", "UNMAIN"];

  for (const dir of allSoundDirs) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      sounds.push({
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      });
    }
  }

  return sounds;
}

export function loadAllTexts(): TextResource[] {
  const texts: TextResource[] = [];

  for (const dir of TEXT_DIRS) {
    const textDir = path.join(EXTRACTED_ROOT, dir, "text");
    const files = listFiles(textDir, ".txt");

    for (const file of files) {
      const id = parseResourceId(file);
      const fullPath = path.join(textDir, file);
      const content = fs.readFileSync(fullPath, "utf-8");
      texts.push({
        id,
        name: parseResourceName(file),
        category: dir,
        content,
      });
    }
  }

  return texts;
}

export function loadActorGroups(): ActorGroup[] {
  const charNames = buildCharacterNameMap();
  const groupMap = new Map<number, { dir: string; sprites: Sprite[] }>();

  for (const dir of ACTOR_DIRS) {
    const imgDir = path.join(EXTRACTED_ROOT, dir, "images");
    const pngs = listFiles(imgDir, ".png").filter((f) => /^\d/.test(f));

    for (const png of pngs) {
      const idNum = parseInt(png.split("_")[0], 10);
      if (isNaN(idNum)) continue;

      const charIndex = extractCharacterIndex(idNum);
      const fullPath = path.join(imgDir, png);
      const sprite: Sprite = {
        id: idNum,
        path: fullPath,
        width: 0,
        height: 0,
        anchorX: 0,
        anchorY: 0,
      };

      const existing = groupMap.get(charIndex);
      if (existing) {
        existing.sprites.push(sprite);
      } else {
        groupMap.set(charIndex, { dir, sprites: [sprite] });
      }
    }
  }

  const actorSoundMap = buildActorSoundMap();
  const groups: ActorGroup[] = [];

  const sortedKeys = Array.from(groupMap.keys()).sort((a, b) => a - b);
  for (const charIndex of sortedKeys) {
    const entry = groupMap.get(charIndex)!;
    const name =
      charNames[String(charIndex)] || `Character ${charIndex}`;
    const poses: Record<string, Sprite[]> = {};

    for (const sprite of entry.sprites) {
      const poseIdx = computePoseIndex(sprite.id, charIndex);
      const poseKey = String(poseIdx);
      if (!poses[poseKey]) poses[poseKey] = [];
      poses[poseKey].push(sprite);
    }

    for (const poseKey of Object.keys(poses)) {
      poses[poseKey].sort((a, b) => a.id - b.id);
    }

    groups.push({
      name,
      characterIndex: charIndex,
      sourceDirectory: entry.dir,
      sprites: entry.sprites,
      sounds: actorSoundMap.get(charIndex) || [],
      poses,
    });
  }

  return groups;
}

function computePoseIndex(idNum: number, charIndex: number): number {
  const prefixDivisor = charIndex >= 10 ? 1000 : 1000;
  const remainder = idNum % prefixDivisor;
  if (remainder < 100) return 0;
  const poseDivisor = charIndex >= 10 ? 100 : 100;
  return Math.floor(remainder / poseDivisor);
}

function buildActorSoundMap(): Map<number, SoundResource[]> {
  const map = new Map<number, SoundResource[]>();

  for (const dir of ACTOR_DIRS) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      const idNum = parseInt(id, 10);
      if (isNaN(idNum)) continue;

      const charIndex = extractCharacterIndex(idNum);
      const sound: SoundResource = {
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      };

      const existing = map.get(charIndex);
      if (existing) {
        existing.push(sound);
      } else {
        map.set(charIndex, [sound]);
      }
    }
  }

  return map;
}

export function loadSoundCategories(): SoundCategory[] {
  const categories: SoundCategory[] = [];
  const ambient: SoundResource[] = [];
  const characterVoices: SoundResource[] = [];
  const scene: SoundResource[] = [];
  const ui: SoundResource[] = [];

  for (const dir of SOUND_DIRS) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      ambient.push({
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      });
    }
  }

  for (const dir of ACTOR_DIRS) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      characterVoices.push({
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      });
    }
  }

  for (const dir of SCENE_DIRS) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      scene.push({
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      });
    }
  }

  for (const dir of ["MAIN", "ENGINE", "HOLLYWD"] as const) {
    const sndDir = path.join(EXTRACTED_ROOT, dir, "sounds");
    const wavFiles = listFiles(sndDir, ".wav");

    for (const wav of wavFiles) {
      const id = parseResourceId(wav);
      ui.push({
        id,
        name: parseResourceName(wav),
        path: path.join(sndDir, wav),
      });
    }
  }

  if (ambient.length > 0) categories.push({ name: "ambient", sounds: ambient });
  if (characterVoices.length > 0)
    categories.push({ name: "character-voices", sounds: characterVoices });
  if (scene.length > 0) categories.push({ name: "scene", sounds: scene });
  if (ui.length > 0) categories.push({ name: "ui", sounds: ui });

  return categories;
}

export function parseTextContent(): TextContentMap {
  const characterNames: Record<string, string> = {};
  const sceneDescriptions: Record<string, string> = {};
  const moodLabels: Record<string, string> = {};

  const charNames = buildCharacterNameMap();
  Object.assign(characterNames, charNames);

  const textDir = path.join(EXTRACTED_ROOT, "MAIN", "text");
  const textFiles = listFiles(textDir, ".txt");

  for (const file of textFiles) {
    const moodMatch = file.match(
      /^([A-Za-z][A-Za-z ]+?)\s*\((\d+)\)\s*_+(\d+)\.txt$/
    );
    if (moodMatch) {
      const label = moodMatch[1].trim();
      const moodIdx = moodMatch[2].padStart(2, "0");
      moodLabels[moodIdx] = label;
      continue;
    }

    const scenePattern =
      /^([A-Z][A-Za-z0-9 ]+?)_(\d{3,4})\.txt$/
    const sceneMatch = file.match(scenePattern);
    if (
      sceneMatch &&
      !file.startsWith("dialogue") &&
      !file.startsWith("DIALOGUE") &&
      !file.startsWith("PLOT") &&
      !file.startsWith("SCENE STARTERS") &&
      !file.startsWith("SETTING") &&
      !file.startsWith("Keyword") &&
      !file.startsWith("Mood") &&
      !file.startsWith("Stammers") &&
      !file.startsWith("ROLES") &&
      !file.startsWith("CHARACTERS") &&
      !file.startsWith("Blank") &&
      !file.includes("character verb") &&
      !file.includes("singular") &&
      !file.includes("plural") &&
      !file.includes("object") &&
      !file.includes("verb") &&
      !file.includes("phrases")
    ) {
      const sceneName = sceneMatch[1].trim();
      const sceneId = sceneMatch[2];
      const fullPath = path.join(textDir, file);
      const content = fs.readFileSync(fullPath, "utf-8").trim();
      sceneDescriptions[sceneId] = `${sceneName}\n${content}`;
    }
  }

  return { characterNames, sceneDescriptions, moodLabels };
}

export function buildAssetIndex(): AssetIndex {
  return {
    scenes: loadSceneList(),
    actors: loadActors(""),
    sounds: loadSounds(),
    texts: loadAllTexts(),
    actorGroups: loadActorGroups(),
    soundCategories: loadSoundCategories(),
    textContentMap: parseTextContent(),
  };
}

export function readAssetFile(relativePath: string): Buffer {
  const fullPath = path.join(EXTRACTED_ROOT, relativePath);
  if (!fs.existsSync(fullPath)) {
    throw new Error(`Asset file not found: ${relativePath}`);
  }
  return fs.readFileSync(fullPath);
}

export function listImages(group: string): string[] {
  const imgDir = path.join(EXTRACTED_ROOT, group, "images");
  return listFiles(imgDir, ".png");
}
