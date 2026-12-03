//! The Mac's caption clock — the port's speech timed by the Mac masters.
//!
//! The Mac recordings (the golden masters) were spoken by the Mac's voices,
//! the port speaks with the Win95 engine, and the engine's voices take about
//! two thirds of the Mac voices' time: on the same clock the port runs a
//! play ahead by a lead that grows from seconds to a minute. The owner's
//! decision (2026-11-29) is that the port follows the Mac's caption clock:
//! every utterance lasts as long as the Mac showed its caption.
//!
//! A master's caption table (`durations.json` beside its frames) lists the
//! captions read off the frames — the text, and the window in play time it
//! was on screen. An utterance is matched to its caption on phonemes: the
//! request carries the translator's phonetic spelling, the caption its
//! English text, and both are reduced to the engine's phoneme codes
//! ([`SvEngine::phonemize_text`] for the text, the streamer's spelling
//! parser for the request), then compared by their longest common
//! subsequence. The matched caption's window is the utterance's target
//! length, and the session meets it with the engine's own rate — the voice
//! is the engine's, paced — re-synthesizing until the length is within a
//! tolerance or the rate's domain is reached.
//!
//! The tables are read from the frames at 2 fps, so a window is known to
//! half a second, and a caption too short to be detected is not in the
//! table: an utterance with no caption above the match threshold keeps the
//! engine's own pace.
use crate::sv::engine::SvEngine;
use crate::sv::phonemize::{self, SoftVoicePhonemizer};

/// One caption of a master: its text, its window in play time, and its
/// phoneme codes (filled by [`build`]).
#[derive(Debug, Clone, Default)]
pub struct Caption {
    pub text: String,
    pub start_s: f64,
    pub end_s: f64,
    pub dur_ms: u32,
    pub codes: Vec<u16>,
}

/// A match is accepted from this similarity up: the phonemes the utterance
/// shares with the caption, over the utterance's own phonemes (1.0 = the
/// utterance is wholly in the caption). A caption may hold more than one
/// utterance, and a play may speak a variant of a caption's line — the same
/// opening, another ending — so the utterance is the measure.
pub const MATCH_FLOOR: f64 = 0.8;
/// A run of caption sentences is accepted only when at least this share of
/// its phonemes is the utterance's. A short utterance — a name, a word —
/// sits wholly inside any long run and would otherwise claim it, be paced
/// to the run's whole window, and carry the play past every caption between.
pub const RUN_FLOOR: f64 = 0.5;

fn json_skip_ws(s: &[u8], i: &mut usize) {
    while *i < s.len() && s[*i].is_ascii_whitespace() {
        *i += 1;
    }
}

