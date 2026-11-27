//! The SoftVoice phonemizer — the full text→phoneme stage behind
//! [`crate::sv::PhonemeSource`].
//!
//! PIPELINE (per SVENG32 driver fn+0x0c @0x1c2067d0: tokenize → word
//! stages → LTS → post):
//! 1. [`commands::strip_commands`] — embedded `[\kw value]` marks →
//!    parameter commands (keyword table byte-exact from SVctl32 §C);
//! 2. words split on spaces; each word walked by [`lts::Lts`] (the
//!    exception lexicon + letter-to-sound database, byte-exact from
//!    SVENG32 .text 0x1c209dd8..0x1c249a40);
//! 3. each word's spelling parsed into tokens ([`stream`]);
//! 4. the 45 allophone rules applied ([`postproc`]);
//! 5. tokens packed into [`PhonemeRecord`]s with REAL codes (L9: the
//!    per-code table SVENG32 .data 0x1c24e918 — names, feature dwords,
//!    formant targets, lo/hi durations; record content law in
//!    [`crate::sv::record`]).
//!
//! NOT YET PORTED (honest gaps, each returns an error when hit):
//! - the number/ordinal/date stage (binary stage .text+0x8120 + the
//!   number pool `[286]=TUW5EY5TIYSIH2KS\`): digits in input → error;
//! - the syllable-position law inside the rules ((SP) is approximated —
//!   [VERIFY-syllable] in postproc.rs).
//!
//! Hollywood High's own path does not reach these: its text is translated by
//! svtran.dll itself, lifted beside the game, and arrives here already
//! spelled ([`SoftVoicePhonemizer::spelled_tokens`]).

pub mod commands;
pub mod lts;
pub mod postproc;
pub mod rules;
pub mod stream;
pub mod tables;

use crate::sv::engine::{PhonemeRecord, PhonemeSource};
use std::sync::atomic::Ordering;

use stream::Token;

/// The SoftVoice phonemizer over the SVENG32 table set — the ENGINE-RING
/// ORACLE's own database (B8 §1: the captured rings ride SVENG32 —
/// banana `BAXNAE5NAH` AE5, hello `/HEH5LOW`, fox `FAAKS`+AA5), matched
/// by the decoded two-stage pool-first law ([`lts::Lts`]: the dictionary
/// stage 0x1c2071e0 first, the small-pool LTS 0x1c206870 second, then
/// the stress assigner 0x1c207760). The 16-bit svtran.dll table set
/// stays reachable via [`lts::Lts::svtran`] for the B2 A/B pins (the
/// pinned delta: 791/908 identical — [`crate::sv::svtran`]).
#[derive(Default)]
pub struct SoftVoicePhonemizer {
    lts: lts::Lts,
}

impl SoftVoicePhonemizer {
    /// A fresh phonemizer (no mutable state beyond deferred-entry counts).
    #[must_use]
    pub fn new() -> Self {
        Self::default()
    }

    /// The full pipeline for one utterance. Returns the token stream and
    /// the applied-rewrite trace (for tests + the readout evidence).
    ///
    /// # Errors
    /// - embedded-command syntax errors (see [`commands`]);
    /// - digits in the input (number stage not ported);
    /// - a character with no LTS coverage at a word position;
    /// - a spelling that cannot be tokenized.
    pub fn phonemize(&self, text: &str) -> Result<(Vec<Token>, Vec<postproc::Rewrite>), String> {
        let (tokens, rewrites, _, _) = self.phonemize_marked(text)?;
        Ok((tokens, rewrites))
    }

    /// [`Self::phonemize`] with the streamer's `{usync N}` marks placed
    /// (MAIN16's `{{usync N}}` as SVTRAN hands them over — see
    /// [`commands::strip_user_sync`]). The third result holds, per placed
    /// mark in text order, the
    /// index in the returned token stream of the first token after the
    /// mark (the chunk the mark introduces); the fourth is the operand of
    /// a mark no phone-yielding chunk follows — one standing after the
    /// text's last such chunk — if there is one.
    ///
    /// A mark arms the NEXT chunk that yields phones: a marker-only chunk
    /// between the mark and its word (a lone comma) is skipped, and a
    /// word that yields nothing (`--`) does not consume it.
    ///
    /// # Errors
    /// [`Self::phonemize`]'s, plus the mark syntax (see
    /// [`commands::strip_user_sync`]).
    pub fn phonemize_marked(
        &self,
        text: &str,
    ) -> Result<(Vec<Token>, Vec<postproc::Rewrite>, Vec<(usize, u16)>, Option<u16>), String> {
        let (plain, cmds) = commands::strip_commands(text)?;
        let _ = cmds; // commands ride along; EngineParams application is the caller's law
        let (plain, usync) = commands::strip_user_sync(&plain)?;
        let mut pending_usync: Option<u16> = None;
        let mut placed: Vec<(usize, u16)> = Vec::new();
        let mut next_mark = 0usize;
        let mut word_offset = 0usize;
        let mut all: Vec<Token> = Vec::new();
        for word in plain.split(' ') {
            // the offset counts every segment, empty ones included: a
            // mark is a space wide, and the spaces around it stay
            let at = word_offset;
            word_offset += word.len() + 1;
            if word.is_empty() {
                continue;
            }
            while next_mark < usync.len() && usync[next_mark].offset <= at {
                pending_usync = Some(usync[next_mark].value);
                next_mark += 1;
            }
            let upper: Vec<u8> = word.bytes().map(|b| b.to_ascii_uppercase()).collect();
            for &b in &upper {
                if b.is_ascii_digit() {
                    return Err(format!(
                        "sv: number stage not ported (SVENG32 .text+0x8120): digit in input {word:?}"
                    ));
                }
                // '.'/'?' survive the slicer ATTACHED to their sentence and
                // enter the ring as the terminator records 1/2 (the
                // 20261104-1129 captures); ',' and '-' ride into the ring
                // as codes 3/4 (the char map 0x1c015ac8)
                if !(b.is_ascii_alphabetic()
                    || matches!(b, b'\'' | b'-' | b',' | b'.' | b'?'))
                {
                    return Err(format!(
                        "sv: unsupported input char {:?} in {word:?}",
                        b as char
                    ));
                }
            }
            // '-' → code 4 (the dash pause marker); split the word so the
            // LTS sees letters only (the map treats '-' as a marker char)
            for (si, sub) in upper.split(|&b| b == b'-').enumerate() {
                if si > 0 {
                    all.push(Token::Mark(4));
                }
                if sub.is_empty() {
                    continue;
                }
                // ',' → code 3 (the comma pause marker); '.'/'?' → the
                // terminator records 1/2 (the ring tail law — the
                // 20261104-1129 captures: '?' = code 2, 140 ms)
                let (sub, marks): (&[u8], Vec<u16>) = match sub.last() {
                    Some(b',') => (&sub[..sub.len() - 1], vec![3]),
                    Some(b'.') => (&sub[..sub.len() - 1], vec![1]),
                    Some(b'?') => (&sub[..sub.len() - 1], vec![2]),
                    _ => (sub, Vec::new()),
                };
                let mut tokens = self.phonemize_word(sub, word)?;
                if !all.is_empty() {
                    all.push(Token::Mark(0));
                }
                if !tokens.is_empty() {
                    if let Some(v) = pending_usync.take() {
                        placed.push((all.len(), v));
                    }
                }
                all.append(&mut tokens);
                for m in marks {
                    all.push(Token::Mark(m));
                }
            }
        }
        // a mark after the last word was never armed
        if next_mark < usync.len() {
            pending_usync = Some(usync[usync.len() - 1].value);
        }
        // a mark no record followed — one after the last phone-yielding
        // chunk, or one the sentence terminator cut off — is the
        // caller's to place on the sentence tail
        let (tokens, rewrites) = postproc::apply(&all)?;
        Ok((tokens, rewrites, placed, pending_usync))
    }

