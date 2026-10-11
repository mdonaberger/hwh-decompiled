//! ACTN pose-list resources — the per-roster action roster (SLICE 33p).
//!
//! A character's state-op payloads (op-2 mood, op-4 facing — see
//! `hwh_logic::state_ops`) are 1-based indices into the roster's ACTN
//! list: `pose_list[p]` = ACTN id `roster*100 + p`, p 1-based. Every
//! roster 1-22 ships its list in exactly one ACTORS fork (ACTORS1
//! rosters 1-10, ACTORS2 11-15, ACTORS3 16-18, ACTORS4 19-22), ids
//! contiguous per roster; only these four forks carry ACTN.
//!
//! Byte format — verified exact: all 183 fork records decode with the
//! final op landing precisely on the resource end, and the 5 measured
//! state-op identities cross-check (1502 "laugh", 1503 "get angry",
//! 1601 "open a book", 1604 "growl", 2002 "cry"):
//!
//! ```text
//! u16be  name_len            // stored size of the NUL-padded name
//! u8[..] name               // mac_roman
//! u16be  name3_len          // stored size + 1 (writer pads to even)
//! u8[..] name3              // third-person form ("cry" → "cries")
//! u8     nops
//! nops × { u16be op, u16be arg }
//! ```
//!
//! Ops (no other op value appears in any fork record):
//! - `0` — body sprite id `roster*1000 + n` (n 400-700 nominal; forks use 500-738)
//! - `1` — face sprite id `roster*1000 + n` (n 1-31 nominal; rosters 11-22
//!   always reference their own roster; the ACTORS1 stock cast's face ops
//!   cross-reference other rosters' faces, e.g. ACTN 101 → 23001, which
//!   exists in no fork)
//! - `3` — turn code (1-8; one record uses 13)
//!
//! Data-format port only — nothing renders from it yet. The op-2/op-4
//! payload→art-family table (`pose_list_family` in hwh-logic) stays
//! measured: the family column has no serialized source (consumed ×100
//! at decomp:12660/12715/12949, built by the undecompiled Borland
//! streamable loader — seg-1088 vtable vfuncs), while the list
//! IDENTITY — which action index p names — is the data above.

use crate::byter::ByteReader;
use crate::mac_roman;
use crate::rsrc::ResourceLibrary;

/// One ACTN op: `op` 0 = body sprite, 1 = face sprite, 3 = turn code.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ActnOp {
    pub op: u16,
    pub arg: u16,
}

/// One decoded ACTN action.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ActnAction {
    /// ACTN resource id = `roster*100 + p` (p = 1-based pose-list index).
    pub id: i16,
    /// Action name, NUL padding stripped ("open a book").
    pub name: String,
    /// Third-person form ("opens a book").
    pub name3: String,
    /// Ops in stored order.
    pub ops: Vec<ActnOp>,
}

/// Decode one ACTN record; None on any truncation or short header.
pub fn decode_actn(id: i16, data: &[u8]) -> Option<ActnAction> {
    let mut r = ByteReader::new(data);
    let name_len = r.read_u16be()? as usize;
    let name = read_padded(&mut r, name_len)?;
    let name3_len = r.read_u16be()? as usize;
    let name3 = read_padded(&mut r, name3_len.saturating_sub(1))?;
    let nops = *r.data.get(r.pos)?;
    r.pos += 1;
    let mut ops = Vec::with_capacity(nops as usize);
    for _ in 0..nops {
        let op = r.read_u16be()?;
        let arg = r.read_u16be()?;
        ops.push(ActnOp { op, arg });
    }
    Some(ActnAction {
        id,
        name,
        name3,
        ops,
    })
}

/// The roster's ACTN list in pose-list order: `out[p-1]` is the action
/// for 1-based pose-list index p. Scans ids `roster*100 + 1..=32` in
/// order, skipping ids the forks don't carry (observed lists are
/// contiguous, longest 11).
pub fn pose_list(lib: &ResourceLibrary, roster: i16) -> Vec<ActnAction> {
    let mut out = Vec::new();
    for p in 1..=32i16 {
        let id = roster * 100 + p;
        if let Some(action) = lib
            .resource(b"ACTN", id)
            .and_then(|data| decode_actn(id, data))
        {
            out.push(action);
        }
    }
    out
}

