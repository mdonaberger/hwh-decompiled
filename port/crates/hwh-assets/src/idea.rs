//! THE IDEA GENERATOR'S + MOOD SPEECH'S CORPUS (round 226): MAIN.RF's
//! per-role STR# bands + the substitution grammar the templates name.
//!
//! The band law (the round-225/226 census): each role owns a block of
//! STR# ids at `base = 1000 + 10×role_id`. The LIVE sub-tables:
//! base+0 empty, base+1 the role's ACTIVITIES, base+2 the GERUNDS,
//! base+3 the prop SINGULAR, base+4 the prop PLURAL, base+8 the
//! role's SPEECH POOL — one mixed table (26 rows for the rock star, 7
//! for the babysitter). Sub-tables 5/6/7/9 exist in NO band.
//!
//! The speech pool's rows classify THEMSELVES by edge tokens:
//! - a LEADING `MoodStatementIntro{k}` / `MoodQuestionIntro{k}` marks a
//!   MOOD INTRO row ("MoodStatementIntro1 I'm feeling pretty Mood1
//!   today…") — the mood-speech lane's intros;
//! - a TRAILING `MoodStatementTag{k}` / `MoodQuestionTag{k}` marks a
//!   MOOD STATEMENT row ("…my kids don't take care of their things
//!   MoodStatementTag1");
//! - unmarked rows are the Idea Machine's plain dialogue ("Name2 and
//!   Name3, if you don't stop destroying those HobbyPluralNoun1…").
//!
//! The TOKEN VOCABULARY (the census across every pool): `Name1..4`
//! (the staged cast in slot order), `RoleTitle{1..3}` +
//! `RoleTitlePlural2` (the ROLE table's title forms),
//! `RoleVerb/RoleVerbing/RoleAbility/RoleAbilitying/RoleSingularNoun/
//! RolePluralNoun/RoleSingularObject{k}` (the band's own activity and
//! prop rows), `HobbyVerbing{1,2}` + `HobbyPluralNoun1` (the speaker's
//! HOBBY forms — the HBBY row), `Setting{1,2}` + the Setting-object
//! forms (the scene's own name), `Mood1` (the mood word),
//! `SheHe{2,3}` (the pronoun — the ACTR gender word), and
//! `CharacterObject{k}` (the scene partner's prop — [VERIFY]; the
//! scene name substitutes as the honest fallback).
//!
//! The composition ([`compose`]) replaces every token with a table row
//! chosen by the caller's cycling `pick` (+ the token's number, so
//! `RoleSingularNoun1 and RoleSingularNoun2` = two DIFFERENT props).
//! The classifier tokens strip at the edges (they are row tags, not
//! substitutions). The unpinned corners ride the doc notes: the
//! Setting-object forms have no corpus table (the scene name
//! substitutes), `SheHe`'s gender mapping is unpinned (the caller
//! supplies the pronoun), and `CharacterObject` falls back to the
//! scene name [VERIFY].

use crate::tables::str_lists;
use crate::RfFile;

/// One role's tables (the band's live sub-tables + the speech pool).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct RoleBand {
    /// The band's role id — `(base − 1000) / 10`, the ROLE table's id.
    pub role_id: u16,
    /// base+1: `RoleVerb{k}` / `RoleAbility{k}`.
    pub activities: Vec<String>,
    /// base+2: `RoleVerbing{k}` / `RoleAbilitying{k}`.
    pub activities_gerund: Vec<String>,
    /// base+3: `RoleSingularNoun{k}` / `RoleSingularObject{k}`.
    pub props_singular: Vec<String>,
    /// base+4: `RolePluralNoun{k}`.
    pub props_plural: Vec<String>,
    /// base+8: THE SPEECH POOL — mood intros, mood statements, and
    /// plain idea/dialogue rows, self-classified by the edge tokens.
    pub speech: Vec<String>,
}

impl RoleBand {
    fn sub_id(&self, sub: u16) -> i16 {
        (1000 + 10 * i32::from(self.role_id) + i32::from(sub)) as i16
    }
}

/// A row LEADS with a mood-intro classifier (`MoodStatementIntro1 …`).
pub fn is_mood_intro(row: &str) -> bool {
    let head = row.trim().split(' ').next().unwrap_or("");
    token_of(head).is_some_and(|(c, _)| c == "MoodStatementIntro" || c == "MoodQuestionIntro")
}

/// A row TRAILS with a mood-statement classifier (`… MoodStatementTag1`).
pub fn is_mood_statement(row: &str) -> bool {
    let tail = row.trim().rsplit(' ').next().unwrap_or("");
    token_of(tail.trim_end()).is_some_and(|(c, _)| {
        c == "MoodStatementTag" || c == "MoodQuestionTag"
    })
}

