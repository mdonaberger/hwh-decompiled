# Readout — DIALOG-AUDIT (round 107)

## Summary
Adjudicated all 14 MAIN.RF BLTd dialog records against the port's GUI surfaces, using
the decoded census (`hwh-assets/tests/bltd.rs`, rounds 44-46) as the record ground truth
and the `golden/editor-portion/reference/editor-*.png` captures as the rendered-app ground
truth. Five port dialogs exist (SFX, Idea Machine, Titles, Pronounce, Profile) — every one
matches its record's label set, control kinds, and button layout, because they were
measured from the golden captures of the same dialogs. One decodable fix landed: the
Titles duration dropdown's option list was invented beyond the one captured row
("4 Seconds" + standard lengths); the record's embedded kind-26 menu is exactly
2/4/6/8/10 Seconds, and the port now carries it verbatim (default pinned to the
captured "4 Seconds"). The seven records with no port surface are gap-ticketed
GUI-7..GUI-11; no new dialogs were built (none maps 1:1 onto a half-built surface —
Profile is complete but unreachable, ticketed separately).

## Per-record verdicts

| BLTd | Content (from the census) | Port surface | Verdict |
|---|---|---|---|
| 130 | "Click OK please." alert, 122 B, abs rect (93,62,197,450) | none (status line) | **GAP** → GUI-7 |
| 131 | Save / Cancel / Don't Save + "Save changes…before closing?" | none (saves without guard) | **GAP** → GUI-7 |
| 200 | kind-17 carrier "21", zero controls | none | **GAP** → GUI-11 (art-carrier panel) |
| 201 | Idea Machine: OK/Cancel + Story Starter/Plot Twist/Dialogue + "Hello!" static + carrier "10" | `Dialog::IdeaMachine` | **MATCH** — labels/order identical; template-placed rects agree with the capture-derived canvas coords within 1 px (Story Starter record (50,440,70,559) vs port cel (441,49)) |
| 202 | name prompt: OK/Cancel + kind-18 edit + "name" static, carrier "12" | none (CAST_NAMES dropdown instead) | **GAP** → GUI-8 |
| 203 | SFX: OK/Silence/Cancel + "Category" kind-26 + "Effect" kind-18 list, carrier "11" | `Dialog::SoundEffects` | **MATCH** — button rects agree within 1 px (Silence record (71,366,91,436) vs port cel (366,71,69,19)); record label "Category" vs golden-captured "Category:" — platform colon delta, port correctly took the golden |
| 204 | Character Profile: OK/Cancel/Speak + Name:/Role:/Hobby:/Voice: + 4 fields + carrier "13" | `Dialog::Profile` | **MATCH** (labels/order/kind layout identical to the editor-10 capture; field pitch record 34 vs port 35 and ≤11 px box deltas noted — capture-derived positions kept as the golden side). Reachability gap: nothing opens it → GUI-10 |
| 205 | Voice picker: OK/Cancel + kind-26 "Voice" value 58, carrier "13" | none | **GAP** → GUI-9 |
| 206 | OK + kind-17 carrier "21" | none | **GAP** → GUI-11 |
| 207 | OK + empty runtime static, 135×376 | none | **GAP** → GUI-7 (message-box family) |
| 208 | Titles: OK/Cancel + "Create a title:" + kind-23 text + kind-26 menu "Title on screen\2 Seconds\4 Seconds\6 Seconds\8 Seconds\10 Seconds" + "Create a title:" static | `Dialog::Titles` | **FIXED** — the dropdown list was 4/6/8/10/12/15 Seconds (the extra rows invented); now the record's 2/4/6/8/10 verbatim, default index 1 = the captured "4 Seconds". New corpus gate `titles_duration_menu_matches_the_decoded_record_208_menu` decodes 208 and locks the list |
| 209 | Pronounce: OK/Cancel/Speak + "seen"/"spoken" fields + "Change All" + "Looks like:"/"Sounds like:" | `Dialog::Pronounce` | **MATCH** — every label verbatim (captured editor-06); kind-13 "Change All" drawn as checkbox+label per the capture |
| 210 | Pronounce variant: same button row + empty runtime static | covered by `Dialog::Pronounce` | **MATCH-BY-FAMILY** — the runtime-filled variant adds no authored chrome |
| 211 | ≡ 130 (identical "Click OK please.", taller) | none | **GAP** → GUI-7 |

Platform note applied throughout: the Win BLTd labels omit the colon the Mac runtime
renders ("Category", "Title on screen" inside the kind-26 menu label); wherever record
and golden capture differ, the port keeps the golden side — the captures show the
rendered app, the records show the authored template.

## Evidence
- Census source of truth: `port/crates/hwh-assets/tests/bltd.rs` ITEMS (all 14 records,
  67 items, test-locked against MAIN.RF bytes).
- Rect cross-checks done by hand in this audit (record-placed = (left+4, top+4,
  right−left, bottom−top), round-46/47 law) against the capture-derived constants in
  `hwh_host::editor_ui`: Idea Machine and SFX button rects agree ≤1 px; Profile deltas
  ≤11 px (template vs capture provenance, documented above).
- Golden captures inspected: editor-04 (SFX), editor-05 (Titles, the "4 Seconds"
  default row), editor-06 (Pronunciation), editor-07 (Idea Machine), editor-10
  (Character Profile) under `golden/editor-portion/reference/`.
- Fix: `TITLE_DURATIONS` [4,6,8,10,12,15] → [2,4,6,8,10] Seconds + `TITLE_DURATION_DEFAULT = 1`
  (`hwh-host/src/editor_ui.rs`, `hwh-editor-gui/src/app.rs`); gate
  `titles_duration_menu_matches_the_decoded_record_208_menu` in `hwh-host/tests/bltd_ui.rs`.

## Files changed
- `port/crates/hwh-host/src/editor_ui.rs` (TITLE_DURATIONS/default + dropdown fallback)
- `port/crates/hwh-editor-gui/src/app.rs` (import + default)
- `port/crates/hwh-host/tests/bltd_ui.rs` (new round-107 parity gate)
- `port/docs/tickets/GUI-7-modal-alert-family.md`, `GUI-8-name-prompt-blt202.md`,
  `GUI-9-voice-picker-blt205.md`, `GUI-10-profile-dialog-trigger.md`,
  `GUI-11-art-carrier-screens-blt200-206.md` (new)

## Issues / risks
- The duration fix changes a drawn string set the golden captures only partially pin
  (only "4 Seconds" closed-state captured); the record is the authority for the rest.
  The cycle-click behavior for the dropdown doesn't exist yet (title_duration is never
  mutated) — pre-existing, not touched.
- GUI-4 owner decisions untouched, per scope.

## Suggested decision
Accept — every record adjudicated, one decodable fix landed and gated, gaps ticketed.
