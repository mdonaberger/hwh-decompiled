//! W35-SPEECHRATE throwaway census bin (agent C): per-para sidecar PCM ticks
//! vs the golden LUT windows, for the voice-rate table. Replays the EXACT
//! synthesis the render does — WordReplace → normalize_for_speech → chop
//! (MAX_SPAN) → sidecar SYNTH per span with the Char-line voice_type — in
//! BOTH modes: per para (gate mode, `para.raw_text()`) and per bound page
//! (sidecar mode, LUT segment texts, `bind_para_segments` semantics).
//! No rendering, no player: synthesis is pure.
//!
//! Usage: rate_census <script.hhi> <lut.json> <out.csv> [--sidecar PATH]
//! CSV columns:
//!   play,ai,pi,walk_i,speaker,vt,bound,nsegs,nspans,raw_len,norm_len,
//!   g_start,g_end,g_span,g_sum,sc_para,sc_pages,page_ticks
//! (golden ticks = round(30·sec) deltas; sc_* = sidecar PCM ticks; page_ticks
//! = `:`-joined per bound segment PCM ticks.)
use hwh_hhi::parse;
use hwh_logic::speech::{chop, normalize_for_speech, MAX_SPAN};
use hwh_logic::tokens::SceneToken;
use std::io::{BufRead, BufReader, Read, Write};
use std::process::{Child, ChildStdin, ChildStdout, Command, Stdio};

const SAMPLES_PER_TICK: usize = 735; // 22050 / 30 (hwh-host player.rs:54)

struct Sidecar {
    child: Child,
    stdin: ChildStdin,
    stdout: BufReader<ChildStdout>,
}

impl Sidecar {
    fn spawn() -> Self {
        let exe = std::env::current_exe()
            .expect("current_exe")
            .parent()
            .expect("exe dir")
            .join("svtts-sidecar");
        let mut child = Command::new(&exe)
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .spawn()
            .unwrap_or_else(|e| panic!("spawn {}: {e}", exe.display()));
        let stdin = child.stdin.take().expect("stdin");
        let stdout = BufReader::new(child.stdout.take().expect("stdout"));
        let mut me = Self { child, stdin, stdout };
        let mut greeting = String::new();
        me.stdout.read_line(&mut greeting).expect("greeting");
        assert!(
            greeting.starts_with("SVTTS-SIDECAR"),
            "sidecar greeting: {greeting:?}"
        );
        me
    }

    /// `SYNTH vt text` → PCM bytes (the play_hhi SidecarSynth protocol).
    fn synth(&mut self, text: &str, vt: i32) -> Vec<u8> {
        writeln!(self.stdin, "SYNTH {vt} {text}").expect("SYNTH write");
        self.stdin.flush().expect("flush");
        let mut line = String::new();
        self.stdout.read_line(&mut line).expect("PCM line");
        let len: usize = line
            .trim()
            .strip_prefix("PCM ")
            .unwrap_or_else(|| panic!("bad PCM header {line:?}"))
            .parse()
            .expect("PCM len");
        let mut pcm = vec![0u8; len];
        self.stdout.read_exact(&mut pcm).expect("PCM bytes");
        line.clear();
        self.stdout.read_line(&mut line).expect("MS line");
        assert!(line.trim().starts_with("MS "), "bad MS line {line:?}");
        line.clear();
        if self.stdout.read_line(&mut line).is_ok() && line.trim().starts_with("SYNC ") {
            let n: usize = line.trim()[5..].parse().expect("SYNC count");
            for _ in 0..n + 1 {
                line.clear();
                self.stdout.read_line(&mut line).expect("SYNC body");
            }
        }
        pcm
    }
}

