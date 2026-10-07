# Ticket 025 — Dialog manager + core dialogs

- **Phase:** 7 — UI
- **Depends on:** 017 (playback flow exists to hang dialogs on)
- **Extends:** `recomp/crates/hwh-host/` (widget layer) + `hwh-logic` (dialog logic, seg 1108)
- **Original:** dialog manager MAIN16.DLL seg 1108 — Prompt / Confirm / Message / Input /
  File / Font / Color / Print (annotated `src/scene/dialog_handlers.cpp`); dialog timer
  `SetTimer` ID 99 @ 100 ms (`hh16_raw.c:35947`, failure → `"Dialog_timer_not_set"` via
  `FUN_1050_19ba`); OWL-like widget layer seg 1080 (position, z, visible, enabled,
  clipped, font, find-by-point topmost).

## Background

The widget/dialog layer is the last big piece of the host to port. Scope discipline:
port the dialog *behaviors the original actually exercises* in the shipped build (the
product's editor was partly stubbed — `"Open_menu_item_doesn_t_work"` etc. in seg 1048).
Dialogs render in the Win95 chrome of the original; layout math (find-by-point
topmost, clipping) must match for interaction parity.

## Tasks

- [ ] Widget base: position/z/visible/enabled/clipped/font + find-by-point topmost,
      ported from seg 1080 semantics.
- [ ] Dialog manager: modal message loop equivalent driven by the TickClock (100 ms
      timer semantics preserved), Prompt/Confirm/Message/Input/File dialogs used by
      the playback flow (open/save play, confirmations). Font/Color/Print: port only
      what the original's shipped flow reaches — document any deferred as out-of-scope
      notes citing the stub strings.
- [ ] `"Dialog_timer_not_set"` failure path verbatim.
- [ ] Win95 chrome rendering (reusable from ticket 024's settings window — factor the
      shared chrome into the widget layer).
- [ ] Tests: modal focus order, find-by-point with overlapping widgets, timer-driven
      blink/caret where applicable, dialog result plumbing into logic (which play
      loads / whether playback starts).

## Acceptance criteria

1. `cargo test` passes for widget semantics; a scripted interaction test opens a
   play file via the File dialog and starts playback.
2. Deferred dialogs documented with evidence (stub strings + call-site analysis).
3. Dialog visuals follow the Win95 chrome shared with ticket 024.

## Verification (for checker)

```bash
cd recomp && cargo test -p hwh-host -p hwh-logic -- --nocapture
```
Checker: confirm the deferral list cites seg 1048 stub strings, and that the 100 ms
dialog timer path goes through the deterministic TickClock (no separate wall-clock).