/// Decode every role band (the STR# tables 1000..1300, sub-tables
/// 1/2/3/4/8). A band with NO speech pool is skipped (role blocks the
/// corpus never populated); tables that ARE present but fail the
/// strict string decode are errors (corpus drift = a gate, not a skip).
pub fn role_bands(rf: &RfFile) -> Result<Vec<RoleBand>, String> {
    let all = str_lists(rf)?;
    let by_id = |id: i16| -> Option<&Vec<String>> {
        all.iter().find(|l| l.id == id).map(|l| &l.strings)
    };
    let mut out = Vec::new();
    for role_id in 1u16..=30 {
        let base = 1000 + 10 * role_id;
        // The speech pool must exist for the band to count.
        let Some(speech) = by_id((base + 8) as i16) else { continue };
        if speech.iter().all(|s| s.trim().is_empty()) {
            continue;
        }
        let take = |sub: u16| -> Vec<String> {
            by_id((base + sub) as i16).cloned().unwrap_or_default()
        };
        out.push(RoleBand {
            role_id,
            activities: take(1),
            activities_gerund: take(2),
            props_singular: take(3),
            props_plural: take(4),
            speech: speech.clone(),
        });
    }
    Ok(out)
}

/// The character-dependent substitutions (the caller builds these from
/// the play's state — the staged cast, the scene's name, the member's
/// mood/role/hobby).
pub struct IdeaSubs<'a> {
    /// `Name1..Name4` — the staged cast in slot order (`names[k-1]`).
    pub names: &'a [&'a str],
    /// `Setting{k}` + every Setting-object/verb form (the corpus carries
    /// no object tables — the scene's own name substitutes).
    pub setting: &'a str,
    /// `Mood{k}` — the mood's display word.
    pub mood: &'a str,
    /// `RoleTitle{k}` — the role title's singular.
    pub role_title: &'a str,
    /// `RoleTitlePlural{k}`.
    pub role_title_plural: &'a str,
    /// `HobbyVerbing{k}` — the hobby's gerund (the HBBY row).
    pub hobby_gerund: &'a str,
    /// `HobbyPluralNoun{k}` — the hobby's plural (the HBBY row).
    pub hobby_plural: &'a str,
    /// `SheHe{k}` — the pronoun (the ACTR gender word's mapping is
    /// unpinned; the caller supplies it).
    pub she_he: &'a str,
}

/// One template token: the class + the pick number (`RoleSingularNoun2`
/// → class RoleSingularNoun, k 2). `None` for non-token words.
fn token_of(word: &str) -> Option<(&str, u32)> {
    let bytes = word.as_bytes();
    // [A-Z][A-Za-z]*[0-9]+ — at least one letter then a digit tail.
    let digits = bytes.iter().rev().take_while(|b| b.is_ascii_digit()).count();
    if digits == 0 || digits >= word.len() {
        return None;
    }
    let head = &word[..word.len() - digits];
    if !head.chars().next().is_some_and(|c| c.is_ascii_uppercase()) {
        return None;
    }
    if !head.chars().all(|c| c.is_ascii_alphabetic()) {
        return None;
    }
    let k = word[word.len() - digits..].parse().ok()?;
    Some((head, k))
}

/// The pick for one token occurrence: `pick + k` cycled into the table.
fn row_of(table: &[String], pick: usize, k: u32) -> Option<&str> {
    if table.is_empty() {
        return None;
    }
    let idx = (pick + k as usize) % table.len();
    Some(table[idx].trim())
}

