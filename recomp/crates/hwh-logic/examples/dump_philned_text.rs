//! Full structural + text inventory of one `.hhi` play (read-only audit).
//!
//! All offsets are RAW play-buffer coordinates (byte 0 = 'H' of "Header:",
//! the same coordinate system as Map slots and SubStrings — see the module
//! docs of `hwh_hhi::parse` and `hwh_logic::tokens`). Dump sections:
//!   1. header facts + cast lines
//!   2. every Map section + slot (type-2 act slots marked; which span
//!      SceneToken::compile selected and the exact code that selects it)
//!   3. chunk table (normalized-space chunk coords translated to raw)
//!   4. the compiled act's paras (speaker, SubString, lossy text, actions)
//!   5. PAYLOAD: every Map slot region NOT compiled into the act, plus the
//!      chunk-body tail past the act's end — verbatim, lossy-decoded
//!   6. uncovered gap regions >=64 bytes — verbatim, lossy-decoded
//!   7. merged outside-act region table (disjoint spans)
//!
//! Run: cargo run -p hwh-logic --example dump_philned_text -- [play_path] [out_path]

use std::io::Write;

use hwh_logic::tokens::SceneToken;

fn main() {
    let play_path =
        std::env::args().nth(1).unwrap_or_else(|| "../example hhi/philned.hhi".into());
    let out_path =
        std::env::args().nth(2).unwrap_or_else(|| "target/philact/textdump.txt".into());
    let raw = std::fs::read(&play_path).unwrap_or_else(|e| panic!("read {play_path}: {e}"));

    // Normalized buffer + norm->raw offset map. Mirrors
    // hwh_hhi::parse::normalize_endings byte-for-byte (CRLF -> LF drops the
    // CR; bare CR -> LF in place) while recording each normalized byte's raw
    // source offset. Chunk/MapSection offsets live in normalized space;
    // MapSlot offsets and SubStrings live in raw space.
    let (norm, n2r) = norm_to_raw_map(&raw);
    let crlf_pairs = raw.windows(2).filter(|w| w == b"\r\n").count();

    let play = hwh_hhi::parse(&raw).unwrap_or_else(|e| panic!("parse {play_path}: {e}"));
    let token = SceneToken::compile(play, &raw).unwrap_or_else(|e| panic!("compile: {e}"));
    let play = &token.play;
    let act = &token.acts[0]; // the act law compiles exactly one act

    let mut out = String::new();
    let mut w = |s: &str| out.push_str(s);

    w(&format!(
        "play file: {play_path} ({} bytes raw, {} bytes normalized, {crlf_pairs} CRLF pairs collapsed)\n",
        raw.len(),
        norm.len()
    ));
    w("Coordinate law: ALL offsets below are RAW-buffer (byte 0 = 'H' of \"Header:\");\n");
    w("normalized-space values are translated via the norm->raw map.\n\n");

    // ── 1. Header + cast ──────────────────────────────────────────────────
    w("== 1. HEADER + CAST ==\n");
    w(&format!("  fields: {:?}\n", play.header.fields));
    w(&format!(
        "  version={} totalLength={} chunkLength={} sceneId={} numChars={} padding={} bytes\n",
        play.header.version(),
        play.header.total_length(),
        play.header.chunk_length(),
        play.header.scene_id(),
        play.header.num_chars(),
        play.header.padding.len()
    ));
    w("  slot  cast_id  body_type  name\n");
    for c in &play.chars {
        w(&format!(
            "  {:>4}  {:>7}  {:>9}  {}\n",
            c.slot, c.cast_id, c.body_type, c.name
        ));
    }
    w("\n");

    // ── 2. Map sections + slots ───────────────────────────────────────────
    w("== 2. MAP SECTIONS + SLOTS (raw-buffer offsets) ==\n");
    // The selection law, cited from source: SceneToken::compile picks the
    // FIRST type-2 slot with offset >= 0 in flat file order:
    //   recomp/crates/hwh-logic/src/tokens.rs:92-96
    //     let slot = play
    //         .map
    //         .iter()
    //         .find(|s| s.slot_type == 2 && s.offset >= 0)
    //         .ok_or("play has no act region (no type-2 Map slot)")?;
    let selected = (act.region.start, act.region.end);
    let mut selected_flat: Option<usize> = None;
    let mut flat = 0usize;
    for (si, sec) in play.map_sections.iter().enumerate() {
        w(&format!(
            "Map section {} @ raw {} (normalized line_offset {}):\n",
            si, n2r[sec.line_offset], sec.line_offset
        ));
        for s in &sec.slots {
            let a = s.offset.max(0) as usize;
            let b = (s.offset + s.length).max(0) as usize;
            let clipped = b > raw.len();
            let is_selected = (a, b.min(raw.len())) == selected && s.slot_type == 2;
            if is_selected {
                selected_flat = Some(flat);
            }
            w(&format!(
                "  #{} slot type={} offset={} length={} char={} span=[{},{}) {}{}\n",
                flat,
                s.slot_type,
                s.offset,
                s.length,
                s.char_id,
                a,
                b,
                if clipped { " (CLIPPED to EOF)" } else { "" },
                if is_selected {
                    "  <== ACT (selected)"
                } else if s.slot_type == 2 {
                    "  <== type-2, NOT selected"
                } else {
                    ""
                },
            ));
            flat += 1;
        }
    }
    let sel = selected_flat.expect("compiled act region must come from a Map slot");
    w(&format!(
        "selected act: span=[{},{}), flat slot #{sel} — SceneToken::compile takes the FIRST type-2\nslot with offset >= 0 in flat file order (play.map.iter().find(|s| s.slot_type == 2 &&\ns.offset >= 0), recomp/crates/hwh-logic/src/tokens.rs:92-96).\n",
        act.region.start, act.region.end
    ));
    w(&format!(
        "word_replacements (op-17): {}\n\n",
        token.word_replacements.len()
    ));

    // ── 3. Chunk table ────────────────────────────────────────────────────
    w("== 3. CHUNK TABLE (normalized -> raw) ==\n");
    for ch in &play.chunks {
        let (a, b) = raw_range(&n2r, ch.body_offset, ch.body_offset + ch.body_len, raw.len());
        w(&format!(
            "Chunk {} body: norm [{},{}) -> raw [{},{}) ({} bytes, {} commands)\n",
            ch.index,
            ch.body_offset,
            ch.body_offset + ch.body_len,
            a,
            b,
            ch.body_len,
            ch.commands.len()
        ));
    }
    w("\n");

    // ── 4. Compiled act paras ─────────────────────────────────────────────
    w(&format!(
        "== 4. COMPILED ACT [{},{}) — {} paras ==\n",
        act.region.start,
        act.region.end,
        act.paras.len()
    ));
    for (i, p) in act.paras.iter().enumerate() {
        let speaker = match p.speaker {
            Some(s) => {
                let name = play.char_by_slot(s).map(|c| c.name.as_str()).unwrap_or("?");
                format!("{s} ({name})")
            }
            None => "-".into(),
        };
        let text = String::from_utf8_lossy(&raw[p.text.start..p.text.end]);
        w(&format!(
            "para {:03} speaker={} text=[{},{}] len={} actions={}\n  {}\n",
            i,
            speaker,
            p.text.start,
            p.text.end,
            p.text.end - p.text.start,
            p.actions.len(),
            text
        ));
    }
    w("\n");

    // ── 5. PAYLOAD: regions outside the compiled act ──────────────────────
    w("== 5. PAYLOAD: MAP SLOT REGIONS NOT COMPILED INTO THE ACT (verbatim, lossy) ==\n");
    let mut payload: Vec<(usize, usize, String)> = Vec::new();
    for (i, s) in play.map.iter().enumerate() {
        if s.offset < 0 || s.length <= 0 {
            continue;
        }
        let a = s.offset as usize;
        let b = ((s.offset + s.length) as usize).min(raw.len());
        let clipped = (s.offset + s.length) as usize > raw.len();
        if (a, b) == selected || b - a < 64 {
            continue; // the act itself; sub-64B slots are the cast lines of section 1
        }
        payload.push((
            a,
            b,
            format!(
                "slot #{i} type={} char={} span=[{a},{b}) {}B{}",
                s.slot_type,
                s.char_id,
                b - a,
                if clipped { " (CLIPPED to EOF)" } else { "" },
            ),
        ));
    }
    for ch in &play.chunks {
        let (ba, be) = raw_range(&n2r, ch.body_offset, ch.body_offset + ch.body_len, raw.len());
        // Chunk-body bytes outside the act span: before its start and past
        // its end (the past-end tail is where appended edit copies live).
        if ba < act.region.start {
            payload.push((
                ba,
                act.region.start,
                format!("Chunk {} body head before act, span=[{ba},{}) {}B", ch.index, act.region.start, act.region.start - ba),
            ));
        }
        if be > act.region.end {
            payload.push((
                act.region.end,
                be,
                format!(
                    "Chunk {} body TAIL past act end, span=[{},{}), {}B — not covered by any Map slot",
                    ch.index,
                    act.region.end,
                    be,
                    be - act.region.end
                ),
            ));
        }
    }
    payload.sort_unstable();
    for (a, b, label) in &payload {
        w(&format!("<<< BEGIN {} \n", label));
        w(&String::from_utf8_lossy(&raw[*a..*b]));
        w("\n<<< END\n\n");
    }

    // ── 6. Uncovered gaps >=64B ───────────────────────────────────────────
    w("== 6. GAP REGIONS (uncovered by header/slots/chunks, >=64 bytes, verbatim) ==\n");
    let mut covered: Vec<(usize, usize)> = Vec::new();
    let hdr_end = raw.iter().position(|&b| b == b'\n').map(|i| i + 1).unwrap_or(raw.len());
    covered.push((0, hdr_end)); // header line + padding block
    for s in &play.map {
        if s.offset >= 0 && s.length > 0 {
            covered.push((s.offset as usize, (s.offset + s.length) as usize));
        }
    }
    covered.push(selected); // act span
    for ch in &play.chunks {
        covered.push(raw_range(&n2r, ch.body_offset, ch.body_offset + ch.body_len, raw.len()));
    }
    let covered = merge(covered);
    let gaps: Vec<(usize, usize)> = complement(&covered, raw.len())
        .into_iter()
        .filter(|(a, b)| b - a >= 64)
        .collect();
    if gaps.is_empty() {
        w("  (none)\n");
    }
    for (a, b) in &gaps {
        w(&format!("<<< BEGIN gap raw [{a},{b}) {}B \n", b - a));
        w(&String::from_utf8_lossy(&raw[*a..*b]));
        w("\n<<< END\n\n");
    }

    // ── 7. Merged outside-act table ───────────────────────────────────────
    w("== 7. MERGED OUTSIDE-ACT REGIONS (disjoint union of 5+6, plus header) ==\n");
    let merged: Vec<(usize, usize)> = payload
        .iter()
        .map(|(a, b, _)| (*a, *b))
        .chain(gaps.iter().copied())
        .chain(std::iter::once((0, hdr_end)))
        .collect();
    for (a, b) in merge(merged) {
        w(&format!(
            "  [{a},{b}) {}B first120={:?}\n",
            b - a,
            first_120(&String::from_utf8_lossy(&raw[a..b]))
        ));
    }

    print!("{out}");
    let _ = std::io::stdout().flush();
    if let Some(dir) = std::path::Path::new(&out_path).parent() {
        std::fs::create_dir_all(dir).unwrap_or_else(|e| panic!("mkdir {}: {e}", dir.display()));
    }
    std::fs::write(&out_path, &out).unwrap_or_else(|e| panic!("write {out_path}: {e}"));
    eprintln!("wrote {out_path} ({} bytes)", out.len());
}

