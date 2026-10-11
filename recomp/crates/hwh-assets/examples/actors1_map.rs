//! Probe: dump ACTORS1.RF's resource map (type, id, name, data offset/length)
//! to locate the roster/picker records for families 1-10 (ticket 016 slice 31).
//! Read-only helper, not shipped.
fn main() {
    let path = std::path::Path::new("../iso_extract/ACTORS1.RF");
    let data = std::fs::read(path).expect("read ACTORS1.RF");
    let map = hwh_assets::rsrc::parse_resource_map(&data).expect("parse ACTORS1 map");
    println!("{} resources:", map.len());
    for r in &map {
        println!(
            "  id {:5} {:10} off={:#08x} len={:7}  name={:?}",
            r.id, r.type_code, r.data_offset, r.data_len, r.name
        );
    }
}
