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
//! Ops (no other op value appears in any fork record) — the semantics are
//! the seg-1178 op-list runner's tag dispatch (MAIN16 1178:03c8, tag =
//! elem+4, param = elem+6, jump table cs:[bx+0x564] = {0420,0484,04ad,
//! 04b3,04d8}), which consumes these same stride-8 records through the
//! shared `FUN_1070_1f1a` GetAt (prog+0x20 base, count prog+0x1e):
//! - `0` — SetCel: body cel id `family*1000 + n` (n 400-700 nominal; forks
//!   use 500-738). At proxy load the engine rebases the stored arg to
//!   `(proxy_id/100)*1000 + arg % 1000` (1070:1b50-1b93: `idiv 100`,
//!   `imul ax,ax,0x3e8`, `idiv` by 1000, recombine) — an identity for
//!   every fork record (their body args are already family-matched), a
//!   rebase for anything else. The runner adds the +250 walk-pose bias
//!   only for walk jobs with the cel selector set (1178:0434-0443).
//! - `1` — face verb (runner api+0x30, 1178:0484-04a8); the load loop
//!   stores the arg VERBATIM (no rebase; it only marks the proxy's
//!   has-face byte, 1070:1b0c-1b18 `cmp es:[bx+4],1 → this[0x3e]=1`), so
//!   cross-roster face ids survive: ACTN 101 → 23001.
//! - `3` — frame wait: the runner calls the pacing verb api+0x24 with the
//!   param (1178:04b3-04d3); args 1-8 (one record uses 13) are wait
//!   ticks per program step, NOT turn/facing codes (the earlier
//!   "turn code" reading is contradicted by the runner dispatch; facing
//!   is POSE record data, `db::PoseRecord.side`).
//!
//! Data-format port only — nothing renders from it yet. The op-2/op-4
//! payload→art-family table (`pose_list_family` in hwh-logic) stays
//! measured. The ×100 family column the consumers read at
//! decomp:12660/12715/12949 is now load-decoded: it is the third stream
//! word of the per-roster type-0 descriptor, parsed by the streamable
//! Read FUN_1068_0e9a into descriptor+0x24 (1068:0f21-0f2c) and multiplied
//! by 100 in the descriptor's own list-building loops
//! (1068:0fac/0xffb/0x1049 `imul ax,ax,0x64`) to enumerate
//! HBBY/ACTN/MOOD ids `family*100 + i`. The descriptor stream itself is
//! served by the api resource layer (api+0x4bc), the same bounded-open
//! boundary `db.rs` records for the runtime streamable DB.

use crate::byter::ByteReader;
use crate::mac_roman;
use crate::rsrc::ResourceLibrary;

/// One ACTN op: `op` 0 = SetCel (body sprite), 1 = face verb, 3 = frame
/// wait; 2 = halt and 4 = stop exist only in the runner tag space, not the
/// forks. See the module docs for the runner cites.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ActnOp {
    pub op: u16,
    pub arg: u16,
}

/// The seg-1178 runner tag for an ACTN op byte (1178:0412-041b: load
/// elem+4, `cmp bx,4; ja 0x4e8` fatal, jump cs:[bx+0x564]). `Halt` and
/// `Stop` never appear in fork records but the runner dispatches them;
/// anything above 4 is the "bad tag" fatal at DGROUP:0x2cc8 (1178:04e8).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RunnerTag {
    /// SetCel — api+0x0c(thing, arg [+250 walk-pose bias if the job's cel
    /// selector +0x11 is set], 1178:0420-0468).
    SetCel,
    /// Face verb — api+0x30(thing, 1, 0, 0, arg) (1178:0484-04a8).
    Face,
    /// HALT — sets the runner's stop flag (1178:04ad-04b1).
    Halt,
    /// Frame wait — api+0x24(thing, arg) pacing verb (1178:04b3-04d3).
    Wait,
    /// Stop-walk — frees the job (1178:04d8-04e6).
    Stop,
}

/// The runner tag for an op byte, or None above the dispatch range
/// (`ja 0x4e8`, 1178:0412-0415 — tags 5+ hit the fatal reporter).
pub fn runner_tag(op: u16) -> Option<RunnerTag> {
    Some(match op {
        0 => RunnerTag::SetCel,
        1 => RunnerTag::Face,
        2 => RunnerTag::Halt,
        3 => RunnerTag::Wait,
        4 => RunnerTag::Stop,
        _ => return None,
    })
}

