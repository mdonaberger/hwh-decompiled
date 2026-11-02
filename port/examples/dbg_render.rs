// temp: render hello and print path magnitudes
fn main() {
    let eng = hwh_tts::sv::SvEngine::new();
    let a = hwh_tts::sv::VoiceEngine::speak(&eng, "hello", &Default::default()).unwrap();
    let peak = a.samples.iter().fold(0.0f32, |m, v| m.max(v.abs()));
    let rms = (a.samples.iter().map(|v| v*v).sum::<f32>() / a.samples.len() as f32).sqrt();
    println!("peak {peak} rms {rms} n {}", a.samples.len());
}
