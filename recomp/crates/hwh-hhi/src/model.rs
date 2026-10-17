//! Parsed `.hhi` play model.
//!
//! Mirrors the original engine's view of a play (MAIN16.DLL segs 1148/1158/
//! 11c0): a header, cast definitions, chunk bodies with inline `<< >>`
//! commands, and Map slot indexes that point into the chunk bodies by byte
//! offset. See `../../HHI_FORMAT.md` for the format spec.

/// `Header:` fields, in template order
/// (`Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd`).
///
/// Known fields (HHI_FORMAT.md): 0=version (110), 1=totalLength, 2=chunkLength,
/// 3=sceneId, 4=reserved, 5=numChars, 6=flag. Fields 7–8 exist in the template;
/// observed files carry `0 0`.
#[derive(Clone, Debug, Default)]
pub struct Header {
    pub fields: [i32; 9],
    /// Raw bytes between the last numeric field and end-of-line (the
    /// 0xF1-filled padding block). Preserved for round-trip fidelity — the
    /// engine's Map byte offsets depend on the exact on-disk layout.
    pub padding: Vec<u8>,
}

impl Header {
    pub fn version(&self) -> i32 {
        self.fields[0]
    }
    pub fn total_length(&self) -> i32 {
        self.fields[1]
    }
    pub fn chunk_length(&self) -> i32 {
        self.fields[2]
    }
    pub fn scene_id(&self) -> i32 {
        self.fields[3]
    }
    pub fn num_chars(&self) -> i32 {
        self.fields[5]
    }
}

/// A `Char:` cast definition.
///
/// `Char: <slot> <castId> <Name\0> <gender> <bodyType> <voiceType>
///        <poseGroup> <reserved> <costume>` — name is null-terminated with
/// `\s` = escaped space; character 0 is always the Narrator. The castId
/// column doubles as the v100 art body: version-100 plays carry each
/// actor's sprite family DIRECTLY in this field (FUN_1170_2010 with the
/// v100 cast seeding — philned Phil 4 → Alligator 4106, Sid 2 → 2106,
/// Ned 1 → Hippie Rat 1106, golden-verified), while v110 plays resolve
/// the ACTR roster instead (family = ACTR[base(9) + slot + 1], pure
/// slot arithmetic — FUN_1170_2010, decomp main16_raw.c:33278; the
/// split lives in `hwh-host::player::cast_body`).
#[derive(Clone, Debug)]
pub struct CharDef {
    pub slot: i32,
    pub display_id: String,
    /// Numeric view of the castId column (field 2) — the v100 art-body
    /// carrier. `display_id` keeps the verbatim text.
    pub cast_id: u32,
    /// Name with escape sequences intact (`Gus\0`).
    pub raw_name: String,
    /// Name with `\s` → space applied, terminator stripped.
    pub name: String,
    /// 1 = male, 2 = female.
    pub gender: u32,
    /// Designer picker column — NEVER the sprite family (demo Matt body
    /// 20, bioclass Gary body 23, 005 slot-9 "Baby" body 27: values at
    /// or beyond the 23-record roster; the v110 family comes from slot
    /// arithmetic, the v100 family from cast_id — `cast_body`).
    pub body_type: u32,
    /// TTS voice profile 1–10.
    pub voice_type: u32,
    pub pose_group: u32,
    pub reserved: u32,
    pub costume: u32,
}

/// One `(slot x y)` record of the version-100 opening token: an opening
/// actor placement. The list is the membership input of the 1170:1c97
/// law (wave-11 matched row 36: a cast-DB record in the opening token's
/// actor-ref list starts ON-stage, facing right); jjfood proves
/// offstage placements are legal (`x = -67`).
#[derive(Clone, Debug, PartialEq)]
pub struct OpeningPlacement {
    pub slot: i32,
    pub x: i32,
    pub y: i32,
}

