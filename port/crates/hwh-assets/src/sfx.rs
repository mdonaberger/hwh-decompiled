// law: MAIN.RF `sndF` 0 — THE SOUND TABLE (1054 bytes): the SFX dialog's
// picker data. Structure (byte-verified against the resource): a u16be
// category id (0x000A) then the category pstring ("Animals"), followed by
// the sound entries — each [u16be snd id][u8 len][name] where `len` counts
// the name plus a 2..4-byte tail that bleeds into the next entry's leading
// zeros (the framing is not cleanly invertible; [INFERENCE] on the tail).
// The NAMES are unambiguous: maximal printable-ASCII runs, in table order.
// The editor-04 golden's six visible rows are the head of the list
// (bluebird / camel grunt #1 / camel grunt #2 / canary #1 / canary #2 /
// cardinal) — pinned byte-verbatim by hwh-host's editor_ui tests.

/// The printable-ASCII runs of a `sndF` resource body, in order: the
/// category (capitalized, no `#`) then its sound names.
pub fn sndf_strings(data: &[u8]) -> Vec<String> {
    let mut out = Vec::new();
    let mut run = Vec::new();
    let mut start = 0usize;
    for (i, &b) in data.iter().enumerate() {
        if (0x20..=0x7e).contains(&b) {
            if run.is_empty() {
                start = i;
            }
            run.push(b);
        } else if !run.is_empty() {
            if run.len() >= 3 {
                out.push(String::from_utf8_lossy(&run).to_string());
                let _ = start;
            }
            run.clear();
        }
    }
    if run.len() >= 3 {
        out.push(String::from_utf8_lossy(&run).to_string());
    }
    out
}

/// The Animals-category sound names from an open asset store (MAIN.RF
/// `sndF` 0's runs minus the category head). Empty when the resource is
/// absent — never invented.
pub fn sndf_animals(assets: &crate::Assets) -> Vec<String> {
    let Ok(rf) = assets.rf("MAIN") else { return Vec::new() };
    let Some(res) = rf.find("sndF", 0) else { return Vec::new() };
    let Some(data) = rf.data_of(res) else { return Vec::new() };
    let strings = sndf_strings(&data);
    let mut sounds: Vec<String> = strings.into_iter().filter(|s| *s != "Animals").collect();
    sounds.shrink_to_fit();
    sounds
}
