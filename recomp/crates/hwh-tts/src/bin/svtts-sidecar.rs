//! `svtts-sidecar` — the SVTTS.dll/SVTRAN.dll stand-in (HH16.EXE seg 1130's
//! speech engine) as a sidecar process.
//!
//! The binary's TTS glue (hwh-tts, FUN_1130_020e) LoadLibrarys SVTTS.dll
//! and resolves the 17 SV* exports; on the original Windows 95 machine that
//! DLL was SoftVoice's synthesizer. This sidecar provides the same surface
//! over stdio so the playback host can "load" it instead of the absent DLL:
//!
//! ```text
//! SVTTS-SIDECAR 1                      ← greeting on start (handshake)
//! SYNTH <voice_type> <text...>\n       → PCM <byte_len>\n <bytes>  MS <ms>\n
//!                                        SYNC <n>\n <event line> ×n  END\n
//! SETVOICE <vt> <mac_voice> <rate_wpm> <pitch>\n
//!                                      → OK\n | ERR <why>\n
//! PING\n                               → PONG\n
//! QUIT\n                               → BYE\n, exits
//! ```
//!
//! ## The SYNC block (the SVSyncMessages stream)
//!
//! Each successful SYNTH response ends with a timed event block modeling the
//! `SVSyncMessages` the real engine posts to the app window (HH16.EXE seg
//! 1130: REGISTERWINDOWMESSAGE "SVSyncMessages" @0x23c in FUN_1130_020e;
//! WndProc FUN_1130_0832 dispatches wParam 999..1008 through the jump table
//! @1130:0973). One event line = `SVSYNC <wparam> <t_ms> <word>` — the same
//! (wparam, lParam-struct+8 word) pairs the binary consumes, timed in ms
//! from the span start:
//!
//! * `SVSYNC 1008 0 <voice>` — voice change at span start; the app reads the
//!   word as an index into VOICE_PARAM_TABLE (DGROUP 0x3c5c,
//!   FUN_1130_0814, 11 entries) and forwards the value to module slot +0x60
//!   (1130:08f7-091a). No mouth effect.
//! * `SVSYNC 1007 <t_ms> <word_index>` — a word open/close boundary; the app
//!   forwards the word into module slot +0x6c (1130:08da-08f2). This drives
//!   the mouth: the host toggles the speaking actor's mouth patch per event
//!   (cels {body}{mood*100}+6 closed / +7 open, mirrored +50; the decomp
//!   builder at main16_raw.c:17502; golden flap ≈ 2 flips per word).
//! * `SVSYNC 999 <ms> 0` — session done at span end; the app zeroes the
//!   pending flag 0x3c4a and the drop counters (1130:086d-08c8) — the host
//!   closes the mouth. (wparam 1001 re-posts as 999, 1130:08ca-08d8;
//!   1002-1006 are handled no-ops in the 0x0973 table.)
//!
//! Timing seam policy: `say` exposes no phoneme/word clock, so boundaries
//! are placed proportionally to word length with a 2-char inter-word gap
//! (the toggle cadence, not the exact times, is the observable law).
//!
//! ## Voice profiles (the per-character law)
//!
//! Each `Char:` play line carries a per-character voiceType — the loader
//! reads it as numeric field 3 after the name (`Char: %hd %hd %s %hd %hd
//! %hd %hd %hd %hd`, MAIN16 DGROUP templates at 11c0:0x6e9/0x715), and
//! bioclass.hhi assigns DISTINCT values 1..26 per character. The engine
//! applies it as a whole parameter block per utterance — HH16 seg 1130 far
//! `1130:061d..0x06c1` pushes `block+0x26` → `SVSetPersonality` (slot
//! 0x8df8, asm 1130:0642), `block+0x10` → `SVSetRate` (0651), `block+0x14`
//! → `SVSetPitch` (0660), then F0Perturb/F0Range/AVBias/VowelFactor/
//! VoicingMode/F0Style (066f..06ba). The personality REACHING SVTTS.dll is
//! the bare number; the dll that held the name table is absent from the
//! iso, so `voice_type → voice name` is SEAM POLICY here, not a binary law.
//! The personality domain is 1..26: MAIN16's `2BCD3FGH4JKLMN5PQRST67W8YZ`
//! alphabet (11c0:3714) encodes/decodes voice ids modulo 0x1a (decomp
//! 34430/34455). The rate number the binary sends is FUN_1198_1147's mode
//! law (1→7, 2/3→0, else caller-DX) in SVTTS-internal units — not wpm —
//! and the unit scale died with the dll; `rate_wpm 0` (= the `say`
//! default) is the honest seam default.
//!
//! The mapping is carried as a PORTABILITY STANDARD so a future native
//! Rust MacinTalk backend plugs in behind the same profile:
//!
//! 1. **Built-in defaults** — `default_profile`: 26 distinct
//!    MacinTalk-lineage personalities that ship with stock macOS (verified
//!    via `say -v '?'`), entries 1..10 kept identical to the pre-profile
//!    sidecar table for render continuity; out-of-domain voiceTypes get
//!    `Fred` (the pre-profile `_` arm).
//! 2. **`voice-profile.toml`** (optional) — read from the sidecar's
//!    working directory (inherited from the render host; place it beside
//!    the play file and render with that directory as CWD). Format —
//!    std-parsed subset, comments with `#`, quoted or bare strings:
//!
//!    ```toml
//!    [profile.1]           # voice_type 1..=26; duplicate tables error
//!    mac_voice = "Fred"    # required: the `say -v` voice name
//!    rate_wpm  = 0         # optional 0..=500; 0 = `say` default
//!    pitch     = 100       # optional 1..=400, percent; 100 = no shift
//!    ```
//!
//!    A malformed file is a loud `exit(2)` at startup — never a silent
//!    fallback to defaults.
//! 3. **`SETVOICE`** (runtime) — overrides beat the toml beat the
//!    defaults. `mac_voice` is one token; underscores decode to spaces
//!    (`Bad_News` → `Bad News`).
//!
//! Pitch is applied as fixed-point varispeed resampling (output rate stays
//! 22050 Hz — pitch and duration move together, the classic sampler law);
//! `say` exposes no pitch control, and the native backend replaces this
//! with real pitch synthesis behind the same profile field. Every SYNTH
//! logs `vt=… voice="…" rate=… pitch=…` on stderr so a render transcript
//! records exactly which personalities spoke.
//!
//! Synthesis backend: the macOS Speech Synthesizer (`say`) — the direct
//! descendant of the MacOS 8 MacinTalk engine — rendered to 22050 Hz
//! 16-bit LE mono, the game's own playback format (SAMPLES_PER_TICK =
//! 22050/30).
//!
//! Audio is serialized by construction: one request, one response — the
//! caller cannot overlap cues, which is the original's pacing (a sound or
//! spoken line holds the player until it completes).

