//! hwh-host — the engine host port: framebuffer, layers, tick queue,
//! animation, movement, text, audio. Mirrors HH16.EXE's role; everything the
//! game logic needs flows through the `HostDispatch` trait (hwh-logic).

pub mod anim;
pub mod clock;
pub mod fade;
pub mod framebuf;
pub mod layers;
pub mod player;
pub mod queue;
pub mod text;

pub use clock::TickClock;
pub use fade::{FadeOutDims, Transition, TransitionEvent, TransitionPlayer};
pub use framebuf::{DoubleBuffer, Frame};
pub use layers::{DirtyRects, Layer, Rect, SceneLayers, TOO_MANY_RECTS};
pub use player::Player;
pub use queue::{TickEntry, TickQueue};
