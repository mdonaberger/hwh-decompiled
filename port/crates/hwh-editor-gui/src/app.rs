//! The editor app: menu bar, script pane, stage canvas, inspector +
//! cast picker, preview. The rustvoicetts GUI pattern (eframe 0.37,
//! `App::ui`).
//!
//! Canvas feed: the contract's `hwh_editor::render_stage(&doc, &assets)`
//! → `StageFrame { 640×455 rgba }` → one egui texture, refreshed only on
//! the dirty flag (an edit frame), never per idle frame.
//!
//! Laws consumed, never re-derived: `stage_backdrop_cel` (the row×10 /
//! (scene+24)×10 pair per row_space — placement.rs), the actor window
//! rect (cel_resolution.rs law 3), the VOX voice map (hwh-editor::voice,
//! the 26-entry vt table over the 20 Win16 rows).

use std::path::PathBuf;

use eframe::egui;
use egui::{Color32, ColorImage, DragValue, TextureHandle, TextureOptions};

use hwh_assets::{cast::CastDb, Assets};
use hwh_host::{STAGE_H, STAGE_ORIGIN, STAGE_W};

use crate::model::{render_stage, vox_name, CastMember, Para, ParaKind, PlayDoc, StageFrame};
use crate::preview;
use crate::stage::{cast_thumbnails, hit_rects, ActorHit, CastThumb};

/// Editor modes: the live doc, or a frozen preview frame from the walk.
pub(crate) enum Mode {
    Edit,
    Preview(Box<preview::Preview>),
}

pub struct EditorApp {
    pub doc: PlayDoc,
    /// The open/save path field (the rustvoicetts precedent: a typed
    /// path, no file-dialog dependency).
    pub path: String,
    pub root: Option<PathBuf>,
    pub assets: Option<Assets>,
    pub db: Option<CastDb>,
    /// The 22 designs' stance thumbnails (palette-realized images).
    pub thumbs: Vec<CastThumb>,
    /// Their egui textures (built lazily inside the UI pass).
    pub thumb_tex: Vec<TextureHandle>,
    pub stage_tex: Option<TextureHandle>,
    pub hits: Vec<ActorHit>,
    pub dirty: bool,
    pub selected: Option<i16>,
    pub grab: Option<(f32, f32)>, // drag offset in stage pixels
    pub error: Option<String>,
    pub status: String,
    pub(crate) mode: Mode,
    /// The scene picker's edit buffer (applied through set_scene_row).
    pub scene_row_edit: i16,
}

impl EditorApp {
    pub fn new() -> Self {
        EditorApp {
            doc: PlayDoc::new(),
            path: "play.hhi".into(),
            root: resolve_root(),
            assets: None,
            db: None,
            thumbs: Vec::new(),
            thumb_tex: Vec::new(),
            stage_tex: None,
            hits: Vec::new(),
            dirty: true,
            selected: None,
            grab: None,
            error: None,
            status: "ready".into(),
            mode: Mode::Edit,
            scene_row_edit: 0,
        }
    }

    /// Resolve the asset store + cast db + thumbnail images (lazy, honest
    /// failure: the banner explains; script editing still works — the
    /// model needs no assets). Texture upload happens in the UI pass.
    fn ensure_assets(&mut self) {
        if self.assets.is_none() {
            let Some(root) = self.root.clone() else {
                self.error.get_or_insert_with(|| {
                    "asset root not found — set HWH_ROOT to the hwh-decompiled repo root".into()
                });
                return;
            };
            match Assets::open(&root) {
                Ok(a) => self.assets = Some(a),
                Err(e) => {
                    self.error = Some(format!("assets: {e}"));
                    return;
                }
            }
        }
        if self.db.is_none() {
            if let Some(assets) = &self.assets {
                self.db = Some(hwh_assets::cast::load(assets));
            }
        }
        if self.thumbs.is_empty() {
            if let (Some(assets), Some(db)) = (&self.assets, &self.db) {
                self.thumbs = cast_thumbnails(assets, db);
            }
        }
    }

