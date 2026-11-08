# SRC2-PORT — the src2 → Rust port campaign ledger

**Mandate (owner, 2026-11-07):** port the src2 project to Rust until it is
ALL REPRESENTED. src2 is the byte-identical BCC/TASM reconstruction
(`src2/SUMMARY.md`: all three link products rebuild to the shipped MD5s),
so its `app/` C sources are ground truth — every subsystem (mood, eyes,
head, mouth animation, script editing, chrome, roster) ports from them,
not from guesswork. Visual glitches in the wireframe-era chrome resolve
by porting the real code.

## Convention

- One port item per src2 function, mirroring the PROGRESS.md function
  table: cite the src2 module (`src2/app/XY####.CPP`, gid/ord/offset)
  the law came from. Where the port already derived the same law from
  evidence (golden frames, corpus, disasm), RECONCILE: the src2
  formulation wins for SEMANTICS; corpus/golden gates stay.
- Ported Rust carries the same behavior: integer/wrapping arithmetic,
  no invented defaults; unpinned fields stay `[VERIFY]`.
- Every lane lands: module(s) + gates + a coverage table (src2 fn →
  port symbol) appended here. Gates stay green; no commits from lanes
  (the orchestrator integrates).

## Inventory (src2/app: 337 modules, 41,406 lines)

| Band | Product | Modules | Lines | Subsystem (header evidence) |
|---|---|---|---|---|
| 0x10b8 | MAIN16 | 26 | 1850 | sprite ctor/dtor + MenuEntry + scene composition |
| 0x10c0 | MAIN16 | 17 | 1752 | MenuItem classes + ResProxyLoad |
| 0x10c8 | MAIN16 | 12 | 1795 | resource/cast/scene band |
| 0x10d0 | MAIN16 | 33 | 5128 | the engine core (largest band) |
| 0x10d8 | MAIN16 | 8 | 1127 | sprite + the 0x46-class |
| 0x10e0 | MAIN16 | 12 | 1010 | menu-base + stage |
| 0x10e8 | MAIN16 | 18 | 1577 | the actor band (face/mood/pose) |
| 0x10f0 | MAIN16 | 6 | 708 | world + stage-prop |
| 0x10f8 | MAIN16 | 20 | 1476 | cast-list + script- editor |
| 0x1100 | MAIN16 | 22 | 1702 | text-cache/state + sound/wave |
| 0x1108 | MAIN16 | 25 | 1729 | THE TEXT band (list, dump, of) |
| 0x1110 | MAIN16 | 14 | 1283 | actor + sound + script |
| 0x1118 | MAIN16 | 4 | 495 | ? |
| 0x1120 | MAIN16 | 12 | 1741 | world + walk + thing |
| 0x1128 | MAIN16 | 9 | 1442 | Script/ + DynArray |
| 0x1130 | MAIN16 | 7 | 605 | script exec (Arm/Step/CmdExec) |
| 0x1138 | MAIN16 | 8 | 1250 | actor + cast |
| 0x1140 | MAIN16 | 4 | 335 | ? |
| 0x1148 | MAIN16 | 5 | 402 | ? |
| 0x1150 | MAIN16 | 2 | 453 | setter/handler |
| 0x1158 | MAIN16 | 10 | 2317 | menu relay + big gate + cell trio |
| 0x1160 | MAIN16 | 6 | 1098 | text-list + clipboard + dispatch |
| 0x1168 | MAIN16 | 5 | 589 | ? |
| 0x1170 | MAIN16 | 9 | 1468 | grow pair + select |
| 0x1178 | MAIN16 | 8 | 1381 | trio-3 |
| 0x1180 | MAIN16 | 2 | 449 | world-info |
| 0x1188 | MAIN16 | 3 | 835 | THE COMMAND |
| 0x1190–0x11b8 | MAIN16 | 5 | 708 | sprite-class + tails |
| 0x1008–0x1058 | HH16 | 11 | 4379 | EXE: module-utility, DDEML, scene-effects, window/clipboard, THE EDITOR (0x1058, 2518 ln), animation band (0x1030) |
| 0x10b0–0x1140 | HH16 | 11 | 860 | EXE sprite/menu/window bands |

