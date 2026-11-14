//! THE BOOT LANE (round 217): the "main" activity's own startup
//! sequence, played before the editor — the splash (MAIN.RF Im08 9 =
//! scene 9 "nowhere"'s backdrop, INTRO-LANE.md §2) and the 56-cel
//! credits roll (cels 20..75, the Im08 row-decades 2..7; NO shipped
//! data walks them — INTRO-LANE §6 — the pacing is the owner's
//! 2026-11-07 ruling: 5 ticks/cel under the 30 Hz law, §7).
//!
//! The rendering law is `hwh-app --example intro`'s verbatim: the
//! splash blits at (0,0); each credits cel blits centered on the
//! 640×464 plane ((640−w)/2, (464−h)/2 — the 402×368 card art). The
//! intro is SILENT: the boot's high `snd` preloads (10999..15999,
//! 19000/1, 22999/23000) are absent from every shipped SOUND RF.
//!
//! `HWH_EDITOR_NO_INTRO=1` skips the lane — a port dev seam (a
//! click-free boot for the capture loop), NOT an original behavior:
//! the original plays the intro on every launch.

use std::time::Instant;

use hwh_host::Framebuffer;

/// The splash dwell: 2.4 s [VERIFY — unpinned; the owner's ruling
/// pins the ROLL at 5 ticks/cel and reads the whole intro as
/// 352 ticks, which fixes the splash at 72].
pub const SPLASH_TICKS: u32 = 72;
/// The roll's pacing: 5 ticks per cel (the owner's 6 fps ruling).
pub const ROLL_TICKS_PER_CEL: u32 = 5;
/// The credits band: MAIN.RF Im08 20..=75 (56 cels).
pub const CREDITS_FIRST: i16 = 20;
pub const CREDITS_LAST: i16 = 75;
/// The intro plane (the example's law: 640×464).
pub const INTRO_W: u16 = 640;
pub const INTRO_H: u16 = 464;

/// The intro's live state: the wall-clock anchor (the tick rides the
/// 30 Hz law off it — the same shape as the theater's pump) and the
/// reusable blit plane.
pub struct Intro {
    pub wall: Instant,
    pub fb: Framebuffer,
}

impl Intro {
    pub fn start() -> Intro {
        Intro {
            wall: Instant::now(),
            fb: Framebuffer::sized(INTRO_W, INTRO_H),
        }
    }

    /// The wall-clock tick (the 30 Hz law: 33.33 ms per tick).
    pub fn tick(&self) -> u32 {
        (self.wall.elapsed().as_millis() as u64 * 30 / 1000) as u32
    }

    /// The intro is over after the splash + the roll.
    pub fn done(&self) -> bool {
        self.tick() >= crate::app::INTRO_TOTAL_TICKS
    }

    /// The Im08 cel this tick draws: the splash cel 9 for the dwell,
    /// then the credits band, 5 ticks each. `None` past the end.
    pub fn cel_for_tick(tick: u32) -> Option<i16> {
        if tick < SPLASH_TICKS {
            Some(9)
        } else {
            let k = (tick - SPLASH_TICKS) / ROLL_TICKS_PER_CEL;
            let band = i32::from(CREDITS_LAST - CREDITS_FIRST + 1);
            if (k as i32) < band {
                Some(CREDITS_FIRST + k as i16)
            } else {
                None
            }
        }
    }

    /// Compose this tick's plane: clear, then blit the cel (the
    /// splash at (0,0); a credits card centered). A missing cel is
    /// the honest miss — the cleared plane shows.
    pub fn compose(&mut self, assets: &hwh_assets::Assets, tick: u32) {
        self.fb.plane_mut().fill(0);
        let Some(cel) = Self::cel_for_tick(tick) else { return };
        let Some(cel) = assets.im08("MAIN", cel) else { return };
        let splash = tick < SPLASH_TICKS;
        let x = if splash {
            0
        } else {
            (i32::from(INTRO_W) - cel.width as i32) / 2
        };
        let y = if splash {
            0
        } else {
            (i32::from(INTRO_H) - cel.height as i32) / 2
        };
        hwh_host::blit::blit_cel(&mut self.fb, &cel, x, y);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// THE PACING LAW (INTRO-LANE §7): the splash dwells 72 ticks,
    /// the 56 credits cels ride 5 ticks each — 352 ticks total, and
    /// the cel walk hits every band id in order.
    #[test]
    fn intro_ticks_cover_the_splash_and_the_roll() {
        assert_eq!(crate::app::INTRO_TOTAL_TICKS, 352);
        assert_eq!(Intro::cel_for_tick(0), Some(9));
        assert_eq!(Intro::cel_for_tick(SPLASH_TICKS - 1), Some(9));
        assert_eq!(Intro::cel_for_tick(SPLASH_TICKS), Some(CREDITS_FIRST));
        // The first credits cel holds exactly 5 ticks.
        assert_eq!(
            Intro::cel_for_tick(SPLASH_TICKS + ROLL_TICKS_PER_CEL - 1),
            Some(CREDITS_FIRST)
        );
        assert_eq!(
            Intro::cel_for_tick(SPLASH_TICKS + ROLL_TICKS_PER_CEL),
            Some(CREDITS_FIRST + 1)
        );
        assert_eq!(Intro::cel_for_tick(351), Some(CREDITS_LAST));
        assert_eq!(Intro::cel_for_tick(352), None);
        // The walk covers the whole band, no gaps.
        let walked: Vec<i16> = (0..352)
            .map(Intro::cel_for_tick)
            .collect::<Option<Vec<_>>>()
            .expect("every tick maps");
        assert_eq!(walked.first(), Some(&9));
        assert_eq!(walked.last(), Some(&CREDITS_LAST));
        let mut uniq = walked.clone();
        uniq.dedup();
        assert_eq!(uniq.len(), 57, "splash + 56 distinct cels");
    }
}