use std::io::{BufRead, BufReader, Write};
use std::process::Command;

/// The engine-default personality for out-of-domain voiceTypes (the
/// pre-profile sidecar's `_` arm, kept for continuity).
const DEFAULT_MAC_VOICE: &str = "Fred";

/// The optional profile file the sidecar reads from its working directory.
const PROFILE_FILE: &str = "voice-profile.toml";

/// The personality domain: MAIN16 encodes/decodes voice ids modulo 0x1a
/// (`2BCD3FGH4JKLMN5PQRST67W8YZ`, 11c0:3714; decomp 34430/34455).
const MAX_VOICE_TYPE: i32 = 26;

/// One per-voiceType profile — the SV-parameter block the engine applies
/// per utterance (HH16 1130:0637..0x06ba): personality (+0x26), rate
/// (+0x10), pitch (+0x14) here; the F0/AV/vowel/voicing fields have no
/// `say` counterpart and ride the voice choice.
#[derive(Clone, Debug, PartialEq, Eq)]
struct Profile {
    /// The `say -v` voice name.
    mac_voice: String,
    /// Words per minute for `say -r`; 0 = the `say` default (the SVTTS
    /// rate units are unrecoverable without the dll — module docs).
    rate_wpm: u32,
    /// Percent pitch shift (100 = none), varispeed-applied.
    pitch: u32,
}

impl Profile {
    fn new(mac_voice: &str, rate_wpm: u32, pitch: u32) -> Self {
        Self {
            mac_voice: mac_voice.to_string(),
            rate_wpm,
            pitch,
        }
    }
}

