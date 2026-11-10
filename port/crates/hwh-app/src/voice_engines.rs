// law: CONCRETE TTS ENGINES + REGISTRY (org run 20261101-1852, LANE L1) —
// the real engines behind the voice.rs seam: macOS `say` (working local
// voices TODAY) + the Lej77 windows-text-to-speech CLI protocol (Windows
// engine behind the same VoiceEngine trait), the voice model (voiceType
// table + demo cast map), the synthesis cache, and `resolve_engine()` —
// the API the player bin calls to turn argv into an engine.
//
// ENGINES ARE EXTERNAL SUBPROCESSES (PLAN.md §Architecture, voice.rs
// protocol law): WAV bytes in, `SynthAudio` out, rate carried, duration
// = floor(frames × 30 / rate). No Rust TTS deps; swappable without
// rebuilds. Building an engine NEVER spawns anything; `speak` does.
//
// LICENSE NOTE (Lej77 integration): github.com/Lej77/windows-text-to-speech
// is MIT OR Apache-2.0. This module is a CLEAN-ROOM protocol integration:
// no source was copied. Only protocol FACTS were observed from their
// `crates/windows_tts_cli/src/main.rs` (CLI flags, output-file naming,
// voice-listing line formats) and re-implemented against the voice.rs
// trait. If a future change adapts their code, this note must name it.
//
// [VERIFY] markers below mark empirical claims: verified on this box
// (macOS 25.6.0, /usr/bin/say) or, for the Windows path, verified against
// the upstream source but untestable on macOS (mock-binary tests stand in).

use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::sync::atomic::{AtomicU64, Ordering};

use super::{decode_wav, SubprocessVoiceEngine, SynthAudio, VoiceEngine, VoiceSpec};

// ---------------------------------------------------------------------------
// sha256 (std-only, no deps) — the synthesis cache key hash
// ---------------------------------------------------------------------------

/// SHA-256 (FIPS 180-4), std-only. The cache key law wants a
/// collision-safe content hash without a dependency; this is the
/// textbook algorithm, verified against the FIPS test vectors in the
/// tests below (ground truth, not fitted).
pub fn sha256_hex(data: &[u8]) -> String {
    const K: [u32; 64] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4,
        0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe,
        0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f,
        0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7,
        0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc,
        0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
        0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116,
        0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7,
        0xc67178f2,
    ];
    let mut h: [u32; 8] = [
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab,
        0x5be0cd19,
    ];
    let bit_len = (data.len() as u64).wrapping_mul(8);
    let mut msg = data.to_vec();
    msg.push(0x80);
    while msg.len() % 64 != 56 {
        msg.push(0);
    }
    msg.extend_from_slice(&bit_len.to_be_bytes());

    for block in msg.as_chunks::<64>().0 {
        let mut w = [0u32; 64];
        for i in 0..16 {
            w[i] = u32::from_be_bytes([block[4 * i], block[4 * i + 1], block[4 * i + 2], block[4 * i + 3]]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16].wrapping_add(s0).wrapping_add(w[i - 7]).wrapping_add(s1);
        }
        let (mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut hh) =
            (h[0], h[1], h[2], h[3], h[4], h[5], h[6], h[7]);
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ ((!e) & g);
            let t1 = hh
                .wrapping_add(s1)
                .wrapping_add(ch)
                .wrapping_add(K[i])
                .wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let t2 = s0.wrapping_add(maj);
            hh = g;
            g = f;
            f = e;
            e = d.wrapping_add(t1);
            d = c;
            c = b;
            b = a;
            a = t1.wrapping_add(t2);
        }
        h[0] = h[0].wrapping_add(a);
        h[1] = h[1].wrapping_add(b);
        h[2] = h[2].wrapping_add(c);
        h[3] = h[3].wrapping_add(d);
        h[4] = h[4].wrapping_add(e);
        h[5] = h[5].wrapping_add(f);
        h[6] = h[6].wrapping_add(g);
        h[7] = h[7].wrapping_add(hh);
    }
    let mut hex = String::with_capacity(64);
    for word in h {
        hex.push_str(&format!("{:08x}", word));
    }
    hex
}

// ---------------------------------------------------------------------------
// temp-file plumbing (engines write WAV to a private temp path, never pipes —
// `say` has no stdout-WAV mode and the Lej77 CLI writes a named file)
// ---------------------------------------------------------------------------

fn next_temp_path(tag: &str, ext: &str) -> PathBuf {
    static SEQ: AtomicU64 = AtomicU64::new(0);
    std::env::temp_dir().join(format!(
        "hwh-{}-{}-{}.{}",
        tag,
        std::process::id(),
        SEQ.fetch_add(1, Ordering::Relaxed),
        ext
    ))
}

/// Extensionless temp base for the Lej77 contract: upstream applies
/// `PathBuf::with_extension(".wav")`, which REPLACES any existing
/// extension — so the base must carry none for `base.with_extension("wav")`
/// to equal the mock contract's `<base>.wav`.
fn next_temp_base(tag: &str) -> PathBuf {
    static SEQ: AtomicU64 = AtomicU64::new(0);
    std::env::temp_dir().join(format!(
        "hwh-{}-{}-{}",
        tag,
        std::process::id(),
        SEQ.fetch_add(1, Ordering::Relaxed)
    ))
}

/// Best-effort cleanup; a leftover temp file is never an error.
fn cleanup(path: &Path) {
    let _ = std::fs::remove_file(path);
}

fn spawn_failure(bin: &str, e: &std::io::Error) -> String {
    format!("tts engine `{}` failed to spawn: {}", bin, e)
}

fn status_failure(bin: &str, out: &std::process::Output) -> String {
    let stderr = String::from_utf8_lossy(&out.stderr);
    let stderr = stderr.trim();
    let tail: String = {
        let start = stderr.len().saturating_sub(200);
        stderr[start..].to_string()
    };
    format!(
        "tts engine `{}` rc {} — stderr: {}",
        bin,
        out.status.code().unwrap_or(-1),
        if tail.is_empty() { "(none)" } else { &tail }
    )
}

// ---------------------------------------------------------------------------
// SayEngine — macOS /usr/bin/say
// ---------------------------------------------------------------------------

/// The voiceType 1-10 law (voice.rs header, hh16_raw.c surface): the
/// original engine picked a voice profile per character via `Char:` lines'
/// voiceType byte. This table maps 1..=10 to macOS voices. All ten are
/// [VERIFY]-verified present on this dev box (`say -v ?`, 195 voices).
/// Arbitrary assignment; owner vibe-tunes later. Slot 1 doubles as the
/// engine default (VoiceSpec::default().voice == 1).
pub const SAY_VOICES_BY_TYPE: [&str; 10] = [
    "Alex",       // 1 — en_US, default
    "Samantha",   // 2 — en_US
    "Daniel",     // 3 — en_GB
    "Karen",      // 4 — en_AU
    "Fred",       // 5 — en_US, retro/robotic
    "Ralph",      // 6 — en_US
    "Moira",      // 7 — en_IE
    "Tessa",      // 8 — en_ZA
    "Albert",     // 9 — en_US, novelty
    "Bad News",   // 10 — en_US, novelty
];

/// Demo cast → say voice (ticket scope 2). ARBITRARY defaults recorded
/// for the owner to vibe-tune; all four voices verified present on this
/// box. Keys are the demo's character names (Narrator/Gary/Lilly/Matt).
pub const DEMO_CAST: [(&str, &str); 4] = [
    ("Narrator", "Alex"),
    ("Gary", "Daniel"),
    ("Lilly", "Samantha"),
    ("Matt", "Fred"),
];

/// The say voice for a demo-cast character name, if any.
pub fn say_voice_for_character(character: &str) -> Option<&'static str> {
    DEMO_CAST
        .iter()
        .find(|(c, _)| c.eq_ignore_ascii_case(character))
        .map(|(_, v)| *v)
}

/// One voice from `say -v ?`.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SayVoice {
    pub name: String,
    pub language: String,
}