/// The family (roster) of an ACTN id: `id / 100` truncating, as the
/// engine computes it everywhere it needs the family — proxy load check
/// 1070:1b5c-1b62 (`bb 6400; cdq; f7fb idiv 100`), body rebase
/// 1070:1b60-1b66, face-consistency probe 10d0:11d7-11eb (its
/// `id % 100 == n - 1` check also proves the loader enumerates ACTN ids
/// 0-based per family: family*100 + i, i = 0..n-1), sprite rebase
/// 10d0:12ec-12ff, slot rebuild 1170:1ed2-1f00 (`imul ax,ax,0x3e8`).
pub fn family_of_action(id: i16) -> i16 {
    id / 100
}

/// The body-cel sprite id the engine derives for op-0 args at proxy load:
/// `(proxy_id/100)*1000 + arg % 1000` (1070:1b50-1b93). Every fork record
/// already carries family-matched body args, so this is the identity on
/// the forks — the rebase exists to pin foreign-family args to the proxy's
/// own roster (faces are NOT rebased; see the module docs).
pub fn engine_body_cel(proxy_id: i16, arg: u16) -> i32 {
    i32::from(proxy_id / 100) * 1000 + i32::from(arg % 1000)
}

/// The sprite-id base for a family: `family * 1000`
/// (`imul ax,ax,0x3e8` at 1170:1ed6/1ee8/1ef9, 10d0:12ff, 1058:02e5-0342;
/// the three-level composition `family*1000 + j*100 + cel` appears in
/// FUN_1058_025c's walk-cel loads at 1058:0300-0357).
pub fn cel_base(family: i16) -> i32 {
    i32::from(family) * 1000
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
                            "ACTN {} wait {}",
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

    /// The seg-1178 runner tag law as data (1178:0412-041b dispatch): the
    /// op bytes the forks carry map onto the runner's five-handler table,
    /// and op 3 is the WAIT pacing tag (api+0x24), not a turn.
    #[test]
    fn runner_tag_dispatch_law() {
        assert_eq!(runner_tag(0), Some(RunnerTag::SetCel));
        assert_eq!(runner_tag(1), Some(RunnerTag::Face));
        assert_eq!(runner_tag(2), Some(RunnerTag::Halt));
        assert_eq!(runner_tag(3), Some(RunnerTag::Wait));
        assert_eq!(runner_tag(4), Some(RunnerTag::Stop));
        assert_eq!(runner_tag(5), None);
    }

    /// The load-time body rebase (1070:1b50-1b93:
    /// `(id/100)*1000 + arg % 1000`) is the IDENTITY on every fork
    /// record — their op-0 args are already family-matched — while op-1
    /// face args are stored verbatim (no rebase in the load loop, only
    /// the has-face byte at proxy+0x3e), so the ACTN 101 → 23001
    /// cross-roster face reference survives into the runner.
    #[test]
    fn engine_body_cel_is_identity_on_forks_and_faces_stay_verbatim() {
        let Some(lib) = fork_lib() else {
            return;
        };
        for roster in 1..=22 {
            for a in pose_list(&lib, roster) {
                assert_eq!(family_of_action(a.id), roster, "ACTN {}", a.id);
                for op in &a.ops {
                    match op.op {
                        0 => {
                            assert_eq!(
                                engine_body_cel(a.id, op.arg),
                                i32::from(op.arg),
                                "ACTN {} body {}",
                                a.id,
                                op.arg
                            );
                        }
                        1 => {
                            // Verbatim: the load loop never rewrites elem+6
                            // for tag 1 (1070:1b0c-1b18 stores the flag
                            // only). Spot-pin the known cross-reference.
                            if a.id == 101 {
                                assert_eq!(op.arg, 23001);
                            }
                        }
                        _ => {}
                    }
                }
            }
        }
        // The rebase is NOT the identity for a foreign-family arg — the
        // law the engine applies when proxy id and arg family disagree.
        assert_eq!(engine_body_cel(101, 12522), 1522);
    }

    /// Family sprite-base law (`imul ax,ax,0x3e8`): cel ids compose as
    /// family*1000 + n; the ×100 consumer sites
    /// (decomp:12660/12715/12949) read descriptor+0x24 and multiply by
    /// 100 for the ACTN id space, the same family.
    #[test]
    fn family_cel_base_law() {
        assert_eq!(cel_base(12), 12000);
        assert_eq!(family_of_action(1502), 15);
        assert_eq!(family_of_action(101), 1);
        assert_eq!(family_of_action(2208), 22);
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
