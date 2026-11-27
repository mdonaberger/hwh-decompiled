//! The frame record as the SoftVoice streamer sees it — the facts behind
//! `SVSyncMessages` (`docs/speech-protocol.md` §5).
//!
//! Win16 `svtts.dll` streams one 32-byte record per synthesis frame. The
//! crate's [`CtlEvent`] is that record with the same byte layout: `+0x17`
//! the flag byte, `+0x1A` the mouth class (`sel_1a`), `+0x0B` the phoneme
//! code, `+0x1C` / `+0x1E` the two marker operands. The Win16 per-phoneme
//! table the selector column reads is byte-identical to the crate's
//! `T4_PHONEMES` / `T4_SEL` (checked on 26 codes against svtts.dll DGROUP
//! `0x1A0F + 26·(code − 1)`), so the events need no translation.
//!
//! This module adds the one thing the events do not carry — where each
//! played frame sits on the sample timeline — and states the DLL's
//! notification table once, so every host can share it:
//!
//! | record fact | the DLL posts (narrate flags in parentheses) | value |
//! |---|---|---|
//! | `flags & 0x02` | 1004 (flags `& 1`) | 0 |
//! | `flags & 0x04` | 1005 (flags `& 2`) | 0 |
//! | `flags & 0x01` | 1006 (flags `& 4`) | `code` |
//! | `flags & 0x08` | 1007 (always) | `w1e`, low byte |
//! | `flags & 0x20` | 1003 (always) | `w1c` |
//! | `mouth` differs from the previous record's | 1008 (flags `& 8`) | `mouth` |
//!
//! Source: svtts.dll `1:20b5–0x2167`. Flags bit `0x40` turns the first,
//! fourth and last rows off; the compare slot for the mouth class starts
//! at 0. A notification is due at the START of the record that raised it
//! (`1:2461` queues it before `1:2168` advances the stream clock). Hollywood
//! High narrates with flags = 8, so it receives 1008, 1007 and the
//! end-of-utterance 1001. The 1007s are MAIN16's own: it writes
//! `" {{usync 1}} "` in front of every chunk it hands to PrepareToSpeakText
//! (lift seg053 data `0xFF55`; see `super::phonemize::commands::strip_user_sync`),
//! and the streamer answers the flag-`0x08` record after each mark.
//! 1003 needs flag `0x20` — an opcode-820 token, which nothing in
//! Hollywood High emits — so it never fires there.
//!
//! The played walk is the renderer's own (`CtlRenderer::render_events`,
//! `frames::played_words`): the first five written events never play, a
//! terminator (`row_f1 == 0xff`) or an event after a code-1/2 event ends
//! playback. Win16 skips its pre-roll the same way (the streamer starts at
//! record 11, `1:1d6c`), so both timelines begin at the first played frame.

use super::ctl::CtlEvent;
use super::frames::event_sample_count;

/// One played frame record with its timeline position. `sample` indexes
/// the utterance's samples (16-bit mono at the core rate).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SyncMark {
    /// The frame's first sample.
    pub sample: u64,
    /// Record byte `+0x17`.
    pub flags: u8,
    /// Record byte `+0x1A` — the mouth class, 0..=10.
    pub mouth: u8,
    /// Record byte `+0x0B` — the phoneme code.
    pub code: u8,
    /// Record word `+0x1C` (marker token 0x334's operand).
    pub w1c: u16,
    /// Record word `+0x1E` (marker token 0x352's operand).
    pub w1e: u16,
}

/// A notification the streamer would post, at its due sample.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Notification {
    /// The frame's first sample — when the message becomes due.
    pub sample: u64,
    /// The `SVSyncMessages` wParam: 1003..=1008.
    pub message: u16,
    /// The word the receiver reads at `lParam + 8`.
    pub value: u16,
}

/// `SVNarrate` flags bit that disables every record fact except the
/// unconditional 1003 / 1007.
pub const NARRATE_NO_TIMED_NOTIFY: u32 = 0x40;

/// The played events with their sample positions, starting `base_sample`
/// samples into the utterance.
#[must_use]
pub fn sync_marks(events: &[CtlEvent], core_rate: u32, base_sample: u64) -> Vec<SyncMark> {
    let mut prev_code: Option<u8> = None;
    let mut sample = base_sample;
    let mut out = Vec::new();
    for ev in events.iter().skip(5) {
        if ev.row_f1 == 0xff {
            break;
        }
        if matches!(prev_code, Some(1 | 2)) {
            break;
        }
        out.push(SyncMark {
            sample,
            flags: ev.flags,
            mouth: ev.sel_1a,
            code: ev.code,
            w1c: ev.w1c,
            w1e: ev.w1e,
        });
        sample += u64::try_from(event_sample_count(core_rate, ev.dur)).unwrap_or(u64::MAX);
        prev_code = Some(ev.code);
    }
    out
}