    fn phonemize_word(&self, upper: &[u8], word: &str) -> Result<Vec<Token>, String> {
        if upper.is_empty() {
            return Ok(Vec::new());
        }
        // space-padded matching buffer (the db's inter-entry spaces are
        // word-boundary context)
        let mut text = b" ".to_vec();
        text.extend_from_slice(upper);
        text.push(b' ');
        let mut spelling = String::new();
        let mut cur = 1usize;
        // the stress-assigner gate state: the flag word the driver reads
        // at 0x1c206842-0x1c206859 — a dict-stage match sets it to 2
        // (0x1c207659: no assigner); a small-LTS word keeps the last
        // entry's terminator (bit 0 = `\` → the assigner runs)
        let mut dict_matched = false;
        // the dict stage owns the word only while it keeps matching: a
        // miss hands the WHOLE remaining word to the small LTS (the
        // stage's own no-match exit 0x1c2076be advances the cursor and
        // returns; the driver's LTS call then walks the word)
        let mut dict_alive = true;
        let mut small_term = b'\\';
        while cur < text.len() - 1 {
            // stage order (0x1c206815 → 0x1c206836): the DICTIONARY
            // matcher first, the small-pool LTS second
            if dict_alive {
                if let Some(m) = self.lts.lookup_dict(&text, cur) {
                    spelling.push_str(&m.phonemes);
                    cur += m.consumed;
                    dict_matched = true;
                    continue;
                }
                dict_alive = false;
            }
            let m = self
                .lts
                .lookup(&text, cur)
                .ok_or_else(|| format!("sv: no LTS coverage for {word:?} at offset {}", cur - 1))?;
            spelling.push_str(&m.phonemes);
            small_term = m.terminator;
            cur += m.consumed;
        }
        // the stress assigner (0x1c207760), gated exactly as the driver
        // gates it; the budget = the SVctl32 buffer-room formula
        // (strlen + 10 per chunk, 0x1c012b80-0x1c012bc0) — the emit
        // path consumes it per spelling, the insert per byte
        // ([VERIFY-budget-init]: the game's malloc multiplier is not
        // captured; every gate word fits with room to spare)
        if !dict_matched && small_term == b'\\' {
            let mut budget = (word.len() + 10) as u32;
            // a `false` return (budget exhausted) leaves the LTS
            // spelling unstressed — the binary's error exit drops the
            // word entirely; the port keeps the word, cite [VERIFY-
            // budget-init] for the room the game actually passes
            let _ = lts::insert_first_stress(&mut spelling, 16, &mut budget);
        }
        stream::parse_spelling(&spelling)
    }

    /// Entries skipped for unproven test chars (diagnostic).
    #[must_use]
    pub fn deferred_entries(&self) -> u32 {
        self.lts.deferred.load(Ordering::Relaxed)
    }
}

/// The sentence slicer (SVctl32 0x1c00ea30): one ring per sentence —
/// `.` and `?` terminate a sentence (the slicer advances ctx+8 past
/// them, 0x1c00ea49-0x1c00ea6f) and the terminator RECORD rides the
/// sentence's ring tail (code 1/2 — the 20261104-1129 captures); `@`
/// terminates too (game-side marker, accepted here for parity; '@'
/// stays stripped — no record law captured for it.
///
/// 20261104-1129 capture correction: the TERMINATOR ITSELF is no longer
/// dropped — the engine's ring carries it as a marker record at the
/// sentence end ("Hello, is this Lily?" -> [... IY, 2(140 ms), 1b, 1b],
/// u1 ring; "hello. banana." -> hello's u1 ring ends at the code-1
/// marker + the closing silence pair). The terminator char stays
/// attached to its sentence so the phonemizer can emit Mark(1)/Mark(2).
#[must_use]
pub fn slice_sentences(text: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut cur = String::new();
    for ch in text.chars() {
        match ch {
            '.' | '?' | '@' => {
                if ch != '@' {
                    cur.push(ch); // the terminator record rides the ring
                }
                if !cur.trim().is_empty() {
                    out.push(std::mem::take(&mut cur));
                } else {
                    cur.clear();
                }
            }
            _ => cur.push(ch),
        }
    }
    if !cur.trim().is_empty() {
        out.push(cur);
    }
    out
}

impl PhonemeSource for SoftVoicePhonemizer {
    fn phonemize(&self, text: &str) -> Result<Vec<PhonemeRecord>, String> {
        PhonemeSource::phonemize_marked(self, text).map(|(recs, _, _)| recs)
    }

    fn phonemize_marked(
        &self,
        text: &str,
    ) -> Result<(Vec<PhonemeRecord>, Vec<(usize, u16)>, Option<u16>), String> {
        let (tokens, _, placed, trailing) = self.phonemize_marked(text)?;
        let (recs, placed) = records_marked(&tokens, &placed)?;
        Ok((recs, placed, trailing))
    }

    fn spelled_marked(
        &self,
        text: &str,
    ) -> Result<(Vec<PhonemeRecord>, Vec<(usize, u16)>, Option<u16>), String> {
        let (tokens, placed, trailing) = self.spelled_tokens(text)?;
        let (recs, placed) = records_marked(&tokens, &placed)?;
        Ok((recs, placed, trailing))
    }
}

