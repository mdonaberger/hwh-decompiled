import { contextBridge, ipcRenderer } from "electron";
import type { Scene, Actor, TextResource, SoundResource, AssetIndex, ActorGroup } from "./types";

const api = {
  loadSceneList: (): Promise<Scene[]> =>
    ipcRenderer.invoke("asset:loadSceneList"),

  loadActors: (sceneId: string): Promise<Actor[]> =>
    ipcRenderer.invoke("asset:loadActors", sceneId),

  loadSprite: (spritePath: string): Promise<string> =>
    ipcRenderer.invoke("asset:loadSprite", spritePath),

  loadText: (resourceId: string): Promise<TextResource> =>
    ipcRenderer.invoke("asset:loadText", resourceId),

  loadSounds: (): Promise<SoundResource[]> =>
    ipcRenderer.invoke("asset:loadSounds"),

  loadAllTexts: (): Promise<TextResource[]> =>
    ipcRenderer.invoke("asset:loadAllTexts"),

  buildAssetIndex: (): Promise<AssetIndex> =>
    ipcRenderer.invoke("asset:buildIndex"),

  readFile: (relativePath: string): Promise<string> =>
    ipcRenderer.invoke("asset:readFile", relativePath),

  listImages: (group: string): Promise<string[]> =>
    ipcRenderer.invoke("asset:listImages", group),

  loadActorGroups: (): Promise<ActorGroup[]> =>
    ipcRenderer.invoke("asset:loadActorGroups"),
};

contextBridge.exposeInMainWorld("hollywoodHigh", api);