    fn refresh_stage(&mut self, ctx: &egui::Context) {
        self.ensure_assets();
        // Scoped borrows (Assets is not Clone): compose + hits read the
        // store, everything the texture write needs is owned afterwards.
        let frame = {
            let Some(assets) = self.assets.as_ref() else { return };
            let frame: StageFrame = render_stage(&self.doc, assets);
            if let Some(db) = self.db.as_ref() {
                self.hits = hit_rects(&self.doc, assets, db);
            }
            frame
        };
        let image = ColorImage::from_rgba_unmultiplied(
            [frame.width as usize, frame.height as usize],
            &frame.rgba,
        );
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex =
                    Some(ctx.load_texture("stage", image, TextureOptions::default()));
            }
        }
        self.dirty = false;
    }

    // ---- file operations ------------------------------------------------

    pub(crate) fn open_play(&mut self) {
        let bytes = match std::fs::read(&self.path) {
            Ok(b) => b,
            Err(e) => {
                self.error = Some(format!("open {}: {e}", self.path));
                return;
            }
        };
        match hwh_hhi::Play::parse(&bytes) {
            Ok(play) => {
                let mut doc = PlayDoc::from_play(&play);
                self.ensure_assets();
                if let Some(assets) = &self.assets {
                    // Design resolution runs AFTER import (no assets arg
                    // in the contract signature — EditorModel note).
                    doc = doc.with_designs(assets);
                }
                self.doc = doc;
                self.scene_row_edit = self.doc.scene_row;
                self.selected = None;
                self.mode = Mode::Edit;
                self.dirty = true;
                self.error = None;
                self.status = format!(
                    "opened {} — version {} · {} staged · {} lines · row_space {}",
                    self.path,
                    self.doc.version,
                    self.doc.cast.len(),
                    self.doc.script.len(),
                    self.doc.row_space
                );
            }
            Err(e) => self.error = Some(format!("parse {}: {e}", self.path)),
        }
    }

    fn save_play(&mut self) {
        // try_serialize: the checked export — an unencodable doc state is
        // an inline message, never a panic (EditorModel note).
        match self.doc.try_serialize() {
            Ok(bytes) => match std::fs::write(&self.path, &bytes) {
                Ok(()) => {
                    self.error = None;
                    self.status = format!("saved {} ({} bytes)", self.path, bytes.len());
                }
                Err(e) => self.error = Some(format!("save {}: {e}", self.path)),
            },
            Err(e) => self.error = Some(format!("cannot save: {e}")),
        }
    }

    fn new_play(&mut self) {
        self.doc = PlayDoc::new();
        self.scene_row_edit = 0;
        self.selected = None;
        self.mode = Mode::Edit;
        self.dirty = true;
        self.status = "new play".into();
    }

    fn run_preview(&mut self) {
        let Some(assets) = self.assets.as_ref() else {
            self.error = Some("preview needs the asset store".into());
            return;
        };
        let walked = self
            .doc
            .try_to_play()
            .map_err(|e| format!("cannot preview: {e}"))
            .and_then(|play| preview::preview_first_frame(&play, assets, self.root.as_deref()));
        match walked {
            Ok(p) => {
                self.status = format!(
                    "preview: tick 0 — {} commands, ticks {}..{}, {} staged, {} cast misses",
                    p.stats.commands,
                    p.stats.first_tick,
                    p.stats.last_tick,
                    p.stats.actors_staged,
                    p.stats.cast_misses.len()
                );
                self.error = None;
                self.mode = Mode::Preview(Box::new(p));
            }
            Err(e) => self.error = Some(e),
        }
    }

    fn add_cast_member(&mut self, design: u32, name: &str, voice: u8) {
        // Next free slot above every staged slot AND every authored Char
        // slot (the doc's chars are the export's cast stream; export
        // synthesizes the Char line for members without one —
        // EditorModel: key the member's name + voice_type).
        let max_char_slot = self.doc.chars.iter().map(|c| c.slot as i16).max().unwrap_or(0);
        let max_cast_slot = self.doc.cast.iter().map(|m| m.slot).max().unwrap_or(0);
        let slot = max_char_slot.max(max_cast_slot) + 1;
        let mut member_name = name.to_string();
        if self.doc.cast.iter().any(|m| m.name == member_name) {
            member_name = format!("{name} {slot}");
        }
        self.doc.cast.push(CastMember {
            slot,
            design,
            name: member_name.clone(),
            x: 250, // the 500×250 backdrop plane's middle
            y: 125,
            z: 0,
            pose: 0,
            mood: 0,
            facing: 0,
            voice_type: voice,
        });
        self.selected = Some(slot);
        self.dirty = true;
        self.status = format!("staged {member_name} (slot {slot}, design {design})");
    }

    // ---- canvas interaction ----------------------------------------------

    /// Topmost actor under a stage point (compose's z law: ascending z,
    /// stable — ties resolve to the last staged record).
    fn hit_test(&self, sx: f32, sy: f32) -> Option<i16> {
        let mut best: Option<(i16, i16)> = None; // (slot, z)
        for h in &self.hits {
            let inside = sx >= h.x as f32
                && sx < (h.x + h.w) as f32
                && sy >= h.y as f32
                && sy < (h.y + h.h) as f32;
            if inside {
                let z = self
                    .doc
                    .cast
                    .iter()
                    .find(|m| m.slot == h.slot)
                    .map_or(0, |m| m.z);
                if best.is_none_or(|(_, bz)| z >= bz) {
                    best = Some((h.slot, z));
                }
            }
        }
        best.map(|(slot, _)| slot)
    }

    // ---- script pane helpers ---------------------------------------------

    /// The speaker-picker entries: first Char record per slot (philned
    /// authors slot 4 twice — the first occurrence names it), plus a
    /// narrator fallback when the play ships none.
    fn speaker_entries(&self) -> Vec<(i16, String)> {
        let mut out: Vec<(i16, String)> = Vec::new();
        for ch in &self.doc.chars {
            if !out.iter().any(|(s, _)| *s == ch.slot as i16) {
                out.push((ch.slot as i16, ch.name.clone()));
            }
        }
        if !out.iter().any(|(s, _)| *s == 0) {
            out.insert(0, (0, "Narrator".into()));
        }
        out.sort_by_key(|(s, _)| *s);
        out
    }

    /// One script row: speaker picker, kind badge, text, reorder/remove.
    /// Edits apply through the model's EDIT methods (`para.set_text`
    /// rewrites the raw spans; EditorModel: safe on empty stage lines).
    fn script_row(&mut self, ui: &mut egui::Ui, idx: usize) {
        let Some(para) = self.doc.script.get(idx) else { return };
        let speakers = self.speaker_entries();
        let speaker = para.speaker_slot;
        let kind = para.kind;
        let empty_text = para.text.is_empty();

        // Local edit buffers (applied after the row closure).
        let mut new_text = para.text.clone();
        let mut new_speaker = speaker;
        let mut new_kind = kind;
        let mut move_up = false;
        let mut move_down = false;
        let mut remove = false;

        ui.horizontal(|ui| {
            egui::ComboBox::from_id_salt(format!("spk{idx}"))
                .selected_text(
                    speakers
                        .iter()
                        .find(|(s, _)| *s == speaker)
                        .map_or_else(|| format!("slot {speaker}"), |(_, n)| n.clone()),
                )
                .width(96.0)
                .show_ui(ui, |ui| {
                    for (s, n) in &speakers {
                        ui.selectable_value(&mut new_speaker, *s, n);
                    }
                });
            // The kind badge — click cycles Speak → Direction → Title.
            let (badge, tip) = match kind {
                ParaKind::Speak => ("SPK", "spoken line — click for direction"),
                ParaKind::Direction => ("DIR", "stage direction — click for title"),
                ParaKind::Title => ("TTL", "title card — click for spoken line"),
            };
            if ui.button(badge).on_hover_text(tip).clicked() {
                new_kind = match kind {
                    ParaKind::Speak => ParaKind::Direction,
                    ParaKind::Direction => ParaKind::Title,
                    ParaKind::Title => ParaKind::Speak,
                };
            }
            let edit = egui::TextEdit::singleline(&mut new_text)
                .id_salt(format!("para{idx}"))
                .desired_width(ui.available_width() - 96.0);
            let edit = if empty_text {
                edit.hint_text("(stage line — ops replay verbatim)")
            } else {
                edit
            };
            ui.add(edit);
            if ui.button("↑").clicked() {
                move_up = true;
            }
            if ui.button("↓").clicked() {
                move_down = true;
            }
            if ui.button("✕").clicked() {
                remove = true;
            }
        });

        if move_up && idx > 0 {
            self.doc.script.swap(idx - 1, idx);
            return; // this row's contents moved up; done for this frame
        }
        if move_down && idx + 1 < self.doc.script.len() {
            self.doc.script.swap(idx, idx + 1);
            return;
        }
        if remove {
            self.doc.script.remove(idx);
            return;
        }
        if let Some(para) = self.doc.script.get_mut(idx) {
            if para.speaker_slot != new_speaker {
                para.speaker_slot = new_speaker;
            }
            if para.kind != new_kind {
                para.kind = new_kind;
                if let Err(e) = para.set_text(&new_text) {
                    self.error = Some(e);
                }
            } else if para.text != new_text {
                if let Err(e) = para.set_text(&new_text) {
                    // The text was rejected (poison law) — the para keeps
                    // its old bytes; the message explains, the box reverts
                    // next frame (the buffer clones para.text again).
                    self.error = Some(e);
                }
            }
        }
    }
}

