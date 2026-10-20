//! The engine cast-DB record model (wave-22 PoseDataPort) — the typed record
//! store behind `DAT_11c0_4f44/4f46` that state-op pose resolution reads.
//!
//! # Record-type registry (the DB ↔ RF-type key)
//!
//! The runtime DB is populated by the engine at startup and its record types
//! are the deserialized RF resources, registered by the DB constructor
//! `FUN_10b8_025c` (MAIN16.DLL seg 10b8, 10b8:0x298-0x47c; file offsets
//! 0x3b85c-0x3ba7c). Each block is `push <id> ; lcall FUN_10b8_0c20(obj+0x12,
//! id)` — fetch the id-th dword slot of the label array — followed by
//! `mov dword es:[bx], '<TYPE>'`. The id is the slot INDEX (0-based); the
//! earlier wave-22 reading (`ACTR=1…`) had paired each 4cc with the
//! FOLLOWING push instead of the preceding one — every id below is one less
//! than the wave-22 table:
//!
//! ```text
//! ACTR=0  AMBT=1  SCNE=2  (3 reserved)  VOX =4  ROLE=5  HBBY=6  ACTN=7
//! POSE=8  MOOD=9  EXPR=10 Im08=11      snd =12 (13 reserved)  sndF=14
//! ```
//!
//! (byte-cited stores: 'ACTR' at 10b8:0x2e9 … 'MOOD' 0x3f1, 'EXPR' 0x412,
//! 'Im08' 0x433, 'snd ' 0x454, 'sndF' 0x475; keys 3 and 0xd are never
//! pushed.) Every consumer's literal type tag indexes these arrays
//! directly:
//!
//! - `FUN_1068_0dfc` (:33245): fetch **type 0 = ACTR** — the generator's
//!   cast-sheet record (art body base `*(rec+8)*1000`; FUN_1170_1e55
//!   :33210, row = `FUN_1170_2010` :33275 = stock base + slot + 1). The
//!   type-0 anchor is what pins the 0-based table (the wave-22 table had
//!   no mapping for the cast-sheet's type 0 at all).
//! - `FUN_10e8_1c3f` (decomp/main16_raw.c:18383-18416): record count =
//!   `FUN_10b8_0727(DB, 9)` → **type 9 = MOOD** (label array slot 9 =
//!   'MOOD', not POSE): the "op-record array" is the MOOD-labeled record
//!   list. `FUN_10e8_1c73` (:18422-18426): 1-based fetch
//!   `FUN_10b8_07a5(DB, i, 9, 0)` over that same list.
//! - `FUN_1088_1d63` (:14814-14821): fetch **type 6 = HBBY** (the +0xe/
//!   +0x1e/+0x2e tagged string-field accessors :14828-14861 hang off the
//!   HBBY-labeled records).
//!
//! # DB construction (wave-27 decode — the `lcall(0x1e)` site)
//!
//! The handle store at MAIN16 seg 10b0:0x442-0x637 (the wave-22 note's
//! "seg 1000 file 0x579-0x5b8" was a mis-mapped citation; the seg ↔ name
//! law is name = `0x1000 + (raw_seg-1)*8`, verified against FUN_10b8_07a5
//! = raw seg 24, FUN_11c0 data = raw seg 57) runs:
//!
//! 1. `push 0x1e ; lcall FUN_1000_402a` (10b0:0x579-0x580; NE fixup →
//!    seg 1000:0x402a) — **a MAIN16-internal generic class-tagged heap
//!    allocator**, not an HH16 api slot: `FUN_1000_402a(id)` →
//!    `FUN_1000_4552` → `FUN_1000_45ce(size = saved DS:[0x3d], 0, id)` →
//!    `FUN_1000_419d`, which rounds the size to 8 and carves it from the
//!    suballocation pool (`cmp ax, 0xff0` / `add ax, 0x10f` rounding at
//!    1000:0x41b4/0x42f9) or falls to a fresh `FUN_1000_446d(0x1000)` pool.
//!    It returns dx:ax = the block; NULL falls back through the registered
//!    thunk at `dword [0x50b8]` (`push cs ; call FUN_1000_4000 ;
//!    lcall [0x50b8]`, 1000:0x4050-0x4054) and retries once.
//! 2. The returned block is the DB object; `FUN_10b8_025c` (called at
//!    10b0:0x592-0x59d, and self-allocating via the same
//!    `push 0x1e ; lcall FUN_1000_402a` when passed NULL, 10b8:0x274-0x286)
//!    is the **DB constructor**: `obj+0 = 0x08e5` (class word), `obj+2 = 0`,
//!    then two member arrays resized to 16 elements (`push 0x10` —
//!    RefArrayBase, 4-byte stride) at **obj+6** (the per-type record lists)
//!    and **obj+0x12** (the per-type 4cc label array), then the 13 label
//!    stores of the registry table above.
//! 3. `FUN_10b8_080c(db)` (10b0:0x5bb-0x5c8) pre-syncs: for si = 0..16,
//!    `list = FUN_10b8_0ad0(obj+6, si)`; `count = FUN_10b8_0727(db, si, 0, 0)`
//!    — which reads label `array#2[si]` and asks the ENGINE api object
//!    (`word [0x4f0c]`, method `+0x4c4`) for the count keyed by that 4cc —
//!    then `FUN_1020_095b(list, count)` presets the list length.
//! 4. `push 0xb4 ; lcall FUN_1000_402a` (10b0:0x5cb-0x5d3) builds the
//!    sibling mode object (class 180) into `DAT_11c0_4f4c/4f4e` (the
//!    `DAT_11c0_4f4c+0x14` mode dispatch of `FUN_1018_2259`), handed to
//!    `FUN_1188_0334` (fixup → seg 1188:0x334) at 10b0:0x5e5-0x5f0.
//!
//! **Record binding is lazy.** No registration loop scans RF resources.
//! `FUN_10b8_07a5(db, id, type, flag)` → `FUN_10b8_0575` (10b8:0x575):
//! scan `array#1[type]` for a record with `rec+0x12 == id`; on miss
//! allocate `push 0x1c ; lcall FUN_1000_402a` (record class 28) and
//! construct it with `FUN_10c0_0331(rec, id, array#2[type])`
//! (10b8:0x625-0x66b), then append via `FUN_1020_095b`. The record ctor
//! (10c0:0x331-0x3c9) sets `rec+0 = 0x1a2a` (class word), `rec+0x10 = 1`,
//! **`rec+0x12 = id`, `rec+0x14 = type 4cc`**, zeroes +4/+8/+0x18, and
//! leaves +6 and +0xe for the stream loader (the wave-25 name sub-block
//! lands at +0xe). Content is filled by the record's own streamable Read
//! — the proxy vtable slot 1 the shared ResProxy tail calls when mode==1
//! (10c0:0xa43 family) — each opening the stream via `FUN_1030_0dcf` →
//! **api+0x4bc(4cc, id)** and walking the resource bytes with cursor
//! readers (`FUN_1030_0e5e` = u16be at the +0xa cursor, cursor += 2;
//! `FUN_1030_0f37` = counted sub-block whose u16be length INCLUDES
//! itself, payload = len−2 — the +2 stored-length fudge
//! `decode_pose`/`decode_mood` already trim), closing via `FUN_1030_0da3`
//! → api+0x4d4. Byte-settled Reads: ACTR/descriptor `FUN_1068_0e9a`
//! (name, 8 words → +0x20..+0x2e, 3 counts, 1 word → +0x1e), HBBY
//! `FUN_1088_1c5f` (1088:0x1c5f: name → +0xe, two more sub-blocks →
//! +0x1e/+0x2e, then u16be → +0x3e and → +0x40), MOOD `FUN_10e8_0x1b7f`
//! (name → +0xe, u16be id → +0x20, u16be pad → +0x1e), POSE ctor
//! `FUN_10d0_0x10a4`, EXPR ctor `FUN_10a0_0xa0c`, ACTN ctor
//! `FUN_1070_0x18de` (all keyed through the same 4cc the ctor tagged).
//!
//! # The pose data path (setup → commit)
//!
//! - Setup `FUN_1018_23d0` (:7851-7876) VERBATIM: drain
//!   `FUN_10d0_1968(param_1+0x73, param_2)`; `count = FUN_10e8_1c3f()`;
//!   `for i in 1..=count { push(FUN_10e8_1c73(i) + 0xe) }` (each push =
//!   `FUN_10d0_18b2` :17599-17622 — alloc 0x10, ctor `FUN_1108_0fa8`,
//!   array-append `FUN_1020_095b` into the RefArrayBase at container+5);
//!   then commit. Under the corrected registry this drains the type-9
//!   (MOOD-labeled) record list — see the registry section above.
//! - Commit `FUN_10d0_1ae2` (:17775-17903): api `+0x230` acquire (thing
//!   +0x15/+0x17 popup pair); mode-keyed branches `+0x234` (10d0:1b29) and
//!   `+0x23c` (10d0:1ba5) — `+0x238` belongs to the sibling
//!   `FUN_10d0_1a68` (:17765, the DLL's only `es:[bx+0x238]` call);
//!   then per entry of the container RefArrayBase (dword count at thing+9):
//!   read the pushed node via `FUN_10b8_0ec1` and call the `+0x244` family
//!   commit with TWO FAR POINTERS, closing at `+0x250`. Capstone (seg 10d0,
//!   10d0:1bbf-1bfa): `lcall FUN_10b8_0ec1` → node in dx:ax;
//!   `push es:[bx+0xa]; push es:[bx+8]` = the two halves of the far pointer
//!   stored at node+8 (= rec+0x16, node = rec+0xe), pushed seg-then-off;
//!   then `push es:[bx+0x17]; push es:[bx+0x15]` = the popup far pointer in
//!   the identical shape; `lcall es:[bx+0x244]; add sp,8` — two far pointers
//!   consumed. The popup pair is proven a far pointer by the acquire's
//!   32-bit NULL test (`cmp dword ptr es:[bx+0x15], 0`, 10d0:1b6a). So the
//!   commit passes the record's rec+0x16 far HANDLE — the same string field
//!   2259 strncmps — plus the popup handle; node+8/node+10 are NOT
//!   {slot, side} word values.
//! - Per-op dispatch `FUN_1018_2259` (:7759-7848): the RefArray entry's far
//!   string (read via `FUN_10b8_0f0e` from the thing+0x94/+5 container) is
//!   `FUN_1000_0ef4`-compared (:1141) against the DB record's far string at
//!   rec+0x16 — the RECORD string's strlen bounds the compare, so a match
//!   (0) means the record string is a byte-prefix of the op string
//!   (**record-prefix matching, not 1-based indexing**); on a match (plus
//!   the `iRam10e82334` DB-loaded gate) that record selects, then dispatch
//!   by mode (`DAT_11c0_4f4c+0x14`).
//!
//! # RefArrayBase (`FUN_10b8_0ec1` :16791-16806)
//!
//! `count: u32` at +4, entries pointer at +8, 4-byte stride, 0-based index;
//! out-of-range aborts through `FUN_10e0_1a6d` with
//! `s_Bad_index_for_RefArrayBase`. Tagged accessors `FUN_1088_1e06/1e24/
//! 1e42` (:14828-14861) return record+0xe/+0x1e/+0x2e — the tagged
//! string-field slots of the HBBY class (DB type 6): its Read
//! `FUN_1088_1c5f` (vtable `cs:0x1ebe` slot 1) fills exactly those three
//! slots with the stream's counted sub-blocks and then two u16be words
//! into +0x3e/+0x40, so accessors and Read share one tagged-field model
//! (ROLE = the 0x42-byte sibling class, ctor `1100:0x8ee`, same layout).
//!
//! # What the corpus serializes (all decoded here)
//!
//! - `POSE` (type 8; 88 records = 4 per roster 1-22): `u16be side`
//!   (1 = faces left, 2 = faces right, 0 = unset on the fork's base rows),
//!   `u16be slot` (1..=4: neutral/forward/backward/phone), `u16be cap_len`,
//!   NUL-padded mac_roman caption ("stands straight", "with her hand
//!   cupped", …). Verified: every record consumes exactly its bytes and the
//!   per-roster census is 4/4/4/4.
//! - `MOOD` (type 9; MAIN.RF, 20 records): `u16be stored` (name bytes + 2),
//!   name, `u16be id`, `u16be 0`. 20 names over 17 ids — the alias rows
//!   'content'/'reflective'/'wistful' carry canonical ids 4/6/14 in their
//!   records. This is the op-2/op-4 payload dictionary — and the list the
//!   `FUN_10e8_1c3f/1c73` op-record consumers walk.
//! - `EXPR` (type 10; 20 per roster 0..=22, id = `roster*100 + mood`):
//!   `u16be mood | u16be face | u16be word` — a per-roster keyed RefArray
//!   (mood id → face sprite n + word).
//!
//! # Stop condition (what the corpus does NOT serialize)
//!
//! The **action→slot binding** (which of the 4 POSE slots a fired op parks
//! on) and the **op-driven park-frame overrides** exist only inside the
//! engine's runtime streamable DB. Its *construction* is now fully decoded
//! (see "DB construction" above: class factory `FUN_1000_402a`, DB
//! constructor `FUN_10b8_025c`, label registry, lazy create-or-fetch), and
//! the *stream content* is closed too (wave-27 Seg1088Maps): every record
//! Read is a cursor walk over the RF resource bytes for (4cc, id) — the
//! descriptor carries name + 12 words (8 stored, 3 list counts, 1 → +0x1e),
//! HBBY carries name + two more name sub-blocks + two words, MOOD carries
//! name + id + pad — see the api/stream section in
//! [`rf_type_for_record`]'s neighbours below and the fetcher doc comments.
//! What the corpus still does not serialize is the REMAP state: logical DB
//! ids resolve to physical fork ids through the HH16 api layer's name
//! objects (HH16 1018:0x1429: `physical = logical − obj+0x10 + obj+0x14`,
//! identity when no name object covers the id), which is engine-runtime
//! state built at load, not corpus data. The per-class stream laws live in
//! the "DB construction" section above and the fetcher doc comments on
//! [`action_list_ids`]/[`pose_list_ids`]. Exhaustive
//! census of every type in all 19 corpus forks (ACTORS1-4, ENGINE, HOLLYWD,
//! MAIN, SCENES1-3, SOUND1-5, UNMAIN) finds no resource carrying either
//! column: ACTN carries sprite scripts (its body ops' art families do NOT
//! match the measured park families), EXPR's face/word do not map to park
//! slots, ACTR carries counts only (`nactn` at field 9; every roster rows
//! `4` slots and `20` moods at fields 10/11), POSE carries the slots
//! themselves, and the ROLE/HBBY/SCNE/spot/STR#/TEXT resources are
//! generator/UI data. Those two bindings therefore ship here as the
//! explicitly-scoped [`family_binding`] / [`op_frame_binding`] DB-residue
//! tables (golden-verified measurements of the engine DB's content); every
//! other law in the path reads corpus data.

