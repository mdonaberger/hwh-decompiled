//! The embedded-command layer: the 62 engine parameter keywords, byte-exact
//! from `SVctl32.DLL` `.data` 0x1c0154f0..0x1c0156fc (Win16 equivalent: seg4
//! keyword list @file 0x17418 region — L6-sv-tables.md §C), with the
//! [`ParamId`] mapping for the ids the MIT wrapper documents
//! (sv_engine_params.hpp:21-37: Rate=1 Pitch=2 Volume=3 Personality=4
//! Inflection=5 Language=6 Glottal=7 F0Style=8 VoicingMode=9 Breath=10
//! Roughness=11 Vowel=12 Gender=13 AvBias=14 Makeup=15).
//!
//! The keyword table is the CTL-side control vocabulary (`SVCommand` /
//! embedded `[\command value]` marks). The exact input-side bracket grammar
//! is NOT decoded (the dispatch is in SVctl32, and the four SVCommand magic
//! selectors 0x2a40b8ec/0x1e4e031a/0x36e514d9/0xc092bb95 are [VERIFY],
//! L6 §2) — the parser here accepts `[\keyword value]` marks, applies the
//! mapped ids, and REJECTS unknown keywords with the keyword list in the
//! error. Nothing is guessed.

use crate::sv::param::ParamId;

/// The engine keyword table: (VA in SVctl32 .data, keyword, param mapping).
/// Unmapped keywords are real (byte-exact) but their command semantics are
/// not decoded — [VERIFY] per row.
pub const KEYWORDS: &[(&str, u32, Option<ParamId>)] = &[
    ("punc", 0x1c0154f0, None),
    ("math", 0x1c0154f8, None),
    ("articspd", 0x1c015500, None),
    ("articeff", 0x1c01550c, None),
    ("diplo", 0x1c015518, None),
    ("f0down", 0x1c015520, None),
    ("f0up", 0x1c015528, None),
    ("hoarse", 0x1c015530, None),
    ("glot", 0x1c015538, None),
    ("tract", 0x1c015540, None),
    ("finetune", 0x1c015548, None),
    ("transpose", 0x1c015554, None),
    ("embed", 0x1c015560, None),
    ("allsyncs", 0x1c015568, None),
    ("usync", 0x1c015574, None),
    ("syllsync", 0x1c01557c, None),
    ("p", 0x1c015588, None),
    ("phon", 0x1c01558c, None),
    ("phonsync", 0x1c015594, None),
    ("wordsync", 0x1c0155a0, None),
    ("sentsync", 0x1c0155ac, None),
    ("mouths", 0x1c0155b8, None),
    ("b5bias", 0x1c0155c0, None),
    ("b4bias", 0x1c0155c8, None),
    ("b3bias", 0x1c0155d0, None),
    ("b2bias", 0x1c0155d8, None),
    ("b1bias", 0x1c0155e0, None),
    ("f5bias", 0x1c0155e8, None),
    ("f4bias", 0x1c0155f0, None),
    ("f3bias", 0x1c0155f8, None),
    ("f2bias", 0x1c015600, None),
    ("f1bias", 0x1c015608, None),
    ("ahspeed", 0x1c015610, None),
    ("afspeed", 0x1c015618, None),
    ("avspeed", 0x1c015620, None),
    ("ahbias", 0x1c015628, None),
    ("afbias", 0x1c015630, None),
    ("avbias", 0x1c015638, Some(ParamId::AvBias)),
    ("period", 0x1c015640, None),
    ("dash", 0x1c015648, None),
    ("comma", 0x1c015650, None),
    ("tone", 0x1c015658, None),
    ("mod", 0x1c015660, None),
    ("modramp", 0x1c015664, None),
    ("modrate", 0x1c01566c, None),
    ("tonelo", 0x1c015674, None),
    ("tremelo", 0x1c01567c, None),
    ("vibrato", 0x1c015684, None),
    ("vfactor", 0x1c01568c, Some(ParamId::Vowel)),
    ("pause", 0x1c015694, None),
    ("gap", 0x1c01569c, None),
    ("perturb", 0x1c0156a0, None),
    ("tempo", 0x1c0156a8, Some(ParamId::Rate)),
    ("volume", 0x1c0156b0, Some(ParamId::Volume)),
    ("rate", 0x1c0156b8, Some(ParamId::Rate)),
    ("f0range", 0x1c0156c0, None),
    ("f0style", 0x1c0156c8, None),
    ("language", 0x1c0156d0, Some(ParamId::Language)),
    ("speak", 0x1c0156dc, None),
    ("voicing", 0x1c0156e4, Some(ParamId::VoicingMode)),
    ("pitch", 0x1c0156ec, Some(ParamId::Pitch)),
    ("user", 0x1c0156f4, None),
];