/// macOS engine: synthesizes via `/usr/bin/say -o <tmp.wav>
/// --data-format=LEI16@22050` (direct argv — no shell, no quoting law
/// needed), then decodes the WAV with voice.rs's reader. The sample rate
/// carried in SynthAudio comes from the WAV's own fmt chunk, so it stays
/// truthful even if `data_format` changes.
///
/// Rate: VoiceSpec.rate != 0 is passed through verbatim as `say -r <wpm>`
/// (absolute words-per-minute — engine-internal units law, voice.rs).
/// Pitch: `say` exposes none; VoiceSpec.pitch is accepted and ignored
/// (documented limitation, mirrors SVSetPitch having no say surface).
#[derive(Debug, Clone)]
pub struct SayEngine {
    /// Path to the say binary (verified /usr/bin/say on this box).
    pub say_path: String,
    /// `--voice <name>` override: pins ONE say voice for every voiceType.
    pub voice_override: Option<String>,
    /// Synthesis rate for the --data-format flag (LEI16@<rate>).
    pub sample_rate: u32,
}

impl Default for SayEngine {
    fn default() -> Self {
        SayEngine {
            say_path: "/usr/bin/say".to_string(),
            voice_override: None,
            sample_rate: 22_050,
        }
    }
}

impl SayEngine {
    /// The say voice for this spec: override wins, else the voiceType
    /// table (voice byte 0 and 11+ clamp — defensive, the original
    /// surface declared 1-10).
    pub fn voice_name(&self, spec: &VoiceSpec) -> &str {
        if let Some(v) = &self.voice_override {
            return v;
        }
        let idx = spec.voice.saturating_sub(1).clamp(0, 9) as usize;
        SAY_VOICES_BY_TYPE[idx]
    }

    /// Parse `say -v ?` output. Line law: `<name><2+ spaces><lang> # <sample>`
    /// — names contain spaces, parens ("Samantha (Enhanced)") and non-ASCII
    /// ("Amélie"), and samples end in prose, so the parser splits at the
    /// sample's leading `#` first, then takes the left side's LAST token as
    /// the language code (accepted only if it looks like `xx_YY`).
    pub fn parse_voice_list(output: &str) -> Vec<SayVoice> {
        let mut out = Vec::new();
        for line in output.lines() {
            let line = line.trim_end();
            let Some(hash) = line.find('#') else { continue };
            let left = line[..hash].trim_end();
            let Some((name, lang)) = left.rsplit_once(char::is_whitespace) else {
                continue;
            };
            let (name, lang) = (name.trim_end(), lang.trim());
            if !name.is_empty() && is_language_code(lang) {
                out.push(SayVoice {
                    name: name.to_string(),
                    language: lang.to_string(),
                });
            }
        }
        out
    }

    /// Live voice inventory: `say -v ?` (spawns; ~200 voices here).
    pub fn list_voices(&self) -> Result<Vec<SayVoice>, String> {
        let out = Command::new(&self.say_path)
            .arg("-v")
            .arg("?")
            .stdin(Stdio::null())
            .stderr(Stdio::piped())
            .output()
            .map_err(|e| spawn_failure(&self.say_path, &e))?;
        if !out.status.success() {
            return Err(status_failure(&self.say_path, &out));
        }
        Ok(SayEngine::parse_voice_list(
            &String::from_utf8_lossy(&out.stdout),
        ))
    }
}

fn is_language_code(t: &str) -> bool {
    // `xx_YY` (2-letter region) plus CLDR digit-region variants like
    // `ar_001` — 3-digit region (Majed, real `say -v ?` line 101 here;
    // the only 6-char code in this box's inventory, all 193 others are
    // `xx_YY`).
    let b = t.as_bytes();
    matches!(b.len(), 5 | 6)
        && b[2] == b'_'
        && b[..2].iter().all(|c| c.is_ascii_lowercase())
        && b[3..].iter().all(|c| c.is_ascii_uppercase() || c.is_ascii_digit())
}

impl VoiceEngine for SayEngine {
    fn name(&self) -> String {
        match &self.voice_override {
            Some(v) => format!("say({})", v),
            None => "say(auto)".to_string(),
        }
    }

    /// [VERIFY] flag order empirically verified on this box:
    ///   /usr/bin/say -v Alex -o /tmp/l1smoke.wav --data-format=LEI16@22050 "..."
    /// → rc 0, 129,900 bytes, afinfo: "1 ch, 22050 Hz, Int16", WAVE.
    /// The `.wav` extension picks the WAVE container (default is AIFF).
    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        let tmp = next_temp_path("say", "wav");
        let voice_name = self.voice_name(voice).to_string();
        let mut cmd = Command::new(&self.say_path);
        cmd.arg("-v")
            .arg(&voice_name)
            .stdin(Stdio::null())
            .stderr(Stdio::piped());
        if voice.rate != 0 {
            cmd.arg("-r").arg(voice.rate.to_string());
        }
        cmd.arg("-o")
            .arg(&tmp)
            .arg(format!("--data-format=LEI16@{}", self.sample_rate))
            .arg(text);
        let out = cmd
            .output()
            .map_err(|e| spawn_failure(&self.say_path, &e))?;
        if !out.status.success() {
            cleanup(&tmp);
            return Err(status_failure(&self.say_path, &out));
        }
        let bytes = std::fs::read(&tmp)
            .map_err(|e| format!("tts engine `say` produced no readable WAV at {}: {}", tmp.display(), e))?;
        cleanup(&tmp);
        decode_wav(&bytes)
            .map_err(|e| format!("tts engine `say` wrote non-decodable WAV: {}", e))
    }
}

// ---------------------------------------------------------------------------
// WindowsTtsCliEngine — the Lej77 windows-text-to-speech protocol
// ---------------------------------------------------------------------------
//
// CLEAN-ROOM protocol contract (facts observed from upstream
// crates/windows_tts_cli/src/main.rs, MIT OR Apache-2.0 — see license note
// in the module header; no code copied):
//
// * Upstream installs via
//     cargo install --git "https://github.com/Lej77/windows-text-to-speech" windows_tts_cli
//   → `windows_tts_cli.exe` in %UserProfile%/.cargo/bin/ (on PATH).
// * Their CLI has NO stdout-WAV mode and it PLAYS AUDIO LIVE by default
//   (legacy SAPI via ISpVoice + modern via MediaPlayer) — so the wrapper
//   contract is:
//     windows_tts_cli.exe --no-legacy --write-modern-to-file <base> <text...>
//   `--no-legacy` silences the always-audible SAPI leg;
//   `--write-modern-to-file <base>` makes the modern WinRT
//   SpeechSynthesizer leg write its stream to `<base>.wav` (upstream applies
//   `PathBuf::with_extension(".wav")` — [VERIFY] main.rs:475). The stream is
//   a RIFF/WAVE container, decodable by voice.rs's reader. We pass text as
//   ONE argv token (upstream joins positionals with spaces, main.rs:329).
// * Voices: `--print-all-voices` (upstream main.rs:228, 404-412) prints a
//   legacy section ("Voice Id: <id>" lines) and a modern section:
//       Voice: <DisplayName>
//           id: <Id>
//           Lang: <Language>
//   `list_voices()` below parses the modern section. Note: upstream has no
//   listing-only mode — the probe also synthesizes (to a discarded temp
//   file) because an empty text positional makes their CLI bail (main.rs:330).
//
// UPSTREAM GAPS (exact adaptations a Windows box needs for the original
// SVTTS surface; documented per ticket, NOT worked around here):
//   1. No voice pinning. Upstream auto-detects the language and picks the
//      first voice in that language (main.rs:423-455) — per-character
//      voiceType 1-10 CANNOT be expressed. Upstream patch: add
//      `--voice-id <Id>` that calls synth.SetVoice(&voice) with the
//      matching VoiceInformation from SpeechSynthesizer::AllVoices()
//      (~10 lines at main.rs:458). Until then this engine's Windows audio
//      is single-voiced regardless of VoiceSpec.
//   2. No rate/pitch. WinRT exposes SpeechSynthesizerOptions.SpeakingRate
//      / .Pitch; upstream flags would be needed. VoiceSpec.rate/pitch are
//      accepted and ignored.
//   3. Output rate is whatever WinRT synthesizes (typically 16 kHz or
//      22 kHz mono 16-bit) — read from the WAV header, never assumed.
#[derive(Debug, Clone)]
pub struct WindowsTtsCliEngine {
    /// Resolvable command name or path (`cargo install` puts
    /// windows_tts_cli on PATH; `--tts-exe PATH` overrides via resolve_engine).
    pub exe_path: String,
}

impl Default for WindowsTtsCliEngine {
    fn default() -> Self {
        WindowsTtsCliEngine { exe_path: "windows_tts_cli".to_string() }
    }
}

/// One voice from the CLI's modern `--print-all-voices` section.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct WindowsVoice {
    pub display_name: String,
    pub id: String,
    pub language: String,
}

