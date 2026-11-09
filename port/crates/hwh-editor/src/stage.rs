// law: the stage composite — the FUN_10f0 blit family draw order
// (hwh-host::compositor module header: fill, backdrop, actors by z with the
// face/eye/rest-mouth overlays at one z, dressing IN FRONT, chrome strips +
// projector button; the title/caption text stages draw no overlay here —
// the editor canvas composes the STAGE, text surfaces ride playback) at the
// placement-law coordinates (hwh-host::placement — STAGE_ORIGIN (70,21),
// cel top-left = authored stage + origin + (anchor − pin(11,7))).
//
// This is `dispatch::recompose`'s REST path without the walk: no mouth arm
// (every staged actor draws the si-0 CLOSED-LIPS rest cel at set 0 — the
// speech-scoped set law, cel_resolution::actor_mouth_cel_set header), no
// glides/actions/captions — the doc's current state is what renders.
#![allow(dead_code)]

use crate::doc::PlayDoc;
use hwh_assets::Assets;
use hwh_host::framebuffer::{Framebuffer, Palette};

/// The rendered stage image: the 640×455 composed plane as RGBA8 (4 bytes
/// per pixel, the realized palette's color for every index — the same
/// readback `HeadlessHost::write_frame_png` writes into the oracle PNGs).
#[derive(Debug, Clone)]
pub struct StageFrame {
    pub width: u32,
    pub height: u32,
    /// RGBA8, row-major, top-left origin, `width × height × 4` bytes.
    pub rgba: Vec<u8>,
}

/// Render the doc's CURRENT state: set the scene (the restage per the doc's
/// space — [`PlayDoc::stage_backdrop_cel`]), stage the cast with their
/// pose/mood/facing, compose one frame through the engine's compositor.
/// Resolution misses (an unresolved design, a missing cel) draw nothing —
/// the honest miss law; the frame is never an invented blit.
pub fn render_stage(doc: &PlayDoc, assets: &Assets) -> StageFrame {
    let (frame, palette) = render_stage_index(doc, assets);
    stage_frame_of(&frame, &palette)
}

/// The same REST composite as [`render_stage`], kept on the engine's index
/// plane — the editor-chrome layer's input (the theater stage interior is
/// transplanted into the editor's stage panel; hwh-host::editor_ui).
pub fn render_stage_index(doc: &PlayDoc, assets: &Assets) -> (Framebuffer, Palette) {
    let palette = Palette::from_realized(assets.realized());
    let mut host = hwh_host::HeadlessHost::new(palette);
    let mut cels = hwh_logic::CelResolver::new(assets);

    // The engine state: cast resolved from the doc's Char table (the RF
    // identity-tuple law), then the restage for the doc's scene space.
    let mut state = hwh_logic::EngineState::new();
    let play = doc.to_play();
    let (cast, _misses) =
        hwh_logic::cel_resolution::resolve_cast(&play, &cels.cast);
    state.cast = cast;
    if doc.row_space {
        let actors = doc
            .cast
            .iter()
            .map(|m| hwh_host::Placement {
                slot: m.slot,
                x: m.x,
                y: m.y,
                z: m.z,
                pose: m.pose,
                mood: m.mood,
            })
            .collect();
        state.restage_opener(&hwh_host::placement::Opener {
            row: doc.scene_row,
            flag_b: 0,
            title: String::new(),
            actors,
        });
    } else {
        state.restage(&hwh_host::Shot {
            scene_id: doc.scene_row,
            actors: doc
                .cast
                .iter()
                .map(|m| hwh_host::Placement {
                    slot: m.slot,
                    x: m.x,
                    y: m.y,
                    z: m.z,
                    pose: m.pose,
                    mood: m.mood,
                })
                .collect(),
        });
    }
    // op-4 facing is doc state (not an op-18 record field): apply it to the
    // staged actors (the +50 arm keys facing ≠ materialization facing).
    for m in &doc.cast {
        if let Some(a) = state.actors.get_mut(&m.slot) {
            a.facing = m.facing;
        }
    }
    state.expire_due_actions();

    // ---- the REST composite (recompose's rest path) ----------------------
    let backdrop = state.backdrop_cel.and_then(|cel| cels.scene_backdrop(cel));
    let dressing = state.dressing_cel.and_then(|cel| cels.scene_dressing(cel));
    let mut layers: Vec<hwh_host::ActorLayer> = Vec::new();
    for a in state.actors.values() {
        if !a.visible {
            continue;
        }
        let pose = a.resolved_pose();
        let arm = a.armed();
        if let Some(resolved) = cels.actor_cel(a.design, pose, arm) {
            let (ox, oy) = hwh_logic::cel_resolution::window_offset_of(&resolved);
            layers.push(hwh_host::ActorLayer::new(
                a.slot, resolved.image, a.x as i32 + ox, a.y as i32 + oy, (a.z.max(0)) as u64,
            ));
            // The face piece (erases the baked closed mouth) then the eye
            // overlay then the REST mouth (si 0, set 0 — the exact-cover
            // rest piece; the speech-scoped set law).
            if let Some(face) = cels.actor_face_cel(a.design, pose, arm) {
                let (fx, fy) = hwh_logic::cel_resolution::window_offset_of(&face);
                layers.push(hwh_host::ActorLayer::new(
                    a.slot, face.image, a.x as i32 + fx, a.y as i32 + fy, (a.z.max(0)) as u64,
                ));
            }
            if let Some(eye) = cels.actor_eye_cel(a.design, pose, arm, a.mood) {
                let (ex, ey) = hwh_logic::cel_resolution::window_offset_of(&eye);
                layers.push(hwh_host::ActorLayer::new(
                    a.slot, eye.image, a.x as i32 + ex, a.y as i32 + ey, (a.z.max(0)) as u64,
                ));
            }
            if let Some(mouth) = cels.actor_mouth_cel_set(a.design, pose, arm, a.mood, 0, false) {
                let (mx, my) = hwh_logic::cel_resolution::window_offset_of(&mouth);
                layers.push(hwh_host::ActorLayer::new(
                    a.slot, mouth.image, a.x as i32 + mx, a.y as i32 + my, (a.z.max(0)) as u64,
                ));
            }
        }
        // An unresolved design (0) or missing cel row skips the actor —
        // never an invented blit (the honest miss law).
    }
    let frame = host.frame_mut();
    hwh_host::compose(
        frame,
        hwh_host::compositor::CANVAS_FILL,
        backdrop.as_ref(),
        &layers,
        dressing.as_ref().map(|d| (&d.image, d.offset)),
        cels.chrome.as_ref(),
        None, // no text surfaces on the editor canvas
    );
    (host.frame().clone(), host.palette().clone())
}

/// The index plane + palette → RGBA8.
pub fn stage_frame_of(frame: &Framebuffer, palette: &Palette) -> StageFrame {
    let plane = frame.plane();
    let entries = palette.entries();
    let mut rgba = Vec::with_capacity(plane.len() * 4);
    for &idx in plane {
        let c = &entries[idx as usize];
        rgba.extend_from_slice(&[c.r, c.g, c.b, 255]);
    }
    StageFrame {
        width: u32::from(frame.width()),
        height: u32::from(frame.height()),
        rgba,
    }
}
