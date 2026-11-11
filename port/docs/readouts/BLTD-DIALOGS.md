# Readout — BLTD-DIALOGS (round 108, tickets GUI-7..GUI-11)

> **Round-139 AMENDMENT (2026-11-11):** the default-ring reading below
> is superseded — the seg-34 builder DOES read `style` (`test al, 8`
> @HH16 1108:1446 → BS_DEFPUSHBUTTON @1108:144a; the wndproc's
> `test al, 4` @1108:0356/0x059a = terminate-with-result), so the ring
> is style-bit 0x0008, the guard rings SAVE (0x000e), Don't Save
> (0x0004) is terminate-only, and 208's Titles OK draws plain
> (editor-05/editor-10 agree). `is_default_button` is now style-keyed
> with a corpus gate. The 202-adoption fork and the GUI-10 trigger are
> src2-CONFIRMED NEGATIVE (ids 130..211 appear nowhere in HH16 code or
> DGROUP; the ctor is reachable only as api element 248, script/token
> dispatched) — see GUI-7/8/10.md amendments.

## Summary
Built the five gap dialogs the round-107 audit ticketed, each a record-faithful
facsimile of its MAIN.RF BLTd record under the chrome's facade laws. The chrome
`Dialog` enum grew `Alert(i16)` / `NamePrompt` / `VoicePicker` / `ArtPanel(i16)`;
`hwh-host::editor_ui` carries the census-derived geometry (every rect is
`bltd_ui::place` over the census-locked records, through one origin law) and four
new drawers; `hwh-editor-gui` wires the seams, the save guard, and the picker's
VOX data. The BLTd-131 close guard IS wired to the port's real close path. The
Profile dialog's open trigger was hunted and is NOT decodable this session — the
drawer stays, the search is recorded, and the assignment routes as an owner
decision. Do NOT commit (owner integrates).

## Per-ticket verdicts

### GUI-7 — the alert family (BLTd 130/131/207/211) — BUILT + GUARD WIRED
- `Dialog::Alert(id)` + `draw_dialog_alert`: the bltd_ui panel law (black frame,
  white body) with the record's kind-22 static word-wrapped at its placed rect
  (sans) and its kind-12 buttons through the chrome's `draw_mac_button` law at
  the census-derived rects. These four records carry NO kind-17 carrier — the
  one dialog family with no backdrop art, so the panel chrome is the
  record-faithful body.
- Records verbatim: 130/211 "Click OK please." at absolute origins (62,93)
  (388×104 / 388×124); 131 the save guard at (220,90) 315×100 with
  Save / Cancel / Don't Save (the U+2019 apostrophe is the record's own byte);
  207 the runtime-filled message box (the record's static is authored EMPTY) at
  the centered (132,160), its text supplied by `EditorState::alert_message`.
- THE DEFAULT RING: the chrome's capture law rings OK; 131 has no OK, and there
  the audit's read applies — Don't Save carries the corpus's lone exact 0x0004
  authored style word and rings. Honest caveat (recorded on the const): the
  runtime builder NEVER reads `style` (bltd.rs round-46 negative), so the ring
  is chrome-authored from the audit's marker, not a decoded runtime behavior.
- THE GUARD IS LIVE: a window close request with unsaved changes opens
  `Alert(131)` and vetoes the close (`ViewportCommand::CancelClose`). Save →
  `save_play()` + close; Cancel → dismiss (close aborted); Don't Save → close
  without saving (a bypass flag keeps the still-unsaved doc from re-guarding on
  the closing frame). Unsaved-changes = the doc's current serialization
  fingerprint differing from the last save/open baseline (checked only at a
  close request; a serialize-Err counts as unsaved). A second close attempt
  while the guard is open closes — the modal's own escape.

### GUI-8 — BLTd 202, the "name" prompt — BUILT (probe seam; owner fork recorded)
- `Dialog::NamePrompt` + `draw_dialog_name_prompt`: the record's carrier "12"
  IS the backdrop cel (Im08 12 exists, 224 wide = the record window's width —
  the carrier-id law proven in-tree by 201↔10, 203↔11, 204↔13, 208↔948,
  209/210↔943), drawn at the centered origin (208,81) over the record window
  224×292. Controls at their placed rects: the kind-22 "name" static
  (245,144,168,19), the kind-18 edit well (242,164,161,145) — white + frame,
  showing the live buffer — and OK (335,325,64,20) / Cancel (242,325,70,20).
- Typing: the app floats its invisible egui TextEdit over the well (the
  Titles edit-zone pattern). OK commits the typed name onto the staged
  member's `CastMember.name` — the same plain-field write `add_cast_member`
  performs; the Char-stream rename law (an op write) stays a P3 lane and the
  status line says so.
- TRIGGER: none decoded (same hunt as GUI-10 — nothing in-tree opens 202), so
  the surface lives behind `HWH_EDITOR_NAMEPROMPT_PROBE=1`. The port's
  character-add flow keeps the CAST_NAMES dropdown; the owner now holds an
  authentic 202-shaped prompt to adopt or decline (the GUI-4 fork recorded).

### GUI-9 — BLTd 205, the Voice picker — BUILT (probe seam; VOX table is the data)
- `Dialog::VoicePicker` + `draw_dialog_voice`: the record's window (175,614)
  AND its kind-17 carrier ("13") EQUAL the Character Profile's (204) —
  assert-locked — so the panel renders at the profile's capture-derived dest
  over the same cel-13 art. That dest is evidence-grounded (same window + same
  carrier = the same presentation), not invented.
- Controls at their placed rects: the kind-26 "Voice" well (220,336,236,20)
  with its label at bltd_ui's above-right pen (220,324), showing the selected
  row of `EditorState::voice_names`; Cancel (502,341,74,20); OK (506,388,66,20).
- THE 26-ENTRY VT TABLE IS THE DATA: `ensure_assets` mirrors the VOX table into
  `voice_names` (26 casting names, ids 0..=25); clicking the well
  (`EditorHit::DialogVoiceWell`) opens the chrome's picker popup with those 26
  rows; a row select writes the staged member's `voice_type` (the round-40/41
  law; the same plain-field write path `add_cast_member` owns).