/// Restate the marks' mouth classes as the Win16 engine — the one
/// Hollywood High shipped with — assigns them. Its selector column differs
/// from the 1998 column the events carry at exactly one code, T (0x52: 9
/// there, the class D has; 6 in 1998), and that slot is read only by T's
/// own frames: a phoneme takes its successor's class past its midpoint
/// only when its own feature dword has bits `0xC0100000`, and neither T's
/// (`0x01040002`) nor P's (`0x01040400`, the code before it) does. So the
/// retarget touches T's marks alone.
pub fn retarget_mouth_win16(marks: &mut [SyncMark]) {
    use super::engine_tables::{T4_SEL, T4_SEL_WIN16_DIFF};
    for m in marks.iter_mut() {
        if let Some(&(code, sel)) = T4_SEL_WIN16_DIFF.iter().find(|(c, _)| u16::from(*c) == u16::from(m.code)) {
            assert_eq!(
                m.mouth, T4_SEL[usize::from(code)],
                "a {} frame must carry its own class", m.code
            );
            m.mouth = sel;
        }
    }
}

/// The notifications `svtts.dll`'s streamer queues for one utterance
/// narrated with `flags` (the second `SVNarrate` argument), in the order it
/// queues them. End-of-utterance (1001) is not a record fact and is not
/// produced here.
#[must_use]
pub fn notifications(marks: &[SyncMark], flags: u32) -> Vec<Notification> {
    let mut out = Vec::new();
    if flags & NARRATE_NO_TIMED_NOTIFY != 0 {
        for m in marks {
            if m.flags & 0x08 != 0 {
                out.push(Notification { sample: m.sample, message: 1007, value: m.w1e & 0x00FF });
            }
            if m.flags & 0x20 != 0 {
                out.push(Notification { sample: m.sample, message: 1003, value: m.w1c });
            }
        }
        return out;
    }
    let mut last_mouth = 0u8;
    for m in marks {
        if flags & 0x08 != 0 && m.mouth != last_mouth {
            last_mouth = m.mouth;
            out.push(Notification { sample: m.sample, message: 1008, value: u16::from(m.mouth) });
        }
        if flags & 0x04 != 0 && m.flags & 0x01 != 0 {
            out.push(Notification { sample: m.sample, message: 1006, value: u16::from(m.code) });
        }
        if flags & 0x02 != 0 && m.flags & 0x04 != 0 {
            out.push(Notification { sample: m.sample, message: 1005, value: 0 });
        }
        if flags & 0x01 != 0 && m.flags & 0x02 != 0 {
            out.push(Notification { sample: m.sample, message: 1004, value: 0 });
        }
        if m.flags & 0x08 != 0 {
            out.push(Notification { sample: m.sample, message: 1007, value: m.w1e & 0x00FF });
        }
        if m.flags & 0x20 != 0 {
            out.push(Notification { sample: m.sample, message: 1003, value: m.w1c });
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A written event: code and duration byte, everything else zero.
    fn ev(code: u8, dur: u8) -> CtlEvent {
        CtlEvent { code, dur, ..CtlEvent::default() }
    }

    /// The stream terminator: `row_f1 == 0xff` (its code is irrelevant).
    fn term() -> CtlEvent {
        CtlEvent { row_f1: 0xff, ..CtlEvent::default() }
    }

    const RATE: u32 = 11_025;

    #[test]
    fn marks_follow_the_played_walk() {
        // 5 pre-roll events never play; dur byte 75 is 91 samples @11025.
        let mut events: Vec<CtlEvent> = (0..5).map(|_| ev(0x1b, 75)).collect();
        events.extend([ev(0x0b, 75), ev(0x25, 75), ev(0x54, 75), ev(0x41, 75), term(), ev(0x09, 75)]);
        let marks = sync_marks(&events, RATE, 0);
        assert_eq!(marks.iter().map(|m| m.code).collect::<Vec<_>>(), vec![0x0b, 0x25, 0x54, 0x41]);
        let n = u64::try_from(event_sample_count(RATE, 75)).unwrap();
        assert_eq!(marks.iter().map(|m| m.sample).collect::<Vec<_>>(), vec![0, n, 2 * n, 3 * n]);
        // the terminator ends playback before it, and a base offsets every mark
        let shifted = sync_marks(&events, RATE, 1000);
        assert_eq!(shifted[2].sample, 1000 + 2 * n);
    }

    #[test]
    fn a_code_1_or_2_event_is_the_last_played_frame() {
        let events = vec![ev(0, 75), ev(0, 75), ev(0, 75), ev(0, 75), ev(0, 75), ev(0x09, 75), ev(2, 75), ev(0x41, 75)];
        let marks = sync_marks(&events, RATE, 0);
        assert_eq!(marks.iter().map(|m| m.code).collect::<Vec<_>>(), vec![0x09, 2]);
    }

    #[test]
    fn hollywood_highs_flags_post_mouth_changes_only() {
        // flags = 8: a 1008 wherever the mouth class changes from the
        // previous record's (starting at 0), and the unconditional rows.
        let mut marks = vec![
            mark(0, 0x01, 1, 0x1b),
            mark(91, 0x01, 1, 0x1b),
            mark(182, 0x05, 7, 0x09),
            mark(273, 0x05, 7, 0x25),
            mark(364, 0x01, 1, 0x4d),
        ];
        let n = notifications(&marks, 8);
        assert_eq!(
            n,
            vec![
                Notification { sample: 0, message: 1008, value: 1 },
                Notification { sample: 182, message: 1008, value: 7 },
                Notification { sample: 364, message: 1008, value: 1 },
            ]
        );
        // a marker token in one record adds its unconditional messages
        marks[3].flags |= 0x08 | 0x20;
        marks[3].w1e = 0x1234;
        marks[3].w1c = 0x0500;
        let n = notifications(&marks, 8);
        assert_eq!(n.iter().map(|x| x.message).collect::<Vec<_>>(), vec![1008, 1008, 1007, 1003, 1008]);
        assert_eq!(n[2], Notification { sample: 273, message: 1007, value: 0x34 });
        assert_eq!(n[3], Notification { sample: 273, message: 1003, value: 0x0500 });
    }

    #[test]
    fn the_flag_bits_select_their_notification_classes() {
        // flag bits 1 | 2 | 4 in a record → 1004 / 1005 / 1006, each only
        // under its narrate flag; bit 0x40 leaves just the marker rows.
        let mut marks = vec![mark(0, 0x07, 5, 0x3c)];
        marks[0].w1e = 0x0007;
        marks[0].flags |= 0x08;
        let all = notifications(&marks, 0x0F);
        assert_eq!(all.iter().map(|x| x.message).collect::<Vec<_>>(), vec![1008, 1006, 1005, 1004, 1007]);
        assert_eq!(all[1].value, 0x3c, "1006 carries the phoneme code");
        assert_eq!(all[4].value, 7);
        let none = notifications(&marks, 0);
        assert_eq!(none.iter().map(|x| x.message).collect::<Vec<_>>(), vec![1007]);
        let masked = notifications(&marks, 0x4F);
        assert_eq!(masked.iter().map(|x| x.message).collect::<Vec<_>>(), vec![1007]);
        let mouth_only = notifications(&marks, 0x08);
        assert_eq!(mouth_only.iter().map(|x| x.message).collect::<Vec<_>>(), vec![1008, 1007]);
    }

    #[test]
    fn an_empty_utterance_notifies_nothing() {
        assert!(notifications(&[], 8).is_empty());
        assert!(notifications(&[], 0x1F).is_empty());
    }

    #[test]
    fn the_win16_column_moves_only_t() {
        // The events carry the 1998 column (T = 6); the Win16 engine
        // Hollywood High shipped with gives T the class D has.
        let mut marks = vec![
            mark(0, 0x01, 1, 0x1b),
            mark(91, 0x07, 9, 0x4e),
            mark(182, 0x07, 6, 0x52),
            mark(273, 0x07, 1, 0x51),
        ];
        retarget_mouth_win16(&mut marks);
        assert_eq!(
            marks.iter().map(|m| (m.code, m.mouth)).collect::<Vec<_>>(),
            vec![(0x1b, 1), (0x4e, 9), (0x52, 9), (0x51, 1)]
        );
        // D and T now share one shape: no change is posted between them
        let n = notifications(&marks, 8);
        assert_eq!(
            n,
            vec![
                Notification { sample: 0, message: 1008, value: 1 },
                Notification { sample: 91, message: 1008, value: 9 },
                Notification { sample: 273, message: 1008, value: 1 },
            ]
        );
        use super::super::engine_tables::{t4_sel_win16, T4_SEL, T4_SEL_WIN16_DIFF};
        for code in 0u16..110 {
            let differs = T4_SEL_WIN16_DIFF.iter().any(|(c, _)| u16::from(*c) == code);
            assert_eq!(t4_sel_win16(code) != T4_SEL[usize::from(code)], differs, "code {code}");
        }
    }

    fn mark(sample: u64, flags: u8, mouth: u8, code: u8) -> SyncMark {
        SyncMark { sample, flags, mouth, code, w1c: 0, w1e: 0 }
    }
}
