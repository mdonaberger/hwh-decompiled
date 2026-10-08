//! Spot registry — named anchor points on a background (`spot` resources,
//! listed by the companion `spt#` resource).
//!
//! Format (verified against MAIN.RF): a `spot` resource is 10 bytes:
//!   u16be 0x000A             — constant 10 (record size in bytes)
//!   i16be x, i16be y         — anchor position (feet point)
//!   i16be x2, i16be y2       — second point (spot extent / facing target)
//! The spot's NAME lives in the resource fork's name table (e.g.
//! "StageLeftSpot", "BelowStageSpot" in MAIN.RF). The `spt#` resource with
//! the same id lists the spot ids on a background in order.
//!
//! The original looks spots up by name (`FindSpot_1` / `ShowSpriteAtSpot_2`,
//! seg 1018; error string "Couldn_t_find_spot_resource" when the `spot`
//! resource is absent, "Couldn_t_find_preloaded_spot" when the name isn't
//! in the preloaded list).

/// One named anchor point.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Spot {
    pub name: String,
    pub x: i16,
    pub y: i16,
    pub x2: i16,
    pub y2: i16,
}

/// The 10-byte record constant at offset 0 of every `spot` resource.
pub const SPOT_RECORD_SIZE: u16 = 10;

impl Spot {
    /// Decode the 10-byte record; `name` comes from the resource name table.
    pub fn decode(name: &str, data: &[u8]) -> Option<Spot> {
        if data.len() != 10 {
            return None;
        }
        let size = u16::from_be_bytes([data[0], data[1]]);
        if size != SPOT_RECORD_SIZE {
            return None;
        }
        let w = |i: usize| i16::from_be_bytes([data[i], data[i + 1]]);
        Some(Spot { name: name.to_string(), x: w(2), y: w(4), x2: w(6), y2: w(8) })
    }
}

/// A background's spot list: id-ordered spots + name lookup.
#[derive(Clone, Debug, Default)]
pub struct SpotRegistry {
    spots: Vec<Spot>,
}

impl SpotRegistry {
    pub fn new() -> SpotRegistry {
        SpotRegistry { spots: Vec::new() }
    }

    /// From a list of decoded spot resources (in `spt#` order).
    pub fn from_spots(spots: Vec<Spot>) -> SpotRegistry {
        SpotRegistry { spots }
    }

    /// Find a spot by name — the `FindSpot_1` path.
    pub fn find(&self, name: &str) -> Option<&Spot> {
        self.spots.iter().find(|s| s.name == name)
    }

    pub fn len(&self) -> usize {
        self.spots.len()
    }

    pub fn is_empty(&self) -> bool {
        self.spots.is_empty()
    }

    pub fn all(&self) -> &[Spot] {
        &self.spots
    }
}

/// The original's verbatim lookup-failure strings (seg 1018 / 10a0).
pub const ERR_NO_SPOT_RESOURCE: &str = "Couldn_t_find_spot_resource";
pub const ERR_NO_PRELOADED_SPOT: &str = "Couldn_t_find_preloaded_spot";

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn decodes_main_rf_spot0() {
        // MAIN.RF spot 0 (name "ge..." per name table): coords (132,260),(132,260)
        let s = Spot::decode("StageLeftSpot", &[0x00, 0x0a, 0x00, 0x84, 0x01, 0x04, 0x00, 0x84, 0x01, 0x04]).expect("decodes");
        assert_eq!(s.name, "StageLeftSpot");
        assert_eq!((s.x, s.y, s.x2, s.y2), (132, 260, 132, 260));
    }

    #[test]
    fn decodes_spot3_with_negative_coords() {
        // MAIN.RF spot 3: coords (-20,-20),(500,10)
        let s = Spot::decode("BelowStageSpot", &[0x00, 0x0a, 0xff, 0xec, 0xff, 0xec, 0x01, 0xf4, 0x00, 0x0a]).expect("decodes");
        assert_eq!((s.x, s.y, s.x2, s.y2), (-20, -20, 500, 10));
    }

    #[test]
    fn rejects_bad_size_or_length() {
        assert!(Spot::decode("x", &[0x00, 0x0a, 1, 2, 3, 4, 5, 6, 7, 8, 9]).is_none()); // 11 bytes
        assert!(Spot::decode("x", &[0x00, 0x0b, 1, 2, 3, 4, 5, 6, 7, 8]).is_none()); // wrong constant
    }

    #[test]
    fn find_by_name() {
        let reg = SpotRegistry::from_spots(vec![
            Spot { name: "Left".into(), x: 1, y: 2, x2: 3, y2: 4 },
            Spot { name: "Right".into(), x: 5, y: 6, x2: 7, y2: 8 },
        ]);
        assert_eq!(reg.find("Right").unwrap().x, 5);
        assert!(reg.find("Offstage").is_none());
    }
}