impl eframe::App for EditorApp {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        // ---- top bar -----------------------------------------------------
        egui::Panel::top("bar")
            .frame(egui::Frame::default().inner_margin(6.0))
            .show(ui, |ui| {
                ui.horizontal(|ui| {
                    ui.menu_button("File", |ui| {
                        if ui.button("New Play").clicked() {
                            ui.close();
                            self.new_play();
                        }
                        if ui.button("Open .hhi…").clicked() {
                            ui.close();
                            self.open_play();
                        }
                        if ui.button("Save").clicked() {
                            ui.close();
                            self.save_play();
                        }
                    });
                    ui.separator();
                    ui.label("path:");
                    ui.add(
                        egui::TextEdit::singleline(&mut self.path)
                            .id_salt("path")
                            .desired_width(220.0),
                    );
                    if ui.button("Open").clicked() {
                        self.open_play();
                    }
                    if ui.button("Save").clicked() {
                        self.save_play();
                    }
                    if ui.button("New").clicked() {
                        self.new_play();
                    }
                    ui.separator();
                    match &self.mode {
                        Mode::Edit => {
                            if ui.button("▶ Preview (frame @ tick 0)").clicked() {
                                self.run_preview();
                            }
                        }
                        Mode::Preview(_) => {
                            if ui.button("✎ Back to edit").clicked() {
                                self.mode = Mode::Edit;
                                self.dirty = true;
                            }
                        }
                    }
                });
                ui.horizontal(|ui| {
                    ui.weak(format!(
                        "v{} · scene_row {} ({}) · cel {} · {} staged · {} lines",
                        self.doc.version,
                        self.doc.scene_row,
                        if self.doc.row_space {
                            "op-8 row space"
                        } else {
                            "op-18 scene space"
                        },
                        self.doc
                            .stage_backdrop_cel()
                            .map_or_else(|| "none".to_string(), |c| c.to_string()),
                        self.doc.cast.len(),
                        self.doc.script.len()
                    ));
                    if let Some(e) = &self.error {
                        ui.colored_label(Color32::LIGHT_RED, format!("⚠ {e}"));
                    } else {
                        ui.weak(&self.status);
                    }
                });
            });

