//! svtts-proto — the protocol-honest demo engine for the SVTTS surface.
//!
//! It implements `hwh_tts::protocol` end-to-end with a trivial built-in
//! source: SILENCE OF COMPUTED LENGTH. That is honest on purpose — it
//! proves the protocol, the duration law, and the WAV contract; it does
//! NOT prove the voice. The real engine behind the same protocol is the
//! `sv-session` binary (`sv::engine`); this one stays as the contract's
//! executable check.
//!
//! Modes:
//! - (default)      serve requests on stdin until EOF (session protocol)
//! - `--self-check` round-trip the whole contract in-process; rc 0 = green
//! - `--exports`    print the binary-truth export table (surface.rs)

use std::io::{BufRead, Write};

use hwh_tts::duration::frames_to_ticks;
use hwh_tts::protocol::{
    cache_key, canonical_wav, decode_request, decode_response, encode_request, encode_response,
    response_is_consistent, validate_wav, Notification, NARRATE_FLAGS_HH16, Request, Response,
    SvParams,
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

/// The engine half of the protocol: request bytes → response bytes.
/// Same function the serve loop and --self-check exercise.
fn handle_request(bytes: &[u8]) -> Result<Vec<u8>, String> {
    let r = decode_request(bytes)?;
    let ticks = demo_duration_ticks(&r.text);
    let frames = ticks as u64 * u64::from(RATE) / 30;
    let wav = canonical_wav(&vec![0i16; usize::try_from(frames).unwrap_or(usize::MAX)], RATE);
    Ok(encode_response(&Response { duration_ticks: ticks, wav, sync: Vec::<Notification>::new() }))
}

fn self_check() -> Result<(), String> {
    println!("svtts-proto --self-check");

    // 1. Request codec: voice, vt, narrate, text.
    let r = Request {
        voice: "Male".into(),
        vt: 2,
        text: "Hi, I'm Gary.".into(),
        sv: SvParams::default(),
        narrate: NARRATE_FLAGS_HH16,
        lut: None,
    };
    let bytes = encode_request(&r)?;
    assert_eq!(bytes, b"voice=Male\nvt=2\nnarrate=8\ntext=Hi, I'm Gary.\n");
    println!("PASS request encode ({} B, four protocol lines)", bytes.len());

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
        assert_eq!(row.arg_bytes_root, row.arg_bytes_game, "{name}: the root DLL pops what HH16 pushes");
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
            "  {:2}  {:20} {:9} root(retf)={:?} game={:?} pushes={:?}  {:?}",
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
            "  {:2}  {:20} {:9} root(retf)={:?} game={:?} pushes={:?}  {:?}",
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
        println!("  slot {:2}  0x{:04x}+{:2}  {} (pushes {} B)", i, 0x8dc0 + 4 * i as u16, 4 * i, name, arg);
    }
}

/// Serve until EOF. A request is complete when a `text=` line has arrived.
fn serve() -> Result<(), String> {
    let stdin = std::io::stdin();
    let mut out = std::io::stdout();
    let mut pending: Vec<u8> = Vec::new();
    let mut count = 0usize;
    let mut line = Vec::new();
    loop {
        line.clear();
        let n = stdin
            .lock()
            .read_until(b'\n', &mut line)
            .map_err(|e| format!("stdin: {e}"))?;
        if n == 0 {
            break;
        }
        let is_text = line.strip_prefix(b"text=").is_some();
        pending.extend_from_slice(&line);
        if is_text {
            let resp = handle_request(&pending)?;
            out.write_all(&resp).map_err(|e| format!("stdout: {e}"))?;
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
