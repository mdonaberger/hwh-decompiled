/** A scene background / stage in Hollywood High */
export interface Scene {
  id: string;
  name: string;
  background: string;
  width: number;
  height: number;
}

/** A character / actor that appears on stage */
export interface Actor {
  id: string;
  name: string;
  sceneId: string;
  sprites: Sprite[];
  x: number;
  y: number;
  orientation: "left" | "right";
  mood: string;
  pose: string;
}

/** A single sprite frame for an actor */
export interface Sprite {
  id: number;
  path: string;
  width: number;
  height: number;
  anchorX: number;
  anchorY: number;
}

/** A line of dialogue in a script */
export interface DialogLine {
  actorId: string;
  text: string;
  emotion: string;
}

/** A sound effect resource */
export interface SoundResource {
  id: string;
  name: string;
  path: string;
}

/** A stage direction in a script */
export interface StageDirection {
  actorId: string;
  action: "enter" | "exit" | "changeMood" | "moveTo";
  mood?: string;
  x?: number;
  y?: number;
}

/** A script entry — either dialog or stage direction */
export type ScriptEntry =
  | ({ kind: "dialog" } & DialogLine)
  | ({ kind: "action" } & StageDirection);

/** A text resource from the extracted game data */
export interface TextResource {
  id: string;
  name: string;
  category: string;
  content: string;
}

/**
 * A group of sprites and sounds belonging to a single character.
 * Characters are identified by a numeric index derived from resource ID prefixes:
 *   - Characters 1-10  (ACTORS1): special/non-human characters
 *   - Characters 11-22 (ACTORS2-4): human characters
 */
export interface ActorGroup {
  /** Human-readable character name (e.g. "Gus", "Alligator") */
  name: string;
  /** Numeric character index from the resource ID scheme */
  characterIndex: number;
  /** Source ACTORS directory (e.g. "ACTORS1") */
  sourceDirectory: string;
  /** All sprites for this character across all poses */
  sprites: Sprite[];
  /** Sound effects associated with this character */
  sounds: SoundResource[];
  /** Sprites grouped by pose index. Keys are pose numbers ("0","1","2"...), values are frame lists. */
  poses: Record<string, Sprite[]>;
}

/** Sound resources grouped by category */
export interface SoundCategory {
  /** Category name: "ambient", "character-voices", "scene", or "ui" */
  name: string;
  /** Sounds in this category */
  sounds: SoundResource[];
}

/** Parsed text content extracted from MAIN text resources */
export interface TextContentMap {
  /** Character index → character name (e.g. "11" → "Gus") */
  characterNames: Record<string, string>;
  /** Scene name → description text */
  sceneDescriptions: Record<string, string>;
  /** Mood index → mood label (e.g. "01" → "Happy") */
  moodLabels: Record<string, string>;
}

/** Asset directory structure returned by the loader */
export interface AssetIndex {
  scenes: Scene[];
  actors: Actor[];
  sounds: SoundResource[];
  texts: TextResource[];
  /** All characters grouped by their character index */
  actorGroups: ActorGroup[];
  /** Sounds organized by category */
  soundCategories: SoundCategory[];
  /** Parsed text content mapping resource IDs to labels */
  textContentMap: TextContentMap;
}
