//! W35-ACTN probe: does the ACTN container carry ANY byte after the last op
//! (an end/latch/reset field)? Walks EVERY ACTN record in EVERY loaded fork,
//! decodes with the production `decode_actn`, and reports resource_len vs
//! consumed_len (the decode consumes exactly name+name3+nops+nops*8 when no
//! extra field exists). Also dumps the band rosters' full op streams.
//! Read-only helper, not shipped.
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::ResourceLibrary::load_dir(&root.join("iso_extract"))
        .expect("load iso_extract");

    // 1) exhaustive census: every ACTN record, consumed vs resource length.
    // consumed-length check computed on the raw layout directly.
    let mut raw_bad = Vec::new();
    let mut raw_total = 0usize;
    for id in 101..=2299i16 {
        let Some(data) = lib.resource(b"ACTN", id) else { continue };
        raw_total += 1;
        let mut p = 0usize;
        let nl = u16::from_be_bytes([data[0], data[1]]) as usize;
        p += 2 + nl;
        let n3l = u16::from_be_bytes([data[p], data[p + 1]]) as usize;
        p += 2 + n3l.saturating_sub(1); // stored name3 = len-1 (writer pad word)
        let nops = data[p];
        p += 1;
        // every op value must be in the runner tag space 0..=4 and args u16
        let mut ops_ok = true;
        for i in 0..nops as usize {
            let op = u16::from_be_bytes([data[p + 4 * i], data[p + 4 * i + 1]]);
            if hwh_assets::actn::runner_tag(op).is_none() {
                ops_ok = false;
            }
        }
        p += 4 * nops as usize;
        let tail = data.len() - p;
        if tail != 0 || !ops_ok {
            raw_bad.push((id, data.len(), p, tail, ops_ok));
        }
    }
    println!(
        "census: {raw_total} ACTN records, {} with nonzero tail or bad op:",
        raw_bad.len()
    );
    for b in &raw_bad {
        println!("  id={} res_len={} consumed={} tail={} ops_ok={}", b.0, b.1, b.2, b.3, b.4);
    }

    // 2) band rosters verbatim (3 = Tiffanie band B; 6/7/8 = Chuck/Billie/JJ).
    for roster in [3i16, 6, 7, 8] {
        println!("== roster {roster}");
        for a in hwh_assets::actn::pose_list(&lib, roster) {
            print!(
                "ACTN {:4} {:?} nops={} cel_ticks@5={}",
                a.id,
                a.name,
                a.ops.len(),
                a.ops.iter().filter(|o| o.op == 0).count() * 5
                    + a.ops.iter().filter(|o| o.op == 3).map(|o| o.arg as usize).sum::<usize>()
            );
            for op in &a.ops {
                print!(" | {} {}", op.op, op.arg);
            }
            println!();
        }
    }
}
