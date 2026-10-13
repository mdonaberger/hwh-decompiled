# PAUSE-RESUME — Hollywood High recomp

Written 2026-10-13 at a clean stopping point (wave 18 complete, suite 299/0, all gates green).
Read this top to bottom, then verify the environment, then resume the loop.

## Mission

Byte-identical reimplementation of **Hollywood High** (1996 Win16/Mac multimedia game) in Rust under `recomp/`, verified against golden VM captures. Standing user instruction: **continue the loop autonomously** — fan out subagents (ultrawork-* agents, ≤10 concurrent), treat ASM/decomp code (`decomp/*.c`) as the base of truth for every question, land one law per lane, gate every change.

## CRITICAL: post-reboot environment (check these first)

1. **Rust toolchain**: homebrew rust 1.96.0 is **dyld-broken** (LLVM 23.1.3 upgrade). ALL builds/tests must go through the rustup toolchain with a clean PATH:
   ```
   cd recomp && env -u RUSTC PATH="/Users/mitch/.cargo/bin:/usr/bin:/bin" /Users/mitch/.cargo/bin/cargo +stable test --workspace
   ```
   Last full run: **299 passed / 0 failed** across 22 suites. Plain `cargo` resolves to the broken homebrew binary — the `env -u RUSTC PATH=...` prefix is mandatory.
2. **The VM is DEAD** (reboot killed pid 45479). It ran macOS 9 under QEMU with `-snapshot` (the game unlock was ephemeral). All golden captures survive on disk; the unlock does NOT. Relaunch per `recomp/docs/golden-capture.md` §1 (CORPUS.iso, QMP-only input on wedged VMs, ≤2fps screendumps, T14-T18 traps documented there). No new VM captures are needed for the current queue — only if a new lever requires fresh golden evidence.
3. **Agent pool**: Z.ai agents have 5-hour usage limits (429 code 1308). When agents 429, work directly in the main session.

## Current state (all numbers verified with receipts)

### Corpus metrics (frozen baselines in `golden/baselines/`)

| Play | MAE | Pairs | Note |
|---|---|---|---|
| bioclass | **7.7410** | 1689 | Floor fully decomposed (see below) |
| demo | **4.8894** | 181 | |
| 005 | **7.4864** | 281 | 6.6899 @353 full-clamp |
| philned | **6.5500** | 506 | Post wave-18 CelBlink (was 6.59) |
| jjfood | **10.7200** | 435 | 0 skipped |

### Ledger (`recomp/PROGRESS.md` header)

**72.5% landed (50/69; 98.0% of non-deferred)** — matched 22, ported 23, no-op 3, porting 1, todo 0, deferred 18. Recount after every gate turn:
```
python3 -c "import re; from collections import Counter; rows=[l.split('|')[5].strip() for l in open('PROGRESS.md') if re.match(r'^\| (FUN_|— )', l)]; c=Counter(rows); n=len(rows); landed=sum(v for k,v in c.items() if k in ('matched','ported','no-op')); print(f'{landed}/{n} = {landed/n*100:.1f}%')"
```
(from `recomp/`)

### Bioclass floor — CLOSED (wave 18)

7.7410 decomposes as: recorder tone **49.2%** + capture chain **14.1%** + caption in-band **2.7%** + remainder **34.0%**. The remainder is the **well-band registration floor** (capture-chain geometry dy −2..−4, chain-dependent across boots) plus diffuse sub-pixel raster divergence. The Exit-panel (metric MAE 11.8) and film-reel (12.6) constant structures were decoded: the engine composites MAIN.RF 961 at (0,273) 640×72 + 962 at (0,344) 640×117 via MAIN16 seg 54 SetImage pushes; **our render replicates it at MAE 0.000** — our chrome is byte-exact; the divergence is chain geometry (modeling it into the render is barred by sealed rulings). **Zero code-addressable divergence remains in the bioclass surface.**

## Wave 18 (just landed — context for what follows)

- **BgXFill law** (end of wave 17): engine blits the 500-wide backdrop **1:1 at canvas (70,21)**; we had stretched 500→502 at x=69. One line in `player.rs:823`; all five plays improved; all baselines re-frozen. Hid for 13 waves because prior metrics ran at 250×125 (sub-pixel).
- **BioFloor**: floor decomposition refreshed at 7.7410 (verdict: NOT capture-floor-dominated → then Chrome961 named the structures to the chain floor). Cert doc §2 amended.
- **Chrome961**: FLOOR disposition (no code change). Python replica of MAIN.RF parse + Im08 decode + clut-999 realize == render MAE 0.000.
- **CelBlink**: **Phil (cast body 4) is a per-element face-piece composition** — eyes (Im08 4119), snout (4130), head/torso composited as independent pieces at measured TLs. Landed pristine-idle overlay in `player.rs` (guard: `!speaking && !slot_talk && mood==0 && pose==1`; pose inits to **1**, not 0). philned 6.59→6.55. 2 new hwh-host tests. **OPEN**: Artie's head/torso base cel matches NO extracted art (best NCC 0.38-0.80 across 4101-4199 + ACTORS1 17xx) — multi-piece stack from an unextracted source.

## Exact commands

### Suite gate
```
cd recomp && env -u RUSTC PATH="/Users/mitch/.cargo/bin:/usr/bin:/bin" /Users/mitch/.cargo/bin/cargo +stable test --workspace
```

