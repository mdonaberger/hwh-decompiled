//! THE IMPORT LAW (ticket items 1+5): the line-unit split, the Para
//! classification (Speak / Direction / Title) on demo's known stream, the
//! title field, the staged-cast state (op-8 openers AND op-18 shots), and
//! the voice table.

mod common;

use common::{repo_root, shipped_plays};
use hwh_editor::doc::decode_title_display;
use hwh_editor::{ParaKind, PlayDoc};

fn parse(path: &std::path::Path) -> hwh_hhi::Play {
    let bytes = std::fs::read(path).expect("read play");
    hwh_hhi::Play::parse(&bytes).expect("parse play")
}

#[test]
fn demo_classification_known_stream() {
    let play = parse(&repo_root().join("demo.hhi"));
    let doc = PlayDoc::from_play(&play);

    // THE TITLE: the op-9 `<< 9 4 \rFriends\sForever?\0 0 >>` — decoded,
    // control prefix stripped.
    assert_eq!(doc.title, "Friends Forever?");
    assert_eq!(doc.version, 110);

    // THE HEAD LINE: [op-18 shot, op-5 bed, op-9 title] + the opening
    // narration — a Direction (narrator slot 0) carrying the title op.
    let head = &doc.script[0];
    assert_eq!(head.kind, ParaKind::Direction);
    assert_eq!(head.speaker_slot, 0);
    assert!(
        head.text.starts_with("Gary's parents just left for the evening"),
        "head text: {:?}",
        head.text
    );
    assert_eq!(head.commands().count(), 3, "head line carries 18/5/9");

    // THE FIRST SPEAK: `<< 7 6 >><< 5 804 >>Hello, is this Lilly?  This is Gary.`
    let speak = doc
        .script
        .iter()
        .find(|p| p.kind == ParaKind::Speak)
        .expect("demo speaks");
    assert_eq!(speak.speaker_slot, 6);
    assert_eq!(speak.text, "Hello, is this Lilly?  This is Gary.");

    // THE OP-17 RIDER: "Could you hold on for a << 17 minute\s\0 menete\0 >>
    // Gary, …" — the surface splices at its stream position.
    let replaced = doc
        .script
        .iter()
        .find(|p| p.commands().any(|c| c.op == 17))
        .expect("the word-replacement line");
    assert_eq!(replaced.kind, ParaKind::Speak);
    assert_eq!(replaced.speaker_slot, 2);
    assert!(
        replaced.text.contains("hold on for a minute"),
        "op-17 surface spliced: {:?}",
        replaced.text
    );

    // CENSUS: every demo para is classified, speakers match the cast slots.
    let speaks: Vec<_> = doc
        .script
        .iter()
        .filter(|p| p.kind == ParaKind::Speak)
        .collect();
    assert!(!speaks.is_empty());
    for p in &speaks {
        assert!(
            doc.chars.iter().any(|c| c.slot == i32::from(p.speaker_slot)),
            "speak slot {} has no Char row",
            p.speaker_slot
        );
    }

    // THE STAGE STATE: demo's last shot is the scene-20 stage
    // (`<< 18 20 … >>`) with Matt walked in via 15/3 — the doc's current
    // cast carries the post-move position.
    assert_eq!(doc.scene_row, 20);
    assert!(!doc.row_space, "demo is op-18 scene-space");
    let gary = doc.cast.iter().find(|m| m.slot == 6).expect("Gary staged");
    assert_eq!(gary.name, "Gary");
    assert_eq!(gary.voice_type, 7);
    // Scene 20 stages only slot 6; Matt (3) materializes by walk —
    // actor_mut's create law. The doc tracks only STAGED records + moves:
    // a slot never staged nor moved by op-3 is not in the cast.
    let matt = doc.cast.iter().find(|m| m.slot == 3);
    if let Some(m) = matt {
        // Matt's op-15/op-3 walk lands at his op-3 target.
        assert_eq!((m.x, m.y), (247, 9), "the walk-in's op-3 target");
    }
}

/// The op-8 play-opener band (the v100 user plays): ROW space, opener
/// title, three-field records.
#[test]
fn opener_band_row_space_and_titles() {
    for (name, path) in shipped_plays() {
        let play = parse(&path);
        if play.header.version != 100 {
            continue;
        }
        let doc = PlayDoc::from_play(&play);
        assert!(doc.row_space, "{}: v100 plays open with op-8 (row space)", name);
        assert!(!doc.title.is_empty(), "{}: the opener carries a title", name);
        // The backdrop cel is row×10 — NEVER the op-18 +24 law.
        assert_eq!(
            doc.stage_backdrop_cel(),
            Some((doc.scene_row as u32) * 10),
            "{}: opener row×10",
            name
        );
    }
    // philned: the named opener row (its spaceship backdrop cel 110).
    let philned = parse(&repo_root().join("example hhi/philned.hhi"));
    let doc = PlayDoc::from_play(&philned);
    assert_eq!(doc.scene_row, 11, "philned row 11");
    assert_eq!(doc.stage_backdrop_cel(), Some(110));
    // jjfood: the cafeteria row 17 → cel 170 (placement.rs law note).
    let jjfood = parse(&repo_root().join("example hhi/jjfood.hhi"));
    let doc = PlayDoc::from_play(&jjfood);
    assert_eq!(doc.stage_backdrop_cel(), Some(170));
}

