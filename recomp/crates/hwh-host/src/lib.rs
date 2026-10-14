//! hwh-host — the engine host port: framebuffer, layers, far heap,
//! animation, movement, text (audio deferred to the Win16 shell; see
//! PROGRESS 33t). Mirrors HH16.EXE's role; everything the
//! game logic needs flows through the `HostDispatch` trait (hwh-logic).

pub mod anim;
pub mod clock;
pub mod espeak;
pub mod fade;
pub mod framebuf;
pub mod heap;
pub mod layers;
pub mod maint;
pub mod player;
pub mod rope;
pub mod seg1018;
pub mod seg1040;
pub mod seg1050;
pub mod seg1058;
pub mod seg10a0;
pub mod seg10d0;
pub mod seg10e0;
pub mod seg1070;
pub mod speech;
pub mod startup;
pub mod text;
pub mod unlock_loader;
pub mod win16shell_1080;
pub mod win16shell_hh16;

pub use clock::TickClock;
pub use fade::{Transition, TransitionEvent, TransitionPlayer};
pub use framebuf::{DoubleBuffer, Frame};
pub use layers::{DirtyRects, Layer, Rect, SceneLayers, TOO_MANY_RECTS};
pub use player::Player;
pub use heap::FarHeap;
pub use speech::SpeechEngine;
pub use unlock_loader::UnlockLoaderHost;