impl SoftVoicePhonemizer {
    /// A sentence the translator already spelled — svtran.dll's
    /// `SVTextToPhon` buffer — read as the Win16 streamer reads it: one
    /// field per word, a word gap between fields, each field through the
    /// builder's char map ([`stream::parse_spelling`]), so a field's
    /// punctuation rides as the builder's own marks and `)WAXZ` keeps its
    /// linking marker. The marks land as in
    /// [`SoftVoicePhonemizer::phonemize_marked`]: each on the first phone
    /// after it.
    ///
    /// # Errors
    /// The mark syntax, and a character the builder's char map does not know.
    pub fn spelled_tokens(
        &self,
        text: &str,
    ) -> Result<(Vec<Token>, Vec<(usize, u16)>, Option<u16>), String> {
        let (plain, usync) = commands::strip_user_sync(text)?;
        let mut all: Vec<Token> = Vec::new();
        let mut placed: Vec<(usize, u16)> = Vec::new();
        let mut pending_usync: Option<u16> = None;
        let mut next_mark = 0usize;
        let mut at = 0usize;
        for field in plain.split(' ') {
            if field.is_empty() {
                at += 1;
                continue;
            }
            while next_mark < usync.len() && usync[next_mark].offset <= at {
                pending_usync = Some(usync[next_mark].value);
                next_mark += 1;
            }
            let mut tokens = stream::parse_spelling(field)?;
            if !all.is_empty() {
                all.push(Token::Mark(0));
            }
            // only a field with a phone takes the mark
            if let Some(i) = tokens.iter().position(|t| !matches!(t, Token::Mark(_))) {
                if let Some(v) = pending_usync.take() {
                    placed.push((all.len() + i, v));
                }
            }
            all.append(&mut tokens);
            at += field.len() + 1;
        }
        // a mark after the last phone was never armed
        if next_mark < usync.len() {
            pending_usync = Some(usync[usync.len() - 1].value);
        }
        Ok((all, placed, pending_usync))
    }
}

/// Phoneme name → T4 code (L9: the per-code table SVENG32 .data 0x1c24e918,
/// 110 × 26 B; names at +0x00 high-byte-first — see
/// `engine_tables::T4_PHONEMES`).
#[must_use]
pub fn code_by_name(name: &str) -> Option<u16> {
    let name = name.strip_prefix('/').unwrap_or(name); // T4 stores H as "/H"
    super::engine_tables::T4_PHONEMES
        .iter()
        .position(|r| r.name == name || r.name.strip_prefix('/') == Some(name))
        .map(|i| i as u16)
}

/// Port-internal: where the streamer's `{usync N}` marks land in the
/// record stream. No binary counterpart — the Win16 builder writes a
/// marker TOKEN into the record's stream instead (svtts.dll `1:34D9`);
/// the port carries the placement beside the records and the expander
/// sets the marker flag on the record's first frame (see
/// `crate::sv::fn08::emit_utterance_marked`). A mark lands on the next
/// record written with a non-zero code: the code-0 word-gap pad the
/// builder inserts first is skipped by the expander and would lose it.
#[derive(Default)]
struct UserSyncPlacer {
    /// `(token index, operand)` marks in token order, and the next to arm.
    armed: Vec<(usize, u16)>,
    next: usize,
    /// The operand waiting for its record.
    pending: Option<u16>,
    /// `(record index, operand)` in record order.
    placed: Vec<(usize, u16)>,
}

impl UserSyncPlacer {
    /// Arm the marks standing before token `ti`.
    fn arm(&mut self, ti: usize) {
        while self.next < self.armed.len() && self.armed[self.next].0 <= ti {
            self.pending = Some(self.armed[self.next].1);
            self.next += 1;
        }
    }

    /// A record with this code is about to land at `index`.
    fn landing(&mut self, index: usize, code: u16) {
        if code != 0 {
            if let Some(v) = self.pending.take() {
                self.placed.push((index, v));
            }
        }
    }
}

/// The '(' marker's slot-pending writer: OR the pending 0x800 (0x1c0073d8)
/// into the record and clear the pending word — the builder ORs it into the
/// NEXT record slot and the write block never clears flags. Also the one
/// door every single-record write passes: the user-sync placement hooks it.
fn push_pending(
    out: &mut Vec<PhonemeRecord>,
    pending: &mut u32,
    placer: &mut UserSyncPlacer,
    mut rec: PhonemeRecord,
) {
    rec.flags |= *pending;
    *pending = 0;
    placer.landing(out.len(), rec.code);
    out.push(rec);
}