use crate::byter::ByteReader;
use crate::mac_roman;
use crate::rsrc::ResourceLibrary;

/// DB record type ↔ RF type code — the label array the DB constructor
/// `FUN_10b8_025c` fills (`push <id> ; lcall FUN_10b8_0c20(obj+0x12, id) ;
/// mov dword es:[bx], '<TYPE>'`, MAIN16.DLL 10b8:0x2d0-0x47c; keys 3 and
/// 0xd are never pushed, so they stay reserved). The id is the 0-based
/// ctor slot; consumers pass the same id to `FUN_10b8_07a5`/`0727`.
pub fn rf_type_for_record(record_type: u16) -> Option<&'static [u8; 4]> {
    Some(match record_type {
        0 => b"ACTR",
        1 => b"AMBT",
        2 => b"SCNE",
        4 => b"VOX ",
        5 => b"ROLE",
        6 => b"HBBY",
        7 => b"ACTN",
        8 => b"POSE",
        9 => b"MOOD",
        10 => b"EXPR",
        11 => b"Im08",
        12 => b"snd ",
        14 => b"sndF",
        _ => return None,
    })
}

/// Port of `FUN_1000_0ef4` (decomp/main16_raw.c:1141-1173): bounded strncmp.
/// Computes `strlen(b)` (bounded 0xffff), then compares that many bytes of
/// `a` vs `b`; returns `a[i] - b[i]` at the first divergence. A return of 0
/// therefore means **`b` is a byte-prefix of `a`**. In the 2259 call shape
/// `a` = the op-side string (RefArray entry via `FUN_10b8_0f0e`) and `b` =
/// the DB record's far string at rec+0x16 — so a match means the RECORD
/// string prefixes the OP string.
pub fn strncmp_bounded(a: &[u8], b: &[u8]) -> i32 {
    let blen = b.iter().position(|&c| c == 0).unwrap_or(b.len()).min(0xffff);
    for i in 0..blen {
        let (x, y) = (a.get(i).copied().unwrap_or(0), b[i]);
        if x != y {
            return i32::from(x) - i32::from(y);
        }
    }
    // FUN_1000_0ef4 diffs the byte AFTER the loop; once b's bytes matched the
    // loop ran out, and both walked to the terminator — difference 0.
    0
}