/// The built-in default profile table (seam policy — module docs): 26
/// distinct stock-macOS MacinTalk-lineage personalities; 1..10 are the
/// pre-profile sidecar's table verbatim.
fn default_profile(voice_type: i32) -> Profile {
    let name = match voice_type {
        1 => "Fred",
        2 => "Kathy",
        3 => "Ralph",
        4 => "Junior",
        5 => "Albert",
        6 => "Zarvox",
        7 => "Bells",
        8 => "Boing",
        9 => "Trinoids",
        10 => "Whisper",
        11 => "Good News",
        12 => "Bad News",
        13 => "Bubbles",
        14 => "Cellos",
        15 => "Bahh",
        16 => "Superstar",
        17 => "Jester",
        18 => "Organ",
        19 => "Wobble",
        20 => "Sandy",
        21 => "Grandpa",
        22 => "Grandma",
        23 => "Shelley",
        24 => "Eddy",
        25 => "Flo",
        26 => "Reed",
        _ => DEFAULT_MAC_VOICE,
    };
    Profile::new(name, 0, 100)
}

/// Runtime profile table: SETVOICE/toml overrides over the built-in
/// defaults. Precedence: SETVOICE > toml > default (a toml entry lands
/// here at load; SETVOICE overwrites the slot).
struct VoiceBook {
    overrides: Vec<Option<Profile>>, // index = voice_type (slot 0 unused)
}

impl VoiceBook {
    fn new() -> Self {
        Self {
            overrides: vec![None; (MAX_VOICE_TYPE + 1) as usize],
        }
    }

    fn resolve(&self, voice_type: i32) -> Profile {
        if (1..=MAX_VOICE_TYPE).contains(&voice_type) {
            if let Some(p) = &self.overrides[voice_type as usize] {
                return p.clone();
            }
        }
        default_profile(voice_type)
    }

    fn set(&mut self, voice_type: i32, p: Profile) -> Result<(), String> {
        if !(1..=MAX_VOICE_TYPE).contains(&voice_type) {
            return Err(format!(
                "voice_type {voice_type} out of 1..={MAX_VOICE_TYPE}"
            ));
        }
        self.overrides[voice_type as usize] = Some(p);
        Ok(())
    }
}

/// Parse the `voice-profile.toml` subset (module docs for the grammar):
/// `[profile.N]` headers, `key = value` lines, `#` comments outside
/// quotes, quoted or bare string values. Duplicate tables, unknown keys,
/// out-of-range numbers, and a table missing `mac_voice` are errors — a
/// malformed file must fail loudly, never fall back.
fn parse_profile_toml(text: &str) -> Result<Vec<Option<Profile>>, String> {
    let mut table: Vec<Option<Profile>> = vec![None; (MAX_VOICE_TYPE + 1) as usize];
    let mut cur: Option<(usize, Profile, usize)> = None; // vt, profile, header line
    let flush = |cur: &mut Option<(usize, Profile, usize)>,
                     table: &mut Vec<Option<Profile>>|
     -> Result<(), String> {
        if let Some((vt, p, line_no)) = cur.take() {
            if p.mac_voice.is_empty() {
                return Err(format!("line {line_no}: [profile.{vt}] has no mac_voice"));
            }
            table[vt] = Some(p);
        }
        Ok(())
    };
    for (i, raw) in text.lines().enumerate() {
        let line_no = i + 1;
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        if let Some(head) = line.strip_prefix('[') {
            flush(&mut cur, &mut table)?;
            let head = head.split('#').next().unwrap_or("").trim();
            let head = head
                .strip_suffix(']')
                .ok_or_else(|| format!("line {line_no}: unterminated table header"))?;
            let idx = head.strip_prefix("profile.").ok_or_else(|| {
                format!("line {line_no}: unknown table [{head}] (want [profile.N])")
            })?;
            let vt: usize = idx
                .parse()
                .map_err(|_| format!("line {line_no}: bad voice_type `{idx}`"))?;
            if !(1..=MAX_VOICE_TYPE as usize).contains(&vt) {
                return Err(format!(
                    "line {line_no}: voice_type {vt} out of 1..={MAX_VOICE_TYPE}"
                ));
            }
            if table[vt].is_some() {
                return Err(format!("line {line_no}: duplicate [profile.{vt}]"));
            }
            cur = Some((vt, Profile::new("", 0, 100), line_no));
            continue;
        }
        let (key, val) = line
            .split_once('=')
            .ok_or_else(|| format!("line {line_no}: expected `key = value`"))?;
        let key = key.trim();
        let val = parse_value(val.trim(), line_no)?;
        let (_, p, _) = cur
            .as_mut()
            .ok_or_else(|| format!("line {line_no}: key outside a [profile.N] table"))?;
        match key {
            "mac_voice" => p.mac_voice = val,
            "rate_wpm" => p.rate_wpm = parse_num(&val, 0, 500, "rate_wpm", line_no)?,
            "pitch" => p.pitch = parse_num(&val, 1, 400, "pitch", line_no)?,
            _ => return Err(format!("line {line_no}: unknown key `{key}`")),
        }
    }
    flush(&mut cur, &mut table)?;
    Ok(table)
}