impl WindowsTtsCliEngine {
    /// Parse the modern voice-listing section. The legacy section's
    /// `Voice Id: <id>` lines do NOT match the `Voice: ` prefix, so both
    /// sections can be fed in raw.
    pub fn parse_voice_list(output: &str) -> Vec<WindowsVoice> {
        let mut out: Vec<WindowsVoice> = Vec::new();
        for line in output.lines() {
            if let Some(rest) = line.strip_prefix("Voice: ") {
                out.push(WindowsVoice {
                    display_name: rest.trim().to_string(),
                    id: String::new(),
                    language: String::new(),
                });
            } else if let Some(rest) = line.trim_start().strip_prefix("id: ") {
                if let Some(last) = out.last_mut() {
                    last.id = rest.trim().to_string();
                }
            } else if let Some(rest) = line.trim_start().strip_prefix("Lang: ") {
                if let Some(last) = out.last_mut() {
                    last.language = rest.trim().to_string();
                }
            }
        }
        out.retain(|v| !v.id.is_empty());
        out
    }

    /// Live voice inventory on a Windows box (spawns the CLI; see module
    /// comment — the probe also synthesizes because upstream has no
    /// listing-only mode).
    pub fn list_voices(&self) -> Result<Vec<WindowsVoice>, String> {
        let base = next_temp_base("wtts-list");
        let out = Command::new(&self.exe_path)
            .arg("--print-all-voices")
            .arg("--no-legacy")
            .arg("--write-modern-to-file")
            .arg(&base)
            .arg("voice inventory probe")
            .stdin(Stdio::null())
            .stderr(Stdio::piped())
            .output()
            .map_err(|e| spawn_failure(&self.exe_path, &e))?;
        cleanup(&base.with_extension("wav"));
        if !out.status.success() {
            return Err(status_failure(&self.exe_path, &out));
        }
        Ok(WindowsTtsCliEngine::parse_voice_list(
            &String::from_utf8_lossy(&out.stdout),
        ))
    }
}

impl VoiceEngine for WindowsTtsCliEngine {
    fn name(&self) -> String {
        format!("windows_tts_cli({})", self.exe_path)
    }

    /// Wrapper contract (see module comment): `--no-legacy
    /// --write-modern-to-file <base> <text>` then read `<base>.wav`.
    /// Direct argv — no shell, no quoting law needed.
    fn speak(&self, text: &str, _voice: &VoiceSpec) -> Result<SynthAudio, String> {
        let base = next_temp_base("wtts");
        let wav = base.with_extension("wav");
        let out = Command::new(&self.exe_path)
            .arg("--no-legacy")
            .arg("--write-modern-to-file")
            .arg(&base)
            .arg(text)
            .stdin(Stdio::null())
            .stderr(Stdio::piped())
            .output()
            .map_err(|e| spawn_failure(&self.exe_path, &e))?;
        if !out.status.success() {
            cleanup(&wav);
            return Err(status_failure(&self.exe_path, &out));
        }
        let bytes = std::fs::read(&wav).map_err(|e| {
            cleanup(&wav);
            format!(
                "tts engine `{}` wrote no readable WAV at {}: {} (upstream contract: \
                 --write-modern-to-file <base> → <base>.wav)",
                self.exe_path,
                wav.display(),
                e
            )
        })?;
        cleanup(&wav);
        decode_wav(&bytes)
            .map_err(|e| format!("tts engine `{}` wrote non-decodable WAV: {}", self.exe_path, e))
    }
}

// ---------------------------------------------------------------------------
// SvVoiceEngine — THE CLONE IS THE ENGINE (ticket 000, owner directive
// 2026-11-02 "actually properly make the SVTTS reimplementation … voices
// loaded and mapped to different characters"). The absent-DLL doctrine is
// RETIRED for speech: the pure-Rust SoftVoice reimplementation
// (`hwh_tts::sv::SvEngine` — presets/param/engine/phonemize/frames/fn08/
// pitch_reader/ctl/dsp, strict F0 parity green vs the Wine reference)
// speaks IN PROCESS: no subprocess, no DLL, no Wine, any host OS.
// ---------------------------------------------------------------------------

/// The SVTTS clone behind the [`VoiceEngine`] seam.
///
/// THE PERSONALITY LAW (decomp-cited, every cite binary-verified
/// 2026-11-02 on the repo binaries):
///
/// 1. `VoiceSpec::voice` carries the character's `Char:` voiceType
///    VERBATIM (HHI field 5). MAIN16 sends it to the engine untouched:
///    HH16 seg 1130 pushes the per-character voice block's word at +0x26
///    straight into SVSetPersonality — `1130:063e push word ptr
///    es:[bx+0x26]` → `1130:0642 lcall [0x8df8]` (SVSetPersonality@8),
///    then `+0x10 → [0x8de0]` SVSetRate@8 (0651) and `+0x14 → [0x8de4]`
///    SVSetPitch@8 (0660); NO return-value check follows any of them.
/// 2. The Win16 engine's SVSetPersonality accepts the index 0..=0x13
///    (0-based, its own 20-row table — svtts.dll seg 1: `ce14 mov cx,
///    [bp+6]; ce17 cmp cx,0x13; ce1a ja 0xce32 → error 0x1b62`;
///    in-domain `push 0x6a; push cx; call 0xc580` copies the 0x6a-byte
///    row) and REJECTS anything higher WITHOUT copying: the engine keeps
///    its CURRENT row. MAIN16 ignores the rejection (law 1's missing
///    check), so a voiceType ≥ 20 speaks on whatever row was last
///    selected — for a fresh engine, the open default row 0 (Male).
/// 3. This adapter replays exactly that state machine: in-domain voice →
///    `SVSETPERSONALITY(vt)` (the personality-first reset loads the row's
///    own rate/pitch); out-of-domain voice → the engine is left as-is.
///    A fresh [`SvVoiceEngine`] therefore renders the same sequence as a
///    fresh original engine under the same line order.
///
/// `rate`/`pitch` (engine-internal units) pass through when non-zero,
/// SVSetRate/SVSetPitch semantics; a rejected value is ignored exactly
/// like the original's unchecked callsite. Portability: the whole chain
/// is `hwh-tts` (std-only, zero dependencies, no paths beyond an
/// optional cache) — see the portability note in the ticket-000 readout.
pub struct SvVoiceEngine {
    engine: std::cell::RefCell<hwh_tts::sv::SvEngine>,
}

impl Default for SvVoiceEngine {
    fn default() -> Self {
        // THE PRODUCT VOICE IS BOUNDED (owner ruling 2026-11-05): the
        // shipped Win16 rows pop (T3308 saturation plateau, 16/20 rows);
        // the vendor's own 1998 bias words bound every row with the
        // Win16 identity kept (presets::bias_fixed — peak gate green).
        let mut engine = hwh_tts::sv::SvEngine::new();
        engine.set_bias_fixed(true);
        SvVoiceEngine { engine: std::cell::RefCell::new(engine) }
    }
}

impl SvVoiceEngine {
    /// A fresh engine on the open-default personality row (0, Male).
    pub fn new() -> Self {
        Self::default()
    }

    /// The active personality row (the adapter's engine state — the same
    /// law the original engine's struct carries at +0xae).
    pub fn personality(&self) -> i32 {
        self.engine.borrow().params().personality
    }

    /// The personality name for the active row (the Win16 table's own
    /// name — the mapping-table evidence the readout prints).
    pub fn personality_name(&self) -> &'static str {
        self.engine.borrow().params().preset().name
    }
}

/// THE PERSONALITY-ROW STATE MACHINE (one law, adapter + bin print): the
/// engine's selected row after the app pushes voiceType `vt`.
/// THE VOX VOICE MAP (scout-voicemap 2026-11-05, the owner's wrong-voices
/// defect): the Char voiceType byte (1..=26) does NOT pass verbatim to
/// SVSETPERSONALITY — it indexes the 26-entry `VOX ` table in MAIN.RF
/// and the VOX record's `sv_PERS_*` identifier names the personality row
/// (hwh_tts::voice::vox_personality carries the decoded table). The old
/// verbatim law stranded bioclass's vt 21/22/24 (out of svtts.dll's
/// 0..=0x13) on stale rows — under the VOX map every shipped vt resolves
/// in-domain (vt21→Female, vt22→Large Male, vt24→The Fly). Out of the
/// VOX domain (0 or >26) the engine retains `current` (the failed
/// selection never copies, svtts.dll 1:ce1a).
pub fn personality_after(vt: u8, current: i32) -> i32 {
    match hwh_tts::voice::vox_personality(vt) {
        Some(row) => i32::from(row),
        None => current,
    }
}