/// Read `len` bytes at the cursor as a NUL-padded mac_roman string
/// (padding stripped at the first NUL), advancing the cursor.
fn read_padded(r: &mut ByteReader, len: usize) -> Option<String> {
    let end = r.pos.checked_add(len)?;
    let raw = r.data.get(r.pos..end)?;
    r.pos = end;
    let len = raw.iter().position(|&b| b == 0).unwrap_or(raw.len());
    Some(mac_roman::decode(&raw[..len]))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Synthetic replica of ACTN 2002's byte layout ("cry"/"cries").
    fn synth_cry() -> Vec<u8> {
        let mut v = Vec::new();
        v.extend_from_slice(&6u16.to_be_bytes()); // name_len: "cry" + 3 NUL
        v.extend_from_slice(b"cry\0\0\0");
        v.extend_from_slice(&8u16.to_be_bytes()); // name3_len = stored 7 + 1
        v.extend_from_slice(b"cries\0\0");
        v.push(2); // nops
        v.extend_from_slice(&0u16.to_be_bytes());
        v.extend_from_slice(&20525u16.to_be_bytes()); // body 20000 + 525
        v.extend_from_slice(&3u16.to_be_bytes());
        v.extend_from_slice(&1u16.to_be_bytes());
        v
    }

    #[test]
    fn synthetic_record_decodes() {
        let a = decode_actn(2002, &synth_cry()).expect("decode");
        assert_eq!(a.id, 2002);
        assert_eq!(a.name, "cry");
        assert_eq!(a.name3, "cries");
        assert_eq!(
            a.ops,
            vec![
                ActnOp { op: 0, arg: 20525 },
                ActnOp { op: 3, arg: 1 },
            ]
        );
    }

    #[test]
    fn every_strict_prefix_is_truncated() {
        let rec = synth_cry();
        assert!(decode_actn(2002, &[]).is_none());
        for n in 1..rec.len() {
            assert!(decode_actn(2002, &rec[..n]).is_none(), "cut at {n}");
        }
    }

    #[test]
    fn garbage_header_is_rejected() {
        // Name length running past the resource end.
        let mut v = 5000u16.to_be_bytes().to_vec();
        v.extend_from_slice(b"cry");
        assert!(decode_actn(1, &v).is_none());
    }

    /// The 5 measured state-op identities, now data-backed: pose-list
    /// entry [p-1] must BE that ACTN action. 1604's fork name is
    /// "growl" — the state-op instrument's earlier "crawl" reading was
    /// stale dev boilerplate, not the resource.
    #[test]
    fn measured_state_op_identities_are_actn_backed() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let r15 = pose_list(&lib, 15);
        assert_eq!(r15[1].id, 1502);
        assert_eq!(r15[1].name, "laugh");
        assert_eq!(r15[2].id, 1503);
        assert_eq!(r15[2].name, "get angry");
        let r16 = pose_list(&lib, 16);
        assert_eq!(r16[0].id, 1601);
        assert_eq!(r16[0].name, "open a book");
        assert_eq!(r16[3].id, 1604);
        assert_eq!(r16[3].name, "growl");
        let r20 = pose_list(&lib, 20);
        assert_eq!(r20[1].id, 2002);
        assert_eq!(r20[1].name, "cry");
    }

    #[test]
    fn actn_1502_laugh_record_shape() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let data = lib.resource(b"ACTN", 1502).expect("ACTN 1502");
        let a = decode_actn(1502, data).expect("decode");
        assert_eq!(a.name, "laugh");
        assert_eq!(a.name3, "laughs");
        assert_eq!(a.ops.len(), 17);
        assert_eq!(a.ops[0], ActnOp { op: 0, arg: 15608 });
        assert!(a.ops.contains(&ActnOp { op: 1, arg: 15017 }));
    }

    /// Fork census: per-roster ACTN counts (rosters 1-10 in ACTORS1,
    /// 11-15 ACTORS2, 16-18 ACTORS3, 19-22 ACTORS4; 183 records total).
    #[test]
    fn per_roster_action_counts() {
        let Some(lib) = fork_lib() else {
            return;
        };
        const CENSUS: [(i16, usize); 22] = [
            (1, 7),
            (2, 8),
            (3, 9),
            (4, 7),
            (5, 7),
            (6, 5),
            (7, 7),
            (8, 8),
            (9, 7),
            (10, 6),
            (11, 10),
            (12, 9),
            (13, 8),
            (14, 11),
            (15, 10),
            (16, 10),
            (17, 10),
            (18, 9),
            (19, 8),
            (20, 9),
            (21, 10),
            (22, 8),
        ];
        let mut total = 0;
        for (roster, n) in CENSUS {
            let list = pose_list(&lib, roster);
            assert_eq!(list.len(), n, "roster {roster}");
            assert_eq!(list[0].id, roster * 100 + 1, "roster {roster} first id");
            total += list.len();
        }
        assert_eq!(total, 183);
    }

    /// Op vocabulary over every fork record: only 0/1/3. Arg shapes:
    /// body = roster*1000 + n everywhere; face = roster*1000 + n
    /// (1-31) for rosters 11-22 — the ACTORS1 stock cast's face ops
    /// cross-reference other rosters' faces (e.g. ACTN 101 → 23001,
    /// which exists in no fork), so face shape is only asserted where
    /// the game's playable cast lives.
    #[test]
    fn op_vocabulary_and_arg_shapes() {
        let Some(lib) = fork_lib() else {
            return;
        };
        for roster in 1..=22 {
            for a in pose_list(&lib, roster) {
                assert!(!a.ops.is_empty(), "ACTN {} has no ops", a.id);
                for op in &a.ops {
                    match op.op {
                        0 => {
                            let n = i32::from(op.arg) - i32::from(roster) * 1000;
                            assert!((400..=738).contains(&n), "ACTN {} body n {n}", a.id);
                        }
                        1 => {
                            if roster >= 11 {
                                let n = i32::from(op.arg) - i32::from(roster) * 1000;
                                assert!((1..=31).contains(&n), "ACTN {} face n {n}", a.id);
                            }
                        }
                        3 => assert!(
                            (1..=8).contains(&op.arg) || op.arg == 13,
                            "ACTN {} turn {}",
                            a.id,
                            op.arg
                        ),
                        _ => panic!("ACTN {} unexpected op {}", a.id, op.op),
                    }
                }
            }
        }
    }

    /// Roster 1 decodes from ACTORS1 — the format is fork-wide, not
    /// just the 11-22 rosters the state-op instrument measured.
    #[test]
    fn roster1_list_decodes_from_actors1() {
        let Some(lib) = fork_lib() else {
            return;
        };
        let r1 = pose_list(&lib, 1);
        assert_eq!(r1[0].name, "cry");
        assert_eq!(r1[1].name, "go bonkers");
        assert_eq!(r1[2].name, "laugh");
        assert_eq!(r1[3].name, "eat pizza");
    }

    fn fork_lib() -> Option<ResourceLibrary> {
        let dir = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .join("iso_extract");
        if !dir.exists() {
            eprintln!("skipping: iso_extract/ not present (gitignored)");
            return None;
        }
        Some(ResourceLibrary::load_dir(&dir).expect("load forks"))
    }
}
