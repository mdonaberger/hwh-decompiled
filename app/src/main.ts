import { app, BrowserWindow, ipcMain, dialog } from "electron";
import * as path from "path";
import {
  loadSceneList,
  loadActors,
  loadSprite,
  loadText,
  loadSounds,
  loadAllTexts,
  buildAssetIndex,
  readAssetFile,
  listImages,
  loadActorGroups,
} from "./asset-loader";

let mainWindow: BrowserWindow | null = null;

function createWindow(): void {
  mainWindow = new BrowserWindow({
    width: 1024,
    height: 768,
    titleBarStyle: "hidden",
    backgroundColor: "#c0c0c0",
    webPreferences: {
      preload: path.join(__dirname, "preload.js"),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: false,
    },
  });

  const rendererPath = path.join(__dirname, "renderer", "index.html");
  mainWindow.loadFile(rendererPath);

  mainWindow.on("closed", () => {
    mainWindow = null;
  });
}

function registerIpcHandlers(): void {
  ipcMain.handle("asset:loadSceneList", () => {
    return loadSceneList();
  });

  ipcMain.handle("asset:loadActors", (_event, sceneId: string) => {
    return loadActors(sceneId);
  });

  ipcMain.handle("asset:loadSprite", (_event, spritePath: string) => {
    return loadSprite(spritePath);
  });

  ipcMain.handle("asset:loadText", (_event, resourceId: string) => {
    return loadText(resourceId);
  });

  ipcMain.handle("asset:loadSounds", () => {
    return loadSounds();
  });

  ipcMain.handle("asset:loadAllTexts", () => {
    return loadAllTexts();
  });

  ipcMain.handle("asset:buildIndex", () => {
    return buildAssetIndex();
  });

  ipcMain.handle("asset:readFile", (_event, relativePath: string) => {
    const buf = readAssetFile(relativePath);
    return buf.toString("base64");
  });

  ipcMain.handle("asset:listImages", (_event, group: string) => {
    return listImages(group);
  });

  ipcMain.handle("asset:loadActorGroups", () => {
    return loadActorGroups();
  });

  ipcMain.handle("dialog:openFile", async () => {
    if (!mainWindow) return null;
    const result = await dialog.showOpenDialog(mainWindow, {
      properties: ["openFile"],
      filters: [{ name: "Hollywood High Project", extensions: ["hwh"] }],
    });
    if (result.canceled) return null;
    return result.filePaths[0];
  });
}

app.whenReady().then(() => {
  registerIpcHandlers();
  createWindow();

  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    }
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") {
    app.quit();
  }
});
