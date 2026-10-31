# RUNBOOK43.md — skel43 first-boot runbook (the gate link)

Ticket 004, org 20261022-1903. Kit: `src2/skel43/` → staging
`work/SKEL43`, batch `D:\SKEL43.BAT`. Widening of the boot-proven
`src2/twin/` gate link (DGDGATE.BAT + DGH16/DGUNL, boot 4 gate-green)
per hh16-ord43-spec §7. **NO BOOT ran from this lane** — the CEO owns
every boot; every number below is host-measured this session from
`iso_extract/*.EXE` + the boot-4 twin artifacts `work/TWIN/*` (real
tool output quoted in the evidence column of the lane readout).

Because the gate-link inputs are the twin kit verbatim (same 5 TUs,
same C0W, same DEF content, same /Tw cell shape), the **predictions for
the skel43 first link are the boot-4 twin measurements** — content-
identical inputs must render content-identical outputs. Any deviation
from the tables below at the first boot is a kit bug, not a target
gap (the target-vs-skeleton deltas are the ones called out as such).

> **WIDENED KIT (ticket 003-task-skel43-widen, 2026-10-22):** the kit
> now wires SEG40C/SEG41C (the first REAL segments). The §3/§4
> trajectory tables below describe the gate-link milestone ONLY; for
> the next boot use the widened predictions in
> `src2/target/skel43-widen-2026-10-22.md` §6 (nseg 44, SEG40C 15,716
> EXACT @ ord 40, SEG41C 3,128 EXACT @ ord 41 HH16 / 1-B cushion UNL,
> CWL rows 42/43, DGROUP auto-last @ 44 with content unchanged; Gate B
> 61/57 and Gate D unchanged). Staging + host validation already ran
> green this session; the boot window proceeds exactly as §2 says.
>
> **UN-41 LANDED (ticket 002-task-unlock41, 2026-10-22):** S41CU
> retired from the UNL link - the four UNLOCK ord-41 cells own SEG41C
> (3,128 EXACT in BOTH EXEs now). The UNL ord-41 row above is
> superseded by `src2/target/unlock41-2026-10-22.md` §5 (DGUNL seg 41
> = 3,128 100%/0-div, all other rows unchanged: nseg 44, Gate B 57,
> Gates C/D per that doc). Everything else in this note stands.

## 0. Standing rules for this window

- NO VM from the kit lanes; `RUN43.SH` is CEO-run.
- No git commits. No edits outside `src2/skel43/` (kit) +
  `work/SKEL43*` (staging products).
- CRLF law: the staged batch is CRLF (`work/SKEL43.BAT`); repo copies
  stay LF. 8.3 names; 126-col lines; md5 manifest at stage time.
- TLINK `/Tw /c /m`, out `.EXE`; libs IMPORT+CWL+MATHWL, **no
  CRTLDLL** (the EXE RTL rides CWL).

## 1. Pre-flight (host, before RUN43.SH)

| # | command | expected |
|---|---|---|
| P1 | `sh src2/skel43/STAGE43.SH` | `8.3 audit: all staged bases legal`, `126-col audit: clean`, md5 manifest printed, no `DEF DRIFT` |
| P2 | `python3 src2/skel43/validate43.py` | `batch clean: ... path checks resolve host-side (3 RSPs: ...)` + `objs clean: 117 OBJs, 503 EXTDEF + 335 PUBDEF names, no per-cell EXTRN∩PUBLIC` + a `log:` verdict (see below) — hardened per ticket 003-task-rcmerge |
| P3 | `python3 src2/tools/dgroup_fixups.py targets --iso iso_extract` | exit 0 (L1–L6 target-side truth; 144/140) — measured this session |

