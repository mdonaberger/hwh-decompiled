// law: THE CPAL OUTPUT (ticket 002 scope 1) — the ONLY module in the
// workspace that touches cpal (dep policy: cpal is confined to hwh-app's
// Cargo.toml, and to this file's `use`s). It streams a RENDERED Mixdown
// buffer (mix.rs) to the device — never a second mixer — so the live path
// and the evidence video's audio track are the same samples by construction.
//
// Conversion law (identical to the mixdown's): the master buffer
// (22050 Hz mono i16) is resampled to the DEVICE rate by the same integer
// linear law (mix::resample_lin), converted i16 → f32 ÷ 32768, then handed
// to cpal's Sample conversion (dasp from_sample — the correct offset law
// for u16, scaling for i16/f32) and duplicated to the device's channel
// count (mono corpus; a stereo corpus would be noted as a corpus change).
//
// Failure law: no device / no config / stream build failure returns
// `Err(String)` with the cpal error verbatim — the bin exits rc ≠ 0 with
// that message. NEVER a panic, NEVER a silent fallback to silence.

use crate::mix::{resample_lin, wav_samples_i16, MASTER_RATE};
use cpal::traits::{DeviceTrait, HostTrait, StreamTrait};
use cpal::{Sample, SizedSample};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};

/// One enumerable output device.
#[derive(Debug, Clone)]
pub struct DeviceInfo {
    pub index: usize,
    pub name: String,
    pub is_default: bool,
    /// Default output config, when the device exposes one: "22050 Hz, 2 ch, F32".
    pub default_config: Option<String>,
}

/// Enumerate output devices of the default host (`--list-devices`).
pub fn list_output_devices() -> Result<Vec<DeviceInfo>, String> {
    let host = cpal::default_host();
    let default = host.default_output_device();
    let devices = host
        .output_devices()
        .map_err(|e| format!("cpal cannot enumerate output devices: {}", e))?;
    let mut out = Vec::new();
    for (index, device) in devices.enumerate() {
        let name = device.to_string();
        let is_default = default.as_ref().map(|d| *d == device).unwrap_or(false);
        let default_config = device.default_output_config().ok().map(|c| {
            format!("{} Hz, {} ch, {:?}", c.sample_rate(), c.channels(), c.sample_format())
        });
        out.push(DeviceInfo { index, name, is_default, default_config });
    }
    if out.is_empty() {
        return Err("cpal found NO output devices on the default host".to_string());
    }
    Ok(out)
}

/// A completed play-through's evidence.
#[derive(Debug, Clone)]
pub struct PlayReport {
    pub device: String,
    pub device_rate: u32,
    pub device_channels: u16,
    pub sample_format: String,
    /// Seconds of audio actually submitted (the buffer length at device rate).
    pub buffer_seconds: f64,
    pub callback_errors: u64,
}

fn build_stream<T: SizedSample + cpal::FromSample<f32>>(
    device: &cpal::Device,
    config: cpal::StreamConfig,
    channels: u16,
    mono: Arc<Vec<f32>>,
    cursor: Arc<Mutex<usize>>,
    errors: Arc<AtomicU64>,
) -> Result<cpal::Stream, String> {
    device
        .build_output_stream(
            config,
            move |out: &mut [T], _: &cpal::OutputCallbackInfo| {
                let mut c = cursor.lock().unwrap();
                for frame in out.chunks_mut(channels as usize) {
                    if *c < mono.len() {
                        let v: T = Sample::from_sample(mono[*c]);
                        for slot in frame.iter_mut() {
                            *slot = v;
                        }
                        *c += 1;
                    } else {
                        for slot in frame.iter_mut() {
                            *slot = T::EQUILIBRIUM;
                        }
                    }
                }
            },
            move |err| {
                errors.fetch_add(1, Ordering::Relaxed);
                eprintln!("cpal stream error: {}", err);
            },
            None,
        )
        .map_err(|e| format!("cpal: build_output_stream failed: {}", e))
}

/// Stream `wav` (the mixdown: 22050 Hz mono 16-bit) to an output device in
/// real time. `device_index`: None = the host default. Blocks until the
/// buffer has played (buffer duration + a 250 ms hardware tail).
pub fn play_mixdown(
    wav: &hwh_assets::wav::WavData,
    device_index: Option<usize>,
) -> Result<PlayReport, String> {
    if wav.sample_rate != MASTER_RATE {
        return Err(format!(
            "play_mixdown expects the {} Hz master, got {} Hz",
            MASTER_RATE, wav.sample_rate
        ));
    }
    let host = cpal::default_host();
    let device = match device_index {
        None => host
            .default_output_device()
            .ok_or_else(|| "cpal: no default output device on this host".to_string())?,
        Some(idx) => {
            let mut devices = host
                .output_devices()
                .map_err(|e| format!("cpal cannot enumerate output devices: {}", e))?;
            devices
                .nth(idx)
                .ok_or_else(|| format!("cpal: no output device #{}", idx))?
        }
    };
    let name = device.to_string();
    let supported = device
        .default_output_config()
        .map_err(|e| format!("cpal: device {} has no default output config: {}", name, e))?;
    let device_rate = supported.sample_rate();
    let channels = supported.channels();
    let format = supported.sample_format();
    let config: cpal::StreamConfig = supported.into();

    // Master → device rate (the SAME integer law as the mixdown), then
    // i16 → f32 (the neutral intermediate cpal converts from).
    let mono_i16 = wav_samples_i16(wav);
    let at_rate = resample_lin(&mono_i16, MASTER_RATE, device_rate);
    let mono: Arc<Vec<f32>> = Arc::new(at_rate.iter().map(|&s| s as f32 / 32768.0).collect());
    let buffer_seconds = mono.len() as f64 / device_rate as f64;

    let cursor = Arc::new(Mutex::new(0usize));
    let errors = Arc::new(AtomicU64::new(0));

    let stream = match format {
        cpal::SampleFormat::I8 => build_stream::<i8>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::I16 => build_stream::<i16>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::I32 => build_stream::<i32>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::I64 => build_stream::<i64>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::U8 => build_stream::<u8>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::U16 => build_stream::<u16>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::U32 => build_stream::<u32>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::U64 => build_stream::<u64>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::F32 => build_stream::<f32>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        cpal::SampleFormat::F64 => build_stream::<f64>(&device, config, channels, Arc::clone(&mono), Arc::clone(&cursor), Arc::clone(&errors))?,
        other => {
            return Err(format!(
                "cpal: device sample format {:?} unsupported by the playback law",
                other
            ))
        }
    };
    stream
        .play()
        .map_err(|e| format!("cpal: stream.play failed: {}", e))?;

    let total = mono.len() as u64;
    let mut played = 0u64;
    while played < total {
        std::thread::sleep(std::time::Duration::from_millis(50));
        played = (*cursor.lock().unwrap()) as u64;
    }
    // Hardware tail: let the device drain its own buffer before dropping.
    std::thread::sleep(std::time::Duration::from_millis(250));
    drop(stream);

    Ok(PlayReport {
        device: name,
        device_rate,
        device_channels: channels,
        sample_format: format!("{:?}", format),
        buffer_seconds,
        callback_errors: errors.load(Ordering::Relaxed),
    })
}
