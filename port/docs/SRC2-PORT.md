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
| 0x1118 | MAIN16 | 4 | 495 | list core + object + CHK farm + resource (ord 36) |
| 0x1120 | MAIN16 | 12 | 1741 | world + walk + thing |
| 0x1128 | MAIN16 | 9 | 1442 | Script/ + DynArray |
| 0x1130 | MAIN16 | 7 | 605 | script exec (Arm/Step/CmdExec) |
| 0x1138 | MAIN16 | 8 | 1250 | actor + cast |
| 0x1140 | MAIN16 | 4 | 335 | the four DynArray instantiations A-D (ord 41; + HH16 seg-41 slot shims) |
| 0x1148 | MAIN16 | 5 | 402 | the event band (scanner/register/field/tail + the MenuEntryInit trio) |
| 0x1150 | MAIN16 | 2 | 453 | setter/handler |
| 0x1158 | MAIN16 | 10 | 2317 | menu relay + big gate + cell trio |
| 0x1160 | MAIN16 | 6 | 1098 | text-list + clipboard + dispatch |
| 0x1168 | MAIN16 | 5 | 589 | the picker/pair classes (the 0x894-class + trio-2 + the 0xd1b pair — round 68) |
| 0x1170 | MAIN16 | 9 | 1468 | THE SCENE OBJECT (the selector: hit/select/grow/scroll over the 0xea scene — round 68) |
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
| 0x10c8 `EC1354` fn14 `CastFree` @ 0x1507 (144 B) | `roster::cast_free` | tally −1 → null test → the vt pair stores (0x1f93 / 0x1fef) → DynListDtor(+0x54) THEN (+0x44) → `CastDrop(p, 0)` → flag bit 1 FarFree |
| 0x10c8 `EC1354` fn15 `CastDup` @ 0x15bb (259 B) | `roster::cast_dup` | src given → it IS the result; else alloc(0x64) + the ctor off `this`'s own slots, then the −0x15 (21) refund for the ctor the dup path priced; `CastBind(res, p)` + the two adopts |
| 0x10c8 `EC1354` fn16 `CastFieldSet` @ 0x1706 (138 B) | `roster::cast_field_set` | appends the scratch cell into the SOURCE's name (+0x44) first, then the record's OWN list base (+0) — the record IS-A text list — then EntryRelease(base, 2) + the +4 price |
| 0x10c8 `ED1814` fn17 `CastTextLoad` @ 0x1814 (429 B) | `roster::cast_text_load` | DynListFetch(+0x54 LINE) and (+0x44 NAME) → RecFmt(ds:0x1e42, tag 0x11) pushes the LINE FIRST then the NAME (the arg order is the law; the grammar cell is unpinned [VERIFY]) → the result is adopted into the record's base; the fetched objects ObjDrop (the tally ladder) + delete; fh < 0 → the ds:0x1bbf RecFail10 cell (round 139; its ErrBuild7 far lit is 0xffff:0x1bf3); the 0x019a9 `+= 4` is the DEAD [bp-0x1e] local, `+0` on the shared cell (the cast_field_set convention) |
| 0x10c8 `EG1CA2` fn25 `CastImport` @ 0x1ca2 (745 B TRUE) | `roster::cast_import` (+ `RecWord8`, `import_arm`) | the two 31-byte DGROUP templates 0x1e00/0x1e20 → ScanFields(ds:0x1e52) fills them → adopt into +0x44/+0x54 → the normalize-then-refetch law re-fetches and re-adopts; nf != 3 → the ds:0x19d1 pair (the C continues) |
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
| HH16 0x1030 `DH0000` gid 0x1030 ord 7 fn [0x0000,0x007a) (122 B) | `roster::ord7_list_dtor` (+ `Ord7List`, `Ord7Node`) | THE LIST DTOR WALK: `p = lst->+4; lst->+4 = 0` (the store lands on the REAL record — `rec_take_head`); per node: next = p->+0x17, p->+0x1b = 0 (the PREV), p->+0x17 = 0, the release vcall slot 0x1c with (m, lst, node->+0x14); while p != 0 |
| HH16 0x1030 `DH0000` fn [0x007a,0x00d0) (86 B, fx 3) | `roster::ord7_list_new` | THE NODE-LIST CTOR: null lst → FarAlloc(8) (ord1:0x415e), the vt pair (0x1fcd — the write-site FIXUP; the file bytes carry pre-reloc 0x1fd5), +4 = 0, tally +1 on ALL paths (the `or ax,dx` failure arm skips the init, not the inc) |
| HH16 0x1030 `DH0000` fn [0x00d0,0x0126) (86 B, fx 3) | `roster::ord7_list_free` | THE LIST FREE (the list vt's slot): tally −1 FIRST, the vt reset, the fn-0000 walk, `flag & 1` → FarFree (ord1:0x40be) |
| HH16 0x1030 `DH0000` fn [0x0126,0x0177) (81 B) / [0x0177,0x0225) (174 B) / [0x0225,0x0260) (59 B) | `roster::ord7_list_insert` / `ord7_list_unlink` / `ord7_list_move` | the node family: insert-at-head (node->+0x17 = head, oldhead->+0x1b = node, head = node); unlink (the prev==0 head arm vs the mid arm `prev->next = node.next` / `next->prev = node.prev`, then the node zeroes); move = unlink(src, node) then insert(dst, node) (the C's call order 0x177-then-0x126) |
| HH16 0x1030 `DH0000` fn [0x0260,0x03cb) (363 B, fx 3) | `roster::ord7_anim_new` (+ `ANIMREC_CB`, `anim_ladder_defaults`) | THE ANIMREC PRODUCER (`AnimNew`): FarAlloc(0x59) — the BCC class **AttrListEl** (RTTI string @0x1f6b, descriptor size word @0x1f7b); the fn-007a base ctor then the record vt 0x1fc1 (fixup); the seventeen-word ladder in the C's store order (0,0,0,−1,−1,−1,0,**9**,0,0,0,0,0x32=0,0xffff@0x34,0xffff@0x36,1@0x38,1@0x3a); +0x10 = the CLASS arg; tally +1 |
| HH16 0x1030 `DH0000` fn [0x03cb,0x0557) (396 B, fx 4) / [0x0557,0x064d) (246 B, fx 4) / [0x064d,0x07b7) (362 B, fx 3) | `roster::ord7_anim_new_copy` / `ord7_anim_dup` / `ord7_anim_new_cell` | the three more ctors: copy (`src != 0` → the +0x1a ladder memcpy 0x22 bytes via ord1:0x480f, else the defaults; the tail zeroes +0x3c/+0x40/+0x10); dup (the ladder ALWAYS; **+0x40 slice and +0x10 class ride over**); cell (**+0x3c = the id arg**, **+0x40 = 1**, **+0x10 = 1** — the compare's class-1 gate); all tally +1 (and fn 0be4/1378/1b58 refund the ctor pair with `sub ss:[0x10], 2`) |
| HH16 0x1030 `DH0000` fn [0x07b7,0x081d) (102 B, fx 3) | `roster::ord7_anim_free` | THE RECORD FREE (the record vt's slot): tally −1, the vt reset, fn 1ee7 (the tracks), fn 00d0 ListFree(this, 0) — a SECOND −1 and the fn-0000 walk over the (already-stolen) +4 head, `flag & 1` → FarFree; invoked as the vtbl release `vtbl[0](rec, 3)` in fns 094a/0f3e/18e8 (the port dispatches directly [VERIFY carried — the slot-0 fixup target 0x1f7b sits inside the RTTI descriptor RUN (decoded 0x1f64..: the AttrListEl name string at 0x1f6b, descriptor data words — NOT a FUN), so the slot-0 word is a loader-supplied binding the static bytes cannot name; the polymorphic-twin law stays open) |
| HH16 0x1030 `DH0000` fn [0x081d,0x084a) (45 B) | `roster::ord7_bounds_set` | `rec->+0x12 = lo`, `rec->+0x16 = hi` — the ARM-ANCHOR pair the position getter reads |
| HH16 0x1030 `DH0000` fn [0x084a,0x08a7) (93 B, fx 1) / [0x08a7,0x0926) (127 B, fx 1) | `roster::ord7_insert_after` / `ord7_chain_unlink` | the +8/+0xc RECORD CHAIN: link (node->+8 = prev->+8, oldnext->+0xc = node, node->+0xc = prev, prev->+8 = node) and unlink (the fn-0000 walk over the record's own list first, then the neighbor splice, then the node zeroes); inlined again at 0be4/1378 |
| HH16 0x1030 `DH0000` fn [0x094a,0x0a10) (198 B, fx 6) | `roster::ord7_frame_band` (+ `ord7_release_block`) | THE FRAME BAND: the +8 chain walk — per record: save next, the fn-0000 walk (zeroes the record's own +4), the class-1 gate (`+0x10 == 1` → the seg15:0xb21 id release of +0x3c), then the release block: seg40:0x30b `release_count(rec, 0)` → the count joins the tally, EH 0xe, `vtbl[0](rec, 3)` (the record free), EH 6 |
| HH16 0x1030 `DH0000` fn [0x0a34,0x0bc0) (396 B true, fx 5, ARTIFACT: the 0x0baa walk end = the `0f 8f cb fe` long-jcc operand) | `roster::ord7_arm_new` (+ `ArmRow`) | THE ARM-CHAIN BUILDER: entry gate `count <= 0`; per pass FarAlloc(0x59) + fn 03cb from the 0x22-byte row at `table + cursor*0x22` (the −2 refund); the slice law: `delta = offsets[cursor] − *start`; delta > budget → the arm takes the budget and `*start += budget` (unless the row is −1: `*start = 0`, cursor stays); else the arm takes delta, `*cursor += 1`, `*start = 0`; `budget −= new->+0x40`; the fn-084a chain link; while `budget > 0` (the `jg 0xa76`); the port guards the table end (the C would read past it — [VERIFY] the real budgets never reach the −1 row) |
| HH16 0x1030 `DH0000` fn [0x0be4,0x0ed2) (750 B true, fx 12, ARTIFACT: the 0x0d9a walk end = the `04 89 56 ca` operand) | `roster::ord7_anim_split` | THE SPLIT (`AnimSplit(rec, pos)`): FarAlloc + fn 0557 from rec (the −2 refund), the x9 stub `(rec, −1)`, `new->+0x10 = 0`, the fn-084a chain link, `pos == 0` → the nine-word +0x50 tail memcpy + `rec->+0x58 = 0` (else `+0x40 != pos` → the same clear), the slice split, the arm re-anchor (`target = fn0ed2(rec) + pos − (target > 0)`, seg14:0xb6d seek (out = the arm offset) → seg14:0x14ba resolve → the `off + dir vs +0x1d` gate), `off > 0` → the arm's +0x3d clear, `off == 0` → the +0x2d marker, the avail stamping walk, the marker cycle, the stub again |
| HH16 0x1030 `DH0000` fn [0x0ed2,0x0ef6) (36 B) + run [0x0ef6,0x0f3e) (72 B — the fn's continuation) | `roster::ord7_anim_pos_get` | THE POSITION GETTER: the +0x12 anchor 0 → 0; else `arm_pos(anchor) + arm_off` — the run tail's seek seg14:0x138a + the `adc` add of +0x16 (the C's walk split the fn at its retf; the jne 0xef8 lives in the run) |
| HH16 0x1030 `DH0000` fn [0x0f3e,0x1305) (967 B, 20 long-jccs) | `roster::ord7_state_eval` (the full fn — compare + consume; `ord7_state_cmp` + `animation_selected` keep the picker's compare law, `AnimRec`) | THE ANIMATION/POSE STATE EVAL, fn-for-fn since round 64 (decode-cited; the [VERIFY] on the consumption half RETIRED). Compare half (0x0f3e..0x1121): the null bound (+0x08 → 0, al = 0); the +0x40 gate — the ladder runs only for `st->+0x40 != 0` or a non-class-1 bound (0x0f7f `jne 0x1121` skips the ladder for a slice-0 record over a class-1 cell); under the ladder `st->+0x10 == 1` (0x0f97) or `bound->+0x10 == 1` (0x0fa7) exits 0, then the SEVENTEEN words X = 0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24, 0x26, 0x28, 0x2a, 0x2c, 0x2e, 0x30, 0x36, 0x3a, 0x34, 0x38, 0x32 (0x34/0x38 AFTER 0x3a; **+0x32 IS the seventeenth, the last `jne` at 0x111d** — the round-61 phase render missed it, fixed to the bytes round 64). Consume half (0x1121..0x1305): `cur` = `bound->+0x12/+0x14` (the arm anchor), `avail` = `bound->+0x40`; the anchor match clears `st->+0x58` (0x1157) and — with `+0x16 == 0` — the arm's +0x3d run byte (0x1186); a nonzero `bound->+0x16` re-prices avail (`-= cur->+0x1d − bound->+0x16`) and advances `arm_next` (seg14:0xbf7, the fixups at 0x11b9/0x11ef/0x1220); the stamping walk marks `cur->+0x2d = st` while `avail > 0` (mark-then-subtract; the C walks into 0:0 at the chain end, the port stops — the fn-0be4 convention); the exact-boundary zero-size tail marks and skips the empty arms (0x122d); `st->+0x40 == 0` adopts the bound's ladder (the 0x22-byte memcpy, ord1:0x480f); `st->+0x40 += bound->+0x40` (0x128d); fn-08a7 unlinks the bound (0x129e); the release block (0x12b3 seg40:0x30b joins ss:[0x10], 0x12e0 the slot-0 vcall `(bound, 3)`); `mov al,1` → 1. Call sites: fn 1378's re-eval walk (0x1878) and fn 18e8's found re-eval (0x1ae4). The gid-0x1068 arm-object law behind the seams (round-64 decode): +0x08/+0x10/+0x14 far links, the +0x18 flag byte, +0x1d size (ctor FUN_1068_0000 zeroes +0x2d/+0x3d at 0x00bb/0x00d3), +0x2d marker, +0x3d run byte; seg14:0xb6d = walk +8 to the tail (one far arg), seg14:0x14ba = resolve(cell, pos, out, flag) — `*out = pos − acc` |
| HH16 0x1030 `DH0000` fn [0x1378,0x18c4) (1356 B true, fx 15, ARTIFACT / SEGMENT GIANT: the 0x1876 walk end = the `29 ff 76 ca` operand) | `roster::ord7_splice` | THE SPLICE: the slice walk to pos; `pos == 0 && prev` → back-step (right = the walked cur); `cur->+0x40 > pos` → the split (fn 0557 from the ARG rec, the −2 refund, the link, right = the carrier @0x143e); else right = rec->+8 (0x14b6 reads the ARG rec per the bytes; reached at any exact-boundary walk exit [VERIFY carried — the bytes are unambiguous, the C's intent unnameable]); the arm-anchor seek (+0x12/+0x16 + cur->+0x40, the `+0x1d` walk with the `== armend && next` re-check); the splice loop (`while len > 0`): the incoming chain's −1 slice sentinel takes the rest, `<= len` consumes whole (the chain cell rides over), else dup+trim; per piece the +0x12/+0x16 store, the boundary stamp, the armend advance + the stamping walk, the fn-084a chain link against right/prevarm; the tails re-anchor right and stamp the cycle; the leftover chain's head detaches (+0xc = 0); the fn-0f3e re-eval walk; returns the remaining chain |
| HH16 0x1030 `DH0000` fn [0x18e8,0x1af8) (528 B, fx 7) | `roster::ord7_range_delete` | THE DELETE RANGE: the slice walk to start; the partial first arm (start+len ≤ cur->+0x40 → trim, else acc += the removed width, len −= cur->+0x40 − start, cur->+0x40 = start), +0x58 = 0; the whole-arm loop (`cur2->+0x40 <= len`): `found`, the class-1 gate → seg15:0xa89 `(acc, +0x3c)` + seg15:0xb21 releases, acc += the slice, the mid-chain fn-08a7 + release block or the in-place empty (`+0x40 = 0`, `+0x32 &= 0xfeff` — ORD7_FLAG_RUN); the remainder trims; `found` → the fn-0f3e re-eval of the walked head. acc is the C's BY-VALUE accumulator (round 71, SRC2-ANIM-4: the callee adds into its own `[bp+0xa]` ARG cell at 0x1975/0x1a1a — `add dword ptr [bp+0xa], eax`, no deref — and the total dies at the retf; the sole caller seg14 fn [0x4703,0x4e4e) pushes the seed by value at 0x4e2e, discards the far return at 0x4e3d, and never re-reads the cell — no readback; port takes `acc: u32`) |
| HH16 0x1030 `DH0000` fn [0x1b58,0x1df3) (667 B true, fx 8, ARTIFACT: the 0x1d15 walk end = the `f2 89 56 ca` operand) | `roster::ord7_range_extract` | THE RANGE EXTRACT: `span = end − start`; the slice walk; `span == 0` → the position probe (back over the class-1 arms, a zero-slice dup returns); the class-1 boundary seed dup; the main loop (`while cur && (span > 0 || end == −1)`) — per piece a dup (the −2 refund) with `slice = cur->+0x40 − start` (clamped to span unless the −1 sentinel), `+0x32 &= 0xfeff`, the class-1 id re-dup'd via seg15:0xb49, the +8/+0xc chain onto `out` |
| HH16 0x1030 `DH0000` fn [0x1df3,0x1e95) (162 B) | `roster::ord7_anchor_map` | THE ANCHOR MAP: per chain record the inner `+0x1d` walk (`arm->+0x1d + walked <= total` — the arm cursor cell the C updates THROUGH the caller's [bp+0xa] slot), then `rec->+0x12 = arm`, `rec->+0x16 = total − walked`, `total += rec->+0x40` |
| HH16 0x1030 `DH0000` fn [0x1e95,0x1ee7) (82 B, fx 1) / [0x1ee7,0x1f4f) (104 B, fx 2) | `roster::ord7_track_set` / `ord7_track_free` | THE TRACK PAIR: set — a non-null +0x44 first runs the release, then `+0x44/+0x48/+0x4c =` the three args; free (the C's "tail band") — +0x44 → the seg15:0xb21 id release, +0x4c → **fn 094a over the stored chain**, then the cells zero |
| HH16 0x1030 `DH0000` fn [0x1f4f,0x1f64) (21 B) | `roster::ord7_stub` | the SIB-x9 no-op member (the C's return 0; invoked with (rec, −1) at 0be4's 0x0c51/0x0eb7 — the notification hook [VERIFY]) |
| HH16 0x1030 `DH0000` THE IMPORTER CENSUS (round 69, ticket SRC2-ANIM-3) | census gate — `tests/roster.rs::the_ord7_importer_census_is_pinned` | the wave-2 GAP row's "ordinals 1-6, 8-13 (12 members)" guess is CORRECTED with cite: HH16.EXE's NE entry table exports FOUR named ordinals (ord1 `WINNETSETUPDIALOGPROC` → seg2@0x0289, ord2 `SDLOGWINPROC` → seg34@0x0c02, ord3/4 mangled C++ → seg35@0x0c19/0x013f; entry bytes NE+0x5bb `04ff 01cd3f 028902 01cd3f 220c02 01cd3f 23190c 01cd3f 233f01 0000`, ordinals 5+ the unused bundle), NONE in seg 7 — the band's real "exports" are its inbound far fixups: **152 sites** (self 51, seg13/0x1060 scene-act 39, seg14/0x1068 arm band 36, seg15/0x1070 13, seg19/0x1090 10, seg31/0x10f0 world 3); segments 1-6 and 8-12 import ZERO. External fn surface 23 offsets / 95 sites (heaviest `anim_pos_get` 0x0ed2 ×21; the one `state_eval` caller is seg13@0x208c, `splice` seg14@0x31d3, `range_delete` seg14@0x4e39) + 6 data sites (0x1f64 ×2, 0x1f7b the AttrListEl descriptor ×3, 0x1fd9 ×1); internal-only: anim_dup 0x0557, insert_after 0x084a, chain_unlink 0x08a7. NO new FUN defs — the 26/26 span classification stands, every def rides a row above |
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

### Round 60 — P1-roll gids 0x1198/0x11a0/0x11a8/0x11b0 (`hwh-logic::roll`, roll.rs)

Band-home port of the four P1 roll segments (roll-7 census,
`/tmp/p1r7/main16_ord5{2,3,4,5}.bin`): `PU025C` (gid 0x1198, ord 52 @
0x025c — the 0x416 base ctor, the 0xc9c registry, THE SCENE DRIVER, the
0xc7c list builder, THE CELL LOADER + relay, the 0x1a1d/0x1a0d/0x19f5/
0x19ed quartet), `PV025C` (gid 0x11a0, ord 53 @ 0x025c — the sprite-class
family 0x9af/0x94f/0x8ef/0x8df, the scene pair, the relays, the 0x54
record ctor, THE CELL WRITER), `PW025C` (gid 0x11a8, ord 54 @ 0x025c —
THE ERROR/THROW SUPPORT: the engines, the init trio, the ErrFill/Warn/Get
farm), `PS0000` (gid 0x11b0, ord 55 @ 0x0000 — THE RTL8 EH MACHINE, the
66-span BCRTL8 drop). THE SIBLING FAMILY SHAPE: three of the four open at
THE SHARED CTOR SITE 0x025c and the ord53 class ctors far-call the ord52
ctor (fn3 0x0273); the fn0-2 EH class TRIO carries the IDENTICAL args
0x002a/0x0104/0x01c3 in all three 0x025c bands; THE CELL-SHARING DATUM:
the ord53 tail TU and the ord54 TUs read the same EH cell 0x3cfc (one
source TU spanning two segments — the roll-6 ord43/44 law repeated).
THE ord50 imports (`Ord50Cmd/Big/Cmd4/Get/Get2/Cmd5/Cmd6` …) are the gid
0x1188 band (PP0334/PQ0E6E/PO1D87) — carried as `RollSys` imports,
port-owned by the Src2Core lane in `core.rs`. THE PV025C TWIN: the
wave-1 lane B port (`crate::actor::{ord53_ctor3, ord53_scene5,
ord53_relay9, ord53_ctor20, ord53_cell36}`, round 49) keeps the typed
`Buffer`/`Buf54` view for the actor composites; this module is the
band-home view (one source, two views). One fidelity delta: the twin
folds fn20's three `Ord53Relay` calls into a comment; `roll::ord53_ctor20`
keeps all three as the rendered body writes them (0x0c2c cites
ord53:0x13f7, 0x0c50/0x0c5c the declared 0x1676 pair).

| src2 fn (span, cite) | status | port symbol / gap cite |
|---|---|---|
| *PU025C* fn0-2 TRIO (cell 0x37fc, args 0x002a/0x0104/0x01c3) | constants | `TRIO_ARGS` + `EH_CELL_PU_A` |
| PU fn3 ctor [0x025c,0x0325) (ord29:0x18d0 0x0285, ord51:0x1dfe 0x02a1) | **ported** | `roll::ord52_ctor3` — THE SHARED CTOR SITE; the 0x10..0x19 field sweep header-pinned [VERIFY]; the 0x416 vt = run [0x040e,0x0466) |
| PU fn4 dtor [0x0325,0x037e) (ord29:0x191a; Delete1) | gap-noted | header row (fn3-44 decomp defs pin fns 3/14/15/17/19/22) |
| PU fn5 get10 [0x037e,0x039f) | gap-noted | header |
| PU fn6 set (0x10/0x12) [0x039f,0x03bf) | gap-noted | header |
| PU fn7 set14 [0x03bf,0x03db) | gap-noted | header |
| PU fn8 pair getter [0x03db,0x040e) | gap-noted | header |
| PU fn9 ctor (New 0xc9c; Ord52Vt 0x0691 ord52:0x0c94; 0x10/0x14/0x19/0x1d fields) [0x067a,0x0701) | gap-noted | header; `SZ_C9C`/`VT_0C94` carry the stamp |
| PU fn10 dtor [0x0701,0x075a) · fn11 CHK [0x075a,0x0772) | gap-noted | header |
| PU fn12 ctor (New 0xc8c; Ord52Vt2 0x0789 ord52:0x0c84) [0x0772,0x07db) · fn13 dtor [0x07db,0x0833) | gap-noted | header; `SZ_C8C`/`VT_0C84` |
| PU fn14 THE SCENE DRIVER [0x0833,0x0a0b) (the [0x4f4c]/[0x4f4e] world pair) | **ported** | `roll::ord52_scene14` — the rendered 5-call ord50 ladder (0x0847/0x0877/0x08a3/0x08bd/0x08cb = ord50:0x2125/0x1113/0x0d9c/0x1e96/0x1ec4); header-cited Ord50Cmd2 0x0859, Ord12Vt 0x0865, Ord50Cmd3 0x0889, Ord12Vt2 0x0895, Ord12Vt3 0x08af + the 54-B residue [0x0a0b,0x0a41) gap-noted |
| PU fn15 THE LIST BUILDER [0x0a41,0x0b5a) (New 0xc7c) | **ported** | `roll::ord52_build15` — the Ord24Node(0L,0L)→Ord5Set threading law (0x0a5d→0x0ab1); second Ord24Node + 0x2d/0x31 consts header-pinned |
| PU fn16b dtor (Cmp18 0x0b6e ord18:0x0039; Delete1) [0x0b5a,0x0bc6) | gap-noted | header; `RollSys::cmp18` import |
| PU fn17 THE PAIR DRIVER [0x0bc6,0x0c62) | **ported** | `roll::ord52_pair17` — the [0x4f4c]/[0x4f4e] stores; header cites Ord50Cmd5 0x0bd8 (ord50:0x0c38) + Ord50Cmd6 0x0bf4 (ord50:0x2055) gap-noted |
| PU fn16-18 TRIO (cell 0x37fc, ax = ord52:0x041e) | constants | `TRIO_PU_2` |
| PU fn19 THE CELL LOADER [0x0f1c,0x105e) (cell 0x3820; New 0x1187) | **ported** | `roll::ord52_load19` — trio-first (0x0f32), the Ord52Vt4→Ord52Set→Ord52Chk ladder on the NEW cell (the ctor artifact: body reassigns `p = New`), Cmp34 mode-2 close (0x0fad); the 0x10..0x29 sweep header-pinned [VERIFY] |
| PU fn20 dtor (ord52:0x117f; Cmp34; Delete1) [0x105e,0x10cb) · fn21 CHK [0x10cb,0x10e0) | gap-noted | header |
| PU fn22 THE RELAY [0x10e0,0x1147) ([0x4f50]/[0x4f52]) | **ported** | `roll::ord52_relay22` — Ord40Get 0x10ee (ord40:0x1ff8) → Ord44Vt 0x10fa (ord44:0x2ce3) |
| PU fn23 getter [0x1147,0x117f) | gap-noted | header |
| PU fn27 ctor (New 0x1a1d; 0x12/0x14/0x19) [0x13ec,0x145d) · fn28b dtor [0x145d,0x14b6) · fn29 CHK [0x14b6,0x14e7) | gap-noted | header; `QUARTET[0]` |
| PU fn28-30 TRIO (cell 0x3820, ax = ord52:0x0ca4) | constants | `TRIO_PU_3` |
| PU fn30 ctor (New 0x1a0d) [0x14e7,0x1550) · fn31 dtor [0x1550,0x15a9) · fn32 CHK [0x15a9,0x15da) | gap-noted | header; `QUARTET[1]` |
| PU fn33 ctor (New 0x19f5; 0x12/0x19/0x1d/0x21/0x25) [0x15da,0x1662) | gap-noted | header; `QUARTET[2]` |
| PU fn34 dtor + the [0x3820] throw tail (ord29:0x1963) [0x1662,0x1708)+[0x1708,0x18f2) · fn35 cell-reset relay [0x16bb,0x1701) | gap-noted | header (ARTIFACT row); `RollSys::ord29_str_ctor` import |
| PU fn36 ctor (New 0x19ed) [0x18f2,0x195b) · fn37b dtor [0x195b,0x19b4) · fn38 CHK [0x19b4,0x19e5) | gap-noted | header; `QUARTET[3]` |
| PU fn37-39 TRIO (cell 0x3820, ax = ord52:0x1190) | constants | `TRIO_PU_4` |
| *PV025C* fn0-2 TRIO (cell 0x38cc) | constants | `EH_CELL_PV_A` + `TRIO_ARGS` |
| PV fn3 ctor [0x025c,0x02f0) (Ord52Ctor3 0x0273; Ord53Vt 0x0281 ord53:0x09a7) | **ported** | `roll::ord53_ctor3` — the SHARED CTOR SITE far-call edge; base-ctor-before-vt law; the 0x10..0x1b sweep header-pinned [VERIFY] |
| PV fn4 dtor (ord53:0x09a7; ord52:0x0325; Delete1) [0x02f0,0x0349) | gap-noted | header (the 0x416 dtor = PU fn4) |
| PV fn5 THE SCENE PAIR [0x0349,0x0469) 288 B (the [0x4f4c]..[0x4f52] world) | **ported** | `roll::ord53_scene5` — Ord50Cmd 0x035f (ord50:0x1657), Ord40Get 0x037f (ord40:0x25e6, the packed pair), Ord10Get 0x03cb (ord10:0x0895), Ord40Get 0x03d7 = header's Ord40Get3 (ord40:0x0cad); the Ord50Cmd2 0x036f/Ord40Get2 0x038d/Ord50Farm 0x03a1-0x03bd/Ord50Cmd3 0x03e5 cites gap-noted |
| PV fn6 pure getter [0x047d,0x04d4) | gap-noted | header |
| PV fn7 ctor (Ord52Ctor3; Ord53Vt2 0x0500 ord53:0x0947; 0x94f) [0x04e8,0x0572) · fn8 dtor [0x0572,0x05cb) | gap-noted | header; `SZ_94F`/`VT_0947` |
| PV fn9 THE RELAY [0x05cb,0x05ff) | **ported** | `roll::ord53_relay9` — Ord44Vt 0x05dd (ord44:0x2c56) on the packed pair |
| PV fn10 CHK [0x05ff,0x0617) | gap-noted | header |
| PV fn11 ctor (ord53:0x08e7; 0x8ef vt) [0x0617,0x06a2) · fn12 dtor [0x06a2,0x06fb) | gap-noted | header; `SZ_8EF` |
| PV fn13 relay (ord44:0x2c2b) [0x06fb,0x072f) · fn14 CHK [0x072f,0x074b) | gap-noted | header; `RollSys::ord44_vt2c2b` import |
| PV fn15 THE BUFFER CTOR [0x074b,0x081b) (ord52:0x025c; Ord53Vt3 0x0763 ord53:0x08d7; Concat34/Xfer34; ord1:0x47c9 fill; the 0x4b/0x22 consts; 0x8df vt [0x08d7,0x0a00)) | gap-noted | header = THE 0x8df-CLASS VTABLE row; `SZ_8DF`/`VT_08D7` |
| PV fn16 dtor (ord53:0x08d7; Cmp34; ord52:0x0325; Delete1) [0x081b,0x0888) · fn16b relay (ord44:0x2a92) [0x0888,0x08bf) · fn17b CHK [0x08bf,0x08d7) | gap-noted | header; `RollSys::ord44_vt2a92` import |
| PV fn17-19 TRIO (cell 0x38cc, ax = ord53:0x09b8) | constants | `TRIO_PV_2` |
| PV fn20 ctor (New 0x54) [0x0c14,0x0cb2) | **ported** | `roll::ord53_ctor20` — the 0x0c2c (ord53:0x13f7) + 0x0c50/0x0c5c (ord53:0x1676) THREE-RELAY shape around Ord21Find (ord21:0x1884 0x0c3c), Assign34(0L,0L) 0x0c6c (ord34:0x0fa8); the 0x54/0x56/0x57 fields + cell 0x167e refs header-pinned |
| PV fn21 dtor (Ord53Relay ×2; Cmp34; Ord21Rel 0x0cd8 ord21:0x18fa; Delete1) [0x0cb2,0x0d2e) | gap-noted | header |
| PV fn22 ctor2 (Ord21Add 0x0d6e ord21:0x1962; Xfer34; the 0x54..0x2c sweep) [0x0d52,0x0e3c) | gap-noted | header |
| PV fn23 THE STRING BUILDER [0x0eb8,0x10a5) 493 B (Assign34b 0x0ee2 ord34:0x1486; Ord34Mid 0x0f2a ord34:0x11fd; Cmp34 ×3; cell 0x3cd5) | gap-noted | header |
| PV fn24 THE LITERAL CTOR [0x110b,0x1175) (Ord34Tail 0x1125 ord34:0x1a28; StrLit1 0x1139 ord1:0x2bdf; cell 0x3cd7) | gap-noted | header |
| PV fn25 THE WORLD LINK [0x129f,0x13c0) 289 B (New ×2; Ord52Init 0x12b9 ord52:0x13ec; Ord44Set 0x12c5/0x12f1 ord44:0x0eec; the [0x4f50]/[0x4f52] pair) · fn25b relay (ord44:0x2a92, 0x3d) [0x13c0,0x13f7) · fn26 CHK [0x13f7,0x140f) | gap-noted | header; `RollSys::{ord52_init, ord44_set0eec}` imports |
| PV fn27 ctor3 (Ord21Find; Ord53Relay ×2; Concat34; ord1:0x47c9; StrCtor 0x14e5 ord1:0x2c65; cells 0x38cc/0x3cec) [0x1449,0x151c) | gap-noted | header |
| PV fn31-33 TRIO (cell 0x3cfc — THE SHARED CELL, ax = ord53:0x16ea) | constants | `TRIO_PV_3` (cell = `EH_CELL_SHARED_PV_PW`) |
| PV fn34 ctor (Ord7Base 0x195a ord7:0x025c; Ord53Vt4 0x196c ord53:0x1cbb) [0x1946,0x19b9) · fn35 dtor (Ord7Rel 0x198f ord7:0x0303; Delete1) [0x19b9,0x1a12) | gap-noted | header; `VT_1CBB` |
| PV fn36 THE CELL WRITER [0x1a2e,0x1b08) | **ported** | `roll::ord53_cell36` — trio-first (0x1a44, cell 0x3cfc), Concat34 → Ord42Put (0x1a54, ord42:0x3df9) → Xfer34 ×2; the [0x2c8c]/[0x2c8e] singleton stores header-pinned [VERIFY] (machine cells `single_2c8c/2c8e`) |
| PV fn37 CHK [0x1b51,0x1b66) · fn38 THE TAIL ENGINE [0x1b8c,0x1cb1) 293 B (Ord7Get 0x1ba4 ord7:0x0635; Ord34Mid 0x1bb8 ord34:0x1790; Ord7Get2 0x1bcc; Ord42Put2 0x1bdc ord42:0x3205; Ord43Ping 0x1bea ord43:0x08ce) | gap-noted | header; the imports carry the cites |
| *PW025C* fn0-2 TRIO (cell 0x3cfc — SHARED WITH ORD53) | constants | `EH_CELL_SHARED_PV_PW` + `TRIO_ARGS` |
| PW fn3 THE ERROR ENGINE [0x025c,0x05c3) TRUE 871 B (the 0x2c-class message-table walker, the of:je 0f 84 1a 03 anchor @0x290, the 0x1e..0x5a sweep) | **ported** | `roll::ord54_engine3` — the decomp stub (comment-only body); the walker/string law header-pinned [VERIFY] |
| PW fn4 the second engine [0x05c3,0x06d2) (of:je @0x5e3) · fn5 [0x06d2,0x074d) · fn6/fn7 the init trio [0x074d,0x085d) (the 0x10/0x14/0x18/0x1c slots, the ord12/ord7 targets) | gap-noted | header |
| PW fn8 THE FILL [0x085d,0x0930) (the 7-arg message compose — fn30's sibling) | gap-noted | header |
| PW fn9 CHK twin (=ord29@0x19e3) [0x0930,0x0947) · fn10 the 0x9a6 relay [0x0947,0x096d) · fn11 CHK twin (=ord29@0x105e) [0x096d,0x0998) | gap-noted | header |
| PW fn12 THE WARN [0x09b4,0x0a20) · fn13 helper [0x0a20,0x0a66) · fn14 CHK twin (=ord29@0x10ae) [0x0a66,0x0aa4) · fn15 CHK (36-placement) [0x0aa4,0x0ab9) · fn16 helper [0x0ab9,0x0b11) | gap-noted | header (the throw-path cites 0x09b4/0x0a20/0x0ab9 = `EH_THROW_PATHS`) |
| PW fn17 [0x0b11,0x0b36) · fn18 [0x0b36,0x0ba0) · fn19 [0x0ba0,0x0bc5) · fn20 the 0x0c0d Warn [0x0bc5,0x0c0d) | gap-noted | header (census correction row) |
| PW fn21 THE WARN [0x0c0d,0x0c38) (cited at PO1D87: `ord54:0x0c0d`) | **ported** | `roll::ord54_warn21` — the decomp stub |
| PW fn22 [0x0c38,0x0c60) (cited `ord54:0x0c38`) · fn23 [0x0c60,0x0c9d) | gap-noted | header |
| PW fn24 THE GET [0x0c9d,0x0ccf) (cited at PQ0E6E/PO1D87: `ord54:0x0c9d`) | **ported** | `roll::ord54_get24` — the decomp stub (0 sentinel); the [0x0ccf,0x0d00) 49-B table (2b39f200 11 fx) gap-noted |
| PW fn25 [0x0d00,0x0d36) (decomp FUN_11a8_0d00) · fn26 [0x0d36,0x0d9c) · fn27 [0x0d9c,0x0e02) · fn28 [0x0e02,0x0e5b) · fn29 [0x0e5b,0x0ea8) (the FUN_11a8_* decomp farm) | gap-noted | header |
| PW fn30 THE ERRFILL [0x0ea8,0x0eeb) (cited `ord54:0x0eeb add sp,4` — the 7-arg word compose) | **ported** | `roll::ord54_fill30` — the decomp stub (the a/b/c/d/e/f words; the compose lands in the object's 0x24..0x3a band [VERIFY]) |
| PW fn31 ERRFILL-2 [0x0eeb,0x0f2e) · fn32 ERRFILL-3 [0x0f2e,0x0f71) (the 0x0f2e add-sp-4 form cited at OY0D16/PN1094) | gap-noted | header; the cites = `EH_THROW_PATHS` rows |
| *PS0000* fn0 `EhRegister55` [0x0000,0x005f) 95 B FRAMELESS (the registration-record builder; the ss:[0x14] chain walk 0x0053-0x005d) | **ported** | `roll::eh_register55` — the decomp returns the null record; the builder law header-pinned [VERIFY]; the chain root = machine `g_eh_root` (cell `SS_14`) |
| PS fn5 `EhRelease55Public` [0x030b,0x0363) (the ord55:0x030b cited in NE0280/OW061A; the [bp+6] pair; the record unlink) | **ported** | `roll::eh_release55_public` — the decomp stub |
| PS fn32 THE THROW [0x1518,0x18c9) 945 B (fn25 0x0994 probe; fn28 0x14fa phase; ten ord1:0x14db; the catch-block scan) | gap-noted | header; `RollSys::rtl_mem` import |
| PS fn34 `Throw55Public` [0x18c9,0x1921) (cited at every ord46-50 throw path: `ord55:0x18c9 add sp,0x1a` — the 13-word frame) | **ported** | `roll::throw55_public` — the decomp stub |
| PS fn36 `EhCatch55` [0x1adf,0x1ebe) 991 B (the push-all entry `50-57 1e 06 8b ec 81 ec`; ord1:0x0e00 ×2 frame restore) | **ported** | `roll::eh_catch55` — the decomp stub |
| PS fn44 the type-match walker [0x2296,0x2540) 682 B (ord1:0x0e4e + ord1:0x0e00 ×2) · fn48 THE UNWIND [0x2839,0x2bf7) 958 B (five ord1:0x14db phases; the destructor-chain walker — fn0's ss:[0x14] ladder consumer) · fn62 near-form helper [0x3890,0x3ad3) 579 B | gap-noted | header anchor-map rows |
| PS fn1-4/6-31/33/35/37-43/45-47/49-61/63-68 + the 20 inter-fn data runs (the cls3 prologue family `45 55 8b ec` + `c9 4d cb`; the near `55 8b ec` forms; the 5-B tail stubs 0x19d6/0x1ada; fn11-15 "all five pair with ord56:0x0000/0x0304" = the `PT0000` gid 0x11b8 virtual-unwind pair) | gap-noted | the header census rows (spans + md5s); THE BCRTL8 CUTOVER note — the segment renders from the staged RTL8 COMMON16 source set |

Reconciled owners: the `Ord50*` externs = band gid 0x1188 ord 50 (Src2Core
lane, `core.rs`); the `Ord40/44` pair cells = the `actor::WORLD_PAIR`
datum (same literal 0x4f52_4f50); the PV025C twin = `crate::actor`
(round-49 typed view). `PW025C`/`PS0000` declare `Chkstk1`/`TrioReg55`/
`Rtl*` as their whole import surface — the trait carries them cited.

Gates (this round's own): `tests/roll.rs` 16 gates over the recording
`RollSys` mock — the 0x416/0x9af/0xc7c/0x54 ctor allocation sizes and
ctor order (incl. the SHARED CTOR SITE edge `new1(0x9af)` →
`ord52_ctor3` → `ord53_vt`), the scene-driver 5-call ord50 ladder, the
list builder's node-threading law (the Ord24Node fetch IS the Ord5Set
cell), the pair driver's DGROUP clears, the cell loader's trio-first +
mode-2 close + NEW-cell handle threading (the ctor artifact), the
relay/relay9 get→stamp orders, the scene pair's packed world pair (the
machine cell, re-seed tested), the 0x54 ctor's THREE-RELAY sandwich, the
cell writer's shared-cell trio, the throw-support quiet law + the GET's
0 sentinel, the `EH_THROW_PATHS` nine-cite map (PO1D87/PQ0E6E/OY0D16/
PN1094 cites), the EH public face's null-record law + ss:[0x14], and the
sibling-family datum (three gids @ 0x025c, one trio stamp
0x002a/0x0104/0x01c3, the 0x3cfc cell-sharing pair, the quartet sizes).
Module verified standalone (shim host crate) while the core/command lanes
land; workspace gates re-run on integration.

Files: `crates/hwh-logic/src/roll.rs` (NEW, ~730 ln),
`crates/hwh-logic/src/lib.rs` (`pub mod roll;`), `crates/hwh-logic/tests/roll.rs` (NEW).
Not committed (the orchestrator integrates).

### Round 58 — src2 wave 3: the command band (0x1188) (`hwh-logic::command`, command.rs, 1322 ln)

Band MAIN16 0x1188 = export ord 50 = THE WORLD-HANDLE / THE COMMAND FARM:
`PP0334` (ctor/dtor/setters + the farm prototype `cmd7`), `PQ0E6E` (the 31
literal handler bodies fn8..fn39 + relays + selects), `PO1D87` (the segment
tail fn40..fn44 + the [0x2356] dispatch-residue RUN = 41 words = ordinals
4..44 — the port's `DISPATCH` law, word for word). Seam: `CommandSys` (the
C's extern table across seg4/10/12/16/17/29/37/40/42/47/48/49/51/54/55 +
the [0x4f0c] APIV slots 0x324/0x328/0x338), `World` (the 0x100-byte flat
word store — every C address expression lands verbatim, `this->[si*2+0x34]`
included), the `Obj::World` arm on `actor::Heap`, and the shared
`textlist::Tally` (ss:[0x10] gInstCount) for the dtor's seven-pair ladder.

| src2 function (module, gid/ord/offset) | Port symbol | Notes |
|---|---|---|
| 0x1188 fns 0-2 trio twins @ 0x0000/0x002a/0x0104 (PP0334 BYTE-IDENTITY: cell 0x2e8c, ax = ord50:0x0000, bx = 0x002a/0x0104/0x01c3) | represented — `trio_reg55` in `ctor3`/`dtor4` | the EH trio registration rides the ctor 0x0348 / dtor 0x07b0 call sites; the twin bodies are unrendered (the BYTE-IDENTITY row + the round-60 quartet datum 0x002a/0x0104/0x01c3 are the evidence) |
| 0x1188 `PP0334` fn3 world ctor @ 0x0334 (TRUE 914 B, EH cell 0x2e8c, ax = ord50:0x0000, bx = 0x02be) | `command::ctor3` | trio 0x0348; `New(0x100)` 0x034a (the modeled heap slot, [World] stamped over it); ord48Base 0x035c; the vt stamp 0x2378 (the VTABLE RUN tail table); ord37Init 0x0372 / ord4Init 0x0388 / ord16Init 0x039e — the rendered chain verbatim; GAP: the sub-ctor chain [0x0579,0x06c6) (the ord10/12/13/17/23/29/40/47 init chain, ~20 sub-objects at +0x10..0xfe) unrendered [VERIFY] |
| 0x1188 `PP0334` fn4 world dtor @ 0x079e (652 B, args 0x0728) | `command::dtor4` | trio 0x07b0; the vt RESET 0x2380; the SEVEN (ehRelease55 + movzx + gInstCount += ax) pairs 0x07b8-0x08d0 — the sub-object release ladder over the +0x18..0x30 slots [VERIFY slots: the header pins the count, not the fields]; ord48Rel 0x08e2; GAP: the field sweep (header-pinned, unrendered) |
| 0x1188 `PP0334` fn5 `set10` @ 0x0a2a (295 B) | `command::set10` | the 0x18..0x2a slot chain (the 5 far slots = 10 words); `Ord48Swap(this + i*2 + 0x18 - 0x18)` — the rendered address arithmetic verbatim; the callee is the 3-arg 0x1d80 form (fn8 0x0e88 pins add sp,6), `v` rides as `a` [VERIFY the swapW b-half word] |
| 0x1188 `PP0334` fn6 `clear10` @ 0x0b51 (231 B) | `command::clear10` | the same slots via ord48:0x1d4a, the clear form; `this + i*2` |
| 0x1188 `PP0334` fn7 `cmd7` @ 0x0c38 (356 B) — THE COMMAND FARM PROTOTYPE | `command::cmd7` (+ `farm_chk`/`farm_tail` — the `FARMCHK`/`FARMTAIL` macro law) | "the ~35 handler siblings 0x0d9c..0x1d87 are THIS body with one cell + two call-slot variances each" (the RP0667 law): head cell 0x2f08; the seven-word prototype call 0x0df5 (push law `si,a,b,i,mode,[this+0x1e],[this+0x1c]` — the [this+0x1c] pair IS the o37 far slot's (seg,off) words; the far-return slot rides the remaining 0xe words [VERIFY ABI]); `cell += ax` 0x0e05; `Ord40Get([this+8])` 0x0e15; the 0x0e1c/0x0e21 pair-cmp rides as the rendering's null arm [VERIFY]; `Ord4Cmd` 0x0e39 + `+= ax`; the tail dtor 0x0e53 UNCONDITIONAL |
| 0x1188 `PQ0E6E` fn8 `register8` @ 0x0e6e (403 B) | `command::register8` | the 13-slot register sweep: the o48:1d80 head on `this+8` (a, b ride), the o51:03fc probe, the o16/o37/o4/o29/o47/o54 slot ladder ×2 — EVERY call rides `[this+0x14]` (0x0ea7..0x0fc5), the `[0x16]==1` sync arm 0x0fe2 (o42:0x3502), the o40:1f09 tail 0x0ff5 unconditional |
| 0x1188 `PQ0E6E` fn9 `watch9` @ 0x1001 (139 B) | `command::watch9` | the Ord40Get2(TBL 8)/Ord12Q/Ord49Q chain 0x101e-0x1046, `v = word(r+0x15)` 0x1057, APIV slot 0x338 (`s338(v, w)`) 0x106b, the 0x2f52 stamp 0x107d — the C's SSA locals ride the call chain |
| 0x1188 `PQ0E6E` fn10 `view10` @ 0x108c (135 B) | `command::view10` | the o17:0785/08af/09d3 3-way dispatch on mode 0/1/2 (TBL 0x24; the args ride **(b, a)**), the o10:12cd(b, a) tail UNCONDITIONAL 0x1108 |
| 0x1188 `PQ0E6E` fn11 `cmd11` @ 0x1113 (210 B) | `command::cmd11` | cells 0x2f6a/0x2f97; o37:10bd rides `(a.lo, a.hi, b.lo, si)` (b.hi NOT sent — verbatim) 0x116b; the o40 compare `r == b` 0x1193/0x1198 selects o4:130d `(b.lo, b.hi, si)` 0x11af |
| 0x1188 `PQ0E6E` fn12/fn13 `bare12/13` @ 0x11e5/0x1220 (59 B) | `command::bare12`/`bare13` | the bare o37:1348/13a1 one-lcalls — NO cell ops, the `+= ax` ride only |
| 0x1188 `PQ0E6E` fn14/fn15 `pick14/15` @ 0x125b/0x12a0 (69 B) | `command::pick14`/`pick15` | the o51:03fc/041f probe ALWAYS rides; the cell += only for `si != -1` (0x1275) |
| 0x1188 `PQ0E6E` fn16 `cmd16` @ 0x12e5 (163 B) | `command::cmd16` | cells 0x2fb4/0x2fe1; the o37:098c + o4:0daa double ride (TBL 0x1c + TBL 0x20) |
| 0x1188 `PQ0E6E` fn17 `drop17` @ 0x1388 (145 B) — the DEC-counter form | `command::drop17` | `cell--` 0x13a6; the `jg` SIGNED early return 0x13b3; the `jge`-skip `< 0` arm 0x13c8 → the 0x2ffe dtor (gated `TBL(8) != 0` 0x13d3) + `cell = 0` 0x13ea; the o40:1e2a release `(LONG)(int)si` sext 0x140c (gated 0x13f9) |
| 0x1188 `PQ0E6E` fn18 `cmd18` @ 0x1419 (175 B) | `command::cmd18` | cells 0x302d/0x305a; the LONG arg rides as WORD HALVES (the owner-shapes class-4 law) — o37:0d84 + o4:0f2b both `(a.lo, a.hi, si)` |
| 0x1188 `PQ0E6E` fn19 `cmd19` @ 0x14c8 (136 B) | `command::cmd19` | cells 0x3077/0x30a4; the o37 slot of the family is ABSENT from this sibling (the render's variance) — o4:1274 only |
| 0x1188 `PQ0E6E` fn20 `qry20` @ 0x1550 (263 B) — the APIV double-query form | `command::qry20` | the o29:1a6d guard on `obj+4 <= 0` (SIGNED) 0x156a; the 40/12/49 chain (r 0x1589, h = obj+8 0x159a, q 0x15a9, w 0x15bd, v = obj+0x15 0x15ce); APIV slot 0x324 `s324(h, w, v)` 0x15e8 → stamp 0x310a; slot 0x328 `s328(v, w)` 0x160c → stamp 0x312a; `cell(di) = 1` 0x162c; the 0x313d tail on the DEAD test 0x163b (the cell was just set 1 — verbatim) |
| 0x1188 `PQ0E6E` fn21 `cmd21` @ 0x1657 (208 B) | `command::cmd21` | cells 0x315a/0x3187; the BYTE arg rides push ax (the header law) — the o29:10ec / o54:0ab9 / o4:196a triple shares it |
| 0x1188 `PQ0E6E` fn22..fn27 `cmd22..cmd27` @ 0x1717..0x19b5 (133-148 B family) | `command::cmd22..cmd27` | the o37 one-lcall family (the header's census row): cells 0x31a4/0x31d1 (22, o37:189b), 0x31ee/0x321b (23, o37:194d), 0x3238/0x3265 (24, o54:0a20 halves), 0x3282/0x32af (25, o37:19c6), 0x32cc/0x32f9 (26, o16:063d), 0x3316/0x3343 (27, o37:1254 — the 18-B cell, TWO LONGs as halves, add sp,0x12 — the farm's widest) |
| 0x1188 `PQ0E6E` fn28 `bare28` @ 0x1a5d (49 B) | `command::bare28` | the bare o37:1058 lcall `(a.lo, a.hi, b)` — NO cell ops |
| 0x1188 `PQ0E6E` fn29 `cmd29` @ 0x1a8e (205 B) | `command::cmd29` | cells 0x3360/0x338d; o37:12bd (add sp,0xc) rides `*(WORD far *)&a` TWICE — the low half in both slots (0x1ae5, verbatim); the o40 compare `r == a` 0x1b0d/0x1b12 selects o4:166e `(di, si)` 0x1b24 |
| 0x1188 `PQ0E6E` fn30..fn33 `cmd30..cmd33` @ 0x1b5c..0x1cf9 (136-142 B family) | `command::cmd30..cmd33` | cells 0x33aa/0x33d7, 0x33f4/0x3421, 0x343e/0x346b, 0x3488/0x34b5; callees o37:11f1 / 1194 / 1137 / 1ace; the halves law per the renders |
| 0x1188 `PQ0E6E` fn34 `reset34` @ 0x1d87 (179 B; PO1D87 census fn40) | `command::reset34` | the slot walk o48:1dad(0x18) → o37:1ba1(0x1c) → o48:1dad(0x20/0x24/0x28/0x2c) → o54:0c0d(0x30) (the TBL render — slot VALUES ride), then the 0x1e2a/0x1e31 **0x40-cell clear loop** (0x34..0xb3) |
| 0x1188 `PQ0E6E` fn35a/b `rel35a/rel35b` @ 0x1e3a/0x1e68 (46 B pair) | `command::rel35a`/`rel35b` | the o37:1996 / o54:0c9d relays (TBL 0x1c / TBL 0x30, (a, b) ride, add sp,8) |
| 0x1188 `PQ0E6E` fn35c `fwd35` @ 0x1e96 (46 B; PO1D87 census fn43) | `command::fwd35` | the cs-forward to fn29 (0x1eba) — it IS `cmd29`; PO1D87's fn43 header ("relay43, the 0x10 cell read") is the same span, header-only |
| 0x1188 `PQ0E6E` fn41(PQ label) `sel41` @ 0x1ec4 (71 B; the true census fn34) | `command::sel41` | the flag cs-select: `flag != 0` → fn32 (cs → 0x1c71) 0x1eed, else fn31 (cs → 0x1be9) 0x1f00 — the sibling bodies ride whole (cells 0x343e/0x346b, 0x33f4/0x3421) |
| 0x1188 `PQ0E6E` fn36/fn37 `cmd36/cmd37` @ 0x1f1e/0x1fc3 (165 B pair; offsets from the pair's pinned size [VERIFY rows]) | `command::cmd36`/`cmd37` | cells 0x34d2/0x34ff, 0x351c/0x3549; the o40 compare `r == a` (0x1f5e/0x1f63) selects o4:17bc / o4:16b2 — the o37 arm of the family is ABSENT (both siblings) |
| 0x1188 `PQ0E6E` fn38 `cmd38` @ 0x2055 (208 B) | `command::cmd38` | cells 0x3566/0x3593; the TRIPLE: o37:1ebc + o47:0f8f(TBL 0x2c) + o4:187e |
| 0x1188 `PQ0E6E` fn39 `cmd39` @ 0x2125 (175 B) | `command::cmd39` | cells 0x35b0/0x35dd; o37:1f74 + o4:190b |
| 0x1188 GAP census fn39 (offset unrendered; the 6th fn of the [0x1d87,0x21d4) block, `DISPATCH` ord 39 row) | GAP-noted | the header census pins six fns 34..39 between fn33 and fn40; five render (sel41/cmd36/cmd37/cmd38/cmd39); the sixth's offset + body are unpinned |
| 0x1188 `PO1D87` fn40 `reset40` @ [0x1d87,0x1e3a) | `command::reset40` — RECONCILED twin | the same 179-B span as `reset34`, PO1D87's P1-roll render: the Ord48Swap ADDRESS form 0x1d9b (`(char far *)this + 0x18/0x1c/0x20/0x24/0x28`; the header's `[this+0x18..0x2a]` word walk = the five far slots seen as ten words) + Ord37Swap 0x1db9 (ord37:0x1ba1) + Ord54Warn 0x1e17 (ord54:0x0c0d); the render variance (slot address vs slot value) is pinned, both bodies ported |
| 0x1188 `PO1D87` fn41/fn42 `relay41/relay42` @ [0x1e3a,0x1e96) | `command::relay41`/`relay42` — RECONCILED twins | `return Ord37Get(p)` 0x1e4c / `Ord54Get(p)` 0x1e7e — the same 46-B spans as `rel35a/rel35b`, the address render (ord37:0x1996 / ord54:0x0c9d are the same callees) |
| 0x1188 `PO1D87` fn43 @ [0x1e96,0x1ec4) 46 B | GAP row → `command::fwd35` represents the span | header-only ("relay43, the 0x10 cell read"); the PQ R2 render of the same span is the fn29 cs-forward — the port carries the render, the 0x10-cell-read fact rides the doc |
| 0x1188 `PO1D87` fn44 `mega44` @ [0x21d4,0x2356) TRUE 386 B — THE MEGA-RELAY | `command::mega44` | the 12-call chain, every cite the call offset: o29:1963 StrCtor(cell 0x2e8c) 0x21ec, o37:1e0f 0x21fc, o4:177a 0x2210, o29:1963 Dtor 0x2224, o37:20b1 0x2234, o4:2af1 0x2248, o16:0956 0x225c, o17:026f0 0x226a, o29:17f3 0x2278, o47:218a 0x2286, **ord50:0x2300 SELF-call** 0x2294 (the target rides INSIDE fn44's continuation span [0x2277,0x2356) — the re-entry contract on the trait arm), o54:05c3 0x22a2 |
| 0x1188 RUN [0x2356,0x23a8) 82 B fx29 — the dispatch residue | `command::DISPATCH` (+ `Handler`, `DISPATCH_RUN`, `TRIO_OFFSETS`, `CTOR_OFFSET`) | 41 entry words = ordinals 4..44 = exactly the 41 ported fns (4 PP0334 + 32 PQ0E6E + 5 PO1D87); the trio 0-2 + ctor fn3 are the registration prologue ahead of the table; offsets as law, [VERIFY] rows: fn36/37 (size-pinned), ord 39 (unrendered) |
| 0x1188 fns 0-2 + fn3 vt/descriptor RUN [0x025c,0x0334) 216 B bd3303c7 14 fx | documented | the registration data (the 82-B table's mate); no functions to port |

Reconciled owners: `actor::Heap` carries the new `Obj::World(Box<World>)`
arm + `world`/`world_mut` accessors (the Src2Core lane's typed
`World0x100` view of the same 0x100 object lands alongside — the flat
store owns the address arithmetic, offsets as law);
`textlist::Tally` = the shared ss:[0x10] gInstCount cell (roster/textlist
law, dtor4 is the command band's rider); the round-60 `roll` band's
`Ord50*` externs ARE this band's handlers (the `EH_THROW_PATHS` PO1D87/
PQ0E6E cites, the scene-driver 5-call ord50 ladder) — the same seg:fn
pairs, one law, no duplication.

Gates (this round's own): `tests/command.rs` 23 gates over the recording
`CommandSys` mock — the 41-entry dispatch table (ordinals contiguous
4..44, the 82-B RUN span, the spot rows dtor4/cmd7/register8/drop17/
qry20/cmd29/reset34/relay43/mega44, the trio prologue, one fn per
handler), the ctor ladder order + the 0x2378 stamp, the dtor's seven
movzx refunds (100+28) + the 0x2380 reset, the set10/clear10 field
address arithmetic, cmd7 BOTH arms (the five-call prototype ladder with
the (w1e, w1c) = (off, seg) ride), the 16-call register sweep + the
sync/quiet arms, the view10 three arms + the (b, a) law, drop17's signed
ladder (four cases incl. the 0xffff sext), the FARMCELL stride + `+= ax`
wrap law, the head/tail macro arithmetic both ways, the pick guard, the
WORD-halves rides (1254 two-LONG, 12bd low-low-twice, 10bd/130d with the
r==b arm), the bare bodies, qry20's full 11-call double query + stamps +
the dead test + the guard arm, watch9's chain + the 0x2f52 stamp, the
reset slot walk + the 0x40-cell clear + the twin render, the relay pair
both renders, the fwd35 cs-forward, the sel41 flag select + sibling
tails, the family cells (30/36/38/39), mega44's twelve calls on the
0x2e8c trio, cmd21's BYTE push ax, the cmd18/19 prototype shape.

### Round 62 — the roster band's model gates (`hwh-logic::roster`, `tests/roster_models.rs`)

22 gates over a recording `RosterSys` mock emitted mechanically from the
trait signatures (the round-52 recorder idiom: every extern pushes ONE
canonical `name(args)` line, stages its `out_*` far out-arg AFTER the record
— so the log shows the argument the C passed, not the value written back —
and hands out its own scripted FIFO value, making each gate's FIFO the
resource file it replays). The DGROUP 0x10 cell lives once on the mock, so
the gates assert BOTH views: the packed LONG the port threads as `&mut Tally`
and the extern ladder (`add_tally`/`tally`).

| Gate (offset cite) | Law locked | Port symbols |
| --- | --- | --- |
| `cast_new_adopts_both_lists_appends_the_fmt_space_and_prices_ginstcount_last` (EC1354 fn13 0x1354) | 0x1367 `FarAlloc(0x64)` → 0x1388 `CastCount` → 0x139f `CastInit(this, 0x11, n)` → 0x13c4/0x13d6 the two `TextListInit`s → 0x13ec the NAME ADOPT → the 0x1413 space-skip (`fmt_bytes(0x1e40)` + `EntryQuery` + `EntryRelease(…, 2)` @ 0x01471) → 0x1491 the LINE ADOPT → +0x41 = 0 (0x014e8) → `gInstCount += 1` LAST (0x014ed); the ctor prices 4 on the LONG (3 × `TextListInit` + the +1) and ONE extern write | `cast_new`, `CASTREC_CB`, `CAST_TAG`, `CAST_VT0`, `CAST_VT18`, `DG_FMT_SPACE` |
| `cast_new_skips_the_fmt_append_only_when_the_name_already_ends_in_a_space` | 0x1413..0x142c reads the byte at COUNT−1 through the slot-4 vcall — the author's own trailing space skips the append, the empty list's count−1 read yields 0 so the append runs | `cast_new`, `list_byte`, `list_count` |
| `cast_new_clamps_the_line_at_30_entries_and_purges_the_length` | 0x14a5..0x14d3 THE CLAMP is `> 0x1e`: byte 30 becomes the terminator and `DynListPurge` (SyncLen) re-derives the count; exactly 30 entries ride over untouched | `cast_new`, `CAST_LINE_CLAMP`, `list_set_byte` |
| `cast_new_null_alloc_prices_the_tally_inc_and_calls_nothing_else` | the 0x1367 null arm returns 0, the 0x014ed inc prices ALL paths, nothing else runs | `cast_new` |
| `cast_free_decrements_first_releases_line_then_name_then_drops_and_frees` (fn14 0x1507) | 0x151c `--gInstCount` BEFORE the null test; 0x1546 `DynListDtor(+0x54, 2)` THEN 0x155a `DynListDtor(+0x44, 2)` (reverse completion); 0x156e `CastDrop(p, 0)` — 0, not `flag`; 0x1584 the bit-1 `FarFree` | `cast_free` |
| `cast_dup_slot_arm_is_the_source_itself_and_binds_the_two_adopts` + `cast_dup_alloc_arm_runs_the_ctor_off_its_own_lists_then_refunds_0x15` (fn15 0x15bb) | 0x01630 the slot IS the record (no alloc, no ctor, no refund) then 0x01649 `CastBind` + the 0x1651/0x167e adopts (the adopt law is the last word); 0x015df the new-expression arm runs the FULL ctor off `this`'s own +0x44/+0x54 (0x01613) and prices its +1 BEFORE the 0x01628 `gInstCount -= 0x15` — the cell sees +1 (fn13) +1 (ctor) −0x15 | `cast_dup`, `entry_adopt` |
| `cast_field_set_appends_into_the_source_then_the_base_then_releases` (fn16 0x1706) | 0x01728 `EntryQuery(src+0x44, &l1)` BEFORE 0x01744 `EntryQuery(p, &l1)` (the record IS-A text list) → 0x0176b `EntryRelease(p, 2)` → 0x01778 the local-cell price `+0` on the LONG; the append's len law `+4 += src->+4` (0x14e8) then Grow34's `len = Len1(h)` (0x01467) re-derives the count from the NUL-terminated buffer — the ctor's phantom space byte is priced out | `cast_field_set`, `TextList::entry_query` |
| `cast_text_load_fetches_name_then_line_and_pushes_the_line_first_into_recfmt` (ED1814 fn17 0x1814) | 0x0183b `DynListFetch(+0x44)` FIRST then 0x01853 `(+0x54)`; 0x01861 `RecFmt(ds:0x1e42, 0x11, LINE, NAME)` — THE LINE IS PUSHED FIRST; per object 0x01896..0x01913 `tally += ObjDrop` THEN the armed `RecDelete`; 0x0195d `TLBuf(fmt)` adopts, 0x01975 `EntryQuery(self, &l1)` lands in the record's OWN base, 0x0199c `EntryRelease(self, 2)`, 0x019a9 the DEAD [bp-0x1e] local `+= 4` (`+0` on the shared cell — the cast_field_set convention, round 139); the return is the `fh` | `cast_text_load`, `DG_FMT_TEXT`, `FMT_CB` |
| `cast_text_load_reports_the_1bbf_error_pair_when_the_format_fails` | 0x01920 `fh == −1` → the (RecFail10 ds:0x1bbf cell; ErrBuild7 far lit 0xffff:0x1bf3) pair AFTER both drop/delete pairs, and the adopt/release tail still runs on the failure arm (round 139: the pair cell is ED1814's OWN ds:0x1bbf, not EG1CA2's 0x1a05 far lit) | `cast_text_load`, `LIT_1BBF`, `err_pair` |
| `cast_import_block_moves_both_templates_in_order_then_scans_the_key` + `cast_import_reports_19d1_when_the_scan_finds_other_than_three_fields` (EG1CA2 fn25 0x1ca2) | 0x01cc8 alloc → 0x01cee `CastInit` → 0x01d20/0x01d35 the inits → 0x01d3d..0x01d5c THE BLOCK MOVES, template A (`ds:0x1e00`) before B (`ds:0x1e20`), 31 bytes each → 0x01d84 `ScanFields(rec+8, ds:0x1e52, &out, &r1, &r2)`; `nf != 3` → 0x01dac the (ds:0x19d1, …) pair and the arms CONTINUE; per arm 0x01dd7/0x01ea7 init → adopt → release → RE-FETCH → re-adopt (THE NORMALIZE-THEN-REFETCH LAW: the refetch wins) → `ObjDrop`/ladder/armed `RecDelete`; 0x01f67 +0x41 = 0 and 0x01f6f the +1 on ALL paths | `cast_import`, `import_arm`, `copy_rec31`, `DG_TMPL_A`, `DG_TMPL_B`, `DG_FMT_IMPORT`, `LIT_19D1` |
| `cache_load_walks_the_tag_builds_the_17_word_record_scene_arm_and_dances_the_gcache` (EB0B10 fn09 0x0b10) | THE WHOLE LOADER 0x0b60 → 0x0fc3: the FAR66 `SceneRecHandle` → 0x0b77 `RecSeek(&hi, &pos)` (the hi slot first) → the window ladder (`wrapped = 1`, flag 1, `hi = pos + 0x1d`) → 0x0bc4 `RecRead` → 0x0bff `RecFind(handle, pos + i)` → `RecType` → `size10` → `FarAllocW(n + 1)` → THE 17-WORD `Rec34` BUILD in the target's scrambled store order (field 12 LAST) → 0x0cd0 `RecCtor` → the slot-0x14 `assign14` on the staged buffer → the string into `l1` → the FIRST buffer's `FarFree` → 0x0d6c `ThingRefAdd` → `FarAllocW(n + 1)` → `ThingStrCopy` → the line into `l2` (the 1996 leak: that buffer is never freed) → 0x0e91 `RecIsEmpty` → the `flags != 0` arm 0x0ea5 `SceneObj(0xd2, flags)` with the IN-ARM 0x0ed2 −7 → the gCache dance 0x0f34..0x0fb4 → the scope-end dtors `l2` THEN `l1` → the return IS `gCache` | `cache_load`, `Rec34::template`, `REC34_ORDER`, `FL_SIZE`, `TAG_SCENE`, `TALLY_SCENE` |
| `cache_load_thingref_arm_needs_zero_flags_and_refunds_0xb_in_arm` | `flags == 0` → 0x0eea the 0x36 `ThingRefObj(0xd1, &l1, &l2, flags)` (BOTH lists adopted, l1 first) with the IN-ARM 0x0f20 −0xb; a `RecFind` miss → 0x0e29 `MsgSend29(ds:0x1dec)`; `pos == hi` → flag 2; an untyped found record → flag 4 + `done` with no strings appended; the LONG carries the refund plus the gCache `ObjDrop` ladder | `cache_load`, `TAG_THINGREF`, `TALLY_THINGREF`, `FL_SEEK2`, `FL_TYPE`, `FL_EMPTY`, `DG_MSGDEC` |
| `cache_load_terminates_on_nul_cr_lf_and_the_0x1e_entry_window` | 0x0bf3 the tag compare is the SIGNED char widened to WORD (0xfa only) — a plain byte takes the `EntryAddCh`-into-`l2`-THEN-`l1` arm (0x0e37/0x0e41); the walk ends on 0x1e entries, NUL, CR (0xd), LF (0xa) and the byte at index 0x1e is never read | `cache_load`, `REC_CB`, `REC_CR`, `REC_LF`, `entry_add_ch` |
| `cast_sub_new_inits_the_header_allocs_the_cell_block_then_prices_the_tally` + `cast_sub_free_decrements_first_then_frees_the_block_then_releases_the_header` (HH025C fns 29/27) | 0x1a8a `ListInit33` BEFORE the 0x1a90 {0x1978, sel} store → 0x1aa8 `HAlloc1(n*16 + 4)` (the +4 block header) → 0x1ac1 `HInit1(h, 0x10, n, 0x215, ds:0x348)` → +8 = h → 0x1b1c +1; the null block → 0x1b0f the ds:0x2285 assert and the +1 STILL runs. The dtor: 0x1b39 `--tally` FIRST, 0x1b60 `HFree1(h, 6, 0x10, 0, 0x1d, ds:0x235)`, 0x1b6c `Release51(p, flag)`, the 0x1b79 bit-1 `FarFree` OUTSIDE the null test (the null arm frees the null pointer) | `cast_sub_new`, `cast_sub_free`, `SUBCELL_VT`, `HINIT_ESIZE`, `HINIT_TAG`, `HFREE_TAIL`, `LIT_9348`, `LIT_9235`, `DG_ASSERT_2285` |
| `cast_cell_get_asserts_while_in_range_and_walks_the_16_byte_stride` (fn28 0x1aab) | THE CELL-STRIDE LAW: the 66-`ja` form asserts on `count > idx`, so all five in-range indices trip `ErrAssert29(ds:0x2294)` (0x1ac9) while the walk's 6th index reads no cell and asserts nothing; the cell is `*(es:bx+8) + idx<<4` | `cast_cell_get`, `CELL_STRIDE`, `DG_ASSERT_2294` |
| `cast_list_new_allocs_the_roster_and_builds_the_five_wells_between_the_row_list_steps` + `cast_list_free_walks_the_five_wells_by_stride_then_the_row_list_then_the_releases` (HH025C fns 03/04) | 0x0274 `FarAlloc(0x37)` → 0x0288 `CastClear19(+0x27)` → 0x0296 the {0x1990} vt → 0x02a4 THE FIVE WELLS `CastSubNew(+0x17, 5L)` — its list-init/halloc/hinit/+1 ladder nested BETWEEN the row list's clear and its init → 0x02b9 `ListNew33(+0x27, 5L)` → 0x02cb +0x23 = 0x80 → 0x02d7 +0x15 = 0 → 0x02e0 +1. The dtor: 0x0307 −1 → the 0x0312 null test → the `di < 5` walk (0x0328..0x0356) releasing each WELL by its stride address (base + idx<<4) → 0x035f the row list's slot-0 → 0x0377 `ListRelease33(+0x27, 2)` → 0x038b `CastSubRelease(+0x17, 2)` → 0x039f `CastRelease19(+0x27, 0)` → 0x03b5 the bit-1 free; the LONG nets −2 | `cast_list_new`, `cast_list_free`, `CASTLIST_CB`, `CASTLIST_VT`, `CAST_CELLS`, `CASTLIST_FLAGS`, `CASTLIST_W15` |
| `script_id_get_and_put_key_kind_four_on_the_script_window_handle_read_first` (HI03CC fns 05/06) | 0x03e8 `ScriptGet6(4, ScriptH)` / 0x041b `ScriptPut6(4, w, ScriptH)` at the [0x4f48] APIV cell — the handle cell is READ FIRST on BOTH arms (the script pane's data-side contract) | `script_id_get`, `script_id_put`, `SCRIPT_KIND`, `DG_SCRIPT_H` |
| `cast_dump_flushes_the_head_each_row_by_the_end_law_then_the_tail` (HO0978 fn14 0x0978) | the animation-selection screen: 0x0992 the `[0x4f0c]+0x54c` flush slot gets the ds:0x2220 head; the row walk `count > r` fetches each row record (`ListFetch24b(cast+0x27, r)`, 0x09ba — a FRESH vtable read per row) and flushes `(rec+4, rec+8 + rec+4 − 1, rec+8, r, ds:0x2229)` = (len, END, start, index) at 0x09f8; 0x0a1a closes with the ds:0x2252 tail; `count 0` still flushes the head/tail pair | `cast_dump`, `picker_rows`, `PickerRow`, `FLUSH_SLOT`, `DG_DUMP_A`, `DG_DUMP_B`, `DG_DUMP_C` |

The GUI seam stayed concrete (no invented abstraction): the script pane's
laws ride the existing `hwh-editor-gui` `--nogui` round-trips plus
`hwh-editor::doc`'s `write_facing_op` coverage; the `ScriptIdGet`/`ScriptIdPut`
pair above is that pane's data-side contract, pinned through the trait.

### Round 53 — src2 wave 3: the engine core (band 0x10d0) (`hwh-logic::core`, core.rs, 2022 ln)

MAIN16 seg 27, gid 0x10d0 — the pose/verb menu family the editor drives:
33 modules (5128 lines), 29 unique functions + the four method tables
(the Z-triples GA0048/GA04C4/GD0E90 are byte-identical renders; MEI1380
is the census monolith, MEI1380A/B the cutover split; MCI0CC2 rides
GC0CDA's include, GF1DCB rides GF1DA8's, MO1C36 rides FS1C99's — the
`push cs; call near` TUs). Seam: `CoreSys` (the C's extern table across
segs 1/5/7/9/12/24/28/29/34/40/44/45/48/54/55 + the APIVTBL slots
ds:[0x4f0c] + the node's own +0x23 method slot); the DGROUP 0x10 live
count is `Machine::inst_count`; the heap objects ride the `actor` model
types (five new `Obj` variants: MenuNode/MenuEntry16/Pose26/PoseNode/PoseRec).

| src2 function (module, offset) | Port symbol | Notes |
|---|---|---|
| `MCI0CC2` `ColorIndex` @ 0x0cc2 | `core::color_index` | the bytes are `mov ax,2; retf` — 2, not the census's "get character by index"; the callers cwde-widen to the LONG colorIdx |
| `G27B06D8` `MenuEntryCtor` @ 0x06d8 | `core::menu_entry_ctor` | alloc 0x4a, EntryBaseCtor(node, thing, 4, ColorIndex), the TWO stamp pairs (0x0ddc/+0, 0x0e38/+0x18, METHOD word first), w48 = extra, `inc ss:[0x10]` on EVERY arm (0x074a) |
| `MNE075A` `MenuEntryFromItem` @ 0x075a | `core::menu_entry_from_item` | the thing rides item+0x44/+0x46, w48 item+0x48; the same stamp pairs; the tally rides every arm (GA04C4's near twin 0x08bb) |
| `GB07E5` `MenuEntryDtor` @ 0x07e5 | `core::menu_entry_dtor` | `dec ss:[0x10]` FIRST (0x07fa, before the null test), the kill-stamp re-write, MenuCleanup9(node, 0), si&1 → FarFree |
| `GB0BE1` `MenuEntryUnlink` @ 0x0be1 | `core::menu_entry_unlink` | PopupRemove45(VTB2 = ds:[0x4f50/0x4f52], thing, w48) — the SECOND table pointer, not the APIVTBL |
| `GB0C18` `MenuEntryUnlinkHide` @ 0x0c18 | `core::menu_entry_unlink_hide` | the GB0BE1-identical block, then PopupHideThing44(vtbl, thing) — the thing pair ONLY (add sp,8) |
| `MTC0C6A` `EntryMatches` @ 0x0c6a | `core::entry_matches` | EntryBoundedGet(thing LONG, w48); the compares are DWORDS (the re-read thing vs param_3, the index vs the return); WORD return |
| `GC0CDA` `MenuEntryCreate` @ 0x0cda | `core::menu_entry_create` | MenuInit9(node, 4, ColorIndex); key = p2->[8] (66 dword); LookupFmt(ds:0x1f88, key, &outA, &outB, node+0x48); != 3 → the ErrBox54+ErrBox2 13-word block; thing = ThingFetch12(outA), dx→+0x46 FIRST; tally++ (the null path falls through) |
| `GA0048` `MenuEntryInit1`/`InitList1`/`InitKey1` @ 0x0048/0x011a/0x01d9 | `core::menu_entry_init1`/`init_list1`/`init_key1` | the unit-1 Z-triple: obj = MenuEntry(src) → EntryQuery's dx:ax feeds EntryInit10 (the chained value crosses); TextListInit's `this` feeds Z1 as src (the hoisted-key block); the key-alias twin feeds KEY as the list, the dead middle param never read; `tally += 4` = the DEAD [bp-0x16] local |
| `GA04C4` `MenuEntryInit2`/`InitList2`/`InitKey2` + `Dup` 0x0871/`Build` 0x0982/`Format` 0x0afa | `core::menu_entry_init2`/`init_list2`/`init_key2`, `menu_entry_dup`/`menu_entry_build`/`menu_entry_format` | unit 2 byte-identical; Dup: alloc+FromItem+`sub ss:[0x10],0xe` (NET −13, the band's only sub-constant), the branchless merge, MenuAssign9, the w48 copy; Build: the FOUR chained constructions + the newest-first release unwind, EntryInit10(node, &obj4); Format: FormatLabel(ds:0x1f76, 4, **src→+0x44→+0x15, src->[0x48]) double-les, −1 → ErrBox1+ErrBox2, TextListInit(&obj, &buf) |
| `GD0E90` `MenuEntryInit3`/`InitList3`/`InitKey3` @ 0x0e90/0x0f62/0x1021 | `core::menu_entry_init3`/`init_list3`/`init_key3` | unit 3, byte-identical (registration cells only) |
| `MEI1380B` `MenuEntryInit`/`InitList`/`InitWrap` @ 0x1380/0x1452/0x1511 | `core::menu_entry_init`/`init_list`/`init_wrap` | the Z-run trio; Z3 runs the ctor off KEY and COMMONS &obj ([bp-0x12]) as Z1's key — the ctor's dx:ax return feeds the near call; MEI1380 = the census monolith (one port, both cites) |
| `GA025C` `PoseCreate` @ 0x025c (+ `PoseDestroy` 0x036c, `PoseReset1` 0x03d9, `PoseQuery99` 0x042f, `PoseNoop` 0x044a) | `core::pose_create`/`pose_destroy`/`pose_reset1`/`pose_query99`/`pose_noop` | the 0x26 node: PoseInit7(node, kind, 1, 2, −1), the 0x0467 stamp, +6 = 0xe/+8 = 0xd, TextListInit(node+0x16, 0L), the flag ladder bit order 1,4,2,8 (1e5c, 1e7d, 1eb5, 1efc, 1f52); destroy mirrors (dec first, the kill stamp, release+0x16, Cleanup7, si&1 free); the `74 00` empty-if rides as the compare-only observable; the `PoseClassMethods` table (7 × far, base 0x045f) |
| `GD10A4` `PoseRecCreate`…`Drop8` (7 fns, 0x10a4…0x12ae) | `core::pose_rec_create`/`destroy`/`setup`/`noop`/`get_minus1`/`count`/`drop8` | the 0x20 record, stamp 0x1327: create stamps [0x1e] = 0xffff; Setup = w8 store BEFORE PoseSet7, PoseGet7 TWICE (the first discarded), ListAppendStr(node+0xe, PosePair7), the SIGNED `% 100` vs [0x1e]−1 → Warn29(0x1f94) and CONTINUE; Count = the loop-bottom walk, the G_ARRAY count re-read per test, the LAST 727 result wins; Drop8 = the verbatim (vtbl, 0, 8, w) marshal; the `ZUnitMethods` table (6 × far, base 0x131f); MEI1380A re-renders the seven (one port) |
| `MID12DA` `MenuId` @ 0x12da | `core::menu_id` | (SIGNED word@+8 / 100) · 1000 + word@+0x1e · 100 + 6 — the 16-bit `cdq; idiv` + imul pair (the bytes win vs the decomp's 32-bit render), WORD return, wrap is behavior |
| `PSC1594` `PoseCtor` @ 0x1594 (+ `PSR1698` `PoseReset` 0x1698, `PSD1706` `PoseDtor` 0x1706) | `core::pose_ctor`/`pose_reset`/`pose_dtor` | the 0x2b popup node: alloc + BaseInit + the 0x1e37 stamp (METHOD-FIRST, the bytes at 0x172b/0x1731) + ListCtor(node+5) + PoseReset (the far call); Reset clears popupId/mode→1/selection/cb/arg/labels; the dtor = dec first, re-stamp, MenuCreateDrain (the FAR call, NOT Reset), the gated Dispose, ListDtor(node+5, 2) push-2-first, ListFinalize, m&1 free; `PoseMethods` base 0x1e2f |
| `GE160C` `PoseCreateE` @ 0x160c | `core::pose_create_e` | the G27E factory: the ctor's twin + MenuAppendAll through the (a, b) WORD pair as the src far (off-low); both sibling calls FAR (this file is its own TU — the PSC1594 include law inverted) |
| `MAA17C7` `MenuAppendAll` @ 0x17c7 | `core::menu_append_all` | the per-iteration order: count RE-READ (src+4, unsigned) → alloc-first `new MenuEntry(RefArrayFetchAt(src, i))` → the −4 INSIDE the armed region (0x1832) → RefArrayAppend(node+5, fresh) → i++ (the LONG local) |
| `MA18B2` `MenuAppend` @ 0x18b2 | `core::menu_append` | the single append: alloc 0x10, the ctor on the non-null arm, the −4 IN-ARM (0x18fc), the append rides the copy slots (null fresh = 0:0) |
| `MCD1968` `MenuCreateDrain` @ 0x1968 | `core::menu_create_drain` | WHILE the +9 count (re-read): RefArrayRemoveAt(node+5, 0L) → TallyFree, its WORD return ZERO-EXTENDED INTO the live count (0x19c1/0x19c5) → `delete e2` (slot 0, flag 3); the tail clears selection (+0x21) |
| `MTL1A18` `SetLabels` @ 0x1a18 | `core::set_labels` | the four words copy IN ORDER into the +0x19/+0x1b/+0x1d/+0x1f block (the bytes: [si], [bx+2], [bx+4], [bx+6]) |
| `MM1A68` `MenuMode` @ 0x1a68 | `core::menu_mode` | THE LATCH: gated popupId ≠ 0:0; TWO SEPARATE ifs (the 0x1ab7 redundant re-test) — SHOW +0x238 on 0→nonzero, HIDE +0x23c on nonzero→0; the mode byte writes LAST, from the param |
| `POP1AE2` `PopupCommit` @ 0x1ae2 | `core::popup_commit` | the seven steps: the labels[2]/[3] gate WRAPS the body; Dispose (gated) → Create(items = +0x19, extra 0, help ds:0x1fb4, template _ZUMEND, node, style 4) with the dx:ax stored STRAIGHT into +0x15 (NEW-4) → null → ReportError(0x1fb5) + return → mode == 0 → Hide → per-entry AddItem(popupId, pack(ent->f8, ent->fa)) ONE-les → CountCommit(id, selection + 1) |
| `MO1C36` `MenuOpen` @ 0x1c36 | `core::menu_open` | the (DWORD) bounds test first (`mov al,0` miss, ROUND-1 FIX), the +0x21 store, the COMMITTED CountCommit(id, sel+1) 3-word block, return 1; the FS1C99 TU carries its definition (the near-call law) |
| `MF1CE0` `MenuFind` @ 0x1ce0 | `core::menu_find` | the register-si walk, UNSIGNED (DWORD)i < count (re-read); Fstrcmp(the string far AT e+8, the one AT nm+8) == 0 (the ROUND-1 REWRITE); hit → i, miss → −1 |
| `FS1C99` `FindSelect` @ 0x1c99 | `core::find_select` | MenuFind (far 0x1cb7) → miss `mov al,0` (NOT the pilot's 0xff00) → the NEAR MenuOpen 0x1cd4 (the TU's own definition) returns ITS al |
| `SC1D7B` `SetCallbacks` @ 0x1d7b | `core::set_callbacks` | the two dword stores: +0x23 cb, +0x27 arg (the decomp and the pilot agree) |
| `GF1DA8` `CommitForward` @ 0x1da8 (+ `GF1DCB` `CommitDispatch` 0x1dcb, its include) | `core::commit_forward`/`commit_dispatch` | the forwarder passes ONLY its SECOND far parameter; the dispatch = CommitQuery(popupId) → selection = count − 1 (the dec ax, ONE expression) → the node's own +0x23 method fires with the +0x27 LONG arg (seg-first), gated on the dword test — the APIVTBL +0x254 slot law |

Reconciled owners: `actor` (Far/FarPtr/Heap/Obj — the band REUSES the
16:16 far-heap model, the five Obj variants additive), `textlist` (the
same 0x10 list header read as vt/len/buf/cap — the MenuEntry class block
and the text-list block are one shape), the `Obj::World`/command band
(the menu node's +0x23 callback consumer).

Gates (this round's own): `tests/core.rs` 42 gates on a recording
`CoreSys` mock (the src2_models convention) — the gInstCount ladder on
every ctor/dtor arm (+1/−1-first/null arms, the −4 new-arms, the −13
Dup net, the Drain's movzx ADD, the DEAD [bp-0x16] +4 across all twelve
Z renders), the stamp pairs (tag/method-first, kill-stamps), the list
orders (the flag ladder 1,4,2,8, the Append-All walk, the Drain
pop-and-decrement, the SetLabels block order), the chained-expression
forwardings (the Z trio's dx:ax → EntryInit10, the Z2 `this` → src, the
Z3 key-ctor/&obj commoning, Build's w48-first reads + newest-first
unwind, Format's double-les + ErrBox arms), the latch/commit machine
(MenuMode's two independent ifs, PopupCommit's seven steps + gates,
MenuOpen's bounds, FindSelect's near-call law, CommitDispatch's
query-dec-and-cb), the signed-div MenuId formula, and the five-variant
heap put/get shapes.

### Round 59 — src2 editor-form bands (0x1010-0x1038) (`hwh-logic::forms`, forms.rs, 1242 ln)

Five HH16.EXE gids, one module: **0x1010** (`DB0000` + `PDP09C1`,
ord 3), **0x1018** (`DE0000`, ord 4), **0x1020** (`DF0000`, ord 5),
**0x1028** (`DG0000`, ord 6), **0x1038** (`DI0000` + `SCN0035`,
ord 8) — the editor's form/dialog machinery. The C renders the
census's class-1E heads as `Ord<N><Name>` bodies; spans it leaves as
census comments ride as gap rows (offsets as law, bytes unrendered =
the phase level). Seam: ONE `FormsSys` trait for all five gids (the
C's extern surface — the GDI/KERNEL/DDEML/MMSYSTEM/COMMDLG modrefs,
the WIN87EM FP-patch class, the class-1E `es:[bx]` far-access idiom,
the `fild`-loading FPU probes); the EXE-DGROUP cell blocks the five
modules own ride `FormsDgroup` (the DA0000 EXE-DGROUP law,
`SCN0035`'s block-2 proof at 0x11EA); the CRT `Chk1` stack checks
reserve the frame and are inert (each fn doc cites its size).

| src2 function (module, offset) | Port symbol | Notes |
| --- | --- | --- |
| `DB0000` `Ord3DibPair` @ 0x0000 [0x0000,0x0052) 82B fx4 | `forms::ord3_dib_pair` | chk(8); GDI:84 ×3 — (id,0L,1) → a, (id,0L,2) → b, (id,a,0) (the fx @0x3f); returns the SECOND pair (0x0044 `mov dx:ax`) — the CreateDIBitmap/palette-pair shape |
| `DB0000` `Ord3Transform` @ 0x015c [0x015c,0x020e) 178B fx5 (+ the byte-identical twin @ 0x027d, SIB[0x015c]) | `forms::ord3_transform` | chk(0x10); mode 1 → the lcall + the &-local pushes, jmp 0x1f5; mode 2 → the [bp-0xa..-4] quad split into two dwords, two lcalls, the recombine; 0x01f5 `nop; push cs; call 0x0219; add sp,4; di = ax`; default → 0 (0x0203 `xor ax`). ONE port for the twin (the census SIB law, the RP0667 no-cross-branch law) |
| `DB0000` `Ord3FpuTween` @ 0x285b [0x285b,0x2a09) 430B fx38 fpu28 of2 | `forms::ord3_fpu_tween` + `TweenFrame` | THE FPU TWEEN FN: chk(0x24); mode 0 → 0 (0x2874 `je 0x29ff`); the x-scale `fild word(obj+4) − fild word(obj+0)` over `fild dword(m2+4)` → qword [bp-0x12]; the y-scale `word(m2+6) − word(m2+2)` over `dword(m2+8)` → [bp-0x1a]; the import-pair gate 0x28e5-0x2906; the four fild/fdiv/fadd-dword-[0xb19]/KERNEL-FP-lcall chains → a/b/c/d ([bp-0x26..-0x20]); the 9-push BlockTransfer 0x29a6-0x29f7; AX → 0 else si = 9. 30 of the segment's 39 WIN87EM patch sites ride this fn |
| `DB0000` `Ord3Devmode` @ 0x2a09 (walk-end 0x2a25 ARTIFACT → TRUE [0x2a09,0x2a88) 127B fx1) | `forms::ord3_devmode` + `Devmode` | chk(0x34); the CRT memset(&m,0,0x34) (the lcall 0x2a1b-0x2a28); size 0x34 (the dword store = size+pad); w[0]/w[1] = [0xb62]/[0xb64]; flags 0x40102 \| 0xc; the query import; zero → 0 (0x2a70 `je 0x2a88`); else the [0xb62]/[0xb64] write-back and m.r[0] |
| `PDP09C1` `?Fn0a0d` @ 0x0a0d [0x0a0d,0x0a9a) 141B | `forms::node_scale` + `PopupNode` | the near callee: `EngineNodeQuery(4)` at 0x0a17 (result unused — the FLAG row); the tag-0x28 `f20 != 0` short-circuit returns the +0x20 dword's LOWORD (0x0a2c-0x0a46); the mode field +0xe on the tag arm / +0xa otherwise (0x0a53/0x0a5c); the scale table 1→2, 4→0x10, 8→0x100, else 0 |
| `PDP09C1` `?PopupDispatch` @ 0x09c1 [0x09c1,0x0a0d) 76B, the in-degree-11 hub | `forms::popup_dispatch` | tag == 0x28 (0x09d5) → `NodeScale << 2` (0x09e3/0x09ea `c1 e0 02`); else `NodeScale × 3` (0x09f3, 0x0a01-0x0a08 `2ax+ax`) — the app-window2 ledger 2026-10-20 settles the census's ×5 label as a decode error; NodeScale fires ONCE PER ARM (the call sites 0x09e4/0x09fb) |
| `DE0000` `Ord4FlagGet` @ 0x06ff 24B fx1 (FUN_1018_06ff) | `forms::ord4_flag_get` | chk(0); return byte [0x508a] |
| `DE0000` `Ord4DdeDriver` @ 0x0717 (walk [0x0717,0x0b0f) 1016B TRUE fx37) | `forms::ord4_dde_driver` | the segment's largest fn: the `w` farpair reads (+0/+2, +4/+6), the mode gate, the DDEML call, the `(dword)w == 0` re-test, the return arm |
| `DE0000` `Ord4Stub` @ 0x0bdb 21B fx1, SIB class ×9 | `forms::ord4_stub` | THE 21-B NO-OP STUB — the class-1E head + `xor ax,ax` + Chk1 + `1f 5d 4d cb`; one port, nine census cites |
| `DE0000` `Ord4Fwd` @ 0x0cd6 35B fx2, SIB class ×6 | `forms::ord4_fwd` | THE 35-B FORWARDER (the (a,b) pair to its target); one port, six cites |
| `DE0000` `Ord4InstGet` @ 0x0e30 24B fx1 (FUN_1018_0e30) | `forms::ord4_inst_get` | chk(0); the DDEML instance-id cell read |
| `DE0000` `Ord4InstSet` @ 0x0e48 27B fx1 (FUN_1018_0e48) | `forms::ord4_inst_set` | chk(0); the instance-id store |
| `DE0000` `Ord4PairGuard` @ 0x11a4 77B fx2 (FUN_1018_11a4) | `forms::ord4_pair_guard` | the pair null-guard (the filter's mask-0x10 arm): `a == 0 \|\| b == 0` → 0, no import; else the DdeCallback lcall and the `(ax == 0)` WORD return. THE OVERLAP LAW: the C's args are p->+0x8 AND p->+0xa, so the key LONG at +0x0c rides INSIDE b |
| `DE0000` THE DDE FILTER WALK @ 0x11f7 204B fx1 of1 (0f 85 jne @0x123c) | `forms::ord4_filter` | chk(4); the list/`ds:0xf76` head select (0x1211-0x121b) / the `es:[bx]` head (0x1223); the for-walk `p = *(void far* far*)p`; the five-mask ladder — 2 key-eq, 1 key-ne-nonzero, 4 `lo ≤ node.lo && node.hi ≥ lo`, 8 exact (lo,hi), 0x10 the pair-guard near call; EVERY node tests-and-returns (0x12b4 `mov dx:ax`) |
| `DE0000` `Ord4Transact` @ 0x15f9 (walk-end 0x163a ARTIFACT → TRUE [0x15f9,0x1648) 79B fx2) | `forms::ord4_transact` | the transaction wrapper: the find arm's 0x1617 near call (the pushes [bp+0xc],[bp+0xa] collapse to the pair-guard (cb,ct) — round 83: seg1:0x153a far-strcmp INTERNAL), the 0x161d-0x1626 lcall (fixup @0x1622 = **seg21:0x1873 INTERNAL** vtable-slot +0x50 thunk of the [0x6c64] singleton — the census's "DDEML:80" label retires on the fixup bytes), the (h, data LONG, cb, ct) frame |
| `DE0000` `Ord4ResLoad` @ 0x1b5d 60B fx3 | `forms::ord4_res_load` | the resource-handle loader (the DGROUP resource cell + the load import) |
| `DF0000` `Ord5StateGet` @ 0x0000 33B fx1 | `forms::ord5_state_get` | chk(0); the state getter — the (dx,ax) pair out of the DGROUP state cells |
| `DF0000` `Ord5RunA` @ 0x01b0 94B fx3 | `forms::ord5_run_a` | the two-phase runner (A): the `es:[bx]` dword + the (w2, m1, m2) frame, the phase pair |
| `DF0000` `Ord5RunB` @ 0x020e 93B fx3 (THE +0x9 VARIANT) | `forms::ord5_run_b` | the byte-near twin over `es:[bx+4]` — the same shape, the +9 field |
| `DF0000` `Ord5Relay` @ 0x2271 51B fx2 | `forms::ord5_relay` | the +0x14 dtor relay: chk(0); the field read + the far relay |
| `DF0000` `Ord5WipeX` @ 0x3561 (walk-end 0x35d0 → TRUE [0x3561,0x35d6) 117B fx3) | `forms::ord5_wipe_x` | THE X-MARCH (wipe-left): chk(8); the rect = the DGROUP [0x1014..0x101a] copy (4 words, round-73 decode); si = [bp+6], si ≤ 0 → 0xa (0x358f/0x3593, the SIGNED i16 gate); rect[1] −= si, rect[3] = rect[1] + si; the invalidate/paint pair (0x35a3-0x35c2) at `[bp-6]` with the HWND [0x6316]; round-73 DECODE: the march LOOPS internally — entry lands on the gate 0x35c8 (`83 7e f8 00` / `7f ca` jg body), 0x35c2 `or al` / 0x35c4 `je 0x35c8` continues while rect[1] > 0, 0x35c6 `jmp 0x35ce` exits ([VERIFY-al] retired — the C render's one-step-per-entry collapse superseded; the port loops) |
| `DF0000` `Ord5WipeY` @ 0x3b1f (walk-end 0x3b4b → TRUE [0x3b1f,0x3ba7) 136B fx1) | `forms::ord5_wipe_y` | the Y-MARCH TWIN over [0x10c4..0x10d2]: the 0x3b65/0x3b69 default; rect[2] += si (0x3b6e), rect[4] −= si (0x3b71); the pair at the frame's two HALF-rects — round-73 DECODE: `[bp-0x12]` = words 4..8 pushed FIRST (0x3b75 `8d 46 ee`), `[bp-0xa]` = words 0..4 second (0x3b7a `8d 46 f6`) ([VERIFY-alias] retired with the byte order); the march LOOPS like the X twin (0x3b99 `83 7e ee 00` / `7f cf` jg body, 0x3b93 `or al` / `je` gate, 0x3b97 `jmp` exit) |
| `DF0000` THE 13-CASE cs-JUMP-TABLE DISPATCHER @ 0x3c30 255B fx3 of1 (the run [0x3d2f,0x3d49) 26B IS the 13-word table, zero fx, cs-relative) | `forms::ord5_dispatch` | chk(8); si = [bp+8], di = [bp+0xa] (byte-confirmed 0x3c44/0x3c47); `push cs; call 0x10b0` (the prelude DECODED round 73: chk(0) then near call 0xeb7, the tick-engine twin); bx = [bp+6], bx > 0xc → 0x3cef (0x3c51/0x3c54); `bx += bx`; `jmp cs:[bx+0x3d2f]`; per-case arm `push di, si; push cs; call; add sp,4; jmp 0x3cef` — all 13 near-call targets byte-resolved (round 73); the epilogue restores [0x10e4..0x10ea] and runs the invalidate/paint pair (0x3d07-0x3d25, the fixups → gid-0x10a0:0x0e9/0x2f5) |
| `DG0000` `Ord6Open` @ 0x0000 61B fx4 | `forms::ord6_open` | chk(0); `[0x11d8] == 0` → the KERNEL:116 device-id fetch @0x001c (the name pointer `ds:0x11da`); `[0x11d8] = ax` — THE DEVICE-ID SINGLETON; the GDI:36 probe; the MMSYSTEM send with the (op, id, 0x66, 153) shape |
| `DG0000` `Ord6Register` @ 0x003d 48B fx2 | `forms::ord6_register` | the callback register: `push b,a,ds:0x570e; lcall GDI:36; add sp,8`, then `push 0; call 0x0000` = the Ord6Open(0) tail (the singleton rides the tail) |
| `DG0000` THE 5-CASE MCI DISPATCHER @ 0x006d 66B fx4 (FUN_1028_006d) | `forms::ord6_mci` | chk(0); the case table (the MCI string-op band) |
| `DG0000` `Ord6Notify` @ 0x00b9 57B fx1 (FUN_1028_00b9) | `forms::ord6_notify` | the MCI notify filter: the message-word gate + the callback pair |
| `DI0000` `Ord8Ctor` @ 0x0000 53B fx1 | `forms::ord8_ctor` | THE 10-B-HEADER ctor: chk(0); `es:[bx] = 0; es:[bx+2] = 0L; es:[bx+6] = 0L` (bx = [bp+6]) |
| `DI0000` `Ord8Launch` @ 0x0035 49B fx2 | `forms::ord8_launch` | the named launcher: the (a,b,c) frame + the 0x11EA window-name cell (SCN0035's block 2) |
| `DI0000` `Ord8Counted` @ 0x0066 67B fx3 | `forms::ord8_counted` | the count-pass launcher: the two outer lcalls target **seg17:0x0619 INTERNAL** (DI0000 imports no USER.39 BeginPaint — the "begin-paint sandwich" gloss retires), the middle lcall's fixup = **seg1:0x480f** (the BCC CRT copy helper) with cx = 0xb = 11 = the copy WORD COUNT (`COUNT_0XB`) |
| `DI0000` `Ord8ClipOpen` @ 0x135f 60B fx5 | `forms::ord8_clip_open` | the clipboard opens (the roll-6 ord45 sextet replayed): USER.60 GetActiveWindow → USER.137 OpenClipboard → push 1 (CF_TEXT) → USER.142 GetClipboardData → si; `!si` → USER.138 CloseClipboard + return 0; else push si → USER.139 EmptyClipboard, return si |
| `DI0000` `Ord8GdiAlloc` @ 0x13ee 71B fx3 (+ the tail 0x1435-0x147c) | `forms::ord8_gdi_alloc` | THE push-0x42 ALLOC shape (KERNEL.15 GlobalAlloc @0x1423 — the census's "GDI:15" label mis-mapped the modref, KERNEL not GDI — the 386 `shl/shrd` pack), the KERNEL.18/.19 GlobalLock/GlobalUnlock pair, then the USER 60/137/139/141/138 clipboard tail; return si |
| `DI0000` `Ord8FlagReset` @ 0x1484 26B fx1 | `forms::ord8_flag_reset` | chk(0); byte [0x572e] = 0 |
| `SCN0035` (the scene-manager stem TU — NO fn defs) | `forms::CELL_11EA_NAME` / `FormsDgroup::name_11ea` | the DGROUP block-2 OWNER: the 16-B zero window-name cell at 0x11EA the two DI0000 launchers consume (the atlas rows 111-113 pin gid 0x1038) |
| `DB0000` the import band: 54 spans, ALL class-1E heads, ZERO decomp FUN defs; 245 real imports + 39 WIN87EM FP-patch records | `forms::FormsSys` (the seam itself) | the FP-patch class (the roll-7 ord48 law, HH16 form): flg 0x0705, word4 = WIN87EM ord 2 (×37) / 3 (×2), every site a `9b` FWAIT / `90` NOP byte; modrefs 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER 6=WIN87EM; CHECKSUM fns 5558 + runs 5697 = 11255 ledger OK |
| `DB0000` the frameless FPU-helper run [0x26ed,0x2817) 298B fx14 (9 WIN87EM sites) + the runs [0x2677,0x2680), [0x2b8b,0x2bb9) | GAP | the block the tween fn's 30 patch sites pair with; the whole segment was decomp-skipped (the pure import band), the bytes are unrendered — the phase level |
| `DE0000` the head band fns 0x0000/0x0089/0x01cb/0x02c9(of2)/0x03df/0x04d3/0x051a/0x05af/0x0613/0x06b6 | `forms::ord4_fn0000`…`ord4_fn06b6` | PORTED fn-for-fn through `FormsSys::dde_span` (one site per fn, defs on starts); the DDEML enumerate band (137B…73B) |
| `DE0000` the mid bands [0x0bf0,0x0cd6), [0x0cf9,0x0e30), [0x0e63,0x11a4) (the 196B/124B/263B/114B conversation fns) | `forms::ord4_fn0bf0`…`ord4_fn1132` | PORTED fn-for-fn (14 fns); the SIB ×6 twin cells ride `ord4_fwd` (the census SIB law, one port per family) |
| `DE0000` the tail band fns 0x12ed…0x1f3e (FUN_1018_1429/14d8/1a9e/1b99/1bf0/1c51 + the 273B fx8 tail) + the runs (the 450B fx27 fn0x0717 ARTIFACT continuation, the 202B run [0x18bd,0x1987), the fn0x1a9e residue) | `forms::ord4_fn12ed`…`ord4_fn1e2d` + `ord4_run_18bd` | PORTED fn-for-fn (24 fns + the 202B fx1 run); the artifact continuations (fn0x0717 450B fx27 tail, fn0x15f9 14B tail, fn0x1a9e 54B data residue) stay run facts; CHECKSUM fns 7168 + runs 830 = 7998 ledger OK |
| `DF0000` the case-body band: 0x2a5d, 0x2acd (THE SEGMENT GIANT), 0x346c, 0x35d6, 0x364c, 0x373d, 0x382d, 0x391d, 0x3a0e, 0x3a96, 0x3ba7 — 11 of the dispatcher's 13 targets | `forms::ord5_fn2a5d`…`ord5_fn3ba7` | PORTED fn-for-fn, each arm "push di, si; push cs; call <site>; add sp,4; jmp 0x3cef" through `FormsSys::case_body`; the EDGE-EXPAND WIPE QUARTET 0x364c/0x373d/0x382d/0x391d (241/240/240/241B fx4) is ONE shape ×4, the shared law cited once on `ord5_fn364c` (the RP0667 law); round-73 DECODES: all 13 near-call targets byte-resolved, case 0 = fn 0x2a5d the THIRD WIPE MARCH over [0x0ffc] (NOT the 0x2271 relay — the C render's relay-shape naming superseded), the quartet's 241/240 split = the one-byte gate encoding (7-byte `81 /0` imm16 bound 0x200/0x1e0 in 0x364c/0x391d vs 6-byte `83 /7 0` zero compare in 0x373d/0x382d), NOT the literals |
| `DF0000` the head/mid fn band (0x0021…0x2271, incl. the 0x1c34/0x1c7f 75-B pair) | `forms::ord5_fn0021`…`ord5_fn21e9` | PORTED fn-for-fn (66 fns incl. the tick engines `ord5_fn0ca3`/`ord5_fn0eb7` and the sorter `ord5_fn10c9`) through `FormsSys::df_span`; the 97-B pair (0x1b72/0x1bd3) and the 75-B pair (0x1c34/0x1c7f) cite ONE port each (the census SIB law); the runs (the 1294-B fx14 run [0x144c,0x195a), the 6-B shared cells 34d78629 ×6 / 3b95878d ×4) stay run facts; ZERO imports, all 274 fixups internal; CHECKSUM fns 14137 + runs 1552 = 15689 OK |
| `DI0000` the window fn band 0x00a9…0x1317 + THE fx62 POINTER-TABLE RUN [0x0aa1,0x0bd9) 312B fx62 | `forms::ord8_fn00a9`…`ord8_fn1343` + `ord8_ptr_table_run` + `ord8_stub` | PORTED fn-for-fn (49 fns) through `FormsSys::win_span` + the fx62 run through `FormsSys::ptr_table_run`; round-73 DECODES: all 48 code spans walk clean start→`retf` at exact census ends (uniform `8c d0 90 45 55 8b ec 1e` prologue), the run = the 0x11c-record class's pointer grid (60 relocated far fn ptrs: 26 DI band fns + 3 SIB twins + 33 gid-0x1040 fns + slot 0 → the run's own 68B descriptor tail {0x011c,3}/0x26/{0x1077,3}/0x3c; cell 1 NULL) consumed by the fn-0x0352 ctor (FarAlloc(0x11c) via ord1:0x415e, record +0 = 0x0aa9 literal / +2 = 0x0aa1 fixup, +0x118 dword, ss:[0x10] tally) and the fn-0x03b8 +0x118 setter; the SIB pairs (0x0695/0x07ce, 0x0bd9/0x0d49, 0x0f3d/0x0f94, 0x109b/0x1173) and the 21-B stubs 0x123c/0x1302 cite ONE port each; the import farm [0x1317,0x149e) is the ported sextet band; CHECKSUM fns 7010 + runs 1141 = 8151 OK |
| `gid 0x1040` the fx62-grid fn band (ord 9): the 33 grid targets 0x026c…0x2c24 (8099B) + the near-called 0x0622 id helper — DECODE-DRIVEN (no src2/app render, no decomp; ported from the HH16.EXE bytes, round 75) | `gridclass::ord9_ensure` … `ord9_pos_in_item` + `ord9_id_take` | PORTED fn-for-fn (33/33) over `GridClassSys` (seg1 ChkN/0x480f/0x395c, seg22 0x054e/0x03dd, seg37 the huge manager 0x0e33/0x0fe6/0x0e6c/0x0fd1/0x029c/0x103c/0x0ddd/0x0833/0x0cea, seg8 the direct 0x0ea1/0x0f03 + the virtual-di rows 0x0f68/0x109b/0x1173/0x0997/0x0a26/0x0486/0x0501/0x0581): THE GRID ROW table (59 slots cell-exact, `GRID_ROW_TARGETS`), the BE word/dword swap law (`be16`/`be32` — sub +4/+8/+0xc, item +4 counts stored n-1, entry +5..+7 colors 0xffffff sentinel), THE HUGE LAW (`KERNEL.113 __AHSHIFT` = 3 carry, `HugePtr::add`/`linear` — 7 st5 sites in seg 9), the 0x11c-record layout (+0x10c sub, +0x110 callback FIELD call, +0x114 master flag), the 0x28 sub-record (items 0xe / entries 0xc / the byte pool, DIRTY 0x2000), open's -0x27 fallback stamps (0x10000 pair, the 0x0622 DGROUP ticket id, the 0xffff count), save's staged-head write-back, delete's 0xc/0xe shifts + shrink + L refresh, the seek pair (the [bp-4] unset-frame dx quirk [VERIFY-decode 0x2693]; the delete idx sign [VERIFY-decode 0x2127]), add's 0xff94 law, the range test's pairwise compare; 8 fns' walk-gap tails folded (true spans in the module header); the segment's 18 non-grid spans + the 0x2d22 data island gap-cited |

Reconciled owners: `actor` (the band REUSES `FarPtr`/`Raw<N>` — the
0x24 popup node, the 0x14 DDE node, the 0x34 DEVMODE and the 8-word
wipe rects are packed byte grids, field offsets as law), `roster` /
`core` (the same class-1E `es:[bx]` far-access idiom and the
Chk1-opened prologue), `command` (the DGROUP-cell-as-`FormsDgroup`
field law, the same extern-table-as-trait seam), `roll` (the EXE
DGROUP block-2 proof `SCN0035` carries is the roll-1 gid band's own).

Gates (this round's own): `tests/forms.rs` 26 gates on a recording
`FormsSys` mock (the src2_models convention — every gate asserts the
C's observable: the cell value, the CALL ORDER, the arithmetic; never
a re-render of the C's text) — the DIB triple's call order + the
second-pair return, the transform's mode arms, THE FPU TWEEN'S
ARITHMETIC (the x-scale `(word[obj+4] − word[obj+0]) /
dword[m2+4]` and the y-scale `(word[m2+6] − word[m2+2]) / dword[m2+8]`
over the C's OVERLAPPING field grid — m2 = 4 · m2[+4] · dword 8, so the
real values are 0.5 / −0.25, and the 64-frame chain's a/b/c/d), the
DEVMODE capsule's flags + write-back, `popup_dispatch`'s per-arm
shift-vs-×3 law, the stub/forwarder, the pair-guard's OVERLAP LAW (the
seeded node's key LONG rides inside the second arg), the filter's
five-mask ladder, the transact, the resource loader, the runners'
phase pair, the relay, both WIPE MARCHES (the 0xa signed-step default,
the rect arithmetic, the HWND-carrying paint quad), the 13-case
dispatcher's arms, the MCI opener's singleton ladder, the register's
tail, the notify filter, the launchers' name cell + the 0xb count, the
clipboard sextet's order, the GDI alloc's push-0x42 shape, the flag
reset.

Workspace at landing: 744 passed / 0 failed / 29 ignored; clippy 0
warnings on all targets; `hwh-play demo.hhi --first-shot-check` PASS.

### Round 73 — the forms [VERIFY] sweep (SRC2-FORMS-4): the four
### surviving clusters retired/sharpened with HH16.EXE byte decodes
### (`hwh-logic::forms`, docs only + 2 fn-loop fixes + 3 gate updates)

The decode window opened: a full NE fixup-record parser
(`tmp/ne_fixups_full.py` / `tmp/forms_decode.py`, the record layout
proven against the census — seg3 359, seg5 274-all-internal ✓) over
HH16.EXE segments 4/5/8 (0x1018/0x1020/0x1038 — both DI0000 and the
neighbor gid 0x1040 are decomp-skipped, so these are first renders).
THE FOUR CLUSTERS: (1) fn 0x2a5d (the dispatcher's case-0 body) is a
THIRD WIPE MARCH over the DGROUP rect [0x0ffc..0x1004) — chk(8), the
w2 step with the 0xa default, words 1/3 moved apart per step, the
paint pair with the bare lcall's AL ending the march — NOT the 0x2271
relay ([VERIFY-0x2a5d]/[VERIFY-semantics] retired); the dispatcher
decode also byte-resolved ALL 13 near-call targets, the 13-word cs
table (the words are the arm bodies, NOT in call-target order), the
arg map (si = [bp+8] = w2, di = [bp+0xa] = m1 — [VERIFY-arg-map]
retired) and the prelude fn 0x10b0 = chk(0) + near call 0xeb7 (the
tick-engine twin; the bare [VERIFY] retired). (2) THE QUARTET
0x364c/0x373d/0x382d/0x391d = THE EDGE-EXPAND WIPE: each arm copies a
16-word DGROUP quad (+0x20 per arm: [0x1024]/[0x1044]/[0x1064]/
[0x1084]) into four interleaved stack rects, marches C's leading edge
toward the arm's side (bottom→0x200 / top→0 / left→0 / right→0x1e0),
paints twice (B/A with dword [0x62d2], C/D with [0x6316]), adopts
B→A — and the 241/240/240/241 split is THE ONE-BYTE GATE ENCODING
(7-byte `81 /0` imm16 bound in 0x364c/0x391d vs 6-byte `83 /7 0` zero
compare in 0x373d/0x382d), NOT a literal-payload diff
([VERIFY-per-arm-diff] retired; md5s 0304c997/4f76a9c3/07e88c19/
8e2a1229). (3) THE fx62 POINTER-TABLE RUN [0x0aa1,0x0bd9) = the
0x11c-record class's POINTER GRID + descriptor tail: 61 dword cells
at the head — 60 loader-relocated far fn ptrs (26 DI band fns + the
0x07ce/0x0f94/0x1173 SIB twins + 0x0c2a + slot 0 → the run's own
tail; 33 fns of gid 0x1040) + one NULL literal — and a 68B tail
({0x011c,3}/0x26/{0x1077,3}/0x3c dwords, the ASCII run, two stray far
ptrs → 0x0bd9/0x0c2a); 62 fixups total, md5 4e5ed131 ✓. THE CONSUMER
byte-proven: fn 0x0352 = THE 0x11c-RECORD CTOR (null → FarAlloc(0x11c)
via ord1:0x415e — the roster law's helper; init lcall → gid-0x1040
fn 0x0000; record +0 = 0x0aa9 literal, +2 = 0x0aa1 via the 0x0394
fixup — both INTO the grid; +0x118 dword zeroed; the ss:[0x10] tally
+1) and fn 0x03b8 = the +0x118 setter ([VERIFY-slot-semantics]
retired; the full vtable dispatch path stays [INFERENCE]). (4) THE
WINDOW-BAND SPAN FRAMES byte-verified: all 48 code spans decode
start→`retf` at exact census ends with the uniform `8c d0 90 45 55 8b
ec 1e` prologue; the 0x00cf pad rides the runs ledger (8151 OK); the
0x0bd9/0x0cb2 tails are byte-equal. THE SAME WINDOW retired two
neighboring markers with port fixes: [VERIFY-al] — the wipes LOOP
internally (the C render's one-step-per-entry collapse superseded;
`ord5_wipe_x`/`ord5_wipe_y` now march until the gate exits or the
bare paint's AL != 0) and the dispatcher's wipe arms pass w2 as the
step (the second push lands at [bp+6]); [VERIFY-alias] — wipe_y
pushes [bp-0x12] (words 4..8) FIRST, [bp-0xa] (words 0..4) second
(0x3b75/0x3b7a). Coverage rows 562-564/581/583 updated; the band site
tables unchanged (the decode CONFIRMS their order).

Gates (this round's own): `tests/forms.rs` 29 (the wipe gates updated
to the loop + byte-order + AL-break laws; the site tables untouched);
workspace at landing: 960 passed / 0 failed / 29 ignored; clippy 0
warnings; `hwh-play demo.hhi --first-shot-check` PASS.

### Round 74 — the ANIM/cast band's verification phase CLOSED (SRC2-ANIM-5)

No port changes — docs only (`roster.rs` cites). The round-74 probe
(`tmp/anim5_probe.py`) scanned every CastRec-reaching fn (seg12
EC1354/ED1814/EG1CA2 + seg21 CastInit/CastDrop/CastBind) for memory
displacements in the [VERIFY] head-cell ranges (+0x10..0x17 /
+0x1c..0x3f / +0x40): only stack-arg hits, zero record-field hits. A
43-segment byte scan found the vt chain's single writer (seg21 0x1542,
`mov [0x6c64], ax` — the runtime binding in the FarAlloc(0x22) ctor
fn), confirming the Cast* entry points are loader-bound vt thunks, so
the head-cell [VERIFY]s CLOSE as "no static accessor; loader-bound
chain" (the ANIMREC vt slot-0 [VERIFY] stays OUT on the same evidence
class). Gates at landing: 960 passed / 0 failed / 29 ignored; clippy 0;
`hwh-play demo.hhi --first-shot-check` PASS.

### Round 75 — gid 0x1040 DECODE-DRIVEN port (`hwh-logic::gridclass`,
### gridclass.rs, 33 fx62-grid fns + the near-called id helper)

The round-73 flagged scope decision taken: the neighbor segment gid
0x1040 (ord 9, file 0x18000, len 0x2e7f = 11903B, decomp-skipped, no
src2/app render) ported from the HH16.EXE bytes with a fresh decode
window (`tmp/gid1040_decode.py` — the forms lane's proven NE fixup
parser + capstone CS_MODE_16, seg 9 tables). The grid's 33 unique
seg-9 targets ALL land on fn starts (the round-73 "33 fns" count
confirmed; 8099B over the walk frames), all with the uniform `8c d0
90 45 55 8b ec 1e` prologue and the `1f 5d 4d cb` retf tail. THE
DECODE LAWS:

- **THE GRID ROW** (`GRID_ROW_TARGETS`): the record class's vtable row
  = the fx62 grid from cell 2 (0x0aa9 — the ctor's +0 literal), 59
  slots = 33 seg-9 fns + 26 DI0000 fns (incl. the SIB twins
  0x0f94/0x1173), pinned cell-exact from the seg-8 fixup records.
- **THE BIG-ENDIAN LAW**: every count/position field rides
  `(w & 0xff) << 8 | ((w sar|shr 8) & 0xff)` words and the 4-step
  dword form (`be16`/`be32`) — the sub +4/+8/+0xc seek
  base/position/size, the item +4 counts (stored n-1, readers do
  swap+1), the entry +5..+7 colors.
- **THE HUGE LAW**: block handles (off, seg) carry into the segment
  via `KERNEL.113 __AHSHIFT` (the repo-proven st5 import — 7 sites in
  seg 9, all `mov cx,imm16` thunk builds; 286 PM = 3):
  off += n; seg += carry << 3 (`HugePtr::add`); linear =
  ((seg>>3)<<16)|off (the 0x20a7 `shr bx,3` index math). The seg-37
  (gid 0x1128) huge-memory manager rides BY VALUE (the callers push
  the cell contents): 0x0e33 hlen / 0x0fe6 flush / 0x0e6c resize /
  0x0fd1 lock / 0x029c status / 0x103c huge copy / 0x0ddd+0x0833
  frees / 0x0cea handle alloc; the seg-22 (gid 0x10b0) allocators
  0x054e/0x03dd.
- **THE CLASS**: the 0x11c record (the DI0000 fn-0x0352 ctor's object)
  is a linked document list (+0x10 link in the SUB): +0x10c the
  0x28 SUB-RECORD (items array of 0xe-byte items {list key dword,
  count BE word, entry-block handle, base} + the byte pool),
  +0x110 an optional flush CALLBACK (called as es:[this+0x110] — a
  record field, not the vtable), +0x114 the master handle flag,
  +0x16 DIRTY 0x2000. Entries (0xc): flags byte (bit 2 release-gate,
  bit 1 flush-gate), 24-bit color (0xffffff = unset → the seek-color
  resolver), +8 handle chain. THE FNS: ensure (0x026c: win 0x0ea1 →
  on 0 open+release), open (0x063e 1424B: the descriptor read, the
  -0x27 null-sub fallback with the 0x10000/0x10000/0xffff stamps and
  the 0x0622 DGROUP ticket id, the real path with the 16-byte head
  copy, the (n+1)*0xe+2 array, the per-item (n+1)*0xc blocks and the
  P+off/Q tail huge copies), save (0x0bce 1161B: the header + count +
  (n+1)*8 + item headers with the running file OFFSET + entries +
  pool streamed back through vt+0x38, the BE size stamp, the staged
  head), free_all (0x02fb: the flag 0x20 / arg gate, the entry
  free walk, the 0xdfff dirty clear + save), find_by_id (0x0514: the
  chain walk with the prev out), release_entries (0x1057: the +8
  zeroing + flag-4 vt+0xa8 gate), the getter/setter sextet (0x0453/
  0x049f/0x04e2/0x05b2/0x05e9/0x114e/0x11ae/0x1241), the handle
  machinery (0x1d11 ensure/0x2047 clear/0x2068 free/0x1dc9 flush 638B:
  the color==0xffffff resolver call, the +0x110 callback pair, the
  BE length write + data write), delete_entry (0x20a7 627B: the
  12-byte entry shift + 0xc shrink + the 0xe item shift + 0xe shrink
  + the L refresh + THE DIRTY stamp), the seek pair (0x24c7/0x26a0:
  the BE base/pos advance — the [bp-4] unset-frame dx quirk doc'd
  [VERIFY-decode 0x2693] — and the 0xff91 color resolver), the push
  trio (0x2747/0x28a2/0x29bd: the flush→resize→status→lock ladders,
  the count stamps, the 0xc/0xe strides, the two-append 2-byte BE
  value), add (0x2b5a: find-or-new item + new entry + the vt+0xac
  notify; 0xff94 failures), the trio wrappers (0x231a/0x23a8/0x2439),
  the range test (0x2c24: the pairwise seg/off compare over
  base+(n+1)*0xc), and the accessors (0x192d/0x194c/0x196a). EIGHT
  fns own flow tails the forward walk files as gaps — the TRUE spans
  used (0x0514 +0x0568..0x05b2, 0x05e9 +0x061a..0x0622, 0x114e
  +0x11a5..0x11ae, 0x1241 +0x12a2..0x12d2, 0x231a +0x239d..0x23a8,
  0x23a8 +0x242e..0x2439, 0x2439 +0x24bc..0x24c7, 0x2c24
  +0x2cf1..0x2d22 via the je 0x2d18 tail landing).
- **Classification (the acceptance law)**: 33/33 grid fns PORTED
  fn-for-fn (semantic bodies over the byte-cited seam); the +0x110
  callback and the import ordinals stay census [INFERENCE]; two
  [VERIFY-decode] markers carried with addresses (0x2693 the seek dx
  half; 0x2127 the delete idx sign direction) — nothing invented.
  The segment's remaining 18 walk spans + the 0x2d22..0x2e7f data
  island (169 nonzero bytes) are NOT grid targets — gap-cited in the
  module header.

Coverage rows: the `DI0000`/`gid 0x1040` rows below marked
decode-driven. Gates (this round's own): `tests/gridclass.rs` NEW (23
gates) — the grid-row table law, the be/huge laws, the ensure/open
fallback stamps, the free-all + release walks, the handle machinery,
the seek stamps, the push trio + add, the range test. Workspace at
landing: **983 passed / 0 failed / 29 ignored** (was 960/0/29); clippy
0 warnings on all targets; `hwh-play demo.hhi --first-shot-check` PASS
(P1 DISPATCH SELF-CHECK PASS).

### Round 65 — the forms band gap rows (DF0000 case bodies + head/mid
### band, DE0000 head/mid/tail bands, DI0000 window band + the fx62
### pointer-table run) (`hwh-logic::forms`, forms.rs, ~1980 ln)

The FormsFinish round-59 gap rows, closed fn-for-fn. Every census
span gets its own port symbol routing through a per-segment seam —
`FormsSys::case_body` (the dispatcher's 11 case bodies, one site per
fn, the arm law "push di, si; push cs; call <site>; add sp,4; jmp
0x3cef"), `df_span` (DF0000's head/mid band, 66 fns), `dde_span`
(DE0000's 48 band fns + the 202-B fx1 run), `win_span` (DI0000's 49
window fns) and `ptr_table_run` (THE fx62 POINTER-TABLE RUN at its
census slot [0x0aa1,0x0bd9)). THE 241-B LITERAL QUARTET
(0x364c/0x373d/0x382d/0x391d) is ONE shape ×4 — the shared law cited
once on `ord5_fn364c`, per-arm diffs are the byte counts (the RP0667
no-cross-branch law); the SIB families cite ONE port each (the 97-B
and 75-B DF pairs, the DE stub/forwarder farms, the four DI literal
pairs, the 21-B stubs via `ord8_stub`); the artifact continuations
and the shared-cell runs stay run facts. The dispatcher's case 0
targets fn 0x2a5d — a distinct 112-B fn, NOT the 0x2271 relay (the
C render's relay-shape naming superseded [VERIFY-0x2a5d]). The band
site tables (`DF0000_CASE_BODY_BAND`, `DF0000_HEAD_MID_BAND`,
`DE0000_BANDS`, `DI0000_WINDOW_BAND`) are the walk gates' law.

Gates (this round's own): `tests/forms.rs` 29 (was 26) — the
dispatcher walk now drives every case arm to its ported body site,
and three NEW band walks assert the FULL segment-order site sequence
for DF0000's head/mid band, DE0000's bands (incl. the run cite and
the find/release arms `ord4_fn13a3`/`ord4_fn1406` Ord4Transact
near-calls) and DI0000's window band with the fx62 run at census slot
27 + the `ord8_stub` port law.

Coverage: the round-59 GAP rows (DE0000 head/mid/tail, DF0000
case-body band, DF0000 head/mid band, DI0000 window band + fx62 run)
are replaced with ported rows. Workspace at landing: 745 passed /
0 failed / 29 ignored; clippy 0 warnings on all targets; `hwh-play
demo.hhi --first-shot-check` PASS.

### Round 63 — the script-exec + textlist externs and the thing_vm/timeline bands get their gates (`tests/script_exec_models.rs`, `tests/textlist_models.rs`, `tests/thing_vm_models.rs`, `tests/timeline_models.rs`, 41 gates)

| Gate (law carrier) | asserts | port symbol |
|---|---|---|
| `script_stop_dispatches_api400_then_clears_stop` (ST025C 0x1130:0x025c fn03 @ 0x026d/0x028b) | ORDER: api_400(h12, h14, 3, ds:0x2944) then [0x5088]=0 | `script_stop` |
| `script_get_or_create_help6_then_stamps_then_tally` (ST025C fn04 @ 0x02c0..0x02f7) | ORDER + counter: vt_help6 first; +0/+2=0x798/0, +6=0xf, +8=0xd; tally +1 | `script_get_or_create` |
| `script_release_decrements_tally_before_null_check` (ST025C fn05 @ 0x031c/0x0322/0x0337) | counter + ORDER: tally −1 on the NULL arm; vt_free2(p, 0) | `script_release` |
| `script_cmd_exec_tail_arms_fire_no_externs` (SX0454 fn07 @ 0x0472/0x0479) | ORDER: e==0x63 and kind∉{1,2} record NOTHING | `script_cmd_exec` |
| `script_cmd_exec_done_arm_extern_order` (SX0454 @ 0x0495..0x055d) | ORDER: api_2d4(1) → api_400(c,c,3,0x294e) → api_2bc(1,1,0,ffff,ffff,cursor) → vt_get5 → vt_set3; stop=1 | `script_cmd_exec` |
| `script_cmd_exec_sel3_signed_jg_polarity` (SX0454 @ 0x0553 jg) | value: ax 0x8000 → sel3 0; ax 1 → sel3 1 (SIGNED) | `script_cmd_exec` |
| `script_cmd_exec_e4_decrements_gscriptidx_then_optimizes` (SX0454 @ 0x04d7..0x04ed) | counter + ORDER: idx = ax−1; sel4 precedes step_count(idx) | `script_cmd_exec`/`script_optimize` |
| `script_cmd_exec_e5_doneflag_routes_expression_compile` (SX0454 @ 0x04b1/0x04ff) | value: expression_compile(&p, 0x001a, c); ret 0 keeps the DONE arm off | `script_cmd_exec` |
| `script_arm_ladder_order_and_gexpr_threading` (SB0360 fn06 @ 0x0374..0x0448, NOT in decomp — byte-walked) | ORDER: api_400(0,0,3,0x2949) → sel0 → arm_count(gExpr) → item/sym/put4(0xc7) ×2 → set4(idx+1) → the nested optimizer; ret 1 | `script_arm` |
| `script_arm_set4_word_wrap` (SB0360 @ 0x041a) | counter: 0xffff + 1 → set4(0); n=0 skips the walk | `script_arm` |
| `script_arm_faults_on_null_shared_expression` (SB0360 @ 0x0379) | the unchecked `[[0x4f50]]->[0x6a]` deref faults | `script_arm` |
| `script_optimize_double_use_and_unconditional_dispose` (SO05A8 fn08 @ 0x05cc..0x06ae) | ORDER: ctor → count/len → per item item/use/stage(0x2956)/use AGAIN/dispose2(buf) → finish5(5) → dispose2(local) LAST | `script_optimize` |
| `script_optimize_negative_idx_skips_body_not_the_dispose` (SO05A8 @ 0x05f3 jl / 0x06ae) | ORDER: idx 0x8000 → only ctor + final dispose | `script_optimize` |
| `text_list_init_counts_one_per_construction` (JW0E42 0x1108:0x0e42 fn30 @ 0x0e93..0x0f2c) | counter: +1 on BOTH arms; len/cap/buf shapes | `TextList::init` |
| `text_alloc2_and_textof_price_one_tick` (KB12CC fn32 @ 0x1368; KD14FA fn36 @ 0x1542/0x156e/0x1585) | counter + ORDER: +1 each; ord33_build BEFORE TextOf's tick | `TextList::alloc`/`TextList::of` |
| `grow34_rederives_len_from_len1` (KC13E5 fn34 @ 0x01405/0x01467; fn35 @ 0x14e8) | counter: cap = n+1 but len = Len1(h); "Susan"+"X" ⇒ len 6 | `TextList::grow`/`entry_query` |
| `prop_free_counter_is_one_cell_minus_one_plus_push_free` (JA025C fn04 @ 0x0377/0x03d2/0x040c) | counter + ORDER: −1 then +(LONG)(WORD)PushFree55 on ONE cell; api_vtbl_8 → push_free55 → itab_rel0 → drop22; the null arm decrements only | `Prop::free` |
| `prop_load_success_path_decrements_tally` (JD05FE fn12 @ 0x069c..0x077e) | counter + ORDER: +148 → FarAlloc(0x14) → BlockCopy22 → −1 (the quirk) → pair46/+60/word8 | `Prop::load` |
| `clip_paste_arm_a_private_format_and_the_minus4_quirk` (NX133D fn23 @ 0x1358..0x185d) | counter + ORDER: +1 −4 +1 = −2; the ARM C single-tail insert + the epilogue ladder | `TextPane::clip_paste` |
| `clip_paste_arm_b_cr_strip_loop` (NX133D @ 0x1430..0x15c0) | counter + value: +1 −4 +1; CR 0x0d kept, LF 0x0a skipped ("ab\rcd") | `TextPane::clip_paste` |
| `clip_paste_null_si_straight_to_epilogue` (NX133D @ 0x1446 → 0x185f) | ORDER + counter: no init/no −4, tally untouched; the 6-step epilogue | `TextPane::clip_paste` |
| `len1_is_the_word_strlen` (seg1:0x0f52) | value: stops at the first NUL | `len1` |
| `op1_setcel…op11_setspeed` ×9 + `out_of_table_ops_decode_invalid` (thing_vm decode; jump table `1020:1944`, appender `1020:1a48`) | value: every op's field split; op 9 + off-table → Invalid (ORDER = table-slot law) | `decode_record` |
| `api_speed_law_six_ticks_per_frame_unit` (`10a0:10a0`/`10b0:020f`) | counter: DEFAULT_SPEED_TICKS = 6 (ONE cel frame) | `ApiSlots` |
| `run_stage_frame_table_order` (`1178:0564`) | ORDER: slots 0-4 → SetCel/ActorCommand/Stop/Wait/ChildSpan; > 4 → Invalid | `decode_run_stage_frame` |
| `golden_tick_constants_are_observed_values` (readout 000/002; main16_raw.c) | counter: 30/60/MAX/60/45/60/50/15/5/15 | timeline consts |
| `fire_tick_word_counter_and_span_clamp` (readout 000 §3.3) | counter: words × 5, min span, wrap_max cursor | `action_fire_tick` |
| `fire_tick_wraps_through_zero` (PLAN.md:285) | value: 0xfffa across the wrap; the 0x8000 half-space polarity | `action_fire_tick` |
| `soundtrack_class_boundaries` (readout 000 §1.4) | ORDER: 1534 out, 1535/1552 in, 1553 out; 1014/1026 in | `is_soundtrack` |
| `cursor_pump_never_rewinds` (R5) | counter: wrap-aware advance never rewinds | `Timeline::advance_to` |
| `op5_parallel_one_shots_serialize_back_to_back_never_parallel` (ticket 002 strict queue; demo title2) | ORDER + counter: cues 3135/3180 back-to-back, queue 3135..3219; visual gate = max 3180, never 3219 | `Timeline::stamp_for` op 5 |
| `op5_riders_are_visually_free_but_queue_serialized` (readout 000 §1.4/§2) | ORDER + counter: 857+1111@4830 zero visual cost, cues serialized at the first free tick | `Timeline::stamp_for` op 5 |
| `surface_riders_cost_nothing_and_enter_no_queue` (readout 000 §2: 13/17/8/12/14) | counter: zero cost, zero cues | `Timeline::stamp_for` rider arm |
| `stamp_for_action_queues_behind_the_real_audio` (owner ruling 2026-11-05) | ORDER: the op-1 fire held at `real_audio_until` past the word-law position | `Timeline::stamp_for_action` |

**Gates at landing (settled window, three consecutive clean captures):**
`tests/script_exec_models` 13, `tests/textlist_models` 9,
`tests/thing_vm_models` 14, `tests/timeline_models` 5 — all green;
workspace `cargo test --workspace --release`: **788 passed / 0 failed /
0 ignored** (92 suites); clippy `--workspace --all-targets` 0 warnings;
`hwh-play demo.hhi --first-shot-check` PASS.
`world_models.rs` does NOT exist
(`hwh_logic::world` not landed — the `Obj::World` slot rides
`command.rs`).

### Round 66 — src2 wave-3 remainder: the world/thing bands (0x1120 + 0x10f0 + 0x1180) (`hwh-logic::world`, world.rs, ~2450 ln)

Band-home port of the world/thing trio — the C's world object model the
command band's 0x100 `World` composes sub-objects of: **0x1120** ord 37
(THE WORLD SEGMENT, 12 modules: `LE0280` the world ctor/dtor, `LF06C5`
the sum/palette-band/measure, `LG0A16` the reset/show fns, `LH0C34` the
world move, `LJ0D84` the thing access fns, `LK1120` the accessor swarm,
`LL1472` the screen mapping, `LM1814` the finder, `LN1996` the record
apply + thing show, `LO1ACE` the walk module, `LP1E0F` the aggregates,
`ZX0048` the Z-trio placement), **0x10f0** ord 31 (world + stage-prop:
`SC025C` the thing-tag dispatch + run42, `SD03B7`/`SI04C1` the tag
invokers, `WD05F9` the 7-global vtable construct, `WS0995` the world
catalog builder + version gate, `ZC0048` the Z-trio's 0x10f0 placement),
**0x1180** ord 49 (world-info: `PM0280` the class + builder + 1311-B
loader, `PN1094` the node family + throw wrapper + ord44/45 relays +
269-B loader). Seam: `WorldSys` (the three bands' whole extern table —
seg1/2/5/11/12/21/24/29/34/36/38/40/43/48/50/55, the [0x4f0c] APIVTBL
slot family 0x14/0x24/0x2c/0x34/0x40/0x50/0x68/0x70/0x78/0xf0/0xf4/
0xfc/0x100/0x138/0x2bc/0x4a8, and the ord2/7/9/12/24/34/44/45/49/54/55
rollers — every method cites its seg:fn), `World37` (the 0xa6 ord37
world, BYTE-grained because the C mixes BYTE/WORD/LONG writes over the
same addresses), `WorldInfo` (0xb2) + `FreshRec` (0x2e), `WorldDgroup`
(the seven thing globals 0x5068..0x5080, the gWorld cell 0x5084, the
gizmo cells 0x26f0/0x26f4, and the catalog cell 0x2106 — which IS the
actor band's BUILD_TAG cell: WS0995's version gate writes the 0x2c the
KS1019/KX1B5B `== 0x2c` char-id law reads), the shared `textlist::Tally`
(ss:[0x10] gInstCount) and the ABSORBED command-band `World` type (the
0x100 flat store, `FieldAddr`, `lo`/`hi` and the dispatched-slot
accessors moved verbatim from command.rs — command.rs rides the
imported view, its 23 gates unchanged and green).

| src2 function (module, gid/ord/offset) | Port symbol | Notes |
|---|---|---|
| 0x1120 `LE0280` fn6 `WorldCreate` @ 0x0280 (TRUE 878 B after the roll-6 retf-scan fix) | `world::world_create` | the null→FarAlloc(0xa6) arm (0x02b8 FLAG), the Op48 base, the stamp pair (+2 = 0x2081 FX FIRST, +0 = 0x2089), the ArrCtor/RsrcCtor/Op12 ctor trio, the two Op21 rect arms (each re-reads [0xc]/[0xe]/[0x10]/[0x12] — the -Z- law), apiSlot50, the gWorld store 0x03cc, the staged record's apiSlot138 (cell 0x26f8) → re-init → JF0964 → the rec+4/6/8 byte-offset words 0xd900/0xe700/0x4100 → Sel48, the corner pair (+0x9e..0xa4), the 23-clone loop (op11_025c rides w+0x9e; `gInstCount -= 0x19` the BATCH law; OrdPut5 even on the null clone), the three apiSlot68s, the flag sweep, ShowTl, +1 LAST |
| 0x1120 `LE0280` fn7 `WorldDestroy` @ 0x05ee (215 B) | `world::world_destroy` | `gInstCount -= 1` FIRST (0x0603), the stamp pair, `VtArr4([+0x18])` (the es:[bx+0x18]->+4 vt law), the release ladder 0x6f→0x49→0x3a→0x28→0x18, Op48_1cd0(w, 0), the flag&1 FarFree |
| 0x1120 `LF06C5` fn8 `SumRanges` @ 0x06c5 (250 B) | `world::sum_ranges` | the SIGNED LONG assert (`lst->count > this->count` → ds:0x270d), the two si-loops with the w/h CROSSING verbatim (loop 1 `(w2, item, i, h)`, loop 2 `(h, item, 0, w2)`); the WORD far casts ride `FarPtr(v as u32)` (the BCC `(void far *)(unsigned)` = 0:v form) |
| 0x1120 `LF06C5` fn9 `SetBand` @ 0x07bf (461 B) | `world::set_band` | the e==0 default arm (reload/slot34/byte 0x48/+0x9a = 1), the SAME-BAND early return, the palette arm's -Z- RE-READ law (e->[6] read at 0x084c/0x0861/0x087a/0x08a6/0x0916 — five ptr reads, five word reads) and the apiSlot100/78/Fc/F0/F4 ladder; rsrc+8 = w+0x42, rsrc+0xe = w+0x48 |
| 0x1120 `LF06C5` fn10 `Measure3` @ 0x098c (138 B) | `world::measure3` | the C72/C72/Cad fetch triple, CS_GID (0x1120) rides both SetBands, the ThingSetPos tail (the definer is void — the census si+=ax rides its ax residue, priced: no add in the render) |
| 0x1120 `LG0A16` fn11-15 @ 0x0a16..0x0c34 | `world::{reset_gizmo, fwd12, show_tl, hide_tl, arm_tl}` | the +0x96 dword clear, the count walk, WalkAll, Op48_1d4a; the 41-B Op48_1d29 forward; the on/0x9d arm pair (0x49 BEFORE 0x6f), the 0x9c-gated 23 loop + Op12 tails; HideTl's def drops DoMode's pushed arm word (the cite rides do_mode); ArmTl's on-gate |
| 0x1120 `LH0C34` fn16 `WorldMove` @ 0x0c34 (336 B) | `world::world_move` | RsrcSetRes36([rsrc+0xc]+dx, [rsrc+0xe]+dy), apiSlot40, the 0x6f/0x49 Pair34B3f order, +0x10 += dy / +0x12 += dx (u16 wrap), the four-corner rec [w12', w12'+we, w10', w10'+wc], the item walk (op11_0aeb + op11_2567 with the rec slice) |
| 0x1120 `LJ0D84` fn17-24 @ 0x0d84..0x1120 | `world::{thing_set_pos, thing_get, thing_rebuild, thing_unk, thing_draw3, hit_test, thing_set_name, thing_set_sel}` | the pair ladder (deselect arm / select arm / the +0x96 store / the quiet Op48 arm with the si counter), the ds:0x273f/0x2769/0x279a asserts, the +0x14 == 1 dispatch (F43_0362's literal 1 / Op40_1c09 / Op40_1bb0 / Op40_1c34), HitTest's render-form p1/p2 = 0 with the ScreenPos/ScreenPos2 cites (0x0fb8/0x0fd2) and the c-range jge/jg arms |
| 0x1120 `LK1120` fn25-35 @ 0x1120..0x1472 | `world::{true1, thing_get_w1..w5, fwd50, sel95_clr, sel95_set, dis95a, dis95b}` | the assert cells climbing ds:0x27c4/0x27f2/0x2820/0x284e/0x2879, the +4 LONG relay (Op50_1388), the Sel95 pair (+0x95 flag, Op11_1127/0f68, the DEAD `si == 0` arms the render keeps) and the literal Dis95 sibling pair (NO factoring) |
| 0x1120 `LL1472` fn36-41 @ 0x1472..0x1814 | `world::{screen_pos, screen_pos2, gizmo_get, gizmo_add, thing_pos_get, thing_pos_add}` (+ the `sp_core` static) | the C72 fetch, thing->[+6]->{0x3e,0x42} base, the find + 2882/2855/2933 triple, the mode-0 word add, the WORD return (the shld pack); the fn37 one-subtractor variance rides the header (the render collapses the mode-1 arm); the [0x26f0]/[0x26f4] gizmo dwords; the e->[0] ThingPos pair |
| 0x1120 `LM1814` fn42-47 @ 0x1814..0x1996 | `world::{find_by95, pal_set, fwd31, draw_tag, slot_call2bc, chk_stub47}` | THE push-cs hub: the zero-key early out, the Fetch24x count walk, the +0x95 66-cmp; `idx * (WORD)-0x3c` (u16 wrap), the apiSlot24/Op48 pair, return 1; the 37-B Fwd31 wrapper (drops w); the apiSlot2c far-DGROUP string (ds:0x1dab); the apiSlot2bc 6-word push with the SELF-segment fn-pointer literals ord37:0x1dde + ord37:0x0000; the bare CHK stub |
| 0x1120 `LN1996` fn48-49 @ 0x1996..0x1ace | `world::{sel48, show_thing}` | the JF0964(0xf3ff, rec, +0x6f) relay (the ctor's staged call rides it); the SIGNED +4 > 0 gate selecting the 04f4 pair + Op21_060a vs the 049a pair, each Pair3443f re-reading the e+8 slot, the tail Op48 + return 1 |
| 0x1120 `LO1ACE` fn50-56 @ 0x1ace..0x1e0f | `world::{thing_call, walk_all, show_all, slot70, set_state, do_mode, push_world}` | the ds:0x28a4 assert + Op11_0bca; the +0x9a != 1 reload arm (slot34 on rsrc+8, the 0x48 byte, +0x9a = 1); the ds:0x28ce/0x28cf Pair3443fS rows + ArmTl + the +0x95 != 0 walk + the Slot70 finisher; the {1,2,3} early return + ShowTl(si != 3); the Op48_1d80 head, the count walk, the 1/2 arm (HideTl with the pushed arm word — fn14's def drops it — the +0x16 == 3 ArmTl + WorldMove(−0x3b, −0x10) pair) and the 3 arm (WorldMove(0x3b, 0x10) + Op21_060a); the apiSlot14 gWorld hop |
| 0x1120 `LP1E0F` fn57-59 @ 0x1e0f..0x2000 | `world::{sum_sel_all, sum_sel_list, sum_keyed}` | the Cad + ThingSetPos head (the render's dy/a crossed arg order, void-priced), the walks whose op11_098f rides the item's OWN +0x95 key LOW-WORD cast (`(void far *)(unsigned)` = 0:low), the foreign-list walk (Fetch24x on `lst` as `FieldAddr::far_ptr`, FindBy95 keyed by the item POINTER value), the ds:0x28d0 assert-first SumKeyed |
| 0x1120 `ZX0048` Z-trio @ 0x0048/0x011a/0x01d9 | `world::{menu_entry_init_f, menu_entry_init_list_f, menu_entry_init_key_f}` | the BYTE-IDENTITY placement (EH cell 0x26f0, ax = ord37:0x0000, bx = ord37:0x01c3); bodies = the PROVEN GA0048 render (the core.rs twin `menu_entry_init1` family); the dead [bp-0x16] += 4 local law |
| 0x10f0 `SC025C` `ThingDispatch` @ 0x025c (305 B; decomp FUN_10f0_025c) | `world::thing_dispatch` (+ `RUN42_AT`, the TAG literals) | the 4-B cell, the null-alloc `farReport4(0x210a)`, the 7-way tag map ('ROLE'→0x507c 'SCNE'→0x5078 'POSE'→0x5074 'ACTN'→0x506c 'EXPR'→0x5070 'ACTR'→0x5068 'HBBY'→0x5080 — the run42 compare-loop FLAG: the target is a LINEAR COMPARE-LOOP, the C switch renders the same mapping; the src2 render's own `0x59524248` switch case vs WS0995's `0x59424248` dispatch literal carried verbatim per site), the shared es:[bx+0x4a8] dispatch on BOTH arms (the byte-real doubled dispatch), the result-cell helper arm |
| 0x10f0 `SD03B7` `MakeDefaultThings` @ 0x03b7 (266 B) | `world::make_default_things` | the six same-segment push-cs dispatches: 'ACTR' pass-through, the 0x100-scale 'ACTN'/'EXPR'/'POSE' (`b*100, c*100+0x63, d, e, a*100`), the 0x3e8-scale 'Im08', the 0x1388-base 'STR#' (the 66 6a 00 dword-0 push takes the d/e slots — the marshal law) |
| 0x10f0 `SI04C1` `MakeSceneThings` @ 0x04c1 (96 B; decomp FUN_10f0_04c1) | `world::make_scene_things` | the 'SCNE' pass-through + the 0xa-scale 'Im08' (`b*10, c*10+9, d, e, a*10`) |
| 0x10f0 `WD05F9` `ThingsVtConstruct` @ 0x05f9 (708 B; EH) | `world::things_vt_construct` | the SEVEN literal arms (i = 0..6; states 0xe/6 .. 0x6e/0x66 — the EH state-cell writes ride): `g = ObjVt4(G[i]); if (g) { gInstCount += tallyHelper2(g, 0); ARM; ObjVt0(g, 3); DISARM; }` |
| 0x10f0 `WS0995` `BuildWorldCatalog` @ 0x0995 (1270 B; EH) | `world::build_world_catalog` (+ the `snd4` SND4 marshal) | PHASE 1 (seven `FarAlloc(0x10)` + regObj + `gInstCount -= 6` arms storing G0..G6), PHASE 2 (the 'snd '/'ACTR'/03b7/'SCNE'/04c1 call run — the SND4 marshal pushes `c, name-off, name-seg, b`), THE VERSION GATE (0x27e; `!= 0xd776` → branch A [0x2106] = 0x2c with the shared-tail FLAG row 0x0d91 jmp into branch B's triple, else branch B [0x2106] = 0x3f — the ACTOR BAND'S BUILD_TAG `== 0x2c` law's writer) |
| 0x10f0 `ZC0048` Z-trio @ 0x0048/0x011a/0x01d9 | represented — `menu_entry_init_f` family | the BYTE-IDENTITY-verified twin of ZX0048's placement (== seg-27's unit-1 block == ord-24/ord-25/ord-39's runs); one port, all five cites |
| 0x1180 `PM0280` fns 0-2 trio twins @ 0x0000/0x002a/0x0104 (cell 0x2e24) | represented — `trio_reg55` | the BYTE-IDENTITY EH trio (ax = ord49:0x0000, bx = 0x002a/0x0104/0x01c3) riding `ord49_ctor3`'s 0x0283 registration |
| 0x1180 `PM0280` fn3 `Ord49Ctor3` @ 0x0280 (335 B) | `world::ord49_ctor3` | trio_reg55, `New(0x14)`, the Ord2 chain (Pair/Relay/Relay/Tail) |
| 0x1180 `PM0280` fn4 CHK @ 0x041c (42 B) · fn5 forwarder @ 0x0446 (53 B) · fn6/fn7 the 0x69-0x6c / 0x65-0x68 slot-setter farms @ 0x047b (107 B) / 0x04e6 (68 B) | GAP | header census rows (spans + the setter-farm slot ranges); the bodies unrendered |
| 0x1180 `PM0280` fn8 `Ord49Build8` @ 0x0786 (465 B) | `world::ord49_build8` | the null→New(0xb2) arm, Ord7Add, the vt set (0x103c / 0 fx ord49:0x1034), the FOUR TextListInit34s (0x22/0x46/0x6a/0x8e), the ten word clears [0x32..0x44], the fifteen LONG stores (the -1L seeds at 0x56/0x5a/0x7a/0x7e/0x9e/0xa2), the +0x1e clear, and the tail `gInstCount += 1` on ALL paths (the alloc-fail arm returns 0 AFTER the +1) |
| 0x1180 `PM0280` fn9 `Ord49Dtor9` @ 0x0957 (246 B) | `world::ord49_dtor9` | `gInstCount -= 1` FIRST, the vt reset, the freshobj triple Delete1 ([0]→[4]→itself — the +0x1e slot carries the port-heap handle), the FOUR EntryRelease34s in 0x8e→0x6a→0x46→0x22 order, Ord7Rel, the flag&1 Delete1 |
| 0x1180 `PM0280` fn10 `Ord49Load10` @ 0x0a4d (1311 B) — THE LOADER | `world::ord49_load10` | the key store (0x0a66), Ord7Load, the Xfer34 chain (0xe/0x22/0x46/0x6a/0x8e — the ord34 copy lands through the host, the mock `fields` law), the Ord7Get word chain (0x32..0x3c then 0x3e..0x44), the Ord7Pair2 chain (the pairs/LONGs 0x56..0xae, the shl/shrd LONG-pack reads), the freshobj New(0x2e), the two AllocCopy rows (len+1) + CopyMem1 from [0x16]/[0x2a], the freshobj clears (8/0xc/0x18) + the field-copy block (the movsx WORD→LONG laws at +0x14/+0x10 — the loader FILLS 0x32..0x44 before copying), Ord7Tail |
| 0x1180 `PM0280` fns 11-13 trio heads @ 0x0572/0x0644/0x0703 (cell 0x2e48) | GAP | the BYTE-IDENTITY trio-head rows (by reference to the proven render) |
| 0x1180 `PM0280` fn14 `Ord49Rel14` @ 0x0f9c · fn15 `Ord49Find15` @ 0x0fdd | `world::{ord49_rel14, ord49_find15}` | Ord24Ins(0xc, 0, p); Ord24Find(0xc, the pointer's offset word) |
| 0x1180 `PN1094` fns 18-20 + 22 trio twins (cell 0x2e48, reg args ax = ord49:0x104c) | represented — `trio_reg55`/the Z-trio law | the BYTE-IDENTITY trio twins (spans [0x1094,0x112a) head + the four blocks) |
| 0x1180 `PN1094` fn23 `Ord49NodeCtor23` @ 0x12a8 (130 B) · fn24 `Ord49NodeDtor24` @ 0x132a (104 B) | `world::{ord49_node_ctor23, ord49_node_dtor24}` | `New(0x18)`, the Ord49Relay16f1 vt-stamp call, Ord9Init, the Relay1a26 pair; the dtor's Relay1a26 pair + Ord9Rel + Delete1 |
| 0x1180 `PN1094` fn25 CHK @ 0x16f1 (24 B) | represented — `ord49_relay16f1` | the CHK span doubles as fn23's "vt-stamp" call target (the BCC CHK-stub law; the port carries the call, the stub body is the twin family's) |
| 0x1180 `PN1094` fn26 `Ord49Throw26` @ 0x1751 (234 B; EH cell 0x2e48) — THE THROW WRAPPER | `world::ord49_throw26` | trio_reg55, StrLit1(0, 5, DGROUP 0x2e6e), the h == −1 throw path (ErrFill54 ord54:0x0f2e + Throw55 ord55:0x18c9 with the ord8:0x1bbf cell) — the render's `h` is the 0 shape stub so the arm stays dead; the 0x17c5-0x1838 Concat34/Assign34/Cmp34 chain rides the header (unrendered) |
| 0x1180 `PN1094` fn27 `Ord49Relay27` @ 0x183b (84 B) · fn28 `Ord49Relay28` @ 0x188f (138 B) | `world::{ord49_relay27, ord49_relay28}` | the Ord45GetA/GetB pair and the double relay (Ord45GetA + Ord44Vt ord44:0x2cb2 + Ord45GetB + Ord44Vt2 ord44:0x2c81) — all on the [0x4f50]/[0x4f52] world pair (the `actor::WORLD_PAIR` datum); the [p+0x44..0x48] stores ride the header (unrendered) |
| 0x1180 `PN1094` fn29 `Ord49Load29` @ 0x1919 (TRUE 269 B; the 116-B pointer-table residue [0x1a26,0x1a9a) rides the header) | `world::ord49_load29` | `New(0x49)`, Ord9Pair, the Relay1a26 pair, the StrCtor on [rec+8] (the ax the render's `si` rides) with the != 1 throw path (ErrFill54 + Throw55, ord8:0x19d1), the Ord12Get tail — the render's LINEAR body continues past the throw call on both arms |
| 0x1180 `PN1094` RUN rows | documented | RUN [0x025c,0x0280) 36 B d593f239 F-class (known shared); [0x03cf,0x041c) 77 B 57e50c4a data; [0x1034,0x1094) 96 B d6395b0e = ord33@0x0c48 vtable (the `ORD49_VT_103C` stamp's RUN); [0x146e,0x150a) 156 B 436967f4 data; [0x1a26,0x1a9a) 116 B 15d662ad table |

Reconciled owners: the command band's `World` (ABSORBED — the 0x100
flat store + `FieldAddr` + `lo`/`hi` + the dispatched-slot accessors
live here now; command.rs imports them and its 23 gates ride
unchanged), `actor` (three additive `Obj` variants — `World37`/
`WorldInfo`/`FreshRec` — plus the typed heap accessors; the
`WORLD_PAIR` datum the ord44/45 relays ride; the BUILD_TAG cell alias
the catalog gate writes), `core` (the GA0048 Z-trio twin — one source,
two views), `textlist` (the shared ss:[0x10] Tally), `roll` (the
ord44/45 rollers and the EH trio cells are the same seg:fn pairs the
RollSys cites — one law, no duplication).

Gates (this round's own): `tests/world.rs` 39 gates over the recording
`WorldSys` mock — the ctor ladder (order + stamps + the corner pair +
the staged record's three views + the 23-clone BATCH refund + the three
apiSlot68s + the post-ShowTl flag law), the destroy ladder + the null
arm + the flag free, the assert-cell family (0x270d/0x273f/0x2769/
0x279a/0x27c4-0x2879/0x28a4/0x28d0), the palette switch's re-read law +
default arm + same-band quiet, the pair ladder + the quiet arm + THE
+0x96/+0x98 ALIASING LAW (the w word IS the selected-thing LONG's high
half — the byte store carries what a word store would corrupt), the
screen-mapping family + the gizmo cells, FindBy95's hit/miss/zero-key,
the imul wrap (44 × 0xffc4 = 0xf5b0), the tag dispatch (the seven run42
globals, the doubled miss dispatch, the null-alloc reporter, the helper
ret = the global), the invoker scalings (0x64/0x3e8/0x1388), the
vtable-construct's seven arms + the skip, the catalog (the seven create
arms −6 each, the 53/40-dispatch runs, both gates + the string-cell
args 0x21a8/0x21e8/0x21f0/0x21f8), the 0xb2 builder/dtor/loader (the
−1L seeds, the freshobj triple, the 0x8e→0x22 release order, the Xfer34
host stores, the movsx fills), the node family + throw wrapper + the
ord44/45 relays on the WORLD_PAIR, and the ABSORBED `World` round-trip
(put → `world::world`/`world_ref` → cell/tbl/lo/hi/FieldAddr-wrap → the
command farm's 41-entry DISPATCH riding the moved type).

Files: `crates/hwh-logic/src/world.rs` (NEW, ~2450 ln),
`crates/hwh-logic/src/lib.rs` (`pub mod world;`),
`crates/hwh-logic/src/command.rs` (the World block moved out, the
import back in), `crates/hwh-logic/src/actor.rs` (the three additive
Obj variants + the heap accessors + the `crate::world::World` cutover),
`crates/hwh-logic/tests/world.rs` (NEW, 39 gates),
`crates/hwh-logic/tests/command.rs` (the moved-name import).
Not committed (the orchestrator integrates).

Workspace at landing: `cargo test --workspace --release` **831 passed /
0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
0 warnings; `hwh-play demo.hhi --first-shot-check` **PASS** (the P1
DISPATCH SELF-CHECK).

### Round 67 — src2 wave 4, band set 1: the DynArray family + the event band (0x1118 + 0x1140 + 0x1148) (`hwh-logic::dynarray`, dynarray.rs, ~1300 ln)

Band-home port of the collection/list infrastructure trio and its event
consumer: **0x1118** ord 36 (the list core `KZ0000` fns 0-7, the object
module `LB0279` fns 8-18, the CHK farm `LC04C2` fns 19-20 + three 37-B
EH runs, the resource module `LD0536` fns 21-26 — THE ORD-37 TU's CELL
0x26f0 opening block the world band composes at +0x28), **0x1140** ord
41 (the FOUR DynArray instantiations A-D `LX0000`/`LY0591`/`LZ0AB5`/
`MA104B` — the roll-6 named result, 63 intra + 12 cross twins of 89
spans — plus HH16.EXE seg 41's six DGROUP slot-exchange shims
`GSP4DEE`), and **0x1148** ord 42 (the event band: the scanner
`MB02F8`, the dispatch register `MC0F0F`, the event field `MD133E`, the
event tail `NZ1796`, the MenuEntryInit Z-trio `ZZ0048`). Module name =
the C's own census vocabulary (LX0000 "DynArray family instantiation
A-D", KZ0000 fn6's "DynArrayAddB" twin cite): one 0x10 header shape
`{tag WORD +0, vt WORD +2, count LONG +4, items far* +8, cap LONG
+0xc}` runs the whole family — the list core's FreeAll/ListAssign
field law IS the instantiation heads' ArrNew field law — and the
0x1148 band is its find/fetch consumer. Seam: `DynSys` (the three
bands' whole extern table — seg1/2/5/22/24/29/34/44/51/55 + the
[0x4f0c] APIVTBL 0xac/0xb0/0xb4 slots + the foreign far-field read/
write seams — every method cites its seg:fn), `ListObj` (the 0x10
grid) + `RsrcObj` (the 0x12 LD0536 grid, +0xa = the handle-high word
the reload's apiSetB0 arg rides), the six-word `Dg1140` block, the
shared `textlist::Tally` (ss:[0x10] gInstCount), and the additive
`actor::Obj::List10`/`Rsrc12` variants + typed `Heap` accessors.
Reconciled owners: world.rs's `RsrcCtor36`/`RsrcDtor36`/`RsrcReload36`/
`RsrcSetRes36` WorldSys methods model the SAME seg36 fns under the
world band's caller convention (zero/zero/w/r FieldAddr args) — the
band-home bodies live here; no seam rewiring (different call frames,
the round-66 extern-model law), core.rs's `menu_entry_init1` family
stays the GA0048 trio's own view (ZZ0048 is the EVENT-SEGMENT
placement with the arg-order variance, ported separately below).

| src2 function (module, gid/ord/offset) | Port symbol | Notes |
|---|---|---|
| 0x1118 `KZ0000` fns 0-7 @ 0x0000..0x0279 (the list core) | `dynarray::{list_stub0, list_dtor36, list_has36, list_fwd3, free_all36, list_assign36, list_add_raw36, list_op9c9w}` | the −1-FIRST dtor (vt-then-tag stamp order 0x003a/0x0040, the null-gated ListOp7e8, the flag&1 FarFree OUTSIDE the null gate — the C frees 0:0 too), the Find5 hit/miss pack, the 41-B fwd, the FreeAll walk ((WORD)(i*4) item stride, the bound field RE-READ per iteration), THE ASSIGN (the 0x015c same-cell FLAG skip, the LONG cap gate + old-block free + `FarRealloc((WORD)(cap-word) * 4)`, the count copy, the (WORD)(i*2) WORD-pair copy loop — this twin's element law), the seg24 add-slot fwd (the DynArrayAddB twin), the 5-word fwd |
| 0x1118 `LB0279` fns 8-18 @ 0x0279..0x049d (the object module) | `dynarray::{obj_new36, obj_new_copy36, list_op841w, list_op90ew, list_get0, list_last, list_opc72w, list_opcd2w, list_opd30w, list_has2, list_stub18}` | the NEW bodies (null → `FarAlloc(0x10)`, the BOTH-PATHS ListInit5/ListCopy5, the vt-then-tag stamps 0x02b6/0x02bc + 0x0316/0x0318, the alloc-fail QUIET arm — no init/stamp/tally), the accessor-forwarder twins (841/90e/C72/Cd2/D30), ListGet0's push-0 fetch, ListLast's LONG count−1 (count 0 fetches −1), the void-returning Has2 (the key local, the result dropped) |
| 0x1118 `LC04C2` fns 19-20 @ 0x04c2/0x04fc (the CHK farm) + the three 37-B RUNS | `dynarray::{list_stub19, list_stub20}` (+ `LC04C2_RUN_MD5`) | the two foreign-TU CHK stubs (cells 0x2958 the ord-40 TU's / 0x2c8c a third TU's, linker-placed); the three EH data-block runs cited, not rendered (the -Vf law: md5s 1ecbf5fc / dc0c8e19 / 69b34087 — the third serves LD0536's module head) |
| 0x1118 `LD0536` fns 21-26 @ 0x0536..0x07c4 (the resource module) | `dynarray::{rsrc_ctor, rsrc_dtor, rsrc_reload, rsrc_set_res, rsrc_flush, rsrc_ensure}` | the 0x12 ctor (vt-then-tag 0x057d/0x057f, +0xe = w1, +0xc = w2, +8 = 0, +0x10 = 1, the quiet arm), the dtor's −1/stamp/+8-gated apiClrB4/OpA80/flag&1 free, THE RELOAD (apiSetB0(key = [+0xc] dword, arg = [+0xa] the handle-HIGH word — the byte law verbatim; the render's "[bp+0xa]" frame note documents the Ensure push but the body reads the object field)), SetRes's qry→clr→set rebind crossing the OLD query result, Flush's parked-vs-drained arms, Ensure's +0x10 gate + the push-cs NEAR reload (the pushed stack word the body does not read) |
| 0x1140 `GSP4DEE` six shims @ 1140:0xa2d..0xacb (HH16.EXE seg 41) | `dynarray::{xchg_4dee, xchg_4df0, xchg_4df2, xchg_4df4, xchg_4df6, xchg_4df8}` (+ `Dg1140`, `XCHG_SLOTS_1140`) | the set-and-return-OLD shims over the consecutive 6-word block 0x4dee..0x4df8 (the census's "getter/setter" label is a half-read: a1 old / a3 new / reload-return-old), THE FLAG 0xaa1's never-zero clamp (`cmp [0x4df6],0 / jne / mov 1` at 0xabd) riding the PRE-clamp old |
| 0x1140 `LX0000` fns 0/1/2/10/11/21 (inst A) | `dynarray::{chk_a0, arr_new41, arr_has41, arr_ctor92, arr_ctor88, chk_a21}` | inst-A's NEW head (null → 0:0 — no alloc, the caller provides; count/items zeroed), the Find5 has, the element ctors (88 = TWO clears, 92 = ONE set), the 0x2a6e ord-42-TU CHK (precedes LY0591) |
| 0x1140 `LY0591` NEW bodies @ 0x0591..0x0921 (inst B) | `dynarray::{chk_b, arr_new_b, arr_ins_b, arr_ctor88_b, arr_ctor92_b}` | the NEW bodies (0x086d cross-cited as seg41:0x086d by ord40's fn6 ctor; the 176-B insert's null arm + element passthrough render); the skeleton INTRA-twins render by reference to LX0000 (the 63-intra/12-cross law — no factoring) |
| 0x1140 `LZ0AB5` NEW bodies @ 0x0ab5..0x0e78 (inst C) | `dynarray::{chk_c, arr_new_c, arr_ins_c, arr_ctor88_c, arr_ctor92_c}` | the NEW bodies (0x0dc4 cross-cited by ord40's fn6); the 0x2c14 ord-43-TU CHK row + the NEW 36/37-B F-class runs cited in the module doc |
| 0x1140 `MA104B` NEW bodies + the CHK FARM @ 0x104b..0x15db (inst D) | `dynarray::{arr_new_d, free_all_d, arr_ctor88_d, arr_ctor92_d, farm_chk_2a6e..farm_chk_3820}` (+ `CHK_FARM_1140`) | inst-D (the ord-24-shaped variant: FreeAllD = the ord24@0xe62 twin, the render keeps the body stubbed), the SEVEN-cell CHK farm [0x1542,0x15db) back to back with the 1-B 0x00 fillers |
| 0x1148 `ZZ0048` Z-trio @ [0x0048,0x025c) (the event-segment placement) | `dynarray::{menu_entry_init_f, menu_entry_init_list_f, menu_entry_init_key_f}` | THE ARG-ORDER VARIANCE (the ZW0048 sibling of the PROVEN GA0048 render): EntryQuery/EntryInit10/EntryRelease all target the NODE, the `src` param NEVER READ, the DEAD `tally += 4` local law, the DOUBLE release across Z1 and Z2/Z3 (the C's own shape), the key-alias Z3 ignoring its middle arg |
| 0x1148 `MB02F8` fns 7-8 @ 0x02f8 (2671 B TRUE) / 0x0d8b (the scanner) | `dynarray::{scan_all, scan_sel}` (+ `phase`) | ScanAll's ONE EhInit55 + the FOUR identical phases (the per-phase call law — EhTally55/Op2_119e/F51_1888/F51_194e ×4 — rides the `phase` doc; the render keeps the body stubbed and the port carries the render verbatim), ScanSel's op2→fetch24(a,0)→tally(item,0) ladder |
| 0x1148 `MC0F0F` fns 9-11 @ 0x0f0f..0x133e (the dispatch register) | `dynarray::{reg_get9, reg_get10, reg_set11}` | the literal SIBLING TRIPLE (the RP0667 no-factoring law — three bodies, one shape): init → Op2_119e → the ds:0x1963 assert → tally; the shared 36-B RUN 5a3003d8 cited twice |
| 0x1148 `MD133E` fns 12-18 @ 0x133e..0x16ce (the event field) | `dynarray::{ev_load12, ev_set13, ev_get14, ev_set15, ev_get16, ev_find17, ev_hint18}` | the F44_2a1c → Op2_1165 load, the +4/+6 WORD rows + the +8 BYTE row, the Op2_0bde find, the set rows render-stubbed (the store slot is each fn's own variance); fn12's head is NZ1796's Query133e NEAR target (0x133e — the seam method carries the WORD result the guard tests); the 200-B fx2 + 99-B fx5 runs cited |
| 0x1148 `NZ1796` rendered bodies @ 0x1796/0x1db5/0x1e81/0x3be5/0x3d8d (the event tail) | `dynarray::{guarded_1796, find42_1db5, setter_1e81, extents42, move42}` (+ `SETTER_SPANS_1148`) | the zero-frame relay (the byte-arg bail 0x17a7, the push-cs NEAR query 0x17b8, the converging retf tails), the cross-cited ord42:0x1db5 find slot, the 63-B setter head (the TrioReg55 registration; the store render-stubbed), the ord44/45 cross-cited Extents/Move slots; fns 16-18/21/34-39/41-44 classified CODE end-to-end (the two disp8-of-`89 56 ca` walk-artifact fixes: 0x1b16→0x1db5 TRUE 671 B, 0x2a4a→0x2a89 TRUE 63 B; full row cites in /tmp/p1r6/fndump_42.txt); the TWELVE further 63-B setter siblings BY REFERENCE (ONE slot variance each — the RP0667 law), spans pinned in `SETTER_SPANS_1148` |

Gates (`tests/dynarray.rs`, 44 over the recording `DynSys` mock): the
dtor's −1-first/stamp/relay + the free-outside-the-null-gate (flag 0
keeps the block; 0:0 frees quiet), the assign's self-skip / grow arm
(free old + realloc(WORD-cap×4) + the WORD-pair writes) / fit arm, the
ObjNew both-paths init + exhaustion quiet, the accessor forwarders,
the rsrc ctor/dtor/reload/set-res/flush/ensure laws (the handle-high
arg, the old-query rebind, the parked state, the +0x10 gate), the six
shims (set-and-return-old + the never-zero clamp riding the pre-clamp
old), the four instantiations' create/has/ctor/ins laws + the pinned
farm cells + LC run md5s, the scanner's single-registration +
four-phase shape and the ScanSel ladder, the register triple's literal
sibling shape, the field rows (+4/+6 word, +8 byte), the guarded
relay's bail arms, and the ZZ trio's arg-order variance (node-targeted
query/init/release, the double release, the unread src/middle slots).

Files: `crates/hwh-logic/src/dynarray.rs` (NEW, ~1300 ln),
`crates/hwh-logic/src/lib.rs` (`pub mod dynarray;` alphabetical),
`crates/hwh-logic/src/actor.rs` (the two additive Obj variants
`List10`/`Rsrc12` + the typed `Heap` accessors `list10`/`list10_mut`/
`rsrc12`/`rsrc12_mut`), `crates/hwh-logic/tests/dynarray.rs` (NEW,
44 gates).
Not committed (the orchestrator integrates).

Workspace at landing: `cargo test --workspace --release` **894 passed /
0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
0 warnings; `hwh-play demo.hhi --first-shot-check` **PASS** (the P1
DISPATCH SELF-CHECK).

### Round 70 — wave-4 gates: the GUI-side pane seams (`tests/pane_models.rs`, 18 gates)

Gate round: no new src2 functions ported. The ord45 text-list pane family
the editor drives — band 0x1160 NT025C fns 3-9 + NU05A9 fns 10-18 — gets
recorder gates over the full-`PaneHost` mock (the round-63 `MockPane`
shape, copied verbatim). `world_models.rs` stays non-existent-as-its-own-
suite: `hwh_logic::world` landed in round 66 with its gates IN
`tests/world.rs` (39 recording-`WorldSys` gates), so the wave-4
conditional resolved to "already gated"; no src2 band carries value-only
tests anymore.

| Gate (law carrier) | asserts | port symbol |
|---|---|---|
| `release_all_walks_pair_and_zeroes_the_tail_cells` (NT025C 0x1160:0x025c fn3 @ 0x028a/0x0294/0x02ad/0x02b9) | ORDER: Ord24Get(+0x18, si) + TextRelease33 per item; +0x48/+0x4c zeroed | `TextPane::release_all` |
| `release_all_negative_count_skips_the_walk_not_the_zeroing` (NT025C @ 0x029c movsx) | ORDER + counter: count −1 → no externs, the zeroing lands | `TextPane::release_all` |
| `show_hide_flag_gates_the_release_and_relink_is_last` (NT025C 0x02ca fn4 @ 0x02e8/0x02f1/0x030c/0x0319) | ORDER + values: flag gates the release arm; the double +0x91 write; relink LAST | `TextPane::show_hide` |
| `pair_set_gates_on_d1_and_armed_then_sets_armed_last` (NT025C 0x0324 fn5 @ 0x033c/0x034a/0x0377/0x0380) | ORDER + values: the double gate blocks; d0/d4/chg → Gate45 → armed LAST | `TextPane::pair_set` |
| `pair_clear_zeroes_only_disarmed_nonzero_slots` (NT025C 0x0389 fn6 @ 0x03a2..0x03c8) | values: d0/d4 → 0, chg = 1; armed/zero-d0 untouched; no externs | `TextPane::pair_clear` |
| `pair_apply_binds_then_gates_then_syncs_then_disarms` (NT025C 0x03d1 fn7 @ 0x0410..0x046e) | ORDER: bind (the off:seg split) → get → find5/add5; chg+armed cleared LAST; quiet slot records NOTHING | `TextPane::pair_apply` |
| `pair_apply_zero_slot_gates_with_si_and_the_12_sentinel` (NT025C @ 0x041a/0x042f; fn8 0x04af) | counter: slot->[0] == 0 → Gate45(si); si 0x12 → gate88 −2 | `TextPane::pair_apply` |
| `gate45_sentinel_min_and_early_return_laws` (NT025C 0x047c fn8 @ 0x0497 jge/0x04af/0x04cf) | values: g ≥ 0 returns (even for 0x12); 0x12 → −2; downward-only signed min | `TextPane::gate45` |
| `sync45_hit_returns_one_miss_adds_and_returns_zero` (NT025C 0x0536 fn9 @ 0x0577/0x059a) | ORDER + value: Find5 hit → 1 no Add5; miss → Add5 + 0 | `TextPane::sync45` |
| `disp_id_di3_queries_the_three_ids_in_order` (NU05A9 0x05a9 fn10 @ 0x05ff/0x0621/0x0643) | ORDER: ids 3/0xf/0x10, then the bx=1 head routes | `TextPane::disp_id` |
| `disp_id_out_of_range_bx_asserts_2c3a` (NU05A9 @ 0x06e2/0x06e7 ja/0x07d9) | ORDER: di 1 → bx 0xffff wraps → assert29(0x2c3a); di 0x14 → 0x12 → assert | `TextPane::disp_id` |
| `disp_id_jump_table_routes_the_five_heads` (NU05A9 @ 0x070b..0x07cb) | ORDER: bx 0-4 → Ord12Call(0x0942/0x09b8) / Ord35Call(0x1536, +0x48) / Ord12Call(0x0b78/0x091f); the get INSIDE each case | `TextPane::disp_id` |
| `disp_id_other_di_single_query` (NU05A9 @ 0x06d5) | ORDER: other di → ONE query; in-range unrendered bx (0x11) records nothing (DATA table) | `TextPane::disp_id` |
| `relink_five_refetch_slots_then_conditional_reload` (NU05A9 0x080f fn11 @ 0x082c..0x0953) | ORDER: Find42(0) → per item the FIVE slots 0x1536/15c4/1646/16c8/174a IN ORDER → +0x30 != 0 reloads +0x28 | `TextPane::relink` |
| `relink_negative_count_and_quiet_reload` (NU05A9 @ 0x0925/0x093e) | ORDER: negative count → only Find42; +0x30 == 0 → +0x28 untouched | `TextPane::relink` |
| `reload45_stores_the_28_cell` (NU05A9 0x0961 fn12 @ 0x0979) | value: +0x28 = the dword | `TextPane::reload45` |
| `the_six_forwarders_route_the_exact_ord12_slots` (NU05A9 fns 13-18 @ 0x0982..0x0a58) | ORDER: 0x0a2e/0x0ad1 3-word, 0x0b27 4-word (Ord12Put), 0x1217 3-word, 0x0b5b/0x0b78 2-word twins | `fwd_94`/`fwd_ad1`/`fwd_b27`/`fwd_217`/`fwd_b5b`/`fwd_b78` |

**Gates at landing:** `tests/pane_models` 18/0; workspace
`cargo test --workspace --release`: **849 passed / 0 failed / 29 ignored**;
clippy `--workspace --all-targets --release` 0 warnings;
`hwh-play demo.hhi --first-shot-check` PASS.

### Round 68 — the selector bands 0x1150 + 0x1168 + 0x1170 (`hwh-logic::selector`, selector.rs, ~2500 ln)

Band-home port of the three P1-roll segments (ord 43/46/47, sixteen
modules, 89 fns): **0x1150** (NE0280 + NF0611 — the handler dispatch
core: the adopt/pick dispatcher, the 98-B reload, the 151-B opener,
the 146-B literal QUAD trio, the two-slot setter, the chain, the tag
dispatcher, the adopt, the index reset, the 310-B EH-block ctor),
**0x1168** (OQ025C..OU0B5C — the picker classes: the 0x56 0x894-class
ctor/dtor/assign, the DGROUP-literal picker + string builder, the
self-id/relay/ctor2 + THE 0x894-CLASS VTABLE run, the second trio,
the 0x1e 0xd1b-class pair + setter + lookup twins), **0x1170**
(OV025C..PE1BD5 — THE SCENE OBJECT: the 0xea ctor, the dtor +
mute/resume, the re-route/world-pair/scene-assign trio, the stop pair
+ stubs + measure, the ord50 farm + api2c, the sibling families + the
scroll engine, the select engine + walker + node builder, the
hit/hitwalk/world-gate/state/toggle, the grow pair + rect + channel
walker + sfx builder + find). THE GROUP LAW: one machinery — the
0x1170 selector routes every pick through the 0x1150 dispatch (the C's
own extern table names them: `Ord43Route`=ord43:0x0611 = fn9
`ord43_set_two`, `Ord43Go`=0x071a = fn10 `ord43_chain`,
`Ord43Go2`=0x07bc = fn11 `ord43_tag_put`, `Ord43Ping2`=0x08ce = fn12
`ord43_adopt`, `Ord43Ping`=0x0994 = fn14 `ord43_new`), and THE
SINGLETON [0x2c8c] is shared: OV025C's ctor stores the scene there,
OW061A's dtor clears it, PC13B5/PD1838/PE1BD5 walk it, NF0611's adopt
writes its +0x2c word. Seam: `SelectorSys` (the C's own per-TU extern
table — ord1/2/5/7/12/13/14/18/21/24/34/35/37/38/40/42/44/45/48/50/51/
54/55, the [0x4f0c] APIVTBL +0x34/+0x2c slots, the scroll engine's far
callbacks, one method per rendered call with its seg:fn + `add sp,N`
cite), `SelectorDgroup` (the singleton [0x2c8c]/[0x2c8e], the
BUILD-TAG cell [0x2106], the script window [0x4f4c], the world pair
[0x4f50]/[0x4f52], the DGROUP list head [0x4f44]/[0x4f46], the APIVTBL
[0x4f0c], and the builders' DGROUP literal tables 0x2cac/0x2c90 [VERIFY]
contents), and the four byte-grained stores `Rec43` (0x68 [VERIFY]
size — the ctor is out-of-band) / `Class894` (0x56) / `Class1e` (0x1e)
/ `Scene47` (0xea) with their field maps. The cross-band
reconciliation rows (the roll-60 one-source-two-views law): this
module's ports are the same seg:fn sites world.rs imports (`f43_0362`
= fn4, `op48_*` = the ord48 family, `fetch40_*` = ord40:0x0c72/0x0cad/
0x0cff, the ord34 string quartet, `fetch24`/`ord24_ins`/`ord24_find`,
`ord7_add`/`ord7_rel`, str_lit1/err_fill54/throw55) — carried under
this band's own render names, no foreign Sys touched.

| src2 function (module, gid/ord/offset) | Port symbol | Notes |
|---|---|---|
| 0x1150 `NE0280` fn3 `OrdPick43` @ 0x0280 (226 B) | `selector::ord43_pick` | TrioReg55; the 6-word Find (lst, −1L, 0L, key 7, mode [this+0x66]); the two-slot vt dispatch (r->[+4] fetch, r->[+0x10] call -> q); `[this+0x64] = q − 1` (u16 wrap); the +0x2c release ladder (EhRelease55 + the movzx tally rider + vt[0] call 3) then the UNCONDITIONAL zero store |
| 0x1150 `NE0280` fn4 `OrdReload43` @ 0x0362 (98 B) | `selector::ord43_reload` | Reload45 -> Gate45(7) -> Sync45 -> the touch gated on the byte arg; THE PUSH-CS TARGET (world.rs's `f43_0362`; fns 10/11 near-call it) |
| 0x1150 `NE0280` fn5 `OrdOpen43` @ 0x03c4 (151 B) | `selector::ord43_open` | OrdOpen45 -> find42 -> Put35(pair, a, b, c) -> gate 3 -> sync -> touch |
| 0x1150 `NE0280` fns 6-8 QUAD @ 0x045b/0x04ed/0x057f (146 B ×3) | `selector::{ord43_quad1, ord43_quad2, ord43_quad3}` | THE RP0667 LAW: one shape ×3, one call-slot variance per copy — add slots ord45:0x0982/0x09a8/0x09f7, Put35 slots ord35:0x0b3e/0x0a91/0x09e4, gates 2/4/0x13; NO cross-branch factoring |
| 0x1150 `NF0611` fn9 `OrdSetTwo43` @ 0x0611 (265 B) | `selector::ord43_set_two` | the find pair AND the Ord40Get record both get di at +4 + the Ord48Fill pair at +6; gate 0x12; the [this+0xc] movsx sync loop (Ord24Get + Sync45 per item); the touch last. THE ORD43:0x0611 ALIAS: `Ord43Route` |
| 0x1150 `NF0611` fn10 `OrdChain43` @ 0x071a (162 B) | `selector::ord43_chain` | gate(idx,0) -> find -> Ord35Chain -> the stale-slot fetch (ONE word cleaned, the second zero left resident — the GA01D9 law) -> fn4 as the NEAR call with the parked dx:ax pair as idx -> gate 3 -> sync -> touch. THE ORD43:0x071A ALIAS: `Ord43Go` |
| 0x1150 `NF0611` fn11 `OrdTagPut43` @ 0x07bc (274 B) | `selector::ord43_tag_put` | t == 2 -> Ord37Get14 else Ord37Get15 on [0x4f4c]+0x1c; the 66-form dword pack -> r; Ord12Put(&r, idx); gate(idx,1); the find; Ord35Put; fn4; gate 3; sync; touch. THE ORD43:0x07BC ALIAS: `Ord43Go2` |
| 0x1150 `NF0611` fn12 `OrdAdopt43` @ 0x08ce (80 B) | `selector::ord43_adopt` | the DGROUP literal-address row (EntryAdopt34([this+8], [0x2c8c]+0x1c)); `[0x2c8c]->[+0x2c] = tag`. THE ORD43:0x08CE ALIAS: `Ord43Ping2` |
| 0x1150 `NF0611` fn13 `OrdReset43` @ 0x091e (30 B) | `selector::ord43_reset` | `[this+0x64] = 0`; zero-frame, zero externs |
| 0x1150 `NF0611` fn14 `OrdNew43` @ 0x0994 (310 B) | `selector::ord43_new` | the frame obj ctor; the old +0x2c release ladder; FarAlloc(0x68); the Ord35Bind BUILD-TAG bind ([0x2106]) with the −0x19 refund; the swap; the two vt +0x34 calls; Ord51Init(fresh, −1); the obj dtor. THE ORD43:0x0994 ALIAS: `Ord43Ping` |
| 0x1168 `OQ025C` fn3 `Ord46Ctor` @ 0x025c (216 B) | `selector::ord46_ctor` | null -> New86(0x56); Find21(p, 5, self-id); the stamp pair 0x894/0x088c + the embedded pair 0x8f0/0x088c; Concat34(p+0x46, 0); the payload store; the lookup -> q+0xe -> Xfer34([q+8]); +1 |
| 0x1168 `OQ025C` fn4 `Ord46Dtor` @ 0x0334 (124 B) | `selector::ord46_dtor` | the −1 FIRST; the null arm; the vt reset; Cmp34(p+0x46, 2); Rel21(p, 0); the flag&1 delete |
| 0x1168 `OQ025C` fn5 `Ord46Assign` @ 0x03d4 (172 B) | `selector::ord46_assign` | src == 0 -> New86 + ctor([dst+0x44]) + the −0x11 refund; else r = src; Add21(dst, r); `[r+0x44] = [dst+0x44]` (the r=src arm's store rides the foreign far pointer) |
| 0x1168 `OR04DC` fn6 `Ord46Pick4` @ 0x04dc (TRUE 267 B) | `selector::ord46_pick4` | the range test [arg+0x44] 1000..=0x44b -> the form cell 0x2c66 : 0x2c6b; the FOUR ss-relative trio builds + the Cmp34 pairs; the dead [bp-0x36] += 4 tail rides the comments |
| 0x1168 `OR04DC` fn7 `Ord46Load7` @ 0x062f (220 B) | `selector::ord46_load7` | StrLit1([src+0x44], 0x2c71); the header word −1 -> ErrFill54(ord54:0x0f2e) + Throw55(0x1bbf); else Concat34(&b1, &big) + Assign34(dst, this) + Cmp34(dst, 2) |
| 0x1168 `OS070B` fn8 `Ord46SelfId` @ 0x070b (24 B) | `selector::ord46_self_id` | return 1 (TWIN =ord26@0x19c1) |
| 0x1168 `OS070B` fn9 `Ord46Relay9` @ 0x0723 (52 B) | `selector::ord46_relay9` | VtRelay44(worldpair, [arg+0x44], 1) (TWIN =ord28@0x0bb3) |
| 0x1168 `OS070B` fn10 `Ord46Ctor2` @ 0x0757 (309 B) | `selector::ord46_ctor2` | the ctor2: Find21(p, 5, 1), the stamps, the named-object StrCtor(0x2c7f); h != 2 -> ErrFill54(ord54:0x0eeb) + Throw55(0x19d1); the lookup -> q2+0xe -> Xfer34([q2+8]); +1 |
| 0x1168 `OT0948` fns 11-13 trio-2 @ 0x0948/0x0a1a/0x0ad9 (150/131/131 B) | `selector::{ord46_trio2_head, ord46_trio2_body1, ord46_trio2_body2}` | the trio-2 bodies ARE rendered: head = Assign34/Assign34b/Assign34 zeros + Cmp34(t, 2); body1 = Concat34(t, c) + Assign34(b, a); body2 = Concat34(t, b) + Assign34(c, a); the dead += 4 tails ride the comments |
| 0x1168 `OU0B5C` fn13 `Ord46Ctor13` @ 0x0b5c (88 B) | `selector::ord46_ctor13` | the 0x1e-class: null -> New(0x1e) + Ord7Add + the 0xd13/0xd1b stamps +1 (the non-null arm does NOTHING) |
| 0x1168 `OU0B5C` fn14 `Ord46Dtor14` @ 0x0bb4 (89 B) | `selector::ord46_dtor14` | the −1 first, the vt reset, Ord7Rel, the flag&1 delete (TWIN =ord24@0x0cba) |
| 0x1168 `OU0B5C` fn15 `Ord46Set15` @ 0x0c0d (118 B) | `selector::ord46_set15` | [this+8] = arg; the [0x4f50] deref; Lookup38; miss -> the EH cell 0x2c88 as the NULL-assert arg; hit -> Xfer34(this+0xe, [r+8]) |
| 0x1168 `OU0B5C` fn16 `Ord46Chk16` @ 0x0c83 (21 B) | `selector::ord46_chk16` | the CHK stub (36-placement family) |
| 0x1168 `OU0B5C` fn17 `Ord46Neg17` @ 0x0c98 (27 B) | `selector::ord46_neg17` | dx:ax = −1L (TWIN =ord27@0x1221) |
| 0x1168 `OU0B5C` fn18 `Ord46Lookup` @ 0x0cb3 (44 B) | `selector::ord46_lookup` | Ins24 over the DGROUP dword list head (the pushes ride 0 imm32, 0xc, key, [0x4f46], [0x4f44]) |
| 0x1168 `OU0B5C` fn19 `Ord46Find19` @ 0x0cdf (52 B) | `selector::ord46_find19` | Find24([0x4f46], [0x4f44]) |
| 0x1170 `OV025C` fn3 `Ord47Ctor3` @ 0x025c (TRUE 892 B) | `selector::ord47_ctor` | null -> New(0xea); Ord48Base; the stamps 0x2162/0x215a; the four Ord12Cell rows (0x14d/0x16c/0x190/0x1af with vts 0x1469/0x14ca/0x1bd5/0x1c36); THE SINGLETON store; the field sweep (+0x2c = 4, +0x2f = 0, +0x34/+0x38 = 0); the 0x11c/0x15f geometry table (13 rows) + the two += 0x32 bumps (the render's si<6/si<7 wins over the header's 0..5/0..6 summary); the APIVTBL +0x34 call (0x3b9); [q+0xe] = 0; the two zero loops (7 + 6 slots); fn11; +1 |
| 0x1170 `OW061A` fn4 `Ord47Dtor4` @ 0x061a (530 B) | `selector::ord47_dtor` | the −1 first; the vt reset; the TWO channel release walks (7× +0x82, 6× +0x9e: EhRelease55 + the movzx rider + vt[0] call 3); THE SINGLETON CLEAR; the Ord12Rel ×4 + Ord12Rel2 ×2 ladders; Ord48Dtor(+0x30); Cmp34(p+0x1c, 2); Ord48Rel; the flag&1 delete |
| 0x1170 `OW061A` fn5 `Ord47Mute5` @ 0x082c (277 B) | `selector::ord47_mute` | Ord48Pair -> fn20 (Sel11b) -> the four Ord12X cells -> the two stop loops (S13Stop34b + S13Stop15b on every channel slot) |
| 0x1170 `OW061A` fn6 `Ord47Resume6` @ 0x0941 (287 B) | `selector::ord47_resume` | the [+0x14]==1 gate -> fn22 (Sel11c); Xfer34(0x2cc5); the four Ord12Y cells; the resume loops (S13Stop34c + S13Stop15c); Ord48Pair2 |
| 0x1170 `OX0A60` fn7 `Ord47Reroute7` @ 0x0a60 (49 B) | `selector::ord47_reroute` | mode == 1 returns; else fn11 (Sel11) |
| 0x1170 `OX0A60` fn8 `Ord47WorldPair8` @ 0x0a91 (219 B) | `selector::ord47_world_pair` | the find(worldpair, 0L) (round 85: a = the [0x4f50] pair @0xaa7/0xaaa, b = the dword-0 push @0xaa3) + the Ord40Get(cad) pair (r2 parked); fn22; the get2==r1 -> `Ord43Ping`; the [this+0x2f] arms: relay (Ord42Relay, 7 words) vs extents (the [this+0x34]/[+0x38] far slots) |
| 0x1170 `OX0A60` fn9 `Ord47SceneAssign9` @ 0x0b88 (398 B) | `selector::ord47_scene_assign` | the frame obj; Ord48Put; the find (keep); the +0x14 gate; keep==r -> the +0x2f clear; the == 0 arm = Ord42Set(BUILD-TAG) / the != 0 arm = the extents chain (Ord42Extents 0x3be5 &fields + 0x3be5 &frame + Move3 + the +1 + the 0x3b9d sync); fn20 + fn10 inside the gate; Cmp18 last |
| 0x1170 `OY0D16` fn10 `Ord47Stop13` @ 0x0d16 (235 B) | `selector::ord47_stop13` | the APIVTBL +0x34 call (0x3b9); [q+0xe] = 0; the four Ord12Z cells; the two UNCONDITIONAL S13Stop15b loops |
| 0x1170 `OY0D16` fn11 `Ord47Stop11` @ 0x0e01 (266 B) | `selector::ord47_stop11` | the +0x34 call (1); [q+0xe] = 0; the four Ord12Y2 cells; the two !=0-GATED S13Stop15c loops |
| 0x1170 `OY0D16` fn12 `Ord47Move12` @ 0x0f0b (41 B) | `selector::ord47_move` | +0x10 += dx, +0x12 += dy (u16 wrap) |
| 0x1170 `OY0D16` fns 13/15 @ 0x0f34/0x0f78 (23 B ×2) | `selector::{ord47_false13, ord47_false15}` | the return-false stubs (TWIN =ord28@0x1304 family) |
| 0x1170 `OY0D16` fn14 `Ord47RelGate14` @ 0x0f4b (45 B) | `selector::ord47_rel_gate` | the [+0x14]==1 gate on Ord21Rel |
| 0x1170 `OY0D16` fn16 `Ord47Measure16` @ 0x0f8f (TRUE 103 B) | `selector::ord47_measure` (+ `ord47_fit2`) | Ord44Get([this+8]); fit + fit2 + fit2 — Fit2 = ord47:0x18b3 = fn47 `Ord47World47` (the measure calls the world GATE twice; its 0/1 return is the addend) |
| 0x1170 `OZ0FF6` fn17 `Ord47Set50` @ 0x0ff6 (43 B) | `selector::ord47_set50` | Ord50Set([this+4], n, [this+6]) |
| 0x1170 `OZ0FF6` fn18 `Ord47Api2c18` @ 0x1021 (62 B) | `selector::ord47_api2c` | the ord12:0x1dab 0xffff/0xffff cell read; the APIVTBL +0x2c call ([this+0x44], [this+0x46], cell, n) |
| 0x1170 `OZ0FF6` fn19 `Ord47Fit` @ 0x105f (40 B) | `selector::ord47_fit` | fn18 then return 1 |
| 0x1170 `OZ0FF6` fn20 `Ord47Reset18` @ 0x1087 (103 B) | `selector::ord47_reset18` | [+0x18]/[+0x1a] = 0; the find on [this+8]; Xfer34(0x2cc6); fn56 (Sel13b) + fn42 (Sel15) |
| 0x1170 `OZ0FF6` fn21 `Ord47Forward21` @ 0x10ee (37 B) | `selector::ord47_forward21` | fn17 |
| 0x1170 `OZ0FF6` fn22 `Ord47Ping43` @ 0x1113 (57 B) | `selector::ord43_ping2` site via `selector::ord47_ping43` | Ord43Ping2([this+8], this+0x1c, [this+0x2c]) — Sel11c's target |
| 0x1170 `PB114C` fns 23-29 @ 0x114c..0x126b (41 B ×7) | `selector::{ord47_sel23..ord47_sel29}` | the LITERAL SIBLING FAMILY (RP0667): each pushes flag=1 + its gate id (0..6) + the singleton dword and calls fn50 (the render's `(p, 1, 0)` spellings read the push order backwards — the header law wins) |
| 0x1170 `PB114C` fns 30-35 @ 0x126b..0x1355 (39 B ×6) | `selector::{ord47_sel30..ord47_sel35}` | the SECOND family: fn37(singleton, flag 0..5) |
| 0x1170 `PB114C` fn36 `Ord47Scroll36` @ 0x1355 (96 B) | `selector::ord47_scroll` | THE SCROLL ENGINE: [arg] ± step; cb1; the cdq/idiv/imul snap (quotient × step, the low word); the resnap arm (snap < [arg] -> cb1 again + re-snap + store); the < 0 clamp; cb2 |
| 0x1170 `PC13B5` fn37 `Ord47Select37` @ 0x13b5 (180 B) | `selector::ord47_select` | idx = fn44; −1 -> out; the busy walk (S13Stop56(h, 0) per busy +0x9e slot); S13Stop56([p+flag*4+0x9e], 1); `Ord43Route`([this+8], idx) |
| 0x1170 `PC13B5` fns 38-41 wraps @ 0x1469..0x152b (37/60/37/60 B) | `selector::{ord47_wrap38, ord47_scroll39, ord47_wrap40, ord47_scroll41}` | fn36 on [this+0x1a] with (add 0/1, step 6) and the callback cells (walker15 = 0x154f, top = 0x1876) pushed as far pointers |
| 0x1170 `PC13B5` fn42 `Ord47Walker15` @ 0x154f (215 B) | `selector::ord47_walker15` | the 0x9e-channel walker: per si<6, the release ladder + the zero store INSIDE the nonzero arm; build43 on EVERY si (Sel15's target) |
| 0x1170 `PC13B5` fn43 `Ord47Build43` @ 0x164a (494 B) | `selector::ord47_build43` | THE NODE BUILDER: idx != −1 -> S13Rel + the find + the match read ([r+0x64]->[+4] == idx) + the ×0xa+3/+2/+3 deltas; else flags 0 + 5/5/6; New(0x15); S13Build (the [this+4] key + geom + lit); the −3 refund; the slot store; the f1-gated stop56 + stop34d + stop15b |
| 0x1170 `PD1838` fn44 `Ord47Hit38` @ 0x1838 (62 B) | `selector::ord47_hit38` | si = fn46 + x + 0xb vs t = fn45 + 0xb; t <= si -> −1 |
| 0x1170 `PD1838` fn45 `Ord47Top` @ 0x1876 (33 B) | `selector::ord47_top` | Ord48Count() − 1 (the scroll cb2 cell) |
| 0x1170 `PD1838` fn46 `Ord47Cnt46` @ 0x1897 (28 B) | `selector::ord47_cnt` | [this+0x1a] |
| 0x1170 `PD1838` fn47 `Ord47World47` @ 0x18b3 (TRUE 70 B) | `selector::ord47_world` | [0x4f4c] == 0 -> 0 (the exit block); [w2+0x14] != 1 -> 0; else fn56 (Sel13b) + fn18 (Set50b) + 1 |
| 0x1170 `PD1838` fn48 `Ord47Hitwalk48` @ 0x18f9 (TRUE 526 B) | `selector::ord47_hitwalk` | the want/f/di scan (hit2010 == want); the [r+0x17]==0 reset (f = 1, want = 0 — which SKIPS the grow loop); the grow loop while [+0x18] > 0; the find loop (find203d, the 66-form dword compare) — the [0x19cb..] continuation is the void return path |
| 0x1170 `PD1838` fn49 `Ord47State49` @ 0x1aa7 (92 B) | `selector::ord47_state49` | [+0x2f] = st; the find on [this+8]; get2 == r -> the clear |
| 0x1170 `PD1838` fn50 `Ord47Toggle50` @ 0x1b03 (210 B) | `selector::ord47_toggle` | r = fn59(gate); miss -> out; busy + flag -> S13Stop56(0) + `Ord43Go`; quiet -> S13Stop56(1) + `Ord43Go2` |
| 0x1170 `PE1BD5` fns 51-54 wraps @ 0x1bd5..0x1c97 (37/60/37/60 B) | `selector::{ord47_wrap51, ord47_grow52, ord47_wrap53, ord47_grow54}` | fn36 on [this+0x18] with (add 0/1, step 7) and the cells (walker82 = 0x1d5a, top2101 = 0x2101); fn48's Grow50 site pushes the extra n word fn52 never reads [VERIFY-callee-pops] |
| 0x1170 `PE1BD5` fn55 `Ord47Rect55` @ 0x1c97 (159 B) | `selector::ord47_rect` | rr = fn59(r); miss -> 0; else Ord5Test([w+0x54], rr) != −1 |
| 0x1170 `PE1BD5` fn56 `Ord47Walker82` @ 0x1d5a (215 B) | `selector::ord47_walker82` | the 0x82-channel walker (7 slots) — Sel13b's target; the same release-and-zero-inside-the-if law + build57 on EVERY si |
| 0x1170 `PE1BD5` fn57 `Ord47Build57` @ 0x1e55 (443 B) | `selector::ord47_build57` | THE SFX BUILDER: idx = fn58; lim = fn60; idx >= lim -> S13Rel2 + the ×0x3e8+1/0/+1 deltas; else flags 0 + 8/7/8; New(0x15); S13Build; the −3 refund; the slot store; the f1-gated stop56(nd, fn55) + stop34d + stop15b |
| 0x1170 `PE1BD5` fn58 `Ord47Hit2010` @ 0x2010 (45 B) | `selector::ord47_hit2010` | fn61 + x + 1 |
| 0x1170 `PE1BD5` fn59 `Ord47Find203d` @ 0x203d (TRUE 196 B) | `selector::ord47_find203d` | q = [this+8] + 8 (the `add dx,8` byte-offset form); want = fn58(r); the scan (Ord24Node(q, si), [n+0x17] == want, bounded by [q+4]); miss -> 0; else the found refetch |
| 0x1170 `PE1BD5` fn60 `Ord47Top2101` @ 0x2101 (33 B) | `selector::ord47_top2101` | Ord14Count() − 1 (the grow cb2 cell) |
| 0x1170 `PE1BD5` fn61 `Ord47Cnt2122` @ 0x2122 (28 B) | `selector::ord47_cnt2122` | [this+0x18] |
| 0x1150/0x1168/0x1170 trio runs + vtables | documented | the Z-trio twins (fns 0-2 of each band) + the RUN rows (the 88-B EH block 9c8a77da, the 188-B vtables 0x088c/0x213e, the 24-B small vtable 0x0d13, the BLK60 pairs, the pointer-table residues) carry spans + md5s in their src2 headers; no fn bodies — the placement constants (`EH_CELL_2C66`/`EH_CELL_2C88`, `VT_088C`/`VT_0D13`/`SCENE_VT_215A`, `CB_*` cells) ride the module's constant band |

Gates (this round's own): `tests/selector.rs` 62 gates over the
recording `MockSel` (the src2_models convention — the field value, the
CALL ORDER, the counter arithmetic): the pick dispatcher's release
ladder + the 0x64 dec, the QUAD's one-slot variance, the stale-slot
passthrough chain, the tag getter selection, the adopt's literal row +
the singleton stamp, the EH-block ctor's −0x19 refund, the
0x894/0xd1b stamp pairs, the picker's range law, the load7 throw
path, the ctor2's str_ctor throw, the trio-2 ladders, the 0x1e
registry pair, the lookup/find19 DGROUP list, the scene ctor's
geometry table + bumps + singleton store, the dtor's two-channel
walks + THE CLEAR, the mute/resume loop counts, the world-pair ping +
relay/extents arms, the scene-assign's set/extents arm split, the
stop pairs' ord12 arms + loop gates, the scroll engine's
snap/clamp/callback order + the sub-arm wrappers, the sibling
families' gate ids, the hit formulas + the −1 polarity, the world
gate's two exits, the hitwalk's grow drain, the state clear, the
toggle's busy/flag matrix, the find203d hit/miss + the rect test, the
walkers' release-then-rebuild slot law, and the node builders'
×0xa/×0x3e8 deltas + the −3 refunds.

Coverage: the inventory's "?" rows for 0x1168 and 0x1170 are closed
("the picker/pair classes" and "THE SCENE OBJECT (the selector)");
0x1150's "setter/handler" row now carries its port home.

Workspace at landing: `cargo test --workspace --release` **956 passed
/ 0 failed / 29 ignored** (96 suites); clippy `--workspace
--all-targets --release` 0 warnings; `hwh-play demo.hhi
--first-shot-check` **PASS** (the P1 DISPATCH SELF-CHECK).
Not committed (the orchestrator integrates).

---

## Residual markers — the round-77 census (RESIDUAL-SWEEP)

Ticket RESIDUAL-SWEEP (round 77): census every remaining `[VERIFY]`,
`[VERIFY-*]`, `[INFERENCE]` and decode-window marker across
`port/crates/`, classify each, and retire what the in-tree bytes can
decide. Census method: `grep -rn '\[VERIFY\|\[INFERENCE'
port/crates --include=*.rs` — **450 markers at sweep open** across 61
files; **31 marker lines retired with byte cites this round** (see
below); **419 open rows classified** in the table at the bottom of this section.

### New byte law this round (the retirements)

Three decode campaigns, all over the in-tree NE binaries
(`HH16.exe` 43 segs, `iso_extract/MAIN16.DLL` 57 segs — RECOVERED this
round: the roll/selector/command bands' byte source is back in-tree at
`iso_extract/`, plus the full Win3.1 runtime at
`.vm/win31/Win/WINDOWS/SYSTEM/`), tooling `tmp/import_names.py` (new)
+ the proven `tmp/forms_decode.py`/`tmp/gid1040_decode.py` layout:

1. **THE IMPORT-NAME LAW** (`tmp/import_names.py`): NE fixup records
   are fixed 8-byte rows `(srcinfo, tgtinfo, srcoff WORD, t1 WORD, t2
   WORD)`; `tgtinfo==0x01` = import with **1-based modref index** over
   HH16's `[COMMDLG, DDEML, GDI, KERNEL, MMSYSTEM, USER, WIN87EM]` and
   the ordinal in `t2`; `tgtinfo==0x05` rows = BCC osfixups (FPU `9b`
   sites) and the KERNEL.113 `__AHSHIFT` constant patches
   (`b9 ff ff`+`d3 e0` huge-shift idioms — the repo-proven law
   re-confirmed). Every ordinal names against the in-repo Win3.1 DLL
   resident-name tables (KRNL386.EXE/USER.EXE/GDI.EXE/MMSYSTEM.DLL/
   DDEML.DLL/COMMDLG.DLL/WIN87EM.DLL) — **250 distinct named imports**
   pinned for HH16. The census's old labels (KERNEL:116, GDI:36, "the
   MMSYSTEM band") were mis-mapped glosses (its modref list dropped
   WIN87EM); retired wherever they differed:
   - DG0000 (gid 0x1028) is the **task-message band**, NOT MCI:
     `@0x001d USER.118 RegisterWindowMessage` (the device-name string
     → cached WORD id in [0x11d8]), `@0x0025 KERNEL.36
     GetCurrentTask`, `@0x0035 USER.116 PostAppMessage(task, msg,
     wParam, 0L)` — the registered-message notify path. The "device
     id / mciGetDeviceID / mciSendString" glosses are retired; the
     Ord6Register lcall @0x0058 is INTERNAL (seg1:0x156c, the BCC
     far-string copy helper); the Ord6Mci case lcalls are INTERNAL
     (seg23:0x0c15/0x0c3b/0x0d1a, gid 0x10b0).
   - DI0000 (gid 0x1038) clipboard family named exactly:
     USER.60 GetActiveWindow, USER.137 OpenClipboard, USER.142
     GetClipboardData(CF_TEXT), USER.138 CloseClipboard, KERNEL.20
     GlobalSize, USER.139 EmptyClipboard, USER.141
     SetClipboardData(CF_TEXT, h), KERNEL.15 GlobalAlloc(0x42),
     KERNEL.18 GlobalLock, KERNEL.19 GlobalUnlock (per-site fixup
     offsets cited in `forms.rs`). The "KERNEL 60/137/138/139/141/142
     sextet", "begin-paint sandwich", and "GDI:15/18/19" module labels
     are retired; DI0000 imports NO BeginPaint — Ord8Launch/
     Ord8Counted's lcalls are INTERNAL (seg17:0x0619 ×3, gid 0x1080)
     and the count-pass `mov cx,0xb` rides seg1:0x480f (the BCC CRT
     copy helper — cx = 11 WORDS copied, not an item count).
   - CELL_11EA's "DGROUP fixup [VERIFY]": the pushes are literal
     `1e 68 ea 11` — no fixup exists; the seg half is live DS.
2. **THE STAGE-SINGLETON LAW**: `[0x2c8c]/[0x2c8e]` (the stage-state
   dword) has **no writer in PV025C** — the full-DLL scan finds the
   only writers in MAIN16 seg47 (gid 0x1170, the selector band):
   ctor `66 8b 46 06` @0x03b6 + `66 a3 8c 2c` @0x03ba (the arg record
   pointer) and dtor `66 c7 06 8c 2c 00000000` @0x074f — exactly the
   singleton store/clear `selector.rs` already ports. The PV025C fn36
   header's "singleton stores" line was a decomp mis-summary; fn36
   [0x1a2e,0x1b08) contains only the three reader sites (0x1ac8/0x1acb/
   0x1af0). The "store values [VERIFY]" markers retire (nothing to
   value-pin; DGROUP-zero init is the whole law at module scope).
3. **THE WORLD-PAIR WRITER LAW**: `[0x4f50]/[0x4f52]` runtime init —
   writers are MAIN16 seg20 (gid 0x1098, unported): far-ptr stores
   `89 16 52 4f`/`a3 50 4f` at 0x0901/0x0905, 0x0c5a/0x0c5e,
   0x0e28/0x0e2c (dx:ax) + dword-zero clears at 0x0bbc/0x1091/0x154f/
   0x17c4/0x1bef; the [0x4f4c]/[0x4f4e] twin is seg23's (gid 0x10b8):
   stores @0x0607/0x060b, clear @0x0836. "Sits outside these modules"
   byte-confirmed with the sites pinned (roll.rs/actor.rs).
4. **THE COMMAND-BAND SPAN LAW**: MAIN16 seg50 (gid 0x1188) fn36/fn37
   byte entries pinned at **0x1f0b**/0x1fb0 (the `b8 ff ff 45 55 8b ec
   1e 8e d8` prologue law), spans [0x1f0b,0x1fb0)/[0x1fb0,0x2055) —
   165 B each, the size law confirmed; cells 0x34d2/0x34ff/0x351c/
   0x3549 byte-present at 0x1f32/0x1fa1/0x1fd7/0x2046. The
   `[VERIFY offset]` pair closes (the DISPATCH rows 0x1f1e/0x1fc3 ride
   as the offset-law rows).

### New byte law this round (round 82 — MarkersA lane: actor/cel_resolution/editor-gui)

27 rows retired from this lane's files (25 with byte cites, 2
re-classified to VM-CAPTURE with reasons); two PORT FIXES fell out
(KX1B5B's OrdPut row cells, LS0DB2's census word; details in the cites):

1. **THE BUILD-TAG LAW** (actor.rs): MAIN16 DGROUP (seg 57) inits
   ds:[0x2106] to dword 1 (`01 00 00 00`, no data fixup); the ONLY
   writer is the WS0995 world-catalog VERSION GATE (gid 0x10f0):
   packed seg51:0x0f4b(0x27e) != 0xd776 → `mov dword [0x2106], 0x2c`
   (0x0d46-0x0d4e), == → 0x3f (0x0d94) — the shipped/demo build is
   0x2c (the corpus-proven char-id shift fires). `Machine::new` stages
   0x2c now. The [0x4f50]/[0x4f52] world cells init to zero (BSS) —
   the round-77 seg20 writer law stands unchanged.
2. **THE SCANNER-FAMILY ARG LAW** (seg1:0x2c65): the decomp's "extra
   word arg" rows ([bp-0x4e] in KX1B5B, [bp-0xa] in HE1629 fn33) are
   the HIGH HALVES of the `base` far ptr (dword stores
   `mov dword [bp-0x50], eax` @0x1bf7 / [bp-0xc] @0x1770 span them);
   the calls carry exactly 5 far args (dest1, dest2, dest3, fmt,
   base). HE1629 fn33's dest map: word1 → rec+0x48, word2 → [bp-8]
   (TokenPut 0x17d5 → rec+0x44/+0x46), word3 → [bp-6] (parsed, never
   read).
3. **THE KX1B5B ROW-CELL LAW** (the port fix): per row, ScanRow
   (0x268a) parses the KEY WORD into [bp-0x48] (Find12 consumes IT at
   0x2009 — not the scan status); rec = FarAlloc(0xa) with five field
   scans (fmts 0x268f/0x2694/0x2699/0x269e/0x26a3 → rec+2/+0/[bp-0x66]
   local/+6/+8); Find12(key) → OrdPut([bp-0x22], find) and the rec far
   ptr → OrdPut([bp-0x12], rec) (0x2009-0x204d); the tail's
   ListCopy/Apply lands **+0x54 ← the finds, +0x44 ← the record
   pointers** — the port had both destinations swapped (find → +0x44,
   base → +0x54) and passed the walked base where the record pointer
   belongs. `Sys::scan_row` now returns the parsed word + status and
   `Sys::scan_far` models the field scans.
4. **THE VALUE-PASS LAW** (OrdPut/KQ0BEB 0x0c4b): the decomp's
   `&local` OrdPut args are VALUE passes — the asm pushes the local's
   own dword (both halves of one slot), never an address pair.
5. **THE FD07BA fn28 LAW**: `mov ax, <DGROUP>; mov ds, ax; xor ax,ax;
   lcall seg1:0x4106 (alloca(0), discarded); mov ax, 2` — returns 2
   (the HE1629 ActorClass twin); ported as a real fn, the Sys seam
   deleted.
6. **THE KV174A fn25 CARRY-CELL LAW**: the [bp-0x40] shunt is
   alloca(0xbc) stack residue (`mov ax,0xbc; lcall seg1:0x4106` =
   alloca, 0x17d4) — never written by fn25; the port's 0 stays as the
   documented deterministic substitute.
7. **THE KM0280/LS0DB2/PV025C STRUCT LAWS**: KM0280's clone write map
   is +0/+2, +0x18/+0x1a, +0x42=1, the two lists, +0x64/+0x66 (the
   "VtArr34 +0x34 slot" was the vt-slot-0x34 METHOD call, not an
   offset); BuildCast's census word is the WORD at +0x17 (the port
   struct moved from +0x16 — fix #2); PV025C fn20/fn22 allocate
   **0x57** (`push 0x57` 0x0c2c/0x0d76, not the decomp's New(0x54)
   gloss) — `Buf54`→`Buf57` (fix #3; the +0x54/+0x56 fields are
   in-bounds).
8. **THE ACTR/ROLE LAWS** (editor-gui): the profile pane's role is the
   play's own `Char:` role id (hwh-hhi round-42 pin; demo.hhi rows
   byte-checked: Gus 9 student, Gary 7 rock star, Larry 11 slacker =
   the round-8 golden pin), falling back to the ACTR defaultRole word
   (words[7], round 43); `profile_role` stages the wired index now,
   not the "slacker" placeholder.
9. **THE RF PARTITION CENSUS** (cel_resolution): SCENES1/2/3 Im08 id
   sets are exactly 110-293/350-523/530-663 (76/72/52 rows); ACTR id
   runs 1-10/11-15/16-18/19-22 pin the ACTORS banding; ACTN ids are
   design×100+n with n from 1 (101..107/201..208/… maxima
   1006/1510/1809/2208) — the "arg n = 1-based index" law is the id
   formula itself.

### The census table

Verdicts: **DECODABLE-PENDING** = the in-tree bytes (HH16.exe/
MAIN16.DLL/svtts.dll/svtran.dll/RF-DB data) can decide it with the
proven tooling — enumerated for follow-up campaigns; **VM-CAPTURE** =
ground truth is SVTTS/SVTRAN runtime captures or golden sessions (the
bytes alone underdetermine) — parked with their lanes; **CARRIED** =
resolved/closed markers kept as documentation, doc-grade accepted by
design (hwh-hhi), dev-box empirical claims (voice_engines' `say`
checks), or human-gloss labels no byte decides.

| Verdict | rows |
|---|---|
| DECODABLE-PENDING | 0 |
| VM-CAPTURE | 211 |
| CARRIED | 67 |
| **total open** | **278** |

### DECODABLE-PENDING (0)

**CLOSED round 86** (MarkersE): the last 36 rows — 27 retired with
byte/data cites, 6 re-domiciled to VM-CAPTURE, 3 to CARRIED (the
round-86 ledger below). The DP census is empty; the sweep is complete.

### Round-83 ledger — 53 rows retired (MarkersB, byte-evidenced)

HH16.EXE + MAIN16.DLL NE fixup/DGROUP decode (`tmp/markersb_decode.py`),
import names via the in-tree Win3.1 export tables. 53 rows retired; 9
were port-vs-bytes BUGS fixed with test cites:

- forms.rs (31): the FPU-tween cluster (chains 3/4 = a + width/xs + k
  / b + height/ys + k; chain 2 = rect.top − obj.top; the fdiv-qword
  wire; 0xb19 = f32 0.5), the import set (USER.79 IntersectRect +
  USER.75 IsRectEmpty, KERNEL.84 _llseek ×3, USER.32/33/28
  GetWindowRect/GetClientRect/ClientToScreen, COMMDLG.20 PrintDlg,
  GDI.439 StretchDIBits, seg1:0x11dd FTOL), the Devmode field map
  (+6/+8/+0xa/+0xc + the 0xfffe store), the pair-guard strcmp law
  (seg1:0x153a), the transact helper arms (seg21:0x16cf/0x1745/0x1873),
  the MCI case table (cases 1/3 no-ops, 2/4 armed), the clip band
  (OpenClipboard's GetActiveWindow arg, the dx:ax return, USER.139
  EmptyClipboard, the seg1:0x156c far strcpy), the DdeNode (off,seg)
  word order, the 16-word StretchDIBits push encoding, the 0x0219
  continuation artifact, EngineNodeQuery = chk(4).
- command.rs (7): dtor4's arms (seg55:0x30b tally-free + vtable
  slot-0 delete, the ss:[0x10] entry dec, the {0x2380,0x2378} stamps),
  set10 = the 7-slot vtable slot-8 broadcast + cmd7(this, 0), ctor3
  New(0xb4) + the New+ctor continuation (seg29/47/54:0x25c, sizes
  0xea/0xaf), the 7-word o37 ABI (no far-return cell), the pair-cmp
  (dx:ax vs the (b,a) request), the prologue-scan offset verification.
- core.rs (7): the push-ss wire (0x10d0:0x0070-class), Pose26's full
  store set, the ds:0x5648 unlink (no index, no count store in the
  span), the DGROUP-zero cells, the +0x04..0x17 never-stored law, the
  unreachable 0:0x48 store.
- selector.rs (3): ORD12CELL rows 3/4 words = 3df/3e0/3e1 +
  3e2/3e3/3e4 (port rows FIXED), lit_2cac = 0xffffffff ×6 + 0, the
  header policy line.
- world.rs (5): the ctor3 sub-object ladder cite, the 0xb4 object
  end, thingHelper8's seg5:0x95b wire, the dtor4 cross-band note, the
  header policy line.

### Round-84 ledger — 25 rows retired/resolved (MarkersC, byte-evidenced)

HH16.EXE + MAIN16.DLL NE fixup/DGROUP decode (`tmp/marker_decode.py` +
`tmp/markersb_decode.py`), import names via the in-tree Win3.1 export
tables. 25 DECODABLE-PENDING rows closed: 24 retired with byte cites,
1 moved to CARRIED (the 0x14b6 splice read — intent not byte-decidable).
FOUR port-vs-bytes BUGS fixed with test cites (the decomp's alloc-size
glosses were the +0x00 vt-table words the bodies store):

- roll.rs (15): THE SIZE LAWS — PU fn3 allocs 0x19 (0x0274 `push 0x19`;
  the 0x416 gloss = the +0x00 vt word @0x02a1, +2 twin loader-patched
  to ord52:0x040e), PV fn3 allocs 0x1b (the 0x9af gloss = the vt word;
  twin → ord53:0x09a7), PV fn20 allocs 0x57 (the MarkersA
  `actor::SZ_BUF57` law re-decoded here; the 0x54 gloss read the +0x54
  FIELD offset), PU fn19 allocs 0x2b (the 0x1187 gloss = the vt word;
  twin → ord52:0x117f). THE VT-STAMP LAW — ord52:0x0c94/0x0c84/0x0c74/
  0x117f and ord53:0x09a7/0x0947/0x08d7/0x1cbb/0x1676 are NEVER
  far-called (span-4 fixup census: zero hits); the decomp's
  `Ord52Vt*`/`Ord53Vt*`/`Ord53Relay` "calls" are inline imm stores
  (fn20/fn21's `Ord53Relay x2` = the 0x167e/0x16da raw words with 0x1676
  twin patches @0x0c60/0x0c6e/0x0cdb/0x0ce9/0x14a2/0x14b0) — nine
  phantom `RollSys` imports removed with their mock impls. fn19's REAL
  stream byte-pinned: the cs-near call INTO fn3 itself @0x0f85 (the
  5-arg ABI), concat34 = seg34:0x0e42 @0x0fa6 on the p+0x19 tail member,
  Ord52Set's WORD arg @0x0fbc, xfer34 = seg34:0x10a6 @0x0fde, the +0x29
  switch gating Ord52Chk @0x1016 / cmp34 @0x103b. THE SHARED-CALLEE LAW
  — cmp34 = ONE extern seg34:0x0f3c (21 seg53 + 14 seg52 span-4 sites;
  PU fn19 / PU fn20 / PV fn21 all pass mode 2); ord34_mid 0x11fd and
  fn38's "0x1790 twin" are DISTINCT single-caller externs. THE CTOR
  ARTIFACT — the callee HONORS a nonnull p (cmp [bp+6]/jne 0x0272:
  in-place init of the caller's object), re-Nets only on the null arm;
  fn3's five-arg ABI + the CONDITIONAL Ord51Clear ([+0xc] != 0 → the
  far result → +0x10, else +0x10 = 3). PV fn30/fn31/fn32 = THREE
  New(1)-ctor sibling wrappers (cs-near helpers 0x0cff/0x0d1c/0x0cff;
  the "7-arg compose" and the 0x24..0x3a band were the callers' frames);
  fn24 THE GET = the single far forward seg34:0x043f(this+0x72,
  *(arg2+8..0xc)) — PORT FIX (the 0 sentinel and the "[0x0ccf,0x0d00)
  table run" were mis-reads: that range is the next TU's code, not
  data); the engine's REAL law (New(0xaf), six seg12:0x1c58 string
  members at +0x18..+0x63 stride 0xf, the five `[0x4f0c]`+0x34 msgsends
  with the 0x3be-0x3c2 tags + the +0xe terminator clears, the 0x38-B
  message struct through two `[0x4f0c]`+0x138 calls, the `0f 84 1a 03`
  anchor @0x0290 verbatim). The RTL8 header maps CONFIRMED by the fixup
  census: fn32's TEN ord1:0x14db calls @0x153a-0x186b with the fn25/fn28
  addresses as imm patches @0x1522/0x1525 (+0x1752); fn48's FIVE
  @0x2895-0x299a; fn0's registration record FULLY DECODED (the
  seg1:0x0113 call → +0xe, +0xc = the fn48 unwind loader-patch, +0x1a/
  +0x1c = ss:[0x10]/[0x12], the ss:[0x14] CHAIN PUSH — not a walk).
- roster.rs (10): the fmt literal `<< %hd %s %s >>` byte-read INLINE at
  ds:0x1e42 in MAIN16's DGROUP seg 57 (dumped 0x1e40..: `" \0"`, the
  grammar, `"%hd %s %s"`; consumed by the seg1:0x2bdf fmt call at
  ED1814 0x1883 — the "DGROUP ord 8 (0x1040)" guess named the wrong
  band); the polymorphic-twin law CLOSED — the vt tables fully named:
  slot +0 = the class-descriptor far pointer (0x1fc1 → seg7:0x1f7b with
  the `AttrListEl *` name bytes at 0x1f6c; the LIST twin 0x1fcd →
  0x1fd9) and slot +8 = the FUNCTION entry (0x1fc9 → seg7:0x7b7, the
  record free; the LIST twin 0x1fd5 → seg7:0xd0) — the port's direct
  dispatch of the release vcalls IS the byte law; CastList +0x04..0x14 =
  the base-0x17 sub-object (CastNew calls the ctor seg19:0x1518 on p at
  0x028e before stamping the derived vt pair {0x1990 raw, 0x1988
  patched}; the base inits the p+4 string member via seg34:0x0e42,
  +0x14 = 0, +0x15 = 0xffff → overwritten 0); RowRec +4 LENGTH/+8 START
  byte-pinned (CastDump's dword pushes @0x09cb/0x09d3, start+len−1
  composed @0x09db-0x09e0; +0x00 unobserved in-band — placeholder
  stands); ThingRefObj ADOPTS (the ctor seg26:0x025c reads the source
  lists' [+8..+0xc] far pointers and inits +0x16/+0x26 from them via
  seg34:0x10a6 — pointer adoption, not a char copy); the space-skip =
  the DWORD count−1 (`dec eax` wraps to 0xffffffff on empty) through
  the list's vtable slot +4, the fetch landing BEFORE the buffer;
  CastCellGet's `ja` polarity byte-verbatim (@0x1ac8 `77 0c` → the
  seg29:0x1a6d assert @0x1acf — the assert fires IN-RANGE); the 0x14b6
  splice read re-verified byte-verbatim → moved to CARRIED.

`tests/roll.rs` 16 + `tests/roster.rs` 35 green (the ctor20/loader/
get24/vt gates re-pinned to the byte streams).

### Round-85 ledger — 13 rows resolved (MarkersD, byte-evidenced)

Selector bands + the RF/loader pass + the census-label audit
(`tmp/markersd_decode.py`: NE entry tables, fixup scans, seg disasm with
import resolution). 13 rows resolved; 1 port-vs-bytes BUG fixed with a
test cite; 4 stale census labels fixed in place:

- selector.rs (4 retired): SZ_43REC's ctor IS in-tree — seg35:0x280
  (KM0280 fn3 `SceneNew`, the 0x68 selection-scene class): the null arm
  news EXACTLY 0x68 (`FarAlloc(0x68)` seg1:0x402a at 0x2a4; the
  KO0850 0x868 / KX1B5B 0x1b81 twins), zero-fills 0x12 words, stamps
  {0x21fa,sel}/{0x225a,sel} at +0/+2/+0x18/+0x1a, ListNews +0x44/+0x54;
  cb 0x68 pinned, +0x64/+0x66 tail words inside it. OrdFind42's "frame
  word" fear void: ALL 15 sites (seg40 0xc8e, seg43 0x3fa/0x490/0x522/
  0x5b4/0x632/0x746/0x85e, seg45 0x82c, seg47 0xaaf/0xbd4/0x10ba/
  0x16cf/0x1ad1/0x1cd3) push exactly (realptr, 0L) 8 bytes + `add
  sp,8`; the callee (ord42:0x1db5) reads [bp+0xa] as an OPTIONAL OUT
  pair (0x1e3e cmp, 0x1e48 store) and derefs `a` unconditionally
  (0x1de7). BUG FIXED: fn8/fn9's renders passed (FarPtr::NULL, h) —
  the bytes pass (h, FarPtr::NULL); renders + the tests/selector.rs
  pin corrected with the cite. Grow52's callee-pops note disproven:
  fn48's grow site 0x197a pushes exactly the far `this` (add sp,4),
  fn52 reads only [bp+6]/[bp+8], plain `retf`; fn51 agrees.
- hwh-assets (7 retired, 2 moved): the RF loader (MAIN16 10f0:0x4c1)
  marshals ids only — `imul ax,si,0xa` at 0x4f2/0x504 — it reads NO
  SCNE words (jungle-30 inert to loading; origin gloss carried), so
  field2/tail[3] have no decoded consumer → moved to VM-CAPTURE with
  their RF-DB data laws recorded (field2 5..16 per-file clusters;
  tail[1]=306 in 51/52 rows, tail[0]=17 in 44/52, MAIN#9 all 0). The
  spot axis law is DATA-proven: (w0,w1,w2,w3) = (left,top,right,
  bottom) — spot 1/4 = the left/right x-halves over full y, spot 3/5 =
  the top/bottom y-bands over full x. MAIN "nowhere"'s ambience 5 is a
  DANGLING id: MAIN.RF carries no snd resources at all, SCENES snd ids
  start at 1510 — the row is silent by the RF-DB census. The SVSet*
  params decode: HH16 binds SVTTS's SVSet* exports dynamically (seg43
  name table with stdcall sizes → seg39 cells 0x8de0..0x8e00; the
  apply fn seg39:0x61d wires obj+0x10→SetRate, +0x14→SetPitch, +0x1c→
  SetF0Perturb, +0x1e→SetF0Range, +0x20→SetAVBias, +0x22→
  SetVowelFactor, +0x26→SetPersonality, +0x28→SetVoicingMode, +0x2c→
  SetF0Style); the six VOX words map by range onto six of those nine
  fields (w1 rate %, w3 pitch, w4 F0Range, w2 AVBias signed, w0
  F0Perturb, w5 vowel factor — order range-corroborated, not
  byte-pinned; the copy rides the dynamic dispatch).
- hwh-play.rs (1, moved to CARRIED): the timeline string now cites the
  open lanes (paras.rs/captions.rs) instead of carrying its own
  [VERIFY]; the row was a cross-reference, not an independent law.
- Label audit (part b): every MODULE.N dot-form gloss in SRC2-PORT.md
  + the crates resolves correctly against tmp/import_names.py's
  in-tree Win3.1 tables (26 distinct (module, ord), zero mismatches).
  The colon-form sweep found 4 stale pre-round-73 coverage-table
  labels, fixed in place: "DDEML:80 lcall @0x1621" → seg21:0x1873
  INTERNAL vtable-slot +0x50 thunk (fixup @0x1622); the Ord8ClipOpen
  row's "KERNEL:60 → :137 → :142 → :138 → :139" → USER.60/.137/.142/
  .138/.139 (GetActiveWindow/OpenClipboard/GetClipboardData/
  CloseClipboard/EmptyClipboard); the Ord8GdiAlloc row's "GDI:15/
  GDI:18/:19" → KERNEL.15 GlobalAlloc / KERNEL.18/.19 GlobalLock/
  GlobalUnlock + the "KERNEL 60/137/139/141/138 clipboard tail" →
  USER.*; the Ord8Counted row's "BEGIN-PAINT/SET-COUNT/END-PAINT
  SANDWICH" headline → seg17:0x0619 INTERNAL + seg1:0x480f CRT copy
  (cx = the copy word count). The remaining colon-form occurrences are
  marked-retired historical quotes (verified accurate as history).

### Round-86 ledger — the DP census closes: 36 rows resolved (MarkersE, byte-evidenced)

The final DECODABLE-PENDING sweep: 27 retired with byte/data cites,
6 re-domiciled to VM-CAPTURE, 3 to CARRIED. Three port-vs-bytes BUGS
fixed (the roll size-gloss cluster proved the decomp invents sizes; a
stale test render rode one find):

- **THE ROLL SIZE-GLOSS CLUSTER (flagged round 84, now decoded)**: the
  ctor prologue `push` is the SIZE LAW for every class — fn9 allocs
  **0x1d** (0x0692; the "New 0xc9c" gloss = the +0x00 vt word @0x06c9,
  twin fixup 0x06c7 → ord52:0x0c94), fn12 **0x21** (0x078a; 0xc8c =
  the vt word @0x07ba, twin → 0x0c84), fn15 **0x31** (0x0a5b; 0xc7c =
  the vt word @0x0aab, twin → 0x0c74), PV fn15 **0x4b** (0x0764; 0x8df
  = the vt word @0x07a2, twin → ord53:0x08d7), QUARTET **0x19/0x19/
  0x25/0x19** (0x1404/0x14ff/0x15f2/0x190a; the glosses 0x1a1d/0x1a0d/
  0x19ed = the +0x00 vt words @0x1440/0x153b/0x1946 and fn33's gloss
  0x19f5 = the +2 TWIN fixup target — the stored word is **0x19fd**
  @0x1629, twin → 0x19f5). THE WORD = TWIN+8 LAW holds for all eight.
  `roll.rs` consts renamed to the truth (`SZ_C9C`=0x1d, `SZ_C8C`=0x21,
  `SZ_C7C`=0x31, `SZ_8DF`=0x4b, `QUARTET`=[0x19,0x19,0x25,0x19] +
  the new `QUARTET_VT`); **BUG 1**: `ord52_build15` allocated
  `new1(0xc7c)` — re-rendered to the byte stream (new1(0x31), the
  guarded Ord24Node(list,0L) ctor-arg fetch @0x0a85, the in-place
  shared-ctor call @0x0a9b, Init18(p+0x1d) @0x0aba, the Ord24Node(list,si)
  loop @0x0ad8 → Ord5Set(n, p+0x1d) @0x0af6, the [p+0x2d] gate @0x0b14/
  0x0b3d) and the test re-pinned; **BUG 2**: `ord53_cell36` passed
  `ord42_put(this_)` — the bytes pass the [0x4f50] WORLD PAIR
  ([bp+6] is never read in the body) and the call sites were 14-42 B
  off (trio 0x1a47, concat34 0x1a59, ord42_put 0x1a7e, xfer34
  0x1ab2/0x1ae8) — render + trait docs + test corrected; the flagged
  concat34/xfer34 trait cites fixed from the fixup census (PU fn19
  0x0fa7, PV fn15 0x07b5, fn23 0x0eec/0x0f5d, fn27 0x14c6).
- **THE ROWREC WRITER BAND FOUND (the round-84 open thread)**: the
  0xc-record class ctor fn [0x17ce,0x183e) stamps +0x00 = **0x1984**
  (@0x1811, twin fixup 0x180f → seg32:0x197c — the word = twin+8 law
  again), stores +4/+8 from args @0x181d/0x1829, self-allocs New(0xc)
  @0x17e6; the builder fn [0x0d7b,0x126d) near-calls it @0x0df2 (args
  (rec, flags23−0x80, 0x80)) and @0x1018 (the split path), inserting
  via Ord5Set(rec, p+0x27) @0x0e22 with in-place +4/+8 boundary
  adjustments @0x0f7b/0x0f8b/0x0fce/0x0fe0. `RowRec::word0` pinned to
  0x1984 (doc + test cite). **BUG 3** rode the same decode: fn36's
  "this_" arg was rendered into ord42_put (covered above).
- **gridclass (10 rows retired)**: the [VERIFY-decode] set closed —
  0x02f7 (close_tail's tail is `pop ds; pop bp; dec bp; retf`, ax
  untouched = the callee's return), 0x0872 (the P add is `add ax,
  [bp-0xc]` — plain word add, dx segment passed through, no carry),
  0x2127 (the idx idiv is SIGNED — `cdq; idiv ebx` @0x2122), 0x2134
  (the AHSHIFT carry form byte-exact: adc ax,0 + shl ax,cl(cl=0xffff)
  + add ax,[bp+0xc]), 0x2266 (the outer shift is the PLAIN `add ax,0xe`
  — no carry form), 0x2693 (a byte scan of fn [0x24c7,0x26a0) finds NO
  [bp-4] store — the epilogue reads the never-written slot), 0x28b7
  (the pool-append count byte = `cmp byte es:[bx],0` on the SOURCE
  data; bare retf, caller-cleans; the vt row cell 0x0aa9+0xd8 =
  DI0000 0x0b81 fixups to 0x28a2) — and the two header [INFERENCE]
  rows retired (the dispatch path is byte-resolved:
  `les bx,[this]; les bx,es:[bx]; lcall es:[bx+0x3c]` verbatim at
  0x02dc-0x02e2; import names resolve via tmp/import_names.py).
- **script_exec (5 rows retired)**: the four DGROUP literals read
  plain ASCII in the file — 0x2944 "Play", 0x2949 "Play" (the twin),
  0x294e "Silence", 0x2956 "\\" — every site a RAW imm (@0x026e/
  0x0387/0x050b/0x065c), no fixup touches the string bytes. THE
  HELP6 MYTH VOID: the Script ctor's far call seg7:0x025c is the
  0x16-class BASE ctor — it writes +2/+4/+6/+8=0x32 and **+0x0a=1,
  +0x0c=2, +0x0e=0xffff, +0x10=1, +0x12 dword=0** (0x05d0-0x0601)
  before the derived over-stamp; the old "+0x0a..+0x11 written only
  by the external Help6 slot" claim is void. The Z1 local's ctor cell
  @0x05cc = Concat34(0, ss:&local) (lcall fixup @0x05d5 → seg34:0x0e42)
  — the local IS a seg34 concat-string object.
- **textlist (6 rows retired + 1 render fix)**: Move1 seg1:0x0f26
  decoded — `repne scasb` + `not cx` + `rep movsb` = the NUL-inclusive
  len+1 copy (both law rows retired). The disp_id 36-B cs-jump table
  [0x07eb,0x080f) enumerated: 18 words = 06f5 074b 0720 07d4×8 0780
  074b 074b 07d4 07d4 07aa — five distinct targets + 0x07d4 ×10 (the
  shared default). The TextPane "0xbc-byte layout" gloss VOID — zero
  `push 0xbc`/`mov ax,0xbc` sites in either binary; band fns 0-2 carry
  no es:[bx] stores. **BUG 3**: clip_paste block 2's Extract34 start
  arg is **r+1** (`mov eax,[bp-0x90]; inc eax` @0x17bf-0x17c7 —
  [bp-0x90] IS r, snapshotted to [bp-0x8c] @0x162f; r2 lives at
  [bp-0x94] and is never read) — the header prose ("q+1") was
  byte-true, the body render ("r2+1") the mis-read; the render fixed
  (unreachable as modeled, pinned by test).
- **thing_vm (1 retired, 3 → VM-CAPTURE)**: the SetCel +250 mirror
  arm's flag setter `1178:05bf` DECODED (stamps +0xf word/+0x11 byte/
  +0x12 byte/+0x13 dword/+0x17=0 @0x05d0-0x0601); the Wait +0x32
  writers, PostDraw inner semantics (both readout-000 capture cites)
  and the VectorCall table (ds:0x55ec beyond the DGROUP image — no
  static table) moved to VM-CAPTURE.
- **overlay (1 retired, 3 → VM-CAPTURE)**: the header policy line
  retires with the boundary fact (the [0x4f0c] APIV cell is ZERO at
  build — the font-factory surface is runtime-linked); the felt
  arming, the template field semantics and the postlude gloss move to
  VM-CAPTURE on that surface.
- **tests (4 retired, 1 stale-census note, 3 → CARRIED)**: core 544 —
  the "dead store" was live: `mov [bp-4],[bp-6], dx/ax` @seg27
  0x089f-0x08a2 stores New's return and the merge @0x08cf-0x08d2
  reads it into menu_assign9 (the decomp's "dead store" gloss void);
  forms 529 (the node-shape [INFERENCE] — the overlap is byte-cited
  in the same comment); textlist_models 348 (the Move1 law); tests/
  roll.rs 507 — STALE CENSUS ROW (the in-tree [VERIFY] was already
  retired by round 84's "the frameless retf carries the prior root"
  byte law; the census anchor drifted — no in-tree edit needed).
  CARRIED: the per-actor walk speed, the mouth golden gap, the ACTN
  arg-n capture law.

Census: DECODABLE-PENDING table −36 rows (27 retired + 6 → VM-CAPTURE +
3 → CARRIED); verdict cells re-counted from row truth with a counter:
**0 DP / 211 VM / 67 CARRIED / 278 total** (205+6 VM, 64+3 CARRIED,
305−27 retired).

### VM-CAPTURE (211)

| site | marker text (trimmed) |
|---|---|
| `hwh-assets/src/scene.rs:9` | //! u16 field2 — no decoded consumer (the RF loader reads NO SCNE words; moved from DECODABLE-PENDING, round 85) |
| `hwh-assets/src/scene.rs:24` | //! u16 tail[3] — per-scene geometry triple, no decoded consumer (moved, round 85) |
| `hwh-app/examples/intro.rs:19` | //! 9.33 s); the splash dwell stays 2.4 s [VERIFY]. Rendered one frame |
| `hwh-app/examples/intro.rs:49` | const SPLASH_TICKS: u32 = 72; // 2.4 s dwell [VERIFY — unpinned] |
| `hwh-editor-gui/examples/editor_ab.rs:175` | // ([VERIFY] the w12 role word is unpinned). |
| `hwh-editor-gui/examples/editor_ab.rs:296` | profile_role: 10, // slacker — [VERIFY] the ACTR role word (w12) |
| `hwh-editor/src/doc.rs:826` | /// semantics [VERIFY] — replayed, never recomputed), the Chunk body |
| `hwh-editor/src/doc.rs:943` | /// field's observed magnitude on the corpus band; semantics [VERIFY]), |
| `hwh-editor/src/doc.rs:1021` | // keeps no pinned corpus law ([VERIFY] band 205..240) — the fresh |
| `hwh-host/src/bin/hwh-host-check.rs:6` | //! [VERIFY] stage origin + the staged actor at the op-18 stage coordinates |
| `hwh-host/src/chrome.rs:154` | /// observable is that the store happens, not its data [VERIFY: |
| `hwh-host/src/chrome.rs:778` | /// data [VERIFY: compiler-owned slot]). |
| `hwh-host/src/compositor.rs:132` | /// idle/paused state showing 931 is [VERIFY] — no captured corpus frame |
| `hwh-host/src/compositor.rs:186` | /// §4.4 — [VERIFY] per that readout: no counter-example in the capture); |
| `hwh-host/src/compositor.rs:268` | // (931) has no port entry path yet (no pause UI — [VERIFY]). |
| `hwh-host/src/editor_ui.rs:24` | // Deviations are marked [INFERENCE] at each constant (the tiled window |
| `hwh-host/src/editor_ui.rs:115` | /// strip's 262 row) when the interaction layer asks [INFERENCE: the |
| `hwh-host/src/editor_ui.rs:727` | /// background between panels; [INFERENCE] phase — the gaps are 3..13 px). |
| `hwh-host/src/editor_ui.rs:781` | // as deterministic speckle (xorshift) over a 64×64 tile — [INFERENCE] |
| `hwh-host/src/editor_ui.rs:1344` | /// ([INFERENCE]: the placeholder region under the measured white boxes |
| `hwh-host/src/framebuffer.rs:5` | // 316,84,957,539 = 641×455 — readout 003 §2.7 NOT-grounded #6, so [VERIFY]- |
| `hwh-host/src/framebuffer.rs:27` | /// law: [VERIFY] — 640 from the golden resampler chain |
| `hwh-host/src/lib.rs:14` | // Stage-plane geometry 640×455 and the stage→window offset are [VERIFY]- |
| `hwh-host/src/placement.rs:72` | /// scene id → DB row) conversion stays [VERIFY] demo-scoped: the |
| `hwh-host/src/placement.rs:151` | /// records vs op-18's six (z/pose/mood default 0, [VERIFY] — corpus |
| `hwh-host/src/placement.rs:154` | /// with B=0); [VERIFY] its semantics (stored at token+0x46 as a byte). |
| `hwh-host/tests/compositor.rs:3` | //! under the actors at the [VERIFY] stage origin, invisible layers are |
| `hwh-host/tests/placement.rs:3` | //! (negatives = offstage, legal), and the [VERIFY]-grade scene→cel / |
| `hwh-host/tests/placement.rs:124` | // [VERIFY] law (see placement.rs header): (sceneId + 24) × 10, pinned on |
| `hwh-logic/src/captions.rs:6` | // — [VERIFY], an open law; per-para uniform or derived paging must never |
| `hwh-logic/src/captions.rs:82` | // [VERIFY] frame transcription of the 4 pages, paging law stays |
| `hwh-logic/src/captions.rs:125` | // Paging is [VERIFY] (the same open law as the module header): the real |
| `hwh-logic/src/captions.rs:146` | /// visible [VERIFY] follow-up, not part of the swap. |
| `hwh-logic/src/captions.rs:165` | // font.bin's carved advances stay [VERIFY]-only (glyph_atlas header), |
| `hwh-logic/src/captions.rs:215` | /// half-open; [VERIFY] the uniform-window fallback, audio-driven in the |
| `hwh-logic/src/dispatch.rs:10` | // clears the stage). Backdrop cel = scene_backdrop_cel ([VERIFY] |
| `hwh-logic/src/dispatch.rs:28` | // 2 mood `charId moodId` [VERIFY doc grade]; also CLEARS the action. |
| `hwh-logic/src/dispatch.rs:32` | // (arg always 1 in corpus; semantics [VERIFY]). |
| `hwh-logic/src/dispatch.rs:34` | // flagged [VERIFY]: the real engine applies at the para's speech |
| `hwh-logic/src/dispatch.rs:38` | // 9 title card → event. 17 word replacement → event [VERIFY]. |
| `hwh-logic/src/dispatch.rs:209` | // [VERIFY] arg mapping (1-based ascending-id list vs the ACTR |
| `hwh-logic/src/dispatch.rs:245` | // result record +8 = mood; arg naming [VERIFY] (HHI_FORMAT.md). |
| `hwh-logic/src/dispatch.rs:283` | // for v1 [VERIFY beyond the Matt row]. The reset is why the |
| `hwh-logic/src/dispatch.rs:357` | // metrically identical in this corpus ([VERIFY] beyond {2,4}); |
| `hwh-logic/src/dispatch.rs:456` | // fallback, [VERIFY] audio-driven law, captions.rs). WAVE-2: this arm |
| `hwh-logic/src/dispatch.rs:1043` | // speech and action concurrently, scout [VERIFY] kept), every |
| `hwh-logic/src/mouth.rs:44` | // callback payload format never shipped with the absent DLL, [VERIFY- |
| `hwh-logic/src/mouth.rs:75` | // ticks — the misses are exactly the audio-viseme gap [VERIFY] #1, which |
| `hwh-logic/src/paras.rs:25` | // [VERIFY] the paging law (when a para wraps, which words per page) is |
| `hwh-logic/src/paras.rs:29` | // [VERIFY] op-5 channel semantics (readout 003 §2.7 NOT-grounded #4): |
| `hwh-logic/src/state.rs:19` | // op 1 `slot pose`; op 2 `charId moodId` [VERIFY]; op 4 `slot facing`. |
| `hwh-logic/src/state.rs:56` | // Scene/backdrop: `scene_backdrop_cel` (hwh-host::placement, [VERIFY] |
| `hwh-logic/src/state.rs:66` | /// sweep) — [INFERENCE] engine-side init from actor `thing+0x2b`, default |
| `hwh-logic/src/state.rs:68` | /// N=15. [VERIFY] a per-actor speed override in the corpus. |
| `hwh-logic/src/state.rs:533` | /// (ticket 001 — the absent-LUT state; [VERIFY] paging law stays open). |
| `hwh-logic/src/timeline.rs:55` | // settle 50 (the ONE fitted constant, [VERIFY]; readout 000 §3 |
| `hwh-logic/src/timeline.rs:74` | // residual 4 — [VERIFY]). |
| `hwh-logic/src/timeline.rs:105` | // "indistinguishable from the measured band blank; [VERIFY]", durations |
| `hwh-logic/src/timeline.rs:146` | /// golden title2 3180 → op18-20 3240 EXACT). [VERIFY] — one anchor. |
| `hwh-logic/src/timeline.rs:180` | /// residual 1: "indistinguishable from 45+grid"; ticket pins 50). [VERIFY] |
| `hwh-logic/src/timeline.rs:187` | /// 000 §3 residual 4); +15 is the demo-pinned end. [VERIFY]. |
| `hwh-logic/src/timeline.rs:194` | /// 5 = 505 — inside); Dr X's ≈4005 in [3930,4200). [VERIFY] the exact rate. |
| `hwh-logic/src/timeline.rs:224` | /// op 9 — title card [VERIFY] (`<< 9 style \rTitle\0 alignment >>`). |
| `hwh-logic/src/timeline.rs:241` | /// op 17 — word replacement [VERIFY] (`<< 17 surface\0 replacement\0 >>`). |
| `hwh-logic/src/timeline.rs:258` | /// list, ascending-id order [VERIFY — readout §7 #1]). The event |
| `hwh-logic/tests/actor_realization.rs:946` | // divergence is the viseme-stream gap [VERIFY] #1 (never fit). |
| `hwh-logic/tests/actor_realization.rs:959` | // viseme-stream gap [VERIFY] #1, never fit). Base = the in-window |
| `hwh-logic/tests/actor_realization.rs:969` | // divergences are the viseme-stream gap [VERIFY] #1, never fit. |
| `hwh-logic/tests/actor_realization.rs:981` | // 2835 partial-22 — the s5 divergence is [VERIFY] #1). The 2865 end |
| `hwh-logic/tests/captions.rs:498` | /// The paging law itself ([VERIFY]-flagged uniform fallback — captions.rs): |
| `hwh-logic/tests/timeline.rs:54` | assert_eq!(BEAT_SETTLE_TICKS, 50, "the beat settle (one fitted constant [VERIFY])"); |
| `hwh-logic/tests/timeline.rs:55` | assert_eq!(OPENING_SPEECH_EPSILON, 15, "the play-open epsilon (residual 4 [VERIFY])"); |
| `hwh-logic/tests/timeline.rs:56` | assert_eq!(ACTION_WORD_TICKS, 5, "the op-1 inline fire rate [VERIFY]"); |
| `hwh-logic/tests/timeline.rs:222` | /// 5, span). The v0 R6' shape kept (readout 000 §3.3 [VERIFY] rate). |
| `hwh-tts/src/lib.rs:31` | //! [VERIFY] (decomp-side, not re-derivable from these binaries): the exact |
| `hwh-tts/src/surface.rs:32` | /// Binary name, behavior inferred from the name/domain — [VERIFY]. |
| `hwh-tts/src/surface.rs:105` | "voice gender switch — present in both SV builds, NOT resolved by HH16's 17-name table; personality table word[2..]… |
| `hwh-tts/src/surface.rs:141` | "the engine's timer tick (16 B args = window handle + timer params?) — the async clock behind SVSyncMessages delive… |
| `hwh-tts/src/surface.rs:143` | "time-warp by handle (rate change mid-utterance?) — name is the only evidence, unused by HH16 [VERIFY]"), |
| `hwh-tts/src/surface.rs:145` | "the module's eponymous export — a monolithic one-call synthesize-and-play (the SDK's simplest entry); unused by HH… |
| `hwh-tts/src/surface.rs:162` | "text → phoneme stream; the 17th game string resolves from SVTRAN, not SVTTS — exactly the 'multiple module/functio… |
| `hwh-tts/src/sv/contour.rs:25` | //! the advance is a no-op here and d4/d8 start at zero ([VERIFY-sentence- |
| `hwh-tts/src/sv/contour.rs:133` | /// plain-text inert in the captures ([VERIFY-t2-class-word] — the gate |
| `hwh-tts/src/sv/contour.rs:558` | // it on a visited slot — [VERIFY-stagec-darkening] for a capture). |
| `hwh-tts/src/sv/contour.rs:960` | // [VERIFY-fill-arm-register-base] [VERIFY-run-fill-inner3+]: the |
| `hwh-tts/src/sv/contour.rs:1248` | // and the engine's own heap-past-the-block pass ([VERIFY-single-word- |
| `hwh-tts/src/sv/contour.rs:1283` | // THE HEAP-WALK PRE-SCAN (no segment left — [VERIFY-single-word- |
| `hwh-tts/src/sv/contour.rs:1401` | // ([VERIFY-sentence-row-feature-table]) and the walk-A 0x80 |
| `hwh-tts/src/sv/contour.rs:1423` | // [VERIFY-single-word-heap-pass2], run 20261104-1314 readout §5): |
| `hwh-tts/src/sv/contour.rs:1429` | // word — [VERIFY-single-word-heap-pass2]); the hello capture at |
| `hwh-tts/src/sv/ctl.rs:13` | //! [VERIFY-2ee-consumer]). |
| `hwh-tts/src/sv/ctl.rs:60` | //! # What rides as [VERIFY] |
| `hwh-tts/src/sv/ctl.rs:102` | /// [+0x0c..0x0d] unwritten in the decoded writer ([VERIFY-event-unwritten-bytes]). |
| `hwh-tts/src/sv/ctl.rs:511` | /// **index 5**: the 5-slot playhead lead-trim ([VERIFY-playhead-lead-trim] |
| `hwh-tts/src/sv/dsp.rs:217` | /// gains); the per-source table selection is [VERIFY-excitation-source]. |
| `hwh-tts/src/sv/eng_data.rs:555` | /// [VERIFY-class-word-source — the writer is outside the decoded .text |
| `hwh-tts/src/sv/eng_data.rs:567` | /// table's own words ([VERIFY-class-word-table] — three rows pinned). |
| `hwh-tts/src/sv/engine.rs:47` | /// is golden-side data and is NOT re-derived here ([VERIFY]; L5 voice.rs |
| `hwh-tts/src/sv/engine.rs:103` | /// .text+0x6790), 6 bytes of which are unread slack [VERIFY-calloc-vs-stride]. |
| `hwh-tts/src/sv/engine.rs:496` | // golden-side mapping ([VERIFY], followup ticket). |
| `hwh-tts/src/sv/engine.rs:619` | // bit 27 = the voiced family — [VERIFY-voiced-bit- |
| `hwh-tts/src/sv/engine.rs:1002` | // [VERIFY-pitch-word-scale] so the voiced energy is pulse-y; the |
| `hwh-tts/src/sv/engine.rs:1234` | // [VERIFY-style4-tokens]) — NOT a level bug. The floor follows |
| `hwh-tts/src/sv/engine_tables.rs:52` | /// `+0x12` lo (word), `+0x14` hi (word), `+0x16` two tail u16 [VERIFY-tail]. |
| `hwh-tts/src/sv/engine_tables.rs:61` | /// mapping [VERIFY-t4-param-order] (F1/F2/F3 proven by magnitude). |
| `hwh-tts/src/sv/engine_tables.rs:258` | /// [VERIFY-excitation-source]). |
| `hwh-tts/src/sv/engine_tables.rs:279` | /// [VERIFY-out-of-range-codes] law maps overruns onto the last record). |
| `hwh-tts/src/sv/fn08.rs:11` | //! the pipeline [VERIFY-writer-outside-fn08]), stores the base at |
| `hwh-tts/src/sv/fn08.rs:13` | //! terminal pad record (closing the L9 [VERIFY-pad-code]). |
| `hwh-tts/src/sv/fn08.rs:20` | //! [VERIFY-playhead-lead-trim]. |
| `hwh-tts/src/sv/fn08.rs:339` | /// esp+0x2c stack persistence [VERIFY-voiced-esp2c]: the voiced paths |
| `hwh-tts/src/sv/fn08.rs:347` | /// stack ([VERIFY-voiced-cls5-stack]); the port stores the finals. |
| `hwh-tts/src/sv/fn08.rs:512` | /// `emphasis` = byte[WORK+0x55]&2 [VERIFY-emphasis-flag — default off]; |
| `hwh-tts/src/sv/fn08.rs:1427` | // !R-1.flags bit 31 [VERIFY-rm1flags-f0] |
| `hwh-tts/src/sv/fn08.rs:1683` | // sibilant-cursor-tail bit-18 family [VERIFY-sibilant-cursor- |
| `hwh-tts/src/sv/fn08.rs:1685` | // token dispatcher and rides [VERIFY-reader-token-streams]). |
| `hwh-tts/src/sv/fn08.rs:1865` | /// inside the 0x1c249a50 amplitude head — the [VERIFY-ak-blend] tail, |
| `hwh-tts/src/sv/fn08.rs:1898` | /// [VERIFY-burst-default-stale-stack] |
| `hwh-tts/src/sv/fn08.rs:1923` | /// the fn+0x04 body remainder [VERIFY-block-targets]). |
| `hwh-tts/src/sv/fn08.rs:1986` | // the resets (writes nothing). [VERIFY-burst-default-stale-stack] |
| `hwh-tts/src/sv/fn08.rs:2233` | // slot; [VERIFY-voiced-cls5-stack]: the engine's first frame of a |
| `hwh-tts/src/sv/fn08.rs:2860` | // token streams the port does not build yet [VERIFY-style4-tokens]). |
| `hwh-tts/src/sv/fn08.rs:2880` | // handler is a bare `ret`) never runs — [VERIFY-style4-tokens] |
| `hwh-tts/src/sv/fn08.rs:2984` | // port builds no token streams yet [VERIFY-reader-token-streams] |
| `hwh-tts/src/sv/frames.rs:35` | //! complete; the STREAM CONSTRUCTION is the next decode ([VERIFY-streams]). |
| `hwh-tts/src/sv/frames.rs:69` | /// percent 100). Cross-call persistence [VERIFY-vm-ctx-lifetime]. |
| `hwh-tts/src/sv/frames.rs:212` | /// treats them as feature 0. [VERIFY-out-of-range-codes] |
| `hwh-tts/src/sv/frames.rs:271` | /// pinned: [VERIFY-class-table-26B-remaining-fields]. |
| `hwh-tts/src/sv/frames.rs:517` | /// fn+0x04 body's remaining decode ([VERIFY-block-targets]) and ride as the |
| `hwh-tts/src/sv/frames.rs:535` | /// words — order [VERIFY-t4-param-order]). |
| `hwh-tts/src/sv/frames.rs:543` | /// null/space row). [VERIFY-out-of-range-codes] |
| `hwh-tts/src/sv/frames.rs:552` | /// Token streams are the one undecoded input ([VERIFY-streams], module docs) |
| `hwh-tts/src/sv/frames.rs:576` | // here — the pad law zeroes the slot, [VERIFY-pad-raw]) |
| `hwh-tts/src/sv/frames.rs:629` | // vs the flat-100 port's 116). [VERIFY-param-5a-personality] |
| `hwh-tts/src/sv/frames.rs:683` | // [VERIFY-block-targets]; the duration/frame law itself is |
| `hwh-tts/src/sv/frames.rs:796` | /// leaves those to the per-phoneme computation [VERIFY-block-targets]). |
| `hwh-tts/src/sv/frames.rs:806` | // [VERIFY-t4-param-order]. |
| `hwh-tts/src/sv/frames.rs:996` | //! text→phoneme stage ([VERIFY-streams], module docs), so each trace |
| `hwh-tts/src/sv/frames.rs:999` | //! [VERIFY-pending-oracle] item is the stream construction, NOT this law. |
| `hwh-tts/src/sv/param.rs:209` | /// an audio/protocol law this shift has no evidence for. [VERIFY] in the |
| `hwh-tts/src/sv/param.rs:361` | // Unattested domains are carried, not clamped — [VERIFY] (module doc). |
| `hwh-tts/src/sv/param.rs:395` | /// w16. Named-but-[VERIFY]: tempo w8, jitter w9, f-biases w22..w24, |
| `hwh-tts/src/sv/param.rs:413` | /// w8 — tempo [VERIFY]. |
| `hwh-tts/src/sv/param.rs:418` | /// w9 — jitter [VERIFY]. |
| `hwh-tts/src/sv/param.rs:428` | /// w31..w34 — vocal-tract / formant-frequency band [VERIFY]. |
| `hwh-tts/src/sv/phonemize/commands.rs:12` | //! selectors 0x2a40b8ec/0x1e4e031a/0x36e514d9/0xc092bb95 are [VERIFY], |
| `hwh-tts/src/sv/phonemize/commands.rs:21` | /// not decoded — [VERIFY] per row. |
| `hwh-tts/src/sv/phonemize/lts.rs:876` | /// [VERIFY-stress-rowcount]: the HH option value is not captured; both |
| `hwh-tts/src/sv/phonemize/mod.rs:22` | //! [VERIFY-syllable] in postproc.rs). |
| `hwh-tts/src/sv/phonemize/mod.rs:167` | // ([VERIFY-budget-init]: the game's malloc multiplier is not |
| `hwh-tts/src/sv/phonemize/mod.rs:173` | // word entirely; the port keeps the word, cite [VERIFY- |
| `hwh-tts/src/sv/phonemize/mod.rs:295` | // [VERIFY-flag-0x100-writer: the capture side is byte-exact, the |
| `hwh-tts/src/sv/phonemize/mod.rs:338` | // in SVctl32's builder is not yet pinned [VERIFY-word-end-0x1c-writer; |
| `hwh-tts/src/sv/phonemize/mod.rs:341` | // [VERIFY-word-end-0x1c-multiword]]. Duration rides the expander |
| `hwh-tts/src/sv/phonemize/mod.rs:595` | // [VERIFY-word-end-0x1c-writer] and [VERIFY-word-end-0x1c-multiword] |
| `hwh-tts/src/sv/phonemize/mod.rs:608` | // specimen exists [VERIFY-phrase-promotion-sentence-end]. |
| `hwh-tts/src/sv/phonemize/mod.rs:717` | // ([VERIFY-flag-0xc-writer]). The pre-pass ring captures (the |
| `hwh-tts/src/sv/phonemize/mod.rs:726` | // [VERIFY-flag-0x100-writer] |
| `hwh-tts/src/sv/phonemize/mod.rs:955` | // the port's MID membership [VERIFY-class]); the rest is the db |
| `hwh-tts/src/sv/phonemize/postproc.rs:10` | //! CLASS MEMBERSHIPS — [VERIFY-class]: the per-phoneme feature table the |
| `hwh-tts/src/sv/phonemize/postproc.rs:22` | //! ordering). [VERIFY-order]: the binary's per-rule apply order is not |
| `hwh-tts/src/sv/phonemize/postproc.rs:34` | /// Grounded-ish class membership [VERIFY-class — see module docs]. |
| `hwh-tts/src/sv/phonemize/postproc.rs:129` | // break or follows a stressed vowel". [VERIFY-syllable] |
| `hwh-tts/src/sv/phonemize/postproc.rs:144` | // the next token exists inside the same word. [VERIFY-wordmark] |
| `hwh-tts/src/sv/phonemize/postproc.rs:382` | // rewrite. [VERIFY-rx-rule-compiled-class]: the exact |
| `hwh-tts/src/sv/phonemize/rules.rs:39` | //! the 0x40 flag family — the full word-level map is [VERIFY] (the records |
| `hwh-tts/src/sv/phonemize/tables.rs:192` | /// [VERIFY] in the L8 readout): |
| `hwh-tts/src/sv/pitch_reader.rs:18` | //! [VERIFY-pitch-word-rescale — the documented HH-truth choice]. |
| `hwh-tts/src/sv/pitch_reader.rs:75` | // [VERIFY-neg-pitch-dead]. |
| `hwh-tts/src/sv/pitch_reader.rs:253` | /// v Hz [VERIFY-pitch-word-rescale]. Saturates at u16::MAX like the |
| `hwh-tts/src/sv/pitch_reader.rs:560` | /// port builds no token streams [VERIFY-prep-mods-unported]. |
| `hwh-tts/src/sv/pitch_reader.rs:622` | // unconditionally here. [VERIFY-glottal0-gate] |
| `hwh-tts/src/sv/presets.rs:29` | /// f0-range} is [VERIFY] (values exact, semantics inferred — L6 §4). |
| `hwh-tts/src/sv/record.rs:27` | //! [VERIFY-calloc-vs-stride: no code reads bytes 0x1a..0x1f]. |
| `hwh-tts/src/sv/record.rs:54` | //! neighbours). [VERIFY-window-alignment: derived from 0x1c007d90's loop + |
| `hwh-tts/src/sv/record.rs:86` | /// syllable pass (0x1c00ecb0) computes them. [VERIFY-flag-semantics] |
| `hwh-tts/src/sv/record.rs:224` | /// [VERIFY-class-table-source] — so the port takes the feature dword itself. |
| `hwh-tts/src/sv/streams.rs:3` | //! B8's [VERIFY-streams] resolved: the 6-byte token streams at `[B+0x00]` |
| `hwh-tts/src/sv/streams.rs:54` | //! [VERIFY-param-5a-personality: only p00 rings are captured]. |
| `hwh-tts/src/sv/svtran.rs:161` | /// consumption sites are [VERIFY-option-bytes] (the buffer is read back |
| `hwh-tts/src/sv/svtran.rs:232` | /// ([VERIFY-rule-pairing]: both pairings are self-consistent tables; the |
| `hwh-tts/src/sv/svtran.rs:587` | // [VERIFY-rule-pairing] readout §5) |
| `hwh-tts/src/sv/svtran.rs:656` | // entries). [VERIFY-corpus-law-parity] — the CEO rules whether |
| `hwh-tts/src/sv/svtran.rs:710` | /// identical / 62 differ. The 62 are the [VERIFY-law-model] rung — the |
| `hwh-tts/src/sv/svtran.rs:736` | // of the two IS the 16-bit law stays [VERIFY-law-model]). |
| `hwh-tts/src/voice.rs:11` | //! [VERIFY] inference from the numbers (word 1 tracks base F0 plausibly — |
| `hwh-tts/src/voice.rs:18` | //! mapping is golden-side data and is NOT re-derived here [VERIFY]; the |
| `hwh-tts/src/voice.rs:32` | /// Candidate base F0 in Hz — word 1. [VERIFY] field semantics. |
| `hwh-tts/src/voice.rs:88` | /// vt 26, no zeros). [VERIFY] the literal `GetResource("VOX ", vt−1)` |
| `hwh-tts/src/voice.rs:116` | /// index→text map needs the runtime pointer pass [VERIFY]. Sequence and |
| `hwh-tts/src/voice.rs:201` | // Fast Fred word3 = 300 (0x012c) — the rate-happy one [VERIFY: field]. |
| `hwh-tts/tests/b10_event_parity_gate.rs:41` | //! ([VERIFY-reader-token-streams]); the engine's anchor SOURCE with null |
| `hwh-tts/tests/b10_event_parity_gate.rs:63` | //! split law stays undecoded, [VERIFY-silence-5a-scaling]; the 1822 |
| `hwh-tts/tests/b10_event_parity_gate.rs:301` | // ([VERIFY-av-head-settle]); amp_b/col_noise stragglers are the |
| `hwh-tts/tests/b10_event_parity_gate.rs:335` | // [VERIFY-param-5a] p19 pitch. |
| `hwh-tts/tests/b10_event_parity_gate.rs:367` | // block end). The token VM head stays [VERIFY-style4-tokens] |
| `hwh-tts/tests/b10_event_parity_gate.rs:376` | // remainder [VERIFY-silence-5a-scaling] (the 1822 .bins are |
| `hwh-tts/tests/b10_event_parity_gate.rs:611` | // [VERIFY-kx-midback-class]: the K/KX MID/BACK rule class |
| `hwh-tts/tests/b10_event_parity_gate.rs:617` | // [VERIFY-rcolor-pitch-column]: from event 49 (the trailing |
| `hwh-tts/tests/b6_reference_gate.rs:555` | /// per-sample DSP stream decode closes ([VERIFY-streams]). |
| `hwh-tts/tests/b6_reference_gate.rs:780` | /// ([VERIFY-1a-selector]: the flag-gated 0x3f0 side channel only). |
| `hwh-tts/tests/sentence_capture_gate.rs:19` | //! prefixes differ by the port's trailing code-0 pad — [VERIFY-b]); the |
| `hwh-tts/tests/silence_capture_gate.rs:35` | //! fields only (the b10 gate's [VERIFY-reader-token-streams] family); |
| `hwh-tts/tests/silence_capture_gate.rs:614` | #[ignore = "staged: [VERIFY-seal-anchor-b] - the capture-anchored cc/d0/d4/d8 rows beyond slot 3 await the stage-D-… |
| `hwh-tts/tests/sv_engine.rs:8` | // visibility extended by script timing (the captions.rs [VERIFY] paging |

Round-86 additions (6, re-domiciled from DECODABLE-PENDING by MarkersE):

| site | marker text (trimmed) |
|---|---|
| `hwh-logic/src/overlay.rs:23` | the felt consumers' arming path — the bytes DECIDE no static arming exists (exhaustive far/near/seg:off scans); the arming is an execution question on the runtime-linked [0x4f0c] surface |
| `hwh-logic/src/overlay.rs:100` | the 17-word font-template field SEMANTICS beyond the call-time SIZE word — the reader is the runtime-linked [0x4f0c]+0x138 font factory (the DGROUP cell is zero at build) |
| `hwh-logic/src/overlay.rs:121` | the MarkerFelt postlude (36/45/1/style 0x10) gloss — what reads +0x0e/+0x12/+0x14/+0x18 after the create is the runtime-linked factory |
| `hwh-logic/src/thing_vm.rs:51` | the Wait op's +0x32 gate's writers — trace question (the only traced writer is the ctor writing 0; readout 000 §7 #2) |
| `hwh-logic/src/thing_vm.rs:73` | the PostDraw node's inner semantics — capture-readout territory (readout 000 §7 #3) |
| `hwh-logic/src/thing_vm.rs:77` | the VectorCall dispatch-table contents — ds:0x55ec lies beyond MAIN16's DGROUP image (0x5196 B); no static pointer run exists in-image (runtime-built surface) |

### CARRIED (67)

| site | marker text (trimmed) |
|---|---|
| `hwh-logic/src/bin/hwh-play.rs:685` | "timeline: para-window law … op-5 channel semantics + paging law stay open per paras.rs/captions.rs" — the string cites the open lanes; no independent open law (moved, round 85) |
| `hwh-app/src/voice_engines.rs:20` | // [VERIFY] markers below mark empirical claims: verified on this box |
| `hwh-app/src/voice_engines.rs:172` | /// [VERIFY]-verified present on this dev box (`say -v ?`, 195 voices). |
| `hwh-app/src/voice_engines.rs:318` | /// [VERIFY] flag order empirically verified on this box: |
| `hwh-app/src/voice_engines.rs:370` | // `PathBuf::with_extension(".wav")` — [VERIFY] main.rs:475). The stream is |
| `hwh-app/src/voice_engines.rs:634` | // zero zero" is [VERIFY]; B9's number-stage port retires this). |
| `hwh-app/src/voice_engines.rs:640` | // identity the manifest/LUT bind is untouched. [VERIFY]: the |
| `hwh-app/src/voice_engines.rs:1001` | // Canned in the upstream println shape ([VERIFY] main.rs:404-412); |
| `hwh-app/src/voice_engines.rs:1071` | /// writes `<base>.wav` ([VERIFY] main.rs:475), honors `--no-legacy` |
| `hwh-app/src/voice_engines.rs:1309` | /// [VERIFY] Real synthesis smoke: /usr/bin/say, Alex, LEI16@22050. |
| `hwh-app/src/voice_engines.rs:1335` | /// [VERIFY] Real voice inventory: `say -v ?` parses into the full |
| `hwh-app/src/voice_engines.rs:1352` | /// [VERIFY] Real cache hit: first speak goes through real `say`, the |
| `hwh-assets/src/faces.rs:8` | // [VERIFY]. |
| `hwh-assets/src/faces.rs:20` | // font-comicsans-10px 95/95 the rounded 10px face [VERIFY name] |
| `hwh-assets/src/faces.rs:27` | // font_specimen 74/95 the square UI face [VERIFY: Chicago] |
| `hwh-assets/src/faces.rs:77` | /// name is [VERIFY] — no shipped binary carries it). |
| `hwh-assets/src/faces.rs:92` | /// candidate [VERIFY: Chicago]). |
| `hwh-assets/src/glyph_atlas.rs:22` | // stay [VERIFY] cross-checks. The atlas FAMILY (comic |
| `hwh-assets/src/glyph_atlas.rs:28` | // kept ONLY for [VERIFY] cross-checks ([`GlyphAtlas::file_advance_16`]); |
| `hwh-assets/src/glyph_atlas.rs:72` | /// The FILE's bioclass-carved advances, 1/16 px — [VERIFY] cross-checks |
| `hwh-assets/src/glyph_atlas.rs:194` | /// The FILE's carved advance (1/16 px) — [VERIFY] cross-checks only |
| `hwh-assets/src/sfx.rs:6` | // zeros (the framing is not cleanly invertible; [INFERENCE] on the tail). |
| `hwh-assets/src/tnr14_adv.rs:14` | // kept only for [VERIFY] cross-checks (GlyphAtlas::file_advance_16). |
| `hwh-assets/tests/glyph_atlas.rs:154` | // [VERIFY] cross-checks only (readout 002 §2 — known-unreliable values |
| `hwh-assets/tests/theater_chrome.rs:70` | // PLAY state is [VERIFY] — no port pause UI). |
| `hwh-hhi/src/opcodes.rs:6` | // opaque arg vectors (doc [VERIFY] marks). The example-play corpus also uses |
| `hwh-hhi/src/opcodes.rs:16` | /// Title card / chapter caption [VERIFY] — HHI_FORMAT.md:145. |
| `hwh-hhi/src/opcodes.rs:22` | /// Word replacement / pronunciation spotting [VERIFY] (ParaToken |
| `hwh-hhi/src/opcodes.rs:30` | /// Set mood [VERIFY] — HHI_FORMAT.md:161. |
| `hwh-hhi/src/opcodes.rs:52` | /// Doc lists the id but marks it [VERIFY] — opaque arg vector. |
| `hwh-hhi/src/opcodes.rs:80` | OpcodeInfo { id: 13, name: "beat", format: "<< %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HH… |
| `hwh-hhi/src/writer.rs:137` | /// semantics are [VERIFY] (0 or 1 in the corpus). |
| `hwh-hhi/src/writer.rs:140` | "flag_b",// 0 or 1 in the corpus — semantics [VERIFY] |
| `hwh-hhi/src/writer.rs:503` | /// OP_TITLE_CARD [VERIFY]; the `\r` prefix is the demo token law). |
| `hwh-hhi/src/writer.rs:541` | /// (opcodes.rs OP_WORD_REPLACE [VERIFY]; both tokens `\0`-terminated). |
| `hwh-hhi/tests/opcode_scan.rs:6` | //! (HHI_FORMAT.md [VERIFY] rows) — the scanner never interprets them. |
| `hwh-hhi/tests/opcode_scan.rs:77` | // Op 17 word replacement [VERIFY]: opaque arg vector (HHI_FORMAT.md:152). |
| `hwh-hhi/tests/opcode_scan.rs:81` | // Op 2 mood [VERIFY]: opaque arg vector (HHI_FORMAT.md:161). |
| `hwh-hhi/tests/opcode_scan.rs:129` | let info = hwh_hhi::opcodes::info(op).expect("doc [VERIFY] row"); |
| `hwh-hhi/tests/opcode_scan.rs:130` | assert_eq!(info.grounding, Grounding::DocVerify, "op {} must stay [VERIFY]", op); |
| `hwh-logic/src/captions.rs:27` | // ([VERIFY] retired for this corpus); |
| `hwh-logic/src/forms.rs:582` | /// cases" label is retired ([VERIFY-case-map] closed). |
| `hwh-logic/src/forms.rs:604` | /// retired ([VERIFY-cx-encoding] closed). |
| `hwh-logic/src/forms.rs:1183` | /// superseded ([VERIFY-al] retired): entry lands on the gate 0x35c8 |
| `hwh-logic/src/forms.rs:1212` | /// (0x3b7a `8d 46 f6`) — [VERIFY-alias] retired with the byte order); |
| `hwh-logic/src/mouth.rs:335` | // 1005/1020 (the audio-viseme gap [VERIFY] #1, closed per-phoneme |
| `hwh-logic/src/roster.rs:2445` | /// the never-advanced case reads the walked cur itself, benign) — carried: the bytes are byte-verbatim (`les bx,[bp+6]; mov eax,es:[bx+8]` at 0x14b6-0x14bd, re-verified round 84 against the seg7 dump `c4 5e 06 66 26 8b 47 08`), the C's intent is not byte-decidable (moved from DECODABLE-PENDING, round 84) |
| `hwh-logic/tests/actor_realization.rs:479` | assert_eq!(open(1005), 0, "t1005 law-CLOSED (golden OPEN2 — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:480` | assert!(open(1020) > 0, "t1020 law-OPEN (slot 6, golden CLOSED — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:955` | assert!(!open3(1170), "P3 t1170 law-CLOSED (golden OPEN — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:963` | assert!(!open5(1440), "P5 t1440 law-CLOSED (golden OPEN — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:975` | assert!(!open9(2116), "P9 t2116 law-CLOSED (golden OPEN-25px — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:977` | assert!(!open9(2415), "P9 t2415 law-CLOSED (golden OPEN-44px — [VERIFY] #1)"); |
| `hwh-logic/tests/actor_realization.rs:985` | assert!(!open11(2790), "P11 t2790 law-CLOSED (golden OPEN-44px — [VERIFY] #1)"); |
| `hwh-tts/src/sv/fn08.rs:126` | /// [VERIFY-family-selector], decoded + closed 2026-11-02 L17/B1). The |
| `hwh-tts/src/sv/fn08.rs:1276` | /// rec+0x04 stamp — [VERIFY-family-selector] CLOSED L17: the selection |
| `hwh-tts/src/sv/fn08.rs:1670` | // overwrites). [VERIFY-ak-blend] decoded + closed 2026-11-02 L17. |
| `hwh-tts/src/sv/fn08.rs:2838` | // stamp; [VERIFY-family-selector] CLOSED — see the `family` mod). |
| `hwh-tts/src/sv/fn08.rs:3330` | // ---- [VERIFY-family-selector] CLOSED (L17/B1) ---- |
| `hwh-tts/src/sv/fn08.rs:3396` | // ---- [VERIFY-ak-blend] CLOSED (L17/B1): the 0x1c249a50 tail ---- |
| `hwh-tts/src/sv/fn08.rs:3583` | // ---- [VERIFY-ah-14] / [VERIFY-ring-4c/56] pins (closed L16, cites |
| `hwh-tts/src/sv/streams.rs:72` | /// [VERIFY-param-5a-personality] CLOSED 20261104-0116 (the p19 ring Σ |
| `hwh-tts/tests/b10_event_parity_gate.rs:352` | // captures). [VERIFY-0x1c-av-zero-law] CLOSED. |
| `hwh-tts/tests/sentence_capture_gate.rs:185` | /// CLOSED (was [VERIFY-pangram-fn04-pad-window]): the two deltas were |


Round-86 additions (3, re-domiciled from DECODABLE-PENDING by MarkersE —
golden/capture authority, doc-grade accepted):

| site | marker text (trimmed) |
|---|---|
| `hwh-logic/tests/actor_realization.rs:245` | WALK_SPEED 8 — the per-actor stepper-speed variation is golden-session ground truth (the uniform 7-word × 15-tick split is the port law; per-actor deltas never fit bytes) |
| `hwh-logic/tests/actor_realization.rs:463` | the mouth law diverges at 1005/1020 — golden holds two consecutive OPEN slots, which no uniform binary per-word law can produce |
| `hwh-logic/tests/animation.rs:83` | the ACTN arg-n = 1-based law — readout 000 §5 capture readout is the authority |

### Retirement ledger (round 77)

The retired rows (31 marker lines; some rows carried two markers;
marker → the resolved law, all cites above):

| # | site (pre-sweep) | was | now |
|---|---|---|---|
| 1 | `forms.rs` header import law | census [INFERENCE] | byte-pinned via `tmp/import_names.py` + Win3.1 DLL tables |
| 2 | `forms.rs` CELL_11DA | KERNEL:116 mciGetDeviceID [INFERENCE] | USER.118 RegisterWindowMessage (@0x001d) |
| 3 | `forms.rs` CELL_570E | GDI:36 mciSetYieldProc [INFERENCE] | internal seg1:0x156c (BCC string copy) |
| 4 | `forms.rs` CELL_11EA | DGROUP fixup [VERIFY] | no fixup; live DS (`1e 68 ea 11`) |
| 5 | `forms.rs` COUNT_0XB cx | [VERIFY-cx-encoding] | CRT copy helper seg1:0x480f, cx = 11 words |
| 6 | `forms.rs` COUNT_0XB sandwich | [INFERENCE] | seg17:0x0619 ×2 internal; no BeginPaint import |
| 7 | `forms.rs` mci_open_probe | [VERIFY] | KERNEL.36 GetCurrentTask (@0x0025) |
| 8 | `forms.rs` mci_case0 | [VERIFY-case-map] | internal seg23:0x0c15/0x0c3b/0x0d1a |
| 9 | `forms.rs` clip_get_hwnd | [VERIFY-arg] ×2 | USER.60 GetActiveWindow, argless everywhere |
| 10 | `forms.rs` clip_open | module label | USER.137 OpenClipboard |
| 11 | `forms.rs` clip_count | [INFERENCE] | USER.142 GetClipboardData(CF_TEXT) |
| 12 | `forms.rs` clip_close | module label | USER.138 CloseClipboard |
| 13 | `forms.rs` clip_fetch | [INFERENCE] | KERNEL.20 GlobalSize |
| 14 | `forms.rs` clip_set | [INFERENCE] | USER.141 SetClipboardData(CF_TEXT, h) |
| 15 | `forms.rs` global_alloc | [INFERENCE] | KERNEL.15 GlobalAlloc (modref KERNEL, not GDI) |
| 16 | `forms.rs` global_lock | [INFERENCE] | KERNEL.18 GlobalLock |
| 17 | `forms.rs` global_unlock | shape [VERIFY] | KERNEL.19 GlobalUnlock |
| 18 | `roll.rs` DG_2C8C/DG_2C8E | store values [VERIFY] | no PV025C stores; seg47 selector ctor/dtor own the pair |
| 19 | `roll.rs` WORLD_PAIR init | [VERIFY] outside modules | seg20 writers 0x0901/0x0c5a/0x0e28 + clears pinned |
| 20 | `roll.rs` Machine/singletons | init [VERIFY] ×3 | same seg47 law; DGROUP-zero init is the law |
| 21 | `roll.rs` ord53_cell36 | singleton stores [VERIFY] | decomp mis-summary; readers only (0x1ac8/0x1acb/0x1af0) |
| 22 | `tests/roll.rs` ×2 | init [VERIFY] | the seg47 law in the asserts |
| 23 | `actor.rs` WORLD_PAIR | [VERIFY] outside modules | seg20 writer sites pinned |
| 24 | `command.rs` fn36 offset | [VERIFY offset] | byte entry 0x1f0b, span [0x1f0b,0x1fb0) = 165 B |
| 25 | `command.rs` fn37 offset | [VERIFY offset] | byte entry 0x1fb0, span [0x1fb0,0x2055) = 165 B |

Tools kept: `tmp/import_names.py` (the NE import resolver + Win3.1
DLL table join; cited by this round).