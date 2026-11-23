//! svtts-proto — the protocol-honest demo engine for the SVTTS surface.
//!
//! It implements `hwh_tts::protocol` end-to-end with a trivial built-in
//! source: SILENCE OF COMPUTED LENGTH. That is honest on purpose — it
//! proves the protocol, the duration law, and the WAV contract; it does
//! NOT prove the voice (the SVTTS voice law is golden-only data,
//! PLAN.md:233-238). Any real engine (a Win16 DLL clone via an emulator,
//! the Lej77 windows-text-to-speech CLI, macOS `say`) slots in by
//! implementing the same three request lines + framed response.
//!
//! Modes:
//! - (default)      serve requests on stdin until EOF (session protocol)
//! - `--self-check` round-trip the whole contract in-process; rc 0 = green
//! - `--exports`    print the binary-truth export table (surface.rs)

use std::io::{BufRead, Write};

use hwh_tts::duration::frames_to_ticks;
use hwh_tts::protocol::{
    cache_key, decode_response, encode_request, response_is_consistent, validate_wav, Request,
};
use hwh_tts::surface::{GAME_RESOLVE_ORDER, SVTTS_EXPORTS, SVTRAN_EXPORTS};

/// The demo sample rate (the port's mono family).
const RATE: u32 = 22_050;

/// THE DEMO DURATION MODEL — SYNTHETIC, DOCUMENTED, NOT THE SVTTS VOICE
/// LAW: 400 ms base + 90 ms per character, clamped to ≥1 tick. It exists
/// only so a request's text maps to a stable, inspectable length.
fn demo_duration_ticks(text: &str) -> u32 {
    let ms = 400 + 90 * text.chars().count() as u64;
    let frames = (ms * RATE as u64 / 1000) as u32;
    frames_to_ticks(frames, RATE).max(1)
}

/// Canonical PCM WAV: mono 16-bit LE, `frames` silent samples.
fn silence_wav(frames: u32) -> Vec<u8> {
    let data_len = frames * 2;
    let mut v = Vec::with_capacity(44 + data_len as usize);
    v.extend_from_slice(b"RIFF");
    v.extend_from_slice(&(36 + data_len).to_le_bytes());
    v.extend_from_slice(b"WAVEfmt ");
    v.extend_from_slice(&16u32.to_le_bytes());
    v.extend_from_slice(&1u16.to_le_bytes());
    v.extend_from_slice(&1u16.to_le_bytes());
    v.extend_from_slice(&RATE.to_le_bytes());
    v.extend_from_slice(&(RATE * 2).to_le_bytes());
    v.extend_from_slice(&2u16.to_le_bytes());
    v.extend_from_slice(&16u16.to_le_bytes());
    v.extend_from_slice(b"data");
    v.extend_from_slice(&data_len.to_le_bytes());
    v.resize(44 + data_len as usize, 0);
    v
}

/// The engine half of the protocol: request bytes → response bytes.
/// Same function the serve loop and --self-check exercise.
fn handle_request(bytes: &[u8]) -> Result<Vec<u8>, String> {
    let lines: Vec<&[u8]> = bytes.split(|&b| b == b'\n').collect();
    if lines.len() < 3 || lines[2].is_empty() {
        return Err("protocol: need voice=/vt=/text= lines".into());
    }
    let field = |i: usize, name: &str| -> Result<String, String> {
        std::str::from_utf8(lines[i])
            .map_err(|e| format!("protocol: bad utf-8 in {name}: {e}"))?
            .strip_prefix(name)
            .map(|s| s.to_owned())
            .ok_or_else(|| format!("protocol: expected {name} line"))
    };
    let r = Request {
        voice: field(0, "voice=")?,
        vt: field(1, "vt=")?.parse().map_err(|_| "protocol: bad vt")?,
        text: field(2, "text=")?,
    };
    let ticks = demo_duration_ticks(&r.text);
    let frames = ticks * RATE / 30;
    let wav = silence_wav(frames);
    let mut out = format!("duration_ticks={ticks}\nwav_len={}\n", wav.len()).into_bytes();
    out.extend_from_slice(&wav);
    Ok(out)
}