/// The op-18 scene space: demo scene 14 → cel 380; scene 68 → None.
#[test]
fn scene_space_backdrop_law() {
    let play = parse(&repo_root().join("demo.hhi"));
    let mut doc = PlayDoc::from_play(&play);
    // Demo's LAST shot stages scene 20 (cel 440); re-set to 14 (cel 380)
    // then the no-backdrop scene 68.
    assert_eq!(doc.stage_backdrop_cel(), Some(440), "demo final shot: scene 20");
    doc.set_scene_row(14).expect("valid scene");
    assert_eq!(doc.stage_backdrop_cel(), Some(380), "scene 14 → 380");
    doc.set_scene_row(68).expect("valid scene");
    assert_eq!(doc.stage_backdrop_cel(), None, "scene 68 = no backdrop");
}

/// The voice table (rounds 40-41): the demo cast's voiceTypes resolve
/// through MAIN.RF's VOX table (1-based) to the game's own display names.
#[test]
fn vox_picker_names() {
    use hwh_editor::voice;
    let root = common::repo_root();
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("MAIN.RF");
    let vox = hwh_assets::tables::voices(&rf).expect("VOX decodes");
    assert_eq!(vox.len(), 26, "the shipped table");
    assert_eq!(voice::vox_name(2, &vox), Some("female 2")); // the Narrator
    assert_eq!(voice::vox_name(7, &vox), Some("mellow male")); // Gary
    assert_eq!(voice::vox_name(11, &vox), Some("quivering")); // Lilly
    assert_eq!(voice::vox_name(5, &vox), Some("male")); // Matt
    assert_eq!(voice::vox_name(18, &vox), Some("melodic 1")); // Dr X
    assert_eq!(voice::vox_name(26, &vox), Some("weird 4"), "Baby — the domain top");
    assert_eq!(voice::vox_name(27, &vox), None, "out of domain");
    assert_eq!(voice::vox_name(0, &vox), None, "vt is 1-based — 0 is out");
}

/// The EDIT paths reflect in export (the doc is the source of truth) while
/// untouched lines replay byte-exact: move a member + retitle demo, then
/// verify the restage op carries the new values and the parse re-imports
/// them.
#[test]
fn edits_reflect_in_export() {
    let play = parse(&repo_root().join("demo.hhi"));
    let mut doc = PlayDoc::from_play(&play);

    // Move Gary to a new spot; export; re-import; the move survives.
    doc.move_member(6, 100, 50).expect("valid move");
    let out = doc.serialize();
    let re = hwh_hhi::Play::parse(&out).expect("edited export parses");
    let doc2 = PlayDoc::from_play(&re);
    let gary = doc2.cast.iter().find(|m| m.slot == 6).expect("Gary");
    assert_eq!((gary.x, gary.y), (100, 50), "the edit landed in the stream");

    // The inserted/edited op-3 carries the corpus op-3 form — the writer's
    // `%hd` plain decimals (HHI_FORMAT.md op-3 serializer law).
    let raw = String::from_utf8_lossy(
        &doc2
            .script
            .iter()
            .flat_map(|p| p.commands())
            .find(|c| c.op == 3 && c.args.first().map(|a| a.as_str()) == Some("6"))
            .expect("the position op-3")
            .raw,
    )
    .to_string();
    assert_eq!(raw, "<< 3 6 100 50 >>", "the op-3 corpus form");

    // Retitle.
    let mut doc3 = PlayDoc::from_play(&play);
    doc3.set_title("New Title Here").expect("valid title");
    let re3 = hwh_hhi::Play::parse(&doc3.serialize()).expect("retitled export parses");
    assert_eq!(PlayDoc::from_play(&re3).title, "New Title Here");

    // Script edits: rewrite a Speak line's text.
    let mut doc4 = PlayDoc::from_play(&play);
    let idx = doc4
        .script
        .iter()
        .position(|p| p.kind == ParaKind::Speak && p.speaker_slot == 6)
        .expect("first Gary speak");
    doc4.script[idx].set_text("Hello, Lilly.").expect("valid text");
    let re4 = hwh_hhi::Play::parse(&doc4.serialize()).expect("edited script parses");
    let doc5 = PlayDoc::from_play(&re4);
    assert_eq!(
        doc5.script[idx].text, "Hello, Lilly.",
        "the script edit landed"
    );
}

