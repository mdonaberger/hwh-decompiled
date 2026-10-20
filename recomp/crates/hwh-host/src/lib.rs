//! hwh-host — the engine host port: framebuffer, layers, far heap,
//! animation, movement, text (audio deferred to the Win16 shell; see
//! PROGRESS 33t). Mirrors HH16.EXE's role; everything the
//! game logic needs flows through the `HostDispatch` trait (hwh-logic).

pub mod actn_run;
pub mod anim;
pub mod clock;
pub mod espeak;
pub mod fade;
pub mod framebuf;
pub mod heap;
pub mod hh16_1080;
pub mod hh16_1098;
pub mod hh16_1000;
pub mod hh16_10a8;
pub mod hh16_10b0;
pub mod hh16_10d0;
pub mod hh16_10e0;
pub mod hh16_10f0;
pub mod hh16_10f8;
pub mod hh16_1020_1018;
pub mod hh16_1110;
pub mod hh16_1120;
pub mod hh16_1138_1088;
pub mod hh16_1128_10c0;
pub mod hh16_tails; // wave-31 HH16Tails lane: 17 decomp bodies + fixtures — compiles
                    // clean, module gate green (the earlier deferral note is stale)
pub mod layers;
pub mod maint;
pub mod mouth; // W42 mouth overlay: the w41-api selector law + the census data-carry
pub mod talkcel; // W43 talk-cel law: the census facing record + the op-4 k+1 talk fam
pub mod staged_stack; // W48 staged-stack law: the census-pinned parked stack (jjfood body 3)
pub mod player;
pub mod popup;
pub mod rope;
pub mod seg1000;
pub mod seg1018;
pub mod seg1040;
pub mod seg1050;
pub mod seg1058;
pub mod seg10a0;
pub mod seg10d0;
pub mod seg10e0;
pub mod seg10f8;
pub mod seg1118;
pub mod seg1070;
pub mod seg1048;
pub mod seg1170_1028;
pub mod seg1190_11b0;
pub mod seg1008;
pub mod seg1000_scan; // W58: the HH16 seg-1000 FUN_1000_1f52 scanf engine (the 0x518-byte seam)
pub mod seg1108;
pub mod seg1198;
pub mod seg1098_1128;
pub mod seg_tails_final; // wave-32 Final15 lane: the last 15 uncovered MAIN16
                         // bodies (1138 ×8, 1148 ×7) + fixtures — 100% census
pub mod seg_final; // wave-33 Final28 lane: the last 27 residual bodies + the
                   // UNMAIN16 band (14 ports + 41 alias rows) — 100% census
pub mod seg1120_tails;
pub mod speech;
pub mod startup;
pub mod text;
pub mod title; // W55 title lane: the census title cards over the stage (recomp/target/w55-title)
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