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

// ---- the BLTd gap-dialog gates (round 108, GUI-7..GUI-11): the five
// record-faithful surfaces' chrome rects, labels, kinds and origins are
// census-derived (place law + origin law), locked here against the
// decoded records so they cannot drift.

use hwh_host::editor_ui as chrome;

/// The chrome-layer placed rows for a record: (label, x, y, w, h, kind)
/// through [`bltd_ui::place`] + the surface's origin law, skipping the
/// no-control kinds (17 / the 4..11 skip stub).
fn chrome_rows(
    tpl: &bltd::Bltd,
    origin: (i32, i32, u32, u32),
) -> Vec<(String, i32, i32, u32, u32, u16)> {
    let mut rows = Vec::new();
    for item in &tpl.items {
        if matches!(item.kind, 17 | 4..=11) {
            continue;
        }
        let p = bltd_ui::place(item);
        rows.push((
            item.label.clone(),
            origin.0 + p.x,
            origin.1 + p.y,
            p.w,
            p.h,
            item.kind,
        ));
    }
    rows
}

fn chrome_buttons(rows: &[(String, i32, i32, u32, u32, u16)]) -> Vec<(String, i32, i32, u32, u32)> {
    rows.iter()
        .filter(|(.., kind)| *kind == 12)
        .map(|(l, x, y, w, h, _)| (l.clone(), *x, *y, *w, *h))
        .collect()
}

/// The chrome's button-row constants must equal the record's kind-12
/// controls through the placement + origin laws — compared
/// order-insensitively by (x, y): the record's item order (author ids)
/// and the chrome's draw order (Cancel before OK, the captured dialogs'
/// z convention) need not agree.
fn assert_button_law(
    tpl: &bltd::Bltd,
    origin: (i32, i32, u32, u32),
    consts: &[(&str, i32, i32, u32, u32)],
    what: &str,
) {
    let mut want: Vec<(String, i32, i32, u32, u32)> = consts
        .iter()
        .map(|(l, x, y, w, h)| ((*l).to_string(), *x, *y, *w, *h))
        .collect();
    let mut got = chrome_buttons(&chrome_rows(tpl, origin));
    let key = |b: &(String, i32, i32, u32, u32)| (b.1, b.2);
    want.sort_by_key(key);
    got.sort_by_key(key);
    assert_eq!(got, want, "{what}: chrome button row vs the record's kind-12 controls");
}