/// One parsed embedded command.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Command {
    /// `[\rate 200]` — a mapped parameter with its value.
    Param { id: ParamId, value: i32, keyword: &'static str },
    /// A recognized keyword whose semantics are not yet mapped — parsed,
    /// carried, never guessed.
    Known { keyword: &'static str },
}

/// Parse embedded `[\keyword value]` marks out of `text`, returning the
/// plain text with the marks removed and the parsed commands in order.
///
/// # Errors
/// An unknown keyword inside a mark (the error lists the keyword), or a
/// mark without a closing `]`.
pub fn strip_commands(text: &str) -> Result<(String, Vec<Command>), String> {
    let mut out = String::with_capacity(text.len());
    let mut commands = Vec::new();
    let bytes = text.as_bytes();
    let mut i = 0;
    while i < bytes.len() {
        if bytes[i] == b'[' && text[i..].len() > 1 && text[i + 1..].starts_with('\\') {
            let close = text[i..].find(']').ok_or("embedded command without ']'")?;
            let body = text[i + 2..i + close].trim();
            let mut parts = body.split_whitespace();
            let kw = parts.next().unwrap_or("");
            let value = parts.next();
            match KEYWORDS.iter().find(|(k, _, _)| *k == kw) {
                Some(&(k, _, Some(id))) => {
                    let v = value
                        .ok_or_else(|| format!("embedded command [{kw}] needs a value"))?
                        .parse::<i32>()
                        .map_err(|e| format!("embedded command [{kw}]: bad value: {e}"))?;
                    commands.push(Command::Param { id, value: v, keyword: k });
                }
                Some(&(k, _, None)) => commands.push(Command::Known { keyword: k }),
                None => {
                    return Err(format!(
                        "unknown embedded command [{kw}] — see sv::phonemize::commands::KEYWORDS"
                    ))
                }
            }
            i += close + 1;
        } else {
            let ch = text[i..].chars().next().expect("non-empty");
            out.push(ch);
            i += ch.len_utf8();
        }
    }
    Ok((out, commands))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn keyword_table_is_complete_and_sorted_by_offset() {
        assert_eq!(KEYWORDS.len(), 62);
        for w in KEYWORDS.windows(2) {
            assert!(w[0].1 < w[1].1, "table not in VA order: {} then {}", w[0].0, w[1].0);
        }
    }

    #[test]
    fn mapped_params_parse() {
        let (text, cmds) = strip_commands("[\\rate 200] hello").unwrap();
        assert_eq!(text, " hello");
        assert_eq!(
            cmds,
            vec![Command::Param { id: ParamId::Rate, value: 200, keyword: "rate" }]
        );
    }

    #[test]
    fn unknown_keyword_is_an_honest_error() {
        let err = strip_commands("[\\nosuchword 1]").unwrap_err();
        assert!(err.contains("unknown embedded command"), "{err}");
    }

    #[test]
    fn unterminated_mark_errors() {
        assert!(strip_commands("[\\rate 200").is_err());
    }
}