/// The Win16 personality-table row's own name (the decomp mapping table's
/// "personality" column — `presets::PRESETS_WIN16`).
pub fn personality_row_name(row: i32) -> &'static str {
    let idx = usize::try_from(row).unwrap_or(0);
    hwh_tts::sv::PRESETS_WIN16.get(idx).map(|p| p.name).unwrap_or("Male")
}

impl VoiceEngine for SvVoiceEngine {
    fn name(&self) -> String {
        "sv".to_string()
    }

    /// THE CARRIED-STATE FINGERPRINT (round 121): the SV engine's CTL
    /// state survives a speak (the binary's persist-across-utterances
    /// law — the engine-scoped renderer reproduces it), so the synthesis
    /// cache must fold it into the key or a repeated utterance would
    /// serve the earlier one's render.
    fn state_fingerprint(&self) -> u64 {
        self.engine.borrow().state_fingerprint()
    }

    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        // THE `!` PATH (ticket 000, cited): the binary's slicer consumes
        // ONLY `.`/`?`/`@` (SVctl32 0x1c00ea30, byte-verified 2026-11-02:
        // cmp bl,0x2e / cmp bl,0x3f terminators, cmp bl,0x40 word tracker)
        // — `!` rides into the ring stage whose port is B9's known open
        // (phonemize rejects it honestly today). The adapter normalizes
        // `!` to the consumed `.` terminator: the terminator SEMANTICS are
        // preserved, the utterance ring is the closest ported path, and
        // the text identity the manifest/LUT bind is untouched (this is
        // the SYNTH input, not the identity key). B9 decodes the true `!`
        // ring path and this shim retires.
        //
        // THE DIGIT PATH (same shim): the number stage is unported
        // (phonemize's honest rejection cites SVENG32 .text+0x8120) but
        // the corpus speaks digits ("double o 5", "M I 6", "Atomizer
        // 2000"). Digit chars speak as their English digit words, joined
        // by spaces — per-digit, NO magnitude grouping invented (whether
        // the original's number stage said "two thousand" or "two zero
        // zero zero" is [VERIFY]; B9's number-stage port retires this).
        // THE `%` PATH (bioclass law, 2026-11-05): the builder char map's
        // '%' row (SVctl32 .data 0x1c015ac8, file 0x13ec8) carries the
        // SKIP default 0xff — the engine consumes it and emits NO record
        // (the golden session spoke "counted as 20% of their final
        // grade"). The shim drops it from the SYNTH input; the text
        // identity the manifest/LUT bind is untouched. [VERIFY]: the
        // svtran TEXT dispatch reads '%' as an inflection command at its
        // own layer — whether that folds stress in the original is
        // unpinned (needs a %-specimen ring capture); the skip is the
        // conservative engine-true reading at the builder layer.
        let synth_input = if text.chars().any(|c| c == '!' || c == '%' || c.is_ascii_digit()) {
            let mut out = String::with_capacity(text.len() + 16);
            for c in text.chars() {
                match c {
                    '!' => out.push('.'),
                    '%' => {}
                    '0'..='9' => {
                        if !out.ends_with(' ') && !out.is_empty() {
                            out.push(' ');
                        }
                        out.push_str(match c {
                            '0' => "zero",
                            '1' => "one",
                            '2' => "two",
                            '3' => "three",
                            '4' => "four",
                            '5' => "five",
                            '6' => "six",
                            '7' => "seven",
                            '8' => "eight",
                            _ => "nine",
                        });
                    }
                    _ => out.push(c),
                }
            }
            out
        } else {
            text.to_string()
        };
        {
            let mut eng = self.engine.borrow_mut();
            // (1) personality verbatim, in-domain only (the law above —
            // an out-of-domain voiceType never selects; the retained row
            // stands, `personality_after`).
            let next = personality_after(voice.voice, eng.params().personality);
            if next != eng.params().personality {
                let _ = eng.set_param(hwh_tts::sv::ParamId::Personality, next);
            }
            // (1b) THE VOX RATE OVERRIDE (AUDIO-PARITY round 109): the
            // game's voice object carried a per-voice SVSetRate word
            // (MAIN16 seg 1130 pushes block+0x10 → SVSetRate at every
            // speak, unchecked like the rest) filled from the VOX record
            // — the casting's duration percent ("fast talking" 65,
            // "husky male" 150). `rate == 0` is the play path's unset
            // value: the VOX word applies; a caller-set rate wins (the
            // unchanged passthrough below). Out of the VOX domain: no
            // write, the same retention law as the personality.
            if voice.rate == 0 {
                if let Some(rate) = hwh_tts::voice::vox_rate_engine_units(voice.voice) {
                    let _ = eng.set_param(hwh_tts::sv::ParamId::Rate, rate);
                }
            }
            // (1c) THE VOX PITCH OVERRIDE (round 114, same evidence class:
            // block+0x14 → SVSetPitch): w3 verbatim — the probe pinned the
            // engine's pitch column absolutely linear in the param (no
            // percent scale), so the word passes through untransformed.
            // `voice.pitch == 0` = the play path's unset value (a caller's
            // explicit pitch wins below); out of domain: no write.
            if voice.pitch == 0 {
                if let Some(pitch) = hwh_tts::voice::vox_pitch_engine_units(voice.voice) {
                    let _ = eng.set_param(hwh_tts::sv::ParamId::Pitch, pitch);
                }
            }
            // (2) rate/pitch: SVSet* semantics, unchecked like the
            // original's callsites.
            if voice.rate != 0 {
                let _ = eng.set_param(hwh_tts::sv::ParamId::Rate, voice.rate);
            }
            if voice.pitch != 0 {
                let _ = eng.set_param(hwh_tts::sv::ParamId::Pitch, voice.pitch);
            }
        }
        let sv_spec = hwh_tts::sv::VoiceSpec {
            voice: voice.voice,
            rate: voice.rate,
            pitch: voice.pitch,
        };
        // The sv crate's own seam trait (aliased — the local VoiceEngine
        // is hwh_app's). SvEngine's speak is the clone's synthesis chain.
        use hwh_tts::sv::VoiceEngine as _;
        let audio = self.engine.borrow().speak(&synth_input, &sv_spec)?;
        Ok(SynthAudio { sample_rate: audio.sample_rate, samples: audio.samples })
    }
}

// ---------------------------------------------------------------------------
// Synthesis cache — <cache-dir>/<sha256(engine|text|voice|rate|pitch)>.wav
// ---------------------------------------------------------------------------

/// SHA-256 cache key over (engine name, text, voice byte, rate, pitch,
/// carried-state fingerprint), NUL-separated. The engine name is
/// included beyond the ticket's text|voice sketch because the same text
/// under different engines (or different say voices via the override) is
/// different audio; the voice byte keeps per-character lines distinct.
/// THE FINGERPRINT (round 121): a stateful engine's repeated utterance
/// is NOT the same audio (the binary's CTL carries its coefficient ramp
/// accumulators across utterances) — without it the cache would serve
/// utterance 1's render for utterance 2.
pub fn cache_key_with_state(
    engine_name: &str,
    text: &str,
    spec: &VoiceSpec,
    fingerprint: u64,
) -> String {
    let mut buf = Vec::with_capacity(engine_name.len() + text.len() + 40);
    buf.extend_from_slice(engine_name.as_bytes());
    buf.push(0);
    buf.extend_from_slice(text.as_bytes());
    buf.push(0);
    buf.extend_from_slice(&spec.voice.to_le_bytes());
    buf.extend_from_slice(&spec.rate.to_le_bytes());
    buf.extend_from_slice(&spec.pitch.to_le_bytes());
    buf.extend_from_slice(&fingerprint.to_le_bytes());
    sha256_hex(&buf)
}

/// The legacy key (no state) — kept for the stateless engines and the
/// existing cache files.
pub fn cache_key(engine_name: &str, text: &str, spec: &VoiceSpec) -> String {
    cache_key_with_state(engine_name, text, spec, 0)
}

/// File-backed synthesis cache (std-only). Keys → `<dir>/<key>.wav`,
/// audio stored as canonical 16-bit mono WAV via hwh_assets::wav (the
/// same writer voice.rs's tests round-trip through). Engines are
/// stateless subprocess wrappers; the cache is a layer OVER any engine —
/// [`CachedEngine`]. A corrupt/unreadable entry is a miss, never an
/// error: worst case is one extra subprocess synthesis.
#[derive(Debug, Clone)]
pub struct SynthesisCache {
    pub dir: PathBuf,
}