/// The `FUN_10b8_0ec1` (:16791-16806) law: read entry `i` (0-based) of a
/// RefArrayBase carried as `count`/`entries`. Out-of-range is the
/// `Bad_index_for_RefArrayBase` abort, surfaced as [`BadIndex`].
pub fn ref_array_get<T>(entries: &[T], i: usize) -> Result<&T, BadIndex> {
    // count sits at record+0x4, entries at +0x8; `entries.len()` IS the count.
    if i >= entries.len() {
        return Err(BadIndex { index: i, count: entries.len() });
    }
    Ok(&entries[i])
}

/// The `s_Bad_index_for_RefArrayBase` abort, ported as a typed error.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BadIndex {
    pub index: usize,
    pub count: usize,
}

/// One POSE record — DB **type 8** (ctor slot 8 = 'POSE').
///
/// Byte format (verified exact on all 88 corpus records): `u16be side`,
/// `u16be slot`, `u16be cap_len`, NUL-padded mac_roman caption. In the
/// runtime object the setup pushes the handle `rec+0xe`, and both readers
/// touch the SAME field through it: the dispatch `FUN_1018_2259` strncmps
/// the far string at `rec+0x16`, and the commit
/// `FUN_10d0_1ae2` passes that same far handle to the `+0x244` family
/// commit (capstone 10d0:1bdb-1bfa — see the module header). Note the
/// corrected registry: the `FUN_10e8_1c3f/1c73` "op-record array" those
/// consumers walk is the **type-9 (MOOD-labeled)** list, not this one —
/// the record's own serialized `slot`/`side` words below are corpus facts;
/// the engine resolves them engine-side from the record, not through
/// node+8/node+10.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PoseRecord {
    /// POSE resource id = `roster*100 + p` (p = 0-based stored order;
    /// the record's `slot` field is 1-based).
    pub id: i16,
    /// Art body roster (`id / 100`).
    pub roster: i16,
    /// Art pose slot 1..=4 (the ×100 family base when the engine parks on
    /// this record).
    pub slot: u16,
    /// Authored side (1 = left, 2 = right, 0 = unset on base rows).
    pub side: u16,
    /// NUL-padded mac_roman caption ("with her hand cupped") — the far
    /// string at rec+0x16 that 2259 matches and 1ae2 commits by handle.
    pub caption: String,
}

