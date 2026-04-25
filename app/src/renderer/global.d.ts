declare interface Window {
  hollywoodHigh: {
    loadSceneList: () => Promise<import("./types").Scene[]>;
    loadActors: (sceneId: string) => Promise<import("./types").Actor[]>;
    loadSprite: (spritePath: string) => Promise<string>;
    loadText: (resourceId: string) => Promise<import("./types").TextResource>;
    loadSounds: () => Promise<import("./types").SoundResource[]>;
    loadAllTexts: () => Promise<import("./types").TextResource[]>;
    buildAssetIndex: () => Promise<import("./types").AssetIndex>;
    readFile: (relativePath: string) => Promise<string>;
    listImages: (group: string) => Promise<string[]>;
  };
}