/// One TOML scalar: quoted (to the closing quote, rest ignored) or bare
/// (cut at `#`, trimmed). Returns the unquoted string form.
fn parse_value(val: &str, line_no: usize) -> Result<String, String> {
    if let Some(rest) = val.strip_prefix('"') {
        let end = rest
            .find('"')
            .ok_or_else(|| format!("line {line_no}: unterminated string"))?;
        return Ok(rest[..end].to_string());
    }
    Ok(val.split('#').next().unwrap_or("").trim().to_string())
}

fn parse_num(val: &str, lo: u32, hi: u32, key: &str, line_no: usize) -> Result<u32, String> {
    let n: u32 = val
        .parse()
        .map_err(|_| format!("line {line_no}: {key} `{val}` is not a number"))?;
    if !(lo..=hi).contains(&n) {
        return Err(format!("line {line_no}: {key} {n} out of {lo}..={hi}"));
    }
    Ok(n)
}

/// Parse `SETVOICE <vt> <mac_voice> <rate_wpm> <pitch>` — underscores in
/// `mac_voice` decode to spaces (`Bad_News` → `Bad News`).
fn parse_setvoice(args: &str) -> Result<(i32, Profile), String> {
    let toks: Vec<&str> = args.split_whitespace().collect();
    if toks.len() != 4 {
        return Err(format!(
            "SETVOICE wants <vt> <mac_voice> <rate_wpm> <pitch>, got {} token(s)",
            toks.len()
        ));
    }
    let vt: i32 = toks[0]
        .parse()
        .map_err(|_| format!("voice_type `{}` is not a number", toks[0]))?;
    if !(1..=MAX_VOICE_TYPE).contains(&vt) {
        return Err(format!("voice_type {vt} out of 1..={MAX_VOICE_TYPE}"));
    }
    let mac_voice = toks[1].replace('_', " ");
    let rate_wpm: u32 = toks[2]
        .parse()
        .map_err(|_| format!("rate_wpm `{}` is not a number", toks[2]))?;
    if rate_wpm > 500 {
        return Err(format!("rate_wpm {rate_wpm} out of 0..=500"));
    }
    let pitch: u32 = toks[3]
        .parse()
        .map_err(|_| format!("pitch `{}` is not a number", toks[3]))?;
    if !(1..=400).contains(&pitch) {
        return Err(format!("pitch {pitch} out of 1..=400"));
    }
    Ok((vt, Profile::new(&mac_voice, rate_wpm, pitch)))
}

/// Fixed-point varispeed pitch shift: resample the 16-bit LE mono payload
/// by `pitch` percent with linear interpolation, output rate unchanged —
/// pitch and duration move together (the classic sampler law). `pitch=100`
/// is the exact no-op.
fn apply_pitch(pcm: &[u8], pitch: u32) -> Vec<u8> {
    let n = pcm.len() / 2;
    if pitch == 100 || n < 2 {
        return pcm.to_vec();
    }
    let out_n = n as u64 * 100 / pitch as u64;
    let sample = |i: usize| -> i32 {
        i16::from_le_bytes([pcm[2 * i], pcm[2 * i + 1]]) as i32
    };
    let mut out = Vec::with_capacity(out_n as usize * 2);
    for j in 0..out_n {
        let pos = j * pitch as u64; // hundredths of a source sample
        let idx = (pos / 100) as usize;
        let frac = (pos % 100) as i32;
        let s0 = sample(idx);
        let s1 = sample((idx + 1).min(n - 1));
        let v = (s0 * (100 - frac) + s1 * frac) / 100;
        out.extend_from_slice(&(v as i16).to_le_bytes());
    }
    out
}

