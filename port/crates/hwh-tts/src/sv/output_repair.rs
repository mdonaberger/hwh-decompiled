//! The output repair — the sidecar's answer to the engine's output wrap.
//!
//! The engine's output stage emits `(mix << 3) & 0xffff` (SVctl32
//! 0x1c0068bf): the 16-bit mix doubled three times, keeping the low word.
//! Hollywood High's own Win16 personality rows drive six of its voices
//! (Child, Mellow Male, Crisp Male, Robotoid, Colossus, Choir Boy) past
//! that word — the real engine, run with the game's table, pops the same
//! way (tests/peak_census_gate.rs pins the port to it, wraps and all).
//! The pop is the wrap: the true signal, `8 * mix`, crosses full scale and
//! comes back at the other end.
//!
//! The engine itself stays engine-true. This module is the sidecar's
//! output stage: it takes the renderer's `mix` — intact, before the shift
//! — rebuilds the true signal and passes it through a limiter. Below the
//! ceiling nothing changes, sample for sample; above it the gain comes down
//! smoothly, with look-ahead so that no peak is cut rather than compressed.
//! The result has no wraps and the voice keeps its own dynamics.
//!
//! The ceiling is half of full scale (−6 dBFS peak): the engine's voices
//! that never wrap peak at a quarter to three fifths of full scale, so a
//! repaired voice lands among them.

/// The engine's output shift.
const SHIFT: f32 = 8.0;
/// The ceiling, as a fraction of full scale.
const CEILING: f32 = 0.5;
/// Look-ahead and look-behind, in samples: the gain is already down when
/// the peak arrives.
const WINDOW: usize = 48;
/// The release time constant, in samples at 11025 Hz (about 80 ms).
const RELEASE: f32 = 882.0;

/// Repair one utterance from the renderer's mix words.
pub fn repair(mix: &[i16]) -> Vec<i16> {
    let n = mix.len();
    if n == 0 {
        return Vec::new();
    }
    let true_sig: Vec<f32> = mix.iter().map(|&m| SHIFT * f32::from(m)).collect();

    // The gain each sample needs on its own to sit under the ceiling.
    let need: Vec<f32> = true_sig
        .iter()
        .map(|&x| {
            let a = x.abs();
            if a > CEILING * 32768.0 { CEILING * 32768.0 / a } else { 1.0 }
        })
        .collect();

    // Look-ahead: each sample gets the smallest need in its window, so the
    // gain is down before the peak and comes back only after it.
    let held: Vec<f32> = (0..n)
        .map(|t| {
            let lo = t.saturating_sub(WINDOW);
            let hi = (t + WINDOW + 1).min(n);
            need[lo..hi].iter().copied().fold(1.0, f32::min)
        })
        .collect();

    // Attack at once, release smoothly.
    let step = 1.0 - (-1.0 / RELEASE).exp();
    let mut g = 1.0f32;
    true_sig
        .iter()
        .zip(held)
        .map(|(&x, want)| {
            g = if want < g { want } else { g + (1.0 - g) * step };
            (x * g).clamp(-32768.0, 32767.0) as i16
        })
        .collect()
}
