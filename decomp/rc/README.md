# RC resources — integration spec (ticket 004, session 23)

Owner note: the RCRes lane died at the 429 wall with all engineering done
but no readout; the CEO re-verified every artifact tool-side on resume
(2026-10-23) and wrote this spec from the proven outputs.

## Inventory (data/inventory.json)

Both EXEs fully censused — 17 (hh16) + 22 (unlock) resources, every row
carrying file_off / window_len / md5 of the extracted window:

| tag | 1 | 3 | 4 | 5 | 9 | 12 | 14 | 15 | total |
|---|---|---|---|---|---|---|---|---|---|
| hh16 | 2 | 5 | 1 | 3 | 1 | 2 | 2 | 1 | 17 |
| unlock | 2 | 9 | 1 | 3 | 1 | 2 | 3 | 1 | 22 |

Types: 1 CURSOR, 3 ICON, 4 MENU, 5 DIALOG, 9 STRINGTABLE-pool,
12 GROUP_CURSOR, 14 GROUP_ICON, 15 NAMEPOOL.

## Path B — byte-faithful emitter (rc_emit.py)

The resource TABLE and the tail WINDOW bank (`data/<tag>/*.bin`,
sector-aligned windows named `<type>_<NAME>_<ord>.bin`) re-render the
target file byte-exactly. CEO-verified after the lane death:

```
[hh16]   emitted TABLE 272 B  md5 3c081c0d…29 match=True
[hh16]   emitted TAIL  9728 B md5 87d71d2d…65 match=True  VERIFY PASS
[unlock] emitted TABLE 332 B  md5 6299c17d…67 match=True
[unlock] emitted TAIL 12800 B md5 abd04ff0…c9 match=True  VERIFY PASS
```

## Path B — real-candidate build (`rc_emit build`, ticket 003-task-rcmerge)

`merge` is the strip-inverse replay: it shifts everything after the table
slot by table_len bytes and is only self-consistent when the candidate's
body was ALREADY shifted by exactly table_len (the selftest input). A REAL
TLINK candidate needs `build TAG CAND OUT`, which keeps the body
sector-aligned:

1. insert the inventory-rendered TABLE at the degenerate NE+0x24 slot
   (NE+0x24/0x04/0x26/0x28/0x2A/0x2C surgery identical to `merge`);
2. re-sector-align the body start — pad absorbs table_len % sector, the
   segtable is remapped +ds sectors (measured: ds=1 on the widened
   45-seg skel43 candidates, body 0x400→0x600);
3. zero-pad to the target's ABSOLUTE tail sector (first_sector<<shift)
   and append the TAIL.

Because the TABLE bytes are the inventory render (entry off_sector values
are the target's absolute sector numbers), the tail MUST land at the
target's absolute sector — so the merged length equals the target's
(507,904 / 500,736 B) and both windows stay md5-equal to the target even
though the skeleton code differs. Landed + verified 2026-10-23 on the
widened-boot candidates (windows gated by `validate43.py rcgate`, see
RUNBOOK43.md Gate E); at the final code-complete cutover the same command
pair yields the byte-identical full file.

## Proven transforms (all CEO-re-run post-429)

`rc_emit.py selftest` strip→merge round-trips BOTH targets to their
exact md5s (hh16 7c91ab60…97, unlock 05ad1eb9…bc) — the cutover
transform (`merge CAND META OUT`) is proven, not just the verify.

## Path A — template class (rc_author.py)

MENU / DIALOG / ACCELERATOR / NAMEPOOL templates parse → render (.RC
text) → re-encode with round-trip OK for every named resource in both
EXEs (MENUBAR, ABORTPRT, PRINTING, TOLSETUP, MENUBARACCEL; pool
re-encode == extracted prefix both files). Anon/icon/cursor/group
windows have no template reconstruction — they ride path B windows.


## Integration decision (CEO)

Resources do NOT enter the TASM/BCC link. At the skel43 cutover the
build pipeline: (1) links the code-only NE, (2) merges the rc_emit
TABLE + window bank into the linked image — `rc_emit.py build TAG CAND
OUT` for real candidates (landed, ticket 003-task-rcmerge; `merge CAND
META OUT` remains the selftest strip-inverse), (3) the combined file
re-runs the `validate43.py rcgate` resource-tail gate (TABLE and TAIL
windows separately, ne_cmp-based). Path B is the carrier; path A exists
to make the template bodies auditable, not to replace the windows.