#[test]
fn alert_family_panels_match_their_records_130_131_207_211() {
    let tpls = all_templates(&repo_root());
    let by_id = |id: i16| tpls.iter().find(|(rid, _)| *rid == id).unwrap();

    // 130/211: the "Click OK please." pair — absolute origins, the
    // message statics + lone OK through the placement law.
    let (_, t130) = by_id(130);
    let origin130 = chrome::bltd_dialog_origin(130).unwrap();
    assert_eq!(origin130, chrome::DLG_ALERT130_PANEL);
    assert_button_law(t130, origin130, &chrome::DLG_ALERT130_BUTTONS, "130");
    let (_, t211) = by_id(211);
    let origin211 = chrome::bltd_dialog_origin(211).unwrap();
    assert_eq!(origin211, chrome::DLG_ALERT211_PANEL);
    assert_button_law(t211, origin211, &chrome::DLG_ALERT211_BUTTONS, "211");

    // The message statics, labels verbatim (record rect through place).
    for (id, tpl, (text, mx, my, mw)) in [
        (130i16, t130, chrome::DLG_ALERT130_MESSAGE),
        (211, t211, chrome::DLG_ALERT211_MESSAGE),
    ] {
        let stat = tpl
            .items
            .iter()
            .find(|i| i.kind == 22)
            .expect("the alert's message static");
        assert_eq!(stat.label, text, "BLTd {id}: the record's message verbatim");
        let p = bltd_ui::place(stat);
        let origin = chrome::bltd_dialog_origin(id).unwrap();
        assert_eq!(
            (origin.0 + p.x, origin.1 + p.y, p.w as i32),
            (mx, my, mw),
            "BLTd {id}: the message static's placed rect"
        );
    }

    // 131: the save guard — three kind-12 buttons, Don't Save verbatim
    // with the record's U+2019 apostrophe.
    let (_, t131) = by_id(131);
    let origin131 = chrome::bltd_dialog_origin(131).unwrap();
    assert_eq!(origin131, chrome::DLG_GUARD_PANEL);
    assert_button_law(t131, origin131, &chrome::DLG_GUARD_BUTTONS, "131");
    let save = t131.items.iter().find(|i| i.label == "Save").unwrap();
    let cancel = t131.items.iter().find(|i| i.label == "Cancel").unwrap();
    let dont = t131
        .items
        .iter()
        .find(|i| i.label == "Don\u{2019}t Save")
        .expect("the record's Don't Save label verbatim");
    for (item, style) in [(save, 0x000e), (cancel, 0x0c04), (dont, 0x0004)] {
        assert_eq!(item.kind, 12);
        assert_eq!(item.style, style, "the authored style word of {:?}", item.label);
    }
    // THE AUDIT'S RING LAW: Don't Save carries the corpus's lone exact
    // 0x0004 (the default marker); the chrome rings exactly it (131 has
    // no OK, so the capture law's OK-ring doesn't apply here).
    let styles: Vec<u16> = t131.items.iter().filter(|i| i.kind == 12).map(|i| i.style).collect();
    assert_eq!(styles.iter().filter(|&&s| s == 0x0004).count(), 1);
    assert!(chrome::is_default_button("Don\u{2019}t Save"));
    assert!(!chrome::is_default_button("Save"));
    assert!(!chrome::is_default_button("Cancel"));
    let guard_static = t131.items.iter().find(|i| i.kind == 22).unwrap();
    assert_eq!(
        guard_static.label,
        "Save changes to this document before closing?"
    );

    // 207: the runtime-filled message box — centered origin (the
    // size-only law), OK-only, the static authored EMPTY (the state's
    // alert_message fills it).
    let (_, t207) = by_id(207);
    let origin207 = chrome::bltd_dialog_origin(207).unwrap();
    assert_eq!(origin207, chrome::DLG_MSGBOX207_PANEL);
    assert_button_law(t207, origin207, &chrome::DLG_MSGBOX207_BUTTONS, "207");
    let stat = t207.items.iter().find(|i| i.kind == 22).unwrap();
    assert_eq!(stat.label, "", "207's static is the runtime-filled one");
    assert_eq!(chrome::alert_message(207, "runtime text"), "runtime text");
    assert_eq!(chrome::alert_message(130, "ignored"), "Click OK please.");
}

#[test]
fn name_prompt_surface_matches_record_202() {
    let tpls = all_templates(&repo_root());
    let (_, t202) = tpls.iter().find(|(rid, _)| *rid == 202).unwrap();
    let origin = chrome::bltd_dialog_origin(202).unwrap();
    // The window: 224×292, size-only → the centered origin.
    assert_eq!(origin, (208, 81, 224, 292));
    assert_button_law(t202, origin, &chrome::DLG_NAMEPROMPT_BUTTONS, "202");

    // The record's non-button rows: the kind-22 "name" static and the
    // kind-18 edit well at their placed rects.
    let rows = chrome_rows(t202, origin);
    let stat = rows.iter().find(|r| r.5 == 22).expect("the kind-22 static");
    assert_eq!((stat.0.as_str(), stat.1, stat.2, stat.3, stat.4), ("name", 245, 144, 168, 19));
    assert_eq!(
        chrome::DLG_NAMEPROMPT_LABEL,
        ("name", stat.1, stat.2),
        "the chrome label pen = the static's placed origin"
    );
    let well = rows.iter().find(|r| r.5 == 18).expect("the kind-18 edit well");
    assert_eq!((well.1, well.2, well.3, well.4), (242, 164, 161, 145));
    assert_eq!(chrome::DLG_NAMEPROMPT_EDIT, (242, 164, 161, 145));

    // THE CARRIER LAW: the kind-17 item's label names the backdrop cel —
    // "12" must exist in MAIN.RF at the record's window width.
    let carrier = t202.items.iter().find(|i| i.kind == 17).unwrap();
    assert_eq!(carrier.label, "12");
    let assets = Assets::open(&repo_root()).expect("open asset store");
    let cel = assets.im08("MAIN", 12).expect("carrier cel 12 exists");
    assert_eq!(cel.width, 224, "cel 12 fills the record's window width");
}

