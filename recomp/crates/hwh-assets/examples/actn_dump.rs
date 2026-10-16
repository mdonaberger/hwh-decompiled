//! Dump: ACTN action records + POSE side words for rosters 6-8 (the
//! Chuck lane: 6 = Chuck, 7 = Billie, 8 = J.J. cross-reference), plus a
//! whole-corpus scan for 63xx body refs (the park-pose question).
//! Read-only helper, not shipped.
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::ResourceLibrary::load_dir(&root.join("iso_extract"))
        .expect("load iso_extract");

    for roster in [6i16, 7, 8, 16, 20] {
        println!("== roster {roster} ACTN (pose_list order)");
        for a in hwh_assets::actn::pose_list(&lib, roster) {
            print!("ACTN {:4} name={:?} name3={:?} nops={}", a.id, a.name, a.name3, a.ops.len());
            for op in &a.ops {
                let tag = match hwh_assets::actn::runner_tag(op.op) {
                    Some(t) => format!("{t:?}"),
                    None => "BAD".to_string(),
                };
                print!("  | op{} {tag} arg {}", op.op, op.arg);
            }
            println!();
        }
        println!("== roster {roster} POSE (commit_sequence order = ascending id)");
        let db = hwh_assets::db::PoseDb::open(&lib);
        for r in db.commit_sequence(roster) {
            println!(
                "POSE {:4} slot={} side={} caption={:?}",
                r.id, r.slot, r.side, r.caption
            );
        }
        println!();
    }

    println!("== corpus scan: ACTN op args in 6300..=6399 (any roster 1-22)");
    let mut hits = 0;
    for roster in 1..=22i16 {
        for a in hwh_assets::actn::pose_list(&lib, roster) {
            for op in &a.ops {
                if (6300..=6399).contains(&op.arg) {
                    hits += 1;
                    println!(
                        "ACTN {} (roster {roster}) op{} arg {} -- {}",
                        a.id,
                        op.op,
                        op.arg,
                        if op.arg == 6354 { "<<< 6354" } else { "" }
                    );
                }
            }
        }
    }
    println!("6300-6399 arg hits: {hits}");
}
