// Caption-duration validation: the user recording's timed captions vs the
// port's SVTTS duration law (SynthAudio::duration_ticks, 30 ticks/s).
// Punctuation is stripped the way the speak pipeline feeds the phonemizer.
fn speak_text(s: &str) -> String {
    s.chars()
        .filter(|c| c.is_alphanumeric() || *c == ' ' || *c == '\'')
        .collect()
}

fn main() {
    let eng = hwh_tts::sv::SvEngine::new();
    let obs = [
        ("Hello!", 1.10f64),
        ("Why hello there.", 1.50),
        ("Mama mia!", 1.40),
        ("Maybe if I used an acoustic guitar instead of my boogie board at work,", 6.53),
    ];
    for (text, real_s) in obs {
        let clean = speak_text(text);
        match eng.speech_duration_ticks(&clean) {
            Ok(ticks) => {
                let port_s = ticks as f64 / 30.0;
                println!(
                    "{text:48} ticks={ticks:4} port={port_s:5.2}s real={real_s:5.2}s diff={:+.2}s",
                    port_s - real_s
                );
            }
            Err(e) => println!("{text}: ERR {e}"),
        }
    }
}