impl Drop for Sidecar {
    fn drop(&mut self) {
        let _ = writeln!(self.stdin, "QUIT");
        let _ = self.stdin.flush();
        for _ in 0..50 {
            match self.child.try_wait() {
                Ok(Some(_)) => return,
                Ok(None) => std::thread::sleep(std::time::Duration::from_millis(100)),
                Err(_) => break,
            }
        }
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

fn pcm_ticks(pcm: &[u8]) -> u64 {
    (pcm.len() / 2 + SAMPLES_PER_TICK - 1) as u64 / SAMPLES_PER_TICK as u64
}

/// One synthesis exactly as play_hhi's synth_span_pcm: WordReplace →
/// normalize → chop(MAX_SPAN) → SYNTH per span; returns (ticks, spans).
fn synth_text(sc: &mut Sidecar, scene: &SceneToken, text: &str, vt: i32) -> (u64, usize) {
    let normalized = normalize_for_speech(&scene.apply_word_replacements(text));
    let mut ticks = 0u64;
    let spans = chop(normalized.as_bytes(), MAX_SPAN);
    for (s, e) in &spans {
        let span = String::from_utf8_lossy(&normalized.as_bytes()[*s..*e]).into_owned();
        ticks += pcm_ticks(&sc.synth(&span, vt));
    }
    (ticks, spans.len())
}

fn norm_text(t: &str) -> String {
    t.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()
}

/// bind_para_segments (play_hhi.rs:2356) semantics: anchor = first unused
/// segment whose text the para starts with; extend while contained.
fn bind_para(para_norm: &str, segs: &[Seg], used: &mut Vec<bool>) -> Vec<usize> {
    let Some(anchor) = segs
        .iter()
        .enumerate()
        .position(|(i, s)| !used[i] && para_norm.starts_with(&norm_text(&s.text)))
    else {
        return Vec::new();
    };
    let mut out = vec![anchor];
    used[anchor] = true;
    for i in anchor + 1..segs.len() {
        if used[i] || !para_norm.contains(&norm_text(&segs[i].text)) {
            break;
        }
        used[i] = true;
        out.push(i);
    }
    out
}

struct Seg {
    text: String,
    start_tick: i64,
    end_tick: i64,
}

/// Minimal reader for the durations.json schema: "segments": [ { "text":
/// str, "start": num, "end": num|null, … }, … ]. Std-only, escape-aware.
fn parse_lut(src: &str) -> Vec<Seg> {
    let segs_pos = src.find("\"segments\"").expect("segments key");
    let arr_pos = src[segs_pos..].find('[').expect("segments [") + segs_pos;
    let mut out = Vec::new();
    let b = src.as_bytes();
    let mut i = arr_pos + 1;
    // one object at a time
    loop {
        while i < b.len() && (b[i].is_ascii_whitespace() || b[i] == b',') {
            i += 1;
        }
        if i >= b.len() || b[i] == b']' {
            break;
        }
        assert_eq!(b[i], b'{', "object expected at {i}");
        // find matching close brace (strings may contain braces — scan
        // string-aware)
        let (obj, next) = scan_object(src, i);
        i = next;
        out.push(seg_from_obj(&obj));
    }
    out
}

fn scan_object(src: &str, start: usize) -> (String, usize) {
    let b = src.as_bytes();
    let mut depth = 0usize;
    let mut i = start;
    let mut in_str = false;
    while i < b.len() {
        let c = b[i];
        if in_str {
            if c == b'\\' {
                i += 2;
                continue;
            }
            if c == b'"' {
                in_str = false;
            }
        } else {
            match c {
                b'"' => in_str = true,
                b'{' => depth += 1,
                b'}' => {
                    depth -= 1;
                    if depth == 0 {
                        return (src[start..=i].to_string(), i + 1);
                    }
                }
                _ => {}
            }
        }
        i += 1;
    }
    panic!("unterminated object at {start}");
}

fn json_unescape(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    let mut chars = s.chars();
    while let Some(c) = chars.next() {
        if c != '\\' {
            out.push(c);
            continue;
        }
        match chars.next() {
            Some('"') => out.push('"'),
            Some('\\') => out.push('\\'),
            Some('/') => out.push('/'),
            Some('n') => out.push('\n'),
            Some('r') => out.push('\r'),
            Some('t') => out.push('\t'),
            Some('u') => {
                let hex: String = chars.by_ref().take(4).collect();
                let cp = u32::from_str_radix(&hex, 16).expect("uXXXX");
                out.push(char::from_u32(cp).unwrap_or('\u{fffd}'));
            }
            Some(other) => out.push(other),
            None => {}
        }
    }
    out
}

/// Extract `"key":` field from one object's source. Returns raw payload.
fn obj_field<'a>(obj: &'a str, key: &str) -> Option<&'a str> {
    let pat = format!("\"{key}\":");
    let pos = obj.find(&pat)?;
    let rest = obj[pos + pat.len()..].trim_start();
    Some(rest)
}

fn seg_from_obj(obj: &str) -> Seg {
    let text_raw = obj_field(obj, "text").expect("seg text");
    let (text, _) = scan_string(text_raw);
    let start = num_field(obj_field(obj, "start").expect("seg start"));
    let end_raw = obj_field(obj, "end").expect("seg end").trim_start();
    let end_tick = if end_raw.starts_with("null") {
        start + 300.0 // null-end: the render re-derives heuristically; census keeps a nominal 10s
    } else {
        num_field(end_raw)
    };
    Seg {
        text: json_unescape(&text),
        start_tick: (start * 30.0).round() as i64,
        end_tick: (end_tick * 30.0).round() as i64,
    }
}