        // ---- left: the script pane ----------------------------------------
        egui::Panel::left("script")
            .resizable(false)
            .exact_size(460.0)
            .show(ui, |ui| {
                ui.horizontal(|ui| {
                    ui.label("Title:");
                    // EDIT through set_title (rewrites the op-9/op-8 token;
                    // Err = the writer's poison law, shown inline).
                    let mut title = self.doc.title.clone();
                    if ui
                        .add(
                            egui::TextEdit::singleline(&mut title)
                                .id_salt("title")
                                .desired_width(ui.available_width()),
                        )
                        .changed()
                    {
                        if let Err(e) = self.doc.set_title(&title) {
                            self.error = Some(e);
                        }
                    }
                });
                ui.horizontal(|ui| {
                    ui.label(if self.doc.row_space {
                        "Scene row:"
                    } else {
                        "Scene id:"
                    });
                    if ui
                        .add(DragValue::new(&mut self.scene_row_edit).range(0..=99))
                        .lost_focus()
                    {
                        if let Err(e) = self.doc.set_scene_row(self.scene_row_edit) {
                            self.error = Some(e);
                        } else {
                            self.dirty = true;
                        }
                    }
                    ui.weak(format!(
                        "(cel {})",
                        self.doc
                            .stage_backdrop_cel()
                            .map_or_else(|| "none".to_string(), |c| c.to_string())
                    ));
                });
                ui.separator();
                egui::ScrollArea::vertical()
                    .id_salt("script-list")
                    .show(ui, |ui| {
                        let mut i = 0;
                        while i < self.doc.script.len() {
                            self.script_row(ui, i);
                            i += 1;
                        }
                    });
                ui.separator();
                ui.horizontal(|ui| {
                    if ui.button("+ Speak").clicked() {
                        let mut para = Para::new(ParaKind::Speak, 0);
                        para.set_text("").expect("empty text is valid");
                        self.doc.script.push(para);
                    }
                    if ui.button("+ Direction").clicked() {
                        let mut para = Para::new(ParaKind::Direction, 0);
                        para.set_text("").expect("empty text is valid");
                        self.doc.script.push(para);
                    }
                    if ui.button("+ Title").clicked() {
                        let mut para = Para::new(ParaKind::Title, 0);
                        para.set_text(&self.doc.title).expect("doc title is valid text");
                        self.doc.script.push(para);
                    }
                });
            });

