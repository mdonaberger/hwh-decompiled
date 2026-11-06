// law: the executor's per-op SOUND CLOCK (ticket 001 scope 1) — one scan of
// the iso_extract RFs builds id → (frames, rate_raw) for every 'snd '
// resource, so the sequential walk can block head one-shots and scene
// soundtracks for their measured lengths.
//
// Scan law: `rf::parse_resource_map` over SCENES1-3 + SOUND1-5, fourcc
// "snd ", resource data read per `rf::read_resource_data`; the stored-snd
// header fields come from `snd::stored_header` (frames @0x2a, rate @0x1c —
// the engine's ParseSoundFormat `10e0:12f2` layout, snd.rs module header).
//
// Tick laws (snd.rs module header, ticket 001):
//   * ENGINE law (scene soundtracks): ticks = floor(frames×30 / (rate>>16
//     thousand-truncated)) — 1538 = 297, 1544 = 303.
//   * FILE law (one-shots): ticks = floor(frames×30 / (rate>>16)) — the
//     measured durs.py/recon2.py table (804=33 … 1111=229).
// The class split is carried by hwh-logic::timeline::SOUNDTRACK_IDS
// (readout-000 §1.4: demo 1538/1544, 005 1014, bioclass 1026 — the SCENES2
// bank 1535..1552 are the scene-named ambiences).
#![allow(dead_code)]

use crate::rf;
use crate::snd;
use std::collections::BTreeMap;
use std::path::Path;

/// One 'snd ' resource's measured header (the executor's only needs).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SndRes {
    pub stem: &'static str,
    pub frames: u32,
    pub rate_raw: u32,
}

impl SndRes {
    /// Ticks at the ENGINE (thousand-truncated) rate law.
    pub fn ticks_engine(&self) -> u32 {
        snd::frames_to_ticks(self.frames, snd::engine_rate_hz(self.rate_raw))
    }

    /// Ticks at the FILE (true-rate) law — the measured one-shot table.
    pub fn ticks_file(&self) -> u32 {
        snd::frames_to_ticks(self.frames, snd::true_rate_hz(self.rate_raw))
    }
}

/// The RF→snd-length resolver. `open` parses every RF's resource map once
/// and reads only the 0x2e-byte stored headers — no audio decoding at open.
#[derive(Debug, Clone)]
pub struct SoundClock {
    by_id: BTreeMap<i16, SndRes>,
    pub misses: Vec<String>,
}

// ACTORS1-4 joined the scan for the ACTN snd families (7xxx/8xxx/6xxx/
// 3xxx/10xxx — scout-iaction-sfx). ⚠ exactly 3 ids (403/825/1446) exist
// in BOTH an ACTORS stem and a scene/sound stem — FIRST HIT WINS by this
// order (the scene stems first); none of the corpus's action-snd cues
// collide (the census verified), and a future collision must carry the
// actor-local stem on the cue rather than shadow silently.
const STEMS: [&str; 12] = [
    "SCENES1", "SCENES2", "SCENES3", "SOUND1", "SOUND2", "SOUND3", "SOUND4", "SOUND5",
    "ACTORS1", "ACTORS2", "ACTORS3", "ACTORS4",
];

fn stem_static(s: &str) -> &'static str {
    match s {
        "SCENES1" => "SCENES1",
        "SCENES2" => "SCENES2",
        "SCENES3" => "SCENES3",
        "SOUND1" => "SOUND1",
        "SOUND2" => "SOUND2",
        "SOUND3" => "SOUND3",
        "SOUND4" => "SOUND4",
        "SOUND5" => "SOUND5",
        "ACTORS1" => "ACTORS1",
        "ACTORS2" => "ACTORS2",
        "ACTORS3" => "ACTORS3",
        "ACTORS4" => "ACTORS4",
        _ => "SCENES1",
    }
}

