//! hwh-app library surface (ticket 002): the audio subsystem lives here so
//! both the offline mixdown and the cpal live stream consume THE SAME event
//! schedule and THE SAME renderer — video audio == live audio by
//! construction.
//!
//! Modules:
//! * [`mix`]      — the offline mixdown (pure integer sample math, cpal-free):
//!                  census, class split (soundtrack=engine rate law /
//!                  one-shot=file law), linear resample, placement, mixing,
//!                  onset verification.
//! * [`voice`]    — the TTS engine seam (PLAN.md Phase 3): trait +
//!                  subprocess protocol + absent-DLL doctrine. No engine
//!                  ships; std only.
//! * [`playback`] — the ONLY cpal-touching module: device enumeration and
//!                  real-time streaming of a rendered mixdown buffer.
//!
//! Dep law: cpal appears ONLY in this crate's Cargo.toml, and only
//! `playback` may `use` it. `mix` and `voice` build with std + workspace
//! siblings alone.
#![allow(dead_code)]

pub mod mix;
pub mod playback;
pub mod voice;