fn scan_string(src: &str) -> (String, usize) {
    let b = src.as_bytes();
    assert_eq!(b[0], b'"');
    let mut i = 1;
    while i < b.len() {
        match b[i] {
            b'\\' => i += 2,
            b'"' => return (src[1..i].to_string(), i + 1),
            _ => i += 1,
        }
    }
    panic!("unterminated string");
}

fn num_field(src: &str) -> f64 {
    let end = src
        .find(|c: char| !(c.is_ascii_digit() || c == '-' || c == '+' || c == '.' || c == 'e' || c == 'E'))
        .unwrap_or(src.len());
    src[..end].parse().expect("number")
}

fn first_words(t: &str, n: usize) -> String {
    t.split_whitespace().take(n).collect::<Vec<_>>().join(" ")
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 4 {
        panic!("usage: rate_census <script.hhi> <lut.json> <out.csv> [--sidecar PATH]");
    }
    let (script, lut_path, out_csv) = (args[1].clone(), args[2].clone(), args[3].clone());
    let play_name = std::path::Path::new(&script)
        .file_stem()
        .unwrap()
        .to_string_lossy()
        .to_string();

    let raw = std::fs::read(&script).unwrap_or_else(|e| panic!("read {script}: {e}"));
    let play = parse(&raw).unwrap_or_else(|e| panic!("parse: {e}"));
    let scene = SceneToken::compile(play, &raw).expect("compile");
    println!("compiled: {} cast, {} acts", scene.play.chars.len(), scene.acts.len());

    let lut_src = std::fs::read_to_string(&lut_path).expect("read lut");
    let segs = parse_lut(&lut_src);
    println!("LUT: {} segments", segs.len());

    let mut sc = Sidecar::spawn();

    let mut used = vec![false; segs.len()];
    let mut csv = String::from(
        "play,ai,pi,walk_i,speaker,vt,bound,nsegs,nspans,raw_len,norm_len,g_start,g_end,g_span,g_sum,sc_para,sc_pages,page_ticks,head\n",
    );
    let mut walk_i = 0usize;
    for (ai, act) in scene.acts.iter().enumerate() {
        for (pi, para) in act.paras.iter().enumerate() {
            let Some(speaker) = para.speaker else { continue };
            let text = para.raw_text();
            if text.trim().is_empty() {
                continue;
            }
            let vt = scene
                .play
                .char_by_slot(speaker)
                .map(|c| c.voice_type as i32)
                .unwrap_or(1);
            let para_norm = norm_text(&text);
            let bound_segs = bind_para(&para_norm, &segs, &mut used);
            let bound = !bound_segs.is_empty();
            let (g_start, g_end, g_sum, page_ticks, page_tick_list) = if bound {
                let lo = bound_segs[0];
                let hi = *bound_segs.last().unwrap();
                let sum: i64 = bound_segs
                    .iter()
                    .map(|&i| (segs[i].end_tick - segs[i].start_tick).max(0))
                    .sum();
                // sidecar-mode (per-page) synthesis
                let mut pt = Vec::new();
                let mut pages_ticks = 0u64;
                for &i in &bound_segs {
                    let (t, _) = synth_text(&mut sc, &scene, &segs[i].text, vt);
                    pt.push(t.to_string());
                    pages_ticks += t;
                }
                (
                    segs[lo].start_tick,
                    segs[hi].end_tick,
                    sum,
                    pages_ticks,
                    pt.join(":"),
                )
            } else {
                (0, 0, 0, 0, String::new())
            };
            // gate-mode (per-para) synthesis
            let (sc_para, nspans) = synth_text(&mut sc, &scene, &text, vt);
            let norm_len = normalize_for_speech(&scene.apply_word_replacements(&text)).len();
            csv.push_str(&format!(
                "{play_name},{ai},{pi},{walk_i},{speaker},{vt},{bound},{},{nspans},{},{norm_len},{g_start},{g_end},{},{g_sum},{sc_para},{page_ticks},{page_tick_list},\"{}\"\n",
                bound_segs.len(),
                text.len(),
                g_end - g_start,
                first_words(&text, 6),
            ));
            walk_i += 1;
        }
    }
    std::fs::write(&out_csv, csv).expect("write csv");
    println!("census -> {out_csv}");
}