/// [`records_marked`] with no marks placed.
pub fn records(tokens: &[Token]) -> Result<Vec<PhonemeRecord>, String> {
    records_marked(tokens, &[]).map(|(recs, _)| recs)
}
/// Pack the token stream into phoneme records with REAL codes — the B9
/// ring law (the captured engine rings are the oracle): stress digits and
/// quote marks FOLD into the preceding vowel's `+0x10` (the builder
/// 0x1c0072b3-0x1c0072d8: write the digit value iff the previous record's
/// T1 bit 0x1000_0000 is set, emit NO record) — the five captured rings
/// carry no marker records; unstressed records keep the calloc-zero
/// stress 0 (the engine ring shows 0 everywhere except the marked vowel);
/// spaces are code 0 (the char map 0x1c015ac8 `' '`→0 — T1[0x00]
/// 0x0410_0000 carries the allocator's no-render bit, so they occupy the
/// ring/window but emit no events). Durations stay 0 — the fn+0x04
/// expander writes them ([`crate::sv::frames::SvFrameExpander`]). The
/// '(' / ')' / '-' / ':' markers follow the builder's marker block
/// (0x1c007399-0x1c00740a — see the match arms below).
///
/// # Errors
/// A token whose name has no T4 record (e.g. an allophone the code table
/// does not list) — honest failure, never a guessed code.
pub fn records_marked(
    tokens: &[Token],
    usync_at: &[(usize, u16)],
) -> Result<(Vec<PhonemeRecord>, Vec<(usize, u16)>), String> {
    fn fold_stress(out: &mut [PhonemeRecord], stress: u16) {
        // 0x1c0072b3-0x1c0072d8: write the digit value into +0x10 and OR
        // 0x30 into +0x16 iff the previous record is a vowel (T1 bit
        // 0x1000_0000); NO record is emitted either way. The 0x30 pair is
        // what the syllable pass harvests (the &0x20 test) and spills
        // forward — every stressed vowel in the five rings reads
        // 0x30|pass-bits (EH5 0x70, EY4 0x7c, AA5 0x3c).
        if let Some(prev) = out.last_mut() {
            let feat = crate::sv::engine_tables::t1_feature(u32::from(prev.code));
            if feat & 0x1000_0000 != 0 {
                prev.stress = stress;
                prev.flags |= 0x30;
            }
        }
    }
    let mut out = Vec::new();
    // B9: every word-INITIAL phone carries the +0x16 word-boundary bit
    // 0x100 in all five captured rings (hello /H 0x1f0, banana B 0x1c0,
    // cafe K 0x1c0, cabana KX 0x1c0, fox F 0x1b0); a word gap is the
    // Mark(0) space record the splitter emits between words. The builder
    // instruction that ORs it is not yet pinned
    // [VERIFY-flag-0x100-writer: the capture side is byte-exact, the
    // writer is a word-boundary pass in SVctl32's builder].
    /// THE R-COLOR MERGE (SVctl32 0x1c00740c-0x1c00748d, decoded from the
    /// pristine DLL 2026-11-05 against the engine capture "Unfortunately
    /// the fortune counted."): an R record (char-map code 0x36) whose
    /// PREVIOUS record is one of the five vowels {IY 9, EH 13, AA 17,
    /// OW 39, UW 41} never lands — the builder POPS the vowel slot
    /// (`dec word[ebp+0xe]; sub edi,0x1a`) and writes the r-colored row
    /// in its place (selector table 0x1c007688 → jump arms 0x2b/0x2d/
    /// 0x2f/0x31/0x33), the slot KEEPING its folded stress and flags
    /// (the write block rewrites only code/ctx/class; +0x10/+0x16 stay).
    /// Capture pin: "fortun-" = F OH5 R → F OWR(49) stress 5 dur 165.
    /// All other prev codes take the default arm (R unchanged). The
    /// binary's quote-pending exclusion ([esp+0x1c], 0x1c007421) has no
    /// port-side pending state to consult — the quote markers fold at
    /// parse time, so the merge always applies here.
    fn try_r_color(out: &mut [PhonemeRecord]) -> bool {
        const R_COLOR: [(u16, u16); 5] =
            [(9, 43), (13, 45), (17, 47), (39, 49), (41, 51)];
        if let Some(prev) = out.last() {
            if let Some(&(_, row)) = R_COLOR.iter().find(|&&(v, _)| v == prev.code) {
                let p = out.last_mut().expect("just checked");
                p.code = row;
                p.context = crate::sv::engine_tables::t4_feature(row);
                return true;
            }
        }
        false
    }
    let mut word_start = true;
    // THE '(' MARKER PENDING (SVctl32 0x1c0073d8): '(' writes NO record —
    // it ORs 0x800 into the flags of the NEXT record the builder writes
    // (`or dword ptr [edi + 0x16], 0x800` — edi is the slot the next
    // record lands in, and the write block only ORs flags, never clears).
    let mut pending_builder_flags: u32 = 0;
    // B9: the word-final consonant release — every captured ring whose
    // last phone is a consonant carries the trailing 0x1c record (fox
    // KX·S, bus B·AH·S, kit K·IH·T, bid B·IH·D, cab K·AE·B, kick K·IH·K,
    // tip T·IH·P, wish W·IH·SH — rings {word}_0_h1, all 0x1c dur 81 ms,
    // flags pass-written); the vowel-final rings (banana ·AH, cafe ·EY,
    // hello ·OW, cabana ·AH) carry none. Class test = the T1 vowel bit
    // 0x1000_0000 (the fold_stress class bit: AA set, S/T/KX/B/D/P/SH
    // clear); pause/silence codes are not phones. The writer instruction
    // in SVctl32's builder is not yet pinned [VERIFY-word-end-0x1c-writer;
    // the ring captures pin the law, and multi-word placement is
    // unverified — every word end takes the release here
    // [VERIFY-word-end-0x1c-multiword]]. Duration rides the expander
    // (0x1c row lo 70; captures read 81).
    fn word_final_consonant(out: &[PhonemeRecord]) -> bool {
        match out.last() {
            Some(r) => {
                // codes 1/2 = the sentence terminator records (the
                // 20261104-1129 captures: the '?'-ring ends [2(140), 1b,
                // 1b] — no release, no statement tail after the marker)
                !matches!(r.code, 0 | 1 | 2 | 3 | 4 | 0x1b | 0x1c | 0xff)
                    && crate::sv::engine_tables::t1_feature(u32::from(r.code))
                        & 0x1000_0000
                        == 0
            }
            None => false,
        }
    }
    let mut placer = UserSyncPlacer { armed: usync_at.to_vec(), ..UserSyncPlacer::default() };
    for (ti, t) in tokens.iter().enumerate() {
        placer.arm(ti);
        let cons;
        let name = match t {
            Token::Vowel(v, s) => {
                let code = code_by_name(v).ok_or_else(|| {
                    format!("sv: phoneme {v:?} has no T4 record (code-table gap)")
                })?;
                // the stress digit rides attached (s) — the fold writes it
                // into THIS vowel's +0x10 + flags 0x30 (0x1c0072b3); the
                // engine emits no digit record.
                let mut rec = record_with(code, u16::from(s.unwrap_or(0)));
                if s.is_some() {
                    rec.flags |= 0x30;
                }
                if rec.code == 0x36 && try_r_color(&mut out) {
                    word_start = false;
                    continue;
                }
                if word_start {
                    rec.flags |= 0x100;
                    word_start = false;
                }
                push_pending(&mut out, &mut pending_builder_flags, &mut placer, rec);
                continue;
            }
            Token::Cons(c) => {
                cons = c.to_string();
                cons.as_str()
            }
            Token::Syllabic(s) => s.as_str(),
            Token::Allophone(a) => {
                // the 45-rule outputs are SPELLING text (the binary's rule
                // stage rewrites the string; the builder's pair walk then
                // reads it — e.g. "AXP" = AX(23) + P, "KX" = K + X-skip).
                // A direct T4 row wins when one exists (KX 0x55, LX 0x1e,
                // RX 0x1d — the builder's char map 0x1c015ac8 codes); the
                // L9/B8 X-skip decomposition destroyed those codes.
                if let Some(code) = code_by_name(a) {
                    let mut r = record_with(code, 0);
                    if r.code == 0x36 && try_r_color(&mut out) {
                        word_start = false;
                        continue;
                    }
                    if word_start {
                        r.flags |= 0x100;
                        word_start = false;
                    }
                    push_pending(&mut out, &mut pending_builder_flags, &mut placer, r);
                    continue;
                }
                let sub = stream::parse_spelling(a).map_err(|e| {
                    format!("sv: allophone {a:?} does not decompose: {e}")
                })?;
                let mut recs = records(&sub)?;
                if let Some(first) = recs.first_mut() {
                    first.flags |= pending_builder_flags;
                    pending_builder_flags = 0;
                }
                if let Some(first) = recs.first() {
                    placer.landing(out.len(), first.code);
                }
                out.extend(recs);
                continue;
            }
            Token::Mark(code) => {
                if *code == 0 {
                    // THE WORD-GAP LAW (run 20261104-1314, the pre-pass ring
                    // captures at the syllable-pass entry 0x1c00ecb0): the
                    // engine's pre-pass ring carries NO word-final-vowel
                    // marks (IX/IH/IY flags 0x0000) — the 0x08/0x04 pairs
                    // the final rings carry are WRITTEN BY THE FLAG PASS
                    // ITSELF (the sonorant branch at the marker records:
                    // the comma/pad/'?'/code-4 are all sonorant-class, and
                    // its `or [edi],8` + the 0x04 run land exactly there —
                    // hand-verified against helloLily/hello/mhv). The old
                    // builder stamps (word-final 0x08, the ring-tail
                    // 0x8|0x4 segment stamp) pre-seeded bits the engine
                    // only acquires mid-pass — both removed; the word-start
                    // 0x100 reset stays (0x100 is inert to the pass's masks
                    // and present in the finals).
                    word_start = true;
                    // THE WORD-GAP PAD: the engine's ring carries a code-0
                    // record at EVERY Mark(0) word join (helloLily: IX Z Q 0
                    // DH IH S 0 L; mhv: pads at mother|have, have|five,
                    // moving|heavy, heavy|vans) — EXCEPT where a boundary
                    // record already sits: the comma join renders [OW , IX]
                    // with NO pad (the comma consumes the gap; helloLily
                    // ring[9] = the comma, ring[10] = IX directly). The pad
                    // is code 0, dur 0, stress 0, flags 0; its T1 row
                    // (t1[0] = 0x04100000) is SONORANT-class, so the flag
                    // pass's sonorant branch fires on it and resets the
                    // per-word walk state (m18/edx/ecx) — the missing pads
                    // were the mid-sentence flag divergence's root. The pad
                    // is no-render (t1 byte2 bit 0x10) and takes the
                    // fn+0x04 window in as any record; the emitter and the
                    // contour reader skip it (code 0 / 0-duration frames).
                    if !matches!(out.last().map(|r| r.code), Some(1..=3)) {
                        push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(0, 0));
                    }
                    continue;
                }
                match *code {
                    // stress digits 95-103 fold into the preceding vowel
                    // (0x1c0072b3: digit value -> +0x10 iff T1 bit
                    // 0x1000_0000; NO record — the rings carry none)
                    d @ 95..=103 => {
                        fold_stress(&mut out, d - 94);
                        continue;
                    }
                    // quote codes 0x68/0x69 write stress 5/2 (B8 §4)
                    0x68 => {
                        fold_stress(&mut out, 5);
                        continue;
                    }
                    0x69 => {
                        fold_stress(&mut out, 2);
                        continue;
                    }
                    // THE '(' / ')' BUILDER MARKERS (SVctl32
                    // 0x1c0073cc-0x1c00740a): both write NO record (each
                    // path ends `xor ecx,ecx`, and 0x1c007492
                    // `test ecx,ecx; je 0x1c00756b` skips the write).
                    //
                    // '(' 0x1c0073d8 `or dword ptr [edi + 0x16], 0x800`:
                    // the NEXT record's flags take 0x800 (the write block
                    // only ORs flags — 0x1c0074f8 — never clears).
                    //
                    // ')' 0x1c0073e1-0x1c007403: the LINKING bit 0x1000,
                    // written backward. prev = the last written record;
                    // T1[prev] byte3 bit 0x04 (0x0400_0000):
                    //   clear          -> flags(prev) |= 0x1000
                    //                    (0x1c007403 `or [edi-0x4],0x1000`)
                    //   set, code 0 (the word-gap pad) -> flags(prev-1)
                    //                    |= 0x1000 (0x1c0073fa
                    //                    `or [edi-0x1e],0x1000`)
                    //   set, code != 0 -> nothing (0x1c0073f5
                    //                    `test cx,cx; jne`)
                    //
                    // THE OWNER'S "am" DEFECT: the `[AM] =)AEM\`` A-dictionary
                    // entry's ')' rode into the ring as a rendered code-6
                    // record, so "I am the pusher robot" read the fn+0x04
                    // windows through the code-6 record instead of the gap
                    // pad and AY lost the linking bits. Engine p00: AY
                    // 320 ms / flags 0x11bc (0x1b8 + 0x1000, then the
                    // syllable pass's 0x1000 probe adds the 0x4 long-base
                    // bit and the sonorant 0x80) and AE 88 ms / 0x188; the
                    // port pre-fix: AY 221 / 0x1b8, AE 108 / 0x108 — the
                    // owner's W-glide render.
                    5 => {
                        pending_builder_flags |= 0x800;
                        continue;
                    }
                    6 => {
                        if let Some(last) = out.last().map(|r| r.code) {
                            if crate::sv::engine_tables::t1_feature(u32::from(last))
                                & 0x0400_0000
                                == 0
                            {
                                let n = out.len();
                                out[n - 1].flags |= 0x1000;
                            } else if last == 0 && out.len() >= 2 {
                                let n = out.len();
                                out[n - 2].flags |= 0x1000;
                            }
                        }
                        continue;
                    }
                    // THE '-'/':' PAD-CLASS POP (0x1c007399-0x1c0073c8):
                    // the marker is itself pad-class (T1[4]/T1[7] byte3 bit
                    // 0x04 set); when the LAST record is pad-class too, the
                    // builder POPS it (`dec word ptr [ebp + 0xe]; sub edi,
                    // 0x1a` at 0x1c0073bc-0x1c0073c0) before writing the
                    // marker record — the hyphen/colon REPLACES the gap
                    // pad. No captured ring carries a '-' or ':' specimen;
                    // the pop is instruction-pinned only.
                    4 | 7 => {
                        if let Some(last) = out.last().map(|r| r.code) {
                            if crate::sv::engine_tables::t1_feature(u32::from(last))
                                & 0x0400_0000
                                != 0
                            {
                                out.pop();
                            }
                        }
                    }
                    // THE COMMA-PHRASE RELEASE (mhv capture, 20261104-1129:
                    // "five" renders [V(51) 1c(81) ,(200)] — the word-final
                    // consonant takes the 0x1c release AT A PHRASE END, not
                    // only at the sentence end; plain word ends stay bare —
                    // "have" V keeps no release (mhv ring[09] V 37, then F).
                    3 if word_final_consonant(&out) => {
                        push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(0x1c, 0));
                        push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(3, 0));
                        continue;
                    }
                    _ => {}
                }
                // THE PRE-TERMINATOR RELEASE (the seal capture, run
                // 20261104-1727): "…little shit?" renders [T(64) 1c(81)
                // ?(140)] — the word-final consonant takes the 0x1c
                // release BEFORE the terminator record. The pinned
                // negative: helloLily ends in the vowel IY — no release
                // ([IY(0xcc) ?(140)]). The old law skipped the release on
                // every terminated sentence (the last record was already
                // the '?' itself by the time the final law ran).
                if matches!(code, 1 | 2) && word_final_consonant(&out) {
                    push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(0x1c, 0));
                }
                push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(*code, 0));
                continue;
            }
        };
        let code = code_by_name(name).ok_or_else(|| {
            format!("sv: phoneme {name:?} has no T4 record (code-table gap)")
        })?;
        // consonants/syllabics keep the calloc-zero stress 0 — the rings
        // show 0 on every unmarked record (the port's old neutral-4 default
        // flipped the STRESS[4] pct/override laws the binary leaves off).
        let mut rec = record_with(code, 0);
        if rec.code == 0x36 && try_r_color(&mut out) {
            word_start = false;
            continue;
        }
        if word_start {
            rec.flags |= 0x100;
            word_start = false;
        }
        push_pending(&mut out, &mut pending_builder_flags, &mut placer, rec);
    }
    // The sentence-final release (the same law at the stream end) —
    // ACTIVE since the 0x1c render chain landed (this run): the engine
    // inserts the 0x1c after every consonant-final word (rings
    // fox/bus/kit/bid/cab/kick/tip/wish — all 0x1c dur 81 ms;
    // vowel-final rings carry none) and renders it (the fox table's
    // 10-event 0x1c run, slot capture h06). The render chain: the
    // release record's AV target is 0 — the AV-zero gate 0x1c2031ff-
    // 0x1c20320f fires on R+1 code (the ring tail rides 0x1b/0x1c
    // neighbours) and the T4 row 0x1c itself carries AV byte 0 — and
    // the DSP window consumes the release record's slot record like
    // any other (the h06 capture's full 17-slot dump is byte-exact in
    // the port). Multi-word placement is the Mark(0) site above;
    // [VERIFY-word-end-0x1c-writer] and [VERIFY-word-end-0x1c-multiword]
    // stand on the SVctl32 builder instruction.
    // THE COMMA-PHRASE-FINAL MONOSYLLABLE PROMOTION (the seal capture,
    // run 20261104-1727): "…about me, you…" — the phrase's last word
    // "me" is ONE vowel record at LTS stress 0; the engine ring carries
    // IY stress 4, flags 0x3c (= the 0x30 fold + the 0x8|0x4 pair) and
    // the word-initial M flags 0x1b0 = 0x180|0x30 — the promotion folds
    // stress 4 into the vowel and ORs 0x30 into the word's first record.
    // Pinned negatives: mhv "five," (a monosyll but already AY5 —
    // unchanged), lilly "Hello," (the phrase-final word "Hello" has two
    // vowels — polysyll, unchanged), seal "shit?" (IH5 already stressed).
    // Comma-final only: every captured sentence-final phrase is a no-op
    // under the same test, and no sentence-final unstressed-monosyll
    // specimen exists [VERIFY-phrase-promotion-sentence-end].
    let is_vowel_rec =
        |r: &PhonemeRecord| crate::sv::engine_tables::t1_feature(u32::from(r.code)) & 0x1000_0000 != 0;
    for comma in 0..out.len() {
        if out[comma].code != 3 {
            continue;
        }
        // the word = the records back to the word-initial 0x100 flag,
        // skipping a phrase-final 0x1c release (mhv "five" V 1c ,)
        let mut end = comma;
        if end > 0 && out[end - 1].code == 0x1c {
            end -= 1;
        }
        let mut start = end;
        loop {
            if start == 0 {
                break;
            }
            let prev_code = out[start - 1].code;
            let prev_flags = out[start - 1].flags;
            if prev_code == 3 {
                break; // the phrase start
            }
            start -= 1;
            if prev_flags & 0x100 != 0 {
                break; // the word-initial record is now included
            }
        }
        let word = &out[start..end];
        let vowels: Vec<usize> = word
            .iter()
            .enumerate()
            .filter(|(_, r)| is_vowel_rec(r))
            .map(|(i, _)| i)
            .collect();
        if vowels.len() != 1 || word[vowels[0]].stress != 0 {
            continue;
        }
        let vi = start + vowels[0];
        out[vi].stress = 4;
        out[vi].flags |= 0x30;
        out[start].flags |= 0x30;
    }
    if word_final_consonant(&out) {
        push_pending(&mut out, &mut pending_builder_flags, &mut placer, record_with(0x1c, 0));
    }
    Ok((out, placer.placed))
}

