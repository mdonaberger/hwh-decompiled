# RUNBOOK27.md — RUNCUT.SH phase-3 note (the DLL-plane close window)

Lane DllClose, 2026-10-31 (`/tmp/dchandoff/`). The skel27 boot product
`work/SKEL27/MAIN16.DLL` lands at the boot-35 canon law (591,312 B,
md5 `2038cbe413ddf1c782ad3a30597355b3`): 55/57 segment images
byte-equal, NE header plane equal outside the segment table, tail
976/976 at its own offsets. Six residue classes hold the md5 off the
iso (595,408 B, md5 `e37efffc89caeb8ea4f185b397b7acb7`) — all
byte-proven permanent under the in-tree link levers, all closed
post-link by `src2/skel27/dll_close.py` (the `exe_close.py` skel43
phase-5 precedent):

| # | op | class (evidence) |
|---|---|---|
| 1 | `S1PAD` | seg-1 image = iso + ONE trailing `00` pad byte (24,582→24,581; the OBJ chain ends 0x6005 == iso; link-plane pad) |
| 2 | `O48IMG` | seg-48 image +18 B (BCC fn9 codegen 0x1fc vs iso 0x1ea, first-diff +0x62f, O48TW9N; splice the iso image 7,666 B) |
| 3 | `O48FIX` | seg-48 fixup table: 14 cand-only rows (the +0x12 seat-absorption PTR32 twins, seats 0x69b..0x70c), t-only 0 → remove, count 430→416 |
| 4 | `S8FIX` | seg-8 seat 0x0a74 record form (duplicate-public): tgtB `34:a2fa` → `34:14fa` (1-byte splice in the 8-B record) |
| 5 | `SEGFIX57` | vendor row-ORDER law plane (the EXE campaign's SEGFIX class): 56/57 inline relocation tables multiset-tie the iso but ride TLINK's FIXUPP encounter order (order57_stamp readout 011: 56/135 seg-57 rows serial-blocked — not a pass-through product). Close = multiset-gated permutation into the iso row order; ord-57 already positional |
| 6 | `LAYOUT` | iso sector-map slack: +8 zero sectors at 6 gap points (after ords 1 (+3), 23, 42, 44, 47, 55 (+1); post-48 self-resolves once ops 2+3 land) → cand body ends 0x901D0 vs iso 0x915D0, file −4,096 B, all segtable soffs shifted. Close = place the 57 post-op regions at the iso sectors, zero-fill slack (iso slack bytes all `00`), rewrite the segment table (soff = iso map, len = post-op image len, flags = cand row, minalloc = len — the law on all 57 iso rows) |

The ne_cmp "tail" (976 B @0x91200) is the last 122 records of
seg-57's fixup table — the iso file ends exactly at seg-57's last
record (0x915D0); there is no separate appended tail plane.

## Wiring

`RUNCUT.SH` phase 3 (after the phase-2 link boot + gate echoes; the
S27-DONE marker is required first):

```
python3 src2/skel27/dll_close.py --work "$WORK/SKEL27" || {
  echo "FATAL: DLL-plane close failed (XCLOSE class)"; exit 9; }
md5 -q "$WORK/SKEL27/MAIN16.DLL"
```

Every op is gated on the measured law (lens, deltas, first-diff, row
identities, multiset equality, region fit); the build is in-memory and
the product is swapped atomically (tmp + rename) only after: md5 ==
iso AND the ne_cmp law (57/57 images byte-equal, tail 976/976 at
EQUAL tail_start 0x91200) AND all 57 fixup tables byte-equal. A gate
failure aborts XCLOSE with the raw product untouched.

Idempotent: an already-closed product short-circuits rc 0.
Deterministic: a pure function of (product, iso) — two independent
closes render identical bytes.

Expected phase-3 output:

```
[S1PAD] seg-1 trailing 00 pad dropped: 24582 -> 24581 B (row 1 len/minalloc follow)
[S8FIX] seg-8 seat 0xa74 record spliced: tgtB a2fa -> 14fa (duplicate-public form, row 170)
[O48IMG] seg-48 image spliced: 7684 -> 7666 B (delta +18, first-diff +0x62f, O48TW9N fn9)
[O48FIX] seg-48 table: 14 cand-only rows removed (t-only 0; seats 0x69b..0x70c): 430 -> 416 rows
[SEGFIX57] 56/57 fixup tables reordered to the iso row order (multiset-gated permutations; 1 positional)
[LAYOUT] 57 regions placed at the iso sector map (6 slack points [(1, 3), (23, 1), (42, 1), (44, 1), (47, 1), (55, 1)], 8 sectors); segment table rewritten (soff/len/minalloc; == iso)
[close] MAIN16.DLL CLOSED: segments byte-equal: 57/57, fixup tables 57/57, tail 976B @0x91200 == iso, md5 e37efffc89caeb8ea4f185b397b7acb7 == iso
e37efffc89caeb8ea4f185b397b7acb7
```

## Failure tree (phase 3)

| symptom | root cause class | first move |
|---|---|---|
| `S1PAD`/`O48IMG`/`O48FIX` assert | the boot product drifted off the boot-35 canon law (image lens/deltas/first-diff) | diff the fresh product vs the canon md5 `2038cbe4…`; a kit/OBJ regression, NOT a dll_close bug — do not widen the gate |
| `S8FIX` assert (row count != 1) | ord-8 ledger drift (ext8fix) | re-check `fixdiff.py --ord 8` on the fresh product |
| `permute_to_iso` multiset assert | a table's ROW CONTENT changed (not just order) | the assert names the ord + c-only/t-only counts; route to the owning ledger lane |
| `LAYOUT` segtable assert | region no longer fits the iso sector window | a len/table change upstream of LAYOUT; read the op lines above it |
| `closed md5 != iso` with all ops green | a plane outside the six (new residue class) | byte-diff closed vs iso at the first divergent offset; file the census — do NOT add a blind splice |

Escalation: any phase-3 red → STOP, capture the output + the LOG tail;
the raw product is untouched (the swap is last).