/// Synthesize `text` with `profile`; return raw 16-bit LE mono samples at
/// 22050 Hz plus the duration in ms (of the delivered, pitch-shifted pcm).
fn synth(profile: &Profile, text: &str) -> Result<(Vec<u8>, u64), String> {
    let out = std::env::temp_dir().join(format!(
        "svtts-span-{}-{}.wav",
        std::process::id(),
        std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map(|d| d.subsec_nanos())
            .unwrap_or(0)
    ));
    let _ = std::fs::remove_file(&out);
    let mut cmd = Command::new("say");
    cmd.arg("-v").arg(&profile.mac_voice);
    if profile.rate_wpm != 0 {
        cmd.args(["-r", &profile.rate_wpm.to_string()]);
    }
    cmd.arg("-o")
        .arg(&out)
        .arg("--data-format=LEI16@22050")
        .arg(text);
    let status = cmd.output().map_err(|e| format!("spawn say: {e}"))?;
    if !status.status.success() {
        let _ = std::fs::remove_file(&out);
        return Err(format!(
            "say exited {:?}: {}",
            status.status.code(),
            String::from_utf8_lossy(&status.stderr)
        ));
    }
    let wav = std::fs::read(&out).map_err(|e| format!("read wav: {e}"))?;
    let _ = std::fs::remove_file(&out);
    // WAVE parse (std-only): find the fmt chunk for rate/channels and the
    // data chunk for the payload — `say` writes a 44-byte canonical header
    // but parse properly rather than assume.
    let pcm = wave_pcm(&wav).ok_or("unparsable WAVE from say")?;
    let pcm = apply_pitch(&pcm, profile.pitch);
    let ms = (pcm.len() as u64 * 1000) / 44100; // 22050 Hz × 2 B = 44100 bytes/s
    Ok((pcm, ms))
}

/// One SVSync event: the (wparam, word) pair the binary's WndProc consumer
/// reads, timed in ms from the span start (module docs: the SYNC block).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct SyncEvent {
    wparam: u16,
    at_ms: u64,
    /// The word at the lParam struct's +8 (1130:08e5/0902 `word es:[bx+8]`).
    word: u16,
}

/// The mouth-viseme domain the cels carry: `{body}{mood*100}{80+v}` base /
/// `{30+v}` mirror twin, v 0..=14 (RF census: f80 closed 10x1 line,
/// f87 widest 11x11; twins at 30+50=80, the same +50 fold as the bodies).
const VISEME_COUNT: u16 = 15;

/// Derive the word-boundary sync events for one synthesized span.
///
/// Ground shape (module docs + asm): a 1008 voice event at t=0 whose word is
/// the voiceType clamped into VOICE_PARAM_TABLE's 11-entry domain
/// (FUN_1130_0814 indexes `word*2 + 0x3c5c` unchecked), a 1007 pair per word
/// — open at the word start, closed (viseme 0) at its end — and a 999 at the
/// span end (the app's session-done law, 1130:086d-08c8).
///
/// Timing seam policy (module docs): `say` exposes no word clock, so each
/// word occupies `len + GAP` proportional units of the duration — the
/// closed gap between words is what makes the toggle visible at 30 fps
/// (golden cadence ≈ 2 flips per word).
///
/// The per-word viseme: the mouth cels are mouth-SHAPES, so the open viseme
/// is derived from the word's vowels ( widest vowel class → wider shape);
/// the closed boundary is always 0.
fn sync_events(voice_type: i32, text: &str, ms: u64) -> Vec<SyncEvent> {
    let mut out = Vec::new();
    let voice_word = voice_type.clamp(0, 10) as u16;
    out.push(SyncEvent { wparam: 1008, at_ms: 0, word: voice_word });
    let words: Vec<&str> = text.split_whitespace().collect();
    let gap = 2u64;
    let units: u64 = words.iter().map(|w| w.len() as u64).sum::<u64>() + gap * words.len() as u64;
    if ms == 0 || units == 0 {
        out.push(SyncEvent { wparam: 999, at_ms: ms, word: 0 });
        return out;
    }
    let mut t = 0u64;
    for (i, w) in words.iter().enumerate() {
        let len = w.len() as u64;
        let open_t = t * ms / units;
        let close_t = (t + len) * ms / units;
        t += len + gap;
        let viseme = word_viseme(w);
        out.push(SyncEvent { wparam: 1007, at_ms: open_t, word: viseme });
        out.push(SyncEvent { wparam: 1007, at_ms: close_t.max(open_t + 1).min(ms.max(1)), word: 0 });
        let _ = i;
    }
    out.push(SyncEvent { wparam: 999, at_ms: ms, word: 0 });
    out
}

