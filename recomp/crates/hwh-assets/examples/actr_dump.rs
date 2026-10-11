//! Probe: dump ACTR (actor roster) resources from all ACTORS forks —
//! id, fork, name, and payload hex (ticket 016 slice 31: the picker→family
//! table source). Read-only helper, not shipped.
fn main() {
    let lib = hwh_assets::ResourceLibrary::load_dir(std::path::Path::new("../iso_extract"))
        .expect("load iso_extract");
    let mut ids: Vec<i16> = lib
        .resources_of_type("ACTR")
        .into_iter()
        .map(|(id, _)| id)
        .collect();
    ids.sort_unstable();
    ids.dedup();
    for id in ids {
        let (path, data) = lib.lookup(b"ACTR", id).expect("ACTR lookup");
        let hex: String = data
            .iter()
            .map(|b| format!("{b:02x}"))
            .collect::<Vec<_>>()
            .join(" ");
        println!(
            "ACTR id {id:3} len={:3} fork={} name={:?}\n  {hex}",
            data.len(),
            path.file_name().unwrap().to_string_lossy(),
            lib.resource_name(b"ACTR", id).unwrap_or_default()
        );
    }
}
