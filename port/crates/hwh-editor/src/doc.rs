// law: the .hhi play format (HHI_FORMAT.md — round-trip fidelity is a
// DESIGNED property of the format, HHI_FORMAT.md:17) + the engine's
// classification surface (hwh-logic::dispatch::stage_direction_keys /
// para_speaker_voices — the walk's own line-unit split) + the staging laws
// (hwh-host::placement — op-18 six-field records, op-8 three-field opener
// records with ROW-space backdrops).
//
// THE DOCUMENT MODEL: `PlayDoc` is the editor's view of a play. The three
// contract types (PlayDoc / CastMember / Para) carry the fields the GUI
// builds against; the extra fidelity fields (chars / source / chunk_breaks /
// restage_para / title_para) carry the byte-image of what the doc model does
// NOT represent, so `from_play → to_play` reproduces the original file
// byte-exact (the round-trip law, tests/roundtrip.rs — all 5 shipped plays).
//
// LINE UNITS (the split law, identical to the walk's): an op-7 STARTS a
// line; an op-18/16 CLOSES the current line when blocking content
// (meaningful text, a title draw, or a stage op) precedes it; the commands
// before a chunk's first op-7 are the chunk-head line. Every line unit
// becomes exactly one `Para` in stream order — nothing is dropped, so
// export replays every byte.
//
// KIND CLASSIFICATION (ticket item 1):
//   Speak     — the line opens with op-7; speaker = the op-7's slot arg.
//   Title     — the line's meaningful content is a title draw (op-9, or an
//               op-8 opener carrying a title token) with no text after.
//   Direction — the narrator's line (no op-7): the chunk-head narration,
//               stage directions, and title-rider lines (a title op plus
//               meaningful text — the demo head line). Speaker slot 0 = the
//               Narrator (HHI_FORMAT.md §2: character 0 is always the
//               Narrator; the narrator voices directions —
//               dispatch::para_speaker_voices).
//
// TEXT LAW: `Para.text` is the DISPLAY text: the line's Text segments
// (lossy UTF-8) with op-17 word-replacement surfaces spliced at their
// positions and trailing CRLF/NUL paragraph separators stripped — the same
// surface `stage_direction_keys` builds. The raw bytes live in
// `Para.segs`; export replays THEM, so an unedited doc round-trips
// byte-exact. Edits go through [`Para::set_text`] / the doc mutators, which
// rewrite the affected raw spans.
//
// FRESH-BUILD LAW: `hwh-hhi` keeps record internals `pub(crate)` (the
// round-trip law's raw-span capture — not constructible outside), so every
// export path builds section TEXT and parses it through `Play::parse` — the
// byte law lives in the parser, never duplicated here.
#![allow(dead_code)]

use hwh_hhi::{Play, Section, Segment};

/// The classified kind of one script line.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ParaKind {
    /// Spoken by the cast member in `speaker_slot`.
    Speak,
    /// A narrator line: chunk-head narration, stage directions, title
    /// riders (speaker slot 0).
    Direction,
    /// A title-draw-only line (op-9 or an op-8 opener with a title token).
    /// The text also lands in [`PlayDoc::title`].
    Title,
}

/// One script line: a line unit of the chunk stream (see the module header
/// split law). `speaker_slot`, `text` and `kind` are the GUI surface;
/// `segs` is the byte-exact replay image.
#[derive(Debug, Clone)]
pub struct Para {
    /// The op-7 slot for [`ParaKind::Speak`]; 0 (the Narrator) for
    /// directions and titles.
    pub speaker_slot: i16,
    /// Display text (control separators stripped — module header TEXT LAW).
    pub text: String,
    pub kind: ParaKind,
    /// The line's raw segments in file order — export replays these
    /// verbatim (commands keep their complete `<< ... >>` bytes).
    pub segs: Vec<Segment>,
}

impl Para {
    /// Empty line (new in the editor). Seeding law: a UI-created Speak line
    /// carries its op-7 (`<< 7 slot >>`, the writer's canonical bytes), a
    /// UI-created Title line its op-9 card (style 4, alignment 0 — the
    /// corpus form) — otherwise the line replays as chunk-head narration
    /// and the speaker binding is lost. Direction lines are text-only
    /// (narration).
    pub fn new(kind: ParaKind, speaker_slot: i16) -> Para {
        let segs = match kind {
            ParaKind::Speak => {
                let spec = hwh_hhi::writer::CommandSpec::speak(i32::from(speaker_slot));
                match spec.render() {
                    Ok(raw) => vec![Segment::Command(hwh_hhi::Command {
                        op: 7,
                        args: vec![speaker_slot.to_string()],
                        raw,
                    })],
                    Err(_) => Vec::new(),
                }
            }
            ParaKind::Title => {
                let spec = hwh_hhi::writer::CommandSpec::title_card(4, "", 0);
                match spec.render() {
                    Ok(raw) => vec![Segment::Command(hwh_hhi::Command {
                        op: 9,
                        args: vec!["4".to_string(), encode_title_op9("").unwrap_or_default(), "0".to_string()],
                        raw,
                    })],
                    Err(_) => Vec::new(),
                }
            }
            ParaKind::Direction => Vec::new(),
        };
        Para {
            speaker_slot,
            text: String::new(),
            kind,
            segs,
        }
    }

    /// The line's inline commands, in file order (the ops the stage replays
    /// when this line plays).
    pub fn commands(&self) -> impl Iterator<Item = &hwh_hhi::Command> {
        self.segs.iter().filter_map(|s| match s {
            Segment::Command(c) => Some(c),
            Segment::Text(_) => None,
        })
    }