/// A small JSON reader for the caption tables: objects, arrays, strings,
/// numbers, the three literals. Enough for the tables; not a validator.
fn json_value(s: &[u8], i: &mut usize) -> Result<mini_json::Json, String> {
    json_skip_ws(s, i);
    match s.get(*i) {
        Some(b'{') => {
            *i += 1;
            let mut obj = Vec::new();
            json_skip_ws(s, i);
            if s.get(*i) == Some(&b'}') {
                *i += 1;
                return Ok(mini_json::Json::Obj(obj));
            }
            loop {
                json_skip_ws(s, i);
                let key = match json_value(s, i)? {
                    mini_json::Json::Str(k) => k,
                    _ => return Err("object key is not a string".into()),
                };
                json_skip_ws(s, i);
                if s.get(*i) != Some(&b':') {
                    return Err("object: expected ':'".into());
                }
                *i += 1;
                let val = json_value(s, i)?;
                obj.push((key, val));
                json_skip_ws(s, i);
                match s.get(*i) {
                    Some(b',') => *i += 1,
                    Some(b'}') => {
                        *i += 1;
                        return Ok(mini_json::Json::Obj(obj));
                    }
                    _ => return Err("object: expected ',' or '}'".into()),
                }
            }
        }
        Some(b'[') => {
            *i += 1;
            let mut arr = Vec::new();
            json_skip_ws(s, i);
            if s.get(*i) == Some(&b']') {
                *i += 1;
                return Ok(mini_json::Json::Arr(arr));
            }
            loop {
                arr.push(json_value(s, i)?);
                json_skip_ws(s, i);
                match s.get(*i) {
                    Some(b',') => *i += 1,
                    Some(b']') => {
                        *i += 1;
                        return Ok(mini_json::Json::Arr(arr));
                    }
                    _ => return Err("array: expected ',' or ']'".into()),
                }
            }
        }
        Some(b'"') => {
            *i += 1;
            let mut out = String::new();
            loop {
                let c = *s.get(*i).ok_or("string: end of input")?;
                *i += 1;
                match c {
                    b'"' => return Ok(mini_json::Json::Str(out)),
                    b'\\' => {
                        let e = *s.get(*i).ok_or("string: end of escape")?;
                        *i += 1;
                        match e {
                            b'"' => out.push('"'),
                            b'\\' => out.push('\\'),
                            b'/' => out.push('/'),
                            b'n' => out.push('\n'),
                            b'r' => out.push('\r'),
                            b't' => out.push('\t'),
                            b'b' => out.push('\u{8}'),
                            b'f' => out.push('\u{c}'),
                            b'u' => {
                                let hex = s.get(*i..*i + 4).ok_or("string: short \\u")?;
                                *i += 4;
                                let h = std::str::from_utf8(hex).map_err(|_| "string: bad \\u")?;
                                let cp = u32::from_str_radix(h, 16).map_err(|_| "string: bad \\u")?;
                                out.push(char::from_u32(cp).unwrap_or('\u{fffd}'));
                            }
                            _ => return Err("string: unknown escape".into()),
                        }
                    }
                    _ => {
                        // collect the whole UTF-8 sequence
                        let start = *i - 1;
                        let len = utf8_len(c);
                        *i = start + len;
                        let bytes = s.get(start..*i).ok_or("string: short utf-8")?;
                        out.push_str(std::str::from_utf8(bytes).map_err(|_| "string: bad utf-8")?);
                    }
                }
            }
        }
        Some(c) if c.is_ascii_digit() || *c == b'-' => {
            let start = *i;
            while *i < s.len() && (s[*i].is_ascii_digit() || s[*i] == b'-' || s[*i] == b'+' || s[*i] == b'.'
                || s[*i] == b'e' || s[*i] == b'E')
            {
                *i += 1;
            }
            let t = std::str::from_utf8(&s[start..*i]).map_err(|_| "number: bad utf-8")?;
            t.parse::<f64>().map(mini_json::Json::Num).map_err(|_| "number: bad".into())
        }
        Some(_) if s[*i..].starts_with(b"true") => {
            *i += 4;
            Ok(mini_json::Json::Bool)
        }
        Some(_) if s[*i..].starts_with(b"false") => {
            *i += 5;
            Ok(mini_json::Json::Bool)
        }
        Some(_) if s[*i..].starts_with(b"null") => {
            *i += 4;
            Ok(mini_json::Json::Null)
        }
        _ => Err("json: unexpected token".into()),
    }
}

fn utf8_len(b: u8) -> usize {
    if b < 0x80 {
        1
    } else if b >> 5 == 0b110 {
        2
    } else if b >> 4 == 0b1110 {
        3
    } else {
        4
    }
}

mod mini_json {
    /// The values the caption tables hold.
    pub enum Json {
        Obj(Vec<(String, Json)>),
        Arr(Vec<Json>),
        Str(String),
        Num(f64),
        Bool,
        Null,
    }

    impl Json {
        fn get(&self, key: &str) -> Option<&Json> {
            match self {
                Json::Obj(m) => m.iter().find(|(k, _)| k == key).map(|(_, v)| v),
                _ => None,
            }
        }
    }

    pub fn field<'a>(v: &'a Json, key: &str) -> Option<&'a Json> {
        v.get(key)
    }

    pub fn as_f64(v: &Json) -> Option<f64> {
        match v {
            Json::Num(n) => Some(*n),
            _ => None,
        }
    }

    pub fn as_str(v: &Json) -> Option<&str> {
        match v {
            Json::Str(s) => Some(s),
            _ => None,
        }
    }

    pub fn as_arr(v: &Json) -> Option<&[Json]> {
        match v {
            Json::Arr(a) => Some(a),
            _ => None,
        }
    }
}