### Corpus metric (per play)
```
cd recomp && ./target/release/goldendiff --vm-manifest ../golden/macos9/sessions/<play>/vm_manifest.tsv <render-frames-dir> --crop-golden 316,84,957,539 --cache target/gd-cache --out ../golden/baselines/<play>.perframe.txt
```
Plays: `user-corpus-captures/<play>/` (005-lut, philned, jjfood); compare against existing `golden/baselines/<play>.perframe.txt` — must be byte-identical unless a law-backed change re-freezes.

### bioclass gate
```
cd recomp && ./target/release/goldendiff target/gd-render-bioclass/frames ../golden/macos9/sessions/original-bioclass/frames --start 396 --cache target/gd-cache --crop-golden 16,48,1296,964
```
→ must match `golden/baselines/bioclass.perframe.txt` byte-identical (7.7410 @1689).

### Render
```
cd recomp && env -u RUSTC PATH="/Users/mitch/.cargo/bin:/usr/bin:/bin" /Users/mitch/.cargo/bin/cargo +stable run --release -p hwh-app --bin play_hhi -- <play.hhi> <session-dir> --fps 30 --bg 600 --font ../golden/macos9/sessions/original-bioclass/font/font.bin --lut <durations.json> --capture-start-frame 0 --render-clamp-tick <N>
```
bioclass: no capture-start/clamp flags (frozen defaults 396/1688).

## Key files

- `recomp/crates/hwh-host/src/player.rs` — placement/mirror/restage/compositor/chrome/stage-fill/cel overlays (draw surface)
- `recomp/crates/hwh-logic/src/{shot.rs,tokens.rs,walk.rs,dispatch.rs,registration.rs}` — VM logic
- `recomp/crates/hwh-hhi/src/parse.rs` — chunk/scanf/v100 parsing
- `recomp/crates/hwh-app/src/bin/play_hhi.rs` — op scheduling, WalkDriver, op-14 log-only
- `recomp/crates/hwh-host/src/startup.rs` — UNMAIN16 handshake (magic-gate negotiation)
- `recomp/tools/goldendiff/src/main.rs` — metric (--vm-manifest mode; luma rounds half-up `floor(x+0.5)`, perframe col2 is 0-based render index)
- `recomp/PROGRESS.md` — ledger rows + dated addenda per wave
- `recomp/docs/ticket-029-certification.md` — certification (§2 floor current through wave 18)
- `recomp/docs/golden-capture.md` — VM traps + relaunch procedure
- `golden/baselines/*.perframe.txt` — frozen baselines (+ meta.json)
- LUTs: `original-bioclass/durations.json` (frozen), `demo-original/durations.json` (wave-7), `user-corpus-captures/005-lut/durations.json` (FireLag-refined)

## Next-steps queue (prioritized)

1. **Artie multi-piece composition decode** — Phil's head/torso base cel matches no extracted art. Inventory the unextracted fork/source; check whether the thing-VM op-list (`anim.rs`, unwired) composites multi-piece bodies. The per-element law (eyes/snout at independent TLs) is landed and guarded; extend to head/torso when the source art is found. Lever: remaining philned croc-body residual.
2. **philned act-1 content** — the VM's post-timeskip story differs from our act-1 span replay (VM-VM 6.26 vs R-R 7.39 at tick 1475). Dump VM post-timeskip captions (frames f430+ in the philned capture), match against raw `.hhi` text outside compiled span 1434-5393; if content exists in-file, refine the Map-span law (possible hidden third region or act-loop re-entry with different state).
3. **Content-fair corpus metrics** — golden captures played user-selected customs; cast-locked MAEs (jjfood ~10.72, philned ~6.55). Implement the cast-override knob (FUN_1170_2010 cast law is matched — feed the golden cast to play_hhi) OR mask cast regions in the metric.
4. **Row 28 FUN_1098_015b** (only `porting` row) — Win16 timer callback shell, out of headless scope. Consider re-scoping to `deferred` in a ledger audit.
5. **Cert doc §6 refresh** — corpus table with final numbers (jjfood 10.72 @435, philned 6.55 @506) at the next gate turn.

## Inviolable constraints

- **ASM/decomp is always the base of truth** — `decomp/hh16_raw.c` (HH16.EXE), `decomp/main16_raw.c` (MAIN16); `src/` is annotated C++ with known cover-doc fictions; never trust its glosses. Byte disassembly (capstone on `iso_extract/MAIN16.DLL`) is repo ground truth where Ghidra listings fold literals.
- **Byte-identity gates are absolute** — perframe must stay byte-identical vs frozen baselines through every change, or the change reverts. Law-backed improvements may re-freeze baselines (wave-9/12/13/17 precedent: all-plays-improve acceptance).
- **Chain artifacts are named, never modeled into the render** (sealed 1750/2015 rulings) — capture-chain geometry/tone stays documented; no chain-driven renderer constants.
- No stubs, no fake fallbacks, no ungrounded code — fabrication rejections upheld repeatedly (33v precedent).
- VM captures are the permanent record; the unlock is ephemeral.

## Resume protocol

1. Verify environment: run the suite gate (299/0 expected).
2. Spot-check one byte-identity gate (bioclass recommended).
3. Read `recomp/PROGRESS.md` tail (dated addenda) for the freshest landed laws.
4. Pick the top actionable queue item, dispatch a focused subagent lane (or work directly if agents 429), gate, ledger recount, dated addendum.
