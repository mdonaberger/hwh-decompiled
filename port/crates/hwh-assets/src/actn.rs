// law: ACTN action-script resource, format v3 BYTE-EXACT (readout 000 §2.1,
// 2026-11-01; org run 20261101-0817). Proxy type tag 7 in the 12-fourcc
// chain (MAIN16 `10b8:03af` writes 'ACTN'), ctor `1070:18de`, parse method
// = vtbl+4 → `1070:19e9` (stream open `1030:0dcf`, two verb reads, frame
// array at proxy+0x20, count at +0x1e, per-frame cel remap + has-sound
// flag at +0x3e `1070:1b09`); frames are 8-byte proxy elements
// {op@+4, arg@+6} fetched via `1070:1f1a`. The port keeps the FILE layout,
// not the proxy layout.
//
// Wire format (BE; the +2 verb-block quirk is load-bearing):
//
//   u16 l1; bytes v1[l1];      // verb-1 block: str + NUL + pad-to-even + 2 extra
//   u16 l2; bytes v2[l2-2];    // verb-3 block: str + NUL + pad-to-even
//   u16 N;                     // frame count (N's 2 bytes sit INSIDE l2's span)
//   N × { u16 op; u16 arg; }   // frames
//
// Robust parse: read l1, skip l1; read l2, skip l2-2; read N; read N×4
// bytes. Run-2009's "read verb then pad" reading mis-located N by the +2
// quirk; this module implements the corrected parse, verified 183/183 on
// the four ACTORS RFs (ACTORS1 71 / ACTORS2 48 / ACTORS3 29 / ACTORS4 35,
// zero failures, exact-length consumption — readout 000 §2.1).
//
// Frame ops (corpus census 3016 cel / 350 snd / 300 wait; zero op-2 and
// zero op-4 frames in any of the 183 scripts):
//   op 0 = cel: arg remapped at load (`1070:1b5b-1b9b`):
//       cel = (actnId/100)×1000 + arg%1000 — files store full ids (identity
//       in practice); the remap makes scripts design-portable.
//   op 1 = snd: arg = actor-local `snd ` resource id (11001 'rocks
//       back/forth' for ACTN 1101, 2001-2009 for design 2, ...).
//   op 3 = wait: arg n = n × speed extra ticks (thing+0x36 speed, default
//       6 ticks — HH16 `[0x6348]`).
//   op 2 (stop) / op 4 (child span) exist ONLY in the MAIN16 runner frame
//   table (`1178:0564`); no corpus file carries them — decode retains any
//   op byte verbatim (`ActnFrame::kind` returns None) rather than inventing
//   semantics.
#![allow(dead_code)]

use crate::mac_roman;

/// One decoded frame: the file's `{op, arg}` pair, verbatim (u16 BE each).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActnFrame {
    pub op: u16,
    pub arg: u16,
}

/// The corpus frame-op kinds (readout 000 §2.1). `None` = an op the corpus
/// never carries and only the engine's runner table names (2 stop / 4 child
/// span) — retained verbatim, never reinterpreted.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ActnOp {
    /// op 0 — SetCel(arg): the cel arg remaps through
    /// `(actnId/100)×1000 + arg%1000` (`1070:1b5b-1b9b`).
    Cel,
    /// op 1 — actor-local sound id (the proxy's has-sound flag +0x3e).
    Snd,
    /// op 3 — Wait(arg): arg × speed extra ticks.
    Wait,
}

impl ActnFrame {
    pub fn kind(&self) -> Option<ActnOp> {
        match self.op {
            0 => Some(ActnOp::Cel),
            1 => Some(ActnOp::Snd),
            3 => Some(ActnOp::Wait),
            _ => None,
        }
    }
}

/// One decoded ACTN script: the two verb strings plus the frame list.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActnScript {
    /// Verb-1 block's leading C string (present tense, e.g. `cry`).
    pub verb1: String,
    /// Verb-3 block's leading C string (3rd person, e.g. `cries`).
    pub verb3: String,
    pub frames: Vec<ActnFrame>,
}

/// The NUL-terminated string at the head of a verb block (mac_roman law).
fn verb_string(block: &[u8]) -> String {
    let end = block.iter().position(|&b| b == 0).unwrap_or(block.len());
    mac_roman::decode(&block[..end])
}