    /// EDIT: set the display text. Rewrites the line's raw text — the LAST
    /// Text segment becomes the new bytes and any earlier Text segments
    /// (the parts between embedded commands, e.g. around an op-17) are
    /// cleared, so the line replays as `ops… text` after the edit; the
    /// emitted bytes carry the corpus `\r\n` paragraph break (the DISPLAY
    /// text stays break-free). A Title line's text lives in its op-9 token
    /// instead (the token IS the title) — set_text rewrites the token
    /// there. An edit reflows the line by definition; an UNEDITED doc never
    /// runs this and round-trips byte-exact. Rejects unrepresentable text
    /// (see [`validate_display_text`]).
    pub fn set_text(&mut self, text: &str) -> Result<(), String> {
        validate_display_text(text)?;
        if self.kind == ParaKind::Title {
            // The title lives in the op-9 token, not in body text.
            let raw = encode_title_op9(text)?;
            let mut token_set = false;
            for seg in &mut self.segs {
                if let Segment::Command(c) = seg {
                    if c.op == 9 {
                        if c.args.len() > 1 {
                            c.args[1] = raw.clone();
                        }
                        c.raw = rebuild_command_raw(c.op, &c.args)?;
                        token_set = true;
                    }
                }
            }
            if !token_set {
                // A Title line without its op-9 (degenerate): seed it.
                let spec = hwh_hhi::writer::CommandSpec::title_card(4, text, 0);
                let raw = spec.render().map_err(|e| format!("title card: {e}"))?;
                self.segs.insert(
                    0,
                    Segment::Command(hwh_hhi::Command {
                        op: 9,
                        args: vec![
                            "4".to_string(),
                            encode_title_op9(text)?,
                            "0".to_string(),
                        ],
                        raw,
                    }),
                );
            }
            self.text = text.to_string();
            return Ok(());
        }
        let mut last_text: Option<usize> = None;
        for (i, seg) in self.segs.iter().enumerate() {
            if matches!(seg, Segment::Text(_)) {
                last_text = Some(i);
            }
        }
        let mut bytes = text.as_bytes().to_vec();
        bytes.extend_from_slice(b"\r\n"); // the corpus paragraph break
        match last_text {
            Some(i) => {
                for seg in self.segs.iter_mut() {
                    if let Segment::Text(b) = seg {
                        *b = Vec::new();
                    }
                }
                self.segs[i] = Segment::Text(bytes);
            }
            None => {
                // A pure-ops line gaining text: after the final command.
                self.segs.push(Segment::Text(bytes));
            }
        }
        self.text = text.to_string();
        Ok(())
    }
}

/// One staged actor: the doc's CURRENT stage state for that slot — the
/// restage record (op-18 six fields / op-8 three fields) plus the
/// actionset mutations the stream applied after it (op-3 moves, op-4
/// facings, op-2 moods) and the `Char:` identity fields.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CastMember {
    pub slot: i16,
    /// The ACTR design (the RF identity-tuple law,
    /// `hwh-logic::cel_resolution::resolve_design`); 0 = unresolved —
    /// filled by [`PlayDoc::with_designs`], never invented.
    pub design: u32,
    pub name: String,
    /// Raw signed stage pixels (offstage negatives legal — placement.rs).
    pub x: i16,
    pub y: i16,
    pub z: i16,
    pub pose: i16,
    pub mood: i16,
    /// op-4 facing (`0` front, `1` left, `2` right, `3` back — doc "approx").
    pub facing: i16,
    /// The `Char:` voiceType (field 5) — the SVTTS personality index
    /// (0..=19, `hwh-editor::voice`).
    pub voice_type: u8,
}

/// The editor document: a play as the GUI sees it.
#[derive(Debug, Clone)]
pub struct PlayDoc {
    /// The play title: the first op-9 title card or op-8 opener title in
    /// stream order (display-decoded: escapes resolved, control prefixes
    /// stripped). Empty for a play with no title op — editable through
    /// [`PlayDoc::set_title`].
    pub title: String,
    /// The current scene: the op-8 opener's ROW (row-space; the backdrop
    /// cel is row×10) or the last op-18 shot's scene id (scene-space; the
    /// backdrop cel is (scene+24)×10). Which space is [`PlayDoc::row_space`].
    pub scene_row: i16,
    /// The staged actors (the current stage state — module header).
    pub cast: Vec<CastMember>,
    /// The script lines in order (every line unit — module header).
    pub script: Vec<Para>,
    /// The header version field verbatim (100 for user plays, 110 for the
    /// shipped demo/bioclass/005 band).
    pub version: i16,
    /// The full `Char:` record stream in file order (replay fidelity —
    /// philned carries slot 4 twice with different roles; the cast
    /// table is NOT slot-keyed).
    pub chars: Vec<hwh_hhi::Character>,
    /// True = the current scene came from an op-8 opener (ROW space);
    /// false = an op-18 shot (scene space, backdrop (scene+24)×10).
    pub row_space: bool,
    /// Script indices where a NEW Chunk section begins (chunk 0 starts at
    /// index 0 implicitly). All 5 shipped plays are single-chunk; a future
    /// multi-chunk doc splits export here.
    pub chunk_breaks: Vec<usize>,
    /// The parsed source play (the byte-exact replay base: header padding,
    /// Map sections, Chunk index tokens). None for a blank new doc.
    pub source: Option<Play>,
    /// Script index of the line carrying the current restage op (the last
    /// op-18/op-8) — the mutation target for cast/scene edits.
    pub(crate) restage_para: Option<usize>,
    /// Script index of the line carrying the title op (op-9/op-8) — the
    /// mutation target for [`PlayDoc::set_title`].
    pub title_para: Option<usize>,
    /// THE LIVE SAVE TABLE (round 147): the editor's production host for
    /// the ported ord-32 dirty-cell engine (`hwh_logic::savetable`,
    /// MAIN16.DLL gid 0x10f8). Staged on import; cast edits mark the
    /// slot's payload dirty (the +0x14 law); the Save path drives
    /// [`PlayDoc::flush_save_table`] — fn13 HN08B6's flush-slot arms.
    pub save: crate::savetable::SaveTable,
}

