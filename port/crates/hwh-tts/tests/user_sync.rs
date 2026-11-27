//! Hollywood High's user-sync marks through the whole engine: where they
//! land on the sample timeline, what the streamer posts for them, and that
//! they leave the audio untouched.
//!
//! The engine is fed what SVNarrate receives: svtran.dll's buffer. MAIN16
//! writes `" {{usync 1}} "` in front of every chunk it hands to
//! PrepareToSpeakText (lift seg053 data 0xFF55), and SVTRAN's SVTextToPhon
//! spells the words and copies each such word as `{usync 1}` — from the
//! second brace through the first, lower-cased (svtran.dll 1:1fa0). Every
//! spelled line below is that export's own answer, printed by
//! `tools/svtran_oracle.sh` for the plain text in the comment. The streamer
//! answers each mark with a 1007 post (svtts.dll 1:213c, flag byte +0x17 bit
//! 0x08) — the beat HH16's word highlight steps on.

use hwh_tts::protocol::NARRATE_FLAGS_HH16;
use hwh_tts::sv::engine::{SvEngine, VoiceSpec};
use hwh_tts::sv::sync::notifications;

/// T (0x52) opens "TAXDEY4", DH (0x48) opens "DHAX": the ring's own codes.
const T: u8 = 0x52;
const DH: u8 = 0x48;

fn speak(spelling: &str) -> hwh_tts::sv::engine::Utterance {
    SvEngine::new().speak_translated(spelling, &VoiceSpec::default()).expect("speak")
}

fn codes_1007(spelling: &str) -> Vec<(u64, u16)> {
    let u = speak(spelling);
    notifications(&u.marks, NARRATE_FLAGS_HH16)
        .into_iter()
        .filter(|n| n.message == 1007)
        .map(|n| (n.sample, n.value))
        .collect()
}

#[test]
fn each_mark_posts_1007_at_its_words_first_phone() {
    // " {{usync 1}} today was {{usync 2}} the day"
    let spelling = " {usync 1} TAXDEY4 )WAXZ {usync 2} DHAX DEY4";
    let u = speak(spelling);
    // the frames carrying the marker flag, in order
    let flagged: Vec<(u64, u8, u16)> =
        u.marks.iter().filter(|m| m.flags & 0x08 != 0).map(|m| (m.sample, m.code, m.w1e)).collect();
    // the frames that open "TAXDEY4" and "DHAX"
    let first_t = u.marks.iter().find(|m| m.code == T).expect("T opens TAXDEY4");
    let first_dh = u.marks.iter().find(|m| m.code == DH).expect("DH opens DHAX");
    assert_eq!(flagged, vec![(first_t.sample, T, 1), (first_dh.sample, DH, 2)]);
    // and what the streamer posts for them under HH16's narrate flags
    assert_eq!(codes_1007(spelling), vec![(first_t.sample, 1), (first_dh.sample, 2)]);
}

#[test]
fn a_mark_attached_to_its_word_still_opens_it() {
    // "{{usync 1}}Hello": the spelling runs on after the command with no space
    let u = speak(" {usync 1}/HEH5LOW");
    let flagged: Vec<_> = u.marks.iter().filter(|m| m.flags & 0x08 != 0).collect();
    assert_eq!(flagged.len(), 1);
    assert_eq!(flagged[0].code, 0x4b, "H (0x4b) opens /HEH5LOW");
    assert_eq!(flagged[0].w1e, 1);
}

#[test]
fn marks_leave_the_audio_untouched() {
    // a mark changes no sample: the translator's two answers for the same
    // words with and without MAIN16's marks
    let with = speak(" {usync 1} TAXDEY4 )WAXZ DHAX DEY4. {usync 1} DHEY WER4.");
    let without = speak(" TAXDEY4 )WAXZ DHAX DEY4. DHEY WER4.");
    assert_eq!(with.audio, without.audio);
    assert_eq!(with.audio.samples.len(), without.audio.samples.len());
    // and a buffer without marks posts no 1007 at all
    assert!(codes_1007(" TAXDEY4 )WAXZ DHAX DEY4.").is_empty());
}