P2 log-gate semantics: any `FAIL`/`Fatal`/`Error`/`NO-STAGE` line in the
boot LOG (`work/SKEL43.LOG`, TASM's `Error messages: None` summary
excluded) fails the gate — RUN43.SH deletes the LOG before booting, so a
post-boot run judges the new boot. The ARCHIVED widen-boot LOG carries 8
known TLINK `Error: Op7_... duplicated` lines (the EXT43 scaffold publics
`@Op7_{0126,0177,0225,0ed2}$qnv` colliding with the now-landed real cells
— p2-mass2 lists those four as real publics of ←13/14/15), so a pre-flight
against the stale LOG reports them; that is the gate being honest, and the
EXT43 slim-down is a CEO call, not a kit edit. `validate43.py objs` and
`validate43.py log [PATH]` run the two new gates standalone.

## 2. Boot (CEO)

`sh src2/skel43/RUN43.SH` — restages (P1), kills zombies, then runs the
**FP-HINT TWO-PHASE WINDOW (readout 079)**:

1. **Phase 1** — boots dosbox-x with `dosbox-x-s43.conf` (mount set =
   s27's: C=win31/Win, D=work; `WIN.COM D:\SKEL43.BAT`); S43.BAT runs
   BCC + TASM ONLY and stops at the phase gate (LOG line
   `S43-COMPILED`; TMO 900 s).
2. **Host window** — RUN43.SH runs
   `python3 src2/skel43/fp_sidecar.py --work work/SKEL43/OBJ`
   (the 438 x87 FP-hint EXTDEF+FIXUPP sidecars, manifest
   `fp_sites.json`; any rc != 0 aborts — F-INJ).
3. **Phase 2** — stages `S43LINK.GO`, boots again; S43.BAT jumps to
   `:link` (TLINK cells), polls `S43-DONE`, reaps, greps
   `FAIL|Fatal|Error|NO-STAGE`, removes the GO flag, lists outputs,
   echoes the gate battery.

Expected LOG shape (DGDGATE.BAT twin form): `S43-START`, five `CC-*`
silent (no FAIL lines), TASM-C0W silent, `S43-COMPILED`, then (phase 2
LOG) both `LNK-*` silent, `S43-DONE`; `S43DONE.FLG` + `HH16.EXE` +
`DGUNL.EXE` + both `.MAP` in `work/SKEL43/`. Twin reference: the 5-TU
cell built well inside a 600 s window; 900 s is generous. F-FP boot
predictions (readouts 079 §5 + 084 + 091): seg-1 `--ord 1` alg3 count
= 219 band records (+73 head at step 5), tgtA distribution {5:187,
6:16, 3:11, 4:4, 2:1} with tgtB = 0 on every band row, H≡U diff EMPTY.
Boot-9 pins (091 — the ABSOLUTE definedness law; boots 7/8 falsified
the relative forms): the sidecar EXTDEFs carry the FI*QQ hint names
RESOLVED TO FRAME-0 ABSOLUTE PUBDEFs (FISRQQ 00632h / FICRQQ 00e32h /
FIERQQ 01632h / FIDRQQ 05c32h / FIWRQQ 0a23dh — the canonical Borland
frames; tA = ((abs >> 11) & 7) + 2 reproduces the iso t1 exactly),
synthesized by fp_sidecar.py into the staged H0000583/U0000583 OBJs at
window time (the ten provider stems keep only the @OpN_0000 mints).
Expected: zero `Fixup overflow` rows in both MAPs; seg-1 LEN 21,366
EXACT on BOTH EXEs (= the iso LEN); `fixdiff --ord 1` equal = 221
(219 band + the 2 pre-#7 equals), DELTA +104; ne_cmp floor stays
41/43 ×2 (seg-1 FLAGS 0x1d50!=0xd00 + first-diff +0x1 = the standing
F1 plane; seg-43 unchanged).
Boot-#10 pins (readout 095): seg-43 = **36,562 EXACT both EXEs**
(the C0W _FPSEG/__FPVector +4 suppressed host-side at window time) →
**ne_cmp 42/43**; all #9 results persist (219 band rows, five Abs
FI*QQ, 0 overflow, modrefs 7v7). seg-1 stays 19,697 this boot — its
21,366 EXACT (43/43) is the step-5 head wave (the [0x1a4,0x9f7) plane,
2,131 B + the 73 head rows, has no owner cells yet; tiling table in
readout 095 §1-2).

## 3. Gate A — NE header (structure)

Copy out first:
```
mkdir -p /tmp/s43out && cp ~/.cache/hh-borland/work/SKEL43/{HH16.EXE,DGUNL.EXE,HH16.MAP,DGUNL.MAP} /tmp/s43out/
python3 src2/tools/ne_cmp.py iso_extract/HH16.EXE /tmp/s43out/HH16.EXE
python3 src2/tools/ne_cmp.py iso_extract/UNLOCK.EXE /tmp/s43out/DGUNL.EXE
```

**Must-match structural fields** (target == skeleton on both EXEs;
all measured this session on the boot-4 twins):

| field | value (both EXEs) |
|---|---|
| linkver | (7, 1) |
| align | 9 (byte at NE+0x32) |
| heap | 0x1000 |
| stack | 8192 |
| entry | CS:IP 0001:0000 — raw NE+0x14/0x16 words `0000`,`0001` (ordinal in the high word of the NE+0x14 dword; target renders the identical two words) |
| SS ordinal | NE+0x1A = the auto-data ordinal (4 skeleton / 43 target), SP 0 |
| autodata | LAST ordinal (4 of 4; target 43 of 43) |
| DGROUP seg flags | 0x0D51, minalloc == slen |
| code seg flags | 0x0D00 (skeleton's CWL bands; target app bands 0x1D50) |

**Skeleton-trajectory fields** (expected DIFF at this milestone; these
values are the predictions — a mismatch is a kit bug):

| field | HH16.EXE predicted | DGUNL.EXE predicted | target |
|---|---|---|---|
| nseg | **4** | **4** | 43 |
| modrefs | **2** | **2** | 7 |
| file size | **39,544** | **37,406** | 507,904 / 500,736 |
| seg 1 len | 11,609 (0x0D00) | 11,609 | 21,366 (0x1D50) |
| seg 2 len | 14,032 (0x0D00) | 14,032 | 6,085 / 179 |
| seg 3 len | 3,128 (0x0D00) | 3,128 | 11,255 (0x1D50) |
| seg 4 = DGROUP len | 4,750 (0x0D51, minalloc 4,750) | 2,644 (0x0D51, minalloc 2,644) | 36,562 / 34,234 |

Predicted `ne_cmp` print shape (measured target-vs-twin this session):
`target HH16.EXE: 507904B linkver=(7,1) segs=43 modrefs=7` /
`cand HH16.EXE: 39544B linkver=(7,1) segs=4 modrefs=2`, segs 1–4
`DIFF LEN` rows with the lens above, segs 5–43 `MISSING on one side`,
seg-1 `first-diff +0x47` (the C0W clear-loop immediates; bytes
identical up to there). That print is the skeleton PASS.

## 4. Gate B — DGROUP fixups (the 61/57 → 144/140 law)

```
python3 src2/tools/dgroup_fixups.py exe /tmp/s43out/HH16.EXE
python3 src2/tools/dgroup_fixups.py exe /tmp/s43out/DGUNL.EXE
python3 src2/tools/dgroup_fixups.py targets --iso iso_extract   # must stay exit 0
```

Predicted (measured on the boot-4 twins this session, exit 0 both):

| | HH16.EXE | DGUNL.EXE | target law (L5) |
|---|---|---|---|
| fixup count | **61** | **57** | 144 / 140 |
| slen | **4,750** | **2,644** | 36,562 / 34,234 |
| flags | 0x0D51 | 0x0D51 | 0x0D51 |

- Trajectory: 61→144 (Δ83 in-seg POINTER cells land with the §2 block
  walls) and 57→140 (Δ83, the shared set) — the gate-link's 61/57 is
  the spec §7.3 step-5 "skeleton intermediate".
- L1–L4 must hold (no pre-image reloc block; stype-3 pointer class;
  every site renders `ff ff` + `00 00`; near-qualified initializers
  are NOT sites). The DGREC.CPP near-qualified self pointers are the
  L4 canary: if they regress to far, five stype-3 records appear and
  the count overshoots.
- Twin Δ decomposition (must reproduce): 61−57 = 4 = dgDdeP1..P4
  (THEATRIX_H_SOVFS 0x01C2/0x01C6/0x06FA/0x06FE); 4,750−2,644 = 2,106
  = 1,808 DGD* _DATA (264 zero + 8 + 1,328 pool1 + 8 + 200 pool2) +
  298 DGD* _BSS (2 head + 296 buf).

## 5. Gate C — MAP rows + _BSS checks (spec §7.3 step 6)

Predicted `HH16.MAP` segment block (verbatim = boot-4 DGH16.MAP):

```
0001:0000  2D59H  _TEXT    CODE
0002:0000  36D0H  _TEXTB   CODE
0003:0000  0C38H  _TEXTC   CODE
0004:0000  0000H  _FARDATA FAR_DATA
0004:0000  0000H  _FARBSS  FAR_BSS
0004:0000  0024H  NULL     BEGDATA
0004:0030  107CH  _DATA    DATA
0004:10AC  0004H  _FPSEG   DATA
0004:10B0  0000H  _CVTSEG  DATA
0004:10B0  0000H  _SCNSEG  DATA
0004:10B0  0000H  _CONST   CONST
0004:10B0  0012H  _INIT_   INITDATA
0004:10C2  0000H  _INITEND_ INITDATA
0004:10C2  0006H  _EXIT_   EXITDATA
0004:10C8  0000H  _EXITEND_ EXITDATA
0004:10C8  01C6H  _BSS     BSS
0004:128E  0000H  _BSSEND  BSSEND
```

Predicted `DGUNL.MAP` deltas from the above: `_DATA 0004:0030 096CH`,
`_FPSEG 0004:099C`, `_INIT_ 0004:09A0`, `_EXIT_ 0004:09B2`,
`_EXITEND_/_BSS 0004:09B8`, `_BSS 009CH`, `_BSSEND 0004:0A54`.

The `_BSS` checks (each is a named gate):
1. **_BSS starts at the DGD* row**: `dgDdeHead` lands at BSS+0
   (DGMAIN.C is the zero-DGROUP pure entry and rides before it), so
   `_BSS` begins immediately after `_EXIT_`/`_EXITEND_` at
   0x10C8 (HH) / 0x09B8 (UNL).
2. **_BSS length**: 0x1C6 = 454 = 156 (C0W+CWL uninitialized) + 298
   (DGDDE `dgDdeHead[2]` + `dgDdeBuf[296]`, the Δ298 cluster) —
   HH; UNL 0x9C = 156 (whole-TU absence of the DGD* set).
3. **_BSSEND == DGROUP slen**: 0x128E = 4,750 (HH) / 0x0A54 = 2,644
   (UNL) — the BSS-zeros-are-file-bytes / minalloc==slen law.
4. **C0W clear-loop immediates** (read seg-1 bytes at file
   offset(seg1)+0x47): predicted
   - HH16.EXE: `33 c0 1e 07 bf c8 10 b9 8e 12 2b cf fc f3 aa`
     (BeginBSS 0x10C8, EndBSS **0x128E**)
   - DGUNL.EXE: `33 c0 1e 07 bf b8 09 b9 54 0a 2b cf fc f3 aa`
     (BeginBSS 0x09B8, EndBSS 0x0A54)
   - target HH16: `bf b6 4e b9 d2 8e`; target UNLOCK: `bf c8 46 b9 ba 85`.
   Measured this session on both boot-4 twins. NOTE the erratum: the
   `DGDDE.CPP` head comment quotes DGH16 EndBSS as 0x1164
   ("b9 64 11"); the real boot-4 image renders `b9 8e 12` — the DGD*
   BSS merges into the SAME _BSS segment after C0W's contribution, so
   C0W's EndBSS label resolves to the FULL segment end. The Δ298 law
   itself is unaffected (454−156 = 298; 0x1164−0x10C8 = 0x9C = 156 =
   the UNL-side C0W-only span). Filed for the CEO to route.

## 6. Gate D — block-1 window (the standing regression)

```
python3 - <<'PY'
import struct
def seg(p, o):
    d = open(p, 'rb').read(); e = struct.unpack_from('<I', d, 0x3C)[0]
    st = e + struct.unpack_from('<H', d, e+0x22)[0]
    s, l = struct.unpack_from('<HH', d, st + (o-1)*8); return d[s<<9:(s<<9)+l]
t = seg('iso_extract/HH16.EXE', 43); c = seg('/tmp/s43out/HH16.EXE', 4)
w = slice(0x00B8, 0x07CA)
print('block-1 window:', len(t[w]), 'B, differ',
      sum(x != y for x, y in zip(t[w], c[w])))
PY
```
Predicted: `block-1 window: 1810 B, differ 0` — re-measured green this
session against the boot-4 twin (the Theatrix head block [0x00B8,
0x07CA) 264+8+1,328+8+200 = 1,808 _DATA B + the C0W CGFail dw 2 B).
This window must hold byte-exact at every skel43 milestone; it is the
first thing the widening lanes re-check.

## Gate E — RC resource tail (post-merge; ticket 003-task-rcmerge)

The path-B cutover (src2/rc/README.md integration law): resources ride the
linked image via `rc_emit build`, never the TASM/BCC link. After the boot
gates green, merge the real candidates and gate the windows:

```
mkdir -p src2/rc/out
python3 src2/rc/rc_emit.py build hh16   .vm/work/SKEL43/HH16.EXE  src2/rc/out/HH16.EXE
python3 src2/rc/rc_emit.py build unlock .vm/work/SKEL43/DGUNL.EXE src2/rc/out/DGUNL.EXE
python3 src2/skel43/validate43.py rcgate
```

`build` inserts the inventory-rendered TABLE at the candidate's degenerate
NE+0x24 slot, re-sector-aligns the body (+ds segtable remap; ds=1 for the
current widened 45-seg candidates: body 0x400→0x600), pads to the target's
ABSOLUTE tail sector and appends the TAIL. The TABLE bytes are the
inventory render, so the resource entries' off_sector values stay the
target's absolute sector numbers — the tail therefore lands at the
target's exact sector and the merged file length equals the target's
(507,904 / 500,736 B). Note `merge` (the selftest strip-inverse) is NOT
usable on a real candidate: it shifts the body by table_len bytes without
re-aligning; `build` is the real-image transform.

Expected rcgate output (measured on the widened-boot candidates,
2026-10-23):

```
RC-GATE hh16 TABLE 272 B @ 0x238 md5 3c081c0db9f0c6cd9b64815762841329 == target 3c081c0db9f0c6cd9b64815762841329 PASS
RC-GATE hh16 TAIL 9728 B @ 0x79a00 md5 87d71d2d84c86362fd54f88a44d2a6c5 == target 87d71d2d84c86362fd54f88a44d2a6c5 PASS
RC-GATE unlock TABLE 332 B @ 0x238 md5 6299c17dbccedc6d8b7e7cf7f3eeb167 == target 6299c17dbccedc6d8b7e7cf7f3eeb167 PASS
RC-GATE unlock TAIL 12800 B @ 0x77200 md5 abd04ff022f428399c0096d70261edc9 == target abd04ff022f428399c0096d70261edc9 PASS
```

Any FAIL (or a missing `src2/rc/out/*.EXE`) exits 1. The gate is
ne_cmp-based: images are parsed/NE-validated by `src2/tools/ne_cmp.py`.
At the FINAL cutover (43-seg code-complete link) the same command pair
runs; the full-file md5 then also equals the target's (the current
skeleton code differs, so only the windows gate here).

## Gate F — EXE-plane close (phase 5, ExeTail lane 2026-10-31)

After the BRC binds (phases 3/4) the boot products are 43/43
segment-byte-equal with LENGTH-EQUAL tails; exactly three residue
classes hold the file md5 off the iso (per-byte evidence in
`/tmp/ethandoff/`):

1. **G-512** (both EXEs): TLINK's compact 144-B stub (NE@0x90) vs the
   target's 592-B stub (NE@0x250) = 448 B + the 64-B pad-grid effect
   (pad law = to `align_up(nonres_end)+0x200`; cand pad 925 B v iso
   989/957 B) → first body sector 4 v 5, segtable soffs −1, rsrctab
   offSectors −1, tail 0x200 low (0x79200/0x76800 v 0x79400/0x76a00),
   size −512 B. The DOS bind path is structurally capped below the
   592-B stub (readout 020 G4).
2. **NE+0x38**: BRC writes 3, the 1996 link left 4 (both EXEs;
   +0x3A ties at first_resource_sector−4).
3. **Vendor row-ORDER law planes** (SEGFIX class): all 43 inline
   relocation tables record-count-tie but row order = the 1996 linker's
   FIXUPP encounter order (144 §5 impossibility). The seg-43 slice IS
   the ne_cmp tail drift (HH16 329 B, UNLOCK 426 B; multiset-equal
   records, 1/144 and 1/140 position-equal); segs 1–42 slices ride
   between segment images (invisible to per-seg data compares).
   Resource DATA: zero diffs — the BRC content law holds end-to-end.

`RUN43.SH` phase 5 runs `python3 src2/skel43/exe_close.py --work
$WORK/SKEL43` (rc != 0 = XCLOSE abort): per tag, `rc_emit rebind`
closes every window md5-gated (stub transplant + absolute-tail pad +
SEGFIX/HEADLAW/FIXLAW poses + the +0x38 row), gates md5 == iso AND
ne_cmp 43/43 + tail full-match at EQUAL tail_start, then swaps
in-place (tmp+rename; idempotent — re-runs short-circuit, rebind of a
closed image reproduces it byte-exact). Expected:

```
[close hh16]   HH16.EXE  CLOSED: ... md5 7c91ab60465478e6d21c131fcfa76497 == iso
[close unlock] DGUNL.EXE CLOSED: ... md5 05ad1eb9e04ccbb49fbef1b81a0353bc == iso
```

The Gate E rebind pair (into `src2/rc/out/`) still runs on the CLOSED
products — idempotence proven (segfix 42/42 equal, ds=0, round-trip
OK). Failure-tree row: `FATAL: EXE-plane close failed (XCLOSE)` → a
rebind gate refused (count word / blob md5 / tail base); read the
rebind assert line, do NOT iterate inside the window — the raw product
is untouched (the swap is last).

## 7. Optional smoke (NOT this boot)

The QEMU loadgate (`~/.cache/hh-borland/qemu/src/loadgate.sh`,
SYSTEM.INI shell= form) — the twin-shaped skeleton NEs already proved
LAUNCHING→RC-0 there; run once per kit milestone, not per boot (spec
§7.3 step 7).

## 8. Failure tree (first-boot)

| symptom (LOG/gate) | root cause class | first move |
|---|---|---|
| `NO-STAGE` | staging didn't run/finish | rerun P1; diff the md5 manifest vs §1 P1 output |
| `FAIL CC-*` (a TU's OBJ absent) | BCC died on that TU | read the BCC block above the FAIL in SKEL43.LOG; the tuple is boot-proven — suspect staging corruption (md5) or a kit-edit typo; DO NOT edit twin sources |
| all five `FAIL CC-*` + BCC banner error | RSP shape (CRLF/126-col) or -I drift | `validate43.py`; re-stage |
| `FAIL TASM-C0W` (`Unable to open input file RULES.ASI` class) | INC cwd law broken | check `work/SKEL43/INC/RULES.ASI` staged (P1 manifest); the batch's `cd D:\SKEL43\INC` intact |
| `FAIL LNK-H16` `Undefined symbol _main` | DGMAIN not linked / OBJ order broken | S43H16.RSP order must be C0W, DGMAIN, DGDDE, DGDDS, DGDDT, DGREC (S1 matrix); never drop DGMAIN |
| `FAIL LNK-H16` `Undefined symbol WINMAIN` | DGMAIN.C missing from S43CMP.RSP | re-stage; kit RSP = twin DGCMP.RSP with D:\TWIN→D:\SKEL43 only |
| `Fatal: .def (n): Syntax error` at link | full-DEF cell dead (boot-proven green — would be corruption) | control per spec §7.1: DGSIMPLE.DEF is staged; re-adding B-class cells is a CEO call, not a kit edit |
| marker absent, no FAIL lines | Windows never reached/finished the batch | tail `SKEL43.LOG`, `/tmp/dbx-s43.log`; conf mount set (s27 clone); zombie reaper ran |
| Gate A: any must-match field off | header drift = kit bug | diff S43H16.RSP vs twin DGH16.RSP token-for-token (only D:\TWIN→D:\SKEL43 may differ) |
| Gate B: count ≠ 61 | extra far inits (L2/L3 sites) or L4 regression (near→far) | the overshoot records' soffs name the TU; DGREC selfs are the canary |
| Gate B: slen ≠ 4,750 | a TU grew DGROUP | DGMAIN must stay zero-contribution (pure entry); DGD* sizes are fixed by the twin sources |
| Gate C: _BSS row ≠ 0x10C8/0x1C6 | BSS contributors moved | OBJ order in S43H16.RSP; DGDDE declares head→buf in that order |
| Gate D: differ ≠ 0 | head regression | re-run the twin link control (`work/TWIN` artifacts untouched) to isolate kit vs source; check C0W CG block position (the 0x00B8 anchor) |
| `dgroup_fixups.py targets` nonzero | target-side truth moved (shouldn't) | stop; file to the CEO — never "fix" the checker |
| Gate E: rcgate FAIL on TABLE | rc_emit build didn't run / inventory drift vs banked data | re-run the two `rc_emit build` commands; `rc_emit verify TAG iso_extract/<T>.EXE` must stay PASS |
| Gate E: rcgate FAIL on TAIL only | merged EXE corrupted post-build, or body+fixups overran the tail sector | rebuild to a fresh path; check `build` printed `pads` both nonzero-nonnegative and the tail sector `@ 0x79a00`/`0x77200` |
| `validate43.py objs` finding | a staged cell EXTDEF-demands a name it also PUBDEF-defines (per-cell law broken) | the named OBJ violates the EXTRN∩PUBLIC law — route to the owning wire lane; never "fix" by editing the OBJ |

Escalation: any gate red → STOP, capture the command output + the LOG
tail into the readout; do not iterate inside the window.

## 9. After the gate greens

The kit widens one band at a time (spec §7.5): each new ord carries its
DGROUP owner statics in §2 block order so walls and segment land
together; M5′ (`-WS` vs `-WD`/`-WE` A/B) rides the first REAL app
segment (ord 28, or ord 3 if it lands first). The 61/57 → 144/140 and
4,750 → 36,562 / 2,644 → 34,234 trajectories are the widening's
scoreboard; Gate D must hold at every step.
