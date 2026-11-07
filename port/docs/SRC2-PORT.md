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