/// Read a master's caption table: the captions in play-time order.
///
/// # Errors
/// The file unreadable, not JSON, or without a `segments` array of
/// `{text, start, end, dur}` objects.
pub fn load(path: &str) -> Result<Vec<Caption>, String> {
    let bytes = std::fs::read(path).map_err(|e| format!("{path}: {e}"))?;
    let mut i = 0;
    let root = json_value(&bytes, &mut i).map_err(|e| format!("{path}: {e}"))?;
    let segs = mini_json::field(&root, "segments")
        .and_then(mini_json::as_arr)
        .ok_or_else(|| format!("{path}: no segments array"))?;
    let mut out = Vec::new();
    for s in segs {
        let text = mini_json::field(s, "text").and_then(mini_json::as_str).ok_or("segment: no text")?;
        let start = mini_json::field(s, "start").and_then(mini_json::as_f64).ok_or("segment: no start")?;
        let dur = mini_json::field(s, "dur").and_then(mini_json::as_f64);
        // a caption the recording cut off has no end: its duration places it, and
        // without one it cannot be paced — it is left out, not the whole table
        let end = match mini_json::field(s, "end").and_then(mini_json::as_f64) {
            Some(e) => e,
            None => match dur {
                Some(d) => start + d,
                None => continue,
            },
        };
        let dur = dur.unwrap_or(end - start);
        out.push(Caption {
            text: text.to_owned(),
            start_s: start,
            end_s: end,
            dur_ms: (dur * 1000.0).round() as u32,
            codes: Vec::new(),
        });
    }
    out.sort_by(|a, b| a.start_s.total_cmp(&b.start_s));
    Ok(out)
}

/// Split the table's captions into their sentences, each with its phoneme
/// codes from the engine's own phonemizer and a share of its caption's
/// window, so the request's spelling and the caption's text compare on
/// equal terms. A Mac caption often holds several sentences and the port
/// speaks each as its own utterance: a sentence gets the part of the window
/// proportional to its phonemes, so the whole caption lasts its window.
pub fn build(engine: &SvEngine, captions: Vec<Caption>) -> Vec<Caption> {
    let mut out = Vec::with_capacity(captions.len());
    for c in captions {
        let parts: Vec<(String, Vec<u16>)> = sentences(&speakable(&c.text))
            .into_iter()
            .map(|sentence| {
                let codes = sentence_codes(engine, &sentence);
                (sentence, codes)
            })
            .collect();
        // a sentence that yielded nothing is weighed by its letters
        let weights: Vec<usize> = parts
            .iter()
            .map(|(s, codes)| if codes.is_empty() { s.chars().filter(char::is_ascii_alphabetic).count().max(1) } else { codes.len() })
            .collect();
        let total: usize = weights.iter().sum();
        let mut used = 0u32;
        for (i, ((sentence, codes), w)) in parts.into_iter().zip(&weights).enumerate() {
            let dur_ms = if i + 1 == weights.len() {
                c.dur_ms.saturating_sub(used)
            } else {
                let d = (u64::from(c.dur_ms) * *w as u64 / total.max(1) as u64) as u32;
                used += d;
                d
            };
            out.push(Caption {
                text: sentence,
                start_s: c.start_s,
                end_s: c.end_s,
                dur_ms,
                codes,
            });
        }
    }
    out
}

/// A caption's sentences, cut at a full stop, question mark or exclamation
/// that ends a word. (The engine's own slicer keeps "today. Instead of"
/// together; a caption is cut where it reads as cut.)
fn sentences(text: &str) -> Vec<String> {
    let mut out: Vec<String> = Vec::new();
    let mut start = 0;
    let bytes = text.as_bytes();
    let mut i = 0;
    while i < bytes.len() {
        if b".?!".contains(&bytes[i]) {
            let mut j = i + 1;
            while j < bytes.len() && b".?!".contains(&bytes[j]) {
                j += 1;
            }
            if j == bytes.len() || bytes[j].is_ascii_whitespace() {
                let piece = text[start..j].trim();
                if !piece.is_empty() {
                    out.push(piece.to_owned());
                }
                start = j;
            }
            i = j;
        } else {
            i += 1;
        }
    }
    let piece = text[start..].trim();
    if !piece.is_empty() {
        out.push(piece.to_owned());
    }
    out
}