impl SoundClock {
    /// Scan `iso_dir` (the .RF directory) once.
    pub fn open(iso_dir: &Path) -> SoundClock {
        let mut by_id = BTreeMap::new();
        let mut misses = Vec::new();
        for stem in STEMS {
            let path = iso_dir.join(format!("{}.RF", stem));
            let data = match std::fs::read(&path) {
                Ok(d) => d,
                Err(e) => {
                    misses.push(format!("{}: {}", path.display(), e));
                    continue;
                }
            };
            let resources = match rf::parse_resource_map(&data) {
                Ok(r) => r,
                Err(e) => {
                    misses.push(format!("{}: {}", path.display(), e));
                    continue;
                }
            };
            for res in resources {
                if res.type_code != "snd " {
                    continue;
                }
                // The stored-snd header sits at the FIXED offset 0x14 within
                // the resource data (snd.rs module header) — read the length
                // prefix + the inline fields straight from the file bytes.
                let off = res.data_offset;
                if off + 0x30 > data.len() {
                    misses.push(format!("{}#{}: data too short for the stored header", stem, res.id));
                    continue;
                }
                let rate_raw = byter_be_u32(&data, off + snd::STORED_RATE_OFF);
                let frames = byter_be_u32(&data, off + snd::STORED_FRAMES_OFF);
                let enc = data[off + snd::STORED_ENC_OFF];
                if (enc != 0xfe && enc != 0xff) || rate_raw == 0 || frames == 0 {
                    misses.push(format!(
                        "{}#{}: not a stored-snd layout (enc {:#x})",
                        stem, res.id, enc
                    ));
                    continue;
                }
                by_id.insert(res.id, SndRes { stem: stem_static(stem), frames, rate_raw });
            }
        }
        SoundClock { by_id, misses }
    }

    /// The measured resource for `id`, if any RF carries it.
    pub fn get(&self, id: i16) -> Option<&SndRes> {
        self.by_id.get(&id)
    }

    /// Ticks for `id` at the given law; `engine_law` selects the soundtrack
    /// truncation (hwh-logic::timeline class table). Unknown ids return
    /// `None` (the walk logs the miss — never a guessed length).
    pub fn ticks(&self, id: i16, engine_law: bool) -> Option<u32> {
        self.get(id).map(|r| if engine_law { r.ticks_engine() } else { r.ticks_file() })
    }

    pub fn len(&self) -> usize {
        self.by_id.len()
    }

    pub fn is_empty(&self) -> bool {
        self.by_id.is_empty()
    }
}

fn byter_be_u32(data: &[u8], off: usize) -> u32 {
    u32::from_be_bytes([data[off], data[off + 1], data[off + 2], data[off + 3]])
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::path::PathBuf;

    fn iso_dir() -> PathBuf {
        PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../../iso_extract")
    }

    #[test]
    fn sound_clock_scans_the_corpus() {
        let clock = SoundClock::open(&iso_dir());
        assert!(clock.len() >= 590, "the corpus carries ~600 snd resources, got {}", clock.len());
    }

    /// THE MEASURED TABLE (ticket 001 acceptance; readout 000 §2/§3 —
    /// durs.py's extracted-WAV convention for the one-shots, the engine's
    /// ParseSoundFormat truncation for the SCENES2 ambiences). Exact.
    #[test]
    fn stored_snd_durations_match_the_measured_table() {
        let clock = SoundClock::open(&iso_dir());
        // (id, engine-law ticks, file-law ticks) — engine law only differs
        // on the 0x56ee-class one-shots (the truncated rate lengthens them);
        // the table pins the file law there.
        const TABLE: &[(i16, u32, u32)] = &[
            // soundtracks (SCENES2.RF 'snd ', engine law):
            (1538, 297, 296),
            (1544, 303, 303),
            // one-shots (SOUND*.RF, file law = the measured table):
            (804, 34, 33),
            (848, 55, 54),
            (821, 34, 33),
            (1141, 101, 101),
            (916, 8, 8),
            (822, 21, 21),
            (857, 108, 107),
            (1122, 45, 45),
            (1123, 39, 39),
            (856, 103, 102),
            (1111, 232, 229),
        ];
        for (id, eng, file) in TABLE {
            let res = clock.get(*id).unwrap_or_else(|| panic!("snd {} not found in the RFs", id));
            assert_eq!(res.ticks_engine(), *eng, "{} engine-law ticks", id);
            assert_eq!(res.ticks_file(), *file, "{} file-law ticks", id);
        }
    }
}