/// A blank doc exports a parseable v100 play and re-imports its own state.
#[test]
fn blank_doc_export_parses() {    let mut doc = PlayDoc::new();
    doc.title = String::new();
    doc.cast.push(hwh_editor::CastMember {
        slot: 4,
        design: 0,
        name: "Jenny".into(),
        x: 120,
        y: 40,
        z: 0,
        pose: 0,
        mood: 0,
        facing: 0,
        voice_type: 23,
    });
    doc.script
        .push(hwh_editor::Para::new(hwh_editor::ParaKind::Direction, 0));
    doc.script[0].set_text("A blank play.").expect("valid text");
    let bytes = doc.serialize();
    let re = hwh_hhi::Play::parse(&bytes).expect("blank export parses");
    let doc2 = PlayDoc::from_play(&re);
    assert_eq!(doc2.version, 100);
    assert_eq!(doc2.script[0].text, "A blank play.");
    assert_eq!(doc2.cast[0].name, "Jenny");
    assert_eq!(doc2.cast[0].voice_type, 23);
}

/// THE DRAG-OVERRIDE LAW (the GUI repro): on an imported opener play whose
/// stream moves a slot with op-3s after the restage, move_member must
/// rewrite the LAST such op-3 — the replay's final position — not the
/// restage record the op-3s override. hippie: slot 1 staged by the opener,
/// then moved by the stream.
#[test]
fn drag_overrides_post_restage_op3_chain() {
    let bytes = std::fs::read(repo_root().join("example hhi/hippie.hhi")).expect("read hippie");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse hippie");
    let mut doc = PlayDoc::from_play(&play);
    assert!(doc.row_space, "hippie is an opener play");

    // The pre-move doc state (whatever the stream produced) — the point is
    // the POST-move replay state.
    let before = doc.cast.iter().find(|m| m.slot == 1).map(|m| (m.x, m.y));
    doc.move_member(1, 300, 60).expect("valid move");
    let out = doc.serialize();
    let re = hwh_hhi::Play::parse(&out).expect("dragged export parses");
    let doc2 = PlayDoc::from_play(&re);
    let after = doc2.cast.iter().find(|m| m.slot == 1).map(|m| (m.x, m.y));
    assert_eq!(after, Some((300, 60)), "the drag survives the op-3 chain (before: {before:?})");
    assert_ne!(before, after, "the move actually changed something");
}

/// THE UI-AUTHORED LINES (the GUI repro): a new play built entirely in the
/// UI — Speak + Title paras — must re-import with speaker + title intact
/// (Para::new seeds the op-7 / op-9; set_text carries the \r\n break).
#[test]
fn ui_authored_lines_reimport_bound() {
    let mut doc = PlayDoc::new();
    doc.set_scene_row(19).expect("valid scene");
    doc.set_title("My Play").expect("valid title");
    doc.cast.push(hwh_editor::CastMember {
        slot: 1, design: 0, name: "Gus".into(),
        x: 120, y: 40, z: 0, pose: 0, mood: 0, facing: 0, voice_type: 8,
    });
    doc.cast.push(hwh_editor::CastMember {
        slot: 2, design: 0, name: "Lilly".into(),
        x: 200, y: 40, z: 0, pose: 0, mood: 0, facing: 0, voice_type: 11,
    });
    let mut speak = hwh_editor::Para::new(hwh_editor::ParaKind::Speak, 1);
    speak.set_text("Hello, Hollywood.").expect("valid text");
    doc.script.push(speak);
    let mut title = hwh_editor::Para::new(hwh_editor::ParaKind::Title, 0);
    title.set_text("The End").expect("valid title text");
    doc.script.push(title);

    let bytes = doc.serialize();
    let re = hwh_hhi::Play::parse(&bytes).expect("UI-authored export parses");
    let doc2 = PlayDoc::from_play(&re);
    let speak2 = doc2
        .script
        .iter()
        .find(|p| p.kind == hwh_editor::ParaKind::Speak)
        .expect("the speak line survives");
    assert_eq!(speak2.speaker_slot, 1, "the op-7 seeded by Para::new");
    assert_eq!(speak2.text, "Hello, Hollywood.");
    assert_eq!(doc2.title, "My Play");
    // THE TITLE RIDER LAW: an op-9 never opens its own line (the corpus
    // walk binds a title to its LINE's completion — bioclass T1), so a UI
    // title card placed after a speak line re-imports as a RIDER on that
    // line, its text living in the op-9 token. The pane finds it via
    // commands(). A standalone title (no preceding speak) stays its own
    // Title para.
    let rider = doc2
        .script
        .iter()
        .find(|p| p.commands().any(|c| c.op == 9 && c.args.get(1).map(|raw| decode_title_display(raw)).as_deref() == Some("The End")))
        .expect("the op-9 card survives as a line rider");
    assert!(
        rider.kind == hwh_editor::ParaKind::Speak || rider.kind == hwh_editor::ParaKind::Title,
        "the rider rides a line"
    );
    assert_eq!(doc2.title, "My Play", "the opener token is the doc title");
    // Two staged members → the corpus opener shape; both re-stage.
    assert_eq!(doc2.cast.len(), 2);
}