        // ---- center: the stage + inspector column ----------------------------
        egui::CentralPanel::default().show(ui, |ui| {
            // The 1996 arrangement as columns inside the central panel
            // (SidePanel::right proved unreliable under egui 0.37 — it
            // collapsed under the canvas; the pixel-exact pass replaces
            // this layout wholesale).
            ui.columns(2, |columns| {
                // Column 0: the stage canvas.
                let ui = &mut columns[0];
                // Preview swap-back when edits resumed under a frozen frame.
                if self.dirty && matches!(self.mode, Mode::Preview(_)) {
                    self.mode = Mode::Edit;
                }
                // Preview branch: paint the walked frame, no interactions.
                if let Mode::Preview(p) = &self.mode {
                    let fb = p.fb.clone();
                    let stats = p.stats.clone();
                    self.paint_frame(ui, &fb);
                    ui.weak(format!(
                        "PREVIEW — walked first frame @ tick 0 · {} commands · cast misses: {}",
                        stats.commands,
                        if stats.cast_misses.is_empty() {
                            "none".to_string()
                        } else {
                            stats.cast_misses.join(", ")
                        }
                    ));
                    return;
                }
                // Edit mode: refresh on dirty, paint, interact.
                if self.dirty || self.stage_tex.is_none() {
                    self.refresh_stage(ui.ctx());
                }
                let zoom = fit_zoom(ui);
                let size = egui::vec2(f32::from(STAGE_W) * zoom, f32::from(STAGE_H) * zoom);
                let (response, painter) = ui.allocate_painter(size, egui::Sense::click_and_drag());
                let rect = response.rect;
                if let Some(tex) = &self.stage_tex {
                    painter.image(
                        tex.id(),
                        rect,
                        egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                        Color32::WHITE,
                    );
                }
                // The selection outline (window coords → widget coords).
                let outline = self.selected.and_then(|slot| {
                    self.hits
                        .iter()
                        .find(|h| h.slot == slot)
                        .map(|h| window_rect_to_widget(rect, zoom, h))
                });
                if let Some(r) = outline {
                    painter.rect_stroke(
                        r,
                        0.0,
                        egui::Stroke::new(1.5, Color32::YELLOW),
                        egui::StrokeKind::Inside,
                    );
                }
                // Interactions (painter released; sequential &mut self). The
                // transform closure captures only the rect + zoom — no self
                // borrow, so the mutations below stay clean.
                let stage_pt = |p: egui::Pos2| -> (f32, f32) {
                    (
                        (p.x - rect.left()) / zoom - STAGE_ORIGIN.0 as f32,
                        (p.y - rect.top()) / zoom - STAGE_ORIGIN.1 as f32,
                    )
                };
                if response.drag_started() {
                    if let Some(p) = response.interact_pointer_pos() {
                        let (sx, sy) = stage_pt(p);
                        if let Some(slot) = self.hit_test(sx, sy) {
                            let (gx, gy) = self
                                .doc
                                .cast
                                .iter()
                                .find(|m| m.slot == slot)
                                .map_or((0.0, 0.0), |m| (f32::from(m.x), f32::from(m.y)));
                            self.selected = Some(slot);
                            self.grab = Some((sx - gx, sy - gy));
                        } else {
                            self.selected = None;
                        }
                    }
                }
                if response.dragged() {
                    if let (Some(slot), Some((gx, gy))) = (self.selected, self.grab) {
                        if let Some(p) = response.interact_pointer_pos() {
                            let (sx, sy) = stage_pt(p);
                            // EDIT through the model's move law (Err =
                            // the position-authority validation — shown,
                            // the doc keeps its last good position).
                            if let Err(e) = self.doc.move_member(
                                slot,
                                (sx - gx).round() as i16,
                                (sy - gy).round() as i16,
                            ) {
                                self.error = Some(e);
                            } else {
                                self.dirty = true;
                            }
                        }
                    }
                }
                if response.clicked() {
                    if let Some(p) = response.interact_pointer_pos() {
                        let (sx, sy) = stage_pt(p);
                        self.selected = self.hit_test(sx, sy);
                    }
                }

                // Column 1: the inspector + cast picker + voice picker.
                let ui = &mut columns[1];
                self.inspector_column(ui);
            });
        });
    }
}