/// The per-sentence ring skeleton (fn0c-stream-law §3, the builder's
/// pre-fill 0x1c007021-0x1c0070e5 + tail 0x1c00758a-0x1c007661): two code-0
/// records, two code-0x1b silences with duration pre-fill 0x50, then the
/// sentence's records, then the tail — last code 0 → 4, a voiced-final
/// append of code 4, and two more 0x1b silences. The builder's 0xff
/// TERMINATOR RECORD is the driver walk's stopper (0x1c007dc8) — fn+0x08's
/// call on it merely re-arms the init and emits nothing, and the port's
/// [`super::fn08::emit_utterance`] appends the terminator EVENT itself, so
/// the record is intentionally not included here (the frame expander's own
/// 0xff pad records supply the R±2 window slots).
#[must_use]
pub fn ring(mut recs: Vec<PhonemeRecord>) -> Vec<PhonemeRecord> {
    let mut out = Vec::with_capacity(recs.len() + 10);
    // B9: the builder's prefix is pad, 0, 1b(0x50), 1b(0x50), 0 — FIVE
    // records (0x1c007021-0x1c0070e5; [ebp+0xe] = 5) with a trailing code-0
    // record AFTER the silence pair. The pad lives in the expander, so the
    // port emits ring[1..5] here. The trailing 0 is what gives every
    // word-initial consonant code(B-1) = 0 in the fn+0x04 window (the
    // 85%-law skip — banana B 69 ms, cafe K 62 ms, fox F 82 ms all read
    // that zero) and the 0x82 flag-pass anchor stays ring[5] = phone0.
    for code in [0u16, 0x1b, 0x1b, 0] {
        let mut r = record_with(code, 0);
        if code == 0x1b {
            r.duration_ms = 0x50; // the builder's pre-fill (0x1c00707d/0x1c0070a5)
        }
        out.push(r);
    }
    // last-record normalization: code 0 → 4 (0x1c0075b1)
    if let Some(last) = recs.last_mut() {
        if last.code == 0 {
            last.code = 4;
        }
    }
    out.append(&mut recs);
    // THE TERMINATED-SENTENCE TAIL (the 20261104-1129 captures): a '.'
    // sentence ends [.., OW(0xcc), 1(140), 1b, 1b] and a '?' sentence
    // [.., IY(0xcc), 2(140), 1b, 1b] — the terminator record REPLACES the
    // statement tail entirely: no 1c release, no voiced-final code-4
    // (engine helloLily u1 / hellobanana u1; the unterminated pangram
    // keeps [1c, 4] and the gate words keep their rings — untouched).
    let terminated = matches!(out.last().map(|r| r.code), Some(1 | 2));
    // voiced-final append of code 4 (0x1c0075c2-0x1c0075e0; the port models
    // the voiced test on T1 byte3 bit 0x10)
    if !terminated {
        if let Some(last) = out.last() {
            let feat = super::engine_tables::t1_feature(u32::from(last.code));
            let voiced = feat & 0x0010_0000 == 0 && last.code != 0x1b && last.code != 0;
            if voiced {
                out.push(record_with(4, 0));
            }
        }
    }
    // B9 finalization: the WORD-FINAL vowel carries the phrase-final pair
    // 0x8|0x4 in all five captured rings (hello OW 0xcc, banana AH 0x4c,
    // cafe EY4 0x7c, cabana AH 0x4c, fox AA5 0x3c) — the fn+0x04 chain
    // consumes both bits (flags&4 -> base 130; flags&8 skips the 0.85x
    // law) and every one of those five durations hand-verifies through the
    // THE SEGMENT-STAMP REMOVAL (run 20261104-1314): the old B9
    // finalization here stamped every code-0-delimited segment's last
    // vowel with the phrase-final pair 0x8|0x4
    // ([VERIFY-flag-0xc-writer]). The pre-pass ring captures (the
    // syllable-pass entry 0x1c00ecb0) show the engine's ring carries NO
    // such bits — the pairs the final rings carry are written by the flag
    // pass's sonorant branch at the marker records (comma/pad/'?'/code-4,
    // all sonorant-class: `or [edi],8` + the 0x04 run — hand-verified
    // against helloLily/hello/mhv, e.g. hello's OW 0xcc = 0xc0(smear) +
    // 0x8 + 0x4(code-4 run) + 0x80, all in-pass).
    // two closing silences (0x1c007604-0x1c00761f); the FIRST one carries
    // the 0x100 word-boundary bit in all five captured rings
    // [VERIFY-flag-0x100-writer]
    out.push(record_with(0x1b, 0));
    out.last_mut().expect("just pushed").flags |= 0x100;
    out.push(record_with(0x1b, 0));
    out
}