/// Substitute one template: the tokens swap per [`IdeaSubs`] + the
/// band's tables; the classifier tokens strip (the row tags, not
/// substitutions).
fn substitute(template: &str, band: &RoleBand, subs: &IdeaSubs, pick: usize) -> String {
    let mut out = String::with_capacity(template.len());
    let mut sentence_head = true;
    for word in template.split(' ') {
        let lead = word.len() - word.trim_start().len();
        let core = word.trim();
        let (punct, token_core) = match core.char_indices().last() {
            Some((i, c)) if !c.is_ascii_alphanumeric() => (&core[i..], &core[..i]),
            _ => ("", core),
        };
        let space = if sentence_head { "" } else { " " };
        if let Some((class, k)) = token_of(token_core) {
            let row = match class {
                "RoleVerb" | "RoleAbility" => row_of(&band.activities, pick, k),
                "RoleVerbing" | "RoleAbilitying" => row_of(&band.activities_gerund, pick, k),
                "RoleSingularNoun" | "RoleSingularObject" => row_of(&band.props_singular, pick, k),
                "RolePluralNoun" => row_of(&band.props_plural, pick, k),
                _ => None,
            };
            let replacement: String = match (class, row) {
                ("RoleVerb" | "RoleAbility", Some(row)) => row.to_string(),
                ("RoleVerbing" | "RoleAbilitying", Some(row)) => row.to_string(),
                ("RoleSingularNoun" | "RoleSingularObject", Some(row)) => row.to_string(),
                ("RolePluralNoun", Some(row)) => row.to_string(),
                // THE MOOD CLASSIFIERS strip (the row tags — they always
                // ride row edges: leading intros, trailing statements).
                ("MoodStatementIntro", _) | ("MoodQuestionIntro", _)
                | ("MoodStatementTag", _) | ("MoodQuestionTag", _) => String::new(),
                ("Mood", _) => subs.mood.to_string(),
                ("Name", _) => subs.names.get(k.saturating_sub(1) as usize).copied().unwrap_or("").to_string(),
                ("Setting", _) | ("SettingSingularObject", _) | ("SettingPluralObject", _)
                | ("SettingObject", _) | ("SettingVerb", _) => subs.setting.to_string(),
                ("RoleTitle", _) => subs.role_title.to_string(),
                ("RoleTitlePlural", _) => subs.role_title_plural.to_string(),
                ("HobbyVerbing", _) => subs.hobby_gerund.to_string(),
                ("HobbyPluralNoun", _) => subs.hobby_plural.to_string(),
                ("SheHe", _) => subs.she_he.to_string(),
                // The classifier tokens strip (the row tags).
                // CharacterObject{k}: the scene partner's prop — no
                // corpus table ([VERIFY]); the scene name substitutes.
                ("CharacterObject", _) => subs.setting.to_string(),
                _ => token_core.to_string(),
            };
            if replacement.is_empty() {
                // The classifier drop: collapse the double space the
                // removal would leave (the sentence head handles itself).
                sentence_head = sentence_head && out.is_empty();
                continue;
            }
            out.push_str(space);
            out.push_str(&lead_text(word, &replacement, lead));
            out.push_str(punct);
            sentence_head = false;
        } else {
            out.push_str(space);
            out.push_str(word);
            sentence_head = false;
        }
    }
    out
}

/// The replaced word keeps any leading whitespace of the original.
fn lead_text(original: &str, replacement: &str, lead: usize) -> String {
    let mut s = String::with_capacity(lead + replacement.len());
    s.push_str(&original[..lead]);
    s.push_str(replacement);
    s
}

/// THE COMPOSITION: one template → one sentence (the tokens substituted
/// per [`IdeaSubs`] + the band's tables, the `pick` cycling the rows;
/// the classifier tokens strip).
pub fn compose(template: &str, band: &RoleBand, subs: &IdeaSubs, pick: usize) -> String {
    let mut s = substitute(template, band, subs, pick);
    // The classifier drop / empty-name removals can leave double spaces.
    while s.contains("  ") {
        s = s.replace("  ", " ");
    }
    s.trim().to_string()
}

/// The IDEA MACHINE's pool: the band's UNCLASSIFIED rows (the plain
/// idea/dialogue lines — the mood intros and mood statements are the
/// theater speech lane's), filtered by the `Name{k}` needs the cast can
/// satisfy (`max_name ≤ names.len()` — the raw token would show).
pub fn idea_rows(band: &RoleBand, names_len: usize) -> Vec<&str> {
    band.speech
        .iter()
        .map(|s| s.as_str())
        .filter(|s| !is_mood_intro(s) && !is_mood_statement(s))
        .filter(|s| {
            s.split(' ').all(|w| {
                let core = w.trim();
                let core = match core.char_indices().last() {
                    Some((i, c)) if !c.is_ascii_alphanumeric() => &core[..i],
                    _ => core,
                };
                match token_of(core) {
                    Some(("Name", k)) => k as usize <= names_len,
                    _ => true,
                }
            })
        })
        .collect()
}