impl EditorApp {
    /// The inspector column: the selected actor's steppers, the VOX voice
    /// picker, the cast picker (the 22 ACTR stance thumbnails). Every edit
    /// routes through the model's EDIT methods (`move_member` /
    /// `set_member_stance` — they rewrite the restage/position ops; direct
    /// CastMember field mutation would desync the export).
    fn inspector_column(&mut self, ui: &mut egui::Ui) {
        ui.heading("Inspector");
        let selected = self.selected;
        if let Some(slot) = selected {
            let Some(m) = self.doc.cast.iter().find(|m| m.slot == slot) else {
                return;
            };
            // Local buffers (applied through the model after the widgets).
            let mut name = m.name.clone();
            let (mut x, mut y, mut z) = (m.x, m.y, m.z);
            let (mut pose, mut mood, mut facing) = (m.pose, m.mood, m.facing);
            let mut voice = m.voice_type;
            let (orig_pose, orig_mood, orig_facing) = (m.pose, m.mood, m.facing);
            let (orig_x, orig_y) = (m.x, m.y);
            let orig_name = m.name.clone();
            let mut unstage = false;

            egui::Grid::new("insp-grid").num_columns(2).show(ui, |ui| {
                ui.label("name");
                ui.text_edit_singleline(&mut name);
                ui.label("slot");
                ui.weak(m.slot.to_string());
                ui.label("design");
                ui.weak(m.design.to_string());
                ui.label("x");
                ui.add(DragValue::new(&mut x).range(-300..=800));
                ui.label("y");
                ui.add(DragValue::new(&mut y).range(-200..=500));
                ui.label("z");
                ui.add(DragValue::new(&mut z).range(0..=99));
                ui.label("pose");
                let pose_suffix = match pose {
                    0 => " (pockets)",
                    1 => " (points)",
                    2 => " (hips)",
                    3 => " (phone)",
                    _ => "",
                };
                ui.add(DragValue::new(&mut pose).range(0..=3).suffix(pose_suffix));
                ui.label("mood");
                ui.add(DragValue::new(&mut mood).range(0..=20));
                ui.label("facing");
                let facing_suffix = match facing {
                    0 => " front",
                    1 => " left",
                    2 => " right",
                    3 => " back",
                    _ => "",
                };
                ui.add(
                    DragValue::new(&mut facing)
                        .range(0..=3)
                        .suffix(facing_suffix),
                );
            });
            // THE VOX VOICE PICKER: the 26-entry vt table
            // (hwh-editor::voice over the 20 Win16 rows).
            egui::ComboBox::from_id_salt("voice")
                .selected_text(format!(
                    "vt {} — {}",
                    voice,
                    vox_name(voice).unwrap_or("?")
                ))
                .width(ui.available_width())
                .show_ui(ui, |ui| {
                    for vt in 1u8..=26 {
                        ui.selectable_value(
                            &mut voice,
                            vt,
                            format!("vt {vt} — {}", vox_name(vt).unwrap_or("?")),
                        );
                    }
                });
            if ui.button("✕ Unstage").clicked() {
                unstage = true;
            }
            // Apply: voice mutates the member directly (the picker's
            // vt byte — export synthesizes the Char line from name +
            // voice, EditorModel); the rest read through the EDIT laws.
            if let Some(m) = self.doc.cast.iter_mut().find(|m| m.slot == slot) {
                m.voice_type = voice;
                if name != orig_name {
                    m.name = name;
                }
            }
            if (x, y) != (orig_x, orig_y) {
                if let Err(e) = self.doc.move_member(slot, x, y) {
                    self.error = Some(e);
                }
            }
            if (pose, mood, facing) != (orig_pose, orig_mood, orig_facing) {
                if let Err(e) = self.doc.set_member_stance(slot, pose, mood, facing) {
                    self.error = Some(e);
                }
            }
            if (pose, mood, facing) != (orig_pose, orig_mood, orig_facing)
                || (x, y) != (orig_x, orig_y)
            {
                self.dirty = true;
            }
            if unstage {
                self.doc.cast.retain(|c| c.slot != slot);
                self.selected = None;
                self.dirty = true;
            } else {
                ui.weak("unstage removes the member from the staged cast");
            }
        } else {
            ui.weak("click an actor on the stage");
        }
        ui.separator();
        ui.heading("Cast picker");
        ui.weak("click to stage a design at center");
        // Thumbnail textures: built once inside the UI pass.
        if self.thumb_tex.len() != self.thumbs.len() {
            self.thumb_tex = self
                .thumbs
                .iter()
                .map(|t| {
                    ui.ctx().load_texture(
                        format!("thumb{}", t.design),
                        t.image.clone(),
                        TextureOptions::default(),
                    )
                })
                .collect();
        }
        let mut picked: Option<(u32, String, u8)> = None;
        egui::ScrollArea::vertical()
            .id_salt("cast-picker")
            .show(ui, |ui| {
                egui::Grid::new("thumbs")
                    .num_columns(4)
                    .spacing([6.0, 6.0])
                    .show(ui, |ui| {
                        for (t, handle) in self.thumbs.iter().zip(&self.thumb_tex) {
                            let voice = self
                                .db
                                .as_ref()
                                .and_then(|db| db.actrs.get(&t.design))
                                .map_or(0u8, |a| u8::try_from(a.voice()).unwrap_or(0));
                            if ui
                                .add(
                                    egui::Button::image(egui::Image::new(handle))
                                        .min_size(egui::vec2(44.0, 56.0)),
                                )
                                .on_hover_text(format!(
                                    "{} (design {}) — click to stage",
                                    t.name, t.design
                                ))
                                .clicked()
                            {
                                picked = Some((t.design, t.name.clone(), voice));
                            }
                        }
                    });
            });
        if let Some((d, n, v)) = picked {
            self.add_cast_member(d, &n, v);
        }
    }
}