/// Decode one ACTN resource body, format v3 byte-exact (module header).
/// Requires EXACT consumption — the 183/183 corpus walk pinned zero
/// trailing bytes (readout 000 §2.1); a trailing-byte file is a format
/// violation, reported, never silently truncated.
pub fn decode(data: &[u8]) -> Result<ActnScript, String> {
    let mut p = 0usize;
    fn u16be(data: &[u8], p: &mut usize) -> Result<u16, String> {
        if p.checked_add(2).map(|e| e > data.len()).unwrap_or(true) {
            return Err(format!("truncated u16 at offset {}", p));
        }
        let v = u16::from_be_bytes([data[*p], data[*p + 1]]);
        *p += 2;
        Ok(v)
    }

    let l1 = u16be(data, &mut p)? as usize;
    if p + l1 > data.len() {
        return Err(format!("verb-1 block l1={} overruns {}", l1, data.len()));
    }
    let verb1 = verb_string(&data[p..p + l1]);
    p += l1;

    let l2 = u16be(data, &mut p)? as usize;
    // The +2 quirk: N's two bytes sit INSIDE l2's declared span, so the
    // verb-3 block is l2-2 bytes and the count read follows it.
    if l2 < 2 {
        return Err(format!("verb-3 block l2={} below the +2-quirk minimum", l2));
    }
    if p + (l2 - 2) > data.len() {
        return Err(format!("verb-3 block l2-2={} overruns {}", l2 - 2, data.len()));
    }
    let verb3 = verb_string(&data[p..p + (l2 - 2)]);
    p += l2 - 2;

    let n = u16be(data, &mut p)? as usize;
    let mut frames = Vec::with_capacity(n);
    for i in 0..n {
        let op = u16be(data, &mut p)?;
        let arg = u16be(data, &mut p)?;
        frames.push(ActnFrame { op, arg });
        let _ = i;
    }
    if p != data.len() {
        return Err(format!(
            "{} trailing bytes after {} frames (exact-consumption law)",
            data.len() - p,
            n
        ));
    }
    Ok(ActnScript { verb1, verb3, frames })
}

impl ActnScript {
    /// The op-0 cel frames in PLAY ORDER, remapped through the load-time
    /// law `(actnId/100)×1000 + arg%1000` (`1070:1b5b-1b9b`). This is the
    /// CYCLING frame list: the runner posts one SetCel per op-0 frame in
    /// queue order (`1178:0501-0519`), and the composite shows them one by
    /// one at 6 ticks each. An empty list = the script carries no cel frame
    /// (no corpus script does; the port never invents one).
    pub fn cel_frames(&self, actn_id: u32) -> Vec<u32> {
        self.frames
            .iter()
            .filter(|f| f.op == 0)
            .map(|f| (actn_id / 100) * 1000 + (f.arg as u32) % 1000)
            .collect()
    }

    /// The FIRST op-0 cel, remapped (the first entry of [`Self::cel_frames`]).
    /// `None` = the script carries no cel frame (no corpus script does; the
    /// port never invents one).
    pub fn first_cel(&self, actn_id: u32) -> Option<u32> {
        self.cel_frames(actn_id).first().copied()
    }