/// Build one record with the cited field packing (raw mirrors the +0x0c /
/// +0x10 / +0x12 offsets; the pointer fields +0x00/+0x04/+0x08 are
/// engine-runtime values the port does not synthesize). B9: the builder
/// stores the record's T4 feature dword at +0x12 (SVctl32 0x1c0074b3
/// `mov edx,[t4 + code*26 + 2]; mov [edi+0x12],edx`) — the syllable pass
/// and the ring captures carry it, so the port does too.
#[must_use]
pub fn record_with(code: u16, stress: u16) -> PhonemeRecord {
    use crate::sv::record::field as f;
    let mut raw = [0u8; crate::sv::record::RECORD_STRIDE];
    raw[f::CODE..f::CODE + 2].copy_from_slice(&code.to_le_bytes());
    raw[f::STRESS..f::STRESS + 2].copy_from_slice(&stress.to_le_bytes());
    let mut rec = PhonemeRecord::from_raw(&raw);
    rec.context = crate::sv::engine_tables::t4_feature(code);
    rec
}

#[cfg(test)]
mod tests {
    use super::*;
    use stream::to_spelling;

    fn tokens(text: &str) -> String {
        let (t, _) = SoftVoicePhonemizer::new().phonemize(text).expect("phonemize");
        to_spelling(&t)
    }