/// One inline `<< opcode args >>` command from a chunk body.
#[derive(Clone, Debug, PartialEq)]
pub enum Command {
    Shot {
        fields: Vec<i32>,
    }, // 18
    /// Op 9. `text` = the title with `\s` unescaped and any leading `\r`
    /// escape stripped; `post` = the record's verbatim bytes from after the
    /// style integer to the record end (trimmed of the `<<`/`>>` delimiters'
    /// outer whitespace) — the optional leading `\r` escape, the `\0`
    /// terminator, and everything the engine ignores after it (corpus:
    /// ` \rFriends\sForever?\0 0`, ` Biology\sClass\0 0`). The writer
    /// re-emits `post` verbatim when present so a save is byte-exact; empty
    /// for hand-built records.
    Title {
        style: i32,
        text: String,
        post: String,
    }, // 9
    Sound {
        resource_id: i32,
    }, // 5
    Speak {
        char_id: i32,
    }, // 7 — following text belongs to this speaker
    WordReplace {
        surface: String,
        replacement: String,
    }, // 17
    Pose {
        char_id: i32,
        pose: i32,
    }, // 1
    Mood {
        char_id: i32,
        mood: i32,
    }, // 2
    MoveTo {
        char_id: i32,
        x: i32,
        y: i32,
    }, // 3
    Facing {
        char_id: i32,
        facing: i32,
    }, // 4
    Beat {
        beat: i32,
    }, // 13
    Animate {
        char_id: i32,
        dx: i32,
        dy: i32,
        mode: i32,
    }, // 15
    Visibility {
        char_id: i32,
        state: i32,
    }, // 16
    Action {
        char_id: i32,
        count: i32,
    }, // 19
    /// The version-100 opening token
    /// `<< 8 sceneKey open Title\0 count (slot x y)×count >>` (wave-12
    /// scout decode): the play's scene-set, title card, and opening
    /// actor placements. `scene_key` = the scene's SCNE id DIRECTLY
    /// (VM-proven 2026-10-13: philned 11 → SCNE 11 'spaceship' → Im08
    /// 110, jjfood 17 → SCNE 17 'cafeteria / at the food counter' →
    /// Im08 170; the +24 shift is the op-18 feature field's law only —
    /// the A+24 candidates 35/41 lose the backdrop NCC sweep ≈0 vs
    /// 0.66, and every scene name matches its play title). `open` ∈
    /// {0,1}, still open. The token's runtime consumer is UNLOCATED in
    /// the recovered decomp — the port keeps the decoded record shape
    /// and applies scene-set + title + placements.
    Opening {
        scene_key: i32,
        open: i32,
        title: String,
        placements: Vec<OpeningPlacement>,
    }, // 8
    /// The version-100 per-slot two-state toggle `<< 12 slot state >>`
    /// (state ∈ {1,2} corpus-wide): bracketing around the slot's own
    /// speech; the immediate per-slot field write is the decode
    /// candidate. The visual law is UNRESOLVED (handler unlocated) —
    /// the port logs the write and changes no art.
    SlotState {
        slot: i32,
        state: i32,
    }, // 12
    Unknown {
        opcode: i32,
        args: Vec<i32>,
    },
}

/// A command plus the free text that follows it (the spoken line / narration),
/// plus the command's byte offset in the NORMALIZED source buffer (the `<<`
/// of the record) — pure AST metadata for the arm-timing law (wave 30: the
/// record's speech-paced fire tick derives from its position in the act
/// text); the writer ignores it.
pub type CuedCommand = (Command, Option<String>, u32);

