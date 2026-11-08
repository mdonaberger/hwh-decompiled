# Readout — SRC2-ANIM-2 (ticket: fn-0f3e's consume half + the ord7 gate-lock)

## Summary

`ord7_state_eval` is upgraded from the compare law to the FULL fn-0f3e
(compare + consume), fn-for-fn decode-cited, behind the SAME call sites
(fn 1378's re-eval walk 0x1878, fn 18e8's found re-eval 0x1ae4);
`animation_selected`'s picker law untouched. The evidence pass landed the
gid-0x1068 arm-object law (offsets as law + the four seams' real ABIs +
seg40:0x30b's count law) and produced one byte-law FIX: +0x32 IS the
seventeenth compare (the round-61 render missed it). The three [VERIFY]s
the DH0000 finish flagged are resolved (the consumption half — ported) or
re-flagged with cites that name why the bytes can't answer (the vt slot-0
binding; fn 1378's 0x14b6 arg-read). Gates: `tests/roster.rs` 34/0 (30
prior + 4 new consume gates; the splice gate rewritten to the consume
era). PROGRESS round 64 appended; the SRC2-PORT.md fn-0f3e row rewritten
(the consumption half no longer "beyond the src2 C's render").

## Evidence

- **The fn-0f3e decode** (`python3 src2/tools/fndump7.py 7 -v`, span
  [0x0f3e,0x1305)): the compare half's gate structure — the +0x40 gate
  (`cmp dword es:[bx+0x40],0 / jne 0xf8f`; `jne 0x1121` at 0x0f8b skips
  the ladder for a non-class-1 bound), the class-1 exits (0x0f97/0x0fa7),
  the seventeen compares ending `+0x32` at 0x110b..0x111d — and the
  consume half byte-for-byte: the anchor load (+0x12/+0x14 → [bp-0x28]),
  the +0x40→[bp-0x2c] avail, the +0x58 clear (0x1157), the +0x3d reset at
  the zero offset (0x1186), the nonzero-+0x16 re-price
  (`sub eax, [bx+0x16]` at 0x11a9) + the seg14:0xbf7 advance (fixup
  0x11b9), the mark-then-subtract walk (0x11d7/0x11df/0x11ee, `jg` at
  0x1201), the zero-size tail (0x122d..0x122f → 0x1205), the ladder
  adoption (`st->+0x40 == 0` → memcpy 0x22 via ord1:0x480f, fixup 0x127a),
  the accumulate (0x128d), the fn-08a7 cs-near call (0x129e), the release
  block (seg40:0x30b at fixup 0x12bc → `add ss:[0x10]` 0x12c7; the slot-0
  vcall `(bound, 3)` at 0x12da-0x12e0, EH 0xe → 6), `mov al,1` at 0x12f4,
  the dead no-op arm at 0x12ed.
- **The gid-0x1068 arm band** (census: `fndump7.py 14`; verbose decode of
  the FUN defs + their continuation runs): FUN_1068_0000 zeroes +0x2d /
  +0x3d (0x00bb/0x00d3 — the arm ctor); 0x0b6d walks `p->+8` to the tail
  (ONE far arg → far ret); 0x0bad walks +8 skipping the +0x18-flagged;
  0x0bf7+run[c68,c92) is the next-arm traversal (+8 descent counting the
  +0x18 flags, the +0x10 descent, the +0x14 sibling advance consuming the
  counter); FUN_1068_0c92+run the flagged-skip walker resolve uses;
  FUN_1068_138a = the recursive +0x1d ring-sum position; FUN_1068_141c =
  the +0x21 twin (+0x25 base); FUN_1068_14ba+run[e5,f6) = resolve(cell,
  pos dword, out far ptr, flag byte) — the +0x14 ring walk while
  `sum + size < pos` (signed jl), the exact-boundary advance via +0x10 or
  0xc92, `*out = pos − acc`, the recursion. **Layout law: +0x08 far link,
  +0x10/+0x12 far, +0x14/+0x16 far, +0x18 flag byte, +0x1d size dword,
  +0x2d marker far, +0x3d run byte.** FUN_1140_030b (seg40:0x30b) =
  `rec == 0 → 0; p = *(far*)(rec + flag)` (flag = a WORD offset); the
  count = `word[far_ptr_at(p−8) + 0x1a]`.
- **The misnomer correction**: the round-61 readout's "MAIN16 seg14/seg40"
  label — the arm family is HH16.EXE's OWN ordinal 14 (gid 0x1068) and
  ordinal 40, not MAIN16.DLL: `twin_map.ne_segments("MAIN16.DLL")` has no
  prologue at any seam offset in any of its 57 segments, MAIN16 exports
  only two ordinals (neither matches), and HH16's modref table is
  [COMMDLG, DDEML, GDI, KERNEL, MMSYSTEM, USER, WIN87EM] — MAIN16 is not
  imported at all. The skel43 cell header settles it: "HH16.EXE ord-14
  cell … seg 14 gid 0x1068". The `RosterSys` seam docs now carry the
  decode-cited contracts; the port's seek/resolve SEAM MODEL (the
  round-61 `(anchor,pos)→(handle,out)` / `(handle)→arm` views) is kept —
  the model/ABI divergence is documented at the seam, not churned (the
  consume needs neither).