    #[test]
    fn lexicon_word_full_pipeline() {
        // "cafe" → LTS [CAFE]=KAEFEY4 → tokens; no rule fires on this stream
        assert_eq!(tokens("cafe"), "KAEFEY4");
    }

    #[test]
    fn flapping_word() {
        // water -> LTS WAO4TER; T between stressed vowel and unstressed
        // ER flaps to DX (rule VA 0x1c24cab8).
        let t = tokens("water");
        assert_eq!(t, "WAO4DXER");
    }

    #[test]
    fn digits_are_an_honest_error() {
        let err = SoftVoicePhonemizer::new().phonemize("call 911").unwrap_err();
        assert!(err.contains("number stage not ported"), "{err}");
    }

    #[test]
    fn embedded_commands_strip_and_flow() {
        let (t, _) = SoftVoicePhonemizer::new()
            .phonemize("[\\rate 200] cafe")
            .expect("commands strip");
        assert_eq!(to_spelling(&t), "KAEFEY4");
    }

    #[test]
    fn records_carry_real_t4_codes_and_stress() {
        let (t, _) = SoftVoicePhonemizer::new().phonemize("cafe").unwrap();
        let recs = records(&t).expect("records");
        // B9 ring law: K, AE, F, EY — NO digit marker record (the fold
        // 0x1c0072b3-0x1c0072d8 writes the vowel's +0x10 + flags 0x30 and
        // emits nothing; the captured rings carry no marker records).
        assert_eq!(recs.len(), 4);
        assert_eq!(recs[0].code, 0x54); // K
        assert_eq!(recs[1].code, 0x0f); // AE
        assert_eq!(recs[2].code, 0x43); // F
        assert_eq!(recs[3].code, 0x1f); // EY
        assert_eq!(recs[3].stress, 4); // the folded digit
        assert_eq!(recs[3].flags & 0x30, 0x30); // the fold's 0x30 pair
        assert_eq!(recs[0].stress, 0); // calloc-zero defaults
        assert_eq!(recs[0].flags & 0x100, 0x100); // the word-start bit
        assert!(recs.iter().all(|r| r.duration_ms == 0)); // expander fills
        // raw mirrors the pinned layout: code at +0x0c LE
        assert_eq!(recs[0].raw[0x0c], 0x54);
        assert_eq!(recs[0].raw[0x0d], 0x00);
        assert_eq!(recs[0].raw[0x10], 0); // stress
    }

