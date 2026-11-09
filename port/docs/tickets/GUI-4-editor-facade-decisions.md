# GUI-4 — editor facade decisions owed by the owner (port-only chrome + layout deltas)
- **Summary**: The round-101 sweep measured six port-vs-golden chrome deltas that are owner decisions (facade intent), not byte-decodable laws. Listed for decision, not auto-fix.
- **Reported by**: VISUAL ANALYST (round 101 GUI sweep)
- **Assignee**: GUI lane owner (FacadeOS9 / VIS-4 decision holder)
- **Priority**: Normal

## Background
Round-101 GUI-state sweep vs `golden/macos9/sessions/{wake3,step_setting}.png` and the theater-idle frames. The port's stage canvas is the pixel-exact chrome; everything else is egui facade. VIS-4 already owns the OS9 window furniture for the play view; this ticket owns the EDITOR-shell decisions.

## The decision list (each with measured ref)
1. **Top bar**: port shows an egui mac-style bar (File menu, path field, Open/Save/New, ▶ Preview, 🎬 Play movie). The original editor goldens show NO such bar — and no app menu bar either: in every editor golden, **Finder is frontmost** (clock "2:51/2:55 AM", Finder menus), so the original app's menu-bar titles are NOT observable from this capture set. Decision needed: keep the port bar, or OS9 furniture per VIS-4. (Ref: `editor-main-window.png` top 60 px vs `golden-wake3-editor.png`.)
2. **Script pane**: port's left egui column (speaker pickers, SPK/DIR/TTL badges, text) replaces the original's separate **Script window** opened by the Script button (see GUI-1 — the button exists in the golden chrome). Decision: keep the pane, or open an OS9-style Script window. (Ref: `editor-demo-window.png` left half; no golden shows the original script window open — `kb1.png`, `menu*.png` are Finder states.)
3. **Character well**: port renders inline dropdowns (Character ▾ / Narrator / mood ▾) + a pose-thumb row + red arrow next to the red star. Golden shows only the Character/Narrator labels + red star on the metal; mood/facing editing happens in a dialog (not captured in this set). Decision: inline widgets vs dialog. (Ref: `editor-demo-window.png` center-right vs `golden-wake3-editor.png`.)
4. **Window size**: port 1280×832 logical; golden editor window ≈ 650×490 screen px on the 1280×768 OS9 desktop (≈50% linear). Decision ties into VIS-4 furniture. (Ref: golden window outline in `golden-wake3-editor.png` x≈315–965, y≈140–630.)
5. **Theater-in-editor**: port's "🎬 Play movie (theater)" drives the same window; the original Theater button opens the theater window (theater-idle goldens). VIS-4 covers the furniture; the ENTRY behavior (window swap vs pane swap) is the decision here.
6. **Picker**: `HWH_EDITOR_PICKER_PROBE` capture (`port/docs/captures/gui-sweep/picker0.png`) shows a 22-design egui grid with names; NO golden in this set shows the original's picker/dialog state — parity baseline missing; needs a new golden session or a BLTd-dialog-template render comparison (templates are decoded).

## Classification
(b) Facade decisions needing the owner. No fixes in this lane.

## Output contract
- Decisions recorded in `port/docs/readouts/VIS-4.md` (or a new VIS-6); acceptance is each numbered item having an owner verdict.