/// Decode one POSE (DB type 8) record; None on any truncation.
///
/// The stored caption length carries the Borland writer's +2 fudge (the
/// same convention as MOOD's name field and ACTN's name3 field — verified
/// against POSE 100 "stands straight": stored 0x12, block 16 bytes), so the
/// block is `cap_len - 2` bytes.
pub fn decode_pose(id: i16, data: &[u8]) -> Option<PoseRecord> {
    let mut r = ByteReader::new(data);
    let side = r.read_u16be()?;
    let slot = r.read_u16be()?;
    let cap_len = r.read_u16be()? as usize;
    let name_len = cap_len.checked_sub(2)?;
    let raw = r.data.get(r.pos..)?.get(..name_len)?;
    let end = raw.iter().position(|&b| b == 0).unwrap_or(raw.len());
    Some(PoseRecord {
        id,
        roster: id / 100,
        slot,
        side,
        caption: mac_roman::decode(&raw[..end]),
    })
}

/// One MOOD record — DB **type 9**, the payload dictionary.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MoodRecord {
    pub id: u16,
    pub name: String,
}

/// Decode one MOOD record: `u16be stored`, `stored-2` name bytes,
/// `u16be id`, `u16be 0` (trailing pad).
pub fn decode_mood(data: &[u8]) -> Option<MoodRecord> {
    let mut r = ByteReader::new(data);
    let stored = r.read_u16be()? as usize;
    let name_len = stored.checked_sub(2)?;
    let raw = r.data.get(r.pos..)?.get(..name_len)?;
    let end = raw.iter().position(|&b| b == 0).unwrap_or(raw.len());
    r.pos += name_len;
    let id = r.read_u16be()?;
    Some(MoodRecord { id, name: mac_roman::decode(&raw[..end]) })
}

/// One EXPR record — DB **type 10**, the per-roster mood→face keyed RefArray.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ExprRecord {
    pub roster: i16,
    pub mood: u16,
    pub face: u16,
    pub word: u16,
}

/// Decode one EXPR record: `u16be mood | u16be face | u16be word`;
/// id = `roster*100 + mood`.
pub fn decode_expr(id: i16, data: &[u8]) -> Option<ExprRecord> {
    let mut r = ByteReader::new(data);
    let mood = r.read_u16be()?;
    let face = r.read_u16be()?;
    let word = r.read_u16be()?;
    Some(ExprRecord { roster: id / 100, mood, face, word })
}

/// The POSE side of the cast DB: every corpus POSE record (DB **type 8**,
/// ctor slot 8 = 'POSE'). The `FUN_10e8_1c3f/1c73` accessors walk the
/// type-9 (MOOD-labeled) list instead — see the module header's corrected
/// registry — so this struct is the corpus-serialization view of the POSE
/// slots, not the op-record array.
pub struct PoseDb {
    /// All records, ascending id (per-roster order p = 1..=4; the engine's
    /// positional fetch order is the loader's insertion order, which is the
    /// RF reference order and mixes rosters — the roster-filtered set below
    /// is the character-relevant view).
    records: Vec<PoseRecord>,
}

impl PoseDb {
    /// Deserialize every POSE record from the forks.
    pub fn open(lib: &ResourceLibrary) -> PoseDb {
        let records = lib
            .resources_of_type("POSE")
            .iter()
            .filter_map(|&(id, data)| decode_pose(id, data))
            .collect();
        PoseDb { records }
    }

    /// The corpus POSE record count (the type-8 list's engine-side count
    /// would come from `FUN_10b8_0727(DB, 8)`).
    pub fn count(&self) -> usize {
        self.records.len()
    }

    /// 1-based positional fetch mirroring the engine's `for i in 1..=count`
    /// loops (`FUN_10e8_1c73` shape: `FUN_10b8_07a5(DB, i, <type>, 0)`);
    /// `BadIndex` mirrors the `Bad_index_for_RefArrayBase`
    /// abort for the 1-based caller convention (i = 0 also bad — the engine
    /// loops 1..=count).
    pub fn fetch(&self, i: usize) -> Result<&PoseRecord, BadIndex> {
        match i {
            0 => Err(BadIndex { index: i, count: self.records.len() }),
            _ => ref_array_get(&self.records, i - 1),
        }
    }

    /// The roster's records in pose-list order (slot-ascending, ids
    /// `roster*100+0..=3`).
    pub fn roster_records(&self, roster: i16) -> Vec<&PoseRecord> {
        self.records.iter().filter(|r| r.roster == roster).collect()
    }

    /// The `FUN_10d0_1ae2` (:17775-17903) commit law: the ordered sequence
    /// of POSE records the setup pushed and the family commit consumes —
    /// each entry is committed BY its rec+0x16 far handle (capstone
    /// 10d0:1bdb-1bfa), not by value, alongside the popup handle. The
    /// returned records are the handles' corpus dereferences in list order.
    pub fn commit_sequence(&self, roster: i16) -> Vec<&PoseRecord> {
        self.roster_records(roster)
    }

    /// The `FUN_1018_2259` (:7759-7848) selection law: find the roster's
    /// record whose caption string is a byte-prefix of the op-side string
    /// (`FUN_1000_0ef4` == 0 with the record string bounding the compare —
    /// the RECORD prefixes the OP), scanning the 1-based DB order and gated
    /// on the DB being loaded. Returns the matched record.
    pub fn match_payload(&self, roster: i16, op: &str) -> Option<&PoseRecord> {
        self.roster_records(roster).into_iter().find(|r| {
            strncmp_bounded(op.as_bytes(), r.caption.as_bytes()) == 0
        })
    }
}