impl SynthesisCache {
    /// Opens (creates) the cache dir. Default root:
    /// [`default_cache_dir`] = `<CARGO_TARGET_DIR or target>/tts-cache`.
    pub fn open(dir: impl Into<PathBuf>) -> Result<Self, String> {
        let dir = dir.into();
        std::fs::create_dir_all(&dir)
            .map_err(|e| format!("tts cache dir {} unusable: {}", dir.display(), e))?;
        Ok(SynthesisCache { dir })
    }

    pub fn path_for(&self, key: &str) -> PathBuf {
        self.dir.join(format!("{}.wav", key))
    }

    /// Cache hit → decoded audio; anything else (absent, unreadable,
    /// corrupt) → None.
    pub fn get(&self, key: &str) -> Option<SynthAudio> {
        let bytes = std::fs::read(self.path_for(key)).ok()?;
        decode_wav(&bytes).ok()
    }

    /// Encodes and stores. Failure (disk full, unwritable dir) is
    /// reported but the CALLER decides to continue — synthesis already
    /// succeeded.
    pub fn put(&self, key: &str, audio: &SynthAudio) -> Result<PathBuf, String> {
        let samples: Vec<u8> = audio
            .samples
            .iter()
            .flat_map(|&s| ((s.clamp(-1.0, 1.0) * 32767.0) as i16).to_le_bytes())
            .collect();
        let wav = hwh_assets::wav::WavData {
            sample_rate: audio.sample_rate,
            channels: 1,
            bits_per_sample: 16,
            samples,
        };
        let path = self.path_for(key);
        if hwh_assets::wav::write(&path, &wav) {
            Ok(path)
        } else {
            Err(format!("tts cache write failed: {}", path.display()))
        }
    }
}

/// `<target>/tts-cache` — cargo's target dir (CARGO_TARGET_DIR honored),
/// so `cargo clean` reclaims it and builds never see stale audio.
pub fn default_cache_dir() -> PathBuf {
    let target = std::env::var_os("CARGO_TARGET_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("target"));
    target.join("tts-cache")
}

/// Any engine + a cache = one VoiceEngine (the layer the bin should
/// wrap around whatever [`resolve_engine`] returns). Cache hits skip the
/// subprocess entirely; misses synthesize then store (store failures
/// keep the fresh audio — the cache is best-effort by law above).
pub struct CachedEngine<E: VoiceEngine> {
    pub engine: E,
    pub cache: SynthesisCache,
}

impl<E: VoiceEngine> VoiceEngine for CachedEngine<E> {
    fn name(&self) -> String {
        format!("cached({})", self.engine.name())
    }

    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        // The state fingerprint rides the key (round 121): a stateful
        // engine's second utterance of the same text is different audio,
        // so it must not hit the first one's cache entry.
        let key = cache_key_with_state(
            &self.engine.name(),
            text,
            voice,
            self.engine.state_fingerprint(),
        );
        if let Some(audio) = self.cache.get(&key) {
            return Ok(audio);
        }
        let audio = self.engine.speak(text, voice)?;
        let _ = self.cache.put(&key, &audio);
        Ok(audio)
    }
}

// ---------------------------------------------------------------------------
// resolve_engine — argv → engine (the API the player bin calls)
// ---------------------------------------------------------------------------

/// Scan the bin's argv for engine-selection flags. The bin (L2's file)
/// calls this and passes the result to `doctrine_line` / the executor —
/// this module NEVER edits the bin.
///
/// Flags (value as next token or `--flag=value`):
///   `--voice-engine auto|sv|say|windows-tts-cli|subprocess|none`
///   `--voice <say-voice-name>`      (SayEngine override; upstream
///                                    windows CLI has no pinning — gap 1)
///   `--tts-cmd <template>`          (existing voice.rs subprocess surface)
///   `--tts-exe <path>`              (WindowsTtsCliEngine binary override)
///
/// Selection law: explicit `--voice-engine` wins; else `--tts-cmd`
/// (today's bin behavior, unchanged); else `Ok(None)` — the bin decides
/// what an absent engine means (ticket 000: the bin's default mode is
/// `sv` wherever a para source exists; `none` stays selectable).
/// `--voice-engine none` forces engineless even with `--tts-cmd`.
/// `auto` = the PORTABLE default (ticket 000: the clone IS the engine —
/// `sv` on every host OS; the platform shells `say` /
/// `windows-tts-cli` stay explicitly selectable). Unknown kind → Err
/// (never silently engineless).
pub fn resolve_engine(args: &[String]) -> Result<Option<Box<dyn VoiceEngine>>, String> {
    fn take_value(
        args: &[String],
        i: &mut usize,
        name: &str,
        inline: Option<&str>,
    ) -> Result<String, String> {
        if let Some(v) = inline {
            return Ok(v.to_string());
        }
        match args.get(*i + 1) {
            Some(v) => {
                *i += 1;
                Ok(v.clone())
            }
            None => Err(format!("{} needs a value", name)),
        }
    }

    let mut engine_flag: Option<String> = None;
    let mut voice_flag: Option<String> = None;
    let mut tts_cmd: Option<String> = None;
    let mut tts_exe: Option<String> = None;

    let mut i = 0usize;
    while i < args.len() {
        let tok = &args[i];
        let (name, inline) = match tok.split_once('=') {
            Some((n, v)) => (n, Some(v)),
            None => (tok.as_str(), None),
        };
        match name {
            "--voice-engine" => engine_flag = Some(take_value(args, &mut i, name, inline)?),
            "--voice" => voice_flag = Some(take_value(args, &mut i, name, inline)?),
            "--tts-cmd" => tts_cmd = Some(take_value(args, &mut i, name, inline)?),
            "--tts-exe" => tts_exe = Some(take_value(args, &mut i, name, inline)?),
            _ => {}
        }
        i += 1;
    }

    let say = |voice_flag: &Option<String>| SayEngine {
        voice_override: voice_flag.clone(),
        ..SayEngine::default()
    };
    let wtts = |tts_exe: &Option<String>| WindowsTtsCliEngine {
        exe_path: tts_exe.clone().unwrap_or_else(|| "windows_tts_cli".to_string()),
    };

    match engine_flag.as_deref() {
        None => Ok(tts_cmd.map(|t| Box::new(SubprocessVoiceEngine::new(t)) as Box<dyn VoiceEngine>)),
        Some("none") => Ok(None),
        Some("sv") => Ok(Some(Box::new(SvVoiceEngine::new()))),
        Some("say") => Ok(Some(Box::new(say(&voice_flag)))),
        Some("windows-tts-cli") => Ok(Some(Box::new(wtts(&tts_exe)))),
        Some("subprocess") => match tts_cmd {
            Some(t) => Ok(Some(Box::new(SubprocessVoiceEngine::new(t)))),
            None => Err("--voice-engine subprocess requires --tts-cmd TEMPLATE".to_string()),
        },
        Some("auto") => Ok(Some(Box::new(SvVoiceEngine::new()))),
        Some(other) => Err(format!(
            "unknown --voice-engine kind {:?} — valid: auto, sv, say, windows-tts-cli, subprocess, none",
            other
        )),
    }
}