/// The open-mouth viseme for one word: 1 + (widest-vowel-class mod
/// (VISEME_COUNT-1)) — an `a`-shaped word opens wider than an `i`-shaped
/// one, consonant clusters land mid-domain. Deterministic, std-only; the
/// exact phoneme→viseme table died with SVTTS.dll (seam policy).
fn word_viseme(word: &str) -> u16 {
    let widen = |c: char| match c {
        'a' | 'A' => 6u32,
        'e' | 'E' => 3,
        'i' | 'I' | 'y' | 'Y' => 1,
        'o' | 'O' => 5,
        'u' | 'U' => 4,
        'w' | 'W' | 'r' | 'R' | 'l' | 'L' => 2,
        _ => 0,
    };
    let mut best = 0u32;
    for c in word.chars() {
        let v = widen(c);
        if v > best {
            best = v;
        }
    }
    1 + (best % (VISEME_COUNT as u32 - 1)) as u16
}

/// Extract the data-chunk payload from a RIFF/WAVE file (16-bit PCM).
fn wave_pcm(wav: &[u8]) -> Option<Vec<u8>> {
    if wav.len() < 12 || &wav[0..4] != b"RIFF" || &wav[8..12] != b"WAVE" {
        return None;
    }
    let mut i = 12usize;
    while i + 8 <= wav.len() {
        let id = &wav[i..i + 4];
        let len = u32::from_le_bytes([wav[i + 4], wav[i + 5], wav[i + 6], wav[i + 7]]) as usize;
        let body = i + 8;
        if id == b"data" {
            let end = (body + len).min(wav.len());
            return Some(wav[body..end].to_vec());
        }
        i = body + len + (len & 1); // chunks are word-aligned
    }
    None
}