impl Default for PlayDoc {
    fn default() -> PlayDoc {
        PlayDoc {
            title: String::new(),
            scene_row: 0,
            cast: Vec::new(),
            script: Vec::new(),
            version: 100,
            chars: Vec::new(),
            row_space: true,
            chunk_breaks: Vec::new(),
            source: None,
            restage_para: None,
            title_para: None,
            save: crate::savetable::SaveTable::new(),
        }
    }
}

impl PlayDoc {
    /// A blank user play (header version 100): title, one empty narrator
    /// line, no stage.
    pub fn new() -> PlayDoc {
        PlayDoc::default()
    }

    // ---- IMPORT ---------------------------------------------------------

    /// Import a parsed play (the contract's `from_play`): line-unit split,
    /// Para classification, the current stage state (the last restage plus
    /// the stream's actionset mutations), the title field, and the full
    /// fidelity image (chars, chunk breaks, source). Designs stay 0 until
    /// [`PlayDoc::with_designs`] — see that method.
    pub fn from_play(play: &Play) -> PlayDoc {
        let mut doc = PlayDoc {
            version: play.header.version as i16,
            chars: play.characters().cloned().collect(),
            source: Some(play.clone()),
            ..PlayDoc::default()
        };

        // The cast identity: slot → (name, voice) — FIRST match (the same
        // convention as dispatch::para_speaker_voices' voice_of_slot; the
        // philned double-Phil precedent).
        let ident_of = |slot: i16| -> (String, u8) {
            match play
                .characters()
                .find(|c| c.slot == i32::from(slot) || c.display_id == i32::from(slot))
            {
                Some(c) => (c.name.clone(), u8::try_from(c.voice_type).unwrap_or(0)),
                None => (String::new(), 0),
            }
        };

        // The staged-state walk (the doc's CURRENT stage): the last
        // restage rebuilds the table; op-3/op-4/op-2 mutate it. op-1 arms
        // an ACTN action (the play-action law — NOT a pose set), op-15 is
        // the walk start (the position lands at the paired op-3) — both
        // transient, not doc state.
        let mut staged: std::collections::BTreeMap<i16, CastMember> = Default::default();
        let mut row_space = true;
        let mut scene_row = 0i16;
        let mut restage_para: Option<usize> = None;
        let mut title: Option<String> = None;
        let mut title_para: Option<usize> = None;

        // The line-unit split (the walk's own law — see stage_direction_keys).
        for chunk in play.chunks() {
            let segs = &chunk.segments;
            let mut ranges: Vec<(usize, usize)> = Vec::new();
            let mut ls = 0usize;
            let mut has_text = false;
            let mut has_title = false;
            let mut has_stage = false;
            for (i, seg) in segs.iter().enumerate() {
                match seg {
                    Segment::Text(bytes) => {
                        if bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n') {
                            has_text = true;
                        }
                    }
                    Segment::Command(c) => match c.op {
                        7 => {
                            if i > ls {
                                ranges.push((ls, i));
                            }
                            ls = i;
                            has_text = false;
                            has_title = false;
                            has_stage = false;
                        }
                        9 | 8 => has_title = true,
                        18 | 16 => {
                            let closes = has_text || has_title || has_stage;
                            has_stage = true;
                            if closes {
                                ranges.push((ls, i + 1));
                                ls = i + 1;
                                has_text = false;
                                has_title = false;
                                has_stage = false;
                            }
                        }
                        5 => {
                            if let Some(id) =
                                c.args.first().and_then(|a| a.parse::<i16>().ok())
                            {
                                if hwh_logic::timeline::is_soundtrack(id) {
                                    has_stage = has_stage || has_text || has_title;
                                }
                            }
                        }
                        _ => {}
                    },
                }
            }
            if ls < segs.len() {
                ranges.push((ls, segs.len()));
            }

            // ---- each line unit → one Para + state tracking -------------
            for (ls, le) in ranges {
                let unit = &segs[ls..le];
                let script_index = doc.script.len();

                // The restage bookkeeping (doc stage + export mutation target).
                let mut unit_restage = false;
                for seg in unit {
                    let Segment::Command(c) = seg else {
                        continue;
                    };
                    match c.op {
                        18 => {
                            if let Some(shot) = hwh_host::shot_of(c) {
                                row_space = false;
                                scene_row = shot.scene_id;
                                staged.clear();
                                for rec in &shot.actors {
                                    let (name, voice) = ident_of(rec.slot);
                                    staged.insert(rec.slot, CastMember {
                                        slot: rec.slot,
                                        design: 0,
                                        name,
                                        x: rec.x,
                                        y: rec.y,
                                        z: rec.z,
                                        pose: rec.pose,
                                        mood: rec.mood,
                                        facing: 0,
                                        voice_type: voice,
                                    });
                                }
                                unit_restage = true;
                            }
                        }
                        8 => {
                            if let Some(opener) = hwh_host::placement::opener_of(c) {
                                row_space = true;
                                scene_row = opener.row;
                                staged.clear();
                                for rec in &opener.actors {
                                    let (name, voice) = ident_of(rec.slot);
                                    staged.insert(rec.slot, CastMember {
                                        slot: rec.slot,
                                        design: 0,
                                        name,
                                        x: rec.x,
                                        y: rec.y,
                                        z: rec.z,
                                        pose: rec.pose,
                                        mood: rec.mood,
                                        facing: 0,
                                        voice_type: voice,
                                    });
                                }
                                unit_restage = true;
                                // The opener's title rides its op (B does not
                                // gate it — placement.rs header).
                                if !opener.title.is_empty() && title.is_none() {
                                    title = Some(opener.title.clone());
                                    title_para = Some(script_index);
                                }
                            }
                        }
                        3 => {
                            // Absolute move (op-15's walk lands here too).
                            if let Some(mv) = hwh_host::absolute_move_of(c) {
                                if let Some(m) = staged.get_mut(&mv.slot) {
                                    m.x = mv.x;
                                    m.y = mv.y;
                                }
                            }
                        }
                        4 => {
                            if let (Some(slot), Some(f)) = (
                                c.args.first().and_then(|a| a.parse::<i16>().ok()),
                                c.args.get(1).and_then(|a| a.parse::<i16>().ok()),
                            ) {
                                if let Some(m) = staged.get_mut(&slot) {
                                    m.facing = f;
                                }
                            }
                        }
                        2 => {
                            if let (Some(slot), Some(mood)) = (
                                c.args.first().and_then(|a| a.parse::<i16>().ok()),
                                c.args.get(1).and_then(|a| a.parse::<i16>().ok()),
                            ) {
                                if let Some(m) = staged.get_mut(&slot) {
                                    m.mood = mood;
                                }
                            }
                        }
                        _ => {}
                    }
                }
                if unit_restage {
                    restage_para = Some(script_index);
                }

                // The title op-9 (display-decoded; FIRST NON-EMPTY title
                // wins — a UI-created empty title card must not mask the
                // play's real title).
                for seg in unit {
                    if let Segment::Command(c) = seg {
                        if c.op == 9 {
                            if let Some(raw) = c.args.get(1) {
                                if title.is_none() {
                                    let decoded = decode_title_display(raw);
                                    if !decoded.is_empty() {
                                        title = Some(decoded);
                                        title_para = Some(script_index);
                                    }
                                }
                            }
                        }
                    }
                }

                // Classification + display text.
                let opens_op7 =
                    matches!(unit.first(), Some(Segment::Command(c)) if c.op == 7);
                let has_title_op = unit
                    .iter()
                    .any(|seg| matches!(seg, Segment::Command(c) if c.op == 9 || c.op == 8));
                let mut text = String::new();
                for seg in unit {
                    match seg {
                        Segment::Text(bytes) => {
                            text.push_str(&String::from_utf8_lossy(bytes))
                        }
                        Segment::Command(c) if c.op == 17 => {
                            if let Some(surface) = c.args.first() {
                                text.push_str(&decode_title_display(surface));
                            }
                        }
                        _ => {}
                    }
                }
                let text = text
                    .trim_matches(|c: char| c == '\r' || c == '\n' || c == '\0')
                    .to_string();
                let speaker_slot = if opens_op7 {
                    unit.first()
                        .and_then(|s| match s {
                            Segment::Command(c) => c.args.first().cloned(),
                            _ => None,
                        })
                        .and_then(|a| a.parse::<i16>().ok())
                        .unwrap_or(0)
                } else {
                    0
                };
                let kind = if opens_op7 {
                    ParaKind::Speak
                } else if has_title_op && text.is_empty() {
                    ParaKind::Title
                } else {
                    ParaKind::Direction
                };
                // A Title line's text IS its op-9/op-8 token (the token is
                // the title) — decode it back into the display surface so
                // the UI-authored card round-trips its own text.
                let text = if kind == ParaKind::Title {
                    unit.iter()
                        .find_map(|seg| match seg {
                            Segment::Command(c) if c.op == 9 => {
                                c.args.get(1).map(|raw| decode_title_display(raw))
                            }
                            Segment::Command(c) if c.op == 8 => {
                                hwh_host::placement::opener_of(c)
                                    .map(|o| o.title)
                            }
                            _ => None,
                        })
                        .filter(|t| !t.is_empty())
                        .unwrap_or(text)
                } else {
                    text
                };
                doc.script.push(Para {
                    speaker_slot,
                    text,
                    kind,
                    segs: unit.to_vec(),
                });
            }
        }