    #[test]
    fn ring_carries_the_skeleton_law() {
        // fn0c-stream-law §3: pre-fill 2×code-0 + 2×code-0x1b (dur 0x50),
        // the sentence records, the voiced-final code-4 append, two 0x1b —
        // the 0xff terminator record is the driver walk's stopper and the
        // port's emit_utterance appends the terminator event itself
        // (0x1c007021-0x1c0070e5 / 0x1c00758a-0x1c007661).
        let recs = records(&SoftVoicePhonemizer::new().phonemize("cafe").unwrap().0)
            .expect("records");
        let ring = ring(recs);
        // B9 builder law: the prefix is pad-expander + [0, 1b(0x50),
        // 1b(0x50), 0] — FIVE records in the binary (0x1c007021-0x1c0070e5,
        // [ebp+0xe] = 5) with a trailing code-0 AFTER the silence pair —
        // then 4 sentence records + the voiced-final 4 + two closing 1b.
        assert_eq!(ring.len(), 11);
        assert_eq!(ring[0].code, 0);
        assert_eq!(ring[1].code, 0x1b);
        assert_eq!(ring[1].duration_ms, 0x50);
        assert_eq!(ring[2].duration_ms, 0x50);
        assert_eq!(ring[3].code, 0); // the trailing prefix zero (0x1c0070b8)
        assert_eq!(ring[4].code, 0x54); // the first real record
        assert_eq!(ring[8].code, 4); // the voiced-final append (EY is voiced)
        assert_eq!(ring[9].code, 0x1b);
        assert_eq!(ring[9].flags & 0x100, 0x100); // the captured tail bit
        assert_eq!(ring[10].code, 0x1b);
    }

    #[test]
    fn the_linking_marker_writes_no_record_and_links_backward() {
        // "[AM] =)AEM`" after "I": the ')' is the builder's LINKING marker
        // (0x1c0073cc-0x1c00740a): NO record, and the 0x1000 linking bit
        // lands on the record BEFORE the gap pad (0x1c0073fa — prev is
        // the pad, T1[0] byte3 bit 0x04 set). "I am the pusher robot."
        // pins the engine side (the am_ring gate: AY 320 ms / 0x11bc,
        // AE 88 / 0x188); here the builder-exit state.
        let (t, _) = SoftVoicePhonemizer::new().phonemize("I am").unwrap();
        let recs = records(&t).expect("records");
        assert!(recs.iter().all(|r| r.code != 6), "the ')' must not render");
        let ay = recs.iter().find(|r| r.code == 33).expect("AY");
        assert_eq!(ay.flags & 0x1000, 0x1000); // the linking bit
        assert_eq!(ay.flags & 0x30, 0x30); // the stress-3 fold
        // the gap pad still sits between AY and AE (the binary pops
        // nothing — the ')' branch only ORs)
        let i_ay = recs.iter().position(|r| r.code == 33).unwrap();
        assert_eq!(recs[i_ay + 1].code, 0);
        assert_eq!(recs[i_ay + 2].code, 15); // AE
        assert_eq!(recs[i_ay + 2].flags & 0x100, 0x100); // the word-start bit
    }

    #[test]
    fn the_open_marker_pends_0x800_onto_the_next_record() {
        // 0x1c0073d8: '(' writes no record and ORs 0x800 into the NEXT
        // record's flags. No LTS db entry emits '(' (only ')' — [AM] /
        // [AREN'T]); the arm is instruction-pinned for law completeness,
        // driven here on a synthetic stream.
        let toks = vec![
            Token::Cons('S'),
            Token::Mark(5),
            Token::Vowel("AE".to_string(), None),
        ];
        let recs = records(&toks).expect("records");
        assert_eq!(recs.len(), 2);
        assert_eq!(recs[1].code, 15);
        assert_eq!(recs[1].flags & 0x800, 0x800);
    }

    #[test]
    fn the_hyphen_replaces_the_gap_pad() {
        // 0x1c007399-0x1c0073c8: '-' and ':' are pad-class markers; when
        // the last record is pad-class the builder POPS it before writing
        // the marker record. No captured ring carries a specimen —
        // instruction-pinned only.
        let toks = vec![
            Token::Vowel("AX".to_string(), None),
            Token::Mark(0),
            Token::Mark(4),
            Token::Vowel("AE".to_string(), None),
        ];
        let recs = records(&toks).expect("records");
        assert_eq!(recs.len(), 3); // the pad popped, '-' written in place
        assert_eq!(recs[1].code, 4);
        assert_eq!(recs[2].code, 15);
    }
}

#[cfg(test)]
mod fixture_corpus {
    //! G1 hand-trace fixture corpus: every expectation is derived from the
    //! binary's own database entries (cited VAs) + the 45 rule texts — the
    //! decomp-annotation fallback for the unavailable Windows oracle.
    use super::stream::to_spelling;
    use super::*;

    fn stream(text: &str) -> String {
        let (t, _) = SoftVoicePhonemizer::new().phonemize(text).expect(text);
        to_spelling(&t)
    }

    #[test]
    fn g1_fixture_corpus() {
        // LTS-STAGE equality (the strongest oracle-free evidence: the
        // binary's own db entries, cited VAs):
        let lts = lts::Lts::default();
        let text = |w: &str| {
            let mut v = b" ".to_vec();
            v.extend_from_slice(w.to_ascii_uppercase().as_bytes());
            v.push(b' ');
            v
        };
        let walk = |lts: &lts::Lts, w: &str| {
            let t = text(w);
            let mut cur = 1;
            let mut out = String::new();
            let mut dict_alive = true;
            while cur < t.len() - 1 {
                // the driver's stage order: the dictionary matcher first,
                // until it misses — then the small LTS owns the word
                if dict_alive {
                    if let Some(m) = lts.lookup_dict(&t, cur) {
                        out.push_str(&m.phonemes);
                        cur += m.consumed;
                        continue;
                    }
                    dict_alive = false;
                }
                let m = lts.lookup(&t, cur).expect(w);
                out.push_str(&m.phonemes);
                cur += m.consumed;
            }
            out
        };
        assert_eq!(walk(&lts, "cafe"), "KAEFEY4"); // [CAFE] @0x1c215efa
        assert_eq!(walk(&lts, "cabana"), "KAXBAE5NAH"); // @0x1c215e0a
        assert_eq!(walk(&lts, "water"), "WAO4TER");

        // PIPELINE (LTS + allophone rules): no rule fires on "cafe"'s
        // stream, so the final stream keeps the db spelling.
        assert_eq!(stream("cafe"), "KAEFEY4");
        // "water": the flap rule (DX <== VOWEL /T/ (SP) VOWEL & ~STRESS,
        // VA 0x1c24cab8) rewrites T -> DX in the final stream.
        assert_eq!(stream("water"), "WAO4DXER");
        // multi-word: Break between words.
        assert_eq!(stream("cafe water"), "KAEFEY4 WAO4DXER");
        // "cabana": KX fires (rule 0x1c24c990 KX <== /K/ MID — AX is in
        // the port's MID membership [VERIFY-class]); the rest is the db
        // spelling.
        assert_eq!(stream("cabana"), "KXAXBAE5NAH");
    }
}