fn main() {
    let stdin = std::io::stdin();
    let mut reader = BufReader::new(stdin.lock());
    let mut stdout = std::io::stdout();
    let _ = writeln!(stdout, "SVTTS-SIDECAR 1");
    let _ = stdout.flush();

    // Optional profile file from the working directory (inherited from the
    // render host). Absence is normal — the built-in defaults stand in.
    // A file that exists but fails to parse is a loud exit(2), never a
    // silent fallback.
    let mut book = VoiceBook::new();
    match std::fs::read_to_string(PROFILE_FILE) {
        Ok(text) => match parse_profile_toml(&text) {
            Ok(table) => {
                let n = table.iter().filter(|s| s.is_some()).count();
                book.overrides = table;
                eprintln!("svtts-sidecar: loaded {PROFILE_FILE} ({n} profiles)");
            }
            Err(e) => {
                eprintln!("svtts-sidecar: {PROFILE_FILE}: {e}");
                std::process::exit(2);
            }
        },
        Err(e) if e.kind() == std::io::ErrorKind::NotFound => {}
        Err(e) => {
            eprintln!("svtts-sidecar: {PROFILE_FILE}: {e}");
            std::process::exit(2);
        }
    }

    let mut line = String::new();
    loop {
        line.clear();
        let n = match reader.read_line(&mut line) {
            Ok(0) => break,
            Ok(n) => n,
            Err(_) => break,
        };
        let req = line[..n].trim_end();
        if let Some(rest) = req.strip_prefix("SYNTH ") {
            let (vt, text) = match rest.split_once(' ') {
                Some((v, t)) => (v.parse::<i32>().unwrap_or(0), t),
                None => (0, ""),
            };
            let profile = book.resolve(vt);
            match synth(&profile, text) {
                Ok((pcm, ms)) => {
                    eprintln!(
                        "svtts: vt={vt} voice=\"{}\" rate={} pitch={} bytes={}",
                        profile.mac_voice, profile.rate_wpm, profile.pitch, pcm.len()
                    );
                    let _ = writeln!(stdout, "PCM {}", pcm.len());
                    let _ = stdout.write_all(&pcm);
                    let _ = writeln!(stdout, "MS {ms}");
                    // The SVSyncMessages stream (module docs): timed
                    // (wparam, word) pairs, terminated by END.
                    let events = sync_events(vt, text, ms);
                    let _ = writeln!(stdout, "SYNC {}", events.len());
                    for e in &events {
                        let _ = writeln!(stdout, "SVSYNC {} {} {}", e.wparam, e.at_ms, e.word);
                    }
                    let _ = writeln!(stdout, "END");
                }
                Err(e) => {
                    eprintln!("svtts: vt={vt} ERR {e}");
                    let _ = writeln!(stdout, "ERR {e}");
                }
            }
        } else if let Some(rest) = req.strip_prefix("SETVOICE ") {
            match parse_setvoice(rest).and_then(|(vt, p)| book.set(vt, p)) {
                Ok(()) => {
                    let _ = writeln!(stdout, "OK");
                }
                Err(e) => {
                    let _ = writeln!(stdout, "ERR {e}");
                }
            }
        } else if req == "PING" {
            let _ = writeln!(stdout, "PONG");
        } else if req == "QUIT" {
            let _ = writeln!(stdout, "BYE");
            break;
        } else {
            let _ = writeln!(stdout, "ERR unknown command");
        }
        let _ = stdout.flush();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_table_is_total_and_distinct_over_1_26() {
        let mut names = Vec::new();
        for vt in 1..=MAX_VOICE_TYPE {
            let p = default_profile(vt);
            assert!(!p.mac_voice.is_empty(), "vt {vt}: empty name");
            names.push(p.mac_voice.clone());
        }
        let distinct = names.iter().collect::<std::collections::BTreeSet<_>>();
        assert_eq!(distinct.len(), 26, "all 26 personalities must differ");
    }

    #[test]
    fn entries_1_10_keep_the_preprofile_mapping() {
        // The pre-profile sidecar's voice_for table, kept verbatim so
        // earlier sidecar renders keep their personalities.
        let legacy = [
            "Fred",
            "Kathy",
            "Ralph",
            "Junior",
            "Albert",
            "Zarvox",
            "Bells",
            "Boing",
            "Trinoids",
            "Whisper",
        ];
        for (i, name) in legacy.iter().enumerate() {
            assert_eq!(default_profile(i as i32 + 1).mac_voice, *name);
        }
    }

    #[test]
    fn out_of_domain_vt_gets_the_engine_default() {
        for vt in [-1, 0, 27, 1000] {
            assert_eq!(default_profile(vt).mac_voice, "Fred", "vt {vt}");
            assert_eq!(VoiceBook::new().resolve(vt).mac_voice, "Fred", "vt {vt}");
        }
    }

    #[test]
    fn toml_parses_the_documented_subset() {
        let text = "\
# comment line

[profile.1]
mac_voice = \"Fred\"
rate_wpm = 175
pitch = 100

[profile.21]          # trailing comment
mac_voice = Bad_News  # bare value
pitch = 110
";
        let table = parse_profile_toml(text).expect("parses");
        assert_eq!(table[1].as_ref().unwrap().mac_voice, "Fred");
        assert_eq!(table[1].as_ref().unwrap().rate_wpm, 175);
        assert_eq!(table[21].as_ref().unwrap().mac_voice, "Bad_News");
        assert_eq!(table[21].as_ref().unwrap().pitch, 110);
        assert_eq!(table[22], None, "untouched slot stays default");
        assert!(table.iter().filter(|s| s.is_some()).count() == 2);
    }

    #[test]
    fn toml_errors_are_loud_and_located() {
        for (text, frag) in [
            ("[profile.1]\nrate_wpm = 1\n", "no mac_voice"),
            ("[profile.0]\nmac_voice = \"Fred\"\n", "out of 1"),
            ("[profile.1]\nmac_voice = \"A\"\nrate_wpm = 999\n", "out of 0..=500"),
            ("[profile.1]\nmac_voice = \"A\"\npitch = 0\n", "out of 1..=400"),
            ("[profile.1]\nwat = 3\n", "unknown key"),
            ("[profile.1]\nmac_voice = \"A\"\n[profile.1]\nmac_voice = \"B\"\n", "duplicate"),
            ("mac_voice = \"A\"\n", "outside a [profile"),
            ("[profile\nmac_voice = \"A\"\n", "unterminated"),
            ("[profile.x]\nmac_voice = \"A\"\n", "bad voice_type"),
        ] {
            let e = parse_profile_toml(text).expect_err(frag);
            assert!(e.contains("line "), "{frag}: {e}");
            assert!(e.contains(frag), "{frag}: {e}");
        }
    }

    #[test]
    fn setvoice_parses_and_decodes_underscores() {
        let (vt, p) = parse_setvoice("21 Bad_News 190 110").expect("parses");
        assert_eq!(vt, 21);
        assert_eq!(p, Profile::new("Bad News", 190, 110));
        assert!(parse_setvoice("21 Bad_News 190").is_err(), "arity");
        assert!(parse_setvoice("27 Fred 175 100").is_err(), "domain");
        assert!(parse_setvoice("1 Fred 501 100").is_err(), "rate bound");
        assert!(parse_setvoice("1 Fred 175 401").is_err(), "pitch bound");
        assert!(parse_setvoice("x Fred 175 100").is_err(), "vt number");
    }

    #[test]
    fn book_precedence_setvoice_over_default() {
        let mut book = VoiceBook::new();
        assert_eq!(book.resolve(12).mac_voice, "Bad News");
        book.set(12, Profile::new("Kathy", 200, 90)).expect("set");
        assert_eq!(book.resolve(12), Profile::new("Kathy", 200, 90));
        assert_eq!(book.resolve(11).mac_voice, "Good News", "sibling slot");
    }

    #[test]
    fn pitch_100_is_an_exact_noop() {
        let pcm: Vec<u8> = (0i16..64).flat_map(|s| s.to_le_bytes()).collect();
        assert_eq!(apply_pitch(&pcm, 100), pcm);
    }

    #[test]
    fn pitch_200_doubles_frequency_and_halves_length() {
        // One full 4-sample sine-ish ramp; ×200 → every 2nd source sample.
        let pcm: Vec<u8> = [0i16, 100, 0, -100].iter().flat_map(|s| s.to_le_bytes()).collect();
        let out = apply_pitch(&pcm, 200);
        assert_eq!(out.len(), 4, "two i16 samples out of four");
        let s = |b: &[u8], i: usize| i16::from_le_bytes([b[2 * i], b[2 * i + 1]]);
        assert_eq!(s(&out, 0), 0);
        assert_eq!(s(&out, 1), 0, "interpolated midpoint of 0 and -100");
    }

    #[test]
    fn pitch_50_doubles_length() {
        let pcm: Vec<u8> = [5i16, 7].iter().flat_map(|s| s.to_le_bytes()).collect();
        let out = apply_pitch(&pcm, 50);
        assert_eq!(out.len(), 8, "four i16 samples out of two");
    }

    #[test]
    fn sync_block_opens_with_voice_and_ends_with_done() {
        let ev = sync_events(7, "hello there", 3000);
        assert_eq!(ev.first().unwrap(), &SyncEvent { wparam: 1008, at_ms: 0, word: 7 });
        assert_eq!(ev.last().unwrap(), &SyncEvent { wparam: 999, at_ms: 3000, word: 0 });
        // hello(5)+there(5) + 2*gap(2) = 14 units; hello opens at 0, closes
        // at 5*3000/14 = 1071 (min 1ms after open); there opens at 7*3000/14.
        let w = &ev[1..ev.len() - 1];
        assert_eq!(w.len(), 4, "two words × open+close");
        assert_eq!(w[0], SyncEvent { wparam: 1007, at_ms: 0, word: 6 }); // 'o' widen 5 → 1+5
        assert_eq!(w[1].word, 0, "close boundary");
        assert_eq!(w[2], SyncEvent { wparam: 1007, at_ms: 1500, word: 4 });
        assert_eq!(w[3].word, 0);
    }

    #[test]
    fn sync_block_empty_text_still_closes() {
        let ev = sync_events(3, "", 1200);
        assert_eq!(ev, vec![
            SyncEvent { wparam: 1008, at_ms: 0, word: 3 },
            SyncEvent { wparam: 999, at_ms: 1200, word: 0 },
        ]);
    }

    #[test]
    fn visemes_stay_in_cel_domain() {
        for w in ["a", "eee", "uo", "why", "rhythm", "Syzygy", "FFF"] {
            let v = word_viseme(w);
            assert!((1..VISEME_COUNT).contains(&v), "{w} → {v}");
        }
        assert_eq!(word_viseme("FFF"), 1, "no vowels → narrowest open shape");
        assert_eq!(word_viseme("dad"), 7, "a widens most: 1 + 6");
    }

    #[test]
    fn voice_word_clamps_into_param_table() {
        // VOICE_PARAM_TABLE has 11 entries (0x3c5c..0x3c71); FUN_1130_0814
        // indexes unchecked, so the sidecar clamps the word into 0..=10.
        assert_eq!(sync_events(26, "x", 100)[0].word, 10);
        assert_eq!(sync_events(1, "x", 100)[0].word, 1);
        assert_eq!(sync_events(0, "x", 100)[0].word, 0);
    }
}
