# KEY-LAW — the editor keyboard census (condensed from PROGRESS.md rounds 157–212)

One row per live key lane in `hwh-editor-gui` (`app.rs`). Two gates ride
every lane: the **focus guard** (round 163: a focused/armed row edit keeps
bare keys as TYPE) and the **mode axis** (rounds 192/193: key lanes fire
in `Mode::Edit`; the theater/preview facades own their two keys). The
**modal set** = grid/menu/dialog/actions all closed (round 174).

| Key | Lane | Law | Gate | Round |
|---|---|---|---|---|
| `Tab` | pane flip | Setup ↔ Script (the ovals' twin) | focus, dialog closed | 179/180 |
| `←` `→` | cast cycle | walk the cast vec; scrolls the strip window, LIGHTS the walked frame | focus | 172/182/197 |
| `⇧←` `⇧→` | strip window | slide the seven-slot window (cast > 7) | focus | 182 |
| `Enter` (strip) | strip enter | open the design grid for the vec position | modal set | 174/183 |
| `Del` (strip) | strip delete | strike the lit slot; the successor rides lit | focus | 176 |
| `a–z` (strip) | type-ahead | seek law (166) forward-cycling; window follows the hit | modal set | 177/182 |
| `[` `]` | scene cycle | walk the six slots; the row law + pane relink | focus | 175 |
| `⇧[` `⇧]` | block jump | hop a tens block; row clamps 0..=90 | focus | 181 |
| `Enter` (scene) | scene enter | flip the pane to Setup (the oval's twin) | focus; cast lane consumes first | 178 |
| `⇧↑` `⇧↓` | pose cycle | walk the design's `pose_ids`; `apply_pose` | modal set | 188/189 |
| `↑` `↓` `PgUp` `PgDn` | pane select | row select + Make-Visible top-align (r = idx − top: any walked row not already at the pane top lands AT the top, walk-up slides the window up; r = 0 only at the top); page steps the pane fit; reports `script row N → head` | pane+mode | 157/159/192/201/204 |
| `⌘X` `⌘C` `⌘V` | pane census | Mac keystroke law on the edit zone | pane+mode | 162/192 |
| Backspace | pane step-up | classic list-control law: walks the selection UP a row | pane+mode | 163 |
| `a–z` (pane) | pane type-ahead | seek the next row whose head matches, FORWARD-CYCLING from sel + 1 (wraps to 0) | pane+mode | 163 |
| `Enter` `Esc` (dialog) | dialog keyboard | default button / cancel (System 7) | dialog+mode | 167/193 |
| `↑` `↓` `Enter` `Esc` (menu) | popup keyboard | purple-band walk; `MenuItem` dispatch | menu+mode | 165/193 |
| `←` `→` (bar) | bar step | System 7: step the open column, wrapping apple→File→Edit→Online | menu+mode | 195 |
| `F10` | bar opener | open the File column (the click law); zero-mouse bar entry | modal set+mode | 196 |
| arrows `Enter` (grid) | picker keyboard | cell walk + type-ahead; Enter stages the highlight | grid+mode | 164/166/193 |
| `↑` `↓` `Enter` `Esc` `Del` (actions) | actions popup | pose-list walk; Enter applies; Del disarms | actions+mode | 168/170/193 |
| `⌘Z` | undo toggle | last-insert record (one slot, index-keyed); the swap relinks + reports (205); structural arms (remove, both moves) INVALIDATE the slot — the record rides the OLD doc (212, the 589/692 law) | unconditional (⌘-chord law) | 160/205/212 |
| `⌘N` `⌘O` `⌘S` | file ops | MENU 129's items (live since 140) | unconditional | 140 |
| `⌘W` `⌘Q` | close lane | MENU 129's W/Q bytes: unsaved → the 131 alert, else close | unconditional | 169 |
| `Space` | theater pause | TRUE freeze: head + tape stop (audio: the cpal stream; silent: sync gate + wall re-anchor 209b); resume continues from the frozen position | Theater/Preview | 190/191/209 |
| `←` `→` (paused) | theater scrub | ONE frame per press, stepped predicate gates step + report together (211: → at the frame tail is a no-op; simultaneous arrows no-op) — a VIEWING lane: resume snaps the head to the resumed tick's frame (tape-seek is a future round) | paused, frames non-empty, Theater only | 208/209/211 |
| `Esc` (facade) | leave facade | back to the editor | Theater/Preview | 190/191 |

Gate column: `+mode` = the round-192/193 mode axis (Edit only) on top
of the named gate; rows naming only `focus` ride the same axis through
their shared predicate (`strip_owns` / `cast_owns_arrows` /
`pane_owns_keys` all open on `Mode::Edit`). A lane change updates
this row and the PROGRESS.md round row together.

Laws worth repeating: status lines ride every lane (the status law,
round 180); the strip clicks LIGHT the wells (187) and the doc swap
releases them (173/184); a modal left open at theater entry keeps its
state — only the key lane is mode-scoped (193).