fn first_120(s: &str) -> String {
    s.chars().take(120).collect()
}

/// CRLF -> LF (CR dropped), bare CR -> LF in place; records each normalized
/// byte's raw source offset. Byte-identical to hwh_hhi::parse::normalize_endings.
fn norm_to_raw_map(raw: &[u8]) -> (Vec<u8>, Vec<usize>) {
    let mut norm = Vec::with_capacity(raw.len());
    let mut map = Vec::with_capacity(raw.len());
    let mut i = 0usize;
    while i < raw.len() {
        if raw[i] == b'\r' {
            if i + 1 < raw.len() && raw[i + 1] == b'\n' {
                i += 1; // the CR of a CRLF pair vanishes
            }
            norm.push(b'\n');
            map.push(i);
        } else {
            norm.push(raw[i]);
            map.push(i);
        }
        i += 1;
    }
    (norm, map)
}

/// Raw-buffer span of a normalized span [a, b).
fn raw_range(map: &[usize], a: usize, b: usize, raw_len: usize) -> (usize, usize) {
    let start = map[a];
    let end = if b < map.len() { map[b] } else { raw_len };
    (start, end)
}

/// Merge overlapping/adjacent spans.
fn merge(mut spans: Vec<(usize, usize)>) -> Vec<(usize, usize)> {
    spans.retain(|(a, b)| b > a);
    spans.sort_unstable();
    let mut out: Vec<(usize, usize)> = Vec::with_capacity(spans.len());
    for (a, b) in spans {
        match out.last_mut() {
            Some(last) if a <= last.1 => last.1 = last.1.max(b),
            _ => out.push((a, b)),
        }
    }
    out
}

/// Sorted disjoint spans -> uncovered spans within [0, total).
fn complement(spans: &[(usize, usize)], total: usize) -> Vec<(usize, usize)> {
    let mut out = Vec::new();
    let mut pos = 0usize;
    for &(a, b) in spans {
        if a > pos {
            out.push((pos, a));
        }
        pos = pos.max(b);
    }
    if pos < total {
        out.push((pos, total));
    }
    out
}