        doc.title = title.unwrap_or_default();
        doc.scene_row = scene_row;
        doc.row_space = row_space;
        doc.cast = staged.into_values().collect();
        // The save table mirrors the staged cast (round 147): the
        // five-well table (the CastSubNew(+0x17, 5L) shape) with one
        // payload object + ord-24 entry per slot, cell `slot mod 5` —
        // imported members start CLEAN (the file's state is the disk's).
        doc.save = crate::savetable::SaveTable::new();
        for m in &doc.cast {
            doc.save.stage(m.slot);
        }
        doc.restage_para = restage_para;
        doc.title_para = title_para;
        doc.chunk_breaks = Vec::new(); // single-chunk v0 (the 5-play corpus)
        doc
    }

    /// EDIT lane (round 147): stage a newly added cast member on the
    /// LIVE save table — staged slot + DIRTY payload (the +0x14 store),
    /// a new record flushes on the next save.
    pub fn stage_cast_slot(&mut self, slot: i16) {
        self.save.stage(slot);
        self.save.set_dirty(slot);
    }

    /// THE SAVE-STREAM TRIGGER (fn13 HN08B6 over the live SaveTable):
    /// emits the flush-slot arms — `Hit(si, di)` per dirty cell in
    /// di-then-si order, then the single `End`. FLUSH DOES NOT CLEAR
    /// (the HN08B6 law): the clear is fn08, a separate law.
    pub fn flush_save_table(&mut self) -> Vec<crate::savetable::FlushArm> {
        self.save.flush()
    }

    /// The live writer's work list: slots whose payload is dirty, in
    /// cell-walk order (di-then-si).
    pub fn dirty_cast_slots(&mut self) -> Vec<i16> {
        self.save.dirty_slots()
    }

    /// Fill [`CastMember::design`] through the ACTR RF db (`resolve_cast`,
    /// the identity-tuple law). Consuming builder — chain after `from_play`.
    pub fn with_designs(mut self, assets: &hwh_assets::Assets) -> PlayDoc {
        let db = hwh_assets::cast::load(assets);
        let (cast, _misses) =
            hwh_logic::cel_resolution::resolve_cast(&self.to_play(), &db);
        for member in &mut self.cast {
            member.design = cast.get(&member.slot).copied().unwrap_or(0);
        }
        self
    }

    // ---- MUTATORS (the doc is the source of truth) ----------------------

    /// EDIT: set the title. Rewrites the title token in the carrying op —
    /// op-9 gets the `\r`-prefixed `\0`-suffixed `\s`-escaped form, an op-8
    /// opener the unprefixed form (both corpus-observed). Rejects
    /// unrepresentable text (see [`validate_display_text`]).
    pub fn set_title(&mut self, title: &str) -> Result<(), String> {
        validate_display_text(title)?;
        let op9 = encode_title_op9(title)?;
        let op8 = encode_title_op8(title)?;
        self.title = title.to_string();
        let Some(pi) = self.title_para else {
            return Ok(());
        };
        let Some(para) = self.script.get_mut(pi) else {
            return Ok(());
        };
        for seg in &mut para.segs {
            let Segment::Command(c) = seg else {
                continue;
            };
            let is_title_slot = match c.op {
                9 => true,
                8 => hwh_host::placement::opener_of(c)
                    .map(|o| !o.title.is_empty())
                    .unwrap_or(false),
                _ => false,
            };
            if is_title_slot {
                let raw = if c.op == 9 { op9.clone() } else { op8.clone() };
                let slot = if c.op == 9 { 1 } else { 2 };
                if c.args.len() > slot {
                    c.args[slot] = raw;
                }
                c.raw = rebuild_command_raw(c.op, &c.args)?;
            }
        }
        Ok(())
    }

    /// EDIT: move one staged cast member. THE POSITION AUTHORITY LAW: the
    /// replay's final position is the LAST op-3 for that slot AFTER the
    /// restage op (the stream's animation overrides the restage record) —
    /// so the edit rewrites THAT op-3, or INSERTS one on the restage line
    /// when the stream has none. Rewriting the restage record alone is a
    /// no-op at replay whenever a later op-3 exists (the hippie drag bug).
    pub fn move_member(&mut self, slot: i16, x: i16, y: i16) -> Result<(), String> {
        self.save.set_dirty(slot); // the payload +0x14 store (fn22 law)
        for m in &mut self.cast {
            if m.slot == slot {
                m.x = x;
                m.y = y;
            }
        }
        // The last op-3 for the slot at/after the restage para.
        let mut target: Option<(usize, usize)> = None;
        for (pi, para) in self.script.iter().enumerate() {
            if Some(pi) < self.restage_para {
                continue;
            }
            for (si, seg) in para.segs.iter().enumerate() {
                if let Segment::Command(c) = seg {
                    if c.op == 3
                        && c.args.first().and_then(|a| a.parse::<i16>().ok()) == Some(slot)
                    {
                        target = Some((pi, si));
                    }
                }
            }
        }
        let args = vec![slot.to_string(), x.to_string(), y.to_string()];
        match target {
            Some((pi, si)) => {
                if let Some(para) = self.script.get_mut(pi) {
                    if let Some(Segment::Command(c)) = para.segs.get_mut(si) {
                        c.args = args;
                        c.raw = rebuild_command_raw(3, &c.args)?;
                    }
                }
            }
            None => {
                // No post-restage op-3: an editor-authored move rides the
                // restage line (ops then text — legal line-unit shape).
                let restage = self.restage_para.unwrap_or(0);
                let raw = rebuild_command_raw(3, &args)?;
                let cmd = hwh_hhi::Command { op: 3, args, raw };
                match self.script.get_mut(restage) {
                    Some(para) => para.segs.push(Segment::Command(cmd)),
                    None => {
                        let mut para = Para::new(ParaKind::Direction, 0);
                        para.segs.push(Segment::Command(cmd));
                        self.script.push(para);
                    }
                }
            }
        }
        Ok(())
    }

    /// EDIT: set one member's stance (pose/mood ride the op-18 restage
    /// record; facing rides an op-4 in the stream — the engine's own
    /// carrier, state.rs op 4 `slot facing`; from_play applies op-4s to
    /// the staged members).
    pub fn set_member_stance(&mut self, slot: i16, pose: i16, mood: i16, facing: i16) -> Result<(), String> {
        self.save.set_dirty(slot); // the payload +0x14 store (fn22 law)
        let mut touches_stage = false;
        let mut facing_moved = false;
        for m in &mut self.cast {
            if m.slot == slot {
                if m.pose != pose || m.mood != mood {
                    touches_stage = true;
                }
                if m.facing != facing {
                    facing_moved = true;
                }
                m.pose = pose;
                m.mood = mood;
                m.facing = facing;
            }
        }
        if touches_stage {
            self.rewrite_restage_op()?;
        }
        if facing_moved {
            self.write_facing_op(slot, facing)?;
        }
        Ok(())
    }

    /// EDIT: write the op-4 facing into the stream — [`move_member`]'s
    /// authority law, verbatim, on the facing carrier: rewrite the LAST
    /// op-4 for the slot at/after the restage line, else append one to
    /// the restage line (ops then text — legal line-unit shape). Without
    /// this the facing was doc-state only: a save/re-open lost the flip.
    fn write_facing_op(&mut self, slot: i16, facing: i16) -> Result<(), String> {
        let args = vec![slot.to_string(), facing.to_string()];
        let from = self.restage_para.unwrap_or(0);
        let mut target = None;
        for (pi, para) in self.script.iter().enumerate() {
            if Some(pi) < self.restage_para {
                continue;
            }
            for (si, seg) in para.segs.iter().enumerate() {
                if let Segment::Command(c) = seg {
                    if c.op == 4 && c.args.first().and_then(|a| a.parse::<i16>().ok()) == Some(slot)
                    {
                        target = Some((pi, si));
                    }
                }
            }
        }
        match target {
            Some((pi, si)) => {
                if let Some(para) = self.script.get_mut(pi) {
                    if let Some(Segment::Command(c)) = para.segs.get_mut(si) {
                        c.args = args;
                        c.raw = rebuild_command_raw(4, &c.args)?;
                    }
                }
            }
            None => {
                let raw = rebuild_command_raw(4, &args)?;
                let cmd = hwh_hhi::Command { op: 4, args, raw };
                match self.script.get_mut(from) {
                    Some(para) => para.segs.push(Segment::Command(cmd)),
                    None => {
                        let mut para = Para::new(ParaKind::Direction, 0);
                        para.segs.push(Segment::Command(cmd));
                        self.script.push(para);
                    }
                }
            }
        }
        Ok(())
    }

    /// EDIT: set the current scene row (keeps the current space).
    pub fn set_scene_row(&mut self, row: i16) -> Result<(), String> {
        self.scene_row = row;
        self.rewrite_restage_op()
    }

    /// Rewrite the current restage op from doc edits: the SCENE arg always
    /// (op-18 scene id / op-8 opener row) and the op-18 records' entrance
    /// pose/mood from the cast stance. Positions do NOT live here — the
    /// replay's final positions come from the op-3 chain
    /// ([`PlayDoc::move_member`]'s authority law); the record keeps its
    /// authored entrance.
    fn rewrite_restage_op(&mut self) -> Result<(), String> {
        let Some(pi) = self.restage_para else {
            return Ok(());
        };
        let scene_row = self.scene_row;
        let cast = &self.cast;
        let Some(para) = self.script.get_mut(pi) else {
            return Ok(());
        };
        for seg in &mut para.segs {
            let Segment::Command(c) = seg else {
                continue;
            };
            match c.op {
                18 if c.args.len() >= 2 => {
                    c.args[0] = scene_row.to_string();
                    let n = (c.args.len() - 2) / 6;
                    for i in 0..n {
                        let base = 2 + i * 6;
                        let slot: i16 = c.args[base].parse().unwrap_or(0);
                        if let Some(m) = cast.iter().find(|m| m.slot == slot) {
                            c.args[base + 4] = m.pose.to_string();
                            c.args[base + 5] = m.mood.to_string();
                        }
                    }
                    c.raw = rebuild_command_raw(18, &c.args)?;
                }
                8 if !c.args.is_empty() => {
                    c.args[0] = scene_row.to_string();
                    c.raw = rebuild_command_raw(8, &c.args)?;
                }
                _ => {}
            }
        }
        Ok(())
    }

    // ---- EXPORT ---------------------------------------------------------

    /// Export to a parsed play (the contract's `to_play`). With a source,
    /// every section replays its byte image — Char records verbatim, Map
    /// sections verbatim (the corpus maps precede their chunk; slot
    /// semantics [VERIFY] — replayed, never recomputed), the Chunk body
    /// rebuilt from the script's line segments (byte-identical for an
    /// unedited doc — the round-trip law). Without a source (a blank/new
    /// doc): a v100 header, the doc's chars (or synthesized Char records
    /// from the cast when there are none), and one Chunk — built as TEXT
    /// and parsed through `Play::parse` (module header FRESH-BUILD LAW).
    pub fn to_play(&self) -> Play {
        // The infallible contract entry. Mutators reject unencodable text,
        // so a doc state that reaches here is encodable by construction;
        // a violation is an hwh-editor bug — loud, never silent bytes.
        match self.try_to_play() {
            Ok(play) => play,
            Err(e) => panic!(
                "hwh-editor::to_play: doc state is not encodable ({e}) — mutators reject unencodable text; use try_to_play for the checked path"
            ),
        }
    }

    /// The checked export: `Err` when any name/text in the doc carries
    /// unrepresentable bytes (see [`validate_display_text`]).
    pub fn try_to_play(&self) -> Result<Play, String> {
        if let Some(src) = &self.source {
            let mut header = src.header.clone();
            header.version = i32::from(self.version);
            let bodies = self.chunk_bodies();
            let mut body_iter = bodies.into_iter();
            let mut sections = Vec::new();
            // Cast slots covered by a Char record (first-match identity —
            // the same convention as from_play's ident_of).
            let covered: std::collections::BTreeSet<i16> = self
                .chars
                .iter()
                .map(|c| c.slot as i16)
                .collect();
            let new_members: Vec<&CastMember> = self
                .cast
                .iter()
                .filter(|m| !covered.contains(&m.slot) && m.slot != 0)
                .collect();
            let new_chars: Vec<hwh_hhi::Character> = if new_members.is_empty() {
                Vec::new()
            } else {
                // The synthesized `Char:` records through the writer's
                // builder (the escape + terminator law), parsed through the
                // real parser.
                let mut text = String::from("Header: 100 0 0 0 0 0 0 0 0 \r\n");
                for m in &new_members {
                    let line = hwh_hhi::writer::CharBuilder::new(
                        i32::from(m.slot),
                        i32::from(m.slot),
                        &m.name,
                        0,
                        0,
                        i32::from(m.voice_type),
                        0,
                        0,
                    )
                    .output()
                    .map_err(|e| format!("char for slot {}: {e}", m.slot))?;
                    text.push_str(&String::from_utf8_lossy(&line));
                }
                Play::parse(text.as_bytes())
                    .map(|p| p.characters().cloned().collect())
                    .map_err(|e| format!("synthesized chars: {e}"))?
            };
            let mut new_char_iter = new_chars.into_iter();
            for section in &src.sections {
                match section {
                    // One-for-one replay: the source Char sections ARE the
                    // byte image (the doc model does not edit Char records;
                    // doc.chars is the GUI's view of the same stream).
                    Section::Character(c) => {
                        sections.push(Section::Character(c.clone()));
                    }
                    Section::Chunk(c0) => {
                        let mut chunk = c0.clone();
                        chunk.segments = body_iter.next().unwrap_or_default();
                        sections.push(Section::Chunk(chunk));
                        // The synthesized Char records (new cast members the
                        // Char table doesn't cover) append AFTER the chunk
                        // (the philned precedent: Char sections after the
                        // maps) — the engine reads numChars lines into the
                        // table by scan.
                        for c in new_char_iter.by_ref() {
                            sections.push(Section::Character(c));
                        }
                    }
                    Section::Map(m) => sections.push(Section::Map(m.clone())),
                }
            }
            // A source with no Chunk section (degenerate) — append the new
            // chars at the end.
            for c in new_char_iter {
                sections.push(Section::Character(c));
            }
            return Ok(Play {
                header,
                sections,
            });
        }
        self.fresh_play()
    }

    /// Serialize this doc straight to .hhi bytes (the infallible entry —
    /// same invariant as [`PlayDoc::to_play`]).
    pub fn serialize(&self) -> Vec<u8> {
        self.to_play().serialize()
    }

    /// The checked byte export.
    pub fn try_serialize(&self) -> Result<Vec<u8>, String> {
        Ok(self.try_to_play()?.serialize())
    }

    /// The fresh-build path (blank docs): synthesize the file text —
    /// header, chars, one chunk — and parse it with the real parser.
    /// `chunk_length` = the byte span of the header + char sections (the
    /// field's observed magnitude on the corpus band; semantics [VERIFY]),
    /// `total_length` = chunk_length + chunk body length (the arithmetic
    /// every shipped header satisfies — demo 3047 = 237 + 2810; pinned by
    /// the `header_length_law` test).
    fn fresh_play(&self) -> Result<Play, String> {
        // The chunk bodies from the script, plus the op-8 opener synthesis:
        // a fresh doc with staged cast and NO restage op in its script
        // needs an opener to stage anyone (the v100 play-opener band) — it
        // becomes the FIRST body segment.
        let has_restage = self
            .script
            .iter()
            .any(|p| p.commands().any(|c| c.op == 8 || c.op == 18));
        let mut opener_args: Option<Vec<String>> = None;
        if !has_restage && self.cast.iter().any(|m| m.slot != 0) {
            let title_arg = if self.title.is_empty() {
                "\\0".to_string()
            } else {
                encode_title_op8(&self.title)?
            };
            let recs: Vec<&CastMember> = self.cast.iter().filter(|m| m.slot != 0).collect();
            let mut args = vec![
                self.scene_row.to_string(),
                "0".to_string(),
                title_arg,
                recs.len().to_string(),
            ];
            for m in recs {
                args.extend([m.slot, m.x, m.y].map(|v| v.to_string()));
            }
            opener_args = Some(args);
        }

        // The chunk body: opener (writer-canonical raw — the round-51
        // CommandSpec swap: the writer's title_shot_records covers every
        // count and there are NO fallback arms; a non-corpus shape
        // surfaces as Err, never degraded bytes) + the script's segments
        // verbatim. The body bytes assemble directly (replay segments
        // carry raw bytes, not display text) and the assembled file
        // parses through the real parser — the FRESH-BUILD law.
        let mut body: Vec<u8> = Vec::new();
        if let Some(args) = &opener_args {
            body.extend_from_slice(&rebuild_command_raw(8, args)?);
        }
        for seg_body in &self.chunk_bodies() {
            for seg in seg_body {
                match seg {
                    Segment::Text(bytes) => body.extend_from_slice(bytes),
                    Segment::Command(c) => body.extend_from_slice(&c.raw),
                }
            }
        }
        let mut chunk_bytes: Vec<u8> = b"Chunk: 0 ".to_vec();
        chunk_bytes.extend_from_slice(&body);
        let body_len = body.len();

        // The Char records (blank docs synthesize from the cast).
        let char_builders: Vec<hwh_hhi::writer::CharBuilder> = self
            .cast
            .iter()
            .map(|m| {
                hwh_hhi::writer::CharBuilder::new(
                    i32::from(m.slot),
                    i32::from(m.slot),
                    &m.name,
                    0, // gender
                    0, // body_type
                    i32::from(m.voice_type),
                    0, // pose_group
                    0, // role (0 = none)
                )
            })
            .collect();
        let chars_bytes: usize = char_builders
            .iter()
            .map(|c| c.output().map(|b| b.len()).unwrap_or(0))
            .sum();

        // The length fields (fixed-point: the rendered header's own width
        // feeds the chunk offset the total_length law counts). chunk_length
        // keeps no pinned corpus law ([VERIFY] band 205..240) — the fresh
        // build emits the PRE-CHUNK byte span.
        let mut header = hwh_hhi::writer::HeaderBuilder::new(
            i32::from(self.version),
            0,
            0,
            i32::from(self.scene_row),
            char_builders.len() as i32,
        );
        for _ in 0..4 {
            let header_len = header
                .output()
                .map(|b| b.len())
                .map_err(|e| format!("fresh header: {e}"))?;
            let pre_chunk = header_len + chars_bytes;
            let next = hwh_hhi::writer::HeaderBuilder::new(
                i32::from(self.version),
                (pre_chunk + 7 + body_len) as i32,
                pre_chunk as i32,
                i32::from(self.scene_row),
                char_builders.len() as i32,
            );
            let stable = next
                .output()
                .map(|b| b.len())
                .map_err(|e| format!("fresh header: {e}"))?
                == header_len;
            header = next;
            if stable {
                break;
            }
        }

        // Header + chars through the writer's builders, then the chunk
        // bytes verbatim (the chunk is the last section — no LF required).
        let mut w = hwh_hhi::writer::PlayWriter::new(header);
        for c in &char_builders {
            w.char(c.clone());
        }
        let mut bytes = w.output().map_err(|e| format!("fresh play: {e}"))?;
        bytes.extend_from_slice(&chunk_bytes);
        Play::parse(&bytes).map_err(|e| format!("fresh play: {e}"))
    }
    /// The chunk bodies rebuilt from the script (one body per
    /// [`PlayDoc::chunk_breaks`] boundary; single-chunk v0).
    fn chunk_bodies(&self) -> Vec<Vec<Segment>> {
        let mut bodies = Vec::new();
        let mut current: Vec<Segment> = Vec::new();
        for (i, para) in self.script.iter().enumerate() {
            if self.chunk_breaks.contains(&i) && !current.is_empty() {
                bodies.push(std::mem::take(&mut current));
            }
            current.extend(para.segs.iter().cloned());
        }
        if !current.is_empty() || bodies.is_empty() {
            bodies.push(current);
        }
        bodies
    }

    /// The stage's backdrop cel for the CURRENT scene (the law per space:
    /// op-8 row×10; op-18 (scene+24)×10 with the scene-68 no-backdrop case).
    pub fn stage_backdrop_cel(&self) -> Option<u32> {
        if self.row_space {
            let cel = hwh_host::placement::opener_backdrop_cel(self.scene_row);
            (cel > 0).then_some(cel as u32)
        } else if self.scene_row == 68 {
            None
        } else {
            Some(hwh_host::scene_backdrop_cel(self.scene_row))
        }
    }
}

