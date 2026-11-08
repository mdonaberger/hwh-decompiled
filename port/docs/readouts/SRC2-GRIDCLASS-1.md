# Readout — SRC2-GRIDCLASS-1 (gid 0x1040, round 75)

## Summary
Ported HH16.EXE gid **0x1040** (ord 9, file 0x18000, len 0x2e7f =
11903B — decomp-skipped, NO src2/app render) fn-for-fn from the bytes:
the fx62 pointer grid's **33 seg-9 fn targets** + the near-called
0x0622 id helper into the new `port/crates/hwh-logic/src/gridclass.rs`
(lib.rs line + `tests/gridclass.rs`), all classified PORTED. The
decode window (`tmp/gid1040_decode.py`) reuses the forms lane's proven
NE fixup parser + capstone CS_MODE_16 over seg 9's tables. PROGRESS
round 75 appended; SRC2-PORT.md Round 75 section + the decode-driven
coverage row appended. Nothing committed (repo law).

## Evidence
- **The 33 targets all land on fn starts** (the round-73 "33 fns"
  count confirmed; 8099B over the walk frames); every one opens with
  the uniform `8c d0 90 45 55 8b ec 1e` prologue and closes
  `1f 5d 4d cb`. EIGHT fns own flow tails the forward walk files as
  gaps — the TRUE spans folded into the port (0x0514 +0x0568..0x05b2,
  0x05e9 +0x061a..0x0622, 0x114e +0x11a5..0x11ae, 0x1241
  +0x12a2..0x12d2, 0x231a +0x239d..0x23a8, 0x23a8 +0x242e..0x2439,
  0x2439 +0x24bc..0x24c7, 0x2c24 +0x2cf1..0x2d22 via the je 0x2d18
  exit landing in the segment tail).
- **THE GRID ROW** (`GRID_ROW_TARGETS`, 59 slots cell-exact): the
  record class's vtable row = the DI0000 fx62 grid from cell 2
  (0x0aa9 — the ctor's +0 literal), 33 seg-9 fns + 26 DI0000 fns
  (incl. the SIB twins 0x0f94/0x1173), pinned from the seg-8 fixup
  records.
- **THE LAWS ported**: the BE word/dword swap idiom (`be16`/`be32`);
  THE HUGE LAW — `KERNEL.113 __AHSHIFT` (the repo-proven st5 import,
  `src2/skel27/S1REAL.ASM` 0x3a1d; 7 sites in seg 9, all `mov
  cx,imm16` thunk builds; 286 PM = 3) riding `HugePtr::add`
  (off += n; seg += carry << 3) and `linear` ((seg>>3)<<16|off); the
  0x11c-record layout (+0x10c sub, +0x110 callback FIELD call —
  es:[this+0x110], not the vtable — +0x114 master flag); the 0x28
  sub-record (0xe items {list key, count BE stored n-1, block, base} +
  byte pool; DIRTY 0x2000); 0xc entries (flags byte, 24-bit color
  with the 0xffffff sentinel, handle).
- **The seg-9 fixup table resolves every patched lcall**: seg1 ChkN
  0x41cb, the CRT far-copy 0x480f + LMUL 0x395c, seg22 (gid 0x10b0)
  allocators 0x054e/0x03dd, seg37 (gid 0x1128) the huge-memory
  manager (0x0e33/0x0fe6/0x0e6c/0x0fd1/0x029c/0x103c, frees
  0x0ddd/0x0833, handle alloc 0x0cea), seg8 direct 0x0ea1/0x0f03 +
  the virtual-di rows (0x0f68/0x109b/0x1173/0x0997/0x0a26/0x0486/
  0x0501/0x0581). All ride ONE `GridClassSys` trait, byte-cited.
- **HIGHLIGHTS**: `ord9_open` (1424B — descriptor read; the -0x27
  null-sub fallback with the 0x10000/0x10000/0xffff stamps + the
  0x0622 DGROUP ticket counter; the (n+1)*0xe+2 array; per-item
  (n+1)*0xc blocks; the P+off/Q tail HUGE copies), `ord9_save`
  (1161B — header + count + (n+1)*8 + item headers with the running
  file OFFSET + entries + pool streamed back; the BE size stamp; the
  staged-head write-back), `ord9_free_all`, `ord9_delete_entry`
  (627B — the 12-byte entry shift + 0xc shrink + the 0xe item shift +
  the L refresh + THE DIRTY stamp), `ord9_flush_entry` (638B — the
  color resolver call + the callback pair + the BE length/data
  writes), the seek pair (0x24c7/0x26a0), the push trio
  (0x2747/0x28a2/0x29bd), `ord9_add` (0xff94), `ord9_pos_in_item`.
- **Classification (the acceptance law)**: 33/33 grid fns PORTED
  (semantic bodies over the byte-cited seam; the helper 0x0622
  ported too). Two [VERIFY-decode] markers carried with addresses:
  0x2693 (the seek's dx half reads the unset [bp-4] frame slot — no
  store anywhere in the span; the port returns the old cur as u32
  and docs the quirk) and 0x2127 (the delete idx signed-idiv
  direction rides the caller). The +0x110 callback semantics and the
  import ordinals stay census [INFERENCE]. The segment's remaining
  18 walk spans + the 0x2d22..0x2e7f data island (169 nonzero bytes)
  are NOT grid targets — gap-cited in the module header. Nothing
  invented.

## Files changed
- `port/crates/hwh-logic/src/gridclass.rs` — NEW (the module).
- `port/crates/hwh-logic/src/lib.rs` — the `pub mod gridclass;` line.
- `port/crates/hwh-logic/tests/gridclass.rs` — NEW (the gates).
- `port/docs/SRC2-PORT.md` — Round 75 section + the decode-driven
  `gid 0x1040` coverage row.
- `port/PROGRESS.md` — round 75 appended.
- `tmp/gid1040_decode.py` — the decode tooling (kept; cited).

## Issues / risks
- The vtable DISPATCH call path stays [INFERENCE] (the round-73 law):
  the row targets, the record stamps, and every `lcall es:[bx+off]`
  site here are byte-resolved, but who CALLS through the row at
  runtime is not statically resolvable.
- The delete idx (0x2127) and seek dx (0x2693) markers are the only
  [VERIFY-decode] residues; both carry addresses and neither gates a
  ported law.
- The segment's non-grid spans (18 walk fns incl. the 0x12d2..0x132d
  band and the 0x1711..0x192d run) remain unported by design — not
  grid targets; a future ticket could take them with the same
  tooling.

## Gates at landing (run once, settled)
- `cargo test --workspace --release` → **983 passed / 0 failed /
  29 ignored** (was 960/0/29 — +23 gridclass gates)
- `cargo clippy --workspace --all-targets --release` → **0 warnings**
- `cargo run -p hwh-logic --release --bin hwh-play --quiet --
  demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**

## Handoff to Main (CEO)
Ticket closed: 33/33 grid fns ported + classified, gates green, docs
updated. Open threads are optional: the non-grid spans above, and the
DISPATCH [INFERENCE] (a runtime window could retire it).

## Suggested decision
accept — decode-driven port complete with byte citations, [VERIFY-decode]
markers where the bytes underdetermine, workspace gates green.