#[test]
fn a_mark_after_the_last_word_lands_on_the_closing_silence() {
    // "hello {{usync 1}}"
    let spelling = " /HEH5LOW {usync 1}";
    let u = speak(spelling);
    let at: Vec<usize> = u.marks.iter().enumerate().filter(|(_, m)| m.flags & 0x08 != 0).map(|(i, _)| i).collect();
    assert_eq!(at.len(), 1, "one mark, one flagged frame");
    let i = at[0];
    // the first frame of ring()'s closing tail: only the two 0x1b
    // silences follow it, and the frame before it is not silence
    assert!(u.marks[i..].iter().all(|m| m.code == 0x1b), "only the closing silences follow");
    assert_ne!(u.marks[i - 1].code, 0x1b, "the mark is the tail's first frame");
    assert_eq!((u.marks[i].code, u.marks[i].w1e), (0x1b, 1));
    assert_eq!(codes_1007(spelling), vec![(u.marks[i].sample, 1)]);
}

#[test]
fn a_field_without_a_phone_does_not_eat_the_mark() {
    // " {{usync 1}} -- day": the translator keeps the dashes as their own
    // field, which makes no record — the mark passes to "DEY4"
    let u = speak(" {usync 1} -- DEY4");
    let flagged: Vec<_> = u.marks.iter().filter(|m| m.flags & 0x08 != 0).collect();
    assert_eq!(flagged.len(), 1);
    assert_eq!(flagged[0].code, 0x4e, "D (0x4e) opens DEY4");
    assert_eq!(flagged[0].w1e, 1);
}

#[test]
fn a_buffer_of_marks_only_is_not_speakable() {
    let err = SvEngine::new()
        .speak_translated(" {usync 1} ", &VoiceSpec::default())
        .expect_err("nothing to speak");
    assert!(err.contains("no speakable sentence"), "{err}");
    // nor a buffer with no phone: the translator answers a dropped
    // character (a grave accent) with a lone space
    let err = SvEngine::new()
        .speak_translated(" ", &VoiceSpec::default())
        .expect_err("no phones");
    assert!(err.contains("no speakable sentence"), "{err}");
}

#[test]
fn other_braced_commands_are_rejected_by_name() {
    // " {{wordsync 1}} hello": the translator passes any {{...}} word on
    let err = SvEngine::new()
        .speak_translated(" {wordsync 1} /HEH5LOW", &VoiceSpec::default())
        .expect_err("unknown keyword");
    assert!(err.contains("unknown embedded command {wordsync 1}"), "{err}");
    // and a brace that never closes cannot come from the translator
    let err = SvEngine::new()
        .speak_translated(" {usync 1 /HEH5LOW", &VoiceSpec::default())
        .expect_err("unterminated");
    assert!(err.contains("without '}'"), "{err}");
}

#[test]
fn the_translators_symbols_and_terminators_read_as_the_streamers_marks() {
    // "one#two" -> "WAH4N NAH4MBER TUW4": the symbol's own spelling is a word
    let u = speak(" WAH4N NAH4MBER TUW4");
    let codes: Vec<u8> = u.marks.iter().map(|m| m.code).collect();
    let first = |c: u8| {
        codes.iter().position(|&x| x == c).unwrap_or_else(|| panic!("code {c:#x} in the ring"))
    };
    // W (0x38) opens "WAH4N", M (0x3c) opens "NAH4MBER", T opens "TUW4": in that order
    assert!(first(0x38) < first(0x3c) && first(0x3c) < first(T), "{codes:#04x?}");
    // '!' became '.': the sentence terminator record (code 1) rides the ring
    let blood = speak(" BLAH5D.");
    assert!(blood.marks.iter().any(|m| m.code == 1), "the period rides as code 1");
}
