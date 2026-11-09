//! bltd_ui gates (round 47): the placement law over the whole 67-item
//! corpus — every control at (left+4, top+4) sized (right−left,
//! bottom−top); the kind/value census through the placed view; and a
//! draw smoke over the alert + profile + title dialogs.

mod common;
use common::repo_root;
use hwh_assets::{bltd, Assets};
use hwh_host::bltd_ui::{self, PlacedControl};
use hwh_host::Framebuffer;

fn all_templates(root: &std::path::Path) -> Vec<(i16, bltd::Bltd)> {
    let assets = Assets::open(root).expect("open asset store");
    let rf = assets.rf("MAIN").expect("open MAIN.RF");
    rf.resources
        .iter()
        .filter(|r| r.type_code == "BLTd")
        .filter_map(|r| {
            let d = rf.data_of(r)?;
            Some((r.id, bltd::decode(&d).expect("decode")))
        })
        .collect()
}

#[test]
fn placement_law_holds_over_the_whole_corpus() {
    let tpls = all_templates(&repo_root());
    assert_eq!(tpls.len(), 14);
    let mut items = 0usize;
    for (_, tpl) in &tpls {
        for item in &tpl.items {
            let p = bltd_ui::place(item);
            // THE LAW (round 46 builder @0x5f7bd): +4 inset, rect diffs.
            let [top, left, bottom, right] = item.rect;
            assert_eq!(
                p,
                PlacedControl {
                    x: left as i32 + 4,
                    y: top as i32 + 4,
                    w: (right - left) as u32,
                    h: (bottom - top) as u32,
                    kind: item.kind,
                    value: item.value,
                },
                "item {:?}",
                item.label
            );
            items += 1;
        }
    }
    assert_eq!(items, 67, "corpus census");
}

#[test]
fn kinds_and_values_flow_through_placement() {
    let tpls = all_templates(&repo_root());
    let by_id = |id: i16| tpls.iter().find(|(rid, _)| *rid == id).unwrap();
    // 205's "Voice" picker is the corpus's only nonzero value.
    let (_, t205) = by_id(205);
    let voice = t205.items.iter().find(|i| i.label == "Voice").unwrap();
    let placed = bltd_ui::place(voice);
    assert_eq!((placed.kind, placed.value), (26, 58));
    // 204's 12 items: 9 drawn controls + kind-17 (no control) counts.
    let (_, t204) = by_id(204);
    assert_eq!(t204.items.len(), 12);
    let drawn = t204
        .items
        .iter()
        .filter(|i| !matches!(i.kind, 17 | 4..=11))
        .count();
    assert_eq!(drawn, 11, "one kind-17 sub-object item, 11 controls");
}

#[test]
fn draw_smoke_renders_controls_on_the_panel() {
    let root = repo_root();
    let _assets = Assets::open(&root).expect("assets");
    let atlas = hwh_assets::GlyphAtlas::decode(
        &std::fs::read(root.join("golden/macos9/sessions/original-bioclass/font/font-comicsans-10px.bin"))
            .unwrap(),
    )
    .unwrap();
    let tpls = all_templates(&root);
    for (id, _origin) in [(130i16, (62i32, 93i32)), (204, (13, 220)), (208, (70, 195))] {
        let (_, tpl) = tpls.iter().find(|(rid, _)| *rid == id).unwrap();
        let mut fb = Framebuffer::sized(640, 455);
        fb.plane_mut().fill(bltd_ui::BG);
        let drawn = bltd_ui::draw_dialog(&mut fb, &atlas, tpl, (0, 0));
        assert!(drawn > 0, "BLTd {id}: controls drawn");
        // Ink must exist on the panel interior (frame + label glyphs).
        let ink = fb
            .plane()
            .iter()
            .filter(|&&v| v == bltd_ui::INK)
            .count();
        assert!(ink > 0, "BLTd {id}: ink pixels");
        // Every drawn control's placed rect must contain at least one
        // frame-or-ink pixel (the control really landed there).
        for item in &tpl.items {
            if matches!(item.kind, 17 | 4..=11) {
                continue;
            }
            let p = bltd_ui::place(item);
            let (dx, dy, _, _) = bltd_ui::dialog_rect(tpl);
            let (x, y) = (dx + p.x, dy + p.y);
            let mut hit = false;
            for yy in y..y.saturating_add(p.h as i32) {
                for xx in x..x.saturating_add(p.w as i32) {
                    if let Some(v) = fb.index(xx, yy) {
                        if v != bltd_ui::BG {
                            hit = true;
                        }
                    }
                }
            }
            assert!(hit, "BLTd {id}: control {:?} drew nothing", item.label);
        }
    }
}

// ---- dialog-audit gate (round 107): the port's chrome dropdown lists
// must equal the record-decoded option sets, so they cannot drift.

#[test]
fn titles_duration_menu_matches_the_decoded_record_208_menu() {
    let tpls = all_templates(&repo_root());
    let (_, t208) = tpls.iter().find(|(rid, _)| *rid == 208).unwrap();
    let item = t208
        .items
        .iter()
        .find(|i| i.label.contains("Title on screen"))
        .expect("record 208 carries the duration menu");
    let mut parts = item.label.split('\\');
    let prefix = parts.next().unwrap();
    assert_eq!(prefix, "Title on screen");
    let options: Vec<&str> = parts.collect();
    assert_eq!(
        options,
        [
            "2 Seconds",
            "4 Seconds",
            "6 Seconds",
            "8 Seconds",
            "10 Seconds"
        ],
        "record 208's authored duration menu"
    );
    assert_eq!(
        hwh_host::editor_ui::TITLE_DURATIONS, options.as_slice(),
        "the port's dropdown must be the record's menu verbatim"
    );
    // The golden capture (editor-05) shows "4 Seconds" selected.
    assert_eq!(
        hwh_host::editor_ui::TITLE_DURATIONS[hwh_host::editor_ui::TITLE_DURATION_DEFAULT],
        "4 Seconds"
    );
}