#[test]
fn voice_picker_surface_matches_record_205_and_the_vox_table() {
    let tpls = all_templates(&repo_root());
    let (_, t205) = tpls.iter().find(|(rid, _)| *rid == 205).unwrap();

    // The window AND carrier equal the Character Profile's (204): the
    // picker renders at the profile's capture-derived dest over cel 13.
    let origin = chrome::bltd_dialog_origin(205).unwrap();
    assert_eq!((origin.0, origin.1), chrome::DLG_VOICE_ORIGIN);
    assert_eq!((origin.2, origin.3), (614, 175));
    let (_, t204) = tpls.iter().find(|(rid, _)| *rid == 204).unwrap();
    assert_eq!(t205.rect, t204.rect, "205 shares the profile's window");
    assert_eq!(
        t205.items.iter().find(|i| i.kind == 17).unwrap().label,
        t204.items.iter().find(|i| i.kind == 17).unwrap().label,
        "205 shares the profile's cel-13 carrier"
    );

    // The kind-26 "Voice" well at its placed rect, value 58 (the
    // corpus's only nonzero create param — the round-46 law).
    let rows = chrome_rows(t205, origin);
    let well = rows.iter().find(|r| r.5 == 26).expect("the kind-26 picker well");
    assert_eq!(well.0, "Voice");
    assert_eq!((well.1, well.2, well.3, well.4), (220, 336, 236, 20));
    assert_eq!(chrome::DLG_VOICE_WELL, (220, 336, 236, 20));
    assert_eq!(chrome::DLG_VOICE_LABEL_PEN, (220, 324));
    assert_eq!(chrome::DLG_VOICE_LABEL, "Voice");
    let (_, t205raw) = by_id_raw(&tpls, 205);
    let voice_item = t205raw.items.iter().find(|i| i.label == "Voice").unwrap();
    assert_eq!((voice_item.kind, voice_item.value), (26, 58));

    assert_button_law(t205, origin, &chrome::DLG_VOICE_BUTTONS, "205");

    // THE PICKER'S DATA: the 26-entry VOX table — the vt rows the
    // chrome's popup shows.
    let assets = Assets::open(&repo_root()).expect("open asset store");
    let rf = assets.rf("MAIN").expect("open MAIN.RF");
    let voices = hwh_assets::tables::voices(&rf).expect("decode VOX");
    assert_eq!(voices.len(), 26, "the 26-entry vt table");
    assert_eq!(voices.iter().map(|v| v.id).max(), Some(25), "voice types are 0..=25");
    assert!(assets.im08("MAIN", 13).is_some(), "carrier cel 13 exists");
}

fn by_id_raw(tpls: &[(i16, bltd::Bltd)], id: i16) -> (i16, &bltd::Bltd) {
    let (rid, tpl) = tpls.iter().find(|(rid, _)| *rid == id).unwrap();
    (*rid, tpl)
}

#[test]
fn art_panels_match_records_200_206_and_cel_21() {
    let tpls = all_templates(&repo_root());

    // 200: ONE item — the kind-17 carrier "21", no controls at all.
    let (id200, t200) = by_id_raw(&tpls, 200);
    assert_eq!(id200, 200);
    assert_eq!(t200.items.len(), 1);
    let carrier = &t200.items[0];
    assert_eq!((carrier.kind, carrier.label.as_str(), carrier.value), (17, "21", 0));
    let origin200 = chrome::bltd_dialog_origin(200).unwrap();
    assert_eq!(origin200, chrome::DLG_ART200_PANEL);
    assert_eq!((origin200.2, origin200.3), (386, 352), "the record window");
    assert!(chrome_rows(t200, origin200).is_empty(), "no controls");

    // 206: the same carrier + one OK at the record-placed rect.
    let (_, t206) = by_id_raw(&tpls, 206);
    assert_eq!(
        t206.items.iter().find(|i| i.kind == 17).unwrap().label,
        "21"
    );
    let origin206 = chrome::bltd_dialog_origin(206).unwrap();
    assert_eq!(origin206, chrome::DLG_ART206_PANEL);
    assert_eq!((origin206.2, origin206.3), (588, 433), "the record window");
    assert_button_law(t206, origin206, &chrome::DLG_ART206_BUTTONS, "206");

    // THE CARRIER READING, bytes-locked: cel 21 exists in MAIN.RF (the
    // Hollywood High splash panel). The record names the art but
    // carries NO placement law for it inside the window — the fit law
    // (downscale to fill 200, 1:1 centered in 206) is the facade's own
    // reuse, documented as [INFERENCE] in the drawer.
    let assets = Assets::open(&repo_root()).expect("open asset store");
    let cel = assets.im08("MAIN", 21).expect("carrier cel 21 exists");
    assert_eq!((cel.width, cel.height), (402, 368), "the splash art's own pixels");
}