// ---- title token codecs (the writer's escape law) -----------------------

/// The display-text validation law (the writer's poison rejection, applied
/// at every editor entry): a backslash is UNREPRESENTABLE in a token (the
/// parser's `unescape` keeps `\X` verbatim — never invent an escape), LF
/// and NUL are the format's structural bytes, and `<<` is the command
/// poison. Reject, never sanitize.
pub fn validate_display_text(text: &str) -> Result<(), String> {
    for b in text.bytes() {
        if b == b'\\' || b == b'\n' || b == 0 {
            return Err(format!(
                "invalid text byte 0x{b:02x} — backslash, LF and NUL are unrepresentable in display text"
            ));
        }
    }
    if text.contains("<<") {
        return Err("`<<` is the command poison — commands are ops, not text".to_string());
    }
    for kw in ["Char:", "Chunk:", "Map:"] {
        if text.starts_with(kw) {
            return Err(format!("`{kw}` at text start is the section-keyword poison"));
        }
    }
    Ok(())
}

/// Decode a raw title/name token to its display text (the draw-time
/// surface law: `hwh_hhi::unescape` then control chars stripped — the
/// single-line rendering drops `\r` prefixes; dispatch op-9 arm).
pub fn decode_title_display(raw: &str) -> String {
    hwh_hhi::unescape(raw)
        .chars()
        .filter(|c| !c.is_control())
        .collect()
}