- **The byte-law fix**: +0x32 compared at 0x110b..0x111d (the seventeenth
  `jne 0x1307`; 20 long-jccs = 3 gate jccs + 17 compares). The old
  `ord7_state_cmp` (and its gate) treated +0x32 as never-compared — fixed
  via the shared `ord7_seventeen_eq` helper (the C's compare order:
  …, 0x34, 0x38, 032), the compare gate now asserts the w32 mismatch
  exits 0.
- **The [VERIFY] ledger** (ticket acceptance #1): (1) the consumption
  half — RESOLVED by the port; (2) the vt slot-0 — CARRIED: the slot-0
  fixup target 0x1f7b is inside the RTTI descriptor run (decoded 0x1f64..:
  the "AttrListEl" name bytes at 0x1f6b, descriptor DATA — not a FUN), a
  loader-supplied binding the static bytes cannot name; (3) fn 1378's
  `right = rec->+8` — CARRIED: the bytes read the ARG rec (0x14b6
  verified), reachable at any exact-boundary walk exit, the C's intent
  unnameable from bytes.
- **Gates**: `cargo test -p hwh-logic --test roster` — **34 passed /
  0 failed** (30 prior kept, +4 new: the class-one skip-gate consume
  [the stamp order, the ladder ride, the accumulate, the unlink splice,
  the release block with the mark-before-release order assert], the
  compare route with the exact-boundary zero-size tail, the four exit-0
  laws leaving the heap untouched, and the producer→consumer round-trip
  on fn-0260/fn-064d/fn-081d bytes). The splice gate rewritten to the
  consume era: rec.slice 9 (5 + the adopted 4), the unlink splices rec
  onto the carrier (carrier.prev = rec), ONE release_count + ONE far_free
  in the calls, tally −1 (rec +1, chain +1, the dup +1 − the −2 refund,
  the consume's −1 −1). The state-compare gate's w32 line flipped to the
  decode law (with the cite).
- **Workspace gates** (run once, after WorldThing's world.rs wave
  settled): `cargo test --workspace --release` → totals below; `cargo
  clippy -p hwh-logic --all-targets --release` → zero warnings in
  roster.rs / tests/roster.rs (the 17-warning residue is world.rs — the
  sibling's live lane at gate time); `hwh-play demo.hhi
  --first-shot-check` → P1 DISPATCH SELF-CHECK PASS.

## Files changed

- `port/crates/hwh-logic/src/roster.rs` — `ord7_seventeen_eq` (new
  helper), `ord7_state_cmp` (law unchanged, helper-riding), the FULL
  `ord7_state_eval` (new signature `(sys, recs, nodes, rec)`), the two
  call sites, the `w32`/`class` field docs, the `ORD7_VT_REC` cite, the
  header block's fn-0f3e description, the splice doc, the seam docs
  (the arm-object law + the four ABIs + the release-count law).
- `port/crates/hwh-logic/tests/roster.rs` — the w32 gate fix, the splice
  gate rewrite, 4 new consume gates.
- `port/docs/SRC2-PORT.md` — row 117 rewritten; rows 110/118 cites.
- `port/PROGRESS.md` — round 64.
- `port/docs/readouts/SRC2-ANIM-2.md` — this file.

## Issues / risks

- The workspace lib flapped once mid-round on world.rs (WorldThing's
  in-flight cutover — 6 errors + 17 warnings in their live file); the
  lane settled and the gates ran clean after. Zero warnings attributable
  to this lane's files.
- The seam MODEL divergence (seek/resolve's port views vs the bytes'
  ABIs) is documented at the seams, not re-signed: re-signing would
  churn `tests/roster_models.rs` (the gates lane's file — Gates4 owns
  it) for no observable gain; the CEO may route a signature round with
  the next gates ticket if wanted.
- `ord7_range_delete`'s [VERIFY] (the acc caller's readback) and the arm
  builder's table-end guard [VERIFY] are untouched — out of this
  ticket's scope.

## Handoff to CEO (PLANNER)

Open threads: (a) the ord7 band's IMPORTERS — gid 0x1030's other exports
(ordinals 1-6, 8-13) remain unenumerated (the census's 32 ordinal slots);
(b) a possible seek/resolve seam signature round against the pinned ABIs
(would touch tests/roster_models.rs — route with the gates lane);
(c) `ord7_range_delete`'s acc-readback [VERIFY] — the caller's [bp+0xa]
cell law needs the callers' decode (fns outside the band). The consume
is now live at BOTH call sites: any future gate over fn 1378/18e8 must
expect the release-block side effects (the splice gate shows the idiom).

## Suggested decision

**accept** — the ticket's acceptance criteria are met: the three
[VERIFY]s resolved/re-flagged with cites, the roster gate 34/0 with the
consume semantics pinned, clippy clean on every touched file, the
coverage row + PROGRESS round landed.