/// The per-roster MOOD + EXPR tables (DB types 9/10): the payload
/// dictionary and the keyed mood→face RefArrays.
pub struct MoodTables {
    moods: Vec<MoodRecord>,
    exprs: Vec<ExprRecord>,
}

impl MoodTables {
    /// Deserialize MOOD (MAIN.RF) + EXPR (all forks).
    pub fn open(lib: &ResourceLibrary) -> MoodTables {
        let moods = lib
            .resources_of_type("MOOD")
            .iter()
            .filter_map(|&(_, data)| decode_mood(data))
            .collect();
        let exprs = lib
            .resources_of_type("EXPR")
            .iter()
            .filter_map(|&(id, data)| decode_expr(id, data))
            .collect();
        MoodTables { moods, exprs }
    }

    /// MOOD record count (`FUN_10b8_0727(DB, 9)`).
    pub fn count(&self) -> usize {
        self.moods.len()
    }

    /// Name → id through the dictionary ("angry" → 3).
    pub fn id_of_name(&self, name: &str) -> Option<u16> {
        self.moods.iter().find(|m| m.name == name).map(|m| m.id)
    }

    /// Id → canonical id. The alias rows ('content', 'reflective',
    /// 'wistful') carry the CANONICAL id in their records (4/6/14 — MOOD 18
    /// in the byte dump IS 'content' id 4), so the dictionary is 20 names
    /// over 17 ids and every stored id is already canonical; this is the
    /// id-space existence check (`None` = no MOOD record carries it).
    pub fn canonical(&self, id: u16) -> Option<u16> {
        self.moods.iter().find(|m| m.id == id).map(|m| m.id)
    }

    /// The roster's EXPR keyed RefArray read (1-based mood id, with the
    /// `FUN_10b8_0ec1` bounds law on the 20-entry array).
    pub fn expr(&self, roster: i16, mood: u16) -> Result<ExprRecord, BadIndex> {
        let mut rows: Vec<&ExprRecord> = self
            .exprs
            .iter()
            .filter(|e| e.roster == roster)
            .collect();
        rows.sort_by_key(|e| e.mood);
        let mood = usize::from(mood);
        if mood == 0 {
            return Err(BadIndex { index: mood, count: rows.len() });
        }
        ref_array_get(&rows, mood - 1).map(|e| **e)
    }
}

/// The DB-residue family binding: (roster, canonical payload) → the art
/// pose slot the engine commits for a fired op (the ×100 family base).
///
/// STOP-CONDITION COLUMN — see the module header. These 15 pairs are the
/// golden-verified content of the engine's runtime streamable DB (JJCelId
/// sweep_c cel locks NCC ≥ 0.88 + the 33e art-timeline instrument); no RF
/// resource serializes them. Keyed by CANONICAL payload (the MOOD
/// dictionary's alias resolution applies before this table).
pub fn family_binding(roster: u32, payload: i32) -> Option<i32> {
    match (roster, payload) {
        // bioclass surprised beat (self-contained law — the 2026-10-15
        // findings doc is lost; the golden A/B below re-derives it):
        // the mood-8 op @3150 → cel 20302 (the hand-at-cheek pose) held
        // to the capture end. The cel = family 3 frame 2 — the golden
        // A/B: the ACTN "lipstick" stream = the wrong cels; the family
        // binding = the applier law.
        (20, 8) => Some(3),
        (15, -1) => Some(4), // bioclass: the cap kid's TALK = the same 15452 -
                            // the persistent pose family (the match at the
                            // talk beat t1600: 256.15, the best of 20); the
                            // mouths = the viseme patches, not the cel swap
        (16, -1) => Some(6), // bioclass: the farleft's TALK = the same 16502
                            // (the match at the talk beat t1400: 149.64, the
                            // strongest of the sweep)
        // (20,-1) => 8 was REVERTED: the gate +0.157 on her talk band - the
        // cel match favored 20802 weakly but the render = worse; Stella's
        // talk pose = the remaining measured question.
        (20, 0) => Some(7), // bioclass: the listening idle = family 7 (20702) -
                            // the cel match at t1400/1250, the best of all 20
                            // family cels with the realized palette
        (15, 0) => Some(4), // bioclass: the cap kid listening = 15452 — DOUBLE-
                            // confirmed: the cel match (256.15, the best of 20)
                            // AND the clean gate -0.142 (the cap kid band); the
                            // panicked/guilty mood beats hold the SAME cel (the
                            // mood = no cel swap for this body)
        // NOTE: the (15,0)->4 / (16,0)->6 / (11,0)->4 sweep rows were
        // REVERTED — the gate showed the cap kid -0.142 but the farleft
        // +0.118 and Stella +0.439: 11402's footprint overlaps Stella's
        // band, polluting both the sweep and the render. The overlap-safe
        // sweep (the ink mask excluding the occluded pixels) = the
        // prerequisite for the re-measure.
        (20, 2) => Some(3), // Stella `<< 4 10 2 >>` @1637 → 20352+20354 @~1671
        (15, 3) => Some(3), // Susan `<< 2 5 3 >>` @1143 → 15352 @~1176
        (15, 2) => Some(1), // Susan `<< 4 5 2 >>` @1206 → revert 15152 @~1376
        (16, 1) => Some(2), // Gary  `<< 4 6 1 >>` @988  → 16252 @~1000
        (16, 4) => Some(3), // Gary  `<< 2 6 4 >>` @1049 → pointing 16352 @~1072
        (13, 1) => Some(2), // Matt  `<< 4 3 1 >>` → 13252 turn-away during
                            // his face-1 span (VM: school windows 3660-4830
                            // fit M.52 ≈ 0.80-0.81, M.02 ≈ 0.30 —
                            // tools/l2_cel_timeline.py cel truth)
        // wave-20 jjfood roster (JJCelId; recomp/target/jjcel sweep_c.json cel
        // locks NCC ≥ 0.88 joined with op payloads — REPORT.md §5, ops_join.json).
        (7, 3) => Some(1),  // Billie mood 3 @2151,2691 → 7140 (.994)
        (7, 6) => Some(3),  // Billie mood 6 @1476,1551,1596,1821 → 7330 (.994; 1311 weak .884 outlier)
        (7, 9) => Some(1),  // Billie mood 9 @3126,3621,3831 → 7140 (.994)
        (7, 12) => Some(2), // Billie mood 12 @3981,4341,5166 → 7240 (.993)
        (8, 5) => Some(3),  // J.J. mood 5 @1821,2511,3981 → 8354(M)/8304 (SPLIT {2:[1311]} own-speech outlier)
        (10, 3) => Some(2), // Lucille mood 3 @2151 → 10241 (.993) — STRONG-single: n=1 clean row
        (8, 0) => Some(1),  // J.J. face 0 @2691,3126,4341 → 8104/8154(M) (silent post-speech)
        (8, 3) => Some(3),  // J.J. face 3 @1551,1596,2151,3831 → 8354(M) (silent post-speech)
        (10, 1) => Some(2), // Lucille face 1 @2511..6066 ×10 → 10290(M) parked twin (silent post-speech)
        // wave-26 jjfood Chuck park (chuckmeasure REPORT §0/§4; the raw
        // block `<<4 6 2>><<3 6 25 13>><<12 6 1>>`, hhi/jjfood.hhi bytes
        // ~2508-2534): the op-4 face/pose payload 2 commits family 3 —
        // the golden parked cel is 6354 = the 63xx family-3 mirrored
        // member (twin of frame 4; 6304↔6354 mirror-exact, REPORT §1).
        (6, 2) => Some(3),
        _ => None,          // unobserved (e.g. Susan `<< 4 5 0 >>` neutral
                            // entry fires art-invisible at her para clear)
    }
}