// ---------------------------------------------------------------------------
// tests
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;

    // --- sha256: FIPS 180-4 test vectors (ground truth) --------------------

    #[test]
    fn sha256_matches_fips_vectors() {
        assert_eq!(
            sha256_hex(b""),
            "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        );
        assert_eq!(
            sha256_hex(b"abc"),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        );
        // 56-byte message: the two-block padding edge.
        assert_eq!(
            sha256_hex(b"abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq"),
            "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1"
        );
        // 1,000,000 × 'a' would be the million-a vector; a 64-byte input
        // already exercises the multi-block path cheaply:
        let block = vec![b'a'; 64];
        assert_ne!(sha256_hex(&block), sha256_hex(&block[..63]));
    }

    /// THE CROSS-UTTERANCE CARRY (round 121): the 1997 engine carries
    /// .data state INTO the next utterance — measured: utt1 vs utt2 differ
    /// (5.6 % of samples, first at 578) while utt2 == utt3 (0/7227): the
    /// state SETTLES after the first utterance, so the original game's
    /// audio from utterance 2 on carried the settled residue.
    ///
    /// THE PORT'S OWN BEHAVIOUR: `synthesize` builds a FRESH
    /// `CtlRenderer` per speak, so nothing carries — the port's utt2
    /// equals its utt1. This test pins that fact (and dumps both renders
    /// for the comparison against the engine's), because the ORIGINAL
    /// carried: a fidelity question the port must answer deliberately,
    /// not by accident.
    #[test]
    #[ignore = "diagnostic — run with --ignored --nocapture (dumps to /tmp/census)"]
    fn two_utterance_renders() {
        let eng = SvVoiceEngine::default();
        let spec = VoiceSpec { voice: 5, rate: 0, pitch: 0 }; // vt 5 = Male (row 0)
        let a = eng.speak("banana", &spec).expect("utt1");
        let b = eng.speak("banana", &spec).expect("utt2");
        let wa: Vec<i16> = a
            .samples
            .iter()
            .map(|f| (f * 32768.0) as i16)
            .collect();
        let wb: Vec<i16> = b
            .samples
            .iter()
            .map(|f| (f * 32768.0) as i16)
            .collect();
        let m = wa.len().min(wb.len());
        let diffs = (0..m).filter(|&i| wa[i] != wb[i]).count();
        println!(
            "[port] utt1 {} samples, utt2 {} samples, differing {}/{} ({:.1}%)",
            wa.len(),
            wb.len(),
            diffs,
            m,
            100.0 * diffs as f64 / m.max(1) as f64
        );
        std::fs::create_dir_all("/tmp/census").expect("census dir");
        let dump = |name: &str, v: &[i16]| {
            let bytes: Vec<u8> = v.iter().flat_map(|s| s.to_le_bytes()).collect();
            std::fs::write(format!("/tmp/census/{name}"), bytes).expect("dump");
        };
        dump("port_banana.u1", &wa);
        dump("port_banana.u2", &wb);
        assert!(diffs > 0, "the port must now carry the engine's state");
    }

    // --- voice model -------------------------------------------------------

    /// THE VOX RATE OVERRIDE AT THE ADAPTER (round 109): two voiceTypes on
    /// the SAME personality row but different VOX rate words (vt 6
    /// "whispering" 100 % vs vt 9 "teen" 125 %, both sv_PERS_MELLOWMALE
    /// row 6) render 1.25× duration apart on fresh adapters — the voice
    /// object's rate word rides the speak exactly as MAIN16 seg 1130's
    /// unchecked push did. An explicit `rate` wins over the VOX word (the
    /// caller's SVSetRate passthrough).
    #[test]
    fn sv_adapter_applies_the_vox_rate_override() {
        let speak_dur = |vt: u8, rate: i32| {
            let eng = SvVoiceEngine::new();
            let audio = eng
                .speak("Hello there, class.", &VoiceSpec { voice: vt, rate, pitch: 0 })
                .expect("speak");
            audio.samples.len() as f64 / f64::from(audio.sample_rate)
        };
        let natural = speak_dur(6, 0);
        let teen = speak_dur(9, 0);
        // The final-sentence 0x2000-byte pump pad (8192 B = 4096 samples at
        // 11025) does NOT scale with rate; the voiced body does. Compare
        // pad-stripped.
        let pad = 4096.0 / 11025.0;
        assert!(
            ((teen - pad) / (natural - pad) - 1.25).abs() < 0.05,
            "teen 125 % vs whispering 100 % on the same row: {teen:.3}/{natural:.3} pad-stripped = {:.3}",
            (teen - pad) / (natural - pad)
        );
        // explicit rate beats the VOX word: rate 300 halves the duration
        // (sv_synth.cpp's own probe), nothing VOX-shaped about it.
        let fast = speak_dur(6, 300);
        assert!(
            fast < natural * 0.75,
            "explicit rate 300: {fast:.3} vs natural {natural:.3}"
        );
    }

    #[test]
    fn say_voice_table_covers_the_voice_type_surface() {
        let e = SayEngine::default();
        // voiceType 1-10 resolve to distinct table entries.
        let mut seen = std::collections::HashSet::new();
        for v in 1u8..=10 {
            let name = e.voice_name(&VoiceSpec { voice: v, rate: 0, pitch: 0 });
            assert!(seen.insert(name.to_string()), "voiceType {} duplicates", v);
        }
        assert_eq!(seen.len(), 10);
        // Default spec lands on slot 1; out-of-surface bytes clamp, never panic.
        assert_eq!(e.voice_name(&VoiceSpec::default()), "Alex");
        assert_eq!(e.voice_name(&VoiceSpec { voice: 0, rate: 0, pitch: 0 }), "Alex");
        assert_eq!(e.voice_name(&VoiceSpec { voice: 200, rate: 0, pitch: 0 }), "Bad News");
        // Override pins everything.
        let pinned = SayEngine { voice_override: Some("Karen".into()), ..SayEngine::default() };
        assert_eq!(pinned.voice_name(&VoiceSpec::default()), "Karen");
    }

    #[test]
    fn demo_cast_resolves_all_four_characters() {
        for (character, voice) in DEMO_CAST {
            let resolved = say_voice_for_character(character);
            assert_eq!(resolved, Some(voice), "cast member {}", character);
        }
        assert_eq!(say_voice_for_character("Nobody"), None);
        // The four cast voices are four distinct say voices.
        let mut voices: Vec<_> = DEMO_CAST.iter().map(|(_, v)| *v).collect();
        voices.sort_unstable();
        voices.dedup();
        assert_eq!(voices.len(), 4);
    }

    #[test]
    fn say_voice_list_parses_names_with_spaces_parens_and_accents() {
        // Canned lines in the observed `say -v ?` shape (this box, macOS 25.6).
        let canned = "\
Alex                en_US    # Hello! My name is Alex.
Samantha (Enhanced) en_US    # Hello! My name is Samantha.
Amélie              fr_CA    # Bonjour! Je m’appelle Amélie.
Eddy (English (US)) en_US    # Hello! My name is Eddy.
Majed               ar_001   # مرحبًا! اسمي ماجد.
";
        let voices = SayEngine::parse_voice_list(canned);
        let names: Vec<_> = voices.iter().map(|v| (v.name.as_str(), v.language.as_str())).collect();
        assert_eq!(
            names,
            vec![
                ("Alex", "en_US"),
                ("Samantha (Enhanced)", "en_US"),
                ("Amélie", "fr_CA"),
                ("Eddy (English (US))", "en_US"),
                ("Majed", "ar_001"),
            ]
        );
        assert!(SayEngine::parse_voice_list("garbage line").is_empty());
    }

    #[test]
    fn windows_voice_list_parses_modern_section_only() {
        // Canned in the upstream println shape ([VERIFY] main.rs:404-412);
        // legacy "Voice Id:" lines must NOT become records.
        let canned = "\
Text-to-speech for:
hi

All voices found using legacy API (Default voice category registry key):
Default voice: {THE_DEFAULT}
Voice Id: {THE_DEFAULT}

All voices:
Voice: Microsoft David Desktop
\tid: TTS_MS_EN-US_DAVID_11.0
\tLang: en-US

Voice: Microsoft Zira Desktop
\tid: TTS_MS_EN-US_ZIRA_11.0
\tLang: en-US
";
        let voices = WindowsTtsCliEngine::parse_voice_list(canned);
        assert_eq!(voices.len(), 2);
        assert_eq!(voices[0].display_name, "Microsoft David Desktop");
        assert_eq!(voices[0].id, "TTS_MS_EN-US_DAVID_11.0");
        assert_eq!(voices[0].language, "en-US");
        assert_eq!(voices[1].id, "TTS_MS_EN-US_ZIRA_11.0");
    }

    // --- cache -------------------------------------------------------------

    #[test]
    fn cache_key_separates_engine_text_and_voice() {
        let spec = VoiceSpec::default();
        let a = cache_key("say(auto)", "hello", &spec);
        let b = cache_key("say(auto)", "hellp", &spec);
        let c = cache_key("say(Karen)", "hello", &spec);
        let d = cache_key("say(auto)", "hello", &VoiceSpec { voice: 2, rate: 0, pitch: 0 });
        assert_ne!(a, b);
        assert_ne!(a, c);
        assert_ne!(a, d);
        assert_eq!(a, cache_key("say(auto)", "hello", &spec), "deterministic");
        assert_eq!(a.len(), 64);
    }

    #[test]
    fn cache_put_get_round_trips_and_corruption_is_a_miss() {
        let dir = std::env::temp_dir().join(format!("hwh-cache-{}", std::process::id()));
        let cache = SynthesisCache::open(&dir).expect("open");
        let audio = SynthAudio {
            sample_rate: 22_050,
            samples: vec![0.25; 2205],
        };
        let key = cache_key("engine", "text", &VoiceSpec::default());
        let path = cache.put(&key, &audio).expect("put");
        assert!(path.exists());
        let hit = cache.get(&key).expect("hit");
        assert_eq!(hit.sample_rate, 22_050);
        assert_eq!(hit.samples.len(), 2205);
        // i16 quantization: 0.25 encodes to 8191/32768 — within one LSB.
        let lsb = 1.0 / 32768.0;
        assert!(hit.samples.iter().all(|&s| (s - 0.25).abs() <= lsb));
        // Corrupt entry = miss, never an error.
        std::fs::write(&path, b"not audio").unwrap();
        assert!(cache.get(&key).is_none());
        let _ = std::fs::remove_dir_all(&dir);
    }

    // --- WindowsTtsCliEngine protocol (mock binary; upstream is Windows-only)

    /// Writes a fixture WAV + a mock `windows_tts_cli` sh script that
    /// follows the upstream contract: `--write-modern-to-file <base>` →
    /// writes `<base>.wav` ([VERIFY] main.rs:475), honors `--no-legacy`
    /// as an accepted flag, counts invocations so the cache-hit test can
    /// prove the subprocess ran once.
    fn write_wtts_mock(dir: &Path, wav_bytes: &[u8], fail: bool) -> PathBuf {
        let fixture = dir.join("fixture.wav");
        std::fs::write(&fixture, wav_bytes).unwrap();
        let counter = dir.join("runs.log");
        let script = dir.join("mock-wtts-cli.sh");
        let fail_line = if fail { "exit 7\n" } else { "" };
        std::fs::write(
            &script,
            format!(
                "#!/bin/sh\nout=\"\"\nprev=\"\"\nfor a in \"$@\"; do\n  if [ \"$prev\" = \"--write-modern-to-file\" ]; then out=\"$a\"; fi\n  prev=\"$a\"\ndone\necho run >> \"{counter}\"\n{fail_line}cp \"{fixture}\" \"$out.wav\"\n",
                counter = counter.display(),
                fixture = fixture.display(),
                fail_line = fail_line,
            ),
        )
        .unwrap();
        use std::os::unix::fs::PermissionsExt;
        std::fs::set_permissions(&script, std::fs::Permissions::from_mode(0o755)).unwrap();
        script
    }

    fn wtts_runs(counter: &Path) -> usize {
        std::fs::read_to_string(counter).map(|s| s.lines().count()).unwrap_or(0)
    }

    /// Fixed canonical WAV: PCM 16-bit mono 22050 Hz, 2205 samples
    /// (= 3 ticks under the floor law).
    fn wav_2205_samples() -> Vec<u8> {
        let data_len = 2205usize * 2;
        let mut b = Vec::with_capacity(44 + data_len);
        b.extend_from_slice(b"RIFF");
        b.extend_from_slice(&((36 + data_len) as u32).to_le_bytes());
        b.extend_from_slice(b"WAVE");
        b.extend_from_slice(b"fmt ");
        b.extend_from_slice(&16u32.to_le_bytes());
        b.extend_from_slice(&1u16.to_le_bytes()); // PCM
        b.extend_from_slice(&1u16.to_le_bytes()); // mono
        b.extend_from_slice(&22_050u32.to_le_bytes());
        b.extend_from_slice(&44_100u32.to_le_bytes()); // byte rate
        b.extend_from_slice(&2u16.to_le_bytes()); // block align
        b.extend_from_slice(&16u16.to_le_bytes()); // bits
        b.extend_from_slice(b"data");
        b.extend_from_slice(&(data_len as u32).to_le_bytes());
        b.extend(std::iter::repeat_n(0u8, data_len));
        b
    }

    #[cfg(unix)]
    #[test]
    fn windows_tts_cli_protocol_mock_end_to_end() {
        let dir = std::env::temp_dir().join(format!("hwh-wtts-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let script = write_wtts_mock(&dir, &wav_2205_samples(), false);
        let engine = WindowsTtsCliEngine { exe_path: script.display().to_string() };

        let audio = engine
            .speak("Hello cast", &VoiceSpec { voice: 3, rate: 0, pitch: 0 })
            .expect("mock speak");
        assert_eq!(audio.sample_rate, 22_050, "rate carried from the WAV header");
        assert_eq!(audio.samples.len(), 2205);
        assert_eq!(audio.duration_ticks(), 3, "floor(frames × 30 / rate) law");
        assert_eq!(engine.name(), format!("windows_tts_cli({})", script.display()));

        // A failing CLI errors cleanly with rc + stderr, never panics.
        let bad = WindowsTtsCliEngine {
            exe_path: write_wtts_mock(&dir, &wav_2205_samples(), true).display().to_string(),
        };
        let err = bad.speak("x", &VoiceSpec::default()).expect_err("must fail");
        assert!(err.contains("rc 7"), "error carries rc: {}", err);

        let _ = std::fs::remove_dir_all(&dir);
    }

    #[cfg(unix)]
    #[test]
    fn cached_engine_hits_cache_and_skips_the_subprocess() {
        let dir = std::env::temp_dir().join(format!("hwh-wtts-cache-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let script = write_wtts_mock(&dir, &wav_2205_samples(), false);
        let engine = WindowsTtsCliEngine { exe_path: script.display().to_string() };
        let cache = SynthesisCache::open(dir.join("tts-cache")).expect("cache dir");
        let cached = CachedEngine { engine, cache };
        let spec = VoiceSpec::default();

        let first = cached.speak("Line one", &spec).expect("first speak");
        assert_eq!(first.duration_ticks(), 3);
        let second = cached.speak("Line one", &spec).expect("cache hit");
        assert_eq!(second.samples.len(), first.samples.len());
        // Same text+voice → exactly ONE subprocess run despite two speaks.
        assert_eq!(wtts_runs(&dir.join("runs.log")), 1, "cache hit must skip the subprocess");

        // Different text → a real miss → second run.
        let other = cached.speak("Line two", &spec).expect("miss speak");
        assert_eq!(other.duration_ticks(), 3);
        assert_eq!(wtts_runs(&dir.join("runs.log")), 2);

        // Different voice byte → distinct key → third run.
        cached
            .speak("Line one", &VoiceSpec { voice: 2, rate: 0, pitch: 0 })
            .expect("voice-differentiated speak");
        assert_eq!(wtts_runs(&dir.join("runs.log")), 3);

        let _ = std::fs::remove_dir_all(&dir);
    }

    // --- resolve_engine ----------------------------------------------------

    fn args(list: &[&str]) -> Vec<String> {
        list.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn resolve_engine_defaults_to_engineless_and_honors_tts_cmd() {
        // No flags → None (the LUT-replay doctrine run, unchanged).
        assert!(resolve_engine(&args(&[])).unwrap().is_none());
        // Existing surface: --tts-cmd → subprocess engine, unchanged.
        let e = resolve_engine(&args(&["--tts-cmd", "piper {text}"])).unwrap().unwrap();
        assert_eq!(e.name(), "subprocess(piper {text})");
        // Unrelated flags ignored.
        assert!(resolve_engine(&args(&["--census", "--quiet"])).unwrap().is_none());
    }

    #[test]
    fn resolve_engine_matrix() {
        // none forces engineless even with --tts-cmd.
        assert!(resolve_engine(&args(&["--voice-engine", "none", "--tts-cmd", "x {text}"]))
            .unwrap()
            .is_none());
        // say with a --voice override.
        let e = resolve_engine(&args(&["--voice-engine", "say", "--voice", "Karen"]))
            .unwrap()
            .unwrap();
        assert_eq!(e.name(), "say(Karen)");
        // say without override.
        let e = resolve_engine(&args(&["--voice-engine=say"])).unwrap().unwrap();
        assert_eq!(e.name(), "say(auto)");
        // windows-tts-cli with an exe override (--tts-exe).
        let e = resolve_engine(&args(&[
            "--voice-engine", "windows-tts-cli",
            "--tts-exe", "/tmp/wherever/wtts.exe",
        ]))
        .unwrap()
        .unwrap();
        assert_eq!(e.name(), "windows_tts_cli(/tmp/wherever/wtts.exe)");
        // subprocess kind needs its template.
        let err = match resolve_engine(&args(&["--voice-engine", "subprocess"])) {
            Err(e) => e,
            Ok(_) => panic!("subprocess kind without --tts-cmd must fail"),
        };
        assert!(err.contains("--tts-cmd"));
        // Unknown kind is an ERROR, never silent engineless.
        let err = match resolve_engine(&args(&["--voice-engine", "elevenlabs"])) {
            Err(e) => e,
            Ok(_) => panic!("unknown --voice-engine kind must fail"),
        };
        assert!(err.contains("elevenlabs") && err.contains("auto, sv, say"));
        // Missing value errors like the bin's own parser does.
        assert!(resolve_engine(&args(&["--voice-engine"])).is_err());
        // auto = the portable default: the clone (ticket 000), on every OS.
        let e = resolve_engine(&args(&["--voice-engine", "auto"])).unwrap().unwrap();
        assert_eq!(e.name(), "sv");
    }

    #[test]
    fn sv_kind_resolves_and_names_itself_sv() {
        let e = resolve_engine(&args(&["--voice-engine", "sv"])).unwrap().unwrap();
        assert_eq!(e.name(), "sv");
        // The cache key law: the engine name is in the key (ticket 000 —
        // the sv cache never collides with a say cache for the same text).
        let spec = VoiceSpec { voice: 7, rate: 0, pitch: 0 };
        assert_ne!(cache_key("sv", "hello", &spec), cache_key("say(auto)", "hello", &spec));
    }

    // --- the personality law (ticket 000 scope 2, decomp-cited) ----------

    #[test]
    fn sv_adapter_renders_distinct_personalities_per_voice_type() {
        // The demo cast's in-domain voiceTypes → DISTINCT audio.
        let e = SvVoiceEngine::new();
        let a = e
            .speak("Hello, is this Lilly? This is Gary.", &VoiceSpec { voice: 7, rate: 0, pitch: 0 })
            .expect("vt=7 (Crisp Male)");
        let b = e
            .speak("Oh, hi Gary. What's up?", &VoiceSpec { voice: 11, rate: 0, pitch: 0 })
            .expect("vt=11 (Colossus)");
        let c = e
            .speak("Hey man, what's going on?", &VoiceSpec { voice: 5, rate: 0, pitch: 0 })
            .expect("vt=5 (Mellow Female)");
        assert_eq!(a.sample_rate, hwh_tts::sv::DEFAULT_SAMPLE_RATE);
        assert_eq!(b.sample_rate, hwh_tts::sv::DEFAULT_SAMPLE_RATE);
        assert_eq!(c.sample_rate, hwh_tts::sv::DEFAULT_SAMPLE_RATE);
        assert!(!a.samples.is_empty() && !b.samples.is_empty() && !c.samples.is_empty());
        // Distinct voice → distinct synthesis (frames are voice-independent,
        // the DSP rows are not): compare the WHOLE vectors (the DSP leads
        // with silence, so a prefix would compare equal).
        assert_ne!(a.samples, b.samples, "vt=7 vs vt=11 must differ");
        assert_ne!(b.samples, c.samples, "vt=11 vs vt=5 must differ");
        assert_ne!(a.samples, c.samples, "vt=7 vs vt=5 must differ");
    }

    #[test]
    fn sv_personality_row_state_machine_matches_the_decomp_law() {
        // Fresh engine → open default row 0 (Male). THE VOX LAW (commit
        // e9e27c9e — `hwh_tts::voice::vox_personality`): the voiceType
        // indexes the MAIN.RF VOX table (MAIN16 seg 49), NEVER verbatim,
        // so EVERY shipped vt 1..=26 resolves in-domain; out of the VOX
        // domain (0, >26) the engine RETAINS (svtts.dll 1:ce1a — the
        // failed selection never copies). WAVE-2 reconciliation: this
        // test still asserted the pre-VOX verbatim law (vt=2 → row 2);
        // the committed map makes vt=2 → VOX_PERSONALITY[1] = row 1.
        let e = SvVoiceEngine::new();
        assert_eq!(e.personality(), 0);
        assert_eq!(e.personality_name(), "Male");
        e.speak("a", &VoiceSpec { voice: 2, rate: 0, pitch: 0 }).expect("vt=2");
        assert_eq!(e.personality(), 1, "vt=2 → VOX_PERSONALITY[1] = row 1");
        assert_eq!(e.personality_name(), "Female");
        // One law: the shared state machine — the VOX map resolves every
        // shipped vt (the map doc's own examples: vt21→Female,
        // vt22→Large Male, vt24→The Fly; vt26 → Munchkin).
        assert_eq!(personality_after(2, 0), 1);
        assert_eq!(personality_after(21, 0), 1);
        assert_eq!(personality_after(22, 0), 2);
        assert_eq!(personality_after(24, 0), 8);
        assert_eq!(personality_after(26, 1), 14, "vt=26 → VOX row 14");
        assert_eq!(personality_row_name(14), "Munchkin");
        // Out of the VOX domain: the row RETAINS.
        assert_eq!(personality_after(0, 5), 5);
        assert_eq!(personality_after(27, 5), 5);
        assert_eq!(personality_row_name(19), "Choir Boy");
        assert_eq!(personality_row_name(0), "Male");
    }

    // --- real say (this box) — run with:
    //     cargo test -p hwh-app --lib voice::voice_engines -- --ignored --nocapture

    /// [VERIFY] Real synthesis smoke: /usr/bin/say, Alex, LEI16@22050.
    /// Asserts the WAV decodes through the seam at the true rate and
    /// carries a non-silent signal + sane duration.
    #[test]
    #[ignore = "real /usr/bin/say synthesis; run with --ignored"]
    fn say_smoke_real_synthesis() {
        let engine = SayEngine::default();
        let audio = engine
            .speak(
                "The quick brown fox jumps over the lazy dog.",
                &VoiceSpec { voice: 1, rate: 0, pitch: 0 },
            )
            .expect("real say synthesis");
        assert_eq!(audio.sample_rate, 22_050);
        assert!(audio.duration_ticks() > 30, "over a second of speech");
        let peak = audio.samples.iter().fold(0.0f32, |m, &s| m.max(s.abs()));
        assert!(peak > 0.01, "non-silent output (peak {})", peak);
        println!(
            "say smoke: {} samples @ {} Hz → {} ticks, peak {}",
            audio.samples.len(),
            audio.sample_rate,
            audio.duration_ticks(),
            peak
        );
    }

    /// [VERIFY] Real voice inventory: `say -v ?` parses into the full
    /// list (195 lines on this box) including the cast voices.
    #[test]
    #[ignore = "real /usr/bin/say -v ?; run with --ignored"]
    fn say_smoke_real_voice_list() {
        let voices = SayEngine::default().list_voices().expect("say -v ?");
        assert!(voices.len() > 100, "this box carries ~195 voices, got {}", voices.len());
        for (_, want) in DEMO_CAST {
            assert!(
                voices.iter().any(|v| v.name == want),
                "cast voice {} missing from real inventory",
                want
            );
        }
        println!("say voice list: {} voices parsed", voices.len());
    }

    /// [VERIFY] Real cache hit: first speak goes through real `say`, the
    /// second is served from the cache even with the say binary
    /// UNREACHABLE — the strongest possible proof the subprocess was
    /// skipped (with a mock this is a counter; here the dead path would
    /// spawn-fail if the cache missed).
    #[test]
    #[ignore = "real /usr/bin/say synthesis; run with --ignored"]
    fn say_smoke_cache_hit_skips_say() {
        let dir = std::env::temp_dir().join(format!("hwh-say-cache-smoke-{}", std::process::id()));
        let cache = SynthesisCache::open(dir.join("tts-cache")).expect("cache dir");
        let spec = VoiceSpec::default();
        let line = "Cache me if you can.";

        let live = CachedEngine { engine: SayEngine::default(), cache: cache.clone() };
        let first = live.speak(line, &spec).expect("live say synthesis");
        let entries = std::fs::read_dir(&cache.dir).expect("cache dir listing").count();
        assert_eq!(entries, 1, "exactly one cache entry after one speak");

        let dead = CachedEngine {
            engine: SayEngine { say_path: "/nonexistent/say".into(), ..SayEngine::default() },
            cache,
        };
        let second = dead.speak(line, &spec).expect("cache hit despite dead say path");
        assert_eq!(second.sample_rate, first.sample_rate);
        assert_eq!(second.samples.len(), first.samples.len());
        println!(
            "say cache hit: {} samples @ {} Hz served with say unreachable",
            second.samples.len(),
            second.sample_rate
        );
        let _ = std::fs::remove_dir_all(&dir);
    }
}