fn self_check() -> Result<(), String> {
    println!("svtts-proto --self-check");

    // 1. Request codec: the exact three-line form.
    let r = Request { voice: "Male".into(), vt: 2, text: "Hi, I'm Gary.".into() };
    let bytes = encode_request(&r)?;
    assert_eq!(bytes, b"voice=Male\nvt=2\ntext=Hi, I'm Gary.\n");
    println!("PASS request encode ({} B, three protocol lines)", bytes.len());

    // 2. Engine round-trip: encode → handle → decode → payload validate.
    let out = handle_request(&bytes)?;
    let (resp, used) = decode_response(&out)?;
    assert_eq!(used, out.len(), "self-check consumes the whole response");
    let rate = validate_wav(&resp.wav)?;
    println!(
        "PASS response decode ({} ticks, {} B wav, {} Hz)",
        resp.duration_ticks,
        resp.wav.len(),
        rate
    );

    // 3. The consistency law: the WAV must prove the reported duration.
    response_is_consistent(&resp)?;
    println!(
        "PASS duration law (duration_ticks={} == floor(frames×30/rate))",
        resp.duration_ticks
    );

    // 4. The cache-key law: stable, text|voice scoped.
    let k1 = cache_key(&r.text, &r.voice);
    let k2 = cache_key(&r.text, &r.voice);
    assert_eq!(k1, k2);
    assert_eq!(k1.len(), 64);
    println!("PASS cache key ({k1})");

    // 5. The surface is grounded: every game name binds an export row.
    let mut bound = 0;
    for &(name, arg) in GAME_RESOLVE_ORDER.iter() {
        let row = SVTTS_EXPORTS
            .iter()
            .chain(SVTRAN_EXPORTS.iter())
            .find(|x| x.name_game == Some(name))
            .ok_or_else(|| format!("game name {name} binds no export row"))?;
        assert_eq!(row.arg_bytes_game, Some(arg));
        bound += 1;
    }
    println!(
        "PASS surface binding ({}/{} game names → ordinals; svtts={} svtran={} exports)",
        bound,
        GAME_RESOLVE_ORDER.len(),
        SVTTS_EXPORTS.len(),
        SVTRAN_EXPORTS.len()
    );

    println!("SELF-CHECK OK");
    Ok(())
}

fn print_exports() {
    println!("== svtts.dll (30 ordinals; entries as seg:off in the root copy)");
    for x in SVTTS_EXPORTS {
        println!(
            "  {:2}  {:20} {:9} root(retf)={:?} game={:?}/@{:?}  {:?}",
            x.ordinal,
            x.name,
            x.entry,
            x.arg_bytes_root,
            x.name_game,
            x.arg_bytes_game,
            x.ground
        );
    }
    println!("== svtran.dll (5 ordinals)");
    for x in SVTRAN_EXPORTS {
        println!(
            "  {:2}  {:20} {:9} root(retf)={:?} game={:?}/@{:?}  {:?}",
            x.ordinal,
            x.name,
            x.entry,
            x.arg_bytes_root,
            x.name_game,
            x.arg_bytes_game,
            x.ground
        );
    }
    println!("== HH16 resolve order (17 names, seg 1150 @0x740de)");
    for (i, (name, arg)) in GAME_RESOLVE_ORDER.iter().enumerate() {
        println!("  slot {:2}  0x{:04x}+{:2}  {} (@{})", i, 0x8dc0 + 4 * i as u16, 4 * i, name, arg);
    }
}

fn serve() -> Result<(), String> {
    let stdin = std::io::stdin();
    let mut out = std::io::stdout();
    let mut pending: Vec<u8> = Vec::new();
    let mut count = 0usize;
    for line in stdin.lock().split(b'\n') {
        let line = line.map_err(|e| format!("stdin: {e}"))?;
        pending.extend_from_slice(&line);
        pending.push(b'\n');
        // A request ends at its text= line — the third protocol line.
        if pending.split(|&b| b == b'\n').count() >= 4 {
            let resp = handle_request(&pending)?;
            out.write_all(&resp)
                .map_err(|e| format!("stdout: {e}"))?;
            out.flush().map_err(|e| format!("stdout: {e}"))?;
            pending.clear();
            count += 1;
        }
    }
    eprintln!("svtts-proto: served {count} request(s)");
    Ok(())
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let result = match args.get(1).map(String::as_str) {
        Some("--self-check") => self_check(),
        Some("--exports") => {
            print_exports();
            Ok(())
        }
        Some(flag) => Err(format!("unknown flag {flag}; use --self-check, --exports, or no args (serve)")),
        None => serve(),
    };
    if let Err(e) = result {
        eprintln!("svtts-proto: {e}");
        std::process::exit(1);
    }
}