/// Construction-site update (wave-25 decode; stream layout, fetcher-label
/// pairs and the ×100 operand corrected wave-27 Seg1088Maps): the runtime
/// DB's per-family descriptor loader is the type-0 ('ACTR') streamable
/// Read `FUN_1068_0e9a` (1068:0e9a-0x10b0; proxy ctor `FUN_1068_0c86`,
/// ResProxy handler 10c0:0x6be, alloc 0x60): open the descriptor stream
/// (`FUN_1030_0dcf` → api+0x4bc), name sub-block → +0xe, then TWELVE
/// u16be stream words — eight stored at +0x20..+0x2e (word 3 lands at
/// +0x24; it is NOT the id-list base — the `imul ax,ax,0x64` at
/// 1068:0fac/0xffb/0x1049 multiplies the descriptor's OWN id, the
/// `[bp+0xa]` argument the Read stores at this+0x8), then three list
/// counts (words 9/10/11 — loop bounds only, never stored), then word 12
/// → +0x1e — then close (`FUN_1030_0da3` → api+0x4d4). The three list
/// loops append loaded-record handles via `FUN_1020_095b`, each keyed
/// `base = own_id*100` off its count word:
///
/// - +0x30 fetcher `FUN_1070_1bf2` pushes literal **7 = 'ACTN'**
///   (1070:1c05 `6a07`), 1-based (si starts at 1, 1068:0fb2) —
///   [`action_list_ids`];
/// - +0x40 fetcher `FUN_10d0_12ae` pushes literal **8 = 'POSE'**
///   (10d0:12c1 `6a08`), 0-BASED (si starts at 0, 1068:1001) —
///   [`pose_list_ids`];
/// - +0x50 fetcher `FUN_10a0_0bfc` pushes literal **0xa = 'EXPR'**
///   (10a0:0c0f `6a0a`), 1-based (1068:104f) — the `roster*100 + mood`
///   law `MoodTables::expr` already reads.
///
/// The wave-25 labels (HBBY/ACTN/MOOD on these three fetchers) predate
/// the 0-based registry correction and do not match the pushed literals;
/// every fourcc a fetcher reaches is `rf_type_for_record(literal)`.

/// The ACTN id enumeration the descriptor's FIRST list loop performs
/// (1068:0fb2-0xfe6; fetcher `FUN_1070_1bf2`, DB type 7 = 'ACTN'):
/// 1-BASED — ids `family*100 + i` for i in 1..=count, matching the fork
/// census (ACTN ids are `roster*100 + n`, n ≥ 1, never X00). The wave-25
/// 0-based reading belonged to the descriptor's SECOND loop (+0x40),
/// which reaches the POSE records — see [`pose_list_ids`].
pub fn action_list_ids(family: i32, count: u16) -> Vec<i32> {
    (1..=i32::from(count)).map(|i| family * 100 + i).collect()
}

/// The POSE id enumeration the descriptor's second list loop performs
/// (1068:0ff8-0x1034; fetcher `FUN_10d0_12ae`, DB type 8 = 'POSE'):
/// 0-BASED — ids `family*100 + i` for i in 0..count. The count is the
/// descriptor stream's word 10 (4 per roster); the POSE record's own
/// `slot` field is 1-based while the list index — and the
/// `roster*100 + p` composition in [`PoseRecord::id`] — is not.
pub fn pose_list_ids(family: i32, count: u16) -> Vec<i32> {
    (0..i32::from(count)).map(|i| family * 100 + i).collect()
}