/// A `Chunk: N` body: free text with inline commands.
#[derive(Clone, Debug, Default)]
pub struct Chunk {
    pub index: i32,
    /// Byte offset of the body's first byte in the source file — Map slot
    /// offsets index from here.
    pub body_offset: usize,
    /// Byte length of the body (the [`Play::trailing`] sentinel suffix is
    /// not part of any section).
    pub body_len: usize,
    pub commands: Vec<CuedCommand>,
    /// Raw bytes between the chunk index and the body's first byte,
    /// verbatim in RAW file coordinates: typically ` \r` (v110: the body
    /// starts on the next line) or ` ` (v100: the body rides the chunk
    /// line). Empty for hand-built chunks — the writer then falls back to
    /// the version-derived ` \r` separator law.
    pub line_tail: Vec<u8>,
    /// Raw body bytes BEFORE each command's `<<`, parallel to `commands`
    /// (raw file coordinates, verbatim): entry *i* holds the
    /// bytes between the previous command's `>>` (or the body start for
    /// *i* = 0) and this command's `<<` — the inter-command separators the
    /// old AST dropped, plus any free text that trails the previous
    /// command. Unlike the cleaned `CuedCommand` text these bytes keep the
    /// original separators, spacing, and `\s`/`\0` escapes.
    pub raw_prefixes: Vec<Vec<u8>>,
    /// Raw body bytes AFTER each command's `>>` up to the next `<<` (for
    /// the last command: to the body end), parallel to `commands`, in raw
    /// file coordinates. Entry *i* equals `raw_prefixes[i + 1]` by
    /// construction; keeping both lets the writer emit either per-command
    /// trailing text or per-command leading separators without re-deriving
    /// either.
    pub raw_tails: Vec<Vec<u8>>,
}

/// A `Map:` slot (`<<offset length charId slotType>>`).
///
/// **`offset`/`length` are ABSOLUTE spans into the RAW play buffer** (byte 0 =
/// 'H' of "Header:") — see parse.rs module docs for the resolved semantics.
/// slotType: 1 = `Char:` definition line, 2 = act/script region,
/// 4 = nested `Map:` line or sentinel (offset −1, length ≈ chunkLength).
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct MapSlot {
    pub offset: i32,
    pub length: i32,
    pub char_id: i32,
    pub slot_type: i32,
}

/// A `Map:` section: its slots plus the section's line offset (normalized
/// coordinates). The Map↔chunk-body pairing is NOT uniform across files —
/// demo.hhi puts the Map *after* its `Chunk:` body; bioclass.hhi has a Map
/// right after the cast, a second Map before an explicit `Chunk: 0` line, and
/// a first body with NO Chunk header (see parse.rs "Open question"). The
/// loader (ticket 008) resolves pairing from the seg 11c0 decomp.
#[derive(Clone, Debug, Default)]
pub struct MapSection {
    /// Byte offset of the `Map:` line start (normalized coordinates).
    pub line_offset: usize,
    pub slots: Vec<MapSlot>,
    /// Raw bytes after the last captured slot group through to just before
    /// the next section's line-end (the next `Map:`/`Chunk:` line, or the
    /// [`Play::trailing`] sentinel) — RAW file coordinates, verbatim. This
    /// is where a version-110 act's script rides inline on its Map line:
    /// bioclass.hhi carries the act's free text with inline commands after
    /// the slot table, bare-`\r`-separated in the raw file, that the old
    /// AST dropped entirely.
    pub raw_tail: Vec<u8>,
}

/// A fully parsed play.
#[derive(Clone, Debug, Default)]
pub struct Play {
    pub header: Header,
    /// The orphan bytes between the `Header:` line and the first section
    /// line (`Char:`/`Map:`/`Chunk:`), RAW file coordinates, verbatim:
    /// bioclass.hhi carries a stray `Ma` line there (`...\r\nMa\r\nChar:`),
    /// preceded by its own `\r\n` and followed by none — the writer emits
    /// it verbatim between the padding block and the first section's
    /// leading `\r\n`. Empty for clean files (demo.hhi) and hand-built
    /// docs.
    pub orphan: Vec<u8>,
    pub chars: Vec<CharDef>,
    pub chunks: Vec<Chunk>,
    /// All Map slots in file order (flattened across sections).
    pub map: Vec<MapSlot>,
    /// Map sections with their positions (for loader-level pairing).
    pub map_sections: Vec<MapSection>,
    /// The file's trailing sentinel: the final byte(s) after the last
    /// section's content. The creator terminates every saved play with a
    /// single `\x00` (both shipped plays end `>>\x00`); the old AST
    /// dropped it. Empty for hand-built docs and files without the
    /// sentinel.
    pub trailing: Vec<u8>,
}

impl Play {
    /// Cast member by slot (0 = Narrator).
    pub fn char_by_slot(&self, slot: i32) -> Option<&CharDef> {
        self.chars.iter().find(|c| c.slot == slot)
    }
}
