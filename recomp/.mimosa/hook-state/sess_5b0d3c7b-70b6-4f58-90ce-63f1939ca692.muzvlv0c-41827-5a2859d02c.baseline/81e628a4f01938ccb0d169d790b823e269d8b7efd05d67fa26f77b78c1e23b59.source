//! Layers, z-order, and dirty rects (ticket 011).
//!
//! The original keeps three sprite layers, each with its own offscreen
//! buffer (`FUN_1020_10c9`, seg 1020: "background layers, actor layers, and
//! text overlay layers. Allocates offscreen buffers per layer"), flattened
//! onto gDressed in that order. Dirty-rect tracking is `FUN_1020_0ca3`:
//!
//!   * entries are keyed by a tag id; adding an already-tagged rect UNIONS
//!     into the existing entry (`FUN_1100_0073` = rect union);
//!   * a new entry is appended, then every other entry that INTERSECTS it
//!     (`FUN_1118_0de0`) is unioned into it and removed by swapping the
//!     LAST entry into its slot (order-visible removal — replicated here);
//!   * when the list is full (count > 99) and the tag is new, the original
//!     raises the verbatim error "Too_many_rects_in_one_time_slice".
//!
//! Z-order: the scene object list is walked in list order and higher z is
//! drawn later (on top) — `FUN_1020_1412` + the seg-1020 annotation
//! ("Objects with higher z-order are drawn later"). Ties keep insertion
//! order (the Win16 list inserts before the first strictly-greater node),
//! so the Rust port uses a STABLE ascending sort.

use crate::framebuf::Frame;

/// Inclusive-exclusive rect in layer coordinates.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Rect {
    pub x: u32,
    pub y: u32,
    pub w: u32,
    pub h: u32,
}

impl Rect {
    pub fn empty(&self) -> bool {
        self.w == 0 || self.h == 0
    }
    fn intersects(&self, o: &Rect) -> bool {
        // FUN_1118_0de0 semantics: non-empty overlap.
        self.x < o.x + o.w && o.x < self.x + self.w && self.y < o.y + o.h && o.y < self.y + self.h
    }
    fn union(&self, o: &Rect) -> Rect {
        // FUN_1100_0073 semantics: bounding box of both.
        if self.empty() {
            return *o;
        }
        if o.empty() {
            return *self;
        }
        let x0 = self.x.min(o.x);
        let y0 = self.y.min(o.y);
        let x1 = (self.x + self.w).max(o.x + o.w);
        let y1 = (self.y + self.h).max(o.y + o.h);
        Rect { x: x0, y: y0, w: x1 - x0, h: y1 - y0 }
    }
}

/// The original's verbatim overflow error (s_Too_many_rects_in_one_time_slice).
pub const TOO_MANY_RECTS: &str = "Too_many_rects_in_one_time_slice";
/// Cap from FUN_1020_0ca3: `if (iVar4 == -1) && (99 < *param_1)` → error.
pub const MAX_DIRTY_RECTS: usize = 100;

#[derive(Clone, Debug)]
struct DirtyEntry {
    tag: i32,
    rect: Rect,
}

/// Dirty-rect list replicating FUN_1020_0ca3 exactly (including the
/// swap-with-last removal order, which is observable in merge results).
#[derive(Clone, Debug, Default)]
pub struct DirtyRects {
    entries: Vec<DirtyEntry>,
}

impl DirtyRects {
    pub fn new() -> DirtyRects {
        DirtyRects { entries: Vec::new() }
    }

    pub fn len(&self) -> usize {
        self.entries.len()
    }

    pub fn is_empty(&self) -> bool {
        self.entries.is_empty()
    }

    pub fn rects(&self) -> impl Iterator<Item = Rect> + '_ {
        self.entries.iter().map(|e| e.rect)
    }

    /// Add/merge a tagged rect. Returns Err(TOO_MANY_RECTS) on overflow —
    /// the caller routes this to the events sink verbatim (the original
    /// throws through FUN_1050_1ac5).
    pub fn add(&mut self, tag: i32, rect: Rect) -> Result<(), &'static str> {
        // 1. tag lookup (param_4 scan in the raw)
        let mut idx = match self.entries.iter().position(|e| e.tag == tag) {
            Some(i) => {
                self.entries[i].rect = self.entries[i].rect.union(&rect);
                i
            }
            None => {
                // 2. cap check: `99 < count` with a new tag → error
                if self.entries.len() >= MAX_DIRTY_RECTS {
                    return Err(TOO_MANY_RECTS);
                }
                self.entries.push(DirtyEntry { tag, rect });
                self.entries.len() - 1
            }
        };
        // 3. merge pass: union every intersecting entry into `idx`, removing
        //    it by swapping the LAST entry into its slot (the raw's
        //    `piVar2[iVar3*7+1] = piVar2[*param_1*7-6]` move), then restart.
        //    If `idx` itself is the last entry, it moves to slot j (the raw:
        //    `if (*param_1 + -1 == iVar4) iVar4 = iVar3`).
        'restart: loop {
            let mut j = 0;
            while j < self.entries.len() {
                if j != idx && self.entries[j].tag != -2 && self.entries[j].rect.intersects(&self.entries[idx].rect) {
                    let merged = self.entries[idx].rect.union(&self.entries[j].rect);
                    self.entries[idx].rect = merged;
                    let last = self.entries.len() - 1;
                    if last != j {
                        self.entries.swap(j, last);
                        if idx == last {
                            idx = j;
                        }
                    }
                    self.entries.pop();
                    continue 'restart;
                }
                j += 1;
            }
            break;
        }
        Ok(())
    }

    pub fn clear(&mut self) {
        self.entries.clear();
    }
}