impl EditorApp {
    /// Paint a frozen 640×455 index framebuffer (preview mode).
    fn paint_frame(&mut self, ui: &mut egui::Ui, fb: &hwh_host::Framebuffer) {
        // Owned RGBA first (Assets is not Clone; scoped borrow).
        let rgba = {
            let Some(assets) = self.assets.as_ref() else { return };
            let palette = hwh_host::Palette::from_realized(assets.realized());
            let entries = palette.entries();
            fb.plane()
                .iter()
                .flat_map(|&idx| {
                    let c = &entries[idx as usize];
                    [c.r, c.g, c.b, 255]
                })
                .collect::<Vec<u8>>()
        };
        let image = ColorImage::from_rgba_unmultiplied(
            [STAGE_W as usize, STAGE_H as usize],
            &rgba,
        );
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex = Some(ui.ctx().load_texture("stage", image, TextureOptions::default()));
            }
        }
        let zoom = fit_zoom(ui);
        let size = egui::vec2(f32::from(STAGE_W) * zoom, f32::from(STAGE_H) * zoom);
        let (rect, _) = ui.allocate_exact_size(size, egui::Sense::hover());
        if let Some(tex) = &self.stage_tex {
            ui.painter().image(
                tex.id(),
                rect,
                egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                Color32::WHITE,
            );
        }
    }
}