/// The DB-residue frame binding: (roster, family) → the unmirrored park
/// frame for an op-driven pose-family commit (JJCel lane,
/// recomp/target/jjcel). STOP-CONDITION COLUMN — see the module header.
pub fn op_frame_binding(roster: u32, family: i32) -> Option<u32> {
    match (roster, family) {
        (7, 1) | (7, 2) => Some(40), // 7140 @2151,2691,3126,3621,3831 / 7240 @3981,4341,5166
        (7, 3) => Some(30),          // 7330 @1476,1551,1596,1821
        (8, 1) | (8, 2) | (8, 3) | (8, 4) => Some(4), // 8104/8204/8304/8404 — every measured J.J. cel is f04
        // wave-26 jjfood Chuck park (chuckmeasure REPORT §2/§3): the
        // golden parked cel 6354 = family 3 frame 54 — the +50 twin of
        // the unmirrored frame 4 (6304↔6354 mirror-exact, REPORT §1);
        // the mirror window draws the twin once the op-12 latch applies.
        (6, 3) => Some(4),
        (10, 2) => Some(41), // 10241 @1596/@2151 (MAE 9.56/9.54, D-ratio ≈4.9; 10240 unranked in sweep_c/sweep/sweep_b top-4/5)
        (10, 3) => Some(40), // 10340 @1821 — the parked mirrored lock 10290 @2511+ twins to f40, NOT f41 (facing-id pair wrinkle: jjcel REPORT §10.2)
        _ => None,           // unmeasured (e.g. Lucille family 1): base law stands
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    use crate::rsrc::ResourceLibrary;
    use std::path::PathBuf;

    fn fork_lib() -> Option<ResourceLibrary> {
        let dir = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .join("iso_extract");
        if !dir.exists() {
            eprintln!("skipping: iso_extract/ not present (gitignored)");
            return None;
        }
        Some(ResourceLibrary::load_dir(&dir).expect("load forks"))
    }

    /// FUN_1000_0ef4 prefix semantics: 0 iff `b` (2nd arg, whose strlen
    /// bounds the compare) is a byte-prefix of `a` (1st arg).
    #[test]
    fn strncmp_bounded_is_prefix_matching() {
        assert_eq!(strncmp_bounded(b"angry", b"angry"), 0);
        assert_eq!(strncmp_bounded(b"angry cell", b"angry"), 0);
        assert_eq!(
            strncmp_bounded(b"ang", b"angry"),
            -i32::from(b'r'),
            "entry shorter than payload diverges at the terminator"
        );
        assert_eq!(strncmp_bounded(b"angry", b"sad"), i32::from(b'a') - i32::from(b's'));
        assert_eq!(strncmp_bounded(b"get angry", b"angry"), i32::from(b'g') - i32::from(b'a'));
        assert_eq!(strncmp_bounded(b"stands straight", b""), 0, "empty b trivially prefixes");
    }

    /// FUN_10b8_0ec1 bounds law, synthetic: in-range reads, out-of-range
    /// and 0-based-into-1-based callers get the Bad_index abort.
    #[test]
    fn ref_array_get_enforces_count() {
        let entries = [10u16, 20, 30];
        assert_eq!(ref_array_get(&entries, 0), Ok(&10));
        assert_eq!(ref_array_get(&entries, 2), Ok(&30));
        assert_eq!(
            ref_array_get(&entries, 3),
            Err(BadIndex { index: 3, count: 3 })
        );
        assert_eq!(
            ref_array_get::<u16>(&[], 0),
            Err(BadIndex { index: 0, count: 0 })
        );
    }

    /// The ctor's label table, byte-proven at 10b8:0x2d0-0x47c: each
    /// `push <id>` is immediately followed by the `FUN_10b8_0c20` call
    /// whose returned slot receives the 4cc (wave-22 had paired each 4cc
    /// with the FOLLOWING push — off by one). Keys 3/13 stay reserved.
    #[test]
    fn record_type_table_matches_registration() {
        let expect: &[(u16, &[u8; 4])] = &[
            (0, b"ACTR"),
            (1, b"AMBT"),
            (2, b"SCNE"),
            (4, b"VOX "),
            (5, b"ROLE"),
            (6, b"HBBY"),
            (7, b"ACTN"),
            (8, b"POSE"),
            (9, b"MOOD"),
            (10, b"EXPR"),
            (11, b"Im08"),
            (12, b"snd "),
            (14, b"sndF"),
        ];
        for &(id, tag) in expect {
            assert_eq!(rf_type_for_record(id), Some(tag), "id {id}");
        }
        assert_eq!(rf_type_for_record(3), None);
        assert_eq!(rf_type_for_record(13), None);
        assert_eq!(rf_type_for_record(15), None);
    }

    /// Synthetic POSE record replica (Stella slot 3, "with her hand cupped",
    /// ACTORS4 POSE 2002: stored caption length = block + 2).
    #[test]
    fn synthetic_pose_record_decodes() {
        let mut v = Vec::new();
        v.extend_from_slice(&0u16.to_be_bytes()); // side unset
        v.extend_from_slice(&3u16.to_be_bytes()); // slot 3
        v.extend_from_slice(&23u16.to_be_bytes()); // 21-byte block + 2 fudge
        v.extend_from_slice(b"with her hand cupped\0");
        let rec = decode_pose(2002, &v).expect("decode");
        assert_eq!(rec.roster, 20);
        assert_eq!(rec.slot, 3);
        assert_eq!(rec.side, 0);
        assert_eq!(rec.caption, "with her hand cupped");
    }

    #[test]
    fn synthetic_truncations_are_rejected() {
        let mut v = Vec::new();
        v.extend_from_slice(&1u16.to_be_bytes());
        v.extend_from_slice(&2u16.to_be_bytes());
        v.extend_from_slice(&9u16.to_be_bytes());
        v.extend_from_slice(b"points\0"); // stored 9 = 7-byte block + 2
        assert_eq!(v.len(), 13);
        assert!(decode_pose(2202, &v).is_some());
        for n in 0..v.len() {
            assert!(decode_pose(2202, &v[..n]).is_none(), "cut at {n}");
        }
    }

    /// Corpus census: 88 POSE records, 4 per roster, slots 1..=4, ids
    /// `roster*100 + p`; the 1-based fetch (FUN_10e8_1c73) honours its
    /// bounds; records carry their corpus slot/side words in list order.
    #[test]
    fn pose_db_census_and_commit_sequence() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let db = PoseDb::open(&lib);
        assert_eq!(db.count(), 88, "4 slots × 22 rosters");
        assert!(db.fetch(0).is_err(), "1-based: index 0 is the Bad_index abort");
        assert!(db.fetch(89).is_err());
        let first = db.fetch(1).expect("first record");
        assert_eq!(first.id, 100, "ascending id order = roster 1 slot 1 first");

        // Every roster: 4 records, slots exactly 1..=4 in list order.
        for roster in 1..=22i16 {
            let recs = db.roster_records(roster);
            assert_eq!(recs.len(), 4, "roster {roster}");
            for (p, r) in recs.iter().enumerate() {
                assert_eq!(r.id, roster * 100 + p as i16, "roster {roster} id order");
                assert_eq!(r.slot, p as u16 + 1, "roster {roster} slot order");
            }
            let commit = db.commit_sequence(roster);
            assert_eq!(commit.len(), 4, "roster {roster} commit depth");
            for (c, r) in commit.iter().enumerate() {
                assert_eq!(r.id, roster * 100 + c as i16, "roster {roster} commit order");
                assert_eq!(r.slot, c as u16 + 1, "roster {roster} commit slots");
            }
        }

        // Measured identities: Stella's cry parks on slot 3 ("with her hand
        // cupped"), Susan angry on slot 3 ("with her hands on her hips").
        let stella = db.roster_records(20);
        assert_eq!(stella[2].caption, "with her hand cupped");
        assert_eq!(stella[2].slot, 3);
        let susan = db.roster_records(15);
        assert_eq!(susan[2].caption, "with her hands on her hips");
    }

    /// The 2259 selection law on corpus data: the RECORD caption must be a
    /// byte-prefix of the op-side string (the record string bounds the
    /// compare). Differential cases pin the direction both ways.
    #[test]
    fn pose_db_match_payload_is_record_prefix() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let db = PoseDb::open(&lib);

        // Exact op string == caption: match.
        let rec = db.match_payload(20, "with her hand cupped").expect("exact match");
        assert_eq!(rec.id, 2002);
        assert_eq!(rec.slot, 3);

        // Reviewer differential A: an op string the caption PREFIXES must
        // match ('with her hand cupped' + engine suffix).
        let rec = db.match_payload(20, "with her hand cupped while talking").expect("record prefixes op");
        assert_eq!(rec.id, 2002);

        // Reviewer differential B: a short op string that merely prefixes
        // the caption must NOT match (the caption bounds the compare and
        // diverges at the op's terminator).
        assert!(
            db.match_payload(20, "with her hand").is_none(),
            "op shorter than the caption cannot match"
        );
        assert!(db.match_payload(20, "with her").is_none());

        // Unrelated op strings never match.
        assert!(db.match_payload(20, "with his hand").is_none(), "no such caption for roster 20");
        assert!(db.match_payload(20, "zzz").is_none());
    }

    /// MOOD dictionary: 20 records, name→id, and the serialized aliases
    /// (content→4, reflective→6, wistful→14).
    #[test]
    fn mood_tables_dictionary_and_aliases() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let mt = MoodTables::open(&lib);
        assert_eq!(mt.count(), 20);
        assert_eq!(mt.id_of_name("happy"), Some(1));
        assert_eq!(mt.id_of_name("angry"), Some(3));
        assert_eq!(mt.id_of_name("flirtatious"), Some(5));
        assert_eq!(mt.id_of_name("pompous"), Some(17));
        assert_eq!(mt.id_of_name("content"), Some(4), "alias row carries the canonical id");
        assert_eq!(mt.id_of_name("reflective"), Some(6));
        assert_eq!(mt.id_of_name("wistful"), Some(14));
        assert_eq!(mt.canonical(3), Some(3));
        assert_eq!(mt.canonical(17), Some(17));
        assert_eq!(mt.canonical(4), Some(4));
        assert_eq!(mt.canonical(18), None, "no MOOD record carries id 18");
        assert_eq!(mt.canonical(20), None);
        assert_eq!(mt.canonical(0), None);
    }

    /// EXPR keyed RefArray: 20 entries per roster, 1-based keyed read with
    /// the bounds law; measured cross-check (roster 15 mood 3 → face 5).
    #[test]
    fn expr_keyed_reads_obey_bounds() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let mt = MoodTables::open(&lib);
        let e = mt.expr(15, 3).expect("EXPR 1503");
        assert_eq!((e.roster, e.mood, e.face, e.word), (15, 3, 5, 2));
        let e0 = mt.expr(7, 1).expect("EXPR 701");
        assert_eq!((e0.roster, e0.mood, e0.face, e0.word), (7, 1, 0, 1));
        assert!(mt.expr(15, 0).is_err(), "1-based: mood 0 aborts");
        assert!(mt.expr(15, 21).is_err(), "beyond the 20-entry array");
        assert!(mt.expr(30, 1).is_err(), "no roster 30 fork");
    }

    /// The residue bindings reproduce the golden-verified outputs verbatim
    /// (the tables moved here from state_ops keep their exact content).
    #[test]
    fn residue_bindings_are_the_moved_tables() {
        assert_eq!(family_binding(20, 2), Some(3));
        assert_eq!(family_binding(15, 2), Some(1));
        assert_eq!(family_binding(7, 12), Some(2));
        assert_eq!(family_binding(10, 1), Some(2));
        // (15,0) => Some(4): the measured listening-pose binding (the
        // gate -0.156 clean) landed after this test - the moved-table
        // content grew by the measured family rows.
        assert_eq!(family_binding(15, 0), Some(4));
        assert_eq!(op_frame_binding(7, 1), Some(40));
        assert_eq!(op_frame_binding(8, 4), Some(4));
        assert_eq!(op_frame_binding(10, 2), Some(41));
        assert_eq!(op_frame_binding(13, 2), None);
        // wave-26 Chuck park rows: the op-4 payload-2 commit rides
        // family 3 to the unmirrored frame 4; the applied op-12 latch
        // (payload 1 = RIGHT vs base LEFT, `base_side_is_right(6)`)
        // draws the +50 twin 6354 — golden park 4641-6471 ×11, NCC
        // 0.992 (chuckmeasure REPORT §0/§3).
        assert_eq!(family_binding(6, 2), Some(3));
        assert_eq!(op_frame_binding(6, 3), Some(4));
        assert_eq!(family_binding(6, 1), None, "unmeasured Chuck family-1 commit keeps the base law");
        assert_eq!(op_frame_binding(6, 1), None);
    }

    /// The descriptor list laws: ACTN 1-based (fetcher literal 7 =
    /// 'ACTN'), POSE 0-based (fetcher literal 8 = 'POSE'); both off the
    /// `base = descriptor's own id × 100` column (`imul ax,ax,0x64` on
    /// `[bp+0xa]` at 1068:0fac/0xffb/0x1049 — NOT the stored +0x24 word).
    #[test]
    fn descriptor_list_id_laws() {
        // ACTN (+0x30): 1-based — fetcher FUN_1070_1bf2 pushes 7 = 'ACTN'.
        assert_eq!(action_list_ids(15, 3), vec![1501, 1502, 1503]);
        assert_eq!(action_list_ids(1, 1), vec![101]);
        assert_eq!(action_list_ids(22, 0), Vec::<i32>::new());
        // POSE (+0x40): 0-based — fetcher FUN_10d0_12ae pushes 8 = 'POSE'.
        assert_eq!(pose_list_ids(15, 3), vec![1500, 1501, 1502]);
        assert_eq!(pose_list_ids(1, 4), vec![100, 101, 102, 103]);
        assert_eq!(pose_list_ids(22, 0), Vec::<i32>::new());
    }
}