/// One composited layer: its own index buffer + dirty list (per-layer
/// offscreen buffers per FUN_1020_10c9).
#[derive(Clone)]
pub struct Layer {
    pub buffer: Frame,
    pub dirty: DirtyRects,
}

impl Layer {
    pub fn new(width: u32, height: u32, fill: u8) -> Layer {
        Layer { buffer: Frame::new(width, height, fill), dirty: DirtyRects::new() }
    }
}

/// The canonical three layers, flattened background → actor → text.
pub struct SceneLayers {
    pub background: Layer,
    pub actor: Layer,
    pub text: Layer,
}

impl SceneLayers {
    pub fn new(width: u32, height: u32, fill: u8) -> SceneLayers {
        SceneLayers {
            background: Layer::new(width, height, fill),
            actor: Layer::new(width, height, fill),
            text: Layer::new(width, height, fill),
        }
    }

    /// Flatten all three layers onto `dressed` (gDressed), in the original's
    /// layer order. Transparent index 255 lets lower layers show through.
    pub fn flatten_into(&self, dressed: &mut Frame) {
        for layer in [&self.background, &self.actor, &self.text] {
            dressed.blit_frame(&layer.buffer, (0, 0), layer.buffer.width, layer.buffer.height);
        }
    }
}

/// Stable painter's-algorithm z-sort: ascending z, ties keep insertion
/// order (see module docs; FUN_1020_1412 walks the list in insertion order
/// and higher z draws on top).
pub fn z_sort<'a, T>(items: &[&'a T], z: impl Fn(&T) -> i32) -> Vec<&'a T> {
    let mut order: Vec<&T> = items.to_vec();
    order.sort_by_key(|t| z(t)); // Rust's sort_by_key is stable
    order
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tagged_add_unions_into_existing() {
        let mut d = DirtyRects::new();
        d.add(7, Rect { x: 0, y: 0, w: 10, h: 10 }).unwrap();
        d.add(7, Rect { x: 20, y: 0, w: 10, h: 10 }).unwrap();
        assert_eq!(d.len(), 1);
        assert_eq!(d.rects().next().unwrap(), Rect { x: 0, y: 0, w: 30, h: 10 });
    }

    #[test]
    fn intersecting_new_rect_merges_others_into_it() {
        let mut d = DirtyRects::new();
        d.add(1, Rect { x: 0, y: 0, w: 10, h: 10 }).unwrap();
        d.add(2, Rect { x: 50, y: 50, w: 10, h: 10 }).unwrap();
        // new rect bridges both → all three union into one entry
        d.add(3, Rect { x: 8, y: 8, w: 45, h: 45 }).unwrap();
        assert_eq!(d.len(), 1);
        assert_eq!(d.rects().next().unwrap(), Rect { x: 0, y: 0, w: 60, h: 60 });
    }

    #[test]
    fn overflow_at_101st_distinct_tag_errors_verbatim() {
        let mut d = DirtyRects::new();
        for i in 0..MAX_DIRTY_RECTS {
            // non-overlapping, distinct tags
            d.add(i as i32, Rect { x: (i * 4) as u32, y: 0, w: 2, h: 2 }).unwrap();
        }
        assert_eq!(d.len(), 100);
        let err = d.add(999, Rect { x: 1000, y: 0, w: 1, h: 1 }).unwrap_err();
        assert_eq!(err, "Too_many_rects_in_one_time_slice");
        // re-adding an EXISTING tag still works at the cap (tag lookup first)
        d.add(0, Rect { x: 0, y: 0, w: 3, h: 3 }).unwrap();
    }

    #[test]
    fn z_sort_is_stable_and_ascending() {
        #[derive(Debug)]
        struct A { z: i32, name: &'static str }
        let a = A { z: 5, name: "first-five" };
        let b = A { z: 1, name: "one" };
        let c = A { z: 5, name: "second-five" };
        let order = z_sort(&[&a, &b, &c], |x| x.z);
        assert_eq!(
            order.iter().map(|x| x.name).collect::<Vec<_>>(),
            vec!["one", "first-five", "second-five"]
        );
    }

    #[test]
    fn flatten_order_is_bg_actor_text() {
        let mut sl = SceneLayers::new(4, 4, 255);
        sl.background.buffer.set(1, 1, 1);
        sl.background.buffer.set(2, 2, 9); // bg-only pixel
        sl.actor.buffer.set(1, 1, 2); // actor covers bg
        sl.text.buffer.set(1, 1, 3); // text covers actor
        let mut dressed = Frame::new(4, 4, 0);
        sl.flatten_into(&mut dressed);
        assert_eq!(dressed.pixels[1 * 4 + 1], 3);
        // a bg-only pixel survives through transparent upper layers
        assert_eq!(dressed.pixels[2 * 4 + 2], 9);
    }
}