/// THE POISON LAW (round-50 ledger row; hwh-hhi writer.rs `KEYWORDS` +
/// `validate_display_text`): display text rejects backslash (UNREPRESENTABLE
/// — the parser's `unescape` keeps `\X` verbatim), LF (record break), NUL
/// (terminator law), the `<<` command-scanner collision, and line-start
/// section keywords `Char:`/`Chunk:`/`Map:`. CR and space are escapable
/// (`\r`/`\s` — writer.rs `escape_token`) and pass. The mutators enforce it
/// at every editor entry.
#[test]
fn display_text_poison_rejections() {
    use hwh_editor::doc::validate_display_text;
    for bad in ["a\\b", "a\nb", "a\0b", "a << b", "Char: x", "Chunk: 0", "Map: fine"] {
        assert!(
            validate_display_text(bad).is_err(),
            "{bad:?} must be rejected (poison bytes / keywords)"
        );
    }
    for ok in ["Friends Forever?", "CR \r here", "spaced  out"] {
        assert!(validate_display_text(ok).is_ok(), "{ok:?} must pass");
    }
    // Enforced at the mutator entries, not just the free fn.
    let play = parse(&repo_root().join("demo.hhi"));
    let mut doc = PlayDoc::from_play(&play);
    let idx = doc
        .script
        .iter()
        .position(|p| p.kind == ParaKind::Speak)
        .expect("a speak line");
    assert!(doc.script[idx].set_text("bad << bytes").is_err());
    assert!(doc.set_title("bad\\title").is_err());
}

/// THE SERIALIZER LAW (round-51 CommandSpec swap; hwh-hhi writer.rs
/// `CommandSpec::render`): the fresh export's opener is the WRITER's
/// canonical bytes — `title_shot_records` covers every count (variadic; the
/// fixed-7 pin was falsified) — and `rebuild_command_raw` has NO fallback
/// arms: a shape violation surfaces as `Err`, never as silently
/// non-canonical bytes.
#[test]
fn fresh_opener_bytes_are_writer_canonical() {
    let mut doc = PlayDoc::new();
    doc.set_scene_row(19).expect("valid scene");
    doc.set_title("My Play").expect("valid title");
    doc.cast.push(hwh_editor::CastMember {
        slot: 1, design: 0, name: "Gus".into(),
        x: 120, y: 40, z: 0, pose: 0, mood: 0, facing: 0, voice_type: 8,
    });
    doc.cast.push(hwh_editor::CastMember {
        slot: 2, design: 0, name: "Lilly".into(),
        x: 200, y: 40, z: 0, pose: 0, mood: 0, facing: 0, voice_type: 11,
    });
    let out = doc.try_serialize().expect("encodable doc");

    // The embedded opener must equal the writer constructor's render
    // byte-for-byte (widths `<< %2d %2d %2d %s\0 %2d` + ` %2d %3d %3d`).
    let expected = hwh_hhi::writer::CommandSpec::title_shot_records(
        19,
        0,
        "My Play",
        &[
            hwh_hhi::writer::OpenerRecord::new(1, 120, 40),
            hwh_hhi::writer::OpenerRecord::new(2, 200, 40),
        ],
    )
    .render()
    .expect("canonical opener renders");
    assert!(
        out.windows(expected.len()).any(|w| w == &expected[..]),
        "fresh opener is not writer-canonical:\n  got      {:?}\n  expected {:?}",
        String::from_utf8_lossy(&out),
        String::from_utf8_lossy(&expected),
    );

    // No fallback arms: shape violations are Err (WriterError text).
    assert!(
        hwh_editor::doc::rebuild_command_raw(8, &["19".into(), "0".into()]).is_err(),
        "op-8 short shape must Err (needs 4 + 3k args)"
    );
    assert!(
        hwh_editor::doc::rebuild_command_raw(18, &["20".into(), "1".into(), "6".into()]).is_err(),
        "op-18 2+6k shape must Err"
    );
}
