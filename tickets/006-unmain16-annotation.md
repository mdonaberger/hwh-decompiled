# Ticket 006 — Reconstruct UNMAIN16.DLL resource-manager annotation

- **Phase:** 1 — Assets (unblocks resource semantics used by logic + host)
- **Depends on:** 004 (informs it; can proceed in parallel)
- **Creates:** real content for `src/util/resource_manager.cpp` (currently a 1-line stub)
- **Source of truth:** `decomp/unmain16_raw.c` (~66K chars — the smallest binary, feasible to read fully)

## Background

UNMAIN16.DLL ("UnMain", 26 KB) is the resource manager loaded by UNLOCK.EXE; it owns the
Windows-side loading of the Mac `.RF` resource forks — the map format, lookup, handle
semantics, and error paths the engine relies on. **Every other subsystem has an
annotated decompilation under `src/`; this one is an empty stub.** Before the recomp's
resource layer is frozen (tickets 004/005 already port the *data formats* from the
dumper; this ticket covers the *manager semantics*: load order, caching, refcounts,
failure behavior), the annotation must exist so porting decisions cite evidence.

This is a reference-artifact ticket: it edits `src/` under the repo's explicit
allowance ("treat as read-only unless explicitly updating annotations").

## Tasks

- [ ] Read `decomp/unmain16_raw.c` end-to-end; identify the exported functions (the DLL
      is small — expect a handful of exports: init, open-fork, read-resource, release,
      maybe a cache).
- [ ] Rewrite `src/util/resource_manager.cpp` following the repo's annotation header
      style (binary, segment, offset, key exports — see any other file in `src/util/`):
      cleaned-up function bodies with commentary on:
      - the `.RF` map parsing (how it differs from / matches the dumper's `rsrc.rs`),
      - resource lookup semantics (type + id → data; what happens on miss),
      - any refcount/cache behavior and its eviction order (bit-perfect failure paths
        depend on allocation order),
      - error strings/paths (preserve them verbatim — they're behavior).
- [ ] Update `recomp/PROGRESS.md`: mark the UNMAIN16 rows `matched` or add rows for the
      exports found, pointing at the annotation.
- [ ] Write findings that affect tickets 004/005 as notes in this file's PR/commit
      message AND, if they change the Rust port's behavior, land those changes here
      (this ticket may modify `hwh-assets` to align semantics).

## Acceptance criteria

1. `src/util/resource_manager.cpp` is a real annotated decompilation (≥ 100 lines),
   header style matching sibling files.
2. Every function in `unmain16_raw.c`'s export table is represented or explicitly
   accounted for as inlined/trivial.
3. Any discrepancy between the manager's actual behavior and the dumper's `rsrc.rs`
   assumptions is either fixed in `hwh-assets` or documented as N/A-for-data-only.

## Verification (for checker)

```bash
wc -l src/util/resource_manager.cpp            # no longer a stub
grep -c FUN_ src/util/resource_manager.cpp     # annotated functions present
```

## Checker notes

This is the repo's one documentation gap — the checker should compare the annotation
against the raw decomp for the top 3 functions by length and confirm error strings are
copied verbatim (search the raw for string literals and check they appear in the
annotation). Confirm no unrelated `src/` files were touched.
