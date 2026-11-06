//! Stage-canvas support: the per-actor hit rects (click/drag targets)
//! and the cast-picker thumbnails.
//!
//! The canvas TEXTURE comes from the contract's `render_stage`
//! (hwh-editor → `StageFrame.rgba`, the frame-locked composite). This
//! module computes only what the frame doesn't carry: the clickable
//! window rects per actor.
//!
//! Hit-rect placement (cel_resolution.rs law 3, frame-verified):
//! cel top-left (window) = authored stage position + STAGE_ORIGIN +
//! (anchor − (PIN_X, PIN_Y)). (11,7) is the SCENES pin — placement.rs /
//! readout 009 §5, corpus-universal.

use eframe::egui;
use hwh_assets::{cast::CastDb, Assets};
use hwh_host::stage_to_window;
use hwh_logic::cel_resolution::{actor_body_id, actors_stem};

use crate::model::{CastMember, PlayDoc};

/// One actor's clickable region, in WINDOW-plane pixels (640×455 space).
#[derive(Debug, Clone)]
pub struct ActorHit {
    pub slot: i16,
    pub x: i32,
    pub y: i32,
    pub w: i32,
    pub h: i32,
}

/// The window rect of every staged, resolvable actor (unresolved design
/// 0 members never draw — the honest miss convention).
pub fn hit_rects(doc: &PlayDoc, assets: &Assets, db: &CastDb) -> Vec<ActorHit> {
    let mut hits = Vec::new();
    for m in &doc.cast {
        if let Some(hit) = member_hit(m, assets, db) {
            hits.push(hit);
        }
    }
    hits
}

fn member_hit(m: &CastMember, assets: &Assets, db: &CastDb) -> Option<ActorHit> {
    if m.design == 0 {
        return None;
    }
    // The idle stance: base+2 (cel_resolution.rs law — the 16402 class).
    // The +50 arm mirrors a facing ≠ 0 (the corpus arm predicate:
    // `facing ≠ materialization facing` @ MAIN16 1050:1fd7; opener-staged
    // actors materialize facing 0).
    let cel_id = actor_body_id(db, m.design, m.pose, m.facing != 0)?;
    let stem = actors_stem(cel_id)?;
    let cel = assets.im08(stem, i16::try_from(cel_id).ok()?)?;
    let (wx, wy) = stage_to_window(
        i32::from(m.x) + i32::from(cel.anchor_x) - 11,
        i32::from(m.y) + i32::from(cel.anchor_y) - 7,
    );
    Some(ActorHit {
        slot: m.slot,
        x: wx,
        y: wy,
        w: cel.width as i32,
        h: cel.height as i32,
    })
}

/// One cast-picker thumbnail: the design's idle stance cel, cropped to
/// its opaque bounding box.
pub struct CastThumb {
    pub design: u32,
    pub name: String,
    pub image: egui::ColorImage,
}

/// Render the ACTR designs' stance thumbnails (all 22 rows of the four
/// ACTORS RFs; a design whose stance cel misses gets a placeholder —
/// the honest miss, never invented art).
pub fn cast_thumbnails(assets: &Assets, db: &CastDb) -> Vec<CastThumb> {
    db.actrs
        .iter()
        .map(|(&design, actr)| CastThumb {
            design,
            name: actr.name.clone(),
            image: stance_image(assets, db, design)
                .unwrap_or_else(|| placeholder_image(24, 48)),
        })
        .collect()
}

/// The design's idle stance (base+2 law) cropped to its opaque bbox.
fn stance_image(assets: &Assets, db: &CastDb, design: u32) -> Option<egui::ColorImage> {
    let cel_id = actor_body_id(db, design, 0, false)?;
    let stem = actors_stem(cel_id)?;
    let cel = assets.im08(stem, i16::try_from(cel_id).ok()?)?;
    Some(cropped_rgba(&cel, assets))
}

/// Crop an Im08 cel to its opaque (non-255) bounding box and realize it
/// through the palette (Im08 law: 255 = transparent filler).
fn cropped_rgba(cel: &hwh_assets::Im08Image, assets: &Assets) -> egui::ColorImage {
    let realized = assets.realized();
    let (mut min_x, mut min_y) = (cel.width as i32, cel.height as i32);
    let (mut max_x, mut max_y) = (-1i32, -1i32);
    for y in 0..cel.height as i32 {
        for x in 0..cel.width as i32 {
            if cel.pixels[(y * cel.width as i32 + x) as usize] != 255 {
                min_x = min_x.min(x);
                min_y = min_y.min(y);
                max_x = max_x.max(x);
                max_y = max_y.max(y);
            }
        }
    }
    if max_x < 0 {
        return placeholder_image(24, 48);
    }
    let w = (max_x - min_x + 1) as usize;
    let h = (max_y - min_y + 1) as usize;
    let mut rgba = Vec::with_capacity(w * h * 4);
    for y in min_y..=max_y {
        for x in min_x..=max_x {
            let idx = cel.pixels[(y * cel.width as i32 + x) as usize];
            let c = &realized[idx as usize];
            rgba.extend_from_slice(&[c.r, c.g, c.b, 255]);
        }
    }
    egui::ColorImage::from_rgba_unmultiplied([w, h], &rgba)
}

fn placeholder_image(w: usize, h: usize) -> egui::ColorImage {
    egui::ColorImage::from_rgba_unmultiplied(
        [w, h],
        &vec![64u8, 64, 64, 255]
            .into_iter()
            .cycle()
            .take(w * h * 4)
            .collect::<Vec<u8>>(),
    )
}