/// THE MOOD SPEECH POOL (lane 2): the band's mood rows — intros AND
/// statements — filtered by the cast like [`idea_rows`].
pub fn mood_speech_rows(band: &RoleBand, names_len: usize) -> Vec<&str> {
    band.speech
        .iter()
        .map(|s| s.as_str())
        .filter(|s| is_mood_intro(s) || is_mood_statement(s))
        .filter(|s| {
            s.split(' ').all(|w| {
                let core = w.trim();
                let core = match core.char_indices().last() {
                    Some((i, c)) if !c.is_ascii_alphanumeric() => &core[..i],
                    _ => core,
                };
                match token_of(core) {
                    Some(("Name", k)) => k as usize <= names_len,
                    _ => true,
                }
            })
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn band() -> RoleBand {
        RoleBand {
            role_id: 1,
            activities: vec!["make the children dinner".into(), "watch TV".into()],
            activities_gerund: vec!["making the children dinner".into()],
            props_singular: vec!["backpack".into(), "pager".into()],
            props_plural: vec!["backpacks".into()],
            speech: vec![
                "Name2 and Name3, if you don't stop destroying those HobbyPluralNoun1 by the time I count to 10, I'm gonna tell your parents!".into(),
                "Setting1 is where I do my RoleVerbing1.".into(),
                "MoodStatementIntro1 I'm feeling pretty Mood1 today.".into(),
                "It's a shame the way my kids don't take care of their things MoodStatementTag1".into(),
            ],
        }
    }

    fn subs<'a>(names: &'a [&'a str]) -> IdeaSubs<'a> {
        IdeaSubs {
            names,
            setting: "living room",
            mood: "happy",
            role_title: "babysitter",
            role_title_plural: "babysitters",
            hobby_gerund: "junk food eating",
            hobby_plural: "junk food",
            she_he: "she",
        }
    }

    /// THE NAME LAW: `Name2 and Name3` = the SECOND and THIRD staged
    /// cast members (the token number is 1-based over the slot order).
    #[test]
    fn compose_substitutes_names_and_hobby() {
        let names = ["Narrator", "Lilly", "Gary"];
        let b = band();
        let out = compose(&b.speech[0], &b, &subs(&names), 0);
        assert!(
            out.starts_with("Lilly and Gary,"),
            "the name tokens ride the cast slots: {out}"
        );
        assert!(out.contains("junk food"), "the hobby plural substitutes: {out}");
        assert!(!out.contains("Name2"), "no raw tokens survive: {out}");
    }

    /// THE MOOD INTRO RECURSION: the intro row composes its own `Mood1`
    /// (depth 1) inside the sentence.
    #[test]
    fn mood_intros_compose_recursively() {
        let names = ["Narrator", "Lilly", "Gary"];
        let template = "MoodStatementIntro1 I'm feeling pretty Mood1 today.";
        let b = band();
        let out = compose(template, &b, &subs(&names), 0);
        assert_eq!(
            out, "I'm feeling pretty happy today.",
            "the intro row substituted with its own Mood1: {out}"
        );
    }

    /// THE CLASSIFIER STRIP: a trailing mood-statement tag drops (the
    /// row composes clean).
    #[test]
    fn mood_statement_tags_strip() {
        let names = ["Narrator", "Lilly", "Gary"];
        let template = "It's a shame the way my kids don't take care of their things MoodStatementTag1";
        let b = band();
        let out = compose(template, &b, &subs(&names), 0);
        assert_eq!(
            out,
            "It's a shame the way my kids don't take care of their things",
            "the trailing tag drops: {out}"
        );
    }

    /// THE POOL FILTER: a template needing `Name3` drops out of a
    /// two-kid cast's pool (the raw token would show).
    #[test]
    fn pool_filters_templates_by_the_cast() {
        let b = band();
        let idea = idea_rows(&b, 2);
        assert_eq!(idea.len(), 1, "the Name3 dialogue drops: {idea:?}");
        assert!(idea[0].starts_with("Setting1"));
        // The mood rows ride the lane-2 pool (the intro + the statement).
        let mood = mood_speech_rows(&b, 3);
        assert_eq!(mood.len(), 2, "the intro + the statement: {mood:?}");
    }

    /// THE PICK CYCLE: two props in one sentence pick DIFFERENT rows
    /// (the number suffix offsets the row).
    #[test]
    fn numbered_tokens_pick_distinct_rows() {
        let names = ["Narrator", "Lilly", "Gary"];
        let template = "RoleSingularNoun1 and RoleSingularNoun2.";
        let b = band();
        let out = compose(template, &b, &subs(&names), 0);
        assert_eq!(out, "pager and backpack.", "distinct rows: {out}");
        // The pick advances the row window (the deterministic cycle).
        let out1 = compose(template, &b, &subs(&names), 1);
        assert_eq!(out1, "backpack and pager.", "the pick cycles: {out1}");
    }

    /// THE SETTINGS AND PRONOUNS: every Setting form carries the
    /// scene's name; SheHe rides the caller's pronoun.
    #[test]
    fn setting_and_pronoun_tokens_substitute() {
        let names = ["Narrator", "Lilly", "Gary"];
        let b = band();
        let out = compose(
            "Setting2 is where SheHe2 hangs out. SettingSingularObject1 rocks.",
            &b,
            &subs(&names),
            0,
        );
        assert_eq!(
            out,
            "living room is where she hangs out. living room rocks.",
            "the setting + pronoun laws: {out}"
        );
    }
}
