//! hwh-logic — the MAIN16.DLL port: pure game logic.
//!
//! No I/O, no pixels, no audio: everything the logic needs from the engine
//! flows through the [`dispatch::HostDispatch`] trait (the `_SCRIPTMAIN`
//! function-pointer table seam, `main16_raw.c:6687`).

pub mod dispatch;
pub mod dispatcher;
pub mod jobs;
pub mod pump;
pub mod registration;
pub mod shot;
pub mod speech;
pub mod state_ops;
pub mod tokens;
pub mod walk;

pub use tokens::{Act, Para, SceneToken, SubString};