/// A caption as the phonemizer takes text: the typographic quotes and
/// dashes of the tables as their plain kin, a digit as its word (the
/// phonemizer has no number stage; a run of digits reads digit by digit),
/// and nothing left but letters, spaces and the sentence punctuation it
/// knows. An exclamation is a full stop to it.
fn speakable(text: &str) -> String {
    let mut out = String::with_capacity(text.len() * 2);
    for ch in text.chars() {
        match ch {
            '\u{2018}' | '\u{2019}' | '\u{201a}' | '\u{201b}' => out.push('\''),
            '\u{2013}' | '\u{2014}' | '\u{2212}' => out.push('-'),
            '!' => out.push('.'),
            '0'..='9' => {
                out.push(' ');
                out.push_str(match ch {
                    '0' => "zero",
                    '1' => "one",
                    '2' => "two",
                    '3' => "three",
                    '4' => "four",
                    '5' => "five",
                    '6' => "six",
                    '7' => "seven",
                    '8' => "eight",
                    _ => "nine",
                });
                out.push(' ');
            }
            other if other.is_ascii_alphanumeric() || other.is_ascii_whitespace() => out.push(other),
            other if "?'.,-".contains(other) => out.push(other),
            _ => {}
        }
    }
    out
}

/// A sentence's codes with the engine's own phonemizer; a sentence it
/// will not take whole goes word by word, and a word it will not take is
/// skipped: one strange word must not cost the caption the rest of its
/// phonemes.
fn sentence_codes(engine: &SvEngine, sentence: &str) -> Vec<u16> {
    if let Ok(recs) = engine.phonemize_text(sentence) {
        return speech_codes(&recs);
    }
    sentence
        .split(|ch: char| !ch.is_ascii_alphanumeric() && ch != '\'')
        .filter(|w| !w.is_empty())
        .flat_map(|w| speech_codes(&engine.phonemize_text(w).unwrap_or_default()))
        .collect()
}

/// The phoneme codes of records for matching. The streamer's marks drop out
/// — the punctuation (0–7), the stress digits (94–103), the quotes and the
/// rest (104 up) — and one pair of codes is folded: `LX` (30) counts as `L`
/// (55). The text phonemizer writes `LX` where the translator writes `L`
/// ("Billie" reads `B IH LX IY` on one side, `B IH L IY` on the other), and
/// stress is no difference at all: a vowel's code never carries it.
fn speech_codes(recs: &[crate::sv::record::PhonemeRecord]) -> Vec<u16> {
    recs.iter()
        .map(|r| if r.code == 30 { 55 } else { r.code })
        .filter(|&c| (9..=93).contains(&c))
        .collect()
}

/// The phoneme codes of a request's text: the translator's spelling, read
/// as the streamer reads it. Nothing speakable, nothing to match.
pub fn request_codes(text: &str) -> Vec<u16> {
    let Ok((tokens, _, _)) = SoftVoicePhonemizer::new().spelled_tokens(text) else {
        return Vec::new();
    };
    match phonemize::records(&tokens) {
        Ok(recs) => speech_codes(&recs),
        Err(_) => Vec::new(),
    }
}

fn lcs(a: &[u16], b: &[u16]) -> usize {
    let mut prev = vec![0usize; b.len() + 1];
    let mut cur = vec![0usize; b.len() + 1];
    for &x in a {
        for (j, &y) in b.iter().enumerate() {
            cur[j + 1] = if x == y { prev[j] + 1 } else { prev[j + 1].max(cur[j]) };
        }
        std::mem::swap(&mut prev, &mut cur);
        cur.iter_mut().for_each(|v| *v = 0);
    }
    prev[b.len()]
}

/// A caption sentence, or a run of consecutive ones, an utterance's codes
/// match: the first and last entry of the run and the similarity (the
/// phonemes shared over the utterance's own), if that is at or above
/// [`MATCH_FLOOR`]. The port speaks a run of a caption's sentences as one
/// utterance as readily as one sentence as three, so an utterance is
/// compared with runs of up to [`SPAN`] consecutive entries. Both the
/// captions and the port's utterances run in play order, so the search only
/// looks forward from the last match: an utterance never claims a caption
/// the play has already left, however alike the two read.
pub const SPAN: usize = 4;
/// What each sentence beyond the first costs a run's similarity.
pub const EXTRA_SENTENCE: f64 = 0.08;

