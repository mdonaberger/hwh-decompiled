# Ticket 006 — UNMAIN16.DLL annotation record (Unlock Hollywood script-engine DLL)

- **Phase:** 1 — Assets → RE-SCOPED 2026-10-10 (33n): ScriptHost seam — deferred with the
  UNLOCK.EXE shell
- **Depends on:** 004 (informs it) — but not the way the original premise claimed; see
  PREMISE CORRECTED
- **Creates:** annotation record only. No code is owed by this DLL; the original
  `src/util/resource_manager.cpp` rewrite premise is retracted below.
- **Source of truth:** `decomp/unmain16_raw.c` (~66 KB — read end-to-end in the 33n decode)
  plus the 33n export-table/asm decode (`/tmp/hh/unmain/`, volatile; every claim below is
  line-checked against the raw decomp).

## PREMISE CORRECTED (2026-10-10, wave 33n)

The original ticket premised UNMAIN16.DLL as "the resource manager loaded by UNLOCK.EXE …
owns the Windows-side loading of the Mac `.RF` resource forks … this ticket covers the
manager semantics: load order, caching, refcounts, failure behavior", and tasked aligning
the dumper's `rsrc.rs` against it. That premise is FALSE — a category error:

- Export-table decode: exactly **TWO exports** — `WEP @ 1000:00d1` and
  `_SCRIPTMAIN @ 1008:0056`. No open-fork / read-resource / release / cache entry points
  exist.
- **ZERO file I/O**: no OPENFILE/fopen-family call and no error strings anywhere in
  `unmain16_raw.c` (grep-verified in 33n).
- RF/resource loading lives **statically in HH16.EXE/UNLOCK.EXE seg 10a0**
  ('Couldn_t_find_spot_resource' / OPENFILE at hh16_raw.c:30772/39031 +
  unlock_raw.c:30577/38771) — never in this DLL.
- What UNMAIN16 actually is: the **Unlock Hollywood script-engine DLL** loaded by
  UNLOCK.EXE. `hwh-assets` remains the correct (and orthogonal) data-format port.
  Everything the original text claimed about resource managers, refcounts, or
  cache-eviction order is retracted; this note is their only remaining occurrence in the
  ticket.

## Verified decode facts (33n; line-checked against `decomp/unmain16_raw.c`)

- `_SCRIPTMAIN(info*, api*)` @ 1008:0056 — stores the caller's info far pointer →
  `DAT_1010_0fa6`/`DAT_1010_0faa` (decomp 2415-2416); if `*(api+8) == 0xFFFFFF84` calls
  `FUN_1008_108e(api)` (2419-2420), which fills the four engine callbacks
  api+0x14 = 1008:1060, +0x70 = 1008:0cd3, +0x74 = 1008:0d6d, +0x78 = 1008:0dea
  (2445-2452); then stamps the reply header api[0] = 0x6a, api[1] = 0x5c4
  (= 1476 B = 369 slots × 4 B — the 33m engine-API table size), api[2] = 0x7c,
  byte +0x28 = 0x41, +0x2a = DS selector 0x1008 (2422-2426).
- Dispatchers (WndProc-style; 33n asm decode): msg 0x3b7 / 0x3ea / 0x3ef / 0x3b8; msgs
  0xc8-0xcb forward to the host via the far pointer at info+0x400 (the pointer saved at
  `DAT_1010_0fa6`/`DAT_1010_0faa`).
- `WEP` @ 1000:00d1 — RTL cleanup (`FUN_1008_0027` unlock-segment + `FUN_1000_23d0`) then
  invokes the stored far-proc teardown hook (`DAT_1010_0041`/`DAT_1010_0043`) obtained by
  LibMain's GETMODULEHANDLE(0x1008,0x47)/GETPROCADDRESS pair (decomp 152-173, 93-97).
- LibMain — zeroes the 0xe2-byte state block at `DAT_1010_0fa6`, probes GETWINFLAGS, runs
  `FUN_1008_0000` (decomp 59-99). Seg 1008 holds only four functions in the raw decomp
  (0000 / 0027 / _SCRIPTMAIN / 108e); the dispatcher bodies at
  1008:1060/0cd3/0d6d/0dea are address-referenced only and come from the 33n asm decode.
- No UNMAIN16 function touches the `.RF` fork path; `hwh-assets` needs nothing from this
  DLL.

## Remaining work (re-scoped 2026-10-10 33n)

- [ ] **ScriptHost seam port** (`hwh-host::script`): a minimal two-export surface — the
      `_SCRIPTMAIN` handshake (info-ptr store; 0x6a/0x5c4/0x7c reply stamps; four
      1008-segment callbacks at api+0x14/+0x70/+0x74/+0x78) and the msg dispatchers
      (0x3b7/0x3ea/0x3ef/0x3b8; 0xc8-0xcb → host forward via info+0x400).
      **Deferred with the UNLOCK.EXE shell** (the 10b0 rows in PROGRESS.md are already
      `deferred`): MAIN16 gets engine services through its own `_SCRIPTMAIN` seam
      (FUN_1078_036d table, hwh-host::dispatch), so nothing in the unlock flow blocks the
      recomp.
- [ ] OPTIONAL engine-core fidelity for the unlock flow: decode the four dispatcher msg
      IDs (0x3b7/0x3ea/0x3ef/0x3b8) to named roles. No other subsystem depends on it.

## DROPPED (premise-false, 2026-10-10 33n)

- rsrc.rs alignment / manager-semantics extraction (the entire original task list): the
  DLL has no manager to align against; `hwh-assets` stands on the dumper evidence as
  before — ticket 004's data-format port is unaffected.
- `src/util/resource_manager.cpp` rewrite: premised on this DLL owning resource
  semantics; no annotation is owed from UNMAIN16 and the stub is untouched here (its
  disposition belongs to whoever owns the fork-loading semantics, tickets 004/005).
- "Mark the UNMAIN16 rows matched": there is exactly one row (— | UNMAIN16), rewritten in
  PROGRESS.md in 33n.

## History

- 2026-10-08 — ticket opened under the (later corrected) premise: end-to-end read of
  `decomp/unmain16_raw.c`, rewrite of the annotation stub, alignment findings feeding
  tickets 004/005.
- 2026-10-10 (33n) — export-table decode + raw line-check (2 exports, zero file I/O,
  script-engine handshake): premise corrected (see PREMISE CORRECTED), tasks re-scoped to
  the ScriptHost seam + optional msg-ID decode, old alignment task dropped. Ticket kept
  as the UNMAIN16 annotation record.

## Verification (for checker)

```bash
# retracted terms may appear ONLY inside the "PREMISE CORRECTED" section:
# run the retracted-terms grep named in this ticket's acceptance criteria —
# every hit must fall inside "PREMISE CORRECTED" only
grep -c '_SCRIPTMAIN\|WEP' tickets/006-unmain16-annotation.md   # decode facts present
grep -n 'UNMAIN16' recomp/PROGRESS.md                           # row reads per 33n
```

## Checker notes

The annotation record now documents what the DLL IS (script-engine handshake + teardown),
not what it was guessed to be. The checker should confirm every "Verified decode facts"
line against `decomp/unmain16_raw.c` (line ranges cited inline), confirm the PROGRESS.md
row matches this record, and confirm no `src/` or `recomp/crates/` file was touched by
this ticket.