/// Encode a display title for an op-9: the corpus form
/// `\r<title with \s spaces>\0` (demo `<< 9 4 \rFriends\sForever?\0 0 >>`)
/// — `writer::escape_token_terminated` + the literal `\r` prefix token.
pub fn encode_title_op9(title: &str) -> Result<String, String> {
    validate_display_text(title)?;
    Ok(format!("\\r{}", hwh_hhi::writer::escape_token_terminated(title)))
}

/// Encode a display title for an op-8 opener: no `\r` prefix
/// (hippie `<<  8 19  1 Hippie\sLove\son\sMars\0 … >>`).
pub fn encode_title_op8(title: &str) -> Result<String, String> {
    validate_display_text(title)?;
    Ok(hwh_hhi::writer::escape_token_terminated(title))
}

/// Rebuild a command's raw `<< ... >>` bytes: `CommandSpec::from_parsed(op,
/// args).render()` — Lane 1's writer is the ONLY serializer (its op-8
/// `title_shot_records` covers every count — the fixed-7 pin was falsified
/// by decode_opener; op-18 `scene_shot` is variadic; other ops render the
/// corpus plain form). No fallback arms: a shape violation is a model bug
/// by construction and surfaces as `Err` (greppable WriterError text),
/// never as silently non-canonical bytes. Only called on EDITED lines —
/// unedited replay keeps the original raw bytes untouched.
pub fn rebuild_command_raw(op: u8, args: &[String]) -> Result<Vec<u8>, String> {
    hwh_hhi::writer::CommandSpec::from_parsed(op, args)
        .render()
        .map_err(|e| e.to_string())
}