## Waves (owner-priority order)

- **Wave 1** (landed 2026-11-07; the flash quota killed the lanes mid-flight
  and the orchestrator integrated the salvage): A textlist + script_exec
  (0x1108+0x1160+0x1130), B actor (0x10e8+0x1110+0x1138+sprite), C chrome
  (0x10c0+0x10e0+0x1158+HH16 0x1058) — 5,624 lines in-tree. D roster
  relaunched. Test gates + coverage tables land with wave-2 rounds.
- **Wave 2** (running): D cast roster/pose icons/flip
  (0x10c8+0x10f8+HH16 0x1030+FD07BA); GUI integration — the script pane
  driven by the textlist laws (typing, cursor), pose icons/flip from
  roster; test gates over the wave-1 models (mock Sys/ChromeHost hosts).
- **Wave 3**: engine core 0x10d0 + command 0x1188 + world/thing
  (0x1120+0x10f0+0x1180); remaining bands to full coverage, the coverage
  table closed with zero unmapped functions.

## Coverage tables

(lanes append here)

### Round 50 — wave 2 lane D: the cast roster (`hwh-logic::roster`, 1520 ln)

Bands MAIN16 0x10c8 (cast MEMBER), 0x10f8 (cast LIST = the roster object),
HH16 0x1030 (`DH0000`, the animation band's list/pose-record members) and the
derived pose-icon/flip laws. Seam: `RosterSys` (the C's far-call imports,
every cite kept) + `Tally` (the DGROUP 0x10 gInstCount/gTally cell, shared
with `textlist`).

| src2 function (module, gid/ord/offset) | Port symbol | Notes |
|---|---|---|
| 0x10c8 `EC1354` fn13 `CastNew` @ 0x1354 (435 B) | `roster::cast_new` | 0x64 record; adopts the two source lists at +0x44/+0x54; the ds:0x1e40 space-skip fmt append; the 30-entry (+0x1e) line clamp then SyncLen (DynListPurge); `CastInit(this, 0x11, CastCount())`; gInstCount += 1 on ALL paths |
| 0x10c8 `EC1354` fn14 `CastFree` @ 0x14f1 | `roster::cast_free` | tally −1 → null test → the vt pair stores (0x1f93 / 0x1fef) → DynListDtor(+0x54) THEN (+0x44) → `CastDrop(p, 0)` → flag bit 1 FarFree |
| 0x10c8 `EC1354` fn15 `CastDup` @ 0x1519 | `roster::cast_dup` | src given → it IS the result; else alloc(0x64) + the ctor off `this`'s own slots, then the −0x15 (21) refund for the ctor the dup path priced; `CastBind(res, p)` + the two adopts |
| 0x10c8 `EC1354` fn16 `CastFieldSet` @ 0x156d | `roster::cast_field_set` | appends the scratch cell into the SOURCE's name (+0x44) first, then the record's OWN list base (+0) — the record IS-A text list — then EntryRelease(base, 2) + the +4 price |
| 0x10c8 `ED1814` fn17 `CastTextLoad` @ 0x1814 (269 B) | `roster::cast_text_load` | DynListFetch(+0x54 LINE) and (+0x44 NAME) → RecFmt(ds:0x1e42, tag 0x11) pushes the LINE FIRST then the NAME (the arg order is the law; the grammar cell is unpinned [VERIFY]) → the result is adopted into the record's base; the fetched objects ObjDrop (the tally ladder) + delete; fh < 0 → the ds:0x1a05 pair |
| 0x10c8 `EG1CA2` fn25 `CastImport` @ 0x1ca2 (318 B) | `roster::cast_import` (+ `RecWord8`, `import_arm`) | the two 31-byte DGROUP templates 0x1e00/0x1e20 → ScanFields(ds:0x1e52) fills them → adopt into +0x44/+0x54 → the normalize-then-refetch law re-fetches and re-adopts; nf != 3 → the ds:0x19d1 pair (the C continues) |
| 0x10c8 `EB0B10` fn09 `CacheLoad` @ 0x0b10 (1219 B — the segment's biggest) | `roster::cache_load` (+ `CacheLoad` frame state, `Rec34`, `Rec31`) | SceneRec[+0x66] handle; the RecSeek flags (1 = the +0x1e window fits, hi = pos + 0x1d; 2 = pos == hi; 4 = the record is untyped; 8 = `!RecIsEmpty(l2)`, i.e. l2 EMPTY [VERIFY the C's naming]); the 0xfa tag-run loop ((WORD)(int)(signed char) compare, the NUL/CR/LF terminators, index 0x1e never read); the Rec34 17-word build in the C's scrambled store order; ThingRefAdd → the line string (no free — the law); flags == 0 → `new ThingRefObj(0xd1, &l1, &l2, flags)` with the in-arm −0xb, else `new SceneObj(0xd2, flags)` with −7; gCache put/drop (+ObjDrop)/armed-delete/zeroing; the scope-end dtors l2 THEN l1 |
| 0x10c8 `ZH0048` / `ZI1124` (band 0x10c8) | represented — product twins | `ZH0048` = unit 1 of ZH (21 units), `ZI1124` = ZI unit 8: the same cast-member unit list carried for the twin product (the census: the Z-tables mirror the G/HH tables' unit lists); no new functions to port |
| 0x10f8 `HH025C` fn03 `CastNew` (the LIST) @ 0x025c | `roster::cast_list_new` (+ `CastList`) | FarAlloc(0x37); CastClear19(+0x27); the (0x1990, sel) vt pair; **CastSubNew(+0x17, 5L) = THE FIVE WELLS**; ListNew33(+0x27, 5L); +0x23 = 0x80, +0x15 = 0; tally +1 |
| 0x10f8 `HH025C` fn04 `CastFree` (the LIST) @ 0x02f0 | `roster::cast_list_free` | tally −1 → null test → the vt pair → the di<5 walk `CastCellGet(+0x17, di)` → each well's slot-0 release → the row list's slot-0 → ListRelease33(2) → CastSubRelease(+0x17, 2) → CastRelease19(+0x27, 0) → flag bit 1 FarFree |
| 0x10f8 `HH025C` fn29 `CastSubNew` (SELF:0x1aed) | `roster::cast_sub_new` (+ `SubCell`) | the 0xc header (ListInit33, +4 = 0, tally +1) + `HAlloc1(n*16 + 4)` (null → the ds:0x2285 assert) + `HInit1(h, 0x10, n, ds:0x215, ds:0x348)` |
| 0x10f8 `HH025C` fn27 `CastSubRelease` (SELF:0x1a09) | `roster::cast_sub_free` | tally −1 → null test → `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)` → Release51(p, flag) |
| 0x10f8 `HH025C` fn28 `CastCellGet` (SELF:0x1aab) | `roster::cast_cell_get` | THE CELL STRIDE `*(es:bx+8) + idx<<4` (16-byte cells); the `count > idx` assert polarity ([VERIFY] the `ja` form — over-range asserts, the walk's last index does not) |
| 0x10f8 `HI03CC` fn05 `ScriptIdGet` @ 0x03cc | `roster::script_id_get` | `ScriptSub::Get(4, ds:0x110c)` on the DGROUP 0x110c script window handle |
| 0x10f8 `HI03CC` fn06 `ScriptIdPut` @ 0x03e6 | `roster::script_id_put` | the same kind-4 slot, Put arm |
| 0x10f8 `HO0978` fn14 `CastDump` @ 0x0978 (+ `ZQ0048` = the twin's unit 1) | `roster::cast_dump` (+ `PickerRow`, `picker_rows`, `RowRec`) | THE ANIMATION-SELECTION SCREEN's rows: the ds:0x2220 head flush, per row the ds:0x2229 flush of (len, end = start + len, start, row), the ds:0x2252 tail flush; the row list (fn03's 5-row list) walked `count > r`, each cell's record read +4 (len) / +8 (start) via ListFetch24b |
| HH16 0x1030 `DH0000` gid 0x1030 ord 7 fn [0x0000,0x007a) (122 B) | `roster::ord7_list_dtor` (+ `Ord7List`, `Ord7Node`) | THE LIST DTOR WALK: while the head slot is non-null → node +0 → release3 (the slot-5 vtable release) → node +6 = 0 → node +0 = 0 → the head takes node +6 → m += 1; then the head zeroing + the Release51(3) tail |
| HH16 0x1030 `DH0000` fn [0x0f3e,0x1305) (967 B, 20 long-jccs) | `roster::animation_selected` (+ `ord7_state_cmp`, `AnimRec`) | THE ANIMATION/POSE STATE COMPARE: gate 1 the bound-record (+0x22) pair against the candidate's (+0xc/+0x24); gate 2 the 17-word walk of the candidate's word array vs the state's, the `0x3205` short compare selecting the LONG (1A) or SHORT (18) stride |
| HH16 0x1030 `DH0000` fn [0x1f4f,0x1f64) (21 B) | `roster::ord7_stub` | the SIB-x9 no-op member (the C's return 0, no locals) |
| HH16 0x1030 `DH0000` ordinals 1-6, 8-13 (12 members) | GAP — the animation round | the animation ctor/arm ladder of the same TU (`AnimRec`'s producer); scheduled with the remaining HH16 0x1030 functions |
| 0x10d8 `FD07BA` fns 23-27 (SpriteNew/Free/Dup/Fmt/Join) | RECONCILED — `hwh-logic::actor` (lines 979-1100, `sprite_*`) | the 0x46-class family already carries these five (with the seg9 SpriteInit/Drop/Bind seams and the fn28 class-id getter); roster builds ON actor's model, no duplication |
| derived: the POSE THUMB icon family (the filmstrip the GUI draws) | `roster::filmstrip`, `pose_icon`, `icon_cel`, `icon_cel_selected`, `pose_ids`, `design_pose`, `design_of`, `facing0` | the design's authored POSE ids ascending ARE the wells (census: FOUR on every one of the 22 designs, ids 0..3, `x = pose + 1` on all 88 POSE rows); the icon cel id = design·1000 + x·50 + 56, the RED SELECTION BAND at +1 (the +56/+57 pair, cel_resolution.rs); `facing0` = ACTR word 11 (`hwh-assets::cast::Actr::facing0`) |
| derived: THE FLIP LAW (the flip button) | `roster::flipped`, `flip` | mirrored ⇔ `facing != facing0` ("the FLIP is the MIRRORED IMAGE of the same cel" — cel_resolution.rs law 4); the flip re-stages the SAME cels, the twin lives at +50. Census: ACTORS1 (designs 1-10) author ONE facing per design = the facing0 complement (facing + facing0 = 3); ACTORS2-4 author facing 0 on poses 0-2 and facing 2 on pose 3 (designs 14/19 author 0 there) — Lilly's pose-3 well (facing 2 = facing0 2) is the single unmirrored icon |

Reconciled owners: `hwh-assets::cast` (the ACTR/POSE/EXPR wire decode —
roster READS `CastDb`), `cel_resolution::pose_thumb_sel` (the icon arm:
`pose_thumb_sel(design, pose, flipped, selected)`), `actor::CastRow`/LS0DB2
(the engine's cast list — a distinct C class from the editor's roster
object), `textlist::TextList` (the +0x44/+0x54 list type and the record's own
base; roster's helpers are the C's Entry*/List* externs over it).

Gates (this round's own): `tests/roster.rs` 18 gates — 14 over the C ports on
a mock `RosterSys` (the ctor/dtor field arithmetic, the adopt/space-skip/clamp
laws, the RecFmt arg order, the ScanFields template fill, the CacheLoad
tag-run + flags + both arms, the five-well ctor/dtor, the cell stride and
assert polarity, the script id, the picker dump, the ord-7 walk, the state
compare) + 4 corpus gates (the four-well filmstrip on all 22 designs, the
icon/selected cels and the flip law against the RF art, the facing0 census).

### Round 51 — wave 2 GUI integration (`hwh-editor-gui` + one `hwh-editor::doc` setter)

Integration round: no new src2 functions ported — three owner-facing
behaviors wired over laws already ported (carriers cited; semantics
reconciled against the src2-formulated laws where they exist).

| Behavior (the owner's click) | Port symbol | Law carrier (cite) |
|---|---|---|
| Script pane typing (click → live TextEdit → `Para::set_text` → dirty) | `hwh-editor-gui/src/app.rs` — `EditorApp::{script_sel,script_edit}`, `atlas_width`, `pane_wrap_rows`, `script_blocks`, the `script-edit-zone`, `dispatch_hit`'s `ScriptPane` arm | `.hhi` TEXT LAW + line-unit split (doc.rs ← hwh-hhi writer/parser); pane draw/wrap law (hwh-host::editor_ui `draw_script_pane`/`wrap_rows`/`script_fit`, editor-03 golden); poison law `validate_display_text` (LF structural — Enter is not a paragraph break) |
| Pose wells: real per-design pose art + the +57 red band on the current pose | `app.rs` `refresh_chrome` pose wells (`pose_ids`, `pose_key=(design,facing,pose)`, `pose_thumb_sel`), `dispatch_hit` `PoseThumb` | cast DB POSE rows (`hwh-assets::cast`); `CelResolver::pose_thumb_sel` (+103/+56/+57 cel family, cel_resolution.rs); cross-checked vs `hwh-logic::roster::filmstrip` (corpus: ids 0..3 all 22 designs, x=pose+1 — the roster lane's src2 cast-list port, 0x10c8/0x10f8) |
| Flip = mirror toggle, survives save | `app.rs` `dispatch_hit` `FlipBtn`; `hwh-editor/src/doc.rs` `PlayDoc::write_facing_op` (NEW — the missing op-4 setter) + `set_member_stance` | +50 mirror arm ⇔ facing ≠ mat_facing (state.rs `ActorState::armed`, MAIN16 `1050:1fd7`); op 4 `slot facing` (state.rs op table); the write is `move_member`'s authority law verbatim (rewrite last at/after restage, else append — doc.rs); `from_play` applies op-4s (the existing import law) |

Gates (this round's own): `--nogui` prints six PASS lines including the
three new round-trips (script-typing, flip 0↔1 both ways, pose-click
storing the design's own POSE id — each through a full serialize/
re-parse on an op-18-staged doc).

### Round 52 — wave-1 test gates (mock hosts)

Gate round: no new src2 functions ported. The wave-1 ports get mock hosts that
record every extern call (canonical `name(args)` — far pointers as `seg:off`,
far strings as the C's NUL-terminated text, struct refs by their leading tag
field) and hand out scripted FIFO returns, so each gate asserts the C's
observable: the field value, the CALL ORDER, the counter arithmetic.
Hosts: `actor::Sys` (`MockSys`), `script_exec::ScriptHost` (`MockScript`),
`textlist::{PaneHost, PropHost, Ord33Host, TextApi}` (`MockPane`/`MockProp`/
`MockOrd33`/`MockTextApi`), `chrome::ChromeHost` (`MockChromeHost`, whose
`FarAlloc` allocates from the machine's own `Heap` so the C's `dx:ax` ctor
write-backs land where the gates read them).

| Gate (test file) | src2 law pinned (module, in-span offset) | Port symbol |
|---|---|---|
| `src2_models::gates::actor_create_*` | LQ02D2 fn6 ActorCreate: the compensating gInstCount ladder 1 − 1(0x0407) − 0x19(0x067a) − 8(0x0717) + 1(0x0745) = −33; the 16-extern ctor order; the 0x1c-byte API record at ds:0x295a and the +0x0a/+0x0c = 14/2 pair Op2_0dba consumes; the header-pinned wipe block 0x0538-0x0632 | `actor::actor_create` |
| `actor_destroy_*` (2 gates) | LQ02D2 fn7: `--gInstCount` at 0x07e0 BEFORE the 0x07e6 null test; the refund law `EhTally55(refund) → vt[0](3) → field = 0` applied +0x66 @ 0x0867, +0x6a @ 0x092b, +0x2c @ 0x098f; the four `vt_arr4` releases (0x0881/0x0899/0x08b1/0x08c9) between the pair and script refunds; the dtor tail 0x09a5-0x0a45; flag&1 → FarFree 0x0a59 | `actor::actor_destroy` |
| `actor_spawn_*` (2 gates) | KQ0BEB fn12: Find5 → OrdPut5(key) → alloc(0xa) → Load12 → Get12 → Count12 → Poly12 → Bond12(h, 0) → (bond+8) → src+0x3b → src+0x39 → OrdPut5(elem) at the scene's +0x44; the duplicate-key DG_25C4 assert | `actor::actor_spawn`, `actor::SpawnElem` |
| `actor_kill_*` | KQ0BEB fn13: Find5 → Fetch18 → Remove5 → Remove5R; the miss arm's DG_25EF assert | `actor::actor_kill` |
| `menu_entry_init1_*`, `menu_entry_init_key1_*`, `sprite_join_*` | ZM0048/LR0A6F + FD07BA fn27: `EntryQuery → EntryInit10(found|default) → EntryRelease(2)`; the +4 Tally a dead local; SpriteJoin's dead middle format arg (FD_FMT_E2 pushed, never read — the mock sees the key `src+0x2c`); the join's `EntryRelease(temp, 2)` last | `actor::{menu_entry_init1, menu_entry_init_key1, menu_entry_init_list1, sprite_join}` |
| `textlist_init_*` | NT02EC fn3 TextListInit: TXT_VT (0x1de) stamp + exactly +1 on the shared gInstCount per construction | `textlist::TextList::init` |
| `clip_paste_*` (3 gates) | NT02EC fn5 ClipPaste: the empty-clipboard epilogue; ARM A's ladder with the −4 quirk landing AFTER the init's +1 (net 100+1−4); ARM B's LF-strip/CR-keep + Ord34End1 re-deriving len from the kept bytes | `textlist::Pane::clip_paste` |
| `prop_new_*`, `prop_free_*` | seg4:0x1642 PropNew / PropFree: PropLoad's success path −1 nets the ctor's +1; release33 −1 in the tally's low word vs `add_tally +1` in its +0x02 word; the flag-3 `MenuCell3c6c2` release; the null arm decrements and calls nothing | `textlist::{Prop::free, prop_new}` |
| `script_ctor_and_release_*` | ST025C fns 3-5: the 0x798 stamp on ctor AND release, tally +1/−1, `vt_free2(re-stamped object, 0)`, flag&1 free | `script_exec::{Script::new, script_release}` |
| `script_arm_*` (2 gates) | SB0360 fn06 ScriptArm: the `api_400(…, ds:0x2949)` banner, sel 0/3, the `gExpr = [[0x4f50]] → [0x6a]` handle (0x4f50006a) threading ArmCount/ArmItem, `vt_put4(0xc7, sym)` per item then `vt_set4(cursor)` (the 0xffff wrap), the step ladder's double `step_use` around `step_stage(ds:0x2956)`, `vt_finish5(5)` then the unconditional `step_dispose2(2)` | `script_exec::Script::arm` |
| `script_cmd_exec_*` (4 gates) | SX0454 fn07: E4's gScriptIdx decrement + the bit-15 SIGNED jl/jg on the WORD index; the DONE arm's `api_2d4 → api_400(…, ds:0x2944) → api_400(…, ds:0x294e) → api_2bc(1, 1, 0, 0xffff, 0xffff, p+0x1a) → get5 → set3`; E5 routes doneFlag through ExpressionCompile; the e==0x63 / type∉{1,2} tail arms call nothing | `script_exec::script_cmd_exec` |
| `script_stop_*`, `script_optimize_*` | ScriptStop's `api_400` with the GLOBAL handle pair; SO05A8 fn08's signed (bit-15) gate on `p->+0x16` and the dispose that runs OUTSIDE the gate (0x06ae) | `script_exec::{script_stop, script_optimize}` |
| `chrome_models::gates::menu_item_*` (6 gates) | band 0x10c0 (MD03EF / ME1A10 / MF07A4): `News(0x14) → MenuBaseInit18d → vt stamp → gInstCount +1`; MenuItemCtor's 0x1a2a stamp + pinned id/thing cells; Dtor's decrement FIRST, base re-stamp, flag&1 FarFree only; DtorEx's owned-cell tally refund and `DeleteObj(cell, 3)` through slot 0; the ctor/dtor round trip netting the instance counter and the node registration | `chrome::band_10c0::{MenuItemBaseCtor, MenuItemCtor, MenuItemDtor, MenuItemDtorEx}` |

Gates (this round's own): workspace 603 passed / 0 failed / 29 ignored; clippy
0 warnings on all targets; `hwh-play demo.hhi --first-shot-check` PASS.

### Round 57 — the cast picker's design art grid (`hwh-editor-gui`)

GUI integration round: no new src2 functions ported — the cast picker's
slot click becomes the C's cast-screen art grid over laws already in the
tree (the round-51 pattern).

| Behavior (the owner's click) | Port symbol | Law carrier (cite) |
|---|---|---|
| Slot click opens the design grid (one cell per ACTR design 1..22, 4×6, stance art 2× + name, red frame on the slot's design); cell click stages + closes | `hwh-editor-gui/src/app.rs` — `EditorApp::{design_open, design_icons, design_tex, design_anchor, open_design_picker}`, the `design-picker` Window block, `dispatch_hit` `CharacterThumb`, `stance_icon_rgba`; `HWH_EDITOR_PICKER_PROBE` seam | the pose-icon cel family (`CelResolver::pose_thumb` ← `roster::icon_cel`: id = design·1000 + x·50 + 56, round-50 census: four POSE rows on all 22 designs, x = pose+1); ACTR names/voices (`hwh-assets::cast`); the red selection law (`RED_RGB` ← the +56/+57 pair, cel_resolution.rs); staging = the CastBtn path verbatim (`add_cast_member`, round-51 wiring) |

Cast order correction pinned: CastDb designs 1..22 = Larry, Sid,
Tiffanie, Artie, Charlotte, Chuck, Billie, JJ, Bev, Lucille, Gus (11),
**Lilly (12)**, Matt, Jenny, Susan, Gary, Ruth, Glenn, Baby, Stella,
Anna, Ed — Lilly is design 12, not 1; the grid keeps design order (the
DB is the law).

Gates (this round's own): `cargo test -p hwh-editor-gui` ok; clippy
`-p hwh-editor-gui --all-targets --release` 0; `--nogui` OK; probe
frame `/tmp/pk.png` = the 4×6 art grid.