#[test]
fn hit_test_routes_the_gap_dialog_surfaces() {
    use hwh_host::editor_ui::{Dialog, EditorHit, EditorState};

    // A fresh state with one field overridden (the gate mutates `dialog`
    // per case below; clippy's field_reassign_with_default is met by the
    // #[allow] — the alternative inits would repeat the struct 12×).
    fn state_with(dialog: Dialog) -> EditorState<'static> {
        EditorState {
            dialog,
            ..Default::default()
        }
    }

    // The save guard: each of the three buttons routes.
    let state = state_with(Dialog::Alert(131));
    assert_eq!(chrome::hit_test(450 + 40, 164 + 10, &state), EditorHit::DialogSave);
    assert_eq!(chrome::hit_test(374 + 30, 164 + 10, &state), EditorHit::DialogCancel);
    assert_eq!(chrome::hit_test(242 + 40, 164 + 10, &state), EditorHit::DialogDontSave);
    // The alert OKs.
    assert_eq!(
        chrome::hit_test(362 + 40, 169 + 10, &state_with(Dialog::Alert(130))),
        EditorHit::DialogOk
    );
    assert_eq!(
        chrome::hit_test(362 + 40, 189 + 10, &state_with(Dialog::Alert(211))),
        EditorHit::DialogOk
    );
    assert_eq!(
        chrome::hit_test(406 + 30, 248 + 10, &state_with(Dialog::Alert(207))),
        EditorHit::DialogOk
    );
    // The name prompt.
    let state = state_with(Dialog::NamePrompt);
    assert_eq!(chrome::hit_test(335 + 30, 325 + 10, &state), EditorHit::DialogOk);
    assert_eq!(chrome::hit_test(242 + 30, 325 + 10, &state), EditorHit::DialogCancel);
    // The voice picker: buttons + the kind-26 well.
    let state = state_with(Dialog::VoicePicker);
    assert_eq!(chrome::hit_test(506 + 30, 388 + 10, &state), EditorHit::DialogOk);
    assert_eq!(chrome::hit_test(502 + 30, 341 + 10, &state), EditorHit::DialogCancel);
    assert_eq!(chrome::hit_test(300, 340, &state), EditorHit::DialogVoiceWell);
    // The splash panels: 206's lone OK; 200 swallows everything.
    assert_eq!(
        chrome::hit_test(495 + 30, 405 + 8, &state_with(Dialog::ArtPanel(206))),
        EditorHit::DialogOk
    );
    assert_eq!(chrome::hit_test(320, 200, &state_with(Dialog::ArtPanel(200))), EditorHit::None);
    // The dialogs own the stage: a sidebar point under an open alert
    // must NOT reach the sidebar buttons.
    assert_eq!(chrome::hit_test(545, 190, &state_with(Dialog::Alert(131))), EditorHit::None);
}

#[test]
fn bltd_dialog_origin_law_places_each_surface() {
    // The absolute records draw at their own window rects.
    assert_eq!(chrome::bltd_dialog_origin(130).unwrap(), (62, 93, 388, 104));
    assert_eq!(chrome::bltd_dialog_origin(211).unwrap(), (62, 93, 388, 124));
    assert_eq!(chrome::bltd_dialog_origin(131).unwrap(), (220, 90, 315, 100));
    // The size-only records center on the 640×455 canvas (the bltd_ui
    // example law).
    assert_eq!(chrome::bltd_dialog_origin(207).unwrap(), (132, 160, 376, 135));
    assert_eq!(chrome::bltd_dialog_origin(202).unwrap(), (208, 81, 224, 292));
    assert_eq!(chrome::bltd_dialog_origin(200).unwrap(), (127, 51, 386, 352));
    assert_eq!(chrome::bltd_dialog_origin(206).unwrap(), (26, 11, 588, 433));
    // 205 pins to the profile's capture-derived dest (same window, same
    // carrier art).
    assert_eq!(chrome::bltd_dialog_origin(205).unwrap(), (12, 274, 614, 175));
    // Unknown ids have no surface.
    assert!(chrome::bltd_dialog_origin(204).is_none());
    assert!(chrome::bltd_dialog_origin(1).is_none());
}
