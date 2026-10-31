//! Pool cap law tests (ticket 006): the 101st rect in one time slice is
//! refused with the exact law string; the drain is the per-tick deferred
//! drain; the host tick advances the integer counter, drains, and fires the
//! frame sink.
//!
//! law: "Too_many_rects_in_one_time_slice" — decomp/src/engine/
//! window_manager.cpp:56 (string ref; hh16_raw.c:18534-18616 guarded band),
//! drained by WmTimer FUN_1098_015b (window_manager.cpp:163-171).

use hwh_host::{
    HeadlessHost, Palette, Rect, RectBatch, RectCapError, TOO_MANY_RECTS, RECT_BATCH_CAP,
};
use hwh_assets::Rgb;

fn fill_to_cap(batch: &mut RectBatch) {
    for i in 0..RECT_BATCH_CAP as i16 {
        assert_eq!(batch.push(Rect::new(i, 0, i, i)), Ok(()));
    }
}

#[test]
fn exactly_one_hundred_rects_fit_one_time_slice() {
    let mut batch = RectBatch::new();
    fill_to_cap(&mut batch);
    assert_eq!(batch.len(), 100);
}

#[test]
fn the_101st_rect_is_refused_with_the_exact_law_string() {
    let mut batch = RectBatch::new();
    fill_to_cap(&mut batch);
    let err = batch.push(Rect::new(999, 1, 999, 1)).unwrap_err();
    assert_eq!(err, RectCapError);
    assert_eq!(err.to_string(), TOO_MANY_RECTS);
    assert_eq!(
        err.to_string(),
        "Too many rects in one time slice",
        "window_manager.cpp:56 (engine string, census underscores spelled out)"
    );
    // The refusal leaves the capped batch untouched and in order.
    assert_eq!(batch.len(), 100);
    assert_eq!(batch.drain()[99], Rect::new(99, 0, 99, 99));
}

#[test]
fn drain_empties_the_slice_and_the_cap_resets() {
    let mut batch = RectBatch::new();
    batch.push(Rect::new(1, 2, 3, 4)).unwrap();
    batch.push(Rect::new(5, 6, 7, 8)).unwrap();
    let drained = batch.drain();
    assert_eq!(drained, vec![Rect::new(1, 2, 3, 4), Rect::new(5, 6, 7, 8)]);
    assert!(batch.is_empty());
    fill_to_cap(&mut batch);
    assert!(batch.push(Rect::new(0, 0, 0, 0)).is_err());
}

#[test]
fn host_tick_is_advance_then_deferred_drain_then_sink() {
    let mut host = HeadlessHost::new(Palette::from_realized(&[Rgb::default(); 256]));
    host.queue_rect(Rect::new(0, 0, 1, 1)).unwrap();
    host.queue_rect(Rect::new(2, 2, 3, 3)).unwrap();

    let ticks_seen = std::rc::Rc::new(std::cell::RefCell::new(Vec::new()));
    let sink = ticks_seen.clone();
    host.set_frame_sink(Box::new(move |fb, pal, tick| {
        assert_eq!((fb.width(), fb.height()), (640, 455));
        assert_eq!(pal.entries().len(), 256);
        sink.borrow_mut().push(tick);
    }));

    assert_eq!(host.now_tick(), 0);
    let drained = host.tick_once();
    assert_eq!(host.now_tick(), 1);
    assert_eq!(drained, vec![Rect::new(0, 0, 1, 1), Rect::new(2, 2, 3, 3)]);
    assert_eq!(host.rects_pending(), 0);
    assert_eq!(ticks_seen.borrow().as_slice(), &[1]);
    // A tick with nothing queued still drains empty and fires.
    let drained = host.tick_once();
    assert!(drained.is_empty());
    assert_eq!(ticks_seen.borrow().as_slice(), &[1, 2]);
}

#[test]
fn host_counter_wraps_at_u16() {
    let mut host = HeadlessHost::new(Palette::from_realized(&[Rgb::default(); 256]));
    host.pump_mut().run(u16::MAX as u32);
    assert_eq!(host.now_tick(), u16::MAX);
    host.tick_once();
    assert_eq!(host.now_tick(), 0, "u16 wraparound is behavior");
}

#[test]
fn host_frame_png_round_trips_through_the_oracle_codec() {
    // The frame sink path writes the oracle PNG dialect; read it back strict.
    let mut host = HeadlessHost::new(Palette::from_realized(&[Rgb::default(); 256]));
    host.frame_mut().clear(42);
    let path = std::env::temp_dir().join("hwh-host-frame-test.png");
    assert!(host.write_frame_png(&path));
    let decoded = hwh_assets::png::read_indexed(&std::fs::read(&path).unwrap()).unwrap();
    assert_eq!((decoded.width, decoded.height), (640, 455));
    assert!(decoded.pixels.iter().all(|&v| v == 42));
    assert_eq!(decoded.transparent_index, None);
    std::fs::remove_file(&path).ok();
}