/// Window-plane rect → widget rect through the stage origin + zoom.
fn window_rect_to_widget(rect: egui::Rect, zoom: f32, h: &ActorHit) -> egui::Rect {
    egui::Rect::from_min_max(
        egui::pos2(
            rect.left() + (STAGE_ORIGIN.0 as f32 + h.x as f32) * zoom,
            rect.top() + (STAGE_ORIGIN.1 as f32 + h.y as f32) * zoom,
        ),
        egui::pos2(
            rect.left() + (STAGE_ORIGIN.0 as f32 + (h.x + h.w) as f32) * zoom,
            rect.top() + (STAGE_ORIGIN.1 as f32 + (h.y + h.h) as f32) * zoom,
        ),
    )
}

/// Fit zoom for the 640×455 stage inside the available rect.
fn fit_zoom(ui: &egui::Ui) -> f32 {
    let avail = ui.available_size();
    (avail.x / f32::from(STAGE_W))
        .min(avail.y / f32::from(STAGE_H))
        .clamp(0.5, 2.5)
}

/// The repo root: HWH_ROOT, else walk up from cwd for `iso_extract/`.
fn resolve_root() -> Option<PathBuf> {
    if let Ok(root) = std::env::var("HWH_ROOT") {
        let p = PathBuf::from(root);
        if p.join("iso_extract/MAIN.RF").exists() {
            return Some(p);
        }
    }
    let mut cwd = std::env::current_dir().ok()?;
    for _ in 0..8 {
        if cwd.join("iso_extract/MAIN.RF").exists() {
            return Some(cwd);
        }
        if !cwd.pop() {
            break;
        }
    }
    None
}