    /// The script's engine duration in ticks at `speed` ticks/frame-unit
    /// (thing+0x36, default 6 — HH16 `[0x6348]`): cel = 1×speed via
    /// api+0x0c's SetCel+Wait(−1) (`1020:1b35`), wait = n×speed via
    /// api+0x24 (`1020:1cca`), snd = 0 ticks. Law-doc arithmetic (the port
    /// holds the action STATIC — readout 000 §3.3 — so this is the engine's
    /// hypothetical cycling length, not the port's draw duration).
    pub fn total_ticks(&self, speed: u32) -> u32 {
        self.frames
            .iter()
            .map(|f| match f.kind() {
                Some(ActnOp::Cel) => speed,
                Some(ActnOp::Wait) => f.arg as u32 * speed,
                _ => 0,
            })
            .sum()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Build a v3 body: verb1, verb3, frames. The builder mirrors the wire
    /// layout INCLUDING the +2 quirk (l2's span covers the count's 2 bytes;
    /// verb blocks are NUL + padded to even + l1 carries 2 extra bytes).
    fn build(verb1: &str, verb3: &str, frames: &[(u16, u16)]) -> Vec<u8> {
        let mut out = Vec::new();
        let mut block = Vec::from(verb1.as_bytes());
        block.push(0);
        if block.len() % 2 != 0 {
            block.push(0);
        }
        block.extend_from_slice(&[0xAA, 0xBB]); // the +2 extra bytes inside l1
        out.extend_from_slice(&(block.len() as u16).to_be_bytes());
        out.extend_from_slice(&block);

        let mut block = Vec::from(verb3.as_bytes());
        block.push(0);
        if block.len() % 2 != 0 {
            block.push(0);
        }
        out.extend_from_slice(&((block.len() + 2) as u16).to_be_bytes()); // +2 quirk
        out.extend_from_slice(&block);
        out.extend_from_slice(&(frames.len() as u16).to_be_bytes()); // N inside l2's span
        for (op, arg) in frames {
            out.extend_from_slice(&op.to_be_bytes());
            out.extend_from_slice(&arg.to_be_bytes());
        }
        out
    }

    #[test]
    fn decodes_the_v3_layout_with_the_plus2_quirk() {
        let data = build("cry", "cries", &[(0, 1505), (1, 23001), (3, 6)]);
        let s = decode(&data).expect("decode");
        assert_eq!(s.verb1, "cry");
        assert_eq!(s.verb3, "cries");
        assert_eq!(
            s.frames,
            vec![
                ActnFrame { op: 0, arg: 1505 },
                ActnFrame { op: 1, arg: 23001 },
                ActnFrame { op: 3, arg: 6 },
            ]
        );
        assert_eq!(s.frames[0].kind(), Some(ActnOp::Cel));
        assert_eq!(s.frames[1].kind(), Some(ActnOp::Snd));
        assert_eq!(s.frames[2].kind(), Some(ActnOp::Wait));
    }

    #[test]
    fn first_cel_remaps_through_the_load_law() {
        // ACTN 101 'cry': first cel arg 1505 (files store full ids —
        // identity in practice) → (101/100)×1000 + 1505%1000 = 1505.
        let s = decode(&build("cry", "cries", &[(0, 1505), (0, 1506)])).unwrap();
        assert_eq!(s.first_cel(101), Some(1505));
        // ACTN 1301 'sulk' law row (readout 000 §2.1 / ticket 001): the
        // remap makes the SAME bytes resolve to 13500 under id 1301.
        let s = decode(&build("sulk", "sulks", &[(0, 1500), (1, 13017)])).unwrap();
        assert_eq!(s.first_cel(1301), Some(13500));
        // No cel frame → None (never invented).
        let s = decode(&build("x", "y", &[(1, 5), (3, 2)])).unwrap();
        assert_eq!(s.first_cel(101), None);
    }

    #[test]
    fn total_ticks_uses_the_engine_pacing() {
        let s = decode(&build("a", "b", &[(0, 1505), (3, 2), (1, 9), (0, 1506)])).unwrap();
        // cel 1×6 + wait 2×6 + snd 0 + cel 1×6 at the default speed 6.
        assert_eq!(s.total_ticks(6), 24);
        assert_eq!(s.total_ticks(1), 4);
    }

    #[test]
    fn truncation_and_trailing_bytes_are_errors() {
        let data = build("cry", "cries", &[(0, 1505)]);
        assert!(decode(&data[..data.len() - 1]).is_err(), "short frame");
        assert!(decode(&data[..6]).is_err(), "short verb block");
        let mut extra = data.clone();
        extra.push(0);
        assert!(decode(&extra).is_err(), "exact-consumption law");
    }

    #[test]
    fn unobserved_frame_ops_are_retained_verbatim() {
        let s = decode(&build("a", "b", &[(2, 7), (4, 9)])).unwrap();
        assert_eq!(s.frames[0].kind(), None, "op 2 stop: runner-only, retained");
        assert_eq!(s.frames[1].kind(), None, "op 4 child span: runner-only");
        assert_eq!(s.frames[0].op, 2);
        assert_eq!(s.frames[1].arg, 9);
    }
}