pub fn best(captions: &[Caption], codes: &[u16], from: usize) -> Option<Match> {
    if codes.is_empty() {
        return None;
    }
    let mut top: Option<Match> = None;
    for first in from..captions.len() {
        let mut run: Vec<u16> = Vec::new();
        for last in first..(first + SPAN).min(captions.len()) {
            if captions[last].codes.is_empty() {
                continue;
            }
            run.extend_from_slice(&captions[last].codes);
            // a longer run can only share more phonemes — a few of them
            // always leak into the next line — so an extra sentence has to
            // account for a real share of the utterance: the shortest run
            // that does wins
            let shared = lcs(&run, codes) as f64;
            let raw = shared / codes.len() as f64;
            // the run's own share that is the utterance ranks the runs: the
            // tightest run wins, and each extra sentence has to earn its place
            let ranked = shared / run.len() as f64 - EXTRA_SENTENCE * (last - first) as f64;
            if raw >= MATCH_FLOOR && ranked >= RUN_FLOOR - EXTRA_SENTENCE * (last - first) as f64
                && top.as_ref().is_none_or(|m| ranked > m.ranked)
            {
                top = Some(Match { first, last, similarity: raw, ranked });
            }
        }
    }
    top
}

/// An utterance's caption: entries `first..=last` of the table.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Match {
    pub first: usize,
    pub last: usize,
    /// The phonemes shared with the run over the utterance's own.
    pub similarity: f64,
    /// `similarity` less the cost of the sentences beyond the first: what
    /// ranks runs against each other.
    ranked: f64,
}

impl Match {
    /// The window the run of entries covers.
    pub fn dur_ms(&self, captions: &[Caption]) -> u32 {
        captions[self.first..=self.last].iter().map(|c| c.dur_ms).sum()
    }
}

/// How close the paced length must come to the caption's window.
pub const TOLERANCE: f64 = 0.015;