- value 58: pinned exactly where the bytes pin it — the kind-26 create param,
  the corpus's only nonzero value, read by the kind-26 handler (round 46). Its
  meaning beyond that (a scroll/positional param) is undecoded in-tree; the
  chrome does not depend on it (the picker's state is the selected VOX row,
  value 58 renders nowhere).
- TRIGGER: none decoded → `HWH_EDITOR_VOICE_PROBE=1`; the probe opens the
  picker on the staged member's current voice.

### GUI-10 — the Profile dialog's open trigger — HUNTED, NOT DECODED (owner fork)
- The drawer stays complete (round 107 MATCH: labels/kinds/buttons against the
  editor-10 capture; draw + hit paths live) and gains
  `HWH_EDITOR_PROFILE_PROBE=1` as a CAPTURE SEAM — documented as a seam, NOT a
  trigger.
- The search performed (all negative):
  1. HH16.EXE bytes (the BLTd consumer, round 46's map): parsed the NE header
     (43 segments; the consumer chain lives in seg 34, file 0x5ec00..0x61a49 —
     builder at seg-off 0xbbd = 1108:0bbd, ctor at 0x1fa4 = 1108:1fa4). No
     direct callers exist: no `E8 rel16` inside seg 34 targets the ctor, no
     `9A` far call anywhere in the 507,904-byte file carries its seg:off pair,
     and the ctor's references are relocation-materialized far pointers
     (indirect dispatch) — capstone-level static scanning this session could
     not follow them to a UI arm. The trigger chain is real but indirect.
  2. The decomp/src atlas (the HH16 reconstruction): no dialog-open arms —
     scene/dialog_handlers.cpp is the Win16 DLG-side summary ("Do_you_want_to_
     save_your_changes" et al.), a different dialog system from the BLTd
     templates.
  3. The src2 recomp bands: no BLTd/dialog-open decode anywhere in
     src2/app/*.CPP or the summaries.
  4. The golden captures: editor-10 shows the dialog OPEN (pointer parked at
     the dialog's corner, no pressed control visible); editor-09 shows the
     mood menu. No click trace exists.
  5. MAIN.RF's own UI resources for a decoded hotspot table: 'spot' 0..9 are
     ten 10-byte (5-word) spot records and 'spt#' 0/1 are spot-id lists —
     animation spots, no dialog ids; DLOG/DITL/DLGX 128 is the registration
     dialog (round 45); MAIN.RF carries no MBAR/MENU (those live in ENGINE.RF).
- Verdict: routed as a GUI-4-class owner decision per the ticket ("Do NOT
  invent a trigger").

### GUI-11 — BLTd 200/206, the "21" art-carrier screens — BUILT (carrier confirmed)
- THE CEL-21 CARRIER READING IS CONFIRMED FROM BYTES/ART: MAIN.RF Im08 21
  exists — 402×368, the Hollywood High splash panel (the clapperboard,
  "IT'S YOUR LIFE. WRITE IT. DIRECT IT. PRODUCE IT.", the 1996 Imagineering
  copyright block, TheaterX) — `extracted/MAIN/images/21_21.png`. The
  carrier-id law (kind-17's label = the dialog's backdrop Im08 cel) is proven
  by the five independent matches above; 200/206 are its only carriers.
- `Dialog::ArtPanel(id)` + `draw_dialog_art_panel`: white panel + black frame
  at the centered origins — 200 (127,51) 386×352, no controls at all (the
  record has one item: the carrier); 206 (26,11) 588×433 with the lone OK at
  its record-placed rect (495,405,78,18). The art draws through the facade's
  own fit law (`draw_scaled_fit`): 200's window downscales the splash to fill;
  206's draws it 1:1, centered (the fit never upscales).
- [INFERENCE], documented on the drawer: the record names the carrier cel but
  carries NO placement law for the art inside the window (the kind-17 rect is
  the sub-object tuple, not an art rect) — the fit law is reuse of the facade,
  not a decode.
- TRIGGER: none decoded (startup/registration-class screens; round 45's
  registration initializer is the DLOG-128 consumer, a different system) →
  `HWH_EDITOR_ARTPANEL_PROBE=<200|206>`. Owner verdict recorded: the surfaces
  exist for parity review; nothing in the editor's decoded flow opens them.

## Evidence
- Gates (all green at HEAD, uncommitted):
  - `cargo test --workspace --release` → **1042 passed / 0 failed / 29
    ignored** (the round-107 baseline 1035 + 7 new gates: six in
    `hwh-host/tests/bltd_ui.rs` — the alert-family law, the guard's ring law,
    the 202 law, the 205+VOX law, the 200/206+cel-21 law, the hit-routing law,
    the origin law — plus the draw smoke in `hwh-host/tests/editor_ui.rs`).
  - `cargo clippy --workspace --all-targets --release` → **0 warnings**.
  - `cargo run -p hwh-logic --release --bin hwh-play --quiet -- "$PWD/../demo.hhi"
    --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**.
- Every new constant is census-derived: the gates decode the records from
  MAIN.RF bytes, run them through `bltd_ui::place` + the origin law, and
  assert the chrome constants equal the result — the surfaces cannot drift
  from the records.
- The draw smoke renders each surface headlessly through the REAL
  `EditorUi::draw` and asserts ink in the record rects (panel frames, button
  interiors, message/label text, the cel-12/13/21 art). One honest find en
  route: BLTd 131's panel right edge crosses the sidebar column, and the
  chrome's bezel law (the owner's round-12 ruling: popups render BEHIND the
  edge chrome) redraws the sidebar OVER it there — the smoke asserts the
  interior, not that edge.
- Pixel probe (temporary test, removed at handoff): the Save button's rows
  dump — frame 164/183, interior white, the label's ink rows 174..180, the
  left frame column 450 — the guard draws exactly on its record rects.

## Files changed
- `port/crates/hwh-host/src/editor_ui.rs` — `Dialog` variants
  (Alert/NamePrompt/VoicePicker/ArtPanel), the gap-dialog constants + the
  origin/button/message/default-button laws (`bltd_dialog_origin`,
  `alert_buttons`, `alert_message`, `alert_message_pen`, `is_default_button`),
  four drawers, the hit-table arms (+ `EditorHit::DialogSave/DialogDontSave/
  DialogVoiceWell`), `EditorState` fields (name_prompt_text, voice_names,
  voice_picker_sel, alert_message), cels 12/21 in the load list.
- `port/crates/hwh-editor-gui/src/app.rs` — the gap-dialog state
  (saved_hash/pending_close/close_bypass/name_prompt_edit/voice_names/
  voice_sel/alert_message), the five probe seams, the BLTd-131 close guard
  (CancelClose + Save/Don't-Save close queue), the name prompt's invisible
  edit zone, the dispatch arms (guard arms, the voice well, the NamePrompt OK
  commit, the 26-row voice menu select), `ChromeMenu` items → owned Strings,
  save/open baseline bookkeeping.
- `port/crates/hwh-host/tests/bltd_ui.rs` — six decode-locked gates.
- `port/crates/hwh-host/tests/editor_ui.rs` — the draw smoke.
- `port/docs/readouts/BLTD-DIALOGS.md` (this file), `GUI-7.md`..`GUI-11.md`
  (the tickets' per-ticket output contracts), `PROGRESS.md` round 108.

## Issues / risks
- The default-ring reading for 131 rests on the audit's 0x0004 marker, not a
  runtime decode (the builder never reads `style`); if the owner prefers the
  Mac-convention ring on Save, it is a one-line const change.
- The guard's unsaved-changes test is serialization-fingerprint based
  (exact but serializes once per close request); `new_play()` leaves the
  baseline unset, so a fresh play always guards — a fresh play IS unsaved
  changes.
- The name prompt's OK commit and the voice select write `CastMember` fields
  directly (the `add_cast_member` precedent); the Char-stream op-write laws
  for rename/voice remain P3 lanes — an export round-trip carries them
  through the doc's own Char synthesis, not through authored ops.
- GUI-10's trigger is an open owner decision; the Profile surface is reachable
  only through the probe seam until decoded.
- 205's dest inherits the profile's capture-derived position; the record
  underdetermines position for ALL size-only records — the centering law (the
  bltd_ui example's) is the in-tree convention, noted per surface.

## Handoff to OWNER
Accept or adjust: (a) the 131 ring target (Don't Save per the audit vs Save
per Mac convention); (b) the GUI-10 trigger owner decision (the hunt record
above is the input); (c) whether the add-character flow adopts the 202 prompt.
All five surfaces are behind seams and cannot fire without their probes or
the decoded triggers; nothing else in the chrome moved (the profile drawer's
cel literal became `CEL_DLG_VOICE`, same id).

## Suggested decision
Accept — every ticket's buildable scope is built, gated, and record-locked;
the two undecodable threads (GUI-10's trigger, 205's value-58 semantics) are
documented at exactly the depth the bytes support.
