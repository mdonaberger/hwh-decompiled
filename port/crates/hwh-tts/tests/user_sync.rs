//! Hollywood High's `{usync N}` marks through the whole engine: where
//! they land on the sample timeline, what the streamer posts for them,
//! and that they leave the audio untouched.
//!
//! This is the spelling the Win16 streamer reads. MAIN16.DLL writes
//! `" {{usync 1}} "` in front of every chunk it hands to
//! PrepareToSpeakText (lift seg053 data 0xFF55), and SVTRAN's
//! SVTextToPhon copies each such word into SVNarrate's buffer as
//! `{usync 1}` — from the second `{` through the first `}`, the body
//! lower-cased (svtran.dll 1:1fa0). The streamer answers each with a
//! 1007 post (svtts.dll 1:213c, flag byte +0x17 bit 0x08) — the beat
//! HH16's word highlight steps on.

use hwh_tts::protocol::NARRATE_FLAGS_HH16;
use hwh_tts::sv::engine::{SvEngine, VoiceSpec};
use hwh_tts::sv::sync::notifications;

/// T (0x52) opens "today", DH (0x48) opens "the": the ring's own codes.
const T: u8 = 0x52;
const DH: u8 = 0x48;

fn speak(text: &str) -> hwh_tts::sv::engine::Utterance {
    SvEngine::new().speak_with_marks(text, &VoiceSpec::default()).expect("speak")
}

fn codes_1007(text: &str) -> Vec<(u64, u16)> {
    let u = speak(text);
    notifications(&u.marks, NARRATE_FLAGS_HH16)
        .into_iter()
        .filter(|n| n.message == 1007)
        .map(|n| (n.sample, n.value))
        .collect()
}

#[test]
fn each_mark_posts_1007_at_its_words_first_phone() {
    let text = " {usync 1} today was {usync 2} the day";
    let u = speak(text);
    // the frames carrying the marker flag, in order
    let flagged: Vec<(u64, u8, u16)> =
        u.marks.iter().filter(|m| m.flags & 0x08 != 0).map(|m| (m.sample, m.code, m.w1e)).collect();
    // the frames that open "today" and "the"
    let first_t = u.marks.iter().find(|m| m.code == T).expect("T opens today");
    let first_dh = u.marks.iter().find(|m| m.code == DH).expect("DH opens the");
    assert_eq!(flagged, vec![(first_t.sample, T, 1), (first_dh.sample, DH, 2)]);
    // and what the streamer posts for them under HH16's narrate flags
    assert_eq!(codes_1007(text), vec![(first_t.sample, 1), (first_dh.sample, 2)]);
}

#[test]
fn the_translators_buffer_posts_one_mark_per_chunk() {
    // SVTRAN's buffer: upper-case words, lower-case single-brace marks,
    // one sentence per spoken chunk (BIOCLASS's opening two)
    let with = speak(" {usync 1} TODAY WAS THE DAY. {usync 1} THEY WERE SUPPOSED.");
    let without = speak("  TODAY WAS THE DAY.  THEY WERE SUPPOSED.");
    // one flagged frame per chunk, each opening its word after silence
    let at: Vec<usize> =
        with.marks.iter().enumerate().filter(|(_, m)| m.flags & 0x08 != 0).map(|(i, _)| i).collect();
    assert_eq!(at.len(), 2, "one mark per chunk");
    for &i in &at {
        assert_eq!(with.marks[i - 1].code, 0x1b, "the mark opens a word after silence");
        assert_eq!(with.marks[i].w1e, 1);
    }
    // T opens "TODAY", DH opens "THEY"
    assert_eq!((with.marks[at[0]].code, with.marks[at[1]].code), (T, DH));
    assert_eq!(
        codes_1007(" {usync 1} TODAY WAS THE DAY. {usync 1} THEY WERE SUPPOSED."),
        vec![(with.marks[at[0]].sample, 1), (with.marks[at[1]].sample, 1)]
    );
    assert_eq!(with.audio, without.audio);
}

#[test]
fn marks_leave_the_audio_untouched() {
    // the mark is a space to the phonemizer: same words, same samples
    let with = speak(" {usync 1} today was the day. {usync 1} they were.");
    let without = speak("  today was the day.  they were.");
    assert_eq!(with.audio, without.audio);
    assert_eq!(with.audio.samples.len(), without.audio.samples.len());
    // and a text without marks posts no 1007 at all
    assert!(codes_1007(" today was the day.").is_empty());
}

#[test]
fn a_mark_after_the_last_word_lands_on_the_closing_silence() {
    let text = "hello {usync 1}";
    let u = speak(text);
    let at: Vec<usize> = u.marks.iter().enumerate().filter(|(_, m)| m.flags & 0x08 != 0).map(|(i, _)| i).collect();
    assert_eq!(at.len(), 1, "one mark, one flagged frame");
    let i = at[0];
    // the first frame of ring()'s closing tail: only the two 0x1b
    // silences follow it, and the frame before it is not silence
    assert!(u.marks[i..].iter().all(|m| m.code == 0x1b), "only the closing silences follow");
    assert_ne!(u.marks[i - 1].code, 0x1b, "the mark is the tail's first frame");
    assert_eq!((u.marks[i].code, u.marks[i].w1e), (0x1b, 1));
    assert_eq!(codes_1007(text), vec![(u.marks[i].sample, 1)]);
}

#[test]
fn a_word_that_yields_nothing_does_not_eat_the_mark() {
    // "--" makes no record: the mark passes to "day"
    let u = speak(" {usync 1} -- day");
    let flagged: Vec<_> = u.marks.iter().filter(|m| m.flags & 0x08 != 0).collect();
    assert_eq!(flagged.len(), 1);
    assert_eq!(flagged[0].code, 0x4e, "D (0x4e) opens 'day'");
    assert_eq!(flagged[0].w1e, 1);
}

#[test]
fn a_text_of_marks_only_is_not_speakable() {
    let err = SvEngine::new()
        .speak_with_marks(" {usync 1} ", &VoiceSpec::default())
        .expect_err("nothing to speak");
    assert!(err.contains("no speakable sentence"), "{err}");
}

#[test]
fn other_braced_commands_are_rejected_by_name() {
    let err = SvEngine::new()
        .speak_with_marks(" {wordsync 1} hello", &VoiceSpec::default())
        .expect_err("unknown keyword");
    assert!(err.contains("unknown embedded command {wordsync 1}"), "{err}");
    let err = SvEngine::new()
        .speak_with_marks(" {usync 1 hello", &VoiceSpec::default())
        .expect_err("unterminated");
    assert!(err.contains("without '}'"), "{err}");
}