/// The rate that makes an utterance of `natural_ms` last `target_ms`,
/// assuming the engine's length follows the rate in proportion: the rate
/// scaled by the ratio, kept in the engine's rate domain (20..500). `None`
/// when the domain cannot reach the target.
pub fn paced_rate(rate: i32, natural_ms: u32, target_ms: u32) -> Option<i32> {
    if natural_ms == 0 || target_ms == 0 {
        return None;
    }
    let r = (f64::from(rate) * f64::from(natural_ms) / f64::from(target_ms)).round() as i32;
    let r = r.clamp(20, 500);
    (r != rate).then_some(r)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn lut(name: &str) -> Vec<Caption> {
        let raw = load(&format!(
            "{}/../../../golden/macos9/sessions/user-corpus-captures/{name}/durations.json",
            env!("CARGO_MANIFEST_DIR")
        ))
        .expect("table");
        let total: u32 = raw.iter().map(|c| c.dur_ms).sum();
        let c = build(&SvEngine::new(), raw);
        assert!((c.iter().map(|c| c.dur_ms).sum::<u32>() as i64 - i64::from(total)).abs() <= c.len() as i64, "{name}: the windows are kept");
        c
    }

    #[test]
    fn tables_read_in_play_order() {
        for (name, n) in [("jjfood", 25), ("philned", 37), ("005-lut", 25)] {
            let c = lut(name);
            assert!(c.len() >= n, "{name}: one entry per sentence at least");
            assert!(c.windows(2).all(|w| w[0].start_s <= w[1].start_s), "{name}: play order");
            assert!(c.iter().all(|c| c.dur_ms > 0), "{name}: windows");
            let mute = c.iter().filter(|c| c.codes.is_empty()).count();
            assert!(mute * 10 < c.len(), "{name}: {mute} of {} sentences without phonemes", c.len());
        }
    }

    #[test]
    fn a_caption_cut_off_by_the_recording_does_not_cost_the_table() {
        let path = format!("{}/../../../golden/macos9/sessions/original-bioclass/durations.json", env!("CARGO_MANIFEST_DIR"));
        let raw = load(&path).expect("the table reads");
        assert_eq!(raw.len(), 14, "15 captions, the last cut off at the recording's end: the other 14 can be paced");
        assert!(raw.windows(2).all(|w| w[0].start_s <= w[1].start_s) && raw.iter().all(|c| c.end_s > c.start_s));
        // one cut off, with a duration, is placed by it
        let dir = std::env::temp_dir().join(format!("hwh-caption-cut-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let p = dir.join("durations.json");
        std::fs::write(&p, r#"{"segments":[{"text":"a","start":1.0,"end":null,"dur":2.5},{"text":"b","start":5.0,"end":null,"dur":null}]}"#).unwrap();
        let c = load(p.to_str().unwrap()).unwrap();
        std::fs::remove_dir_all(&dir).unwrap();
        assert_eq!(c.len(), 1);
        assert!((c[0].end_s - 3.5).abs() < 1e-9 && c[0].dur_ms == 2500);
    }

    #[test]
    fn a_captions_sentences_share_its_window() {
        let c = lut("jjfood");
        // the caption the Mac shows from 164.5 s for 22 s, in sentences
        let parts: Vec<&Caption> = c.iter().filter(|c| c.start_s == 164.5).collect();
        assert!(parts.len() >= 2, "{:?}", parts.iter().map(|c| c.text.as_str()).collect::<Vec<_>>());
        assert_eq!(parts.iter().map(|c| c.dur_ms).sum::<u32>(), 22000, "the caption's window, whole");
        assert!(parts.iter().all(|c| c.dur_ms < 22000), "and not all of it to each sentence");
    }

    #[test]
    fn a_request_finds_its_caption() {
        let c = lut("jjfood");
        // the translator's spellings of JJFOOD's opening lines, from a session log
        let problem = " {usync 1} WAXT SIY5MZ TAX BIY DHAX PRAA5BLUM, MIH5S? {usync 1}";
        let somebody = " {usync 1} SAH4MBAHDIY SWIH5TCHT DHAX MEH5NYUW TAXDEY4. INSTEH5D AXV HHAE5MBERGERZ, WIY5IXV SQUIH7D. {usync 1}";
        let m = best(&c, &request_codes(problem), 0).expect("a caption");
        assert!(c[m.first].text.contains("What seems to be the problem"), "{} at {}", c[m.first].text, m.similarity);
        assert_eq!(m.first, m.last, "one sentence");
        // the port speaks a variant of the Mac's line — the same opening, another
        // ending — as one utterance over two of the Mac's sentences
        let m2 = best(&c, &request_codes(somebody), 0).expect("a caption");
        assert!(c[m2.first].text.contains("Somebody switched the menu"), "{} at {}", c[m2.first].text, m2.similarity);
        assert_eq!(m2.last, m2.first + 1, "two sentences: {:?} .. {:?}", c[m2.first].text, c[m2.last].text);
        assert!(m2.dur_ms(&c) > c[m2.first].dur_ms, "the run's window");
        // forward only: past that caption, the opening line is out of reach
        assert!(best(&c, &request_codes(problem), m2.last + 1).is_none(), "no caption behind the play");
        assert!(best(&c, &request_codes("{usync 1} {usync 1}"), 0).is_none(), "nothing to match");
        assert!(best(&c, &request_codes("AH B S D T K P ZH"), 0).is_none(), "no likeness");
        // a short utterance claims its own caption, never a long run it sits in
        let m3 = best(&c, &request_codes("BIH5LIY."), 0).expect("a caption");
        assert!(c[m3.first].text.contains("Billie") && c[m3.first].dur_ms <= 1500, "{} ({} ms)", c[m3.first].text, c[m3.first].dur_ms);
        assert!(m3.dur_ms(&c) < 3000, "not a long run: {} ms", m3.dur_ms(&c));
    }

    #[test]
    fn the_rate_is_scaled_inside_its_domain() {
        assert_eq!(paced_rate(200, 2000, 3000), Some(133));
        assert_eq!(paced_rate(200, 3000, 2000), Some(300));
        assert_eq!(paced_rate(200, 2000, 2000), None, "on target: no change");
        assert_eq!(paced_rate(450, 1000, 6000), Some(75));
        assert_eq!(paced_rate(20, 1000, 6000), None, "at the floor: a longer target is out of reach");
        assert_eq!(paced_rate(500, 6000, 1000), None, "at the ceiling: a shorter target is out of reach");
    }
}
