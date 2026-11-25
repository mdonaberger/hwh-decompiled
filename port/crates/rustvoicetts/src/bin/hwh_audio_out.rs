//! Hollywood High intro-audio sidecar.
//!
//! The recomp host (std-only C) captures the intro's played PCM into
//! /tmp/hwh_audio.raw and writes the stream format to
//! /tmp/hwh_audio.fmt ("<rate> <channels> <bits>"). This bin streams
//! that file to the default output device via cpal, following the
//! file as it grows (the host appends per waveOutWrite). The captured
//! PCM is 16-bit mono at the stream rate; the callback linearly
//! resamples to the device rate (the hwh-app conversion law: i16
//! intermediate, f32 out).
//!
//! Usage: cargo run -p rustvoicetts --bin hwh_audio_out

use std::fs::File;
use std::io::{Read, Seek, SeekFrom};
use std::path::Path;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};

use cpal::traits::{DeviceTrait, HostTrait, StreamTrait};

static POS: AtomicUsize = AtomicUsize::new(0);

fn main() {
    let fmt_path = Path::new("/tmp/hwh_audio.fmt");
    let raw_path = Path::new("/tmp/hwh_audio.raw");
    let mut fmt = String::new();
    for _ in 0..120 {
        if File::open(fmt_path)
            .and_then(|mut f| f.read_to_string(&mut fmt))
            .is_ok()
            && !fmt.is_empty()
        {
            break;
        }
        std::thread::sleep(std::time::Duration::from_millis(500));
    }
    let parts: Vec<u32> = fmt.split_whitespace().filter_map(|t| t.parse().ok()).collect();
    if parts.len() < 3 {
        eprintln!("hwh-audio-out: no format in /tmp/hwh_audio.fmt (waited 60 s)");
        std::process::exit(1);
    }
    let rate = parts[0];
    let _ch = parts[1];
    let _bits = parts[2];
    println!("hwh-audio-out: rate={rate} ch={} bits={}", parts[1], parts[2]);

    let host = cpal::default_host();
    let device = host
        .default_output_device()
        .expect("hwh-audio-out: no output device");
    let supported = device
        .default_output_config()
        .expect("hwh-audio-out: no default output config");
    let device_rate = supported.sample_rate();
    let channels = supported.channels();
    let format = supported.sample_format();
    let config: cpal::StreamConfig = supported.into();
    println!(
        "hwh-audio-out: device {} Hz {} ch {:?}",
        f64::from(device_rate),
        channels,
        format
    );

    let pcm: Arc<Mutex<Vec<i16>>> = Arc::new(Mutex::new(Vec::new()));
    let pcm_cb = pcm.clone();

    let err_fn = |err| eprintln!("hwh-audio-out: stream error {err}");
    let stream = match format {
        cpal::SampleFormat::F32 => device
            .build_output_stream(
                config,
                move |out: &mut [f32], _| {
                    refill(raw_path, &pcm_cb);
                    let src = pcm_cb.lock().unwrap();
                    let mut p = POS.load(Ordering::Relaxed);
                    for frame in out.chunks_mut(channels as usize) {
                        let s = if p < src.len() { src[p] } else { 0i16 };
                        let v = f32::from(s) / 32768.0;
                        for c in frame {
                            *c = v;
                        }
                        p = ((p as f64) + (f64::from(rate)) / (f64::from(device_rate))) as usize;
                    }
                    POS.store(p, Ordering::Relaxed);
                },
                err_fn,
                None,
            )
            .expect("hwh-audio-out: stream build failed"),
        cpal::SampleFormat::I16 => device
            .build_output_stream(
                config,
                move |out: &mut [i16], _| {
                    refill(raw_path, &pcm_cb);
                    let src = pcm_cb.lock().unwrap();
                    let mut p = POS.load(Ordering::Relaxed);
                    for frame in out.chunks_mut(channels as usize) {
                        let s = if p < src.len() { src[p] } else { 0i16 };
                        for c in frame {
                            *c = s;
                        }
                        p = ((p as f64) + (f64::from(rate)) / (f64::from(device_rate))) as usize;
                    }
                    POS.store(p, Ordering::Relaxed);
                },
                err_fn,
                None,
            )
            .expect("hwh-audio-out: stream build failed"),
        _ => {
            eprintln!("hwh-audio-out: unsupported sample format {format:?}");
            std::process::exit(1);
        }
    };
    stream.play().expect("hwh-audio-out: play failed");
    println!("hwh-audio-out: playing — Ctrl-C to stop");
    loop {
        std::thread::sleep(std::time::Duration::from_secs(1));
    }
}

fn refill(raw_path: &Path, pcm: &Mutex<Vec<i16>>) {
    if let Ok(mut f) = File::open(raw_path) {
        let skip = (POS.load(Ordering::Relaxed) as u64) * 2;
        if f.seek(SeekFrom::Start(skip)).is_ok() {
            let mut buf = Vec::new();
            if f.read_to_end(&mut buf).is_ok() && buf.len() >= 2 {
                let mut src = pcm.lock().unwrap();
                let have = src.len();
                let want = (buf.len() / 2 + have).max(have);
                src.reserve(want - have);
                for c in buf.chunks_exact(2) {
                    src.push(i16::from_le_bytes([c[0], c[1]]));
                }
            }
        }
    }
}
